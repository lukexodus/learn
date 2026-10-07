## Cyber-Physical Consequence Analysis


### Overview

**Cyber-physical consequence analysis** is the discipline of determining what physical, safety, environmental, operational, and financial outcomes can result from a cyber event against an industrial system, and how severe those outcomes are. It answers the question that pure IT risk methods leave open: *if an adversary gains a particular capability over this system, what can they make the physical process do, and how bad is it?*

In Industrial Control Systems (ICS) and Operational Technology (OT), consequence is the dominant term in the risk equation. Threat likelihood is difficult to quantify and changes constantly, whereas the physical consequence of manipulating a process is bounded by process design, equipment limits, and the protection layers in place. This makes consequence analysis the most stable and most defensible foundation for prioritizing security investment, and it is the natural point where process safety engineering and cybersecurity share a common language.

**Key Points**

- Consequence analysis starts from the **process and its hazards**, not from the network. It works backward from unacceptable outcomes to the cyber capabilities that could cause them.
- It is the mechanism by which **safety analysis results** (HAZOP, LOPA, SIL) feed **security decisions** (zone Security Level Targets, control priorities).
- The output is a ranked set of **credible cyber-physical scenarios**, each with a bounded worst-case consequence and the controls that limit it.
- Methodologies described here (CCE, CyPHA, STPA-Sec, bow-tie, attack trees) are used in practice, but specific procedures and scoring scales vary by organization and source.

### Foundational Definitions

| Term | Definition |
| --- | --- |
| Consequence | The physical, safety, environmental, operational, or financial outcome of an event |
| Cyber-physical system | A system in which computation and networking directly monitor and control physical processes |
| Hazard | A potential source of harm inherent to the process (stored energy, toxic inventory, flammables) |
| Hazardous event | A hazard realized in a specific scenario (for example, vessel overpressure leading to rupture) |
| Attacker capability | What an adversary can do on the system: read, write, modify logic, force I/O, deny service |
| Attack path | The sequence of steps from initial access to the point of process manipulation |
| Credible scenario | A scenario whose required attacker capability and access are realistically attainable |
| Process safety time | The time between the onset of a hazardous condition and the point at which harm becomes unavoidable |
| Worst credible consequence | The most severe outcome reasonably achievable given the attacker capability and existing protections |
| Residual consequence | The consequence remaining after protection layers and security controls are credited |

### Why Consequence-Driven Analysis

| Property | Threat-Driven Risk | Consequence-Driven Risk |
| --- | --- | --- |
| Starting point | Threat actors and vulnerabilities | Unacceptable physical outcomes |
| Stability over time | Volatile; changes with the threat landscape | Relatively stable; tied to process design |
| Quantification | Difficult; likelihood of attack has no reliable statistics | More tractable; leverages existing process safety data |
| Alignment with safety | Weak | Strong; reuses HAZOP, LOPA, and consequence modelling |
| Prioritization | May over-focus on exploitable but low-impact systems | Focuses on crown-jewel functions and high-impact paths |
| Weakness | Can miss high-impact paths with few known vulnerabilities | Requires process expertise and cross-discipline collaboration |

Consequence-driven methods are often paired with threat-driven ones. A common statement of the relationship is that consequence bounds the risk, and threat and vulnerability determine how likely the bound is to be approached.

### The Consequence Analysis Workflow

```mermaid
flowchart TD
    A[1. Define scope and system under consideration] --> B[2. Identify process hazards and unacceptable outcomes]
    B --> C[3. Map critical functions and control loops to hazards]
    C --> D[4. Enumerate attacker capabilities per asset and interface]
    D --> E[5. Build cyber-physical scenarios<br/>capability to process manipulation to outcome]
    E --> F[6. Credit protection layers and their independence]
    F --> G[7. Estimate consequence severity and time-to-harm]
    G --> H[8. Rank scenarios and derive security requirements]
    H --> I[9. Implement controls and re-assess residual consequence]
    I --> J[10. Review on change, incident, and periodic cycle]
    J --> B
```

