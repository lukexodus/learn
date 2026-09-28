## Vehicle Diagnostic Protocols: OBD-II and UDS

### Overview

Vehicle diagnostic protocols provide standardized mechanisms for reading fault codes, monitoring live sensor data, and performing service/reprogramming operations on vehicle ECUs. Two related but distinct standards dominate this space: **OBD-II** (On-Board Diagnostics, a regulatory-mandated emissions-focused standard) and **UDS** (Unified Diagnostic Services, ISO 14229, a broader manufacturer diagnostic services framework used across the full vehicle, not limited to emissions). Both commonly operate atop CAN (via ISO 15765) in modern vehicles, with UDS also increasingly carried over Ethernet via DoIP.

### OBD-II: Regulatory Emissions Diagnostics

**Key Points**

- OBD-II (SAE J1962 connector, ISO 15031/SAE J1979 protocol) is mandated by regulatory bodies (US EPA/CARB from the mid-1990s, EU EOBD from the early 2000s) primarily to standardize emissions-related fault monitoring and enable uniform roadside/inspection testing across all vehicle manufacturers
- The standard defines 10 fixed **Modes** (Mode 01 - Current Data, Mode 02 - Freeze Frame Data, Mode 03 - Stored DTCs, Mode 04 - Clear DTCs, Mode 05 - O2 Sensor Test Results, Mode 06 - On-Board Monitoring Test Results, Mode 07 - Pending DTCs, Mode 08 - Control of On-Board Systems, Mode 09 - Vehicle Information, Mode 0A - Permanent DTCs), each addressing a specific category of emissions-related diagnostic function
- **PIDs (Parameter IDs)** within Mode 01/02 define specific standardized data elements (e.g., PID 0x0C = Engine RPM, PID 0x0D = Vehicle Speed, PID 0x05 = Engine Coolant Temperature), allowing any generic OBD-II scan tool to read basic emissions-related live data from any compliant vehicle regardless of manufacturer
- The physical connector (16-pin J1962) and its pinout are standardized, but the underlying physical/data-link protocol carried over those pins has varied historically (ISO 9141-2, SAE J1850 PWM/VPW in older vehicles, now converged predominantly on ISO 15765 CAN-based signaling in modern vehicles)

### DTC Structure in OBD-II

**Key Points**

- OBD-II DTCs follow a standardized 5-character format: a letter (P=Powertrain, B=Body, C=Chassis, U=Network/Communication) followed by 4 digits
- The first digit after the letter distinguishes generic/standardized codes (0) from manufacturer-specific codes (1), with the remaining digits identifying the specific fault category and detail
- Example: **P0301** decodes as Powertrain (P), generic/SAE-standardized code (0), fault category 3xx (ignition system/misfire), specifically cylinder 1 misfire detected
- This standardized structure is what allows inexpensive generic OBD-II readers to interpret basic powertrain fault codes across virtually any manufacturer, though full detail and manufacturer-specific codes (the "1" series) typically require manufacturer-specific documentation or proprietary scan tool databases

### UDS (ISO 14229): The Broader Diagnostic Services Framework

**Key Points**

- UDS defines a much broader set of **diagnostic services**, identified by Service Identifiers (SIDs), covering not just emissions/fault-code reading but ECU reprogramming, security access, routine control, input/output control, and session management across the entire vehicle's ECU population — not limited to powertrain/emissions
- Where OBD-II's Mode structure is fixed and largely emissions-scoped, UDS services are used across essentially all modern ECU types (body, chassis, infotainment, ADAS) for both aftermarket service diagnostics and OEM manufacturing/engineering diagnostics
- UDS runs atop ISO 15765-2 (also referred to as ISO-TP, the CAN Transport Protocol layer) for CAN-based implementations, or atop DoIP (ISO 13400) for Ethernet-based implementations, decoupling the diagnostic service layer from the specific underlying transport

### Key UDS Services

| SID (hex) | Service Name | Purpose |
| --- | --- | --- |
| 0x10 | Diagnostic Session Control | Switch between default, programming, extended diagnostic sessions |
| 0x11 | ECU Reset | Command a hard or soft ECU reset |
| 0x14 | Clear Diagnostic Information | Clear stored DTCs |
| 0x19 | Read DTC Information | Read stored/pending/confirmed DTCs and related data |
| 0x22 | Read Data By Identifier | Read a specific data element by its Data Identifier (DID) |
| 0x27 | Security Access | Seed/key challenge-response to unlock protected diagnostic functions |
| 0x2E | Write Data By Identifier | Write configuration data to a specific DID |
| 0x31 | Routine Control | Start/stop/query a defined diagnostic routine (e.g., a self-test) |
| 0x34/0x36/0x37 | Request/Transfer/Exit Transfer | Multi-frame data transfer, commonly used for ECU flashing |
| 0x3E | Tester Present | Keep-alive signal maintaining an active diagnostic session |

### UDS Session and Security Access Flow

```mermaid
sequenceDiagram
    participant Tool as Diagnostic Tool
    participant ECU
    Tool->>ECU: Diagnostic Session Control (Extended Session)
    ECU->>Tool: Positive Response
    Tool->>ECU: Security Access - Request Seed (0x27, subfunction odd)
    ECU->>Tool: Seed Value
    Tool->>Tool: Compute Key from Seed (manufacturer-specific algorithm)
    Tool->>ECU: Security Access - Send Key (0x27, subfunction even)
    ECU->>Tool: Positive Response (access granted) or Negative Response (invalid key)
    Tool->>ECU: Write Data By Identifier / Routine Control (now authorized)
```

