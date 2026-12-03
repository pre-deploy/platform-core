variable "pve_api_endpoint" {
  type = string
}
variable "pve_api_token" {
  type    = string
  sensitive = true
}

variable "pve_node_name" {
  type    = string
}

variable "pve_template_id" {
  type = number
}

variable "pve_datastore_id" {
  type = string
}

variable "pve_net_bridge" {
  type = string
}
variable "pve_import_filename" {
  type = string
}
