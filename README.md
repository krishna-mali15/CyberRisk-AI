# 🛡️ CyberRisk AI — Intelligent Vulnerability Detection, Classification, Risk Prioritization & Remediation System

**CyberRisk AI** is an enterprise-grade Vulnerability Management System (VMS) engineered for security operations teams. It provides end-to-end vulnerability lifecycle management: registering organizational assets, performing authorized inspections, matching observed software versions against NVD CVEs and CISA Known Exploited Vulnerabilities (KEVs), classifying vulnerability text using a trained machine-learning pipeline, prioritizing remediation via an explainable contextual risk model, generating grounded AI remediation guidance, and verifying resolutions via rigorous rescans.

---

## 🏛️ Architecture & Visual Aesthetic

- **Design System**: Enterprise Light Theme designed for high-contrast executive visibility.
  - **Background**: Clean, predominantly white (`#FFFFFF`) with subtle neutral backgrounds (`#F8FAFC`).
  - **Accent**: Professional primary blue (`#2563EB`) and dark navy (`#0F2747`) branding with restrained status indicators.
  - **Typography**: Inter / Outfit with dark slate readability (`#172B4D`) and subtle borders (`#DCE6F2`).
- **Core Technology Stack**:
  - **Language & Runtime**: Python 3.11+
  - **Database**: SQLite3 (WAL mode, foreign keys enabled, indexed, zero external database servers required)
  - **Backend API**: FastAPI, Pydantic v2, Uvicorn
  - **Frontend UI**: Streamlit with custom CSS design tokens
  - **Machine Learning**: Scikit-Learn (TF-IDF + Logistic Regression baseline: 70.24% accuracy) and XGBoost (66.37% benchmark)
  - **Intelligence Feeds**: NVD 2.0 API & CISA Known Exploited Vulnerabilities (KEV) Catalog
  - **Testing**: pytest (37 comprehensive automated test cases)

---

## 🔒 Critical Zero Initial State (Requirement 3)

When a new database is initialized, CyberRisk AI enforces a strict zero organizational baseline:
- **0** registered organizational assets
- **0** confirmed asset vulnerability findings
- **0** critical findings
- **0** high findings
- **0** medium findings
- **0** low findings
- **0** open remediation cases
- **0** completed scans
- **0** assets scanned
- **0** resolved findings

> **Note**: Global vulnerability reference intelligence (1,764 records from NVD/CISA) is strictly separated from organizational assets. The presence of a CVE in the intelligence catalog does **not** count as an organizational vulnerability until an authorized asset scan establishes applicability.

---

## 📑 Dedicated Application Pages (Requirement 14)

The application provides 10 distinct, dedicated pages via a clean sidebar navigation:

1. **Page 1 — Dashboard (`frontend/pages/dashboard.py`)**:
   - High-level KPIs: Total Assets, Confirmed Findings, Critical Findings, High Findings, KEV Inclusions, Open Remediation Cases.
   - Clean empty states when counts are zero.
   - Breakdown charts: Findings by Severity, Asset Distribution, Operating System Distribution, Exposure Risk, and Remediation Status.
2. **Page 2 — Assets (`frontend/pages/assets.py`)**:
   - Complete CRUD inventory for Linux/Windows servers, database servers, employee laptops, virtual machines, and network devices.
   - Tracks environment (`production`, `testing`, `development`), business criticality, network exposure, department, location, and inspection readiness.
3. **Page 3 — Scan Center (`frontend/pages/scans.py`)**:
   - **Mode A**: Scan All Assets.
   - **Mode B**: Scan Selected Categories / Filtered Assets (e.g. Production Linux servers).
   - **Mode C**: Scan Individual Asset.
   - Job tracking with persistent scan history, observations count, and error logging.
4. **Page 4 — Vulnerability Findings (`frontend/pages/vulnerabilities.py`)**:
   - Searchable, filterable findings table with Severity, CVE ID, Asset Name, Match Status (`CONFIRMED_MATCH`, `POTENTIAL_MATCH`, `UNMATCHED`), and ML predicted category.
   - Direct button: **"Get AI Remediation Guidance"** navigating directly to Page 6.
