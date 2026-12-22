## Emergency Stop Functions and Stop Categories


### Purpose and Scope

An **emergency stop (E-stop) function** is a complementary protective measure, not a primary safeguard. It is intended to avert or reduce existing or impending hazards to persons, damage to machinery, or damage to work in progress. It is initiated by a single human action and must override all other functions and operating modes of the machine.

A **stop category** (0, 1, 2) is a classification from IEC 60204-1 that describes *how* a machine stops: whether power to the actuators is removed immediately, removed after a controlled deceleration, or kept available. Stop categories are unrelated to the safety categories (B, 1, 2, 3, 4) of ISO 13849-1. Safety categories describe the structure and fault behavior of a control system, while stop categories describe the shutdown behavior of the machine.

In PLC-based systems, these topics determine:

- How an E-stop device is wired and evaluated (hardwired safety relay, safety PLC, or safe fieldbus).
- Which shutdown behavior (immediate power removal or controlled ramp-down) each hazard requires.
- How the stop function interacts with drives (Safe Torque Off, Safe Stop 1, Safe Stop 2), brakes, hydraulics, and pneumatics.
- How restart is prevented after the stop.

**Key Points**

- An E-stop is a complementary measure. It never replaces guarding, interlocks, or other protective devices.
- Only stop categories 0 and 1 are permitted for emergency stop. Stop category 2 is not allowed for E-stop.
- Stop categories describe behavior. Safety categories (B–4) and Performance Level (PL) describe reliability and structure. A complete E-stop design needs both.
- Releasing the E-stop actuator must not restart the machine. A separate, deliberate reset is required.

---

### Standards Landscape

| Standard | Relevance to E-Stop and Stop Categories |
| --- | --- |
| IEC 60204-1 (EN 60204-1) | Defines stop categories 0, 1, 2; E-stop and emergency switching-off requirements; colors and markings of actuators |
| ISO 13850 | Design principles of the emergency stop function: actuator, stop behavior, reset, placement |
| ISO 13849-1 | Safety categories and PL for the safety-related parts of the E-stop control chain |
| IEC 62061 | SIL-based alternative for the same safety function |
| IEC 60947-5-5 | Electrical emergency stop device with mechanical latching function |
| IEC 60947-5-1 | Electromechanical control circuit devices, including direct opening action of contacts |
| IEC 61800-5-2 | Safe drive functions: STO, SS1, SS2, SOS, SLS, and others |
| ISO 12100 | Risk assessment and risk reduction, including the place of complementary measures |
| IEC 60204-1 clause 9 | Control circuit functions and restart behavior |

Verify the current edition and harmonization status of each standard before relying on it for conformity.

---

### Foundational Concepts Refresher

**Performance Level (PL)** is a discrete level (a to e) that describes how well a safety function performs under foreseeable conditions. The required level (PLr) comes from a risk assessment. For E-stop, a commonly used reference is PL c to PL d depending on severity, exposure, and avoidance possibility, but the value must always come from the machine's own risk assessment.

**Safety category (B, 1, 2, 3, 4)** is a structural classification from ISO 13849-1. A typical dual-channel E-stop circuit with monitored outputs reaches Category 3 or 4.

**Safe Torque Off (STO)** is a drive function that removes the energy supplying torque to the motor, so the drive cannot generate motion. It corresponds to a stop category 0 type of stop.

**Safe Stop 1 (SS1)** is a drive function that brings the motor to a controlled stop (monitored deceleration or a ramp), then triggers STO. It corresponds to a stop category 1 type of stop.

---

### Stop Categories per IEC 60204-1

| Stop Category | Name | Behavior | Typical Use |
| --- | --- | --- | --- |
| 0 | Uncontrolled stop | Immediate removal of power to the machine actuators | Small drives with low coast-down hazard, pneumatic dump valves, systems where immediate de-energization is the safest state |
| 1 | Controlled stop, power removed at end | Power is available to the actuators to achieve the stop, then power is removed when standstill is reached | Large inertia drives, machines where abrupt power loss would be more dangerous than a controlled ramp |
| 2 | Controlled stop, power remains | Power remains available to the actuators after standstill | Normal functional stops, pause functions, safe operational stop type behavior |

