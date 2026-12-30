# ReStock --- Build Requirements

Everything needed to build, test and run ReStock: languages, SDKs,
tools, libraries and outside services, with their versions. Behavior is
defined in `features.md`, `sync_feature.md`, `data_model.md` and
`api.md`; the stack choices in `stack.md`.

Versions were checked on 2026-12-21.

## 1. Version Rules

-   SDKs and tools (Flutter, Dart, Node.js, pnpm, PostgreSQL, Gradle,
    AGP, Kotlin, NDK) are pinned to an exact version.
-   Libraries use a caret range from the version listed here
    (`^5.12.10`) in `pubspec.yaml` and `package.json`.
-   Lockfiles are committed: `mobile/pubspec.lock` and
    `pnpm-lock.yaml`. CI installs from the lockfile only
    (`flutter pub get --enforce-lockfile`, `pnpm install
    --frozen-lockfile`).
-   An upgrade is its own commit that changes this file, the lockfile
    and CI together.
-   The first target is **Android**. iOS is deferred (see §10).

## 2. Developer Machine

| Tool               | Version                | Notes |
|--------------------|------------------------|-------|
| OS                 | Windows 11             | macOS and Linux also work for Android and server work |
| Git                | any recent             | |
| Flutter            | **3.50.3** (stable)    | bundles Dart **3.14.3** |
| JDK                | **Temurin 21** (LTS)   | used by Gradle only; set with `flutter config --jdk-dir`. Flutter 3.50.3 does not support Java 26 or newer |
| Android Studio     | current stable         | for the SDK manager and the emulator |
| Android SDK        | Platform **36**, Build-Tools 36 | |
| Android NDK        | **28.2.13676358**      | Flutter 3.50.3 default |
| Node.js            | **26.15.1** (LTS "Lithium") | |
| pnpm               | **12.30.1**            | `npm i -g pnpm@12.30.1`; also set in `package.json` `packageManager` (Corepack is no longer shipped with Node). Install scripts run only for packages allowed in `pnpm-workspace.yaml` `allowBuilds` (`argon2`, `esbuild`) |
| Docker Desktop     | 29.x                   | PostgreSQL for local runs and server tests |
| flyctl             | current                | Fly.io deploys |
| Supabase CLI       | not needed             | Supabase is used as a database only |

Current machine (2026-12-21): Flutter 3.44.6 and Node 24.19.0 must be
changed to the versions above. Flutter already uses Temurin 21.0.12.1
(through `JAVA_HOME`); the Java 27 on `PATH` is not used by Gradle.
Docker 29.7.2 is fine.

## 3. Repository Layout

One monorepo.

```
/mobile              Flutter app (Android first)
/server              Fastify API (TypeScript)
/shared/schema       sync_op.schema.json + codegen script
/.github/workflows   CI
pnpm-workspace.yaml  workspace: server, shared
package.json         root scripts, "packageManager": "pnpm@12.30.1"
```

-   Generated code is committed: `mobile/lib/gen/sync_op.dart` and
    `server/src/gen/sync_op.ts` (from quicktype), plus Drift, Riverpod,
    freezed and json_serializable output (`*.g.dart`, `*.freezed.dart`).
-   CI regenerates every one of them and fails if the result differs
    from what is committed.

## 4. Mobile App (Flutter, Android)

### 4.1 Platform

| Setting            | Value |
|--------------------|-------|
| Language           | Dart 3.14.3 (`sdk: ^3.14.0`) |
| minSdk             | **26** (Android 8.0) |
| targetSdk          | **36** |
| compileSdk         | **36** |
| Gradle             | **9.5.0** |
| Android Gradle Plugin | **9.3.1** |
| Kotlin Gradle Plugin  | **2.4.20** |
| NDK                | **28.2.13676358** |
| ABIs               | arm64-v8a, armeabi-v7a, x86_64 (shipped as one AAB; Play splits it) |

The Gradle, AGP, Kotlin and NDK values are the defaults that
`flutter create` writes with Flutter 3.50.3. Only `minSdk` is changed
(24 → 26).

### 4.2 Dependencies

