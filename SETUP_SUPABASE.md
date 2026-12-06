# Drums by Sumit — Cloud Practice Library setup

This package adds a private admin upload panel and a cloud-backed Practice Library to the existing single-page website. The original black-and-gold design, existing practice sheet, and in-page navigation are retained.

## What is included
- `index_cloud_admin.html` — updated website with Practice Library and Admin Login.
- `supabase_setup.sql` — database, storage bucket, and Row Level Security policies.

## One-time setup required (Supabase)
1. Create a project at https://supabase.com/ (free tier may be enough to start).
2. In the project, open **SQL Editor**, paste all of `supabase_setup.sql`, and run it.
3. In **Project Settings → API**, copy the Project URL and the anon/publishable key.
4. Open `index_cloud_admin.html` and find `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_OR_PUBLISHABLE_KEY`. Replace those two placeholders with your Project URL and anon/publishable key. The anon/publishable key is designed for browser use; NEVER use a `service_role` or secret key in HTML.
5. In Supabase **Authentication → Providers / Sign-in**, disable public email sign-ups. Then go to **Authentication → Users** and create your own admin user with email/password. Do not share this login.
6. Upload `index_cloud_admin.html` to your website host, replacing the current `index.html` after keeping a backup. Keep your existing `Exercises.pdf` beside it because the original built-in rudiment sheet still uses that file.
7. Open the website, choose **Practice → Admin login**, sign in, and upload a PDF or image with a title and category. It will appear in the public Practice Library.

## Security notes
- The website contains only the Supabase anon/publishable key, not a secret key.
- The SQL policies allow public visitors to read published resources; only authenticated users can write to the catalogue or upload/delete files.
- Keep public sign-ups disabled and create admin accounts yourself. If you later add more authenticated users, the current policies grant those signed-in users admin-level upload permissions too.
- Uploaded files are publicly viewable because they are intended as student practice resources. Do not upload private/student-confidential files.
- Current upload limit in the panel and bucket is 20 MB per file.

## Important
The integration code is in place, but live cloud uploads will not work until you create the Supabase project, run the SQL, and add the project URL and anon/publishable key. I cannot create or access a Supabase project on your behalf without your account setup.
