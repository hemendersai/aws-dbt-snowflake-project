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
