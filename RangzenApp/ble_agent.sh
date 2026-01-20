#!/bin/bash
# BLE ADB agent for long-running device control.
# This script is meant to run locally on the Mac that has the phones attached.
# It watches a command queue file and executes ADB commands autonomously.
# It also keeps per-device logcat streams running continuously for BLE debugging.

set -euo pipefail
# Fail on any error, unset variable, or pipeline failure.

# Repo root for log storage.
REPO_ROOT="/Users/yahel/dev/rangzen-revival"
# Log directory chosen by user.
LOG_ROOT="$REPO_ROOT/ble-logs"
# Agent workspace directory.
AGENT_ROOT="$LOG_ROOT/agent"
# Command queue path (one command per line).
CMD_FILE="$AGENT_ROOT/commands.txt"
# Processed command log (append-only).
DONE_FILE="$AGENT_ROOT/commands.done"
# Agent operational log.
AGENT_LOG="$AGENT_ROOT/agent.log"
# Agent PID file.
AGENT_PID_FILE="$AGENT_ROOT/agent.pid"
# Logcat PID file (space-separated pids).
LOGCAT_PID_FILE="$AGENT_ROOT/logcat.pids"

# Resolve adb binary path.
ADB_BIN=""
# Prefer the standard macOS SDK location.
if [ -x "$HOME/Library/Android/sdk/platform-tools/adb" ]; then
  ADB_BIN="$HOME/Library/Android/sdk/platform-tools/adb"
# Fall back to PATH if available.
elif command -v adb >/dev/null 2>&1; then
  ADB_BIN="$(command -v adb)"
fi

# Hard fail if adb is missing.
if [ -z "$ADB_BIN" ]; then
  echo "[FATAL] adb not found. Install Android platform-tools." | tee -a "$AGENT_LOG"
  exit 1
fi

# Timestamp helper.
ts() {
  # Use a consistent timestamp format for logs.
  date "+%Y-%m-%d %H:%M:%S"
}

# Agent log helper.
log() {
  # Prefix with timestamp for readability.
  local LINE="[$(ts)] $*"
  # Always append to the agent log file.
  echo "$LINE" >> "$AGENT_LOG"
  # Also echo to stdout only when interactive to avoid duplicate logs under nohup.
  if [ -t 1 ]; then
    echo "$LINE"
  fi
}

# Ensure folders and files exist.
init_files() {
  # Create log and agent directories if missing.
  mkdir -p "$LOG_ROOT" "$AGENT_ROOT"
  # Ensure command and log files exist.
  touch "$CMD_FILE" "$DONE_FILE" "$AGENT_LOG"
}

# List connected device serials.
get_devices() {
  # Only include devices in "device" state.
  "$ADB_BIN" devices -l | awk 'NR>1 && $2=="device" {print $1}'
}

# Start per-device logcat streams.
start_logcat_streams() {
  # Stop any existing logcat streams first.
  stop_logcat_streams || true

  # Create a new session ID for log filenames.
  SESSION_ID="$(date +%Y%m%d_%H%M%S)"
  # Reset the PID file to empty.
  : > "$LOGCAT_PID_FILE"

  # Start filtered logcat for each device.
  for SERIAL in $(get_devices); do
    # Per-device log file path.
    LOG_FILE="$LOG_ROOT/ble_${SERIAL}_${SESSION_ID}.log"
    # Clear logcat to focus on this session.
    "$ADB_BIN" -s "$SERIAL" logcat -c || true
    # Start logcat with BLE/Rangzen tags.
    "$ADB_BIN" -s "$SERIAL" logcat -v time \
      -s RangzenService BleScanner BleAdvertiser BluetoothGatt BluetoothLeScanner BluetoothLeAdvertiser BtGatt BluetoothAdapter Timber \
      > "$LOG_FILE" 2>&1 &
    # Record the PID for cleanup.
    echo $! >> "$LOGCAT_PID_FILE"
    # Log the file location for later review.
    log "Logcat started for $SERIAL -> $LOG_FILE"
  done
}

# Stop all logcat streams started by the agent.
stop_logcat_streams() {
  # Only act if PID file exists.
  if [ -f "$LOGCAT_PID_FILE" ]; then
    # Kill each PID if still alive.
    while read -r PID; do
      if [ -n "$PID" ]; then
        kill "$PID" 2>/dev/null || true
      fi
    done < "$LOGCAT_PID_FILE"
    # Reset PID file after stopping.
    : > "$LOGCAT_PID_FILE"
    # Log action.
    log "Logcat streams stopped"
  fi
}

# Restart adb to avoid stale connections.
restart_adb() {
  # Kill and restart the adb server.
  "$ADB_BIN" kill-server || true
  "$ADB_BIN" start-server || true
  # Log the action.
  log "ADB server restarted"
}

