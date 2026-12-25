# Next steps — what to fix first

Ordered by "value per hour". Everything here is based on what the bytecode actually
does, not on what the README of the original project claimed.

## 1. Make it run again (blocking, ~2–4 hours)

Nothing in the app works without a server. Pick one:

- **Offline demo** (recommended first): ship menu/chef/bahan data as `res/raw/*.json`
  and let ordering write to `SharedPreferences` or Room. No server, works on any
  phone, and it finally becomes demo-able — which is the only thing that matters for a
  portfolio.
- **Thin API**: Next.js route handlers on Vercel + Supabase. Same JSON shapes, so the
  smali change is just the base URL.

## 2. Kill the nine hardcoded IPs (~1 hour)

`grep -rn "dimasakin_chef" 01-rebuildable-project/smali/com/fildzah` → 9 hits across 3
different hosts. Collapse them into one base-URL constant in
`Service.RequestHandler` before touching anything else. This is the difference between
"works on my laptop" and "works".

## 3. Delete the tutorial code (~1 hour, big readability win)

`com.fildzah.apk.dimasakinchef.Dummyapps.**` is copy-pasted CRUD scaffolding that is
still registered in the manifest. Removing it (activities + 4 layouts + adapters) drops
~20% of the app's surface and makes the remaining code look intentional.

Three separate HTTP helper implementations also exist (`Service.RequestHandler`,
`test.HttpRequest`, `MySingleton`). One of them is doing the real work; the others are
copies. Merging them is the single most obvious "this developer understands the code"
change.

## 4. Fix the authorization hole (~half a day)

- 19 of 22 activities are `exported="true"`, including admin CRUD.
- Login writes `role = "Chef"` into `SharedPreferences` and nothing else checks it.

Any app on the device can launch `Adddata` and `Showdata_admin` directly. Fine for a
campus demo, not fine if it ever gets a real backend.

## 5. Modernize the platform floor (~1 day)

- `targetSdk 31` → needs 34/35 for Play Store today.
- Android 13+ wants `POST_NOTIFICATIONS`, and `READ/WRITE_EXTERNAL_STORAGE` is
  deprecated → use scoped storage / `MediaStore`.
- Material Components v1 → Material 3.

## 6. Then — and only then — redesign the UI

The layouts are stock Material 1: white cards, default blue accents, `LinearLayout`
stacks. This is where your actual strength (UI/UX) turns into a portfolio story, and
it is much stronger as a **before/after** than as a "look at my app":

1. The original APK is no longer kept on disk — `01-rebuildable-project/` preserves
   everything decoded from it; treat that tree as the untouched reference.
2. Record 20 seconds of the original screens.
3. Rebuild the flows that matter (order → chef accepts → distance) with Material 3,
   proper empty/loading/error states, and one signature interaction.
4. Show the two side by side in a case study, with the decisions and the rejected
   alternatives — see `04-docs/01-app-map.md` for the full screen inventory.

The honest headline for that case study writes itself: *"My first app, taken apart and
rebuilt"* — decompiled with apktool, backend replaced, UI redesigned. That is a much
better story than any greenfield side project, because almost nobody shows their own
beginner work again.

## What this project proves today

- You shipped a real, multi-role Android app at the start of your UI/UX self-study.
- It had a genuine architecture (Application-scoped networking, models, adapters) —
  messy, duplicated, but structured.
- The business idea (chef marketplace with distance-based matching, priced by food
  tier) was already modeled in a financial sheet before any code existed.
