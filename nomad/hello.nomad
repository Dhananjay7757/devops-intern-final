job "hello-devops" {
  # Specify the datacenter where this job should run
  datacenters = ["dc1"]

  # Job type - service runs continuously
  type = "service"

  # Define the task group
  group "app" {
    # Number of instances to run
    count = 1

    # Restart policy
    restart {
      attempts = 3
      interval = "5m"
      delay    = "25s"
      mode     = "delay"
    }

    # Define the task
    task "hello-python" {
      # Use Docker driver
      driver = "docker"

      # Docker configuration
      config {
        # Use the image we built
        image = "hello-devops:latest"
        
        # Alternative: use Python base image and run script directly
        # image = "python:3.11-slim"
        # command = "python"
        # args = ["-c", "print('Hello, DevOps!')"]
      }

      # Resource requirements (minimal allocation)
      resources {
        cpu    = 100  # 100 MHz
        memory = 128  # 128 MB
      }

      # Logging configuration
      logs {
        max_files     = 5
        max_file_size = 10  # MB
      }

      # Environment variables
      env {
        APP_NAME = "hello-devops"
        APP_ENV  = "development"
      }
    }

    # Network configuration (optional)
    network {
      mode = "bridge"
    }
  }
}
