# Aarogya Saathi - Rural Healthcare AI Assistant

Aarogya Saathi is a voice-first, offline-friendly healthcare companion designed for rural users. It leverages AI for symptom analysis, OCR for medicine identification, and local-first architecture for resilience in low-connectivity areas.

## 🚀 Key Features
1. **AI Symptom Checker**: Voice-based interaction to check health issues.
2. **Digital Health Card**: Offline QR-based storage for health history.
3. **Medicine Scanner**: OCR + Text-to-Speech instructions for medications.
4. **Emergency SMS**: Quick alert with location data.
5. **Outbreak Detection**: Local monitoring of disease patterns.

## 🛠 Tech Stack
- **Frontend**: Flutter (Dart) with Provider
- **Backend**: Node.js, Express, Supabase (PostgreSQL)
- **AI**: OpenAI GPT-3.5 API
- **On-Device**: SQLite, Google ML Kit, STT/TTS

## 🏗 System Architecture

Aarogya Saathi follows a **Distributed Hybrid Architecture**, optimizing for both real-time AI capabilities and resilient offline functionality in remote areas.

### 1. Architecture Overview
```mermaid
graph TB
    subgraph Client_Side [Mobile App - Flutter]
        UI[UI Components - Animate_do]
        PRV[State Management - Provider]
        
        subgraph Local_Engines [On-Device Engines]
            ML[Google ML Kit - OCR]
            STT[Speech-to-Text]
            TTS[Text-to-Speech]
        end
        
        subgraph Data_Storage [Local Persistence]
            SQL[(SQLite - Patient Records)]
            SP[Shared Preferences]
        end
    end

    subgraph Backend_Infrastructure [Cloud Infrastructure]
        API[Express.js REST API]
        AUTH[JWT Authentication]
        
        subgraph AI_Brain [AI Foundation]
            GPT[OpenAI GPT Engine]
        end
        
        subgraph DB_Cluster [Global Persistence]
            MDB[(Supabase PostgreSQL)]
        end
    end

    %% Interactions
    UI <--> PRV
    PRV --> Local_Engines
    PRV --> Data_Storage
    PRV <-->|Encrypted REST| API
    API <--> AI_Brain
    API <--> DB_Cluster
```

### 2. Layered Responsibilities

#### **Presentation Layer (Dart/Flutter)**
*   **Voice Interactivity**: Uses customized STT (Speech-to-Text) listeners to capture symptoms.
*   **Adaptive Theme**: Silicon Valley SaaS aesthetic optimized for high visibility and accessibility.
*   **Animations**: Staggered entrance animations via `animate_do` for a premium feel.

#### **Core Logic & Services**
*   **Health Provider**: The central brain of the app that manages symptom feeds, health card states, and sync status.
*   **AI Service**: Orchestrates requests between the local frontend and the remote LLM brain.
*   **Local ML**: Runs Google ML Kit pipelines locally to identify medicine names from image buffers without needing internet.

#### **Data Persistence Strategy**
*   **Offline-First (SQLite)**: All patient records, symptoms, and health card data are stored locally first.
*   **Cloud-Sync (Supabase)**: When connectivity is detected, local records are asynchronously synced to a Supabase PostgreSQL instance for outbreak monitoring and backup.

#### **Intelligence Layer**
*   **Symptom Processing**: Translates conversational symptoms into structured medical data using GPT models.
*   **Hindi-First NLP**: Specifically tuned to understand dialects common in rural India.

## 📂 Project Structure
- `AarogyaSaathi/`: Complete Flutter project.
- `backend/`: Node.js Express server.

## 🚦 Getting Started

### Backend
1. `cd backend`
2. `npm install`
3. Set your `OPENAI_API_KEY`, `SUPABASE_URL`, and `SUPABASE_ANON_KEY` in `.env` (or `src/config/env.js`).
4. `npm run dev`

### Frontend
1. `cd AarogyaSaathi`
2. `flutter pub get`
3. `flutter run`

## 🎨 UI/UX Philosophy
- **Large Icons**: High accessibility.
- **Voice First**: Minimal typing required.
- **Friendly Colors**: Soft Green (#4CAF50) and Sky Blue (#2196F3).
- **Offline First**: All critical items work without internet.
