## Safety Considerations for Testing Live Environments


### Overview

Testing a **live** Industrial Control System (ICS) or Operational Technology (OT) environment differs fundamentally from testing an enterprise IT network. In IT, the worst outcome of a failed test is usually data loss or downtime. In OT, a failed test can move physical equipment, upset a chemical process, defeat a safeguard, or endanger people. The controlling principle is therefore that **the security test must never become the cause of the incident it is meant to prevent**.

Live-environment testing is sometimes unavoidable (for example, when no representative test bed exists, or when validating the real configuration and real network paths). When it is performed, it must be governed by a formal safety framework: defined scope, process-safety involvement, conservative technique selection, engineered stop conditions, and tested recovery. This item covers the planning, controls, techniques, and governance that make live testing defensible.

**Key Points**

- **Prefer non-live alternatives first.** Lab replicas, factory acceptance test (FAT) systems, digital twins, and vendor test benches carry far less risk. Test live only for what cannot be validated elsewhere.
- **Passive before active.** Observation, configuration review, and offline analysis should exhaust their value before any packet is sent to a live control device.
- **Process safety owns the go/no-go.** Operations and process safety authorities, not the test team, decide whether a test can proceed and when it must stop.
- **Fragile devices are the norm.** Many PLCs, RTUs, and IEDs have limited network stacks that can crash, reset, or hang when they receive unexpected traffic, and behavior varies by vendor and firmware.
- **Safety systems are out of bounds by default.** Safety Instrumented Systems and their engineering paths should be excluded from active testing unless explicit, specialized authorization exists.
- Specific procedures and tolerances vary by facility, device, and jurisdiction; treat the material here as a framework to adapt, not a universal rule set.

### Why Live OT Testing Is Different

| Dimension | Enterprise IT | Live OT / ICS |
| --- | --- | --- |
| Consequence of failure | Data loss, service outage | Physical harm, equipment damage, environmental release, loss of life |
| Availability requirement | Tolerates maintenance windows and reboots | Continuous operation; shutdowns are costly and can themselves be hazardous |
| Device resilience | Robust network stacks | Often fragile, resource-constrained, non-hardened stacks |
| Patch and restart | Routine | Infrequent; restart may require process shutdown and re-validation |
| Timing sensitivity | Latency tolerant | Deterministic, real-time; jitter or delay can degrade control |
| Protocols | Standard, well-tested | Legacy, unauthenticated, vendor-specific |
| Change control | Agile | Management of Change (MOC) and safety review required |
| Rollback | Snapshot or reimage | May require physical intervention, firmware reload, or process restart |
| Visibility | Extensive logging | Sparse logging; limited forensic data |

### Risk Categories in Live Testing

| Risk Category | Description | Example |
| --- | --- | --- |
| Device crash or lockup | Malformed or high-volume traffic causes a controller fault or communications failure | Scan against a legacy PLC causes a stop or fault state |
| Unintended process change | A write or command alters output, setpoint, or mode | Test write to a register that drives a valve |
| Loss of view or control | HMI or SCADA disruption blinds operators | Network congestion delays alarm delivery |
| Safety function degradation | Test traffic or actions affect SIS availability or timing | Unexpected traffic reaches a safety controller, causing a spurious trip or degraded response |
| Spurious shutdown | Test triggers an interlock or trip | Bypass misuse or forced I/O results in a trip |
| Cascading effects | Disruption propagates to dependent systems | Loss of a compressor controller stresses upstream and downstream units |
| Data integrity | Test alters historian, alarm, or configuration data | Injected values contaminate records used for compliance |
| Personnel hazard | Unexpected equipment motion near people | Actuator moves while maintenance staff are present |
| Environmental and regulatory | Release or emission exceedance | Upset causes flaring or discharge |
| Persistence of test artifacts | Leftover accounts, rules, or files | Test credentials remain on a production system |

### Decision Framework: Should This Be Tested Live?

