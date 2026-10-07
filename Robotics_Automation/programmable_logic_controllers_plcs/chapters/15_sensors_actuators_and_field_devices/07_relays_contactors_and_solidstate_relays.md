## Relays, Contactors, and Solid-State Relays


Relays, contactors, and solid-state relays (SSRs) are switching devices that let a low-power PLC output control a higher-power or differently rated load. An **electromechanical relay (EMR)** uses an electromagnet to move mechanical contacts. A **contactor** is a heavy-duty relay designed to make and break motor and power circuits repeatedly. A **solid-state relay** switches the load with semiconductors (triac, thyristor, MOSFET, or IGBT) and has no moving contacts. They provide isolation between the control side and the load side, current and voltage amplification, and a defined interface between PLC logic and field power.

### Role in a PLC System

A PLC output module has limited current and voltage capability per point. Interposing devices extend it: the output energizes a coil (or an SSR input LED), and the device's power contacts switch the load, such as a motor starter coil, heater, lamp, solenoid, or valve.

```mermaid
flowchart LR
    A[PLC Program] --> B[PLC Output Module]
    B --> C[Relay Coil / Contactor Coil / SSR Input]
    C --> D[Power Contacts or Semiconductor Switch]
    E[Load Power Supply] --> D
    D --> F[Load: Motor, Heater, Lamp, Solenoid]
    D --> G[Auxiliary Contact]
    G --> H[PLC Input Module Feedback]
    H --> A
```

### Electromechanical Relays

#### Construction and Operation

An EMR contains a coil, an armature, a return spring, and one or more contact sets. Energizing the coil produces magnetic force that pulls the armature and changes contact state. De-energizing lets the spring restore the contacts.

Coil current for a DC coil follows Ohm's law:

$$I = \frac{V}{R}, \qquad P = V \times I$$

**Example**

A 24 VDC relay coil has a resistance of 720 Ω.

$$I = \frac{24}{720} \approx 33.3\ \text{mA}, \qquad P = 24 \times 0.0333 \approx 0.8\ \text{W}$$

A PLC transistor output rated at 500 mA can drive this coil directly, subject to the module's per-point and per-module limits.

#### Contact Forms

| Form | Name | Description |
| --- | --- | --- |
| Form A (SPST-NO) | Normally open | Closes when the coil is energized |
| Form B (SPST-NC) | Normally closed | Opens when the coil is energized |
| Form C (SPDT) | Changeover | Common terminal switches between NO and NC |
| DPDT, 3PDT, 4PDT | Multi-pole changeover | Several independent circuits switched together |

Pole count is the number of independent circuits; throw count is the number of positions each pole can connect to.

#### Relay Types

| Type | Characteristics | Typical Use |
| --- | --- | --- |
| General-purpose plug-in | Socket-mounted, replaceable, LED indicator options | Interposing between PLC and loads |
| Slim / interface relay | Narrow DIN-rail module, often 6 mm wide, integrated socket | High-density panel wiring |
| Latching (bistable) | Retains position without coil power; may have one or two coils | Low-power holding, memory of state |
| Reed relay | Sealed reed contacts, fast, low current | Signal switching, test equipment |
| Time-delay relay | On-delay, off-delay, interval, or cyclic timing | Sequencing, motor start delays |
| Safety relay | Force-guided (positively driven) contacts, redundancy, monitoring | Emergency stop and guard circuits |
| Power relay | Higher current contacts (typically 10–30 A class) | Small motors, heaters |

**Key Points**

- **Force-guided (mechanically linked) contacts** ensure that NO and NC contacts cannot be closed simultaneously, which allows a monitoring circuit to detect a welded contact. This is required in safety relays and contactors used in safety functions.
- Latching relays hold their last state through power loss; the state at power-up should be considered in the design.

#### Coil Ratings and Behavior

| Parameter | Meaning |
| --- | --- |
| Rated coil voltage | Nominal voltage (for example, 12, 24 VDC; 24, 120, 230 VAC) |
| Pick-up voltage | Minimum voltage at which the relay operates |
| Drop-out (release) voltage | Voltage below which the relay releases |
| Operate and release time | Typically a few milliseconds up to tens of milliseconds |
| Coil power | Determines heating and PLC output loading |

AC and DC coils are not interchangeable. AC coils are often shaded-pole or use inrush characteristics; DC coils draw constant current.

#### Contact Ratings

Contact ratings depend on load type and voltage. The same contact may switch a much higher resistive current than inductive current.