# Execute a command line and capture output.
run_command() {
  # The raw command line to execute.
  local CMD_LINE="$1"
  # Output file with timestamp and pid for traceability.
  local RESULT_FILE="$AGENT_ROOT/result_$(date +%Y%m%d_%H%M%S)_$$.txt"
  # Timeout to prevent ADB from hanging indefinitely.
  local CMD_TIMEOUT=20

  # Execute and capture output (never silent failures).
  # We wrap with perl alarm to avoid infinite hangs on adb commands.
  { echo "[CMD] $CMD_LINE"; CMD_TIMEOUT="$CMD_TIMEOUT" perl -e 'alarm $ENV{CMD_TIMEOUT}; exec @ARGV' -- bash -c "$CMD_LINE" </dev/null; } \
    > "$RESULT_FILE" 2>&1 || true

  # Record command completion.
  echo "[$(ts)] $CMD_LINE -> $RESULT_FILE" >> "$DONE_FILE"
  # Log a brief summary.
  log "Executed: $CMD_LINE (output: $RESULT_FILE)"
}

# Main agent loop: process new commands.
agent_loop() {
  # Log startup.
  log "Agent loop starting"

  # Restart adb and start logcat on boot.
  restart_adb
  start_logcat_streams

  # Track the last processed line number.
  local LAST_LINE=0

  # Run forever.
  while true; do
    # Count total commands in queue.
    local TOTAL_LINES
    TOTAL_LINES=$(wc -l < "$CMD_FILE")

    # Process any new commands.
    if [ "$TOTAL_LINES" -gt "$LAST_LINE" ]; then
      # Read only new lines since last pass.
      tail -n +$((LAST_LINE + 1)) "$CMD_FILE" | while IFS= read -r LINE; do
        # Skip empty lines.
        if [ -z "$LINE" ]; then
          continue
        fi
        # Special command: restart logcat streams.
        if [ "$LINE" = "RESTART_LOGS" ]; then
          start_logcat_streams
          echo "[$(ts)] RESTART_LOGS -> OK" >> "$DONE_FILE"
          log "Logcat restarted by command"
          continue
        fi
        # Special command: restart adb server.
        if [ "$LINE" = "RESTART_ADB" ]; then
          restart_adb
          echo "[$(ts)] RESTART_ADB -> OK" >> "$DONE_FILE"
          log "ADB restarted by command"
          continue
        fi
        # Special command: list devices.
        if [ "$LINE" = "LIST_DEVICES" ]; then
          run_command "$ADB_BIN devices -l"
          continue
        fi
        # Execute all other commands verbatim.
        run_command "$LINE"
      done
      # Update the last processed line count.
      LAST_LINE="$TOTAL_LINES"
    fi

    # Sleep briefly to reduce CPU usage.
    sleep 2
  done
}

# Start the agent in background.
start_agent() {
  # Initialize file structure.
  init_files

  # Prevent double-start.
  if [ -f "$AGENT_PID_FILE" ] && kill -0 "$(cat "$AGENT_PID_FILE")" 2>/dev/null; then
    log "Agent already running (PID $(cat "$AGENT_PID_FILE"))"
    exit 0
  fi

  # Launch the agent loop via nohup for persistence.
  # We re-invoke this script to ensure variables and functions are loaded.
  # Output is suppressed because log() already writes to the agent log file.
  nohup "$0" _runloop >/dev/null 2>&1 &

  # Store PID.
  echo $! > "$AGENT_PID_FILE"
  # Log startup success.
  log "Agent started (PID $(cat "$AGENT_PID_FILE"))"
}

# Run agent loop in the current process (used by nohup).
run_agent() {
  # Ensure files and directories exist before any logging happens.
  init_files
  # Enter the main loop for command processing and logcat.
  agent_loop
}

# Stop the agent and logcat processes.
stop_agent() {
  # Stop the agent loop if running.
  if [ -f "$AGENT_PID_FILE" ]; then
    local PID
    PID=$(cat "$AGENT_PID_FILE")
    kill "$PID" 2>/dev/null || true
    rm -f "$AGENT_PID_FILE"
    log "Agent stopped"
  fi
  # Stop any logcat processes.
  stop_logcat_streams
}

# Display agent status.
status_agent() {
  # Report running status based on PID file.
  if [ -f "$AGENT_PID_FILE" ] && kill -0 "$(cat "$AGENT_PID_FILE")" 2>/dev/null; then
    echo "RUNNING (PID $(cat "$AGENT_PID_FILE"))"
  else
    echo "STOPPED"
  fi
}

# CLI entrypoint.
case "${1:-}" in
  start)
    start_agent
    ;;
  stop)
    stop_agent
    ;;
  status)
    status_agent
    ;;
  _runloop)
    run_agent
    ;;
  *)
    echo "Usage: $0 {start|stop|status}"
    exit 1
    ;;
esac