| Package                 | Version    | Used for |
|-------------------------|------------|----------|
| flutter_localizations   | SDK        | Khmer and English |
| material_ui             | ^1.14.0    | Material widgets (moved out of the Flutter SDK; the Flutter 3.50 template uses it) |
| intl                    | ^0.20.3    | number and date formats; gen-l10n |
| drift                   | ^2.36.0    | local database (`app.db`, `business_<id>.db`) |
| drift_flutter           | ^0.3.1     | opens Drift files on the phone; brings in `sqlite3` 3.x, which bundles SQLite |
| path_provider           | ^2.1.7     | where the database files go |
| path                    | ^1.9.1     | building file paths |
| flutter_riverpod        | ^3.5.0     | state |
| riverpod_annotation     | ^4.0.8     | `@riverpod` providers |
| freezed_annotation      | ^3.1.0     | immutable models and states |
| json_annotation         | ^4.12.0    | JSON for API models |
| lucide_icons_flutter    | ^4.0.5     | every icon in the app (Lucide; checked 2026-12-25). Do not use `lucide_icons`: it is outdated |
| go_router               | ^18.2.1    | navigation; `StatefulShellRoute` for the 4 tabs (+ Add opens a page) |
| dio                     | ^5.11.1    | HTTP; interceptors for tokens, `X-App-Version`, `Accept-Language`, `Retry-After` |
| flutter_secure_storage  | ^11.2.0    | tokens in Keystore-backed storage, excluded from backups |
| workmanager             | ^0.10.10   | background sync (Android runs it at most every 15 minutes) |
| connectivity_plus       | ^7.3.2     | start sync when the phone comes online |
| google_sign_in          | ^7.2.0     | Google login; gives the ID token sent to `/v1/auth/google` |
| uuid                    | ^4.7.0     | UUIDv7 for records, ops and `device_id` |
| unorm_dart              | ^0.3.4     | NFC normalising for `search_text` |
| package_info_plus       | ^10.2.2    | app version for `X-App-Version` |
| device_info_plus        | ^13.3.0    | the phone's name (`name`, or `model` when empty) sent at login (checked 2026-12-25) |
| url_launcher            | ^6.3.3     | opens Terms, Privacy policy and the email app (checked 2026-12-25) |
| sentry_flutter          | ^10.9.0    | crash and error reports |

Do not add `sqlite3_flutter_libs` directly: it is marked end-of-life.
`sqlite3` 3.x bundles SQLite through build hooks.

### 4.3 Dev Dependencies

| Package              | Version   | Used for |
|----------------------|-----------|----------|
| flutter_test         | SDK       | unit and widget tests |
| integration_test     | SDK       | tests on an emulator |
| build_runner         | ^2.17.2   | runs all code generators |
| drift_dev            | ^2.36.0   | Drift code and schema migrations |
| riverpod_generator   | ^4.0.10   | provider code |
| riverpod_lint        | ^3.2.0    | Riverpod lint rules |
| freezed              | ^4.0.3    | model code |
| json_serializable    | ^6.15.2   | JSON code |
| flutter_lints        | ^6.0.0    | lint rules |
| mocktail             | ^1.0.5    | mocks in tests |

### 4.4 Build Settings

-   **App ID:** `applicationId` is **`com.sovannarith.restock`**, and the
    Kotlin package is the same. It can't change after the first Play
    upload. The project is created with
    `flutter create --org com.sovannarith --project-name restock
    --platforms android`.
-   **Flavors:** `dev`, `staging`, `prod`. Each has its own
    `applicationIdSuffix` (`.dev`, `.staging`, none), app name and API
    URL, so all three can be on one phone: `com.sovannarith.restock.dev`,
    `com.sovannarith.restock.staging`, `com.sovannarith.restock`.
-   **Build-time config:** `--dart-define-from-file=config/<flavor>.json`
    with `API_BASE_URL`, `SENTRY_DSN`, `GOOGLE_SERVER_CLIENT_ID`,
    `FLAVOR`. No secrets live in the app.
-   **Translations:** `l10n.yaml` with `lib/l10n/app_km.arb` and
    `app_en.arb`; `flutter gen-l10n` runs on build. Every API error
    `code` (`api.md` §1) and every preset unit has an entry in both
    files.
