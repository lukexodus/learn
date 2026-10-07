## Soft Starters


A **soft starter** is a solid-state motor controller that reduces the stress of starting (and stopping) an AC induction motor by gradually raising the voltage applied to the stator. It uses pairs of anti-parallel thyristors (SCRs) in each phase to chop the AC waveform, so the motor sees a lower effective voltage at first and a smoothly rising voltage during the ramp. Because torque is proportional to the square of voltage, the starter limits both starting current and starting torque, reducing mechanical shock, voltage dips, and inrush on the supply. Unlike a variable frequency drive (VFD), a soft starter does not change frequency, so after the ramp the motor runs at full line speed. PLCs command soft starters through discrete I/O or fieldbus and monitor their status, current, and faults.

### Role in a PLC System

The PLC issues start/stop commands and reads back status (ready, running, at-speed, fault). The soft starter handles the voltage ramp, current limiting, and internal motor protection on its own.

```mermaid
flowchart LR
    A[Three-Phase Supply] --> B[Short-Circuit Protection]
    B --> C[Soft Starter: SCR Power Section]
    C --> D[Three-Phase Motor]
    C --> E[Bypass Contactor: Internal or External]
    E --> D
    F[PLC Outputs: Start / Stop / Reset] --> G[Soft Starter Control Terminals or Fieldbus]
    G --> C
    C --> H[Status Relays: Run, Fault, Top-of-Ramp]
    C --> I[Optional: Current Output 4-20 mA]
    H --> J[PLC Inputs]
    I --> J
    J --> K[PLC Program: Sequencing, Alarms, Interlocks]
    K --> F
```

### Why Soft Starters Are Used

| Problem with Direct-On-Line (DOL) Start | Soft Starter Benefit |
| --- | --- |
| Inrush current of about 5 to 8 times rated current | Current limited, commonly to about 2 to 4.5 times rated (setting-dependent) |
| Voltage dip on weak supplies | Smaller dip, less disturbance to other equipment |
| Mechanical shock to couplings, gearboxes, belts, and chains | Gradual torque rise |
| Water hammer in pumping systems on sudden start or stop | Controlled ramp-up and ramp-down |
| Belt slip or product spillage on conveyors | Smooth acceleration |
| Utility demand and starting-current penalties | Reduced peak current |

Soft starters do not increase starting torque; they reduce it. A load that needs high breakaway torque may not start on a soft starter unless the initial torque setting and current limit are high enough.

### Operating Principle

Each phase has two SCRs connected in anti-parallel, so one conducts the positive half-cycle and the other the negative half-cycle. The controller delays the firing point in each half-cycle by a **firing angle** $\alpha$ after the voltage zero crossing. A larger delay reduces the RMS voltage at the motor; reducing the delay raises it.

For a purely resistive load, the RMS output voltage versus firing angle is:

$$V_{out} = V_{in}\sqrt{\frac{1}{\pi}\left(\pi - \alpha + \frac{\sin 2\alpha}{2}\right)}$$

Motor loads are inductive, so the current lags and the real relationship is more complex, but the principle holds: a larger firing angle gives a lower effective voltage. As the ramp proceeds, $\alpha$ decreases until the SCRs conduct fully ($\alpha \approx 0$), at which point the motor sees essentially full line voltage.

**Example**

For $\alpha = 90°$ ($\pi/2$ rad) on a resistive load:

$$V_{out} = V_{in}\sqrt{\frac{1}{\pi}\left(\frac{\pi}{2} + 0\right)} = V_{in}\sqrt{0.5} \approx 0.707\,V_{in}$$

Torque scales roughly with voltage squared, so at 70.7% voltage the available torque is about $0.707^2 \approx 0.5$ (50%) of the full-voltage value at the same slip. This is a resistive-load illustration and only approximates the behavior with a motor.

### Effect on Current and Torque

Because the motor's impedance at standstill is roughly constant, starting current is roughly proportional to applied voltage, and starting torque to its square:

