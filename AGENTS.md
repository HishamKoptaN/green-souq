# Green Souq project rules

Applies only to the Green Souq project (`green-souq`, `green_souq`, `green_souq_api`, `greensoouq_dash`, `green_souq_firebase`); do not change rules for other projects.

- Anything in this project implemented with Laravel (controllers, routes, models, migrations, jobs, notifications, admin CRUD, validation, storage, tests, etc.) must be converted/reimplemented using **Firebase / Supabase** instead of Laravel.
- Do not add new Laravel-only features unless the user explicitly requests it.
- Prefer **Firebase** (Firestore, Cloud Functions, Firebase Auth, FCM, Firebase Storage) for realtime, documents, auth, notifications, simple lists.
- Prefer **Supabase** (Postgres, Edge Functions, Auth, Storage, RLS) for relational data, joins, transactions, admin stats, and SQL-heavy features.
- Existing Laravel `green_souq_api` can remain only as a temporary source during migration; new work must target Firebase/Supabase.
- Keep `prod` protected; test on `dev` only unless explicitly authorized.