```mermaid
flowchart TD
    A[Test objective identified] --> B{Can it be validated<br/>on a lab, twin, or FAT system?}
    B -- Yes --> C[Test in non-production environment]
    B -- No --> D{Can passive observation<br/>or offline analysis answer it?}
    D -- Yes --> E[Use passive methods<br/>SPAN/TAP, config review, log analysis]
    D -- No --> F{Does the test touch<br/>safety systems or safety-critical loops?}
    F -- Yes --> G[Exclude by default<br/>Require specialized authorization<br/>and process safety sign-off]
    F -- No --> H{Is worst-case consequence<br/>acceptable and bounded?}
    H -- No --> I[Do not test live<br/>Redesign test or accept risk residually]
    H -- Yes --> J[Proceed with controlled live test<br/>under formal safety framework]
    G --> K{Authorization granted?}
    K -- No --> I
    K -- Yes --> J
```

### Governance and Authorization

#### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Asset owner / plant management | Accountable for risk acceptance and final authorization |
| Operations / control room supervisor | Real-time authority to approve, pause, or halt testing; owns the process |
| Process safety engineer | Assesses hazard impact, defines no-go areas, validates stop conditions |
| Control systems engineer | Advises on device fragility, safe states, and recovery procedures |
| OT security test lead | Plans and executes tests within approved limits |
| Vendor / integrator (as needed) | Provides device-specific behavior and support during test |
| Safety and health representative | Ensures personnel protection measures |
| Independent observer | Optional; monitors test conduct against the plan |

#### Required Documents

| Document | Purpose |
| --- | --- |
| Rules of Engagement (RoE) | Defines scope, authorized techniques, prohibited actions, timing, and communication |
| Test plan | Step-by-step procedure with expected effects |
| Risk assessment | Identifies hazards and controls for each test activity |
| Management of Change (MOC) record | Formal approval where the test alters or could alter the system |
| Stop-work criteria | Objective conditions requiring immediate halt |
| Communication plan | Contacts, channels, and escalation paths |
| Rollback and recovery plan | How to restore the state prior to testing |
| Permit to work / hot work style authorization | Where site procedures require it for activity near equipment |
| Legal authorization and data-handling terms | Written consent, liability terms, and confidentiality provisions |
| Post-test report | Findings, deviations, and lessons learned |

**Note:** Terminology and mandatory documents vary by organization, sector, and regulatory regime; consult site procedures and applicable law.

### Pre-Test Preparation

#### Scope and Asset Classification

Classify each asset by the consequence of disturbance and choose permissible techniques accordingly.

| Asset Class | Examples | Allowed Techniques (Typical) |
| --- | --- | --- |
| Class 0: Prohibited | Safety Instrumented Systems, safety controllers, emergency shutdown logic, critical protection relays | No active testing; passive observation and offline review only, unless specially authorized |
| Class 1: Highly sensitive | Legacy PLCs/RTUs on critical loops, unknown or unsupported devices, real-time controllers | Passive only; configuration review; vendor-assisted testing in a replica |
| Class 2: Sensitive | Modern controllers on non-critical loops, HMIs, engineering workstations | Carefully throttled, low-impact active checks with operator standby |
| Class 3: Robust | Windows servers, historians, jump hosts, DMZ systems, network infrastructure | Standard IT-style testing with coordination and safeguards |
| Class 4: Isolated / test | Lab replicas, FAT systems, staging environments | Full testing permitted |

#### Environment and Device Inventory

- Build an accurate asset inventory with make, model, firmware, protocols, and criticality.
- Identify **fragile or unsupported** devices and their known failure behaviors from vendor documentation and prior experience.
- Map network topology, zones, conduits, and dependencies, including hidden or undocumented links.
- Identify which processes are in **critical phases** (startup, shutdown, batch transitions, product changeover) when testing must be prohibited.

#### Baseline and Backup

| Item | Requirement |
| --- | --- |
| Controller programs and configurations | Verified backups of logic, parameters, and firmware images |
| Network device configurations | Saved configuration for switches, firewalls, routers |
| HMI / SCADA projects | Current backups, including alarm and tag databases |
| Historian and databases | Snapshot or replication status confirmed |
| Restore procedure | Documented and, where feasible, rehearsed on a non-production system |
| Known-good baselines | Traffic, process, and device state baselines for comparison during and after testing |

