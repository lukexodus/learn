## Lockout and Tagout Procedures


### Overview

Lockout/Tagout (LOTO) is a set of procedures and physical devices that keep machinery and electrical equipment from energizing, starting up, or releasing stored energy while people service, maintain, or troubleshoot it. For PLC-controlled equipment, the central rule is this: **a PLC output, HMI button, emergency stop, or software interlock is a control function, not an energy isolation method.** Protection comes from physically isolating every hazardous energy source, locking that isolation in the safe position, releasing or restraining any stored energy, and verifying that the isolation worked.

LOTO is one element of a broader electrical safety program. It is usually used together with the process for establishing an electrically safe work condition, energized work permits, personal protective equipment (PPE), and arc flash risk assessment.

**Key Points**

- LOTO protects people from unexpected energization, startup, or release of stored energy.
- A control circuit device (push button, selector switch, PLC output) does not qualify as an energy isolating device.
- Every energy source must be identified, isolated, locked or tagged, relieved, and verified.
- Only the person who applied a lock or tag removes it, except under a documented exceptional procedure.
- Regulations, editions, and clause numbering vary by jurisdiction, so always confirm against the current local standard.

### Regulatory and Standards Framework

| Standard | Scope | Relevance to PLC-controlled equipment |
| --- | --- | --- |
| OSHA 29 CFR 1910.147 | General industry servicing and maintenance of machines | Core energy control program: procedures, devices, training, periodic inspection |
| OSHA 29 CFR 1910.333(b)(2) | Work on or near electrical utilization installations | Lockout and tagging for de-energized electrical work, with verification of de-energized condition |
| NFPA 70E, Article 120 | Electrical safety in the workplace | Process for establishing an electrically safe work condition |
| NFPA 79 | Electrical standard for industrial machinery | Lockable supply disconnecting means for machine control panels |
| IEC 60204-1 | Electrical equipment of machines | Supply disconnection and prevention of unexpected start-up |
| ISO 14118 | Safety of machinery | Prevention of unexpected start-up |
| ANSI/ASSE Z244.1 | Control of hazardous energy | Lockout/tagout and alternative methods |
| CSA Z460 | Canadian control of hazardous energy | Equivalent framework for Canadian jurisdictions |

Equipment in different jurisdictions may fall under different national or regional rules, such as OSHA-approved state plans or national occupational safety codes. The site's governing standard and the manufacturer's documentation take precedence.

### Core Terminology

| Term | Definition |
| --- | --- |
| Energy isolating device | A mechanical device that physically prevents transmission or release of energy, such as a manually operated circuit breaker, disconnect switch, line valve, or block. It excludes push buttons, selector switches, and other control circuit devices. |
| Lockout device | A device that uses a positive means, such as a key or combination lock, to hold an energy isolating device in the safe position. |
| Tagout device | A prominent warning device, such as a tag with a non-reusable attachment, that is fastened to an energy isolating device to warn against operating it. |
| Authorized employee | A person who locks out or tags out machines or equipment to perform servicing or maintenance. |
| Affected employee | A person who operates or uses the equipment being serviced, or whose work area is where servicing occurs. |
| Qualified person | A person with demonstrated skills and knowledge of electrical equipment construction and operation, trained to identify hazards and reduce risk. |
| Stored energy | Energy that remains after isolation, such as capacitor charge, trapped pressure, spring tension, or elevated mass. |
| Zero energy state | The condition in which all hazardous energy has been isolated, dissipated, or restrained, and verified. |
| Electrically safe work condition | A state in which a conductor or circuit part is disconnected from energized parts, locked or tagged, tested to verify absence of voltage, and grounded where required. |

### Hazardous Energy Sources of PLC-Controlled Machinery

A PLC panel and its machine rarely have a single source of energy. Missing one source is a classic cause of LOTO failures.

