resource "proxmox_virtual_environment_vm" "ubuntu_template_pve1" {
  name        = "ubuntu-24-template-pve1"
  description = "Ubuntu 24.04 Cloud-Init Template (Created by OpenTofu)"
  tags        = ["ubuntu", "template", "cloud-init"]
  node_name   = vars.pve_node_name
  vm_id       = vars.pve_template_id

  template = true

  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 1024
  }

  disk {
    datastore_id = vars.pve_datastore_id
    interface    = "scsi0"
    size         = 5 
    import_from  = vars.pve_import_filename
  }

  scsi_hardware = "virtio-scsi-pci"

  network_device {
    bridge = vars.vm_net_bridge
    model  = "virtio"
  }

  boot_order = ["scsi0"]

  serial_device {}
}

