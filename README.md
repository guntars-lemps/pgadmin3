**# README by Datatrans #**

This version contains fixes for Apple macOS on Apple Silicon (build tested on an M2 with Sonoma 14.1)
- includes fixes for wxWidgets 3.2
- includes fixes for the arm64 architecture

**Typical configure & build for M2 macOS**
```
$ ./configure --with-wx-version=3.2 --with-arch-arm64 --enable-appbundle --with-pgsql=<path to postgres> --with-libssl-prefix=<path to openssl lib>
$ make
$ make install
$ sh pkg/mac/create-dmg.sh
```
- `make install` creates `pgAdmin3.app` in the root of the source tree, copies the wxWidgets, libpq and OpenSSL libraries into it and signs it ad hoc. With `--enable-appbundle` do not run it with `sudo`: the files it creates in the source tree would belong to root and later builds without `sudo` would fail.
- `pkg/mac/create-dmg.sh` is optional and creates `pgAdmin3.dmg` from `pgAdmin3.app`.

**Changes**

See [CHANGELOG.md](CHANGELOG.md) for the differences from the original pgAdmin III and the changes in each version of this fork.

**Linux and Windows**

The source can also be built on Linux (and other unix variants) and on Windows. See INSTALL for the instructions for all platforms.

Codes have been changed to adapt PostgreSQL internal changes up to version 18.x:
- No more relhasoids in pg_class.
- No more cache_value, is_cycled, is_called in sequence object (since PostgreSQL 11).
- No more adsrc in pg_attrdef, it should be calculated as pg_catalog.pg_get_expr(adbin, adrelid) instead.
- Declarative Table Partitioning DDL.
- No more datlastsysoid in pg_database (since PostgreSQL 15).
- attstattarget in pg_attribute is NULL for the default statistics target (since PostgreSQL 17).
- MAINTAIN privilege on tables and views (since PostgreSQL 17).
- NOT NULL constraints are stored in pg_constraint (since PostgreSQL 18).


**# pgAdmin3 LTS by BigSQL README #**

This is a fork of the pgAdmin3 project that aims to continue to support 
PostgreSQL 8.4 thru 12.0 with Windows and OSX Binaries.  We are in basic
maintenance mode and don't expect to be adding major new features.   We expect
that over time users will mostly migrate to using pgAdmin4 Web as that
matures and stabilizes.

 
Introduction
------------

pgAdmin3 is a popular and feature rich Open Source administration and
development platform for PostgreSQL, the most advanced Open Source database in
the world. Binaries for the application are presently produced on Windows & OSX
to manage PostgreSQL 8.4 and above.

pgAdmin3 is designed to answer the needs of all users, from writing simple 
SQL queries to developing complex databases. The graphical interface supports 
all PostgreSQL features and makes administration easy. The application also 
includes a syntax highlighting SQL editor, a server-side code editor, an 
SQL/batch/shell job scheduling agent, support for the Slony-I replication 
engine and much more. Server connection may be made using TCP/IP or Unix Domain
Sockets (on *nix platforms), and may be SSL encrypted for security. No 
additional drivers are required to communicate with the database server.

pgAdmin3 is Free Software released under the PostgreSQL License.

