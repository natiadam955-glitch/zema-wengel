# Zema Wengel

A cross-platform app for Ethiopian Orthodox Tewahedo Zema, Mezmur, Qine, and spiritual learning. The Flutter app includes a localized dark interface, a calculated Ethiopian Orthodox calendar, and an audio-studio submission flow.

## Project status

**Early MVP — not production-ready.** Library, Scripture, Studio, and Calendar are available in the app. The calendar calculates dates locally; studio submissions require a separately deployed backend. Authentication, catalog services, licensed Bible/prayer text, subscriptions, and native audio processing are not yet included.

The interface supports English, Amharic, Tigrigna, and Afaan Oromoo. Read [the Studio backend contract](docs/studio-backend-contract.md) before configuring audio submissions. The app does not include or automatically generate liturgical lyrics or melodies.

## Run the Flutter app

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

The app uses Flutter Material widgets, `file_picker` for user-selected audio, and `http` for the optional Studio backend request.

## Android APK

The GitHub Actions workflow builds an installable debug APK for the app and uploads it as the `zema-wengel-debug-apk` artifact. See the [Android APK build and installation guide](docs/android-apk-installation.md) for download, sideloading, and ADB instructions.

## Architecture and plan

- [Architecture, schema overview, folder structure, audio design, and roadmap](docs/architecture.md)
- [PostgreSQL starter schema](database/schema.sql)

## Product principles

- Keep the product focused on Ethiopian Orthodox Tewahedo traditions and respectful presentation.
- Treat liturgical texts and recordings as licensed content; do not bundle unverified or unauthorized works.
- AI features may assist with user-created recordings or backing tracks, but must not generate complete songs, theological lyrics, or melodies automatically.
- Keep guest access possible for public content; require accounts only for sync and account-specific features.
- Build accessibility, localization, privacy, and content attribution into the foundation rather than as afterthoughts.

## Next step

Start with the Library and Studio interaction prototype, validate the content rights and theological review workflow, then add accounts and a small authorized content catalog before building the production audio engine.
