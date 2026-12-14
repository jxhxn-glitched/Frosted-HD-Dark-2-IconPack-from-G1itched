<p align="center">
  <img src="docs/icon.png" width="128" alt="Frosted HD Dark 2 IconPack icon">
</p>

<h1 align="center">Frosted HD Dark 2 IconPack</h1>

<p align="center">120 frosted-glass icons for Lawnchair and compatible launchers.</p>

<p align="center">
  <img alt="120 icons" src="https://img.shields.io/badge/icons-120-7DD3FC">
  <img alt="Min SDK 24" src="https://img.shields.io/badge/minSdk-24-0B0F17">
  <img alt="MIT license" src="https://img.shields.io/badge/license-MIT-7DD3FC">
</p>

![Frosted HD Dark 2 icon preview](docs/preview.png)

## What's inside

- **120 custom frosted-glass icons** in `drawable-nodpi`.
- **311 app and activity mappings** for common system, Google, social, and developer apps.
- **Automatic masking** (`iconback`, `iconmask`, `iconupon`) so apps without a custom icon get the same frosted-glass treatment.
- **Built-in intro and apply instructions** in the app.
- **No permissions, no network access, no ads, and no analytics.**

| | |
|---|---|
| Package | `com.frostglass.dark108` |
| Version | 2.0.4 (versionCode 6) |
| Minimum Android | 7.0 (API 24) |
| Target SDK | 34 |
| APK size | 9.41 MiB |

## Install

1. Download `Frosted HD Dark 2 IconPack from G1itched.apk` from the Releases section of this repository or from the `releases/` folder.
2. Open the APK on your phone and install it. You may need to allow installs from your browser or file manager.
3. Open the app once to see the intro and apply instructions.

## Apply in Lawnchair

1. Long-press your Lawnchair home screen.
2. Tap **Home settings → General → Icon pack**.
3. Select **Frosted HD Dark 2 IconPack**.

For one app only: long-press the app → **Edit** → tap its icon → choose **Frosted HD Dark 2 IconPack**.

## Compatibility

Lawnchair is the reference launcher and the one used for testing. The manifest also declares 22 intent filters covering 16 launcher formats (ADW, Nova, Apex, GO, Zero, Atom, TSF, Smart, Sony, Ion, mLauncher, Solo, Lawnchair Legacy, Moto, V, Nine, Turbo, +HOME, OnePlus and Projectivy pickers), so most launchers that support the ADW format can find the pack on their own.

**67 launchers work out of the box**, 3 more need a one-time workaround (70 total), and 11 popular launchers have no icon-pack support at all. The full evidence-backed list, including what cannot work and why, is in [docs/LAUNCHER-COMPATIBILITY.md](docs/LAUNCHER-COMPATIBILITY.md).

## Build from source

### Gradle

Requires JDK 17, Android SDK 34, and Gradle 8.7.

```sh
gradle assembleDebug
# app/build/outputs/apk/debug/app-debug.apk
```

The GitHub Actions workflow in `.github/workflows/build.yml` runs this build on every push and uploads the debug APK as an artifact.

### Shell build (no Gradle)

`build.sh` uses `aapt2`, `d8`, `apksigner`, `javac`, `keytool`, and `python3` directly.

```sh
ANDROID_SDK_ROOT=/path/to/android-sdk ./build.sh
# build/Frosted HD Dark 2 IconPack from G1itched.apk
```

On Termux or another environment without `/usr/bin/env`, run `sh build.sh` instead.

The script looks for `debug.keystore` in the repository root. If it is missing, a new debug keystore is generated, which means the new APK will not update an existing install. The APK in `releases/` was built with this script against the Android 15 (API 35) platform.

## Signing and updates

The published APK is signed with an **Android debug certificate**:

```
SHA-256: FA:E3:21:C8:6E:59:AE:9D:0F:7F:19:A2:AE:2F:56:AF:97:CD:9F:2C:2F:AA:74:25:69:0B:56:11:D2:25:CA:90
```

This is fine for sideloading, but it is not a Play Store signing key. Keep your `debug.keystore` private and backed up — future updates must use the same key or Android will refuse to install them over an existing copy. `debug.keystore`, `*.jks`, and `*.keystore` are gitignored and are not published in this repository.

## Project layout

```
app/                                  Android app source
app/src/main/res/drawable-nodpi/      120 icons + mask and back layers
app/src/main/res/xml/appfilter.xml    311 component mappings
app/src/main/assets/appfilter.xml     asset copy of the mappings
.github/workflows/build.yml           CI debug build
build.sh, zipalign.py                 no-Gradle APK builder
releases/                             signed APK and SHA-256 checksum
docs/                                 app icon and preview image
```

## Credits and license

Frosted HD Dark 2 is maintained by **G1itched** and built on the **Frostglass Dark** icon set.

The source code and build scripts are released under the [MIT License](LICENSE). Icon artwork is not relicensed by this repository; rights remain with the original creator(s). See [NOTICE.md](NOTICE.md).
