## CC-Link and CC-Link IE Field Network


### Overview

CC-Link (Control & Communication Link) is a family of industrial network protocols originally developed by Mitsubishi Electric and subsequently opened and standardized through the **CC-Link Partner Association (CLPA)**. The family spans two generational architectures: the original **CC-Link** (a RS-485-based fieldbus, not Ethernet), and **CC-Link IE** (CC-Link Industrial Ethernet), a Gigabit-Ethernet-based real-time network family that includes **CC-Link IE Field Network** among its variants. This entry covers both the legacy fieldbus and its Ethernet-based successor, with particular focus on CC-Link IE Field Network's architecture.

### Key Points

- **CC-Link (legacy)**: RS-485-based, multi-drop fieldbus, up to 10 Mbps, widely deployed in Asia-Pacific manufacturing, particularly automotive and semiconductor industries.
- **CC-Link IE**: The Ethernet-based evolution, running at Gigabit speeds (1000 Mbps), encompassing multiple sub-variants for different network layers.
- **CC-Link IE Field Network**: The device/field-level variant, providing deterministic real-time I/O and motion control communication over Gigabit Ethernet with a token-passing-based access method.
- **CC-Link IE Field Network Basic**: A simplified variant enabling CC-Link IE Field compatibility on standard, unmodified Ethernet hardware (general-purpose NICs), trading some determinism for lower implementation cost.
- **CC-Link Safety**: The safety communication layer for the CC-Link family, providing SIL-rated safety functions analogous to FSoE/PROFIsafe.

### CC-Link Protocol Family Structure

```mermaid
flowchart TD
    A["CC-Link Family"] --> B["CC-Link (Legacy, RS-485)"]
    A --> C["CC-Link IE (Gigabit Ethernet)"]
    C --> C1["CC-Link IE Controller Network - controller-to-controller"]
    C --> C2["CC-Link IE Field Network - device/field-level real-time I-O"]
    C --> C3["CC-Link IE Field Network Basic - standard Ethernet hardware variant"]
    C --> C4["CC-Link IE TSN - Time-Sensitive Networking variant"]
    A --> D["CC-Link Safety - SIL-rated safety layer"]
```

### Legacy CC-Link Architecture

Legacy CC-Link is a **master-slave, multi-drop RS-485** network operating at up to 10 Mbps, supporting up to 64 slave stations (remote I/O, remote devices, and local stations) on a single master. Key characteristics:

- **Cyclic transmission**: The master polls each configured station within a fixed scan cycle, similar in concept to other master-slave fieldbuses (e.g., PROFIBUS DP).
- **Station types**: Remote I/O stations (simple digital/analog I/O), Remote Device stations (intelligent devices with buffer memory, e.g., drives), Local stations (peer-capable nodes), and Intelligent Device stations.
- **Cable**: Shielded twisted-pair, bus topology with terminating resistors, similar physical layer philosophy to PROFIBUS DP.
- Legacy CC-Link remains widely deployed in existing installations, particularly in automotive assembly and semiconductor fabrication equipment, though new designs increasingly favor CC-Link IE variants.

### CC-Link IE Field Network Architecture

CC-Link IE Field Network operates over standard Gigabit Ethernet physical media but uses a proprietary **token-passing** access control method layered on top, rather than relying on Ethernet's native CSMA/CD or a master-poll model like legacy CC-Link. This provides deterministic, collision-free access while supporting ring topology with built-in redundancy.

**Token-Passing Mechanism**: A logical token circulates among stations on the network; only the station currently holding the token may transmit its cyclic data. This is conceptually related to older token-ring/token-bus determinism strategies, adapted for Gigabit Ethernet framing.

```mermaid
flowchart LR
    M["Management Station (svg_diagram)"] -->|Token| N1["Node 1"]
    N1 -->|Token passed| N2["Node 2"]
    N2 -->|Token passed| N3["Node 3"]
    N3 -->|Token returns| M
```

**Ring Topology with Redundancy**: Like SERCOS III, CC-Link IE Field Network typically uses a **ring topology**, where each node has two ports; the network automatically reconfigures around a cable break, maintaining communication to unaffected nodes without stopping the cycle.

```mermaid
flowchart LR
    MG["Management Station"] -->|Port A| D1["Device 1"]
    D1 --> D2["Device 2"]
    D2 --> D3["Device 3"]
    D3 -->|Port B| MG
```

**Cyclic and Transient Communication**: CC-Link IE Field Network supports both:

- **Cyclic transmission (Link Scan)**: Periodic, deterministic exchange of I/O and motion process data between stations, comparable in role to PDO exchange in EtherCAT/CANopen-derived protocols.
- **Transient transmission**: Non-cyclic, message-based communication for parameter access, diagnostics, and configuration, analogous to SDO-style acyclic communication in other protocol families.

