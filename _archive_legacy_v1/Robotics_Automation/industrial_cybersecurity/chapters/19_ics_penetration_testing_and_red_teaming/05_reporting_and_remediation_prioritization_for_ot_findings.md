## Reporting and Remediation Prioritization for OT Findings


### Overview

Reporting is the phase where technical assessment work becomes an organizational decision-making instrument. In OT, this phase carries more weight than in IT because remediation is constrained by safety review, change management, production scheduling, and vendor support requirements. A report that ranks findings only by technical severity (for example, CVSS) can misdirect resources toward issues with low real-world consequence while leaving genuinely dangerous exposures unaddressed. Effective OT reporting translates technical findings into physical, safety, and business consequence terms, and prioritizes remediation against the operational reality that many fixes cannot be applied immediately.

This is the natural conclusion of the ICS testing lifecycle described in ICS-specific penetration testing methodology and cross-boundary purple team exercises: all of the passive analysis, lab validation, and detection testing produces value only if it results in findings that are understood correctly and acted on in the right order.

**Key Points**

- OT findings must be scored by consequence to the physical process and safety, not only by technical exploitability.
- Reports serve multiple audiences simultaneously: security teams, control engineers, operations leadership, and executives, each needing a different level of detail.
- Remediation prioritization must account for OT-specific constraints: patch windows, vendor certification, safety re-validation, and production schedules.
- Compensating controls are a first-class remediation category in OT, not a fallback, because direct fixes (such as patching a legacy PLC) are frequently infeasible.
- A finding without an owner, a due date, and a verification step is not actionable.

### Why OT Reporting Differs from IT Reporting

| Dimension | Typical IT Report | Typical OT Report |
| --- | --- | --- |
| Primary risk dimension | Confidentiality and data loss | Safety, physical damage, environmental impact, production loss |
| Audience | Security and IT operations | Security, control engineers, operations, safety officers, executives |
| Severity basis | CVSS, exploitability | Likelihood combined with physical and safety consequence |
| Remediation timeline | Days to weeks, often automatable | Weeks to years, tied to outage schedules and vendor cycles |
| Direct fix availability | Usually available (patch, config change) | Frequently unavailable; compensating controls are common and sometimes permanent |
| Validation method | Re-scan or re-test | Often architecture review or lab re-validation, since production re-testing is constrained |
| Regulatory context | Data protection law | Sector safety and reliability regulation |
| Evidence sensitivity | Standard confidentiality | May include safety case material, proprietary process data, or safety-relevant configuration |

### Reporting Structure

```mermaid
flowchart TD
    A["Executive Summary<br/>(business and safety risk framing)"] --> B["Scope and Methodology<br/>(what was and was not tested, why)"]
    B --> C["Architecture Assessment<br/>(zones, conduits, segmentation)"]
    C --> D["Findings<br/>(evidence, validation method, consequence)"]
    D --> E["Risk Prioritization<br/>(likelihood x consequence matrix)"]
    E --> F["Remediation Roadmap<br/>(owners, timelines, compensating controls)"]
    F --> G["Appendices<br/>(raw evidence, asset inventory, references)"]
```

#### Executive Summary

Written for management and often for individuals without deep technical background. It should state, in plain language:

- What was assessed and why (compliance, risk program, incident follow-up, merger or acquisition due diligence)
- The overall risk posture in business and safety terms, not a raw count of findings
- The most significant risks, with their potential consequence stated in operational terms ("could allow unauthorized manipulation of the chlorine dosing setpoint," not just "unauthenticated write access")
- High-level recommendations and expected effort or investment

**Example: Executive summary excerpt**

```plaintext
This assessment identified a network path allowing hosts on the
general IT network to reach programmable controllers on the packaging
line without passing through the industrial DMZ. Combined with a lack
of authentication in the controllers' native protocol, this path could
allow an attacker who compromises a standard office workstation to
alter production setpoints without detection. No safety-instrumented
functions were found to be directly exposed. We recommend prioritizing
network segmentation remediation (estimated 4-6 weeks, requiring one
planned maintenance window) over the lower-risk findings detailed in
this report.
```

#### Scope and Methodology

Explicitly documents what was tested, what was excluded, and why, consistent with the scoping and safety constraints described in ICS-specific penetration testing methodology. This section protects both the assessor and the client by preventing findings from being read as a complete guarantee of security.

