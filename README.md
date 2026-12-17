# JobFinder Application Tracker — Backend API (`jobtracker-backend`)

A **FastAPI + PostgreSQL** REST API and scraping service powering the **JobFinder Application Tracker** (`tgeving/jobtracker-backend`), paired with `jobtracker-frontend` and `tgeving/qa-automation`[cite: 3, 9].

---

## What This Repo Does

* Exposes RESTful JSON endpoints in `server.py` to create, read, filter, update, and delete job application entries across pipeline stages (`new_jobs_found`, `applied`, `waiting`, `pending`, `unresponsive`, `declined`, `withdrew`, `disappointed`)[cite: 9].
* Owns the PostgreSQL database schema in `schema.sql` and connects via PostgreSQL/SQL[cite: 8, 9].
* Includes TypeScript scraper modules under `scraper/` (`baseScraper.ts`, `jobscraper.ts`, `linkedInScraper.ts`) for job discovery[cite: 8].
* Integrates with `tgeving/qa-automation` where the BE Dev Agent inspects diffs alongside `/openapi.json` and Pytest suites validate API and database behavior[cite: 9].

---

## Architecture

```mermaid
flowchart TB
    FE["jobtracker-frontend<br/>(React + Vite :5173)"] -->|REST / JSON| API["server.py<br/>(FastAPI :8000)"]
    Scraper["scraper/<br/>(baseScraper, jobscraper,<br/>linkedInScraper)"] -->|Job Listings| API

    subgraph Backend ["jobtracker-backend"]
        API --> Endpoints["/api/jobs Endpoints<br/>CRUD & Bucket Filtering"]
        Endpoints --> DBConn["PostgreSQL Connection<br/>(psycopg / SQL)"]
    end

    DBConn -->|SQL| DB[("PostgreSQL Database<br/>job_tracker")]
    Schema["schema.sql"] -->|Schema Definition| DB

    subgraph QA ["tgeving/qa-automation"]
        BEAgent["BE Dev Agent<br/>(/openapi.json + Diffs)"]
        Pytest["Pytest API Suite"]
    end

    BEAgent -->|Schema & Diff Analysis| API
    Pytest -->|API Contract & State Tests| API
```

---

## Requirements & Prerequisites

* **Python:** `3.11+` with `pip`[cite: 9]
* **PostgreSQL:** `14+` running locally (default port `5432`)[cite: 9]
* **Node.js & npm:** Required if building or running the TypeScript scraper modules in `scraper/` (`package.json` / `tsconfig.json`)[cite: 8]
* **Git:** Required on `PATH`

---

## Setup & Installation

```powershell
# 1. Clone the repository
git clone [https://github.com/tgeving/jobtracker-backend.git](https://github.com/tgeving/jobtracker-backend.git)
cd jobtracker-backend

# 2. Create and activate a Python virtual environment
python -m venv .venv
.\.venv\Scripts\Activate.ps1

# 3. Install Python dependencies
pip install -r requirements.txt

# 4. Install Node dependencies (if running scraper scripts)
npm install
```

---

## Configuration

### Environment Variables (`.env`)

Create a `.env` file in the root of `jobtracker-backend` (excluded from Git via `.gitignore`)[cite: 8, 9]:

| Variable | Required? | Default / Example | Purpose |
| :--- | :--- | :--- | :--- |
| `DB_HOST` | Yes | `localhost` | PostgreSQL server host address[cite: 9]. |
| `DB_PORT` | Yes | `5432` | PostgreSQL server port[cite: 9]. |
| `DB_NAME` | Yes | `job_tracker` | Target PostgreSQL database name[cite: 9]. |
| `DB_USER` | Yes | `postgres` | PostgreSQL username[cite: 9]. |
| `DB_PASSWORD` | Yes | `your_postgres_password` | PostgreSQL user password[cite: 9]. |

*(Adjust variable names if your connection module uses custom keys or a `DATABASE_URL`.)*[cite: 9]

### Initialize PostgreSQL Schema

Apply `schema.sql` to your PostgreSQL database before starting the API server[cite: 8, 9]:

```powershell
psql -U postgres -d job_tracker -f schema.sql
```

---

## How to Run It

### Start the FastAPI Development Server

```powershell
uvicorn server:app --host 127.0.0.1 --port 8000 --reload
```

Once running[cite: 9]:
* **API Base URL:** `http://127.0.0.1:8000`[cite: 9]
* **Interactive Swagger Docs:** `http://127.0.0.1:8000/docs`[cite: 9]
* **OpenAPI JSON Schema:** `http://127.0.0.1:8000/openapi.json`[cite: 9]

---

## Core API Endpoints

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/api/jobs/all` | Retrieve all tracked job applications and pipeline counts[cite: 9] |
| `GET` | `/api/jobs/{bucket}` | Filter jobs by pipeline stage (`new_jobs_found`, `applied`, `waiting`, `pending`, `unresponsive`, `declined`, `withdrew`, `disappointed`)[cite: 9] |
| `POST` | `/api/jobs` | Create a new job application entry[cite: 9] |
| `PUT` / `PATCH` | `/api/jobs/{id}` | Update job details, notes, interview stages, or move between status buckets[cite: 9] |
| `DELETE` | `/api/jobs/{id}` | Remove a job application record[cite: 9] |

---

## QA & Test Automation Integration

Automated API contract verification and Pytest regression suites live in the companion repository **[`tgeving/qa-automation`](https://github.com/tgeving/qa-automation)**[cite: 9].

* **BE Dev Agent:** Inspects diffs in this repository alongside `http://127.0.0.1:8000/openapi.json` to generate structured Acceptance Criteria[cite: 9].
* **Pytest API Suites:** Validate status codes, response payloads, and PostgreSQL state transitions against a running instance of this server[cite: 9].

---

## Folder Structure

```text
jobtracker-backend/
├── .github/
│   └── workflows/
├── node_modules/
├── scraper/
│   ├── baseScraper.ts          # Base scraper class/utilities
│   ├── jobscraper.ts           # Core job scraping logic
│   ├── linkedInScraper.ts      # LinkedIn job scraper implementation
│   └── tsconfig.json           # TypeScript config for scraper scripts
├── .env                        # Local environment variables (gitignored)
├── .gitignore
├── package-lock.json
├── package.json
├── README.md
├── schema.sql                  # PostgreSQL database schema
└── server.py                   # FastAPI application and /api/jobs routes
```