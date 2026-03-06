# Use official Python runtime as base image
FROM python:3.11-slim

# Set metadata labels
LABEL maintainer="DevOps Intern"
LABEL description="Simple Python DevOps application container"
LABEL version="1.0"

# Set working directory in container
WORKDIR /app

# Copy the Python script into the container
COPY hello.py .

# Make the script executable
RUN chmod +x hello.py

# Set environment variables
ENV PYTHONUNBUFFERED=1

# Run the Python script when container starts
CMD ["python", "hello.py"]