| Load Type | Effect on Contacts |
| --- | --- |
| Resistive (heater) | Lowest stress |
| Inductive (coils, motors, solenoids) | Arcing on opening due to stored energy; derating required |
| Capacitive / lamp loads | High inrush current can weld contacts |
| Low-level signals | Need gold-plated or low-current-rated contacts to avoid oxide film problems |

Inductive turn-off creates a voltage spike:

$$V = -L\,\frac{di}{dt}$$

**Electrical life** (switching under load) is far shorter than **mechanical life** (switching without load); datasheets typically list both, for example on the order of 10⁵ electrical operations versus 10⁷ mechanical operations for a general-purpose relay (values vary by model and load).

Do not exceed the rated voltage, current, or switching power on datasheet curves. A relay rated for 250 VAC may have a much lower DC breaking rating because DC arcs do not self-extinguish at a zero crossing.

### Contactors

A contactor is built for frequent switching of high-power loads, especially motors. It has larger contacts, arc chutes or arc-quenching features, and a robust coil.

#### Main Components

| Component | Function |
| --- | --- |
| Power (main) contacts | Carry load current, typically 3 poles (some 4) |
| Auxiliary contacts | Low-current contacts for control circuits and PLC feedback |
| Coil | Electromagnet driving the contact carrier |
| Arc chutes / arc suppressors | Extinguish arcs during opening |
| Overload relay (added separately) | Protects the motor against sustained overcurrent |
| Mechanical interlock (optional) | Prevents two contactors closing together (forward/reverse) |

#### Utilization Categories (IEC 60947-4-1)

| Category | Typical Application |
| --- | --- |
| AC-1 | Non-inductive or slightly inductive loads (resistive heaters) |
| AC-3 | Squirrel-cage motors: starting and switching off while running |
| AC-4 | Squirrel-cage motors: starting, plugging, and inching (severe duty) |
| AC-15 | Control of AC electromagnetic loads (coils, solenoids) |
| DC-1, DC-3, DC-5, DC-13 | Non-inductive, shunt motors, series motors, DC electromagnets |

A contactor's current rating varies by category. The same contactor may be rated for a higher current in AC-1 than in AC-3 or AC-4. Select using the category that matches the load.

#### Motor Starter Sizing

Full-load current for a three-phase motor is estimated by:

$$I = \frac{P}{\sqrt{3}\,V_{LL}\,\eta\,\cos\varphi}$$

where $P$ is shaft power (W), $V_{LL}$ is line-to-line voltage, $\eta$ is efficiency, and $\cos\varphi$ is power factor. Use the motor nameplate current in practice, and apply the applicable electrical code for conductor and protective device sizing.

**Example**

A 7.5 kW, 400 V motor with $\eta = 0.90$ and $\cos\varphi = 0.85$:

$$I = \frac{7500}{1.732 \times 400 \times 0.90 \times 0.85} \approx 14.2\ \text{A}$$

A contactor with an AC-3 rating comfortably above this current would be selected, together with a properly set overload relay and short-circuit protection.

#### Coil Voltage and PLC Interfacing

- 24 VDC coils can often be driven directly by PLC transistor outputs, if the coil's inrush and holding current fit the point rating.
- AC coils (120 or 230 VAC) generally need a relay output, triac output, or an interposing relay.
- Larger contactors have high coil inrush (several times the holding current); check whether the PLC output or an interposing relay can supply it.
- Suppress coil turn-off transients (flyback diode for DC, RC snubber or varistor for AC) unless the manufacturer supplies a suppressor module.

#### Common Motor Control Circuits

**Direct-on-line (DOL) starter**: one contactor plus an overload relay.

**Reversing starter**: two contactors swapping two phases. Use both an electrical interlock (NC auxiliary contacts in series with each coil) and, where available, a mechanical interlock, so both contactors can never close together, which would short-circuit the supply phases.

**Star-delta starter**: three contactors (main, star, delta) and a timer to reduce starting current. The star and delta contactors must be interlocked.

```iecst
// Reversing starter logic with software and hardware interlocks
FwdCoil := FwdReq AND NOT RevReq AND NOT RevFeedback AND NOT Fault AND EStopOK;
RevCoil := RevReq AND NOT FwdReq AND NOT FwdFeedback AND NOT Fault AND EStopOK;
```

`FwdFeedback` and `RevFeedback` are auxiliary contact inputs confirming the contactor state. Software interlocks supplement, but do not replace, hardwired and mechanical interlocks.

