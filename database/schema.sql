-- PostgreSQL starter schema for Zema Wengel.
-- Apply through a migration system in real deployments; do not run manually in production.
-- Content tables are intentionally metadata-first. Store audio binaries in private object storage.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TYPE publication_state AS ENUM ('draft', 'review', 'published', 'archived');
CREATE TYPE zema_mode AS ENUM ('geez', 'ezel', 'araray', 'unspecified');
CREATE TYPE user_role AS ENUM ('member', 'moderator', 'admin');

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    auth_subject TEXT UNIQUE NOT NULL,
    display_name TEXT,
    email TEXT,
    role user_role NOT NULL DEFAULT 'member',
    preferred_locale TEXT NOT NULL DEFAULT 'en',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE artists (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    display_name TEXT NOT NULL,
    biography TEXT,
    locale TEXT,
    publication publication_state NOT NULL DEFAULT 'draft',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE albums (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    artist_id UUID REFERENCES artists(id) ON DELETE SET NULL,
    description TEXT,
    cover_object_key TEXT,
    release_date DATE,
    publication publication_state NOT NULL DEFAULT 'draft',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE tracks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    album_id UUID REFERENCES albums(id) ON DELETE SET NULL,
    artist_id UUID REFERENCES artists(id) ON DELETE SET NULL,
    title TEXT NOT NULL,
    description TEXT,
    language_code TEXT,
    mode zema_mode NOT NULL DEFAULT 'unspecified',
    rhythm TEXT,
    duration_ms INTEGER CHECK (duration_ms IS NULL OR duration_ms >= 0),
    audio_object_key TEXT,
    publication publication_state NOT NULL DEFAULT 'draft',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX tracks_publication_mode_idx ON tracks(publication, mode);

CREATE TABLE track_rights (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    track_id UUID NOT NULL REFERENCES tracks(id) ON DELETE CASCADE,
    rights_holder TEXT NOT NULL,
    license_reference TEXT,
    territories TEXT[] NOT NULL DEFAULT '{}',
    starts_at TIMESTAMPTZ,
    ends_at TIMESTAMPTZ,
    offline_allowed BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at > starts_at)
);
CREATE INDEX track_rights_track_idx ON track_rights(track_id);

CREATE TABLE playlists (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    is_public BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (user_id, title)
);

CREATE TABLE playlist_tracks (
    playlist_id UUID NOT NULL REFERENCES playlists(id) ON DELETE CASCADE,
    track_id UUID NOT NULL REFERENCES tracks(id) ON DELETE CASCADE,
    position INTEGER NOT NULL CHECK (position >= 0),
    added_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (playlist_id, track_id),
    UNIQUE (playlist_id, position)
);

CREATE TABLE favorites (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    track_id UUID NOT NULL REFERENCES tracks(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, track_id)
);

CREATE TABLE lyrics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    track_id UUID NOT NULL REFERENCES tracks(id) ON DELETE CASCADE,
    language_code TEXT NOT NULL,
    text TEXT NOT NULL,
    source_attribution TEXT,
    publication publication_state NOT NULL DEFAULT 'draft',
    reviewed_by UUID REFERENCES users(id) ON DELETE SET NULL,
    reviewed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (track_id, language_code)
);

CREATE TABLE lyric_verses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lyric_id UUID NOT NULL REFERENCES lyrics(id) ON DELETE CASCADE,
    verse_number INTEGER NOT NULL CHECK (verse_number > 0),
    text TEXT NOT NULL,
    UNIQUE (lyric_id, verse_number)
);

CREATE TABLE bible_books (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    canon_code TEXT NOT NULL,
    name TEXT NOT NULL,
    language_code TEXT NOT NULL,
    book_order INTEGER NOT NULL CHECK (book_order > 0),
    source_attribution TEXT NOT NULL,
    publication publication_state NOT NULL DEFAULT 'draft',
    UNIQUE (canon_code, language_code, book_order)
);

CREATE TABLE bible_passages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    book_id UUID NOT NULL REFERENCES bible_books(id) ON DELETE CASCADE,
    chapter INTEGER NOT NULL CHECK (chapter > 0),
    verse INTEGER NOT NULL CHECK (verse > 0),
    text TEXT NOT NULL,
    UNIQUE (book_id, chapter, verse)
);

CREATE TABLE scripture_references (
    lyric_verse_id UUID NOT NULL REFERENCES lyric_verses(id) ON DELETE CASCADE,
    bible_passage_id UUID NOT NULL REFERENCES bible_passages(id) ON DELETE CASCADE,
    PRIMARY KEY (lyric_verse_id, bible_passage_id)
);

CREATE TABLE prayer_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    language_code TEXT NOT NULL,
    tradition TEXT,
    source_attribution TEXT NOT NULL,
    publication publication_state NOT NULL DEFAULT 'draft',
    reviewed_by UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE calendar_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    calendar_system TEXT NOT NULL,
    language_code TEXT NOT NULL DEFAULT 'en',
    source_attribution TEXT NOT NULL,
    publication publication_state NOT NULL DEFAULT 'draft'
);
CREATE INDEX calendar_events_date_idx ON calendar_events(event_date);

CREATE TABLE studio_projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    tempo NUMERIC(6,2) CHECK (tempo IS NULL OR tempo > 0),
    numerator SMALLINT CHECK (numerator IS NULL OR numerator > 0),
    denominator SMALLINT CHECK (denominator IS NULL OR denominator > 0),
    sample_rate INTEGER,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE studio_tracks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID NOT NULL REFERENCES studio_projects(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    position INTEGER NOT NULL CHECK (position >= 0),
    input_config JSONB NOT NULL DEFAULT '{}',
    effects_config JSONB NOT NULL DEFAULT '{}',
    muted BOOLEAN NOT NULL DEFAULT false,
    UNIQUE (project_id, position)
);

CREATE TABLE studio_regions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    studio_track_id UUID NOT NULL REFERENCES studio_tracks(id) ON DELETE CASCADE,
    audio_object_key TEXT,
    local_asset_id TEXT,
    start_ms BIGINT NOT NULL DEFAULT 0 CHECK (start_ms >= 0),
    duration_ms BIGINT NOT NULL CHECK (duration_ms >= 0),
    trim_in_ms BIGINT NOT NULL DEFAULT 0 CHECK (trim_in_ms >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (audio_object_key IS NOT NULL OR local_asset_id IS NOT NULL)
);

CREATE TABLE reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reporter_id UUID REFERENCES users(id) ON DELETE SET NULL,
    target_type TEXT NOT NULL,
    target_id UUID NOT NULL,
    reason TEXT NOT NULL,
    details TEXT,
    status TEXT NOT NULL DEFAULT 'open',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX reports_status_created_idx ON reports(status, created_at);

CREATE TABLE moderation_actions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    report_id UUID REFERENCES reports(id) ON DELETE SET NULL,
    moderator_id UUID REFERENCES users(id) ON DELETE SET NULL,
    action TEXT NOT NULL,
    rationale TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE purchases (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    provider TEXT NOT NULL,
    provider_transaction_id TEXT NOT NULL,
    album_id UUID REFERENCES albums(id) ON DELETE SET NULL,
    status TEXT NOT NULL,
    purchased_at TIMESTAMPTZ,
    UNIQUE (provider, provider_transaction_id)
);

CREATE TABLE subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    provider TEXT NOT NULL,
    provider_subscription_id TEXT NOT NULL,
    status TEXT NOT NULL,
    period_ends_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (provider, provider_subscription_id)
);
