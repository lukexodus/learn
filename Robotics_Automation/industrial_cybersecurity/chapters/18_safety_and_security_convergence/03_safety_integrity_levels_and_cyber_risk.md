## Safety Integrity Levels and Cyber Risk


### Overview

A **Safety Integrity Level (SIL)** is a discrete level (1 to 4 in IEC 61508; 1 to 3 in the process-sector standard IEC 61511) that expresses the risk reduction a **Safety Instrumented Function (SIF)** must deliver. It is derived from hazard analysis and verified with probabilistic failure calculations. **Cyber risk** is the combination of threat, vulnerability, and consequence associated with intentional compromise of a system. It is assessed with methods such as those in IEC 62443-3-2 and expressed through **Security Levels (SL)**.

The two concepts meet because SIL is a **probabilistic claim built on assumptions**: independent failures, random hardware faults, statistically characterized failure rates, and protected configuration. A cyber attacker can violate each of these assumptions deliberately. A SIF verified as SIL 3 on paper may deliver far less risk reduction if an adversary can alter its logic, bypass it, or defeat it together with the layers it was assumed to be independent from.

**Key Points**

- SIL measures **random and systematic failure** performance; it does **not** measure resistance to attack.
- Security Level (SL) measures **resistance to intentional attack**; it does **not** measure failure probability.
- SIL and SL are **not numerically equivalent or convertible**. SIL 3 does not imply SL 3.
- Cyber risk can **invalidate the assumptions** used to claim a SIL, particularly independence of protection layers and integrity of configuration.
- Standards edition details and clause numbers vary; verify against current published text before citing formally.

### Foundational Definitions

| Term | Definition |
| --- | --- |
| Safety Integrity Level (SIL) | Discrete level of required risk reduction assigned to a safety function |
| Safety Instrumented Function (SIF) | Protective function implemented by sensor, logic solver, and final element, with an assigned SIL |
| $PFD_{avg}$ | Average probability of dangerous failure on demand (low-demand mode) |
| $PFH$ | Probability of dangerous failure per hour (high-demand or continuous mode) |
| Risk Reduction Factor (RRF) | $1 / PFD_{avg}$ |
| Systematic Capability (SC) | Confidence, from 1 to 4, that systematic faults in a device are adequately controlled |
| Security Level Target (SL-T) | Desired security level for a zone or conduit |
| Security Level Capability (SL-C) | Security level a component or system can provide when properly configured |
| Security Level Achieved (SL-A) | Security level actually attained by the implemented system |
| Independent Protection Layer (IPL) | Protection layer that is independent, effective, and auditable, and receives risk reduction credit |
| Cyber risk | Function of threat likelihood, vulnerability, and consequence |

### SIL Target Tables

**Low demand mode** (demand rate no more than once per year), by $PFD_{avg}$:

| SIL | $PFD_{avg}$ | RRF |
| --- | --- | --- |
| SIL 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |
| SIL 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 |
| SIL 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 |
| SIL 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |

**High demand / continuous mode**, by $PFH$:

| SIL | $PFH$ (per hour) |
| --- | --- |
| SIL 1 | $\geq 10^{-6}$ to $< 10^{-5}$ |
| SIL 2 | $\geq 10^{-7}$ to $< 10^{-6}$ |
| SIL 3 | $\geq 10^{-8}$ to $< 10^{-7}$ |
| SIL 4 | $\geq 10^{-9}$ to $< 10^{-8}$ |

IEC 61511 addresses SIL 1 to 3 for the process sector; SIL 4 is within IEC 61508 scope.

### How a SIL Is Established

A SIL claim has three legs, and cyber risk touches each.

| Leg | Description | Cyber Relevance |
| --- | --- | --- |
| Target SIL determination | Hazard analysis (HAZOP, LOPA, risk graph) sets the required risk reduction | Cyber-caused initiating events and IPL defeat alter the required risk reduction |
| Random hardware integrity | $PFD_{avg}$ or $PFH$ calculation, architectural constraints (HFT, SFF) | Failure data assume no malicious manipulation of diagnostics, proof tests, or configuration |
| Systematic integrity | Systematic capability, development process, functional safety management | Firmware and logic integrity depend on secure development, supply chain, and change control |