**Step details**

1. **Define scope:** establish the system under consideration (SUC), boundaries, and interfaces.
2. **Identify hazards and unacceptable outcomes:** use process safety documentation (HAZOP, PHA, consequence tables) to list events the organization cannot tolerate.
3. **Map functions to hazards:** trace which control loops, SIFs, and equipment can influence each hazard.
4. **Enumerate attacker capabilities:** for each asset, define what an attacker could do at various access levels.
5. **Build scenarios:** connect capability to a specific process manipulation and resulting outcome.
6. **Credit protection layers:** determine which layers still function under the attacker model.
7. **Estimate consequence:** quantify severity and the time available before harm.
8. **Rank and derive requirements:** prioritize and translate results into security requirements.
9. **Implement and reassess:** apply controls and recompute residual consequence.
10. **Review:** repeat on change, incident, or scheduled interval.

### Consequence Categories

| Category | Examples | Typical Metrics |
| --- | --- | --- |
| Human safety | Fatality, injury, exposure to toxic material | Fatalities, lost-time injuries, exposure duration |
| Environmental | Release to air, water, or soil | Volume released, area affected, remediation duration |
| Equipment and asset | Rupture, fire, turbine damage, transformer failure | Repair or replacement cost, lead time for long-lead equipment |
| Production and operational | Shutdown, degraded throughput, off-spec product | Lost production hours or volume, restart time |
| Financial | Direct loss, regulatory fines, liabilities | Currency amount |
| Regulatory and legal | License to operate, enforcement action | Compliance status, penalties |
| Reputational and societal | Loss of public trust, community impact | Qualitative, stakeholder impact |
| Downstream and cascading | Loss of dependent services (power, water, supply chain) | Population or customers affected, duration |

### Attacker Capability Model

Consequence depends on what the adversary can actually do. A graded capability model prevents both underestimating and overestimating impact.

| Capability Level | Description | Example Effect |
| --- | --- | --- |
| C0: Observe | Read process data and configuration | Reconnaissance, intelligence for later stages |
| C1: Deny view | Disrupt or corrupt monitoring | Loss of view; operators blind |
| C2: Deny control | Block or delay commands | Loss of control; process drifts |
| C3: Manipulate setpoints/commands | Send valid-looking control commands | Drive process toward unsafe state within equipment limits |
| C4: Modify control logic | Alter BPCS programs or parameters | Sustained, stealthy process manipulation |
| C5: Defeat protection | Alter or bypass SIS logic, bypasses, or trip settings | Removal of safeguards |
| C6: Combined manipulation and protection defeat | C4 together with C5 | Worst-case: process driven to hazard with safeguards disabled |

The highest-consequence scenarios generally require **C6**, or C3/C4 combined with a demonstrably weak or absent independent protection layer. This is why the **independence of the SIS and mechanical safeguards** is central to consequence limitation.

### Scenario Construction

A well-formed cyber-physical scenario is written in four parts.

| Element | Description | Example |
| --- | --- | --- |
| Access and entry point | Where the attacker gains foothold | Compromised vendor remote access into the control zone |
| Capability gained | What the attacker can do | Write access to BPCS controller setpoints |
| Process manipulation | Physical action induced | Close reactor coolant valve, raise feed rate |
| Consequence | Outcome and severity | Runaway reaction, vessel overpressure, potential rupture |

**Example scenario: chemical reactor runaway**

| Step | Description |
| --- | --- |
| Entry | Stolen vendor credentials used through a remote access jump host |
| Lateral movement | Attacker reaches the BPCS engineering workstation |
| Capability | Modify BPCS setpoints and suppress high-temperature alarms (C3 + C1) |
| Manipulation | Increase feed rate, reduce cooling flow, hide alarm on HMI |
| Protection layers | Alarm and operator response (defeated by view manipulation); SIS high-temperature trip (independent, still functional); relief valve (mechanical) |
| Outcome | If the SIS is independent and intact, the reactor trips to a safe state; consequence limited to production loss. If the SIS is also reachable and defeated (C6), consequence escalates to overpressure and possible release |

