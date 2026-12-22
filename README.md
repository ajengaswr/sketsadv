# Sketsa Advance

Team app for training reminders, the follow-up pipeline, and shared completion status. Anyone with the public URL can open it without signing in.

## Shared data and access

The training schedule and pipeline are app content in `index.html`. Reminder completion status is stored in Supabase and synced to open app sessions in real time. GitHub stores and publishes the app code; it is not the database.

1. Create a Supabase project on the Free plan.
2. In **SQL Editor**, run [`supabase/schema.sql`](supabase/schema.sql).
3. Run the SQL script again after edits to the policies. The policies allow anonymous browser sessions to read and update completion statuses, so anyone with the public app URL can change them.
5. Copy the project URL and the publishable key (or legacy anon key) from **Project Settings → API**. Do not use or share the `service_role` / secret key.
6. In the GitHub repo, open **Settings → Secrets and variables → Actions → Variables** and add `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`.
7. Push to `main` or run **Deploy Sketsa Advance** under **Actions**. The workflow writes the public client config into the published site.

The browser uses the publishable/anon key, protected by database Row Level Security. The app data is intentionally public for easy access; do not store sensitive information in this table. Do not add a service-role key to the repository or browser app.

## Update the app

Edit `index.html` and push the changes to `main`. GitHub Actions publishes each push to GitHub Pages. Future task or training schedule edits are reflected for all teammates after deploy; checked-off status stays in the shared Supabase database.

## Local preview

For a local preview before Supabase is configured, copy `supabase-config.example.js` to `supabase-config.js` and enter the project URL and publishable/anon key. The local config is ignored by Git.