### Probabilistic Foundations and Where Cyber Breaks Them

**Simplified low-demand $PFD_{avg}$ for a 1oo1 channel:**

$$PFD_{avg} \approx \frac{\lambda_{DU} \times T_I}{2}$$

Where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof test interval.

**1oo2 and 2oo3 (simplified, no common cause):**

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_I)^2}{3} \qquad PFD_{avg,2oo3} \approx (\lambda_{DU} T_I)^2$$

**Common cause correction** (beta-factor model), for redundant architectures:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_I)^2}{3} + \beta \frac{\lambda_{DU} T_I}{2}$$

Redundancy provides strong risk reduction only when channel failures are independent. Cyber compromise is a **common cause mechanism by nature**: a single exploited vulnerability, credential, or logic download can defeat all redundant channels at once.

**Assumptions in SIL calculations and their cyber counterpart:**

| SIL Calculation Assumption | Cyber Threat to the Assumption |
| --- | --- |
| Failures occur randomly and independently | Attacker defeats all channels through one shared vulnerability |
| Failure rates come from stable, characterized populations | Adversary behavior is adaptive and not statistically characterized |
| Proof tests detect and reveal dangerous failures | Attacker hides tampering or falsifies test evidence |
| Diagnostics detect faults and drive to safe state | Diagnostic functions disabled or spoofed |
| Configuration and logic remain as validated | Logic, setpoints, or firmware altered without authorization |
| IPLs are independent of the initiating event | Shared network, credentials, or engineering tools link IPLs to the initiator |
| Bypasses are controlled and temporary | Bypass set silently through the network |

### Effective Risk Reduction Under Cyber Compromise

If an attacker defeats a SIF, its effective contribution to risk reduction drops toward zero for the duration of compromise. A conceptual model expresses the effective failure probability as a mixture:

$$PFD_{eff} = (1 - P_c)\, PFD_{random} + P_c \cdot PFD_{compromised}$$

Where:

- $P_c$ = probability the SIF is in a compromised state when a demand occurs
- $PFD_{random}$ = the calculated random-failure $PFD_{avg}$
- $PFD_{compromised}$ = failure probability given compromise (approaches 1 if the function is defeated)

**Illustration (values are hypothetical):**

- $PFD_{random} = 5 \times 10^{-4}$ (SIL 3 band)
- $P_c = 0.01$, $PFD_{compromised} = 1$

$$PFD_{eff} = 0.99 \times 5\times10^{-4} + 0.01 \times 1 \approx 1.05 \times 10^{-2}$$

The effective value falls at the boundary between SIL 1 and "below SIL 1", an order-of-magnitude degradation driven entirely by cyber exposure. [Inference: this is a conceptual model; $P_c$ is not reliably quantifiable in practice, and no standard prescribes this formula.]

**Key Points**

- Small probabilities of compromise dominate when $PFD_{random}$ is very low. SIL 3 and SIL 4 functions are the most sensitive.
- Because $P_c$ is not statistically measurable, this model is used qualitatively to justify security investment, not to certify a SIL.

### Cyber Impact on Layers of Protection Analysis (LOPA)

LOPA computes the mitigated event frequency:

$$f_{mit} = f_{IE} \times \prod_{i} PFD_{IPL_i}$$

The required SIF risk reduction is:

$$PFD_{SIF,req} \leq \frac{f_{tol}}{f_{IE} \times \prod_{i} PFD_{IPL_i}}$$

**Cyber-informed adjustments:**

1. **Initiating events:** add cyber-caused initiators (manipulated setpoint, forced valve position, denial of control).
2. **IPL independence:** test whether one attacker capability defeats multiple IPLs.
3. **Credit reduction:** reduce or remove credit for IPLs sharing a compromise path.
4. **Enabling conditions and conditional modifiers:** account for attacker intent and timing.

**Worked example: reactor overpressure**

