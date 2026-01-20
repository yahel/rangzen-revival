---
name: Rangzen Android Revival
overview: "Revive the Murmur/Rangzen Android app by keeping the proven PSI-Ca crypto code while modernizing Bluetooth LE and WiFi Direct networking layers for Android 14+. Target: working APK by Tuesday."
todos:
  - id: setup-project
    content: Create Android Studio project with SDK 34, import crypto package
    status: completed
  - id: ble-scanner
    content: Implement modern BLE Scanner using BluetoothLeScanner API
    status: completed
  - id: ble-advertiser
    content: Implement BLE Advertiser for peer discovery
    status: completed
  - id: wifi-direct
    content: Update WiFi Direct layer for Android 10+ APIs
    status: completed
  - id: foreground-service
    content: Convert MurmurService to Foreground Service
    status: completed
  - id: integration
    content: Integrate networking with CryptographicExchange
    status: completed
  - id: storage-update
    content: Update MessageStore/FriendStore for modern patterns
    status: completed
  - id: minimal-ui
    content: Create minimal UI for message feed and compose
    status: completed
  - id: emulator-test
    content: Test on emulator with mocked BLE
    status: completed
  - id: device-test
    content: Test on real phones with actual BLE + WiFi Direct
    status: pending
  - id: build-apk
    content: Build signed release APK
    status: completed
---

# Rangzen Android App Revival Plan

## Architecture Overview

```mermaid
flowchart TB
    subgraph ui [UI Layer - Minimal Changes]
        MainActivity
        FeedFragment
        ComposeFragment
    end
    
    subgraph service [Service Layer - Modernize]
        MurmurService[MurmurService - Update to Foreground Service]
        PeerManager[PeerManager - Keep Logic]
    end
    
    subgraph network [Network Layer - REWRITE for Android 14]
        BLEScanner[BLE Scanner - New API]
        BLEAdvertiser[BLE Advertiser - New API]  
        WiFiDirect[WiFi Direct - Update P2P APIs]
    end
    
    subgraph crypto [Crypto Layer - KEEP INTACT]
        Crypto[Crypto.java - Proven Code]
        PSICa[PSI-Ca Protocol - iSEC Audited]
        CryptoExchange[CryptographicExchange.java]
    end
    
    subgraph storage [Storage Layer - Minor Updates]
        MessageStore
        FriendStore
    end
    
    ui --> service
    service --> network
    service --> crypto
    service --> storage
    network --> crypto
```

## Development Strategy

**Day 1 (Monday) - Foundation and Networking**

| Hour | Task | Owner |
|------|------|-------|
| 0-2 | Clone repo, create new Android Studio project (SDK 34), import crypto package intact | AI + Yahel setup |
| 2-4 | Implement modern BLE Scanner/Advertiser using BluetoothLeScanner API | AI Agent |
| 4-6 | Implement WiFi Direct with modern WifiP2pManager APIs | AI Agent |
| 6-8 | Update MurmurService to Foreground Service (Android 12+ requirement) | AI Agent |
| 8-10 | Integrate networking with existing Exchange/CryptographicExchange | AI Agent |

**Day 2 (Tuesday) - Integration and Testing**

| Hour | Task | Owner |
|------|------|-------|
| 0-2 | Update MessageStore/FriendStore for modern SQLite patterns | AI Agent |
| 2-4 | Minimal UI - message feed + compose (can reuse existing layouts) | AI Agent |
| 4-6 | Testing on emulator - BLE simulation | Yahel |
| 6-8 | Testing on real phones - actual BLE + WiFi Direct | Yahel |
| 8+ | Bug fixes, build release APK | AI + Yahel |

## Key Files from Original Codebase

**KEEP INTACT (proven crypto):**
- `Crypto.java` - PSI-Ca implementation, DH key generation
- `CryptographicExchange.java` - Exchange protocol state machine
- `Exchange.java` - Base exchange interface

**MODERNIZE (API changes required):**
- `BluetoothLEPeerNetwork.java` → Rewrite for Android 14 BLE APIs
- `WifiDirectPeerNetwork.java` → Update for Android 10+ WiFi Direct changes
- `MurmurService.java` → Foreground Service + notification channel

**MINOR UPDATES:**
- `MessageStore.java` - Works, may need minor SQLite updates
- `FriendStore.java` - Works as-is
- `PeerManager.java` - Logic is good, update network references

## Android 14 API Changes Required

1. **Bluetooth LE** (Major changes since SDK 22):
   - Use `BluetoothLeScanner` instead of deprecated `startLeScan()`
   - Use `BluetoothLeAdvertiser` for advertising
   - New permissions: `BLUETOOTH_SCAN`, `BLUETOOTH_ADVERTISE`, `BLUETOOTH_CONNECT`
   - Must declare `uses-feature` for BLE

2. **WiFi Direct** (Breaking changes in Android 10+):
   - Location permission required for WiFi P2P discovery
   - `WifiP2pManager.requestDeviceInfo()` API changes
   - Background execution limits

3. **Foreground Service** (Android 12+):
   - Must show persistent notification
   - `foregroundServiceType` declaration required
   - Battery optimization exemption needed

## Testing Strategy

**Emulator Testing (limited but useful):**
- Message storage/retrieval
- UI flows
- Crypto unit tests
- Mock BLE exchanges

**Real Device Testing (essential):**
- Two phones minimum (you have multiple)
- Test BLE discovery range
- Test WiFi Direct connection establishment
- Test actual message propagation between devices
- Battery consumption monitoring

## Deliverables

1. **Android Studio Project** with:
   - `build.gradle` targeting SDK 34, min SDK 26
   - Preserved crypto package
   - Modernized networking layer
   - Basic but functional UI

2. **Signed APK** ready for:
   - Sideloading to test devices
   - Distribution for QA volunteers

3. **QA Mode** checkbox that:
   - Enables crash reporting
   - Logs propagation metrics
   - Does NOT use internet for message propagation

## Recommended Methodology

**Use Cursor IDE** (what you're using now) with Claude as the primary AI agent because:
- I already understand the codebase from our analysis
- Can read the original Java files directly from GitHub
- Can generate modern Kotlin/Java code with context

**Android Studio** for:
- Building and running on emulator
- Deploying to real devices
- Debugging Bluetooth/WiFi issues (logcat)
- Generating signed APK

**Workflow:**
1. I generate code blocks in Cursor
2. You paste/apply to Android Studio project
3. Build and test
4. Report errors back to me for fixes

## Risk Mitigation

| Risk | Mitigation |
|------|------------|
| BLE not working on specific phones | Test on multiple devices early |
| WiFi Direct permission issues | Request all permissions upfront with rationale |
| Background service killed | Use Foreground Service + REQUEST_IGNORE_BATTERY_OPTIMIZATIONS |
| Crypto bugs | Keep original audited code, only change interfaces |

## Next Steps

1. You create new Android Studio project
2. I provide the modernized code module by module
3. You build and test after each module
4. We iterate on bugs together