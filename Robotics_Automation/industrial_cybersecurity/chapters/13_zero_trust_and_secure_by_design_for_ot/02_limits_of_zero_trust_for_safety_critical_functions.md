## Limits of Zero Trust for Safety Critical Functions


Zero Trust is a security model that removes implicit trust based on network location and requires every access request to be authenticated, authorized, and continuously evaluated. Its core mechanisms (per-session verification, policy decision and enforcement points, dynamic context evaluation, and centralized identity) assume that a failed or delayed decision is an acceptable cost: a denied or delayed request is an inconvenience. In Safety Critical Functions (SCFs) this assumption inverts. A safety function that fails to act, acts late, or is blocked by a security control can cause injury, loss of life, environmental release, or equipment destruction. Zero Trust therefore has hard limits in the safety domain, and a defensible architecture must define where its mechanisms stop, what replaces them, and how the resulting residual risk is governed.

### Defining Safety Critical Functions

A Safety Critical Function is a function whose failure, or unavailability at the moment of demand, can directly lead to hazardous events. Typical implementations include:

- **Safety Instrumented Systems (SIS):** Independent controller, sensor, and final-element chains that bring a process to a safe state (for example, emergency shutdown, high-pressure trip, burner management).
- **Emergency Shutdown (ESD) and Fire and Gas (F&G) systems.**
- **Machinery safety functions:** Safety PLCs, light curtains, safety-rated drives (for example, Safe Torque Off), and e-stop chains.
- **Railway signaling and interlocking, and other transport safety systems.**
- **Protection relays and interlocks in electric power systems** (for example, protective relaying with trip decisions in milliseconds).
- **Medical and nuclear safety systems,** which are governed by sector-specific standards beyond the scope of this document.

Relevant functional safety standards include IEC 61508 (generic), IEC 61511 (process industry SIS), and ISO 13849 / IEC 62061 (machinery). The reliability target of a safety function is expressed as a Safety Integrity Level (SIL 1 to 4) or Performance Level (PL a to e). For low-demand mode, SIL is defined by the Average Probability of Failure on Demand (PFDavg):

$$\text{PFD}_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

for a simple 1oo1 architecture, where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof-test interval. Any component added to the safety path, including a security component, contributes to this calculation and must be justified within it.

**Key Points**

- Safety functions are engineered to a quantified probability of failure; adding security dependencies to the safety path degrades or complicates that quantification.
- Safety and security share a common goal of protecting people and processes but optimize different properties: safety prioritizes deterministic, fail-safe behavior, whereas security prioritizes controlled access.

### Where Zero Trust Assumptions Collide with Safety Engineering

| Zero Trust Assumption | Safety Engineering Reality | Resulting Conflict |
| --- | --- | --- |
| Every request is evaluated by a policy engine before access | Trip and shutdown actions must occur within a bounded time without external dependency | A remote policy decision in the trip path adds latency and a failure point |
| Deny by default when context is missing | Safe state must be reached even when supporting infrastructure is down | A fail-closed policy service outage could block or delay a legitimate protective action |
| Centralized identity and authentication | Safety loops must function with no directory, network, or certificate authority available | Dependence on IdP or PKI availability violates independence |
| Continuous verification and telemetry feedback | Safety logic should be simple, deterministic, and verifiable | Adaptive, risk-scored decisions are difficult to verify against a SIL claim |
| Frequent patching and posture-driven updates | Safety firmware and logic are validated, locked, and changed only under strict management of change | Automated posture remediation can invalidate certified configurations |
| Agent-based endpoint controls | Certified safety controllers are closed, validated platforms | Third-party agents may be unsupported and can void certification |
| Dynamic, context-driven policy | Safety requires predictable, repeatable behavior | Policy drift or misconfiguration introduces non-determinism |

### Core Limits, Examined

#### Limit 1: Latency and Determinism

Safety functions are governed by a Process Safety Time (PST): the interval between a hazardous condition arising and a hazardous event occurring if no protective action is taken. The safety response time (sensor to logic solver to final element) must fit well inside it:

$$T_{sensor} + T_{logic} + T_{final\ element} + T_{comm} < \text{PST}$$

Inserting a verification hop, deep packet inspection, TLS session establishment, or a policy lookup into the protective path adds $T_{comm}$ that is variable and hard to bound. In protection relaying and fast interlocks, the budget can be in the low milliseconds (for example, power-system protection schemes such as IEC 61850 GOOSE targeting a few milliseconds for time-critical messages). Inline cryptographic processing or stateful inspection may not meet such budgets, and behavior depends on the specific hardware and configuration [Inference: exact latency impact varies by product and must be measured in the target environment].