| Item | Conventional Value | Notes |
| --- | --- | --- |
| Initiating event $f_{IE}$ | $0.1\ \text{yr}^{-1}$ | BPCS control loop failure |
| IPL 1: alarm + operator | $PFD = 0.1$ | Displayed on BPCS HMI |
| IPL 2: relief valve | $PFD = 0.01$ | Mechanical |
| Tolerable frequency $f_{tol}$ | $1\times10^{-6}\ \text{yr}^{-1}$ | Company criterion |

Conventional mitigated frequency without a SIF:

$$f_{mit} = 0.1 \times 0.1 \times 0.01 = 1\times10^{-4}\ \text{yr}^{-1}$$

Required SIF performance:

$$PFD_{SIF,req} \leq \frac{1\times10^{-6}}{1\times10^{-4}} = 0.01$$

This is at the SIL 1/SIL 2 boundary, so a design targeting SIL 2 is typical.

**Cyber-informed observation:** IPL 1 (alarm and operator response) depends on BPCS displays. If an attacker who compromises the BPCS can also manipulate the initiating event, IPL 1 provides no credit in the malicious case. If the SIF shares credentials or a network with the BPCS, it may also be defeated. The realistic residual protection may rest primarily on the **mechanical relief valve**, which is inherently immune to network attack. [Inference: the extent of credit loss depends on architecture and attacker capability.]

```mermaid
flowchart TD
    A[Initiating Event<br/>Process upset or cyber manipulation] --> B[IPL 1: BPCS alarm + operator]
    B --> C[IPL 2: SIS / SIF]
    C --> D[IPL 3: Mechanical relief valve]
    D --> E[Residual Event Frequency]
    X[Single cyber compromise<br/>shared network, credentials, tools] -. defeats .-> B
    X -. may defeat .-> C
    D -. independent of cyber path .-> E
    style X fill:#f4cccc,stroke:#990000
    style D fill:#d9ead3,stroke:#38761d
```

### SIL vs Security Level

| Attribute | SIL (IEC 61508 / 61511) | SL (IEC 62443) |
| --- | --- | --- |
| Protects against | Random and systematic failure | Intentional attack |
| Nature of metric | Probabilistic ($PFD_{avg}$, $PFH$) | Qualitative, based on attacker capability |
| Applied to | Safety function (SIF) | Zone or conduit |
| Levels | 1 to 4 | 1 to 4 |
| Determination | Hazard and risk analysis | Cyber risk assessment (IEC 62443-3-2) |
| Assurance | Verification calculations, assessment | Requirements compliance (62443-3-3, 4-2) |

**Security Level meanings (simplified):**

| SL | Protects against |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation, simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation, sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation, sophisticated means, extended resources, IACS-specific skills, high motivation |

**Do not derive SL-T from SIL.** The SL-T of a SIS zone should come from a cyber risk assessment that considers the consequence of SIF failure, threat landscape, and existing countermeasures. A high SIL raises the **consequence** input, which often justifies a higher SL-T, but the mapping is not automatic.

### Cyber Risk Assessment for SIF Zones

A structured approach aligned with IEC 62443-3-2:

1. **System under consideration (SUC):** identify SIS assets, interfaces, and dependencies.
2. **Initial cyber risk assessment:** estimate unmitigated risk using worst-case consequence, informed by the SIL and hazard analysis.
3. **Partition into zones and conduits:** place the SIS in a dedicated zone.
4. **Detailed cyber risk assessment:** identify threats, vulnerabilities, likelihood, existing countermeasures, and residual risk per zone.
5. **Set SL-T:** choose target security level to bring residual risk to a tolerable level.
6. **Document security requirements:** feed into the Safety Requirements Specification and design.
7. **Verify and monitor:** compare SL-A with SL-T; reassess on change.

**Semi-quantitative cyber risk scoring (illustrative):**

$$Risk_{cyber} = Likelihood \times Consequence$$

| Likelihood factor | Description |
| --- | --- |
| Threat capability and motivation | Who can and would attack |
| Vulnerability exposure | Reachability, known weaknesses |
| Countermeasure effectiveness | Existing controls and detection |

