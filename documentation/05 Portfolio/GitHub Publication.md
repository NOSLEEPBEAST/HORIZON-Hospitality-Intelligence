## 1. Overview

This document defines the repository structure and publication process for the HORIZON Hospitality Intelligence project on GitHub.

The repository will serve as the public portfolio version of the project, allowing visitors and potential employers to understand the analytical workflow, review the SQL queries, explore the Power BI dashboard and access the project documentation.

## 2. Repository Structure

The project is organized into the following structure:

```
HORIZON-Hospitality-Intelligence/
│
├── SQL/
│   ├── Analisis_Comercial_Inicial.sql
│   ├── Analisis_Comercial_Segundo.sql
│   ├── Kpis_Ejecutivos.sql
│   └── Queries_Inicial.sql
│
├── HORIZON_VISUAL/
│   └── HORIZON.pbix
│
├── dashboards assets/
│   ├── booking_cancellation.png
│   ├── commercial_performance.png
│   ├── executive_insights.png
│   ├── executive_overview.png
│   └── strategic_opportunities.png
│
├── documentation/
│   ├── 00 Project Overview/
│   ├── 01 Data/
│   ├── 02 SQL Analysis/
│   ├── 03 Power BI/
│   ├── 04 Findings/
│   ├── 05 Portfolio/
│   ├── screenshots/
│   └── HORIZON hub.md
│
├── HORIZON.pdf
├── README.md
└── .gitignore
```

The original dataset (`hotel_bookings.csv`) and Obsidian configuration (`.obsidian/`) are excluded from the public repository.

## 3. Files to Publish

The repository is expected to include:

- Power BI dashboard file (`.pbix`), after checking that it does not expose sensitive information or unnecessary local connection details.
    
- SQL scripts used during the analysis.
    
- Project documentation in Markdown format.
    
- Dashboard screenshots in JPEG format, stored in `documentation/screenshots/`.
    
- Dashboard visual assets used in the project.
    
- A README introducing the project, its analytical process and its main findings.
    
- A PDF version of the dashboard for convenient viewing.
    

## 4. Files to Review Before Publication

Before uploading, review:

- Database connection settings and local file paths.
    
- Personal information, credentials or sensitive data.
    
- Temporary exports and validation files.
    
- Duplicate or outdated documentation.
    
- Dataset redistribution permissions and source attribution.
    
- Files that are not necessary to reproduce or understand the project.
    

The original dataset should not be uploaded unless its redistribution terms explicitly permit it. Its source and attribution should be documented in the README.

## 5. README Structure

The repository README should provide a concise introduction to HORIZON.

Suggested sections:

1. Project Overview
    
2. Business Question
    
3. Dataset
    
4. Tools and Technologies
    
5. Dashboard Preview
    
6. Key Findings
    
7. Project Structure
    
8. Limitations
    

The README should prioritize the business problem, analytical results and dashboard rather than presenting only a list of technical tools.

Dashboard screenshots should be referenced from `documentation/screenshots/` using their actual filenames.

## 6. Publication Checklist

- Review and organize SQL scripts.
    
- Review final project documentation.
    
- Verify the four dashboard screenshots and their filenames.
    
- Review the Power BI file for local connection details.
    
- Verify dataset licensing and attribution.
    
- Prepare the repository README.
    
- Confirm that `.gitignore` excludes `.obsidian/` and `hotel_bookings.csv`.
    
- Create the GitHub repository.
    
- Upload the reviewed project files.
    
- Verify repository links and displayed images.
    

## 7. Publication Scope

HORIZON is a local Business Intelligence project based on SQL Server and Power BI Desktop.

The GitHub repository will provide access to the analytical scripts, documentation, dashboard file and visual previews. It will not include cloud deployment, automated data pipelines or hosted infrastructure.

## 8. Final Objective

The goal of publication is to present HORIZON as a clear, organized and technically defensible portfolio project that demonstrates SQL analysis, data modeling, DAX, Power BI visualization and business interpretation.