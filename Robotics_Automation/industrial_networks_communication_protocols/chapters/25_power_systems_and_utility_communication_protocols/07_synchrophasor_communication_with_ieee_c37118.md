## Synchrophasor Communication with IEEE C37.118

### Overview

IEEE C37.118 defines the measurement and data transmission standard for synchrophasors — time-synchronized, high-resolution phasor measurements of voltage and current used in Wide Area Monitoring Systems (WAMS) for real-time visibility into power system dynamics across an entire interconnection. Unlike traditional SCADA (which typically polls or receives data every few seconds), synchrophasor systems (via **Phasor Measurement Units, PMUs**) report time-stamped measurements dozens of times per second, enabling detection of grid oscillations, angular instability, and other dynamic phenomena invisible to conventional SCADA's slower reporting rate.

### The Synchrophasor Concept

**Key Points**

- A **phasor** represents a sinusoidal AC waveform's magnitude and phase angle as a single complex number; a **synchrophasor** is a phasor measurement referenced to a common, absolute time source (via GPS or another precise time reference) across all measuring devices, allowing phase angle measurements taken at geographically distant locations to be directly and meaningfully compared
- This absolute time reference is the defining innovation over earlier local phasor measurement approaches: without common time synchronization, a phase angle measured at one substation cannot be meaningfully compared to one measured hundreds of miles away, since each measurement would be referenced only to its own local zero-crossing rather than a shared absolute reference
- **PMUs (Phasor Measurement Units)**, standalone devices or functions integrated within protective relays/RTUs, compute synchrophasors from sampled voltage/current waveforms and timestamp each measurement using a GPS-derived time reference, typically achieving sub-microsecond timing accuracy

### IEEE C37.118 Standard Structure

**Key Points**

- **IEEE C37.118.1**: defines the synchrophasor measurement itself — required accuracy (specified via the **Total Vector Error, TVE**, a combined magnitude and phase angle error metric), reporting rates, and performance requirements under both steady-state and dynamic (transient) conditions
- **IEEE C37.118.2**: defines the data transmission format and communication protocol for conveying synchrophasor data from PMUs to **Phasor Data Concentrators (PDCs)** and ultimately to monitoring/analysis applications, specifying message framing (Configuration, Data, Header, and Command frames) independent of the underlying physical transport
- This split between measurement performance requirements (.1) and communication format (.2) parallels the general pattern seen across several protocols in this domain, separating "what accuracy/content is required" from "how it's packaged for transmission"

### Message Frame Types

```mermaid
flowchart TB
    A[PMU] -->|Configuration Frame - describes data content| B[PDC]
    A -->|Data Frame - actual measurements, sent continuously| B
    A -->|Header Frame - human-readable descriptive text| B
    B -->|Command Frame - start/stop/configuration requests| A
```

**Key Points**

- **Configuration Frame**: sent once (or upon request/change) to describe the structure of subsequent Data Frames — how many phasors are included, their names, scaling factors, nominal frequency, and reporting rate — allowing a PDC or monitoring application to correctly parse the compact Data Frames that follow without needing this descriptive information repeated in every message
- **Data Frame**: the continuously transmitted frame carrying the actual synchrophasor measurements (magnitude and angle for each monitored phasor), frequency and rate-of-change-of-frequency (ROCOF), and status flags, sent at the configured reporting rate (commonly 30 or 60 frames per second in North American deployments,910 with variations by region and application)
- **Header Frame**: an optional, human-readable descriptive text frame, primarily useful for diagnostic/documentation purposes rather than automated processing
- **Command Frame**: sent from the receiving system (PDC or application) to the PMU, used to start/stop data transmission, request configuration information, or adjust certain PMU parameters remotely

### Phasor Data Concentrators (PDCs) and Hierarchical Aggregation

```mermaid
flowchart TB
    PMU1[PMU - Substation A] --> PDC1[Local PDC]
    PMU2[PMU - Substation B] --> PDC1
    PMU3[PMU - Substation C] --> PDC2[Local PDC]
    PMU4[PMU - Substation D] --> PDC2
    PDC1 --> SuperPDC[Super/Regional PDC]
    PDC2 --> SuperPDC
    SuperPDC --> WAMS[Wide Area Monitoring Application]
```

**Key Points**

- A **PDC (Phasor Data Concentrator)** aggregates streams from multiple PMUs, time-aligning measurements that arrive with slightly different network transit delays into a single, correctly time-correlated combined output stream — a critical function given that individual PMU measurements, despite having accurate absolute timestamps, may arrive at the PDC at different times due to varying network path latencies
- Hierarchical PDC architectures (local PDCs aggregating substation-level PMUs, feeding into regional or system-level "super PDCs") are common in large interconnections, reflecting the practical reality that a continent-scale wide-area monitoring system cannot feasibly have every individual PMU stream connect directly to a single central analysis application
- **Latency budgeting** across this multi-tier aggregation path is a significant design consideration for wide-area monitoring applications intended for near-real-time situational awareness or, in more advanced deployments, wide-area protection/control schemes, since each aggregation hop adds processing and buffering delay to the overall end-to-end latency from measurement to application

