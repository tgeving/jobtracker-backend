# jobtracker-backend

FastAPI + PostgreSQL REST API service powering the **JobFinder Application Tracker** (`tgeving/jobtracker-backend`).

---

## Architecture Overview

```mermaid
flowchart LR
    UI["jobtracker-frontend<br>(React + Vite :5173)"] -->|REST / JSON| API["FastAPI Server<br>(server.py :8000)"]
    API -->|psycopg / SQL| DB[(PostgreSQL Database)]
    QA["jobtracker-qa-automation<br>(Pytest + BE Dev Agent)"] -->|Schema & API Validation| API
```

---

## Prerequisites & Setup

- **Python 3.11+**
- **PostgreSQL 14+** running locally (default port `5432`)
- **`.env` file** at the repository root (excluded from Git via `.gitignore`)

### 1. Configure Environment Variables
Create a `.env` file in the root of `jobtracker-backend` with your local PostgreSQL connection details:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=job_tracker
DB_USER=postgres
DB_PASSWORD=your_postgres_password
```
*(Adjust variable names if your `DATABASE_URL` or connection module uses custom keys.)*

### 2. Install Dependencies & Run the Server
```powershell
# Create and activate a virtual environment (optional if using a shared venv)
python -m venv .venv
.\.venv\Scripts\Activate.ps1

# Install Python dependencies
pip install -r requirements.txt

# Start the FastAPI server with live reload
uvicorn server:app --host 127.0.0.1 --port 8000 --reload
```

Once running:
- **API Base URL:** `[http://127.0.0.1:8000](http://127.0.0.1:8000)`
- **Interactive Swagger Docs:** `[http://127.0.0.1:8000/docs](http://127.0.0.1:8000/docs)`
- **OpenAPI JSON Schema:** `[http://127.0.0.1:8000/openapi.json](http://127.0.0.1:8000/openapi.json)`

---

## Core API Endpoints

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/api/jobs/all` | Retrieve all tracked job applications and pipeline counts |
| `GET` | `/api/jobs/{bucket}` | Filter jobs by pipeline stage (`new_jobs_found`, `applied`, `waiting`, `pending`, `unresponsive`, `declined`, `withdrew`, `disappointed`) |
| `POST` | `/api/jobs` | Create a new job application entry |
| `PUT` / `PATCH` | `/api/jobs/{id}` | Update job details, notes, interview stages, or move between status buckets |
| `DELETE` | `/api/jobs/{id}` | Remove a job application record |

---

## QA & Test Automation Integration

Automated API contract verification and Pytest regression suites live in the companion repository **[`tgeving/jobtracker-qa-automation`](https://github.com/tgeving/jobtracker-qa-automation)**.

- **BE Dev Agent:** Inspects diffs in this repository alongside `[http://127.0.0.1:8000/openapi.json](http://127.0.0.1:8000/openapi.json)` to generate structured Acceptance Criteria.
- **Pytest API Suites:** Validate status codes, response payloads, and PostgreSQL state transitions against a running instance of this server.
