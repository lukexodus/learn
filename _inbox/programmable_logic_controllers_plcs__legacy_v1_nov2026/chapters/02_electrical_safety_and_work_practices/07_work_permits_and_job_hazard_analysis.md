## Work Permits and Job Hazard Analysis


### Overview

A **work permit** (also called a permit-to-work, PTW) is a formal, written authorization that allows a specific task to be performed at a specific location, during a defined time window, under defined controls. A **Job Hazard Analysis (JHA)**, also called a Job Safety Analysis (JSA) or Task Risk Assessment, is a structured method that breaks a job into steps, identifies the hazards at each step, and assigns controls to reduce risk.

In PLC and industrial control work, the two tools are complementary:

- The **JHA** answers *"What can go wrong, how bad is it, and how do we control it?"*
- The **work permit** answers *"Who is authorized to do this, under what conditions, and who has verified those conditions are in place?"*

Typical PLC-related activities that call for a JHA and often a permit include:

- Replacing I/O modules, power supplies, or communication cards in an energized control panel.
- Troubleshooting with voltage measurement inside panels containing line voltage (for example, 480 VAC power distribution next to 24 VDC control circuits).
- Forcing I/O, bypassing interlocks, or editing logic online on a running machine.
- Working on drives, motor starters, and field devices that are electrically connected to the PLC.
- Entering machine guarding zones for commissioning or fault-finding.
- Remote access or firmware updates on safety-relevant controllers.

**Disclaimer:** Regulatory requirements, standard edition numbers, clause numbers, and permit forms vary by jurisdiction, industry, and employer. The material below describes widely used practice. Always verify against the edition of the standards adopted by your authority having jurisdiction (AHJ) and your site's written safety program.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Hazard** | A source of potential harm (for example, 480 VAC bus bars, stored energy in a DC bus capacitor). |
| **Risk** | The combination of the likelihood of harm and the severity of that harm. |
| **Qualified person** | A person trained and demonstrably competent in the construction and operation of the equipment and the associated hazards (the NFPA 70E definition). |
| **Electrically safe work condition** | A state in which equipment has been disconnected, locked/tagged out, tested to verify absence of voltage, and grounded where necessary. |
| **Energized electrical work permit (EEWP)** | A permit required by NFPA 70E-style programs when work is performed within the limited approach boundary on exposed energized parts above 50 V, unless an exemption applies. |
| **LOTO (lockout/tagout)** | Procedure to isolate and lock energy sources so equipment cannot be energized or move unexpectedly. |
| **Permit issuer / authorizer** | The person with authority to grant the permit after verifying conditions. |
| **Performing authority** | The person or crew leader who accepts the permit and is responsible for work according to its conditions. |
| **Job briefing** | A pre-task discussion of the hazards, procedures, controls, energy sources, and emergency actions. |
| **MOC (Management of Change)** | A formal process for reviewing and approving changes to equipment, procedures, or control software. |
| **Foreign voltage / backfeed** | Voltage present in a panel from an external source (another panel, a UPS, or a field device) even when the main disconnect is open. |

### Regulatory and Standards Landscape

The list below is representative. Applicability depends on country and industry.

- **OSHA 29 CFR 1910.147**: Control of Hazardous Energy (LOTO) for servicing and maintenance of machines.
- **OSHA 29 CFR 1910.333**: Selection and use of work practices for electrical work. Live parts must be de-energized before work unless de-energizing introduces additional or increased hazards or is infeasible.
- **OSHA 29 CFR 1910.332 / 1910.335**: Training and safeguards for personnel protection.
- **OSHA 29 CFR 1910.146**: Permit-required confined spaces (relevant when control equipment is in vaults, tanks, or pits).
- **OSHA 29 CFR 1910.119**: Process Safety Management (includes hot work permits, MOC, and safety system integrity).
- **OSHA 3071**: Job Hazard Analysis guidance publication.
- **NFPA 70E**: Standard for Electrical Safety in the Workplace, a consensus standard that defines risk assessment, the EEWP, approach boundaries, PPE selection, and the hierarchy of risk controls.
- **CSA Z462** (Canada): Workplace electrical safety, closely aligned with NFPA 70E.
- **NFPA 79**: Electrical Standard for Industrial Machinery, which covers design requirements such as disconnecting means and stored energy marking.
- **ISO 45001 / ANSI/ASSP Z10**: Occupational health and safety management systems.
- **IEC 61508 / IEC 62061 / ISO 13849-1**: Functional safety standards that govern safety-related control systems, relevant when maintenance affects safety functions.
- **IEC 61511 / ISA-84**: Safety instrumented systems in the process industries, including bypass management.