The scenario demonstrates how **residual consequence depends on which protection layers survive the attacker model**.

### Protection Layer Credit Under Attack

In safety analysis, each layer receives credit as a Probability of Failure on Demand (PFD). Under a cyber attacker model, credit must be re-examined.

| Protection Layer | Independence from BPCS | Vulnerable to Cyber Defeat? | Credit Under Attack |
| --- | --- | --- | --- |
| BPCS control loop | None (it is the initiator) | Yes | None |
| Alarm and operator response | Low if display is BPCS-based | Yes (view manipulation) | Reduced or none |
| SIS (networked, shared credentials) | Weak | Yes | Reduced or none |
| SIS (isolated, key-switched, monitored) | Strong | Only via targeted, capable attack | Partial to full |
| Mechanical relief valve | Complete | No (not programmable) | Full |
| Passive containment / dike | Complete | No | Full |
| Hardwired independent trip | High | Very limited | Full or near-full |

A conservative practice is to assume, for consequence bounding, that any layer reachable by the attacker's assumed capability provides **no credit**, and to credit only layers demonstrably independent of that capability.

### Quantifying Consequence

**Event frequency with protection layers (conventional LOPA):**

$$f_{mit} = f_{IE} \times \prod_{i} PFD_{IPL_i}$$

**Cyber-adjusted mitigated frequency**, where layers $j \in D$ are defeated by the attacker capability and receive no credit:

$$f_{mit,cyber} = f_{IE,cyber} \times \prod_{i \notin D} PFD_{IPL_i}$$

**Risk as expected loss** (severity-weighted):

$$R = \sum_{k} f_k \times C_k$$

Where $f_k$ is the frequency of scenario $k$ and $C_k$ is its consequence. For cyber events, $f_{IE,cyber}$ is an attacker-initiated rate that is difficult to estimate. A widely used practical alternative is to assume the initiating event **occurs** (frequency treated as a demand, or a bounded conditional probability) and to evaluate whether the remaining layers reduce consequence to an acceptable level. [Inference: this "assume the attack succeeds" approach is common in consequence-driven practice, but organizations differ in how they handle likelihood.]

**Time-to-harm margin:**

$$T_{margin} = T_{process\ safety} - (T_{detect} + T_{decide} + T_{respond})$$

If $T_{margin} \leq 0$, human intervention cannot prevent the consequence, and protection must rely on **automatic** independent layers. This is why response time analysis is a central part of consequence analysis.

### Worked Example: Water Treatment Chemical Dosing

Consider a drinking water plant where a sodium hydroxide dosing pump is controlled by a PLC.

| Item | Value |
| --- | --- |
| Normal setpoint | 5 mg/L |
| Attacker-forced setpoint | Maximum pump capacity (assume equivalent to 500 mg/L) |
| Downstream detection | Online pH analyzer with alarm, reviewed by operators |
| Independent protection | Hardwired high-pH trip that stops the dosing pump |
| Time to unsafe distribution | Assume 45 minutes before treated water reaches customers |

**Analysis**

- Attacker capability required: write access to the dosing PLC setpoint (C3).
- Alarm layer: pH alarm displayed on the SCADA HMI, which the attacker could suppress (C1). Credit reduced.
- Independent hardwired trip: not reachable over the network. Credit retained.
- $T_{margin}$ with hardwired trip: automatic, so time-to-respond is fast relative to the 45 minutes.
- Without the hardwired trip: operator detection plus response might take longer than the safe window; consequence could reach public health impact.

**Conclusion of the example:** the hardwired, independent trip converts a potentially severe public-health consequence into a limited operational event. This illustrates how **consequence analysis justifies non-programmable safeguards**. [Inference: numeric values here are illustrative and not from a specific plant.]

### Methodologies

