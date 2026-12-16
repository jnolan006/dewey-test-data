# dewey-test-data

Analysis exercises on three public data sets: Online Retail II (UCI), City of Chicago taxi trips and
S&P 500 daily prices.

Each folder `<data set>/<question>/<level>/` is one exercise:

- `QUESTION.md`: a question from an exec about why a metric changed
- `README.md`: the data and how to download it (one DuckDB file, free to query)
- the dbt project that builds the metrics from the source tables

Explain what caused the change: what moved, by how much, where, and why. Note anything in the
data or the models that you think is wrong.

## Use it with Dewey

Dewey reads BigQuery, so load the exercise into a BigQuery project of your own first. You need DuckDB, the
`bq` CLI and dbt with the BigQuery adapter (`pip install dbt-bigquery`), and a Google login:
`gcloud auth application-default login`.

In the exercise folder, set `project:` in `profiles.yml` to your project. Then load the source tables and build
the models (here for `retail/returns/easy`):

```bash
cd retail/returns/easy
NAME=retail_returns_easy
PROJECT=your-gcp-project
curl -LO https://github.com/jnolan006/dewey-test-data/releases/download/data-v4/$NAME.duckdb
bq --location=US mk --dataset $PROJECT:raw_$NAME
for t in $(duckdb -noheader -list $NAME.duckdb -c "select table_name from information_schema.tables where table_schema = 'raw'"); do
  duckdb $NAME.duckdb -c "copy raw.$t to '$t.parquet' (format parquet)"
  bq load --source_format=PARQUET $PROJECT:raw_$NAME.$t $t.parquet
done
dbt seed --profiles-dir .
dbt run --profiles-dir .
dbt compile --profiles-dir .
```

`NAME` is the folder path with `_` in place of `/`. Then put a `dewey.toml` in the folder:

```toml
[project]
dbt_project = "."

[warehouse]
project = "your-gcp-project"
location = "US"
```

Read `QUESTION.md`, then `dewey metrics` and `dewey explain <metric id> --at <month> --vs <month>`.