**Key Points**

- **Security Access (0x27)** implements a seed-key challenge-response scheme: the ECU issues a pseudo-random seed, the tester computes a key using a manufacturer-proprietary algorithm (often incorporating cryptographic functions in modern implementations), and the ECU validates the returned key before unlocking protected services
- Multiple **security access levels** are common, gating increasingly sensitive operations (e.g., a lower level for routine service functions, a higher level required for ECU reprogramming or safety-parameter changes)
- Repeated invalid key attempts typically trigger a lockout/delay mechanism to resist brute-force attacks against the seed-key algorithm, a security property with increasing regulatory and engineering emphasis as remote/networked diagnostic access (via DoIP or telematics-connected diagnostic paths) has expanded the exposure of these interfaces beyond physical, in-vehicle-only access

### ECU Reprogramming Flow (Simplified)

```mermaid
flowchart TD
    A[Diagnostic Session Control: Programming Session] --> B[Security Access: Unlock Programming]
    B --> C[Request Download 0x34: Specify Address, Size]
    C --> D[Transfer Data 0x36: Multiple Blocks]
    D --> E{More Blocks?}
    E -->|Yes| D
    E -->|No| F[Request Transfer Exit 0x37]
    F --> G[ECU Reset 0x11: Apply New Software]
```

**Key Points**

- ECU flashing over UDS requires entering a dedicated **Programming Session** (a distinct diagnostic session state from the default/extended sessions used for routine reads), during which normal application execution is typically suspended in favor of a bootloader-mode operation
- **Request Download (0x34)** specifies the target memory address and data size before the actual payload transfer begins via repeated **Transfer Data (0x36)** service calls, each carrying a block of the new software image
- CRC/checksum validation of the transferred image, along with a final **Request Transfer Exit (0x37)**, confirms successful, complete transfer before the ECU commits to running the new software, guarding against a corrupted or incomplete flash leaving the ECU in an unusable state
- [Inference] Production reprogramming procedures generally incorporate additional safeguards beyond the base UDS service sequence — such as dual-image/fallback bootloader schemes and cryptographic signature verification of the software image — given the severe consequences of a failed or malicious ECU reprogram, though the specific safeguard architecture is implementation-dependent and not mandated by the UDS standard itself

### DoIP: UDS over Ethernet

**Key Points**

- **DoIP (ISO 13400, Diagnostics over Internet Protocol)** carries UDS services over standard IP/Ethernet transport, addressing the substantially higher throughput demands of modern ECU software reprogramming (multi-gigabyte software images in some centralized-compute architectures) that would be impractically slow over CAN's bandwidth
- DoIP introduces vehicle discovery (identifying available ECUs and their logical addresses over the network) and routing activation procedures analogous in purpose to UDS session/security concepts but adapted for an IP-addressed, potentially multi-hop Ethernet topology
- Increasingly used for both in-vehicle diagnostic access (via an Ethernet-equipped OBD connector or dedicated diagnostic Ethernet port) and remote/OTA-adjacent reprogramming workflows, where a backend system initiates or supports a reprogramming session over a network path extending beyond the vehicle itself

### OBD-II versus UDS: Relationship and Overlap

**Key Points**

- OBD-II and UDS are not mutually exclusive; many modern vehicles implement OBD-II Mode services essentially as a constrained, standardized subset accessible through the same physical connector and often the same underlying CAN/ISO-TP transport that carries full UDS traffic for manufacturer-specific diagnostics
- A generic consumer scan tool typically only exercises the OBD-II Mode/PID subset, while OEM dealership tools and specialized aftermarket tools implement the fuller UDS service set (including security-access-gated services) using manufacturer-specific DID and DTC databases
- [Unverified] Exact implementation details of how a given manufacturer partitions OBD-II-mandated functionality versus proprietary UDS-based diagnostics vary by OEM and model year, and precise service/DID mappings for a specific vehicle should be obtained from that manufacturer's diagnostic documentation rather than assumed generically

### Example: Reading a DTC via UDS (Service 0x19)



```
Request:  19 02 09          (Read DTC by status mask: 0x09 = confirmed + pending)
Response: 59 02 09 [DTC1_High][DTC1_Mid][DTC1_Low][DTC1_Status] [DTC2...] ...

Where:
19 = Read DTC Information SID
02 = Subfunction: reportDTCByStatusMask
09 = Status mask requested
59 = Positive response SID (0x19 + 0x40)
```

**Key Points**

- The positive response SID convention (request SID + 0x40) is a consistent pattern across all UDS services, allowing a diagnostic tool to quickly distinguish a positive response from a negative response (which instead returns SID 0x7F followed by the original SID and a negative response code such as 0x31 "Request Out of Range" or 0x33 "Security Access Denied")
- Negative Response Codes (NRCs) are themselves standardized across the UDS specification, providing consistent, tool-interpretable failure reasons across different manufacturers' ECU implementations

### Related Topics

- ISO 15765-2 (ISO-TP) Transport Protocol Segmentation Details
- UDS Security Access Algorithm Design and Cryptographic Seed-Key Schemes
- DoIP Vehicle Discovery and Routing Activation Procedures
- WWH-OBD (World-Wide Harmonized OBD) and Regional Emissions Standard Variations
- Secure Boot and Signed Firmware Verification in ECU Reprogramming
- Remote Diagnostics and OTA-Integrated Diagnostic Session Management