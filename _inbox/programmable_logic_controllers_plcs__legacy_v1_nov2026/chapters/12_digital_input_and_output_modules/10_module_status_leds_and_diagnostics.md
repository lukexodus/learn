## Module Status LEDs and Diagnostics

### Overview

Every digital input and output module reports its condition to the people and programs around it. Two channels carry that information:

- **Local indication** through light-emitting diodes (LEDs) on the module front. LEDs show power, communication, and fault state of the module as a whole (module-level LEDs) and the signal state of each point (point-level LEDs).
- **Diagnostic data** delivered to the controller through the backplane or fieldbus. This includes status bits, fault codes, diagnostic alarms, and event logs that the program, HMI, and engineering software can read.

Together, they let a technician identify at a glance whether a module is healthy, whether a field device is energized, and whether a wiring, power, or hardware fault exists. They also let the control program detect faults automatically, raise alarms, and place the process in a safe state.

LED meanings, colors, blink patterns, diagnostic coverage, and data layouts vary widely by manufacturer, series, and firmware revision. A given color or blink pattern can mean different things on different products. All examples below are illustrative and must be verified against the manual of the specific module.

**Key Points**

- Module-level LEDs describe the module (power, run, fault, communication). Point-level LEDs describe individual channels.
- A point LED usually reflects the state seen or commanded at the module, not necessarily the real state of the field device or load.
- An output LED may be driven by the logic side (command) or by the field side (actual output voltage or current). Which one applies depends on the product.
- A lit output LED does not prove that the load is energized. A dark input LED does not prove that the sensor is off.
- Diagnostic-capable modules can detect wire break, short circuit, overload, missing field power, over-temperature, and similar faults, and report them per channel or per group.
- Diagnostic data must be read and acted on by the program. LEDs alone do not trigger a machine response.
- Diagnostics improve troubleshooting speed but are not by themselves safety functions. Safety diagnostics require certified safety modules and design methods.

---

### Purposes of LEDs and Diagnostics

| Purpose | How LEDs and Diagnostics Help |
| --- | --- |
| **Commissioning** | Confirm that each sensor and actuator is wired to the intended point |
| **Troubleshooting** | Narrow a fault to the module, group, channel, field wiring, or device |
| **Preventive maintenance** | Warnings for aging, intermittent faults, and out-of-range conditions |
| **Safe operation** | Allow the program to inhibit sequences when inputs or outputs cannot be trusted |
| **Downtime reduction** | Identify the exact point or fuse to inspect |
| **Documentation and audit** | Event logs and alarm histories show when and what failed |

---

### Module-Level LEDs

Common module-level indicators and their typical meanings are listed below. Names and colors differ between vendors.

| LED Label | Typical Name | Typical Meaning | Illustrative Patterns |
| --- | --- | --- | --- |
| **PWR / POWER** | Power | Module logic supply is present | Steady on: power good; off: no backplane or supply power |
| **RUN / OK / STATUS** | Run or healthy | Module has passed startup checks and is operating | Steady green: running; blinking: initializing or configuration pending; off: not running |
| **ERR / FAULT / SF** | Fault or system fault | Internal or group fault | Steady red: hardware fault; blinking red: recoverable or configuration fault; off: no fault |
| **BF / COM / NET** | Bus or communication fault | Communication problem with the controller or network | Steady or flashing indication for no connection or timeout |
| **DIAG / MAINT** | Diagnostics or maintenance | A diagnostic alarm or maintenance request is active | Often yellow or orange; on for pending maintenance |
| **FORCE** | Force active | One or more points are forced by the programmer | On when forcing is active; important for safety awareness |
| **FLD PWR / VFLD / L+** | Field power | Field supply voltage is present at the module's field terminals | Off when the field supply is missing or below threshold |
| **BAT** | Battery | Memory backup battery is low (on CPU or memory modules) | On or blinking when battery is low or absent |

Combinations of module LEDs are interpreted together. For example, a steady PWR with a blinking ERR may indicate a configuration mismatch, while PWR off indicates no power. Always consult the manual's LED table.

#### Typical Module Status Interpretation (Illustrative)

