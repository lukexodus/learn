## Multidrop and Burst Mode HART Communication

### Overview

Multidrop and Burst Mode are two configurable HART communication behaviors that modify the protocol's default point-to-point, host-initiated polling pattern to address different deployment needs: Multidrop enables multiple field devices to share a single wire pair by sacrificing the analog signal, while Burst Mode enables a single device to transmit continuously without waiting for individual polls. Because both mechanisms alter fundamental assumptions about how many devices are active on a loop and how communication is initiated, understanding their configuration rules and mutual constraints is essential for correctly deploying either.

### Multidrop Mode Architecture

In standard Point-to-Point HART wiring, one field device occupies one 4-20 mA loop, with the analog current actively representing the primary process variable. Multidrop mode instead places multiple field devices on a single shared wire pair, addressed individually by a short-frame polling address (0-15), with the important consequence that the analog current is fixed at a constant 4 mA across all devices and no longer carries process information.

```mermaid
flowchart TD
    subgraph PTP["Point-to-Point Mode"]
    H1["Host"] ---|"4-20 mA + FSK digital"| D1["Single Field Device<br/>(Poll Address 0)"]
    end
    subgraph MD["Multidrop Mode"]
    H2["Host"] ---|"Fixed 4 mA + FSK digital only"| Bus["Shared Wire Pair"]
    Bus --- D2["Device (Addr 1)"]
    Bus --- D3["Device (Addr 2)"]
    Bus --- D4["Device (Addr 15)"]
    end
```

Because all process data in Multidrop mode travels exclusively via digital HART commands, every device must be individually polled by address to retrieve its measurement — there is no passive analog reading available for any device on a multidrop segment. This is the fundamental trade-off Multidrop makes: wiring economy (fewer cable runs, shared infrastructure) in exchange for giving up the analog signal's continuous, poll-independent availability.

### Multidrop Addressing

Multidrop uses HART's Short Frame addressing, where the polling address occupies a small field distinguishing up to 16 devices (addresses 0-15) on a single loop:

| Address | Note |
| --- | --- |
| 0 | Default address; a device at address 0 is typically operating in standard Point-to-Point mode with an active analog signal |
| 1-15 | Multidrop addresses; a device assigned any address in this range disables its analog output and fixes current at 4 mA |

Setting a device's address to a non-zero value (via Universal Command 6, Write Polling Address) is the specific action that switches it into Multidrop behavior, since the device firmware itself recognizes non-zero addressing as the trigger to disable analog output.

### Multidrop Polling Sequence

```mermaid
sequenceDiagram
    participant Host as Host System
    participant D1 as Device (Addr 1)
    participant D2 as Device (Addr 2)
    participant D3 as Device (Addr 3)
    Host->>D1: Command Frame (Address = 1)
    D1-->>Host: Response (data + status)
    Host->>D2: Command Frame (Address = 2)
    D2-->>Host: Response (data + status)
    Host->>D3: Command Frame (Address = 3)
    D3-->>Host: Response (data + status)
    Note over Host,D3: Cycle repeats; total scan time scales linearly with device count
```

Because Multidrop polling is strictly sequential (one device responds to one poll at a time), total network scan time increases linearly with the number of devices on the segment, directly trading data update rate for wiring/device density — a practical planning consideration when the application requires fast-changing process data from many devices.

### Multidrop Deployment Considerations

- **Update rate trade-off**: applications requiring fast-changing process data (e.g., a fast pressure control loop) are generally poor candidates for Multidrop, since sequential polling of many devices reduces per-device update frequency; Multidrop suits slower-changing measurements (e.g., temperature, tank level) where update latency is less critical.
- **Cable run economy**: Multidrop's primary benefit is reduced wiring in installations with many nearby, slowly-changing measurement points, since a single cable run can serve up to 15 devices instead of requiring 15 separate home-run cables to the control system.
- **Loss of analog fallback**: because the 4 mA fixed current carries no process data, any host or system that expects to read the analog signal directly (bypassing digital communication) loses that capability entirely once a device is placed in Multidrop; the digital HART link becomes a single point of dependency for that device's data. [Inference: whether this single point of dependency is an acceptable trade-off is application- and criticality-specific, and should be evaluated against the specific process's safety and reliability requirements.]

### Burst Mode Architecture