**Key rule:** the stop category chosen must be based on the risk assessment and the machine's functional requirements.

#### Stop Category 0

- All power to the machine actuators is removed immediately, for example by opening the contactors that supply the drives.
- The stop is "uncontrolled" because the motion decays under friction, gravity, or inertia, and the stopping time is not actively managed.
- Mechanical brakes that engage on power loss (spring-applied, power-off brakes) are commonly used together with it.
- A hazard assessment must confirm that the coast-down time and distance are acceptable.

#### Stop Category 1

- Power is kept available so that the machine can decelerate in a controlled way (for example a drive deceleration ramp or a regenerative brake), and power is then removed once standstill is reached or after a defined time.
- The power-removal step must be reliable even if the controlled stop fails, so it is usually implemented with a **time-delayed output** (a safety relay with delayed contacts, or an SS1 function in a drive with time-based or ramp-monitored STO).
- The delay must be shorter than the time within which the hazard becomes unacceptable and longer than the worst-case stopping time.

$$t_{delay} \ge t_{stop,max} + t_{margin}$$

where $t_{stop,max}$ is the longest measured stopping time under worst-case load and $t_{margin}$ is an added safety allowance.

#### Stop Category 2

- The machine stops under control, and power stays available to the actuators (for example a servo holding position under torque).
- It is used for ordinary stops, pause states, and Safe Operating Stop (SOS) type behavior.
- It is **not** acceptable as an emergency stop, because a fault in the powered state could allow unexpected motion.

**Comparison of Stop Behavior**

| Property | Category 0 | Category 1 | Category 2 |
| --- | --- | --- | --- |
| Power during stop | Removed at once | Available until standstill | Available throughout |
| Stop time | Depends on inertia and friction | Controlled by ramp or brake | Controlled |
| Allowed for E-stop | Yes | Yes | No |
| Typical drive function | STO | SS1 | SS2 / SOS |
| Typical mechanical hardware | Brake on power loss | Delayed contactor release | Servo hold |

---

### Emergency Stop versus Emergency Switching-Off

IEC 60204-1 distinguishes two related but different functions.

| Function | Purpose | Action | Allowed Stop Categories |
| --- | --- | --- | --- |
| Emergency stop | Stop a hazardous movement or process | Stops motion (and may remove power from actuators) | 0 or 1 |
| Emergency switching-off | Remove an electrical hazard (electric shock, fire from electrical causes) | Disconnects the electrical supply by switching it off | Switching off by electromechanical means (equivalent to category 0), or stop category 1 where the hazard requires a controlled stop before disconnection |

An E-stop does not necessarily remove all electrical energy. Hazards from stored energy, residual voltage, or live parts require separate measures such as discharge, lockout, or emergency switching-off.

**Key rule:** if the hazard is electric shock or electrically caused fire, use emergency switching-off. If the hazard is mechanical motion, use emergency stop.

---

### Requirements for the Emergency Stop Function

The E-stop function, as defined in ISO 13850 and IEC 60204-1, must meet the following requirements.

#### Functional Requirements

- **Priority:** the function takes precedence over all other functions and operating modes, in every mode (automatic, manual, setup, maintenance).
- **Stop behavior:** bring the hazardous motion to a stop in the shortest time possible, without creating additional hazards, and without needing other actions.
- **No dependency on software state:** the stop must work even if the standard PLC program has crashed or the HMI is frozen.
- **Latching:** once actuated, the E-stop device must remain in the actuated state (mechanical latching) until it is manually released.
- **Reset behavior:** releasing the actuator must not restart the machine. A separate, manual reset must be performed after the device is released, and the reset alone must not restart the machine. A new start command is required.
- **Supply of stop commands:** when the stop command is removed (device released), no restart occurs. Restart must be a separate intentional action.
- **Single action:** one human action (pushing the button, pulling the rope) must trigger the function.
- **Power-loss behavior:** loss of the supply to the E-stop circuit must put the machine in the stopped state (fail-safe, de-energize-to-trip).

