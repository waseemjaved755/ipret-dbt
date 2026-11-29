#!/usr/bin/env bash
# Course script (SCRIPT_DBT/run_dbt.sh) adapted to this project.

# Move to the project root (parent folder of scripts/)
cd "$(dirname "$0")/.." || exit 1

# Create the logs folder if it does not exist
mkdir -p logs

# Activate the dbt Python environment
source /Users/ardjood/Desktop/IPRET/dbt-env/bin/activate

# Make sure the optional dbt State plugin (run cache + dbt platform login) never kicks in
export DBT_RUN_CACHE_DISABLED=true

# Install the dbt packages listed in packages.yml
dbt deps

# Run seeds, snapshots, models and tests in dependency order,
# appending all output (stdout and stderr) to the log file
dbt build >> logs/run_dbt.log 2>&1