#### Test Timing

- Choose **stable process windows** and avoid startup, shutdown, batch transitions, turnaround preparation, adverse weather, or peak demand periods.
- Ensure **experienced operators and control engineers** are staffed and available.
- Avoid overlapping with maintenance activities that may already have safeguards bypassed.
- Consider scheduled planned outages as opportunities to test more invasively, provided the process is in a safe and controlled state and the SIS remains protected.

### Passive-First Methodology

The safest sources of assurance do not touch the control devices.

| Method | Description | Risk to Process |
| --- | --- | --- |
| Network traffic capture | Copy traffic through a TAP or a carefully configured SPAN port and analyze offline | Very low if the mirror does not overload switch or alter forwarding [verify on the specific switch] |
| Configuration review | Analyze firewall rules, switch configs, PLC/DCS configuration exports, user and role settings | None to process |
| Asset discovery from passive data | Derive inventory from observed protocol traffic | Very low |
| Log analysis | Review authentication, engineering, and system logs | None |
| Architecture review | Compare design to standards (for example, IEC 62443 zones and conduits) | None |
| Vulnerability correlation | Match discovered firmware and software versions to known vulnerability databases without probing | None |
| Interview and walkthrough | Discuss operations, remote access, and change practices with staff | None |
| Physical inspection | Verify cabinet locks, port protection, key-switch positions, and media controls | Low; follow site safety procedures |

**Key Points**

- Passive collection can reveal a large share of practical exposures (unsegmented paths, cleartext protocols, unexpected remote access) without a single active packet.
- Even passive collection must be planned: a misconfigured mirror port can degrade a switch, and physical access to cabinets carries personnel risk.

### Active Testing Under Controls

If active testing is justified, apply the principle of **minimum necessary impact**.

#### Technique Risk Ranking (Generalized)

| Technique | Relative Risk to Live OT | Notes |
| --- | --- | --- |
| Passive capture and analysis | Very low | Preferred |
| Read-only protocol queries to a single known device | Low to moderate | Depends on device and rate; use vendor-supported read operations |
| Host-based checks on Windows systems in supervised mode | Low to moderate | Standard for Class 3 assets |
| Authenticated configuration audit (with vendor tools) | Low to moderate | Preferable to unauthenticated probing |
| Broad network scanning | High | Can crash fragile devices; avoid on control networks |
| Aggressive port scanning or fuzzing | Very high | Should be restricted to lab replicas |
| Exploitation of vulnerabilities | Very high | Lab or replica only, except in tightly controlled cases |
| Write operations to controllers (setpoints, logic, mode) | Very high | Only in approved, rehearsed procedures; never on safety systems |
| Denial-of-service style tests | Unacceptable on live | Lab only |
| Man-in-the-middle on control traffic | High | May disrupt timing and integrity; lab preferred |
| Password guessing / brute force | High | Account lockouts can disable operator access; avoid on control devices |

#### Controlled Active Testing Practices

| Practice | Rationale |
| --- | --- |
| Rate limiting and throttling | Prevent overloading constrained device stacks |
| Single-target, incremental approach | Test one asset at a time and observe before proceeding |
| Use vendor-supported tools and functions | Reduces unexpected behavior compared to generic scanners |
| Read-only by default | Avoid writes unless explicitly approved and rehearsed |
| Avoid broad ranges and default scan profiles | Standard IT profiles can be destructive to OT devices |
| Exclude safety network ranges | Enforce by ACL, tool configuration, and procedure |
| Start with least invasive test, escalate only with approval | Maintains control over impact |
| Real-time operator liaison | Operators watch process and alarms during testing |
| Maintain a live test log | Time-stamped record of every action for correlation with any process event |

### Excluding Safety Systems

Safety Instrumented Systems warrant special handling because their purpose is protecting life, and because their behavior under abnormal traffic may not be well characterized.

