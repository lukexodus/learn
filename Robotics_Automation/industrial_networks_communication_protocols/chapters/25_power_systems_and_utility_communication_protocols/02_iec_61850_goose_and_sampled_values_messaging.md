## IEC 61850 GOOSE and Sampled Values Messaging

### Overview

GOOSE (Generic Object Oriented Substation Event) and Sampled Values (SV) are IEC 61850's two Ethernet-native, peer-to-peer messaging services, defined respectively in IEC 61850-8-1 and IEC 61850-9-2. Both bypass the client-server MMS/TCP-IP stack entirely, operating instead as raw Layer 2 Ethernet multicast frames, purpose-built to meet the sub-cycle latency and precise timing demands of protection and control functions that MMS's TCP/IP-based request/response model cannot satisfy.

### Why Layer 2, Not Layer 3

**Key Points**

- GOOSE and SV are transmitted directly as Ethernet frames using a dedicated **EtherType** (0x88B8 for GOOSE, 0x88BA for SV) rather than being encapsulated in IP/UDP packets, eliminating the processing overhead and non-deterministic latency variability that a full network-layer stack traversal would introduce
- Both use **Ethernet multicast destination MAC addresses**, allowing a single publisher transmission to reach multiple subscriber IEDs simultaneously without requiring IP multicast routing configuration, since Layer 2 switches natively flood or selectively forward multicast frames based on group membership (commonly managed via IGMP snooping equivalents adapted for the Layer 2 multicast MAC ranges used)
- [Inference] This Layer 2, connectionless design is the direct enabling mechanism behind IEC 61850's core value proposition of replacing hardwired protection/control cabling with Ethernet messaging, since the latency and jitter characteristics achievable at Layer 2 are what make the substitution viable for protection-grade timing requirements in the first place

### GOOSE Message Structure and Behavior

```mermaid
flowchart TB
    A[Data Change Detected] --> B[Immediate Transmission, T0]
    B --> C[Retransmit at T1 short interval]
    C --> D[Retransmit at T2 longer interval]
    D --> E[Retransmit at T3 longer still]
    E --> F[Steady-State Heartbeat Interval, e.g. 1-60s]
    F -->|Next data change resets cycle| B
```

**Key Points**

- Every GOOSE message carries a **State Number (stNum)**, incremented each time the underlying data actually changes, and a **Sequence Number (sqNum)**, incremented with every retransmission (including the heartbeat repeats) within a given state — subscribers use this pair to detect both genuine data changes and to verify the publisher is still alive and communicating normally even when no data change has occurred
- The **retransmission scheme** — fast initial retransmits following a data change, progressively lengthening until reaching a steady-state heartbeat — provides implicit reliability without acknowledgment: because GOOSE has no request/response confirmation mechanism (a publisher does not know whether any specific subscriber received a given frame), the closely-spaced retransmission burst following an event ensures that even a single lost Ethernet frame is very likely to be followed by a successful retransmission within milliseconds
- The **Time Allowed to Live (TAL)** field tells subscribers the maximum time before which they should expect the next retransmission (whether an event-driven update or the next heartbeat); if a subscriber fails to receive any GOOSE message from a given publisher within its declared TAL, this is interpreted as a communication failure condition and typically triggers a fail-safe or alarm response in the subscribing IED
- GOOSE payload commonly carries a **dataset** — a configured, ordered list of Data Attribute references (e.g., a circuit breaker's position status, a protection element's pickup/trip flags) — bundled into a single message rather than requiring one message per data point, keeping the overall protection-signaling message count manageable even as monitored point count grows

### Example: GOOSE Trip Signal Sequence

```mermaid
sequenceDiagram
    participant Prot as Protection IED (Publisher)
    participant Net as Ethernet Network
    participant CB as Breaker IED (Subscriber)
    Note over Prot: Fault detected, trip decision made
    Prot->>Net: GOOSE (stNum=42, sqNum=1) Trip=TRUE, T0
    Net->>CB: Deliver
    CB->>CB: Initiate breaker trip operation
    Prot->>Net: GOOSE (stNum=42, sqNum=2) Trip=TRUE, T0+4ms
    Net->>CB: Deliver (redundant confirmation)
    Prot->>Net: GOOSE (stNum=42, sqNum=3) Trip=TRUE, T0+8ms
    Note over Prot,CB: Retransmission interval lengthens toward heartbeat
```

**Key Points**

- [Inference] This burst-retransmission behavior means a subscribing IED will typically receive multiple copies of a critical trip command within the first tens of milliseconds after the event, giving the overall scheme strong practical reliability despite the underlying transport providing no delivery guarantee at the protocol level
- Performance testing and standard conformance requirements commonly specify GOOSE message transfer time targets in the range of a few milliseconds for the most time-critical protection classes (IEC 61850 defines a Performance Class system, e.g., Type 1A messages for trip-class signals), a requirement that directly shapes network design choices such as switch port count, network topology depth, and avoidance of excessive store-and-forward hops between publisher and subscriber

### Sampled Values Structure and Behavior

**Key Points**

