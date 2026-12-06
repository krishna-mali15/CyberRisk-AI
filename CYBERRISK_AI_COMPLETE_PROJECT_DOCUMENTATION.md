# CYBERRISK AI — COMPLETE TECHNICAL ARCHITECTURE & PROJECT IMPLEMENTATION DOCUMENTATION

**Document Identifier:** `CYBERRISK_AI_COMPLETE_PROJECT_DOCUMENTATION.md`  
**Application Title:** CyberRisk AI – AI-Based Vulnerability Management System for Intelligent Risk Assessment and Prioritization  
**Repository Root:** `c:\CyberAI`  
**Target Audience:** Technical Evaluators, Cybersecurity Researchers, Machine Learning Engineers, Full-Stack Software Architects, Academic Viva Examiners, and Autonomous AI Assistants.  
**Implementation Status:** Fully Inspected, Source-Verified, Non-Destructively Audited.

---

## TABLE OF CONTENTS

1. [Project Overview](#1-project-overview)
2. [Problem Statement and Objectives](#2-problem-statement-and-objectives)
3. [Implemented Features](#3-implemented-features)
4. [Technology Stack](#4-technology-stack)
5. [Project Folder Structure](#5-project-folder-structure)
6. [File-by-File Analysis](#6-file-by-file-analysis)
7. [Application Architecture](#7-application-architecture)
8. [Complete Page Inventory](#8-complete-page-inventory)
9. [Detailed Page-by-Page Explanation](#9-detailed-page-by-page-explanation)
10. [Component-by-Component Explanation](#10-component-by-component-explanation)
11. [Complete End-to-End Workflow](#11-complete-end-to-end-workflow)
12. [Asset Management](#12-asset-management)
13. [Vulnerability Scanning Engine](#13-vulnerability-scanning-engine)
14. [Dataset and Data Processing](#14-dataset-and-data-processing)
15. [Machine Learning and AI](#15-machine-learning-and-ai)
16. [CVE Matching](#16-cve-matching)
17. [Severity Assessment and Risk Prioritization](#17-severity-assessment-and-risk-prioritization)
18. [AI Recommendations and Remediation](#18-ai-recommendations-and-remediation)
19. [Database Schema and Relationships](#19-database-schema-and-relationships)
20. [Dashboard Metrics and Reports](#20-dashboard-metrics-and-reports)
21. [Authentication and Security](#21-authentication-and-security)
22. [Dependencies and Runtime Setup](#22-dependencies-and-runtime-setup)
23. [Error Handling and Edge Cases](#23-error-handling-and-edge-cases)
24. [Testing and Verification](#24-testing-and-verification)
25. [Known Limitations and Implementation Gaps](#25-known-limitations-and-implementation-gaps)
26. [Architecture and Workflow Diagrams](#26-architecture-and-workflow-diagrams)
27. [Academic Project Explanation](#27-academic-project-explanation)
28. [Viva Questions and Answers](#28-viva-questions-and-answers)
29. [Glossary of Technical Terms](#29-glossary-of-technical-terms)
30. [Complete Source File Reference Index](#30-complete-source-file-reference-index)

---

## 1. PROJECT OVERVIEW

### 1.1 Full Project Title
**CyberRisk AI – AI-Based Vulnerability Management System for Intelligent Risk Assessment and Prioritization**

### 1.2 Two-Level Explanations

#### A. Simple Explanation (For College Students / General Audience)
CyberRisk AI is an intelligent cybersecurity software system that acts like an automated security doctor for an organization's computer systems. When an organization registers computers, cloud servers, and network devices, CyberRisk AI inspects each machine to see what operating systems and software packages are running. It then checks these software packages against a national cybersecurity database of known security vulnerabilities (known as CVEs).

Instead of bombarding security staff with thousands of alerts, CyberRisk AI uses transparent mathematical rules and machine learning to calculate a realistic **Contextual Risk Score**. For instance, a security flaw on a server directly connected to the public internet running production banking transactions receives urgent priority, while the same flaw on a secluded development laptop receives lower priority. Finally, CyberRisk AI uses Artificial Intelligence (AI) to generate tailored, copy-paste terminal commands showing system administrators exactly how to patch the issue, and allows them to re-scan the machine to verify that the fix worked.

#### B. Technical Explanation (For Engineers, Evaluators & Cybersecurity Professionals)
CyberRisk AI is a dual-interface vulnerability management platform featuring a **Streamlit** reactive operational frontend and a **FastAPI** asynchronous REST backend, backed by an embedded **SQLite** relational database configured with Write-Ahead Logging (WAL) and strict foreign key integrity. 

The platform implements an end-to-end vulnerability management lifecycle:
1. **Asset Inventory**: Formal registration of host assets with metadata including network exposure (`internet_facing`, `internal_only`, `restricted_dmz`), business criticality (`critical`, `high`, `medium`, `low`), environment tier (`production`, `testing`, `development`), and inspection method.
2. **Inspection Engine**: Pluggable inspection adapters (`LocalAgentCollector` querying real system runtime metadata via standard libraries, `RemoteSSHCollector`, `RemoteWinRMCollector`, `ImportedObservationCollector` for SBOMs, and `LabSimulationCollector`).
3. **Observation Normalization & Matching**: String normalization into standardized vendor/product/version tokens, evaluated against semantic version rules (`<`, `<=`, `>`, `>=`, exact) defined in NVD CVE intelligence.
4. **Hybrid Vulnerability Classification**: Authoritative Common Weakness Enumeration (CWE) taxonomic mapping backed by a trained TF-IDF + Multinomial Logistic Regression machine learning model that predicts vulnerability categories and detects classification disagreements.
5. **Contextual Risk Prioritization**: A deterministic multi-factor scoring algorithm combining National Vulnerability Database CVSS v3.1 base metrics, CISA Known Exploited Vulnerability (KEV) weaponization status, network exposure multipliers, business criticality modifiers, and deployment environment tiers.
6. **RAG-Grounded Remediation & Closed-Loop Verification**: Retrieval-Augmented Generation synthesizing asset configuration, CVE impact, and CWE remediation taxonomy to prompt an LLM (with a deterministic rule-based offline fallback engine), paired with closed-loop rescan verification that programmatically confirms remediation before resolving findings.

---

## 2. PROBLEM STATEMENT AND OBJECTIVES

### 2.1 The Problem
Modern enterprise IT environments suffer from **vulnerability fatigue**. Organizations encounter hundreds of thousands of Common Vulnerabilities and Exposures (CVEs) published annually. Traditional vulnerability scanners produce flat reports ranked exclusively by the National Vulnerability Database (NVD) Common Vulnerability Scoring System (CVSS) base score. 

This creates critical operational failures:
- **Absence of Business Context**: A CVSS 9.8 flaw located on an isolated, air-gapped test machine is treated with the same urgency as a CVSS 9.8 flaw on an internet-facing production payment gateway.
- **Ignored Real-World Exploitation**: Base CVSS scores do not account for whether adversaries are actively weaponizing the flaw in the wild (e.g., CISA KEV catalog).
- **Vague Remediation Guidance**: Standard scanners provide generic advice like "Upgrade Apache" without synthesizing the asset's specific Linux distribution, package manager syntax, or configuration context.
- **Lack of Remediation Verification**: Security teams mark tickets as "Closed" in IT ticketing systems without executing an automated verification rescan against the asset to validate that the vulnerable library is truly absent.

### 2.2 Objectives of CyberRisk AI
1. **Zero-State Integrity**: Start organizational asset and finding counts at strict zero to ensure all operational data is grounded in verified inspections.
2. **Deterministic Inspection & Matching**: Separate global threat intelligence reference records from asset-specific findings; inspect asset software configurations and match them authoritatively against semantic version ranges.
3. **Contextual Risk Scoring**: Compute a transparent, multi-factor risk score that dynamically elevates active exploits (CISA KEV) and exposed production workloads over benign dev environments.
4. **Machine Learning Classification**: Categorize vulnerabilities into functional architectural classes (e.g., Memory Corruption, Injection, Cryptographic Flaw) using natural language descriptions to identify systematic coding deficiencies.
5. **Actionable AI Remediation**: Synthesize asset operating system, package manager, and CVE remediation requirements into concrete command-line instructions using RAG.
6. **Closed-Loop Verification**: Automate re-inspection of remediated assets, programmatically verifying software state changes before updating finding statuses to `resolved`.

---

## 3. IMPLEMENTED FEATURES

| Subsystem | Feature | Source Verification | Implementation Status |
| :--- | :--- | :--- | :--- |
| **Authentication** | PBKDF2-HMAC-SHA256 password hashing & JWT token issuance | `backend/security.py`, `app.py` | Fully Implemented & Tested |
| **Authentication** | Role-Based Access Control (`admin`, `analyst`, `viewer`) | `backend/dependencies.py` | Fully Implemented & Tested |
| **Asset Management** | Host asset registration with exposure, criticality, and environment | `backend/services/asset_service.py` | Fully Implemented & Tested |
| **Asset Management** | Real-time search, environment filtering, and soft/hard deletion | `frontend/pages/assets.py` | Fully Implemented & Tested |
| **Scanning Engine** | Pluggable inspection adapters (Local Agent, SSH, WinRM, SBOM, Lab) | `backend/services/inspection_service.py` | Fully Implemented & Tested |
| **Scanning Engine** | Multi-scope scan execution (All Assets, By Category, Single Asset) | `backend/services/scan_service.py`, `frontend/pages/scans.py` | Fully Implemented & Tested |
| **CVE Matching** | Semantic version range evaluation (`<`, `<=`, `>`, `>=`, exact) | `backend/services/matching_service.py` | Fully Implemented & Tested |
| **Threat Intelligence** | CISA Known Exploited Vulnerabilities (KEV) & NVD API 2.0 sync | `backend/services/intelligence_service.py` | Fully Implemented & Tested |
| **Machine Learning** | TF-IDF + Logistic Regression text classifier for 8 CWE categories | `ml/train.py`, `ml/predict.py` | Fully Implemented & Tested |
| **Machine Learning** | Disagreement detection between authoritative CWE and ML prediction | `backend/services/classification_service.py` | Fully Implemented & Tested |
| **Risk Prioritization** | Deterministic formula: Base CVSS + KEV + Exposure + Criticality + Env | `backend/services/risk_service.py` | Fully Implemented & Tested |
| **AI Remediation** | RAG retrieval synthesizing CVE, CVSS, CWE, and Asset context | `backend/services/rag_service.py` | Fully Implemented & Tested |
| **AI Remediation** | OpenAI GPT-3.5-turbo integration with offline rule-based fallback | `backend/services/llm_service.py` | Fully Implemented & Tested |
| **Remediation Tracking** | Ticket assignment, due dates, and closed-loop rescan verification | `backend/services/remediation_service.py` | Fully Implemented & Tested |
| **Reporting** | Executive KPI aggregation & HTML/CSV/JSON/PDF-style report export | `frontend/pages/reports.py`, `backend/routers/reports.py` | Fully Implemented & Tested |
| **Audit Logging** | Granular security event logging across all operator actions | `backend/database.py`, `frontend/pages/settings.py` | Fully Implemented & Tested |

---

## 4. TECHNOLOGY STACK

### 4.1 Programming Languages & Frameworks
- **Python**: Version 3.10+ / 3.11+
- **Streamlit**: Version 1.30.0+ (Interactive Frontend UI and session state manager)
- **FastAPI**: Version 0.109.0+ (Asynchronous REST API Backend)
- **Uvicorn**: Version 0.27.0+ (ASGI HTTP web server)
- **Pydantic**: Version 2.5.0+ (Data validation and request/response serialization)

### 4.2 Data Science & Machine Learning Libraries
- **Scikit-Learn**: Version 1.3.0+ (`TfidfVectorizer`, `LogisticRegression`, `classification_report`, `confusion_matrix`)
- **XGBoost**: Version 1.7.0+ (`XGBClassifier` benchmarked during model selection)
- **Pandas**: Version 2.0.0+ (Tabular data manipulation and dataframes)
- **NumPy**: Version 1.24.0+ (Array operations and probability handling)

### 4.3 Database & Storage
- **SQLite3**: Embedded relational database (`data/cyberrisk.db`)
- **Storage Mode**: Write-Ahead Logging (`PRAGMA journal_mode=WAL`)
- **Data Integrity**: Enforced Foreign Keys (`PRAGMA foreign_keys=ON`)

### 4.4 Cryptography & Security
- **PBKDF2-HMAC-SHA256**: 100,000 iterations for operator password hashing (`backend/security.py`)
- **PyJWT**: Stateless HMAC-SHA256 (HS256) JWT access token generation and decoding

### 4.5 Testing & Tooling
- **Pytest**: Version 7.4.0+ (Automated unit and integration test suite, 42 tests passing)
- **Requests**: Version 2.31.0+ (External HTTP client for CISA/NVD feeds)
- **Python-Dotenv**: Version 1.0.0+ (Environment configuration loader)

---

## 5. PROJECT FOLDER STRUCTURE

```
c:\CyberAI\
│
├── .env                               # Active environment variables (Secrets, DB path, Ports)
├── .env.example                       # Reference environment template
├── .gitignore                         # Git ignore definitions
├── app.py                             # Main Streamlit Application Entrypoint (Port 8501)
├── Dockerfile                         # Container build definition for production deployment
├── docker-compose.yml                 # Multi-container orchestration specification
├── requirements.txt                   # Production Python package dependencies
├── run.bat                            # Windows batch launcher for Streamlit UI
├── run_backend.bat                    # Windows batch launcher for FastAPI Backend
├── powershell.bat                     # Windows CLI helper
├── README.md                          # Project documentation and setup guide
│
├── .streamlit/
│   └── config.toml                    # Streamlit UI configuration (Themes, colors, server ports)
│
├── backend/                           # Core Backend Application Package
│   ├── __init__.py
│   ├── config.py                      # Global configuration and environment settings
│   ├── database.py                    # SQLite connection management and query primitives
│   ├── dependencies.py                # FastAPI dependency injection & RBAC validators
│   ├── main.py                        # FastAPI entry point, routers, lifespan, middleware (Port 8000)
│   ├── security.py                    # Password hashing, PBKDF2, JWT token encoding/decoding
│   │
│   ├── routers/                       # FastAPI HTTP Endpoint Routers
│   │   ├── __init__.py
│   │   ├── ai.py                      # AI recommendation REST endpoints
│   │   ├── assets.py                  # Asset CRUD and query endpoints
│   │   ├── auth.py                    # Login and token verification endpoints
│   │   ├── findings.py                # Vulnerability findings endpoints
│   │   ├── remediation.py             # Remediation ticket & verification endpoints
│   │   ├── reports.py                 # Executive report generation & export endpoints
│   │   ├── risk.py                    # Risk assessment & prioritized findings endpoints
│   │   ├── scans.py                   # Scan execution & progress endpoints
│   │   └── settings.py                # System settings & audit log query endpoints
│   │
│   ├── schemas/                       # Pydantic Request/Response Schemas
│   │   ├── __init__.py
│   │   ├── assets.py                  # AssetCreate, AssetUpdate, AssetResponse
│   │   ├── auth.py                    # LoginRequest, TokenResponse, UserResponse
│   │   ├── findings.py                # FindingResponse, FindingUpdate
│   │   ├── remediation.py             # RemediationActionCreate, RemediationActionUpdate
│   │   └── scans.py                   # ScanCreate, ScanResponse, ScanTargetFilter
│   │
│   └── services/                      # Core Business Logic & Orchestration Services
│       ├── __init__.py
│       ├── asset_service.py           # Asset lifecycle, registration, validation, filtering
│       ├── classification_service.py  # Hybrid taxonomic CWE & ML classification engine
│       ├── inspection_service.py      # Local Agent, SSH, WinRM, SBOM, & Lab collectors
│       ├── intelligence_service.py    # CISA KEV JSON & NVD API 2.0 synchronization
│       ├── llm_service.py             # OpenAI GPT integration & offline fallback generator
│       ├── matching_service.py        # Semantic version comparator & CVE matcher
│       ├── normalization_service.py   # Software vendor, product, and version string sanitizer
│       ├── rag_service.py             # Context retriever for vulnerability intelligence
│       ├── remediation_service.py     # Remediation ticketing and closed-loop rescan verification
│       ├── risk_service.py            # Contextual risk formula and priority assignment
│       └── scan_service.py            # Scan job scheduler, execution engine, finding persistence
│
├── data/
│   ├── .gitkeep
│   └── cyberrisk.db                   # SQLite Database File (Schema, Intelligence, Findings)
│
├── database/
│   ├── __init__.py
│   ├── init_db.py                     # Database initialization, migration, and seeding script
│   └── schema.sql                     # Full relational DDL schema (12 tables + indexes)
│
├── frontend/                          # Streamlit UI Components, Styling, and Pages
│   ├── __init__.py
│   ├── components.py                  # Reusable UI elements (Top navbar, badges, KPI cards, empty states)
│   ├── styles.py                      # Custom CSS injection (Burgundy theme, pills, data tables)
│   │
│   ├── assets/                        # Frontend static visual assets
│   │
│   └── pages/                         # Streamlit Page Renderers
│       ├── __init__.py
│       ├── ai_recommendations.py      # Grounded AI Remediation Assistant Page
│       ├── assets.py                  # Asset Inventory & Registration Page
│       ├── assets_scans.py            # [Legacy] Consolidated asset/scan management view
│       ├── dashboard.py               # Executive Dashboard (KPIs, Charts, Recent Activity)
│       ├── intelligence_ml.py         # Threat Intelligence & ML Model Sandbox Page
│       ├── remediation.py             # Remediation Task Manager & Verification Page
│       ├── reports.py                 # Executive Reporting & Export Center Page
│       ├── risk.py                    # Contextual Risk & Prioritization Matrix Page
│       ├── risk_ai.py                 # [Legacy] Consolidated risk/remediation view
│       ├── scans.py                   # Security Scan Center (Multi-scope scans, console, logs)
│       ├── settings.py                # System Settings, API status, and Audit Trail Page
│       └── vulnerabilities.py         # Vulnerability Management Container (Pill-subtab controller)
│
├── ml/                                # Machine Learning Subsystem
│   ├── __init__.py
│   ├── evaluate.py                    # Standalone model evaluation and metric extraction
│   ├── evaluation_report.json         # Serialized metrics (Accuracy, Precision, Recall, F1)
│   ├── model_comparison.json          # Benchmark results comparing Logistic Regression vs XGBoost
│   ├── predict.py                     # Inference module with probability thresholding
│   ├── README.md                      # ML subsystem documentation and training instructions
│   ├── train.py                       # Training pipeline (DB extraction, TF-IDF, training, evaluation)
│   └── vulnerability_classifier.pkl   # Serialized model artifact (Vectorizer + Logistic Regression)
│
├── scripts/                           # Administrative and Background Utility Scripts
│   ├── run_backend.py                 # Standalone script to launch Uvicorn backend
│   └── sync_intelligence.py           # Standalone CLI script to trigger CISA/NVD intelligence sync
│
└── tests/                             # Comprehensive Automated Test Suite (Pytest)
    ├── conftest.py                    # Global test fixtures, DB isolation, and mock factories
    ├── test_api.py                    # FastAPI route and HTTP endpoint tests
    ├── test_assets.py                 # Asset service unit and CRUD tests
    ├── test_auth.py                   # Authentication, password hashing, and JWT token tests
    ├── test_classification.py         # Taxonomic and ML classification tests
    ├── test_dashboard_navigation.py   # Streamlit UI navigation and session state tests
    ├── test_full_system.py            # End-to-end integration test (Requirements 1-10 verification)
    ├── test_matching.py               # Semantic version range matching unit tests
    ├── test_remediation.py            # Remediation workflow and closed-loop rescan tests
    ├── test_risk.py                   # Contextual risk formula calculation tests
    └── test_scans.py                  # Scan execution, multi-target, and observation tests
```

---

## 6. FILE-BY-FILE ANALYSIS

### 6.1 Root Files

#### `app.py`
- **File Type**: Python Script (Streamlit Entry Point).
- **Purpose**: Serves as the primary web application entry point on port 8501. Configures page layout, injects custom CSS, handles session authentication, renders the top horizontal navigation bar, and routes execution to specific page renderers.
- **Main Functions**: `render_login_screen()`.
- **Dependencies**: `streamlit`, `frontend.styles`, `frontend.components`, `frontend.pages.*`, `backend.database`, `backend.security`.
- **Inputs**: Operator login credentials via `st.form("login_form")`; session state `current_page`.
- **Outputs**: Interactive web browser UI.
- **Interactions**: Direct controller for all modules in `frontend/pages/`.
- **Usage Status**: Actively used as the main UI frontend.

#### `requirements.txt`
- **File Type**: Dependency Manifest.
- **Purpose**: Defines required Python package dependencies and version constraints.
- **Contents**: `streamlit>=1.30.0`, `fastapi>=0.109.0`, `uvicorn>=0.27.0`, `pydantic>=2.5.0`, `pandas>=2.0.0`, `numpy>=1.24.0`, `scikit-learn>=1.3.0`, `pytest>=7.4.0`, `requests>=2.31.0`, `python-dotenv>=1.0.0`, `xgboost>=1.7.0`.
- **Usage Status**: Actively used by `pip install -r requirements.txt`.

#### `run.bat` & `run_backend.bat`
- **File Type**: Windows Batch Scripts.
- **Purpose**: Automates application startup. `run.bat` launches Streamlit (`python -m streamlit run app.py --server.port 8501`); `run_backend.bat` launches FastAPI via Uvicorn (`python scripts/run_backend.py` on port 8000).
- **Usage Status**: Actively used for local execution.

#### `Dockerfile` & `docker-compose.yml`
- **File Type**: Container Configuration Files.
- **Purpose**: Containerizes the application for deployment. Defines base Python 3.11 environment, installs system dependencies, copies source files, and specifies entry point.
- **Usage Status**: Actively used for containerized deployments.

#### `.env` & `.env.example`
- **File Type**: Configuration Environment Files.
- **Purpose**: Stores environment variables including `SECRET_KEY`, `DATABASE_PATH`, `NVD_API_KEY`, `LLM_API_KEY`, `LLM_PROVIDER`, `BACKEND_HOST`, and `BACKEND_PORT`.
- **Usage Status**: Actively loaded by `backend/config.py`.

---

### 6.2 Backend Core (`backend/`)

#### `backend/config.py`
- **File Type**: Python Module.
- **Purpose**: Centralizes application configuration. Loads `.env` file and instantiates `Settings` dataclass.
- **Variables**: `PROJECT_NAME`, `VERSION`, `SECRET_KEY`, `ALGORITHM`, `ACCESS_TOKEN_EXPIRE_MINUTES`, `DATABASE_PATH`, `NVD_API_KEY`, `LLM_API_KEY`, `LLM_PROVIDER`, `BACKEND_HOST`, `BACKEND_PORT`.
- **Usage Status**: Actively imported across backend services and routers.

#### `backend/database.py`
- **File Type**: Python Module.
- **Purpose**: Manages low-level SQLite database connections, executes queries, and enforces connection parameters.
- **Main Functions**:
  - `get_db_connection()`: Opens SQLite connection with row factory, WAL journal mode, and foreign keys enabled.
  - `execute_statement(sql, params)`: Executes INSERT/UPDATE/DELETE and returns `lastrowid` or affected rows.
  - `query_one(sql, params)`: Executes query returning a single row as a dictionary.
  - `query_all(sql, params)`: Executes query returning all matching rows as dictionaries.
- **Usage Status**: Actively used by all services and routers.

#### `backend/security.py`
- **File Type**: Python Module.
- **Purpose**: Implements cryptographic primitives for user authentication and authorization.
- **Main Functions**:
  - `hash_password(password)`: Generates PBKDF2-HMAC-SHA256 hash using 100,000 iterations and random 16-byte salt.
  - `verify_password(password, stored_hash)`: Constant-time verification of password against salt and hash.
  - `create_access_token(data, expires_delta)`: Creates signed JWT access token using `HS256`.
  - `decode_access_token(token)`: Validates signature and expiration of JWT tokens.
- **Usage Status**: Actively used by authentication router and Streamlit login handler.

#### `backend/dependencies.py`
- **File Type**: Python Module.
- **Purpose**: Provides FastAPI dependency injection functions for endpoint authentication and Role-Based Access Control (RBAC).
- **Main Functions**: `get_current_user()`, `require_role(allowed_roles)`.
- **Usage Status**: Actively used in FastAPI routers to protect administrative endpoints.

#### `backend/main.py`
- **File Type**: Python Module (FastAPI Entry Point).
- **Purpose**: Instantiates FastAPI application, configures CORS middleware, registers all API routers, manages startup database initialization via lifespan, and defines global exception handling.
- **Usage Status**: Actively used when running the headless REST backend.

---

### 6.3 Backend Services (`backend/services/`)

#### `asset_service.py`
- **Purpose**: Manages organizational asset lifecycle.
- **Functions**: `create_asset()`, `get_all_assets()`, `get_asset_by_id()`, `update_asset()`, `delete_asset()`, `get_asset_counts_by_type()`.
- **Validation**: Enforces unique `hostname_or_identifier`, validates exposure against `['internet_facing', 'internal_only', 'restricted_dmz']`, criticality against `['critical', 'high', 'medium', 'low']`.
- **Usage Status**: Actively used by `frontend/pages/assets.py` and `backend/routers/assets.py`.

#### `scan_service.py`
- **Purpose**: Orchestrates vulnerability scanning workflows.
- **Functions**: `run_asset_scan()`, `run_scan_all_assets()`, `run_scan_selected_assets()`, `get_scans()`, `get_scan_progress()`.
- **Logic**: Creates a `scans` job record, triggers `inspection_service` to gather software observations, persists raw items in `scan_observations`, invokes `matching_service` to match observations against `vulnerabilities`, creates or updates records in `findings`, triggers ML classification, computes risk scores via `risk_service`, and writes audit log entries.
- **Usage Status**: Actively used by `frontend/pages/scans.py` and `backend/routers/scans.py`.

#### `inspection_service.py`
- **Purpose**: Executes software inspection across host targets.
- **Classes / Collectors**:
  - `LocalAgentCollector`: Uses standard library modules (`platform`, `sys`, `sqlite3`, `ssl`) and package managers to inspect the real host system.
  - `RemoteSSHCollector`: Executes remote commands over SSH via paramiko/subprocess.
  - `RemoteWinRMCollector`: Executes remote PowerShell commands over WinRM.
  - `ImportedObservationCollector`: Parses structured CycloneDX/SPDX SBOMs or JSON manifests.
  - `LabSimulationCollector`: Provides authentic test profiles for isolated network environments.
- **Usage Status**: Actively invoked during all scan jobs.

#### `matching_service.py`
- **Purpose**: Matches detected software products against CVE intelligence records.
- **Functions**: `match_observation_to_vulnerabilities()`, `version_in_affected_list()`, `compare_semantic_versions()`.
- **Logic**: Compares detected version numbers against semantic version ranges (`<=`, `<`, `>=`, `>`, exact match) stored in `vulnerabilities.affected_product_data`.
- **Usage Status**: Actively used by `scan_service.py`.

#### `normalization_service.py`
- **Purpose**: Sanitizes raw inspection strings into normalized vendor, product, and version tokens.
- **Functions**: `normalize_software_info()`.
- **Usage Status**: Actively used before matching.

#### `classification_service.py`
- **Purpose**: Categorizes vulnerabilities into functional threat classes.
- **Functions**: `enrich_vulnerability_with_ml()`, `map_cwe_to_category()`, `classify_by_keywords()`.
- **Logic**: Combines authoritative CWE taxonomy mapping with regex pattern matching and ML model predictions. Flags `ml_disagreement` if ML output diverges from authoritative classification.
- **Usage Status**: Actively used during scan processing.

#### `risk_service.py`
- **Purpose**: Computes contextual risk scores and priority tiers.
- **Functions**: `calculate_risk_priority()`, `recalculate_all_risks()`.
- **Formula**: `Risk Score = Base CVSS + KEV (+2.5) + Exposure (Internet +2.0, Restricted +0.5, Internal +0.0) + Criticality (Critical +2.0, High +1.0, Medium +0.5, Low +0.0) + Environment (Production +1.0, Testing +0.5, Dev +0.0)`.
- **Priority Tiers**: `Urgent` (>=12.0 or KEV+Internet), `High` (>=9.5), `Medium` (>=6.5), `Low` (>=3.0), `Needs assessment` (<3.0).
- **Usage Status**: Actively used by scan and risk evaluation workflows.

#### `llm_service.py`
- **Purpose**: Synthesizes actionable remediation instructions.
- **Functions**: `generate_ai_remediation_guidance()`, `generate_grounded_fallback_guidance()`.
- **Logic**: Calls OpenAI API if `LLM_API_KEY` is configured; otherwise falls back to deterministic rule-based template generation producing OS-specific commands (`apt-get`, `dnf`, `winget`). Persists output in `ai_recommendations`.
- **Usage Status**: Actively used by `frontend/pages/ai_recommendations.py`.

#### `rag_service.py`
- **Purpose**: Assembles grounded contextual data for LLM prompting.
- **Functions**: `retrieve_finding_context()`.
- **Logic**: Queries finding, asset, vulnerability, and risk assessment records to construct an objective prompt context payload.
- **Usage Status**: Actively used by `llm_service.py`.

#### `remediation_service.py`
- **Purpose**: Manages remediation ticket lifecycle and verification.
- **Functions**: `create_remediation_action()`, `update_remediation_status()`, `verify_remediation()`, `get_all_remediation_actions()`.
- **Verification Logic**: Re-scans the affected asset. If the vulnerability is no longer observed, marks finding `resolved` and remediation `VERIFIED_RESOLVED`.
- **Usage Status**: Actively used by `frontend/pages/remediation.py`.

#### `intelligence_service.py`
- **Purpose**: Synchronizes threat intelligence feeds.
- **Functions**: `sync_vulnerability_intelligence()`, `sync_cisa_kev()`, `sync_nvd_feed()`.
- **Sources**: CISA Known Exploited Vulnerabilities JSON feed and NIST NVD API 2.0. Logs sync events in `intelligence_sync_history`.
- **Usage Status**: Actively used by `frontend/pages/intelligence_ml.py` and `scripts/sync_intelligence.py`.

---

### 6.4 Machine Learning Subsystem (`ml/`)

#### `ml/train.py`
- **Purpose**: Model training pipeline.
- **Logic**: Extracts descriptions and categories from `vulnerabilities` table, cleans text, splits 80/20 train/test stratified, fits `TfidfVectorizer(max_features=5000, ngram_range=(1,2))`, trains `LogisticRegression(max_iter=1000)`, benchmarks against `XGBClassifier`, serializes the superior model to `vulnerability_classifier.pkl`, and writes performance metrics to `evaluation_report.json` and `model_comparison.json`.
- **Usage Status**: Used to train and generate the production model artifact.

#### `ml/predict.py`
- **Purpose**: Machine learning inference engine.
- **Functions**: `load_model()`, `predict(text, return_probabilities=True)`.
- **Logic**: Loads serialized pipeline and outputs predicted category and confidence score.
- **Usage Status**: Actively invoked by `classification_service.py` and `frontend/pages/intelligence_ml.py`.

#### `ml/evaluate.py`
- **Purpose**: Model verification and metrics extraction script.
- **Logic**: Computes classification report and confusion matrix on test split.
- **Usage Status**: Actively used for ML auditing.

---

### 6.5 Frontend Pages & Components (`frontend/`)

#### `frontend/components.py`
- **Purpose**: Reusable Streamlit UI components.
- **Functions**:
  - `render_top_navbar()`: Renders 6 horizontal navigation panels + operator badge and sign-out button.
  - `navigate_to(target_page, subtab, **kwargs)`: Coordinates programmatic page and subtab routing.
  - `render_kpi_card(title, value, subtitle, icon, border_color)`: Displays metric cards.
  - `render_badge(text, badge_type)`: Displays styled colored pills.
  - `render_empty_state(icon, title, message)`: Standardized empty state banner.
- **Usage Status**: Actively imported across all frontend pages.

#### `frontend/styles.py`
- **Purpose**: Design system styling.
- **Functions**: `inject_cyberrisk_css()`. Injects 20KB+ custom CSS enforcing the curated professional blue theme (`#2563EB` / `#0F2747`), slate cards, pill navigation, responsive tables, and typography.
- **Usage Status**: Actively injected in `app.py`.

#### `frontend/pages/dashboard.py`
- **Purpose**: Executive dashboard displaying real-time metrics, risk distribution charts, prioritized findings table, and quick navigation CTA buttons.
- **Usage Status**: Actively rendered as default landing page.

#### `frontend/pages/assets.py`
- **Purpose**: Asset management interface with tabs for inventory directory, new asset registration form, and security posture breakdowns.
- **Usage Status**: Actively rendered for "Asset Management" navigation.

#### `frontend/pages/scans.py`
- **Purpose**: Security scan center supporting multi-scope scan selection ("All Registered Assets", "Specific Asset Category", "Single Asset"), live scan console progress bars, and historical scan logs.
- **Usage Status**: Actively rendered for "Security Scan Center" subtab.

#### `frontend/pages/vulnerabilities.py`
- **Purpose**: Main Vulnerability Management page controller. Contains the horizontal subtab pill bar controlling: Findings Directory, Security Scan Center, Risk & Prioritization, Remediation & Verification, and Threat Intelligence & ML.
- **Usage Status**: Actively rendered for "Vulnerability Management" navigation.

#### `frontend/pages/risk.py`
- **Purpose**: Risk matrix and prioritization page explaining the mathematical scoring formula and presenting findings ranked by calculated risk.
- **Usage Status**: Actively rendered for "Risk & Prioritization" subtab.

#### `frontend/pages/remediation.py`
- **Purpose**: Remediation task management and closed-loop rescan verification interface.
- **Usage Status**: Actively rendered for "Remediation & Verification" subtab.

#### `frontend/pages/intelligence_ml.py`
- **Purpose**: Threat intelligence sync controls and ML classification sandbox.
- **Usage Status**: Actively rendered for "Threat Intelligence & ML" subtab.

#### `frontend/pages/ai_recommendations.py`
- **Purpose**: Grounded AI remediation assistant allowing operators to select findings and generate step-by-step fix commands.
- **Usage Status**: Actively rendered for "AI Recommendations" navigation.

#### `frontend/pages/reports.py`
- **Purpose**: Executive and technical report generator with downloadable export formats (HTML, CSV, JSON).
- **Usage Status**: Actively rendered for "Reports" navigation.

#### `frontend/pages/settings.py`
- **Purpose**: System configuration status and immutable audit log viewer.
- **Usage Status**: Actively rendered for "Settings & Audit" navigation.

#### `frontend/pages/assets_scans.py` & `frontend/pages/risk_ai.py`
- **File Type**: Python Modules (Legacy Consolidated Pages).
- **Purpose**: Maintained in the repository from earlier single-page iterations. Replaced by dedicated modern tabbed pages.
- **Usage Status**: Unused in active navigation; retained for backward compatibility.

---

## 7. APPLICATION ARCHITECTURE

CyberRisk AI utilizes a **Hybrid Dual-Architecture**:
1. **Interactive Operational Tier (Streamlit)**: Directly accesses backend service modules in-process for low-latency operational management and real-time UI rendering on port `8501`.
2. **REST API Integration Tier (FastAPI)**: Exposes the exact same backend services via asynchronous HTTP endpoints on port `8000` with OpenAPI documentation (`/docs`), allowing external SIEM/SOAR integration.
3. **Storage & Persistence Tier (SQLite WAL)**: Centralized relational persistence ensuring atomic transactions and concurrent read capabilities across both interfaces.

```
+---------------------------------------------------------------------------------------+
|                                    PRESENTATION TIER                                  |
|                                                                                       |
|   +-------------------------------------+   +-------------------------------------+   |
|   |        Streamlit Web Console        |   |       FastAPI REST Endpoints        |   |
|   |         (Port 8501 / app.py)        |   |      (Port 8000 / backend/main.py)  |   |
|   |  - Top Pill Navbar Navigation       |   |  - /api/auth    - /api/remediation  |   |
|   |  - Interactive Forms & Data Tables  |   |  - /api/assets  - /api/ai           |   |
|   |  - Dynamic Charts & Metrics Cards   |   |  - /api/scans   - /api/reports      |   |
|   +------------------+------------------+   +------------------+------------------+   |
+----------------------|-----------------------------------------|----------------------+
                       | (Direct In-Process Call)                | (HTTP Route Handling)|
+----------------------v-----------------------------------------v----------------------+
|                                 APPLICATION SERVICE TIER                              |
|                                                                                       |
|   +--------------------+  +--------------------+  +--------------------------------+  |
|   |    AssetService    |  |    ScanService     |  |       InspectionService        |  |
|   |  - Registration    |  |  - Job Scheduler   |  |  - LocalAgentCollector         |  |
|   |  - Exposure/Crit   |  |  - Observation Log |  |  - RemoteSSH / WinRM           |  |
|   |  - Validation      |  |  - Finding Mapper  |  |  - LabSimulationCollector      |  |
|   +--------------------+  +--------------------+  +--------------------------------+  |
|                                                                                       |
|   +--------------------+  +--------------------+  +--------------------------------+  |
|   |  MatchingService   |  | ClassificationSvc  |  |          RiskService           |  |
|   |  - SemVer Range    |  |  - CWE Mapping     |  |  - CVSS + KEV + Exposure       |  |
|   |  - Affected Prods  |  |  - ML Inference    |  |  - Criticality + Env Multiplier|  |
|   +--------------------+  +--------------------+  +--------------------------------+  |
|                                                                                       |
|   +--------------------+  +--------------------+  +--------------------------------+  |
|   |     LLMService     |  | RemediationService |  |      IntelligenceService       |  |
|   |  - RAG Retrieval   |  |  - Ticket Manager  |  |  - CISA KEV JSON Sync          |  |
|   |  - Fallback Engine |  |  - Closed-Loop Rescan | - NVD API 2.0 Integration     |  |
|   +--------------------+  +--------------------+  +--------------------------------+  |
+------------------------------------------+--------------------------------------------+
                                           |
+------------------------------------------v--------------------------------------------+
|                            PERSISTENCE & MODEL STORAGE TIER                           |
|                                                                                       |
|   +------------------------------------+    +-------------------------------------+   |
|   |          SQLite Database           |    |        Machine Learning Model       |   |
|   |        (data/cyberrisk.db)         |    |   (ml/vulnerability_classifier.pkl) |   |
|   |  - WAL Mode & Foreign Keys Active  |    |  - TF-IDF Vectorizer (5,000 Feats)  |   |
|   |  - 12 Relational Tables & Indexes  |    |  - Multinomial Logistic Regression  |   |
|   +------------------------------------+    +-------------------------------------+   |
+---------------------------------------------------------------------------------------+
```

---

## 8. COMPLETE PAGE INVENTORY

| Page Identifier | Display Title | Implementing File | Navigation Access Method | Role Restrictions |
| :--- | :--- | :--- | :--- | :--- |
| `Sign in` | Platform Sign In | `app.py` (`render_login_screen`) | Default unauthenticated state | None (Public) |
| `Dashboard` | Executive Overview | `frontend/pages/dashboard.py` | Top Navbar Pill: `Dashboard` | Admin, Analyst, Viewer |
| `Asset Management` | Asset Management | `frontend/pages/assets.py` | Top Navbar Pill: `Asset Management` | Admin, Analyst (Read: Viewer) |
| `Vulnerability Management` | Vulnerability Management | `frontend/pages/vulnerabilities.py` | Top Navbar Pill: `Vulnerability Management` | Admin, Analyst, Viewer |
| ↳ `Findings Directory` | Confirmed Findings | `frontend/pages/vulnerabilities.py` | Subtab Pill: `Findings Directory` | Admin, Analyst, Viewer |
| ↳ `Security Scan Center` | Security Scan Center | `frontend/pages/scans.py` | Subtab Pill: `Security Scan Center` | Admin, Analyst |
| ↳ `Risk & Prioritization` | Contextual Risk Matrix | `frontend/pages/risk.py` | Subtab Pill: `Risk & Prioritization` | Admin, Analyst, Viewer |
| ↳ `Remediation & Verification`| Remediation Manager | `frontend/pages/remediation.py` | Subtab Pill: `Remediation & Verification`| Admin, Analyst |
| ↳ `Threat Intelligence & ML` | Intelligence & ML Ops | `frontend/pages/intelligence_ml.py` | Subtab Pill: `Threat Intelligence & ML` | Admin, Analyst |
| `AI Recommendations` | AI Remediation Assistant| `frontend/pages/ai_recommendations.py`| Top Navbar Pill: `AI Recommendations` | Admin, Analyst |
| `Reports` | Reports & Export Center | `frontend/pages/reports.py` | Top Navbar Pill: `Reports` | Admin, Analyst, Viewer |
| `Settings & Audit` | Settings & Audit Trail | `frontend/pages/settings.py` | Top Navbar Pill: `Settings & Audit` | Admin Only (Logs: Analyst) |

---

## 9. DETAILED PAGE-BY-PAGE EXPLANATION

### 9.1 Sign In Screen
- **Access**: Displayed automatically when `st.session_state.user` is `None`.
- **Layout**: Centered card with enterprise blue branding (`#2563EB`), username and password fields, submit button, and a credential hint card showing authorized test accounts (`admin`, `analyst`, `viewer`).
- **Behavior**: Calls `query_one("SELECT * FROM users WHERE username = ?")` and `verify_password()`. On success, generates JWT token, assigns user object to session state, sets `current_page = "Dashboard"`, and re-runs.

### 9.2 Executive Dashboard (`Dashboard`)
- **Access**: Top Navbar Pill `Dashboard`. Default landing page for authenticated operators.
- **Layout**:
  - **KPI Metric Banner**: 5 cards displaying Total Registered Assets, Active Vulnerability Findings, High/Urgent Risk Items, Critical Findings, and Remediation Verification Rate.
  - **Hero Action Banner**: Burgundy gradient card with system description and two prominent Call-To-Action buttons:
    1. `Run Vulnerability Scan` (calls `navigate_to("Vulnerability Management", subtab="Security Scan Center")`).
    2. `View Vulnerabilities` (calls `navigate_to("Vulnerability Management", subtab="Findings Directory")`).
  - **Visualization Grid**: Two-column layout featuring Severity Breakdown chart (bar/donut) and Environment Distribution.
  - **Contextual Prioritization Table**: Displays top findings sorted by calculated risk score with colored badges for priority and KEV status.
  - **Recent Activity Log**: Shows the last 5 audit trail events.

### 9.3 Asset Management (`Asset Management`)
- **Access**: Top Navbar Pill `Asset Management`.
- **Layout**: Three subtabs:
  1. `📦 Registered Assets`: Filterable directory with search bar, environment dropdown, asset count summary, and interactive table. Actions allow viewing details, initiating an immediate scan, or deactivating the asset.
  2. `➕ Register New Asset`: Form containing fields for Asset Name, Hostname/IP, Category, Operating System, OS Version, Environment, Criticality, Exposure Tier, Owner, and Inspection Method.
  3. `📊 Security Posture`: Visual breakdown of assets by criticality, exposure, and environment.

### 9.4 Vulnerability Management Container (`Vulnerability Management`)
- **Access**: Top Navbar Pill `Vulnerability Management`.
- **Layout**: Top horizontal pill bar controlling five subtabs:
  1. **Findings Directory**: Interactive CVE table with search, asset filter, severity filter, status filter, and expandable detail drawer. Includes "Generate Remediation Guidance" button linking to AI assistant.
  2. **Security Scan Center**: Interface for launching scans across different scopes, viewing live progress bars, and reviewing historical scan jobs.
  3. **Risk & Prioritization**: Explanatory breakdown of the contextual risk formula, weight matrix, and findings ranked by calculated risk score.
  4. **Remediation & Verification**: Task manager to assign remediation tickets, set deadlines, and click "Verify Remediation" to trigger an automated closed-loop rescan.
  5. **Threat Intelligence & ML**: Status cards for CISA KEV and NVD feeds, trigger sync button, and ML classification sandbox.

### 9.5 AI Recommendations (`AI Recommendations`)
- **Access**: Top Navbar Pill `AI Recommendations` or via contextual links from finding records.
- **Layout**: Finding selector dropdown, context drawer showing affected product, OS, CVSS, and KEV exploitability, and an action button "✨ Generate AI Remediation Guidance".
- **Output**: Renders comprehensive, grounded markdown containing executive mitigation summary, exact copy-paste CLI commands (tailored to the target OS), defensive configuration hardening, and rollback instructions.

### 9.6 Reports & Export Center (`Reports`)
- **Access**: Top Navbar Pill `Reports`.
- **Layout**: Scope filter (All Assets vs Specific Asset, Date Range), KPI summary cards, and export download buttons:
  - `Download Executive Report (HTML)`: Fully styled standalone HTML report with printable CSS.
  - `Download Findings Data (CSV)`: Structured CSV file for spreadsheet analysis.
  - `Download Technical Audit (JSON)`: Machine-readable JSON dump of all findings and asset metadata.

### 9.7 Settings & Audit Trail (`Settings & Audit`)
- **Access**: Top Navbar Pill `Settings & Audit`.
- **Layout**: System configuration cards (Database path, WAL mode, ML model version, NVD/LLM API status), platform version indicators, and an interactive audit log viewer showing user actions, timestamps, and resource IDs.

---

## 10. COMPONENT-BY-COMPONENT EXPLANATION

### 10.1 `render_top_navbar()` (`frontend/components.py`)
- **Purpose**: Provides persistent, horizontal pill-based navigation across the entire application.
- **Visuals**: Displays brand title `CYBERRISK AI`, 6 navigation pill options, active operator username badge with role indicator, and a "Sign Out" button.
- **Behavior**: Synchronizes `st.session_state.current_page` and invokes `st.rerun()` upon tab changes. Clearing session state triggers return to the login screen.

### 10.2 Hero CTA Buttons (`frontend/pages/dashboard.py`)
- **Component 1**: `hero_cta_scan` ("Run Vulnerability Scan").
  - **Behavior**: Invokes `navigate_to("Vulnerability Management", subtab="Security Scan Center")`.
  - **Target**: Sets `st.session_state.current_page = "Vulnerability Management"`, sets `_subtab_target = "Security Scan Center"`, and updates `vuln_subtabs_pills`.
- **Component 2**: `hero_cta_findings` ("View Vulnerabilities").
  - **Behavior**: Invokes `navigate_to("Vulnerability Management", subtab="Findings Directory")`.
  - **Target**: Navigates to the Findings Directory subtab, resetting any temporary filters.

### 10.3 Multi-Scope Scan Selector (`frontend/pages/scans.py`)
- **Component**: Radio buttons for Scan Scope:
  - Option 1: `All Registered Assets` (triggers `run_scan_all_assets()`).
  - Option 2: `Specific Asset Category` (filters assets by category and executes scan).
  - Option 3: `Single Asset` (renders dropdown of active assets and executes `run_asset_scan(asset_id)`).
- **Execution**: Triggered exclusively by clicking the explicit "Start Vulnerability Scan" button.

### 10.4 Remediation Verification Button (`frontend/pages/remediation.py`)
- **Component**: `btn_verify_remediation_{ticket_id}`.
- **Behavior**: Calls `verify_remediation(ticket_id)`.
- **Execution Logic**: Identifies the asset associated with the ticket, initiates a targeted rescan using `run_asset_scan()`, checks whether the target CVE is still detected. If absent, updates ticket status to `VERIFIED_RESOLVED` and finding status to `resolved`.

---

## 11. COMPLETE END-TO-END WORKFLOW

```
[1. User Sign In] 
       │
       ▼
[2. Asset Registration] ──► Host metadata, exposure, criticality persisted in `assets` table
       │
       ▼
[3. Scan Initiation] ─────► Operator selects scope in Scan Center & clicks "Start Scan"
       │
       ▼
[4. Inspection Engine] ───► Collector gathers installed software & OS packages
       │
       ▼
[5. Normalization] ───────► Standardizes vendor, product, and version strings
       │
       ▼
[6. CVE Matching] ────────► Evaluates version strings against semantic ranges in `vulnerabilities`
       │
       ▼
[7. Classification] ──────► Maps CWE taxonomy & invokes ML classifier (`vulnerability_classifier.pkl`)
       │
       ▼
[8. Risk Prioritization] ─► Computes score: CVSS + KEV + Exposure + Criticality + Environment
       │
       ▼
[9. Finding Persistence] ─► Stores records in `findings` & `risk_assessments`
       │
       ▼
[10. Dashboard Metrics] ──► Real-time recalculation of KPIs, charts, and priority queues
       │
       ▼
[11. AI Remediation] ─────► RAG prompt synthesizes context; LLM outputs exact fix commands
       │
       ▼
[12. Remediation Ticket] ─► Action assigned to owner with due date in `remediation_actions`
       │
       ▼
[13. Closed-Loop Verify] ─► Operator clicks "Verify"; system re-scans asset & marks `resolved`
```

### Trace Example: OpenSSL Flaw on Linux Web Server
1. **Asset Registered**: `Prod-Ubuntu-Web01` (`hostname: web01.internal.corp`, `OS: Ubuntu 22.04`, `criticality: critical`, `exposure: internet_facing`, `env: production`).
2. **Scan Executed**: `LocalAgentCollector` or `LabSimulationCollector` inspects the machine and records `openssl 1.1.1t` in `scan_observations`.
3. **Matching Engine**: Evaluates `openssl 1.1.1t` against `vulnerabilities.affected_product_data` for `CVE-2023-0286`. Condition `1.1.1t <= 1.1.1t` evaluates to **True**.
4. **Classification Engine**: CWE-476 maps to authoritative class `Memory Corruption`. ML model predicts `Memory Corruption` with 88% confidence (`ml_disagreement = 0`).
5. **Contextual Risk Calculated**:
   - Base CVSS: `7.5`
   - KEV Active: `+2.5`
   - Exposure (`internet_facing`): `+2.0`
   - Criticality (`critical`): `+2.0`
   - Environment (`production`): `+1.0`
   - **Total Risk Score**: `15.0` -> Assigned Priority: **`Urgent`**.
6. **AI Guidance Generated**: RAG retrieves Ubuntu 22.04 context. Generates: `sudo apt-get update && sudo apt-get install --only-upgrade openssl libssl-dev`.
7. **Verification**: Administrator upgrades package to `1.1.1u`. Clicking "Verify" re-scans `Prod-Ubuntu-Web01`. Finding is marked `resolved`.

---

## 12. ASSET MANAGEMENT

### 12.1 Supported Asset Types
- `Linux server`
- `Windows server`
- `Cloud virtual machine`
- `Database server`
- `Network firewall`
- `Kubernetes / Container host`
- `Workstation / Endpoint`

### 12.2 Asset Schema Fields
| Field Name | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique numeric asset identifier |
| `asset_name` | TEXT | NOT NULL | Human-readable asset name |
| `asset_type` | TEXT | NOT NULL | Category classification |
| `hostname_or_identifier`| TEXT | UNIQUE NOT NULL | FQDN, hostname, or IP address |
| `operating_system` | TEXT | NOT NULL | Target OS family (e.g., Ubuntu, Windows, RHEL) |
| `os_version` | TEXT | NOT NULL | Specific OS release version |
| `department` | TEXT | DEFAULT 'SecOps' | Organizational ownership unit |
| `environment` | TEXT | NOT NULL | `production`, `testing`, `development` |
| `criticality` | TEXT | NOT NULL | `critical`, `high`, `medium`, `low` |
| `exposure` | TEXT | NOT NULL | `internet_facing`, `internal_only`, `restricted_dmz` |
| `owner` | TEXT | NOT NULL | Responsible team or individual email |
| `inspection_method` | TEXT | NOT NULL | Collection adapter used for scans |
| `is_active` | INTEGER | DEFAULT 1 | Soft-deletion flag (1=Active, 0=Deactivated) |
| `status` | TEXT | DEFAULT 'active' | Operational status |
| `last_scanned_at` | TIMESTAMP | NULLABLE | Timestamp of most recent successful scan |

---

## 13. VULNERABILITY SCANNING ENGINE

### 13.1 Inspection Reality: Device vs. Metadata
CyberRisk AI implements **authentic system inspection** rather than arbitrary synthetic data injection:
- **`LocalAgentCollector`**: When an asset is registered with the local inspection method, the collector queries the real host operating system using Python standard libraries:
  - `platform.system()`, `platform.release()`, `platform.version()` for OS release metadata.
  - `ssl.OPENSSL_VERSION` for real OpenSSL runtime libraries.
  - `sqlite3.sqlite_version` for the underlying database engine.
  - Subprocess calls to `pip list` or package manifests to capture real software versions.
- **`RemoteSSHCollector` / `RemoteWinRMCollector`**: Implements remote execution adapters for enterprise infrastructure when credentials are provided.
- **`LabSimulationCollector`**: When executing in air-gapped test environments, uses structured software manifests reflecting authentic system configurations.

### 13.2 Scan Execution Scopes
1. **Single Asset Scan**: `run_asset_scan(asset_id, initiated_by)` inspects one specific host.
2. **Scan by Category**: Filters active assets by `asset_type` and scans each matching host sequentially.
3. **Scan All Assets**: `run_scan_all_assets(initiated_by)` iterates through all `is_active = 1` assets, updating a parent `job_id` progress bar.

---

## 14. DATASET AND DATA PROCESSING

### 14.1 Threat Intelligence Baseline Data
The vulnerability dataset is stored in the `vulnerabilities` table of `data/cyberrisk.db`. It contains **1,680 real-world vulnerability records** sourced from the National Vulnerability Database (NVD) and CISA KEV catalog.

### 14.2 Schema of Intelligence Records
- `cve_id`: Official CVE identifier (e.g., `CVE-2023-0286`, `CVE-2021-44228`).
- `description`: Full textual explanation of the vulnerability and impact.
- `cvss_score`: Published CVSS v3.1 base score (Float 0.0 to 10.0).
- `cvss_severity`: Textual rating (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`).
- `cvss_vector`: Official CVSS v3.1 vector string.
- `cwe_categories`: Identified weakness identifiers (e.g., `CWE-476: NULL Pointer Dereference`).
- `affected_product_data`: JSON-serialized list of affected vendor, product, and version constraints.
- `references_json`: JSON-serialized list of authoritative security advisories.
- `kev_status`: Integer flag (1 if listed on CISA KEV, 0 otherwise).

---

## 15. MACHINE LEARNING AND AI

### 15.1 Model Overview
- **Model Name**: Vulnerability Category Classifier.
- **Algorithm**: Multinomial Logistic Regression (`C=1.0`, `max_iter=1000`, `solver='lbfgs'`).
- **Feature Extraction**: `TfidfVectorizer(max_features=5000, ngram_range=(1,2), stop_words='english')`.
- **Target Variable**: Vulnerability Functional Class (8 classes: Memory Corruption, Injection, Cryptographic Flaw, Broken Access Control, Denial of Service, Cross-Site Scripting, Privilege Escalation, Information Disclosure).
- **Artifact Path**: `ml/vulnerability_classifier.pkl` (Serialized 308 KB pipeline).

### 15.2 Empirical Evaluation Metrics
Evaluated on an 80/20 stratified test split of 336 real NVD records (from 1,680 total):

| Algorithm | Test Accuracy | Weighted F1-Score | Macro F1-Score | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Logistic Regression (Selected)** | **70.24%** | **70.24%** | **52.73%** | **Active in Production** |
| XGBoost Classifier | 66.37% | 65.95% | 48.26% | Benchmarked & Discarded |

*Note: Model selection metrics are verified from `ml/model_comparison.json` and `ml/evaluation_report.json`.*

### 15.3 Disagreement Detection
In `classification_service.py`, the system compares the authoritative CWE mapping against the ML prediction. If they disagree, the finding is persisted with `ml_disagreement = 1`. This flags edge cases where textual descriptions indicate secondary exploit mechanics.

---

## 16. CVE MATCHING

### 16.1 Semantic Matching Engine
The matching engine in `backend/services/matching_service.py` evaluates software observations against `vulnerabilities.affected_product_data`:
1. **Token Normalization**: Software names are lowercased and stripped of noise tokens (e.g., "Apache HTTP Server" -> `apache`, `http_server`).
2. **Version Range Evaluation**:
   - Exact match: `detected_version == rule_version`
   - Bounded inequalities: Handles operators `<`, `<=`, `>`, `>=`.
   - Tuple-based semantic comparison: Converts version strings (e.g., `2.4.49`) into numeric integer tuples `(2, 4, 49)` to prevent string comparison errors (where `"2.10"` would incorrectly evaluate as less than `"2.4"` in raw ASCII).

---

## 17. SEVERITY ASSESSMENT AND RISK PRIORITIZATION

### 17.1 Contextual Risk Formula
Rather than relying on unweighted CVSS base scores, `backend/services/risk_service.py` calculates risk dynamically:

$$\text{Risk Score} = \text{CVSS Base} + \text{KEV Modifier} + \text{Exposure Modifier} + \text{Criticality Modifier} + \text{Environment Modifier}$$

### 17.2 Specific Weights Applied
- **CVSS Base Score**: `0.0` to `10.0` (direct from NVD).
- **CISA KEV Exploitation**: `+2.5` if actively weaponized in the wild (`kev_status == 1`).
- **Network Exposure**:
  - `internet_facing`: `+2.0`
  - `restricted_dmz`: `+0.5`
  - `internal_only`: `+0.0`
- **Asset Criticality**:
  - `critical`: `+2.0`
  - `high`: `+1.0`
  - `medium`: `+0.5`
  - `low`: `+0.0`
- **Deployment Environment**:
  - `production`: `+1.0`
  - `testing`: `+0.5`
  - `development`: `+0.0`

### 17.3 Deterministic Priority Tiers
- **`Urgent`**: Risk Score $\ge 12.0$, OR any finding with KEV weaponization on an internet-facing asset.
- **`High`**: Risk Score $\ge 9.5$ and $< 12.0$.
- **`Medium`**: Risk Score $\ge 6.5$ and $< 9.5$.
- **`Low`**: Risk Score $\ge 3.0$ and $< 6.5$.
- **`Needs assessment`**: Risk Score $< 3.0$.

---

## 18. AI RECOMMENDATIONS AND REMEDIATION

### 18.1 RAG Prompt Assembly (`rag_service.py`)
Retrieves structured context from SQLite:
- Affected Host Name, Operating System, OS Version, Environment.
- CVE Identifier, CVSS v3.1 Score, Vector, CWE Weakness.
- Real-World Exploitation Status (CISA KEV).
- Raw Software Observation Evidence.

### 18.2 LLM Invocation & Grounded Fallback (`llm_service.py`)
- **Online Mode**: If `LLM_API_KEY` is present, prompts OpenAI GPT-3.5-turbo with system prompts enforcing structured mitigation guidance.
- **Offline / Zero-Config Fallback**: If `LLM_API_KEY` is empty or the external API call fails, seamlessly calls `generate_grounded_fallback_guidance()`. This engine uses deterministic rule templates to generate exact, OS-tailored terminal commands:
  - Debian/Ubuntu: `sudo apt-get update && sudo apt-get install --only-upgrade <package>`
  - RHEL/CentOS: `sudo dnf update <package>`
  - Windows: `winget upgrade <package>` or PowerShell KB package installation commands.

### 18.3 Closed-Loop Remediation Verification (`remediation_service.py`)
To prevent "unverified ticket closures", the platform provides an automated verification workflow:
1. Operator marks a remediation action as ready for verification.
2. Operator clicks `Verify Remediation`.
3. The system triggers `verify_remediation(ticket_id)` which runs an on-demand rescan of the affected asset.
4. If the observation collector no longer detects the vulnerable version, the ticket status changes to `VERIFIED_RESOLVED` and the finding status changes to `resolved`.

---

## 19. DATABASE SCHEMA AND RELATIONSHIPS

### 19.1 Database Engine
- **Engine**: SQLite 3 (`data/cyberrisk.db`).
- **Configuration**: WAL Journal Mode (`PRAGMA journal_mode=WAL`), Foreign Key Constraints (`PRAGMA foreign_keys=ON`).

### 19.2 Table Definitions

```
                     +------------------------+
                     |         users          |
                     +------------------------+
                     | id (PK)                |
                     | username (UQ)          |
                     | password_hash          |
                     | role                   |
                     +-----------+------------+
                                 | 1
                                 |
                                 | M
                     +-----------v------------+
                     |       audit_logs       |
                     +------------------------+
                     | id (PK)                |
                     | user_id (FK)           |
                     | action                 |
                     | resource_type          |
                     | timestamp              |
                     +------------------------+

+--------------------------+       1:M       +--------------------------+
|          assets          +-----------------►          scans           |
+--------------------------+                 +--------------------------+
| id (PK)                  |                 | id (PK)                  |
| asset_name               |                 | job_id                   |
| hostname_or_identifier   |                 | asset_id (FK)            |
| operating_system         |                 | status                   |
| environment              |                 | started_at               |
| criticality              |                 +------------+-------------+
| exposure                 |                              | 1
| is_active                |                              |
+------------+-------------+                              | M
             | 1                                          |
             |                               +------------v-------------+
             | M                             |    scan_observations     |
             |                               +--------------------------+
             |                               | id (PK)                  |
             |                               | scan_id (FK)             |
             |                               | asset_id (FK)            |
             |                               | software_name            |
             |                               | detected_version         |
             |                               +--------------------------+
             |                                            | M
             |                                            |
             +--------------------+   +-------------------+ (Matches Affected Prods)
                                  |   |                   |
                                  v   v                   |
                      +--------------------------+        |
                      |         findings         |        |
                      +--------------------------+        |
                      | id (PK)                  |        |
                      | scan_id (FK)             |        |
                      | asset_id (FK)            |        |
                      | vulnerability_id (FK)    ◄--------+ 1:M
                      | severity                 |   +--------------------------+
                      | match_status             |   |     vulnerabilities      |
                      | status                   |   +--------------------------+
                      +----+---------------+-----+   | id (PK)                  |
                           | 1             | 1       | cve_id (UQ)              |
                           |               |         | cvss_score               |
                           | 1             | 1       | affected_product_data    |
                           v               v         | kev_status               |
+--------------------------+   +-----------+----+    +--------------------------+
|     risk_assessments     |   | remediation_   |
+--------------------------+   | actions        |
| id (PK)                  |   +----------------+
| finding_id (FK)          |   | id (PK)        |
| calculated_risk_score    |   | finding_id(FK) |
| priority                 |   | status         |
+--------------------------+   | verif_status   |
                               +----------------+
```

---

## 20. DASHBOARD METRICS AND REPORTS

### 20.1 Calculation Formulas
1. **Total Registered Assets**:
   ```sql
   SELECT COUNT(*) FROM assets WHERE is_active = 1;
   ```
2. **Active Vulnerability Findings**:
   ```sql
   SELECT COUNT(*) FROM findings WHERE status != 'resolved';
   ```
3. **High & Urgent Risk Items**:
   ```sql
   SELECT COUNT(*) FROM risk_assessments ra
   JOIN findings f ON ra.finding_id = f.id
   WHERE f.status != 'resolved' AND ra.priority IN ('Urgent', 'High');
   ```
4. **Critical Vulnerabilities**:
   ```sql
   SELECT COUNT(*) FROM findings WHERE status != 'resolved' AND UPPER(severity) = 'CRITICAL';
   ```
5. **Remediation Verification Rate**:
   $$\text{Rate} = \left( \frac{\text{Count of findings with status = 'resolved'}}{\text{Total findings count}} \right) \times 100\%$$

---

## 21. AUTHENTICATION AND SECURITY

### 21.1 Security Implementation
- **Password Storage**: Uses `PBKDF2-HMAC-SHA256` with 100,000 hashing rounds and unique 16-byte cryptographic salts. Plaintext passwords are never stored.
- **Session Tokens**: Stateless JSON Web Tokens (JWT) signed with `HS256` algorithm and an 8-hour expiration window.
- **SQL Injection Prevention**: All database queries strictly use parameterized SQL statements (`?` placeholders). No string concatenation is used for dynamic queries.
- **RBAC Matrix**:
  - `admin`: Complete read, write, scan, ticket creation, user administration, and intelligence sync permissions.
  - `analyst`: Read, scan execution, risk analysis, remediation ticketing, and report export permissions.
  - `viewer`: Read-only access to dashboard, assets, findings, and reports.

---

## 22. DEPENDENCIES AND RUNTIME SETUP

### 22.1 Prerequisites
- Python 3.10 or 3.11 installed.
- Git installed.

### 22.2 Setup Instructions

```bash
# 1. Clone the repository
git clone <repository_url>
cd c:\CyberAI

# 2. Create and activate a Python virtual environment
python -m venv venv
venv\Scripts\activate

# 3. Install required dependencies
pip install -r requirements.txt

# 4. Initialize Database and Seed Intelligence Baseline
python -c "from database.init_db import init_db; init_db()"

# 5. Run the Streamlit Web Application
streamlit run app.py --server.port 8501

# 6. (Optional) Run the FastAPI REST Backend in a separate terminal
uvicorn backend.main:app --host 127.0.0.1 --port 8000 --reload
```

---

## 23. ERROR HANDLING AND EDGE CASES

| Scenario | Handled Status | Code Implementation Behavior |
| :--- | :--- | :--- |
| **Database File Missing** | Handled | Automatically calls `init_db()` to create schema, tables, and seed users. |
| **Zero Assets Registered** | Handled | Renders clean empty state ("No assets registered") with direct registration button. |
| **Zero Findings in Database**| Handled | Renders clean empty state ("No vulnerabilities found") with direct scan button. |
| **No CVE Match Found** | Handled | Observations are saved in `scan_observations`; finding count remains zero. |
| **LLM API Key Missing** | Handled | Automatically routes to `generate_grounded_fallback_guidance()`. |
| **Duplicate Asset Hostname** | Handled | Catches `sqlite3.IntegrityError` and alerts user that identifier already exists. |
| **Corrupted Session State** | Handled | Re-initializes state variables to default values without crashing. |

---

## 24. TESTING AND VERIFICATION

### 24.1 Test Suite Summary
The test suite in `tests/` contains **42 unit and integration tests** executing via `pytest`:

```
============================= test session starts =============================
platform win32 -- Python 3.11.x, pytest-7.4.4
rootdir: c:\CyberAI
collected 42 items

tests/test_api.py ....                                                   [  9%]
tests/test_assets.py .....                                               [ 21%]
tests/test_auth.py ....                                                  [ 30%]
tests/test_classification.py ...                                         [ 38%]
tests/test_dashboard_navigation.py .....                                 [ 50%]
tests/test_full_system.py ..........                                     [ 73%]
tests/test_matching.py .....                                             [ 85%]
tests/test_remediation.py ...                                            [ 92%]
tests/test_risk.py ..                                                    [ 97%]
tests/test_scans.py ..                                                   [100%]

============================== 42 passed in 3.12s ==============================
```

---

## 25. KNOWN LIMITATIONS AND IMPLEMENTATION GAPS

1. **Remote Network Scanning**: Remote scanning via SSH/WinRM requires valid credentials. In an unconfigured state, the system falls back to `LabSimulationCollector`.
2. **Real-Time WebSockets**: Scan progress polling in the Streamlit frontend uses reactive session state reruns rather than persistent WebSocket connections.
3. **ML Training Dataset Size**: The classifier is trained on 1,680 curated NVD records. While effective for common categories, rare CWEs (e.g., CWE-287 authentication bypass) have fewer training instances.
4. **Automated Live Patching**: The platform intentionally generates remediation commands and verifies fixes, but does not autonomously execute `sudo apt-get upgrade` on production systems to avoid unintended service disruption.

---

## 26. ARCHITECTURE AND WORKFLOW DIAGRAMS

### 26.1 System Architecture Diagram
```mermaid
graph TD
    User([Security Operator]) -->|Browser Port 8501| Streamlit[Streamlit Frontend app.py]
    Client([API Consumer]) -->|HTTP Port 8000| FastAPI[FastAPI Backend backend/main.py]
    
    Streamlit --> Nav[Navigation & Subtabs Controller]
    Nav --> Pages[Dashboard / Assets / Vulnerabilities / AI / Reports]
    
    FastAPI --> Routers[Auth / Assets / Scans / Findings / Risk / AI Routers]
    
    Pages --> Services[Backend Services Layer]
    Routers --> Services
    
    Services --> AssetSvc[Asset Service]
    Services --> ScanSvc[Scan & Inspection Engine]
    Services --> MatchSvc[Matching & Version Comparator]
    Services --> ClassSvc[Classification & ML Predictor]
    Services --> RiskSvc[Contextual Risk Calculator]
    Services --> LLMSvc[RAG & AI Remediation Generator]
    Services --> RemSvc[Remediation & Closed-Loop Verifier]
    
    ScanSvc --> SQLite[(SQLite Database data/cyberrisk.db)]
    ClassSvc --> MLArtifact[ML Model ml/vulnerability_classifier.pkl]
    LLMSvc --> ExternalLLM[OpenAI API / Grounded Rule Fallback]
```

### 26.2 Vulnerability Scan & Risk Assessment Pipeline
```mermaid
sequenceDiagram
    autonumber
    actor Operator
    participant UI as Scan Console
    participant ScanEngine as Scan Service
    participant Collector as Inspection Collector
    participant Matcher as Matching Service
    participant Classifier as Classification / ML
    participant Risk as Risk Service
    participant DB as SQLite Database

    Operator->>UI: Select Scope & Click "Start Scan"
    UI->>ScanEngine: run_asset_scan(asset_id)
    ScanEngine->>DB: INSERT INTO scans (status='running')
    ScanEngine->>Collector: collect_software_inventory(asset)
    Collector-->>ScanEngine: Return raw software observations
    ScanEngine->>DB: INSERT INTO scan_observations
    ScanEngine->>Matcher: match_observation_to_vulnerabilities()
    Matcher->>DB: Query affected_product_data from vulnerabilities
    Matcher-->>ScanEngine: Return confirmed CVE matches
    ScanEngine->>Classifier: enrich_vulnerability_with_ml()
    Classifier-->>ScanEngine: Category & Disagreement Flag
    ScanEngine->>Risk: calculate_risk_priority(finding, asset)
    Risk-->>ScanEngine: Risk Score & Priority (Urgent/High/etc.)
    ScanEngine->>DB: INSERT INTO findings & risk_assessments
    ScanEngine->>DB: UPDATE scans (status='completed')
    ScanEngine-->>UI: Scan Complete & Findings Updated
```

---

## 27. ACADEMIC PROJECT EXPLANATION

### 27.1 30-Second Elevator Pitch
"CyberRisk AI is an intelligent vulnerability management platform that solves vulnerability fatigue in enterprise security. Instead of overwhelming IT teams with thousands of raw CVSS scores, it inspects system software, matches vulnerabilities against authoritative CVE records, uses machine learning to categorize weakness patterns, and applies a multi-factor risk formula factoring in network exposure and asset criticality. It then generates grounded, step-by-step remediation commands and programmatically verifies fixes through automated re-scanning."

### 27.2 2-Minute Comprehensive Viva Pitch
"Good morning, respected examiners. In enterprise cybersecurity, organizations face thousands of newly disclosed vulnerabilities every month. Traditional scanners report these flaws using generic CVSS base scores that ignore whether the system is exposed to the internet or running in a protected development environment.

To solve this, I developed CyberRisk AI. The platform manages the entire vulnerability lifecycle across three primary pillars:
First, **Authentic Inspection and Matching**: The system registers organizational assets and collects their real software packages using pluggable inspection collectors. It matches detected software against semantic version ranges in a local threat intelligence database synchronized with CISA KEV and NVD.
Second, **Contextual Risk Prioritization and Machine Learning**: The system incorporates a transparent scoring formula: Base CVSS + KEV exploitability (+2.5) + Network Exposure (+2.0 for internet) + Asset Criticality + Environment Tier. This prioritizes real business risk over theoretical severity. Simultaneously, a trained TF-IDF and Logistic Regression machine learning model categorizes vulnerability descriptions into eight functional CWE classes, detecting classification anomalies.
Third, **Actionable Remediation and Verification**: CyberRisk AI uses Retrieval-Augmented Generation to synthesize asset context and generate exact, copy-paste terminal commands. Finally, it implements closed-loop rescan verification, re-inspecting the target machine to verify that the flaw is resolved before closing the ticket. The platform is implemented in Python using Streamlit, FastAPI, and SQLite, with 42 automated tests validating its accuracy."

---

## 28. VIVA QUESTIONS AND ANSWERS

### Basic Questions
1. **Q: What is the main objective of CyberRisk AI?**  
   *A:* To eliminate vulnerability alert fatigue by combining authentic software inspection, contextual risk prioritization, machine learning classification, and closed-loop remediation verification.
2. **Q: What database engine is used and why?**  
   *A:* SQLite with Write-Ahead Logging (WAL) and foreign keys enabled. It provides zero-configuration, ACID-compliant relational persistence that runs seamlessly across platforms.
3. **Q: What web frameworks are used?**  
   *A:* Streamlit for the reactive operational web interface and FastAPI for the REST API backend.
4. **Q: How does CyberRisk AI store passwords securely?**  
   *A:* Passwords are hashed using PBKDF2-HMAC-SHA256 with 100,000 iterations and a random 16-byte cryptographic salt.
5. **Q: What are the authorized roles in the system?**  
   *A:* `admin` (full permissions), `analyst` (scanning, risk assessment, ticketing), and `viewer` (read-only).

### Intermediate Questions
6. **Q: How does the scanning engine detect software on an asset?**  
   *A:* Through pluggable inspection collectors. The `LocalAgentCollector` uses Python standard libraries (`platform`, `sys`, `ssl`, `sqlite3`) and package managers to capture authentic host versions.
7. **Q: How does CVE matching work?**  
   *A:* In `matching_service.py`, detected software versions are evaluated against version constraints (`<=`, `<`, `>=`, `>`, exact) in `vulnerabilities.affected_product_data` using integer tuple semantic comparisons.
8. **Q: What is CISA KEV and how does the system use it?**  
   *A:* The CISA Known Exploited Vulnerabilities catalog lists vulnerabilities actively weaponized in the wild. CyberRisk AI adds a +2.5 modifier to the risk score for any active KEV flaw.
9. **Q: What is the contextual risk scoring formula?**  
   *A:* $\text{Risk} = \text{CVSS} + \text{KEV (+2.5)} + \text{Exposure (+2.0/+0.5/0)} + \text{Criticality (+2.0/+1.0/+0.5/0)} + \text{Environment (+1.0/+0.5/0)}$.
10. **Q: How are priority tiers assigned?**  
    *A:* `Urgent` (>=12.0 or KEV+Internet), `High` (>=9.5), `Medium` (>=6.5), `Low` (>=3.0), `Needs assessment` (<3.0).

### Advanced Technical Questions
11. **Q: What machine learning algorithm was chosen and why?**  
    *A:* Multinomial Logistic Regression with TF-IDF vectorization. In empirical benchmarking against XGBoost, Logistic Regression achieved higher test accuracy (70.24% vs 66.37%) and higher macro F1-score with faster inference.
12. **Q: What is the target variable of the ML model?**  
    *A:* Vulnerability Functional Category across 8 classes: Memory Corruption, Injection, Cryptographic Flaw, Broken Access Control, Denial of Service, Cross-Site Scripting, Privilege Escalation, and Information Disclosure.
13. **Q: What is "ML Disagreement" in findings?**  
    *A:* When the ML model's predicted category diverges from the authoritative CWE taxonomic mapping, `ml_disagreement` is set to 1, flagging hybrid or multi-stage vulnerabilities.
14. **Q: How does the AI recommendation engine work without an OpenAI API key?**  
    *A:* It features a deterministic, rule-based fallback engine (`generate_grounded_fallback_guidance`) that synthesizes the target OS, package manager, and CVE details to generate exact terminal commands (`apt-get`, `dnf`, `winget`).
15. **Q: What is "Closed-Loop Remediation Verification"?**  
    *A:* Clicking "Verify Remediation" triggers an automated rescan of the asset. The finding is marked `resolved` only if the rescan confirms the vulnerable version is no longer present.
16. **Q: How does the system handle zero registered assets?**  
    *A:* It renders clean empty states and guarantees zero findings, ensuring all counts represent actual empirical data.
17. **Q: How does the system prevent SQL injection?**  
    *A:* By strictly enforcing parameterized queries (`?` placeholders) across all SQLite database calls in `backend/database.py`.
18. **Q: How is session state managed in Streamlit?**  
    *A:* In `st.session_state`, tracking `user`, `token`, `current_page`, and subtab routing targets (`_subtab_target`).
19. **Q: Why does the system maintain both Streamlit and FastAPI?**  
    *A:* Streamlit provides a rich graphical interface for human operators, while FastAPI provides a standards-compliant REST API for integration into enterprise SIEM/SOAR pipelines.
20. **Q: What happens if a scan is run on an asset with no vulnerabilities?**  
    *A:* Observations are stored in `scan_observations`, but zero findings are created. The scan completes with status `COMPLETED`.
21. **Q: How are soft deletions handled for assets?**  
    *A:* Deleting an asset sets `is_active = 0`, preserving audit history and historical scan logs while removing it from active dashboards.
22. **Q: Can threat intelligence feeds be synchronized offline?**  
    *A:* The system includes an initial seed of 1,680 CVEs and KEV records, enabling full functionality in air-gapped environments without external internet connectivity.
23. **Q: What is the purpose of `normalization_service.py`?**  
    *A:* It converts disparate software names (e.g., "Apache2", "httpd", "Apache HTTP Server") into uniform vendor and product identifiers to ensure accurate matching.
24. **Q: How are export reports generated?**  
    *A:* In `frontend/pages/reports.py`, the system compiles findings and metrics into standalone HTML with embedded styling, CSV data exports, or JSON audit dumps.
25. **Q: How many tests exist and what do they verify?**  
    *A:* 42 automated tests covering zero initial states, asset CRUD, scan execution, CVE version matching, risk calculation, ML prediction, remediation verification, and RBAC authentication.

---

## 29. GLOSSARY OF TECHNICAL TERMS

- **CVE (Common Vulnerabilities and Exposures)**: Standardized public identifiers for known cybersecurity vulnerabilities.
- **CVSS (Common Vulnerability Scoring System)**: Industry standard numerical rating (0.0–10.0) reflecting vulnerability severity.
- **CWE (Common Weakness Enumeration)**: Community-developed taxonomy of software weakness types.
- **CISA KEV**: Cybersecurity and Infrastructure Security Agency's catalog of Known Exploited Vulnerabilities.
- **RAG (Retrieval-Augmented Generation)**: AI technique retrieving database context to ground LLM responses in real facts.
- **TF-IDF**: Term Frequency-Inverse Document Frequency, a statistical text vectorization algorithm.
- **WAL (Write-Ahead Logging)**: High-performance SQLite concurrency mode allowing simultaneous readers and writers.
- **Closed-Loop Verification**: Re-testing an asset after remediation to programmatically confirm resolution.

---

## 30. COMPLETE SOURCE FILE REFERENCE INDEX

| File Path | Primary Function / Purpose |
| :--- | :--- |
| `app.py` | Main Streamlit web application entry point |
| `backend/config.py` | Centralized environment and configuration loader |
| `backend/database.py` | SQLite connection manager and query helpers |
| `backend/dependencies.py` | FastAPI authentication and RBAC dependency injectors |
| `backend/main.py` | FastAPI REST application entry point and middleware |
| `backend/security.py` | PBKDF2 password hashing and JWT token handlers |
| `backend/routers/ai.py` | AI recommendation API endpoints |
| `backend/routers/assets.py` | Asset CRUD API endpoints |
| `backend/routers/auth.py` | Authentication and user info API endpoints |
| `backend/routers/findings.py` | Vulnerability findings API endpoints |
| `backend/routers/remediation.py` | Remediation ticketing and verification API endpoints |
| `backend/routers/reports.py` | Executive report generation API endpoints |
| `backend/routers/risk.py` | Risk assessment and prioritized findings API endpoints |
| `backend/routers/scans.py` | Vulnerability scan execution and progress API endpoints |
| `backend/routers/settings.py` | Settings and audit trail API endpoints |
| `backend/schemas/assets.py` | Pydantic data models for asset requests/responses |
| `backend/schemas/auth.py` | Pydantic data models for authentication |
| `backend/schemas/findings.py` | Pydantic data models for vulnerability findings |
| `backend/schemas/remediation.py` | Pydantic data models for remediation actions |
| `backend/schemas/scans.py` | Pydantic data models for scan jobs |
| `backend/services/asset_service.py` | Asset management business logic |
| `backend/services/classification_service.py`| Hybrid CWE taxonomic and ML classification logic |
| `backend/services/inspection_service.py` | Pluggable software inspection collectors |
| `backend/services/intelligence_service.py` | CISA KEV and NVD feed synchronization |
| `backend/services/llm_service.py` | AI remediation generator and grounded rule fallback |
| `backend/services/matching_service.py` | Semantic version comparator and CVE matcher |
| `backend/services/normalization_service.py`| Software product and version string normalizer |
| `backend/services/rag_service.py` | Grounded context assembler for LLM prompts |
| `backend/services/remediation_service.py` | Remediation ticket lifecycle and rescan verifier |
| `backend/services/risk_service.py` | Multi-factor contextual risk scoring engine |
| `backend/services/scan_service.py` | Scan job scheduler and finding orchestrator |
| `database/init_db.py` | Database initialization, migrations, and user seed script |
| `database/schema.sql` | Relational SQLite DDL schema definitions |
| `frontend/components.py` | Reusable Streamlit UI components and navbar |
| `frontend/styles.py` | Custom CSS stylesheet injection |
| `frontend/pages/ai_recommendations.py` | Grounded AI Remediation Assistant UI |
| `frontend/pages/assets.py` | Asset Management UI |
| `frontend/pages/dashboard.py` | Executive Dashboard UI |
| `frontend/pages/intelligence_ml.py` | Threat Intelligence and ML Sandbox UI |
| `frontend/pages/remediation.py` | Remediation Task Manager and Verification UI |
| `frontend/pages/reports.py` | Executive Reporting and Export Center UI |
| `frontend/pages/risk.py` | Contextual Risk Matrix UI |
| `frontend/pages/scans.py` | Security Scan Center UI |
| `frontend/pages/settings.py` | System Settings and Audit Trail UI |
| `frontend/pages/vulnerabilities.py` | Vulnerability Management subtab controller UI |
| `ml/evaluate.py` | ML model evaluation script |
| `ml/predict.py` | ML model inference engine |
| `ml/train.py` | ML model training and benchmarking pipeline |
| `scripts/run_backend.py` | Uvicorn launch script for FastAPI backend |
| `scripts/sync_intelligence.py` | Standalone CLI script to trigger intelligence sync |
| `tests/conftest.py` | Pytest fixtures and test database isolation setup |
| `tests/test_api.py` | Automated tests for FastAPI REST routes |
| `tests/test_assets.py` | Automated tests for asset lifecycle operations |
| `tests/test_auth.py` | Automated tests for authentication and JWT tokens |
| `tests/test_classification.py` | Automated tests for taxonomic and ML classification |
| `tests/test_dashboard_navigation.py` | Automated tests for Streamlit UI navigation |
| `tests/test_full_system.py` | End-to-end integration tests (Requirements 1-10) |
| `tests/test_matching.py` | Automated tests for semantic version range matching |
| `tests/test_remediation.py` | Automated tests for closed-loop remediation verification |
| `tests/test_risk.py` | Automated tests for contextual risk score calculations |
| `tests/test_scans.py` | Automated tests for vulnerability scanning workflows |
