resource "proxmox_virtual_environment_vm" "experiments" {
  name      = "experiments"
  node_name = var.node_name
  tags      = ["guest-experiments", "terraform"]
  started   = true
  on_boot   = true

  lifecycle {
    ignore_changes = [started]
  }

  clone {
    vm_id        = 9001
    datastore_id = var.vm_datastore_id
  }
  cpu {
    cores = 1
    type  = "x86-64-v2-AES"
  }
  memory {
    dedicated = 1024
  }
  operating_system {
    type = "l26"
  }
  agent {
    enabled = true
  }
  disk {
    interface    = "scsi0"
    datastore_id = var.vm_datastore_id
    size         = 20
    discard      = "on"
  }
  serial_device {
    device = "socket"
  }
  vga {
    type = "serial0"
  }
  network_device {
    bridge = var.bridge
    model  = "virtio"
  }
  initialization {
    datastore_id = var.vm_datastore_id
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
    user_account {
      keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGAutvL31gJYs1Z1+6AT6knGjGtPjOgDxXC50yoYTeQt"]
    }
  }
}
