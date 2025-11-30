# WavePredictz - Next.js Backend (Supabase + Prisma)

This repo contains a Next.js app (app router) implementing API routes for WavePredictz,
a sports prediction platform. It uses Supabase Postgres as the database and Prisma as ORM.

## Quick start
1. Copy `.env.example` or create `.env` with DATABASE_URL and Supabase keys.
2. npm install
3. npx prisma generate
4. npx prisma migrate dev --name init
5. npm run dev

## Endpoints
- GET /api/matches
- GET /api/matches/:id
- GET /api/predictions/match/:id
- POST /api/predictions/submit
- POST /api/predictions/feedback/:id
- GET /api/stats/form/:teamId
- GET /api/stats/injuries/:teamId
- GET /api/stats/h2h/:home/:away
- POST /api/reflection/process
- POST /api/ai/confidence-calibration