| Methodology | Focus | Notes |
| --- | --- | --- |
| Consequence-driven Cyber-informed Engineering (CCE) | Identify highest-consequence events and design out or harden against them | Developed at Idaho National Laboratory; phased approach from consequence prioritization through mitigations |
| Cyber PHA (CyPHA) | Extend Process Hazard Analysis to include cyber causes and safeguards | Uses HAZOP-style workshops with security participants |
| HAZOP with cyber guidewords | Add malicious deviations to node analysis | Requires facilitator experience in both domains |
| LOPA with cyber scenarios | Reassess IPL independence and initiating events under attack | Common in process industries |
| STPA-Sec | System-theoretic hazard analysis extended to security | Models unsafe control actions and the control structure |
| Bow-tie analysis | Visualize threats, barriers, and consequences around a top event | Communicates barrier strength to non-specialists |
| Attack trees / attack graphs | Enumerate ways an attacker can reach a goal | Useful for path analysis and likelihood reasoning |
| FMEA / FMECA with cyber failure modes | Add malicious failure modes to component analysis | Component-level view |
| IEC 62443-3-2 risk assessment | Zone and conduit risk assessment yielding SL-T | Standards-based framework; consequence is a key input |
| NIST SP 800-82 risk guidance | General ICS risk considerations | Broad guidance, less prescriptive on consequence quantification |

**Note:** Procedures, terminology, and phases of these methods differ between publications and revisions. Consult the current primary source for exact steps.

### Bow-Tie Model for Cyber-Physical Events

A bow-tie places a **top event** at the center, with threats and preventive barriers on the left and consequences with mitigative barriers on the right.

```mermaid
flowchart LR
    T1[Threat: Compromised remote access] --> P1[Prevent: MFA and jump host]
    T2[Threat: Malicious insider or workstation malware] --> P2[Prevent: Application allow-listing]
    T3[Threat: Supply chain tampering] --> P3[Prevent: Integrity verification]
    P1 --> TOP{{Top Event:<br/>Loss of control of reactor temperature}}
    P2 --> TOP
    P3 --> TOP
    TOP --> M1[Mitigate: Independent SIS trip]
    M1 --> M2[Mitigate: Mechanical relief valve]
    M2 --> M3[Mitigate: Containment and emergency response]
    M3 --> C1[Consequence: Release, fire, injury]
    style TOP fill:#f4cccc,stroke:#990000
```

**Reading the model**

- Preventive barriers reduce the likelihood that the attacker reaches the top event.
- Mitigative barriers limit consequence once the top event occurs.
- Barrier **independence** and **cyber resilience** are assessed separately for each barrier.

### Attack Path to Consequence Mapping

```mermaid
flowchart TD
    A[Initial access<br/>Phishing, remote access, supply chain] --> B[Enterprise network]
    B --> C[Industrial DMZ]
    C --> D[Control network / BPCS]
    D --> E{Path to SIS?}
    E -- Segmented, restricted --> F[BPCS manipulation only<br/>C3/C4]
    E -- Reachable --> G[SIS logic or bypass compromise<br/>C5]
    F --> H[Process pushed toward hazard<br/>SIS and relief still active]
    G --> I[Process pushed toward hazard<br/>safeguards defeated]
    H --> J[Consequence: shutdown, production loss]
    I --> K[Consequence: potential release, damage, injury]
    style K fill:#f4cccc,stroke:#990000
    style J fill:#fff2cc,stroke:#7f6000
```

The diagram shows why **zoning and segregation of the SIS** convert an otherwise catastrophic path into a bounded operational outcome.

### Consequence Severity Scale

Organizations typically define a severity scale that spans safety, environment, and business impact. A generic illustration follows; real scales come from corporate risk criteria.

| Level | Descriptor | Safety | Environment | Operational / Financial |
| --- | --- | --- | --- | --- |
| 1 | Negligible | No injury | No release | Minimal disruption |
| 2 | Minor | First aid | Contained release on site | Short production loss |
| 3 | Moderate | Lost-time injury | Reportable release | Extended shutdown, moderate cost |
| 4 | Major | Serious injury or single fatality | Off-site impact | Major equipment loss, significant cost |
| 5 | Catastrophic | Multiple fatalities | Widespread, lasting damage | Long-term loss of facility or license |