$$I_{start} \approx k_V\, I_{LR}, \qquad T_{start} \approx k_V^2\, T_{LR}$$

where $k_V$ is the fraction of line voltage applied and $I_{LR}$, $T_{LR}$ are the locked-rotor current and torque at full voltage.

**Example**

A motor has $I_{LR} = 7\times I_{rated}$ and $T_{LR} = 180\%$ of rated torque. The soft starter applies 50% voltage at the start of the ramp:

$$I_{start} \approx 0.5\times7 = 3.5\times I_{rated}, \qquad T_{start} \approx 0.25\times180\% = 45\%\ \text{of rated torque}$$

If the load needs 60% of rated torque to break away, the motor will not begin to turn at this setting, and the initial voltage or current limit must be raised. These figures are illustrative; actual behavior depends on the motor design and the starter's algorithm.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Voltage Ramp Start Profile (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Voltage Ramp Start Profile (svg_diagram)</text>
<line x1="60" y1="270" x2="600" y2="270" stroke="#333" />
<line x1="60" y1="270" x2="60" y2="40" stroke="#333" />
<text x="330" y="305" text-anchor="middle">Time</text>
<text x="20" y="155" transform="rotate(-90 20 155)" text-anchor="middle">Voltage / Current</text>
<polyline points="60,270 100,190 380,70 600,70" fill="none" stroke="#1a73e8" stroke-width="2.5" />
<text x="400" y="62" fill="#1a73e8">Motor voltage (ramp to full)</text>
<polyline points="60,270 100,80 200,80 300,90 380,180 600,200" fill="none" stroke="#d93025" stroke-width="2" stroke-dasharray="6,4" />
<text x="420" y="192" fill="#d93025">Motor current (limited, then falls)</text>
<line x1="100" y1="270" x2="100" y2="190" stroke="#888" stroke-dasharray="3,3" />
<text x="100" y="286" text-anchor="middle">Initial</text>
<line x1="380" y1="270" x2="380" y2="70" stroke="#888" stroke-dasharray="3,3" />
<text x="380" y="286" text-anchor="middle">Top of ramp</text>
</svg>

The curves are schematic. Real current profiles depend on the load, motor, and the selected start mode.

### Start Modes

| Mode | Principle | Typical Use |
| --- | --- | --- |
| Voltage ramp | Voltage rises linearly from an initial value to full over a set time | General-purpose, light to medium loads |
| Current limit | Voltage rises until current reaches a set limit, then holds current there until the motor accelerates | Weak supplies, generator-fed systems |
| Current ramp | The current limit itself is ramped over time | Loads needing a gradual torque rise with controlled current |
| Torque control | Starter estimates torque and follows a torque ramp | Pumps, conveyors needing smooth, linear torque |
| Kick start (boost) | Short full-voltage or high-voltage pulse at the start | Breaking free high-static-friction loads |
| Dual-ramp / dual-parameter set | Two selectable parameter sets | Loaded versus unloaded starts, or two motors |
| Pump control | Optimized start and stop profiles | Reduces pressure surges in pump systems |

Some manufacturers offer proprietary algorithms with different names, so the model's manual governs the exact behavior and terminology.

### Stop Modes

| Mode | Behavior | Use |
| --- | --- | --- |
| Coast to stop | Power is removed and the motor decelerates naturally | Fans, most general loads |
| Soft stop (voltage ramp down) | Voltage is reduced gradually over a set time | Pumps (limits water hammer), conveyors (prevents product tipping) |
| Pump stop | Optimized deceleration profile | Centrifugal pump systems |
| DC brake / braking stop | DC injection to brake the motor faster | Loads needing shorter stopping time; increases motor heating |
| Smooth brake | Reverse-field braking in some models | Specific high-inertia loads |

**Key Points**

- Soft stop only extends the deceleration for loads with low inertia or with load torque that would otherwise stop the motor quickly. A high-inertia fan still coasts for a long time regardless of the ramp-down setting.
- Braking modes add heating and require attention to the motor's duty limits and the starter's rating.

