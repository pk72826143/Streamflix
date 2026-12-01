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

## Upgrade existing installation: TMDB discovery
Keep your existing catalog and owner account. Run migration.sql in Supabase SQL Editor (do NOT rerun setup.sql on an existing installation). The Discover tab reads a separate paginated table; imported titles are metadata only. Use Studio to manually publish authorized playable titles. Imported records do not automatically create playable entries or episodes.

1. Obtain a TMDB API Read Access Token from your TMDB account API settings. Confirm licensing (commercial use requires permission) and add the official approved TMDB logo to the attribution area before public use.
2. In your GitHub repository, Settings > Secrets and variables > Actions, create repository secrets TMDB_READ_TOKEN, SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY (legacy service_role key from Supabase API settings). Never put these private keys in config.js or commit them. Restrict repository write access to yourself. The service role bypasses RLS and is used only in the scheduled job.
3. Upload the updated frontend files, importer.py and .github/workflows/tmdb-sync.yml, preserving the hidden .github directory. GitHub web uploads may require creating the workflow file by its full path. Existing config.js is prefilled with your supplied public configuration; verify it matches your project.
4. Actions > TMDB catalog synchronization > Run workflow. Check the log for the imported count. Schedule runs at 02:30 UTC (08:00 IST), subject to GitHub scheduling delays and inactivity rules. Up to 10,000 unique records per run, alternating movies and TV, all original languages, English metadata where available. Daily runs refresh popular titles and can add new ones; they do not delete stale titles or guarantee a complete TMDB catalog. Adult results excluded.
5. Open Discover on the deployed website. Test owner login and manual uploads separately. No API credentials were used to test live imports. For a new project run setup.sql first with owner UUID substituted.