-   **Fonts:** bundled as assets so Khmer looks the same on every
    phone. The owner will supply the font files later (see §11).
-   **Release builds:** an AAB signed with an upload key; Google Play App
    Signing holds the real key. R8 shrinking on, with keep rules for
    Drift, workmanager and Sentry checked in.
-   **Kotlin incremental compilation is off**
    (`kotlin.incremental=false` in `android/gradle.properties`). On
    Windows the pub cache (C:) and the project (D:) are on different
    drives, and Kotlin's incremental caches fail across drives.
-   **Android permissions:** `INTERNET`, `ACCESS_NETWORK_STATE` and those
    the workmanager plugin adds (`RECEIVE_BOOT_COMPLETED`,
    `WAKE_LOCK`). No others.
-   **Backups:** `android:allowBackup="false"` (or rules that exclude the
    database files and secure storage), so tokens and a stale queue are
    never restored to another phone.

## 5. Server (Node.js, Fastify)

### 5.1 Runtime

| Setting      | Value |
|--------------|-------|
| Node.js      | **26.15.1** |
| TypeScript   | **6.0.3** (`typescript-eslint` does not yet support TypeScript 7) |
| Modules      | ESM (`"type": "module"`, `module: "NodeNext"`), `strict: true` |
| Build        | `tsc` to `dist/`; production runs `node dist/main.js` |
| Docker image | `node:26.15.1-slim` |

### 5.2 Dependencies

| Package              | Version   | Used for |
|----------------------|-----------|----------|
| fastify              | ^5.12.10  | HTTP server; pino logging built in |
| @fastify/rate-limit  | ^11.3.0   | rate limits, with a custom PostgreSQL store (§5.4) |
| @fastify/env         | ^7.0.1    | checks environment variables at start |
| drizzle-orm          | ^0.45.4   | queries (stay on 0.x until 1.0 is stable) |
| postgres             | ^4.3.0    | PostgreSQL driver (postgres.js), `prepare: false` |
| jose                 | ^6.3.1    | JWTs (EdDSA / Ed25519, `kid`), and checking Google ID tokens against Google's JWKS |
| argon2               | ^0.45.3   | Argon2id password hashes and the dummy hash for login timing |
| ajv                  | ^8.20.0   | sync op checks, draft 2020-12 (`ajv/dist/2020`) |
| ajv-formats          | ^3.0.1    | `date-time` and `uuid` formats |
| uuid                 | ^14.0.3   | UUIDv7 for server-made IDs (accounts, tokens, codes) |
| resend               | ^6.50.0   | sending emails |
| @sentry/node         | ^11.28.0  | error reports |

`node:crypto` (no package) covers SHA-256 refresh-token hashes, the
code HMAC, constant-time compares, and AES-256-GCM for the 60-second
grace token.

### 5.3 Dev Dependencies

| Package                    | Version   | Used for |
|----------------------------|-----------|----------|
| typescript                 | 6.0.3     | exact pin |
| @types/node                | ^26.6.12  | |
| tsx                        | ^4.23.16  | `pnpm dev` with reload |
| drizzle-kit                | ^0.31.11  | generating SQL migrations |
| vitest                     | ^5.1.2    | tests |
| @testcontainers/postgresql | ^12.2.3   | real PostgreSQL in Docker for tests |
| eslint                     | ^10.17.0  | lint |
| typescript-eslint          | ^8.76.0   | TypeScript lint rules |
| prettier                   | ^3.10.3   | formatting |
| pino-pretty                | ^13.2.0   | readable local logs |

### 5.4 Database Access

-   **App queries:** Supabase transaction pooler (port `6543`) with
    `prepare: false`, so no prepared statements and no session state.
-   **Migrations:** `drizzle-kit generate` writes SQL files into
    `server/drizzle/`. They are reviewed and committed. Hand-written
    SQL is added where Drizzle can't express something: CHECKs, composite
    foreign keys, `COLLATE "C"`, expression indexes.