### Construction and Components

| Component | Function |
| --- | --- |
| SCR (thyristor) power modules | Three anti-parallel pairs, or two pairs on economy two-phase controlled designs |
| Heatsink and fan | Remove heat generated by voltage drop across the SCRs during starting |
| Control board / microprocessor | Firing control, current sensing, protection, communication |
| Current transformers | Measure motor current for limit, protection, and metering |
| Bypass contactor (internal or external) | Shorts the SCRs after the ramp to remove SCR losses and heat |
| Snubber networks | Protect SCRs from voltage transients and dv/dt |
| Control terminals | Start, stop, reset, programmable inputs and relay outputs |
| Keypad, display, or software interface | Parameter setting and diagnostics |
| Communication module | Fieldbus or Ethernet connection to the PLC |

#### Two-Phase Versus Three-Phase Control

| Type | Description | Considerations |
| --- | --- | --- |
| Three-phase controlled | SCRs in all three phases | Balanced, best waveform; most flexible; higher cost |
| Two-phase controlled | SCRs in two phases; third phase is uncontrolled or bypassed | Lower cost, current unbalance during the ramp; not suitable for reduced-starting-current mandates on some sites |

Two-phase units can produce unbalanced currents and additional heating during the ramp, and some do not support all start modes. Check the manufacturer's data.

#### Bypass Operation

During starting, the SCRs conduct motor current and dissipate heat approximately equal to their voltage drop times the current:

$$P_{SCR} \approx 3\times V_{T}\times I$$

where $V_T$ is the on-state voltage drop per SCR (commonly about 1 to 1.5 V). At full speed, a bypass contactor closes across the SCRs, eliminating this loss and allowing a smaller heatsink and enclosure.

**Example**

A soft starter runs a motor continuously at 100 A without bypass, with $V_T = 1.2$ V:

$$P_{SCR} \approx 3\times1.2\times100 = 360\ \text{W}$$

This heat must be removed from the panel continuously, which is why most designs use a bypass contactor for continuous running. With a bypass, the heat during running is minimal.

When bypassed, the electronic overload protection in the soft starter must continue to work, which is handled by the starter's current transformers remaining in the circuit (design-dependent). Confirm this in the manual, because some designs require an external overload relay when bypassed.

### Sizing and Selection

#### Current Rating

Select the starter by motor rated current and by the **duty** (starting current, ramp time, and starts per hour). Manufacturers rate soft starters with a starting-current class or a duty designation, for example:

| Rating Concept | Meaning |
| --- | --- |
| Rated operational current $I_e$ | Continuous current in the specified condition (bypassed or not) |
| Starting capability | For example "3.5 × $I_e$ for 30 s" (typical rating expression; varies by model) |
| Utilization category | AC-53a (in-line, with SCRs continuously) and AC-53b (bypassed) under IEC 60947-4-2 |
| Starts per hour | Limit due to thermal accumulation in the SCRs |
| Ambient temperature and altitude | Derating applies above the rated conditions |

Under IEC 60947-4-2, the AC-53 designation encodes the load in a form such as:

$$\text{AC-53a: } I_e\text{-}\ k_I\text{:}\ t_s\text{-}\ D\%\text{-}\ N_{starts}$$

for example "AC-53a 50-3.5:30-50-10" meaning 50 A rated current, 3.5 times current for a 30 s start, 50% on-load duty cycle, and 10 starts per hour (illustrative form; consult the standard and the datasheet for the exact notation).

#### Selection Steps

1. Determine motor rated current, voltage, and power from the nameplate.
2. Determine the load type (centrifugal pump or fan, conveyor, crusher, compressor) and the required starting torque and time.
3. Estimate the acceleration time from inertia and torque.
4. Choose a starter whose rating covers the required current for the required time and starts per hour.
5. Check ambient temperature, altitude, and enclosure ventilation for derating.
6. Decide the bypass arrangement, protection integration, and communication interface.
7. Verify short-circuit protection coordination.

