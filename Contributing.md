# Contributing

## Branches

-   `main` always builds and passes CI.
-   Work happens on a short branch from `main`, merged back by a pull
    request once CI passes.
-   Name the branch after the part it touches:

| Prefix      | For |
|-------------|-----|
| `mobile/`   | the Flutter app only |
| `server/`   | the API only |
| `sync/`     | a change that touches the schema, server and app together |
| `plans/`    | the documents in `plans/` |
| `design/`   | the design documents in `design/` |
| `chore/`    | tooling, CI, dependency upgrades |

-   One branch may change any folder. A change to
    `shared/schema/sync_op.schema.json` goes in one pull request with the
    regenerated types and the server and app code that use them.

## Before opening a pull request

```
pnpm codegen
pnpm lint && pnpm typecheck && pnpm test
cd mobile && flutter analyze && flutter test
```