| Energy type | Typical examples | Isolation method | Stored energy or verification concern |
| --- | --- | --- | --- |
| Electrical, main power | 480 VAC or 400 VAC feeder, MCC bucket, main disconnect | Open and lock the disconnect or breaker | Test phase-to-phase and phase-to-ground |
| Electrical, control power | 120/230 VAC control transformer, 24 VDC supply | Lock the upstream feed | Verify terminals read 0 V |
| Electrical, foreign voltage | Separate supply wired to relay output modules, heaters, or remote panels | Lock each separate disconnect | Label panels with multiple sources and test every terminal group |
| Electrical, backup | UPS output, battery banks, capacitor banks | Open the UPS output and battery isolator | Battery terminals remain live even when the AC feed is off |
| Drive stored energy | VFD or servo DC bus capacitors | Isolate the AC feed, then wait and measure | Follow the manufacturer's discharge time |
| Pneumatic | Compressed air to cylinders and valves | Close and lock the supply valve, exhaust the line | Trapped pressure in downstream circuits |
| Hydraulic | Pumps, accumulators | Lock the pump, relieve accumulators | Residual pressure in lines |
| Gravity and mechanical | Raised carriages, springs, flywheels, coasting motors | Block, pin, chain, or support the load | Motion may persist after power loss |
| Thermal and chemical | Hot surfaces, process fluids | Isolate with line valves, blinds, or cool-down | Blind flanges or double block-and-bleed where applicable |

(svg_diagram) of the isolation concept for a PLC-controlled machine:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="100%" role="img" aria-label="Energy sources, isolation points, and stored energy for a PLC-controlled machine">
<rect x="0" y="0" width="800" height="450" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111">PLC-Controlled Machine: Energy Sources, Isolation Points, Stored Energy (svg_diagram)</text>
<text x="130" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Energy Source</text>
<text x="415" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Isolation Point (Lock Here)</text>
<text x="685" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Verify / Release</text>
<rect x="20" y="70" width="220" height="56" rx="6" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="30" y="93">480 VAC feeder</tspan><tspan x="30" y="110">(MCC bucket / main disconnect)</tspan></text>
<line x1="240" y1="98" x2="298" y2="98" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="300" y="70" width="230" height="56" rx="6" fill="#e8f1fd" stroke="#2c6fbb" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="310" y="93">Open and lock main</tspan><tspan x="310" y="110">disconnect or breaker</tspan></text>
<line x1="530" y1="98" x2="588" y2="98" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="590" y="70" width="190" height="56" rx="6" fill="#e9f7ec" stroke="#2e8b57" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="600" y="93">VFD DC bus: wait, then</tspan><tspan x="600" y="110">measure bus voltage</tspan></text>
<rect x="20" y="140" width="220" height="56" rx="6" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="30" y="163">Foreign voltage: separate</tspan><tspan x="30" y="180">supply to relay/output modules</tspan></text>
<line x1="240" y1="168" x2="298" y2="168" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="300" y="140" width="230" height="56" rx="6" fill="#e8f1fd" stroke="#2c6fbb" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="310" y="163">Lock each separate disconnect;</tspan><tspan x="310" y="180">label panel: multiple sources</tspan></text>
<line x1="530" y1="168" x2="588" y2="168" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="590" y="140" width="190" height="56" rx="6" fill="#e9f7ec" stroke="#2e8b57" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="600" y="163">Test every terminal group</tspan><tspan x="600" y="180">(live-dead-live)</tspan></text>
<rect x="20" y="210" width="220" height="56" rx="6" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="30" y="233">24 VDC / 120 VAC control</tspan><tspan x="30" y="250">power, battery / UPS</tspan></text>
<line x1="240" y1="238" x2="298" y2="238" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="300" y="210" width="230" height="56" rx="6" fill="#e8f1fd" stroke="#2c6fbb" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="310" y="233">Lock upstream feed; open UPS</tspan><tspan x="310" y="250">output and battery isolator</tspan></text>
<line x1="530" y1="238" x2="588" y2="238" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="590" y="210" width="190" height="56" rx="6" fill="#e9f7ec" stroke="#2e8b57" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="600" y="233">Confirm PLC and I/O power</tspan><tspan x="600" y="250">is off at terminals</tspan></text>
<rect x="20" y="280" width="220" height="56" rx="6" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="30" y="303">Compressed air (e.g., 6 bar)</tspan><tspan x="30" y="320">pneumatic actuators</tspan></text>
<line x1="240" y1="308" x2="298" y2="308" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="300" y="280" width="230" height="56" rx="6" fill="#e8f1fd" stroke="#2c6fbb" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="310" y="303">Close and lock supply valve;</tspan><tspan x="310" y="320">exhaust downstream line</tspan></text>
<line x1="530" y1="308" x2="588" y2="308" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="590" y="280" width="190" height="56" rx="6" fill="#e9f7ec" stroke="#2e8b57" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="600" y="303">Gauge reads 0; trapped</tspan><tspan x="600" y="320">air bled from cylinders</tspan></text>
<rect x="20" y="350" width="220" height="56" rx="6" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="30" y="373">Gravity, springs, coasting</tspan><tspan x="30" y="390">motion (raised carriage)</tspan></text>
<line x1="240" y1="378" x2="298" y2="378" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="300" y="350" width="230" height="56" rx="6" fill="#e8f1fd" stroke="#2c6fbb" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="310" y="373">Block, pin, or chain</tspan><tspan x="310" y="390">mechanically</tspan></text>
<line x1="530" y1="378" x2="588" y2="378" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="590" y="350" width="190" height="56" rx="6" fill="#e9f7ec" stroke="#2e8b57" stroke-width="2" />
<text font-family="Arial, sans-serif" font-size="12" fill="#111"><tspan x="600" y="373">Load supported; rotation</tspan><tspan x="600" y="390">stopped; confirm by check</tspan></text>
<text x="400" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Sequence: Isolate, then Lock and Tag, then Release stored energy, then Verify (try-start + voltage test)</text>
</svg>

