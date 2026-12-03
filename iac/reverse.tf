resource "proxmox_virtual_environment_vm" "reverse-proxy" {
  name        = "ubuntu-2404-reverse-proxy"
  description = "Managed by OpenTofu"
  node_name   = var.pve_node_name
  started     = true

  clone {
    vm_id = var.pve_template_id
  }

  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  agent {
    enabled = true
  }

  network_device {
    bridge = var.pve_net_bridge
  }

  disk {
    datastore_id = var.pve_datastore_id
    interface    = "scsi0"
    size         = 5
  }

  initialization {
    datastore_id = var.pve_cloudinit_datastore_id

    dns {
      servers = var.vm_net_dns_servers
    }

    ip_config {
      ipv4 {
        address = var.vm_reverse_ip_address
        gateway = var.vm_net_gateway
      }
    }

    user_data_file_id = var.pve_cloudinit_snippet
  }
}