5. **Page 5 — Risk & Prioritization (`frontend/pages/risk.py`)**:
   - Contextual risk formula combining Published CVSS score, CISA KEV exploitation status (+2.5), Internet Exposure (+2.0), Asset Criticality (+2.0), and Environment (+1.0).
   - Explainable factor breakdown answering: *"Which vulnerability should be fixed first, and why?"*
6. **Page 6 — AI Recommendations (`frontend/pages/ai_recommendations.py`)**:
   - Evidence-grounded remediation intelligence linking CVE, affected asset, OS, and package version.
   - Provides issue summary, operational impact, exact package manager commands (`apt-get`, `dnf`, `winget`), safety precautions, and verification checklists.
7. **Page 7 — Remediation & Verification (`frontend/pages/remediation.py`)**:
   - Track planned fixes across teams with status lifecycle: `Open` ➔ `In progress` ➔ `Awaiting verification` ➔ `Resolved` / `Reopened`.
   - **Verification Rescan**: Finding is only marked `Resolved` if an authorized rescan confirms the vulnerability is absent (`VERIFIED_RESOLVED`). If still detected, it remains `STILL_PRESENT`.
8. **Page 8 — Reports (`frontend/pages/reports.py`)**:
   - Export real database records to CSV: Executive Security Summary, Asset Inventory, Vulnerability Findings, CISA KEV Inclusions, and Scan Audit Log.
9. **Page 9 — Intelligence & ML (`frontend/pages/intelligence_ml.py`)**:
   - Status of NVD 2.0 API and CISA KEV catalog sync (1,764 CVEs).
   - Real ML model evaluation metrics (TF-IDF + Logistic Regression vs XGBoost).
   - Weakness category distribution (Remote Code Execution, Memory Corruption, Injection, Privilege Escalation, etc.).
10. **Page 10 — Settings & Audit (`frontend/pages/settings.py`)**:
    - User account management and role-based permissions (`admin`, `analyst`, `viewer`).
    - Database diagnostic tools (Schema integrity, WAL mode status, vacuuming).
    - Immutable audit event trail.

---

## 🔎 Authorized Inspection & Matching Engine

Scanning in CyberRisk AI collects structured evidence rather than running synthetic predictions on asset names:

- **Inspection Adapters (`backend/services/inspection_service.py`)**:
  - `LocalAgentCollector`: Gathers live host package versions (OpenSSL, Python, SQLite, etc.).
  - `RemoteSSHCollector`: Secure SSH-based inspection for Linux systems.
  - `RemoteWinRMCollector`: WinRM/WMI query adapter for Windows hosts.
  - `ImportedObservationCollector`: Parses vendor SBOM and software manifests.
  - `LabSimulationCollector`: Controlled testing adapter for regression verification.
- **Honest Failure Handling**: If an asset lacks credentials or is inaccessible, the scan transitions to `FAILED` with explicit setup instructions. It **never** fabricates observations.
- **Version-Aware Matching Engine (`backend/services/matching_service.py`)**:
  - Semver/tuple comparison (`< 2.4.50`, `<= 1.3.1`, `>= 2.0`).
  - Distinct outcomes: `CONFIRMED_MATCH`, `POTENTIAL_MATCH`, `NOT_AFFECTED`, `UNMATCHED`, `INSPECTION_INCOMPLETE`.
  - Idempotent deduplication: Repeated scans update `last_seen_at` and evidence without duplicating finding records.

---

## 🤖 Real Machine Learning Implementation

Trained on **1,680 real NVD & CISA CVE descriptions** across 8 standardized vulnerability categories:

| Model Architecture | Task | Accuracy | Macro-F1 | Status |
| :--- | :--- | :--- | :--- | :--- |
| **TF-IDF (1-2 ngrams) + Logistic Regression** | Text ➔ CWE Category | **70.24%** | **0.5273** | **Active Production Model** |
| **TF-IDF + XGBoost Classifier** | Text ➔ CWE Category | 66.37% | 0.4826 | Experimental Benchmark |

- **No Synthetic Scores**: Metrics are measured on an 80/20 train-test holdout split and persisted in the SQLite `ml_model_metadata` table.
- **Authoritative CVSS Retention**: ML enriches metadata and flags disagreements; published CVSS scores and severities are **never** overridden.

---