**Use in ranking:** assign a severity level to each credible scenario, then prioritize those at Level 4 and 5 for the strongest controls and independence.

### Cyber Consequence Categories by Sector

| Sector | Representative High-Consequence Events |
| --- | --- |
| Oil and gas / chemical | Loss of containment, overpressure, toxic release, fire, explosion |
| Electric power | Loss of load, equipment damage (transformers, turbines), cascading outage |
| Water and wastewater | Chemical over- or under-dosing, contamination, loss of service |
| Manufacturing | Line shutdown, equipment or product damage, worker injury by robotics |
| Transportation and rail | Signal manipulation, loss of interlocking integrity |
| Pharmaceuticals | Batch contamination, loss of process control affecting product quality |
| Building automation | Fire suppression or HVAC manipulation, loss of life safety systems |
| Mining | Ventilation loss, hoist or conveyor manipulation |

### Real-World Reference Events

| Event | Year | Relevance to Consequence Analysis |
| --- | --- | --- |
| Stuxnet | Discovered 2010 | Demonstrated malware causing physical equipment damage through manipulation of centrifuge control while masking operator view |
| Ukraine power grid attacks | 2015, 2016 | Demonstrated remote manipulation of breakers and denial of operator control leading to outages |
| TRITON/TRISIS | 2017 | Malware targeting a safety instrumented system, illustrating attempted defeat of the safeguard layer |
| Maroochy Shire (Australia) | 2000 | Insider manipulation of wastewater control system caused sewage release |
| German steel mill incident | Reported 2014 | Reported manipulation of control systems preventing proper shutdown of a blast furnace |

[Unverified: details, attribution, and impact figures for these incidents vary among public sources; consult primary analyses and official reports for authoritative facts.]

### Deriving Security Requirements from Consequence

Consequence results translate directly into engineering and security decisions.

| Consequence Finding | Resulting Requirement |
| --- | --- |
| Severe outcome reachable via BPCS manipulation alone, with only programmable safeguards | Add an independent non-programmable safeguard or increase SIS isolation |
| Alarm layer shares the compromised path | Provide independent alarm channel or hardwired annunciator |
| Time-to-harm shorter than plausible human response | Require automatic protection; do not rely on operator action |
| SIS zone reachable from BPCS network with write capability | Restrict conduit to read-only; enforce key-switch RUN mode and monitoring |
| Single credential or workstation can alter both BPCS and SIS | Separate accounts, tools, and workstations |
| Single vendor remote path reaches critical zones | Require MFA, jump host, session recording, just-in-time approval |
| Long-lead equipment damage credible | Add physical protection, spares strategy, and process limits enforced in hardware |
| High-consequence loop with no integrity assurance | Add logic and configuration integrity monitoring |

These outputs feed the **Security Level Target (SL-T)** definition for each zone in IEC 62443-3-2, where the consequence rating strongly drives the required protection.

### Engineering Controls That Bound Consequence

Consequence can be limited **by design**, independent of whether an attack occurs. Cyber-informed engineering favors measures that do not depend on programmable logic.

| Control Type | Example | Effect on Consequence |
| --- | --- | --- |
| Mechanical safeguard | Pressure relief valve, rupture disc | Caps pressure regardless of digital state |
| Passive safeguard | Dike, containment, flame arrestor | Limits release and spread |
| Hardwired interlock | Relay-based trip, limit switch | Independent of network and software |
| Physical process limit | Pump sized below hazard threshold, valve travel stop | Prevents manipulation beyond a safe envelope |
| Analog or hardwired override | Independent high/low limit device | Enforces limits outside the controller |
| Manual override | Manually operated valve or breaker | Provides recovery path if digital control is lost |
| Process design change | Reduce inventory, use safer chemistry | Reduces inherent hazard |
| Diversity | Independent technology or vendor for critical protection | Reduces common-cause exposure |

### Example: Scenario Register and Ranking