**Note:** NFPA 70E is a consensus standard, not law. OSHA may reference it as evidence of recognized hazards and industry practice. Individual employers often make it mandatory through their own safety programs.

### Work Permit Systems

#### Permit Types Relevant to PLC and Control Work

| Permit type | Typical trigger | PLC/control example |
| --- | --- | --- |
| **Energized Electrical Work Permit (EEWP)** | Work on exposed energized parts within the limited approach boundary where de-energizing is infeasible or creates greater hazard | Troubleshooting a motor control center (MCC) bucket where the process cannot be shut down |
| **LOTO / Isolation permit** | Servicing where unexpected energization or release of stored energy could injure | Replacing a PLC output module that drives a hydraulic valve |
| **Hot work permit** | Welding, cutting, grinding, or other ignition sources | Cutting conduit near a flammable area |
| **Confined space entry permit** | Entering permit-required confined spaces | Instrument installation inside a tank |
| **Work-at-height permit** | Falls exposure | Replacing field instruments on an elevated platform |
| **Safety system bypass / override permit** | Temporarily disabling a safety function (interlock, light curtain, emergency stop circuit, SIS trip) | Bypassing a gate interlock for commissioning with compensating measures |
| **Control system change / MOC permit** | Program modification, parameter change, or hardware change | Downloading a revised PLC program to a running line |
| **Remote access permit** | Vendor or engineer connecting to a controller remotely | Vendor firmware diagnostics via VPN |

#### Permit Lifecycle

```mermaid
flowchart TD
    A[Work request identified] --> B[Complete JHA / risk assessment]
    B --> C{Can the equipment be de-energized and isolated?}
    C -- Yes --> D[Prepare LOTO plan and isolation permit]
    C -- No --> E[Justify energized work in writing]
    E --> F[Complete EEWP with boundaries and PPE]
    D --> G[Job briefing with all workers]
    F --> G
    G --> H[Permit issuer verifies conditions on site]
    H --> I{Conditions satisfied?}
    I -- No --> J[Correct deficiencies and re-verify]
    J --> H
    I -- Yes --> K[Permit signed and issued]
    K --> L[Work performed within permit scope and time]
    L --> M{Scope or conditions changed?}
    M -- Yes --> N[Stop work, suspend permit, revise JHA]
    N --> B
    M -- No --> O[Work complete, area and equipment restored]
    O --> P[Permit closed and signed off]
    P --> Q[Records retained and lessons captured]
```

#### Roles and Responsibilities

- **Requester / work owner**: Defines the scope and justification.
- **Performing authority (crew lead)**: Accepts the permit, runs the job briefing, keeps work within scope, and stops work if conditions change.
- **Permit issuer / authorizer**: Verifies isolation, test results, boundaries, and PPE, and signs the permit.
- **Qualified electrical worker**: Performs the work. Must be trained for the equipment and tasks.
- **Safety observer / standby person**: Watches for hazards, can call for emergency response, and is trained in rescue and CPR/AED where required by the program.
- **Operations representative**: Confirms process state and agrees to the machine state (stopped, in maintenance mode, and so on).
- **Safety department / EHS**: Audits permit quality and compliance.

**Principle:** The permit issuer and the performing authority should be different people wherever practical, so that a second set of eyes verifies conditions.

#### Typical Energized Electrical Work Permit Contents

NFPA 70E-aligned permits generally record the following items (verify the exact list against the edition you use):

1. Description of the circuit and equipment to be worked on.
2. Justification for why the work must be performed energized.
3. Description of the safe work practices to be employed.
4. Results of the shock risk assessment (including approach boundaries).
5. Results of the arc flash risk assessment (incident energy or PPE category, arc flash boundary).
6. PPE necessary for the shock and arc flash hazards.
7. Means to restrict access of unqualified persons from the work area.
8. Evidence of a completed job briefing, including a discussion of job-specific hazards.
9. Energized work approval signatures (typically the responsible management).

**Justification rules:** Economic inconvenience or production loss alone is generally not accepted as justification. Acceptable reasons typically include increased or additional hazards from de-energizing (for example, shutting down life-support or hazardous-location ventilation) or infeasibility due to equipment design or operational limitations (for example, diagnostics that can only be done with the circuit live).

#### Common Exemptions

Many programs, following NFPA 70E, do **not** require an EEWP for qualified persons performing the following, provided the risk assessment shows the task is safe with the prescribed controls and PPE:

