# SkyShield AI — Airport Wildlife Collision Risk Intelligence

> "Intelligence for Safer Skies."

A full-stack, enterprise-minimalist **Airport Wildlife Collision Risk Intelligence Platform** built with **React + TypeScript + Vite + Tailwind CSS + Recharts + Framer Motion**, powered by a **Python 3.12 + FastAPI + SQLite + Scikit-learn + XGBoost + ReportLab** Machine Learning backend.

Designed with realistic **neutral water-droplet glassmorphism** over an architectural airport terminal backdrop — prioritizing clarity, analytical honesty, and zero fake predictions.

---

## Quick Start (One Command on Windows)

```powershell
.\start.ps1
```

This opens:
- **Dashboard**: `http://localhost:5173`
- **FastAPI Swagger Docs**: `http://127.0.0.1:8000/docs`

### Manual Start (2 Terminals)

```powershell
# Terminal 1 — FastAPI ML Backend
backend\.venv\Scripts\python.exe -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000

# Terminal 2 — React Frontend (proxies /api -> http://127.0.0.1:8000)
npm run dev
```

### Rebuild Data Pipeline / Retrain ML Models

```powershell
# Rebuild SQLite DB from raw-data/ + verified OurAirports coordinates
backend\.venv\Scripts\python.exe -m backend.app.data_pipeline

# Retrain & benchmark all 10 ML models chronologically
backend\.venv\Scripts\python.exe -m backend.app.train_models
```

---

## Full-Stack Architecture

```
├── src/                        # React 18 + TypeScript + Tailwind v4 Frontend
│   ├── components/             # GlassCard, KpiCard, Sidebar, TopBar, FilterBar, Badge, SettingsModal
│   ├── pages/                  # 9 complete interactive intelligence modules
│   ├── services/api.ts         # Typed FastAPI client (via Vite /api proxy)
│   └── data/DataContext.tsx    # Static archive fallback & global scope state
├── SkyShield_AI/               # Executed Notebooks, Processed Data & ML Artifacts
│   ├── ML_Models/              # 5 executed Jupyter notebooks (.ipynb)
│   ├── processed_data/         # Cleaned & engineered CSV exports
│   └── models/                 # severity_model.joblib, forecast_model.joblib, species_cluster_model.joblib, reports
├── backend/                    # Python 3.12 + FastAPI + ML Backend
│   ├── app/
│   │   ├── data_pipeline.py    # Cleaning, audit, OurAirports join -> SQLite DB
│   │   ├── train_models.py     # Chronological train/val/test for 10 ML models
│   │   ├── analytics_engine.py # Modules 01–05 & 07 SQLite analytics & insights
│   │   ├── prediction_engine.py# Joblib inference, local factor deltas, audit log
│   │   ├── report_engine.py    # Server-side ReportLab PDF & CSV export
│   │   └── main.py             # FastAPI REST API server
│   ├── data/                   # skyshield.db, dataset_audit.json, airport_coordinates.json
│   └── README.md               # Detailed backend documentation
├── raw-data/                   # Figshare 33095561 source CSVs (.csv.gz)
├── public/                     # Static JSON rollups, CSV downloads & terminal backdrop
└── start.ps1                   # One-click Windows launcher
```

---

## All 9 Interactive Modules

1. **Overview** — Dynamic KPIs, strike trend, damage status donut, top airports/species, geographic distribution, grounded insights, and searchable/sortable/paginated incident records table.
2. **Risk Intelligence** — Centralized **4-tier** composite risk engine (`CRITICAL / HIGH / MODERATE / LOW`), major species-group contributors, recommended preventive actions, multi-airport comparison (up to 4), and frequency vs. severity scatter matrix.
3. **Airport Analytics** — Dossier for all 455 rollup airports with live API risk rank, 5-year trend, verified coordinates/elevation, side-by-side comparison, species mix, and exact damage codes (`D`, `S`, `M`, `M?`, `N`, `Unrecorded`).
4. **Wildlife Intelligence** — Species rankings, identification coverage donut, multi-species yearly trends, live taxonomic group severity profiles, and highest damage-rate species (`≥100` known reports).
5. **Temporal Analytics** — Complete vs. partial-2026 toggle, stacked damage composition, damage-rate trajectory, era averages, YoY shifts, Year × Damage heatmap, and explicit Temporal Field Availability Matrix.
6. **Geographic Intelligence** — Toggleable **Verified Airport Coordinate Map** (`450 / 455` real ICAO coordinates from OurAirports CC0) and U.S. State schematic tile cartogram, plus regional breakdown and state drilldowns.
7. **ML Prediction Center** — Live **Damage Severity Classifier** (probability, 4-tier classification, local contributing factors vs. global baseline, historical support confidence), **2026 Annual Strike Forecast** (predicted count, 80% range, 2018–2025 + partial 2026 chart), full **Model Metrics Benchmarks**, and **SQLite Prediction Audit Log**.
8. **Reports & Insights** — Live SQLite-computed insights, server-side **Executive PDF (ML + Risk)** via ReportLab, **4-Tier Risk CSV**, and client-side CSV/PDF exports.
9. **About SkyShield** — Source attribution, missingness & duplicate-retention audit, live ML verification card, schema transparency, and ethical boundaries.

---

## Machine Learning Results (Strict Chronological Validation)

| Task | Selected Model | Split | Holdout Test Metrics |
| --- | --- | --- | --- |
| **Damage Severity Classification** (`D/S/M/M?` vs `N`) | **HistGradientBoosting** (`severity-v1.0`) | Train `1990–2021` / Val `2022–2023` / Test `2024–2025` | ROC-AUC **`0.8171`**, F1 **`0.4126`**, Brier **`0.0451`** |
| **Annual Strike Volume Forecast** (airport × year lags) | **Ridge Regression** (`forecast-v1.0`) | Train `1995–2022` / Val `2023` / Test `2024–2025` | MAE **`9.68`**, RMSE **`22.52`**, R² **`0.9171`**, 4-Tier Acc **`70.44%`** |

*Also benchmarked*: XGBoost, Random Forest, Decision Tree, Logistic Regression, and Naive Persistence (full table visible in Prediction Center → Model Metrics and `SkyShield_AI/models/model_metrics.json`).

---

## Data Sources & Honest Limitations

- **Wildlife Strikes**: FAA-Derived Wildlife Strike Rollups — [Figshare 33095561](https://figshare.com/articles/dataset/33095561) (CC BY 4.0), referenced in [`omgahukar72/PS08`](https://github.com/omgahukar72/PS08) (`354,556` rows, `1990–2026` with `2026` partial).
- **Airport Coordinates**: [OurAirports](https://davidmegginson.github.io/ourairports-data/airports.csv) (CC0 public domain) — airport center coordinates only, **not** individual incident impact points.
- **Duplicate Note**: `204,534` rows (`57.69%`) are identical 8-column signatures because the rollup omits `incident_id` and date/time; they represent real separate strikes and are retained intentionally.
- **Limitations**: Month/season, time-of-day, weather, flight phase, altitude, aircraft type, and flight operations counts are absent from the source dataset and are **never fabricated**. Damage severity estimates probability of recorded damage *given a reported strike*, not live per-flight collision probability.