#### Load Type Considerations

| Load | Starting Torque Need | Soft Starter Suitability |
| --- | --- | --- |
| Centrifugal pump | Low at start, rises with speed squared | Excellent; soft stop reduces water hammer |
| Centrifugal fan | Low at start but high inertia | Good, but long ramps needed; watch heating |
| Conveyor (unloaded) | Low to moderate | Good |
| Conveyor (loaded, inclined) | High breakaway torque | Needs adequate initial torque or kick start; VFD may be better |
| Screw compressor | Moderate, often unloaded start | Good |
| Piston compressor | High, pulsating | Requires care; often unloaded start |
| Crusher, mill | High starting torque and inertia | May need a heavy-duty starter, or a VFD or wound-rotor solution |
| Hoist or crane | Full torque at zero speed, holding control needed | Generally unsuitable; use a VFD |

For a centrifugal pump the load torque grows approximately with the square of speed:

$$T_L \propto n^2$$

so the motor's reduced torque at low speed is usually adequate, which is why pumps and fans are the classic soft-starter applications.

#### Acceleration Time Estimate

The time to accelerate the total inertia $J$ from standstill to speed depends on the average accelerating torque:

$$t_{acc} \approx \frac{J\,\Delta\omega}{T_{avg,acc}}, \qquad T_{avg,acc} = T_{motor,avg} - T_{load,avg}$$

Soft starters reduce $T_{motor}$, so acceleration takes longer than DOL. A long acceleration heats the motor and the SCRs. The ramp time and current limit must be chosen so the motor reaches full speed inside the starter's and motor's thermal limits.

### Configuration Parameters

| Parameter | Description | Typical Approach |
| --- | --- | --- |
| Motor rated current | Sets overload and current-limit reference | Enter the nameplate current, not a rounded value |
| Initial voltage / torque | Starting point of the ramp | Set just high enough to make the motor begin to turn |
| Ramp time | Duration to reach full voltage | Long enough for a smooth start, short enough to avoid overheating |
| Current limit | Maximum current during starting | Balanced against torque needed to accelerate |
| Kick-start level and time | Boost pulse | Use sparingly, only where breakaway requires it |
| Stop mode and time | Soft-stop ramp | Set from the process need (for example water hammer) |
| Overload class | Trip curve class (10, 15, 20, 30) | Match to starting duty |
| Underload / overcurrent limits | Detect dry running, belt break, jams | Set from measured running current |
| Phase-sequence, phase-loss, and unbalance protection | Guard against supply problems | Enable per the application |
| Starts-per-hour limit | Thermal protection for repeated starts | Set from motor and starter data |
| Control source | Terminals, fieldbus, keypad | Match to the PLC interface |
| Bypass mode | Internal, external, or none | Match to the installed hardware |

Commissioning usually proceeds by starting with conservative settings (moderate ramp time, moderate current limit) and adjusting after observing the actual start current and time.

### Protection Functions

Most electronic soft starters include motor and self-protection.

| Function | Protects Against |
| --- | --- |
| Electronic motor overload (thermal model) | Sustained overcurrent |
| Locked rotor / stall (during run) | Mechanical jam |
| Overcurrent / shear pin | Sudden jam |
| Undercurrent / underload | Dry-running pumps, broken belts or couplings |
| Phase loss and phase unbalance | Supply faults |
| Phase sequence | Wrong rotation on start |
| Undervoltage / overvoltage | Supply problems |
| SCR shorted or open | Power-section failure |
| Heatsink overtemperature | Insufficient cooling |
| Excess starts per hour | Cumulative thermal load |
| Motor thermistor input (PTC/PT100 on some models) | Winding overtemperature |
| Ground fault (on some models) | Insulation failure |
| Bypass contactor fault | Failure to close or open |

An internal protection function complements, but does not automatically replace, the branch-circuit short-circuit protection, which must still be provided upstream. Code acceptance of the built-in overload as the sole motor overload protection depends on the device listing and local rules.

