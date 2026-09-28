## POWERLINK Architecture and Slot Communication Network Management

### Overview

Ethernet POWERLINK is a real-time industrial Ethernet protocol originally developed by B&R Industrial Automation and later transferred to the Ethernet POWERLINK Standardization Group (EPSG) as an open, vendor-independent standard. It achieves deterministic, hard real-time communication over standard Ethernet hardware by using a mechanism called the **Slot Communication Network Management (SCNM)**, which time-slices network access so that only one node transmits at a time within a given cycle, eliminating the non-deterministic collision behavior of standard Ethernet (CSMA/CD).

POWERLINK is a **mixed master-slave, time-slot-based** protocol. It is standardized under EN 50325-5 and is notable for being able to run on unmodified, off-the-shelf Ethernet controllers and switches (in contrast to protocols like EtherCAT, which typically require specialized slave controller ASICs/FPGAs for full on-the-fly processing).

### Key Points

- **Managing Node (MN)**: A single active network master per POWERLINK segment, responsible for orchestrating the cycle and issuing polling requests.
- **Controlled Nodes (CN)**: Slave devices that respond only when explicitly polled by the MN, preventing simultaneous transmission collisions.
- **SCNM**: The core mechanism dividing each communication cycle into distinct, collision-free time slots.
- **Standard Ethernet compatible**: Uses standard Ethernet frames (no special hardware required at the physical layer), often layered with standard TCP/IP-based asynchronous traffic in the same cycle.
- **CANopen heritage**: POWERLINK's application layer reuses the CANopen object dictionary and device profile model, making it attractive to systems migrating from CANopen-based architectures.

### Slot Communication Network Management (SCNM)

SCNM is the defining mechanism of POWERLINK. It divides every communication cycle into three sequential phases, ensuring exactly one device transmits during any given real-time slot:

**1. Start Period**

