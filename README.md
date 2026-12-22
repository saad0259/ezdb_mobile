<p align="center">
  <img src="assets/images/logo-bgless.png" alt="ezDB logo" width="150">
</p>

# ezDB Search — Mobile Application

A Flutter application for a Malaysian real-estate workflow. The client provides account and membership management, authenticated record search, billing and notifications through a cross-platform mobile interface.

**Companion repositories:** [Node.js middleware](https://github.com/saad0259/ezdb_middleware) · [Shared Flutter utilities](https://github.com/saad0259/flutter-utils)

## Overview

The project connects a mobile interface to the ezDB backend. The archived application integrates user authentication, searchable records, membership offers, payment history and push notifications. My work included Flutter feature development, API integration, and integration with the companion backend.

### Features

- Account registration, login, verification and password recovery
- Filtered record search with paginated results
- Membership offers and billing workflows
- User account and settings screens
- Push notifications via Firebase Cloud Messaging

## Architecture

```mermaid
flowchart LR
    Views[Flutter screens] --> State[Provider state]
    State --> Repos[Repository layer]
    Repos --> HTTP[Dio API client]
    HTTP --> API[ezDB Node.js middleware]
    API --> DB[(SQL Server)]
    API --> Services[Payment and messaging services]
    FCM[Firebase Cloud Messaging] --> Views
```

| Layer | Source | Purpose |
| --- | --- | --- |
| Screens | [`lib/screens/`](lib/screens/) | Login, dashboard, search, offers, billing and settings |
| State | [`lib/state/`](lib/state/) | Application state and interaction logic |
| Repositories | [`lib/repo/`](lib/repo/) | API requests, authentication, records, offers and payments |
| Models | [`lib/models/`](lib/models/) | Application and API response models |
| Notifications | [`lib/services/`](lib/services/) | Firebase messaging integration |
| Shared utilities | [`lib/flutter-utils/`](https://github.com/saad0259/flutter-utils) | Shared helpers maintained as a Git submodule |

## Technology

Flutter 3.24.1, Dart, Provider, GetIt, Dio, Firebase Cloud Messaging, Cloud Firestore and the ezDB REST service. The archived application version is `1.0.17+17`.

## Development setup

This repository retains the client implementation from 2024. Use a separate development backend and test data for local work.

1. Clone the project and its shared utility submodule:

   ```bash
   git clone --recurse-submodules https://github.com/saad0259/ezdb_mobile.git
   cd ezdb_mobile
   ```

   For an existing clone, run `git submodule update --init --recursive`.

2. Install Flutter 3.24.1 as pinned in [`.fvmrc`](.fvmrc), then install the packages:

   ```bash
   fvm install 3.24.1
   fvm flutter pub get
   ```

   A matching Flutter SDK can also be used directly in place of FVM. The archived theme helpers use Flutter 3.24-era APIs, so later SDKs can require migration.

3. Configure an appropriate Firebase development project for your target platform and run against your own authorized API instance:

   ```bash
   fvm flutter run --dart-define=EZDB_API_BASE_URL=https://your-development-api.example/api/v1
   ```

   Set `EZDB_API_BASE_URL` to the URL prefix of the configured middleware instance. The original app includes its historical service configuration for compatibility. For development, provide your own API override and Firebase configuration.

4. Run the model tests without connecting to the backend:

   ```bash
   fvm flutter test test/member_model_test.dart
   ```

## Project status

This is a portfolio archive of the original client project. The current repository documents the more complete historical development branch and retains the original Flutter code and dependency versions. Running the full application requires an authorized and configured backend, Firebase project and payment environment.
