CREATE TABLE IF NOT EXISTS new_jobs_found (
    id SERIAL PRIMARY KEY,
    company TEXT NOT NULL,
    position TEXT NOT NULL,
    date_applied TEXT,
    wfh TEXT,
    job_link TEXT,
    notes TEXT,
    interviews TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS applied (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS waiting_to_hear_back (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS pending (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS unresponsive (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS declined (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS withdrew (LIKE new_jobs_found INCLUDING ALL);
CREATE TABLE IF NOT EXISTS disappointed (LIKE new_jobs_found INCLUDING ALL);