| Consideration | Guidance |
| --- | --- |
| Default posture | Treat SIS controllers, logic solvers, and their programming paths as **out of scope for active testing** |
| Rationale | Unexpected traffic can cause spurious trips, degrade response time, or corrupt state; safety functions may be unavailable during test |
| Permitted activities | Passive monitoring, offline review of configuration and architecture, verification of key-switch position and physical protections, interview-based assessment |
| If active testing is unavoidable | Require explicit authorization from process safety and operations, vendor involvement, a bounded procedure, compensating measures (for example, additional protection layers or manual readiness), and rehearsal on a replica |
| Bypass management | Any bypass required for testing follows the site's bypass authorization, time limits, and compensating measures |
| Independence | Verify that testing on the BPCS side cannot propagate traffic into the SIS zone |
| Post-test verification | Confirm SIS logic integrity against baseline, verify no residual bypass or forced I/O, and check controller mode and diagnostics |

[Inference: the appropriate level of SIS engagement depends on the facility risk assessment and vendor guidance; there is no universal rule that fits all installations.]

### Stop Conditions and Kill Switches

Define **objective, pre-agreed triggers** for immediate cessation of testing.

| Trigger | Example |
| --- | --- |
| Process deviation | Any unexplained change in process variable, alarm, or equipment state |
| Device anomaly | A controller fault light, communication loss, unexpected mode change, or watchdog event |
| Loss of view | HMI or SCADA freezes, delayed updates, or missing alarms |
| Operator request | Any operator or supervisor calls a stop, no justification required |
| Safety system event | Any SIS alarm, diagnostic fault, or spurious trip |
| Network degradation | Latency, packet loss, or switch anomalies beyond thresholds |
| Personnel concern | Any person in the field reports unexpected equipment behavior |
| Environmental condition | Weather, power event, or emergency situation |
| Communication failure | Loss of contact with the control room |
| Scope creep | Test reaches assets outside authorization |

**Engineered stop mechanisms**

- A designated **stop word or signal** that any participant can issue.
- Ability to **immediately disconnect** the test system from the network (physical unplug or port disable) by a person who is standing by.
- Tool configuration that supports **instant abort** and does not continue queued actions.
- Pre-defined **hold points** at which the team pauses for confirmation before proceeding.

```mermaid
flowchart TD
    A[Begin test step] --> B[Announce to control room]
    B --> C[Execute minimal action]
    C --> D{Process, device,<br/>and network normal?}
    D -- Yes --> E[Record observation]
    E --> F{More steps approved?}
    F -- Yes --> A
    F -- No --> G[End test and confirm restoration]
    D -- No --> H[STOP immediately]
    H --> I[Disconnect test system if needed]
    I --> J[Notify operations and process safety]
    J --> K[Stabilize process using site procedures]
    K --> L[Investigate before any resumption]
```

### Real-Time Monitoring During the Test

| Monitored Element | What to Watch |
| --- | --- |
| Process variables | Flows, pressures, temperatures, levels, and setpoints against normal ranges |
| Alarm system | New or unusual alarms, alarm floods, suppressed alarms |
| Controller diagnostics | Fault indicators, mode status, scan time, watchdog counters |
| Network health | Latency, packet loss, switch CPU and buffer, port errors |
| SCADA/HMI responsiveness | Update rates, communication status |
| Safety system status | Diagnostic health, trip states, bypass indicators |
| Field observations | Personnel report unusual equipment behavior |
| Test tool behavior | Rate, targets, and errors to ensure adherence to plan |

Assign at least one person whose **only job** is to watch the process and communicate with the control room.

### Personnel and Physical Safety

Cyber testing in a plant can involve physical presence near hazardous equipment.

| Hazard | Control |
| --- | --- |
| Moving equipment | Coordinate with operations, apply lockout/tagout where physical interaction is needed, verify that no motion can occur unexpectedly |
| Hazardous atmospheres | Follow site gas-testing, hot-work, and confined-space procedures; use area-classified (Ex/ATEX) equipment where required, and do not bring unapproved electronics into hazardous zones |
| Electrical hazards | Follow electrical safety practices; limit work inside energized cabinets to qualified personnel |
| High-noise, heat, or chemical exposure | Use required PPE and site orientation |
| Working alone | Avoid; use a buddy system |
| Unexpected process change while people are near equipment | Notify field operators and clear the area when a test could cause actuation |
| Site induction | Complete safety induction and permit requirements before entry |