- Testing, troubleshooting, and voltage measuring.
- Thermography, ultrasound, visual inspection (where the equipment enclosure stays closed or approach boundaries are respected).
- Access to and egress from an area with energized electrical equipment (if no electrical hazard exists).
- General housekeeping and miscellaneous non-electrical tasks outside the limited approach boundary.

**Caution:** Even where the permit is exempt, a risk assessment, a job briefing, and appropriate PPE are still needed. Troubleshooting is the activity associated with a large share of electrical injuries in control panels, so many sites require a documented JHA regardless of permit exemption.

#### Permit Validity, Handover, and Closeout

- **Validity**: Limit permits to a defined time window, commonly a single shift or day.
- **Shift handover**: A permit should not silently pass between crews. The incoming performing authority must re-verify conditions and re-sign.
- **Suspension**: If any condition changes (a new hazard, an alarm, an emergency, a change in scope, or a new crew member), stop work and suspend the permit.
- **Cancellation and closeout**: At the end of the work, all personnel are accounted for, tools are removed, guards and covers are replaced, LOTO is released in the correct order, and the operations representative confirms equipment can be returned to service.
- **Record retention**: Retain permits and JHAs per company policy and regulation, commonly for at least the audit cycle, and longer for incidents.

### Job Hazard Analysis (JHA)

#### Purpose

A JHA focuses on the relationship between the worker, the task, the tools, and the work environment. The goal is to identify hazards before they cause injury or equipment damage and to define controls that reduce risk to an acceptable level.

#### When a JHA Is Needed

- Any new, non-routine, or infrequent task.
- Tasks with a history of injuries or near misses.
- Tasks involving energized equipment, stored energy, or machine safeguarding.
- When equipment, procedures, or personnel change.
- Before issuing any high-hazard work permit.

#### Step-by-Step Method

1. **Select the job.** Prioritize by injury history, severity potential, and novelty.
2. **Break the job into sequential steps.** Use verbs and keep steps small enough to expose distinct hazards (for example, "open panel door," "measure voltage at terminal block," "remove module").
3. **Identify hazards at each step.** Consider electrical, mechanical, stored energy, chemical, thermal, ergonomic, environmental, and human-factor hazards.
4. **Assess risk.** Estimate severity and likelihood before and after controls.
5. **Determine controls.** Apply the hierarchy of controls.
6. **Assign responsibility and verification.** Who implements each control, and how is it verified?
7. **Communicate and review.** Discuss in the job briefing, update after changes, and review after job completion.

```mermaid
flowchart LR
    S1[1. Select job] --> S2[2. Break into steps]
    S2 --> S3[3. Identify hazards per step]
    S3 --> S4[4. Assess initial risk]
    S4 --> S5[5. Apply hierarchy of controls]
    S5 --> S6[6. Assess residual risk]
    S6 --> D{Residual risk acceptable?}
    D -- No --> S5
    D -- Yes --> S7[7. Assign owners and brief crew]
    S7 --> S8[8. Execute, monitor, review and update]
```

#### Hierarchy of Risk Controls

Controls higher in the list are generally more effective and more reliable than those below. NFPA 70E-style programs list them in this order:

1. **Elimination**: Remove the hazard (for example, de-energize and lock out so that no energized work is needed).
2. **Substitution**: Replace with a less hazardous option (for example, use a lower-voltage test circuit or a remote I/O test bench).
3. **Engineering controls**: Physical or design features (for example, finger-safe terminal blocks, barriers inside the panel, remote racking, arc-resistant switchgear, and test points mounted on the exterior of the enclosure).
4. **Awareness**: Warning labels, signs, and arc flash labels.
5. **Administrative controls**: Procedures, permits, training, job briefings, and restricted access.
6. **PPE**: Arc-rated clothing, voltage-rated gloves with leather protectors, face shields, insulated tools, and safety glasses. PPE is the last line of defense, not the first.

#### Risk Assessment Using a 5×5 Matrix

A common semi-quantitative approach scores severity ($S$) and likelihood ($L$) on a 1–5 scale and computes a risk rating:

$$R = S \times L$$

Example score interpretation (company-specific thresholds apply):