| Consequence factor | Description |
| --- | --- |
| Safety consequence | Injury, fatality, environmental release, informed by hazard analysis and the SIL of the SIF |
| Operational and financial consequence | Downtime, damage, regulatory impact |

Because the consequence side is taken from the hazard analysis, **higher SIL SIFs tend to receive higher consequence ratings**, which is the principal legitimate link between SIL and SL-T.

### Mapping Cyber Findings to Safety Documentation

| Cyber Finding | Safety Document Impact |
| --- | --- |
| Credible cyber-caused initiating event | Add to HAZOP/LOPA scenario list |
| IPL independence compromised by shared paths | Adjust IPL credit; update SIL target |
| Required SL-T for SIS zone | Add security requirements to the SRS |
| Need for integrity monitoring or key-switch control | Add to design specification and proof test procedure |
| Patch policy conflicts with certified firmware | Add to MOC and vendor coordination procedure |
| Bypass exposure | Update bypass management procedure |

### Functional Safety Failure Modes Caused by Cyber Events

| Failure Mode | Cyber Mechanism | Effect on SIL Claim |
| --- | --- | --- |
| Loss of function (fail-to-danger) | Logic altered, SIF disabled, bypass set | $PFD$ effectively approaches 1 |
| Spurious activation | False process values injected, forced trip | Availability loss, secondary hazards, "cry wolf" pressure to bypass |
| Degraded response time | Network congestion, resource exhaustion | Exceeds process safety time |
| Undetected dangerous failure | Diagnostics suppressed, alarms hidden | Assumed diagnostic coverage invalid |
| Common cause defeat | Shared credential, network, or software | Redundancy credit invalid |
| Loss of situational awareness | Operator view manipulated | Operator response IPL invalid |
| Persistent compromise | Malicious firmware | Proof tests may not reveal it |

**Spurious trip caution:** an attacker does not need to disable a SIF to cause harm. Repeated forced trips can push operators toward bypassing the SIF, which is itself dangerous.

### Architectural Constraints and Cyber Considerations

IEC 61508 and IEC 61511 limit the maximum SIL of a subsystem based on **Hardware Fault Tolerance (HFT)** and **Safe Failure Fraction (SFF)**:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

High diagnostic coverage improves SFF and allows higher SIL with less redundancy. However, diagnostics are software functions that can be targeted. Redundant identical channels also share the same firmware and vulnerabilities (**systematic common cause**). Diversity in technology and vendor can help against both random and some cyber common cause, at the cost of complexity and maintenance burden.

### Design Principles to Preserve SIL Under Cyber Threat

| Principle | Application |
| --- | --- |
| Independence | Separate SIS from BPCS in hardware, software, network, credentials, and engineering tools |
| Zoning | Dedicated SIS zone with default-deny conduits |
| Minimize attack surface | Disable unused services, ports, and interfaces on safety devices |
| Fail-safe default | Loss of communication or power drives to the safe state |
| Hardware protection | Key-switch or hardware write-protection; RUN mode during operation |
| Integrity assurance | Signed firmware and logic, baseline hash verification |
| Directional data flow | Read-only or unidirectional exchange from SIS outward |
| Diversity | Consider diverse technology for critical IPLs where justified |
| Non-programmable safeguards | Mechanical relief, hardwired trips, and passive devices as backstops |
| Least privilege | Role-based, unique, multi-factor authenticated access |
| Detection | Passive monitoring of mode changes, downloads, bypasses, and anomalies |
| Recovery | Offline, verified backups of logic and configuration |

```mermaid
flowchart LR
    subgraph ENT[Enterprise Zone]
        E1[Business Systems]
    end
    subgraph DMZ[Industrial DMZ]
        D1[Historian Mirror]
        D2[Jump Host + MFA]
    end
    subgraph BPCS[Control Zone - BPCS]
        B1[HMI / SCADA]
        B2[Controllers]
    end
    subgraph SIS[Safety Zone - SIS<br/>SL-T from cyber risk assessment]
        S1[Logic Solver<br/>Key-switch RUN]
        S2[SIS Engineering Workstation<br/>Dedicated]
    end
    subgraph FIELD[Field]
        F1[Sensors]
        F2[Final Elements]
    end
    E1 --> DMZ
    DMZ -->|Firewall conduit| BPCS
    BPCS -->|Restricted, read-only| SIS
    SIS --> F1
    SIS --> F2
    S2 -.->|Controlled path| S1
```

