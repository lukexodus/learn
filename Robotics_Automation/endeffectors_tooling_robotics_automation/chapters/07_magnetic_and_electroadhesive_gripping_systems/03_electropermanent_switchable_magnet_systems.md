## Electropermanent (Switchable) Magnet Systems

### Overview

Electropermanent magnet (EPM) systems combine attributes of both permanent-magnet and electromagnetic gripping technologies discussed earlier in this chapter — permanent-magnet gripper design and release mechanisms and electromagnetic grippers and residual magnetism control — by using a brief electrical pulse to switch a semi-hard magnetic material between magnetized and demagnetized states, after which the resulting field state persists indefinitely without any continuous current, combining electromagnetic gripping's direct electrical switchability with permanent-magnet gripping's near-zero standby power consumption.

### Underlying Physical Principle

**Key Points**

- Dual-magnet construction: an EPM assembly typically pairs two magnetic materials with different coercivity (resistance to demagnetization) — a "hard" magnetic material (high coercivity, such as NdFeB, which retains its magnetization state essentially permanently under normal conditions) and a "semi-hard" magnetic material (lower coercivity, such as certain aluminum-nickel-cobalt, AlNiCo, formulations or specially processed alloys, which can be repeatedly re-magnetized or demagnetized by a comparatively brief, moderate-strength current pulse through an adjacent coil).
- Pulsed switching mechanism: applying a brief current pulse of one polarity through the coil surrounding the semi-hard material magnetizes it in alignment with the fixed hard magnet, placing the combined assembly in an "on" state where the two materials' fields reinforce each other and project outward through the working face; applying a pulse of the opposite polarity reverses the semi-hard material's magnetization, placing it in opposition to the hard magnet's fixed field, causing the two fields to largely cancel within the assembly and resulting in an "off" state with minimal external field — conceptually similar in outcome to the internal flux redirection achieved by a permanent-magnet gripper's mechanical rotation mechanism, but achieved here through the semi-hard material's own re-magnetization rather than physical movement of magnet components.
- No continuous current requirement: because both the "on" and "off" states are stable, self-sustaining magnetic configurations once the switching pulse is complete, an EPM system requires electrical energy only during the brief switching transition itself — typically on the order of milliseconds to a fraction of a second — rather than continuously throughout the hold, as an electromagnetic gripper requires; this is the core efficiency advantage EPM technology offers relative to conventional electromagnetic gripping, discussed further under trade-offs among speed, force density, precision, and energy consumption for actuation technologies generally.
- No moving mechanical parts: unlike a permanent-magnet gripper's rotating internal magnet assembly, which requires mechanical rotation driven by a pneumatic actuator, electric motor, or manual lever, an EPM system achieves its on/off switching entirely through the semi-hard material's magnetic state change, with no mechanically moving components required for the switching function itself — offering a potential reliability and wear-life advantage over a mechanically switched permanent-magnet design, since there are no rotating bearings, seals, or mechanical linkages subject to wear in the switching mechanism itself. [Inference: the overall reliability comparison between EPM and mechanically switched permanent-magnet designs depends on the specific implementations being compared, since EPM systems introduce their own potential failure modes (coil winding integrity, pulse driver electronics) in place of the mechanical wear modes they avoid.]

### Switching Circuit and Control Requirements

**Key Points**

- Pulsed current driver: unlike an electromagnetic gripper's continuous DC supply, an EPM system requires a pulsed current driver circuit capable of delivering a brief but comparatively high-current pulse of controlled polarity and duration to achieve reliable switching of the semi-hard material, representing a different (and for the brief pulse duration, potentially higher peak current) power electronics requirement than a standard continuous-holding electromagnetic coil driver.
- Polarity control for on/off switching: the driver circuit must be capable of reversing pulse polarity to switch between the "on" and "off" states, typically implemented through an H-bridge or similar polarity-reversing power electronics topology, adding some circuit complexity relative to a simple single-polarity electromagnetic holding coil.
- State verification: because the EPM's magnetic state is not directly and continuously observable from the coil current (as it might be, in principle, for a continuously energized electromagnet, where the presence of holding current directly confirms the intended "on" state), many EPM gripper implementations incorporate a separate means of verifying the actual achieved magnetic state — such as a Hall-effect sensor monitoring the working face field strength — to confirm the switching pulse successfully achieved the intended on or off state before the robot proceeds with a pick or release motion, paralleling the grip-verification principles discussed under vacuum switches, sensors, and grip-verification logic for vacuum end-effectors. [Inference: the specific necessity and configuration of state-verification sensing depends on the application's risk tolerance for an undetected failed switching event, and simpler EPM implementations may rely on validated, repeatable pulse parameters without per-cycle field verification.]