#### Limit 2: Availability and the Fail-Open versus Fail-Closed Dilemma

A Zero Trust deployment must define behavior when the policy infrastructure is unreachable. For remote engineering access, fail-closed is appropriate. For a safety path, the analogous question is different: the safe state must be reachable regardless of the state of security infrastructure.

- If a security control in the safety path fails closed, it may block a required trip, creating a **dangerous failure**.
- If it fails open, it may bypass security controls, creating a **security exposure** that is acceptable only if compensated elsewhere.

The resolution is architectural: keep security enforcement out of the protective action path, and place it around the safety system (at conduits and management planes) rather than inside the loop.

#### Limit 3: Independence and Common-Cause Failure

Functional safety requires that protection layers be independent of the basic process control system (BPCS) and of each other, so a single fault or compromise cannot defeat both the control and the protection. IEC 61511 emphasizes this separation, and IEC 62443 addresses it through zone and conduit design, with the SIS commonly placed in its own zone with a target Security Level appropriate to the consequence.

Zero Trust architectures tend to centralize: one identity provider, one policy engine, one management plane, one certificate authority. If safety controllers or their engineering workstations depend on those shared services, a compromise or outage becomes a **common-cause failure** across otherwise independent layers. This directly conflicts with the independence principle.

**Key Points**

- Centralization that helps security (single policy plane) can undermine safety independence.
- The safety zone should be operable, and safe, with all enterprise and OT-wide security services unavailable.

#### Limit 4: Certified, Closed Platforms and Constrained Compute

Safety controllers (for example, TÜV-certified safety PLCs) are validated as a whole under a defined configuration. They typically:

- Run a restricted, deterministic firmware without support for third-party agents.
- Have limited memory and processing headroom, with no capacity for TLS termination, certificate management, or rich logging on every message.
- May lack native authentication on safety protocols, or implement only vendor-specific safety-layer protection.
- Are subject to a certified change process; modifying software or configuration may require revalidation.

Zero Trust controls that assume agent installation, frequent updates, or per-message cryptographic operations at the endpoint are frequently infeasible. Enforcement must therefore be external (network-based) and must not alter the certified configuration.

#### Limit 5: Safety Communication Protocols Have Their Own Integrity Model

Many safety networks use "black channel" protocols (for example, PROFIsafe, CIP Safety, FSoE, and the safety layers of similar protocols). These add end-to-end integrity measures (sequence counters, timeouts, CRCs, and watchdogs) designed to detect corruption, delay, insertion, and repetition on an **untrusted** transport. They are engineered for **random hardware and communication faults**, not for **malicious adversaries**. A determined attacker with network access may be able to cause denial of the safety function (forcing a safe-state trip, which is safe but disruptive) or, in poorly protected implementations, may attempt manipulation of safety parameters through the engineering path [Inference: feasibility depends on protocol version, vendor implementation, and network exposure].

This means:

- Safety-layer integrity mechanisms do **not** substitute for security controls; they address a different threat model.
- Security controls must protect the **engineering and parameterization plane** of safety systems, since that is where malicious changes to safety logic or setpoints would occur.
- Overlaying Zero Trust encryption or inspection on safety traffic can interfere with timing-sensitive safety message monitoring (watchdog timeouts can cause spurious trips).

#### Limit 6: Verification Burden and Certification Impact

A safety claim (SIL/PL) depends on demonstrable, testable behavior. Complex, adaptive, and context-driven policy engines are hard to verify exhaustively. Introducing them into, or as a dependency of, a certified function raises the burden of proof and may require re-assessment. Even changes external to the safety zone that alter timing or connectivity may need assessment through management of change.

#### Limit 7: Human Factors and Emergency Override

Zero Trust workflows (approval tickets, MFA prompts, JIT provisioning) introduce friction. During an emergency, operators and maintenance staff may need to act quickly on safety equipment. Overly rigid authentication gates can delay emergency response or create incentives to circumvent controls (shared credentials, propped-open access), which is worse than a well-designed exception process.

#### Limit 8: Bypass and Maintenance Overrides Are Inherent to Safety Operation

Safety systems legitimately support bypasses, overrides, and forced values during commissioning, proof testing, and maintenance, governed by procedural controls (permits, key-switches, second-person verification). These are safety-sanctioned exceptions that a naive Zero Trust "deny everything not explicitly verified" policy does not model. Each bypass is also a security-relevant event requiring logging and review.