Burst Mode changes HART's default host-initiated request/response pattern into device-initiated continuous transmission: once configured (typically via Common Practice commands specifying which response message to burst and at what rate), a field device repeatedly transmits that response at a defined interval without waiting for a corresponding poll from any master.

```mermaid
sequenceDiagram
    participant Host as Host / Master
    participant Dev as Field Device (Burst Mode enabled)
    Host->>Dev: Command: Configure Burst Mode<br/>(select command to burst, e.g., Cmd 3)
    Dev-->>Host: Acknowledgment
    loop At configured burst interval
        Dev->>Host: Unsolicited response (e.g., Command 3 data)
    end
    Note over Host,Dev: Device continues bursting until explicitly disabled
```

### Burst Mode Message Selection

A device configured for Burst Mode is set to repeatedly transmit the response to a specific, pre-selected command — commonly Command 1 (Read Primary Variable), Command 2 (Read Loop Current and Percent of Range), or Command 3 (Read Dynamic Variables and Loop Current) — rather than bursting arbitrary command responses. This means Burst Mode functions as a continuous stream of one chosen data payload, not a general-purpose unsolicited command channel.

### Burst Mode and Network Topology Constraints

Burst Mode's continuous, unsolicited transmission pattern is fundamentally incompatible with unmanaged Multidrop sharing, since multiple devices independently transmitting at their own intervals on a shared wire pair would produce transmission collisions with no arbitration mechanism to resolve them (unlike CAN's bitwise arbitration, HART's FSK physical layer has no collision-resolution capability). Consequently:

| Configuration | Burst Mode Compatibility |
| --- | --- |
| Point-to-Point (single device) | Fully compatible; the classic Burst Mode use case |
| Multidrop (multiple devices, unmanaged) | Not viable if more than one device bursts simultaneously; would cause unresolvable transmission collisions |
| Multidrop with coordinated/scheduled bursting | Possible only if managed by newer HART revisions' enhanced burst scheduling capabilities, which coordinate multiple burst-mode devices' timing to avoid collision |

[Inference: HART7 introduced enhanced multi-device burst scheduling intended to make coordinated bursting on shared media more practical, but the exact mechanism, adoption level among host systems, and configuration complexity should be verified against current FieldComm Group HART7 documentation rather than assumed universally supported.]

### Burst Mode Use Cases and Trade-offs

- **Advantage**: eliminates per-cycle polling overhead for a single device requiring frequent updates, since the host simply listens rather than issuing repeated command/response round trips.
- **Trade-off**: because the host is not actively polling, it has reduced direct control over exactly when data arrives, and detecting a non-responsive (failed) burst device relies on the host noticing an absence of expected periodic messages rather than a failed request receiving an explicit error response.
- **Typical application**: single fast-loop control applications where a controller needs continuous, low-latency updates from one transmitter without the round-trip delay of repeated explicit polling.

### Comparative Summary

| Property | Point-to-Point (Default) | Multidrop | Burst Mode |
| --- | --- | --- | --- |
| Analog signal active | Yes | No (fixed 4 mA) | Depends on underlying wiring mode (Point-to-Point or Multidrop) |
| Devices per loop | 1 | Up to 15 | Typically 1 (unmanaged); more with coordinated scheduling |
| Communication initiator | Host (polls) | Host (polls, sequentially by address) | Field device (unsolicited) |
| Best suited for | Standard single-loop instrumentation | Many slow-changing measurements sharing wiring | Single device needing high-frequency updates |

**Key Points**

- Multidrop trades the analog signal and per-device update speed for reduced wiring by placing multiple addressed devices on one shared loop.
- Burst Mode trades host-side polling control for continuous, low-overhead updates from a single device, and is fundamentally constrained by HART's lack of a collision-arbitration mechanism when multiple devices might burst simultaneously.
- Both mechanisms modify HART's default point-to-point, host-polled behavior in mutually distinct ways and can be combined only under specific, carefully managed and revision-dependent conditions.

### Related Topics

- HART Protocol Architecture and Frequency Shift Keying
- HART Command Structure and Device Types
- WirelessHART Mesh Network Architecture and Security
- 4-20 mA Analog Current Loop Fundamentals
- HART7 Enhanced Burst Mode and Event Notification
- Comparison of HART, Foundation Fieldbus, and Profibus PA