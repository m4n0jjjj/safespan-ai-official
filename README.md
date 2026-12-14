# SAFESPAN AI
### Intelligent Structural Inspection & Infrastructure Monitoring

<p align="center">
  <strong>Inspect. Analyse. Monitor. Preserve.</strong>
</p>

<p align="center">
  An AI-assisted structural inspection platform designed to support infrastructure assessment through image-based defect analysis, inspection management and engineering reports.
</p>

---

## Overview

**SafeSpan AI** is a cross-platform structural inspection and infrastructure monitoring application developed to improve how engineers document, analyse and monitor the condition of infrastructure.

The platform combines image-based AI analysis, digital inspection records, infrastructure management and engineering report generation into a unified system.

SafeSpan AI is designed for civil engineers, inspection teams and infrastructure managers who need a structured approach to identifying visible structural defects and maintaining inspection histories.

The platform consists of a web application for comprehensive infrastructure management and an Android mobile application designed for field inspections.

## Key Features

### 1. Infrastructure Management
- Register and manage infrastructure assets.
- Maintain individual structural profiles.
- Store structure information and inspection histories.
- Organise structures by category and location.
- Monitor recorded structural conditions.

### 2. AI-Assisted Defect Analysis
- Analyse uploaded structural photographs.
- Identify potential visible defects.
- Assist in classifying cracks and surface deterioration.
- Display annotated inspection photographs.
- Present defect observations and severity classifications.
- Support engineering review of AI-generated findings.

### 3. Inspection Management
- Create and manage inspections.
- Record inspection observations.
- Upload photographic evidence.
- Maintain inspection histories.
- Track inspection progress and status.
- Associate findings with individual structures.

### 4. Engineering Reports
- Generate structured inspection reports.
- Include inspection photographs and defect annotations.
- Present AI-assisted findings and observations.
- Organise severity classifications and recommendations.
- Provide downloadable PDF reports.

### 5. Android Mobile Application
- Dedicated mobile inspection interface.
- Access infrastructure records.
- Capture photographs using the device camera.
- Upload inspection evidence.
- Record inspection observations.
- Access inspection history and reports.

### 6. Connected Platform
- Shared application backend.
- Centralised inspection records.
- Web and mobile application integration.
- Structured infrastructure data management.

---

## Application Platforms

| Platform | Purpose |
|---|---|
| Web Application | Infrastructure management, analytics, inspections and reports |
| Android Application | Field inspections, photographic evidence and mobile access |
| Shared Backend | Centralised data and application services |

## System Architecture

```text
                 SAFESPAN AI
                      |
          +-----------+-----------+
          |                       |
     WEB APPLICATION       ANDROID APPLICATION
          |                       |
          +-----------+-----------+
                      |
               SHARED BACKEND
                      |
          +-----------+-----------+
          |           |           |
       DATABASE    STORAGE    AI SERVICES
          |           |           |
          +-----------+-----------+
                      |
              INSPECTION REPORTS
```

*Conceptual architecture. Refer to the implementation and configuration files for the actual deployment architecture.*

---

## Technology Stack

The project uses the technologies configured in its source repository.

| Layer | Technology |
|---|---|
| Frontend | Refer to project dependencies |
| Backend | Refer to project configuration |
| Database | Refer to database configuration |
| AI Analysis | Configured AI integration |
| Mobile Framework | Refer to Android and Capacitor configuration |
| Version Control | Git and GitHub |
| Deployment | Configured hosting environment |

---

## Getting Started

### Prerequisites

Install the following development tools as required by the project:

- Node.js
- npm
- Git
- Android Studio (for Android development)
- Java Development Kit (for Android builds)

### 1. Clone the repository

```bash
git clone https://github.com/YOUR-USERNAME/safespan-ai.git
```

### 2. Navigate to the project

```bash
cd safespan-ai
```

### 3. Install dependencies

```bash
npm install
```

### 4. Configure environment variables

Create a local environment file using the variable names documented in `.env.example`.

```bash
cp .env.example .env
```

Add the required development credentials and service configuration.

Never commit private API keys, database credentials or secret tokens to GitHub.

### 5. Run the development server

```bash
npm run dev
```

Open the local URL displayed in the terminal.

*The commands above assume a compatible npm-based project. Verify the actual scripts in `package.json` before running them.*

---

## Android Application

SafeSpan AI includes a dedicated Android application.

The Android project can be built using the Android configuration maintained in the repository.

For a Capacitor-based implementation, the general workflow is:

```bash
npm install
npm run build
npx cap sync android
npx cap open android
```

Use Android Studio to build and test the Android application.

Release APKs and Android App Bundles can be distributed through the project's Releases section after they have been generated and tested.

---

## Project Objectives

1. Improve the documentation of structural inspections.
2. Support image-based identification of visible structural defects.
3. Organise infrastructure inspection records.
4. Maintain historical inspection information.
5. Simplify engineering report preparation.
6. Provide mobile access for field inspection activities.
7. Explore the practical application of AI in civil engineering.

---

## Potential Applications

- Bridge inspection.
- Building condition assessment.
- Road and pavement inspection.
- Flyover and infrastructure monitoring.
- Concrete defect documentation.
- Infrastructure maintenance management.

---

## Important Disclaimer

SafeSpan AI is an AI-assisted inspection and documentation platform.

AI-generated observations are intended to support engineering assessment and must not be treated as a substitute for qualified professional judgement, physical inspection, structural calculations or statutory safety certification.

Structural safety decisions must be made by appropriately qualified professionals using verified evidence and applicable engineering standards.

---

## Project Status

**Development status:** Developed application; ongoing testing and improvements.

The project is intended to demonstrate the application of artificial intelligence and digital technologies to structural inspection and infrastructure management.

---

## Repository Structure

The repository contains the application source code and associated configuration.

Refer to the project directories for the actual implementation of:

- Web application.
- Android application.
- Backend integrations.
- Database configuration.
- Public assets.
- Application dependencies.

---

## Author

**Manoj**

Civil Engineering Student

**Project:** SafeSpan AI

**Domain:** Civil Engineering · Artificial Intelligence · Structural Inspection · Infrastructure Monitoring

---

## Acknowledgements

Developed as a technology-oriented civil engineering project exploring the integration of artificial intelligence, digital inspection workflows and infrastructure management.

---

<p align="center">
  <strong>SAFESPAN AI</strong><br/>
  <em>Making infrastructure inspection more intelligent.</em>
</p>
