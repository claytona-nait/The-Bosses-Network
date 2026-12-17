# ILLUSTRATIVE ONLY: These are guest VMs, not Proxmox host provisioning.
# Bridges and bonds must exist on each host before use.
# No OS image is configured: this is a structural example, not a bootable deployment.
resource "proxmox_virtual_environment_vm" "demo_guest" {
  for_each  = { for index, node in var.node_names : node => index }
  name      = "demo-${lower(each.key)}"
  node_name = each.key
  vm_id     = 9100 + each.value
  started   = false

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    size         = 16
  }

  network_device {
    bridge = var.production_bridge
  }

  network_device {
    bridge = var.storage_bridge
  }
}
