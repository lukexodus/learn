## CIP Safety


### Introduction

CIP Safety is an extension of the Common Industrial Protocol that allows safety-related data (emergency stops, light curtains, safety door switches, safety drives) to be exchanged over the same networks used for standard control. It is defined by ODVA in the CIP Networks Library, **Volume 5: CIP Safety**, and is certified for use up to **SIL 3** (IEC 61508) and **PL e / Category 4** (ISO 13849-1). It runs over EtherNet/IP, DeviceNet, and (in some editions) other CIP networks, using the **black channel** principle: the underlying network is not assumed to be safe, and all safety integrity is provided by the end nodes.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol defining objects, services, and device profiles, with explicit (request/response) and implicit (cyclic producer/consumer) messaging.

**Refresher: Black channel.** A black channel is a communication path whose components are not required to be safety-rated. The safety protocol detects every relevant transmission error (corruption, loss, repetition, insertion, wrong sequence, delay, masquerading) in the end devices, so switches, cables, and standard controllers may carry the traffic without affecting the safety integrity level.

**Refresher: Connection timing.** An EtherNet/IP connection is negotiated with Forward_Open, using a Requested Packet Interval (RPI) and a timeout multiplier that determines how long a consumer waits before declaring the connection lost.

### Key Points

- Safety data travels in **standard CIP connections** with additional safety fields, so the same cable, switches, and controller communication modules carry both standard and safety traffic
- Nodes are either **safety originators** (consumers of safety inputs and producers of safety outputs, typically safety controllers) or **safety targets** (safety I/O, drives, sensors)
- Connections are **Class 0/1 point-to-point or multicast** with **unicast or multicast producers**; the safety layer adds CRCs, time stamps, and sequence information
- Every safety device is uniquely identified by a **Safety Network Number (SNN)** and a **node address**, forming the **Unique Node Identifier (UNID)**
- Setup uses **Forward_Open with safety parameters**, followed by a **configuration ownership** and **validation** procedure
- Timing is governed by the **Time Coordination** mechanism, **Connection Reaction Time Limit**, and **Timeout Multiplier**, not by the standard watchdog alone
- Faults cause the connection to be closed and the device to enter its **safe state** (typically outputs de-energized)
- Certification is by an independent body (e.g., TÜV), and the protocol relies on device-level safety design, not on the network alone

### Safety Architecture

```mermaid
flowchart TB
    subgraph APP["Safety Application"]
        A1["Safety logic / functions"]
    end
    subgraph SAFE["CIP Safety Layer - Safety Integrity"]
        S1["Safety Validator"]
        S2["CRC, time stamp, sequence"]
        S3["Time Coordination, timeout"]
    end
    subgraph CIP["CIP Layer - Black Channel"]
        C1["Connection Manager"]
        C2["Class 0/1 implicit connection"]
    end
    subgraph NET["EtherNet/IP - Black Channel"]
        N1["UDP 2222 / TCP 44818"]
        N2["Switches, cables, standard modules"]
    end
    APP --> SAFE --> CIP --> NET
```

| Layer | Responsibility |
| --- | --- |
| Safety application | Implements safety functions and safe-state logic |
| CIP Safety layer (Safety Validator) | Detects transmission errors; produces and validates safety frames |
| CIP standard layer | Establishes and carries connections |
| Network (black channel) | Transports frames; no safety claims |

### Communication Errors Addressed

The protocol must detect every error class defined in IEC 61784-3:

| Error | Detection Mechanism |
| --- | --- |
| Corruption | Multiple CRCs (data CRC and time-stamp CRC) with high Hamming distance |
| Unintended repetition | Time stamp and sequence information |
| Incorrect sequence | Time stamp progression check |
| Loss | Timeout on missing updates; time expectation |
| Unacceptable delay | Time Coordination (ping/response) and time expectation |
| Insertion | Connection identification (UNID, connection serial number) |
| Masquerade | Unique identification of producer and consumer; safety network number |
| Addressing | Safety Network Number plus node address in each connection |
| Memory failure in buffers | Redundancy in CRC computation and data path within the device |

### Device Identification: SNN and UNID

Safety devices must be uniquely identifiable across the whole system to prevent a message from one network being accepted by a device in another.

| Element | Description |
| --- | --- |
| **Safety Network Number (SNN)** | 6-byte value identifying a safety subnet; combines a time value and a MAC address of the assigning tool |
| **Node address** | Standard device address (IP address on EtherNet/IP) |
| **UNID** | SNN plus node address; unique per device |
| **Configuration signature (SCID)** | Identifies a configuration (ID and time) so that a device can confirm its configuration matches what the safety tool validated |

