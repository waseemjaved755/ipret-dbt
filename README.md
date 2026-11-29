# ipret — data warehouse (dbt + Snowflake)
# Author - Muhammad Waseem Javed - ISTIC Data Science
dbt project of the ISTIC EDD lab *END_TO_END_PROJECT*: CSV files from Google Drive are loaded
by Talend into Snowflake `IPRET.BRONZE`, then transformed by dbt into a medallion architecture.

| Schema | Content | Built by |
|---|---|---|
| `BRONZE` | 9 raw tables, all VARCHAR | Talend (`jRunAllJobs`) |
| `STAGING` | cleaned views, rejected rows (incremental), seed | dbt |
| `SILVER` | snowflake schema: sub-dimensions, SCD2 dimensions, snapshots, 2 facts | dbt |
| `GOLD` | star schema for reporting: `DIM_EMPRUNTEUR`, `DIM_PRET`, `DIM_CALENDAR`, `DIM_MODE_REMBOURSEMENT`, `FACT_PRET`, `FACT_REMBOURSEMENT` | dbt |

## Layout
- `models/staging/` — 3 models per source: `_stg_*_deduplicated`, `stg_*`, `stg_*_rejected`
- `snapshots/` — SCD Type 2 on borrowers (`snap_emprunteur`) and loans (`snap_pret`)
- `models/silver/`, `models/gold/` — dimensional models
- `seeds/ref_departement.csv` — French departments and regions
- `macros/` — cleaning rules (text, French dates and amounts, postal code → department)
- `tests/` — custom data tests
- `scripts/run_dbt.sh` — local orchestration (`dbt deps` + `dbt build`, log in `logs/`)

## Run
```bash
dbt deps
dbt seed
dbt snapshot
dbt run
dbt test
dbt docs generate && dbt docs serve
```
or everything in dependency order: `dbt build`.

The Snowflake connection is not stored here: it comes from `~/.dbt/profiles.yml` (dbt Core,
password in the `DBT_SNOWFLAKE_PASSWORD` environment variable) or from the dbt Cloud project settings.