### CC-Link IE Field Network Basic

CC-Link IE Field Network Basic is a variant designed to run on **standard, off-the-shelf Ethernet hardware** without requiring the specialized ASICs used for full deterministic CC-Link IE Field Network operation. It trades some of the hard real-time guarantees of the full token-passing implementation for broader hardware compatibility and lower device cost, making it attractive for simpler I/O and sensor-level devices where microsecond-level determinism is not required. [Inference] The specific performance trade-offs (cycle time, jitter) of the Basic variant versus full CC-Link IE Field Network depend on the implementing vendor's stack and network conditions.

### CC-Link IE TSN

CC-Link IE TSN is a more recent evolution incorporating **IEEE 802.1 Time-Sensitive Networking (TSN)** standards, allowing CC-Link IE traffic to coexist deterministically with standard Ethernet/IP traffic (including other protocols) on shared, TSN-capable switch infrastructure. This positions CC-Link IE TSN alongside similar TSN-based convergence efforts seen across the industrial Ethernet landscape (e.g., PROFINET over TSN), aiming to reduce the need for physically separate OT and IT network infrastructure.

[Inference] As TSN-based industrial protocols are a comparatively recent and still-evolving area, specific interoperability claims and adoption maturity should be verified against current CLPA documentation and conformance testing results rather than treated as fully settled industry practice.

### Application Layer and Device Profiles

CC-Link's application layer defines device-specific data structures for common device categories (I/O modules, drives, sensors, PLCs) via **CC-Link Partner Association device profiles**, analogous in purpose to CANopen device profiles or EtherCAT ESI-based device descriptions. Motion control support in CC-Link IE Field Network includes synchronized multi-axis motion command/status data within the cyclic Link Scan, positioning it as a competitor to EtherCAT, SERCOS III, and PROFINET IRT in motion-control-capable industrial Ethernet.

### CC-Link Safety

CC-Link Safety extends the CC-Link family with SIL 3 / PLe-capable safety communication, using the same black-channel design philosophy as FSoE and PROFIsafe: safety-relevant data is tunneled through standard CC-Link cyclic communication, with integrity verified end-to-end between safety-rated endpoints via mechanisms such as sequence numbering, CRCs, and unique connection identification, independent of the underlying transport's own reliability.

### Example: Typical CC-Link IE Field Network Station Configuration

```text
Network Type: CC-Link IE Field Network
Topology: Ring
Number of Stations: 16 (1 Management Station + 15 Local/Intelligent Device Stations)
Link Scan Time: ~1 ms (typical for moderate station count and I/O size)
Occupied Points per Station: 
  - Station 1 (Drive): 32 bytes cyclic (position/velocity/status)
  - Station 2 (Remote I/O): 2 bytes cyclic (digital I/O)
Transient Transmission: Used for parameter reads/writes during commissioning
```

[Inference] Link scan time and occupied point sizing are illustrative of typical configuration patterns; actual achievable performance depends on station count, cyclic data volume per station, and the specific master (Management Station) module's processing capability, and should be verified against CLPA/vendor engineering documentation for a given project.

### Comparison with Other Real-Time Industrial Ethernet Protocols

| Aspect | CC-Link IE Field Network | EtherCAT | PROFINET IRT |
| --- | --- | --- | --- |
| Physical layer | Gigabit Ethernet | 100 Mbit Ethernet (typically) | 100 Mbit Ethernet |
| Access method | Token-passing | On-the-fly frame processing | Time-scheduled switching |
| Default topology | Ring (redundant) | Line/tree | Line/tree/ring (MRP) |
| Origin/governance | CLPA (Mitsubishi Electric heritage) | ETG (Beckhoff heritage) | PI (Siemens heritage) |
| Regional adoption strength | Strong in Asia-Pacific, automotive/semiconductor | Global, strong in machine building | Global, strong in process/discrete manufacturing |

### Conclusion

The CC-Link family spans a legacy RS-485 fieldbus and its Gigabit-Ethernet-based successor, CC-Link IE, with CC-Link IE Field Network providing deterministic, token-passing-based real-time communication over a redundant ring topology for device-level I/O and motion control. Variants such as CC-Link IE Field Network Basic and CC-Link IE TSN extend the family's applicability across different hardware cost points and convergence requirements with standard IT Ethernet infrastructure, while CC-Link Safety provides SIL-rated black-channel safety communication consistent with the broader industrial Ethernet safety protocol landscape.

**Related Topics**

- CLPA governance and CC-Link conformance certification
- Token-passing access control mechanisms in industrial networks
- CC-Link IE TSN and IEEE 802.1 Time-Sensitive Networking convergence
- CC-Link Safety black-channel architecture
- Legacy CC-Link RS-485 physical layer and station types
- Comparison of ring-based redundancy across SERCOS III, CC-Link IE, and PROFINET MRP