**Key Points**

- Electronic soft starters do not clear short circuits. Upstream fuses or a breaker are always needed, and coordination tables from the manufacturer specify which devices achieve Type 1 or Type 2 coordination.
- SCRs are very sensitive to overcurrent. **Semiconductor fuses** (fast-acting, low $I^2t$) may be required to protect the SCRs for Type 2 coordination.
- Thermal overload memory should be respected on restarts; resetting a trip and immediately starting again can overheat a motor.

### Wiring Configurations

#### Inline (Line-Connected) Installation

The soft starter is wired directly in series between the supply and the motor, carrying full motor current. This is the most common arrangement.

```plaintext
L1 L2 L3 --[Fuses / Breaker]--[Soft Starter]--[Bypass (internal)]--> Motor T1 T2 T3
```

#### Inside-Delta Connection

The soft starter is connected in series with each motor winding of a delta-connected motor, so it carries the phase current, about $1/\sqrt{3}$ (57.7%) of line current:

$$I_{phase} = \frac{I_{line}}{\sqrt{3}}$$

This allows a smaller starter for a given motor, but requires access to all six motor terminals and six power cables, and not all models support it.

| Aspect | Inline | Inside Delta |
| --- | --- | --- |
| Starter current rating | Full motor line current | About 58% of motor line current |
| Motor leads | Three | Six |
| Availability | All models | Selected models |
| Wiring complexity | Simple | Higher, and the phase order of the windings is critical |

#### Control Wiring

| Signal | Typical Wiring |
| --- | --- |
| Start/stop | Two-wire (maintained) or three-wire (momentary start, NC stop) input; some models use a maintained run input and a separate soft-stop input |
| Reset | Momentary input or a keypad reset |
| Control supply | Separate 24 VDC or 110/230 VAC control supply, per model |
| Relay outputs | Run, top-of-ramp (at speed), fault, programmable |
| Analog output | 4–20 mA proportional to motor current, on some models |
| Thermistor input | PTC input for motor winding protection |
| Communication | Modbus RTU, PROFIBUS, PROFINET, EtherNet/IP, DeviceNet, and others via option modules |

The control power should be independent of the main circuit so control and diagnostics remain alive when the main supply is interrupted or being isolated.

#### Line Contactor

A line (isolation) contactor upstream of the soft starter is often recommended, sometimes required, so power can be fully removed from the motor circuit when stopped. Leakage current through off-state SCRs and snubber networks means the motor terminals are not truly isolated when the starter is idle. The contactor can be controlled by the starter's run relay or by the PLC, and it must not be opened while the SCRs are conducting under load, except for emergency stops.

### PLC Integration

#### Hardwired Interface

```iecst
PROGRAM PRG_SoftStarter
VAR
    RunReq        : BOOL;    // sequence or operator request
    SS_Ready      : BOOL;    // DI: starter ready (no fault)
    SS_Running    : BOOL;    // DI: run relay
    SS_TopOfRamp  : BOOL;    // DI: at speed / bypass closed
    SS_Fault      : BOOL;    // DI: fault relay (TRUE = fault)
    EStop_OK      : BOOL;
    ResetPB       : BOOL;
    StartCmd      : BOOL;    // DO: start input on the soft starter
    ResetCmd      : BOOL;    // DO: reset input on the soft starter
    LineContactor : BOOL;    // DO: upstream isolation contactor
    tRamp         : TON;
    tStop         : TON;
    FaultRamp     : BOOL;
    rReset        : R_TRIG;
END_VAR

rReset(CLK := ResetPB);

// Close the line contactor first, then start the soft starter
LineContactor := RunReq AND EStop_OK AND NOT SS_Fault;
StartCmd      := LineContactor AND SS_Ready AND NOT FaultRamp;

// Supervise the ramp: top-of-ramp must arrive within expected time
tRamp(IN := StartCmd AND NOT SS_TopOfRamp, PT := T#30S);
IF tRamp.Q THEN FaultRamp := TRUE; END_IF;

// Reset only when the request is removed
ResetCmd := rReset.Q AND NOT RunReq;
IF ResetCmd THEN FaultRamp := FALSE; END_IF;
END_PROGRAM
```

