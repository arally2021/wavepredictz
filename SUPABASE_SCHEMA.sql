-- Supabase SQL Schema equivalent (run in Supabase SQL editor if desired)
CREATE TABLE IF NOT EXISTS "User" (
  id text primary key default gen_random_uuid(),
  email text unique not null,
  name text,
  password text not null,
  createdAt timestamptz default now()
);

CREATE TABLE IF NOT EXISTS "Team" (
  id text primary key default gen_random_uuid(),
  name text not null,
  country text
);

CREATE TABLE IF NOT EXISTS "Match" (
  id text primary key default gen_random_uuid(),
  homeTeamId text not null,
  awayTeamId text not null,
  kickoffAt timestamptz not null,
  externalId text unique,
  createdAt timestamptz default now()
);

CREATE INDEX IF NOT EXISTS match_kickoff_idx ON "Match" (kickoffAt);

CREATE TABLE IF NOT EXISTS "Prediction" (
  id text primary key default gen_random_uuid(),
  matchId text not null,
  modelVersion text not null,
  payload jsonb,
  probabilities jsonb,
  confidence float8,
  createdAt timestamptz default now()
);

CREATE TABLE IF NOT EXISTS "PredictionFeedback" (
  id text primary key default gen_random_uuid(),
  predictionId text not null,
  actualOutcome text,
  recordedAt timestamptz default now()
);

CREATE TABLE IF NOT EXISTS "Injury" (
  id text primary key default gen_random_uuid(),
  teamId text not null,
  playerRef text,
  status text,
  updatedAt timestamptz default now()
);

CREATE TABLE IF NOT EXISTS "StatsSnapshot" (
  id text primary key default gen_random_uuid(),
  teamId text not null,
  date timestamptz not null,
  metrics jsonb
);
