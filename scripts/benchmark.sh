#!/bin/bash

# Function to measure container metrics
measure_container() {
    echo "Testing Container Performance..."
    
    # Build container
    docker build -t flask-blog .
    
    # Measure startup time
    START_TIME=$(date +%s%N)
    CONTAINER_ID=$(docker run -d -p 5000:5000 flask-blog)
    END_TIME=$(date +%s%N)
    STARTUP_TIME=$(echo "scale=3; ($END_TIME - $START_TIME)/1000000000" | bc)
    echo "Container Startup Time: $STARTUP_TIME seconds"
    
    # Wait for container to stabilize
    sleep 5
    
    # Memory usage
    MEMORY=$(docker stats --no-stream --format "{{.MemUsage}}" $CONTAINER_ID)
    echo "Container Memory Usage: $MEMORY"
    
    # CPU usage
    CPU=$(docker stats --no-stream --format "{{.CPUPerc}}" $CONTAINER_ID)
    echo "Container CPU Usage: $CPU"
    
    # Optional: Load testing with Apache Bench
    if command -v ab &> /dev/null; then
        echo "Running load test..."
        ab -n 1000 -c 10 http://localhost:5000/
    fi
    
    # Cleanup
    docker stop $CONTAINER_ID
    docker rm $CONTAINER_ID
}

# Function to measure VM metrics
measure_vm() {
    echo "Testing VM Performance..."
    
    # Start VM
    START_TIME=$(date +%s%N)
    vagrant up
    END_TIME=$(date +%s%N)
    STARTUP_TIME=$(echo "scale=3; ($END_TIME - $START_TIME)/1000000000" | bc)
    echo "VM Startup Time: $STARTUP_TIME seconds"
    
    # Wait for VM to stabilize
    sleep 10
    
    # Memory and CPU usage
    vagrant ssh -c "free -h && mpstat 1 1"
    
    # Optional: Load testing
    if command -v ab &> /dev/null; then
        echo "Running load test..."
        ab -n 1000 -c 10 http://localhost:5000/
    fi
    
    # Cleanup
    vagrant halt
}

# Run benchmarks
echo "Starting benchmarks..."
measure_container
echo "-----------------"
measure_vm
echo "Benchmarks complete."
