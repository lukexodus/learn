## Bandwidth, Throughput, and Capacity Planning

### Distinguishing Core Terms

**Key Points**

- **Bandwidth** is the theoretical maximum data-carrying capacity of a link, typically expressed in bits per second (e.g., 100 Mbps Fast Ethernet, 1 Gbps Gigabit Ethernet).
- **Throughput** is the actual achieved data transfer rate under real conditions, which is always less than or equal to bandwidth once protocol overhead, contention, and processing delay are accounted for.
- **Goodput** (a further refinement, less commonly used in casual discussion) refers specifically to useful application-layer data delivered, excluding all headers and retransmissions.

$$\text{Throughput} = \text{Bandwidth} - (\text{Overhead} + \text{Contention Loss} + \text{Retransmission Loss})$$

For industrial capacity planning, the distinction matters because a network specified at "100 Mbps" does not deliver 100 Mbps of usable cyclic I/O data — actual usable capacity is substantially lower once frame headers, inter-frame gaps, and protocol-specific overhead are subtracted.

### Why Industrial Capacity Planning Differs from IT Capacity Planning

IT capacity planning typically focuses on aggregate throughput for bursty, large-payload traffic (file transfers, video streaming, web browsing), where average utilization over time is the primary metric. Industrial capacity planning instead centers on:

- **Per-cycle capacity**: whether all required cyclic I/O data fits within the target cycle time, not just whether average bandwidth utilization is acceptable.
- **Worst-case, not average-case**: a network that averages 20% utilization but spikes to 100% during a specific event (e.g., simultaneous diagnostic queries after a fault) can still miss real-time deadlines during that spike.
- **Small, frequent payloads**: as established in protocol overhead discussions, industrial cyclic data often consists of small payloads sent very frequently, meaning per-frame overhead — not raw bit-rate limits — is frequently the binding constraint.

### Calculating Required Bandwidth for Cyclic I/O

A standard capacity planning approach sums the bandwidth demand of all cyclic data producers on a network segment:

$$\text{Required Bandwidth} = \sum_{i=1}^{n} \frac{(\text{Payload}_i + \text{Overhead}_i) \times 8 \text{ bits/byte}}{\text{Cycle Time}_i}$$

**Worked example**: A machine cell has 3 data flows:

- Flow 1: 50 discrete I/O points, 2 bytes payload + 20 bytes overhead per point, cycle time 10 ms
- Flow 2: A vision system frame, 500 KB payload + 100 bytes overhead, cycle time 200 ms
- Flow 3: A drive control loop, 8 bytes payload + 24 bytes overhead, cycle time 1 ms

$$\text{Flow 1} = \frac{50 \times (2+20) \times 8}{0.01\text{s}} = 880{,}000 \text{ bps} \approx 0.88\ \text{Mbps}$$



$$\text{Flow 2} = \frac{(500{,}000 + 100) \times 8}{0.2\text{s}} \approx 20\ \text{Mbps}$$



$$\text{Flow 3} = \frac{(8+24) \times 8}{0.001\text{s}} = 256{,}000 \text{ bps} \approx 0.26\ \text{Mbps}$$



$$\text{Total required} \approx 21.1\ \text{Mbps}$$

This total fits comfortably within a 100 Mbps link with substantial margin, but the calculation demonstrates why the vision system's large, less-frequent payload dominates aggregate bandwidth demand, while the drive control loop's tiny, extremely frequent payload dominates concerns about switch processing overhead and jitter rather than raw bandwidth. [Inference: this worked example is illustrative; real capacity planning requires actual payload sizes and overhead figures specific to the protocol and devices in use.]

### Utilization Guidelines and Headroom

**Key Points**

- Network design commonly targets utilization well below theoretical maximum bandwidth — a widely cited rule of thumb in general networking practice suggests keeping sustained utilization under roughly 30-50% of link capacity to preserve headroom for traffic bursts and future expansion, though specific targets vary by criticality and industry practice. [Inference: exact target percentages are general networking guidance rather than a universally mandated industrial standard; more safety-critical applications may specify tighter margins.]
- Reserving headroom is particularly important in industrial networks because unplanned traffic spikes (e.g., simultaneous fault diagnostics from many devices after a trip event) can occur precisely when the network's performance matters most.

### Capacity Planning Workflow