### Why Control Logic Is Not Isolation

PLC-based machines invite shortcuts because the controller can inhibit outputs, display "locked out" banners, or stop motors with a single input. None of these is an acceptable substitute for physical isolation during servicing, for these reasons:

- **Software can change state.** A program edit, forced I/O, a remote engineering session, a fault, a mode change, or a firmware behavior can energize an output.
- **Hardware can fail.** An output module transistor or relay contact can fail shorted and energize a load with the logic output "off".
- **Foreign and stored energy persists.** The PLC does not control the energy stored in a pneumatic line, a raised mass, or a drive DC bus.
- **Control devices are excluded by definition.** Push buttons, selector switches, and similar control circuit devices are not energy isolating devices.
- **Safety functions have a limited purpose.** Emergency stops, safety relays, and Safe Torque Off (STO) functions protect operators during normal operation and fault conditions. Some jurisdictions and standards allow alternative measures for minor servicing tasks during normal production, but only when a documented risk assessment demonstrates equivalent protection. Anything outside that boundary requires full LOTO.

### Lockout versus Tagout

| Aspect | Lockout | Tagout |
| --- | --- | --- |
| Mechanism | Physical lock holds the isolating device in the safe position | Warning tag attached to the device |
| Protection level | Positive restraint | Warning only; relies on human compliance |
| Preferred use | Default whenever the device can be locked | Only where the device cannot be locked, and then with additional measures |
| Removal | Requires the key or bolt cutters | Can be removed by hand or with a cutting tool |
| Training burden | Standard | Additional training on tag limitations |

Where a tag is used on a device that can be locked, the employer must demonstrate that the tagout program provides protection equivalent to lockout. Examples of additional measures include removing a circuit element, blocking a control switch, opening an extra disconnect, or removing a valve handle.

### Devices and Hardware

**Lockout hardware**

- Personal padlocks, keyed differently per person, with one key held by the lock owner.
- Multi-lock hasps for several authorized employees on one isolation point.
- Circuit breaker lockouts, plug lockouts, and disconnect switch covers.
- Valve lockouts (ball, gate, butterfly) and cable lockouts for complex layouts.
- Group lock boxes for group lockout.
- Blind flanges and line blanks for process piping.

**Device characteristics.** Lockout and tagout devices must be:

- **Durable**, withstanding the environment (heat, moisture, corrosion, chemicals) for the exposure period.
- **Standardized** by color, shape, or size, and used only for energy control.
- **Substantial**, so that removal requires excessive force or a tool such as bolt cutters.
- **Identifiable**, showing who applied them.

Tags must carry a clear warning legend such as "Do Not Start," "Do Not Operate," or "Do Not Energize," and must identify the person and date. Tag attachment must be non-reusable, hand-attachable, self-locking, and non-releasing, with a unlocking strength equivalent to a one-piece nylon cable tie (a commonly cited regulatory benchmark is at least 50 pounds).

### Roles and Responsibilities

| Role | Responsibilities |
| --- | --- |
| Authorized employee | Applies and removes personal locks, performs the procedure, performs verification, retains the key |
| Affected employee | Recognizes LOTO devices, is notified before application and removal, never operates or removes locked equipment |
| Other employees | Understand that they must never attempt to restart or energize locked or tagged equipment |
| Qualified person | Performs voltage testing and any work on or near exposed conductors |
| Supervisor or LOTO coordinator | Maintains procedures, approves group lockout leads, manages exceptional lock removal, oversees audits |
| Contractor representative | Exchanges procedures with the host employer and coordinates locks |