The MN transmits a **Start of Cyclic** (SoC) frame, broadcast to all nodes, establishing a common time reference for synchronization (analogous in purpose, though not mechanism, to EtherCAT's Distributed Clocks).

**2. Isochronous Period**

The MN sequentially polls each Controlled Node using a **Poll Request (PReq)** frame, addressed to a specific CN. That CN, and only that CN, responds immediately with a **Poll Response (PRes)** frame containing its real-time process data. Because the MN addresses one CN at a time and waits for/observes its response before polling the next, no two devices transmit simultaneously — this is the essence of the "slot" mechanism. The MN's own process data is also broadcast via a PRes-like mechanism during this period.

**3. Asynchronous Period**

After all CNs have been polled, the remaining cycle time is allocated to non-time-critical, standard Ethernet/IP-based traffic (TCP/IP, UDP/IP) — e.g., configuration tools, diagnostics, or even standard IT protocols coexisting on the same wire. The MN issues a **Start of Asynchronous** (SoA) frame granting a single node (the MN or a requesting CN) permission to send one asynchronous frame, still preserving collision-free access.

```mermaid
flowchart TD
    A["SoC: Start of Cyclic (MN broadcast, time sync)"] --> B["Isochronous Period"]
    B --> B1["PReq -> CN1 / PRes <- CN1"]
    B1 --> B2["PReq -> CN2 / PRes <- CN2"]
    B2 --> B3["PReq -> CN-n / PRes <- CN-n"]
    B3 --> C["SoA: Start of Asynchronous (grants single node send permission)"]
    C --> D["Asynchronous Period: standard IP traffic (TCP/UDP)"]
    D --> A
```

### Cycle Timing Diagram

```mermaid
sequenceDiagram
    participant MN as Managing Node (svg_diagram)
    participant CN1 as Controlled Node 1
    participant CN2 as Controlled Node 2
    MN->>CN1: SoC (broadcast)
    MN->>CN2: SoC (broadcast)
    MN->>CN1: PReq
    CN1-->>MN: PRes
    MN->>CN2: PReq
    CN2-->>MN: PRes
    MN->>CN1: SoA (async slot granted)
    CN1-->>MN: Asynchronous data (TCP/IP)
    Note over MN,CN2: Cycle repeats at fixed period
```

### Network Topology and Physical Layer

POWERLINK typically uses a **hub-based** topology (rather than switch-based daisy-chaining like EtherCAT) to preserve the deterministic timing guarantees of SCNM, since standard switches introduce store-and-forward latency and potential queuing variability. Common topologies include:

- **Cascaded hubs**: Simple star/tree structures using standard or POWERLINK-aware hubs.
- **Daisy-chain via managing/controlled node bridging**: Some CN implementations include an integrated switch to allow daisy-chaining without requiring separate hub hardware, provided switch behavior is engineered for the cycle timing budget.
- 100BASE-TX (Fast Ethernet, 100 Mbit/s) is the typical physical layer; POWERLINK can also operate over standard Ethernet cabling without special conductors.

[Inference] Achievable minimum cycle times (commonly cited in the low hundreds of microseconds to low milliseconds depending on node count and payload size) are implementation- and topology-dependent, since actual performance is influenced by the number of Controlled Nodes, hub/switch latency, and frame payload sizes.

### Application Layer and CANopen Integration

POWERLINK's application layer is built directly on the **CANopen** communication profile (CiA 301) and device profile family (e.g., CiA 401 for I/O modules, CiA 402 for drives). This means:

- Process data is organized using the CANopen **Object Dictionary** model (indexed/sub-indexed objects).
- **PDO (Process Data Object)** and **SDO (Service Data Object)** concepts carry over directly from CANopen, with PDOs mapped to the cyclic PReq/PRes exchange and SDOs typically carried in the asynchronous period for configuration/parameter access.
- Existing CANopen device profiles and application knowledge are largely reusable, easing migration from CAN-based systems to POWERLINK.

### Synchronization and Determinism

Because the MN explicitly sequences every transmission, jitter is bounded by design rather than probabilistically avoided (as in priority-tagged Ethernet schemes). The SoC frame provides a common time base that CNs use to synchronize local clocks/outputs, supporting applications sensitive to timing skew such as coordinated multi-axis motion control.

[Inference] Comparative real-time performance versus EtherCAT (which uses on-the-fly frame processing at the hardware level rather than explicit poll/response cycling) generally favors EtherCAT for very short cycle times and node-count scalability, while POWERLINK's advantage is its ability to function on standard, non-proprietary Ethernet silicon; exact figures depend heavily on vendor stack implementation and are not stated here as fixed benchmarks.

### Safety and Extensions

- **openSAFETY**: The safety protocol used alongside POWERLINK (and other bus-agnostic deployments), providing SIL 3-capable safety communication as a black-channel protocol analogous in principle to FSoE on EtherCAT.
- **Cross-traffic**: POWERLINK supports direct CN-to-CN cross communication within the isochronous period in some profiles, reducing latency for peer device interactions without round-tripping through the MN.

### Example: Simplified SCNM Cycle Configuration

```text
Cycle Time: 1000 µs (1 ms)
  Isochronous Period: 700 µs
    - SoC broadcast: ~10 µs
    - PReq/PRes per CN: ~20 µs x 30 CNs = 600 µs
    - Guard time / margin: ~90 µs
  Asynchronous Period: 300 µs
    - SoA + single async frame transmission window
```

[Inference] These figures are illustrative of a typical configuration pattern, not universal constants; actual slot durations depend on frame payload size, PHY speed, and node response latency, and must be validated per network configuration tooling from the specific POWERLINK stack vendor.

### Comparison with Other Real-Time Ethernet Protocols

| Aspect | POWERLINK | EtherCAT | PROFINET IRT |
| --- | --- | --- | --- |
| Core mechanism | Time-sliced poll/response (SCNM) | On-the-fly frame processing | Time-scheduled switching |
| Hardware requirement | Standard NICs (hub-based topology) | Specialized ESC required at slaves | Specialized ASIC for IRT-capable switches |
| Application layer | CANopen-based | CoE, SoE, other profiles | PROFIBUS-derived (PROFIsafe compatible) |
| Async/IT traffic coexistence | Native asynchronous period | Mailbox / separate services | Coexists via TCP/IP channel |

### Conclusion

POWERLINK achieves deterministic real-time performance on standard Ethernet hardware through Slot Communication Network Management, a time-slot-based polling scheme that eliminates collisions by ensuring the Managing Node explicitly sequences every Controlled Node's transmission within each cycle. Its reuse of the CANopen application layer and object dictionary model makes it particularly suited to systems migrating from CAN-based architectures, while its hub-centric topology and cycle structure trade some of the raw performance scalability of ASIC-based protocols like EtherCAT for broader hardware compatibility.

**Related Topics**

- CANopen object dictionary, PDOs, and SDOs
- openSAFETY protocol and black-channel safety architecture
- EPSG governance and POWERLINK conformance certification
- Comparison of hub-based vs. switch-based real-time Ethernet topologies
- CiA 402 drive profile implementation over POWERLINK
- Cross-traffic communication between Controlled Nodes