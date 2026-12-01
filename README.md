# StreamFlix — GitHub-compatible owner edition

Static HTML/CSS/JS frontend with Supabase Auth, Postgres RLS and thumbnail storage. This is a recreation, not an exact Floot export.

## Setup
1. Create a Supabase project. In Authentication > Users, manually create your owner email/password and copy its user UUID. Disable public signups in Authentication settings.
2. In setup.sql replace every OWNER_UUID with that UUID. Run the SQL once in the Supabase SQL Editor.
3. Edit config.js: set url to your project URL, key to the public publishable or anon key (NEVER service_role or secret key), and ownerId to the owner UUID.
4. Upload index.html, style.css, app.js and config.js to a GitHub repository. Enable Pages from main / root, or use Cloudflare Pages for commercial hosting. GitHub Pages restricts commercial hosting.
5. Open the site, click Owner login, enter your credentials, then Studio. Add authorized embed codes or direct HTTPS MP4 URLs and choose a thumbnail file. Save. Viewers see published content after refresh.

## Notes
Without configuration, only the sample catalog is shown. Watchlists are local. Catalog and ad settings are shared; database RLS, not the UI, enforces owner access. Thumbnails are public and limited to 2 MB. Removed thumbnails remain in storage; clean up manually in Supabase. Provider embeds may be blocked. Ads are placeholders, not revenue integration. No movie files are included. Use only licensed content. Supabase setup and live playback require testing in your own project.