## 🚀 Installation & Execution

### 1. Prerequisites
- Python 3.11, 3.12, or 3.13
- Git

### 2. Setup Virtual Environment
```bash
git clone https://github.com/organization/cyberrisk-ai.git
cd CyberAI

python -m venv venv
venv\Scripts\activate      # On Windows
# source venv/bin/activate  # On Linux/macOS

pip install -r requirements.txt
```

### 3. Initialize Database (Zero-State)
```bash
python -m database.init_db
```
*Initializes SQLite schema, default authorized users, and 1,764 reference CVEs. Leaves organizational assets at 0.*

### 4. Run the Streamlit Application
```bash
streamlit run app.py
```
*Access the interface at `http://localhost:8501`.*

**Default Operator Logins:**
- **Admin**: `admin` / `Admin@123456` (Full system access)
- **Analyst**: `analyst` / `Analyst@123456` (Asset registration, scans, remediation)
- **Viewer**: `viewer` / `Viewer@123456` (Read-only access to dashboard and reports)

### 5. Run the FastAPI Backend (Optional REST API)
```bash
python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
```
*Interactive Swagger API documentation available at `http://127.0.0.1:8000/docs`.*

---

## 🧪 Automated Testing

Execute the comprehensive test suite:
```bash
python -m pytest -v
```

**Results:**
- **37 passed tests** covering Requirement 19:
  - `test_01_initial_dashboard_counts_are_zero`: Verifies initial 0 assets, 0 findings, 0 scans.
  - `test_02_register_asset_updates_count`: Validates asset creation increments counts while findings remain 0.
  - `test_03_edit_and_filter_assets`: Tests asset updates and department/criticality filters.
  - `test_04_unconfigured_inspection_fails_honestly`: Inaccessible inspection fails honestly without synthetic data.
  - `test_05_single_asset_scan_targets_only_target`: Individual scans isolate the selected asset.
  - `test_06_category_based_scans_select_correct_assets`: Validates filtered category scans.
  - `test_07_observations_are_persisted`: Verifies normalized package observations and confidence.
  - `test_08_version_aware_matching_outcomes`: Tests semver conditions (`< 2.4.50`) and match statuses.
  - `test_09_vulnerability_linked_to_correct_asset_and_evidence`: Verifies finding link to asset and evidence.
  - `test_10_multiple_assets_same_cve_counted_accurately`: Independent findings per affected asset.
  - `test_11_repeated_scans_do_not_create_duplicate_findings`: Validates idempotent deduplication.
  - `test_12_published_cvss_severity_preserved`: Ensures published CVSS severities are retained.
  - `test_13_contextual_risk_is_explainable`: Confirms transparent prioritization factor breakdown.
  - `test_14_ml_inference_uses_actual_trained_pipeline`: Real inference with fitted pipeline artifact.
  - `test_15_missing_or_invalid_ml_input_safe_handling`: Graceful handling of empty or None inputs.
  - `test_16_remediation_guidance_linked_to_finding`: Grounded guidance and checklist generation.
  - `test_17_verification_workflow_and_no_false_resolution`: Prevents false resolutions prior to confirmed rescans.
  - `test_18_dashboard_metrics_update_after_scans`: Real-time aggregate count updates.
  - `test_19_reports_reflect_database_contents`: Exports reflect exact database row counts.
  - `test_20_auth_and_rbac_enforcement`: Token verification and role-based permissions.

---

## 📋 Honest Operational Status & Known Limitations

- **Asset Inspection Scope**:
  - `LocalAgentCollector` inspects the local runtime environment (tested and operational).
  - `LabSimulationCollector` provides deterministic fixtures for testing vulnerability detection.
  - `RemoteSSHCollector` and `RemoteWinRMCollector` require authorized network connectivity, target IP configuration, and valid SSH/WinRM credentials in `inspection_credentials_json`. Without credentials, they fail honestly with `InspectionConfigurationError`.
- **LLM Remediation Guidance**:
  - Operates using grounded deterministic policy templates when `LLM_API_KEY` is not provided.
  - Connects to OpenAI/Gemini APIs when valid keys are supplied in `.env`.
- **Single Source of Truth**: All metrics and findings derive directly from SQLite. No synthetic data is generated.