#### Contactor Feedback and Fault Detection

Compare the commanded state with the auxiliary contact feedback:

```iecst
PROGRAM PRG_ContactorMonitor
VAR
    CoilCmd      : BOOL;    // DO to contactor coil
    AuxFeedback  : BOOL;    // DI from auxiliary contact (NO)
    tPickup      : TON;
    tDropout     : TON;
    FaultNoClose : BOOL;
    FaultWelded  : BOOL;
END_VAR

tPickup(IN  := CoilCmd AND NOT AuxFeedback, PT := T#300MS);
tDropout(IN := NOT CoilCmd AND AuxFeedback, PT := T#300MS);

FaultNoClose := tPickup.Q;    // commanded but not closed
FaultWelded  := tDropout.Q;   // released but still closed (possible weld)
END_PROGRAM
```

**Output**

If the coil is commanded but the auxiliary contact does not close within 300 ms, `FaultNoClose` is set. If the coil is released but feedback stays active, `FaultWelded` is set, indicating a possible welded main contact. Timer values must match the actual contactor operate and release times.

### Solid-State Relays

An SSR switches the load using semiconductors and isolates the input from the output, usually by an optocoupler or transformer coupling.

#### Types

| Type | Output Device | Load | Characteristics |
| --- | --- | --- | --- |
| AC SSR, zero-cross | Triac or back-to-back SCRs | AC | Turns on near the zero crossing of the AC voltage, reducing EMI and inrush stress |
| AC SSR, random-fire (instant-on) | Triac or SCRs | AC | Turns on immediately; useful for phase-angle control and inductive loads |
| DC SSR | MOSFET or transistor | DC | Fast switching, polarity-sensitive output |
| AC/DC (bidirectional) MOSFET SSR | Back-to-back MOSFETs | Low-voltage AC or DC | Suited to signal and low-power switching |
| Proportional / phase-angle SSR | SCRs with control electronics | AC | Analog control of power (heater or lamp control) |

Zero-cross SSRs turn off at the next current zero crossing, since a triac or SCR stays on until current falls below its holding level.

#### Input Side

- Input is typically a DC control range (for example, 3–32 VDC) or an AC control range, drawing a few milliamps.
- Many SSR inputs include an LED and current-limiting circuit, so a PLC output can drive them directly, provided the required turn-on voltage and current are met.
- Check that the PLC output's off-state leakage current is below the SSR's turn-off threshold, otherwise the SSR may not switch off reliably.

#### Output Side Characteristics

| Parameter | Effect |
| --- | --- |
| On-state voltage drop | Semiconductors drop a voltage (about 1–1.6 V for a triac-based SSR), producing heat proportional to current |
| Off-state leakage current | A small current (commonly a few mA) flows when off, which can hold in low-power loads such as small lamps or relay coils |
| Peak voltage rating | Must exceed supply peaks and transients (a 600 V-class device is commonly used on 230–240 VAC) |
| Surge current | Withstand rating for inrush, specified for a limited number of cycles |
| Isolation | Typically several kV between input and output |

Power dissipation in the SSR:

$$P_{loss} \approx V_{on} \times I_{load}$$

**Example**

An SSR with $V_{on} = 1.2$ V switches a 20 A heater load.

$$P_{loss} \approx 1.2 \times 20 = 24\ \text{W}$$

This heat must be removed by a heatsink. Without one, the SSR overheats, so the datasheet's **derating curve** (allowed current against ambient temperature and heatsink thermal resistance) must be followed.

#### Thermal Design

The junction temperature follows:

$$T_j = T_a + P_{loss}\,(R_{\theta,sink} + R_{\theta,case})$$

where $T_a$ is ambient temperature, $R_{\theta,sink}$ is heatsink thermal resistance, and $R_{\theta,case}$ is the case-to-sink resistance (with thermal paste). Keep $T_j$ below the datasheet limit with margin. Mount SSRs with adequate spacing, and note that panel ambient temperature affects allowed current.

#### Protection

- **Snubber networks** (RC) or **varistors (MOV)** across the output protect against voltage transients and dv/dt-induced false turn-on, especially with inductive loads.
- **Fuses** must be selected for semiconductor protection (fast-acting, low I²t), since ordinary fuses may not clear before the SSR fails.
- SSRs typically fail short-circuit (shorted, load stays on) more often than open, so a safety design should not rely on an SSR alone to remove power; a series contactor or a redundant disconnect is commonly used for safety-related isolation.
- Use inductive-load-rated SSRs, and follow the datasheet recommendation, when switching motors or transformers.