#### Actuator Requirements

| Property | Requirement |
| --- | --- |
| Color | Red actuator |
| Background | Yellow background behind the actuator |
| Shape | Mushroom head pushbutton, pull cord, pedal with a guard, or handle |
| Latching | Mechanical latching required (IEC 60947-5-5) |
| Contacts | Direct opening action (positive opening) of NC contacts |
| Location | Within easy reach at every operator position and at other places where an emergency can occur |
| Accessibility | Unobstructed, identifiable, and quickly accessible |

**Direct opening action** means that the contacts are forced apart by the actuator through non-resilient parts (no springs in the force path), so a welded contact can still be opened by pushing the button. This is a well-tried principle for single-channel use and one reason why E-stop buttons use it.

#### Types of E-Stop Devices

- Pushbutton (mushroom head), the most common
- Pull-wire (rope) switch for long conveyors and extended machines
- Wireless or portable device: allowed only with a defined safe connection, a loss-of-connection stop, and a means to prevent the confusion of several devices. [Inference] Wireless E-stops require special attention to latency and link-loss behavior, so consult the manufacturer's safety manual.
- Pendant or enabling-device station with integrated E-stop

#### Placement Guidelines

- At every operator station and control panel.
- At access points where an operator may enter and might need to stop the machine.
- Along long conveyors or lines at distances that let an operator reach one quickly.
- Not placed where accidental actuation is likely.
- Not used as a normal stop or as a replacement for a guard.

---

### Interaction With Stop Behavior of Drives and Actuators

The stop category chosen for the machine must be implemented by the real actuators.

| Actuator | Category 0 Implementation | Category 1 Implementation |
| --- | --- | --- |
| AC induction or servo drive | STO via safety input (two channels) | SS1 with monitored ramp, then STO |
| Contactor-fed motor | Open the line contactors | Brake or electrical braking with delayed contactor release |
| Hydraulic axis | Dump valve to tank, brake clamp | Controlled decompression, then valve de-energize |
| Pneumatic axis | Exhaust valve, mechanical block | Controlled exhaust with throttling, then valve closure |
| Brake | Spring-applied on power loss | Brake applied after the controlled stop |
| Vertical (gravity-loaded) axis | STO plus mechanical brake required | Controlled lowering to a safe position, then brake |

**Important:** a vertical axis needs special care. With STO alone a suspended load may fall. A holding brake (with its own safety function) or a counterweight is needed.

---

### Safety Structure of the E-Stop Chain

An E-stop function consists of input device(s), logic, and output device(s). Each part contributes to the PL.

```mermaid
flowchart LR
    ES["E-stop device (NC, direct opening, latching)"] --> LOGIC["Logic: safety relay or safety PLC"]
    RST["Manual reset pushbutton"] --> LOGIC
    LOGIC --> OUT["Output: two force-guided contactors or drive STO inputs"]
    OUT --> DRV["Drive or actuator"]
    OUT -. "EDM feedback" .-> LOGIC
```

#### Typical Safety Categories for E-Stop Circuits

| Design | Typical Safety Category | Notes |
| --- | --- | --- |
| Single NC contact, direct opening, one contactor | 1 (with well-tried components) | Single-channel, limited to lower PLr |
| Single channel with periodic test by logic | 2 | Test rate must be at least 100 times the demand rate |
| Dual NC contacts, safety relay, two contactors with feedback | 3 or 4 | Common industrial design |
| Dual channel to safety PLC with dual-channel safe outputs and EDM | 3 or 4 | Depends on diagnostics and MTTFd |

Category and PL are determined per safety function by calculation (MTTFd, DCavg, CCF) and by validation. See the ISO 13849-1 method or tools such as SISTEMA.

**Typical PL guidance for E-stop (verify against your own risk assessment):**

| Situation | Typical PLr |
| --- | --- |
| Low severity, rare exposure | PL b to c |
| Serious injury possible, frequent exposure | PL d |
| Very high risk | PL d or e |

---

### Wiring Architectures

#### Dual-Channel Hardwired E-Stop With a Safety Relay