| Score | Rating | Typical action |
| --- | --- | --- |
| 1–4 | Low | Acceptable with routine controls |
| 5–9 | Moderate | Controls and supervisor awareness required |
| 10–16 | High | Senior approval and additional controls required before work |
| 17–25 | Extreme | Work must not proceed until the risk is reduced |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 390" width="520" height="390" role="img" aria-label="5 by 5 risk matrix">
<title>Risk Matrix 5x5 (svg_diagram)</title>
<text x="260" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Risk Matrix 5x5 (svg_diagram)</text>
<rect x="110" y="50" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="180" y="50" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="250" y="50" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="320" y="50" width="70" height="50" fill="#f44336" stroke="#555" />
<rect x="390" y="50" width="70" height="50" fill="#f44336" stroke="#555" />
<rect x="110" y="100" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="180" y="100" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="250" y="100" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="320" y="100" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="390" y="100" width="70" height="50" fill="#f44336" stroke="#555" />
<rect x="110" y="150" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="180" y="150" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="250" y="150" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="320" y="150" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="390" y="150" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="110" y="200" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="180" y="200" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="250" y="200" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="320" y="200" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<rect x="390" y="200" width="70" height="50" fill="#ff9800" stroke="#555" />
<rect x="110" y="250" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="180" y="250" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="250" y="250" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="320" y="250" width="70" height="50" fill="#8bc34a" stroke="#555" />
<rect x="390" y="250" width="70" height="50" fill="#ffeb3b" stroke="#555" />
<g font-family="sans-serif" font-size="14" text-anchor="middle" fill="#000">
<text x="145" y="80">5</text><text x="215" y="80">10</text><text x="285" y="80">15</text><text x="355" y="80">20</text><text x="425" y="80">25</text>
<text x="145" y="130">4</text><text x="215" y="130">8</text><text x="285" y="130">12</text><text x="355" y="130">16</text><text x="425" y="130">20</text>
<text x="145" y="180">3</text><text x="215" y="180">6</text><text x="285" y="180">9</text><text x="355" y="180">12</text><text x="425" y="180">15</text>
<text x="145" y="230">2</text><text x="215" y="230">4</text><text x="285" y="230">6</text><text x="355" y="230">8</text><text x="425" y="230">10</text>
<text x="145" y="280">1</text><text x="215" y="280">2</text><text x="285" y="280">3</text><text x="355" y="280">4</text><text x="425" y="280">5</text>
</g>
<g font-family="sans-serif" font-size="12" text-anchor="end" fill="currentColor">
<text x="102" y="80">5 Almost certain</text>
<text x="102" y="130">4 Likely</text>
<text x="102" y="180">3 Possible</text>
<text x="102" y="230">2 Unlikely</text>
<text x="102" y="280">1 Rare</text>
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="currentColor">
<text x="145" y="318">1 Minor</text><text x="215" y="318">2 Moderate</text><text x="285" y="318">3 Serious</text><text x="355" y="318">4 Major</text><text x="425" y="318">5 Fatal</text>
<text x="285" y="340" font-weight="bold">Severity</text>
<text x="55" y="45" font-weight="bold">Likelihood</text>
</g>
<g font-family="sans-serif" font-size="11" fill="currentColor">
<rect x="110" y="354" width="14" height="14" fill="#8bc34a" stroke="#555" /><text x="128" y="366">Low 1-4</text>
<rect x="200" y="354" width="14" height="14" fill="#ffeb3b" stroke="#555" /><text x="218" y="366">Moderate 5-9</text>
<rect x="310" y="354" width="14" height="14" fill="#ff9800" stroke="#555" /><text x="328" y="366">High 10-16</text>
<rect x="410" y="354" width="14" height="14" fill="#f44336" stroke="#555" /><text x="428" y="366">Extreme 17-25</text>
</g>
</svg>

**Note:** Risk matrices are judgment tools. Different organizations use different scales, and scores depend on assessor experience. Treat scores as a structured conversation aid, not an exact measurement. [Inference] Consistent training of assessors and calibration against past incidents improves repeatability.

#### Hazards Typical of PLC and Control Panel Work

| Hazard category | Examples |
| --- | --- |
| **Electrical shock** | Line-voltage terminals (120/240/480 VAC) adjacent to low-voltage I/O, exposed terminals on non-finger-safe blocks, damaged insulation |
| **Arc flash / arc blast** | Dropped tools, loose conductors, failed components during energizing, working near large upstream overcurrent devices with long clearing times |
| **Foreign (backfeed) voltage** | Interlocked circuits supplied from other panels, UPS outputs, field devices powered from remote supplies, regenerative drives |
| **Stored electrical energy** | VFD DC-bus capacitors, power supply capacitors, UPS and battery systems |
| **Stored mechanical, hydraulic, pneumatic energy** | Accumulators, springs, suspended loads, pressurized lines connected to PLC-driven valves |
| **Unexpected machine motion** | Output module replacement, forced outputs, program download, mode changes, restarting after reset |
| **Safeguard defeat** | Jumpered interlocks, bypassed light curtains, muted safety functions left active after maintenance |
| **Human factors** | Fatigue, time pressure, unfamiliarity with the machine, miscommunication between operations and maintenance |
| **Cybersecurity-induced hazards** | Unauthorized remote changes affecting machine behavior |
| **Environmental / ergonomic** | Awkward posture in cramped panels, poor lighting, heat, wet floors |

