# DREAM HOUSE — Supabase-connected edition

## What's changed
- Keeps the existing DREAM HOUSE interface, property forms, client screens, imported catalogue, and PDF engine.
- Replaces the demo `admin / 112203` login with Supabase email/password authentication.
- Loads properties and clients from Supabase after sign-in.
- Saves property and client records to Supabase; keeps a local browser backup.
- Uploads property photos and sketches to the `dh-property-images` Storage bucket.
- Keeps the existing record fields in JSON so the current detailed property forms are not lost.

## One-time setup

### 1) Create the database tables and image bucket
1. Open your Supabase project.
2. Open **SQL Editor** and choose **New query**.
3. Open `supabase.sql` from this ZIP, copy all its contents, and paste them into SQL Editor.
4. Press **Run** once. The script creates `dh_properties`, `dh_clients`, and the `dh-property-images` bucket.
5. In Supabase, open **Authentication → Settings** and turn off public sign-ups. Create/invite any staff accounts yourself from the dashboard. Only authenticated accounts can access the database tables and upload images.

### 2) Add the public browser key
1. In Supabase open **Project Settings → API Keys**.
2. Copy the **Publishable key** (or legacy `anon` public key). Do not copy a `service_role` or Secret key.
3. Open `supabase-config.js` in the GitHub repository.
4. Replace `PASTE_YOUR_SUPABASE_PUBLISHABLE_KEY_HERE` with the public key, keeping the quote marks.
5. Keep the project URL already in that file unchanged.

Example format:
`anonKey: 'sb_publishable_...'`

### 3) Upload to GitHub
Upload all files in this folder to the repository root, including the new `supabase-config.js`. Keep the files together:
- `index.html`
- `styles.css`
- `app.js`
- `pdf-engine.js`
- `imported-data.js`
- `dream-house-villa-banner.jpg`
- `supabase.sql`
- `supabase-config.js`

Then wait for GitHub Pages to redeploy and open the site.

### 4) First sign-in and data migration
1. Sign in using the email and password of the user you created in **Supabase → Authentication → Users**.
2. If the new Supabase tables are empty, the app uploads the current browser catalogue (including the bundled imported catalogue) to Supabase on first successful sign-in.
3. After that, property/client changes are saved to Supabase and remain available across devices when signing in with an authorized account.

## Security notes
- Never put a `service_role` or Secret key in `supabase-config.js`; it is a public browser file.
- The SQL policies allow authenticated Supabase users. Disable public sign-ups and only create/invite accounts for people who should access office data.
- Property photos are served from a public Storage bucket so they can appear in property brochures. Client records remain behind authenticated table policies.
- The old hard-coded demo login has been removed.

## Important migration note
If you have property records only in the old website's localStorage, they are uploaded from that same browser the first time you sign in to the new version and the cloud tables are empty. Open the new site in the same browser/device that holds those old records for that first migration. Do not clear browser data before migration.
