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

variable "pve_image_url" {
  type = string
}
variable "pve_image_filename" {
  type = string
}