### Comparative Field-State Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Electropermanent Magnet: On and Off States via Pulsed Switching (svg_diagram)</text>


<text x="150" y="55" text-anchor="middle" font-size="13" font-weight="bold">"On" — Fields Aligned</text>

<rect x="80" y="80" width="140" height="50" fill="#eee" stroke="#333" stroke-width="2" />

<rect x="90" y="90" width="55" height="30" fill="#c00" stroke="#333" />

<text x="117" y="110" text-anchor="middle" font-size="8" fill="#fff">Hard (NdFeB)</text>

<rect x="150" y="90" width="55" height="30" fill="#c66" stroke="#333" />

<text x="177" y="110" text-anchor="middle" font-size="8" fill="#fff">Semi-hard (aligned)</text>

<path d="M105,130 Q150,160 195,130" fill="none" stroke="#0a0" stroke-width="2" marker-end="url(#fluxArrowOn)" />

<rect x="80" y="180" width="140" height="15" fill="#888" stroke="#333" />

<text x="150" y="210" text-anchor="middle" font-size="9">Part attracted</text>

<text x="150" y="230" text-anchor="middle" font-size="8">Brief "on" pulse applied; state persists with no current</text>



<text x="480" y="55" text-anchor="middle" font-size="13" font-weight="bold">"Off" — Fields Opposed</text>

<rect x="410" y="80" width="140" height="50" fill="#eee" stroke="#333" stroke-width="2" />

<rect x="420" y="90" width="55" height="30" fill="#c00" stroke="#333" />

<text x="447" y="110" text-anchor="middle" font-size="8" fill="#fff">Hard (NdFeB)</text>

<rect x="480" y="90" width="55" height="30" fill="#66c" stroke="#333" />

<text x="507" y="110" text-anchor="middle" font-size="8" fill="#fff">Semi-hard (reversed)</text>

<path d="M435,90 Q475,60 515,90" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="3,2" />

<rect x="410" y="180" width="140" height="15" fill="#888" stroke="#333" />

<text x="480" y="210" text-anchor="middle" font-size="9">Part released</text>

<text x="480" y="230" text-anchor="middle" font-size="8">Brief "off" pulse applied; state persists with no current</text>

</svg>

### Comparison Across Magnetic Gripping Technologies

| Attribute | Electropermanent (EPM) | Permanent-Magnet (Mechanically Switched) | Electromagnetic |
| --- | --- | --- | --- |
| Switching input | Brief electrical pulse | Mechanical rotation (pneumatic/motor/manual) | Continuous current on/off |
| Standby power (either state) | Near-zero | Near-zero | Continuous (holding state only) |
| Moving parts for switching | None | Yes (rotating internal assembly) | None |
| Power-loss behavior | Retains last commanded state (on or off) | Retains last mechanical position | Fails to released (off) state |
| Residual magnetism concern | Present in part, similar to other magnetic technologies | Present (fringing field/stiction) | Present; often requires active demagnetization |
| Relative maturity/commercial availability | Emerging/specialized | Well-established | Well-established |

### Application Fit Considerations

**Key Points**

