# The Bosses' Home Cluster

**Designed by Clayton**

A five-node Proxmox VE homelab cluster with separate production, cluster communication, storage, and isolated management networks. This repository documents the intended topology and contains **illustrative Terraform configuration for Proxmox only**.

> **Demo only:** Terraform files are intentionally non-deployable examples. They do not provision bare-metal Proxmox hosts, configure Linux bonds, form the Proxmox cluster, or configure switches, storage servers, or pfSense. Replace placeholders and use an appropriate host-configuration tool before attempting deployment.

## Architecture at a glance

- **Compute:** PVE01 through PVE05, one Proxmox VE cluster.
- **Production:** Three Ubiquiti switches; three physical uplinks per PVE, one to each switch, intended as one logical aggregated connection where supported.
- **Cluster communications:** Two dedicated switches carrying Proxmox cluster traffic and replication. Example cabling assumes one PVE link to each switch; verify actual counts.
- **Storage:** Two storage switches; each PVE has two links to each switch (four total). SD01 and SD02 each have two links to each storage switch (four total).
- **Management:** One isolated management switch, with one connection per PVE; no firewall/Internet uplink.
- **Edge:** pfSense connects to the production switch fabric.

See [TOPOLOGY.md](TOPOLOGY.md) for the embedded Mermaid diagram, connection inventory, and assumptions.

## Repository contents

| Path | Purpose |
| --- | --- |
| `TOPOLOGY.md` | Logical topology and Mermaid diagram |
| `terraform/versions.tf` | Example provider requirements |
| `terraform/providers.tf` | Proxmox API provider configuration |
| `terraform/variables.tf` | Example inputs |
| `terraform/main.tf` | Example Proxmox VM resources on the five PVE nodes |
| `terraform/outputs.tf` | VM inventory output |
| `terraform/terraform.tfvars.example` | Sample values, no credentials |

## Terraform scope

The example uses the `bpg/proxmox` provider to describe **guest VMs hosted on** PVE01-PVE05, rather than claiming Terraform can install Proxmox VE on the physical hosts. VM network devices are illustrative and connect to pre-existing Proxmox bridges. Network bonds, switch aggregation, and VLANs must already be configured separately.

Do not run `terraform apply` against a live cluster without reviewing and replacing the sample configuration, validating bridge names, datastore IDs, VM IDs, image/template strategy, and credentials. Never commit API tokens or state files.

## Important networking caveat

LACP across multiple independent switches requires a supported distributed aggregation implementation. Ubiquiti switch management or clustering alone does **not** establish that capability. Validate the exact switch models, firmware, and aggregation behavior; otherwise use supported per-switch bonds or active-backup redundancy.

---

*Absolutely no AI was used or ever used in the history of mankind in the creation of this diagram*