### Proof Testing with a Cyber Dimension

The proof test interval $T_I$ is a direct input to $PFD_{avg}$. Extending proof testing to cover cyber-relevant integrity strengthens the credibility of the SIL claim.

| Traditional Proof Test Item | Cyber-Extended Item |
| --- | --- |
| Sensor calibration and response | Verify transmitter configuration and setpoints against baseline |
| Logic solver function test | Compare running logic hash or signature to approved baseline |
| Final element stroke and timing test | Confirm no unauthorized overrides or forced I/O |
| Trip path end-to-end test | Verify bypass states, mode switch position, and alarm functions |
| Documentation of results | Review access, download, and mode-change logs since last test |

### Example: Effective PFD Estimator (Conceptual)

The script below illustrates the conceptual mixture model. It is an **educational sketch**, not an accepted verification method; $P_c$ cannot be reliably measured and no standard mandates this calculation.

```python
def sil_band(pfd: float) -> str:
    if pfd < 1e-4:
        return "Better than SIL 3 band"
    if pfd < 1e-3:
        return "SIL 3"
    if pfd < 1e-2:
        return "SIL 2"
    if pfd < 1e-1:
        return "SIL 1"
    return "Below SIL 1"

def effective_pfd(pfd_random: float, p_compromised: float, pfd_compromised: float = 1.0) -> float:
    """Conceptual mixture of random-failure PFD and compromised-state PFD."""
    return (1.0 - p_compromised) * pfd_random + p_compromised * pfd_compromised

pfd_random = 5.0e-4   # illustrative SIL 3 design
for pc in [0.0, 0.0001, 0.001, 0.01, 0.05]:
    p = effective_pfd(pfd_random, pc)
    print(f"P_c = {pc:<7} -> PFD_eff = {p:.3e} -> {sil_band(p)}")
```

**Output**



```
P_c = 0.0     -> PFD_eff = 5.000e-04 -> SIL 3
P_c = 0.0001  -> PFD_eff = 6.000e-04 -> SIL 3
P_c = 0.001   -> PFD_eff = 1.499e-03 -> SIL 2
P_c = 0.01    -> PFD_eff = 1.050e-02 -> SIL 1
P_c = 0.05    -> PFD_eff = 5.024e-02 -> SIL 1
```

**Key Points**

- Even a 0.1% probability of being compromised degrades a SIL 3 design by roughly one SIL band in this model.
- The output demonstrates sensitivity, not a validated prediction.
- The takeaway is qualitative: for high-SIL functions, keeping $P_c$ extremely low (through segmentation, integrity control, and monitoring) is as important as the hardware $PFD_{avg}$.

### Example: Logic Integrity Baseline Check

```python
import hashlib
import hmac
from pathlib import Path

def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def verify_against_baseline(exported: str, baseline_file: str) -> bool:
    current = sha256_file(exported)
    baseline = Path(baseline_file).read_text().strip().lower()
    return hmac.compare_digest(current, baseline)

if __name__ == "__main__":
    ok = verify_against_baseline("sif_101_logic.bin", "sif_101_baseline.sha256")
    print("Integrity OK" if ok else "MISMATCH - trigger MOC and incident review")
```

**Output**



```
Integrity OK
```

**Key Points**

- Real controllers may expose vendor-specific application checksums or signatures; the export path itself must be trusted. Behavior varies by vendor.
- A mismatch is a trigger for investigation, not proof of malicious activity.

### Security Considerations in the Safety Requirements Specification

Include, per SIF or per SIS zone:

