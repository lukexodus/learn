## Function block diagram use cases in process control


### Overview

Function Block Diagram (FBD) is one of the five programming languages defined in IEC 61131-3. It expresses logic as a network of blocks connected by wires, where each block encapsulates a function (for example, a PID controller, a comparator, a timer, or a scaler) and the wires carry data between block inputs and outputs. This data-flow style mirrors the piping and instrumentation diagrams (P&IDs) and control loop diagrams that process engineers already use, so FBD is the dominant language for continuous and batch process control in PLCs and in DCS-style controllers.

Process control differs from discrete machine control in several ways that favor FBD:

| Characteristic | Discrete Control | Process Control |
| --- | --- | --- |
| Signals | Mostly Boolean | Mostly analog (REAL) plus Boolean status |
| Behavior | Event-driven, sequential | Continuous, time-based |
| Core algorithms | Interlocks, counters, sequences | PID, filtering, scaling, ratio, cascade |
| Typical documentation | Ladder rungs, timing charts | P&IDs, loop sheets, control narratives |
| Typical language | LD, SFC | FBD, ST, SFC |

**Key Points**

- FBD networks read as signal flow from sensor to controller to final control element.
- Standard blocks (PID, ramp, limiter, selector) are reusable across loops when wrapped as user-defined Function Blocks (FBs).
- Each FB instance holds its own state (integral term, filter memory, timer accumulators), which is essential for loops.
- Behavior of vendor-supplied blocks (PID algorithm form, anti-windup method, execution order) varies by platform. Always consult the target platform's documentation.

### Foundational Concepts Refresher

#### The Function Block and Its Instance

An IEC 61131-3 Function Block (FB) is a program organization unit with inputs, outputs, and internal persistent memory. Each use of the block in a program creates an *instance* with its own data, so ten PID loops require ten instances of one PID FB type.

#### Execution Model

A PLC repeatedly runs a scan cycle: read inputs, execute programs in task order, write outputs. In FBD, blocks within a network execute in an order determined by data dependencies and by platform-specific ordering rules. Control loops run inside tasks with a defined cycle time, which acts as the sample time $T_s$ of the discrete controller.

$$T_s = T_{task\_cycle}$$

Consistent task timing matters: PID tuning parameters (integral time, derivative time) are meaningful only if the block executes at a known, stable interval. Some platforms let the PID block measure elapsed time itself; others assume the task cycle time.

### Standard Building Blocks for Process Control

| Category | Typical Blocks | Purpose |
| --- | --- | --- |
| Signal conditioning | Scale, Limit, Deadband, Filter (first-order lag), Rate-of-change | Convert and clean field signals |
| Controllers | PID, PI, P, On/Off with hysteresis, Split-range | Regulate a process variable |
| Selection | MAX, MIN, MUX, SEL, Median-of-three | Choose among signals |
| Math | ADD, SUB, MUL, DIV, SQRT, LN, EXP | Ratio, flow compensation, linearization |
| Timing | TON, TOF, TP, Ramp generator | Delays, pulses, setpoint ramps |
| Logic | AND, OR, NOT, RS, SR, R_TRIG, F_TRIG | Interlocks, latches, edge detection |
| Alarm | High/Low comparators, Deviation alarm, Rate alarm | Annunciation |
| Actuator management | Valve/motor control FB, Output limiter, Bumpless transfer | Command final elements |

### Use Case 1: Analog Signal Conditioning

Almost every loop begins with scaling a raw analog input into engineering units. A 4–20 mA transmitter through an analog input card typically arrives as an integer count (for example 0–27648 on some card families, but the range varies by hardware).

$$PV_{eng} = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \cdot (EU_{max} - EU_{min})$$

**Example: Tank level conditioning in FBD**

```plaintext
AI_Level_Raw ──►[ SCALE ]──►[ LIMIT ]──►[ LAG_FILTER ]──► Level_PV
                 Raw_Min=0     Min=0       Tf=2.0 s
                 Raw_Max=27648 Max=100
                 EU_Min=0
                 EU_Max=100

Level_PV ──►[ GT ]──► High_Level_Alarm
90.0 ─────►[    ]
```

The first-order lag filter has the discrete form:

$$y_k = y_{k-1} + \frac{T_s}{T_f + T_s}\left(x_k - y_{k-1}\right)$$