**Output**

On a run request with the e-stop healthy and no fault, the line contactor closes and the start input is given once the starter reports ready. If the top-of-ramp signal does not arrive within 30 s, `FaultRamp` latches and the start command is removed. A reset is accepted only with the run request removed. The 30 s limit is illustrative; use the configured ramp time plus a margin. Physical wiring of the ready, fault, and top-of-ramp signals varies by model.

#### Start Sequencing With Line Contactor

The sequence needs care at stop. For a soft stop, keep the line contactor closed until the ramp-down has finished:

```iecst
// Hold the line contactor through the soft-stop ramp
tStop(IN := NOT RunReq AND SS_Running, PT := T#60S);   // longer than the soft-stop time
LineContactor := (RunReq OR (SS_Running AND NOT tStop.Q)) AND EStop_OK AND NOT SS_Fault;
```

An emergency stop should open the line contactor immediately (Category 0), because a soft-stop ramp is not appropriate for an emergency stop unless the risk assessment defines it.

#### Fieldbus Interface

Fieldbus-connected soft starters expose a **control word** (start, stop, reset, mode selection) and a **status word** (ready, running, at-speed, fault, warning), along with process values such as motor current, thermal capacity used, and fault codes.

```iecst
// Illustrative control word handling (bit meanings are model-specific)
CtrlWord := 0;
IF StartReq THEN CtrlWord := CtrlWord OR 16#0001; END_IF;   // run
IF ResetReq THEN CtrlWord := CtrlWord OR 16#0008; END_IF;   // reset

AtSpeed := (StatusWord AND 16#0004) <> 0;
Faulted := (StatusWord AND 16#0008) <> 0;
```

The bit assignments above are placeholders, since each manufacturer defines its own profile. Use the device's documented profile, and monitor communication with a watchdog so a loss of communication results in a defined state (stop or hold), configured in the starter's fail-safe parameters.

#### Useful Diagnostic Data for the PLC

| Data | Use |
| --- | --- |
| Motor current (each phase) | Load monitoring, unbalance detection |
| Motor thermal capacity used | Restart inhibit, early warning |
| Last start time and peak current | Trend of load and mechanical condition |
| Starts counter and run hours | Preventive maintenance |
| Fault and warning codes | Fast troubleshooting |
| Supply voltage and frequency | Power quality visibility |
| Heatsink temperature | Ventilation problems |

### Comparison With Other Starting Methods

| Attribute | DOL | Star-Delta | Autotransformer | Soft Starter | VFD |
| --- | --- | --- | --- | --- | --- |
| Starting current | 5–8 × $I_e$ | About 1/3 of DOL | Reduced by tap ratio squared | Adjustable, commonly 2–4.5 × $I_e$ | Up to about 1–1.5 × $I_e$ |
| Starting torque control | None | Fixed (about 1/3) | Fixed steps | Adjustable, smooth | Full, including high torque at low speed |
| Transition shock | None at start | Current spike on changeover (open transition) | Depends on transition | None (smooth) | None |
| Speed control after start | No | No | No | No | Yes |
| Cost | Lowest | Low | Moderate | Moderate | Highest |
| Harmonics | None | None | None | During the ramp only | Continuous, filters may be needed |
| Soft stop | No | No | No | Yes | Yes |
| Motor leads | 3 | 6 | 3 | 3 (6 for inside-delta) | 3 |
| Typical use | Small motors, strong supply | Unloaded starts | Large motors | Pumps, fans, conveyors | Variable-speed processes |

**Key Points**

- Choose a soft starter when smooth acceleration and reduced inrush are needed but the process runs at a fixed speed.
- Choose a VFD when speed control, high starting torque at low speed, or energy savings from speed reduction are needed.
- Soft starters generate harmonics only during the ramp, and generally have a smaller power-quality impact than VFDs.