| PWR | RUN | ERR | Interpretation |
| --- | --- | --- | --- |
| Off | Off | Off | No power to the module, or a failed backplane connection |
| On | Off | Off | Powered but not yet running, or waiting for a configuration |
| On | Blinking | Off | Initializing or awaiting parameter assignment |
| On | On | Off | Normal operation |
| On | On | Blinking | Operating with a recoverable or channel-level fault |
| On | Off | On | Module fault; replacement or reset may be needed |

[Inference] These combinations are generalized for illustration and do not match any specific product.

---

### Point-Level (Channel) LEDs

Each input or output point normally has a dedicated indicator, often a green LED, that shows the point's logical or electrical state.

#### Input Point LEDs

| Typical Behavior | Meaning |
| --- | --- |
| LED on | The input circuit detects an ON signal at the terminal (above the threshold), or the input status bit is set |
| LED off | The input circuit sees an OFF signal, or no field power or common is connected |

Where the LED sits in the circuit determines what it proves:

| LED Location | What It Shows | Limitation |
| --- | --- | --- |
| **Field side (before the isolation barrier)** | The signal at the terminals, independent of the backplane | Shows a field signal even if the backplane or CPU is faulted |
| **Logic side (after the barrier)** | The state transferred to the module logic | May go dark with a backplane fault even though the field signal is present |
| **Software-driven** | The state in the module's input image | Reflects the processed value, including any filtering or forcing |

Input filtering, debounce, and force functions affect what the LED shows. A fast pulse that is shorter than the filter time may light the LED (if field-side) but never reach the program, or vice versa.

#### Output Point LEDs

| LED Driven By | What It Proves | Caveat |
| --- | --- | --- |
| **Command (logic side)** | The CPU is commanding that output ON | Does not prove that the output transistor, relay, or load is working |
| **Output driver (field side)** | The output switch has operated and voltage is present at the terminal | Does not prove that load current is flowing |
| **Current sensing** | Current is flowing through the output | Not available on most basic modules |

**Example**

A technician sees the LED for output Q0.5 lit, but the solenoid valve is not moving.

Possible causes, listed from the module outward:

1. The LED is command-driven and the output transistor is damaged or the group field power is missing.
2. The group fuse is blown.
3. The load wiring is open or the common is not connected.
4. The valve coil is open or the valve is mechanically stuck.

**Output**

- The LED alone cannot discriminate between these causes.
- A voltage measurement at the output terminal, with the load connected, separates the module (no voltage) from the field wiring or load (voltage present, no operation).

#### Leakage and Dim LEDs

A small leakage current can make an LED glow faintly or an unrelated load partially energize. Typical causes include:

- Off-state leakage of a triac or transistor output.
- Parallel capacitance in long cables.
- Floating commons.
- A snubber or indicator LED on the load.

Where the manual defines a threshold, a "dim" LED is not a valid ON state. Verify with a meter and, where needed, add a bleeder resistor.

---

### Common Blink and Color Conventions

There is no universal standard for digital I/O module LEDs. Some general tendencies are:

| Color | Frequent Use |
| --- | --- |
| **Green** | Normal or active state: power, run, input or output ON |
| **Red** | Fault or error |
| **Yellow / Amber** | Warning, diagnostics, maintenance, or forced state |
| **Blue** | Configuration, identification, or special function on some product lines |

| Blink Pattern | Frequent Use |
| --- | --- |
| **Steady** | A stable condition |
| **Slow blink** | A waiting or recoverable state, such as initialization |
| **Fast blink** | An active error or identification request |
| **Alternating or coded flashes** | Error codes, where the number of flashes in a sequence identifies the fault |

[Inference] These tendencies are common but not guaranteed. Network and fieldbus standards such as PROFINET, EtherNet/IP, and EtherCAT define LED behaviors for their communication interfaces, which may differ from the I/O module's own indicators. Verify against the specific device's manual.

---

### Types of Diagnostics

Diagnostic capability ranges from none to extensive, depending on the module.

