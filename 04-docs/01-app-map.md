# App map — screens, layouts, classes

Source of truth: `01-rebuildable-project/AndroidManifest.xml`,
`01-rebuildable-project/res/layout/`, and
`02-java-source/sources/com/fildzah/apk/dimasakinchef/`.

## Entry point

`Splashscreen` is the only `LAUNCHER` activity. It shows a logo, then routes to
`MainActivity` (or `LoginActivity` depending on the stored session).

## Activities → layouts

| Activity | Layout | Role |
| --- | --- | --- |
| `Splashscreen` | `activity_splashscreen` | launcher |
| `MainActivity` | `activity_main` | home / menu entry |
| `LoginActivity` | `activity_login` | login for customer + chef (branches on response) |
| `Register` | `activity_register` | account creation |
| `Kategorimenu` | `activity_kategorimenu` | menu categories |
| `Detailkategori` | `activity_detailkategori` | dishes in a category |
| `Detailpesanan` | `activity_detailpesanan` | order detail |
| `Showbahan` | `activity_showbahan` | ingredients list |
| `Testcheck` | `showbahan` | duplicate screen, reuses the layout |
| `Chef.Dashboardchef` | `activity_dashboardchef` | chef's incoming orders |
| `Chef.JarakActivity` | `activity_jarak` | distance between chef and customer |
| `Showchef` | `activity_showchef` | chef list |
| `Showdata_admin` | `content_main` | admin data browser |
| `Adddata` | `activity_adddata` | admin add record |
| `fragment` | `activity_fragment` | demo of fragment hosting |
| `test.Fragmentcustom` | `activity_fragmentcustom` | demo fragment |
| `test.tampilanActivity` | `activity_tampilan` | scratch/test screen |
| `Dummyapps.Logindummy` | `activity_logindummy` | tutorial login (dead code) |
| `Dummyapps.CRUD.ListActivity` | `activity_list` | tutorial CRUD list (dead code) |
| `Dummyapps.CRUD.InsertActivity` | `activity_insert` | tutorial CRUD insert (dead code) |
| `Dummyapps.CRUD.UpdateActivity` | `activity_update` | tutorial CRUD update (dead code) |
| `Dummyapps.fragmentdumy` | `activity_fragment` | tutorial fragment (dead code) |

Layouts with no live activity — leftovers worth deleting: `activity_dashboard.xml`,
`activity_dashboarddumy.xml`, `activity_history.xml`, `activity_pilihbahan.xml`,
`activity_testcheck.xml`, `custom_dialog.xml`, `detail.xml`, `list.xml`,
`indicator_layout.xml`.

## Support code (the actually interesting part)

| Class | Responsibility |
| --- | --- |
| `Service.AppController` | `Application` subclass, owns the Volley `RequestQueue` singleton |
| `Service.RequestHandler` | builds and posts requests, returns JSON |
| `Service.HttpParse` | parses responses into `JSONObject` / `JSONArray` |
| `MySingleton` | second Volley queue (duplicated logic, merge these) |
| `test.SharedPrefrencesHelper` | session storage, keys `nama` and `email` |
| `test.AndyUtils` | misc helpers copied from a StackOverflow-era library |
| `test.HttpRequest` / `test.ParseContent` | parallel HTTP helpers (third implementation) |
| `test.CustomBottomNavigationView1` | bottom nav |
| `Chef.GetLocation` | GPS / last known location |
| `Chef.JarakActivity` | straight-line distance chef ↔ customer |
| `Model.Menumodel`, `Model.Modelpesanan`, `Model.Modeldata`, `Model.Profilemodel` | plain data holders |
| `Adapter.Adaptermenu`, `Adapter.Adapterpesanan`, `Adapter.Adapterbahan`, `Adapter.AdapterList`, `Adapter.AdapterProfile` | `RecyclerView` adapters |

## Session flow (as recovered)

1. `LoginActivity` posts credentials to `login.php`.
2. Response carries `id` + `nama`.
3. On a chef login it also writes `role = "Chef"`, which is what routes the user to
   `Chef.Dashboardchef` instead of the customer home.
4. `SharedPreferences` keys in use: `id`, `nama`, `email`, `role`.

That role string is the only authorization signal in the app. It is client-side only —
worth fixing if this ever talks to a real server again.

## Manifest notes

- Permissions: `INTERNET`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`,
  `ACCESS_NETWORK_STATE`, `READ/WRITE_EXTERNAL_STORAGE`.
- 19 of 22 activities are `android:exported="true"`, including admin CRUD screens.
  Nothing enforces that a user is logged in before opening them.
- `android:usesCleartextTraffic` is effectively on via
  `res/xml/network_security_config.xml`, which is why plain HTTP works.
- Theme: `@style/AppTheme`, Material Components (v1, not Material 3).