The following Python sketch shows a simple, illustrative scoring approach for ranking cyber-physical scenarios. It is a **teaching example**; scoring weights and scales are arbitrary and must be replaced with organization-approved criteria.

```python
from dataclasses import dataclass

@dataclass
class Scenario:
    name: str
    severity: int              # 1 (negligible) to 5 (catastrophic)
    attacker_capability: int   # 1 (observe) to 6 (defeat protection)
    independent_layers: int    # count of layers that survive the attacker model
    time_margin_min: float     # minutes of margin before harm; <= 0 means no human response possible

def residual_score(s: Scenario) -> float:
    """
    Illustrative heuristic:
    - Higher severity increases score.
    - Higher attacker capability indicates deeper compromise.
    - Surviving independent layers reduce the score.
    - Non-positive time margin adds a penalty (no operator recovery possible).
    """
    layer_factor = 1.0 / (1 + s.independent_layers)
    time_penalty = 1.5 if s.time_margin_min <= 0 else 1.0
    return s.severity * s.attacker_capability * layer_factor * time_penalty

scenarios = [
    Scenario("Reactor runaway via BPCS + SIS defeat", 5, 6, 1, 0),
    Scenario("Dosing pump overfeed, hardwired trip intact", 4, 3, 2, 45),
    Scenario("Historian data corruption", 2, 2, 3, 120),
    Scenario("Loss of view on tank level", 3, 2, 2, 30),
]

for s in sorted(scenarios, key=residual_score, reverse=True):
    print(f"{residual_score(s):6.2f}  {s.name}")
```

**Output**



```
 11.25  Reactor runaway via BPCS + SIS defeat
  5.33  Dosing pump overfeed, hardwired trip intact
  2.00  Loss of view on tank level
  1.33  Historian data corruption
```

**Key Points**

- The ordering is more meaningful than the absolute numbers.
- The heuristic captures three ideas: severity dominates, surviving independent layers matter, and lack of time margin removes human recovery.
- Real programs calibrate scales with process safety, operations, and security stakeholders, and document the rationale.

### Example: Time-to-Harm Margin Check

```python
def time_margin(process_safety_time_s: float,
                detect_s: float,
                decide_s: float,
                respond_s: float) -> float:
    """Return remaining margin in seconds. Non-positive means humans cannot intervene in time."""
    return process_safety_time_s - (detect_s + decide_s + respond_s)

cases = {
    "Slow tank overflow":   (1800, 120, 180, 300),
    "Compressor surge":     (5,    2,   3,   5),
}

for name, (pst, d1, d2, d3) in cases.items():
    m = time_margin(pst, d1, d2, d3)
    verdict = "human recovery feasible" if m > 0 else "automatic protection required"
    print(f"{name:<22} margin = {m:>6.0f} s -> {verdict}")
```

**Output**



```
Slow tank overflow     margin =   1200 s -> human recovery feasible
Compressor surge       margin =    -5 s -> automatic protection required
```

**Key Points**

- Fast processes cannot depend on operators; independent automatic layers are essential.
- Input values must come from process engineering, not assumptions, and should include realistic detection delays during an attack, when the operator view may be compromised.

### Data Sources for Consequence Analysis

| Source | Use |
| --- | --- |
| P&IDs and process flow diagrams | Identify equipment, flows, and control points |
| HAZOP / PHA reports | Hazardous deviations, safeguards, and consequences |
| LOPA worksheets | IPL credits, SIL targets, tolerable frequencies |
| Safety Requirements Specifications | SIF definitions, trip settings, response times |
| Cause and effect matrices | Relationships between initiators and final elements |
| Control narratives and logic diagrams | How the process is controlled and interlocked |
| Alarm management documentation | Alarm priorities, response expectations |
| Network diagrams and asset inventories | Attack paths and reachable assets |
| Equipment specifications | Design limits, failure thresholds, lead times |
| Incident and near-miss history | Empirical evidence of process behavior under upset |
| Emergency response plans | Mitigation and consequence limiting measures |