```mermaid
flowchart TD
    A[Inventory all data flows] --> B[Determine payload size + protocol overhead per flow]
    B --> C[Determine required cycle time per flow]
    C --> D[Calculate required bandwidth per flow]
    D --> E[Sum across all flows sharing a network segment]
    E --> F{Sum within target utilization threshold?}
    F -->|Yes| G[Proceed with proposed topology/link speed]
    F -->|No| H[Consider: higher link speed, VLAN segmentation, or reduced flow count per segment]
    H --> E
```

### Illustration: Bandwidth Budget Allocation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold">100 Mbps Link - Example Bandwidth Budget (svg_diagram)</text>
<rect x="60" y="60" width="520" height="50" fill="#e6e6e6" stroke="#999" />
<text x="320" y="90" text-anchor="middle" font-size="11">Total Link Capacity: 100 Mbps</text>
<rect x="60" y="130" width="110" height="40" fill="#8bbcff" stroke="#2b5797" />
<text x="115" y="153" text-anchor="middle" font-size="9">Flow 1: I/O</text>
<text x="115" y="165" text-anchor="middle" font-size="8">0.88 Mbps</text>
<rect x="170" y="130" width="260" height="40" fill="#a2c9ff" stroke="#2b5797" />
<text x="300" y="153" text-anchor="middle" font-size="9">Flow 2: Vision System</text>
<text x="300" y="165" text-anchor="middle" font-size="8">20 Mbps</text>
<rect x="430" y="130" width="30" height="40" fill="#b9d6ff" stroke="#2b5797" />
<text x="445" y="185" text-anchor="middle" font-size="8">Flow 3</text>
<rect x="460" y="130" width="120" height="40" fill="#ffe9b0" stroke="#b8860b" />
<text x="520" y="153" text-anchor="middle" font-size="10">Reserved Headroom</text>
<text x="520" y="165" text-anchor="middle" font-size="8">~79 Mbps unused</text>

<text x="320" y="220" text-anchor="middle" font-size="10">Utilization: ~21% of link capacity (well within typical headroom targets)</text>

</svg>

### Full-Duplex vs. Half-Duplex Considerations

Modern switched Ethernet operates full-duplex, meaning transmit and receive occur on separate channels simultaneously, effectively doubling available capacity compared to legacy half-duplex operation (where a device could not transmit and receive at the same time, and collisions were possible). Full-duplex operation, combined with switched (rather than shared/hub-based) connections, eliminates CSMA/CD collision handling in typical modern industrial Ethernet installations, which is a foundational assumption behind many real-time Industrial Ethernet protocols' timing guarantees.

### Impact of Network Growth on Existing Capacity

Capacity planning must also account for **incremental growth**: adding devices, cells, or data flows to an existing network without re-evaluating aggregate bandwidth can silently erode previously adequate headroom. A network initially designed with generous margin can, after several rounds of "just adding one more device," approach saturation without any single addition appearing individually significant — making periodic capacity re-assessment (rather than only assessing capacity at initial design time) a recommended practice. [Inference: this gradual-erosion pattern is a commonly cited practical risk in network capacity management rather than a universal occurrence.]

### Diagnostic and Non-Cyclic Traffic Bursts

Capacity plans must budget not only for steady-state cyclic traffic but also for burst conditions:

- **Startup/commissioning traffic**: initial device discovery, configuration download, and parameterization can generate significant short-term traffic spikes uncharacteristic of steady-state operation.
- **Fault/alarm storms**: a cascading fault condition can trigger many devices to simultaneously report diagnostic or alarm data, producing a traffic burst precisely when network reliability matters most.
- **Firmware updates and engineering access**: large file transfers for firmware updates or program downloads, if performed on a live production network rather than during a maintenance window, can transiently consume substantial bandwidth.

### Common Pitfalls

- Sizing a network based solely on average bandwidth utilization without accounting for worst-case burst scenarios (fault storms, simultaneous diagnostics).
- Treating "100 Mbps link" as meaning 100 Mbps of usable application data, without discounting for protocol overhead, particularly significant for high-frequency small-payload cyclic traffic.
- Failing to re-evaluate capacity after incremental network growth, allowing headroom to erode gradually across multiple small expansions.

**Related Topics**

- The TCP/IP Protocol Suite Fundamentals
- Real-Time Communication Classes and Performance Categories
- Quality of Service (QoS) and Traffic Prioritization
- Switching, Bridging, and Routing Concepts
- Determinism, Latency, and Jitter in Control Networks