| Level | Description | Typical Modules |
| --- | --- | --- |
| **Indication only** | LEDs only; no data to the controller | Basic low-cost modules |
| **Module-level status** | A few status bits for the whole module (OK, fault) | Standard modular and compact I/O |
| **Group-level diagnostics** | Status per group, such as field power, group short circuit, group fuse | Many mid-range modules |
| **Channel-level diagnostics** | Per-point fault information such as wire break or short circuit | Diagnostic-capable and advanced modules |
| **Parameterizable diagnostics** | Enable or disable specific diagnostics and set thresholds | Programmable-diagnostic modules |
| **Time-stamped events** | Events with a timestamp for sequence-of-events analysis | Specialized fast modules |

#### Diagnostic Categories

| Diagnostic | What It Detects | Applies To |
| --- | --- | --- |
| **Missing field power / load voltage** | Field supply absent or below the allowed threshold | Input and output groups |
| **Short circuit** | Output current above the protection limit, or output shorted to ground or supply | Outputs |
| **Overload / overcurrent** | Sustained load current above the rated value | Outputs |
| **Wire break (open load)** | No load current when the output is ON, or a broken sensor wire | Outputs and some inputs |
| **Short to supply or ground** | Input or output line shorted to a rail | Inputs and outputs |
| **Over-temperature** | Internal temperature above the thermal threshold; output may shut down | Outputs and module |
| **Blown fuse** | Group fuse open | Modules with built-in fuses or fuse monitoring |
| **Parameter or configuration error** | The module's configured type or parameters do not match the hardware | Module |
| **Hardware fault** | Internal failure, memory error, or failed self-test | Module |
| **Communication error** | Loss of backplane or fieldbus communication | Module |
| **Watchdog timeout** | Internal supervision timer expired | Module |
| **Out-of-range supply** | Logic or field supply voltage outside limits | Module |
| **Discrepancy** | Two inputs of a redundant pair disagree for longer than a set time | Safety-type and redundant inputs |
| **Substitute value active** | Module is using a fallback value for an output or input | Module with failsafe parameters |

#### How Wire Break and Short Circuit Detection Work

Principles vary by product, but common approaches are:

- **Wire break on an output:** the module measures current (or voltage drop) when the output is ON. If the current is below a minimum threshold, it reports an open load. Some modules also apply a small test current while the output is OFF, and detect the absence of a return path. [Inference] The method and thresholds are product-specific.
- **Wire break on an input:** a sensing resistor network (for example, a termination resistor at the device) lets the module distinguish a *closed* contact from a *broken wire* by measuring an intermediate current or voltage.
- **Short circuit on an output:** the module monitors output current or voltage and limits or turns off the output when current exceeds a threshold. Behavior after detection varies: auto-retry, latch until reset, or reset by command.
- **Short circuit on an input line:** a supervised input measures that the line voltage is within valid ranges.

The detection threshold for open load is generally related to a minimum load current:

$$I_{load} \ge I_{min,detect} \quad \text{(no wire-break alarm)}$$

If the real load draws less current than $I_{min,detect}$ (for example, a small LED indicator), the module may report a false wire-break alarm. Add a parallel resistor to raise the current above the threshold, or disable that diagnostic if the manual permits.

**Example**

A diagnostic output module reports a wire break when the ON-state current is below 5 mA. A 24 VDC indicator LED with an internal series resistor draws 2 mA.

Required extra current:

$$I_{extra} \ge 5 - 2 = 3\ \text{mA}$$

Parallel resistor:

$$R_{par} \le \frac{24\ \text{V}}{3\ \text{mA}} = 8\ \text{k}\Omega$$

A 6.8 kΩ resistor gives $24/6800 \approx 3.5$ mA, with power

$$P = \frac{V^2}{R} = \frac{24^2}{6800} \approx 0.085\ \text{W}$$

**Output**

- Total ON current is about $2 + 3.5 = 5.5$ mA, which clears the 5 mA threshold with some margin.
- A 0.25 W resistor is sufficient for the dissipation.
- Because the added current is small, the per-point and per-common budgets are barely affected. If tolerances are tight, check the worst-case threshold at the supply's low limit.

---