**Key Points**

- Apply sensor-fault detection (out-of-range check) before scaling or use, so a broken wire (0 mA or a saturated count) does not appear as a valid process value.
- Filter only as much as needed; excessive filtering adds lag that degrades loop stability.

#### Sensor Fault Detection Pattern

```plaintext
AI_Raw ──►[ LT ]──► Underrange ──┐
   -500 ─►[    ]                 ├─►[ OR ]──► Sensor_Fault
AI_Raw ──►[ GT ]──► Overrange  ──┘
 28500 ─►[    ]

Sensor_Fault ──►[ SEL ]──► PV_Used
               G=Sensor_Fault
               IN0=Level_PV     (healthy)
               IN1=Last_Good_PV (held on fault)
```

### Use Case 2: Single-Loop PID Feedback Control

The most common FBD process application is a PID loop: measure the process variable (PV), compare with the setpoint (SP), compute the control output (CV), and drive a valve, VFD, or heater.

Ideal (ISA-standard) PID form in the time domain:

$$u(t) = K_p \left( e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d \frac{de(t)}{dt} \right), \quad e(t) = SP(t) - PV(t)$$

Where $K_p$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time. Vendors may use parallel, series, or ideal forms, and may express tuning as gain, proportional band, or repeats per minute. [Unverified: exact equation form and units depend on the specific PID block.]

**Example: Temperature control of a heated tank**

```mermaid
flowchart LR
    TT[Temperature Transmitter] --> SC[SCALE and FILTER]
    SC --> PID[PID Block]
    SP[Setpoint from HMI] --> RMP[Setpoint Ramp/Limit]
    RMP --> PID
    MODE[Auto/Manual Selector] --> PID
    PID --> OL[Output Limiter 0-100%]
    OL --> AO[Analog Output to SCR Heater]
    AO --> PROC((Tank Heating Process))
    PROC --> TT
```

**Typical PID block pins**

| Pin | Direction | Meaning |
| --- | --- | --- |
| PV | Input | Measured process variable |
| SP | Input | Setpoint |
| MAN | Input | Manual/auto selection (TRUE = manual) |
| MAN_CV | Input | Manual output value |
| KP, TI, TD | Input | Tuning parameters |
| CV_MIN, CV_MAX | Input | Output limits (also used for anti-windup) |
| TRACK | Input | Output tracking for bumpless transfer |
| CV | Output | Controller output |
| ERR | Output | Error value |
| LIMITED | Output | TRUE when output is clamped |

**Key Points**

- **Anti-windup:** when the output saturates, the integral term must be limited or back-calculated; otherwise the controller overshoots badly when the error reverses.
- **Bumpless transfer:** switching manual-to-auto should start from the current output so the actuator does not jump.
- **Setpoint ramping** prevents abrupt SP steps that shock the process and cause derivative kick.
- **Direct vs reverse action:** cooling loops are direct-acting (PV up leads to output up), heating loops are reverse-acting. A wrong action setting produces runaway.

### Use Case 3: Cascade Control

Cascade control uses two nested loops: a slow *primary* (master) loop whose output becomes the setpoint of a fast *secondary* (slave) loop. It rejects disturbances in the secondary variable before they affect the primary.

**Example: Reactor temperature (primary) and jacket temperature (secondary)**

```plaintext
Reactor_Temp_SP ──►[ PID_Master ]──► Jacket_Temp_SP ──►[ PID_Slave ]──► Coolant_Valve_CV
Reactor_Temp_PV ──►[   (slow)   ]   Jacket_Temp_PV  ──►[   (fast)   ]
                                                          ▲
                                       Cascade_Enable ────┘ (Auto/Cascade mode)
```

```mermaid
flowchart LR
    RSP[Reactor SP] --> M[Master PID]
    RPV[Reactor PV] --> M
    M -->|Jacket SP| S[Slave PID]
    JPV[Jacket PV] --> S
    S --> V[Coolant Valve]
    V --> P((Reactor and Jacket))
    P --> RPV
    P --> JPV
```

**Key Points**

- Tune the slave loop first (with the master in manual), then the master.
- The master must be limited to safe slave setpoint ranges.
- When the slave leaves cascade mode, the master should track the slave's setpoint (back-calculation) to prevent windup.
- The secondary loop should be significantly faster than the primary; a common rule of thumb is a factor of about 3–5 or more in response time. [Inference: general engineering guidance, not a strict requirement.]

