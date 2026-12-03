terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "proxmox" {
  endpoint  = var.pve_api_endpoint
  api_token = var.pve_api_token
  insecure = true
} 

data "proxmox_virtual_environment_nodes" "available_nodes" {}

output "pve_nodes" {
  value = data.proxmox_virtual_environment_nodes.available_nodes.names
}
