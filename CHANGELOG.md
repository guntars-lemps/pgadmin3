# Changelog

This file lists the changes made in this fork of pgAdmin III. The history of
the original pgAdmin III project, up to version 1.22, is in the file
[CHANGELOG](CHANGELOG).

## 1.25.0b (in development)

### Fixes

- Fixed an assertion alert when selecting a table the user has no privileges
  on (the row count query fails).

## 1.24.0 (2026-12-16)

### PostgreSQL support

- PostgreSQL 17 and 18 are supported. The highest accepted server version is
  now 18.x (was 16.9), so these servers no longer show the "unsupported
  version" warning.
- PostgreSQL 17: a NULL `attstattarget` in `pg_attribute` is read as the
  default statistics target.
- PostgreSQL 17: the MAINTAIN privilege is shown in the privileges and in the
  generated GRANT statements of tables and views.
- PostgreSQL 18: NOT NULL constraints stored in `pg_constraint` are left out of
  the dependency list and of the constraint search in Search Objects.
- Fixed queries that failed on newer servers:
  - Server statistics and replay pause/resume use the `lsn` and `wal` names
    (PostgreSQL 10 and later).
  - The New Aggregate dialog and the comment search in Search Objects use
    `prokind` instead of `proisagg` (PostgreSQL 11 and later).
  - The New Language dialog no longer reads `pg_pltemplate` (removed in
    PostgreSQL 13).
  - `pg_terminate_backend` is detected with its second argument (PostgreSQL 14
    and later).
- The keyword list builds against the PostgreSQL 14 and later server headers.

### Fixes

- Fixed a crash when closing the main window after another window had already
  been destroyed.
- Fixed SQL syntax highlighting disappearing in the query tool after a query
  was run or an error was marked (wxWidgets 3.x).

### macOS build and packaging

- `make install` works on Apple Silicon: arm64 executables are detected, the
  missing resource compiler step is skipped, and the app bundle is signed ad
  hoc.
- Each library is copied into the app bundle once. Two copies of the wxWidgets
  libraries made the app crash at startup.
- `pkg/mac/create-dmg.sh` works without the old Carbon headers and gives the
  disk image the pgAdmin icon.
- The Mac build is now made against the PostgreSQL 18 client library. A
  PostgreSQL 11 `libpq` built for an older OpenSSL crashed on every SSL
  connection. The bundled `pg_dump`, `pg_dumpall`, `pg_restore` and `psql`
  are version 18 as a result.

### Windows build

- Added the `Debug (3.2)` and `Release (3.2)` configurations for wxWidgets 3.2
  to the Visual C++ solution. They are copies of the 3.0 configurations and
  have not been built yet.

### Documentation

- README and INSTALL describe the wxWidgets versions per platform and the
  current Mac build steps.
- Added this changelog.

## Differences from the original pgAdmin III

The original pgAdmin III project ended with version 1.22. This fork is based
on pgAdmin3 LTS by BigSQL (version 1.23.0b), which continued support for newer
PostgreSQL versions. The changes below were made on top of that, before
version 1.24.0.

### 2024 to 2025 (Guntars Lemps)

- Builds and runs on macOS on Apple Silicon (arm64) with wxWidgets 3.2.
- The bundled libssh2 code builds with current OpenSSL versions.
- PostgreSQL 15: `datlastsysoid` in `pg_database` is no longer needed.
- Servers up to PostgreSQL 16 are accepted.

### 2019 to 2021 (Abdul Yadi, Datatrans)

- PostgreSQL 12 and 13 are supported.
- `relhasoids` in `pg_class` is no longer needed (removed in PostgreSQL 12).
- Sequences are read without `cache_value`, `is_cycled` and `is_called`.
- Column defaults are read with `pg_get_expr(adbin, adrelid)` instead of
  `adsrc` in `pg_attrdef`.
- Index access methods are read through `amhandler` (PostgreSQL 12 and later).
- Declarative table partitioning is shown in the table DDL.
- The parallel safety of functions is shown.
- Adapted to wxWidgets 3.0 and 3.1.
- Fixed the collapsed column in the server status list.
- The Delete/Drop item in the context menu was moved away from Disconnect
  database.
