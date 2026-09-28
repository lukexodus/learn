## AS-Interface Addressing and Master-Slave Cycle

### Overview

AS-Interface's addressing scheme and its deterministic master-slave polling cycle together define how the network identifies devices and guarantees predictable, bounded scan timing. Because AS-Interface targets dense populations of simple binary I/O devices, its addressing model favors compactness and ease of commissioning (including automatic address assignment for replaced devices) over the richer addressing hierarchies seen in more complex fieldbuses, while its cycle structure trades flexibility for a straightforward, linearly predictable timing guarantee. This reference details both mechanisms in depth.

### Address Space Structure

AS-Interface slave addresses occupy a compact, single-byte-scale address space, structured differently across the protocol's two addressing generations:

| Addressing Mode | Address Range | Devices per Physical Address Slot |
| --- | --- | --- |
| Standard (Classic) | 1-31 | 1 |
| Extended (A/B) | 1A-31A, 1B-31B | 2 (one A-slave and one B-slave sharing the numeric address value) |

Address 0 is reserved as the **default/unaddressed** state — a factory-new or reset slave device powers up at address 0 and cannot participate in normal cyclic polling until the Master (or a dedicated addressing tool) assigns it a valid operating address in the 1-31 (or 1A/1B-31A/31B) range.

```mermaid
flowchart TD
    A["New/Reset Slave Device<br/>(Address = 0)"] --> B["Master or Addressing Tool<br/>detects unaddressed device"]
    B --> C["Address assigned<br/>(e.g., Address 5)"]
    C --> D["Device now participates<br/>in normal cyclic polling"]
```

### Extended (A/B) Addressing Detail

The Extended addressing mode, introduced to increase device density without expanding the fundamental address field size, splits each of the 31 numeric address slots into an A-variant and a B-variant, functionally doubling the maximum device count on a single AS-Interface segment:

```mermaid
flowchart LR
    A["Numeric Address Slot 5"] --> B["5A: Slave 1<br/>(distinct physical device)"]
    A --> C["5B: Slave 2<br/>(distinct physical device)"]
```

