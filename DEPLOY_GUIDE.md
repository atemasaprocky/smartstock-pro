# SmartStock Pro — Complete Arranged Package

Everything is already arranged in one folder:
- `index.html` (your `ATEMO2_2.html` wired to `/api` and `api-client.js`)
- `api-client.js`
- `netlify.toml`
- `package.json`
- `schema.sql`
- `netlify/functions/api.mjs`

## Deploy to Netlify (GitHub Connect — Recommended)
1. Create a free PostgreSQL database on **Neon** (`neon.tech`), open SQL Editor, and run `schema.sql`.
2. Push this unzipped folder to a **GitHub repository**.
3. In **Netlify**, click **Add new site → Import an existing project** and select your repo.
4. In **Site configuration → Environment variables**, add:
   - `DATABASE_URL` = your Neon connection string
   - `JWT_SECRET` = a long random secret
   - `JUMA_WEBHOOK_SECRET` = optional webhook secret
5. Trigger deploy. Test `https://<your-site>.netlify.app/api/health`.
