# Airbnb dbt + Snowflake project

A learning project that transforms Airbnb data through bronze, silver, and gold dbt models.

## Setup

1. Install Python 3.12 and [uv](https://docs.astral.sh/uv/).
2. Install the project dependencies with `uv sync`.
3. Create a dbt profile using `aws_dbt_snowflake_project/profiles.example.yml`. Keep your real `profiles.yml` local; Git ignores it.
4. Set `SNOWFLAKE_ACCOUNT`, `SNOWFLAKE_USER`, and `SNOWFLAKE_PASSWORD` in your environment.

## Run

From `aws_dbt_snowflake_project`:

```powershell
uv run dbt debug
uv run dbt run
```

The models are organized under `models/bronze`, `models/silver`, and `models/gold`.