#### SSR Applications

| Application | Reason for SSR |
| --- | --- |
| Heater control with frequent cycling | No contact wear, silent, fast |
| Time-proportioned temperature control | Short cycle times without wear |
| Lamp and resistive loads | Zero-cross switching limits inrush stress |
| High-vibration environments | No mechanical parts |
| Explosive or dusty atmospheres | No arcing at contacts (within the device's rated conditions) |

#### Time-Proportional Control with an SSR

A PID output of 0–100% can drive an SSR by varying the duty cycle over a fixed period, since the SSR handles fast cycling:

$$t_{on} = \frac{u\,[\%]}{100} \times T_{cycle}$$

```iecst
FUNCTION_BLOCK FB_TimeProportional
VAR_INPUT
    OutPct     : REAL;          // 0.0 to 100.0 from PID
    CycleTime  : TIME := T#2S;
END_VAR
VAR_OUTPUT
    SSR        : BOOL;
END_VAR
VAR
    tCycle     : TON;
    OnTime     : TIME;
END_VAR

// Restart the cycle when it completes
IF tCycle.Q THEN
    tCycle(IN := FALSE);
END_IF;
tCycle(IN := TRUE, PT := CycleTime);

// Compute on-time from percent
OnTime := REAL_TO_TIME(OutPct / 100.0 * TIME_TO_REAL(CycleTime));

SSR := (tCycle.ET < OnTime) AND (OutPct > 0.0);
END_FUNCTION_BLOCK
```

Time-to-real conversion functions and cycle timing differ between PLC platforms; adapt the implementation accordingly. Many PLCs provide built-in pulse-width modulation (PWM) or time-proportional output instructions.

**Example**

With a 2 s cycle and a PID output of 30%, the SSR is on for 0.6 s and off for 1.4 s in each cycle.

**Key Points**

- Use zero-cross SSRs for resistive heaters to reduce electrical noise and inrush stress.
- Do not use a mechanical relay for fast time-proportional control; the electrical life would be consumed quickly.
- With a triac SSR on a very small load, the leakage current can keep the load partly energized; add a bleeder resistor if required.

### Comparison

| Attribute | Electromechanical Relay | Contactor | Solid-State Relay |
| --- | --- | --- | --- |
| Switching element | Mechanical contacts | Heavy mechanical contacts | Semiconductor |
| Typical load | Signals, small loads, coils | Motors, heaters, high-power loads | Heaters, lamps, resistive loads, fast switching |
| Isolation | Physical air gap | Physical air gap | Optical or magnetic coupling; no air gap |
| Off-state leakage | None | None | Present (mA range) |
| On-state loss | Very low | Very low | Voltage drop causes heat |
| Switching speed | Milliseconds | Tens of milliseconds | Microseconds to milliseconds |
| Cycle life | Limited by contact wear | Limited by contact wear | Very high (no wear) |
| Audible noise | Click | Louder click | Silent |
| Overload tolerance | Tolerates brief overload | Tolerates inrush | Limited; needs sizing and fusing |
| Failure mode | Contacts may weld or wear open | Contacts may weld | Commonly shorted (varies) |
| Cost per amp | Low | Low at high power | Higher; needs heatsink |

### PLC Output Module Considerations

| PLC Output Type | Best Suited For | Notes |
| --- | --- | --- |
| Relay output | Mixed AC/DC loads, moderate current, isolated points | Limited switching life; not for fast switching; the datasheet gives the contact rating |
| Transistor output (DC) | DC coils, SSR inputs, fast switching | Sourcing or sinking; suppress inductive loads |
| Triac output (AC) | AC loads, small solenoids and contactor coils | Leakage current when off; minimum load current requirement |

Practical guidelines:

- Add an interposing relay when the load current, voltage, or type exceeds the PLC output rating, or when the point count on a module would exceed the module's total current rating.
- Use an interposing SSR for fast, frequent switching (for example, time-proportional heating).
- Ensure the PLC output's common wiring matches the relay or SSR input polarity (sourcing versus sinking).
- Keep coil suppression consistent with the coil type. A flyback diode across a DC relay coil delays contact release slightly; a Zener or resistor-diode combination shortens that delay.

### Wiring and Panel Practices

- Use **DIN-rail sockets** with relay retention clips; label coil and contact terminals.
- Separate high-power and control wiring, and maintain the required clearances and creepage distances.
- Use ferrules on stranded conductors, and torque terminals to the manufacturer's specification.
- Provide short-circuit protection (fuses or circuit breakers) for each load branch.
- Wire the safety chain (emergency stop) in hardware, using force-guided contacts and safety relays, independent of PLC logic.
- Include coil status LEDs and hand-off-auto switches where operators need manual override.

### Safety Considerations

- Standard relays and contactors are not safety devices unless they are specified as safety-rated with force-guided contacts and are applied in a monitored architecture.
- Machinery safety functions must follow standards such as ISO 13849-1 or IEC 62061, using safety relays, safety PLCs, and monitored contactors (feedback via NC auxiliary contacts).
- A common safety pattern uses **two redundant contactors** in series with **feedback monitoring**, so a single welded contact is detected and prevents restart.
- Apply lockout/tagout before servicing; a contactor being off does not guarantee the load side is de-energized when parallel supplies exist.
- Do not rely on an SSR alone as an isolation or safety disconnect, because of off-state leakage and possible short-circuit failure.

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Relay or contactor does not pull in | No coil voltage, wrong coil rating, open coil, PLC output fault, blown fuse | Check output LED, measure coil voltage and resistance |
| Contactor chatters | Low coil voltage (voltage sag during motor start), loose connection, dirty pole face | Measure coil voltage during inrush, check wiring and supply |
| Contacts welded | Overload, inrush beyond rating, low coil voltage causing bounce | Inspect contacts, check load current and category |
| Contacts pitted or worn | Inductive load without suppression, wrong contact category | Fit suppression, re-select the device by category |
| Coil overheating | Over-voltage, wrong AC/DC coil, high ambient temperature | Compare supply with nameplate, check ventilation |
| Relay drops out slowly | Flyback diode across a DC coil | Use a faster suppression method if release time matters |
| SSR always on | Shorted output (failure), input leakage from the PLC output, transient false triggering | Test input voltage when off, check snubber, replace the SSR |
| SSR overheating | No heatsink, undersized heatsink, high ambient, overcurrent | Check thermal derating, mounting, and load current |
| SSR loads still glow when off | Off-state leakage current | Add a bleeder resistor or use an EMR |
| Intermittent PLC output damage | Missing suppression on coils | Add a diode, RC snubber, or varistor |
| Motor does not start although the contactor closes | Open overload relay contact, phase loss, wiring fault | Check the overload relay and supply on all phases |

Verify that the coil and contacts function as intended before assuming a PLC program fault: measure voltage at the coil terminals, check the auxiliary contact signal at the PLC input, and compare commanded state to feedback.

### Maintenance Practices

- Log operation counts (a PLC counter can track contactor and relay cycles) and replace devices before their rated electrical life is exhausted.
- Periodically inspect contactor contacts for pitting and discoloration, and check terminal tightness.
- Thermographic inspection of contactors, terminals, and SSR heatsinks can reveal loose or overloaded connections.
- Keep panels clean and within the ambient temperature rating; dust degrades heat dissipation.
- Replace relays and contactors as complete assemblies where the manufacturer does not support contact replacement.
- Monitor feedback discrepancies and alarm on repeated faults as a predictive maintenance indicator.

### Selection Checklist

| Criterion | Considerations |
| --- | --- |
| Load type and voltage | Resistive, inductive, lamp, motor; AC or DC; voltage and frequency |
| Current and category | Rated current in the correct utilization category (AC-1, AC-3, AC-15, and so on), inrush current |
| Switching frequency | Cycles per hour and expected life; SSR for very frequent switching |
| Coil or input voltage | Match the PLC output type and supply, including inrush current |
| Contact form and count | Number of poles and auxiliary contacts required |
| Isolation and leakage | Air gap needed versus tolerance for leakage |
| Environment | Temperature, vibration, humidity, dust, hazardous area |
| Safety | Force-guided contacts, redundancy, monitoring, applicable standards |
| Feedback | Auxiliary contact or SSR diagnostics for the PLC |
| Approvals | UL, CE, and other regional markings |

### Diagram: Contactor Motor Circuit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<title>Contactor Motor Circuit (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Contactor Motor Circuit (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" fill="#e8f0fe" stroke="#333" />
<text x="80" y="76" text-anchor="middle">PLC Output</text>
<text x="80" y="94" text-anchor="middle">(24 VDC)</text>
<rect x="190" y="50" width="120" height="60" fill="#fef3e0" stroke="#333" />
<text x="250" y="76" text-anchor="middle">Contactor</text>
<text x="250" y="94" text-anchor="middle">Coil</text>
<rect x="360" y="50" width="130" height="60" fill="#fce8e6" stroke="#333" />
<text x="425" y="76" text-anchor="middle">Main Power</text>
<text x="425" y="94" text-anchor="middle">Contacts</text>
<rect x="540" y="50" width="120" height="60" fill="#e6f4ea" stroke="#333" />
<text x="600" y="76" text-anchor="middle">Overload</text>
<text x="600" y="94" text-anchor="middle">Relay</text>
<rect x="540" y="170" width="120" height="60" fill="#f3e8fd" stroke="#333" />
<text x="600" y="196" text-anchor="middle">3-Phase</text>
<text x="600" y="214" text-anchor="middle">Motor</text>
<rect x="190" y="170" width="120" height="60" fill="#e8f0fe" stroke="#333" />
<text x="250" y="196" text-anchor="middle">Auxiliary</text>
<text x="250" y="214" text-anchor="middle">Contact</text>
<rect x="20" y="170" width="120" height="60" fill="#e6f4ea" stroke="#333" />
<text x="80" y="196" text-anchor="middle">PLC Input</text>
<text x="80" y="214" text-anchor="middle">(Feedback)</text>
<line x1="140" y1="80" x2="190" y2="80" stroke="#333" />
<line x1="310" y1="80" x2="360" y2="80" stroke="#333" stroke-dasharray="5,3" />
<line x1="490" y1="80" x2="540" y2="80" stroke="#333" />
<line x1="600" y1="110" x2="600" y2="170" stroke="#333" />
<line x1="190" y1="200" x2="140" y2="200" stroke="#333" />
<text x="340" y="270" text-anchor="middle">Coil energizes main contacts (dashed = magnetic coupling); auxiliary contact reports state to the PLC</text>
</svg>

### Quick Selection Guide

| Application | Common Choice |
| --- | --- |
| Switching a 24 VDC signal or small coil from a PLC output | Slim plug-in interface relay |
| Starting a three-phase motor | AC-3 rated contactor with overload relay |
| Reversing a motor | Two interlocked contactors (electrical and mechanical interlock) |
| Fast, frequent cycling of a resistive heater | Zero-cross AC solid-state relay with heatsink |
| Smooth power control of heaters or lamps | Phase-angle or proportional SSR with analog control |
| Emergency stop or guard circuit | Safety relay with force-guided contacts, redundant monitored contactors |
| Timed sequencing without PLC logic | Time-delay relay |
| Memory of position without holding power | Latching relay |

### Common Pitfalls

- Selecting a contactor by AC-1 current for a motor load instead of using the AC-3 rating.
- Omitting coil suppression, which shortens contact life and disturbs PLC outputs.
- Exceeding the relay's DC breaking capacity, since DC arcs are harder to extinguish.
- Using a mechanical relay for rapid time-proportional switching.
- Installing an SSR without a heatsink or without following the derating curve.
- Ignoring SSR off-state leakage with small or high-impedance loads.
- Using ordinary fuses instead of semiconductor fuses to protect SSRs.
- Relying only on software interlocks for a reversing starter.
- Treating an SSR or a standard contactor as a safety disconnect.
- Omitting auxiliary contact feedback, so welded or failed contacts go undetected.
- Driving a large contactor coil directly from an output that cannot supply the inrush current.

### Conclusion

Relays, contactors, and solid-state relays provide the power interface between PLC logic and field loads. Electromechanical relays offer air-gap isolation and flexible contact configurations for signal and moderate loads, contactors handle motor and high-power switching with utilization-category ratings, and SSRs deliver silent, wear-free, fast switching where heat management and leakage are properly addressed. Sound designs match the device to the load type and category, protect outputs with suppression, provide feedback for diagnostics, interlock opposing contactors in hardware, and use certified safety components for safety functions. Ratings, timing, and failure behavior vary by manufacturer and model, so datasheets and applicable standards remain the authoritative references.

**Related Topics**

- Motor starters, soft starters, and variable frequency drives
- Discrete output module selection and sourcing/sinking wiring
- Overload protection and motor protection circuit breakers
- Safety relays, safety PLCs, and monitored contactor architectures
- Star-delta, reversing, and multi-speed motor control circuits
- Heater control and time-proportional PID output
- Inductive load suppression techniques
- Thermal management and heatsink selection for SSRs
- Ladder logic for motor start/stop and interlocking
- Panel wiring standards and electrical schematics