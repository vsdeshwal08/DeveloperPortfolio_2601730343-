# DeveloperPortfolio

A Beginner Developer Ecosystem Portfolio by **Visvender Singh Deshwal** demonstrating core Computer Science fundamentals across Linux system administration, Bash shell scripting, Git & REST API workflows, technical documentation, and personal web presence.

- **Student:** Visvender Singh Deshwal
- **Roll Number:** 2601730343
- **Section:** G
- **Subject:** CS Fundamental
- **Mentor:** Mr. Hemanth Sir
- **GitHub Profile:** [https://github.com/vsdeshwal08](https://github.com/vsdeshwal08)
- **LinkedIn Profile:** [https://www.linkedin.com/in/visvender-singh-deshwal](https://www.linkedin.com/in/visvender-singh-deshwal)
- **Live Portfolio Website (GitHub Pages):** `https://vsdeshwal08.github.io/DeveloperPortfolio_2601730343`

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/          # Q1 — CO1 | System profile and Linux command outputs
├── ShellScripts/   # Q2 — CO2 | Bash automation scripts
├── API/            # Q3 — CO3 | API response JSON, Python script, and summary
├── Portfolio/      # Q4 — CO4 | Resume PDF and personalised learning roadmap
├── Screenshots/    # Supporting screenshots for all sections
├── index.html      # GitHub Pages portfolio website
├── .gitignore      # Ignores __pycache__/, *.pyc, .env, .DS_Store
└── README.md       # Project overview
```

---

## Sections Overview

### 1. Linux Commands & System Documentation (`Linux/`)
- [`Linux/system_profile.md`](Linux/system_profile.md) — Hardware & OS specification table, step-by-step decimal-to-binary (`75`) and binary-to-decimal (`110101`) conversions, and binary rationale.
- [`Linux/commands_output.txt`](Linux/commands_output.txt) — Captured output of `ls -la ~`, `ps aux | head -10`, `df -h`, and memory usage.

### 2. Shell Scripting & Automation (`ShellScripts/`)
- [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh) — Executable script generating a formatted system report saved to [`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).
- [`ShellScripts/backup.sh`](ShellScripts/backup.sh) — Executable script creating timestamped `.tar.gz` backups in `~/DeveloperPortfolio_Backups/` with logging to `backup.log`.

### 3. GitHub Repository & API Interaction (`API/`)
- [`API/github_profile.json`](API/github_profile.json) — Raw GitHub REST API response for `vsdeshwal08`.
- [`API/sample_posts.json`](API/sample_posts.json) — 100 public posts fetched from JSONPlaceholder.
- [`API/fetch_api.py`](API/fetch_api.py) — Python script querying both endpoints and printing a summary.
- [`API/api_summary.md`](API/api_summary.md) — Explanation of REST APIs, HTTP status codes (`200` / `404`), and `jq` filters.

### 4. Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html`)
- [`Portfolio/resume.pdf`](Portfolio/resume.pdf) — One-page technical resume.
- [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md) — Semester-wise learning roadmap (Full-Stack Development track).
- [`index.html`](index.html) — Responsive GitHub Pages portfolio website.

---

## Screenshots (`Screenshots/`)

- `Screenshots/backup_demo.png` — Terminal execution output of `./ShellScripts/backup.sh`.
- `Screenshots/github_profile.png` — GitHub profile page with bio, profile README, and pinned repository.
- `Screenshots/linkedin_profile.png` — LinkedIn profile page with education and `DeveloperPortfolio` project entry.