- Unlike GOOSE's event-triggered messaging, **Sampled Values** transmits continuously at a fixed, precisely-timed rate — commonly 80 samples per power system cycle for protection-class applications (yielding 4000 samples/second at 50 Hz, or 4800 samples/second at 60 Hz), with higher sampling rates (256 samples/cycle or more) used for power quality monitoring applications requiring finer waveform resolution
- Each SV frame carries a **Sample Count** (identifying the sample's position within the periodic sampling sequence) and the digitized current/voltage values (typically for multiple phases and, where applicable, both phase and residual/neutral quantities) from the merging unit's analog-to-digital conversion of the instrument transformer signal
- SV's fixed periodic transmission, in contrast to GOOSE's event-plus-heartbeat pattern, means SV traffic represents a continuous, predictable, but potentially substantial baseline network load — a single merging unit's SV stream at typical protection sampling rates commonly requires several Mbps of dedicated bandwidth, a significant network design consideration when many merging units share a process bus switch infrastructure

### Comparative Summary: GOOSE versus SV

| Characteristic | GOOSE | Sampled Values |
| --- | --- | --- |
| Transmission Pattern | Event-triggered + retransmission/heartbeat | Continuous, fixed periodic rate |
| Typical Payload | Discrete/status data (trip, position, interlock) | Digitized analog waveform samples |
| Primary Use | Protection trip/interlock signaling, status exchange | Digital instrument transformer data (process bus) |
| Bandwidth Pattern | Bursty around events, low steady-state | Constant, potentially high steady-state |
| Timing Criticality | Sub-cycle for protection-class messages | Requires precise sample-clock synchronization across publishers |

### Network Design Implications

**Key Points**

- Because both GOOSE and SV are Layer 2 multicast, uncontrolled flooding across a large flat switched network can create unnecessary traffic on links and switch ports that have no subscribing devices; **VLAN segmentation** and, on managed switches, **multicast filtering/pruning** (analogous in purpose to IGMP snooping, adapted for the relevant Layer 2 multicast address ranges) are standard practices to constrain GOOSE/SV traffic to only the network segments where subscribers actually exist
- **Network topology design** (ring, star, or more complex redundant topologies using PRP/HSR per IEC 62439-3) must account for GOOSE/SV's strict latency budgets, since each additional switch hop introduces store-and-forward delay that accumulates against the overall message transfer time budget for time-critical protection classes
- [Inference] Substation network engineers commonly perform explicit latency budget calculations across the intended physical topology during design, accounting for switch hop count, link speed, and expected traffic load, to verify that worst-case message transfer time remains within the required performance class bounds for the specific protection functions being implemented over GOOSE/SV

### Security Considerations Specific to GOOSE/SV

**Key Points**

- Base GOOSE and SV messages, as originally specified, carry **no cryptographic authentication or encryption**, meaning a device with network access capable of crafting a validly-formatted GOOSE frame could in principle inject a spoofed trip command or a falsified SV waveform — a meaningfully different risk profile from MMS/TCP traffic, given GOOSE's direct role in triggering physical breaker operations
- **IEC 62351-6** defines security extensions for GOOSE and SV, adding digital signature-based authentication to detect spoofed or tampered messages; [Unverified] the practical deployment maturity and performance overhead of IEC 62351-6 authentication in currently available IEDs and merging units varies by vendor and product generation, and should be confirmed against specific product documentation for a given substation's actual devices rather than assumed as universally implemented
- Given the base protocols' limited inherent security, physical and network-level access control to the substation LAN (restricting who and what can transmit onto the GOOSE/SV-carrying network segments in the first place) remains a foundational, widely emphasized compensating control independent of whether message-level authentication is deployed

### Practical Engineering Example: Dataset and Control Block Configuration



```
GOOSE Control Block (GoCB) Configuration (illustrative):
GoCB Name:      gcbTripSignals
Dataset:        dsProtectionStatus
  - XCBR1.Pos.stVal    (Breaker Position)
  - PTOC1.Op.general   (Overcurrent Operate/Trip)
  - PTOC1.Str.general  (Overcurrent Start/Pickup)
AppID:          0x1000
Multicast MAC:  01-0C-CD-01-00-01
VLAN ID:        100
VLAN Priority:  4 (high, for expedited switch forwarding)
```

**Key Points**

- This illustrates the typical engineering configuration elements bound together when setting up a GOOSE publication: a named **GOOSE Control Block (GoCB)** references a defined dataset (the specific data attributes to be bundled together), assigned to a specific multicast MAC address and VLAN, with a configured VLAN priority tag (per IEEE 802.1Q) used to help switches prioritize time-critical GOOSE/SV frames over lower-priority traffic during any momentary congestion
- [Inference] Correct configuration of VLAN priority tagging, alongside adequate switch performance and appropriate quality-of-service configuration on managed switches, is commonly cited as an important practical detail for maintaining GOOSE/SV performance-class timing guarantees on shared Ethernet infrastructure, particularly as additional MMS/general traffic shares the same physical network

### Related Topics

- IEC 61850 Architecture for Substation Automation (foundational data model context)
- IEC 62351-6 Security Extensions for GOOSE and Sampled Values
- PRP and HSR Redundancy Protocols for Process Bus Networks (IEC 62439-3)
- Merging Unit Design and Instrument Transformer Digitization
- IEEE 1588 PTP and the IEC 61850-9-3 Power Utility Profile
- Substation Network Latency Budgeting and Performance Class Requirements