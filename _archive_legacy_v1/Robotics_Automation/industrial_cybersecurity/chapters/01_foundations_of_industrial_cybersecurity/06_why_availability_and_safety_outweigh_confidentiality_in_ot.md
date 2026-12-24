## Why Availability and Safety Outweigh Confidentiality in OT

### Overview

The traditional information security priority ordering — Confidentiality, Integrity, Availability (the CIA triad) — is inverted in operational technology environments. In OT, the practical priority ordering is typically Availability and Safety first, Integrity second, and Confidentiality last. This is not a matter of OT security being "less rigorous" than IT security; it reflects a fundamentally different risk model, where the consequences of a security control failure manifest as physical harm or process disruption rather than primarily as data exposure.

### The Physical Consequence Model

**Key Points**

- In IT, a worst-case security failure typically results in data exfiltration, financial loss, or reputational damage — serious, but generally recoverable through remediation, disclosure, and financial/legal processes.
- In OT, a worst-case security failure can result in equipment destruction, environmental release, or loss of human life, because the systems being protected directly control physical processes — turbines, valves, chemical reactors, electrical switchgear.
- This distinction is often summarized by the term **cyber-physical impact** or **kinetic impact**: consequences that manifest in the physical world rather than remaining confined to data or computing resources.
- Because physical consequences can be irreversible (a ruptured pipeline, a destroyed centrifuge, a fatality), OT risk models weight the prevention of unsafe or unavailable states far more heavily than the protection of data confidentiality.

### Why Availability Is Prioritized

**Key Points**

- Many industrial processes are continuous and cannot be safely or economically interrupted. Unplanned shutdown of a chemical reactor, power generation turbine, or water treatment process can itself create hazardous conditions (e.g., uncontrolled reactions, cascading power grid instability) beyond the mere cost of lost production.
- Restart procedures for many industrial processes (e.g., blast furnaces, refineries) are lengthy, costly, and sometimes hazardous in themselves, meaning that even a brief unplanned outage can have consequences disproportionate to its duration.
- Security controls common in IT — such as aggressive automatic patching, frequent reboots, or active vulnerability scanning — can themselves cause availability disruptions in OT if applied without adaptation, since PLCs and RTUs may have limited processing headroom or lack graceful handling of unexpected network traffic.
- This is why OT security practice favors passive network monitoring (deep packet inspection on a network tap or span port) over active scanning, and favors scheduled maintenance windows over automatic patch deployment.

### Why Safety Is a Distinct, Elevated Priority

**Key Points**

- Safety in OT is typically handled by a dedicated **Safety Instrumented System (SIS)**, architecturally and often physically separate from the Basic Process Control System (BPCS), specifically so that a compromise or failure of the control system does not also compromise the safety function.
- SIS design follows functional safety standards such as **IEC 61508** and **IEC 61511**, which define a **Safety Integrity Level (SIL)** rating quantifying the probability of a safety function failing on demand.
- The **TRITON/TRISIS malware** (discovered in 2017) is the seminal case demonstrating why safety must be treated as a security priority distinct from availability or integrity: the malware specifically targeted Schneider Electric Triconex Safety Instrumented Systems, attempting to reprogram safety controllers at a petrochemical facility. Had it succeeded without triggering a safe shutdown, the potential consequence was catastrophic physical harm, not merely data loss or process downtime.
- This incident is widely cited as the first publicly known malware designed specifically to target safety systems rather than merely production or supervisory control systems, marking safety as an explicit, distinct target category for OT-focused adversaries. [Unverified: attribution and precise operator intent details for TRITON/TRISIS remain a matter of ongoing analysis by different threat intelligence organizations; the technical capability and targeting of the SIS itself is well documented.]

### Why Confidentiality Is Comparatively Deprioritized

**Key Points**

- Much OT process data (e.g., a specific tank's fill level, a specific valve's open/closed state) has limited standalone value to an external adversary compared to, for example, a database of customer financial records or personally identifiable information.
- Encryption, which is a primary tool for confidentiality, introduces processing latency — a concern in real-time control loops where deterministic, low-latency communication (often on the order of milliseconds) is required for safe and correct process control. Many legacy protocols (Modbus, DNP3) were designed without encryption partly for this reason. [Inference: while historical protocol design certainly reflects real-time performance constraints of the era, contemporary hardware in many cases can support lightweight encryption; ongoing protocol modernization efforts (e.g., DNP3 Secure Authentication, OPC UA's built-in security) reflect an evolving reassessment of this tradeoff rather than a permanent architectural limitation.]
- This is not to say confidentiality is irrelevant in OT — proprietary process recipes, control logic, or production data can have significant intellectual property or competitive value, and its protection matters for those specific assets. It simply is not typically the dominant driver of security architecture the way availability and safety are.
- Some OT-adjacent information (network topology, control logic, vendor/firmware versions) does warrant confidentiality protection specifically because its disclosure could enable a more effective *availability or integrity* attack — illustrating that confidentiality still supports the higher-priority goals rather than standing independently as the top concern.

```mermaid
graph LR
    subgraph IT_Priority["Typical IT Priority Order"]
        C1[Confidentiality] --> I1[Integrity] --> A1[Availability]
    end
    subgraph OT_Priority["Typical OT Priority Order"]
        S2[Safety] --> A2[Availability] --> I2[Integrity] --> C2[Confidentiality]
    end
```

### Practical Implications for Security Architecture

**Key Points**

- **Patch management**: OT patches are typically applied during scheduled maintenance windows after vendor validation, rather than automatically upon release, to avoid unplanned downtime or unexpected interactions with control logic.
- **Monitoring approach**: Passive, out-of-band network monitoring (via SPAN ports/network taps) is favored over active vulnerability scanning, since scanning traffic has been documented to disrupt fragile legacy devices with limited network stack robustness.
- **Redundancy over encryption**: Many OT environments invest more heavily in redundant controllers, failover mechanisms, and physical safety interlocks than in cryptographic confidentiality controls, reflecting the priority on maintaining safe operation over protecting data secrecy.
- **Incident response objectives**: OT incident response prioritizes restoring safe, stable operation as the immediate objective, with forensic evidence preservation and detailed root-cause analysis often following restoration — a sequencing that can differ from IT incident response, where investigation sometimes precedes full restoration.
- **Change control rigor**: Any change to an OT system, including security patches, typically undergoes engineering change management and safety review, since an incorrectly applied change could itself introduce an availability or safety risk.

### Conclusion

The elevated priority on availability and safety in OT is not a security shortcut or an excuse for weaker protection — it reflects an accurate assessment of where the greatest harm can occur in industrial environments. A confidentiality breach in OT, while not desirable, rarely causes physical harm; an availability or safety failure can. Security architectures, controls, and incident response processes in OT must be designed around this inverted priority structure, which is why applying IT security practices to OT without adaptation (e.g., aggressive scanning, automatic patching) can itself become a source of operational and safety risk.

**Related Topics**

- Safety Instrumented Systems (SIS) architecture and IEC 61508/61511
- TRITON/TRISIS case study: technical analysis and industry response
- Passive vs. active OT network monitoring approaches
- OT-specific patch management and change control practices
- DNP3 Secure Authentication and OPC UA security features
- Incident response sequencing differences between IT and OT