### Worked Example 1: JHA for Replacing a Discrete Output Module

**Scenario:** A 24 VDC discrete output module in a PLC rack fails. The rack is in a control panel that also contains a 480 VAC motor starter section behind a separate barrier. The module drives solenoid valves on a hydraulic press.

**Example (JHA excerpt):**

| Step | Hazard | Initial risk (S×L) | Controls | Residual risk | Owner |
| --- | --- | --- | --- | --- | --- |
| 1. Obtain permit and hold job briefing | Miscommunication of scope | 3×3 = 9 | Written scope, briefing with operations, permit signed by issuer | 3×1 = 3 | Crew lead |
| 2. Stop machine and place in safe state | Unexpected motion, stored hydraulic pressure | 5×3 = 15 | Operator stops machine, lowers or blocks ram mechanically, bleeds accumulator per procedure | 5×1 = 5 | Operations |
| 3. Apply LOTO to 480 VAC and 120 VAC sources, and to the hydraulic power unit | Energization during work | 5×3 = 15 | Lock and tag each energy source, per-person locks, verify via try-start | 5×1 = 5 | Authorized employees |
| 4. Open panel and test for absence of voltage on all circuits to be touched, including field-side 24 VDC and any externally supplied circuits | Shock, foreign voltage | 5×3 = 15 | Test-before-touch with a rated meter, verified on a known source before and after (live-dead-live), insulated tools | 5×1 = 5 | Qualified electrician |
| 5. Disconnect field wiring, label wires, remove failed module | Inadvertent contact with adjacent live terminals, wire mislabeling | 4×3 = 12 | Barriers or covers over adjacent live parts, label before removal, photo documentation | 4×1 = 4 | Qualified electrician |
| 6. Install replacement module and reconnect | Wiring error causing unintended outputs | 4×3 = 12 | Second-person verification of terminal assignments, compare against drawings | 4×1 = 4 | Qualified electrician + verifier |
| 7. Remove LOTO and re-energize | Arc flash on energizing, unexpected output state | 5×2 = 10 | Clear personnel, close and latch panel door, stand to the side of the disconnect handle, announce energizing | 5×1 = 5 | Authorized employees |
| 8. Functional test with machine in maintenance mode | Unexpected motion, valve actuation | 5×3 = 15 | Hydraulics isolated or low pressure for initial test, exclusion zone, outputs tested one at a time, observer present | 5×1 = 5 | Crew lead + operations |
| 9. Return to service and close permit | Left-behind tools, open guards, unrestored bypasses | 3×2 = 6 | Checklist closeout, tool count, guard verification, operations acceptance | 3×1 = 3 | Crew lead |

**Output (conclusion of the JHA):** The highest residual risk is 5 (Moderate). Work may proceed with the controls above, and the permit is issued to the crew lead for the shift.

### Worked Example 2: Online Logic Edit on a Running Line

**Scenario:** An engineer must adjust a timer preset in a running PLC program for a conveyor sorting line without stopping production.

**Key hazard questions to ask in the JHA:**

- Can the edit affect any safety-related function? (If the logic lives in a safety-rated controller or touches safety outputs, an online edit may be prohibited by the safety manual or the site procedure.)
- What is the worst-case machine behavior if the edit is wrong, including during the transition ("edit assembly") when the controller commits the change?
- Is there an approved rollback (a saved backup of the running program and a tested restore process)?
- Is the change covered by Management of Change, and who approves it?
- Who is watching the machine during the change, and can they stop it immediately?

**Example (control summary):**

1. A current verified backup of the running project is taken and its checksum recorded.
2. A change request references the MOC number and the approved change description.
3. An operator and a spotter are positioned at the machine with access to the emergency stop.
4. The edit is performed only on non-safety logic, and the controller is placed in the mode specified by the vendor's guidelines.
5. After the edit, the logic is compared against the approved change, and the behavior is verified by observation.
6. The final project is saved, the revision history is updated, and the permit and MOC record are closed.

**Note:** Online-edit behavior (for example, how outputs behave during commit, whether forcing is preserved, and what is allowed in safety tasks) is vendor- and firmware-dependent and may change between versions. Consult the controller manufacturer's documentation.

### Sample Work Permit Template

The following is a generic template for a combined energized work and control-system work permit. Adapt it to company standards.

