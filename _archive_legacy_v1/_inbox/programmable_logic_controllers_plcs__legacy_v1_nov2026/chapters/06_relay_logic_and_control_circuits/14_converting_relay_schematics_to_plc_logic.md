## Converting Relay Schematics to PLC Logic


Converting a relay schematic to PLC logic means translating a hardwired control circuit, drawn as a ladder diagram of contacts, coils, timers, and counters, into a program that a programmable logic controller executes. Because relay ladder diagrams and PLC ladder logic share a visual language, many circuits map almost one-to-one. The translation is not purely mechanical, however. A relay circuit operates in parallel and asynchronously through physical wiring, while a PLC evaluates its program sequentially, scan after scan. Good conversion preserves the control function, keeps safety and power functions where they belong, and accounts for the differences in execution model.

**Key Points**

- Series contacts translate to AND, parallel contacts to OR, and normally closed contacts to negated examinations (XIO or `NOT`).
- Every field device (pushbutton, limit switch, sensor, overload contact) becomes a PLC input, and every coil, lamp, or solenoid that the PLC drives becomes a PLC output, often through an interposing relay or contactor.
- Normally closed physical devices (stop buttons, overload contacts, safety devices) should stay wired normally closed so a broken wire is read as a stop. In the program, the input then reads TRUE when healthy, and the logic examines it with a normally open contact.
- Relay circuits can use a coil's contacts anywhere in the panel. In a PLC, the equivalent is an internal bit (also called an internal relay, marker, or auxiliary bit) whose state is examined as many times as needed.
- Emergency stop chains, motor power circuits, and other safety-rated functions generally remain hardwired or move to a certified safety system, not standard PLC logic.
- Scan-based execution, output update timing, and rung order can change behavior in circuits that relied on relay race conditions or contact timing.
- Always verify instruction behavior against the target platform's documentation and test on actual hardware.

### Relay Logic and PLC Ladder Logic: Concept Mapping

| Relay Schematic Element | PLC Equivalent | Notes |
| --- | --- | --- |
| Normally open (NO) contact | Examine-if-closed (XIC), NO contact, `a` contact | TRUE when the referenced bit is 1 |
| Normally closed (NC) contact | Examine-if-open (XIO), NC contact, `b` contact | TRUE when the referenced bit is 0 |
| Contacts in series | AND | All must be TRUE |
| Contacts in parallel | OR | Any one TRUE is sufficient |
| Relay coil | Output coil (OTE), internal bit | Energizes when the rung is TRUE |
| Latching relay | Set/Reset (latch/unlatch) or SR/RS block | Retentive behavior depends on platform |
| On-delay timing relay | On-delay timer (TON) | Delay after the input becomes TRUE |
| Off-delay timing relay | Off-delay timer (TOF) | Delay after the input becomes FALSE |
| Electromechanical counter | Count-up/count-down counter (CTU/CTD) | Counting speed limited by scan time |
| Pushbutton, limit switch, sensor | Discrete input | Wired to an input module terminal |
| Contactor coil, solenoid, pilot lamp | Discrete output | Through an output module, usually with an interposing relay for heavy loads |
| Multi-pole relay contacts | Repeated examination of one bit | No contact limit in software |
| Selector switch (multi-position) | Multiple inputs or a numeric/analog input | One input per position is typical |
| Control transformer and power rails | Not programmed | Remain as field power distribution |

### Conversion Workflow

```mermaid
flowchart TD
    A["Obtain current schematics"] --> B["Verify drawings against actual wiring"]
    B --> C["Inventory devices and classify each"]
    C --> D{"Safety or power function?"}
    D -- "Yes" --> E["Keep hardwired or move to a safety system"]
    D -- "No" --> F["Assign I/O and internal bits"]
    F --> G["Translate each rung"]
    G --> H["Review scan-order and race conditions"]
    H --> I["Add diagnostics, feedback monitoring, and alarms"]
    I --> J["Simulate and test every function"]
    J --> K["Commission and update documentation"]
```

#### Step 1: Obtain and Verify Documentation

Field modifications over the years often cause the drawings to diverge from the real wiring. Before converting, walk the panel and confirm each circuit against the schematic. Record undocumented jumpers, added contacts, and changes. Converting an inaccurate drawing reproduces its errors in software.

