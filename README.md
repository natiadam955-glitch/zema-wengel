# Zema Wengel

A cross-platform starting point for Ethiopian Orthodox Tewahedo Zema, Mezmur, Qine, and spiritual learning. This repository now contains an early Flutter UI prototype, a PostgreSQL starter schema, and architecture/development guidance.

## Project status

**Early MVP scaffold — not production-ready.** The current Flutter prototype provides navigation and placeholder screens for the Library, Scripture, Studio, and Calendar. It does not yet include recorded audio, Bible/prayer text, authentication, subscriptions, cloud storage, or native audio processing.

## Run the Flutter prototype

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

The initial UI uses Flutter's built-in Material widgets and has no third-party package dependencies.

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
