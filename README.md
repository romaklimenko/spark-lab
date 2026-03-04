# Spark Lab

Local Apache Spark development environment using VS Code devcontainers.

## Quick Start

1. Open this folder in VS Code
2. When prompted, click **Reopen in Container** (or run `Dev Containers: Reopen in Container` from the command palette)
3. Wait for the container to build and `uv sync` to finish
4. Create a new `.ipynb` notebook and select the `.venv` Python kernel

## Using Spark

In any notebook or Python file:

```python
from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("notebook").getOrCreate()

df = spark.read.csv("/data/netflix_titles.csv", header=True, inferSchema=True)
df.show()
```

The Spark config in `.devcontainer/spark-defaults.conf` auto-connects to the cluster, so `SparkSession.builder.getOrCreate()` is all you need.

## Data

Put files in the `data/` folder. It's mounted at `/data` in all containers (driver and workers), so Spark can read from it directly.

## Web UIs

| Service       | URL                    |
|---------------|------------------------|
| Spark Master  | http://localhost:8080  |
| Spark Worker  | http://localhost:8081  |
| Spark App UI  | http://localhost:4040  |

## Internal Files

Spark and cluster state is stored in `.spark-lab/` (gitignored):

- `.spark-lab/spark-master/` — master work directory
- `.spark-lab/spark-worker/` — worker work directory
- `.spark-lab/spark-events/` — Spark event logs

## Reset

To reset the environment (keeps your `data/` folder intact):

```bash
bash reset.sh
```

Run this from the host terminal (outside the devcontainer).

## Adding Packages

```bash
uv add pandas    # runtime dependency
uv add --group dev ruff  # dev dependency
```
