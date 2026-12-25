# ReStock --- Technical Stack

## 1. Mobile Application

-   The mobile application is built with Flutter.
-   The local database is SQLite, accessed through Drift.
-   State management uses Riverpod.
-   All icons come from Lucide, through the `lucide_icons_flutter`
    package. The only exception is Google's logo on the sign-in button.

## 2. Backend

-   The backend is built with Node.js and TypeScript, using the Fastify
    framework.
-   The server database is PostgreSQL, hosted on Supabase (database
    only).
-   The backend accesses PostgreSQL through Drizzle ORM.
-   The backend connects through Supabase's connection pooler in
    transaction mode, so prepared statements are turned off.

## 3. Authentication

-   The backend issues its own tokens: short-lived JWT access tokens
    (one carries the Business ID) and a long-lived refresh token, which
    is a random secret stored on the server only as a hash. Details are
    in `api.md`.
-   The login (refresh token) belongs to the account, not to one
    business. An account can have up to 3 businesses.
-   The app gets a separate access token (business pass) for each of the
    account's businesses from one extra endpoint, so switching business
    is instant and background sync covers every business.
-   With Google sign-in, the server checks the Google login and then
    issues its own tokens.

## 4. Synchronization Triggers

-   While the application is open, synchronization starts as soon as an
    internet connection becomes available. It then checks every 30
    seconds, and at once when the app is opened (`sync_feature.md` §5).
-   While the application is closed, background synchronization uses the
    `workmanager` package and runs when the device is online. Android
    runs it at most every 15 minutes; iOS runs it only when the operating
    system allows.

## 5. Shared Data Format

-   The sync operation format is defined once, in a shared JSON Schema.
-   The Dart (mobile) and TypeScript (backend) types are generated from
    that schema, so both sides always use the same format.
-   The types are generated with quicktype, which produces both the Dart
    and the TypeScript code from the schema.
