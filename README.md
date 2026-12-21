# pg-migration-lint action test repo

Exercises the `robert-sjoblom/pg-migration-lint` GitHub Action against the
migration conventions it supports:

- **`go-migrate-app/`** — plain SQL, `filename_lexicographic` strategy,
  go-migrate's `<timestamp>_<name>.up.sql`/`.down.sql` naming.
- **`goose-app/`**: plain SQL, `goose` strategy. Each file holds the up and
  the down migration, split by `-- +goose Up` and `-- +goose Down`.
- **`liquibase-app/`** — Liquibase XML changelogs, `liquibase` strategy
  (`migrations.xml` master + included changelogs). Each included file
  here happens to hold a single changeset — not a convention, just the
  simplest shape: a new changeset always lands in a brand-new file, so
  there's no pre-existing content in that file for a PR's diff to
  partially overlap.
- **`liquibase-domain-app/`** — same strategy, but changesets accumulate
  in a handful of per-domain files over time instead
  (`changelog/master.xml` includes `users.xml` and `orders.xml`, each
  already carrying several changesets) — closer to how most real
  Liquibase projects actually grow: changesets get added to whichever
  file covers that subject area, however many already live there. This
  is the shape Hard Problem #1 (line-filtering PR comments against diff
  hunks) is actually designed around — appending a changeset deep inside
  a file that already has several unrelated, pre-existing changesets is
  what makes "only the new changeset's line is in the diff" a real
  routing problem, not a trivial one.

The two Liquibase workflows set `bridge: true`, so the action installs
`liquibase-bridge.jar` from the same release as the linter.

All four start from a clean baseline (`users`, `orders`, `order_items`)
with no lint findings.

The workflows pin `@v3`. Each one also runs when its own workflow file
changes.

One pull request can touch more than one of the four paths. Each job only
touches its own comments.
