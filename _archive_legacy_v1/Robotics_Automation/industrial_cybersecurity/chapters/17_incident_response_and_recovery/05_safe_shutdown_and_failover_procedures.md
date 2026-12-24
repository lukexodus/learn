## Safe Shutdown and Failover Procedures


### Overview

**Safe shutdown** is the controlled transition of an industrial process from normal operation to a condition in which people, equipment, and the environment are protected from harm. **Failover** is the transfer of a control, supervisory, or network function from a failed or compromised component to a redundant partner so that the process continues to operate. Together they form the last line of operational defense during a cybersecurity incident: when detection, containment, and eradication cannot keep pace with an adversary, the organization must be able to either **keep the process safely running on a trusted path** (failover, manual control, degraded mode) or **bring it to a known safe state** (shutdown).

These procedures are not new to industrial operations. Process safety engineering has long defined emergency shutdown (ESD) systems, safe states, fail-safe design, and redundant architectures for equipment faults and process upsets. What cybersecurity adds is a new initiating cause (a malicious or untrusted control system), a new failure mode (the redundant partner or backup may share the same compromise), and a new decision problem (whether the control system's own view of the process can be trusted).

| Dimension | Conventional Process Upset | Cyber-Induced Event |
| --- | --- | --- |
| Initiating cause | Equipment failure, operator error, utility loss | Adversary action, malware, unauthorized commands |
| Trust in control system | Generally trusted | May be untrusted or actively deceptive |
| Value of redundancy | Independent failure assumed | Redundant partner may share software, credentials, or network exposure |
| Trust in displayed values | High | May be manipulated; independent verification needed |
| Duration | Usually short, cause identified quickly | May be prolonged; cause unknown |
| Recovery basis | Repair and restart | Verified rebuild, integrity validation, then restart |
| Decision authority | Operations and process safety | Same, with security input |

**Key Points**

- The purpose of a safe shutdown or failover is **protection of people and the environment first, then equipment, then production**. Evidence and forensics are secondary and must never delay a safety action.
- Shutdown is not automatically the safe choice. Some processes are more hazardous to stop abruptly than to continue operating, so the decision must follow the site's process hazard analysis and documented procedures.
- Failover to a redundant partner is only a safe response if the partner is **trusted**. Automatic failover to a compromised standby can transfer control to the adversary.
- The safety instrumented system (SIS) is independent of the basic process control system (BPCS) by design. Cybersecurity procedures must preserve that independence and must never bypass, disable, or reconfigure safety functions to assist an investigation.

### Foundational Concepts

#### Safe state

A **safe state** is a condition of the process in which the risk of harm is acceptably low. It is defined per process unit during hazard analysis. A safe state may be:

- **De-energized and stopped** (for example, a machine with power isolated and motion halted).
- **Depressurized, drained, or vented** (for example, a vessel taken to atmospheric pressure).
- **Held in a stable operating condition** (for example, a reactor held at safe temperature with cooling maintained, because stopping would be more dangerous).
- **Transferred to manual or local control** (operators run the process from local instrumentation).

Because the correct safe state depends on the process, no universal procedure exists. Each unit must have documented safe-state definitions, typically in the cause-and-effect matrices, operating procedures, and emergency shutdown philosophy.

#### Fail-safe versus fail-operational design

| Design Approach | Behavior on Failure | Typical Use |
| --- | --- | --- |
| **Fail-safe** | Moves to a predefined safe state (for example, valves close, burners trip) | Safety functions, energy isolation |
| **Fail-operational** | Continues to perform its function after a failure, usually through redundancy | Continuous processes, power generation, critical utilities |
| **Fail-soft / graceful degradation** | Reduces capability but maintains essential functions | Multi-unit plants, distributed control |
| **Fail-last-state** | Holds the last commanded output | Some analog outputs; hazardous if the last command was malicious |

The cybersecurity relevance of each type differs. A fail-last-state output may freeze an attacker's malicious setpoint in place. A fail-safe output may cause an unnecessary trip if triggered by a false security action, so security tooling must not be able to trigger such outputs unintentionally.

#### Layers of protection

Process safety uses independent protection layers (IPLs). A typical arrangement, from inner to outer, is:

1. Process design (inherent safety).
2. Basic process control system (BPCS).
3. Critical alarms and operator intervention.
4. Safety instrumented functions (SIS).
5. Physical protection (relief valves, rupture disks).
6. Containment (dikes, bunds).
7. Plant emergency response.
8. Community emergency response.

```mermaid
flowchart TB
    L1["Process design<br/>(inherent safety)"] --> L2["BPCS<br/>(basic process control)"]
    L2 --> L3["Alarms and operator response"]
    L3 --> L4["Safety Instrumented System<br/>(independent trip / shutdown)"]
    L4 --> L5["Physical protection<br/>(relief valves, rupture disks)"]
    L5 --> L6["Containment<br/>(dikes, bunds)"]
    L6 --> L7["Plant emergency response"]
    L7 --> L8["Community emergency response"]
    CYB["Cyber incident"] -. "May degrade" .-> L2
    CYB -. "May degrade" .-> L3
    CYB -. "Must not be able to defeat" .-> L4
    L4 -. "Independent of" .-> L2
```

**Key Points**

- A cyber incident that compromises the BPCS and the alarm layer removes two protection layers at once. This is why the independence and integrity of the SIS and physical protection layers matter greatly to cyber resilience.
- The remaining layers define how much time and safety margin responders have. Responders should know, per unit, which layers depend on the potentially compromised systems.

### Types of Shutdown

| Shutdown Type | Description | Typical Trigger | Cyber Relevance |
| --- | --- | --- | --- |
| **Emergency shutdown (ESD)** | Rapid, automatic or manual stop of a unit or plant to prevent or mitigate a hazard | Hazardous condition, SIS trip, manual ESD pushbutton | Last resort when control cannot be trusted; must not be blockable by an attacker |
| **Safety instrumented system trip** | Automatic action of the SIS on detecting a dangerous condition | Process variable beyond safety limit | Independent layer; must remain uncompromised |
| **Controlled (normal) shutdown** | Planned, sequenced stop following standard operating procedure | Maintenance, production change, precaution | Preferred when time allows; reduces process and equipment stress |
| **Partial or unit-level shutdown** | Stopping affected units while others continue | Localized compromise or fault | Limits business impact; requires clear unit interdependency mapping |
| **Precautionary shutdown** | Voluntary stop because control system integrity or view cannot be assured | Suspected compromise, ransomware spreading, loss of visibility | The most common cyber-driven shutdown type; decision requires safety and business authority |
| **Hot standby / hold** | Process held in a stable, non-productive state without full shutdown | Uncertainty pending investigation | Buys time while retaining rapid restart ability |
| **Isolation to local/manual control** | Disconnecting supervisory layers while operating from local controls | Suspected network-borne compromise | Not a shutdown, but often the alternative to one |

#### Cascade and sequence considerations

Shutdown sequences are usually staged. Stopping upstream feeds before downstream equipment, unloading compressors before stopping them, or depressurizing in a defined order can prevent secondary hazards. A precautionary shutdown executed by cutting power or network links, rather than through the designed sequence, may cause damage or hazards that exceed those of the original threat.

### Types of Failover

| Failover Type | Description | Examples |
| --- | --- | --- |
| **Controller redundancy** | Standby controller assumes control when the primary fails | Redundant PLC/DCS controller pairs (hot standby) |
| **Server redundancy** | Standby SCADA, historian, or HMI server takes over | SCADA server pairs, clustered historians |
| **Network redundancy** | Alternate path takes over when a link or switch fails | Ring topologies (MRP, RSTP, PRP/HSR), redundant firewalls |
| **Power redundancy** | Backup power supplies take over | UPS, dual power feeds, generators |
| **Site-level failover** | Operations shift to a backup control center or site | Disaster recovery control room, alternate SCADA center |
| **Communication path failover** | Backup communication channel used | Primary fiber to cellular or radio backup |
| **Manual/local fallback** | Human operators assume control locally | Local panels, hand-wheel operation, field-based control |

#### Redundancy modes

| Mode | Behavior | Failover Speed | Cyber Consideration |
| --- | --- | --- | --- |
| **Cold standby** | Backup is powered off or idle; requires manual start | Slow | Backup may be isolated and therefore uncontaminated |
| **Warm standby** | Backup is powered and partially synchronized | Moderate | Some shared state and possible shared exposure |
| **Hot standby** | Backup is fully synchronized and takes over immediately | Fast (bumpless in many designs) | Synchronization can replicate malicious logic or configuration to the standby |
| **Active-active** | Both units process simultaneously | Very fast | Both nodes exposed to the same inputs; no isolation |
| **N+1 or N+M** | Spare capacity for multiple primaries | Varies | Spare units may be undertested and less closely monitored |

**Key Points**

- Hot standby and active-active redundancy protect against random hardware faults. They do **not** inherently protect against a compromise that arrives through shared software, credentials, network paths, or synchronized logic.
- Where the threat model includes cyber compromise, **diversity** (different vendors, firmware, or isolated cold spares) and **independent verification** provide additional assurance beyond identical redundancy.

### Decision Framework: Shutdown, Failover, or Continue

The central operational question during a suspected control-system compromise is whether to continue running, fail over, shift to manual control, or shut down. The answer depends on the state of trust in the control system and the hazard profile of the process.

```mermaid
flowchart TD
    A["Suspected cyber compromise<br/>affecting control or supervisory layer"] --> B{"Imminent hazard or<br/>SIS/protective function threatened?"}
    B -- "Yes" --> C["Execute emergency shutdown / safe-state<br/>per site procedures<br/>(Process Safety Authority)"]
    B -- "No" --> D{"Is operator view and<br/>control trustworthy?"}
    D -- "Yes, verified" --> E["Continue operation with heightened monitoring<br/>Prepare contingency; contain in parallel"]
    D -- "Uncertain" --> F{"Can process run safely<br/>on local / manual control?"}
    D -- "No, compromised or lost" --> F
    F -- "Yes" --> G["Isolate supervisory layer<br/>Transfer to local/manual operation<br/>Independent verification of values"]
    F -- "No" --> H{"Is a trusted, isolated<br/>redundant path available?"}
    H -- "Yes" --> I["Fail over to verified-clean standby<br/>(manual, controlled, verified)"]
    H -- "No" --> J["Controlled precautionary shutdown<br/>via designed sequence"]
    G --> K["Monitor, investigate, rebuild trust"]
    I --> K
    E --> K
    J --> L["Recovery under verified conditions"]
    C --> L
    K --> L
```

#### Decision factors

| Factor | Questions |
| --- | --- |
| **Safety consequence** | What is the worst credible outcome if the process continues under an untrusted control system? |
| **Time to hazard** | How quickly could an adversary cause a hazardous condition compared with how quickly responders can act? |
| **Protective layer integrity** | Are SIS and independent protection layers confirmed uncompromised? |
| **Trust in process data** | Can displayed values be cross-checked against independent instruments or local gauges? |
| **Manual operability** | Do operators have the training, procedures, and instrumentation to run locally? |
| **Redundancy trustworthiness** | Is the standby independent of the suspected compromise? |
| **Shutdown hazard** | Is shutting down itself hazardous (thermal stress, trapped inventory, runaway potential)? |
| **Restart complexity** | How long and how risky is a restart, and is it feasible without trusted control? |
| **Business and regulatory impact** | Supply obligations, environmental permits, contractual commitments, public-service impact |
| **Threat evidence** | How strong is the evidence of compromise, and how close is it to the control layer? |

Decision rights follow the organization's authority matrix. Typically, the **process safety authority** decides on safe-state and shutdown actions, the **operations lead** decides on transfer to manual or local control, and the **incident commander** coordinates the decision with security input.

### Preparation: Building Safe Shutdown and Failover Capability

The capability to shut down or fail over safely during an incident must be designed, documented, and rehearsed before the incident.

#### Documented safe states and procedures

For each process unit, maintain:

- A definition of the safe state(s) and the conditions under which each applies.
- **Emergency shutdown procedures** and **controlled shutdown procedures**, with step sequences, required manual actions, and timing.
- **Manual and local operation procedures** for running the process without supervisory control, including which local indicators, valves, and switches are used.
- **Restart procedures** for both post-shutdown and post-compromise conditions.
- **Interdependency maps** showing how shutting down one unit affects others (feed, steam, cooling water, power, compressed air, data).
- **Hazard information** covering what can go wrong during shutdown (trapped energy, thermal shock, runaway, environmental release).

#### Independent instrumentation and verification

Cyber-resilient operation depends on being able to check what the control system reports.

| Verification Method | Purpose |
| --- | --- |
| **Local gauges and indicators** | Independent visual confirmation of pressure, temperature, level, and flow |
| **Hardwired independent instruments** | Sensors not connected to the compromised network |
| **Portable or handheld instruments** | Spot checks by field operators |
| **Physical inspection** | Valve positions, motor status, equipment sounds and vibration |
| **Cross-correlation across measurements** | Mass and energy balance checks that expose inconsistent readings |
| **Independent SIS sensors** | Separate transmitters for safety functions, kept independent of the BPCS |

A simple consistency check across redundant or related measurements can flag suspicious data. For example, for three redundant transmitters reading the same variable, a median-based deviation test can be written as:

$$d_i = \left| x_i - \operatorname{median}(x_1, x_2, x_3) \right|$$

If any $d_i$ exceeds a defined tolerance $\varepsilon$, the deviating reading is flagged for verification against local instruments. The tolerance and voting logic should come from the process and safety design [Inference: the appropriate tolerance depends on instrument accuracy and process dynamics].

#### Manual and local control readiness

- Identify which units can be operated locally and at what performance.
- Ensure local control panels, hand-wheels, manual valves, and local start/stop stations are functional and accessible.
- Train operators periodically on manual operation, including for long durations.
- Stock printed procedures, logsheets, radios, and lighting in control rooms, since networked documentation and phones may be unavailable.
- Define staffing needs for manual operation (field operators are typically needed in greater numbers than during automatic control).

#### Redundancy validation

- Test failover regularly under controlled conditions and record switchover time, bumpless behavior, and any alarms.
- Verify that standby systems have **current, verified-good** logic and configuration, not merely replicated logic.
- Maintain **cold, isolated spares** (controllers, servers, network gear) that are pre-loaded with verified baselines and kept off the production network until needed.
- Document exactly which components share software, credentials, management networks, or synchronization links, so responders know where redundancy offers no protection against cyber compromise.

#### Physical shutdown mechanisms

- Confirm that hardwired emergency stop pushbuttons, manual isolation valves, breakers, and disconnects work independently of the network.
- Label and protect them, and ensure operators know where they are and when each may be used.
- Verify that these mechanisms are not routed through, or dependent on, the potentially compromised control layer.

#### Backup and known-good assets

- Keep offline, verified backups of controller logic, HMI/SCADA projects, configurations, and firmware, aligned with change records.
- Keep installation media, licenses, and engineering software versions required to restore them.
- Maintain golden images for servers and workstations.

### Safe Shutdown Procedures

#### General shutdown principles

1. **Follow the designed sequence** whenever time and safety allow. Use documented procedures rather than improvised network or power interruptions.
2. **Prefer process-side actions to network-side actions** where the process must be stopped. Stopping a unit through its own controls or hardwired ESD is more predictable than severing communications.
3. **Do not use the compromised system to shut down if its commands cannot be trusted.** Where possible, use hardwired or local means.
4. **Maintain essential support services** (cooling, ventilation, inert gas, power to safety systems) until the process is in a safe state.
5. **Do not bypass or disable safety functions** to make the shutdown easier or to prevent trips.
6. **Confirm the resulting state through independent indications**, not solely through the control system display.
7. **Communicate** the shutdown to all affected personnel, adjacent units, emergency response, and, where required, regulators and the public.
8. **Preserve evidence** to the extent feasible without affecting safety.

#### Sequenced shutdown outline

**Example**

A generic controlled precautionary shutdown outline (illustrative only; actual steps must come from the unit's approved procedures and hazard analysis):

```text
CONTROLLED PRECAUTIONARY SHUTDOWN - UNIT TEMPLATE
Authority: Process Safety Authority (decision), Operations Lead (execution)
Pre-conditions: Incident declared; safety and operations leads agree shutdown is warranted.

1. ANNOUNCE
   [ ] Notify control room, field operators, adjacent units, emergency coordinator
   [ ] Confirm out-of-band communication (radio/phone) is working

2. ESTABLISH INDEPENDENT VIEW
   [ ] Field operators station at local indicators for critical variables
   [ ] Record baseline readings from local gauges

3. REDUCE THROUGHPUT (if time allows and procedure specifies)
   [ ] Ramp rates per procedure SOP-<unit>-SD-01 (manual/local where control untrusted)
   [ ] Unload rotating equipment per procedure

4. STOP FEEDS AND ENERGY INPUTS (in the specified order)
   [ ] Close feed isolation valves (manual or local operation as needed)
   [ ] Shut off heat sources / reduce firing per procedure
   [ ] Maintain cooling and ventilation

5. STABILIZE
   [ ] Depressurize/vent/drain per procedure to designated safe state
   [ ] Verify with independent instruments: pressure, temperature, level

6. ISOLATE
   [ ] Apply energy isolation (lockout/tagout) where required for follow-on work
   [ ] Confirm safety systems remain in service and unbypassed

7. CONFIRM AND RECORD
   [ ] Process Safety Authority confirms safe state
   [ ] Scribe records times, actions, readings, deviations

8. HOLD
   [ ] Maintain monitoring; do NOT restart until recovery criteria met
```

#### Emergency shutdown considerations

- ESD is designed for hazardous conditions and typically causes rapid, sometimes stressful, plant states. It should not be used casually as a "cyber kill switch."
- Confirm whether ESD actuation is independent of the compromised network. If the ESD path depends on the SCADA network, its availability during an attack may be uncertain, so hardwired manual ESD stations remain essential.
- Ensure that security tooling (SOAR playbooks, network automation) **cannot** trigger ESD or SIS trips unintentionally. Such automation should be reviewed by the process safety team.
- After an ESD, follow the site's post-trip procedures, since restarting after an emergency trip usually requires investigation and approval.

#### Precautionary shutdowns due to IT compromise

A frequent scenario is that ransomware or another compromise affects the enterprise network, and the organization cannot immediately confirm that OT is unaffected. Options include:

| Option | Description | Considerations |
| --- | --- | --- |
| **Isolate OT from IT and continue** | Cut the IT/OT boundary and operate on OT alone | Depends on OT's ability to run without IT services (identity, time, data replication, MES); requires tested isolation procedure |
| **Reduce and monitor** | Reduce throughput and monitor closely while investigating | Buys time; appropriate when OT evidence is clean but uncertain |
| **Shut down affected units only** | Stop units whose control depends on impacted systems | Limits scope; requires accurate dependency mapping |
| **Full precautionary shutdown** | Stop the plant until integrity is confirmed | Highest business impact; sometimes chosen due to inability to verify OT status |

The decision should be based on verified evidence about OT status, not on fear of the unknown alone. An OT network monitoring capability that can quickly confirm whether the adversary has reached OT can prevent unnecessary shutdowns. Conversely, the absence of OT visibility often leads organizations to shut down because they cannot prove safety.

### Failover Procedures

#### Principles

1. **Verify the standby before trusting it.** Confirm that the standby's logic, configuration, firmware, and host integrity match verified baselines, and that it has not been exposed to the same compromise path.
2. **Prefer controlled, manual failover over automatic failover** during a suspected compromise, so that responders decide when control transfers.
3. **Understand synchronization behavior.** Many redundancy schemes replicate logic and data from primary to standby. If the primary has been altered maliciously, synchronization may propagate the change. Disable or break synchronization deliberately if compromise is suspected, and only after understanding the vendor's procedure.
4. **Ensure bumpless transfer or plan for the bump.** Some failovers cause output transients. Know which ones and prepare operators.
5. **Do not rebuild the primary and reconnect it as standby until verified.** A recovered node must be validated before rejoining redundancy.
6. **Record the failover** with times, conditions, and observed behavior.

#### Controlled controller failover outline

**Example**

An illustrative procedure for manually failing over a redundant controller pair when the primary is suspected of compromise. Details are vendor- and system-specific and must follow the vendor's documented procedures:

```text
CONTROLLED CONTROLLER FAILOVER - PRIMARY SUSPECTED COMPROMISED
Authority: Operations Lead + Controls Engineering Lead; Process Safety Authority informed.

PRE-CHECKS
[ ] Process stable; operator visibility confirmed
[ ] Standby health: no faults; redundancy link status recorded
[ ] Standby logic/firmware hash compared to verified baseline: MATCH / NO MATCH
[ ] Evidence captured from primary per approved plan (diagnostic buffer, network records)
[ ] Impact of failover reviewed (bumpless? expected transients?)
[ ] Independent field verification of critical variables in place

ACTIONS
1. Suspend automatic synchronization from primary to standby (per vendor procedure) to prevent propagation.
2. Record current I/O states and key outputs.
3. Initiate manual switchover to standby (vendor procedure / switchover command from a trusted forensic or engineering station).
4. Confirm standby is in control: status indicators, I/O responding, no unexpected alarms.
5. Isolate the former primary from the control network (network-level isolation, retain power to preserve state if evidence is needed).
6. Monitor process for stability for a defined period; compare with independent field readings.

POST-CHECKS
[ ] Operators confirm expected process behavior
[ ] Network monitoring shows no anomalous traffic to/from the new primary
[ ] Log the event: times, approvers, observations
[ ] Do not reconnect the former primary until integrity verified and rebuild completed
```

#### Network failover considerations

- Ring protocols (for example, MRP, RSTP, or parallel redundancy protocols such as PRP and HSR) reconverge automatically after a link failure. Reconvergence times vary by protocol and configuration, and process tolerance to loss of communication during reconvergence must be known.
- Firewall high-availability pairs synchronize state and configuration. A compromised management plane can alter both nodes.
- When network containment is performed during a cyber incident, the redundancy design can inadvertently counteract it (for example, a redundant path reconnecting a zone that was intentionally isolated). Confirm the effect of containment on redundant paths before acting.

#### Site-level failover

For organizations with a backup control center:

- Maintain the backup site's systems in a verified-good state, patched and configured under change control.
- Establish clear criteria for declaring failover, including cases where the primary control center is compromised (not merely unavailable).
- Ensure network paths, identity services, and remote access to the backup center do not depend on the compromised environment.
- Rehearse transfer of authority, including handover of operator roles and communications.
- Confirm that the backup center's connectivity to field devices does not create a new exposure to the same adversary.

#### Failback (return to primary)

Failback is often more hazardous than failover, because it involves moving control back to a system that has been repaired or rebuilt.

- Return only after the primary has been rebuilt from verified media and its integrity verified.
- Re-establish synchronization under controlled conditions and verify the data being synchronized.
- Schedule failback during stable operating conditions, with operators and engineers present.
- Keep the standby in a verified, ready state until the returned primary has operated stably for a defined period.

### Degraded and Manual Operation

Often the best cyber-resilient response is neither shutdown nor failover, but continued operation in a degraded mode that removes reliance on suspect systems.

| Degraded Mode | Description | Requirements |
| --- | --- | --- |
| **Supervisory isolation** | SCADA/HMI disconnected from controllers; controllers run autonomously | Controllers must be able to run their control loops without supervisory setpoints; operators need local displays |
| **Local control** | Operators control equipment from local panels or field devices | Local controls exist and are trained; staffing available |
| **Manual mode on control loops** | Loops set to manual with operators adjusting outputs | Operators skilled in manual operation; independent measurements |
| **Reduced-capacity operation** | Running at lower throughput with wider safety margins | Predefined operating envelope |
| **Island operation** | A subsystem is isolated and run independently | Independent utilities and controls |
| **Read-only supervisory** | Operators can see but not command from the supervisory layer | Prevents remote command injection; local action required |

**Key Points**

- Degraded modes reduce the adversary's ability to influence the process, at the cost of operator workload and possibly production.
- The transition to and from each mode should be documented and practiced.
- Operators need clear guidance on limits: for example, which setpoints and rates are permitted during manual operation.

### Coordination With Cybersecurity Response

Safe shutdown and failover must be integrated with the incident response process.

#### Roles and authority

| Decision | Decision Authority | Cybersecurity Input |
| --- | --- | --- |
| Emergency shutdown / safe-state entry | Process Safety Authority (with operations) | Assessment of compromise scope and likelihood of hazardous manipulation |
| Precautionary controlled shutdown | Process Safety Authority and Plant/Operations Management, with Incident Commander | Evidence about control-layer integrity and adversary capability |
| Transfer to manual/local control | Operations Lead | Recommendation to isolate supervisory layer |
| Manual failover to standby | Operations Lead + Controls Engineering Lead | Verification that the standby is uncompromised |
| Isolation of IT/OT boundary | Incident Commander with Operations Lead | Recommendation and technical execution |
| Restart authorization | Process Safety Authority and Operations | Confirmation of eradication and integrity verification |

#### Interaction with evidence preservation

Where safety allows, preserve perishable evidence before shutdown or failover: network captures, log exports, diagnostic buffers, and snapshots of support servers. Where safety does not allow, prioritize safety and document what was lost. Note that a shutdown that includes power cycling can erase volatile controller state, so if the controller state is forensically important and the situation permits, collect it first (with approval).

#### Interaction with detection and monitoring

- Keep passive network monitoring active through and after a shutdown or failover, since adversary behavior during transitions (for example, attempted commands to devices in unusual states) can be informative.
- Watch for adversary reactions to the response, such as attempts to trigger destructive behavior when a shutdown begins.
- Ensure monitoring covers the standby and backup systems before they take control.

#### Communication

- Use out-of-band channels (radios, dedicated phones) for coordination between control room and field.
- Issue SITREPs at defined intervals covering process state, actions taken, and pending decisions.
- Inform emergency response, regulators, neighbors, and the public where required. Consistency across communications prevents confusion.

### Testing and Validation

Procedures that have never been exercised are unreliable. Testing should include process, people, and technical mechanisms.

| Test Type | Description | Frequency (typical) |
| --- | --- | --- |
| **Procedure walkthrough** | Read through shutdown/failover steps with operators and engineers | Semiannual or on change |
| **Tabletop exercise** | Scenario discussion with decision-makers (for example, ransomware with loss of view) | At least annual |
| **Manual operation drill** | Operators run a unit on local/manual control for a defined period | Annual or per unit schedule |
| **Failover test** | Controlled switchover of redundant controllers, servers, or networks | Per vendor and site policy; often during maintenance windows |
| **Communication failure drill** | Simulated loss of network or phones | Annual |
| **Backup restoration test** | Restore controller logic and server images in a staging environment | At least annual |
| **Site-level failover exercise** | Transfer operations to the backup control center | Annual or as feasible |
| **Simulator-based exercise** | Use a process simulator or digital twin to practice cyber-driven scenarios | As available |
| **Purple-team exercise** | Combined attack simulation and response, in a lab or safe scope | Annual |

**Warning**

Do not test cyber-driven shutdown or failover scenarios by attacking production systems. Use simulators, isolated test beds, or tabletop injections, and obtain full operations and safety approval for any live test such as a failover on redundant hardware.

#### Metrics

| Metric | Purpose |
| --- | --- |
| **Time to decision** (declaration to shutdown/failover/manual decision) | Measures authority clarity and preparedness |
| **Time to safe state** (decision to confirmed safe state) | Measures procedural effectiveness |
| **Failover time and bump magnitude** | Confirms redundancy performance |
| **Percentage of units with tested manual-operation procedures** | Coverage of degraded-mode capability |
| **Percentage of critical controllers with verified standby baselines** | Trustworthiness of redundancy |
| **Operator proficiency in manual operation** (drill outcomes) | Human readiness |
| **Backup restoration success rate** | Recovery reliability |
| **Number of unplanned trips caused by response actions** | Should be zero |

The time to reach a safe state can be tracked as:

$$T_{safe} = t_{safe\_confirmed} - t_{decision}$$

and the total response latency, including detection and escalation, as:

$$T_{response} = T_{detect \to declare} + T_{declare \to decision} + T_{safe}$$

Comparing these values across exercises and real events shows whether preparedness is improving. Targets should be set relative to the **process safety time** (the time available before a hazardous condition develops), so that

$$T_{response} < T_{process\ safety\ time}$$

with margin. The process safety time is unit-specific and comes from hazard analysis.

### Recovery and Restart

After a shutdown or failover, returning to normal operation must be deliberate.

#### Preconditions for restart

- **Threat eliminated or contained**: The adversary's access has been removed or reliably blocked and monitored.
- **Integrity verified**: Controller logic, configuration, firmware, HMI/SCADA projects, and servers have been verified or restored from known-good sources.
- **Safety systems confirmed**: SIS and protective functions are functional, tested, and not bypassed; proof tests completed where required.
- **Instrumentation verified**: Sensors, transmitters, and final elements are checked against independent references and calibrated as needed.
- **Networks verified**: Segmentation and firewall rules restored and validated; remote access controls reviewed.
- **Credentials rotated**: Accounts, keys, and certificates that may have been exposed are replaced.
- **Monitoring enhanced**: Detection and logging active with tuned sensitivity for re-entry.
- **Personnel ready**: Operators, engineers, and support staff available, briefed, and aware of abort criteria.
- **Approvals obtained**: Process safety authority and operations management authorize the restart.

#### Restart sequence

```mermaid
flowchart LR
    R1["Confirm eradication<br/>and integrity"] --> R2["Restore infrastructure<br/>Network, time, identity"]
    R2 --> R3["Restore servers and HMIs<br/>from verified images"]
    R3 --> R4["Validate controller logic<br/>and configuration vs baselines"]
    R4 --> R5["Test safety systems<br/>and instrumentation"]
    R5 --> R6["Pre-startup safety review<br/>Process Safety Authority approval"]
    R6 --> R7["Staged restart<br/>Standard safe startup procedure"]
    R7 --> R8["Heightened monitoring<br/>Defined stabilization period"]
    R8 --> R9["Return to normal operation<br/>Update procedures and lessons learned"]
```

**Key Points**

- Follow the site's standard **pre-startup safety review** (PSSR) and safe startup procedures. A cyber incident does not remove the need for the usual restart safeguards, and typically adds requirements.
- Restore trust in layers, starting from infrastructure and moving toward the process, and verify each layer before relying on it.
- Use staged restart with defined hold points, where operators and engineers confirm that behavior matches expectations before proceeding.
- Keep the option of returning to the safe state at every stage, with abort criteria defined in advance.
- Retain enhanced monitoring for an extended period after restart, since adversaries sometimes return.

### Special Considerations by Sector and System Type

| Context | Considerations |
| --- | --- |
| **Continuous chemical and refining** | Abrupt shutdown can be hazardous; sequence and depressurization matter; long restart; strong reliance on SIS independence |
| **Power generation and grid** | Coordination with grid operators; black-start capability; protection relay independence; islanding and load shedding decisions |
| **Water and wastewater** | Public health impact; chemical dosing safety; storage and gravity provide time buffers in some cases; manual operation of pumps and valves often feasible |
| **Oil and gas pipelines** | Remote sites; leak detection dependency; block valve closure logic; pressure transients and surge on abrupt shutdown |
| **Discrete manufacturing** | Generally safer to stop; hazards from stored energy and robotics; recovery emphasizes logic verification and product quality |
| **Building automation and healthcare** | Life-safety systems (fire, HVAC in critical areas) must be preserved; manual override readiness |
| **Transportation and rail** | Signaling safety logic; fail-safe defaults; coordination with operations centers |
| **Mining and heavy industry** | Ventilation, gas monitoring, and hoisting safety; local control readiness |
| **Batch processes** | Product in progress may be lost or hazardous; hold-state strategies |
| **Remote unmanned sites** | Limited ability to perform manual actions; pre-arranged local fallback and dispatch procedures |

These are general characteristics, and site-specific hazard analyses govern the actual procedures [Inference: sector generalizations do not replace process-specific assessment].

### Common Pitfalls

- **Treating shutdown as universally safe**: Some processes are more hazardous to stop abruptly than to continue, and improvised shutdown can worsen conditions.
- **Assuming redundancy equals resilience against cyber attack**: Identical hot standby may replicate the compromise or share the same exposure.
- **Failing over automatically to an unverified standby**, transferring control to a compromised or unpatched node.
- **Using the compromised system to execute the shutdown**, when its commands may be unreliable or the adversary may respond.
- **Severing networks as a shutdown proxy**, causing uncontrolled process behavior instead of a designed sequence.
- **Allowing security automation to act on safety-critical outputs** without safety approval.
- **Bypassing or disabling safety functions** to prevent nuisance trips during response.
- **Lack of independent instrumentation**, leaving operators unable to trust or check displayed values.
- **No practiced manual operation**, so operators cannot run the process without supervisory control.
- **Undocumented interdependencies**, causing unintended shutdown of adjacent units or utilities.
- **Untested backups and standby systems** that fail when needed.
- **Reconnecting the repaired primary too early** without integrity verification.
- **Skipping restart safeguards** under production pressure.
- **Dependence on networked documentation and IP phones** that fail with the network; no printed procedures or radios.
- **Unclear decision authority**, causing delay while security, operations, and management debate.
- **Ignoring adversary reaction**, such as destructive actions triggered when the response begins.
- **No plan for prolonged degraded operation**, including staffing, fatigue, and supply of consumables.

### Implementation Roadmap

```mermaid
flowchart LR
    I1["Phase 1<br/>Analyze<br/>Hazards, safe states,<br/>dependencies, protection layers"] --> I2["Phase 2<br/>Design<br/>Shutdown, failover, degraded-mode<br/>procedures and decision criteria"]
    I2 --> I3["Phase 3<br/>Build<br/>Independent instrumentation,<br/>isolated spares, verified baselines"]
    I3 --> I4["Phase 4<br/>Integrate<br/>Authority matrix, IR playbooks,<br/>monitoring and communications"]
    I4 --> I5["Phase 5<br/>Train and test<br/>Drills, failover tests,<br/>tabletop and simulator exercises"]
    I5 --> I6["Phase 6<br/>Maintain<br/>Metrics, updates after changes,<br/>lessons learned"]
    I6 -. "Continuous" .-> I1
```

**Phase 1: Analyze.** Use existing process hazard analyses, layer-of-protection analyses, and cause-and-effect documentation to define safe states, time to hazard, and cyber-relevant failure scenarios. Map control-system and utility dependencies across units.

**Phase 2: Design.** Write procedures for controlled and emergency shutdown, manual/local operation, failover, and failback. Define decision criteria (see the decision framework) and abort conditions. Involve operations, process safety, control engineering, and security.

**Phase 3: Build.** Ensure independent instrumentation, hardwired emergency mechanisms, isolated cold spares, verified offline baselines, and local operating capability. Address gaps where safety functions or emergency shutdown depend on the same network as the BPCS.

**Phase 4: Integrate.** Align procedures with the incident response plan, decision authority matrix, and communication plan. Configure monitoring to cover standby and degraded-mode conditions, and block security automation from touching safety-critical actions.

**Phase 5: Train and test.** Conduct manual operation drills, controlled failover tests, tabletop exercises, and simulator or purple-team exercises. Record timings and issues, and correct them.

**Phase 6: Maintain.** Review procedures after process changes, control system upgrades, organizational changes, exercises, and incidents. Track metrics and report to leadership.

### Conclusion

Safe shutdown and failover procedures give an industrial organization a controlled way to protect people, the environment, and equipment when its control systems cannot be trusted. They depend on process safety knowledge (defined safe states, protection layers, and hazard timelines), on architectural preparation (independent instrumentation, hardwired emergency mechanisms, verified isolated spares, and local operation capability), and on clear decision authority integrated with the cyber incident response process. Because a compromise can defeat identical redundancy and manipulate what operators see, failover must be controlled and verified rather than automatic and assumed, and shutdown must follow designed sequences rather than improvised network or power interruptions. Degraded and manual operation frequently provide a safer middle path between continuing under an untrusted system and stopping the process. Regular drills, tested backups, and disciplined restart practices turn these procedures from documents into capabilities, so that the response to a cyber event reinforces, rather than undermines, the safety of the process.

**Related Topics**

- ICS incident response planning and playbooks
- Defining roles and authority across OT, IT, and engineering
- Evidence preservation without disrupting operations
- Process hazard analysis and layers of protection analysis
- Safety instrumented system security and independence
- Manual and local operation readiness for industrial processes
- Redundancy architectures and their cyber limitations
- Backup, golden image, and disaster recovery for ICS
- Pre-startup safety review and post-incident restart
- Tabletop and simulator-based exercises for cyber-physical scenarios