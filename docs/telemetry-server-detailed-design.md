# Rangzen Telemetry Server - Detailed Design

## Stack Decision

| Component | Choice | Rationale |
|-----------|--------|-----------|
| **Hosting** | DigitalOcean Droplet | $6/mo for 1GB RAM, simple, reliable |
| **Language** | Go | Single binary, low memory, handles concurrency well |
| **Database** | PostgreSQL | Robust, good for time-series queries, free on DO |
| **Web Framework** | Chi (Go) | Lightweight, production-ready |
| **Dashboard** | Simple HTML + htmx | No build step, fast iteration |

---

## Server Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                    DigitalOcean Droplet ($6/mo)                     │
│                    Ubuntu 22.04 / 1GB RAM / 25GB SSD                │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                      NGINX (reverse proxy)                   │   │
│  │                      - TLS termination (Let's Encrypt)       │   │
│  │                      - Rate limiting (10 req/s per IP)       │   │
│  │                      - Gzip compression                      │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                │                                    │
│                                ▼                                    │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                   Go Telemetry Service                       │   │
│  │                   Port 8080 (internal only)                  │   │
│  │                                                              │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐  │   │
│  │  │ /api/ingest  │  │ /api/health  │  │ /dashboard/*     │  │   │
│  │  │ POST events  │  │ GET status   │  │ GET web UI       │  │   │
│  │  └──────────────┘  └──────────────┘  └──────────────────┘  │   │
│  │           │                                    │            │   │
│  │           ▼                                    │            │   │
│  │  ┌──────────────────────────────────────────────────────┐  │   │
│  │  │              Event Processor                          │  │   │
│  │  │  - Validate schema                                    │  │   │
│  │  │  - Apply rate limits (per device_id)                  │  │   │
│  │  │  - Enrich (server timestamp, geo from IP)             │  │   │
│  │  │  - Batch insert to DB                                 │  │   │
│  │  └──────────────────────────────────────────────────────┘  │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                │                                    │
│                                ▼                                    │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                      PostgreSQL 15                           │   │
│  │                      (managed or local)                      │   │
│  └─────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
```

---

## API Specification

### POST `/api/ingest`

**Purpose**: Receive batched telemetry events from phones

**Request**:
```json
{
  "device_id": "uuid-v4",
  "app_version": "2.0.0",
  "os_version": "Android 14",
  "batch_id": "uuid-v4",
  "events": [
    {
      "type": "peer_discovered",
      "timestamp": "2026-01-19T15:30:00.000Z",
      "data": {
        "peer_id": "hashed-peer-id",
        "discovery_method": "ble",
        "rssi": -65
      }
    },
    {
      "type": "exchange_failed",
      "timestamp": "2026-01-19T15:30:05.000Z",
      "data": {
        "peer_id": "hashed-peer-id",
        "connection_type": "wifi_direct",
        "stage": "socket_connect",
        "error_code": "ETIMEDOUT",
        "error_message": "Connection timed out after 10000ms"
      }
    }
  ],
  "location": {
    "lat": 37.7749,
    "lon": -122.4194,
    "accuracy_m": 50
  }
}
```

**Response**:
```json
{
  "status": "ok",
  "accepted": 2,
  "rejected": 0,
  "server_time": "2026-01-19T15:30:10.000Z",
  "directives": {
    "verbosity": "normal",
    "batch_interval_s": 30
  }
}
```

**Rate Limits**:
- Per device_id: 100 events/minute, 1MB/minute
- Global: 10,000 events/minute
- Response includes `Retry-After` header if limited

### GET `/api/health`

**Purpose**: Health check for monitoring

**Response**:
```json
{
  "status": "healthy",
  "db_connected": true,
  "events_last_hour": 1523,
  "unique_devices_last_hour": 12
}
```

---

## Database Schema

```sql
-- Devices table (for tracking unique devices)
CREATE TABLE devices (
    device_id       UUID PRIMARY KEY,
    first_seen      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_seen       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    app_version     TEXT,
    os_version      TEXT,
    events_count    BIGINT DEFAULT 0
);

-- Events table (main telemetry data)
CREATE TABLE events (
    id              BIGSERIAL PRIMARY KEY,
    device_id       UUID NOT NULL REFERENCES devices(device_id),
    event_type      TEXT NOT NULL,
    client_time     TIMESTAMPTZ NOT NULL,
    server_time     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    data            JSONB NOT NULL,
    
    -- Optional location (only if user opted in)
    location        GEOGRAPHY(POINT, 4326),
    
    -- Indexes for common queries
    CONSTRAINT valid_event_type CHECK (event_type IN (
        'peer_discovered',
        'connection_started',
        'connection_failed', 
        'connection_ended',
        'exchange_started',
        'exchange_psi_complete',
        'exchange_messages',
        'exchange_failed',
        'location_update',
        'app_state',
        'debug_log'
    ))
);

-- Indexes for performance
CREATE INDEX idx_events_device_time ON events(device_id, server_time DESC);
CREATE INDEX idx_events_type_time ON events(event_type, server_time DESC);
CREATE INDEX idx_events_server_time ON events(server_time DESC);

-- For location queries (if PostGIS enabled)
CREATE INDEX idx_events_location ON events USING GIST(location);

-- Retention: auto-delete old events
-- Run via cron: DELETE FROM events WHERE server_time < NOW() - INTERVAL '7 days' AND event_type != 'exchange_failed';
```

---

## Event Types - Detailed Schema

### `peer_discovered`
```json
{
  "peer_id": "string (hashed)",
  "discovery_method": "ble | wifi_direct | same_ap",
  "rssi": -65,
  "peer_name": "string (if available)"
}
```

### `connection_started`
```json
{
  "peer_id": "string",
  "connection_type": "ble_gatt | wifi_direct | tcp_same_ap",
  "initiator": true
}
```

### `connection_failed`
```json
{
  "peer_id": "string",
  "connection_type": "string",
  "stage": "discovery | pairing | socket_connect | handshake",
  "error_code": "string",
  "error_message": "string",
  "duration_ms": 5000
}
```

### `exchange_started`
```json
{
  "peer_id": "string",
  "connection_type": "string",
  "local_friend_count": 5,
  "local_message_count": 12
}
```

### `exchange_psi_complete`
```json
{
  "peer_id": "string",
  "mutual_friends": 2,
  "duration_ms": 1500,
  "trust_score": 0.6
}
```

### `exchange_messages`
```json
{
  "peer_id": "string",
  "messages_sent": 5,
  "messages_received": 3,
  "bytes_sent": 2048,
  "bytes_received": 1536,
  "duration_ms": 800
}
```

### `exchange_failed`
```json
{
  "peer_id": "string",
  "stage": "init | psi_send | psi_receive | psi_compute | msg_send | msg_receive",
  "error_code": "string",
  "error_message": "string",
  "duration_ms": 3000,
  "partial_data": {}
}
```

### `debug_log`
```json
{
  "tag": "BleScanner",
  "level": "debug | info | warn | error",
  "message": "Started scanning for peers",
  "extra": {}
}
```

---

## Dashboard Views

### 1. Live Overview (`/dashboard/`)
- Active devices (last 5 min)
- Events/minute graph (last hour)
- Success/failure ratio donut chart
- Recent critical errors (last 10)

### 2. Device Explorer (`/dashboard/devices`)
- List of all devices with last_seen
- Click to see device timeline
- Filter by app_version, os_version

### 3. Device Timeline (`/dashboard/devices/{id}`)
- Chronological event list for one device
- Filter by event type
- Expandable JSON details

### 4. Exchange Analysis (`/dashboard/exchanges`)
- All exchange attempts with outcome
- Group by connection_type
- Success rate by stage (where do failures happen?)

### 5. Location Map (`/dashboard/map`) - If opted-in data exists
- Map with event markers
- Heat map of exchange activity
- Filter by time range

### 6. Debug Log Viewer (`/dashboard/logs`)
- Search across all debug_log events
- Filter by device, tag, level
- Real-time tail (htmx polling)

---

## Security Considerations

### Rate Limiting Strategy
```
Per device_id:
  - 100 events / minute (burst: 20)
  - 1 MB / minute
  - Tracked in memory (map[device_id]bucket)
  
Per IP:
  - 1000 events / minute (covers multiple devices on same network)
  - NGINX enforces at edge

Global:
  - 10,000 events / minute
  - If exceeded, drop DEBUG events first, then NORMAL
  - Never drop CRITICAL (exchange_failed, connection_failed)
```

### Data Validation
- Reject events > 10KB
- Reject batches > 100 events
- Sanitize all string fields (no SQL injection via JSONB)
- Validate timestamp within ±24 hours of server time

### No Sensitive Data
- peer_id is hashed on client before sending
- device_id is random UUID, not IMEI/Android ID
- Location only if explicitly opted in

---

## Deployment

### Initial Setup (one-time)
```bash
# 1. Create droplet
doctl compute droplet create rangzen-telemetry \
  --size s-1vcpu-1gb \
  --image ubuntu-22-04-x64 \
  --region sfo3

# 2. SSH and install
ssh root@<ip>
apt update && apt install -y nginx postgresql certbot

# 3. Setup TLS
certbot --nginx -d telemetry.rangzen.org

# 4. Deploy Go binary
scp rangzen-telemetry root@<ip>:/opt/rangzen/
```

### Deployment Script
```bash
#!/bin/bash
# deploy.sh - run from dev machine
cd server/
go build -o rangzen-telemetry .
scp rangzen-telemetry root@telemetry.rangzen.org:/opt/rangzen/
ssh root@telemetry.rangzen.org "systemctl restart rangzen-telemetry"
```

---

## File Structure

```
rangzen-revival/
├── server/                      # Telemetry server (Go)
│   ├── main.go                  # Entry point
│   ├── handlers/
│   │   ├── ingest.go           # POST /api/ingest
│   │   ├── health.go           # GET /api/health
│   │   └── dashboard.go        # Dashboard handlers
│   ├── models/
│   │   ├── event.go            # Event types
│   │   └── device.go           # Device model
│   ├── store/
│   │   └── postgres.go         # DB operations
│   ├── middleware/
│   │   └── ratelimit.go        # Rate limiting
│   ├── templates/              # HTML templates
│   │   ├── layout.html
│   │   ├── dashboard.html
│   │   ├── devices.html
│   │   └── device_detail.html
│   ├── static/                 # CSS, JS
│   ├── go.mod
│   └── go.sum
├── deploy/
│   ├── nginx.conf              # NGINX config
│   ├── rangzen-telemetry.service  # systemd unit
│   └── deploy.sh               # Deployment script
└── docs/
    └── telemetry-server-detailed-design.md  # This file
```

---

## Implementation Order

1. **`main.go`** - Server setup, routes
2. **`store/postgres.go`** - DB connection, schema migration
3. **`handlers/ingest.go`** - Event ingestion (critical path)
4. **`handlers/health.go`** - Health check
5. **`middleware/ratelimit.go`** - Rate limiting
6. **Deploy to DO** - Get it running
7. **`handlers/dashboard.go`** - Web UI
8. **Templates** - Dashboard views

---

## Ready to Implement?

Once you approve this design, I'll start building the server code in `/server/`. The Android app changes (adding telemetry client) can be done by the Android Studio agent in parallel - I'll provide the API spec they need to target.
