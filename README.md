# AI-Based Personalized Student Career & Placement Intelligence Platform

A full-stack AI-powered platform that gives every student a personalized career roadmap based on their unique academic profile, skills, projects, and career goals.

---

## Quick Start

### Prerequisites
- **Python 3.10+** — [python.org](https://www.python.org/downloads/)
- **Node.js 18+** — [nodejs.org](https://nodejs.org/)

### Option 1: One-Click Start (Windows)
```
Double-click: start.bat
```

### Option 2: Manual Start

**Backend:**
```bash
cd backend
pip install -r requirements.txt
python -m uvicorn app.main:app --reload --port 8000
```

**Frontend (new terminal):**
```bash
cd frontend
npm install
npm run dev
```

**URLs:**
| Service | URL |
|---|---|
| Frontend App | http://localhost:3000 |
| Backend API | http://localhost:8000 |
| API Docs (Swagger) | http://localhost:8000/api/docs |

---

## Demo Accounts

| Role | Email | Password |
|---|---|---|
| Student (Priya Sharma) | `demo@student.com` | `Demo@123` |
| Admin | `admin@careerplatform.com` | `Admin@123` |

The demo student account comes pre-populated with a realistic profile (Data Analyst target, 7.8 CGPA, skills, projects, internship, semester history).

---

## Platform Features

### 🎯 Student Platform
| Feature | Description |
|---|---|
| **Career Explorer** | Browse 10+ career paths with skill maps and roadmaps |
| **AI Career Suggestions** | AI recommends careers based on your skill profile |
| **Skill Gap Analysis** | Compare your skills vs. required skills with explanations |
| **Academic Analysis** | CGPA trend, subject performance, risk identification |
| **Resume Analysis** | NLP-based resume review aligned to target career |
| **Personalized Roadmap** | Dynamic phase-based learning plan |
| **Course Recommendations** | Career-specific, prioritized learning resources |
| **Project Recommendations** | Portfolio projects that don't duplicate existing work |
| **Job Matching** | Match profile against any job description |
| **Job Screening** | Detect suspicious/fake job postings |
| **Aptitude Assessment** | Quantitative, logical, verbal, DI practice tests |
| **Coding Practice** | DSA and role-specific problems with AI feedback |
| **AI Mock Interview** | Adaptive interview simulation with concept-level feedback |

### 🔧 Admin Platform
| Feature | Description |
|---|---|
| **Dashboard** | Anonymized platform statistics and charts |
| **Career Management** | Add/edit career paths and skill maps |
| **Question Banks** | Manage aptitude, coding, and interview questions |
| **User Management** | View all registered users |
| **Content Management** | Add learning resources and project ideas |

---

## Supported Career Paths

| Career | Category |
|---|---|
| Data Analyst | Analytics |
| Data Scientist | Analytics |
| AI/ML Engineer | AI/ML |
| Software Developer | Engineering |
| Java Developer | Engineering |
| Python Developer | Engineering |
| Full Stack Developer | Engineering |
| Cloud Engineer | Infrastructure |
| Cybersecurity Engineer | Security |
| Business Analyst | Analytics |

New careers can be added via Admin → Manage Careers without changing any code.

---

## Architecture

```
ai-career-platform/
├── backend/                    # FastAPI Python Backend
│   ├── app/
│   │   ├── main.py             # FastAPI app + startup
│   │   ├── seed.py             # Database seeder
│   │   ├── core/               # Config, DB, Auth
│   │   ├── models/             # SQLAlchemy models
│   │   ├── schemas/            # Pydantic schemas
│   │   ├── api/routes/         # API endpoints
│   │   ├── ai/                 # AI/ML modules
│   │   │   ├── skill_gap_analyzer.py
│   │   │   ├── academic_analyzer.py
│   │   │   ├── resume_analyzer.py
│   │   │   ├── recommendation_engine.py
│   │   │   ├── interview_analyzer.py
│   │   │   └── job_screener.py
│   │   └── data/               # Career + assessment data
│   └── requirements.txt
│
└── frontend/                   # React + Tailwind CSS Frontend
    ├── src/
    │   ├── App.jsx             # Router
    │   ├── context/            # Auth context
    │   ├── services/api.js     # Axios API client
    │   ├── components/         # Reusable UI components
    │   └── pages/              # All page components
    └── package.json
```

---

## AI/ML Modules

| Module | Technique | Purpose |
|---|---|---|
| Skill Gap Analysis | Rule-based + fuzzy matching | Compare student skills vs career requirements |
| Career Suggestions | Score-based matching | Recommend best-fit careers |
| Academic Analysis | Trend analysis + heuristics | CGPA trends, subject analysis, risk flags |
| Resume Analysis | Keyword extraction + NLP | Resume vs career skill matching |
| Job Matching | Text overlap + skill matching | Profile vs job description compatibility |
| Job Screening | Pattern matching + regex | Detect fake/suspicious job postings |
| Interview Generation | Template + contextual | Career-aware question generation |
| Answer Analysis | Concept coverage scoring | Evaluate interview answers |
| Learning Recommendations | Priority-based ranking | Skill-gap-driven course suggestions |
| Roadmap Generation | Phase-based status tracking | Dynamic learning roadmap |

---

## Technology Stack

| Layer | Technology |
|---|---|
| Frontend | React 18, Vite, Tailwind CSS, Recharts |
| Backend | Python, FastAPI, SQLAlchemy |
| Database | SQLite (dev) / PostgreSQL (production) |
| Auth | JWT (python-jose) |
| File Processing | PyPDF2, python-docx |
| Charts | Recharts |

---

## Adding a New Career Path

Admins can add careers via the API (`POST /api/admin/careers`) with:
```json
{
  "name": "DevOps Engineer",
  "slug": "devops-engineer",
  "description": "...",
  "category": "Infrastructure",
  "required_skills": [
    {"skill": "Linux", "category": "core", "priority": 1, "importance": "critical", "description": "..."}
  ],
  "roadmap_phases": [...]
}
```
No code changes required.

---

## Security Notes
- Passwords hashed with bcrypt
- JWT tokens with configurable expiry
- Student data isolated by user authentication
- Resume files stored server-side, not exposed publicly
- Admin routes protected by role check
- All AI assessments labeled with appropriate disclaimers