**Important:** Connecting a laptop or test device inside a hazardous (classified) area can create an ignition risk if the equipment is not certified for that area. Consult site safety authorities.

### Handling Fragile and Legacy Devices

| Concern | Practice |
| --- | --- |
| Unknown behavior | Consult vendor documentation, release notes, and known-issue lists; ask the vendor or integrator |
| Limited network stacks | Avoid scans and fuzzing; use only vendor-supported queries at low rates |
| Unsupported firmware | Treat as Class 1; passive assessment only |
| Weak session handling | Avoid opening many simultaneous connections; close sessions cleanly |
| Reset behavior | Understand whether a device reset causes a process trip or output freeze |
| Serial and fieldbus links | Do not inject traffic on serial or fieldbus segments without expert supervision |
| Legacy protocols | Assume no authentication and no input validation; any write can act directly on the process |
| Duplicate addressing | Do not add unmanaged devices that could create IP or address conflicts |

### Recovery and Rollback Planning

| Element | Requirement |
| --- | --- |
| Recovery objectives | Define how quickly each asset must be restored and by whom |
| Verified backups | Confirmed, current, stored offline or in a protected location |
| Spare hardware | Availability of spares for fragile or critical devices |
| Vendor support | Contact and response terms during the test window |
| Restoration procedures | Written, reviewed, and rehearsed when feasible |
| Post-restoration checks | Verify logic integrity, configuration state, and process behavior |
| Fallback to manual operation | Defined procedures for operating without automation or without a given system |
| Incident escalation | Clear path to invoke the site emergency response if the test triggers a real incident |

### Data Handling and Confidentiality

- Treat captured traffic, configurations, and process data as **sensitive**; they can reveal proprietary process details and security weaknesses.
- Define storage, encryption, retention, and destruction requirements.
- Restrict access to findings to authorized personnel; distribute vulnerability details on a need-to-know basis.
- Avoid removing safety- or process-critical data from the site unless explicitly authorized.

### Legal, Regulatory, and Contractual Considerations

| Consideration | Notes |
| --- | --- |
| Written authorization | Unauthorized testing may be illegal regardless of intent; obtain explicit consent from the asset owner |
| Third-party systems | Vendor-managed, cloud-hosted, or shared infrastructure may need separate permission |
| Insurance and liability | Confirm coverage for test activities and define responsibility for damage |
| Regulatory obligations | Some sectors require notification or approval for testing (for example, nuclear, chemical, and critical infrastructure regimes); requirements vary by jurisdiction |
| Vendor warranty and support | Unapproved testing can affect warranty or support agreements |
| Incident reporting | Determine whether a test-induced event triggers reporting duties |
| Contractual scope limits | Ensure the contract aligns with RoE and safety restrictions |

[Unverified: applicable laws and regulations differ by country and sector; consult legal counsel and regulators.]

### Test Environment Alternatives

| Alternative | Value | Limitations |
| --- | --- | --- |
| Vendor FAT/SAT systems | Real device firmware in isolated setting | May not reflect production configuration |
| Lab replica of the control system | Full technique freedom, safe failure | Cost, fidelity to production |
| Digital twin / simulation | Safe exploration of process consequences | Model fidelity; may not capture real device quirks |
| Hardware-in-the-loop (HIL) | Real controllers with simulated process | Setup effort |
| Emulated protocol servers | Rapid, low-cost protocol testing | Limited coverage of real device behavior |
| Staging or pre-production environment | Closer to real configuration | Availability and maintenance cost |
| Planned outage window | Real system in a controlled, safe state | Scheduling, and SIS must still be protected |

**Recommendation:** Use non-live environments for exploit development, fuzzing, and disruptive tests, and reserve live activities for configuration validation, passive analysis, and carefully bounded verification.

