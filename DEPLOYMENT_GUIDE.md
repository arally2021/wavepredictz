# Deployment Guide - WavePredictz (Next.js + Supabase + Prisma)

## 1. Supabase
1. Create a Supabase project.
2. In Project Settings -> Database, copy the `Connection string` (DATABASE_URL).
3. In Project Settings -> API, copy `SUPABASE_SERVICE_ROLE_KEY` if needed.
4. (Optional) Run `SUPABASE_SCHEMA.sql` in SQL editor to create tables manually.

## 2. Environment Variables
Set these in Vercel (or locally in `.env`):
- DATABASE_URL (from Supabase)
- NEXT_PUBLIC_SUPABASE_URL (your supabase project url)
- NEXT_PUBLIC_SUPABASE_ANON_KEY (anon key)
- SUPABASE_SERVICE_ROLE_KEY (service role key - server side only)

## 3. Prisma Migrations
Locally:
```
npx prisma generate
npx prisma migrate dev --name init
```
This will apply migrations to your Supabase DB.

## 4. Seed Data
Run:
```
node prisma/seed.js
# or with ts-node if typescript: npx ts-node prisma/seed.ts
```

## 5. Run Dev
```
npm run dev
```
Visit http://localhost:3000/api/matches

## 6. Deploy to Vercel
1. Push code to GitHub.
2. Import project in Vercel.
3. Set environment variables in Vercel dashboard.
4. Deploy.

## 7. Cron / Background jobs
- Use Vercel Cron to trigger endpoints like /api/reflection/process.
- For heavy ML, use a dedicated worker (Docker, Fly.io, Render).

## 8. Production tips
- Use Supabase connection pooling.
- Use daily backups.
- Monitor logs and errors (Sentry / Logflare).
