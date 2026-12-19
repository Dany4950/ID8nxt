# Field Visits

Offline-first Flutter app for recording shop visits. Visits are written to local GetStorage immediately, restored on restart, and show a per-visit sync state. Sync uses a local fake endpoint with intermittent failures; tap a pending visit or the sync icon to retry.

<img width="309" height="603" alt="Screenshot 2026-12-19 at 3 43 58 PM" src="https://github.com/user-attachments/assets/924453b2-46ca-40c7-b59d-dc9681b82a8b" />


## Run

Install Flutter, then from this directory:

```sh
flutter pub get
flutter run
```

## Structure

`lib/features/visits` contains the visits model, repository, GetX controller, binding, and screens. The repository is the seam to replace with a real API.

## Next

Replace the simulated endpoint with an authenticated API and durable retry scheduling, then add automated tests for persistence and retry behavior. The fake endpoint is intentionally local and is not a real server sync.