### Use Case 4: Ratio Control

Ratio control keeps one flow in fixed proportion to another (for example, air-to-fuel or additive-to-product).

$$Q_{controlled,SP} = R \cdot Q_{wild}$$

**Example: Air/fuel ratio**

```plaintext
Fuel_Flow_PV ──►[ MUL ]──► Air_Flow_SP ──►[ PID_Air ]──► Air_Damper_CV
Ratio_Setpoint ►[    ]    Air_Flow_PV ────►[         ]
```

**Key Points**

- The "wild" stream is uncontrolled by the ratio loop; the "controlled" stream follows it.
- For combustion, use cross-limiting (air leads on load increase, fuel leads on decrease) to avoid fuel-rich conditions. Safety-critical burner management should be implemented on a certified safety system, not the basic process controller.

### Use Case 5: Feedforward Control

Feedforward adds a corrective action based on a measured disturbance before it upsets the process, combined with feedback trim.

$$CV = CV_{FB} + K_{ff} \cdot D$$

**Example: Heat exchanger outlet temperature with inlet flow disturbance**

```plaintext
Inlet_Flow ──►[ LEADLAG ]──►[ MUL Kff ]──►[ ADD ]──► Steam_Valve_CV
Temp_PV ─────►[ PID_FB  ]──────────────────►[    ]
Temp_SP ─────►[         ]
```

**Key Points**

- Feedforward compensates only for the measured disturbance; feedback trims model errors.
- Lead/lag or dead-time blocks align the timing of feedforward with the process response.

### Use Case 6: Split-Range Control

One controller output drives two actuators over different portions of its range (for example, heating on 0–50 % and cooling on 50–100 %).

```plaintext
PID_CV (0–100 %) ──►[ Heating Segment: (50 - CV)*2, limit 0–100 ]──► Heater_AO
                 └─►[ Cooling Segment: (CV - 50)*2, limit 0–100 ]──► Coolant_AO
```

| PID_CV (%) | Heater (%) | Coolant (%) |
| --- | --- | --- |
| 0 | 100 | 0 |
| 25 | 50 | 0 |
| 50 | 0 | 0 |
| 75 | 0 | 50 |
| 100 | 0 | 100 |

**Key Points**

- Add a small deadband around the crossover to prevent actuator chatter.
- A controller reverse-acting for heating and direct-acting for cooling must be mapped consistently to the segments.

### Use Case 7: Override (Selector) Control

Override control lets a constraint controller take over from the normal controller when a limit is approached (for example, high pressure overriding flow control).

**Example: Flow controller with a pressure override**

```plaintext
Flow_SP ──►[ PID_Flow  ]──► CV_Flow ──►[ LOW_SEL ]──► Valve_CV
Flow_PV ──►[           ]               [  (MIN)  ]
Pres_SP ──►[ PID_Press ]──► CV_Press ─►[         ]
Pres_PV ──►[           ]
```

**Key Points**

- The low selector chooses the smaller output; the non-selected controller must have external-reset (tracking) or anti-windup logic to avoid saturation.
- Use a high selector where the constraint acts to open a final element.

### Use Case 8: Level Control With Pump Staging

Level control often combines an analog loop (or simple on/off) with discrete pump sequencing.

**Example: Wet well with lead/lag pumps**

```plaintext
Level_PV ──►[ GE ]──► Lead_Start   ──►[ SR ]──► Pump1_Run
Start_Lvl►[    ]                        R ◄── Lead_Stop (Level_PV <= Stop_Lvl)
Level_PV ──►[ GE ]──► Lag_Start    ──►[ SR ]──► Pump2_Run
Lag_Lvl ─►[    ]                        R ◄── Lag_Stop
Alternation_FF ──► selects which pump is lead (toggles each cycle)
```

**Key Points**

- Use hysteresis (separate start and stop levels) to prevent short cycling.
- Add minimum run and minimum off timers with `TON` blocks.
- Alternate the lead pump to equalize wear.

### Use Case 9: Motor and Valve Control Modules

Reusable equipment-control FBs (often called control modules) standardize how devices are commanded and monitored.

