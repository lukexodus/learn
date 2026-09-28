## Real-Time Ethernet Classification Schemes


### Overview

Real-Time Ethernet (RTE) classification schemes are frameworks for categorizing industrial Ethernet protocols by *how* they achieve deterministic, time-bounded communication on top of standard IEEE 802.3 Ethernet. Because dozens of competing industrial Ethernet protocols emerged from different vendor consortia (PROFINET, EtherNet/IP, EtherCAT, Sercos III, Powerlink, CC-Link IE, etc.), classification schemes give integrators and engineers a way to compare their real-time mechanisms, hardware requirements, and determinism guarantees independent of vendor branding.

### Key Points

- **Core problem being classified**: Standard Ethernet (full-duplex switched, per prior topic) is not inherently deterministic at the microsecond/nanosecond level required for motion control and closed-loop applications, because of variable switch queuing delay, jitter from non-real-time traffic, and TCP/IP stack latency. RTE classification schemes describe the different engineering approaches used to close this gap.
- **Two dominant classification lineages**:
  - The **IAONA (Industrial Automation Open Network Alliance) three-class model**, an early informal industry framework.
  - The **IEC 61784-2 classification**, the formal international standard classification, which is the more rigorous and widely cited reference today.
- **Classification axis**: Most schemes classify along the same fundamental axis — whether real-time behavior is achieved purely in software (on top of unmodified Ethernet), via time-slicing/scheduling on standard hardware, or via modified/specialized hardware (custom ASICs, dedicated switches, or non-standard frame handling).

### IAONA Three-Class Model

| Class | Mechanism | Determinism Level | Example Protocols |
| --- | --- | --- | --- |
| **Class A** | Software-based real-time on top of standard TCP/IP and unmodified Ethernet hardware; uses standard switches | Soft real-time (10s of ms) | Modbus TCP, EtherNet/IP (CIP over TCP/UDP) |
| **Class B** | Software-based, but bypasses/optimizes parts of the standard stack (e.g., direct Layer 2 frame access) alongside standard TCP/IP traffic; often uses standard switches with prioritization | Improved soft real-time (ms range) | PROFINET RT (Real-Time) |
| **Class C** | Hardware-based; requires modified NICs, ASICs, or FPGAs, and often specialized switches or summation-frame processing (frames processed on-the-fly as they pass through each node) | Hard real-time (sub-ms to µs, deterministic) | PROFINET IRT, EtherCAT, Sercos III, Powerlink |

### IEC 61784-2 Classification

IEC 61784-2 formally defines Communication Profile Families (CPFs), each specifying one or more real-time Ethernet variants. Rather than a simple A/B/C tier, it characterizes protocols by their underlying real-time mechanism:

1. **TCP/UDP/IP-based (no modification)** — real-time achieved entirely through application-layer scheduling and network design; coexists with standard IT traffic.
   - Example: Modbus TCP, EtherNet/IP (standard CIP).
2. **Ethernet-based with a real-time channel alongside standard IP** — a modified Ethernet frame path is added in parallel to a still-functional TCP/IP stack, using VLAN tagging or dedicated frame types (e.g., PROFINET RT uses EtherType `0x8892` frames that bypass the IP stack) for the time-critical channel.
   - Example: PROFINET RT.
3. **Time-slicing/scheduled access** — the network cycle is divided into a deterministic (isochronous) time slot and an open time slot for standard traffic, coordinated via a master clock (often IEEE 1588 Precision Time Protocol).
   - Example: PROFINET IRT, Sercos III, Powerlink (via a Start-of-Cycle managing node).
4. **Modified/summation-frame processing** — frames are processed by each node's hardware "on the fly" as they pass through, rather than being fully received, processed, and re-sent by a standard switch/CPU stack, minimizing per-hop latency to the nanosecond/low-microsecond range.
   - Example: EtherCAT (processing-on-the-fly at each slave's ESC — EtherCAT Slave Controller — without full frame buffering).

```mermaid
graph TD
    A[Real-Time Ethernet Classification] --> B["Class A / Type 1-2:<br/>Standard TCP-UDP-IP stack<br/>(Modbus TCP, EtherNet/IP)"]
    A --> C["Class B / Type 2-3:<br/>Parallel RT channel + TCP-IP<br/>(PROFINET RT)"]
    A --> D["Class C / Type 3-4:<br/>Time-slicing or on-the-fly processing<br/>(PROFINET IRT, EtherCAT, Sercos III, Powerlink)"]
```

### Determinism Mechanisms Compared

- **Time-Division Multiplexing (TDM) / Time-slicing**: The network cycle is split into isochronous and non-isochronous windows. During the isochronous window, only scheduled real-time traffic is permitted; standard traffic is confined to the open window. Requires synchronized clocks across nodes, typically via IEEE 1588 PTP or a proprietary equivalent.
- **Summation-frame / on-the-fly processing**: A single frame traverses the entire node chain, with each node's hardware inserting/extracting its data into/from the frame as it passes through at wire speed, rather than the frame being terminated and re-transmitted node-by-node through a normal switch/CPU path. This is the mechanism most associated with the tightest determinism (sub-microsecond jitter).
- **Priority tagging / QoS-based**: IEEE 802.1p/Q priority classes are used to ensure real-time frames are queued ahead of best-effort traffic at each switch hop; alone, this provides soft real-time guarantees since it does not eliminate queuing variability entirely.

### Example: Classifying a Protocol

Given an unfamiliar industrial Ethernet protocol, a practical classification workflow:

1. **Does it use standard, unmodified TCP/IP?** If yes and no parallel channel exists → likely Class A / Type 1-2.
2. **Does it add a parallel real-time frame type (non-IP, distinct EtherType) alongside a functioning TCP/IP stack?** → likely Class B / Type 2-3.
3. **Does it require synchronized clocks and a scheduled isochronous cycle, or does it require specialized NIC/ASIC hardware for on-the-fly frame processing?** → Class C / Type 3-4.
4. **What is its typical cycle time and jitter figure?** Soft real-time protocols are generally in the single- to double-digit millisecond range with variable jitter; hard real-time protocols quote figures in the low microsecond range with sub-microsecond jitter. [Inference — exact figures are vendor- and implementation-specific and should be verified against current datasheets.]

### Conclusion

Real-time Ethernet classification schemes exist because "industrial Ethernet" is not a single mechanism but a spectrum of engineering trade-offs between using unmodified commodity hardware (lower cost, easier IT integration) and using specialized hardware or scheduled access (higher determinism, tighter cost/integration constraints). The IAONA A/B/C model offers an intuitive three-tier mental model, while IEC 61784-2 provides the authoritative, standards-based classification referenced in formal engineering and compliance contexts.

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) for Clock Synchronization
- PROFINET RT vs. IRT Architecture
- EtherCAT Processing-on-the-Fly and the EtherCAT Slave Controller (ESC)
- Time-Sensitive Networking (TSN) as a Convergence Layer for RTE
- IEC 61784-2 Communication Profile Families (CPFs)
- Isochronous Real-Time (IRT) Cycle and Scheduling