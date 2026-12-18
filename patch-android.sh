#!/usr/bin/env bash
# Menambahkan izin kamera ke AndroidManifest
M=android/app/src/main/AndroidManifest.xml
grep -q "android.permission.CAMERA" "$M" || sed -i 's#</manifest>#    <uses-permission android:name="android.permission.CAMERA" />\n    <uses-feature android:name="android.hardware.camera" android:required="false" />\n</manifest>#' "$M"
echo "Izin kamera ditambahkan"
