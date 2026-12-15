# dewey-test-data

Analysis exercises on three public data sets: Online Retail II (UCI), City of Chicago taxi trips and
S&P 500 daily prices.

Each folder `<data set>/<question>/<level>/` is one exercise:

- `QUESTION.md`: a question from an exec about why a metric changed
- `README.md`: the data and how to download it (one DuckDB file, free to query)
- the dbt project that builds the metrics from the source tables

Explain what caused the change: what moved, by how much, where, and why. Note anything in the
data or the models that you think is wrong.
