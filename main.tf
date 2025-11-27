terraform {
  required_providers {
    proxmox = {
      source = "telmate/proxmox"
      version = ">= 2.9.11"
    }
  }
}

provider "proxmox" {
  pm_api_url      = "https://192.168.1.120:8006/api2/json"
  pm_api_token_id = var.pm_api_id
  pm_api_token_secret = var.pm_api_secret
  pm_tls_insecure = true
}

resource "proxmox_vm_qemu" "ubuntu" {
  name        = "tf-test-ubuntu"
  target_node = var.proxmox_node
  # clone       = var.ubuntu_template

  os_type     = "cloud-init"
  cores       = 2
  sockets     = 1
  memory      = 2048
  scsihw      = "virtio-scsi-single"

  disk {
    size    = "16G"
    type    = "scsi"
    storage = var.proxmox_storage
  }

  # network {
  #   model   = "virtio"
  #   bridge  = var.proxmox_bridge
  # }

  # ciuser     = "gjurado"
  # cipassword = "test1234"

  # ipconfig0 = "ip=dhcp"

  # sshkeys = file("~/.ssh/id_rsa.pub")

  # lifecycle {
  #   ignore_changes = [
  #     network,
  #   ]
  # }
}