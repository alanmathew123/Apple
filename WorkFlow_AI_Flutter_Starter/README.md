# WorkFlow AI – Flutter starter

A Flutter MVP starter for a smart productivity platform. It includes a responsive Material 3 interface with:
- Home dashboard and sample AI daily briefing
- Task list with completion checkboxes and task creation
- Project progress cards
- Basic productivity analytics

## Run locally

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Extract this ZIP.
3. Open a terminal in the project folder.
4. Run:

```bash
flutter pub get
flutter run
```

## Important

This is a front-end starter/demo. Tasks are held in memory and reset when the app restarts. AI briefing text is illustrative, not connected to an AI service. Authentication, cloud database sync, real push notifications, meeting transcription, team collaboration and production analytics still need backend/API integration.

## Suggested next steps

- Add Firebase or Supabase authentication and persistent storage.
- Add an AI service through a secure backend (never place secret API keys in the Flutter client).
- Add Firebase Cloud Messaging for push notifications.
- Add team membership, permissions and real-time project updates.