```mermaid
flowchart TD
    A["+24 V safe supply"] --> B["E-stop NC contact 1 (channel 1)"]
    A --> C["E-stop NC contact 2 (channel 2)"]
    B --> D["Safety relay inputs S11-S12"]
    C --> E["Safety relay inputs S21-S22"]
    D --> F["Safety relay output contacts 13-14, 23-24"]
    E --> F
    F --> G["Contactor K1 and K2 in series on power path"]
    G --> H["EDM feedback: K1 NC and K2 NC in series to relay feedback input"]
    H --> D
```

Key design points:

- Two separate NC contacts of one E-stop device, wired to two input channels.
- Feedback loop (EDM) from the contactors' force-guided NC contacts to the relay's feedback input.
- Manual reset input with monitored start (reset triggers on the falling edge, so a stuck-closed reset button does not restart the machine).
- Cross-short detection: a relay with pulsed outputs or separate supply channels detects shorts between channels. Without it, route channels in separate cables or inside separate sheaths to reduce common cause failures.

#### Safety PLC Implementation

With a certified safety PLC, the E-stop is evaluated in the safety program (F-program). The standard PLC program may read diagnostic status but must not change the safety logic.

```mermaid
flowchart LR
    ES["E-stop dual NC contacts"] --> FI["Failsafe input module (dual channel, test pulses)"]
    FI --> FP["Safety program: E-stop function block"]
    RS["Reset button"] --> FP
    FP --> FO["Failsafe output module or drive STO"]
    FO --> K["Contactors K1 and K2 / drive STO"]
    K -. "feedback" .-> FP
    FP -. "diagnostic data" .-> SP["Standard PLC / HMI (non-safety)"]
```

#### Single-Channel Versus Dual-Channel

| Aspect | Single Channel | Dual Channel |
| --- | --- | --- |
| Fault tolerance | A fault can lose the function | A single fault does not lose the function |
| Typical category | B or 1 | 3 or 4 |
| Cost | Lower | Higher |
| Use | Low-risk equipment with well-tried components | Most industrial machines |

---

### Stop Category 1 in Practice

Stop category 1 requires two actions: first a controlled deceleration, then removal of power. The second step must still happen even if the first fails.

**Implementation options:**

1. **Safety relay with off-delay output contacts:** Instantaneous contacts signal the controller to start the ramp-down; delayed contacts open the power path after a fixed time set to exceed the stopping time.
2. **Drive-integrated SS1:** The E-stop triggers the drive's SS1 input. The drive ramps down under its own monitoring (time-based or ramp-monitored), then activates STO internally.
3. **Safety PLC with timed function:** A safety function block handles the sequence and a safe timer sets the delay.

#### SS1 Variants (IEC 61800-5-2)

| Variant | Description |
| --- | --- |
| SS1-t (time controlled) | Drive decelerates, STO is triggered after a configured time |
| SS1-r (ramp monitored) | Drive monitors the deceleration ramp, STO triggers if the ramp is violated or standstill is reached |

#### Worked Example: Setting the Off-Delay Time

A conveyor drive with a heavy load needs 2.4 s to stop from full speed at the worst-case load.

Measured stopping times over repeated tests: 2.1 s, 2.3 s, 2.4 s, 2.4 s. A 25% margin is applied to the worst case.

$$t_{stop,max} = 2.4\ \text{s}$$



$$t_{delay} = 2.4 \cdot 1.25 = 3.0\ \text{s}$$

**Output:** The off-delay is set to 3.0 s. The hazard analysis must also confirm that a runtime of 3.0 s from the E-stop actuation to power removal is acceptable (for example, that the machine cannot cause harm in the remaining time). If the delay is too long, the design needs a faster brake or lower speed. Timer accuracy, drive ramp tolerance, and load variation affect the real stopping time, so the margin must cover them. Check the actual figures with the manufacturer's data and repeat the measurement after any mechanical or drive parameter change.

#### Stopping Distance and Time

The stopping distance of a linear axis under constant deceleration is:

$$s = \frac{v^2}{2a}$$

and the stopping time is:

$$t = \frac{v}{a}$$

