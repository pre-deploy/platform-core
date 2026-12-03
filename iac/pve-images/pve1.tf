# 1. Скачивание Cloud-Init образа Ubuntu на ноду pve1 в хранилище local
resource "proxmox_download_file" "ubuntu_cloud_image" {
  content_type = "import"
  datastore_id = "local"
  node_name    = vars.pve_node_name

  url       = vars.pve_image_url
  file_name = vars.pve_image_filename
}