#### Step 2: Inventory and Classify Devices

List every device and decide how each one is treated:

| Class | Examples | Typical Treatment |
| --- | --- | --- |
| Input devices | Pushbuttons, selector switches, limit switches, proximity sensors, overload auxiliary contacts | PLC discrete inputs |
| Output devices | Contactor coils, solenoid valves, pilot lamps, horns | PLC discrete outputs, interposing relays where needed |
| Internal control relays | Auxiliary relays used only for logic | Internal bits in the program |
| Timers and counters | Pneumatic timers, electronic timing relays, counters | PLC timer and counter instructions |
| Power devices | Contactors' power poles, overload relays, disconnects, motor starters | Remain physical hardware |
| Safety devices | E-stops, guard interlock switches, safety relays | Remain hardwired or move to a certified safety PLC |

#### Step 3: Assign I/O Addresses and Tags

Create an I/O list that records, for each point, the device tag, description, signal type, voltage, wiring state (NO or NC), and PLC address or tag. Use descriptive, consistent names (for example, `PB_START`, `STOP_OK`, `CONV1_RUN`) in addition to, or instead of, raw addresses.

| Device Tag | Description | Field Contact | Voltage | PLC Tag | Logic Meaning |
| --- | --- | --- | --- | --- | --- |
| S1 | Stop pushbutton | NC | 24 V DC | `STOP_OK` | TRUE = not pressed, wire intact |
| S2 | Start pushbutton | NO | 24 V DC | `PB_START` | TRUE = pressed |
| F1 | Overload auxiliary | NC | 24 V DC | `OL_OK` | TRUE = no overload |
| K1 | Motor contactor coil | n/a | 24 V DC | `Q_K1` | TRUE = energize |
| H1 | Run lamp | n/a | 24 V DC | `Q_RUN_LAMP` | TRUE = lit |

#### Step 4: Translate Rung by Rung

Take each rung of the relay schematic and rebuild it. A relay rung runs from the left power rail through contacts, through the coil, to the right rail. The PLC rung keeps the same shape.

**Rule of thumb for translating Boolean structure:**

$$Coil = (A_1 \cdot A_2 \cdots A_n) + (B_1 \cdot B_2 \cdots B_m)$$

Series branches are ANDed within each branch, and parallel branches are ORed together.

#### Step 5: Review Scan Behavior and Races

Check any circuit that relied on relay timing, contact order, or physical race conditions. See the scan section below.

#### Step 6: Add Diagnostics and Fail-Safe Behavior

Take advantage of what a PLC provides that a relay panel does not: fault latches, feedback mismatch alarms, first-out annunciation, and timers that watch for stuck sequences.

#### Step 7: Test and Document

Test every function, including failure modes, and produce updated as-built documentation and a program backup.

### Worked Example 1: Start-Stop Seal-In Circuit

**Example**

A three-wire motor control circuit: a normally closed stop pushbutton (S1), a normally closed overload contact (F1), a normally open start pushbutton (S2), and a seal-in auxiliary contact of contactor coil K1 in parallel with S2.

```text
Relay schematic:
 L1 --[ S1 NC ]--[ F1 NC ]--+--[ S2 NO ]--+--( K1 )-- L2
|             |
                            +--[ K1 NO ]--+
```

The stop and overload contacts remain wired normally closed to the input card, so the PLC inputs read TRUE when healthy:

```text
PLC ladder:
|  STOP_OK    OL_OK    PB_START                                 Q_K1
|--] [---------] [--+---] [--------------------------------------( )--|
|                   |  Q_K1                                       |
|                   +---] [---------------------------------------+
```

```iecst
Q_K1 := (PB_START OR Q_K1) AND STOP_OK AND OL_OK;
```

**Output**

| Condition | `Q_K1` |
| --- | --- |
| Idle, `STOP_OK` and `OL_OK` TRUE | FALSE |
| `PB_START` pressed | TRUE (seals in through `Q_K1`) |
| `PB_START` released | TRUE (held by seal-in) |
| `STOP_OK` goes FALSE (pressed or wire broken) | FALSE |
| `OL_OK` goes FALSE (overload) | FALSE |