A/B addressing requires that A-slaves and B-slaves be distinguishable at the protocol level even though they share the same base numeric address, meaning the Master's polling sequence and each slave's response must correctly disambiguate between the two — a requirement that constrains which specific device types can operate as B-slaves, since not every legacy AS-Interface device supports the extended addressing distinction. [Inference: exact device-level compatibility rules for A/B addressing, including which older Standard-addressing-only devices can or cannot coexist on an Extended-addressing-enabled segment, are specified in the AS-Interface specification's addressing compatibility rules and should be verified against current AS-International Association documentation for a specific mixed-device deployment.]

### Automatic Address Assignment on Device Replacement

A commonly cited practical AS-Interface commissioning feature is **automatic addressing on replacement**: because the AS-Interface Master retains a configured table mapping expected addresses to expected device types/profiles, many AS-Interface Master implementations can automatically assign the correct address to a freshly installed replacement device (which powers up at address 0) without requiring an engineer to manually re-address it using a separate addressing tool, provided the replacement device is installed in the same physical/logical position the Master's configuration expects.

```mermaid
sequenceDiagram
    participant Old as Failed Slave (Address 7)
    participant Tech as Field Technician
    participant New as Replacement Slave (Address 0, factory default)
    participant M as AS-Interface Master
    Note over Old: Device fails, is removed from network
    Tech->>New: Physically installs replacement device
    M->>M: Detects address 7 missing, address 0 present
    M->>New: Automatically assigns address 7<br/>(per configured project table)
    New-->>M: Now responds at address 7, resumes normal polling
```

This automatic-replacement capability substantially reduces field maintenance complexity compared to fieldbus systems requiring manual address configuration via rotary switches or software tools for every device replacement, though it depends on the specific Master implementation supporting this feature and the project configuration table being correctly maintained. [Inference: not all AS-Interface Master products implement automatic address assignment identically, and some installations may still rely on manual addressing tools depending on the specific Master model and configuration; this capability should be confirmed against the specific Master's documentation rather than assumed universal.]

### The Master-Slave Cyclic Polling Model

AS-Interface's data exchange follows a strict, sequential master-slave polling cycle: the Master transmits a request to each configured slave address in turn, waits for that slave's response, and then proceeds to the next address, continuing through the entire configured address range before returning to the first address and repeating.

```mermaid
sequenceDiagram
    participant M as AS-Interface Master
    participant S1 as Slave Address 1
    participant S2 as Slave Address 2
    participant Sn as Slave Address N
    loop One complete scan cycle
        M->>S1: Request (command + output data if applicable)
        S1-->>M: Response (input data + status)
        M->>S2: Request
        S2-->>M: Response
        M->>Sn: Request
        Sn-->>M: Response
    end
    Note over M,Sn: Cycle repeats continuously
```

Because every configured slave address is polled exactly once per cycle, in a fixed sequential order, the **total cycle time is deterministic** and directly calculable as the sum of the per-slave request/response transaction time multiplied by the number of active slave addresses (plus any fixed per-cycle overhead the Master's implementation requires).

$$T_{cycle} \approx N_{slaves} \times T_{transaction}$$

Where $T_{cycle}$ is the total scan cycle time, $N_{slaves}$ is the number of active, addressed slaves on the segment, and $T_{transaction}$ is the fixed time required for one request/response exchange. [Inference: exact per-transaction timing and any additional fixed cycle overhead depend on the specific AS-Interface generation and Master implementation; commonly cited figures for a fully populated 31-slave Standard-addressing network place total cycle time in the low single-digit milliseconds, but exact values should be verified against the specific Master's datasheet rather than assumed as a universal constant.]

### Cycle Time Scaling with Extended Addressing

Because Extended (A/B) addressing effectively doubles the maximum device count on a segment without changing the fundamental per-transaction timing characteristics, a fully populated Extended-addressing network requires proportionally more total cycle time than an equivalently populated Standard-addressing network, reflecting the direct trade-off between device density and per-device update rate inherent to any fixed sequential polling scheme.

| Configuration | Relative Cycle Time (illustrative) |
| --- | --- |
| Standard addressing, 31 slaves fully populated | Baseline cycle time |
| Extended addressing, 62 slaves fully populated | Approximately double the baseline cycle time |

### Data Exchange Content Per Transaction

Each master-slave transaction exchanges a small, fixed-size data payload reflecting AS-Interface's design focus on simple binary I/O rather than complex process data:

| Direction | Typical Payload Size | Content |
| --- | --- | --- |
| Master to Slave | 4 bits (typical) | Output command data (e.g., drive an actuator's binary output state) |
| Slave to Master | 4 bits (typical) | Input data (e.g., binary sensor state) plus embedded status information |

[Inference: exact bit-field sizes and specific command/response formats vary somewhat with AS-Interface specification revision, and some device profiles support additional parameter or diagnostic data exchange beyond the basic 4-bit I/O data using separate, less-frequent protocol mechanisms; consult current AS-International Association specification documentation for the precise frame structure of a given AS-Interface generation.]

### Comparison with Other Master-Slave Polling Schemes

| Property | AS-Interface | HART (Point-to-Point/Multidrop) | DeviceNet (Bit-Strobed) |
| --- | --- | --- | --- |
| Polling determinism | Strictly sequential, fixed cycle | Sequential in Multidrop; single-device in Point-to-Point | Single broadcast triggers multiple simultaneous responses |
| Typical data payload per transaction | Small, fixed (a few bits) | Variable, command-dependent (up to 255 bytes) | Small, fixed (bit-mapped) |
| Address range | 31 (Standard) or 62 (Extended) | 0-15 (HART Multidrop) | 0-63 (DeviceNet MAC ID) |
| Cycle time predictability | Fully deterministic, linear with slave count | Deterministic but scales with device count and command complexity | Deterministic for strobe response ordering |

This comparison illustrates that while several fieldbus systems share the conceptual master-slave polling pattern, AS-Interface's specific implementation is optimized for the simplest possible payload and fastest possible per-transaction time, consistent with its target application of dense, simple binary I/O rather than the richer parametric or process-variable data exchanged by HART or DeviceNet.

**Key Points**

- Address 0 is reserved as the unaddressed/default state, and valid operating addresses occupy a compact 1-31 (Standard) or 1A/1B-31A/31B (Extended) range.
- Extended (A/B) addressing doubles maximum device density by splitting each numeric address slot into two protocol-distinguishable sub-addresses, at the cost of proportionally increased total cycle time for a fully populated segment.
- Automatic address assignment on device replacement is a significant practical maintenance advantage where supported, reducing field service complexity compared to manual per-device address configuration.
- The strict sequential master-slave cycle makes AS-Interface's scan timing fully deterministic and linearly predictable from slave count alone, trading flexibility for this timing simplicity.

### Related Topics

- AS-Interface Architecture and Cable Topology
- AS-Interface Safety at Work and Safety-Rated I/O
- DeviceNet Connection Types and I/O Messaging
- HART Multidrop Network Configuration
- Profibus DP and Profibus PA Architecture Comparison
- CAN Frame Formats and Bitwise Arbitration