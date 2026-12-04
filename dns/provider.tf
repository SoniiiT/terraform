terraform {
  cloud {
    organization = "soniiit-net"
    workspaces {
      name = "dns"
    }
  }

    required_providers {
        technitium = {
            source = "ilijamt/technitium"
            version = ">= 1.0"
        }
    }
}

variable "technitium_token" {
    type = string
    sensitive = true
}

provider "technitium" {
    host  = "http://192.168.178.3:5380"
    token = var.technitium_token
}