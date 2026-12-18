# CamOnly APK

Aplikasi kamera CamOnly dibungkus dengan Capacitor menjadi APK Android.

## Cara 1: tanpa Android Studio (GitHub Actions)
1. Buat repositori baru di GitHub, lalu unggah seluruh isi folder ini (termasuk folder .github).
2. Buka tab Actions, pilih Build APK, klik Run workflow.
3. Setelah selesai (sekitar 5 menit), unduh CamOnly-apk dari bagian Artifacts.
4. Ekstrak, kirim app-debug.apk ke HP, lalu pasang. Izinkan pemasangan dari sumber tidak dikenal.

## Cara 2: di komputer sendiri
Butuh Node 20, JDK 21, dan Android SDK.

    npm install
    npx cap add android
    bash scripts/patch-android.sh
    npx cap sync android
    cd android && ./gradlew assembleDebug

APK ada di android/app/build/outputs/apk/debug/app-debug.apk

## Catatan
- Saat pertama dibuka, Android akan meminta izin kamera.
- Foto dan klip live tersimpan di Dokumen/CamOnly.
- Mengubah tampilan: edit www/index.html, lalu jalankan npx cap sync android.
- Untuk rilis ke Play Store, buat build release dan tandatangani dengan keystore sendiri.