**Common mistake:** Wiring the stop button normally open to the PLC and examining it with an inverted logic (so pressing it is TRUE). A broken wire would then appear as "not pressed," and the motor could not be stopped. Keep the field device wired NC.

### Worked Example 2: Reversing Starter with Interlock

**Example**

A relay schematic has forward (K_F) and reverse (K_R) coils. Each coil rung includes the opposing contactor's NC auxiliary contact as an electrical interlock.

```text
Relay schematic (forward rung):
 L1 --[ STOP NC ]--[ OL NC ]--+--[ FWD NO ]--+--[ K_R NC ]--( K_F )-- L2
|              |
                              +--[ K_F NO ]--+
```

```iecst
(* STOP_OK, OL_OK : NC-wired inputs, TRUE = healthy
   PB_FWD, PB_REV : NO start pushbuttons
   KF_FB_NC, KR_FB_NC : NC auxiliary contacts, TRUE = contactor open *)

FWD_RUN := (PB_FWD OR FWD_RUN) AND STOP_OK AND OL_OK
           AND NOT REV_RUN AND KR_FB_NC;

REV_RUN := (PB_REV OR REV_RUN) AND STOP_OK AND OL_OK
           AND NOT FWD_RUN AND KF_FB_NC;

Q_K_FWD := FWD_RUN;
Q_K_REV := REV_RUN;
```

**Important Note:** The software interlock supplements, and does not replace, the hardwired NC auxiliary interlock and the mechanical interlock fitted between the two contactors. Because the two contactors can short phases together if both close, retain the hardware layers during conversion.

### Worked Example 3: Timing Relay and Sequence

**Example**

A relay circuit starts conveyor 1, and after a delay starts conveyor 2. Conveyor 2 stops immediately when conveyor 1 stops. In the relay panel, an on-delay timing relay TR1 is energized with K1.

```text
Relay schematic:
 Rung 1:  L1 --[ STOP NC ]--[ OL1 NC ]--+--[ START NO ]--+--( K1 )-- L2
                                        +--[ K1 NO ]-----+
 Rung 2:  L1 --[ K1 NO ]----------------------------------( TR1, 5 s on-delay )-- L2
 Rung 3:  L1 --[ TR1 NO timed-closed ]--[ OL2 NC ]--------( K2 )-- L2
```

```iecst
CONV1_RUN := (PB_START OR CONV1_RUN) AND STOP_OK AND OL1_OK;

TR1(IN := CONV1_RUN, PT := T#5s);     (* TON *)

CONV2_RUN := TR1.Q AND OL2_OK;

Q_K1 := CONV1_RUN;
Q_K2 := CONV2_RUN;
```

**Output**

| Time | `CONV1_RUN` | `TR1.Q` | `CONV2_RUN` |
| --- | --- | --- | --- |
| Before start | FALSE | FALSE | FALSE |
| Start pressed (t = 0) | TRUE | FALSE | FALSE |
| t = 5 s | TRUE | TRUE | TRUE |
| Stop pressed | FALSE | FALSE | FALSE |

When `CONV1_RUN` drops, the on-delay timer resets immediately, so conveyor 2 stops with conveyor 1.

### Handling Special Relay Constructs

#### Latching (Mechanically Held) Relays

A latching relay has a set coil and a reset coil. Translate it to a set/reset pair:

```iecst
(* Set-dominant or reset-dominant depends on the block used *)
LATCH(SET1 := SET_CMD, RESET := RESET_CMD);   (* SR: set dominant *)
```

Decide whether the latch should be retentive. A mechanical latching relay keeps its state through a power loss, while a PLC bit does not unless it is held in retentive memory. The available mechanism and defaults vary by platform.

#### Contact Multiplication and Interposing Relays

In a relay panel, one auxiliary relay is often added just to obtain more contacts. In a PLC, this is unnecessary because the same bit can be examined many times. However, interposing relays remain useful at outputs when the load exceeds the output module rating, when voltage differs (for example, 24 V DC PLC output switching a 120 V AC coil), or when isolation is needed.

#### Multi-Position Selector Switches

A three-position Hand-Off-Auto selector normally wires to two inputs (Hand and Auto), with Off represented by neither. Treat the case where both inputs are TRUE as an invalid state, which indicates a selector or wiring fault.

