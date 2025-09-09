# Flask Blog Application

A production-ready Flask blog application with Docker and VM deployment options, complete with CI/CD pipeline and performance benchmarking.

![GitHub Actions Workflow Status](https://img.shields.io/github/workflow/status/yourusername/flask-blog/CI%2FCD%20Pipeline)
![Docker Pulls](https://img.shields.io/docker/pulls/yourusername/flask-blog)
![License](https://img.shields.io/badge/license-MIT-blue.svg)

## 📊 Performance Benchmarks

### Container Performance Metrics

```mermaid
gantt
    title Container Startup Time
    dateFormat  X
    axisFormat %S.%L
    section Startup Phases
    Container Startup : 0, 584ms
```

### Resource Usage
```mermaid
pie title Container Resource Usage
    "Memory Used" : 169.2
    "Memory Available" : 3482.8
```

### Load Test Results
```mermaid
graph LR
    A[Load Test] --> B[1717.08 RPS]
    B --> C[5.824ms Avg Response]
    C --> D[8ms P95 Latency]
```

### Key Metrics

| Metric | Value |
|--------|-------|
| Startup Time | 0.584 seconds |
| Memory Usage | 169.2 MiB |
| CPU Usage | 0.01% |
| Requests/sec | 1,717.08 |
| Avg Response Time | 5.824ms |
| P95 Response Time | 8ms |

## Project Structure

```
.
├── app.py              # Flask application
├── Dockerfile          # Multi-stage Docker build
├── Vagrantfile         # VM configuration
├── requirements.txt    # Python dependencies
├── tests/             # Unit tests
│   └── test_app.py
├── scripts/           # Utility scripts
│   └── benchmark.sh   # Performance benchmarking
├── .github/           # CI/CD configuration
│   └── workflows/
│       └── ci.yml
└── report.md          # Project documentation
```

## 🚀 Quick Start

### Prerequisites
- Docker 24.0+
- Python 3.11+
- Git

### Docker Deployment
```bash
# Build the image
docker build -t flask-blog .

# Run the container
docker run -p 5000:5000 flask-blog

# Access the application
open http://localhost:5000
```

### Development Setup
```bash
# Clone the repository
git clone https://github.com/yourusername/flask-blog.git
cd flask-blog

# Create virtual environment
python -m venv venv
source venv/bin/activate  # or `venv\Scripts\activate` on Windows

# Install dependencies
pip install -r requirements.txt

# Run tests
python -m pytest tests/

# Run benchmarks
chmod +x scripts/benchmark.sh
./scripts/benchmark.sh
```

## 🔒 Security Features

- Multi-stage Docker builds for minimal attack surface
- Non-root user execution
- Minimal base images (python:3.11-slim-bookworm)
- Automated security scanning in CI/CD
- Regular dependency updates
- HEALTHCHECK implementation
- Proper error handling and input validation

## 🔄 CI/CD Pipeline

Our GitHub Actions workflow automates:
1. Security scanning
2. Unit testing
3. Docker image building
4. Container registry publishing

### Workflow Details
```mermaid
graph LR
    A[Push] --> B[Build]
    B --> C[Test]
    C --> D[Scan]
    D --> E[Push to Registry]
```

## 📈 Performance Analysis

The application demonstrates excellent performance characteristics in containerized deployment:

- **Fast Startup**: Sub-second container initialization (0.584s)
- **Resource Efficient**: Low memory footprint (169.2 MiB)
- **High Performance**: Handles 1,700+ requests per second
- **Low Latency**: 95% of requests complete under 8ms

### Response Time Distribution
```mermaid
pie title Response Time Distribution
    "< 5ms" : 50
    "5-6ms" : 16
    "6-7ms" : 14
    "7-8ms" : 15
    "> 8ms" : 5
```

## 📄 License

MIT License - see [LICENSE](LICENSE) for details