### The Documented Energy Control Procedure

A machine- or equipment-specific procedure should exist for each piece of equipment (or group of similar equipment) and must contain, at minimum:

1. A statement of the intended use of the procedure.
2. Specific steps for shutting down, isolating, blocking, and securing equipment.
3. Specific steps for placing, removing, and transferring lockout or tagout devices, and who is responsible.
4. Specific requirements for testing to verify the effectiveness of the controls.

A documented procedure for each machine is generally required. A general procedure may be sufficient only where equipment has a single energy source, can be readily identified and isolated, has no stored energy, is isolated by a single lockable device that is the only isolation point, and has no potential for reaccumulation. Verify applicability against the governing standard.

### Standard Sequence of Lockout

```mermaid
flowchart TD
    A["Prepare: review procedure, identify all energy sources"] --> B["Notify affected employees"]
    B --> C["Normal shutdown using machine controls"]
    C --> D["Isolate every energy source"]
    D --> E["Apply personal locks and tags"]
    E --> F["Release, restrain, or drain stored energy"]
    F --> G{"Verify isolation: try-start and absence-of-voltage test"}
    G -- "Fails" --> D
    G -- "Passes" --> H["Perform servicing work"]
    H --> I["Work complete: tools cleared, guards replaced, personnel clear"]
    I --> J["Each person removes own lock and tag"]
    J --> K["Notify affected employees and re-energize"]
```

**Step detail**

1. **Preparation.** Review the machine-specific procedure. Identify every energy source, its magnitude, and the isolation device for each. Check drawings, panel labels, and prior LOTO records for sources that are easy to miss, such as remote panels or secondary supplies.
2. **Notification.** Inform affected employees that the equipment will be shut down and locked out, and why.
3. **Normal shutdown.** Stop the machine using its normal controls. Bring the equipment to a stopped state *before* operating disconnects so that switching does not interrupt load current. Opening a disconnect under load can create an arc flash hazard.
4. **Isolation.** Operate every energy isolating device to the safe position. For electrical devices, use the PPE specified by the site's arc flash risk assessment.
5. **Lock and tag application.** Each authorized employee attaches a personal lock and tag to each isolation point. Where multiple persons work, use a multi-lock hasp or a group lockout method.
6. **Stored energy control.** Discharge capacitors, bleed pneumatic and hydraulic pressure, support or block elevated loads, release spring tension, and allow thermal energy to dissipate.
7. **Verification.** Confirm that isolation has been achieved and that no energy remains (see the next section).
8. **Work.** Only then begin servicing. Continuously ensure that no one removes or bypasses protection.

### Verification: Try-Start and Absence-of-Voltage Test

Verification has two complementary parts, and both are needed for electrical energy.

**Try-start (functional verification).** From a safe location, operate the normal start controls (HMI start, push button, selector) to confirm the equipment does not move. Return all controls to the off or neutral position afterward. Evaluate the risk first: if the isolation could have failed, the try-start itself could energize the machine, so ensure all personnel are clear and the operating position is safe.

**Absence-of-voltage test (electrical verification).** A qualified person tests each phase conductor or circuit part with an adequately rated test instrument. The recommended approach is "live-dead-live":

1. Verify the meter works on a known live source.
2. Test the isolated conductors, phase-to-phase and phase-to-ground.
3. Re-verify the meter on the known live source.

Where induced voltage or stored electrical energy is possible, or where conductors could contact other energized parts, apply temporary protective grounds rated for the available fault duty.

Test instruments must be rated for the category and voltage of the installation, and their leads, probes, and calibration status should be inspected before use.

### Stored Energy Calculations

**Drive DC bus discharge.** A variable frequency drive or servo drive contains DC bus capacitors that can retain a hazardous charge after the AC supply is removed. If a bleeder resistance $R$ discharges a capacitance $C$ from an initial voltage $V_0$, the voltage decays as:

$$V(t) = V_0 \, e^{-t/(RC)}$$

The time to fall to a safe threshold $V_{safe}$ is:

$$t = RC \ln\left(\frac{V_0}{V_{safe}}\right)$$

The stored energy is:

$$E = \tfrac{1}{2} C V_0^2$$