```iecst
SEL_FAULT := SEL_HAND AND SEL_AUTO;
HAND_MODE := SEL_HAND AND NOT SEL_AUTO;
AUTO_MODE := SEL_AUTO AND NOT SEL_HAND;
```

#### Stepping Switches and Drum Sequencers

A mechanical stepper or drum controller that advances through steps maps to a step counter or state machine. Use a step variable and compare or branch on it:

```iecst
CASE STEP OF
    0: IF START THEN STEP := 10; END_IF;
    10: Q_VALVE_A := TRUE;
        IF LS_A_OPEN THEN STEP := 20; END_IF;
    20: Q_VALVE_A := FALSE;
        Q_PUMP := TRUE;
        IF LS_TANK_FULL THEN STEP := 30; END_IF;
    30: Q_PUMP := FALSE;
        STEP := 0;
END_CASE;
```

**Important Note:** In a `CASE` structure, outputs assigned inside a step are only written while that step is active. Decide explicitly how outputs behave when the step changes, or the previous step's output value may be retained, depending on the platform and coding style.

#### Counters

A relay circuit with an electromechanical counter maps to a count-up or count-down counter instruction. Note that PLC counter accuracy depends on scan time. [Inference] A pulse train faster than the scan rate can be missed, so high-speed counting needs a dedicated high-speed counter input or module, which varies by platform.

#### Seal-In Versus Latch

A seal-in circuit (output contact in parallel with start) is dropped by a loss of power or stop condition. A latch/unlatch pair retains its state. Use the form that matches the original behavior, especially regarding behavior after power loss.

### Scan Execution Differences

#### Parallel Versus Sequential Operation

In a relay panel, every rung is a live electrical circuit, and all rungs respond continuously and simultaneously (subject to physical operating times). A PLC executes this cycle repeatedly:

```mermaid
flowchart LR
    A["Read inputs into image table"] --> B["Execute program top to bottom, left to right"]
    B --> C["Write output image to output modules"]
    C --> D["Communications and housekeeping"]
    D --> A
```

Consequences for conversion:

- **Rung order matters.** A bit set earlier in the scan is seen as updated by rungs below it in the same scan, while rungs above it see the old value until the next scan.
- **Inputs are sampled.** Most PLCs copy inputs at the start of the scan, so a short pulse shorter than the scan time can be missed unless the platform offers immediate-input or interrupt features.
- **Outputs update at the end** of the scan in a typical model. An output coil's state in the program is not the same instant as the physical output state.
- **Double coils.** Relays can have one coil only, but in a PLC the same output address can accidentally be written in more than one rung. The last rung executed determines the final value in most systems, which often hides a bug. Write each output once.

[Inference] Exact evaluation order, input and output update timing, and the handling of duplicate coil references vary by platform, firmware version, and configuration, so confirm in the manufacturer's documentation.

#### Race Conditions

A relay circuit may depend on one relay dropping out slightly before another picks up, which is a physical race. In a PLC the outcome is determined by scan order, which may differ from the physical order. Identify these circuits and replace the implicit timing with explicit logic, for example an interlock or a short timer.

#### Order of Evaluation Example

Consider two rungs that change state based on each other:

```text
Rung 1:  --] [ A ]-----------------( B )--|
Rung 2:  --] [ B ]-----------------( C )--|
```

If A becomes TRUE, `B` becomes TRUE in rung 1, and rung 2 sees that updated `B` in the same scan, so `C` follows in that scan. If the rungs are in the reverse order, `C` follows one scan later. For this reason, place logic in dependency order (inputs and permissives first, outputs last) and document it.

#### Scan Time and Relay Response

Relay operate times are several milliseconds to tens of milliseconds. A typical PLC scan is often shorter than that for small programs, but it grows with program size and communications load. [Inference] Where a relay circuit depends on a response time shorter than the PLC scan time, use a hardwired path, a fast interrupt or high-speed input feature, or dedicated hardware, as supported by the platform.

### Fail-Safe Considerations

The conversion should not weaken the protection the relay circuit provided.