The SNN is assigned by the safety configuration tool. If two networks accidentally contain devices with the same IP and the same SNN, misdelivery could occur, which is why SNNs must be unique per subnet [Inference: system-level uniqueness is the engineer's responsibility during commissioning].

### Safety Frame Format

CIP Safety defines two frame formats depending on data size. The payload sits inside the Connected Data Item of the underlying CIP packet.

| Format | Data Size | Structure |
| --- | --- | --- |
| **Short format** | 1 to 2 bytes of safety data | Data, mode byte, CRC-S1, complement data (redundant), time stamp, CRC-S2 [Inference: field order is approximate] |
| **Long format** | 3 to 250 bytes of safety data | Data, mode byte, CRC-S3, time stamp, complement data, CRC-S5 [Inference: field order is approximate] |

The names of the CRCs (S1, S2, S3, S5) are drawn from ODVA documentation, and exact field order, polynomial choices, and bit layouts should be taken from Volume 5 of the specification. In broad terms:

| Field | Purpose |
| --- | --- |
| Safety data | The safety payload |
| Mode byte | Run/idle flag, time-stamp-related bits, and other flags |
| Complement data (short format) | Inverse of the data for redundancy |
| Time stamp | Progressing value used to detect stale, repeated, or delayed messages |
| CRCs | Multiple CRCs covering data, mode byte, and time stamp |

$$\text{Long-format frame} \approx \text{Data} + \text{Mode} + \text{CRC}_{data} + \text{Time stamp} + \text{CRC}_{time}$$

### Time Coordination

Because the black channel may delay or repeat frames, the consumer must verify that data is fresh. CIP Safety uses a **ping/response Time Coordination** mechanism.

1. The consumer sends periodic **time coordination messages** (a ping) containing its own time-stamp reference.
2. The producer replies with the time stamp of the data it produced relative to that ping.
3. The consumer computes the age of the received data. If the data is older than the allowed limit, the connection faults.

| Parameter | Meaning |
| --- | --- |
| Ping Interval Epsilon Multiplier | Derives how often the consumer sends time coordination pings |
| Time Coord Msg Min Multiplier | Minimum time the consumer waits for a response |
| Network Time Expectation Multiplier | Maximum permitted network delay, scaled from the RPI |
| Timeout Multiplier | Number of RPIs of missing data before a fault |
| Max Consumer Number | Maximum number of consumers per multicast producer |
| Max Fault Number | Number of tolerated errors before closing |

```mermaid
sequenceDiagram
    participant P as Producer (Safety Target)
    participant C as Consumer (Safety Originator)
    loop Every RPI
        P->>C: Safety data + time stamp + CRCs
    end
    C->>P: Time Coordination message (ping)
    P-->>C: Time Coordination response
    C->>C: Compute data age, compare with Network Time Expectation
    Note over C: Data too old or CRC error - connection fault, safe state
```

### Connection Reaction Time and Safety Response Time

The **Connection Reaction Time Limit (CRTL)** bounds the time from a fault (or a request) to the reaction at the consumer. It is derived from the connection parameters:

$$\text{CRTL} = \text{Timeout Multiplier} \times \text{RPI} + \text{Network Time Expectation}$$

This expression is a conceptual summary; exact definitions of the terms and the way each device evaluates them are given in Volume 5 and the device manuals [Inference: consult the specification for the normative formula].

The **system safety response time** must be calculated across the chain from sensor to actuator, including sensor delay, input node processing, network transport (connection reaction time), safety controller scan, output connection, and actuator delay:

$$T_{safety} = T_{sensor} + T_{input\ node} + T_{CRTL,in} + T_{controller} + T_{CRTL,out} + T_{output\ node} + T_{actuator}$$

**Worked example.** With a sensor delay of 5 ms, input node 5 ms, input connection reaction time of 30 ms, controller scan of 10 ms, output connection reaction time of 30 ms, output node of 5 ms, and actuator delay of 20 ms:

$$T_{safety} = 5 + 5 + 30 + 10 + 30 + 5 + 20 = 105\ \text{ms}$$

The result must be below the maximum response time allowed by the risk assessment (for example, derived from machine stopping time and safety distance calculations per ISO 13855). Values above are illustrative.

### Connection Establishment and Configuration

Safety connections are opened with a **Forward_Open** that contains a **safety-specific connection path and data segment** in addition to the standard fields.

| Item | Description |
| --- | --- |
| Target UNID and originator UNID | Identify both ends, and verify SNN and addresses |
| Safety Connection Parameters | Ping interval, network time expectation, timeout multiplier, and related values |
| Configuration Signature (SCID) | Checked against the target's stored configuration |
| Configuration ownership | The **Configuration Owner** originator holds authority to configure the safety target |
| Transport class | Class 0 or Class 1 with the CIP Safety validator layered on top |

The overall procedure for a safety device in a new system generally follows this sequence:

1. **Set the node address** (IP address, DIP switches, or assigned by tool).
2. **Assign the Safety Network Number** (the device is "out of box" until it receives an SNN).
3. **Configure the device** (parameters, filters, discrepancy times) using the safety tool.
4. **Validate the configuration** and lock it, generating a configuration signature.
5. **Open connections** from the safety originator, which checks SCID and UNID.
6. **Verify and test** the safety function (proof test, commissioning checks).

| Device State | Description |
| --- | --- |
| Out-of-box | No SNN; only accepts SNN assignment and reset |
| Waiting for TUNID | Awaiting target UNID assignment |
| Configuring | Parameters being written |
| Waiting for configuration validation | Configuration written, awaiting a validation action |
| Executing | Configuration validated; connections may operate |

The state names above summarize the general concepts; refer to the specification and vendor documentation for exact state models [Inference].

### Safety Objects

| Class Code | Object | Purpose |
| --- | --- | --- |
| 0x39 | Safety Supervisor | Manages device safety state, configuration ownership, validation, reset, and exception handling |
| 0x3A | Safety Validator | Implements the safety protocol for each connection: CRCs, time stamps, time coordination, and error detection |
| 0x3B | Safety Discrete Output Point / Group | Models safe outputs |
| 0x3C | Safety Discrete Input Point / Group | Models safe inputs |
| 0x3D | Safety Dual Channel Output | Two-channel outputs with monitoring |
| 0x3E | Safety Analog Input | Safe analog inputs |

Class codes reflect the commonly published assignments and should be verified against the current specification [Unverified: check Volume 5].

The **Safety Supervisor Object** is central. It maintains the device state, holds the **Configuration UNID (CUNID)**, controls whether the configuration is locked, and handles the **Reset** service to return the device to out-of-box status.

### Safe State and Fault Handling

| Event | Typical Result |
| --- | --- |
| CRC error | Frame discarded; connection faults after the configured number of errors |
| Timeout (missing data) | Connection faults after Timeout Multiplier × RPI |
| Time coordination failure | Connection faults; data considered untrustworthy |
| Configuration mismatch (SCID) | Forward_Open rejected |
| Duplicate SNN or UNID | Connection refused or faulted |
| Loss of Ethernet link | Connection timeout; outputs go to the safe state |

In the safe state, safety outputs are de-energized (or set to the configured safe value), and safety inputs are reported as "off" (safe value) to the safety application. Restart after a fault typically requires an explicit reset or restart action, as defined by the application, rather than automatic recovery [Inference: restart behavior is application-specific].

### Coexistence with Standard Traffic

CIP Safety shares the network with standard messaging, so network design still matters for availability, even though safety integrity does not depend on it.

| Practice | Rationale |
| --- | --- |
| Prioritize safety I/O with DSCP and 802.1p | Reduces jitter and nuisance trips |
| Limit network loading and multicast flooding | Prevents delay-induced faults |
| Use managed switches with IGMP snooping and a querier | Contains multicast safety producers |
| Choose RPI and timeout multiplier consistent with the response-time budget | Balances speed against tolerance for jitter |
| Use redundant topologies (DLR) with recovery time below the reaction time | Avoids connection drops on single faults |
| Separate safety and standard traffic with VLANs where feasible | Improves predictability |

Network problems primarily reduce **availability** (nuisance stops), not safety, because the safety layer detects errors and forces a safe reaction.

### Example

**Example: Sizing a safety connection and checking the response-time budget**

The following Python sketch estimates the Connection Reaction Time and system response time from parameters and compares them with a required limit. It illustrates the arithmetic only; it does not implement the CIP Safety protocol.

```python
def connection_reaction_time_ms(rpi_ms, timeout_multiplier, net_time_expectation_ms):
    """Conceptual CRTL estimate; use the normative formula from Volume 5 for real designs."""
    return timeout_multiplier * rpi_ms + net_time_expectation_ms

def safety_response_time_ms(stages_ms):
    return sum(stages_ms.values())

# Illustrative parameters
crtl_in  = connection_reaction_time_ms(rpi_ms=10, timeout_multiplier=2, net_time_expectation_ms=10)
crtl_out = connection_reaction_time_ms(rpi_ms=10, timeout_multiplier=2, net_time_expectation_ms=10)

stages = {
    "sensor":          5,
    "input_node":      5,
    "connection_in":   crtl_in,
    "controller_scan": 10,
    "connection_out":  crtl_out,
    "output_node":     5,
    "actuator":        20,
}

total = safety_response_time_ms(stages)
required = 120  # from the risk assessment (illustrative)

print(f"CRTL input/output: {crtl_in} ms / {crtl_out} ms")
print(f"System safety response time: {total} ms (limit {required} ms)")
print("PASS" if total < required else "FAIL: reduce RPI, multiplier, or other stages")
```

**Output**

```plaintext
CRTL input/output: 30 ms / 30 ms
System safety response time: 105 ms (limit 120 ms)
PASS
```

Results are illustrative. Real calculations must use the manufacturer-specified device response times and the formulas in the safety manual for the chosen controller and I/O, and must be validated as part of the overall safety verification.

**Example: Reading the Safety Supervisor state via explicit messaging**

```python
from pycomm3 import CIPDriver, Services

SAFETY_SUPERVISOR = 0x39

with CIPDriver("192.168.1.30") as drv:
    r = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=SAFETY_SUPERVISOR,
        instance=1,
        attribute=11,           # Device Status (attribute numbering per specification)
        connected=False,
        unconnected_send=False,
        route_path=False,
        data_type=None,
    )
    print("Error:", r.error)
    print("Raw value:", r.value)
```

**Output**

```plaintext
Error: None
Raw value: b'\x04'
```

The attribute number and the meaning of the returned value should be verified against the device's documentation and the specification [Unverified: attribute numbering and state encoding vary by edition and vendor]. Many safety devices restrict or disable explicit access to safety objects; a failed request does not necessarily indicate a fault.

### Certification and Standards

| Standard | Relevance |
| --- | --- |
| IEC 61508 | Functional safety of electrical/electronic/programmable systems; SIL 1 to 4 |
| IEC 61784-3 | Functional safety fieldbuses; defines safety communication profiles (CIP Safety is FSCP 2/1 and 2/2) |
| IEC 62061 | Machinery functional safety (SIL) |
| ISO 13849-1 | Machinery safety-related parts of control systems (PL a to e) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds (safety distance) |
| IEC 62443 | Industrial cybersecurity; complementary to functional safety |

Devices are certified individually by notified bodies. The end user or integrator remains responsible for the overall safety function, risk assessment, and validation of the machine.

### Security Considerations

- CIP Safety protects against **accidental** errors, not **intentional** attacks; the protocol is not designed to be a cybersecurity mechanism
- An attacker with network access could disrupt availability (forcing safe-state trips) or attempt to reconfigure devices that are not configuration-locked
- **CIP Security** (TLS/DTLS, certificates) can be combined with CIP Safety to protect configuration and communication, though support depends on the device and edition [Unverified: combined support varies by product]
- Practices include locking safety configuration, using password protection on safety controllers, restricting engineering access, segmenting safety networks, and following IEC 62443 zone-and-conduit concepts
- Security incidents can become safety incidents, so risk assessments should consider both

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Safety connection will not open | SNN or UNID mismatch; wrong SCID; device not reset to out-of-box | Reassign SNN; re-download and validate configuration |
| Nuisance connection faults | Timeout multiplier too low; jitter; congestion; multicast flooding | Increase multiplier or RPI within the response-time budget; enable QoS and IGMP snooping |
| Fault after replacing a device | New device has no SNN or configuration; device retains an old configuration | Use the tool's replacement procedure; reset the device and apply the SNN |
| Duplicate IP/SNN faults | Cloned devices or copied configuration | Assign unique addresses and SNNs |
| Connection faults only after topology change | DLR recovery or switch reconvergence longer than reaction time | Retune timeouts; verify recovery time |
| Time coordination errors | Excessive network delay or misconfigured Network Time Expectation | Review path delay; adjust parameters carefully |
| Device stuck in configuration states | Configuration not validated or not locked | Complete the validation and locking procedure |
| Cannot browse safety objects | Explicit access disabled by the device | Use the vendor safety tool |

Wireshark can dissect CIP Safety fields under the `cipsafety` protocol in recent versions, although the dissector does not validate CRCs or time coordination [Inference: coverage depends on the Wireshark version].

### Conclusion

CIP Safety brings safety-rated communication onto standard CIP networks by applying the black channel principle: a safety validator in each end node adds CRCs, time stamps, unique identification (SNN and UNID), and time coordination so that every relevant communication error is detected and forces a safe reaction. Engineers must configure and validate devices using a safety tool, calculate the overall safety response time from sensor to actuator, and design the network so that nuisance trips are minimized, while accepting that the protocol itself protects against faults, not attacks. Correct use requires adherence to the CIP Safety specification, device safety manuals, and the applicable functional safety standards.

### Related Topics

- Safety Supervisor and Safety Validator object attributes and services
- Safety Network Number assignment and UNID management
- Configuration ownership, validation, and lock procedures
- Time Coordination parameters and connection reaction time calculation
- IEC 61784-3 functional safety communication profiles
- ISO 13849-1 and IEC 62061 system-level safety calculations
- CIP Safety over DeviceNet compared to EtherNet/IP
- Safety I/O device profiles and discrepancy time handling
- CIP Security combined with CIP Safety
- Network design for safety traffic: QoS, IGMP, and DLR