**Example:** A gantry travels at $v = 1.5\ \text{m/s}$ with a deceleration limit of $a = 3\ \text{m/s}^2$ under SS1:

$$t = \frac{1.5}{3} = 0.5\ \text{s} \qquad s = \frac{1.5^2}{2 \cdot 3} = 0.375\ \text{m}$$

**Output:** The axis stops in 0.5 s over 0.375 m, if the drive can deliver the programmed deceleration. For a stop category 0 (STO and brake), the real distance depends on the brake response time and brake torque, and must be measured. Add the reaction time of the logic and output devices (for example 20 ms to 100 ms) to the stopping time when determining safety distances.

---

### Restart Prevention and Reset

#### Required Behaviors

| Requirement | Explanation |
| --- | --- |
| No automatic restart | Releasing the E-stop must not re-enable the machine |
| Manual reset | An intentional operator action resets the safety function after the E-stop is released |
| Separate start command | After reset, the machine still needs a normal start command |
| Reset location | Reset must be placed where the operator has a view of the hazard zone, and outside the hazard zone |
| Reset device design | Falling-edge or monitored reset prevents a stuck-closed button from acting as a permanent reset |
| Reset only possible when safe | Reset is accepted only if the E-stop circuit and EDM feedback are in a healthy state |

Auto-reset (automatic restart of the safety function) is not appropriate for E-stop in general, because the restart-prevention requirement applies.

#### E-Stop Reset State Machine

```mermaid
flowchart TD
    A["RUN: E-stop released, outputs enabled"] -->|"E-stop pressed or fault"| B["STOPPED: outputs off"]
    B -->|"E-stop released AND feedback healthy"| C["READY FOR RESET"]
    C -->|"Reset pressed and released"| D["SAFETY FUNCTION RESET: outputs allowed"]
    D -->|"Normal start command"| A
    C -->|"E-stop pressed again"| B
    B -->|"Fault detected"| E["FAULT LATCHED"]
    E -->|"Fault cleared AND reset"| C
```

---

### Educational Structured Text Model of an E-Stop Function

This code illustrates the logic only. On a certified safety PLC, use the manufacturer's certified safety function blocks inside the safety program. Do not run this logic in the standard program for safety purposes.

```iecst
FUNCTION_BLOCK FB_EStopModel
VAR_INPUT
    estopCh1     : BOOL;          // TRUE = channel 1 healthy (NC contact conducting)
    estopCh2     : BOOL;          // TRUE = channel 2 healthy
    resetBtn     : BOOL;          // Manual reset pushbutton
    fbContactors : BOOL;          // TRUE = both contactors de-energized (series NC feedback)
    tDiscrepancy : TIME := T#500ms;
    tFeedback    : TIME := T#300ms;
END_VAR
VAR_OUTPUT
    safeEnable   : BOOL;          // TRUE = machine may run (outputs allowed)
    faultActive  : BOOL;
END_VAR
VAR
    tonDisc      : TON;
    tonFb        : TON;
    ftReset      : F_TRIG;
    bothHealthy  : BOOL;
    bothPressed  : BOOL;
    mismatch     : BOOL;
    latchedFault : BOOL := FALSE;
    resetReady   : BOOL := FALSE;
    enabled      : BOOL := FALSE;
END_VAR

bothHealthy := estopCh1 AND estopCh2;
bothPressed := (NOT estopCh1) AND (NOT estopCh2);
mismatch    := estopCh1 XOR estopCh2;

// Discrepancy monitoring between the two channels
tonDisc(IN := mismatch, PT := tDiscrepancy);
IF tonDisc.Q THEN
    latchedFault := TRUE;
END_IF;

// Any pressed channel drops the enable immediately
IF NOT bothHealthy THEN
    enabled := FALSE;
END_IF;

// Feedback monitoring: when enable is FALSE, contactors must report de-energized
tonFb(IN := (NOT enabled) AND (NOT fbContactors), PT := tFeedback);
IF tonFb.Q THEN
    latchedFault := TRUE;
END_IF;

// Reset on the falling edge of the reset button (monitored start)
ftReset(CLK := resetBtn);
IF ftReset.Q AND bothHealthy AND fbContactors AND (NOT mismatch) THEN
    latchedFault := FALSE;
    enabled := TRUE;
END_IF;

// Block enable while a fault is latched
IF latchedFault THEN
    enabled := FALSE;
END_IF;

safeEnable  := enabled AND bothHealthy AND (NOT latchedFault);
faultActive := latchedFault;
END_FUNCTION_BLOCK
```