| Hardwired Behavior | Conversion Pitfall | Preferred Approach |
| --- | --- | --- |
| NC stop circuit breaks the coil path | Stop moved to an NO input | Keep the stop device NC, and examine `STOP_OK` as TRUE when healthy |
| Hardwired overload contact in series with coil | Software-only overload handling | Wire the overload contact to an input, and keep a hard series path if required by the design |
| Emergency stop removes coil power directly | E-stop only read by the PLC | Keep E-stop in a hardwired or safety-rated circuit that removes power independent of the PLC |
| Contactor interlocks guarantee mutual exclusion | Interlock only in software | Retain hardwired and mechanical interlocks, and add software as a supplement |
| Loss of control power drops all coils | PLC outputs hold state or restart | Review restart behavior and retentive settings |
| Mechanical latching relay holds state | PLC bit lost on power cycle | Use retentive memory intentionally, or design a safe default |

#### Safety Functions

Emergency stop circuits, guard interlocks, and other safety functions should not be moved into standard PLC logic. They remain hardwired or move to safety relays or a safety-rated PLC with certified components and a validated architecture. [Inference] The applicable standards (for example, ISO 13849-1, IEC 62061, IEC 61511, NFPA 79, and IEC 60204-1) and which of them apply depend on the machine and jurisdiction, so verify the current editions.

### Common Conversion Patterns

| Relay Pattern | PLC Pattern |
| --- | --- |
| Seal-in with stop and overload | `OUT := (START OR OUT) AND STOP_OK AND OL_OK;` |
| Interlocked pair | Add `NOT OTHER_OUT` and opposing feedback to each rung |
| On-delay start | TON driven by a run bit, output when `.Q` is TRUE |
| Off-delay stop (run-on) | TOF driven by a run bit |
| Alternating pump control | Flip-flop on a one-shot, or a state bit toggled by an edge |
| Cycle sequence | Step counter or state machine |
| Flasher (blink) | Two timers cycling each other, or a pulse timer |
| One-shot from pushbutton | Rising-edge detection (`R_TRIG`, ONS) |
| Hand-Off-Auto | Mode bits with an invalid-state check |

#### Flasher Circuit Example

A relay flasher uses two timing relays cycling each other. The PLC equivalent:

```iecst
T_OFF(IN := FLASH_EN AND NOT T_ON.Q, PT := T#500ms);   (* TON *)
T_ON (IN := T_OFF.Q,                 PT := T#500ms);   (* TON *)

Q_LAMP := FLASH_EN AND T_OFF.Q AND NOT T_ON.Q;
```

[Inference] Timer-referencing order and the exact behavior of mutually dependent timers varies by platform. Many platforms also provide a dedicated pulse-timer or system clock bit, which is simpler and more reliable than a two-timer flasher.

#### One-Shot Example

A pushbutton that must trigger one action per press, for example advancing a step, uses edge detection so the logic acts once rather than every scan:

```iecst
ADV_EDGE(CLK := PB_ADVANCE);        (* R_TRIG *)
IF ADV_EDGE.Q THEN
    STEP := STEP + 1;
END_IF;
```

### Improving on the Relay Design

Conversion is a chance to add functionality the relay panel could not provide, without altering the original function:

- **Feedback monitoring.** Compare each command with its contactor or valve status and fault on a mismatch after an allowed time:

$$FB\_FAULT = TON(CMD \oplus FB,\ PT)$$

- **First-out annunciation.** Record which fault tripped first.
- **Run-time and start counters.** Support predictive maintenance.
- **Alarm and status data.** Expose states to an HMI or SCADA system over a network.
- **Permissive display.** Show which interlock is blocking a start, rather than the machine silently refusing.
- **Controlled bypasses.** Provide key-switch bypasses with an alarm and timeout, not permanent forces.

Add such features carefully, and avoid changing machine behavior without agreement from the process owner.

### Documentation and Naming

| Practice | Reason |
| --- | --- |
| Use descriptive tags (`CONV1_RUN`) | Easier to understand than raw addresses |
| Keep a cross-reference table from old relay tags to new PLC tags | Helps technicians who know the old panel |
| Comment each rung with the original schematic reference | Supports verification and audit |
| Keep a revision log | Tracks changes after commissioning |
| Back up the program and store the version | Enables restore and comparison |
| Update the as-built electrical drawings | Prevents the divergence common in hardwired panels |

A cross-reference table example:

