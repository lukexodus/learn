## Logic Valve Functions: AND, OR, NOT, Memory


### Overview

Fluid power logic elements implement basic Boolean-style control functions — AND, OR, NOT, and memory (latching/holding) — using purely pneumatic or hydraulic components rather than electronic circuitry. These functions allow fluid power circuits to make simple control decisions (e.g., "proceed only if both conditions are met," "respond to either signal," "invert a signal," "remember a state until reset") entirely within the fluid domain, historically important before widespread PLC adoption and still relevant in applications requiring intrinsically safe, explosion-proof, or purely fluid-based control logic.

---

### AND Function

**Key Points**

- An AND function produces an output signal only when **both** (or all) of its input signals are present simultaneously — analogous to an electrical AND gate.
- Implemented in pneumatics/hydraulics using a **dual-pressure valve** (also called an AND valve or "double pressure" valve): a two-inlet, one-outlet device where the outlet is pressurized only if pressure is present at both inlets; if either inlet lacks pressure, the outlet remains unpressurized (typically implemented via a shuttling element that must be pushed fully through by one signal and then blocked/passed by the second, or via two poppets in series requiring both to be actuated).
- Common application: **two-hand control safety circuits**, where a machine function (e.g., a press stroke) should only proceed if the operator's both hands are simultaneously actuating two separate palm buttons or valves — refresher, this relates to shuttle valves' pneumatic OR-logic two-hand control mention, but AND logic is what actually enforces the safety requirement that both hands (not just either hand) must be engaged, an important distinction for the safety function itself.
- Also used generally wherever a circuit function should only proceed when two independent conditions or signals are simultaneously satisfied (e.g., a guard door closed AND a start button pressed).

```mermaid
flowchart TD
    InputA[Input Signal A] --> AND[AND Logic Valve]
    InputB[Input Signal B] --> AND
    AND -->|Only if BOTH A and B Present| Output[Output Signal]
```

---

### OR Function

**Key Points**

- An OR function produces an output signal when **either** (or any) of its input signals is present — analogous to an electrical OR gate.
- Refresher: shuttle valves are the standard fluid power implementation of OR logic, automatically connecting the outlet to whichever inlet currently has pressure (or the higher of the two, if both are present), providing exactly this either/or signal-passing behavior without requiring any additional logic element.
- Common applications include allowing a function to be triggered from either of two independent control stations, or combining multiple possible trigger conditions (e.g., a safety stop that should activate if either of two separate emergency signals is received) into a single downstream action.

---

### NOT Function (Signal Inversion)

**Key Points**

- A NOT function inverts a signal: when the input signal is present (pressurized), the output is absent (unpressurized/vented); when the input is absent, the output is present (pressurized from a separate supply) — analogous to an electrical NOT gate/inverter.
- Implemented using a **normally-open, pilot-to-close valve** configuration: a 3-way valve arrangement where, in the absence of a pilot (input) signal, a separate supply pressure passes through to the output; when the pilot (input) signal is applied, it shifts the valve to block that supply and instead vent the output — producing the inverted relationship between input and output.
- Common applications: converting a "signal present = stop" condition into a "signal present = run" condition (or vice versa) to match the required logic of a downstream device; implementing fail-safe logic where the absence of an expected signal (e.g., due to a line break or sensor failure) results in a defined safe output state rather than an undefined or unsafe one.

```mermaid
flowchart TD
    Supply[Separate Supply Pressure] --> NOTValve[NOT Logic Valve]
    Input[Input Signal] -->|Pilot Signal| NOTValve
    NOTValve -->|Input Absent: Output = Supply Present| OutputHigh[Output Pressurized]
    NOTValve -->|Input Present: Output = Vented| OutputLow[Output Unpressurized]
```

---

### Memory (Latching/Flip-Flop) Function

**Key Points**