**Example (illustrative values only, not from any specific drive):** Let $V_0 = 680$ V, $C = 3\ \text{mF}$, and $R = 100\ \text{k}\Omega$, with a target of $V_{safe} = 50$ V.

- $RC = 100{,}000 \times 0.003 = 300$ s
- $t = 300 \times \ln(680/50) = 300 \times 2.61 \approx 783$ s, or about 13 minutes
- $E = 0.5 \times 0.003 \times 680^2 \approx 694$ J

**Key Points**

- Real drives vary widely in bus capacitance, bleeder design, and discharge time. Follow the manufacturer's stated wait time and **always measure** the DC bus before touching terminals.
- A failed bleeder resistor or a faulty drive can leave the bus charged much longer than the nominal discharge time.
- Permanent magnet motors that are rotated by the load or by hand can generate voltage at their terminals even with the drive isolated. Restrain rotation where applicable.
- Pneumatic and hydraulic energy is verified by gauges and by exhausting actuators, not by assumption. A cylinder can hold pressure behind a check valve or a closed valve.

### PLC-Specific Considerations

- **Multiple supply sources and foreign voltage.** Output modules, relay cards, and remote panels are often powered by separate supplies, and interconnections to other machines can introduce voltage that is not removed by the main disconnect. Label panels with multiple sources and test terminals before touching.
- **Control power versus field power.** Keeping the PLC powered during diagnostics is sometimes useful, but if its outputs remain capable of energizing actuators, the field power must still be isolated and locked. A separately lockable output power disconnect or fused terminal block helps support this "partial lockout". Any work on energized control circuits must follow energized work rules, not LOTO alone.
- **Retentive memory and restart behavior.** After power is restored, a PLC may return to RUN, retain output states, or restart sequences depending on the platform, mode switch position, configuration, and firmware. Behavior varies by vendor and model, so consult the manufacturer's documentation and design for a safe, deliberate restart that requires an operator reset and clear-area check.
- **Forced I/O and mode switches.** Forces can persist through power cycles on some platforms. Remove all forces before return to service, and treat the RUN/PROG/REM mode key as supplementary control only. Removing and holding the key is good practice but not isolation.
- **Remote access and networked control.** Remote I/O, remote HMIs, VPN access, and vendor engineering sessions can modify programs or command outputs. Disable or physically disconnect remote access paths during servicing as a supplementary measure, and coordinate with the OT/IT security team. Network isolation never replaces physical energy isolation.
- **UPS and battery backup.** A UPS can back-feed a panel after the main disconnect is open. Isolate the UPS output and battery.
- **Safety PLCs and STO.** Safety-rated functions reduce risk in normal operation but do not by themselves satisfy LOTO requirements for hazardous servicing tasks. Alternative measures should be adopted only through a documented risk assessment, using the applicable machinery safety standards (such as ISO 13849-1, IEC 62061, or ANSI B11.19).
- **Vertical axes and brakes.** Servo and VFD axes with gravity loads must be mechanically blocked. Releasing a brake without a support can drop the load.
- **Software "maintenance modes" and passwords.** These are not isolation and not a replacement for locks.

**Example: supplementary LOTO status monitoring**

An auxiliary contact on a lockable disconnect can feed a PLC or a separately powered remote I/O drop to display status and inhibit start commands. This is an additional indicator only, and physical isolation remains the protective measure.

```iecst
(* Supplementary indication only. Physical isolation remains the protective measure. *)
LOTO_Active := NOT Main_Disc_Aux_Closed;   (* aux contact of lockable disconnect; open = isolated *)

Start_Permissive := Safety_Relay_OK
                    AND NOT LOTO_Active
                    AND Area_Clear_Reset;

IF LOTO_Active THEN
    HMI_Banner := 'LOCKED OUT - DO NOT START';
END_IF;
```

If the same disconnect removes power from the PLC, this logic is unreadable, so it is useful only where a separately powered controller, supervisory system, or remote I/O drop stays energized. Wire signals so that loss of signal reads as "isolated". Behavior varies by platform.

### Special Situations

**Group lockout.** When a crew services the same equipment, a lead authorized employee typically has primary responsibility for the group lockout device, such as a lock box. Each authorized employee applies a personal lock to the group lock box or device when starting work and removes it when finished. This keeps every worker protected by a lock under their own control.