**Typical valve FB interface**

| Pin | Direction | Meaning |
| --- | --- | --- |
| CMD_OPEN, CMD_CLOSE | Input | Commands from sequence or operator |
| FB_OPEN, FB_CLOSED | Input | Limit-switch feedback |
| INTERLOCK | Input | TRUE = permit operation |
| TRAVEL_TIME | Input | Maximum time to reach position |
| OUT_OPEN, OUT_CLOSE | Output | Discrete outputs to the actuator |
| FAULT | Output | Travel-time or feedback fault |
| STATE | Output | Open, closed, moving, fault |

```plaintext
CMD_OPEN ──►[ AND ]──►[ SR ]──► OUT_OPEN
INTERLOCK ─►[     ]    R ◄── (OR: FB_OPEN, CMD_CLOSE, FAULT)

OUT_OPEN ──►[ TON PT=TRAVEL_TIME ]──►[ AND ]──► FAULT
FB_OPEN ───►[ NOT ]───────────────────►[     ]
```

**Key Points**

- Encapsulating this logic in one FB, instantiated per valve, ensures consistent behavior and faceplates.
- Feedback mismatch (commanded open but no open-limit signal within travel time) generates a fault.

### Use Case 10: Alarm Management

FBD naturally expresses alarm logic with comparators, delays, and latches.

```plaintext
Temp_PV ──►[ GT ]──►[ TON PT=T#5s ]──►[ SR ]──► High_Temp_Alarm
Hi_Limit ─►[    ]                       R ◄── (Alarm_Ack AND NOT condition)

Temp_PV ──►[ GT ]──► Hi_Cond
Hi_Limit-Deadband ──► (used in reset comparator for hysteresis)
```

**Key Points**

- On-delay timers suppress nuisance alarms caused by noise.
- Deadband (hysteresis) on the clear condition prevents alarm chatter.
- Separate the alarm *condition*, *latched state*, and *acknowledged state* for annunciation logic.
- Deviation alarms compare PV to SP: $|PV - SP| > \Delta_{limit}$.

### Use Case 11: Batch and Recipe Integration

Batch processes combine FBD regulatory control with sequential logic. Sequential Function Chart (SFC) typically supervises the phases, while FBD blocks handle the regulatory control and equipment modules within each phase.

```mermaid
flowchart TD
    SEQ[SFC Phase Sequence: Fill, Heat, Hold, Drain] --> ENA[Enable Signals]
    ENA --> PID[FBD PID Loops]
    ENA --> VLV[FBD Valve Modules]
    RCP[Recipe Parameters: SP, Time, Ratio] --> PID
    RCP --> SEQ
    PID --> FE[Final Elements]
    VLV --> FE
    FE --> PROC((Process))
    PROC --> SEQ
```

**Key Points**

- Recipe values are passed to FB inputs (setpoints, ratios, times) through structures or arrays.
- The sequence changes controller modes (auto, manual, cascade) at phase boundaries; the FBD blocks must handle mode transitions bumplessly.

### Use Case 12: Pressure and Flow Control With Gain Scheduling

Some processes have non-linear gain (for example, valve characteristics). A gain-scheduling arrangement in FBD selects PID tuning sets based on operating region.

```plaintext
PV ──►[ LT ]──► Region_Low
PV ──►[ GE ]──► Region_High

Region_Low  ──►[ SEL ]──► Kp_Used ──►[ PID ]
Kp_Low ───────►[     ]
Kp_High ──────►[     ]
```

**Key Points**

- Switching tuning sets abruptly can cause output bumps; interpolate between sets when possible.
- Document the operating regions and the basis for each tuning set.

### Use Case 13: Redundant Sensor Voting and Selection

For critical measurements, multiple transmitters can be combined for reliability.

**Median select (2-out-of-3 style for analog values)**

```plaintext
PT_A ──►[     ]
PT_B ──►[ MED3 ]──► PV_Voted
PT_C ──►[     ]

|PT_A - PV_Voted| ──►[ GT ]──► Deviation_A_Alarm
Dev_Limit ───────────►[    ]
```

**Key Points**

- Median selection tolerates one failed sensor without operator action.
- Alarm on deviation between sensors to reveal drift early.
- Voting for *safety* functions must follow functional safety requirements (for example, IEC 61511) and typically runs on a certified safety controller, not a general-purpose process logic solver.

