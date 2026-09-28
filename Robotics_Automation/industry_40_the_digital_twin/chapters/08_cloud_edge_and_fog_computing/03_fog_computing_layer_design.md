## Fog Computing Layer Design

### Overview

Fog computing layer design concerns the architecture of an intermediate compute tier positioned between device/edge-level processing and centralized cloud infrastructure — typically deployed as site-wide or area-wide server resources within a plant, aggregating and processing data from multiple edge nodes before selective forwarding to the cloud. Where edge computing focuses on device-proximate processing, fog computing addresses site-scale coordination, multi-source data fusion, and localized workloads too resource-intensive for individual edge gateways but too latency-sensitive or bandwidth-costly to send to a remote cloud region.

### Positioning in the Compute Hierarchy

**Key Points**

- Fog nodes typically map to **Level 2/3 of the Purdue Model** — area supervisory control and site operations — sitting above device-level edge gateways (Level 1/2) and below the Industrial DMZ boundary to enterprise/cloud systems (Level 3.5+).
- A fog layer aggregates telemetry and processing results from potentially dozens or hundreds of edge nodes across a facility, providing a consolidated, site-wide view before data crosses the OT/IT boundary.
- This differs from a "thin edge, fat cloud" architecture by inserting substantial compute capacity *within* the site boundary, reducing both round-trip latency to distant cloud regions and the volume of data that must traverse the Industrial DMZ.

```mermaid
graph TD
    Cloud[Cloud - Enterprise Analytics, Cross-Site ML]
    IDMZ[Industrial DMZ]
    Fog[Fog Layer - Site Server/Cluster]
    E1[Edge Gateway - Line 1]
    E2[Edge Gateway - Line 2]
    E3[Edge Gateway - Line 3]
    D1[Devices/PLCs]
    D2[Devices/PLCs]
    D3[Devices/PLCs]

    Cloud <--> IDMZ
    IDMZ <--> Fog
    Fog <--> E1
    Fog <--> E2
    Fog <--> E3
    E1 <--> D1
    E2 <--> D2
    E3 <--> D3
```

### Core Design Responsibilities of a Fog Layer

| Function | Description |
| --- | --- |
| **Multi-source data fusion** | Correlating telemetry across multiple production lines/edge nodes to derive site-wide insights (e.g., line-to-line bottleneck analysis) unavailable from any single edge node's local view |
| **Site-wide historian/buffering** | Aggregating edge-node data into a local time-series store, serving as the authoritative Level 3 historian referenced in Purdue Model segmentation |
| **Local MES/SCADA hosting** | Running Manufacturing Execution System or supervisory control software that requires visibility across the whole site rather than a single line |
| **Batch/near-real-time analytics** | Running statistical or ML workloads too compute-intensive for individual edge gateways but still latency-sensitive enough to avoid full cloud round-trip |
| **Selective cloud forwarding** | Deciding what aggregated/summarized data is worth the bandwidth and cost of sending to the cloud, versus what stays local |
| **Local Digital Twin state management** | Maintaining a site-wide, near-real-time Digital Twin representation synthesized from multiple edge-fed asset twins |

### Hardware and Deployment Patterns

**Key Points**

- **On-premises server/cluster**: Rack-mounted industrial-grade servers in a plant server room, often virtualized or containerized (Kubernetes/K3s) to host multiple fog-layer services on shared hardware.
- **Ruggedized industrial PCs (IPCs)**: For distributed fog nodes closer to production areas rather than a centralized server room, particularly in harsh environments (temperature, vibration, dust) unsuitable for standard data-center hardware.
- **Hyperconverged infrastructure (HCI)**: Combines compute, storage, and virtualization in a single appliance, simplifying fog-layer deployment and management for sites without dedicated IT/data-center staff — relevant for smaller facilities or municipal/LGU deployments with limited on-site IT resources.
- Redundancy considerations (dual power supplies, RAID storage, clustering/failover) are more warranted at the fog layer than at individual edge gateways, since a fog node's failure affects the aggregated view/control across multiple lines rather than a single device.

### Network Design Considerations for the Fog Layer

- **Bandwidth aggregation**: The fog layer's uplink to multiple edge nodes must be sized for cumulative traffic from all connected lines/areas, not just a single line's peak load — a common under-provisioning error when fog architecture is retrofitted onto networks originally designed for point-to-point edge-to-cloud connectivity.
- **VLAN/zone alignment**: Fog-layer network segments should align with the zones and conduits established in the site's IEC 62443 segmentation model, since the fog layer often sits at or near a zone boundary (e.g., separating per-line control zones from a site-wide supervisory zone).
- **Time synchronization**: Fog nodes correlating data across multiple edge sources require accurate, consistent timestamping — typically via PTP (IEEE 1588) or NTP synchronized against a common site-wide time reference, without which multi-source data fusion produces misleading temporal correlations.

