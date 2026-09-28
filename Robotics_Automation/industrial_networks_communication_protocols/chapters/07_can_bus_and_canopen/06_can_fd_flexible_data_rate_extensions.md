## CAN FD Flexible Data Rate Extensions

### Overview

CAN with Flexible Data-Rate (CAN FD) is an extension to the Classical CAN protocol standardized in ISO 11898-1:2015, designed to address two of Classical CAN's primary limitations: the 8-byte payload ceiling and the single fixed bit rate across an entire frame. CAN FD preserves Classical CAN's bitwise arbitration mechanism and physical-layer compatibility while permitting a larger payload and a faster bit rate for the data-carrying portion of a frame, making it suitable for bandwidth-intensive applications such as automotive software updates, advanced driver-assistance sensor fusion, and industrial systems requiring higher throughput without abandoning existing CAN infrastructure.

### Key Differences from Classical CAN

| Property | Classical CAN | CAN FD |
| --- | --- | --- |
| Max data payload | 8 bytes | 64 bytes |
| Bit rate | Single fixed rate (up to 1 Mbit/s) | Dual bit rate: arbitration phase at Classical CAN speed, data phase up to 8 Mbit/s (implementation-dependent) |
| DLC encoding | Directly encodes 0-8 bytes | Encodes 0-8 bytes directly, then non-linearly encodes 12, 16, 20, 24, 32, 48, 64 for values 9-15 |
| CRC | 15-bit | 17-bit (payload ≤16 bytes) or 21-bit (payload >16 bytes) |
| Bit stuffing | Standard 5-consecutive-bit stuffing throughout | Standard stuffing in arbitration; fixed stuff bits inserted at fixed intervals in the CRC field to bound worst-case frame length |

[Inference: the maximum achievable data-phase bit rate in a real deployment depends on transceiver capability, bus length, and cable/termination quality; 8 Mbit/s is a commonly cited practical ceiling rather than an absolute protocol maximum.]

### CAN FD Frame Format

The CAN FD frame retains the same arbitration field structure as Classical CAN (ensuring interoperable arbitration on a shared bus), but modifies the control field and expands the data and CRC fields:

| Field | Size (bits) | Purpose |
| --- | --- | --- |
| SOF | 1 | Frame start (same as Classical CAN) |
| Identifier | 11 or 29 | Standard or Extended identifier, arbitrated identically to Classical CAN |
| RRS/SRR/IDE | 1-2 | Frame-type signaling bits, positioned as in Classical CAN |
| FDF (FD Format) | 1 | Recessive bit distinguishing a CAN FD frame from a Classical CAN frame (replaces the r0 reserved bit) |
| res | 1 | Reserved, transmitted dominant |
| BRS (Bit Rate Switch) | 1 | Recessive = switch to higher bit rate for the data phase; dominant = remain at arbitration bit rate |
| ESI (Error State Indicator) | 1 | Dominant = node is Error Active; recessive = node is Error Passive |
| DLC | 4 | Encodes payload length (0-8 direct; 9-15 map to 12-64 per a fixed lookup table) |
| Data Field | 0-512 | Payload, 0 to 64 bytes |
| CRC Field | 17 or 21 bits + stuff bits | Extended CRC size with fixed stuff bits at regular intervals |
| CRC Delimiter | 1 | Recessive |
| ACK Field | 2 | ACK slot + delimiter (ACK slot may be 2 bits wide in FD to accommodate the bit rate transition) |
| EOF | 7 | Frame end |

### Bit Rate Switching Within a Single Frame

The defining mechanical feature of CAN FD is that bit rate changes mid-frame, governed by the BRS bit:

```mermaid
flowchart LR
    A["SOF + Arbitration Field<br/>(Classical CAN bit rate)"] --> B["Control Field up to BRS bit<br/>(Classical CAN bit rate)"]
    B --> C{"BRS = recessive?"}
    C -->|Yes| D["Data Phase: DLC remainder, Data Field, CRC<br/>(higher CAN FD bit rate)"]
    C -->|No| E["Remainder of frame stays at<br/>Classical CAN bit rate"]
    D --> F["CRC Delimiter onward<br/>(back to Classical CAN bit rate)"]
    E --> F
```

