# BLE Debugging Commands for Rangzen

## Quick Start

1. **Find your devices:**
```bash
adb devices -l
```

2. **Install APK on both devices:**
```bash
# Device 1
adb -s <DEVICE1_SERIAL> install -r app/build/outputs/apk/debug/app-debug.apk

# Device 2  
adb -s <DEVICE2_SERIAL> install -r app/build/outputs/apk/debug/app-debug.apk
```

3. **Start monitoring logs on both devices (separate terminals):**

Terminal 1 (Device 1):
```bash
adb -s <DEVICE1_SERIAL> logcat | grep -i -E '(rangzen|ble|bluetooth|timber|BleScanner|BleAdvertiser)'
```

Terminal 2 (Device 2):
```bash
adb -s <DEVICE2_SERIAL> logcat | grep -i -E '(rangzen|ble|bluetooth|timber|BleScanner|BleAdvertiser)'
```

## Common Debugging Tasks

### Check Bluetooth State
```bash
# Device 1
adb -s <DEVICE1_SERIAL> shell settings get global bluetooth_on

# Device 2
adb -s <DEVICE2_SERIAL> shell settings get global bluetooth_on
```

### Force Enable Bluetooth (if needed)
```bash
adb -s <DEVICE_SERIAL> shell service call bluetooth_manager 6
```

### Check App Permissions
```bash
adb -s <DEVICE_SERIAL> shell dumpsys package org.denovogroup.rangzen | grep -A 10 "granted=true"
```

### Check if Rangzen Service is Running
```bash
adb -s <DEVICE_SERIAL> shell dumpsys activity services org.denovogroup.rangzen
```

### Check BLE Advertising/Scanning Status
```bash
adb -s <DEVICE_SERIAL> shell dumpsys bluetooth_manager | grep -i -E "(advertising|scanning|ble)"
```

### Start Rangzen App
```bash
adb -s <DEVICE_SERIAL> shell am start -n org.denovogroup.rangzen/.ui.MainActivity
```

### Clear Logs Before Testing
```bash
adb -s <DEVICE1_SERIAL> logcat -c
adb -s <DEVICE2_SERIAL> logcat -c
```

## Filtered Log Monitoring (Recommended)

Monitor only Rangzen-related logs with Timber (our logging framework):

```bash
# Device 1
adb -s <DEVICE1_SERIAL> logcat -s Timber:* RangzenService:* BleScanner:* BleAdvertiser:*

# Device 2  
adb -s <DEVICE2_SERIAL> logcat -s Timber:* RangzenService:* BleScanner:* BleAdvertiser:*
```

## What to Look For

### Successful BLE Advertising
Look for logs like:
- `BLE advertising started successfully`
- `onStartSuccess` in advertise callback

### Successful BLE Scanning
Look for logs like:
- `BLE scanning started`
- `Scan result from device: <MAC_ADDRESS>`
- `onScanResult` callbacks

### Common Issues

1. **No peers discovered:**
   - Check if both devices have Bluetooth enabled
   - Check permissions (BLUETOOTH_SCAN, BLUETOOTH_ADVERTISE, BLUETOOTH_CONNECT, LOCATION)
   - Verify advertising started on one device
   - Verify scanning started on the other device
   - Check if devices are within range (BLE range is ~10 meters)

2. **Permission errors:**
   - On Android 12+ (API 31+), need BLUETOOTH_SCAN, BLUETOOTH_ADVERTISE, BLUETOOTH_CONNECT
   - Location permission also required for BLE scanning
   - Check with: `adb shell dumpsys package org.denovogroup.rangzen | grep permission`

3. **Advertising fails:**
   - Error code 1 = ADVERTISE_FAILED_DATA_TOO_LARGE
   - Error code 2 = ADVERTISE_FAILED_TOO_MANY_ADVERTISERS
   - Error code 3 = ADVERTISE_FAILED_ALREADY_STARTED
   - Error code 4 = ADVERTISE_FAILED_INTERNAL_ERROR
   - Error code 5 = ADVERTISE_FAILED_FEATURE_UNSUPPORTED

4. **Scan fails:**
   - Error code 1 = SCAN_FAILED_ALREADY_STARTED
   - Error code 2 = SCAN_FAILED_APPLICATION_REGISTRATION_FAILED
   - Error code 3 = SCAN_FAILED_INTERNAL_ERROR
   - Error code 4 = SCAN_FAILED_FEATURE_UNSUPPORTED
   - Error code 5 = SCAN_FAILED_OUT_OF_HARDWARE_RESOURCES

## Testing Sequence

1. Clear logs on both devices
2. Start log monitoring on both devices
3. Install and start Rangzen on Device 1 (should start advertising)
4. Install and start Rangzen on Device 2 (should start scanning)
5. Watch logs for:
   - "BLE advertising started successfully" on Device 1
   - "BLE scanning started" on Device 2
   - "Scan result from device:" on Device 2
   - "GATT server connected" messages

## Using the Debug Script

Run the automated debugging script:
```bash
cd /Users/yahel/dev/rangzen-revival/RangzenApp
./debug_ble.sh
```

This will:
- Check connected devices
- Install APK on both devices
- Check Bluetooth state
- Check permissions
- Start continuous log monitoring