```plaintext
PERMIT NO.: ______________     DATE: ____/____/______     VALID FROM: ____:____  TO: ____:____

1. WORK DESCRIPTION
   Location / Equipment ID: _______________________________
   Task description: ______________________________________
   JHA reference no.: _____________   MOC no. (if applicable): _____________

2. WORK TYPE (check all that apply)
   [ ] De-energized (LOTO)   [ ] Energized electrical work   [ ] Troubleshooting / testing
   [ ] Safety function bypass   [ ] Online program change   [ ] Remote access
   [ ] Other permits attached: ____________________________

3. ENERGIZED WORK JUSTIFICATION (if applicable)
   Why can the equipment not be de-energized? ______________________________
   (Production inconvenience alone is not sufficient justification.)

4. ENERGY SOURCES AND ISOLATION
   Source / location / lock no. / verified by (initials)
   ______________________________________________________
   Absence of voltage tested with meter ID: ________  (live-dead-live performed: [ ] )
   Stored energy released (capacitors, hydraulic, pneumatic, mechanical): [ ]  Method: ________
   Foreign voltage sources identified and isolated: [ ]

5. SHOCK AND ARC FLASH ASSESSMENT
   Nominal voltage: ______  Limited approach: ______  Restricted approach: ______
   Incident energy / PPE category: ______  Arc flash boundary: ______
   Required PPE: ___________________________________________

6. SAFEGUARD BYPASS (if applicable)
   Safety function bypassed: ______________________________
   Compensating measures: ________________________________
   Maximum bypass duration: ______   Bypass removal verified by: ______

7. ACCESS CONTROL AND EMERGENCY
   Barriers / signs / safety observer: ______________________
   Nearest emergency stop / disconnect: ____________________
   Emergency contacts / rescue plan: ________________________

8. JOB BRIEFING COMPLETED
   Participants (print / sign): ________________________________

9. APPROVALS
   Performing authority: ______________  Time: ______
   Permit issuer:        ______________  Time: ______
   Management approval (energized work): ______________  Time: ______
   Operations representative: ______________  Time: ______

10. CLOSEOUT
    Work complete [ ]  Tools/materials removed [ ]  Guards/covers restored [ ]
    Bypasses removed and verified [ ]  Locks removed [ ]  Personnel accounted for [ ]
    Equipment returned to operations by: ______________  Time: ______
```

### PLC-Specific Considerations

#### Forcing I/O

Forcing overrides the logic-determined state of an input or output. It is a powerful troubleshooting tool but a significant hazard.

- Treat forcing as a controlled activity covered by the JHA and, in many facilities, by a permit.
- Forces can persist after the programmer disconnects, after a mode change, or, depending on the platform, after a power cycle. [Inference] Behavior varies by vendor and firmware, so check the manufacturer's documentation.
- Maintain a force register that records who applied each force, why, and when it was removed.
- Never force outputs that could cause unexpected motion unless the machine is in a safe state and personnel are clear.
- Never use forcing to defeat safety functions. Safety functions should be bypassed only through approved, safety-rated means.

#### Safety Function Bypass

A bypass or override of a safety function (an interlock, a light curtain, or an emergency stop circuit) creates a period of reduced protection. Good practice includes:

- A written bypass permit with risk assessment and compensating measures (for example, reduced speed, enabling device, physical barrier, dedicated observer).
- A time limit and automatic expiry where feasible.
- Visible indication (beacon or HMI banner) that a bypass is active.
- Authorization limited by key or credential.
- A recorded bypass log, reviewed regularly.
- Removal verification as part of closeout.

Industry guidance for process safety systems, such as IEC 61511, treats bypass management as an administrative control that must be formally controlled, because bypassed functions are a recurring contributor to incidents.

#### Example: Time-Limited, Permit-Linked Bypass for a Non-Safety Interlock (Structured Text)

This example is illustrative and applies only to a **non-safety** process interlock. It must not be used to bypass any safety-rated function.