### Use Case 14: Energy and Utility Systems

| Application | FBD Elements |
| --- | --- |
| Boiler drum level (three-element control) | Level PID, steam-flow feedforward, feedwater-flow cascade |
| Compressor anti-surge | Comparator on operating point vs. surge line, fast PID, recycle valve |
| Chiller sequencing | Load calculation, stage enable comparators, TON delays, lead/lag rotation |
| HVAC | PID for temperature and static pressure, enthalpy calculation, economizer logic |
| Cooling tower | Fan speed PID, staging logic, basin level control |

**Example: Three-element boiler drum level**

$$FW_{SP} = Steam_{flow} + K_L \cdot PID_{level}$$

```plaintext
Level_PV ──►[ PID_Level ]──►[ ADD ]──► FW_Flow_SP ──►[ PID_FW ]──► FW_Valve_CV
Level_SP ──►[           ]     ▲                        FW_Flow_PV ►[       ]
Steam_Flow ─────────────────┘
```

### Use Case 15: Communication With HMI and SCADA

FBD blocks expose parameters for operator interaction via HMI faceplates. A standard layout uses a structured interface per loop.

```iecst
TYPE ST_PIDLoop :
STRUCT
    rPV        : REAL;
    rSP        : REAL;
    rCV        : REAL;
    xAuto      : BOOL;
    rKp        : REAL;
    rTi        : REAL;
    rTd        : REAL;
    rHiAlarm   : REAL;
    rLoAlarm   : REAL;
    xHiAlarm   : BOOL;
    xLoAlarm   : BOOL;
END_STRUCT
END_TYPE
```

**Key Points**

- Using one structure type per loop enables faceplate reuse across HMI screens.
- Restrict operator-writable fields; setpoint limits should be enforced in the PLC, not only on the HMI.

### Example: Complete Heated Tank Process

**Requirement:** Maintain a tank at 60 °C (heating) while holding level between 40 % and 80 %, with alarms and manual override capability.

```mermaid
flowchart TD
    subgraph Inputs
        LT[Level Transmitter] --> SL[Scale and Filter Level]
        TT[Temperature Transmitter] --> ST[Scale and Filter Temp]
    end
    subgraph Control
        SL --> LPID[Level PID]
        ST --> TPID[Temp PID]
        LSP[Level SP 60 percent] --> LPID
        TSP[Temp SP 60 C] --> TPID
    end
    subgraph Alarms
        SL --> LA[Level Hi/Lo Alarms]
        ST --> TA[Temp Hi Alarm with TON]
    end
    subgraph Outputs
        LPID --> IV[Inlet Valve AO]
        TPID --> HTR[Heater AO]
    end
    TA --> ILK[Interlock: Heater Off on High Temp or Low Level]
    LA --> ILK
    ILK --> HTR
```

**Key Points of this design**

- Independent PID loops for level and temperature, each with its own auto/manual and limits.
- A hard interlock disables the heater when level is low (to avoid dry-firing the element) or when temperature is high.
- Alarms use on-delay timers and hysteresis.

#### SVG: Signal Flow of a PID Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 220" width="680" height="220" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">PID Feedback Loop in FBD (svg_diagram)</text>
<rect x="20" y="80" width="80" height="40" fill="#fef3c7" stroke="#b45309" />
<text x="60" y="104" text-anchor="middle">SP</text>
<circle cx="160" cy="100" r="16" fill="#fff" stroke="#111" />
<text x="160" y="104" text-anchor="middle">Σ</text>
<rect x="220" y="75" width="110" height="50" fill="#e8f0fe" stroke="#1a56db" />
<text x="275" y="97" text-anchor="middle">PID Block</text>
<text x="275" y="113" text-anchor="middle">Kp, Ti, Td</text>
<rect x="380" y="80" width="90" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="425" y="104" text-anchor="middle">Limiter</text>
<rect x="520" y="75" width="120" height="50" fill="#f3f4f6" stroke="#374151" />
<text x="580" y="97" text-anchor="middle">Final Element</text>
<text x="580" y="113" text-anchor="middle">+ Process</text>
<rect x="220" y="160" width="110" height="36" fill="#fce7f3" stroke="#be185d" />
<text x="275" y="182" text-anchor="middle">Scale + Filter</text>
<line x1="100" y1="100" x2="144" y2="100" stroke="#111" marker-end="url(#arr)" />
<line x1="176" y1="100" x2="220" y2="100" stroke="#111" marker-end="url(#arr)" />
<line x1="330" y1="100" x2="380" y2="100" stroke="#111" marker-end="url(#arr)" />
<line x1="470" y1="100" x2="520" y2="100" stroke="#111" marker-end="url(#arr)" />
<line x1="640" y1="100" x2="660" y2="100" stroke="#111" />
<line x1="660" y1="100" x2="660" y2="178" stroke="#111" />
<line x1="660" y1="178" x2="330" y2="178" stroke="#111" marker-end="url(#arr)" />
<line x1="220" y1="178" x2="160" y2="178" stroke="#111" />
<line x1="160" y1="178" x2="160" y2="116" stroke="#111" marker-end="url(#arr)" />
<text x="130" y="92" font-size="11">+</text>
<text x="172" y="140" font-size="11">−</text>
</svg>