**Output:**

- If either E-stop channel opens, `safeEnable` goes FALSE immediately.
- If the two channels disagree for longer than 500 ms, a discrepancy fault latches.
- If the contactors do not report de-energized within 300 ms after the enable drops, a feedback fault latches.
- Re-enabling requires both channels healthy, feedback healthy, no mismatch, and a falling edge on the reset button. A normal machine start command is still required afterward in the standard program.

---

### PLCopen Safety Function Block Example

Names and port details vary by vendor, so check the product library.

```iecst
// Representative names from the PLCopen Safety function block set.
fbEStop(
    Activate     := TRUE,
    S_EStopIn    := xEStopSafe,       // Safe dual-channel input pair
    S_StartReset := FALSE,            // Manual reset required after power-up
    S_AutoReset  := FALSE,            // No automatic reset for E-stop
    Reset        := xResetPB);

fbEDM(
    Activate       := TRUE,
    S_OutControl   := fbEStop.S_EStopOut,
    S_EDM1         := xK1Feedback,
    S_EDM2         := xK2Feedback,
    MonitoringTime := T#300ms,
    S_StartReset   := FALSE,
    Reset          := xResetPB);

qContactors := fbEDM.S_EDM_Out;
```

Route the `DiagCode` and `Error` outputs to the standard program for HMI display. These are non-safety diagnostics.

---

### Integrating Stop Categories With a Standard PLC and a Safety Layer

A standard PLC program should know the E-stop state in order to put the machine into a defined condition and to guide the operator. It must never be the only element that stops the machine.

| Layer | Responsibility |
| --- | --- |
| Safety layer (relay or safety PLC) | Removes the hazard: STO, SS1, contactor opening |
| Standard PLC program | Stops the process in an orderly way where possible, indicates the cause, prevents unintended restarts of the sequence, saves process state |
| HMI | Shows E-stop status and the reset requirements |

**Example behavior in the standard program (non-safety):**

```iecst
// Read-only status from the safety layer (non-safety use)
IF NOT xSafetyEnableStatus THEN
    eMachineState := MACHINE_STOPPED;     // Move sequence to a defined stopped state
    xConveyorRunCmd := FALSE;             // Remove normal run commands
    xAlarmEStop := TRUE;                  // Show alarm on the HMI
END_IF;

// After reset, the sequence requires a deliberate start from a defined initial state.
```

The standard program's commands are not safety-rated. If the standard program fails, the safety layer must still remove the hazard.

---

### Fault Considerations and Diagnostics

| Fault | Effect | Typical Detection |
| --- | --- | --- |
| Cable break on one channel | Channel appears pressed, so the machine stops (safe) | Input module detects open circuit |
| Short to 24 V on one channel | Channel appears healthy while the other opens when pressed | Discrepancy monitoring or test pulses |
| Cross-short between channels | Both channels stay healthy when the button is pressed (dangerous undetected fault) | Pulsed test signals or segregated wiring |
| Contactor welded | Output cannot remove power from one path | EDM feedback with force-guided NC contacts |
| Loss of 24 V supply | Outputs de-energize | Fail-safe design of the supply |
| Stuck reset button | Could cause an unintended restart | Monitored (falling-edge) reset |
| Drive STO fault | Torque might remain enabled | Dual STO channels and drive self-tests |

Behavior depends on the specific product and firmware, so confirm in the device's safety manual.

---

### Validation and Testing

ISO 13849-2 requires validation by analysis and testing. For an E-stop function:

**Functional test checklist**