| Old Relay Tag | Function | New PLC Tag |
| --- | --- | --- |
| CR1 | Run permissive relay | `RUN_PERM` |
| TR1 | Conveyor 2 start delay | `T_CONV2_DLY` |
| K1 | Conveyor 1 contactor | `Q_K1` |
| S1 | Stop pushbutton | `STOP_OK` |

### Testing and Commissioning

1. **Review against the schematic.** Compare each rung with its original, including the NC and NO state of each device.
2. **Verify I/O.** With power safely applied and loads disconnected or locked out as appropriate, test each input and output point and confirm the address mapping.
3. **Simulate where possible.** Use simulation or a bench test with the actual controller before connecting to the machine.
4. **Test normal sequences.** Run every operating mode through its complete sequence.
5. **Test failure modes.** Verify the response to a broken stop wire, overload trip, loss of control power, loss of input power, PLC stop mode, and sensor failure.
6. **Test interlocks.** Confirm mutual exclusion, permissives, and run interlocks with each condition satisfied and violated, and simultaneous commands applied.
7. **Check restart behavior.** Confirm the machine does not restart unexpectedly after power restoration unless designed to.
8. **Prove safety circuits independently.** Functionally test emergency stops and guard interlocks and document the results.
9. **Remove forces and temporary jumpers.** Confirm none remain before handover.
10. **Perform lockout/tagout before wiring work.** Isolate and verify absence of voltage. A PLC output, stop button, or software interlock is not an energy-isolating device.

### Troubleshooting Conversion Problems

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Output never energizes | Wrong address; NC input polarity misread; missing permissive | Monitor each condition in the rung online |
| Machine will not stop | Stop wired NO and examined inverted; overload bypassed | Check field wiring state and logic polarity |
| Behavior differs from the relay panel | Scan-order dependency; race condition in the original; timer behavior difference | Review rung order and timing assumptions |
| Output flickers or chatters | Double coil; logic oscillation between rungs | Search for duplicate output references |
| Short pulse missed | Input pulse shorter than scan; input filter delay | Check input filter settings; use immediate or interrupt input if available |
| Latched state lost after power cycle | Non-retentive bit used for a latching function | Review retentive memory configuration |
| Unexpected start after power restoration | Retentive run bit or automatic restart logic | Review retentive settings and restart design |
| Timer behaves differently | TON used instead of TOF, or timer reset condition differs | Compare timing relay type (on-delay, off-delay) with instruction |

### Common Mistakes

- Wiring stop and overload devices NO because the program "looks cleaner."
- Treating the PLC as a substitute for the emergency stop circuit.
- Removing hardwired and mechanical interlocks on the assumption that software is sufficient.
- Using the same output coil in more than one rung.
- Translating the drawing without verifying it against actual wiring.
- Ignoring scan order, so a circuit that relied on a physical race fails intermittently.
- Forgetting that interposing relays and relay outputs still wear and need suppression for inductive loads.
- Leaving forces active after commissioning.
- Neglecting retentive memory decisions for latching functions.
- Omitting the cross-reference and as-built documentation.

**Conclusion**

Converting a relay schematic to PLC logic starts from a close mapping: series becomes AND, parallel becomes OR, NC contacts become negated examinations, relay coils become output or internal bits, and timing relays and counters become timer and counter instructions. A reliable conversion goes beyond the mapping by verifying the existing drawings, keeping stop, overload, and safety devices wired fail-safe, retaining hardwired and mechanical interlocks, accounting for scan-based execution and race conditions, deciding retentive behavior deliberately, and testing every function and failure mode. Safety-rated and power-switching functions generally remain hardwired or move to certified safety hardware. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- Relay ladder diagrams and PLC ladder logic structure
- Seal-in (holding) circuits and three-wire motor control
- Interlocking and electrical lockouts
- Star-delta and reduced voltage starting
- Limitations of hardwired logic
- PLC scan cycle, I/O image tables, and update timing
- Timers, counters, and edge detection instructions
- Retentive memory and power-up behavior
- Interposing relays, output module ratings, and surge suppression
- Safety relays, emergency stop circuits, and safety PLCs
- I/O lists, tag naming conventions, and documentation standards
- State machines and sequence programming (SFC, CASE)