### Advantages of FBD in Process Control

| Advantage | Explanation |
| --- | --- |
| Visual clarity | Signal flow is visible, matching P&ID and loop diagrams |
| Reusability | Standard FBs can be instantiated per loop or device |
| Online diagnostics | Live values on wires speed troubleshooting |
| Modularity | Networks can be grouped into modules and tested independently |
| Familiarity | Process engineers read block diagrams readily |

### Limitations and Considerations

| Limitation | Mitigation |
| --- | --- |
| Large networks become cluttered | Use hierarchical FBs and multiple sheets |
| Complex math is awkward | Use Structured Text inside a custom FB |
| Execution order can be ambiguous, especially with feedback | Use explicit ordering numbers and feedback variables |
| Vendor blocks differ in behavior | Wrap vendor blocks in project-standard FBs |
| Sequences are cumbersome | Use SFC for sequencing and FBD for regulation |

### Best Practices

1. **Standardize** loop templates: scaling, alarms, PID, output limiting, and mode handling in one reusable FB.
2. **Set tasks deliberately:** run control loops in a dedicated periodic task with a fixed cycle time.
3. **Handle failures explicitly:** define fail-safe output behavior for bad-quality inputs.
4. **Protect the integral term** with anti-windup and tracking.
5. **Use engineering units** throughout, and label signals with tag names matching the P&ID.
6. **Limit operator authority:** enforce setpoint and output limits in logic.
7. **Document** the control narrative and each loop's tuning basis.
8. **Test with simulation** before commissioning, including sensor-failure and saturation cases.
9. **Separate safety from basic control:** implement safety instrumented functions on a certified platform.
10. **Manage changes:** version tuning parameters and network modifications.

### Common Pitfalls

| Pitfall | Effect |
| --- | --- |
| PID executed at an irregular rate | Effective tuning changes; loop may oscillate |
| Wrong controller action (direct vs reverse) | Runaway output |
| Missing anti-windup | Large overshoot after saturation |
| Excessive derivative on noisy signals | Output chatter, valve wear |
| Feedback loop without a defined delay | Non-deterministic or unstable execution order |
| Scaling ranges mismatched to the hardware | Incorrect engineering values |
| Alarms without delay/deadband | Nuisance alarm floods |

### Conclusion

Function Block Diagram is well suited to process control because its graphical data-flow model maps directly onto measurement, computation, and actuation. Standard blocks cover signal conditioning, PID feedback, cascade, ratio, feedforward, split-range, override, and alarm functions, while reusable equipment FBs, hierarchical organization, and integration with SFC and Structured Text scale the approach to complete plants. Successful implementations pair FBD with disciplined loop templates, robust fault handling, correct timing, and separation of basic control from safety functions.

### Related Topics

- PID tuning methods (Ziegler–Nichols, lambda tuning, IMC)
- Anti-windup techniques and bumpless transfer
- Control loop performance monitoring
- ISA-88 batch control and equipment modules
- ISA-18.2 alarm management
- Functional safety and IEC 61511 for process industries
- Continuous Function Chart (CFC) as an FBD variant
- Combining FBD with Structured Text and SFC
- Advanced process control: model predictive control and fuzzy logic blocks
- HMI faceplate design for control modules