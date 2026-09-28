## Emergency Stop Circuit Design


### Overview

An emergency stop (E-stop) circuit is a hardwired and/or safety-PLC-monitored safety function that allows an operator to immediately halt hazardous machine motion or process action by direct manual activation. E-stop design draws on the safety PLC and safety-rated I/O concepts covered previously, applied specifically to the most common and universally required machine safety function.

### Fundamental Design Principles

**Key Points**

- **Positive opening (direct opening action)**: E-stop pushbuttons are designed so that the mechanical action of pressing the button directly and positively forces the electrical contacts open, rather than relying on a spring or other indirect mechanism that could fail to open the contacts even if the button is pressed.
- **Mushroom-head, palm-operated actuator**: The large, easily-struck mushroom-head design allows rapid activation without precise aim, including activation by palm, forearm, or body under panic conditions.
- **Latching (maintained) action**: E-stop pushbuttons latch in the pressed position once activated and require a deliberate manual action (typically a twist or pull) to reset — this prevents the machine from automatically resuming simply because the button was momentarily released.
- **Normally-closed (NC) contacts**: E-stop circuits use normally-closed contacts so that the safety circuit is broken (fail-safe) both when the button is pressed and when the wiring is cut or a wire falls out of a terminal — this is the same de-energize-to-trip philosophy introduced under safety PLCs.

### Basic Hardwired E-Stop Circuit

```mermaid
flowchart LR
    PS[Power Supply] --> EStop1[E-Stop 1 NC Contact]
    EStop1 --> EStop2[E-Stop 2 NC Contact]
    EStop2 --> Guard[Safety Guard Switch NC]
    Guard --> SafetyRelay[Safety Relay Coil]
    SafetyRelay --> Return[Return to Power Supply]
    SafetyRelay -.controls.-> Contactor[Main Contactor]
    Contactor -.switches.-> Motor[Motor Power]
```

**Key Points**

- Multiple E-stop stations (and often guard interlock switches) are wired in series in the safety circuit, so that any single E-stop activation, at any station, breaks the entire safety circuit and de-energizes the safety relay.
- The safety relay (or safety PLC safety output) controls the main power contactor(s) supplying the hazardous equipment — when the safety circuit opens, the safety relay de-energizes, which in turn opens the main contactor and removes power from the machine.
- [Inference] Wiring E-stops in series rather than in parallel is a direct consequence of the normally-closed, fail-safe design principle: a series string of NC contacts is broken (safe state achieved) by either a button press or a wiring fault at any point in the chain, which would not be true of a parallel arrangement of NC contacts.

### Dual-Channel (Redundant Contact) Wiring

As introduced under safety-rated I/O, E-stop pushbuttons typically use two independent, mechanically-linked contact sets wired into two separate channels, allowing detection of a single-channel wiring fault.

```mermaid
flowchart LR
    EStopButton[E-Stop Pushbutton
dual contact block] --> Ch1Path[Channel 1 Wiring]
    EStopButton --> Ch2Path[Channel 2 Wiring]
    Ch1Path --> SafetyModule[Safety Relay / Safety PLC Input]
    Ch2Path --> SafetyModule
    SafetyModule -.discrepancy check.-> FaultDetect[Cross-Fault Detection]
```

**Key Points**

- If the two channels disagree beyond a short tolerance window (as covered under safety-rated I/O discrepancy checking), the safety module treats this as a detected fault and forces the safe state, rather than continuing to run based on the single "good" channel.
- Dual-channel wiring specifically protects against a single-fault condition, such as a short circuit to a nearby power conductor that could otherwise cause a single-channel NC contact circuit to appear falsely closed (masking an actual E-stop activation) — a well-known failure mode that dual-channel, cross-monitored circuits are specifically designed to detect.

### Safety Relay-Based E-Stop Circuits

**Key Points**

- A **safety relay module** (a purpose-built, certified device distinct from a general-purpose relay) implements the E-stop monitoring, dual-channel discrepancy checking, and reset logic in a single certified component, often used for simpler machines that do not otherwise require a full safety PLC.
- Safety relays commonly provide multiple redundant output contacts (often force-guided/mechanically-linked relay contacts, where a welded contact on one pole is designed to prevent the corresponding normally-closed monitoring contact from closing, allowing the fault to be detected) to drive multiple independent contactors for the hazardous power circuit.
- **Reset circuit**: A separate reset pushbutton (distinct from the E-stop itself) is typically required to re-energize the safety relay after an E-stop event and after the E-stop button has been physically reset (twisted/pulled out) — this enforces a deliberate operator action before the machine can resume, rather than an automatic restart.

```mermaid
flowchart TD
    A[E-Stop Pressed] --> B[Safety Relay De-energizes]
    B --> C[Contactors Open, Power Removed]
    C --> D[Operator Physically Resets E-Stop Button]
    D --> E[Operator Presses Separate Reset Pushbutton]
    E --> F[Safety Relay Re-energizes]
    F --> G[Contactors Close, Power Restored]
```

### Safety PLC-Based E-Stop Monitoring