| Test | Expected result |
| --- | --- |
| Press each E-stop device in each operating mode | Machine stops in the defined category; outputs de-energize |
| Release E-stop without reset | Machine stays stopped |
| Reset without a start command | Machine remains stopped until a start command |
| Press E-stop during motion at maximum speed and load | Stopping time and distance are within the safe limits |
| Disconnect one channel wire | Safe state, fault diagnostic |
| Simulate welded contactor (feedback open) | Restart blocked, fault diagnostic |
| Remove 24 V safety supply | Outputs de-energized |
| Test every E-stop device on the machine | Every device triggers the function |
| Verify indicator lamps and HMI messages | Correct status |

Record the date, tester, device, expected result, and observed result. Repeat the affected tests after any hardware, wiring, parameter, or software change. Periodic function checks (for example weekly or per shift for frequently used devices) are recommended, with the interval defined by the risk assessment and the manufacturer's proof-test guidance.

---

### Common Mistakes and Best Practices

**Common Mistakes**

- Using stop category 2 for an emergency stop.
- Confusing stop categories (0, 1, 2) with safety categories (B, 1, 2, 3, 4).
- Allowing automatic restart when the E-stop is released.
- Using the E-stop as a normal production stop, which wears the device and masks process problems.
- Relying on a standard PLC output to stop the machine.
- Setting an SS1 delay shorter than the real stopping time, which cuts power while the machine still moves.
- Setting the delay far too long, which leaves the hazard active.
- Using STO alone on a vertical axis without a safe holding brake.
- Placing the reset button where the operator cannot see the hazard zone.
- Treating the E-stop as a substitute for guards or interlocks.
- Forgetting that stored energy (pressure, capacitors, springs, gravity) can remain after power removal.

**Best Practices**

- Derive the stop category and PLr for each hazard from the risk assessment.
- Use certified devices with direct opening contacts, mechanical latching, and published PFHd or B10d data.
- Use dual-channel wiring with EDM for Category 3 or 4 targets.
- Separate the cabling of the two channels or use pulsed test outputs.
- Measure real stopping time and distance and add reaction times and margins.
- Specify a monitored manual reset and keep auto-reset disabled for E-stop.
- Display E-stop status clearly on the HMI so the cause of a stop is easy to find.
- Document the E-stop locations, categories, PL calculations, and validation results.
- Review the design after every modification to the machine.

---

**Key Points**

- The emergency stop is a complementary protective measure that overrides all other functions and modes.
- Only stop categories 0 and 1 are acceptable for E-stop. Stop category 2 is not.
- Stop category 0 removes power immediately, and stop category 1 stops under control and then removes power. Both must have reliable power removal.
- Stop category (IEC 60204-1) and safety category (ISO 13849-1) are different concepts and are both needed in the design.
- The actuator must be red on a yellow background, mechanically latching, with direct opening NC contacts.
- Releasing the E-stop must not restart the machine. A manual, monitored reset and a separate start command are required.
- The safety chain (device, logic, outputs) must reach the PL required by the risk assessment, typically with dual-channel Category 3 or 4 structures and EDM.
- Drive-based implementations use STO for category 0 and SS1 for category 1, with a safe holding brake on gravity-loaded axes.

**Conclusion**

A sound emergency stop design combines the right stop behavior with a reliable control structure. The designer first decides, from the risk assessment, whether an immediate power removal (stop category 0) or a controlled stop followed by power removal (stop category 1) is the safer response for each hazard. The designer then implements that behavior with a device, logic, and output chain that reaches the required Performance Level, prevents restart on release, and is proven by documented validation tests.

**Related Topics**

- Safety categories and architectures (ISO 13849-1 categories B to 4)
- Performance Level determination and SISTEMA calculation
- Safe drive functions: STO, SS1, SS2, SOS, SLS (IEC 61800-5-2)
- Safety relays and safety PLC hardware
- PLCopen Safety function blocks and safety program structure
- Interlocking devices and guard locking (ISO 14119)
- Safety distances and reaction time calculation (ISO 13855)
- Enabling devices and two-hand control
- Emergency switching-off and electrical isolation (IEC 60204-1)
- Brake testing and holding brake safety functions
- Validation and verification planning (ISO 13849-2)
- Lockout/tagout and energy isolation