# Dailycover: setup in 15 minutes (free)

## 1. Create the database (Supabase free plan)
1. Go to supabase.com, create a project.
2. SQL Editor > New query > paste all of `schema.sql` > Run.
3. Authentication > Users > Add user. Enter your email and a strong password. This is your admin login.
4. Authentication > Sign In / Providers > turn off "Allow new users to sign up" so nobody else can become an admin.
5. Project Settings > API. Copy the Project URL and the anon public key.

## 2. Connect the site
Open `index.html` and replace the two lines near the top:
`SUPABASE_URL` and `SUPABASE_ANON_KEY`.
The anon key is safe to publish. The database rules in `schema.sql` stop visitors from changing anything.

## 3. Put it online (pick one, all free)
- Netlify: app.netlify.com/drop, drag the `discovery-zero` folder in.
- Cloudflare Pages: create a project, choose direct upload, upload the folder.
- GitHub Pages: upload the files to a repo, then Settings > Pages.

## 4. Use it
Open your site, click Admin, sign in, and add categories, posts, pages, gallery pictures, announcements and ads from the sidebar.
Add a custom domain later in the host's Domains settings.

## Not included yet
- Phone push notifications: announcements show as a site banner. For real push, add OneSignal (free tier).
- Google AdSense: ads are your own banners for now. AdSense needs an approved domain first.

## Upload to GitHub (step by step)
1. Create a free account at github.com and sign in.
2. Click the + at the top right > New repository. Name it `dailycover`, keep it Public, click Create repository.
3. On the new page click "uploading an existing file".
4. Drag in `index.html`, `schema.sql` and `README.md` (the files, not the folder).
5. Click Commit changes.
6. Go to Settings > Pages. Under Branch choose `main` and `/ (root)`, then Save.
7. After about a minute your site is live at `https://YOUR-USERNAME.github.io/dailycover`.
8. To update the site later: open the file on GitHub, click the pencil icon, edit, commit.
Make sure you pasted your Supabase URL and key into `index.html` BEFORE step 4.

## Checking engagement
Add a free analytics tool. Cloudflare Web Analytics or Google Analytics 4 both give a small code snippet. Paste it on the line right after `<title>Dailycover</title>` in `index.html`, then re-upload. You will see visitors, countries, top posts and traffic sources.

## Selling ads manually
Add each advertiser in Admin > Ads: title, their https link, a banner image, and start and end dates. The Ads list shows views, clicks and click rate for each ad. After updating, re-run the new `schema.sql` in Supabase (safe to run again). Agree a price per week with them, take payment by bank transfer or a Paystack payment link, and remove the ad in the Ads list when the period ends.

## Hidden admin login
The Admin button is hidden from visitors. Sign in at `https://YOUR-USERNAME.github.io/dailycovers/#login`.

## Put it on your phone's home screen
Open your site in Safari, tap Share, then Add to Home Screen. Upload `index.html`, `manifest.json`, `icon.png` and `schema.sql` to GitHub. Run the updated `schema.sql` again in Supabase (adds reader likes).

## Reader features
Readers can like, save (kept on their own phone, see Saved in the menu), and share every post.