- Systems and zones in scope, and Purdue levels covered
- Systems explicitly excluded (commonly safety instrumented systems, production controllers during active operation)
- Testing environment used per component (production, lab, digital twin)
- Techniques used and techniques deliberately avoided, with rationale
- Duration and timing of the assessment relative to production schedule

#### Architecture Assessment

Evaluates the environment against a reference model, typically the Purdue model and ISA/IEC 62443 zone and conduit requirements, independent of specific exploit findings. This section captures structural risk (flat networks, missing DMZ controls, excessive trust between zones) that may not manifest as a single discrete finding but shapes the risk of everything else.

#### Findings

Each finding should be self-contained and include, at minimum:

| Field | Purpose |
| --- | --- |
| Finding ID | Unique reference for tracking |
| Title | Concise description |
| Affected assets | Specific devices, zones, or systems |
| Description | What was found and how it was identified |
| Evidence | Screenshots, captured traffic, configuration excerpts, log entries |
| Validation method | Confirmed live, confirmed in lab or twin, or theoretical/CVE-correlated |
| Likelihood | Probability of exploitation given current exposure and threat environment |
| Consequence | Physical, safety, environmental, and production impact if exploited |
| Overall risk rating | Combined score used for prioritization |
| Recommendation | Specific remediation or compensating control options |
| References | Relevant standards (IEC 62443 requirement, NIST control), CVE identifiers, ATT&CK for ICS technique mapping |

**Example: Finding record**

```plaintext
Finding ID       : NET-04
Title            : Missing segmentation between IT network and
                   Packaging Line 2 control network
Affected assets  : PLC-PL2-01, PLC-PL2-02, switch SW-PKG-02
Description      : Firewall rule review and passive traffic capture
                   confirmed hosts on the general IT VLAN can reach
                   Modbus/TCP port 502 on packaging line PLCs directly,
                   without traversing the industrial DMZ.
Evidence         : Captured traffic showing successful TCP handshake
                   from IT-VLAN host 10.10.4.55 to PLC-PL2-01:502;
                   firewall rule export showing absence of a blocking
                   rule between these zones (Appendix C)
Validation method: Confirmed live (read-only connectivity test only;
                   no write commands issued to production)
Likelihood       : High. No compensating control observed; IT network
                   has broad user access and standard exposure to
                   phishing and malware
Consequence      : Major. Combined with Finding PROTO-02 (unauthenticated
                   Modbus writes), an attacker reaching this network
                   segment could alter packaging line setpoints without
                   authentication, though no safety-instrumented
                   function is directly reachable via this path
Overall risk     : High
Recommendation   : Implement segmentation per IEC 62443 zone and conduit
                   model; restrict Level 3 to Level 2 conduit to only
                   the specific historian and HMI services required;
                   reference IEC 62443-3-3 SR 5.1 (network segmentation)
References       : IEC 62443-3-3 SR 5.1; related finding PROTO-02
```

### Risk Scoring for OT Findings

CVSS alone is insufficient for OT because it does not natively capture safety and physical consequence. Effective OT risk scoring generally separates likelihood from a consequence dimension weighted toward safety and process impact.

$$\text{Risk} = \text{Likelihood} \times \text{Consequence}$$

**Likelihood factors:**

- Network reachability and required access level
- Authentication and protocol protections present
- Attacker skill and tooling required
- Existing detection capability that could interrupt an attack in progress
- Known active exploitation of the relevant vulnerability class

**Consequence factors, generally weighted highest to lowest:**

| Consequence Level | Description | Example |
| --- | --- | --- |
| Catastrophic | Potential injury, fatality, or major environmental release | Compromise enabling unsafe process state with no independent safety layer |
| Major | Significant equipment damage or extended production loss | Manipulation of setpoints causing equipment damage or extended downtime |
| Moderate | Limited, recoverable production impact | Temporary loss of visibility or minor process deviation |
| Minor | Negligible physical impact | Exposure of non-sensitive configuration data |

A frequently used adaptation is to score consequence using a matrix jointly developed with process safety engineers, since generic severity scales rarely reflect the specific hazards of a given facility. [Inference] The exact weighting and matrix structure is typically customized per organization or sector rather than following one universal standard, since acceptable risk varies by industry (for example, a water utility, a refinery, and a discrete manufacturer have different consequence profiles for similar technical findings).

**Example: Risk matrix**

| Likelihood \ Consequence | Minor | Moderate | Major | Catastrophic |
| --- | --- | --- | --- | --- |
| Rare | Low | Low | Medium | High |
| Possible | Low | Medium | High | Critical |
| Likely | Medium | High | Critical | Critical |
| Almost Certain | High | Critical | Critical | Critical |