-   Migrations are applied by Fly's `release_command` before each
    deploy, through the session pooler or a direct connection (port
    `5432`), never the transaction pooler.
-   **Rate limits:** counters live in a PostgreSQL table (custom
    `@fastify/rate-limit` store), so limits hold across several Fly
    machines and restarts.
-   **One push at a time per business:** a lease on the business row
    (`push_locked_until`), taken with a conditional `UPDATE` and
    released at the end of the push. A second push meanwhile gets
    `429 rate_limited`. Each op's transaction still locks the business
    row (`api.md` §6).

### 5.5 Environment Variables

| Name                     | Notes |
|--------------------------|-------|
| `APP_ENV`                | `local`, `staging` or `prod`; counts as `prod` when not set |
| `DATABASE_URL`           | transaction pooler URL |
| `DATABASE_URL_MIGRATE`   | session pooler / direct URL, migrations only |
| `JWT_PRIVATE_KEYS`       | Ed25519 keys as JWK set with `kid`; the newest signs, all verify |
| `JWT_ISSUER`             | `iss` claim |
| `CODE_HMAC_KEY`          | 32+ random bytes, for 6-digit code hashes |
| `GRACE_ENC_KEY`          | 32 random bytes, AES-256-GCM for the 60-second grace token |
| `GOOGLE_CLIENT_IDS`      | allowed `aud` values for Google ID tokens |
| `RESEND_API_KEY`         | |
| `EMAIL_SENDER`           | `log`: emailed codes are written to the server log. Refused in prod. A Resend sender is added later |
| `EMAIL_FROM`             | sender on the verified domain |
| `SMS_SENDER`             | `log` in local and staging (v1: phone codes are written to the server log, no SMS cost). Prod refuses `log`; phone login stays off there until a real sender is added |
| `MIN_APP_VERSION`        | below it, requests get `426 update_required` |
| `SENTRY_DSN`             | |
| `TRUST_PROXY`            | Fly's proxy; the client IP comes from `Fly-Client-IP`, never from a header the client controls |
| `LOG_LEVEL`              | `info` in production |
| `PORT`                   | port the server listens on; `3000` when not set |

Secrets are set with `fly secrets set` and are never committed.
`server/.env.example` lists the names with no values.

## 6. Shared Sync Schema

| Tool      | Version  | Notes |
|-----------|----------|-------|
| quicktype | 26.0.0   | dev dependency of `/shared`, exact pin |

-   `pnpm codegen` (root) writes the Dart and TypeScript types from
    `shared/schema/sync_op.schema.json`.
-   Before quicktype runs, `shared/scripts/prepare-codegen.mjs` makes a
    copy of the schema in which `payload` is any JSON value (`unknown`
    in TypeScript, `dynamic` in Dart) and `edited_at` is a plain string.
    quicktype's Dart code for a nullable map crashes on a null payload,
    and a `Date` type would be wrong for JSON that has not been parsed.
-   The server also loads the real schema file into Ajv at start, so
    every check (formats, patterns, payload shapes) still applies.

## 7. Outside Services

| Service         | Use | Setup |
|-----------------|-----|-------|
| Supabase        | PostgreSQL **17** | region `ap-southeast-1` (Singapore). Prod on the Pro plan, for daily backups and because Free projects pause after a week without use. Staging on Free is fine |
| Fly.io          | runs the server | region `sin` (Singapore); `fly.toml` per environment (`restock-api-staging`, `restock-api`); at least 1 machine always on in prod; health check on `GET /v1/health` |
| SMS             | none in v1 | phone login codes go to the server log (`SMS_SENDER=log`); pick an SMS or Telegram Gateway sender before a public release |
| Resend          | email | a domain the project owns, with SPF and DKIM set; one sender per environment |
| Sentry          | errors | projects `restock-mobile` and `restock-api`; tokens, codes, passwords and emails are scrubbed before sending |
| Google Cloud    | Google sign-in | OAuth client IDs: one Web client (the server's audience and the app's `serverClientId`) and one Android client per flavor with its SHA-1 (debug, upload and Play signing keys) |
| Google Play     | app release | developer account, internal testing track first |
| GitHub          | code, CI | private repo, Actions enabled |

