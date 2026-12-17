# Demo only. Provide the API token using the provider's supported environment variables.
provider "proxmox" {
  endpoint = var.proxmox_endpoint
  insecure = var.allow_insecure_tls
}
