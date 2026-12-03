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

variable "pve_cloudinit_datastore_id" {
  type = string
}
variable "pve_cloudinit_snippet" {
  type = string
}

variable "pve_net_bridge" {
  type = string
}
variable "vm_net_gateway" {
  type = string
}
variable "vm_net_dns_servers" {
  type = list(string)
}

variable "vm_apigw_ip_address" {
  type = string
}
variable "vm_casdoor_ip_address" {
  type = string
}
variable "vm_pgsql_ip_address" {
  type = string
}
variable "vm_reverse_ip_address" {
  type = string
}