Findings landing in "Critical" or "High" cells are generally prioritized for remediation regardless of the effort required, reflecting the asymmetric cost of a realized OT incident compared to most IT incidents.

### Remediation Prioritization Framework

Prioritization in OT must weigh risk against feasibility, since the highest-risk finding is not always the one that can be fixed first.

```mermaid
flowchart TD
    A["Finding with assigned risk rating"] --> B{"Consequence:<br/>Catastrophic or Major?"}
    B -->|Yes| C{"Direct fix feasible<br/>without outage?"}
    B -->|No| G["Standard prioritization queue<br/>(scheduled remediation)"]
    C -->|Yes| D["Immediate remediation<br/>(expedited change process)"]
    C -->|No| E["Implement compensating control now<br/>(monitoring, segmentation, restricted access)"]
    E --> F["Schedule direct fix for next<br/>planned outage or maintenance window"]
    G --> H["Track in remediation roadmap<br/>with defined due date"]
```

**Key Points**

- A catastrophic or major finding without an immediate direct fix does not wait for the next outage with no interim action; a compensating control is applied immediately, even if imperfect.
- "Immediate remediation" in OT rarely means the same day; it means the fastest path compatible with safety and change management, which may still be hours or days rather than the weeks a compensating-control path might otherwise take.
- Lower-consequence findings can reasonably wait for a scheduled maintenance window even if technically straightforward to fix, to avoid unnecessary process disruption.

### Compensating Controls as a Remediation Category

Because many OT vulnerabilities are structural (a protocol with no authentication, a legacy operating system with no available patch), compensating controls are often the primary or permanent remediation rather than an interim measure.

| Underlying Issue | Example Compensating Control |
| --- | --- |
| Protocol lacks authentication (for example, Modbus/TCP) | Network segmentation restricting which hosts can reach the protocol port; protocol-aware firewall enforcing allowed function codes |
| Unpatchable legacy operating system | Application allowlisting, network isolation, strict change control, virtual patching at a network security appliance |
| No vendor support for firmware update | Enhanced monitoring for anomalous behavior on the device; physical access restriction |
| Cannot disable unauthenticated remote access without breaking vendor support workflow | Time-limited access windows, dedicated jump host with session recording and multi-factor authentication at the boundary |
| Cannot immediately fix flat network architecture | Interim access control lists restricting specific high-risk paths while full segmentation project is planned |

### Building the Remediation Roadmap

An effective roadmap groups findings into implementation phases aligned with operational reality rather than presenting an undifferentiated list.

| Phase | Typical Content | Typical Timeframe |
| --- | --- | --- |
| Immediate | Compensating controls for catastrophic or major findings; configuration changes not requiring outage | Days |
| Near-term | Fixes achievable within existing change management, minor configuration or access changes | Weeks |
| Next planned outage | Firmware updates, physical changes, anything requiring the process to stop | Aligned to the facility's outage schedule (often months) |
| Strategic or capital | Architecture redesign, hardware replacement, protocol migration | Months to years, often requiring budget cycles |

**Example: Roadmap entry**

```plaintext
Finding NET-04: Missing segmentation, Packaging Line 2
Phase           : Immediate (compensating) + Next planned outage (direct fix)
Immediate action: Apply firewall access control list restricting
                   IT-to-PLC traffic to approved historian and HMI
                   hosts only; owner: Network Engineering; due: 5
                   business days
Direct fix      : Redesign VLAN and firewall architecture per IEC
                   62443 zone/conduit model; owner: Controls
                   Engineering with Network Engineering; target:
                   Q3 planned maintenance outage
Verification    : Firewall rule audit (immediate action); network
                   architecture re-assessment during next engagement
                   (direct fix)
```

### Assigning Ownership and Accountability

Findings without a named owner are rarely resolved. In OT specifically, ownership often needs to be split between the party who can approve a change and the party who executes it.

| Finding Category | Typical Owner |
| --- | --- |
| Network segmentation and firewall configuration | Network engineering, with OT engineering sign-off |
| Controller logic or configuration | Controls or automation engineering |
| HMI/SCADA server hardening | Systems engineering or the site's OT IT function |
| Account and access management | IT security, with operations input on shift-based access needs |
| Physical access controls | Facilities or site security |
| Vendor and remote access agreements | Procurement or vendor management, with IT security review |
| Safety-adjacent findings | Joint ownership between controls engineering and the safety function; safety case review required |

