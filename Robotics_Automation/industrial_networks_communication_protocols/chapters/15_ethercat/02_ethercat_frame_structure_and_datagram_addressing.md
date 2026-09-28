## EtherCAT Frame Structure and Datagram Addressing

### Overview

EtherCAT frame structure and datagram addressing define how a single Ethernet frame is organized to carry data for potentially dozens or hundreds of slave devices in one transmission, and how each slave identifies which portion of that frame belongs to it. This structure is what enables EtherCAT's processing-on-the-fly mechanism to function efficiently, allowing the master to exchange data with an entire network of devices within a single frame's transit time.

### Key Points

- **EtherCAT frame as a standard Ethernet frame carrying a special EtherType**: An EtherCAT frame uses a dedicated EtherType (`0x88A4`), placing it directly on Ethernet Layer 2 (similar in spirit to PROFINET RT's use of a dedicated EtherType), avoiding IP/UDP/TCP overhead for the time-critical process data path.
- **EtherCAT Datagram structure**: Within the EtherCAT frame, one or more **Datagrams** are carried sequentially, each with its own header (containing command type, address, length, and control fields), a data area, and a working counter field — allowing a single frame to address multiple slaves or slave groups through multiple datagrams.
- **Addressing modes**: EtherCAT supports several addressing modes within a datagram: **Auto-increment addressing** (each slave decrements/processes based on position in the physical chain, useful for addressing devices by their physical order without pre-configured addresses), **Fixed/Configured Station Addressing** (each slave is addressed by a specific configured node address, set during network initialization), and **Logical Addressing** (used with the most common EtherCAT process data exchange method, where slaves are mapped into a shared logical address space corresponding to their process data location, regardless of physical position).
- **Working Counter (WKC) mechanism**: Each datagram includes a Working Counter that starts at zero and is incremented by each slave that successfully processes (reads and/or writes) the datagram addressed to it; the master checks the final WKC value against the expected count after the frame returns, providing an efficient, single-value integrity check confirming all expected slaves correctly processed their portion of the frame without needing per-slave acknowledgment messages.
- **Logical addressing and process data mapping (most common in operation)**: During normal cyclic operation, EtherCAT typically uses Logical Addressing, where the master's process image (a contiguous block of memory representing all I/O data) is mapped directly onto slave device memory locations via pre-configured FMMU (Fieldbus Memory Management Unit) settings within each ESC, allowing very efficient single-datagram exchange of the entire network's process data in many configurations.
- **Frame size efficiency**: Because a single frame can carry the process data for the entire network (subject to the standard Ethernet frame size limit of 1518 bytes, or larger with jumbo frame support where applicable), EtherCAT achieves high data-to-overhead efficiency compared to protocols requiring a separate frame per device.
- **Multiple frames when needed**: If the total process data exceeds what a single standard Ethernet frame can carry, EtherCAT supports splitting data across multiple frames within a cycle, though single-frame operation is the typical, most efficient configuration for many applications. [Inference — the threshold at which multi-frame operation becomes necessary depends on total connected I/O data volume and specific master/hardware configuration.]

### EtherCAT Addressing Modes Comparison

| Addressing Mode | Basis | Typical Use |
| --- | --- | --- |
| Auto-increment addressing | Physical position in chain | Initial network scanning/topology detection |
| Fixed/Configured Station Addressing | Pre-configured node address | Explicit, address-specific access (e.g., diagnostics) |
| Logical Addressing | Shared logical process image via FMMU mapping | Standard cyclic process data exchange (most common) |

### EtherCAT Frame and Datagram Structure

```mermaid
graph TD
    A[Ethernet Frame Header<br/>EtherType 0x88A4] --> B[EtherCAT Header<br/>Frame Length, Type]
    B --> C[Datagram 1<br/>Header + Data + Working Counter]
    B --> D[Datagram 2<br/>Header + Data + Working Counter]
    B --> E[Datagram N<br/>Header + Data + Working Counter]
    E --> F[Ethernet Frame Trailer<br/>FCS - Frame Check Sequence]
```

### Working Counter Validation Flow

```mermaid
graph LR
    A[Master Sends Frame<br/>Datagram WKC Initialized to 0] --> B[Slave 1 Processes Datagram<br/>Increments WKC]
    B --> C[Slave 2 Processes Datagram<br/>Increments WKC]
    C --> D[Slave 3 Processes Datagram<br/>Increments WKC]
    D --> E[Frame Returns to Master]
    E --> F{Final WKC Matches<br/>Expected Slave Count?}
    F -->|Yes| G[All Slaves Processed Successfully]
    F -->|No| H[Fault - Missing or Failed Slave Response]
```

### Example: Logical Addressing in Process Data Exchange

1. **During network configuration**, the master assigns each slave's process data (inputs and outputs) a location within a shared logical address space, programming each slave's FMMU to map its local memory to the appropriate logical address range.
2. **During cyclic operation**, the master sends a single datagram using Logical Addressing that spans the entire logical address range covering all slaves' process data.
3. **As the frame passes through each slave**, its FMMU recognizes the portion of the logical address range mapped to its own memory, extracting/inserting only its relevant data — even though the datagram addresses a large combined range spanning many devices.
4. **Working Counter increments** with each slave that successfully processes its mapped portion, giving the master a single integrity check across the entire process data exchange without per-slave individual confirmation messages.

### Configuration Considerations

1. **Verify total process data fits efficiently within frame size constraints**: For very large networks, confirm whether single-frame or multi-frame cyclic operation applies, since this affects achievable cycle time.
2. **Use Fixed/Configured Station Addressing for diagnostic or configuration access**: While Logical Addressing handles routine cyclic exchange efficiently, direct diagnostic queries to a specific slave typically use its configured station address.
3. **Monitor Working Counter values as a primary diagnostic indicator**: An unexpected WKC value (lower than expected) is often the first and most direct indicator of a slave failure, communication fault, or misconfiguration, making WKC monitoring a standard diagnostic practice in EtherCAT troubleshooting.
4. **Account for FMMU configuration accuracy during commissioning**: Incorrect FMMU mapping can result in slaves reading/writing the wrong portion of the logical process image, so configuration tool-generated mappings should be verified against the actual device I/O layout.

### Conclusion

EtherCAT's frame structure — a single Ethernet frame carrying one or more datagrams, each with its own addressing and Working Counter — combined with Logical Addressing via FMMU mapping, is what allows the protocol to exchange process data for an entire network of slave devices within a single frame transmission, maximizing efficiency and minimizing overhead. The Working Counter mechanism additionally provides an elegant, low-overhead integrity check spanning the entire network without requiring individual per-slave acknowledgment traffic.

**Related Topics**

- FMMU (Fieldbus Memory Management Unit) Configuration
- EtherCAT Working Counter Diagnostics and Fault Isolation
- EtherCAT Slave Controller (ESC) Hardware Architecture
- Multi-Frame Cyclic Operation for Large EtherCAT Networks
- EtherCAT Network Topology Scanning and Auto-Increment Addressing
- CAN application protocol over EtherCAT (CoE) Object Dictionary