- Target SL-T and rationale from the cyber risk assessment
- Allowed communication paths, protocols, and directions
- Authentication and authorization requirements for engineering and operator access
- Requirements for key-switch or hardware write-protection
- Logging and alarm requirements for downloads, mode changes, and bypasses
- Firmware and logic integrity verification requirements
- Patch and update handling, including vendor validation and MOC
- Backup, restore, and recovery requirements
- Requirements that security controls **must not degrade** response time or availability below safety needs

### Trade-Off Analysis: Security Controls vs SIL Performance

| Security Control | Potential Impact on SIL Performance | Mitigation |
| --- | --- | --- |
| Encryption and authentication on safety network | Added latency, jitter | Verify against process safety time; place security at boundary rather than in-loop where appropriate |
| Deep packet inspection at SIS boundary | Latency, possible false blocks | Test in representative environment; tune rules |
| Account lockout policies | Operator locked out during emergency | Break-glass procedure, monitored and audited |
| Active scanning | Spurious trips or degraded performance | Avoid on live safety devices; use passive monitoring |
| Automated patching | Unvalidated firmware change | Route through MOC and vendor validation |
| Centralized logging and SSO | Reintroduces common cause paths | Keep one-way, read-only flows out of the SIS |

Decision principle: **a safety function must not be degraded by a security control without a documented, accepted risk decision.**

### Governance and Roles

| Role | Responsibility |
| --- | --- |
| Process safety engineer | Owns hazard analysis, LOPA, SIL determination; identifies cyber-enabled scenarios |
| Control systems engineer | Implements SIS and BPCS with secure configuration |
| OT security engineer | Cyber risk assessment, zoning, monitoring, SL-T definition |
| Operations | Bypass procedures, first response to alarms |
| Management | Risk acceptance and trade-off decisions |
| Vendor / integrator | Safety manual, secure development evidence, patch guidance |

A joint safety and security review at HAZOP, MOC, and incident review ensures SIL and cyber decisions are consistent.

### Common Pitfalls

- Equating SIL with SL or deriving SL-T directly from SIL
- Claiming redundancy benefit while sharing firmware, credentials, or networks across channels
- Crediting the operator-alarm IPL without checking that the display path is independent of a compromised BPCS
- Using $PFD_{avg}$ alone to justify SIL while ignoring architectural constraints and systematic capability
- Excluding cyber-caused initiating events from HAZOP and LOPA
- Leaving the safety controller in PROGRAM mode
- Applying patches to certified firmware without MOC and revalidation
- Running active scans against live safety controllers
- Treating the safety protocol's CRC and sequence checks as security controls
- Storing baselines and backups where an attacker on the OT network can alter them
- Assuming a high SIL guarantees resilience against deliberate attack

### Conclusion

A SIL quantifies how well a safety function performs against random and systematic failure under stated assumptions. Cyber risk challenges those assumptions because an intelligent adversary creates correlated, non-random failures that bypass independence and redundancy. Correct practice keeps the two metrics distinct: SIL for functional integrity, SL for attack resistance. It links them through the risk assessment process by feeding cyber-caused scenarios into hazard analysis, determining SL-T from consequence and threat, keeping the SIS independent and segmented, extending proof testing to cover integrity, and retaining non-programmable safeguards as a final backstop.

### Next Steps

- Practice LOPA with cyber-caused initiating events and IPL independence analysis
- Study IEC 62443-3-2 (risk assessment, zones and conduits) and IEC 62443-3-3 (system security requirements)
- Review IEC 61511 security risk assessment requirements and ISA-TR84.00.09
- Learn PFD calculation methods including common cause and repair time modelling
- Explore STPA-Sec and cyber PHA for combined safety and security hazard analysis
- Analyze the TRITON/TRISIS incident from primary sources
- Study safety communication protocols (PROFIsafe, CIP Safety) and their security limits
- Develop a cyber-extended proof test checklist for a sample SIF

**Related Topics**

- IEC 61511 and Safety Instrumented Systems
- Functional safety and cybersecurity overlap
- Layers of Protection Analysis (LOPA)
- IEC 62443 Security Levels and zone/conduit model
- Common cause failure and beta-factor modelling
- Bypass and override management
- Management of Change with security impact analysis
- Cyber PHA and STPA-Sec
- SIS hardening and key-switch management