```plaintext
(* Illustrative only: permit-linked, time-limited bypass of a NON-SAFETY interlock *)
(* Inputs:  BypassKey         - key switch, supervisor-held                      *)
(*          PermitNoEntered   - permit number entered via HMI (DINT)             *)
(*          PermitNoActive    - active permit number from permit register (DINT) *)
(* Outputs: BypassActive      - drives beacon and HMI banner                     *)

BypassReq := BypassKey AND (PermitNoEntered <> 0) AND (PermitNoEntered = PermitNoActive);

BypassTimer(IN := BypassReq, PT := T#2h);      (* TON timer: max duration 2 hours *)

BypassActive := BypassReq AND NOT BypassTimer.Q;

(* Interlock logic: permissive satisfied if either the real condition is met or bypass is active *)
InterlockOK := RealInterlockCondition OR BypassActive;

(* Alarm and logging *)
IF BypassActive AND NOT BypassActive_Prev THEN
    LogEvent(EventId := 101, Value := PermitNoEntered);  (* bypass started *)
END_IF;
IF NOT BypassActive AND BypassActive_Prev THEN
    LogEvent(EventId := 102, Value := PermitNoEntered);  (* bypass ended or expired *)
END_IF;
BypassActive_Prev := BypassActive;
```

**Notes:**

- Function names such as `LogEvent` are placeholders; actual implementation depends on the platform.
- Security of the key switch, the permit register, and HMI access is part of the control design and should be reviewed.

#### Stored Energy and Capacitor Discharge

VFDs, servo drives, and some power supplies retain dangerous voltages after power is removed. Manufacturers specify wait times, commonly several minutes, and require verification by measurement. The residual-energy hazard is related to the energy stored in a capacitor:

$$E = \frac{1}{2} C V^2$$

where $E$ is the stored energy in joules, $C$ is the capacitance in farads, and $V$ is the voltage across the capacitor. Because energy rises with the square of voltage, a DC bus at several hundred volts can store enough energy to cause injury even when the incoming supply is locked out. Always follow the manufacturer's discharge procedure and verify the absence of voltage at the DC bus terminals.

#### Foreign Voltage and Multi-Source Panels

Control panels frequently contain circuits energized from sources outside the panel, such as interlock wiring from adjacent machines, remote I/O racks with their own supplies, or UPS-backed circuits. Marking these circuits (for example, with a distinctive wire color and a warning label), listing them on the permit, and testing each one are standard controls.

#### Mode Selection and Machine State

- Use controlled operating modes (automatic, manual, maintenance) with key or credential access.
- Ensure maintenance mode does not unintentionally restart motion when switching modes.
- Restart after a stop, fault, or LOTO removal should require a deliberate operator action.

#### Cybersecurity and Remote Access

Remote connections to controllers can change machine behavior without personnel at the machine. Controls typically include:

- A remote access permit linked to a work order.
- Notification of local operations before and after connection.
- Session time limits, logging, and a local disconnect (physical switch or key) that the site can use to cut the connection.
- A rule that remote logic changes to running equipment follow the MOC process.

### Job Briefings

A job briefing is the live communication step that turns the written JHA and permit into shared understanding. A thorough briefing covers:

1. Hazards associated with the job and where they are.
2. Work procedures to be followed, and the role of each person.
3. Special precautions (for example, foreign voltage, stored energy, and nearby energized equipment).
4. Energy source controls and verification steps.
5. PPE requirements.
6. Emergency procedures, including the location of emergency stops, first aid, AED, and the rescue plan.
7. Stop-work authority: any person may stop work if conditions are unclear or change.

Brief again whenever the scope, crew, or conditions change.

### Relationship Among Permits, LOTO, and JHA

| Tool | Primary question | Output |
| --- | --- | --- |
| **JHA / risk assessment** | What are the hazards and how do we control them? | Hazards, risk ratings, controls |
| **LOTO procedure** | How do we isolate and verify zero energy? | Step-by-step isolation and verification |
| **Work permit** | Who may do the work, under what conditions, and who verified those? | Authorization with signatures and time limits |
| **Job briefing** | Does every worker understand the plan? | Shared understanding and documented participation |
| **MOC** | Is the change to equipment or software reviewed and approved? | Approved, documented change |

LOTO is an **energy control method** that eliminates the hazard when it can be used. The permit documents that the method was applied and verified. The JHA justifies and defines the controls. When LOTO is not possible, the JHA and EEWP become the principal protective documents.

### Related Analysis Techniques

| Technique | Scope | Typical use |
| --- | --- | --- |
| **JHA / JSA** | A specific task | Maintenance and operations tasks |
| **Task-based risk assessment** | A specific task, often with more quantitative inputs | Electrical work under NFPA 70E |
| **FMEA** | Failure modes of components | Design review of control systems |
| **HAZOP** | Process deviations | Process plants and safety instrumented functions |
| **LOPA** | Layers of protection and required risk reduction | Determining safety integrity requirements |
| **Machine safety risk assessment (ISO 12100)** | Machine hazards over the life cycle | Machine design and modification |

### Documentation, Auditing, and Metrics

Good programs maintain:

