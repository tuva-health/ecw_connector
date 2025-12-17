# eCW Tuva Connector
Welcome! This is an early release of the eCW connector for Tuva, based on eClinicalWorks' EHR system. 
It is a WORK IN PROGRESS and may have incomplete data coverage and known issues. 

## eCW Connector Setup Guide
This guide walks you through setting up the ECW Connector project from statch. It covers prerequisites, project setup, and how to work with the connector and The Tuva Project.

## What is a Connector?

A connector is an on-ramp to the Tuva Data Model for a single data source. It maps raw data from a single source to the Tuva Input Layer, bridging the gap between the incoming raw data schema and the schema that the Tuva Data Model expects.

## Prerequisites

Before you begin, ensure your machine has the following installed:

### 1. Install Homebrew (if not already installed)
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. Install Python 3
```bash
brew install python3
```

Verify installation:
```bash
python3 --version
```

### 3. Install Git (if not already installed)
```bash
brew install git
```

Verify installation:
```bash
git --version
```

## Project Setup

### Step 1: Clone the Repository
```bash
# Navigate to your desired directory
cd ~/projects

# Clone the repository
git clone <your-repository-url> ecw_connector

# Navigate into the project
cd ecw_connector
```

### Step 2: Create and Activate Virtual Environment

Create the virtual environment:
```bash
python3 -m venv venv
```

Activate the virtual environment:
```bash
source venv/bin/activate
```

> **Note**: You'll need to activate the virtual environment every time you work on this project. Your terminal prompt will show `(venv)` when the environment is active.

To deactivate later:
```bash
deactivate
```

### Step 3: Install Python Dependencies

Upgrade pip and install requirements:
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

This installs:
- `dbt-core` (version 1.10.5)
- `dbt-snowflake` (version 1.9.2)
- `sqlfluff` (version 3.3.1) - SQL linting
- `sqlfluff-templater-dbt` (version 3.3.1)

### Step 4: Configure dbt Profile

The project uses DuckDB as the data warehouse.

1. The default configuration uses DuckDB with a local database file (`ecw_database.duckdb`). If you need to modify the configuration, edit `profiles.yml`.

**Note**: If you're using a different data warehouse (Snowflake, BigQuery, etc.), you'll need to:
- Update `profiles.yml` with your warehouse credentials
- Update `requirements.txt` to include the appropriate dbt adapter (e.g., `dbt-bigquery`, `dbt-postgres`)

### Step 5: Install dbt Packages

Install the required dbt packages (including The Tuva Project):
```bash
dbt deps
```

This will download and install packages defined in `packages.yml` into the `dbt_packages/` directory.

### Step 6: Verify Setup

Check that dbt can connect to your database:
```bash
dbt debug
```

If everything is configured correctly, you should see all checks pass with green checkmarks.

## Working with the Project

### Load Seed Data (Optional)

If you want to load the CSV files in the `seeds/` directory:
```bash
dbt seed
```

This project includes 26 ECW sample data files including patients, encounters, diagnoses, vitals, lab data, immunizations, billing data, and reference tables.

### Run Connector Models

Run the connector's input layer models:
```bash
dbt run --select tag:input_layer
```

Or run all models:
```bash
dbt run
```

### Run The Tuva Project with Data Quality Intelligence (DQI)

Once the connector models are complete, run the entire Tuva Project:
```bash
dbt build --select the_tuva_project
```

The Tuva Project includes **over 600 Data Quality Intelligence (DQI) tests** that evaluate how well the data is mapped and highlight any data quality problems.

### Run Tests

Execute data quality tests:
```bash
# Run all tests
dbt test

# Run tests on specific models
dbt test --select medical_claim
```

### Generate Documentation

Generate and serve project documentation:
```bash
dbt docs generate
dbt docs serve
```

This will open your browser with interactive documentation at `http://localhost:8080`.

## Project Structure

```
ecw_connector/
├── models/
│   ├── staging/          # Light transformations, data typing
│   ├── intermediate/     # Major transformations, deduplication
│   └── final/            # Output models for Tuva Project Input Layer
├── seeds/                # CSV reference data files
├── tests/                # Custom data tests
├── macros/               # Custom SQL macros
├── analyses/             # Ad-hoc analysis queries
├── dbt_project.yml       # Project configuration
├── profiles.yml          # Database connection settings
├── packages.yml          # dbt package dependencies
└── requirements.txt      # Python dependencies
```

## Understanding the Project

### Model Structure

The connector uses a three-stage transformation approach:

- **Staging** (`models/staging/`): Light transformations and data typing
- **Intermediate** (`models/intermediate/`): Major transformations, deduplication, and business logic
- **Final** (`models/final/`): Output models formatted for the Tuva Project Input Layer

## Common Commands Reference

| Command | Description |
|---------|-------------|
| `source venv/bin/activate` | Activate virtual environment |
| `deactivate` | Deactivate virtual environment |
| `dbt debug` | Verify dbt configuration |
| `dbt deps` | Install dbt packages |
| `dbt seed` | Load CSV seed files |
| `dbt run` | Execute all models |
| `dbt run --select tag:input_layer` | Run only connector models |
| `dbt build --select the_tuva_project` | Run Tuva Project with DQI tests |
| `dbt test` | Run all tests |
| `dbt docs generate` | Generate documentation |
| `dbt docs serve` | Serve documentation locally |

## Troubleshooting

### Virtual Environment Issues
If you get "command not found" errors after activating the virtual environment:
```bash
# Deactivate and recreate
deactivate
rm -rf venv/
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### dbt Connection Issues
If `dbt debug` fails:
- Check that `profiles.yml` exists and has correct settings
- Verify database credentials if using a remote warehouse
- Ensure the database file path is correct for DuckDB

### Missing Packages
If you see errors about missing packages:
```bash
dbt deps
```

## Key Resources

### Tuva Resources
- [The Tuva Project Documentation](https://thetuvaproject.com/)
- [The Tuva Project dbt Docs](https://tuva-health.github.io/tuva/#!/overview/)
- [The Tuva Project on dbt Hub](https://hub.getdbt.com/tuva-health/the_tuva_project/latest/)
- [Claims Mapping Guide](https://thetuvaproject.com/getting-started/mapping-guide)
- [Data Quality Intelligence (DQI)](https://thetuvaproject.com/data-quality)
- [Handling Adjustments, Denials, and Reversals](https://thetuvaproject.com/knowledge/claims-data/adjustments-denials-reversals)

### Example Connectors
- [Medicare CCLF Connector](https://github.com/tuva-health/medicare_cclf_connector/tree/main/models/intermediate)
- [Medicare LDS Connector](https://github.com/tuva-health/medicare_lds_connector/tree/main/models/intermediate)

### dbt Resources
- [dbt Documentation](https://docs.getdbt.com/)
- [dbt Discourse](https://discourse.getdbt.com/) - Q&A
- [dbt Community Slack](https://community.getdbt.com/)
- [dbt Events](https://events.getdbt.com)
- [dbt Blog](https://blog.getdbt.com/)

### Other Resources
- [DuckDB Documentation](https://duckdb.org/docs/)

## Support

For issues specific to this connector, please refer to the main [README.md](README.md) or open an issue in the repository.
