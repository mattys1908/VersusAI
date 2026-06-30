-- VersusAI Phase 1 schema: characters table + search indexes + RLS

CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE TABLE IF NOT EXISTS characters (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    universe TEXT NOT NULL,
    version_type TEXT NOT NULL CHECK (version_type IN ('composite', 'specific')),
    version_label TEXT,
    stats JSONB,
    image_url TEXT,
    search_aliases TEXT[] DEFAULT '{}',
    external_id TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_characters_name_trgm
    ON characters USING gin (name gin_trgm_ops);

CREATE INDEX IF NOT EXISTS idx_characters_aliases
    ON characters USING gin (search_aliases);

CREATE INDEX IF NOT EXISTS idx_characters_name_universe
    ON characters (name, universe);

ALTER TABLE characters ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public read characters" ON characters;
CREATE POLICY "Public read characters"
    ON characters
    FOR SELECT
    USING (true);
