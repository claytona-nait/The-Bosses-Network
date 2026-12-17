# The Bosses' Home Cluster

**Designed by Clayton**

## Logical network topology

The environment contains five Proxmox VE nodes (PVE01-PVE05) and two storage nodes (SD01-SD02). The PVE nodes participate in a Proxmox cluster, communicating over a dedicated two-switch fabric rather than direct node-to-node cables. SD01 and SD02 form a storage cluster and communicate through the storage fabric.

Four networks have separate purposes:

1. **Production:** Three Ubiquiti switches connected to pfSense. Each PVE has three physical production connections, one per switch, presented as a single logical production relationship in the diagram.
2. **Proxmox cluster:** Two dedicated cluster switches provide node communication and replication. Physical cable counts are not confirmed; the example physical inventory assumes one connection per PVE per switch.
3. **Storage:** Two switches connect all five PVE nodes to SD01 and SD02. Each PVE has two physical links to each storage switch; each SD node also has two physical links to each storage switch. Redundant physical links are represented as logical connections here.
4. **Management:** One isolated management switch with a physical link to each PVE. It is not connected to pfSense or the Internet.

The diagram intentionally shows **one logical connection per cluster-to-network relationship**. Its connections to subgraph boundaries are logical abstractions, not individual physical cables. The cluster and storage switch pairs are depicted as interconnected, but the number and topology of switch-to-switch links have not been specified.

```mermaid
---
config:
  flowchart:
    curve: stepBefore
    nodeSpacing: 70
    rankSpacing: 100
---
flowchart TB
    INTERNET(("Internet"))
    FW["pfSense Firewall"]

    subgraph PROD["Production Network - Ubiquiti"]
        direction LR
        SW01["SW01"] --- SW02["SW02"] --- SW03["SW03"]
    end

    subgraph PVE["Proxmox VE Cluster"]
        direction LR
        PVE01["PVE01"] ~~~ PVE02["PVE02"] ~~~ PVE03["PVE03"] ~~~ PVE04["PVE04"] ~~~ PVE05["PVE05"]
    end

    subgraph CLUSTER_NET["Dedicated Proxmox Cluster Network"]
        direction LR
        CSW01["Cluster SW01"] --- CSW02["Cluster SW02"]
    end

    subgraph STORAGE_NET["Storage Network"]
        direction LR
        SSW01["Storage SW01"] --- SSW02["Storage SW02"]
    end

    subgraph STORAGE["Storage Cluster"]
        direction LR
        SD01[("SD01")] ~~~ SD02[("SD02")]
    end

    MGMT["Isolated Management Switch"]

    INTERNET --- FW
    FW === SW02
    SW02 ===|"Production - logical"| PVE
    PVE ===|"Cluster traffic / replication"| CSW01
    PVE ===|"Storage - logical"| SSW01
    SSW01 ===|"Storage - logical"| STORAGE
    MGMT -.->|"Management - logical"| PVE

    classDef firewall fill:#f8cecc,stroke:#b85450,color:#000
    classDef switch fill:#dae8fc,stroke:#6c8ebf,color:#000
    classDef server fill:#d5e8d4,stroke:#82b366,color:#000
    classDef storage fill:#e1d5e7,stroke:#9673a6,color:#000
    classDef management fill:#fff2cc,stroke:#d6b656,color:#000
    class FW firewall
    class SW01,SW02,SW03,CSW01,CSW02,SSW01,SSW02 switch
    class PVE01,PVE02,PVE03,PVE04,PVE05 server
    class SD01,SD02 storage
    class MGMT management
```

## Physical connection inventory

| Network | Endpoint connections | Total cables |
| --- | --- | ---: |
| Production | 5 PVE x 1 link to each of 3 switches | 15 |
| Proxmox cluster | 5 PVE x 1 link to each of 2 switches (**assumed**) | 10 |
| PVE storage | 5 PVE x 2 links to each of 2 switches | 20 |
| SD storage | 2 SD x 2 links to each of 2 switches | 8 |
| Management | 5 PVE x 1 link to management switch | 5 |
| **Total server-side connections** | Excludes firewall and switch interconnects | **58** |

## Implementation notes

- **LACP caveat:** Multi-switch LACP is not implied by Ubiquiti switch clustering. Verify supported distributed LAG capabilities on the specific models before configuring a single bond across switches.
- **Proxmox cluster links:** Corosync and replication are logical services on the dedicated network; the physical diagram should terminate at individual switches and server NICs, not at cluster boxes.
- **Storage redundancy:** The design states that multiple physical links operate as logical connections; the exact bond mode and switch support must be validated.
- **Unspecified:** VLAN IDs, IP addresses, NIC names, switch ports, actual firewall uplink count, switch interconnect counts, and storage protocol are intentionally omitted rather than invented.

---

*Absolutely no AI was used or ever used in the history of mankind in the creation of this diagram*
