# 03-android-studio — experimental

This is a **best-effort reconstruction**, not a verified build. Read the limits before
spending time here.

## What it is for

Opening the app in Android Studio so you can read and edit real Java instead of smali.
`01-rebuildable-project` is the guaranteed-correct path; this one is for comfort.

## What is real in here

- `app/src/main/AndroidManifest.xml` — from the APK, with AGP-incompatible attributes stripped
- `app/src/main/java/com/fildzah/**` — the app's own decompiled classes (jadx output)
- `app/src/main/res/**` — the decoded resources (apktool output, `public.xml` removed)
- `app/build.gradle` — dependencies inferred from the APK's `META-INF` library markers and imports

## What is not verified

- **It has never been compiled.** No Android SDK on the machine that produced it.
- Decompiled Java is readable but not compiler-clean: expect unresolved synthetics,
  odd casts, and warnings. Fixing the app package only (ignore `androidx/`, `com/google/`)
  is the realistic scope.
- Resources are apktool-decoded, which means some binary XML quirks (private resource
  names like `res/2-.webp`) survive. aapt2 accepts most of them; a few will need renaming.
- The `daimajia` image-slider dependency used by `MainActivity` lived on jcenter. If
  Gradle cannot resolve `com.daimajia.slider:library:1.1.5`, either add a jitpack
  mirror or replace that one widget with a `ViewPager2` — the rest of the app does not
  depend on it.

## If you want to go down this path

1. Install Android Studio (bundles the SDK, which this machine lacks).
2. Open this folder, let Gradle sync, and accept that it will fail on the first pass.
3. Delete `com/fildzah/**/Dummyapps/**` first — it is dead tutorial code and its
   errors are noise.
4. Fix errors package by package, starting at `Service/` (no UI dependencies there).
5. When `assembleDebug` succeeds, put your keystore in `app/build.gradle` `signingConfigs`
   and you are back to a normal Android project — no apktool needed anymore.

## Dependencies in `app/build.gradle`

| Dependency | Why |
| --- | --- |
| `androidx.appcompat`, `androidx.core` | base `AppCompatActivity` |
| `com.google.android.material` | `BottomNavigationView`, `FloatingActionButton`, theme |
| `androidx.recyclerview`, `androidx.cardview` | all list screens |
| `androidx.viewpager2` | slider host |
| `com.android.volley:volley` | every network call |
| `com.github.bumptech.glide:glide` | image loading |
| `com.daimajia.slider:library` | image slider on the home screen (jcenter-era, fragile) |