### Illustration: LED and Diagnostic Signal Paths

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Signal Paths for LEDs and Diagnostics (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Signal Paths for LEDs and Diagnostics (svg_diagram)</text>
<rect x="20" y="60" width="130" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="85" y="95" text-anchor="middle" fill="currentColor">Field device</text>
<text x="85" y="115" text-anchor="middle" fill="currentColor">and wiring</text>
<line x1="150" y1="105" x2="220" y2="105" stroke="currentColor" stroke-width="2" />
<rect x="220" y="60" width="150" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="295" y="90" text-anchor="middle" fill="currentColor">Field-side circuit</text>
<text x="295" y="110" text-anchor="middle" fill="currentColor">filter, driver,</text>
<text x="295" y="130" text-anchor="middle" fill="currentColor">current monitor</text>
<line x1="295" y1="150" x2="295" y2="200" stroke="currentColor" stroke-width="2" />
<circle cx="295" cy="215" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="295" y="245" text-anchor="middle" font-size="12" fill="currentColor">Field-side point LED</text>
<line x1="370" y1="105" x2="440" y2="105" stroke="currentColor" stroke-width="2" />
<line x1="440" y1="40" x2="440" y2="170" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="440" y="188" text-anchor="middle" font-size="12" fill="currentColor">Isolation barrier</text>
<line x1="440" y1="105" x2="510" y2="105" stroke="currentColor" stroke-width="2" />
<rect x="510" y="60" width="150" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="90" text-anchor="middle" fill="currentColor">Module logic</text>
<text x="585" y="110" text-anchor="middle" fill="currentColor">image, diagnostics,</text>
<text x="585" y="130" text-anchor="middle" fill="currentColor">self-test</text>
<line x1="585" y1="150" x2="585" y2="200" stroke="currentColor" stroke-width="2" />
<circle cx="585" cy="215" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="245" text-anchor="middle" font-size="12" fill="currentColor">Logic-side LED</text>
<text x="585" y="260" text-anchor="middle" font-size="12" fill="currentColor">module status LEDs</text>
<line x1="660" y1="105" x2="700" y2="105" stroke="currentColor" stroke-width="2" />
<rect x="700" y="60" width="70" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="735" y="100" text-anchor="middle" font-size="12" fill="currentColor">CPU</text>
<text x="735" y="118" text-anchor="middle" font-size="12" fill="currentColor">program</text>
<text x="390" y="310" text-anchor="middle" font-size="12" fill="currentColor">Field-side LEDs reflect terminal conditions; logic-side LEDs reflect the module's internal state.</text>
<text x="390" y="330" text-anchor="middle" font-size="12" fill="currentColor">Diagnostic bits travel to the CPU through the backplane or fieldbus and must be read by the program.</text>
<text x="390" y="360" text-anchor="middle" font-size="12" fill="currentColor">Which LED placement is used depends on the specific module.</text>
</svg>

---

### Diagnostic Data in the Controller

Diagnostic information reaches the controller in several forms.

| Form | Description | Typical Use |
| --- | --- | --- |
| **Status bits in the I/O image** | Extra input bits (or words) added to the module's process image, each reporting a state such as "channel fault" | Direct use in the program for interlocks and alarms |
| **Module status words** | Registers holding module health, error codes, and configuration state | Alarm logic and HMI display |
| **Diagnostic alarms (interrupts)** | The module triggers an alarm event that invokes a dedicated organization block or fault routine | Immediate reaction to a fault |
| **Diagnostic buffer / event log** | Time-ordered entries of fault events and state changes | After-the-fact analysis |
| **Acyclic diagnostic reads** | Request-response access to detailed diagnostic data (for example, over a fieldbus record read) | Maintenance tools and engineering software |
| **Fieldbus device diagnostics** | Standardized diagnostic channels (for example, channel diagnostics defined by the fieldbus profile) | Integration with network managers and asset management |
| **Engineering software views** | Hardware catalog and online diagnostic views showing module and channel states | Commissioning and troubleshooting |

The structure, naming, and addressing of diagnostic data are vendor-specific. Some platforms expose diagnostic information through system function blocks or tag members (for example, a module fault word attached to the module's tag structure). Check the platform documentation for the exact access method.

#### Diagnostic Alarm Flow

```mermaid
flowchart TD
    A["Fault occurs: wire break, short circuit, missing field power"] --> B["Module detects fault in field-side circuit or monitor"]
    B --> C["Module sets internal diagnostic flag and lights LED"]
    C --> D["Diagnostic data transmitted to controller through backplane or fieldbus"]
    D --> E{"Delivery method"}
    E -- "Status bits" --> F["Program reads bits in the cyclic I/O image"]
    E -- "Alarm interrupt" --> G["Controller runs fault or diagnostic routine"]
    E -- "Acyclic read" --> H["Engineering tool or program requests detailed data"]
    F --> I["Program raises alarm, inhibits sequence, logs event"]
    G --> I
    H --> I
    I --> J["HMI shows fault location; maintenance corrects the cause"]
    J --> K["Fault cleared; program acknowledges and resets"]
```

---

### Programming Diagnostics

The program should use diagnostic data deliberately. The tag names below are illustrative.

#### Example: Qualifying Inputs on Group Field Power

```iecst
(* Illustrative tags; real names are vendor-specific *)
(* diag_InMod1_FieldPwrOK : TRUE when field supply to the input group is present *)

tFieldPwrLoss(IN := NOT diag_InMod1_FieldPwrOK, PT := T#200ms);
alarmInMod1FieldPwr := tFieldPwrLoss.Q;

(* All inputs in the group read FALSE with no field power, so do not trust them *)
inMod1Valid := diag_InMod1_FieldPwrOK;

(* Interlock a sequence on valid inputs *)
seqEnable := inMod1Valid AND NOT alarmInMod1FieldPwr;
```

#### Example: Output Channel Fault Handling

```iecst
(* diag_OutMod2_Ch5_Short   : short circuit fault on channel 5 *)
(* diag_OutMod2_Ch5_WireBrk : wire break on channel 5 *)

alarmCh5 := diag_OutMod2_Ch5_Short OR diag_OutMod2_Ch5_WireBrk;

IF alarmCh5 THEN
    cmdValveA := FALSE;         (* remove the command and inhibit the sequence *)
    seqHoldValveA := TRUE;
END_IF;

(* Latch the alarm until acknowledged *)
IF alarmCh5 THEN
    alarmCh5Latched := TRUE;
END_IF;
IF ackPB AND NOT alarmCh5 THEN
    alarmCh5Latched := FALSE;
END_IF;
```

#### Example: Comparing Command and Feedback

When the module lacks output diagnostics, a feedback contact on the load or relay can substitute.

```iecst
(* Q_Pump_Cmd : output command; I_Pump_Run : feedback from a contactor auxiliary contact *)
tNoFbk(IN := Q_Pump_Cmd AND NOT I_Pump_Run, PT := T#2s);
tStuck(IN := NOT Q_Pump_Cmd AND I_Pump_Run, PT := T#2s);

alarmPumpNoStart := tNoFbk.Q;
alarmPumpStuckOn := tStuck.Q;
```

The delays must exceed the contactor operate and release times plus margin.

#### Example: Module Health Aggregation

```iecst
modulesHealthy := diag_Mod1_OK AND diag_Mod2_OK AND diag_Mod3_OK;

IF NOT modulesHealthy THEN
    machineReady := FALSE;
END_IF;
```

[Inference] Many platforms provide a consolidated rack or station health indication, which can replace a long list of individual module bits. Check the platform's documentation.

#### Handling Module Loss and Startup

- A module that is missing, removed, or in fault state may leave its inputs at zero or at a configured substitute value. The program should check module health before using those inputs.
- During startup, some diagnostic bits report faults momentarily until the module and field power stabilize. Use a start-up delay or sequence-aware qualification to avoid nuisance alarms.
- Decide in advance what each output does on controller stop or communication loss. Many modules support configurable *fail-safe* behavior (outputs OFF, hold last value, or a substitute value). Verify the setting for each module.

---

### Configuration and Parameters

Diagnostic-capable modules usually offer parameters that must be set in the engineering software:

| Parameter | Effect |
| --- | --- |
| **Enable/disable diagnostics per channel** | Avoids false alarms on unused or low-current channels |
| **Wire break threshold or mode** | Selects the detection method or sensitivity |
| **Short circuit reaction** | Automatic retry, latched, or controlled by program reset |
| **Input filter time** | Affects both signal processing and which transitions the LED reflects |
| **Substitute value / failsafe behavior** | Output state on CPU stop or communication failure |
| **Diagnostic alarm enable** | Whether faults generate interrupts to the CPU |
| **Hardware interrupt settings** | Event-driven alarms on input edges |
| **Module identification** | Names and tags for the diagnostics display |

A mismatch between configured and installed hardware is a common cause of module fault LEDs. Download the hardware configuration after changes, and check that the physical module type and revision match.

---

### Troubleshooting with LEDs and Diagnostics

#### A Systematic Approach

```mermaid
flowchart TD
    A["Symptom: input or output not behaving"] --> B{"Module PWR and RUN LEDs normal?"}
    B -- "No" --> C["Check backplane, power supply, configuration, firmware, and module seating"]
    B -- "Yes" --> D{"Module or group fault indication?"}
    D -- "Yes" --> E["Read diagnostic data: field power, short circuit, wire break, parameter error"]
    D -- "No" --> F{"Point LED matches expected state?"}
    F -- "No" --> G["Measure at terminals: supply, common, signal level"]
    F -- "Yes" --> H["Check program logic, force state, address mapping, and field device"]
    E --> I["Correct cause: restore power, replace fuse, repair wiring, fix configuration"]
    G --> I
    H --> I
    C --> I
    I --> J["Clear fault, acknowledge alarm, verify normal operation"]
```

#### Symptom Table

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| All module LEDs off | No backplane or supply power; module not seated | Check rack power, backplane connection, and module seating |
| PWR on, RUN off | Module waiting for configuration, firmware mismatch, or internal fault | Download configuration; compare hardware type; check firmware; replace if the fault persists |
| Fault LED on, all points normal | Group-level diagnostic (for example, missing field power on a different group) | Read the diagnostic data to identify the group and cause |
| Input LED on, program bit does not change | Forced value, wrong address mapping, filtering, or logic-side fault | Check force table, I/O address configuration, filter time, and module health |
| Input LED off, sensor appears active | No field power or common, wrong polarity, sinking/sourcing mismatch, or input below threshold | Measure at the terminals; verify common wiring and sensor type |
| Output LED on, load not energized | Group field power missing, blown fuse, damaged output, open load wiring, or load fault | Measure at the output terminal; check fuse and common; inspect load |
| Output LED off, load energized | Leakage or a shorted output; incorrect LED type (command-driven) | Measure at the terminal; verify output status in software; replace output if shorted |
| One point always on or off | Failed channel or a shorted or open field circuit | Disconnect the field wiring and test the channel with a known load |
| Intermittent LED flicker | Loose terminal, noise, or marginal supply | Inspect terminals, check supply voltage under load, and review noise sources |
| Diagnostic alarm at every start-up | Field power arrives after control power | Add a start-up delay or sequence-aware qualification in the program |
| Wire-break alarm on a small load | ON-state current below the detection threshold | Add a parallel resistor or disable that channel's diagnostic if allowed |
| Short-circuit alarm at turn-on of a capacitive load | Inrush trips the protection | Add inrush limiting, soft start, or an interposing relay |
| Fault persists after wiring repair | Latched fault needing a reset | Acknowledge or reset through the program or the engineering software |
| Fault LED after module replacement | Configuration mismatch or wrong module revision | Verify hardware type, revision, and parameters |

#### Measurements to Complement LEDs

- **Terminal voltage** at the field supply, the common, and the output with the load connected.
- **Load current** with a clamp meter or a series meter, compared with the point and group ratings.
- **Continuity** with power removed and locked out, to detect wire breaks.
- **Insulation or isolation checks** only as the manufacturer permits, since test voltages may damage modules.

Follow lockout and tagout procedures and site electrical safety rules before opening circuits or making measurements.

---

### Forcing and Simulation

Most platforms allow I/O points to be **forced** (overridden) from the engineering software. Forcing is a useful commissioning tool, but it changes the relationship between the LED, the I/O image, and the field:

- A forced output may drive a load regardless of program logic, so personnel and equipment must be clear.
- A forced input holds a value in the program even though the field signal differs.
- A "FORCE" LED or software indicator usually shows that forces are active. Verify and remove forces after commissioning, according to site procedures.

Force states and the way LEDs reflect them differ by platform. Do not leave forces installed in production without documented authorization, and treat any active force as a risk to be reviewed.

---

### Documentation and Maintenance Practices

- **Keep an LED reference.** Put the module's LED table (or a link to it) in the maintenance documentation for the panel.
- **Label modules and points** with address, tag, and device so that an LED can be linked to a field device.
- **Record the as-built configuration**, including diagnostic parameters and substitute value settings.
- **Test diagnostics at commissioning** by simulating a wire break, removing field power, or tripping a group protection, and confirm that the LED, the data, and the program alarm respond as designed.
- **Log diagnostic events** to the HMI, historian, or controller event log, with time stamps.
- **Review recurring diagnostics** periodically. Repeated short-duration alarms often precede a hard failure.
- **Include replacement procedures** noting whether modules may be hot-swapped, how configuration is restored, and how to clear latched faults.
- **Stock spares** of the same type and revision, and keep firmware versions consistent.
- **Reflect the safety classification.** Do not treat standard diagnostics as safety functions; safety-relevant signals use certified safety modules.

---

### Common Design Mistakes

1. Assuming a lit output LED means the load is energized.
2. Assuming a dark input LED means the field device is off, without checking field power and common wiring.
3. Not reading diagnostic data in the program, so faults appear only as an LED that nobody sees.
4. Leaving unused channel diagnostics enabled and generating nuisance alarms.
5. Ignoring the minimum load current needed for wire-break detection.
6. Forgetting that a input group with no field power reads all FALSE, which looks like normal OFF inputs.
7. Not accounting for start-up sequencing in alarm logic.
8. Leaving forces active after commissioning.
9. Not documenting the module's LED conventions and configuration.
10. Relying on standard diagnostic LEDs and bits for safety-critical decisions.
11. Skipping testing of diagnostics during commissioning.
12. Ignoring latched faults that need an explicit reset.

---

### Design Checklist

1. Review each module's LED table and diagnostic capabilities from the manual.
2. Decide which diagnostics are needed per module, group, and channel.
3. Configure diagnostic parameters, thresholds, and substitute values in the engineering software.
4. Map diagnostic bits and alarms into the program and the HMI with clear text and location.
5. Qualify inputs on field power and module health.
6. Add feedback contacts for critical outputs that lack channel diagnostics.
7. Provide start-up delays or sequencing for diagnostic alarms.
8. Handle latched faults with an explicit acknowledge and reset sequence.
9. Test every diagnostic by simulating the fault during commissioning.
10. Label modules and points, and record LED conventions in the maintenance documents.
11. Control forcing and monitor the FORCE indication.
12. Use certified safety hardware for safety functions.

**Conclusion**

Status LEDs give an immediate, local view of module power, health, and point state, while diagnostic data gives the controller a structured view of faults such as missing field power, short circuits, wire breaks, and configuration errors. Used together, and interpreted according to the specific module's manual, they shorten troubleshooting and enable automatic protective responses. A reliable design reads and acts on diagnostic data in the program, understands what each LED does and does not prove, tests the diagnostics at commissioning, and documents the results. The module manual and platform documentation remain the authority for exact LED behavior and data layouts.

**Related Topics**

- Output current ratings and fusing
- Driving inductive and capacitive loads
- Common points and isolation groups
- Field power and control power separation
- Interposing relays
- Input filtering, debounce, and noise immunity
- Fail-safe output behavior and substitute values
- Fieldbus diagnostics and alarm handling
- Forcing, simulation, and commissioning tools
- Safety-rated I/O and diagnostic coverage