### Tracking and Verification

- **Centralized tracking:** Findings should be logged in a system accessible to both security and operations, not only a security team's internal ticketing tool.
- **Defined verification method per finding:** Re-scan, lab re-validation, architecture review, or physical inspection, chosen based on how the original finding was validated.
- **Closure criteria stated up front:** What evidence is required to consider a finding remediated (for example, "firewall rule confirmed in production export" rather than "engineer states it was fixed").
- **Periodic re-assessment:** Findings addressed only with compensating controls should be revisited to confirm the control remains effective and to check whether the direct fix has become feasible.
- **Linkage to exercises:** Findings from a penetration test are natural candidates for validation in a subsequent purple team exercise or tabletop, closing the loop described in adjacent testing practices.

### Communicating Findings to Different Audiences

| Audience | Focus | Format |
| --- | --- | --- |
| Executive leadership | Business and safety risk, investment needed | One-page summary, risk matrix |
| Plant management and operations | Impact on production and safety, timeline for interim controls | Briefing with plain-language risk description |
| Control and automation engineers | Technical detail sufficient to design a fix | Full finding detail, evidence, references to standards |
| IT security team | Technical detail, detection opportunities | Full finding detail, ATT&CK for ICS mapping, log sources |
| Safety officer | Any finding with potential safety system interaction | Dedicated review, even if the finding did not directly test the safety system |
| Regulators (where applicable) | Compliance-relevant findings and remediation timeline | Format dictated by the specific regulatory framework |

### Common Pitfalls in OT Reporting

- **Scoring by CVSS alone**, which can rank a high-CVSS but operationally low-consequence finding above a lower-CVSS finding with catastrophic physical consequence.
- **Treating all findings as equally urgent**, causing operations to disregard the report or defer everything to the next outage.
- **Omitting validation method**, leaving readers unable to distinguish a confirmed production exploit from a theoretical, lab-only, or CVE-correlated finding.
- **Writing purely in security jargon**, making the report inaccessible to the engineers and operations leaders who must approve and implement changes.
- **Failing to propose compensating controls**, leaving a finding "unremediated" indefinitely because the direct fix is infeasible in the near term.
- **No linkage to prior assessments**, making it difficult to see whether known issues are recurring or improving over time.
- **Insufficient protection of the report itself**, given that it may describe exploitable paths into safety-relevant systems and should be handled with corresponding confidentiality.

### Best Practices

1. **Score by consequence to the physical process and safety first**, likelihood second, and use a risk matrix developed with input from process safety engineering.
2. **State the validation method explicitly** for every finding: confirmed live, confirmed in lab or twin, or theoretical.
3. **Write the executive summary for a non-technical operations or executive reader**, and put full technical detail in the findings section.
4. **Treat compensating controls as legitimate, sometimes permanent, remediation**, not merely an interim placeholder.
5. **Build the roadmap around the facility's actual change and outage calendar**, not an arbitrary fixed timeline.
6. **Assign joint ownership where a finding spans network, controls, and safety domains.**
7. **Define closure evidence up front** so that remediation claims can be objectively verified.
8. **Map findings to recognized references** (IEC 62443 requirements, ATT&CK for ICS techniques, relevant CVEs) so that the report integrates with broader governance and threat intelligence.
9. **Protect the report as sensitive material**, restricting distribution and considering redaction for any content touching safety instrumented systems.
10. **Feed unresolved or newly compensating-controlled findings into future tabletop and purple team exercises** to validate that interim measures actually function as intended.

**Conclusion**

Reporting and remediation prioritization determine whether an OT security assessment produces real risk reduction or merely a document. The central adaptation from IT practice is scoring and ordering findings by consequence to safety and the physical process rather than by technical severity alone, and building a remediation roadmap that respects the outage schedules, change management discipline, and vendor constraints unique to industrial environments. Compensating controls, clear ownership, explicit validation methods, and defined closure criteria turn a list of findings into a tracked program of measurable risk reduction.

**Related Topics**

- ICS specific penetration testing methodology
- Testing in lab and digital twin environments
- Purple teaming across IT and OT boundaries
- ISA/IEC 62443 zones, conduits, and security requirements
- Compensating controls for unpatchable legacy devices
- Change management and maintenance windows in OT
- Risk assessment frameworks for industrial environments
- MITRE ATT&CK for ICS technique and consequence mapping
- Vulnerability management and patching constraints in OT
- Safety instrumented systems and their interaction with security findings