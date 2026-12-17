output "demo_vm_placement" {
  description = "Example guest VM placement across the existing Proxmox cluster."
  value = {
    for node, vm in proxmox_virtual_environment_vm.demo_guest :
    node => { name = vm.name, vm_id = vm.vm_id }
  }
}