### Special Applications and Considerations

#### Multiple Motors

- **Sequential starting** of several motors from one soft starter through a switching arrangement is possible in some designs, but each motor needs its own overload protection and interlocked contactors.
- **Simultaneous starting** of parallel motors requires the starter to be sized for the sum of the currents, and individual overload relays for each motor.

#### Generator Supply

Generators have limited short-term overload capacity and voltage regulation. Current-limit start mode, sized against the generator's capability, helps avoid voltage collapse and frequency dip. Consult the generator manufacturer about the allowable step load.

#### Reversing

Most soft starters do not reverse directly. Reversal is done with two upstream contactors to swap phases, with interlocks and dead time, ensuring the soft starter is stopped and the motor at rest (or the starter is a model with reversing support) before the direction changes. Some models allow reversal only when the motor is stationary.

#### Frequent Starts and Duty

The thermal load of repeated starts accumulates in the SCRs and heatsink. Check the starts-per-hour rating for the actual ramp time and current. Long ramp times, high current limits, and limited cooling all reduce the allowed starts.

#### High Ambient Temperature and Altitude

Derating typically applies above roughly 40 °C ambient and above about 1000 m altitude (values differ by manufacturer). Panel ventilation or cooling must dissipate the losses, especially during starting, and when running without bypass.

#### Power Factor Correction Capacitors

Do not connect power-factor-correction capacitors on the motor side of a soft starter, because the SCR switching interacts with them and can damage components. If correction is used, place it on the supply side and switch it in after the motor is bypassed, per the manufacturer's instruction.

#### Motors With Long Cables

Long motor cables have capacitance that can affect SCR behavior. Check the manufacturer's maximum cable length.

### Installation and Wiring Practices

- Follow the manufacturer's required clearances for airflow and mounting orientation.
- Use the specified upstream protection (including semiconductor fuses where required) for coordination.
- Provide a separate control supply, with control wiring kept apart from power cables.
- Use shielded cable for analog and communication signals.
- Torque terminals to specification, since high current makes loose connections a fire risk.
- Provide an isolating line contactor or disconnect for maintenance and safety, and lock out before working on the motor or starter.
- Ground the starter and enclosure according to the manual and applicable code.
- Confirm the phase sequence, since some starters trip on incorrect sequence.
- Do not switch the motor side with a contactor while the starter is running, unless the manual permits it.
- Do not perform insulation resistance testing with the starter connected; SCRs and electronics can be damaged. Disconnect the starter first.

### Commissioning Procedure

| Step | Action |
| --- | --- |
| 1 | Verify wiring, protection devices, control supply, and nameplate data against the design |
| 2 | Enter motor rated current, voltage, and overload class in the starter |
| 3 | Set conservative starting parameters (initial voltage, ramp time, current limit) |
| 4 | Verify motor rotation direction (with the load uncoupled where possible) |
| 5 | Perform a start, observing start current, start time, and mechanical behavior |
| 6 | Adjust ramp time, initial torque, and current limit for the desired start profile |
| 7 | Configure the stop mode and verify the stop behavior |
| 8 | Verify the bypass closes at top of ramp and the running current is normal |
| 9 | Test protection functions (overload, phase loss, e-stop) safely |
| 10 | Verify PLC status signals, alarms, and communications |
| 11 | Record final settings and measured values |

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Motor does not start or hums | Initial torque or current limit too low, phase loss, load jammed, wrong parameters | Raise the initial voltage or limit, check phases, check the mechanical load |
| Trips on overcurrent during start | Current limit too high for load, ramp too short, mechanical binding, supply sag | Extend the ramp, adjust the limit, check the load |
| Trips on overload during start | Long acceleration, overload class too low | Adjust ramp, class, or reconsider the starter size |
| Starter overheats | Frequent starts, long ramps, no bypass, inadequate ventilation, high ambient | Check starts per hour, bypass operation, fan and airflow |
| Bypass does not close | Bypass fault, control wiring, top-of-ramp condition not reached | Check bypass status and diagnostic codes |
| Phase-loss or unbalance trip | Supply fault, loose terminal, blown fuse, motor winding issue | Measure voltages and currents, inspect fuses and terminals |
| Phase-sequence trip | Incorrect supply phase order | Correct the supply phases at the input |
| Shorted SCR fault | SCR failure from overcurrent or transient | Test SCRs with the supply off, replace the power module, review protection |
| Motor runs at full voltage immediately | Bypass or SCR shorted, parameters set to DOL | Check for SCR short, verify settings |
| Motor stops abruptly on stop command | Stop mode set to coast, or soft stop not configured, or line contactor opened too early | Check the stop mode and PLC sequence |
| Water hammer on stop | Soft stop time too short or not enabled | Set pump-stop mode and adequate time |
| Nuisance trips at start-up of a fan | Ramp time too long causing thermal overload, or current limit too low | Balance ramp and limit, or consider a larger starter or VFD |
| Communication lost | Cable, address, or baud settings, fieldbus configuration | Check the network and starter communication settings |
| Motor terminals live while stopped | SCR leakage and snubber current | Use an upstream line contactor for isolation, and lock out for maintenance |

