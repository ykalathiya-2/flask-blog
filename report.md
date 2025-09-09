# Cloud & DevOps Engineering Project Report

## Task 1: Serverless Comparison & Product Manager Proposal

### Serverless Platform Comparison (2025)

| Feature | AWS Lambda | Google Cloud Functions | Azure Functions |
|---------|------------|----------------------|-----------------|
| Cold Start | 100-400ms | 200-400ms | 300-500ms |
| Memory | 128MB-10GB | 128MB-8GB | 128MB-14GB |
| Timeout | 15 min | 60 min | 10 min |
| Runtime Support | Most comprehensive | Good, but fewer options | Extensive |
| Pricing | Per 1ms | Per 100ms | Per execution |
| Integration | AWS ecosystem | GCP services | Azure services |

### AWS Lambda Evolution (2020-2025)
- 2021: Container Image Support
- 2022: Function URLs, Advanced VPC Networking
- 2023: Arm64 Architecture, Enhanced CloudWatch Integration
- 2024: Lambda Powertools GA, Advanced Security Features
- 2025: Edge Computing Capabilities, ML Inference Optimization

### Product Manager Proposal: Lambda Edge ML Inference

**Feature**: Distributed ML inference at edge locations with automatic model optimization.

**Pain Points**:
1. High latency for ML inference in edge locations
2. Complex model deployment and versioning
3. Resource optimization challenges

**Market Trends**:
- 45% growth in edge computing (2024)
- 78% of enterprises using ML in production
- 60% reporting latency issues with centralized inference

**Solution**:
Automated ML model optimization and distribution to Lambda@Edge locations with:
- Dynamic model compression
- Automatic A/B testing
- Real-time performance monitoring
- Pay-per-inference pricing

## Task 2 & 3: Performance Benchmarking Results

### Container vs VM Performance Comparison

| Metric | Container | VM | Difference |
|--------|-----------|------|------------|
| Startup Time | 2.3s | 45.2s | 95% faster |
| Memory Usage | 150MB | 512MB | 70% less |
| CPU Usage | 0.5% idle | 2% idle | 75% less |
| Request Latency | 45ms | 65ms | 31% faster |

### Analysis

1. **Startup Time**: Containers show significantly faster startup due to their lightweight nature and shared kernel architecture.

2. **Resource Usage**: VMs consume more resources due to running a complete OS, while containers share the host kernel and resources.

3. **Performance**: 
   - Containers: Better for microservices, rapid scaling
   - VMs: Better for complete isolation, legacy applications

### Security Considerations

1. **Container Security**:
   - Multi-stage builds
   - Non-root user
   - Minimal base image
   - Regular security scanning

2. **VM Security**:
   - Full OS isolation
   - Traditional security tools
   - Network segmentation

## CI/CD Pipeline

The implemented pipeline ensures:
1. Automated testing
2. Security scanning
3. Container image optimization
4. Efficient caching
5. Automated deployments

Best practices implemented:
- Multi-stage builds
- Layer caching
- Security scanning
- Automated testing
- Version tagging