- A permit register (open, suspended, closed).
- A library of reusable, approved JHAs for routine tasks, reviewed periodically and tailored to each job's conditions.
- Training records for qualified persons, permit issuers, and observers.
- Audit results, including field verification that permits match actual conditions.
- Incident, near-miss, and stop-work records fed back into JHA updates.

Example indicators:

- Percentage of permits audited with no deficiencies.
- Number of open permits beyond their validity period.
- Number of bypasses active beyond their approved duration.
- Near-miss reports related to permits or JHAs.
- Closeout timeliness.

### Common Failures and Pitfalls

- **Permit as paperwork**: Signing without field verification.
- **Copy-paste JHAs**: Reusing a generic JHA without adapting it to the actual panel, voltage, and machine.
- **Scope creep**: The job changes (for example, "while I'm here, I'll also check…") without a revised JHA or permit.
- **Missing foreign voltage**: Failing to identify externally powered circuits.
- **Incomplete verification**: Skipping the live-dead-live test or testing only some conductors.
- **Forgotten bypasses or forces**: Left active after the job.
- **Production pressure**: Energized work justified by convenience.
- **Over-reliance on PPE**: Treating PPE as the primary control.
- **Unclear authority**: Nobody knows who can stop the work or cancel the permit.
- **Shift change gaps**: Permit conditions not re-verified by the incoming crew.
- **Unmanaged changes to PLC logic**: Edits without backup, review, or approval.

### Best Practices

1. Default to the **electrically safe work condition**, and treat energized work as an exception requiring justification and management approval.
2. Use a **standardized, simple form** that is easy to complete accurately. Long forms encourage superficial completion.
3. Require **field verification** by the permit issuer before signing.
4. Tie each permit to a **JHA, LOTO procedure, and work order** with unique identifiers.
5. Keep **permit durations short** and require re-verification on handover.
6. Treat **bypasses, forces, and online edits** as controlled activities with logs, time limits, and removal verification.
7. Provide **finger-safe components, barriers, and external test points** as engineering controls to reduce exposure.
8. Label panels with **voltage, arc flash information, and foreign voltage warnings**.
9. Train workers and supervisors regularly, and include **scenario-based drills** (for example, simulated rescue).
10. Empower **stop-work authority** and protect those who use it.
11. **Review and learn**: Update JHAs and permit processes after incidents, near misses, and audits.

**Key Points**

- A JHA identifies hazards and defines controls. A work permit authorizes and records that the controls were verified.
- De-energize and lock out whenever feasible. Energized work needs written justification, risk assessment, appropriate PPE, and management approval.
- Risk is commonly rated as $R = S \times L$, and the hierarchy of controls prioritizes elimination, substitution, and engineering controls over administrative controls and PPE.
- PLC-specific hazards include unexpected outputs, forced I/O, bypassed safety functions, stored energy in drives and power supplies, foreign voltage, online edits, and remote access.
- Bypasses, forces, and logic changes should be time-limited, logged, and subject to Management of Change.
- Job briefings, stop-work authority, and field verification make the documents effective in practice.
- Regulatory requirements, clause numbers, and controller behavior vary by jurisdiction, standard edition, and vendor, so verify against current local requirements and manufacturer documentation.

**Conclusion**

Work permits and Job Hazard Analyses form a disciplined system for managing electrical and control-system risk. The JHA provides the analytical foundation by systematically identifying hazards, rating risk, and selecting controls according to the hierarchy of controls. The permit turns that analysis into an accountable authorization, with verified isolation, defined scope, time limits, and clear roles. In PLC environments, extra care is needed with forcing, bypasses, stored energy, foreign voltage, program changes, and remote access, since these can create hazards that are not visible at the panel. Programs succeed when documents reflect real field conditions, when verification is genuine, and when every worker has the authority and confidence to stop a job that does not match the plan.

**Related Topics**

- Lockout/Tagout (LOTO) procedures and group lockout
- Establishing an electrically safe work condition and the live-dead-live test
- Arc flash risk assessment, incident energy analysis, and labeling
- Shock protection boundaries and approach distances
- Selection and care of arc-rated PPE and insulated tools
- Qualified versus unqualified persons and electrical safety training
- Machine safeguarding and safety-rated control circuits
- Safety function bypass management and muting
- Management of Change (MOC) for control system software and hardware
- PLC program backup, version control, and online edit practices
- Functional safety lifecycle (IEC 61508, ISO 13849-1, IEC 62061)
- Industrial control system cybersecurity and remote access governance
- Hot work, confined space, and work-at-height permits
- Incident investigation, near-miss reporting, and safety auditing