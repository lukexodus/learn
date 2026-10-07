## NIST Cybersecurity Framework in OT Contexts

### Overview

The NIST Cybersecurity Framework (CSF) is a voluntary, risk-based framework originally published by the National Institute of Standards and Technology in 2014 and updated to Version 1.1 (2018) and Version 2.0 (2024). It provides a common taxonomy and set of activities for managing cybersecurity risk, structured around Functions, Categories, and Subcategories. Although developed with a general (IT-centric) audience in mind, it is widely adopted in Operational Technology (OT) environments — industrial control systems (ICS), SCADA, DCS, and safety instrumented systems (SIS) — either standalone or as a complementary layer alongside OT-specific standards such as IEC 62443 and NIST SP 800-82.

### CSF Core Structure

**Key Points**

- CSF 2.0 defines six Functions (CSF 1.1 had five): **Govern**, **Identify**, **Protect**, **Detect**, **Respond**, **Recover**
- Each Function decomposes into **Categories** (e.g., Asset Management, Access Control) and **Categories** into **Subcategories** (specific outcomes, e.g., "ID.AM-1: Physical devices and systems within the organization are inventoried")
- The framework is outcome-based, not prescriptive — it states *what* should be achieved, not *how*, which is why it pairs well with prescriptive OT standards like IEC 62443 for implementation detail
- **Govern** was added in CSF 2.0 to elevate cybersecurity risk management to an enterprise governance function, addressing supply chain risk, roles/responsibilities, and policy — highly relevant to OT given the convergence of IT/OT governance

```mermaid
flowchart TB
    GOV["GOVERN (svg_diagram)<br/>Org context, risk strategy, policy"]
    ID["IDENTIFY<br/>Asset inventory, risk assessment"]
    PR["PROTECT<br/>Access control, awareness, data security"]
    DE["DETECT<br/>Anomalies, continuous monitoring"]
    RS["RESPOND<br/>Response planning, mitigation"]
    RC["RECOVER<br/>Recovery planning, improvements"]

    GOV --> ID
    ID --> PR
    PR --> DE
    DE --> RS
    RS --> RC
    RC -.feedback.-> GOV
```

### Why OT Requires Adapted Application

Direct, unmodified application of CSF to OT introduces friction because OT environments differ structurally from IT:

| Consideration | IT Assumption | OT Reality |
| --- | --- | --- |
| Availability priority | Confidentiality often prioritized | Availability and safety are paramount (the "AIC" vs "CIA" inversion) |
| Patch cadence | Regular patch cycles | Patching requires outage windows; vendor validation often mandatory |
| Asset lifespan | 3–5 years | 15–25+ years, including legacy/unsupported OS |
| Response actions | Isolate/quarantine host | Isolating a PLC can halt physical processes or trigger unsafe states |
| Recovery | Restore from backup | Recovery must account for physical process state, not just data state |

Because of this, applying CSF to OT typically involves reinterpreting Subcategory outcomes through an OT lens rather than adopting IT-derived controls verbatim.

### Function-by-Function OT Interpretation

#### GOVERN (GV)

- Establish OT-specific risk tolerance distinct from IT risk tolerance (safety and uptime often outweigh confidentiality)
- Define clear ownership boundaries between IT security teams and OT/engineering teams (a common failure point is unclear authority over OT change control)
- Incorporate OT supply chain risk management (GV.SC): vendor remote access, firmware provenance, integrator practices

#### IDENTIFY (ID)

- **Asset Management (ID.AM):** Full OT asset inventory including PLCs, RTUs, HMIs, engineering workstations, historians, and network infrastructure — passive discovery methods (e.g., SPAN-port traffic analysis) are preferred over active scanning to avoid disrupting sensitive devices
- **Risk Assessment (ID.RA):** Must incorporate consequence-based risk analysis (safety, environmental, production loss) in addition to likelihood-based IT risk models
- **Business Environment (ID.BE):** Map dependencies between control systems and physical processes (e.g., which PLC controls which safety-critical valve)

#### PROTECT (PR)

- **Access Control (PR.AA):** Network segmentation via the Purdue Model (Levels 0–5) and industrial DMZs; unidirectional gateways (data diodes) for one-way historian data flow out of OT
- **Awareness and Training (PR.AT):** OT-specific training for engineers who may not have cybersecurity backgrounds
- **Data Security (PR.DS):** Protecting engineering configuration files and control logic integrity, not just data confidentiality
- **Platform Security (PR.PS):** Compensating controls (application allowlisting, virtual patching) are often used in lieu of direct OS patching on legacy systems