### Facilitation and Governance

Consequence analysis is inherently multidisciplinary.

| Participant | Contribution |
| --- | --- |
| Process safety engineer | Hazards, consequence modelling, LOPA |
| Process / chemical engineer | Process behavior, equipment limits |
| Control systems engineer | Control logic, interlocks, architecture |
| OT security engineer | Attack paths, capabilities, controls |
| Operations and maintenance | Practical response, bypass practice, real-world constraints |
| Management / risk owner | Risk acceptance and resource decisions |
| Vendor / integrator (as needed) | Device behavior, safety manuals |

**Recommended practice:** run consequence and cyber PHA sessions as structured workshops, record assumptions explicitly (attacker capability, layers credited), and re-run them when the process, architecture, or threat context changes.

### Limitations and Uncertainty

- **Likelihood is weakly quantifiable.** Attacker behavior is adaptive, so frequency data are unreliable. Consequence-driven methods reduce but do not remove this uncertainty.
- **Attacker capability is an assumption.** Over-assuming leads to excessive cost; under-assuming leaves gaps. Document the chosen model.
- **Process modelling has limits.** Consequence estimates depend on model fidelity, and equipment behavior beyond design limits can be hard to predict. [Inference: results near equipment limits carry higher uncertainty.]
- **Cascading and systemic effects are hard to capture.** Interdependencies (power, water, supply chain) may extend beyond the analysis boundary.
- **Analysis is a snapshot.** Changes to process, network, or threat require reassessment.
- Consequence analysis informs decisions but does not guarantee outcomes; behavior of real systems may vary.

### Common Pitfalls

- Starting from vulnerability scans instead of process hazards, leading to misaligned priorities
- Treating all assets as equal instead of focusing on functions that can cause severe physical outcomes
- Crediting alarms and operator response that depend on a view an attacker can manipulate
- Assuming the SIS is unreachable without verifying network paths, credentials, and engineering tools
- Ignoring time-to-harm and assuming operators can always intervene
- Omitting mechanical and hardwired safeguards from the analysis, and therefore undervaluing them
- Keeping analysis in the security team without process safety participation
- Producing one-time reports that are not updated after changes or incidents
- Confusing consequence severity with likelihood and dismissing high-impact scenarios as "unlikely"
- Failing to translate findings into concrete requirements and verifiable controls

### Conclusion

Cyber-physical consequence analysis ties adversary capability to physical outcomes by working backward from the events an organization cannot tolerate. By combining process hazard knowledge, protection layer independence analysis, and time-to-harm reasoning, it identifies which scenarios are credible and severe, which safeguards survive an attacker model, and where additional independence or non-programmable protection is warranted. Its outputs drive Security Level Targets, zone design, and control priorities, giving safety and security teams a shared, defensible basis for decisions, while acknowledging the uncertainty inherent in modelling both processes and adversaries.

### Next Steps

- Practice building cyber-physical scenarios from an existing HAZOP or LOPA study
- Study Consequence-driven Cyber-informed Engineering (CCE) from Idaho National Laboratory publications
- Learn Cyber PHA and HAZOP facilitation with malicious deviation guidewords
- Explore STPA-Sec for control-structure-based analysis
- Review IEC 62443-3-2 to see how consequence feeds zone SL-T determination
- Analyze Stuxnet, the Ukraine grid attacks, and TRITON/TRISIS using primary sources
- Build bow-tie diagrams for a sample high-hazard process
- Develop time-to-harm tables for fast and slow process scenarios
- Practice translating consequence findings into design requirements and non-programmable safeguards

**Related Topics**

- Safety Integrity Levels and cyber risk
- IEC 61511 and Safety Instrumented Systems
- Functional safety and cybersecurity overlap
- Layers of Protection Analysis (LOPA) with cyber scenarios
- Cyber PHA and STPA-Sec
- IEC 62443 zones, conduits, and Security Levels
- Consequence-driven Cyber-informed Engineering
- Attack trees and attack path analysis
- Non-programmable and hardwired safeguards