### Time Synchronization Requirements

**Key Points**

- PMU time synchronization commonly relies on **GPS (or other GNSS) time reference**, providing the absolute time source against which each PMU's local sampling clock is disciplined, typically achieving the sub-microsecond accuracy required for the TVE performance requirements specified in IEEE C37.118.1
- Loss of GPS/GNSS time reference (due to antenna failure, jamming, or signal degradation) degrades a PMU's timestamp accuracy and is a recognized operational vulnerability, given the entire synchrophasor concept's dependence on precise, common time reference across geographically distributed devices; PMUs typically report a time-quality/synchronization status flag within the Data Frame allowing downstream applications to detect and appropriately handle degraded timing conditions
- [Inference] GPS spoofing and jamming represent a recognized potential concern for synchrophasor infrastructure specifically because of this fundamental dependence on external time reference accuracy, and this concern has contributed to interest in alternative or backup precise timing sources (such as terrestrial time distribution or PTP-based alternatives) as a resilience measure in some wide-area monitoring system designs, though [Unverified] the extent of alternative-timing-source deployment across the installed synchrophasor infrastructure base varies and should be verified against specific system documentation

### Applications: WAMS, WAPC, and Beyond

**Key Points**

- **Wide Area Monitoring Systems (WAMS)**: the foundational application category, providing system operators with real-time visibility into inter-area oscillations, voltage stability margins, and angular separation between different parts of the interconnection — phenomena that occur on timescales and with spatial characteristics that traditional SCADA's slower reporting rate cannot adequately capture
- **Wide Area Protection and Control (WAPC)**: more advanced applications that use synchrophasor data not merely for operator situational awareness but to trigger automated remedial actions (such as controlled load shedding or generation adjustment) in response to detected system instability conditions, representing a higher-criticality, lower-latency-tolerance application tier than pure monitoring
- **Oscillation detection and mode analysis**: using synchrophasor data's high reporting rate to identify and characterize inter-area oscillation modes (a well-documented power system dynamic phenomenon), supporting both real-time operator alerting and offline analysis for identifying underlying causes and appropriate damping control responses
- [Inference] The distinction between monitoring-only (WAMS) and closed-loop control (WAPC) applications carries meaningfully different reliability, latency, and redundancy engineering requirements, with WAPC-class applications generally warranting substantially more rigorous communication path redundancy and validated data quality assurance given the potential for automated control action based on the synchrophasor data

### Relationship to Substation Automation Infrastructure

**Key Points**

- PMU functionality is increasingly integrated directly into modern protective relays and merging units already deployed as part of IEC 61850-based substation automation, rather than requiring entirely separate, standalone PMU hardware in every case — meaning some substations' synchrophasor capability may be more of a configuration/licensing consideration on already-installed protection IEDs than a wholly separate infrastructure deployment
- Synchrophasor data transport commonly rides on the same substation communication infrastructure (station bus Ethernet, WAN backhaul used for SCADA/DNP3 traffic) as other substation automation traffic, meaning the network design and quality-of-service considerations discussed for GOOSE/SV and general substation networking are directly relevant to ensuring synchrophasor data streams also meet their own timing and reliability requirements without contending excessively with other substation traffic

### Data Volume and Historian Considerations

**Key Points**

- [Inference] Given typical reporting rates of 30-60 frames per second per PMU, and modern installations potentially involving hundreds to thousands of PMUs across a large interconnection, synchrophasor systems generate substantially higher data volumes than traditional SCADA telemetry, driving the need for purpose-built synchrophasor data historians capable of efficiently storing and querying this high-resolution time-series data for both real-time application consumption and later forensic/planning analysis (such as post-disturbance event reconstruction)
- Standardized data exchange and archival considerations increasingly intersect with the broader CIM (Common Information Model) and utility enterprise data integration landscape referenced in smart grid contexts, as synchrophasor-derived insights increasingly feed into broader grid analytics, planning, and operational decision-support systems beyond the standalone WAMS application itself

### Related Topics

- Phasor Data Concentrator (PDC) Time Alignment and Buffering Algorithms
- Wide Area Protection and Control (WAPC) Scheme Design Considerations
- GPS/GNSS Timing Vulnerabilities and Backup Time Source Architectures
- IEC 61850 Architecture for Substation Automation (comparative/integration reference)
- Inter-Area Oscillation Detection and Power System Dynamic Analysis
- Synchrophasor Data Historian Architecture and CIM Integration