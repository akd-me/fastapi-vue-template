# FastAPI-Vue Template

A modern, production-ready full-stack web application template built with **FastAPI** (Python backend) and **Vue.js 3** (TypeScript frontend).

## 🚀 Features

- **Backend**: FastAPI with modern Python practices
- **Frontend**: Vue.js 3 with TypeScript, Vite, and Pinia
- **Development**: Hot reload for both frontend and backend
- **Production**: Docker containerization with health checks
- **API Documentation**: Auto-generated OpenAPI/Swagger docs
- **Type Safety**: Full TypeScript support with strict configuration
- **Code Quality**: ESLint, Prettier, and TypeScript checking
- **Build System**: Automated build and deployment script

## 🏗️ Architecture

```
fastapi-vue-template/
├── app/                    # FastAPI backend
│   ├── assets/            # Built Vue.js frontend (auto-copied)
│   ├── config.py          # Application configuration
│   ├── database/          # Database models and connections
│   ├── exceptions/        # Custom exception handlers
│   ├── helpers/           # Utility functions
│   ├── logging.py         # Logging configuration
│   ├── main.py            # FastAPI application entry point
│   ├── middleware/        # CORS and other middleware
│   ├── models/            # Pydantic models
│   ├── routes/            # API route definitions
│   └── services/          # Business logic layer
├── akd.dev.fe/            # Vue.js frontend
│   ├── src/               # Source code
│   ├── dist/              # Built frontend (auto-generated)
│   └── package.json       # Frontend dependencies
├── docker-compose.yml     # Docker orchestration
├── Dockerfile             # Backend container definition
├── requirements.txt       # Python dependencies
└── build-and-deploy.sh   # Build and deployment script
```

## 🛠️ Tech Stack

### Backend
- **FastAPI** 0.115+ - Modern, fast web framework
- **Uvicorn** - ASGI server
- **Pydantic** - Data validation and settings management
- **Python 3.11+** - Latest stable Python version

### Frontend
- **Vue.js 3** - Progressive JavaScript framework
- **TypeScript** - Type-safe JavaScript
- **Vite** - Fast build tool and dev server
- **Vue Router 4** - Official router for Vue.js
- **Pinia** - State management for Vue
- **ESLint + Prettier** - Code quality and formatting

## 📋 Prerequisites

- **Python 3.11+**
- **Node.js 20.19+ or 22.12+**
- **Docker & Docker Compose** (for containerized deployment)
- **pnpm** (recommended) or npm

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone <your-repo-url>
cd fastapi-vue-template
```

### 2. Backend Setup

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run backend
cd app
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

### 3. Frontend Setup

```bash
cd akd.dev.fe

# Install dependencies
pnpm install

# Run development server
pnpm dev
```

### 4. Access the Application

- **Frontend**: http://localhost:5173 (Vite dev server)
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## 🐳 Docker Deployment

### Quick Deployment

```bash
# Build and deploy everything
./build-and-deploy.sh
```

### Manual Docker Commands

```bash
# Build and run with Docker Compose
docker compose up --build

# Run in background
docker compose up -d --build

# View logs
docker compose logs -f

# Stop services
docker compose down
```

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
# App settings
APP_TITLE=My FastAPI Vue App
APP_DESCRIPTION=Custom application description
APP_VERSION=1.0.0

# Server settings
HOST=0.0.0.0
PORT=8000
DEBUG=true

# Logging
LOG_LEVEL=info

# CORS settings
CORS_ORIGINS=["http://localhost:3000", "http://localhost:5173"]
CORS_CREDENTIALS=true

# Database (for future use)
DATABASE_URL=postgresql://user:password@localhost/dbname

# Security
SECRET_KEY=your-super-secret-key-here
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

### Frontend Configuration

The Vue.js frontend is configured with:
- **TypeScript** strict mode
- **ESLint** with Vue.js rules
- **Prettier** for code formatting
- **Vite** for fast development and building

## 📚 API Endpoints

### Health Check
- `GET /health` - Application health status

### Root
- `GET /` - Application information

### Frontend Routes
- All non-API routes serve the Vue.js SPA
- Automatic fallback to `index.html` for client-side routing

## 🏗️ Development

### Adding New API Routes

1. Create a new file in `app/routes/`
2. Define your router with FastAPI
3. Include it in `app/main.py`

Example:
```python
# app/routes/users.py
from fastapi import APIRouter

router = APIRouter()

@router.get("/users")
async def get_users():
    return {"users": []}

# In main.py
from .routes import users
app.include_router(users.router, prefix="/api", tags=["users"])
```

### Adding New Frontend Pages

1. Create a new Vue component in `akd.dev.fe/src/`
2. Add the route in `akd.dev.fe/src/router/index.ts`
3. Update navigation as needed

### Database Integration

The template includes a database structure ready for:
- **SQLAlchemy** integration
- **Alembic** migrations
- **PostgreSQL/MySQL** support

## 🚀 Production Deployment

### Build Process

1. **Frontend Build**: `pnpm run build` creates optimized production files
2. **Asset Copying**: Built files are automatically copied to `app/assets/`
3. **Container Build**: Docker builds the complete application
4. **Health Checks**: Built-in health monitoring

### Deployment Options

- **Docker**: Use the provided `docker-compose.yml`
- **Cloud Platforms**: Deploy to AWS, GCP, Azure, or Heroku
- **VPS**: Traditional server deployment with the build script

## 🧪 Testing

### Backend Testing
```bash
# Install test dependencies
pip install pytest pytest-asyncio httpx

# Run tests
pytest
```

### Frontend Testing
```bash
cd akd.dev.fe
pnpm test
```

## 📦 Available Scripts

### Backend
```bash
# Run development server
uvicorn app.main:app --reload

# Run production server
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

### Frontend
```bash
cd akd.dev.fe

# Development
pnpm dev          # Start dev server
pnpm build        # Build for production
pnpm preview      # Preview production build

# Code Quality
pnpm lint         # Run ESLint
pnpm format       # Format with Prettier
pnpm type-check   # TypeScript type checking
```

## 🔍 Monitoring & Logging

- **Health Checks**: Built-in endpoint monitoring
- **Structured Logging**: Configurable log levels and formats
- **Docker Health**: Container health monitoring
- **API Documentation**: Auto-generated OpenAPI specs

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

- **Issues**: Create an issue on GitHub
- **Documentation**: Check the FastAPI and Vue.js official docs
- **Community**: Join FastAPI and Vue.js community forums

## 🔮 Roadmap

- [ ] Database integration with SQLAlchemy
- [ ] Authentication and authorization
- [ ] File upload handling
- [ ] WebSocket support
- [ ] Background task processing
- [ ] Comprehensive testing suite
- [ ] CI/CD pipeline configuration
- [ ] Kubernetes deployment manifests

---

**Happy coding! 🎉**