### Example: Rules of Engagement Snippet (Conceptual)

```markdown
#### Live Test Rules of Engagement (Excerpt)

- Authorized assets: Class 3 servers (historian, jump host, DMZ) and specified network devices
- Excluded: SIS controllers, safety networks, protection relays, all Class 0 and Class 1 assets
- Permitted techniques: passive capture, authenticated configuration audit, single-host checks at low rate
- Prohibited: broad scans, fuzzing, exploitation, brute force, denial-of-service, any write to controllers
- Time window: Tue 09:00-12:00 local, during stable steady-state operation only
- Stop authority: Control room supervisor may halt at any time without justification
- Stop triggers: any process deviation, alarm anomaly, device fault, or loss of view
- Communication: continuous voice channel with control room; test lead announces each step
- Recovery: verified backups confirmed; restore contacts and spare hardware on standby
- Post-test: verify logic integrity baselines, confirm no residual accounts or rules, submit test log
```

### Example: Safe-Scope Enforcement in a Tool Wrapper

The following Python sketch illustrates an **exclusion-list guard** that refuses to act on prohibited targets and enforces rate limiting and a global kill flag. It is a conceptual safeguard for a test harness, not a complete tool.

```python
import ipaddress
import time
import threading

# Assets that must never be touched (safety and highly sensitive ranges).
EXCLUDED_NETWORKS = [
    ipaddress.ip_network("10.20.5.0/24"),   # SIS zone
    ipaddress.ip_network("10.20.9.0/24"),   # Protection relays
]

# Explicitly authorized targets only (allow-list approach).
AUTHORIZED_HOSTS = {"10.30.1.10", "10.30.1.11"}  # e.g., historian, jump host

MAX_REQUESTS_PER_MINUTE = 6
kill_switch = threading.Event()   # set by an operator or watchdog to abort immediately

_last_calls = []

def is_permitted(target_ip: str) -> bool:
    ip = ipaddress.ip_address(target_ip)
    if any(ip in net for net in EXCLUDED_NETWORKS):
        return False
    return target_ip in AUTHORIZED_HOSTS

def rate_ok() -> bool:
    now = time.time()
    _last_calls[:] = [t for t in _last_calls if now - t < 60]
    if len(_last_calls) >= MAX_REQUESTS_PER_MINUTE:
        return False
    _last_calls.append(now)
    return True

def safe_action(target_ip: str, action_name: str) -> str:
    if kill_switch.is_set():
        return "ABORTED: kill switch active"
    if not is_permitted(target_ip):
        return f"REFUSED: {target_ip} is out of scope or excluded"
    if not rate_ok():
        return "THROTTLED: rate limit reached, waiting"
    # Placeholder for an approved, read-only, low-impact check.
    return f"EXECUTED: {action_name} on {target_ip} (read-only)"

if __name__ == "__main__":
    for tgt in ["10.30.1.10", "10.20.5.101", "10.30.1.99"]:
        print(f"{tgt:<12} -> {safe_action(tgt, 'service_version_check')}")
    kill_switch.set()
    print(f"{'10.30.1.10':<12} -> {safe_action('10.30.1.10', 'service_version_check')}")
```

**Output**



```
10.30.1.10   -> EXECUTED: service_version_check on 10.30.1.10 (read-only)
10.20.5.101  -> REFUSED: 10.20.5.101 is out of scope or excluded
10.30.1.99   -> REFUSED: 10.30.1.99 is out of scope or excluded
10.30.1.10   -> ABORTED: kill switch active
```

**Key Points**

- An **allow-list** of explicitly authorized targets is safer than only excluding known-bad ones, because forgotten assets default to protected.
- Exclusions are enforced in **software and network controls** (for example, firewall ACLs), not only by procedure, so human error does not silently expand scope.
- A **kill switch** must be reachable by a person other than the operator running the tool.

### Example: Pre-Test Go/No-Go Checklist

