resource "proxmox_virtual_environment_vm" "reverse-proxy" {
  name        = "ubuntu-2404-reverse-proxy"
  description = "Managed by OpenTofu"
  node_name   = vars.pve_node_name
  started     = true

  clone {
    vm_id = vars.pve_template_id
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
    bridge = vars.pve_net_bridge
  }

  disk {
    datastore_id = vars.pve_datastore_id
    interface    = "scsi0"
    size         = 5
  }

  initialization {
    datastore_id = vars.pve_cloudinit_datastore_id

    dns {
      servers = vars.vm_net_dns_servers
    }

    ip_config {
      ipv4 {
        address = vars.vm_reverse_ip_address
        gateway = vars.vm_net_gateway
      }
    }

    user_data_file_id = vars.pve_cloudinit_snippet
  }
}

