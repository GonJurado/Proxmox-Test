variable "pm_api_id" { type = string }
variable "pm_api_secret" { type = string }
variable "proxmox_node" { type = string }
variable "proxmox_storage" {
  type = string
  default = "local-lvm"
}
variable "proxmox_bridge" {
  type = string
  default = "vmbr0"
}
variable "ubuntu_template" {
  type = string
  default = "ubuntu-24.04"
}