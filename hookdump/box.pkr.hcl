packer {
  required_plugins {
    docker = {
      source  = "github.com/hashicorp/docker"
      version = ">= 1.1.0"
    }
  }
}

variable "docker_username" {
  type    = string
  default = "morawskim"
}

variable "docker_password" {
  type      = string
  sensitive = true
  default   = env("DOCKER_TOKEN")
}

variable "docker_tag" {
  type    = string
  default = ""
}

source "docker" "hookdump_backend" {
  build {
    path      = "hookdump/backend/Dockerfile"
    build_dir = "hookdump"
  }

  commit = true
}

build {
  name    = "backend"
  sources = ["source.docker.hookdump_backend"]

  post-processors {
    post-processor "docker-tag" {
      repository = "morawskim/hookdump-backend"
      tags       = ["latest"]
    }

    post-processor "docker-push" {
      login          = true
      login_username = var.docker_username
      login_password = var.docker_password
    }
  }
}

# frontend
source "docker" "hookdump_frontend" {
  build {
    path      = "hookdump/frontend/Dockerfile"
    build_dir = "hookdump"
  }

  commit = true
}

build {
  name    = "frontend"
  sources = ["source.docker.hookdump_frontend"]

  post-processors {
    post-processor "docker-tag" {
      repository = "morawskim/hookdump-frontend"
      tags       = ["latest"]
    }

    post-processor "docker-push" {
      login          = true
      login_username = var.docker_username
      login_password = var.docker_password
    }
  }
}
