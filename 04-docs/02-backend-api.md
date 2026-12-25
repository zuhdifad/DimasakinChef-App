# Backend API — what the app expects

The APK contains **no server code**. Every request goes to a PHP script on a machine
that was on the same LAN as the developer. Those addresses are dead now, so any screen
that loads data will hang or fail until something answers.

## Endpoints found in the bytecode

| Endpoint | Used by | Purpose |
| --- | --- | --- |
| `http://172.16.8.197/dimasakin_chef/login.php` | `LoginActivity` | customer login |
| `http://172.16.8.197/dimasakin_chef/loginchef.php` | `LoginActivity` | chef login |
| `http://172.16.8.197/dimasakin_chef/insert/pesanan.php` | `Detailpesanan` | place order |
| `http://172.16.8.197/dimasakin_chef/show/showpesanan.php` | `Chef.Dashboardchef` | chef order feed |
| `http://172.16.8.197/dimasakin_chef/show/showdata_chef.php` | `Showchef` | chef directory |
| `http://192.168.1.16/dimasakin_chef/show/showdata_menu.php` | `Kategorimenu` | menu list |
| `http://192.168.1.16/dimasakin_chef/show/showbahan_makanan.php` | `Showbahan` | ingredient list |
| `http://192.168.1.16/dimasakin_chef/insert/insertdata_menu.php` | `Adddata` | admin add menu |
| `http://192.168.1.14/dimasakin_chef/showadmin.php` | `Showdata_admin` | admin overview |

Three different host IPs across one app. That alone tells you this was assembled from
several copy-paste sessions, and it is the reason the app "worked on my laptop, not on
my phone".

## Wire format

- All calls are `POST` with form/string bodies via Volley `StringRequest`.
- Responses are parsed with `org.json` — `JSONObject` for login, `JSONArray` (or a
  `{data: [...]}` wrapper) for lists. Exact shapes must be reverse-engineered from
  `Service.HttpParse` and each adapter before writing replacements.
- No auth header, no token, no cookie. The `id` returned at login is trusted forever.

The database is MySQL: table names are implied by the script names
(`menu`, `bahan_makanan`, `pesanan`, `chef`, `user`).

## Three ways to make the app work again

**A. Rebuild the PHP backend (fastest to a working demo)**
Recreate `dimasakin_chef/` with the 9 scripts above on any PHP host, seed MySQL, then
rewrite the 9 URLs in smali. Time: half a day if you remember the schema, longer if not.

**B. Replace it with a modern API (best if this becomes a portfolio piece)**
Next.js route handlers on Vercel + Supabase/Postgres. The shapes stay JSON, so the app
keeps working with only URL changes. This also gives you the auth and RLS the original
never had.

**C. Go offline-first (best for resurrecting the demo with no server)**
Put the menu/ingredient/chef data in `res/raw/*.json` or Room, and treat ordering as a
local write. No network, no dead IPs, and the app becomes demo-able on any device —
which matters if you want to show it in a portfolio.

## How to make the switch cleanly

Right now the 9 URLs are string literals scattered inside `smali` and repeated in
`02-java-source`. Before changing anything:

1. `grep -rn "dimasakin_chef" 01-rebuildable-project/smali/com/fildzah`
2. Change one base URL constant instead of nine literals — add
   `const-string v0, "https://your-host/api/"` in one helper
   (`Service.RequestHandler` is the natural place) and build paths from it.
3. Rebuild with `./tools/build.sh`.

If you plan to add HTTPS, note the app currently relies on
`res/xml/network_security_config.xml` allowing cleartext. Remove that exception once
you move to `https://`, or Android will still allow plain HTTP everywhere.
