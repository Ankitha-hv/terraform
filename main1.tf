terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_network" "lab_net1" {
  name = "vvce_iac"
}

resource "docker_container" "web_server1" {
  image = docker_image.nginx.image_id
  name  = "vvce-web"

  ports {
    internal = 80
    external = 8081
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}
