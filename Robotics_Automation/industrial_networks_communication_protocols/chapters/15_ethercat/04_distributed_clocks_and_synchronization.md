## Distributed Clocks and Synchronization

### Overview

Distributed Clocks (DC) is the EtherCAT mechanism that provides sub-microsecond time synchronization across all participating slave devices in a network, forming the timing foundation required for applications demanding tightly coordinated multi-axis motion or precisely correlated data sampling. Unlike protocols that rely purely on cyclic frame arrival timing for coordination, EtherCAT's Distributed Clocks give each slave an independently running but continuously corrected local clock, synchronized to a common reference with very high precision.

### Key Systems and Concepts

- **Reference Clock selection**: One slave device in the network — typically the first DC-capable slave — is designated as the **Reference Clock**, serving as the time base to which all other DC-capable slaves synchronize their local clocks.
- **Propagation delay measurement**: During network initialization, the master measures the precise propagation delay between the Reference Clock and every other DC-capable slave by exploiting the known, fixed physical topology and timestamp exchange, accounting for the actual signal transit time through each segment of cable and through each slave's processing.
- **Offset compensation**: Once propagation delays are known, each slave's local clock offset relative to the Reference Clock is calculated and continuously corrected, compensating not only for initial offset but for clock drift (since no two independent oscillators run at exactly the same rate) through ongoing periodic correction.
- **System Time distribution mechanism**: The Reference Clock's time value is embedded within the cyclic EtherCAT frame itself (rather than requiring separate synchronization messages), meaning synchronization data rides along with the same process data exchange frame — an efficient design consistent with EtherCAT's broader philosophy of minimizing overhead.
- **Precision achievable**: EtherCAT Distributed Clocks commonly achieve synchronization accuracy in the range of under 1 microsecond (often cited as approximately 100 nanoseconds or better in typical configurations) across the network, sufficient for demanding synchronized motion control applications. [Inference — exact achievable precision depends on network size, topology, and specific ESC hardware generation, and should be verified against EtherCAT Technology Group (ETG) reference specifications for the configuration in use.]
- **Use in synchronized motion (SYNC signals)**: DC-synchronized slaves can generate precisely timed SYNC0/SYNC1 interrupt signals to their local application processor, allowing, for example, multiple servo drives to sample position feedback or update output commands at exactly the same instant across the network — the mechanism underlying tightly coordinated multi-axis motion profiles.
- **Application beyond motion control**: Beyond motion synchronization, Distributed Clocks also enable precisely time-stamped data acquisition across distributed sensors, useful in applications requiring correlated measurement across multiple physically separated points (e.g., vibration analysis across multiple sensor locations on a large machine).

### Distributed Clock Synchronization Architecture

```mermaid
graph TD
    A[Reference Clock<br/>Typically First DC Slave] -->|System Time in Cyclic Frame| B[Slave 2<br/>Local Clock Corrected]
    A -->|System Time in Cyclic Frame| C[Slave 3<br/>Local Clock Corrected]
    A -->|System Time in Cyclic Frame| D[Slave N<br/>Local Clock Corrected]
    B --> E[SYNC0-SYNC1 Signal<br/>Precisely Timed Local Interrupt]
    C --> F[SYNC0-SYNC1 Signal<br/>Precisely Timed Local Interrupt]
    D --> G[SYNC0-SYNC1 Signal<br/>Precisely Timed Local Interrupt]
```

### Synchronization Establishment Sequence

```mermaid
graph LR
    A[Master Measures Propagation Delay<br/>to Each DC Slave] --> B[Delay Values Written to Each Slave's ESC]
    B --> C[Reference Clock Time Distributed<br/>via Cyclic Frame System Time Field]
    C --> D[Each Slave Corrects Local Clock<br/>Offset and Drift]
    D --> E[Continuous Ongoing Correction<br/>Each Cycle]
```

### DC-Enabled vs. Non-DC Operation Comparison

| Characteristic | Without Distributed Clocks | With Distributed Clocks |
| --- | --- | --- |
| Cross-device timing coordination | Approximate, based on frame arrival | Precise, sub-microsecond synchronized time base |
| Suitable for synchronized multi-axis motion | Generally insufficient | Well-suited |
| Data timestamping across devices | Not precisely correlated | Precisely correlated via shared System Time |
| Overhead | Lower (no DC-related processing) | Additional ESC-level processing, embedded in existing frame |

### Example: DC in a Multi-Axis Synchronized Motion Application

1. **Network commissioning**: During startup, the master measures propagation delay to each of the network's servo drives and writes the corresponding compensation values into each drive's ESC.
2. **Reference Clock establishment**: The first DC-capable slave in the topology is established as the Reference Clock, and its System Time value begins distributing via the cyclic EtherCAT frame to all other slaves.
3. **SYNC signal generation**: Each drive's ESC generates a SYNC0 interrupt at a precisely coordinated instant (relative to the shared System Time), triggering the drive's application processor to simultaneously sample position feedback or apply a new command value.
4. **Result**: Multiple axes execute coordinated motion (e.g., a cam-profile-synchronized packaging mechanism) with position updates occurring at effectively the same instant across all drives, despite each drive's application processor running its own local control loop independently.

### Configuration Considerations

1. **Ensure adequate DC-capable slave placement, particularly the Reference Clock choice**: The Reference Clock's position and stability characteristics influence overall network synchronization quality; engineering tools typically handle Reference Clock selection automatically, but verifying the selection aligns with network design intent is good practice.
2. **Validate synchronization accuracy during commissioning**: Diagnostic tools can report achieved synchronization jitter/accuracy across DC slaves, which should be checked against the application's required precision, particularly for demanding motion synchronization use cases.
3. **Account for topology changes requiring re-measurement**: Since propagation delay compensation is based on the specific physical topology, adding or reordering DC slaves requires the master to re-measure and reconfigure delay compensation values, similar in spirit to PROFINET IRT's topology-dependent scheduling.
4. **Confirm SYNC signal usage aligns with device capability**: Not all applications or devices utilize SYNC0/SYNC1 interrupts identically; application-specific configuration (e.g., which SYNC signal drives which internal device function) should follow device manufacturer guidance.

### Conclusion

EtherCAT's Distributed Clocks mechanism provides the sub-microsecond, network-wide time synchronization foundation that enables tightly coordinated multi-axis motion control and precisely correlated distributed data acquisition, achieved efficiently by embedding System Time distribution within the existing cyclic frame rather than requiring separate synchronization traffic. This positions EtherCAT's synchronization capability as comparable in application scope to PROFINET IRT and CIP Sync/Motion, while achieving it through a mechanism deeply integrated with EtherCAT's broader processing-on-the-fly architecture.

**Related Topics**

- EtherCAT Slave Controller (ESC) Hardware Architecture
- SYNC0/SYNC1 Signal Configuration for Application Timing
- Propagation Delay Measurement and Topology-Dependent Compensation
- Multi-Axis Motion Control Application Design Using EtherCAT
- CIP Sync Comparison (IEEE 1588 PTP-Based Alternative Approach)
- PROFINET IRT Comparison (Time-Slicing vs. Distributed Clock Approach)