#### DETECT (DE)

- **Continuous Monitoring (DE.CM):** OT-aware intrusion detection using protocol-aware deep packet inspection (Modbus, DNP3, EtherNet/IP, IEC 61850/60870-5-104) since generic IT IDS signatures do not understand industrial protocols
- Anomaly detection is often baseline-driven (deviation from known-good process behavior) rather than signature-driven, given the deterministic, repetitive nature of OT traffic

#### RESPOND (RS)

- Response playbooks must be co-developed with process engineers; automated containment actions common in IT (auto-isolating a host) can be dangerous in OT and typically require human-in-the-loop validation
- Coordination with safety instrumented systems (SIS) to determine whether a cyber incident response action could inadvertently trigger or bypass a safety interlock

#### RECOVER (RC)

- Recovery plans must sequence restoration to respect safe process states (e.g., do not re-energize equipment before physical process is verified stable)
- Backup and recovery testing includes engineering configuration backups (ladder logic, HMI screens), not just IT data backups

### Relationship to OT-Specific Standards

**Example**

A common implementation pattern:

- **NIST CSF** — provides the overarching risk-management taxonomy and executive-level reporting structure
- **IEC 62443** — supplies the prescriptive technical controls, zones/conduits model, and Security Levels (SL 1–4) used to satisfy CSF Subcategories in OT
- **NIST SP 800-82 Rev. 3** — provides ICS-specific guidance mapped directly to CSF Functions/Categories, effectively acting as a bridge document
- **NIST SP 800-53** — supplies detailed control catalog (with ICS overlays) for organizations needing granular control statements

[Inference] Many asset owners use a crosswalk/mapping table (several of which NIST and ISA/ISASecure publish or reference) to trace each CSF Subcategory to specific IEC 62443 requirements, avoiding duplicate control definition across frameworks.

### CSF Implementation Tiers in OT

The four Tiers (Partial, Risk Informed, Repeatable, Adaptive) describe the maturity of risk management practices, not compliance levels. In OT contexts, Tier assessment commonly considers:

- Whether OT risk management is integrated with enterprise risk management (Govern function) or handled in isolation by plant engineering
- Whether threat intelligence sharing (e.g., via ISACs such as E-ISAC or MS-ISAC) is incorporated into OT risk decisions
- Whether incident response exercises include OT/ICS-specific tabletop scenarios

### CSF Profiles for OT

Organizations build a **Current Profile** (as-is state of Subcategory implementation) and a **Target Profile** (desired state), then perform a gap analysis. For OT, Target Profiles are typically differentiated by zone criticality — a Safety Instrumented System zone warrants a far more stringent Target Profile than a plant historian in the DMZ.

### Practical Example

**Output**

A simplified excerpt of a CSF-to-OT gap analysis entry:

| Subcategory | Description | Current State (Plant A) | Target State | Gap |
| --- | --- | --- | --- | --- |
| ID.AM-1 | Physical devices/systems inventoried | Manual spreadsheet, updated annually | Automated passive discovery, continuous | Deploy OT-aware asset discovery sensor |
| PR.AC-5 | Network integrity protected (segmentation) | Flat network, IT/OT bridged via single firewall | Purdue Model segmentation with industrial DMZ | Redesign network zones/conduits |
| DE.CM-1 | Network monitored for events | No OT-specific monitoring | Protocol-aware IDS on OT network taps | Deploy ICS-aware monitoring solution |

### Conclusion

The NIST Cybersecurity Framework provides OT organizations with a governance-friendly, outcome-based structure for cybersecurity risk management that can be communicated across both executive and engineering audiences. Its strength in OT contexts comes not from prescribing technical controls — which it deliberately avoids — but from serving as an integrating framework that maps to and coordinates OT-specific technical standards (IEC 62443, NIST SP 800-82) while ensuring cybersecurity risk decisions align with the operational priorities of safety, reliability, and availability that define industrial environments.

**Related Topics**

- IEC 62443 Zones, Conduits, and Security Levels
- NIST SP 800-82 Rev. 3 (Guide to OT Security)
- Purdue Enterprise Reference Architecture (Purdue Model)
- Consequence-driven Cyber-informed Engineering (CCE)
- OT Asset Discovery Methods (Passive vs. Active)
- ICS-specific Incident Response Planning
- Safety Instrumented Systems (SIS) and Cybersecurity Interdependencies
- CSF 2.0 Govern Function Deep Dive