### Fog vs. Edge vs. Cloud: Processing Placement Decision Factors

| Factor | Edge | Fog | Cloud |
| --- | --- | --- | --- |
| Scope of data visibility | Single device/line | Site-wide | Enterprise/cross-site |
| Typical latency tolerance | Sub-millisecond to ms | Tens of ms to seconds | Seconds and above |
| Compute capacity | Limited (embedded/gateway-class) | Moderate-high (server-class) | Elastic/very high |
| Data retention scope | Short-term local buffer | Site historical (weeks-months typical) | Long-term enterprise archive |
| Typical workload examples | Protocol translation, threshold alerts, local ML inference | Site historian, local MES, cross-line analytics, site-wide Digital Twin aggregation | Cross-site benchmarking, enterprise BI, large-scale ML training |

[Inference] The specific latency, retention, and compute figures above are illustrative of typical industrial deployments rather than fixed specifications; actual sizing depends on facility scale, workload requirements, and vendor platform choices.

### Resilience and Autonomy Design

**Key Points**

- A well-designed fog layer allows the site to continue functioning with full local visibility and control even during a complete loss of cloud/WAN connectivity, since the fog node — not the cloud — hosts the authoritative site-wide historian, MES, and Digital Twin state during normal operation.
- This "autonomous site" design principle is a key differentiator of fog architecture from a cloud-centric model: rather than the fog layer being a transparent pass-through to the cloud, it is designed to be independently operational, with cloud connectivity treated as an enhancement (cross-site analytics, remote monitoring) rather than a dependency for core site operations.
- Data synchronization strategy after a connectivity outage must handle potentially large backlogs of buffered fog-layer data — requiring prioritized/tiered resynchronization (e.g., critical alarms and exceptions first, bulk historian backfill secondary) rather than a naive first-in-first-out replay that could saturate the restored link.

### Example Fog Layer Reference Architecture

```mermaid
graph TD
    subgraph Fog Layer - Site Server Cluster
    Hist[Local Historian / Time-Series DB]
    MES[MES / Supervisory Software]
    Twin[Site Digital Twin Aggregator]
    Analytics[Local Analytics/ML Engine]
    Broker[Message Broker - MQTT/AMQP]
    end

    E1[Edge Gateway - Line 1] --> Broker
    E2[Edge Gateway - Line 2] --> Broker
    E3[Edge Gateway - Line 3] --> Broker
    Broker --> Hist
    Broker --> Twin
    Hist --> Analytics
    Analytics --> Twin
    MES --> Twin
    Twin -->|Selective, aggregated| IDMZ[Industrial DMZ]
```

### Relevance to Digital Twin and Industry 4.0 Architecture

- The fog layer is frequently the natural home for a **site-level Digital Twin aggregator**, synthesizing individual asset/line twins (maintained at the edge) into a coherent site-wide model — for example, combining twins of multiple conveyor lines into a twin representing the entire production floor's throughput and bottleneck state.
- This layered twin architecture (device/asset twin at edge, site twin at fog, enterprise twin at cloud) mirrors the general edge-fog-cloud compute hierarchy, allowing each tier's twin representation to operate at the latency and scope appropriate to its consumers — a plant operator viewing the fog-layer site twin needs near-real-time site state, while a corporate analytics dashboard consuming the cloud-layer twin can tolerate longer refresh intervals across many sites.
- For organizations without existing large-scale IT infrastructure (e.g., smaller municipal or LGU deployments), fog-layer design often represents the practical entry point for Industry 4.0 adoption — a single well-specified on-premises server handling site-wide historian, basic analytics, and Digital Twin aggregation, without requiring the organizational maturity a full multi-region cloud deployment presumes.

### Related Topics

- Purdue Model Level 2/3 architecture and fog layer alignment
- Local historian and time-series database selection for site-wide data aggregation
- Message broker patterns (MQTT/AMQP) for edge-to-fog data flow
- Digital Twin layered architecture: device, site, and enterprise twin tiers
- Disaster recovery and resynchronization strategies for intermittently-connected sites
- Hyperconverged infrastructure (HCI) sizing for industrial on-premises deployments