## EtherCAT Working Principle and Processing on the Fly

### Overview

EtherCAT (Ethernet for Control Automation Technology), developed by Beckhoff and standardized within IEC 61158, achieves its characteristic sub-microsecond determinism through a fundamentally different mechanism than PROFINET or EtherNet/IP: rather than each node fully receiving, processing, and re-transmitting a frame (store-and-forward), EtherCAT slave devices read and insert data directly into a single passing frame as it flows through their hardware at wire speed — a technique known as "processing on the fly."

### Key Points

- **Single telegram traverses the entire network**: In a standard EtherCAT cycle, the master sends one Ethernet frame containing a telegram addressed to all slave devices; this single frame physically passes through every slave device in the network (in a logical ring, physically often a line/daisy-chain) before returning to the master, rather than the master exchanging separate frames with each device individually.
- **Processing on the fly via the EtherCAT Slave Controller (ESC)**: Each EtherCAT slave device contains a dedicated hardware chip, the ESC (EtherCAT Slave Controller), which reads data addressed to that slave and writes response data into the same frame as it passes through — entirely in hardware, without the frame being buffered, processed by a general-purpose CPU, and re-transmitted as a new frame (avoiding the store-and-forward latency inherent to standard Ethernet switching).
- **No standard switches required**: Because each slave's ESC has two (or more) integrated Ethernet ports functioning essentially as a specialized pass-through, EtherCAT networks are wired in a logical ring/line topology directly between slave devices, without requiring external switches — the "switching" function is embedded in each device's ESC hardware.
- **Extremely low per-node processing delay**: Since data extraction/insertion happens in dedicated ESC hardware logic rather than software/firmware processing, the per-node delay introduced by each slave is on the order of nanoseconds, allowing very large numbers of nodes to be included within a single, very short communication cycle. [Inference — specific per-node delay figures are ESC-hardware-generation-dependent and should be verified against current Beckhoff/ETG technical documentation.]
- **Full-duplex ring utilization**: The single telegram travels out through the "forward" path of the ring/line and returns via the "return" path (utilizing both directions of the full-duplex physical link), with the last slave device in the chain reflecting the frame back toward the master, effectively using the full-duplex nature of Ethernet to complete the logical ring using a physical line topology.
- **Master implemented in software**: Unlike slaves (which require ESC hardware), the EtherCAT Master is typically implemented in software running on a standard industrial PC or PLC with a standard Ethernet NIC — no special master hardware is required, since the determinism-critical processing-on-the-fly behavior resides entirely in the slave devices.
- **Datagram addressing within the telegram**: A single EtherCAT frame (telegram) can contain multiple datagrams, each addressed to a specific slave device (or group), allowing the master to exchange data with many devices within one frame transmission rather than requiring a separate frame per device — this is central to EtherCAT's efficiency at very short cycle times.

### EtherCAT vs. Standard Store-and-Forward Switching

| Characteristic | Standard Switched Ethernet (Store-and-Forward) | EtherCAT (Processing on the Fly) |
| --- | --- | --- |
| Frame handling per node | Full receive, buffer, process, re-transmit | Read/write while frame passes through, in hardware |
| Per-node delay | Higher (microseconds, switch/CPU dependent) | Very low (nanoseconds, dedicated ASIC) |
| Switching hardware required | Yes (standard managed/unmanaged switches) | No (ESC hardware embedded in each slave) |
| Frames per cycle | Often one frame per device exchange | Single frame addresses all slaves in one pass |
| Master hardware requirement | N/A | Standard NIC (software-based master) |

### EtherCAT Telegram Flow Through the Ring

```mermaid
graph LR
    M[EtherCAT Master<br/>Software-based] -->|Single Telegram Sent| S1[Slave 1 - ESC<br/>Reads-Writes on the Fly]
    S1 --> S2[Slave 2 - ESC<br/>Reads-Writes on the Fly]
    S2 --> S3[Slave 3 - ESC<br/>Reads-Writes on the Fly]
    S3 -->|Last Slave Reflects Frame| S2R[Return Path]
    S2R --> S1R[Return Path]
    S1R -->|Telegram Returns with All Data| M
```

### Datagram Structure Within a Single Telegram

```mermaid
graph TD
    A[Single EtherCAT Ethernet Frame] --> B[Datagram 1 - Addressed to Slave 1]
    A --> C[Datagram 2 - Addressed to Slave 2]
    A --> D[Datagram 3 - Addressed to Slave 3]
    A --> E[Datagram N - Addressed to Slave N]
```

### Example: Cycle Time Implication of Processing on the Fly

1. **Master initiates the cycle** by sending a single telegram containing datagrams for all connected slaves (e.g., 20 servo drives in a packaging machine).
2. **Telegram passes through each slave sequentially**, with each ESC extracting its addressed output data and inserting its input/status data, adding only nanosecond-scale delay per node.
3. **Telegram returns to the master** after traversing the full ring, now containing updated input data from all 20 slaves — all within a single frame transmission and return.
4. **Resulting cycle time**: Because the dominant delay is propagation and minimal per-node hardware processing rather than repeated full frame store-and-forward cycles, EtherCAT can achieve cycle times in the range of tens of microseconds even with many nodes — substantially faster than typical achievable cycle times with store-and-forward-based protocols at similar node counts. [Inference — specific achievable cycle times depend on node count, telegram size, and physical cable length, and should be verified against EtherCAT Technology Group (ETG) reference figures for the specific configuration.]

### Conclusion

EtherCAT's processing-on-the-fly mechanism — reading and writing data directly within a single passing telegram via dedicated ESC hardware in each slave — fundamentally differs from the store-and-forward switching model underlying PROFINET and EtherNet/IP, eliminating per-node switching latency almost entirely and enabling very short cycle times even across large numbers of nodes. This architecture trades the requirement for specialized ESC hardware in every slave device for extremely low, hardware-guaranteed determinism, positioning EtherCAT among the fastest-cycle-time industrial Ethernet protocols in common use.

**Related Topics**

- EtherCAT Slave Controller (ESC) Hardware Architecture
- EtherCAT Network Topology and Cable Redundancy Options
- Distributed Clocks and Synchronization in EtherCAT
- EtherCAT State Machine (Init/Pre-Op/Safe-Op/Op)
- CAN application protocol over EtherCAT (CoE) Object Dictionary
- EtherCAT Master Software Implementation Considerations