The arbitration phase must remain at the slower, Classical-CAN-compatible bit rate because bitwise arbitration depends on every node observing bus levels within a bit time short enough to detect contention reliably across the full bus length; switching to a much higher rate during arbitration would violate the timing margins arbitration depends on. Once arbitration completes and only one transmitter remains active, there is no further contention to resolve, so the data phase can safely run at a higher bit rate. The frame drops back to the arbitration bit rate before the ACK field, since receiving nodes (which may not all support the higher data rate identically) must still be able to acknowledge reliably.

### DLC-to-Byte-Count Mapping

CAN FD's 4-bit DLC field cannot linearly represent up to 64 bytes, so values 9 through 15 are remapped to a fixed non-linear table:

| DLC value | Data bytes |
| --- | --- |
| 0-8 | 0-8 (direct, same as Classical CAN) |
| 9 | 12 |
| 10 | 16 |
| 11 | 20 |
| 12 | 24 |
| 13 | 32 |
| 14 | 48 |
| 15 | 64 |

### ESI: Error State Indicator

The ESI bit allows a receiving node to determine a transmitter's fault-confinement state (Error Active vs. Error Passive) directly from the frame itself, without needing a separate diagnostic message. This supports network-wide fault visibility consistent with the same fault-confinement model used in Classical CAN.

### Interoperability and Coexistence

A CAN FD-capable transceiver can typically also transmit and receive Classical CAN frames, and a CAN FD network can include a mix of FD-capable and Classical-CAN-only nodes, subject to constraints:

- A Classical-CAN-only node cannot decode a CAN FD frame's data phase and will typically flag a form or stuff error upon encountering one, unless it is explicitly configured to tolerate/ignore FD frames.
- Because bitwise arbitration operates identically on the shared 11/29-bit identifier field for both frame types, Classical CAN and CAN FD frames can coexist on the same bus during arbitration; the FDF bit is what informs receivers to switch decoding rules for the remainder of the frame.
- Mixed-node networks generally require that all nodes at minimum tolerate (ignore without erroring) CAN FD frames, even if they cannot fully decode the payload, to avoid spurious Error Frames being generated by legacy nodes. [Inference: exact tolerance behavior is controller/transceiver-dependent; deployment in mixed networks should be validated against the specific hardware's CAN FD passive/tolerant mode support.]

### CAN FD Adoption Context

CAN FD has been widely adopted in automotive electronic control unit (ECU) networks (particularly powertrain and ADAS domains) and is referenced by higher-layer protocols including an extended variant of J1939 (J1939-15/17 for CAN FD) and CANopen FD (CiA 1301), which adapts the CANopen application layer's PDO/SDO mechanisms to take advantage of the larger 64-byte payload. [Inference: specific adoption timelines and market penetration figures are not verifiable from protocol specification documents alone and vary by industry segment and OEM.]

### Practical Implications for System Design

- **Higher effective throughput**: an 8x larger payload combined with a faster data-phase bit rate substantially reduces bus loading for the same amount of application data compared to segmenting the data across multiple Classical CAN frames.
- **Transceiver requirements**: CAN FD requires a transceiver rated for the intended data-phase bit rate; not all Classical CAN transceivers are FD-capable at higher rates even if protocol-tolerant.
- **Bit timing configuration complexity**: CAN FD controllers require two separate bit timing configurations (arbitration phase and data phase), commonly configured via distinct prescaler/segment register sets, increasing configuration complexity relative to Classical CAN's single bit timing register set.
- **Cable and topology sensitivity**: because the data phase runs at a higher bit rate, propagation delay budgets become tighter, making bus length, stub length, and termination quality more critical than in Classical CAN at lower speeds.

### Related Topics

- CAN Bit Timing and Synchronization Segments
- CAN Frame Formats and Bitwise Arbitration
- Error Handling and Fault Confinement in CAN
- CANopen FD (CiA 1301) and Extended PDO Mapping
- ISO 11898-2 Physical Layer Requirements for High-Speed CAN
- SAE J1939-15/17 CAN FD Extensions