# Interactive Data Engineering Resume

An interactive, data-driven resume and portfolio application built to showcase data engineering, analytics, and software development work and scale seamlessly with new career milestones.

## Pipeline Architecture

```text
data/raw/*.csv ──▶ scripts/ (R validation & Python ETL) ──▶ database/resume.db (SQLite) ──▶ app/ (Streamlit UI)
                          ▲                                                                      │
                          └────────────── .github/workflows/ (GitHub Actions CI) ◀───────────────┘
```

1. **Raw Data Layer (`data/raw/`):** Normalized source CSV files (`education.csv`, `experience.csv`, `projects.csv`, and `skills.csv`) with explicit primary/foreign key IDs.
2. **Transformation & Validation Layer (`scripts/`):** R (`tidyverse`) data quality checks and summary scripts alongside Python ETL scripts that clean, validate, and load records.
3. **Storage Layer (`database/`):** A serverless SQLite relational database (`resume.db`) populated from the validated CSV inputs.
4. **Application Layer (`app/`):** An interactive Streamlit web application hosted on Streamlit Community Cloud for filtering skills, projects, education, and experience.
5. **Automation Layer (`.github/workflows/`):** GitHub Actions workflows that run automated checks and keep data/builds consistent on repository updates.

## Repository Structure

* `data/raw/` — Normalized raw CSV datasets
* `scripts/` — R and Python data validation, transformation, and ETL scripts
* `database/` — SQLite database files and schema/query definitions
* `app/` — Interactive Streamlit application code
* `README.md` — Project overview and pipeline architecture

## Tech Stack

* **Version Control & CI/CD:** Git, GitHub, GitHub Actions
* **Programming & Data:** R (`tidyverse`), Python (`pandas`, `sqlite3`), SQL (SQLite)
* **Interactive UI & Hosting:** Streamlit, Streamlit Community Cloud
* **Editor & Environment:** Visual Studio Code on macOS