- A memory function retains ("remembers") an output state after the triggering input signal has been removed, continuing to hold that output state until a separate reset (or opposing set) signal is received — analogous to an electrical latch or flip-flop circuit.
- Implemented using a **bistable pneumatic/hydraulic valve** (commonly a double-pilot-operated 3-way or 4-way valve, mechanically similar in principle to a double-solenoid directional valve but pilot-actuated rather than electrically actuated): a momentary "set" pilot signal shifts the valve to one position, where it remains (held by detent or by the valve's own bistable spool geometry) even after the set signal is removed, until a separate momentary "reset" pilot signal shifts it back.
- Common applications: implementing a "start" function that should remain active after a momentary start-button pilot signal is released, until a separate "stop" pilot signal is received; sequencing circuits requiring a state to be remembered across multiple steps of a process without requiring continuous signal presence from the originating trigger.
- This bistable behavior distinguishes a memory valve from a standard spring-return valve, refresher: actuation methods discussion noted that most solenoid and pilot valves use a spring to return to a default position when the signal is removed — a memory/latching valve specifically does NOT spring-return, instead holding its last-commanded position until actively reset.

```mermaid
flowchart LR
    SetSignal[Momentary Set Pilot Signal] --> Memory[Bistable Memory Valve]
    Memory -->|Latches and Holds| OutputA[Output State A - Persists After Signal Removed]
    ResetSignal[Momentary Reset Pilot Signal] --> Memory
    Memory -->|Latches and Holds| OutputB[Output State B - Persists Until Next Set]
```

---

### Combining Logic Functions

**Key Points**

- Complex fluid power control sequences can be built by combining multiple AND, OR, NOT, and memory elements in series and parallel, similarly to how electronic logic gates are combined to build more complex digital logic circuits — this was historically the basis for purely pneumatic sequencing controllers before PLCs became dominant.
- Cascaded shuttle valves (refresher: shuttle valves topic) are themselves an example of combining multiple OR functions to handle more than two input signals; similarly, multiple AND valves can be cascaded to require three or more simultaneous conditions.
- [Inference] Modern practice generally favors electronic PLC-based logic for complex sequencing due to superior flexibility, diagnostics, and ease of modification, reserving purely fluid-based logic elements for applications with specific requirements (intrinsic safety, explosion-proof environments, simplicity/reliability in harsh conditions, or direct safety-critical functions like two-hand AND-logic controls) where fluid-only logic offers a specific advantage over electronic alternatives.

---

### Comparative Summary

| Function | Behavior | Common Fluid Power Implementation | Typical Application |
| --- | --- | --- | --- |
| AND | Output only if all inputs present | Dual-pressure (AND) valve | Two-hand safety controls, multi-condition interlocks |
| OR | Output if any input present | Shuttle valve | Multi-station control, either-input triggering |
| NOT | Output inverted relative to input | Pilot-to-close 3-way valve arrangement | Signal inversion, fail-safe logic |
| Memory | Output latches until reset | Double-pilot bistable valve | Start/stop latching, sequence state holding |

---

### Applications in Safety Circuits

**Key Points**

- AND logic is fundamental to certain machine safety functions, most notably two-hand control circuits, where genuine simultaneous actuation of two separate controls (not merely either one) is required to prevent an operator from having a hand in a hazardous area during a machine cycle.
- NOT logic supports fail-safe design by allowing a circuit to be configured so that loss of an expected signal (e.g., due to component failure) results in a defined, safe default output condition rather than an ambiguous or unsafe one.
- [Inference] Given the safety-critical nature of many logic-based control applications (particularly two-hand controls and other interlocks), circuit design should be verified against applicable machine safety standards and, where required, validated by qualified safety engineering review, rather than relying solely on general logic-function component selection.

---

### Selection Considerations

**Key Points**

- Applications requiring simple, reliable, purely fluid-based control logic — particularly in intrinsically safe, explosion-proof, or PLC-free environments — are well suited to combinations of these basic logic valve types.
- Safety-critical interlocks (especially two-hand AND-logic controls) should be selected and validated against applicable machine safety standards, given the direct safety implications of correct logic function implementation.
- For complex, multi-step sequencing logic, modern practice generally favors PLC-based electronic control over extensive chains of fluid logic elements, reserving fluid logic for the specific functions (safety interlocks, simple state latching, basic signal combination) where it remains the more appropriate or required solution.

---

**Related Topics**

- Shuttle valves
- Actuation methods: manual, mechanical, solenoid, pilot
- Two-hand control and machine safety interlock design standards
- PLC-based sequencing and electronic control integration
- Pilot operated check valves
- Sequence valves