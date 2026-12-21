# ReStock

Follow `plans/groundrule.md` in every session.

-   What to build: `plans/features.md`, `plans/sync_feature.md`,
    `plans/data_model.md`, `plans/api.md`.
-   Versions, libraries and services: `plans/requirement.md`. Do not
    add or upgrade a dependency without changing that file too.
-   Repo: `mobile/` (Flutter, Android), `server/` (Fastify),
    `shared/schema/` (sync op schema). The generated files in
    `server/src/gen/` and `mobile/lib/gen/` come from `pnpm codegen`;
    never edit them by hand.

## Commands

| Task | Command |
|------|---------|
| Install Node packages | `pnpm install` |
| Server dev | `pnpm dev` |
| Server checks | `pnpm lint`, `pnpm typecheck`, `pnpm test` |
| Regenerate sync types | `pnpm codegen` |
| App checks | `cd mobile`, `flutter analyze`, `flutter test` |
| Run the app | `cd mobile`, `flutter run --flavor dev --dart-define-from-file=config/dev.json` |
