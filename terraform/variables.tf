variable "proxmox_endpoint" {
  description = "Example: https://pve01.example.invalid:8006/"
  type        = string
}

variable "allow_insecure_tls" {
  description = "Demo-only toggle; keep false for production."
  type        = bool
  default     = false
}

variable "node_names" {
  description = "Existing Proxmox node names."
  type        = list(string)
  default     = ["PVE01", "PVE02", "PVE03", "PVE04", "PVE05"]
}

variable "datastore_id" {
  description = "Existing Proxmox datastore on every node."
  type        = string
  default     = "local-lvm"
}

variable "production_bridge" {
  description = "Preconfigured Proxmox bridge for production traffic."
  type        = string
  default     = "vmbr0"
}

variable "storage_bridge" {
  description = "Preconfigured bridge for storage traffic, if guests need it."
  type        = string
  default     = "vmbr1"
}
