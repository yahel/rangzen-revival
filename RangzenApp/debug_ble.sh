#!/bin/bash
# BLE Debugging Script for Rangzen
# Usage: ./debug_ble.sh [device1] [device2]

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Rangzen BLE Debugging Script ===${NC}\n"

# Find ADB
if command -v adb &> /dev/null; then
    ADB_CMD="adb"
elif [ -d "$HOME/Library/Android/sdk/platform-tools" ]; then
    ADB_CMD="$HOME/Library/Android/sdk/platform-tools/adb"
elif [ -d "$HOME/Android/Sdk/platform-tools" ]; then
    ADB_CMD="$HOME/Android/Sdk/platform-tools/adb"
else
    echo -e "${RED}ERROR: ADB not found. Please add Android SDK platform-tools to PATH${NC}"
    exit 1
fi

echo "Using ADB: $ADB_CMD"

# Check for connected devices
echo -e "\n${YELLOW}Checking connected devices...${NC}"
DEVICES=$($ADB_CMD devices | grep -v "List" | grep "device$" | awk '{print $1}')
DEVICE_COUNT=$(echo "$DEVICES" | wc -l | tr -d ' ')

if [ "$DEVICE_COUNT" -eq 0 ]; then
    echo -e "${RED}ERROR: No devices connected. Please connect your Pixel phones via USB debugging.${NC}"
    exit 1
fi

echo "Found $DEVICE_COUNT device(s):"
echo "$DEVICES"

# Get device IDs
DEVICE1=$(echo "$DEVICES" | head -n 1)
DEVICE2=$(echo "$DEVICES" | tail -n 1)

if [ "$DEVICE_COUNT" -lt 2 ]; then
    echo -e "${YELLOW}WARNING: Only one device found. Some tests require two devices.${NC}"
    DEVICE2="$DEVICE1"
fi

echo -e "\n${GREEN}Using devices:${NC}"
echo "  Device 1: $DEVICE1"
echo "  Device 2: $DEVICE2"

# Get device info
echo -e "\n${YELLOW}Device Information:${NC}"
echo -e "\n${GREEN}Device 1 ($DEVICE1):${NC}"
$ADB_CMD -s $DEVICE1 shell getprop ro.product.model
$ADB_CMD -s $DEVICE1 shell getprop ro.build.version.release

echo -e "\n${GREEN}Device 2 ($DEVICE2):${NC}"
$ADB_CMD -s $DEVICE2 shell getprop ro.product.model
$ADB_CMD -s $DEVICE2 shell getprop ro.build.version.release

# Install APK on both devices
APK_PATH="app/build/outputs/apk/debug/app-debug.apk"
if [ ! -f "$APK_PATH" ]; then
    echo -e "${RED}ERROR: APK not found at $APK_PATH${NC}"
    echo "Please build the app first: ./gradlew assembleDebug"
    exit 1
fi

echo -e "\n${YELLOW}Installing APK on devices...${NC}"
echo "Installing on Device 1..."
$ADB_CMD -s $DEVICE1 install -r "$APK_PATH"
echo "Installing on Device 2..."
$ADB_CMD -s $DEVICE2 install -r "$APK_PATH"

# Check Bluetooth state
echo -e "\n${YELLOW}Checking Bluetooth state...${NC}"
echo -e "\n${GREEN}Device 1 Bluetooth:${NC}"
$ADB_CMD -s $DEVICE1 shell settings get global bluetooth_on

echo -e "\n${GREEN}Device 2 Bluetooth:${NC}"
$ADB_CMD -s $DEVICE2 shell settings get global bluetooth_on

# Check permissions
echo -e "\n${YELLOW}Checking Rangzen app permissions...${NC}"
PACKAGE="org.denovogroup.rangzen"

echo -e "\n${GREEN}Device 1 permissions:${NC}"
$ADB_CMD -s $DEVICE1 shell dumpsys package $PACKAGE | grep -A 5 "granted=true"

echo -e "\n${GREEN}Device 2 permissions:${NC}"
$ADB_CMD -s $DEVICE2 shell dumpsys package $PACKAGE | grep -A 5 "granted=true"

# Clear logcat and start monitoring
echo -e "\n${YELLOW}Clearing logcat on both devices...${NC}"
$ADB_CMD -s $DEVICE1 logcat -c
$ADB_CMD -s $DEVICE2 logcat -c

echo -e "\n${GREEN}=== Debugging Commands ===${NC}"
echo ""
echo "1. Monitor logs on Device 1:"
echo "   $ADB_CMD -s $DEVICE1 logcat | grep -i -E '(rangzen|ble|bluetooth|timber)'"
echo ""
echo "2. Monitor logs on Device 2:"
echo "   $ADB_CMD -s $DEVICE2 logcat | grep -i -E '(rangzen|ble|bluetooth|timber)'"
echo ""
echo "3. Start Rangzen on Device 1:"
echo "   $ADB_CMD -s $DEVICE1 shell am start -n org.denovogroup.rangzen/.ui.MainActivity"
echo ""
echo "4. Start Rangzen on Device 2:"
echo "   $ADB_CMD -s $DEVICE2 shell am start -n org.denovogroup.rangzen/.ui.MainActivity"
echo ""
echo "5. Check BLE scanning/advertising status:"
echo "   $ADB_CMD -s $DEVICE1 shell dumpsys bluetooth_manager | grep -i -E '(advertising|scanning|ble)'"
echo ""
echo "6. Check active GATT connections:"
echo "   $ADB_CMD -s $DEVICE1 shell dumpsys bluetooth_manager | grep -i gatt"
echo ""
echo "7. Filter logcat for Timber (our logging):"
echo "   $ADB_CMD -s $DEVICE1 logcat | grep -i timber"
echo ""
echo -e "${YELLOW}Starting continuous log monitoring (Ctrl+C to stop)...${NC}"
echo ""

# Start monitoring with filters
echo "=== Device 1 Logs (Rangzen/BLE related) ===" &
$ADB_CMD -s $DEVICE1 logcat -s RangzenService:D BleScanner:D BleAdvertiser:D BluetoothAdapter:D BluetoothLeScanner:D Timber:* &
PID1=$!

sleep 1
echo ""
echo "=== Device 2 Logs (Rangzen/BLE related) ===" &
$ADB_CMD -s $DEVICE2 logcat -s RangzenService:D BleScanner:D BleAdvertiser:D BluetoothAdapter:D BluetoothLeScanner:D Timber:* &
PID2=$!

# Wait for user interrupt
trap "kill $PID1 $PID2 2>/dev/null; exit" INT TERM
wait
