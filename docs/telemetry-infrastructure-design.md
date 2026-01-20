# Rangzen QA Telemetry Infrastructure - High-Level Design

## Purpose

Enable debugging of the Rangzen mesh network by collecting detailed telemetry from phones running in QA mode. **Critical for current phase**: phones discover each other but message exchange isn't working - we need visibility into what's happening.

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                           QA PHONES (Field)                              │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐       │
│  │Phone A  │  │Phone B  │  │Phone C  │  │Phone D  │  │Attacker?│       │
│  │QA=ON    │  │QA=ON    │  │QA=ON    │  │QA=ON    │  │Fake QA  │       │
│  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘       │
│       │            │            │            │            │             │
└───────┼────────────┼────────────┼────────────┼────────────┼─────────────┘
        │            │            │            │            │
        └────────────┴─────┬──────┴────────────┴────────────┘
                           │ HTTPS (TLS 1.3)
                           ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                    TELEMETRY SERVER (Digital Ocean)                      │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  Rate Limiter / DDoS Protection (per device-ID + global)         │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                  │                                      │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  Ingestion API                                                    │  │
│  │  POST /telemetry/events    (batched events)                      │  │
│  │  POST /telemetry/heartbeat (alive + summary stats)               │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                  │                                      │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────────┐    │
│  │  Event Queue    │──│  Aggregator     │──│  Time-Series DB     │    │
│  │  (Redis/memory) │  │  (dedup, enrich)│  │  (InfluxDB/Postgres)│    │
│  └─────────────────┘  └─────────────────┘  └─────────────────────────┘│
│                                                        │               │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  Dashboard (Grafana)                                              │  │
│  │  - Live device map (if location opt-in)                          │  │
│  │  - Exchange success/failure rates                                 │  │
│  │  - Connection type breakdown (BLE/WiFi-Direct/Same-AP)           │  │
│  │  - Debug log viewer                                               │  │
│  └──────────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Key Design Challenges

### 1. **Authentication Without Authentication**

**Problem**: We can't authenticate QA phones. Anyone can claim to be a QA device.

**Mitigations** (defense in depth, not prevention):
- **Device-ID = random UUID** generated on first QA-mode enable, stored locally
- **Rate limiting per device-ID**: max 100 events/minute, max 1MB/minute
- **Global rate limiting**: if total ingest exceeds threshold, drop oldest/lowest-priority
- **Anomaly detection**: flag device-IDs with unusual patterns (too many peers, impossible locations)
- **Accept the risk**: telemetry is for debugging, not security-critical. Attacker-injected data is annoying but not catastrophic.

**Decision point**: Do we want a "build token" baked into QA builds that rotates weekly? Adds friction but provides weak authentication.

### 2. **Data Volume**

**Problem**: "Detailed debug traffic" from potentially hundreds of phones = lots of data.

**Approach**:
- **Client-side batching**: accumulate events, send every 30s or 50 events (whichever first)
- **Event priority levels**: CRITICAL (exchange failures), NORMAL (successful exchanges), DEBUG (verbose)
- **Server can signal "reduce verbosity"** in heartbeat response if overloaded
- **Retention policy**: DEBUG logs kept 24h, NORMAL 7 days, CRITICAL 30 days
- **Estimated storage**: ~10KB/device/hour at normal verbosity → 100 devices = 24MB/day

### 3. **What to Collect**

| Event Type | Fields | Priority |
|------------|--------|----------|
| `peer_discovered` | device_id, peer_id (hashed), discovery_method (BLE/WiFi-Direct/Same-AP), rssi, timestamp | NORMAL |
| `connection_started` | device_id, peer_id, connection_type, timestamp | NORMAL |
| `connection_failed` | device_id, peer_id, connection_type, error_code, error_msg, timestamp | CRITICAL |
| `exchange_started` | device_id, peer_id, connection_type, timestamp | NORMAL |
| `exchange_psi_complete` | device_id, peer_id, mutual_friends_count, duration_ms | NORMAL |
| `exchange_messages` | device_id, peer_id, msgs_sent, msgs_received, bytes_transferred, duration_ms | NORMAL |
| `exchange_failed` | device_id, peer_id, stage (psi/messages/socket), error_code, error_msg | CRITICAL |
| `connection_ended` | device_id, peer_id, total_duration_ms, bytes_total | NORMAL |
| `location_update` | device_id, lat, lon, accuracy, timestamp | NORMAL (opt-in only) |
| `app_state` | device_id, battery_pct, is_background, peers_visible, msgs_in_store | DEBUG |
| `debug_log` | device_id, tag, level, message, timestamp | DEBUG |

### 4. **Same-AP WiFi Discovery (New Feature)**

**Problem**: Currently not implemented. Would allow exchange when phones share same WiFi network.

**Approach**:
- Use **mDNS/DNS-SD** (Bonjour) to advertise `_rangzen._tcp` service on local network
- Or **UDP broadcast** on a known port with Rangzen beacon
- Establish TCP socket directly between phones for exchange
- **Caution**: Many APs have client isolation enabled - must handle gracefully

**Telemetry need**: Track discovery method so we know which channel works best.

### 5. **Location Privacy**

**Approach**:
- **Double opt-in**: First enable QA mode, then separate prompt for location sharing
- **Coarse location option**: Round to ~1km grid instead of exact GPS
- **Clear disclosure**: "Location helps us see where exchanges happen (coffee shops, transit, etc.)"
- **Easy opt-out**: Can disable location without disabling QA mode

---

## Immediate Debugging Need

**Current symptom**: Phones see each other (BLE discovery works) but no message exchange.

**What telemetry will reveal**:
1. Is `connection_started` firing? → WiFi Direct connection issue
2. Is `exchange_started` firing? → Socket establishment issue
3. Is `exchange_psi_complete` firing? → Crypto/protocol issue
4. Is `exchange_messages` firing? → Message serialization issue
5. What's in `exchange_failed`? → The actual error

**Quick win**: Before full telemetry server, add local logging to file that user can share manually:
```
/sdcard/Android/data/org.denovogroup.rangzen/files/debug.log
```

---

## Implementation Phases

### Phase 1: Local Debug Logging (TODAY)
- Write detailed logs to file on device
- User can manually share via email/Drive
- Gets us debugging NOW while server is built

### Phase 2: Simple Telemetry Server (2-3 days)
- Single Go/Python server on Digital Ocean ($5/mo droplet)
- SQLite or Postgres for storage
- Basic web UI to view recent events
- No aggregation, just raw event log

### Phase 3: Production Telemetry (1 week)
- Proper time-series DB
- Grafana dashboards
- Rate limiting and anomaly detection
- Location map visualization

---

## Open Questions

1. **Build token?** Weak auth via embedded token in QA builds - worth the friction?
2. **Same-AP discovery**: Implement now or defer? Adds complexity but high value for coffee-shop scenario.
3. **Real-time vs batch**: Do we need WebSocket for live debugging, or is 30s batch delay acceptable?
4. **Self-hosted vs managed**: DigitalOcean droplet vs managed service (Datadog/NewRelic) - cost vs convenience?

---

## Next Steps

1. **You review this design** - feedback on priorities and approach
2. **I implement Phase 1** (local debug logging) immediately - unblocks debugging today
3. **Design server API schema** in detail
4. **Implement Phase 2 server** 

Ready for your thoughts!
