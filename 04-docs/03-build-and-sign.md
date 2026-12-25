# Build and sign

Every command below was run on this machine and worked. Nothing needs to be installed.

## One command

```sh
cd ~/Documents/DimasakinChef-V2
./tools/build.sh
```

That runs three steps: `apktool b` → `apksigner sign` → `apksigner verify`.
Output: `build/DimasakinChef-V2-mod.apk`.

## What the script runs, step by step

```sh
. ./tools/env.sh                     # sets JAVA_HOME, tool paths, keystore paths

# 1. compile smali + resources into an APK
"$JAVA" -jar "$APKTOOL" b 01-rebuildable-project -o build/unsigned.apk

# 2. sign it (v1 + v2 schemes, required because targetSdk is 31)
"$JAVA" -jar "$APKSIGNER" sign \
  --ks tools/keys/dimasakin.keystore --ks-pass pass:dimasakin \
  --key-pass pass:dimasakin --ks-key-alias dimasakin \
  --out build/DimasakinChef-V2-mod.apk build/unsigned.apk

# 3. prove the signature
"$JAVA" -jar "$APKSIGNER" verify --print-certs build/DimasakinChef-V2-mod.apk
```

## Install on a phone

```sh
adb install -r build/DimasakinChef-V2-mod.apk
```

No `adb` on this machine and no Android SDK — plug the phone in and use
`adb` from Android Studio, or copy the APK to the device and tap it
(allow "install unknown apps" for your file manager).

## Signing key

`tools/keys/dimasakin.keystore` — alias `dimasakin`, store and key password `dimasakin`,
valid 10,000 days, self-signed.

This is a **new** key, not the original developer's. Consequences:

- `adb install -r` over an older install fails with
  `INSTALL_FAILED_UPDATE_INCOMPATIBLE` → uninstall the old app first.
- Nothing signed here can ever be published as an update to an existing store listing.
- Keep this keystore file. If you lose it, every future build is a different app
  identity and users have to uninstall to update.

## Regenerating things

| Task | Command |
| --- | --- |
| Re-decode original APK (destroys edits) | `./tools/decode-apk.sh` — needs the original APK back in `00-original-apk/` (not tracked in the repo) |
| Re-decode into fresh Java sources | `./tools/decompile-java.sh` → `02-java-source-rerun/` |
| Fresh keystore | `"$JAVA_HOME/bin/keytool" -genkeypair -keystore tools/keys/dimasakin.keystore -alias dimasakin -keyalg RSA -keysize 2048 -validity 10000` |

## Errors you will actually hit

| Message | Cause | Fix |
| --- | --- | --- |
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | different signing key | uninstall old app |
| `INSTALL_FAILED_OLDER_SDK` | device below API 21 | use a newer device/emulator |
| `apktool: could not find resources` | you edited `res/values/public.xml` | restore it or re-decode |
| Arabic/unicode build error after renaming files | unicode filenames | keep ASCII names in `res/` |
| App installs but a screen crashes | smali edit broke a register or type | `adb logcat | grep fildzah`, re-check the edit |
| Nothing loads, spinners forever | dead backend IPs | see `02-backend-api.md` |
| `strictly verify: resources.arsc must be uncompressed/aligned` | hand-zipped APK | use `./tools/build.sh`, which keeps it stored + 4-byte aligned |

## Tool inventory (in `tools/`)

| Item | Version | Source |
| --- | --- | --- |
| JDK | Temurin 17.0.21.1+2 | installed into `tools/jdk/` by `install-jdk` |
| apktool | 2.9.3 | `@postar/apktool-node` npm package |
| apksigner | build-tools build | same npm package |
| jadx | 1.1.0 | `@mishguru/jadx-node` npm package |

All four are self-contained under `tools/`, so this folder is portable: copy
`DimasakinChef-V2` to another Mac and `./tools/build.sh` still works. Note the
Git repo only carries the scripts and `tools/keys/` — after cloning elsewhere,
reinstall the JDK/apktool/apksigner/jadx into `tools/` (gitignored) before
running a build.
