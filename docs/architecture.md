# Architecture and development plan

## Recommended stack

- **Client:** Flutter/Dart, one shared codebase for iOS, Android, and web. Keep platform-specific audio code behind a Dart interface and native plugins.
- **API:** FastAPI (Python) or NestJS (TypeScript). Choose one before production; this scaffold does not assume either.
- **Primary database:** PostgreSQL. Use SQLite on-device for explicitly downloaded/authorized content and user preferences.
- **Identity/sync:** Firebase Authentication and FCM are reasonable early options; validate data residency and privacy requirements before launch.
- **Media:** Private object storage (S3-compatible or Google Cloud Storage) with short-lived signed URLs, metadata records, and explicit rights/territory windows.
- **Audio:** Flutter UI with platform audio backends (AVAudioEngine on Apple platforms and Oboe/AAudio on Android), accessed through a narrow plugin/API boundary.

Avoid using Firebase and a custom backend as competing sources of truth. Let the API/PostgreSQL own product data; use Firebase for identity and push notifications only if chosen.

## Suggested PostgreSQL entities and relationships

The initial SQL file includes a deliberately small, extensible foundation:

- `users` — app profile and role; external identity credentials should remain with the identity provider.
- `artists`, `albums`, `tracks`, `track_rights` — catalog metadata and rights/availability windows. Track files belong in private object storage, not PostgreSQL.
- `playlists`, `playlist_tracks`, `favorites` — user library and ordering.
- `lyrics`, `lyric_verses`, `scripture_references` — versioned lyrics and optional Bible references; record language and review state.
- `bible_books`, `bible_passages` — licensed/approved scripture metadata and text. Do not populate until a suitable text license and theological review are confirmed.
- `prayer_entries`, `calendar_events` — approved prayer/calendar content with calendar tradition and locale metadata.
- `studio_projects`, `studio_tracks`, `studio_regions` — project/session metadata and non-destructive edit regions. Audio assets live in object storage.
- `reports`, `moderation_actions` — user reports and an auditable moderation trail.
- `purchases`, `subscriptions` — provider transaction references and entitlement state; never store payment card data.

For production, add row-level authorization in the API, audit logging, retention/deletion workflows, backups, and migrations. Keep user-owned records keyed by `user_id`. Public content should have publication/review status and attribution. Store timestamps in UTC.

## Flutter folder structure

```text
lib/
  main.dart
  app/
    app.dart                 # MaterialApp, theme, navigation, localization setup
    router.dart
  core/
    accessibility/
    audio/                   # AudioEngine interface, models, state
    config/
    database/                # SQLite adapters and migrations
    errors/
    networking/
    theme/
    widgets/
  features/
    onboarding/
    library/                 # catalog, search, playlists, player
    scripture/               # licensed Bible and verse lookup
    prayers/                 # Agpeya and daily prayer experiences
    calendar/                # fasting and feast calendar
    studio/                  # projects, tracks, regions, effects UI
    community/               # reporting and moderation-safe interaction
    account/
    admin/                   # preferably a separate web application
  l10n/
assets/
  images/
  fonts/
test/
integration_test/
```

Prefer feature modules with their own presentation, domain, and data layers as complexity grows. Keep the current `main.dart` as a prototype only; split it before adding real services.

## Initial audio recording engine architecture

1. Define a platform-neutral `AudioEngine` contract: request permissions, enumerate/select input and output, configure sample rate/buffer, create session, record, monitor, stop, render/export, and report latency/errors.
2. Implement an adapter per platform. Use AVAudioEngine on iOS/macOS; use Oboe/AAudio on Android. Use a Flutter platform channel or maintained, audited plugin to call native code. Web needs a separate Web Audio implementation and browser capability checks.
3. Keep real-time audio callbacks native and allocation-free. Do not send sample buffers across Dart channels. Send only transport state, meters, and errors to the UI.
4. Store a project as tempo/meter, track settings, and non-destructive region references. Record takes as temporary local files, finalize atomically, then persist metadata to SQLite.
5. Add monitoring and effects incrementally: input monitor first, then metronome/click, then a small real-time effect chain. Effects must have bypass and safe defaults. Export should render offline where possible.
6. Test device latency, interruptions, route changes (Bluetooth/headphones/interfaces), permissions, storage exhaustion, and backgrounding on physical devices. Bluetooth monitoring is commonly high latency; clearly disclose this and favor wired interfaces for recording.
7. Upload/sync only after user consent. Encrypt transport, use private object storage, and implement resumable uploads and deletion.

Start with a single-track recorder and playback. Do not promise “latency-free” monitoring across all devices; measure and communicate realistic latency.

## Development roadmap

### Phase 0 — Product and rights validation
- Confirm app name, supported platforms, languages, and initial audience.
- Identify licensed Bible/prayer/calendar sources and rights for each recording, lyric, and image.
- Establish a theological review process, accessibility requirements, privacy model, and abuse-report handling.

### Phase 1 — MVP prototype
- Build navigation, onboarding, responsive layouts, theme switching, and accessibility text scaling.
- Add a small, approved catalog with attribution; implement search, detail, playback, and playlists.
- Add a Scripture lookup prototype only with approved/licensed text; support Amharic/Ge'ez font rendering.
- Add a single-track local recorder proof-of-concept behind the `AudioEngine` interface.

### Phase 2 — Private beta
- Add guest mode, account sign-in, sync, local SQLite downloads, background playback, and lock-screen controls.
- Add content administration and review/publish workflows, rights expiry enforcement, reporting, and audit records.
- Pilot one platform and a limited language/content set; run device compatibility and accessibility testing.

### Phase 3 — Studio and community
- Add multi-track recording after measuring native performance, then editing, undo, metronome, and offline export.
- Add selected effects and user-controlled assistive AI features only after privacy/consent review. Never auto-write liturgical lyrics or melodies or generate complete songs.
- Add moderated comments/follows only with trained moderators, report queues, rate limits, and documented escalation.

### Phase 4 — Commercial release
- Integrate store subscriptions and album purchases using platform-compliant billing; verify entitlements server-side.
- Complete legal/privacy review, GDPR request/deletion flows, security testing, backups, observability, and support workflows.
- Release gradually around an appropriate feast period only when content licensing, moderation, reliability, and support are ready.

## Important scope notes

- The 81-book canon, liturgical materials, and recordings require validated sources, localization, permissions, and review; this scaffold intentionally includes no such content.
- App Store category selection is done in store-console metadata and can vary by platform; it is not an in-app setting.
- “AI backing tracks” and tuning should be opt-in, transparent, and limited to user-directed assistance. Provide a clear non-AI workflow too.