#### Limit 9: Legacy and Long Lifecycle

Safety equipment often remains in service for decades and is deliberately left unchanged after validation. Retrofitting modern identity, encryption, or agent capabilities is frequently impossible without replacement, so Zero Trust must be approximated through compensating network isolation rather than achieved natively.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Zero Trust Enforcement Boundary Around a Safety Zone (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Zero Trust Enforcement Boundary Around a Safety Zone (svg_diagram)</text>
<rect x="20" y="45" width="860" height="110" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Zero Trust Control Plane (enterprise and OT-wide)</text>
<rect x="50" y="80" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="140" y="105" text-anchor="middle">Policy Engine</text>
<text x="140" y="123" text-anchor="middle" font-size="11">Identity, context, risk</text>
<rect x="260" y="80" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="350" y="105" text-anchor="middle">PAM / Session Broker</text>
<text x="350" y="123" text-anchor="middle" font-size="11">JIT, MFA, recording</text>
<rect x="470" y="80" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="560" y="105" text-anchor="middle">SIEM / OT NDR</text>
<text x="560" y="123" text-anchor="middle" font-size="11">Passive monitoring</text>
<rect x="680" y="80" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="770" y="105" text-anchor="middle">Change / Ticketing</text>
<text x="770" y="123" text-anchor="middle" font-size="11">Approvals, windows</text>
<rect x="120" y="180" width="660" height="60" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="205" text-anchor="middle" font-weight="bold">Conduit Enforcement (outside the protective loop)</text>
<text x="450" y="225" text-anchor="middle" font-size="12">Firewall allow-list, unidirectional gateway, brokered engineering jump host</text>
<rect x="20" y="265" width="860" height="240" fill="#f0fdf4" stroke="#15803d" stroke-width="2" />
<text x="30" y="285" font-weight="bold">Safety Zone (independent; safe and operable with all security services unavailable)</text>
<rect x="50" y="305" width="230" height="80" fill="#fff" stroke="#374151" />
<text x="165" y="330" text-anchor="middle">Sensors</text>
<text x="165" y="350" text-anchor="middle" font-size="11">Hardwired or safety-rated</text>
<rect x="335" y="305" width="230" height="80" fill="#fff" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="330" text-anchor="middle">Safety Logic Solver</text>
<text x="450" y="350" text-anchor="middle" font-size="11">Deterministic; no security</text>
<text x="450" y="366" text-anchor="middle" font-size="11">dependency in trip path</text>
<rect x="620" y="305" width="230" height="80" fill="#fff" stroke="#374151" />
<text x="735" y="330" text-anchor="middle">Final Elements</text>
<text x="735" y="350" text-anchor="middle" font-size="11">Valves, breakers, drives (STO)</text>
<rect x="50" y="410" width="230" height="70" fill="#fff" stroke="#374151" stroke-dasharray="5,3" />
<text x="165" y="435" text-anchor="middle">Safety Engineering WS</text>
<text x="165" y="455" text-anchor="middle" font-size="11">Access via broker only; key-switch</text>
<rect x="335" y="410" width="230" height="70" fill="#fff" stroke="#374151" stroke-dasharray="5,3" />
<text x="450" y="435" text-anchor="middle">Physical Controls</text>
<text x="450" y="455" text-anchor="middle" font-size="11">Locked cabinets, key-switch, permits</text>
<rect x="620" y="410" width="230" height="70" fill="#fff" stroke="#374151" stroke-dasharray="5,3" />
<text x="735" y="435" text-anchor="middle">Passive Monitor (TAP)</text>
<text x="735" y="455" text-anchor="middle" font-size="11">Read-only; no inline impact</text>
<line x1="280" y1="345" x2="335" y2="345" stroke="#111" stroke-width="2" />
<line x1="565" y1="345" x2="620" y2="345" stroke="#111" stroke-width="2" />
<line x1="450" y1="140" x2="450" y2="180" stroke="#111" stroke-width="2" />
<line x1="450" y1="240" x2="450" y2="265" stroke="#111" stroke-width="2" />
</svg>

### Design Responses: Where Zero Trust Stops and What Replaces It

The practical resolution is not to abandon Zero Trust but to **scope it correctly**: apply it rigorously to the access, management, and data-export planes around the safety zone, and rely on engineered safety and isolation mechanisms inside the protective loop.

#### Principle 1: Keep Security Out of the Protective Action Path

The trip path (sensor to logic solver to final element) should not depend on an authentication service, policy engine, certificate authority, or inline security appliance. It should operate with hardwired signals or safety-rated networks whose behavior is deterministic and independently verified.

#### Principle 2: Enforce at the Boundary, Not Inside

- Place the safety zone behind a dedicated conduit with deny-by-default rules.
- Restrict engineering and parameterization access through a brokered jump host, with MFA, session recording, and time-boxed approval.
- Use passive monitoring (network TAP or SPAN feeding OT-aware detection) rather than inline inspection, so monitoring cannot affect timing or availability.

#### Principle 3: Prefer Physical and Procedural Controls Where Digital Ones Cannot Reach

For the highest-consequence functions, physical controls are more robust than any policy engine:

- Hardware key-switches (for example, RUN/PROG or remote/local modes) that prevent logic changes unless physically enabled.
- Locked cabinets and controlled physical access.
- Hardwired trip and interlock signals for the most critical functions.
- Unidirectional gateways for outbound data, which provide a hardware-enforced one-way path that cannot be reversed by software compromise.
- Permit-to-work and second-person verification for bypasses and logic changes.

#### Principle 4: Isolate the Safety System and Preserve Independence

Follow IEC 61511 independence and IEC 62443 zone-and-conduit practice:

- Place the SIS in its own zone, separate from the BPCS, with a defined target Security Level.
- Avoid shared identity and management dependencies that could produce common-cause failure.
- Provide local, offline operation and recovery capability (local accounts or credentials under strict physical control for break-glass use, with mandatory review after each use).

#### Principle 5: Integrate Safety and Security Risk Assessment

Conduct joint analysis so security requirements do not silently erode safety assumptions:

- Combine process hazard analysis (HAZOP, LOPA) with cybersecurity risk assessment (for example, IEC 62443-3-2), as recommended in IEC 61511 and ISA guidance including ISA-TR84.00.09 on cybersecurity related to the safety lifecycle.
- Treat a cyber-induced spurious trip as a safety- and availability-relevant scenario, and a cyber-induced failure to trip as a dangerous scenario requiring stronger controls.
- Assess every proposed security control for its effect on Process Safety Time, PFD, and independence.

#### Principle 6: Change Control With Safety Validation

Any security change touching the safety zone (firewall rule, inspection feature, firmware update) passes through Management of Change, including safety impact assessment and, where applicable, functional safety revalidation.

### Comparison: Zero Trust Mechanism Applicability by Plane

| Plane / Function | Zero Trust Applicability | Recommended Approach |
| --- | --- | --- |
| Remote and vendor access to safety engineering | High | Brokered JIT sessions, MFA, recording, ticket binding |
| Safety engineering workstation | High | Hardened, managed host; application allow-listing; access only via broker |
| Firmware/logic download to safety controller | High, with physical controls | Key-switch in PROG, change ticket, second-person verification, hash verification |
| Safety zone boundary (conduit) | High | Deny-by-default firewall; allow-listed sources; passive monitoring |
| Data export (historian, diagnostics) | High | Unidirectional gateway or strictly filtered outbound conduit |
| Inter-device safety protocol traffic (black channel) | Low to moderate | Segmentation and isolation; avoid inline inspection or encryption that disturbs timing |
| Sensor-to-logic-to-final-element trip path | Not applicable | Deterministic, independent; hardwired or safety-rated; no security dependency |
| Emergency shutdown actuation | Not applicable | Physical and hardwired; must never wait on an authentication or policy decision |
| Bypass and override management | Moderate | Procedural permits, logging, and detection of bypass state |

### Example: Compensating Boundary Policy for a Safety Zone

The following conceptual policy shows enforcement outside the protective loop, with passive monitoring and tightly scoped engineering access. Syntax and features vary by product.

```text
# Safety-zone boundary firewall (conceptual)

# 1. Default posture
DEFAULT  DENY  LOG+ALERT

# 2. Engineering access: only from the brokered jump host, only in an approved window
ALLOW  src=JH-SAFETY-01  dst=SIS-ENGWS-01  proto=rdp  window=ticket_required  mfa=required
ALLOW  src=SIS-ENGWS-01  dst=SIS-LS-01     proto=vendor_safety_engineering  window=ticket_required
        # Logic download additionally requires physical key-switch = PROG (not enforceable by the firewall)

# 3. Outbound data only (diagnostics/historian), no inbound path
ALLOW  src=SIS-LS-01     dst=DIODE-TX-01   proto=syslog_or_opc_readonly     # one-way gateway

# 4. Explicitly forbid enterprise and BPCS initiated writes to the safety zone
DENY   src=BPCS-ZONE     dst=SAFETY-ZONE   proto=ANY   func=WRITE|DOWNLOAD|FORCE   LOG+ALERT
DENY   src=ENTERPRISE    dst=SAFETY-ZONE   proto=ANY                                LOG+ALERT

# 5. Monitoring: passive only (TAP/SPAN), never inline in the safety-message path
MONITOR  tap=SAFETY-ZONE-TAP  detect=[program_download, mode_change, force_enable, bypass_set]
```

**Output (illustrative detection event):**

```text
ALERT severity=critical
  event      = safety_logic_download_attempt
  source     = 10.30.5.44 (not in approved_jumphost_list)
  target     = SIS-LS-01
  ticket     = none
  key_switch = RUN (per controller status telemetry)
  action     = blocked at boundary; incident opened; OT owner and safety lead notified
```

### Example: Safe Failure Behavior Matrix

Defining behavior for each dependency failure prevents ambiguity during design and testing.

| Failed Dependency | Effect on Remote Engineering Access | Effect on Safety Function | Required Design Property |
| --- | --- | --- | --- |
| Identity provider unreachable | Fail closed (no new sessions) | None; safety loop independent | Safety zone has no IdP dependency |
| Policy engine outage | Fail closed for remote sessions | None | Enforcement at boundary only |
| Jump host failure | No remote engineering | None | Local, physically controlled break-glass path |
| SIEM/NDR outage | Reduced visibility | None | Passive monitoring; alternate log retention |
| Boundary firewall failure | Depends on design (fail-closed isolates zone) | None if trip path is independent | Trip path not routed through the firewall |
| Time source outage | Log correlation degraded | Safety logic uses its own timing | Independent time for safety logic |

```mermaid
flowchart TD
    A[Security control proposed near safety zone] --> B{Is it in the protective<br/>action path?}
    B -- Yes --> C[Reject or relocate:<br/>keep trip path independent and deterministic]
    B -- No --> D{Could it affect timing,<br/>availability, or independence?}
    D -- Yes --> E[Safety impact assessment:<br/>PST, PFD, common-cause, MOC review]
    D -- No --> F{Does it alter certified<br/>configuration or firmware?}
    E --> F
    F -- Yes --> G[Revalidation / vendor approval required]
    F -- No --> H[Deploy at boundary or management plane]
    G --> H
    H --> I[Prefer passive monitoring and<br/>physical controls; test failure modes]
    I --> J[Document residual risk and<br/>governance approval]
```

### Threats That Zero Trust Alone Does Not Address in Safety Contexts

Even a well-implemented Zero Trust program leaves residual safety-relevant risks that require other mechanisms:

- **Insider or trusted-path abuse:** An authenticated, authorized engineer with legitimate access can still make an unsafe or malicious change. Mitigations: separation of duties, second-person verification, logic-change comparison against a golden baseline, and proof-test procedures after changes.
- **Supply chain compromise:** Malicious firmware or engineering software signed by a legitimate source passes verification. Mitigations: vendor security requirements, hash and signature validation, staged testing, and integrity baselining.
- **Compromise of the engineering workstation itself:** The workstation is a legitimate, authenticated source with the authority to reprogram safety logic. Mitigations: hardened, dedicated hosts, application allow-listing, physical key-switch controls, and program-download detection.
- **Denial of safety function via spurious trip:** Adversarial traffic causing a safe-state shutdown may be "safe" for people but costly operationally, and repeated nuisance trips can lead operators to bypass protections. Mitigations: segmentation, rate and protocol anomaly detection, and disciplined bypass management.
- **Physical attacks and tampering:** Outside the scope of network-centric Zero Trust. Mitigations: physical security and tamper detection.
- **Sensor and process manipulation:** Falsified process signals upstream of the safety logic can cause incorrect decisions. Mitigations: redundant and diverse sensing, plausibility checks, and voting architectures.

**Key Points**

- Zero Trust verifies who and what may communicate; it does not validate whether an authorized action is safe.
- Safety assurance rests on engineering (independence, redundancy, diversity, proof testing) and procedure, with security acting as a protective layer around it.

### Governance and Documentation

A defensible program documents its scoping decisions:

1. **Safety-security interface definition:** Explicitly state which security mechanisms apply to which planes and which are excluded from the protective path, with rationale.
2. **Residual risk register:** Record the accepted gaps (for example, legacy safety devices lacking authentication) and the compensating controls.
3. **Joint safety and security review board:** Include functional safety engineers, OT security, operations, and process safety in design and change decisions.
4. **Validation evidence:** Retain test results showing timing impact, failure-mode behavior, and independence were verified.
5. **Periodic reassessment:** Review with each proof-test cycle, major change, threat landscape shift, or regulatory update.

### Standards and Framework Alignment

- **IEC 61508 and IEC 61511:** Functional safety fundamentals, SIL determination, independence of protection layers, and the safety lifecycle for the process industry. IEC 61511 requires that a security risk assessment be performed for the SIS.
- **ISA/IEC 62443 series:** Zones, conduits, Security Levels, and foundational requirements; the SIS is commonly designated as its own zone with a target Security Level determined by risk.
- **ISA-TR84.00.09:** Guidance on cybersecurity related to the functional safety lifecycle.
- **ISO 13849 / IEC 62061:** Machinery functional safety.
- **NIST SP 800-207:** Zero Trust Architecture; assumes policy decision and enforcement points whose latency and availability characteristics must be evaluated against safety requirements.
- **NIST SP 800-82 Rev. 3:** OT security guidance, including considerations for safety systems and the priority of availability and safety.
- **NERC CIP and sector rules:** Where applicable to protection systems in the bulk electric system.
- **MITRE ATT&CK for ICS:** Includes techniques relevant to safety systems, such as impairing or inhibiting safety functions, which inform threat modeling.

Specific clause numbers, Security Level requirements, and control mappings vary across standard revisions; consult the currently published editions for compliance and certification work.

### Implementation Checklist

1. Inventory all safety-critical functions and classify by SIL/PL, process safety time, and consequence.
2. Map every dependency of each safety function (networks, servers, identity, time, engineering tools) and identify any security-service dependency in the trip path; eliminate or relocate them.
3. Place safety systems in dedicated zones with independent conduits and defined target Security Levels.
4. Apply Zero Trust controls to access, management, and data-export planes: MFA, brokered sessions, JIT approval, recording, deny-by-default.
5. Use passive monitoring for the safety zone; avoid inline inspection or encryption in timing-critical safety message paths unless validated.
6. Implement physical and procedural controls (key-switches, locked cabinets, permits, second-person verification) for logic changes and bypasses.
7. Establish detection for safety-relevant events: program downloads, mode changes, forced values, bypass activation, and unexpected sources.
8. Define and test failure behavior for every security dependency; confirm safe operation with all security infrastructure unavailable.
9. Integrate cybersecurity into process hazard analysis and functional safety assessment, quantifying effects on PST and PFD.
10. Route all changes affecting the safety zone through Management of Change with safety validation.
11. Maintain golden baselines and tested offline backups of safety logic and configuration; verify integrity after maintenance.
12. Document residual risk, compensating controls, and governance approvals; review at each proof-test cycle and after significant changes.

### Conclusion

Zero Trust is a powerful model for controlling who and what may reach industrial assets, but it has firm limits at the safety-critical core. Its reliance on remote policy decisions, centralized identity, dynamic context, inline inspection, and agent-based posture conflicts with the determinism, independence, bounded latency, certified-platform, and fail-safe requirements of functional safety. The workable approach is to apply Zero Trust rigorously around the safety system, at the boundary, engineering, and data-export planes, while keeping the protective action path independent of security infrastructure and relying on hardwired design, physical controls, and procedural safeguards inside it. Joint safety and security risk assessment, disciplined change management, and documented residual risk keep the two disciplines reinforcing rather than undermining each other.

**Related Topics**

- IEC 61511 SIS lifecycle and independence requirements
- ISA-TR84.00.09 cybersecurity in the safety lifecycle
- Process Safety Time, SIL verification, and PFD calculation
- Safety communication protocols (PROFIsafe, CIP Safety, FSoE) and black channel security limits
- Unidirectional gateways and hardware-enforced isolation
- Management of Change for safety and security-relevant modifications
- Physical security controls: key-switches, cabinets, permit-to-work
- Combined HAZOP/LOPA and cyber risk assessment (IEC 62443-3-2)
- Detecting safety-system manipulation (MITRE ATT&CK for ICS: inhibit response function)
- Secure by Design and secure development lifecycle for safety-certified products