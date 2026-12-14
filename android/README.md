# SAFESPAN AI — Android APK

This is a small browser-backed Android launcher for the published SAFESPAN AI app at https://safespanai.lovable.app. It uses Android Custom Tabs when supported, or the phone's normal browser otherwise. It is not an offline or fully native conversion, and the browser may show its address bar.

## Install

1. Download `SAFESPAN-AI.apk` on an Android phone running Android 6 or later.
2. Open the download and allow installation from that source when Android asks.
3. Open SAFESPAN AI. An enabled browser and internet connection are required.
4. Sign in using the existing SAFESPAN AI account controls. Uploads, reports and account sessions remain managed by the published website and browser.

The supplied APK is debug-signed for direct testing, not a Google Play release. Android device installation, hosted sign-in, uploads and PDF downloads in this APK must be checked on a real phone; no Android emulator is provided here. The APK does not add offline access, push notifications, background camera capture, measurement capabilities or certification.

## Rebuild

Install JDK 17+, Android SDK platform 35 and build-tools 35.0.0. Set `ANDROID_HOME` to the SDK folder, then run:

```sh
bash android/build-apk.sh
```

Output: `android/build/SAFESPAN-AI.apk`. Keep your local debug keystore outside the repository if you want later test APKs to install as updates. This environment's test key is temporary; later APKs may require uninstalling this test package first. A production signing key and Android App Bundle are separate requirements for a Google Play release.

The APK always opens the published app, not the editor preview. Publish website changes to make them visible in the Android app. Do not place credentials, private keys or user records in the Android package.