**Key Points**

- In larger or more complex installations, E-stop stations are wired as dual-channel safety inputs directly into a safety PLC (rather than a standalone safety relay), where the discrepancy checking, categorization of the safety function, and reset logic are implemented in certified safety PLC logic.
- This approach allows a single safety PLC to monitor many E-stop stations, guard interlocks, and light curtains across a larger machine or process area, with each safety function's logic implemented in the certified programming environment described under safety PLCs.
- [Inference] Using a safety PLC rather than discrete safety relays becomes more practical as the number of safety devices grows, since a safety relay-based approach generally requires proportionally more discrete hardware and wiring as additional safety functions are added, whereas a safety PLC can absorb additional safety functions largely through additional certified logic and I/O points on shared infrastructure.

### Reset Requirements: Manual vs. Automatic

**Key Points**

- **Manual (monitored) reset**: Requires a deliberate, separate operator action (a distinct reset pushbutton, positioned so the operator can visually confirm the area is clear) before the safety function can be reset — this is the standard, more conservative practice for most E-stop applications.
- **Automatic reset**: The safety function resets automatically once the hazard condition clears (e.g., the E-stop button is released/reset) without requiring a separate reset action — this is generally reserved for lower-risk applications where inadvertent or unattended restart does not present a significant hazard.
- [Inference] Standards bodies and machine safety guidelines generally favor monitored manual reset for E-stop functions specifically because an unattended automatic restart following an E-stop event could re-energize a machine while a person remains in a hazardous area, which the manual reset requirement is specifically intended to prevent by requiring deliberate operator confirmation.

### Category of Safety Function (ISO 13849-1 Context)

**Key Points**

- Machine safety standards (notably ISO 13849-1, which addresses safety-related parts of control systems) define **Categories** (B, 1, 2, 3, 4) describing the structure and fault-tolerance of a safety function's circuit, closely paralleling but distinct from the SIL/IEC 61508 framework covered under safety PLCs.
- Category 3 and Category 4 circuits require redundancy (dual-channel architecture) so that a single fault does not lead to loss of the safety function — this is the standards-based justification for the dual-channel wiring pattern described above.
- [Inference] The specific category and corresponding Performance Level (PL) required for a given E-stop application depends on a formal risk assessment of the specific machine and hazard, rather than being a fixed universal requirement — higher-risk machinery generally requires higher categories/performance levels, following the same risk-graded logic seen in SIL determination for process safety functions.

### Integration with the Broader Safety System

**Key Points**

- An E-stop function is typically only one of several safety functions monitored by a shared safety relay or safety PLC, alongside guard interlocks, light curtains, and other protective devices, all following the same series-wired, normally-closed, fail-safe principles.
- [Inference] Because E-stop circuits are usually integrated into the same safety infrastructure as other protective devices, a comprehensive E-stop design is generally documented and verified as part of the overall machine safety function analysis, rather than treated as an isolated circuit independent of the rest of the safety system.

### Practical Example: Safety PLC Dual-Channel E-Stop Logic (Pseudocode)

```text
// Simplified dual-channel E-stop monitoring in safety PLC logic
IF EStop_Ch1 = TRUE AND EStop_Ch2 = TRUE THEN
    // Both channels indicate "not pressed" (NC circuit intact)
    IF Discrepancy_Timer.Elapsed <= Max_Discrepancy_Time THEN
        EStop_Healthy := TRUE;
    ELSE
        EStop_Fault := TRUE;  // Channels disagreed too long
        EStop_Healthy := FALSE;
    END_IF;
ELSE
    // At least one channel indicates pressed/broken circuit
    EStop_Healthy := FALSE;
    Safe_State_Output := FALSE;  // De-energize to trip
END_IF;

IF NOT EStop_Healthy THEN
    Safe_State_Output := FALSE;
    Reset_Required := TRUE;
END_IF;

IF Reset_Required AND EStop_Healthy AND Reset_Pushbutton_Pressed THEN
    Safe_State_Output := TRUE;
    Reset_Required := FALSE;
END_IF;
```

### Common Design Errors

**Key Points**

- Wiring E-stop contacts in a normally-open (NO) configuration defeats the fail-safe principle, since a broken wire or loose terminal would not be detected as a fault and the circuit would falsely appear as "not activated."
- Omitting the separate, deliberate reset pushbutton (relying instead on the E-stop's own mechanical reset to also restart the machine) removes the operator's opportunity to visually confirm the hazard area is clear before restart.
- [Inference] Bypassing or "jumpering out" an E-stop circuit during troubleshooting, even temporarily, defeats the entire safety function for as long as the jumper remains in place, and is generally addressed through formal lockout/tagout and management-of-change procedures rather than being left to informal technician discretion.

**Next Steps**

- ISO 13849-1 Categories and Performance Levels in detail
- Guard interlock switches and light curtain integration alongside E-stop circuits
- Safety relay module selection and force-guided contact principles
- Lockout/tagout (LOTO) procedures and their relationship to safety circuit bypass
- Risk assessment methodologies for determining required safety function category/SIL