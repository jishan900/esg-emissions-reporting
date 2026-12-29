# ESG Emissions Reporting

Monthly Scope 1 and Scope 2 emissions reporting for US power plants, built on Databricks (AWS) and using EPA data.

## Unity Catalog layout

| Object | Name | Created by | Purpose |
|---|---|---|---|
| Catalog | `practice_cat_stag` | UI, once | ___ |
| Schema | `esg_raw` | `src/sql/00_setup_shared.sql`, once | Shared landing area for raw files, used by all environments |
| Volume | `esg_raw.landing` | `src/sql/00_setup_shared.sql`, once | ___ |
| Schema | `esg_reporting` (dev: `dev_<user>_esg_reporting`) | Bundle (`resources/schemas.yml`) | ___ |

The raw schema is shared because all environments read the same source files. The reporting schema is separate per environment so that changes are tested before they reach production.

## Setup

1. Install the Databricks CLI and log in: `databricks auth login --host <workspace-url> --profile esg`
2. Create the catalog `practice_cat_stag` in Catalog Explorer (default storage).
3. Run `src/sql/00_setup_shared.sql` once in the SQL editor.
4. Deploy: `databricks bundle deploy --profile esg`

## CI

Every pull request to `master` runs `databricks bundle validate` (`.github/workflows/ci.yml`). It needs the repository secrets `DATABRICKS_HOST` and `DATABRICKS_TOKEN`.