### Maintenance Practices

- Inspect and clean heatsinks and fans, and check filters in the panel.
- Check terminal tightness periodically, particularly on power connections.
- Monitor starter and motor thermal data through the PLC or the starter's display.
- Record starts counters and run hours and compare them to maintenance intervals.
- Review event and fault logs for trends such as increasing start currents or repeated trips.
- Check the bypass contactor contacts and operation.
- Follow the manufacturer's guidance on capacitor and fan replacement intervals.
- Keep the firmware and parameter backups under version control, and save parameters before replacing hardware.

### Common Pitfalls

- Expecting a soft starter to raise starting torque, when it always reduces it.
- Applying a soft starter to high-breakaway-torque loads without kick start or adequate initial settings.
- Using long ramp times that overheat the motor or starter.
- Omitting the bypass contactor on continuously running applications, leaving high heat dissipation in the panel.
- Neglecting semiconductor fuses when the manufacturer requires them for SCR protection.
- Treating the soft starter as an isolating device, when off-state leakage means the motor terminals can still be live.
- Setting the overload from a rounded value rather than the nameplate current.
- Opening a line contactor at the same instant as a soft-stop command, defeating the ramp-down.
- Installing power-factor-correction capacitors on the motor side.
- Ignoring starts-per-hour limits in the PLC sequence.
- Doing insulation resistance tests with the starter connected.
- Forgetting phase-sequence sensitivity and dependence on supply quality.
- Using a soft starter where speed control or holding torque is required, and a VFD is the correct choice.

### Conclusion

A soft starter reduces starting current and mechanical shock by gradually raising the voltage on the motor through anti-parallel SCRs, then bypasses the SCRs for efficient running. Correct application depends on matching the starter's rating and duty to the motor and load, choosing the start and stop modes that suit the process, keeping ramp times within thermal limits, coordinating upstream protection, and integrating status and diagnostics with the PLC while keeping isolation and emergency-stop functions independent of the starter's electronics. Ratings, parameters, and behavior differ between manufacturers and models, so datasheets, manuals, and the applicable standards remain the authoritative references for any real installation.

**Related Topics**

- Variable frequency drive fundamentals and motor control modes
- Star-delta and autotransformer starters
- Motor overload protection and starter coordination (Type 1 and Type 2)
- IEC 60947-4-2 utilization categories and duty ratings
- Fieldbus integration of motor starters and drives
- Pump control, water hammer, and soft-stop tuning
- Semiconductor fuse selection and SCR protection
- Motor thermal modeling and start-inhibit logic
- Power quality, harmonics, and generator-supplied motor starting
- Motor control center (MCC) design and panel thermal management