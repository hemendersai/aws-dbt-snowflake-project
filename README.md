# Airbnb dbt + Snowflake project

A learning project that transforms Airbnb data through bronze, silver, and gold dbt models.

## Setup

1. Install Python 3.12 and [uv](https://docs.astral.sh/uv/).
2. Install the project dependencies with `uv sync`.
3. Copy `aws_dbt_snowflake_project/profiles.example.yml` to `aws_dbt_snowflake_project/profiles.yml`. Keep the real profile local; Git ignores it.
4. Set `SNOWFLAKE_ACCOUNT`, `SNOWFLAKE_USER`, and `SNOWFLAKE_PASSWORD` in your environment.

## Run

From the repository root:

```powershell
uv run dbt build --project-dir aws_dbt_snowflake_project --profiles-dir aws_dbt_snowflake_project
```

The build runs the bronze and silver models, the gold OBT, the gold dimension snapshots, and the gold fact model in dependency order. The models are organized under `models/bronze`, `models/silver`, and `models/gold`.

To build the fact and its upstream Gold, Silver, and Bronze dependencies, plus the booking snapshot:

```powershell
uv run dbt build --project-dir aws_dbt_snowflake_project --profiles-dir aws_dbt_snowflake_project --select +fact dim_bookings
```

The host and listing snapshots use dbt's `check` strategy because the available upstream models expose creation timestamps, not update timestamps. The fact joins only current snapshot rows and stores their dbt-generated `DBT_SCD_ID` values as dimension keys.

The snapshot validity timestamps record when dbt observed attribute changes. They are not source effective dates. The current source contains no pre-snapshot dimension versions, and booking dates precede the initial snapshot observation, so the fact cannot be mapped historically as of booking date with the available data. It currently uses the current dimension version; historical point-in-time mapping requires source-provided effective dates or earlier dimension history.