- Power-loss retention behavior: because an EPM system retains whatever state (on or off) it was last switched to, independent of continuous power, an EPM gripper holding a part when facility power is lost will continue holding that part through the power interruption — a materially different and, for many applications, more desirable fail-safe behavior than a conventional electromagnetic gripper, which will release its part upon power loss since the field depends on continuous current; this makes EPM technology relevant to the normally open versus normally closed fail-safe design considerations discussed for mechanical grippers, translated into the magnetic gripping domain.
- Energy efficiency for high-duty-cycle holding: applications involving long hold durations (a part held for an extended process step, or a gripper serving as a temporary fixture) benefit most from EPM technology's near-zero standby power characteristic relative to an electromagnetic gripper's continuous power draw over the same hold duration, aligning with the general energy-consumption trade-off principles discussed under trade-offs among speed, force density, precision, and energy consumption.
- Cycle rate and pulse-driver duty considerations: while EPM switching pulses themselves are brief, very high cycle-rate applications should evaluate the pulse driver electronics' duty cycle and thermal capability, since the peak current pulse magnitude, though brief, still generates transient heating in the driver circuit that scales with switching frequency. [Inference: the specific cycle-rate limit for a given EPM gripper and driver combination is manufacturer- and design-specific and should be confirmed against the product's rated switching frequency rather than assumed to be unlimited given the brief individual pulse duration.]
- Application maturity and availability: EPM technology, while demonstrated and commercially available in specific product lines (particularly in robotics research, modular robotics, and certain specialized industrial applications), is generally less ubiquitous in mainstream industrial gripper catalogs than conventional permanent-magnet or electromagnetic designs, and availability of a suitable off-the-shelf EPM gripper for a specific force range and form factor should be confirmed against current supplier offerings for a given application. [Inference: this technology's commercial landscape may evolve, and current product availability should be verified through direct supplier research rather than assumed static.]

### Selection Workflow

**Decision Flow (Mermaid)**

```mermaid
flowchart TD
    A[Ferromagnetic part; magnetic gripping technology under consideration] --> B{Must retain state through a power interruption?}
    B -->|Yes| C{Mechanical switching moving parts acceptable?}
    C -->|Yes| D[Permanent-magnet gripper, mechanically switched]
    C -->|No, prefer no moving switching parts| E[Electropermanent magnet system]
    B -->|No, fail-to-release acceptable/desired on power loss| F[Electromagnetic gripper]
    E --> G{High cycle-rate switching required?}
    G -->|Yes| H[Verify pulse driver duty cycle and thermal rating against required cycle rate]
    G -->|No| I[Standard EPM switching sufficient]
```

### Worked Example

**Example**

A modular fixturing system for a low-volume, high-mix machining cell needs to serve as temporary work-holding for ferromagnetic steel fixture plates, where the fixture must remain rigidly clamped in place throughout a multi-hour machining operation, must not release if facility power is briefly interrupted during that operation (which would risk a scrapped in-process part or a machine collision), and is switched on/off relatively infrequently (a few times per shift as fixtures are changed) such that mechanical switching wear is not a significant concern, but minimizing continuous energy draw over the multi-hour hold is a priority given the facility's energy-cost-reduction initiative.

An electropermanent magnet fixturing system is selected over a conventional electromagnetic design specifically because the multi-hour hold duration would otherwise require continuous coil current draw for the entire machining operation under an electromagnetic approach, representing a meaningful and avoidable energy cost given the facility's stated priority; the EPM system's near-zero standby power during the hold directly addresses this concern. The EPM's power-loss state-retention behavior also directly satisfies the requirement that the fixture must not release during a brief power interruption mid-operation, a requirement a conventional electromagnetic design could not meet without a separate uninterruptible power supply or backup holding mechanism. A mechanically switched permanent-magnet design was also considered and would have satisfied the same power-loss retention requirement, but the EPM approach was preferred given the facility's interest in minimizing moving mechanical parts subject to long-term wear in the fixturing system. [Inference: this represents a reasonable technology selection given the stated priorities; a facility placing less emphasis on avoiding mechanical wear points, or lacking ready access to a suitable off-the-shelf EPM product for this specific force and form-factor requirement, might reasonably select the mechanically switched permanent-magnet alternative instead, since both technologies satisfy the core power-loss retention requirement.]

**Conclusion**

Electropermanent magnet systems occupy a distinct position among the magnetic gripping technologies covered in this chapter, combining electromagnetic gripping's direct electrical switchability with permanent-magnet gripping's near-zero standby power consumption and power-loss state retention, achieved through a pulsed re-magnetization of a semi-hard magnetic material rather than continuous coil current or mechanical field-redirection. This combination makes EPM technology particularly well suited to applications involving long hold durations, a requirement to retain magnetic state through a power interruption, and a preference for avoiding mechanically moving switching components, though its comparatively specialized commercial availability and the added complexity of pulsed, polarity-reversing driver electronics are practical considerations weighed against these advantages.

**Related Topics**

- Semi-hard magnetic alloy metallurgy (AlNiCo and related formulations) for electropermanent applications
- H-bridge and polarity-reversing pulse driver circuit design for magnetic switching systems
- Hall-effect sensing for magnetic field-state verification in switchable magnet applications
- Modular robotic fixturing and reconfigurable work-holding system design
- Energy consumption comparison across magnetic gripping technologies for long-duration holding applications
- Emerging and research-stage electropermanent magnet product development in robotics