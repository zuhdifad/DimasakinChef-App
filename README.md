# Dimasakin Chef V2 — decompiled, readable, rebuildable

The original `Dimasakin Chef V2.apk` (6.6 MB) taken apart on this machine, with a
project tree you can edit and rebuild into a signed, installable APK.

Everything below was **verified on this machine**, not assumed:

| Step | Tool | Result |
| --- | --- | --- |
| Decode APK into smali + resources | apktool 2.9.3 | 847 files, no warnings |
| Rebuild APK | apktool 2.9.3 | `build/unsigned.apk`, 6.65 MB |
| Sign (v1 + v2 schemes) | apksigner | certificate printed, `verify` OK |
| `resources.arsc` packaging | zip inspection | stored (uncompressed) + 4-byte aligned |

## What the app actually is

| Property | Value |
| --- | --- |
| Package | `com.fildzah.apk.dimasakinchef` |
| Version | `1.0` (versionCode 1) |
| Language | Java only — no Kotlin code, `kotlin/` in the APK is just stdlib metadata |
| min / target / compile SDK | 21 / 31 / 31 |
| App's own classes | ~40 in `com.fildzah.apk.dimasakinchef.**` |
| App's own screens | ~22 activities, ~30 layouts (`res/layout/activity_*.xml`) |
| Networking | Volley + **plain HTTP** to a PHP/MySQL backend |
| Roles in the UI | customer (order), chef (dashboard + distance), admin (CRUD) |
| Libraries | androidx, Material Components, Volley, Glide, daimajia ImageSlider |

The architecture is the classic Indonesian campus-project shape: each screen is its
own `Activity`, data arrives from `.php` endpoints as JSON, and state is kept in
`SharedPreferences`. `com.fildzah...Dummyapps.**` is copy-pasted tutorial CRUD code
that is still wired into the manifest.

## Folder map

```
DimasakinChef-V2/
├── 01-rebuildable-project/   apktool project — THIS is what you edit and rebuild
│   ├── AndroidManifest.xml   readable manifest (permissions, activities, theme)
│   ├── apktool.yml           rebuild metadata (sdk versions, compression rules)
│   ├── res/                  834 decoded resources: layouts, strings, colors, drawables
│   └── smali/                bytecode as smali (the app's "assembly")
├── 02-java-source/           jadx output — read-only reference, closest thing to source
│   ├── sources/com/fildzah/  the app's own code, all ~40 classes
│   └── sources/androidx|com|org/  decompiled libraries (ignore)
├── 03-android-studio/        experimental Gradle skeleton to open in Android Studio
├── 04-docs/                  app map, backend API, build guide, next steps
└── tools/                    build scripts + signing keystore (JDK/apktool/jadx
    installs are gitignored; see 04-docs/03-build-and-sign.md)
```

The original APK is not tracked — `01-rebuildable-project/` is the full decoded
source of truth, and rebuilt APKs land in `build/` (gitignored) via `./tools/build.sh`.

## Quick start

```sh
cd ~/Documents/DimasakinChef-V2
./tools/build.sh
```

Output: `build/DimasakinChef-V2-mod.apk`

```sh
adb install -r build/DimasakinChef-V2-mod.apk
```

## Where to edit what

| You want to change | Edit this | Notes |
| --- | --- | --- |
| App name, all visible text | `01-rebuildable-project/res/values/strings.xml` | safest first edit |
| Colors, theme, dark mode | `res/values/colors.xml`, `res/values/styles.xml` | |
| A screen's layout | `res/layout/activity_*.xml` | plain XML, no build step needed to preview |
| Images, logo, icons | `res/drawable*/`, `res/mipmap*` | keep the same filenames |
| Screen behaviour, API calls | `02-java-source` (to read) → `smali/**/*.smali` (to change) | smali is verbose; read the Java first |
| SDK levels, permissions | `apktool.yml`, `AndroidManifest.xml` | |

## Non-negotiable limits

1. **The backend is gone.** All 9 endpoints point at private LAN IPs
   (`172.16.8.197`, `192.168.1.16`, `192.168.1.14`) from the original dev machine.
   Login, orders, menus and chef data will all fail until a server answers those paths.
   See `04-docs/02-backend-api.md`.
2. **The signing key is new.** The original developer keystore is not inside the APK.
   The rebuilt APK therefore cannot upgrade an installed copy — uninstall the old one
   first (`INSTALL_FAILED_UPDATE_INCOMPATIBLE`). It also can never be published as an
   update to the store version.
3. **`smali` is not source.** The Java in `02-java-source` is decompiled reference
   quality: readable, not guaranteed to compile. Edit through smali, or rebuild the
   app properly in Android Studio (`03-android-studio`, still needs work).
4. **targetSdk 31** is below current Play Store requirements, so this is a
   local/side-load build, not a publishable one.

## Read next

- `04-docs/01-app-map.md` — every screen, layout and class
- `04-docs/02-backend-api.md` — the 9 endpoints and how to bring them back
- `04-docs/03-build-and-sign.md` — full command reference and error fixes
- `04-docs/04-next-steps.md` — what to fix first, and how this feeds the portfolio