| # | Check | Status Required |
| --- | --- | --- |
| 1 | Written authorization from asset owner on file | Yes |
| 2 | RoE and test plan reviewed by operations and process safety | Yes |
| 3 | Non-live alternatives evaluated and documented | Yes |
| 4 | SIS and Class 0/1 assets excluded in tool config and network controls | Yes |
| 5 | Verified backups of controllers, HMI, and network devices | Yes |
| 6 | Recovery procedure and vendor contacts available | Yes |
| 7 | Process in stable state; no startup, shutdown, or critical phase | Yes |
| 8 | Experienced operators and control engineers on shift | Yes |
| 9 | Stop conditions and stop authority briefed to all participants | Yes |
| 10 | Continuous communication channel with control room established | Yes |
| 11 | Field personnel notified; physical safety measures in place | Yes |
| 12 | Monitoring assigned (process, network, safety system status) | Yes |
| 13 | Test tools reviewed, rate limits configured, kill switch tested | Yes |
| 14 | Bypass, MOC, and permit requirements satisfied where applicable | Yes |
| 15 | Final go/no-go decision recorded by control room supervisor | Yes |

### Post-Test Activities

| Activity | Purpose |
| --- | --- |
| Restoration verification | Confirm all systems return to the baseline state |
| Logic and configuration integrity check | Compare controller logic and parameters against approved baselines, especially for any asset touched |
| Safety system verification | Confirm SIS health, no residual bypass or forced I/O, and correct key-switch position |
| Removal of test artifacts | Delete temporary accounts, rules, files, and tools |
| Log review | Correlate test log with process and network events to identify subtle impacts |
| Debrief | Discuss deviations, near misses, and lessons learned |
| Reporting | Provide findings with severity, evidence, and remediation, distributed on a need-to-know basis |
| MOC closure | Close records and update documentation |
| Follow-up | Retest remediations in non-live environments where possible |

### Common Pitfalls

- Using standard IT scanning profiles against control networks
- Treating the SIS as just another network segment
- Testing during startup, shutdown, batch transitions, or other unstable process states
- Proceeding without verified, restorable backups
- Lacking a person dedicated to watching the process and holding stop authority
- Assuming a device will tolerate a test because a similar model did
- Failing to enforce exclusions technically, relying only on the test team's discipline
- Connecting uncertified equipment inside classified hazardous areas
- Leaving temporary accounts, rules, or bypasses after the test
- Skipping post-test integrity verification of touched controllers
- Underestimating the impact of account lockouts on operator access
- Overrunning the authorized time window or scope
- Treating operator stop requests as negotiable

### Conclusion

Testing a live industrial environment is a safety-critical activity in its own right. The governing approach is to avoid live testing where alternatives suffice, prioritize passive methods, exclude safety systems by default, and, when active testing is justified, apply minimal-impact techniques under formal authorization, engineered stop conditions, real-time monitoring by operations, and tested recovery plans. Process safety and operations hold decision authority, and the test team operates within technically enforced boundaries. Done well, live testing yields valuable assurance without becoming the source of the incident it seeks to prevent.

### Next Steps

- Build a lab replica or digital twin to shift disruptive techniques out of production
- Practice passive assessment workflows using captured traffic and offline analysis
- Develop RoE and test plan templates aligned with site MOC and permit procedures
- Study IEC 62443 guidance on testing and on zones and conduits for scope control
- Review NIST SP 800-82 sections on ICS security assessment considerations
- Learn vendor-specific device behavior and known fragility from advisories and manuals
- Rehearse stop-condition drills and recovery from a simulated test-induced device fault
- Design cyber-extended proof test and integrity verification procedures for controllers
- Explore tabletop exercises that combine security testing and process safety scenarios

**Related Topics**

- Passive network monitoring and asset discovery for OT
- Rules of Engagement and authorization for ICS assessments
- ICS lab and test bed design
- Management of Change with security impact analysis
- Safety controller hardening and key-switch management
- The Triton attack on safety controllers
- Cyber-physical consequence analysis
- Fragile device handling and protocol fuzzing in lab environments
- Incident response coordination between safety, operations, and security