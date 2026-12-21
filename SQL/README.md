# FinOpsFlow — SQL Analysis (`SQL/`)

**Contributor:** Member 3 (SQL Analysis)  
**Engine:** DuckDB (v2.0.1) — runs directly on local CSV files, including the 2M-row VM dataset without loading the full 389 MB file into RAM.

## Files Included

| File | Dataset | Focus |
| --- | --- | --- |
| `01_data_exploration.sql` | Serverless & VM Cloud | Schema checks, row counts, sample previews, placeholder & missing-value audit |
| `02_serverless_cost_analysis.sql` | Serverless (20,000 rows, 12 cols) | Function, runtime, architecture, cold start, optimization strategy, and range checks |
| `03_vm_cost_analysis.sql` | VM Cloud (2,000,000 rows, 19 cols) | Overview, `vm_id` placeholder check, task breakdowns, monthly trend, numeric ranges, and `*_was_missing` audit |
| `04_optimization_analysis.sql` | Serverless (20,000 rows) | Function × architecture unit economics (`cost_1m_inv`), duration/timeout buckets, cold start & strategy comparisons |

## Key Findings

### Serverless (`serverless_architecture_metrics_cleaned.csv`)
- **Architecture migration opportunity:** `arm64` shows ~16.6%–21.0% lower cost per 1M invocations across all 4 functions compared to `x86_64`, while `x86_64` still handles ~70.1% of rows (`14,025`) and ~74.6% of total spend (`$0.1274` of `~$0.1707`). Shifting `x86_64` traffic to `arm64` at observed rates represents an estimated `~$0.026` (~15.1%) spend reduction.
- **Cold start penalty:** Cold starts (`1,960` rows) average `2117.2 ms` vs `1370.4 ms` for warm runs, with per-1k cost roughly **4.2× higher** (`0.0272` vs `0.0065`).
- **Low-memory / slow-bucket pattern:** The `1s–1min` bucket (`5,230` rows, ~26.2%) averages only `450.0 MB` memory (vs `1676.0 MB` in `<1s`), carries a `31.41%` cold start rate (~84% of all cold starts), and drives ~42.5% of total spend (`$0.0725` of `$0.1705`).

### VM Cloud (`vmCloud_data_cleaned.csv`)
- **No direct cost column:** No USD cost field exists in this dataset; analysis focuses on `power_consumption` (`0–500`, avg `250.1`), `cpu_usage` (`0–100`), `execution_time` (`0–100`), and `energy_efficiency`.
- **Uniform / synthetic distribution:** `task_type`, `task_status`, and `task_priority` each follow a ~`30/30/30/10` split, and averages across categories and months (`2023-01-01` to `2023-07-20`) remain nearly flat (`cpu` ~`50`, `power` ~`250`, `energy_efficiency` ~`0.5`, `network_traffic` ~`500`).

## Data Quality Notes (Action Items for Team)
- **Serverless `timestamp` truncated:** Every row has length `7` (`MM:SS.d`), missing date and hour — verify raw Kaggle file with Member 1 before time-series reporting.
- **Serverless placeholders:** `runtime_environment` has `1,000` (`5%`) `'Unknown'` rows; `optimization_strategy` has `12,375` (`~61.9%`) `'Not Recorded'` rows.
- **Serverless 15-min timeout outliers:** `5` rows hit `900000 ms` (`avg_mem_mb = 1664.0`) yet sum to `$0.0` cost at 4 decimals — review raw values for cost/invocation anomalies.
- **VM Cloud ~10% missingness:** `vm_id` (`200,638`), `task_type` (`199,962`), `task_status` (`200,306`), and `task_priority` (`199,433`) use `'Unknown'` placeholders; `timestamp` has `200,666` `NULL` rows; all 7 `*_was_missing` flags total between `199,038` and `200,510` rows each. Filter `WHERE vm_id != 'Unknown'` for VM-level rankings and `WHERE timestamp IS NOT NULL` for time trends.

## How to Run Locally
1. Install DuckDB CLI (v2.0.1 or newer) and place both cleaned CSV files in a local folder.
2. Update the CSV path inside each `.sql` file from `E:\FinOpsFlow\...` to match your local folder.
3. Run a script from the DuckDB prompt (or terminal), starting with `01_data_exploration.sql`.
4.