## 8. Environments

| Env      | Server              | Database                          | App flavor |
|----------|---------------------|-----------------------------------|------------|
| local    | `pnpm dev` on the PC | Docker `postgres:17.12`           | `dev` (emulator reaches the PC at `10.0.2.2`) |
| staging  | Fly `restock-api-staging` | Supabase staging project (Free) | `staging` |
| prod     | Fly `restock-api`   | Supabase prod project (Pro)       | `prod` |

**A real phone with the local server:** the `dev` app may only use
`10.0.2.2` and `localhost` without HTTPS. Connect the phone by USB, run
`adb reverse tcp:3000 tcp:3000` (once for each phone) and set
`API_BASE_URL` in `mobile/config/dev.json` to `http://localhost:3000`
while testing. To go offline, use airplane mode and also run
`adb reverse --remove tcp:3000`, because the cable still works in
airplane mode.

The local and test PostgreSQL image has the same minor version as
Supabase prod (check with `select version();`). Change the tag here
when Supabase upgrades.

## 9. Testing and CI

### 9.1 Tests

-   **Server:** Vitest. Integration tests start `postgres:17.12` with
    Testcontainers, run the migrations, and test against the real
    database: sync rules, conflicts, composite keys, the push lease,
    rate limits, and auth flows. Emails are sent to a fake sender in
    tests.
-   **Mobile:** `flutter test` for logic (stock calculation, queue,
    conflict handling, search normalising) with Drift in memory, and
    widget tests. `integration_test` on an Android emulator against a
    local server for login, offline edits and sync.
-   The four "never happen" cases in `version_1.md` 12-3 each have
    tests.

### 9.2 GitHub Actions

| Workflow      | When                | Steps |
|---------------|---------------------|-------|
| `ci.yml`      | every PR and push   | install from lockfiles; schema codegen + diff check; server: lint, `tsc --noEmit`, Vitest (Docker on `ubuntu-latest`); mobile: `build_runner` + diff check, `flutter analyze`, `flutter test` |
| `deploy-staging.yml` | push to `main` | deploy server to Fly staging (runs migrations); build `staging` AAB as an artifact |
| `release.yml` | tag `v*`, started by hand | deploy server to Fly prod; build signed `prod` AAB; upload to the Play internal track |

-   Actions used: `actions/checkout`, `actions/setup-node` (26.15.1),
    `pnpm/action-setup` (12.30.1), `actions/setup-java` (Temurin 21),
    `subosito/flutter-action` (3.50.3), `superfly/flyctl-actions`.
-   CI secrets: `FLY_API_TOKEN`, the upload keystore (base64) and its
    passwords, the Play service-account JSON, `SENTRY_AUTH_TOKEN`.

## 10. Deferred: iOS

Not built in v1's first phase. When it starts:

-   Minimum **iOS 15**.
-   Built and signed on a CI macOS runner (GitHub Actions or Codemagic),
    since development is on Windows.
-   Needs an Apple Developer account, an iOS OAuth client in Google
    Cloud, and Keychain set to this-device-only (`api.md` §2).
-   `workmanager` on iOS runs only when the system allows
    (`stack.md` §4).

## 11. Open Items

-   **Version 1.1 packages:** the barcode scanner and the PDF, print and
    share packages are not chosen. Not needed for version 1
    (`version_1_1.md`).
-   **Fonts:** the owner will supply the Khmer and Latin font files and
    their licences. Until then the app uses the system font.
-   **Terms and Privacy pages:** the owner supplies the text and a public
    web address before a public release.
-   **Email domain:** the domain Resend sends from.
-   **Supabase minor version:** confirm prod's PostgreSQL 17 minor and
    set the Docker tag in §8 to match.
-   **Accounts to open:** Google Play developer, Fly.io, Supabase (x2),
    Resend, Sentry, Google Cloud project.
-   **workmanager and Built-in Kotlin:** `workmanager_android` still
    applies the Kotlin Gradle Plugin. Flutter 3.50.3 only warns, but a
    later Flutter will refuse to build it. Check for a fixed
    `workmanager` release before upgrading Flutter.