**Shift change.** The program must provide for orderly transfer of lockout or tagout protection between off-going and on-coming employees, with no gap in protection. The new crew applies its locks before the old crew removes theirs, and both crews confirm the zero-energy state.

**Contractors.** Host employer and contractors must inform each other of their LOTO procedures and ensure their employees understand and comply with the restrictions of the other's program.

**Temporary removal for testing or positioning.** When equipment must be energized to test or reposition, follow a documented sequence:

1. Clear tools and materials from the equipment.
2. Remove personnel from the area.
3. Remove the lockout or tagout devices as specified by the procedure.
4. Energize the equipment and perform the test.
5. De-energize and reapply lockout or tagout before resuming work.

**Removal of a lock by someone other than its owner.** This is an exceptional case, allowed only under a documented procedure. The employer must verify that the authorized employee is not at the facility, make all reasonable efforts to contact that person, and ensure that employee knows the lock was removed before resuming work.

**Energized troubleshooting.** PLC diagnostics sometimes require live circuits (for example, tracing a signal or measuring voltage under operating conditions). De-energizing is the default. Energized work is permitted only where de-energizing would introduce additional or increased hazards or is infeasible because of equipment design or operational limits. It then requires an energized electrical work permit, qualified persons, shock and arc flash boundaries, and appropriate PPE.

**Minor servicing during normal production.** Routine, repetitive, integral tasks (for example, minor tool changes or adjustments) may be addressed through alternative effective protective measures when LOTO would be impractical. These measures must provide effective protection and be justified through a documented risk assessment.

### Restoring Equipment to Service

1. Inspect the work area and confirm tools are removed, guards are reinstalled, and equipment components are operationally intact.
2. Confirm all personnel are in safe positions and clear of hazard zones.
3. Verify that controls are in neutral or off, and that forced I/O has been removed and program changes validated.
4. Each authorized employee removes their own lock and tag.
5. Notify affected employees that locks have been removed and the equipment will be re-energized.
6. Re-energize in the order specified by the procedure (for example, utilities, then control power, then drives).
7. Perform a controlled restart with an operator at the controls, observing the first cycle.

### Training and Program Management

**Training by role**

- **Authorized employees** need training to recognize hazardous energy sources, the type and magnitude of energy in the workplace, and the methods for isolating and controlling it.
- **Affected employees** need to understand the purpose and use of the procedure.
- **Other employees** must understand the procedure and the prohibition against restarting or removing devices.
- **Qualified persons** performing voltage testing need training in test instrument use, shock and arc flash hazards, and PPE.

Retraining is required when job assignments change, when equipment or processes introduce new hazards, when procedures change, or when audits reveal deviations.

**Periodic inspection.** The energy control procedures must be inspected at least annually by an authorized employee who is not using the procedure being inspected. The inspector reviews each authorized employee's responsibilities under the procedure and records the equipment, date, employees included, and inspector.

**Management of change.** Modifications to panels, added I/O power sources, new remote access paths, replaced drives, or revised mechanical layouts can add energy sources or isolation points. Procedures, labels, and drawings must be updated and personnel retrained before changes are released.

**Records.** Keep machine-specific procedures, training records, periodic inspection certifications, lock and key inventories, and any incident or near-miss reviews.

**Example: machine-specific procedure for a PLC-controlled infeed conveyor (CP-102)**

| Energy source | Location | Magnitude | Isolation device | Verification |
| --- | --- | --- | --- | --- |
| Main power | MCC bucket 4C | 480 VAC, 3-phase | Bucket disconnect, lockable | Test L1-L2, L2-L3, L1-L3, each to ground |
| Control power | Panel CP-102 transformer | 120 VAC | Control power breaker, lockable | Test at terminal block TB2 |
| Foreign voltage | Panel CP-102 terminal strip TB5 | 230 VAC (from packaging line) | Separate disconnect DS-7, lockable | Test every terminal in TB5 |
| 24 VDC supply | Panel CP-102 | 24 VDC | Fed by control power, so isolated by upstream lock | Confirm 0 V at supply outputs |
| VFD DC bus | VFD in panel CP-102 | up to about 680 VDC | AC feed locked at MCC | Wait the manufacturer's time, then measure the DC bus |
| Pneumatic | Diverter cylinder | 6 bar | Supply valve V-12, lockable ball valve | Gauge reads 0 after exhausting |
| Gravity | Raised guard rail | Mechanical | Pin and block | Confirm load supported |

Procedure steps:

1. Notify the operator and the line supervisor.
2. Stop the conveyor with the normal stop controls and confirm all motion has ceased.
3. Open the MCC bucket 4C disconnect and apply a personal lock and tag.
4. Open the control power breaker and disconnect DS-7, applying locks and tags to each.
5. Close and lock the air supply valve V-12, then exhaust the diverter cylinder and confirm the gauge reads 0.
6. Pin and block the raised guard rail.
7. Wait the manufacturer's DC bus discharge time, then perform the live-dead-live test on every power and control terminal group, including TB5.
8. Perform a try-start from the HMI and the local push button, confirm no motion, and return controls to off.
9. Begin work.

**Output**

```text
LOTO VERIFICATION RECORD - CP-102
Date/Time:            2026-11-03 09:40
Authorized employee:  A. Reyes  (Lock #14)
Qualified person:     M. Santos (voltage test)
Isolation points:     MCC-4C  [LOCKED]   CP-102 CB-1 [LOCKED]
                      DS-7    [LOCKED]   V-12        [LOCKED]
Guard rail pinned:    YES
Meter check (known source before): OK
Voltage test:         L1-L2 0.0 V | L2-L3 0.0 V | L1-L3 0.0 V | L-G 0.0 V
                      TB2 0.0 V   | TB5 0.0 V   | DC bus 0.0 V
Meter check (known source after):  OK
Try-start (HMI + local):  NO MOTION
Air gauge:            0 bar
Result:               ZERO ENERGY STATE VERIFIED
```

### Common Failure Modes

| Failure | Consequence | Prevention |
| --- | --- | --- |
| E-stop or PLC output used as isolation | Unexpected motion from a fault or software change | Always use physical isolation devices |
| Missed foreign voltage source | Shock from a "dead" panel | Label multi-source panels, test all terminals |
| Skipped verification | False sense of safety | Require try-start and absence-of-voltage test on every application |
| Stored energy ignored | Drive shock, dropped load, pneumatic motion | Procedure lists each stored energy source and release step |
| Tag used where a lock was possible | Tag removed or ignored | Use locks as the default, with tags only where locking is infeasible |
| Lock removed by supervisor or peer | Worker exposed | Enforce the documented exceptional removal procedure |
| Remote start through the network | Unexpected startup | Disable remote paths and keep physical isolation |
| Procedure outdated after modification | Hidden energy source | Apply management of change and periodic review |
| Group lockout without personal locks | Worker unaware of status | Require each worker to apply a personal lock to the group device |
| Opening a disconnect under load | Arc flash | Stop the load through normal controls first and use specified PPE |

### Emerging Practices

- **Digital LOTO and permit-to-work software** that assigns isolation points, tracks lock ownership, and attaches procedures to equipment IDs.
- **Smart or electronic locks and lock boxes** with audit trails [Inference: adoption varies widely by industry and site size].
- **Safety-rated lockable isolators with monitored auxiliary contacts** that supply status to the PLC or SCADA as supplementary indication.
- **Integrating OT remote access controls** (access approvals, time-limited sessions, session disconnect) into the LOTO workflow.

**Conclusion**

Effective LOTO for PLC-controlled equipment depends on treating the controller as a source of control, not as a means of isolation. Identify every energy source, including foreign voltage and stored energy, isolate with lockable physical devices, apply personal locks and tags, release or restrain stored energy, verify with both a try-start and a live-dead-live voltage test, and restore equipment through a controlled sequence. Strong documentation, training, periodic inspection, and management of change keep these practices effective as panels and networks evolve.

**Related Topics**

- Establishing an Electrically Safe Work Condition (NFPA 70E Article 120)
- Energized Electrical Work Permits and Justification
- Arc Flash Hazard Analysis and Incident Energy Labels
- Shock and Arc Flash Boundaries and PPE Selection
- Safe Use of Voltage Testers and Multimeters (CAT Ratings, Live-Dead-Live)
- Temporary Protective Grounding
- Safety Relays, Safety PLCs, and Safe Torque Off
- Risk Assessment for Machinery (ISO 12100, ISO 13849-1)
- PLC Power-Up, Restart Behavior, and Retentive Memory Design
- Forcing I/O and Online Edit Safety Practices
- OT Remote Access Control and Cybersecurity
- Drive Commissioning and DC Bus Discharge Procedures
- Management of Change for Control Systems
- Contractor Safety Coordination and Permit-to-Work Systems