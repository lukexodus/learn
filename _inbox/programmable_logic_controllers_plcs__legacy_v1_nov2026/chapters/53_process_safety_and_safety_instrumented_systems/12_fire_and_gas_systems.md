## Fire and Gas Systems


### Prerequisites and Learning Progression

The material builds in this order: start with the concrete hazard physics, then the signal chain, then the logic, then the safety-integrity math, then maintenance. Each prerequisite below is needed for what follows it.

| Order | Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- | --- |
| 1 | Combustion and the fire triangle | Detectors sense symptoms of combustion (heat, flame radiation, smoke, gas concentration) | Fire needs fuel, oxidizer (usually oxygen), and an ignition source. Removing or isolating one element stops or prevents fire. |
| 2 | Flammable limits (LEL/UEL) | Gas alarm levels are expressed as a percentage of the Lower Explosive Limit | The LEL is the lowest gas-in-air concentration that can propagate a flame. The UEL is the highest. Between them the mixture is flammable. |
| 3 | PLC scan cycle and I/O | Detector signals reach logic through I/O modules and are evaluated cyclically | A PLC repeatedly reads inputs, executes logic, and writes outputs. Scan time adds to response time. |
| 4 | Analog signals (4–20 mA) | Most gas detectors transmit a current proportional to concentration | 4 mA is the bottom of the range and 20 mA is full scale. Currents outside the valid band indicate faults. |
| 5 | Fail-safe design and voting | Safety logic must remain safe when a component fails | Redundant sensors with voting (for example 2oo3) trade spurious trips against missed hazards. |
| 6 | SIL and PFD | Safety functions are quantified by how likely they are to fail on demand | Probability of Failure on Demand ($PFD$) maps to Safety Integrity Levels (SIL 1–4). |

**Key Points**

- If voting logic is unclear, revisit prerequisite 5 before reading the PFD calculations.
- If the %LEL conversion is unclear, revisit prerequisites 2 and 4.

### Purpose and Role

A **Fire and Gas System (FGS)** is an engineered system that detects fire, flammable gas, toxic gas, and (where applicable) smoke or oxygen deficiency. It alerts people and automatically executes mitigation actions such as shutdown, isolation, ventilation changes, and fire suppression.

An FGS is a **mitigation layer**. It does not prevent a loss of containment. It limits the consequences after a release or ignition has already occurred.

| System | Primary job | Typical action style |
| --- | --- | --- |
| BPCS (Basic Process Control System) | Run the process normally | Continuous control |
| PSD/ESD (Process/Emergency Shutdown) | Bring the process to a safe state | De-energize to trip (typical) |
| FGS | Detect hazardous releases or fire, then alert and mitigate | Mix of alarms, shutdown demands, and energize-to-actuate suppression outputs (design-dependent) |

**Key Points**

- The FGS is typically independent of the BPCS so that a control-system failure cannot disable hazard detection.
- Some FGS functions are alarm-only and carry no SIL. Others are assigned a SIL through risk assessment (for example LOPA). The assignment comes from the hazard analysis, not from the technology.
- FGS actions often feed the ESD. The FGS detects and decides, and the ESD shuts the process down.

### Hazards Addressed

| Hazard | Examples | Detection approach |
| --- | --- | --- |
| Flammable gas or vapor | Methane, propane, hydrogen, solvent vapors | Catalytic, infrared, open-path, ultrasonic |
| Toxic gas | H₂S, CO, Cl₂, NH₃, SO₂ | Electrochemical, TDLAS, semiconductor |
| Oxygen deficiency or enrichment | Inert gas leaks, confined spaces | Electrochemical O₂ cell |
| Hydrocarbon fire | Pool fire, jet fire | UV, IR, UV/IR, multi-spectrum, visual flame detection |
| Smoke or incipient fire | Control rooms, switchrooms, cable rooms | Photoelectric, aspirating smoke detection |
| Overheating | Enclosures, conveyors, cable trays | Heat detectors, linear heat detection |

### Architecture

The FGS is a signal chain from field detectors through conditioning and a logic solver to alarms and final elements. An operator interface and event recording sit alongside it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-label="Fire and Gas System architecture">
<title>Fire and Gas System Architecture (svg_diagram)</title>
<rect width="900" height="450" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Fire and Gas System Architecture (svg_diagram)</text>
<rect x="20" y="50" width="185" height="40" fill="#1e3a5f" />
<text x="112" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Field Detectors</text>
<rect x="20" y="90" width="185" height="240" fill="#e8f0fa" stroke="#1e3a5f" />
<text x="32" y="120" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Flammable gas (LEL)</text>
<text x="32" y="150" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Toxic gas (ppm)</text>
<text x="32" y="180" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Oxygen</text>
<text x="32" y="210" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Flame (UV/IR/IR3)</text>
<text x="32" y="240" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Smoke and heat</text>
<text x="32" y="270" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Manual call points</text>
<text x="32" y="300" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Pressure/fusible loops</text>
<rect x="245" y="50" width="185" height="40" fill="#3b4a2f" />
<text x="337" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Input Conditioning</text>
<rect x="245" y="90" width="185" height="240" fill="#eef4e6" stroke="#3b4a2f" />
<text x="257" y="120" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Intrinsic safety barriers</text>
<text x="257" y="150" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">4-20 mA / HART inputs</text>
<text x="257" y="180" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Line-monitored digital</text>
<text x="257" y="200" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">inputs (open/short)</text>
<text x="257" y="230" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Redundant I/O channels</text>
<text x="257" y="260" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Diagnostics</text>
<rect x="470" y="50" width="185" height="40" fill="#7a2e1d" />
<text x="562" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Logic Solver (PLC)</text>
<rect x="470" y="90" width="185" height="240" fill="#fbece7" stroke="#7a2e1d" />
<text x="482" y="120" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Scaling and fault checks</text>
<text x="482" y="150" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Low/high alarm levels</text>
<text x="482" y="180" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Voting (1oo2, 2oo3)</text>
<text x="482" y="210" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Cause and effect logic</text>
<text x="482" y="240" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Latching, ack, reset</text>
<text x="482" y="270" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Inhibit/override control</text>
<rect x="695" y="50" width="185" height="40" fill="#4a2c6b" />
<text x="787" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Final Elements</text>
<rect x="695" y="90" width="185" height="240" fill="#f1eaf7" stroke="#4a2c6b" />
<text x="707" y="120" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Beacons and horns</text>
<text x="707" y="150" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">HVAC dampers and fans</text>
<text x="707" y="180" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Ignition source isolation</text>
<text x="707" y="210" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">ESD initiation</text>
<text x="707" y="240" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Deluge and foam valves</text>
<text x="707" y="270" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Gaseous agent release</text>
<line x1="205" y1="210" x2="243" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="210" x2="468" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="655" y1="210" x2="693" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="562" y1="330" x2="562" y2="358" stroke="#334155" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<rect x="20" y="360" width="860" height="70" fill="#f1f5f9" stroke="#334155" />
<text x="450" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Operator Interface and Records</text>
<text x="450" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">HMI annunciation | Sequence-of-events log | Hardwired panel | Data-only link to DCS | Bypass key switch</text>
</svg>

**Key Points**

- Critical detection-to-action paths are normally hardwired or run on the safety controller. They do not depend on a network link to the BPCS.
- The link to the DCS or SCADA is generally for display, logging, and diagnostics. It is not the path that executes protective actions.

### Detection Technologies

#### Flammable Gas Detectors

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Catalytic bead (pellistor) | Gas oxidizes on a heated bead and the resistance change is read by a bridge circuit | Low cost, responds to many combustibles, long field history | Requires oxygen. Can be poisoned or inhibited (silicones, H₂S, halogenated compounds, lead compounds). Poisoning can cause unrevealed failure, so periodic response checks are essential. |
| Point infrared (NDIR) | Hydrocarbons absorb infrared at characteristic wavelengths, compared with a reference channel | Works without oxygen, resistant to poisoning, self-diagnostic reference channel | Does not detect hydrogen. Optics can foul or fog. Calibration is gas-specific. |
| Open-path infrared | A beam across a path measures integrated concentration over distance | Covers long perimeters, good for detecting a gas cloud crossing the beam | Reports a path-integrated value, not a point value. Misalignment, heavy rain, and fog can attenuate the beam. |
| Ultrasonic gas leak detection | Senses the ultrasonic noise of a pressurized leak | Does not wait for gas to reach the sensor, so it is unaffected by wind dilution | Needs a pressurized release. Background ultrasonic noise needs care. Does not measure concentration. |
| TDLAS (tunable diode laser) | Laser absorption at a gas-specific line | Highly selective, suited to remote sensing | Higher cost and specialized maintenance. |
| Thermal conductivity | Measures heat transfer change in the gas mixture | Suited to high concentrations, including hydrogen or inert gases | Limited sensitivity at low concentrations. |

#### Toxic and Oxygen Detectors

| Technology | Typical targets | Notes |
| --- | --- | --- |
| Electrochemical | H₂S, CO, Cl₂, SO₂, NH₃, O₂ | Cross-sensitivity to other gases is possible. The cell has finite life and can be affected by temperature and humidity. Follow the manufacturer's guidance. |
| Metal-oxide semiconductor | H₂S, hydrogen | Susceptible to drift and cross-sensitivity |
| Photoionization (PID) | Volatile organic compounds | Mostly portable or specialized fixed use |

#### Fire Detectors

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Ultraviolet (UV) | Senses UV radiation from a flame | Fast response, detects hydrogen and metal fires | Blinded by oil film or dirt on the window. False alarms from arc welding, lightning, and some lamps. |
| Infrared (IR/IR3) | Senses flame flicker and radiation in infrared bands (hydrocarbon flames emit a strong CO₂ band) | Good range with multi-band designs. Less affected by some contaminants. | Hot objects and modulated heat sources can cause false alarms. Pure hydrogen flames lack the CO₂ band. |
| UV/IR | Combines both | Fewer false alarms | Shorter effective range than either alone, depending on design |
| Multi-spectrum | Several IR bands plus signal processing | Strong false-alarm discrimination | Higher cost. Performance depends on the vendor's algorithms. |
| Visual flame detection (video analytics) | Image processing on CCTV feeds | Wide area coverage and visual verification | Depends on lighting, optics, and analytics tuning |
| Heat (fixed or rate-of-rise) | Senses temperature or temperature rise | Simple and robust | Slow, because it needs heat to reach the detector |
| Smoke (photoelectric, aspirating) | Senses smoke particles | Early warning in enclosed spaces | Not suited to open outdoor process areas |
| Linear heat detection | Continuous cable or fiber along a path | Suited to cable trays, conveyors, tunnels | Alarm location accuracy depends on the technology |
| Pneumatic/fusible plug loops | Pressurized tubing that loses pressure on melting | Self-supervising by pressure monitoring | Needs physical routing near hazards |
| Manual call point | Human-initiated | Independent of automatic detection | Relies on people |

**Key Points**

- No single technology suits every hazard. Selection depends on fuel, environment, and false-alarm sources.
- Fire detector sensitivity ratings refer to defined test fires specified by the manufacturer and approval body. Coverage distances come from the datasheet.
- Different physical principles reduce common-cause failures. Pairing one optical type with a different technology in the same zone is a common practice.

### Signal Conditioning and Scaling

#### Analog Signals

For a detector transmitting 4–20 mA over a range of 0 to full scale ($FS$):

$$PV = \frac{I - 4}{16} \times FS$$

where $I$ is the current in mA and $PV$ is the process value in engineering units.

**Example**

A flammable gas detector spans 0–100 %LEL on 4–20 mA and reads 8 mA. The gas is methane (LEL ≈ 5 %vol).

$$PV = \frac{8 - 4}{16} \times 100 = 25\ \%LEL$$

The relationship between %LEL and volume percent is:

$$\text{vol\%} = \frac{\%LEL \times LEL_{vol\%}}{100}$$



$$\text{vol\%} = \frac{25 \times 5}{100} = 1.25\ \text{vol\%}$$

**Output**

| Quantity | Value |
| --- | --- |
| Process value | 25 %LEL |
| Concentration | 1.25 vol% methane |

A toxic example: an H₂S detector spans 0–100 ppm and reads 6 mA, so $PV = \frac{6-4}{16}\times 100 = 12.5$ ppm.

#### Fault Signalling

Currents outside the normal range indicate detector or wiring problems. A widely used convention (NAMUR NE43) treats currents below about 3.6 mA or above about 21 mA as failure indications. Behavior between 3.6–3.8 mA and 20.5–21 mA varies by vendor. Some detectors also use specific currents for calibration, inhibit, or warm-up. Consult the detector manual because these codes are vendor-specific.

#### Line-Monitored Digital Inputs

Contact-type devices such as manual call points and some heat detectors use resistors so the input module can distinguish four states.

| State | Circuit condition | Reading |
| --- | --- | --- |
| Normal | End-of-line resistor in circuit | Mid-range |
| Alarm | Alarm resistor or contact shorts part of the circuit | Different defined range |
| Open circuit fault | Broken wire | Very high resistance or no current |
| Short circuit fault | Shorted wire | Very low resistance or high current |

The resistor values and thresholds depend on the I/O module. Follow the module's specification.

### Alarm Levels and Setpoints

| Hazard | Low alarm | High alarm | Notes |
| --- | --- | --- | --- |
| Flammable gas | Commonly 10–25 %LEL | Commonly 40–60 %LEL | Site, regulator, and risk assessment dependent. Must account for detector accuracy, response time, and escalation time. |
| H₂S | Commonly around 10 ppm | Commonly 15–20 ppm | Set relative to applicable exposure limits. NIOSH lists 100 ppm as the IDLH. Verify the current regulatory limits. |
| Oxygen deficiency | 19.5 %vol | 23.5 %vol (enrichment) | These values align with common regulatory definitions for confined-space atmospheres. |

#### Design Rules for Alarm Logic

- **Deadband (hysteresis):** The alarm condition clears only after the reading falls below the setpoint by a margin, which prevents chatter.
- **Latching:** High alarms usually latch until the condition clears and an operator resets them.
- **Acknowledge vs reset:** Acknowledge silences the horn. Reset clears the latch.
- **Time filtering:** Some applications add a short confirmation time to ignore transients. The filter adds to response time and must be justified in the design.
- **Fault is not an alarm:** Detector faults annunciate separately so the operator does not confuse them with real gas.

### Voting Logic

#### Voting Architectures

$MooN$ means "M out of N" detectors must agree before action is taken.

| Architecture | Votes needed | Missed-hazard tolerance | Spurious-trip tolerance | Typical use |
| --- | --- | --- | --- | --- |
| 1oo1 | 1 of 1 | None | None | Low-criticality alarms |
| 1oo2 | 1 of 2 | Tolerates 1 dangerous failure | Higher spurious rate | Hazard-critical, spurious trips acceptable |
| 2oo2 | 2 of 2 | None | Tolerates 1 spurious failure | Where spurious action is costly or dangerous |
| 2oo3 | 2 of 3 | Tolerates 1 | Tolerates 1 | Balanced approach for high-consequence actions |

**Hardware Fault Tolerance (HFT)** is the number of faults a function can tolerate without losing its safety capability.

#### Degradation Strategy

When a detector in a 2oo3 group becomes unavailable (faulted or inhibited), designs commonly degrade the voting:

| Healthy detectors | Typical voting | Reason |
| --- | --- | --- |
| 3 | 2oo3 | Normal |
| 2 | 1oo2 | Retains hazard detection, accepts higher spurious risk |
| 1 | 1oo1 | Needs prompt corrective action |
| 0 | Alarm and possibly trip | Design decision from risk assessment |

Treating a faulted detector as a "vote to trip" gives the same 1oo2 outcome for the first fault. A site may instead choose 2oo2 on degradation to avoid spurious shutdown, which reduces protection. This must be a documented risk decision.

#### Quantifying Safety Performance

For low-demand safety functions, simplified average PFD approximations are:

$$PFD_{avg,1oo1} \approx \frac{\lambda_{DU}\, T_I}{2}$$



$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU}\, T_I)^2}{3}$$



$$PFD_{avg,2oo3} \approx (\lambda_{DU}\, T_I)^2$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof test interval. Common-cause failures are added using a beta factor $\beta$:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU}\, T_I)^2}{3} + \beta\,\frac{\lambda_{DU}\, T_I}{2}$$



$$PFD_{avg,2oo3} \approx (\lambda_{DU}\, T_I)^2 + \beta\,\frac{\lambda_{DU}\, T_I}{2}$$

Dangerous undetected failures depend on diagnostics:

$$\lambda_{DU} = \lambda_D\,(1 - DC)$$

where $DC$ is diagnostic coverage. These formulas are simplified. They ignore repair time, detected dangerous failures, and imperfect proof tests, so use them for understanding rather than certification.

**Example**

Assume a detector with $\lambda_{DU} = 2\times10^{-6}$ per hour and $T_I = 8760$ h (one year). These values are illustrative, not manufacturer data. Then $\lambda_{DU} T_I = 0.01752$ and $\beta = 5\%$.

**Output**

| Architecture | Without common cause | With $\beta = 5\%$ |
| --- | --- | --- |
| 1oo1 | $8.76\times10^{-3}$ | n/a |
| 1oo2 | $1.02\times10^{-4}$ | $5.40\times10^{-4}$ |
| 2oo3 | $3.07\times10^{-4}$ | $7.45\times10^{-4}$ |

With these inputs, redundancy improves PFD by roughly an order of magnitude or more. Common-cause failure then dominates. This is why diversity of detector technology, separation, and good maintenance matter as much as the voting architecture. Architectural constraints (HFT requirements) and the contribution of the logic solver and final elements apply on top of these detector-only numbers.

### Logic Flow

The following diagram shows the per-detector and group-level decision sequence for a flammable gas group.

```mermaid
flowchart TD
    A["Read 4-20 mA input"] --> B{"Within 3.6 to 21 mA?"}
    B -- No --> F["Set detector FAULT, alert maintenance, apply degraded voting"]
    B -- Yes --> C["Scale to engineering units"]
    C --> D{"Above low alarm setpoint?"}
    D -- No --> Z["Normal"]
    D -- Yes --> E["Latch LOW alarm, alert operator"]
    E --> G{"Above high alarm setpoint?"}
    G -- No --> Z2["Remain at low alarm"]
    G -- Yes --> H["Latch HIGH alarm for this detector"]
    H --> I{"Voting satisfied by healthy detectors?"}
    I -- No --> J["Local high alarm only"]
    I -- Yes --> K["Execute cause and effect actions: horn, ventilation, isolation, ESD"]
```

### Cause and Effect Matrix

A **Cause and Effect (C&E) matrix** is the master specification of what each detection event triggers. Rows are causes, columns are effects, and a mark means "this cause activates this effect." The C&E matrix is the contract between process safety engineering and the PLC programmer, and it is the document tested during commissioning.

**Example**

An enclosed gas compressor building with mechanical ventilation (illustrative design, not a universal rule):

| Cause | Gas alarm | Fire alarm | Ventilation to high | Dampers close | Isolate ignition sources | Compressor ESD | Deluge |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Gas LOW (any 1 detector ≥ 20 %LEL) | X |  |  |  |  |  |  |
| Gas HIGH (2oo3 ≥ 50 %LEL) | X |  | X |  | X | X |  |
| Flame detected (2oo3 optical) |  | X |  | X | X | X | X |
| Manual call point |  | X |  | X |  | X |  |
| Detector fault | Maintenance alarm only |  |  |  |  |  |  |

**Key Points**

- The same facility can respond differently to gas and fire. For a gas release in an enclosure, ventilation is typically increased to dilute the cloud. For a fire, dampers close to limit air supply and spread.
- Every output should have a clear safe-state definition and a rule for what happens on loss of power or loss of signal.
- Each C&E intersection should carry a justification so that later changes can be assessed through Management of Change.

### Mitigation Actions

| Category | Actions |
| --- | --- |
| Notification | Local beacons and horns, general alarm, public address, remote alarm to control room |
| Ventilation | Increase ventilation for gas dilution, or close dampers to isolate for fire |
| Ignition control | Shut down or de-energize non-hazardous-area-rated equipment, stop hot work permits |
| Process isolation | Initiate ESD, close isolation valves, stop compressors, blowdown if the design requires it |
| Active fire protection | Water deluge, foam, water mist, gaseous agents (clean agent, CO₂) |
| Evacuation support | Door release, emergency lighting, muster alarms |

#### Gaseous Suppression Sequence

Gaseous extinguishing systems are dangerous to people, especially CO₂. They use confirmation logic and pre-discharge steps (consult NFPA 12 and NFPA 2001 and the applicable local rules).

```mermaid
flowchart TD
    A["Detection zone A alarm"] --> B["Detection zone B alarm: cross-zone confirmation"]
    B --> C["Pre-discharge alarm and strobes"]
    C --> D["Close dampers, trip ventilation and ignition sources, release door locks"]
    D --> E["Evacuation time delay"]
    E --> F{"Abort or hold active?"}
    F -- Yes --> G["Suspend discharge and alarm"]
    F -- No --> H["Release agent"]
    H --> I["Hold time and interlocked post-discharge ventilation"]
```

**Key Points**

- Suppression outputs are commonly energize-to-actuate with circuit supervision (open and short detection), because losing power must not discharge agent or trigger deluge unintentionally. This is typical practice and depends on the risk assessment.
- Manual abort and lockout (maintenance) functions need strong access control and alarm indication.

### PLC Implementation

#### Controller Selection

| Option | Notes |
| --- | --- |
| Dedicated safety PLC (certified to IEC 61508) | Preferred when the FGS carries a SIL requirement. Includes built-in diagnostics and certified function blocks. |
| Standard PLC | May be used where no SIL is required and the risk assessment allows it. |
| Combined ESD/FGS logic solver | Reduces integration complexity but needs careful separation of functions and maintenance bypass handling. |

[Unverified] Programming languages and block libraries available in safety PLCs are often restricted to certified or limited-variability sets and vary by vendor. Check the vendor's safety manual.

#### Detector Function Block

The following IEC 61131-3 Structured Text sketch shows scaling, fault detection, hysteresis, latching, and inhibit handling. It is an educational illustration, not a certified safety function.

```pascal
FUNCTION_BLOCK FB_AnalogGasDetector
VAR_INPUT
    I_mA       : REAL;            // raw current from analog input
    RangeLow   : REAL := 0.0;     // engineering value at 4 mA
    RangeHigh  : REAL := 100.0;   // engineering value at 20 mA (for example %LEL)
    LowSP      : REAL := 20.0;
    HighSP     : REAL := 50.0;
    Hyst       : REAL := 2.0;     // deadband
    FaultLo_mA : REAL := 3.6;
    FaultHi_mA : REAL := 21.0;
    Inhibit    : BOOL;            // managed, time-limited maintenance inhibit
    AckReset   : BOOL;            // operator reset command
END_VAR
VAR_OUTPUT
    PV          : REAL;
    Fault       : BOOL;
    Unavailable : BOOL;           // fault or inhibit, used for voting
    LowAlarm    : BOOL;
    HighAlarm   : BOOL;
    HighVote    : BOOL;
END_VAR
VAR
    LowCond  : BOOL;
    HighCond : BOOL;
    RT_Reset : R_TRIG;
END_VAR

Fault := (I_mA < FaultLo_mA) OR (I_mA > FaultHi_mA);
PV := RangeLow + ((I_mA - 4.0) / 16.0) * (RangeHigh - RangeLow);

IF NOT Fault THEN
    IF PV >= LowSP THEN
        LowCond := TRUE;
    ELSIF PV < (LowSP - Hyst) THEN
        LowCond := FALSE;
    END_IF;
    IF PV >= HighSP THEN
        HighCond := TRUE;
    ELSIF PV < (HighSP - Hyst) THEN
        HighCond := FALSE;
    END_IF;
ELSE
    LowCond := FALSE;     // a faulted channel produces a fault, not a process alarm
    HighCond := FALSE;
END_IF;

// Latch on condition, clear only after reset with the condition gone
RT_Reset(CLK := AckReset);
LowAlarm  := LowAlarm OR LowCond;
HighAlarm := HighAlarm OR HighCond;
IF RT_Reset.Q AND NOT LowCond  THEN LowAlarm  := FALSE; END_IF;
IF RT_Reset.Q AND NOT HighCond THEN HighAlarm := FALSE; END_IF;

Unavailable := Fault OR Inhibit;
HighVote    := HighAlarm AND NOT Unavailable;
```

#### 2oo3 Voting Function Block

```pascal
FUNCTION_BLOCK FB_Vote2oo3
VAR_INPUT
    V1, V2, V3 : BOOL;               // detector in high alarm
    U1, U2, U3 : BOOL;               // detector unavailable (fault or inhibit)
    DegradeTo1oo2       : BOOL := TRUE;
    TripWhenNoneHealthy : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    Trip     : BOOL;
    Degraded : BOOL;
END_VAR
VAR
    nHealthy : INT;
    nAlarm   : INT;
END_VAR

nHealthy := BOOL_TO_INT(NOT U1) + BOOL_TO_INT(NOT U2) + BOOL_TO_INT(NOT U3);
nAlarm   := BOOL_TO_INT(V1 AND NOT U1)
          + BOOL_TO_INT(V2 AND NOT U2)
          + BOOL_TO_INT(V3 AND NOT U3);
Degraded := nHealthy < 3;

CASE nHealthy OF
    3: Trip := (nAlarm >= 2);
    2: IF DegradeTo1oo2 THEN
           Trip := (nAlarm >= 1);
       ELSE
           Trip := (nAlarm >= 2);
       END_IF;
    1: Trip := (nAlarm >= 1);
    0: Trip := TripWhenNoneHealthy;
END_CASE;
// Sealing the trip in and the reset sequence are handled by the downstream shutdown logic.
```

#### Inhibit, Override, and Bypass Management

| Term | Meaning (terminology varies by site) |
| --- | --- |
| Inhibit | Suppresses a detector's contribution during maintenance or calibration |
| Override | Blocks an output action, such as preventing suppression discharge during maintenance |
| Bypass | General term, often covering both |

Good practice includes key-switch or authorization-controlled access, time limits with alarms when exceeded, visible indication on the HMI and panel, logging of who and when, and a procedure that ensures compensating measures while safety functions are bypassed.

#### Additional Implementation Considerations

- **Sequence of Events (SOE) recording:** Time-stamped event logs help reconstruct incidents and verify logic behavior.
- **Alarm management:** Prioritization and rationalization (ISA-18.2, IEC 62682) prevent alarm floods when multiple detectors respond to one event.
- **Independence:** Keep FGS logic and I/O independent of the BPCS. Shared components create common-cause failure paths.
- **Communications:** Modbus, OPC UA, or similar links for status and diagnostics are acceptable, but should not carry safety-critical commands unless the protocol and architecture are designed for that.
- **Cybersecurity:** Apply IEC 62443 practices. Restrict engineering access and protect bypass and forcing functions.
- **Building fire alarm interface:** [Unverified] In many jurisdictions, life-safety fire alarm for occupied buildings requires listed fire alarm control panels, and a PLC does not substitute for one. Process-area FGS commonly interfaces with such panels. Confirm local requirements.

### Detector Placement and Coverage

#### Gas Density and Placement

| Gas | Approx. relative density (air = 1) | Typical placement tendency |
| --- | --- | --- |
| Hydrogen | ≈ 0.07 | High, at ceilings and roof peaks |
| Methane | ≈ 0.55 | High |
| Ammonia | ≈ 0.6 | High (can behave differently when cold or aerosolized) |
| Carbon monoxide | ≈ 0.97 | Breathing zone |
| Hydrogen sulfide | ≈ 1.19 | Low to mid-level, near sources |
| Propane | ≈ 1.5 | Low |
| Chlorine | ≈ 2.5 | Low |

Real dispersion depends on temperature, release pressure, momentum, obstructions, and ventilation. Cold vapors (for example LNG vapor immediately after release) can behave as heavier than air. Wind and ventilation patterns often matter more than density.

#### Placement Principles

- Place point detectors near likely leak sources such as flanges, valves, compressor seals, and pump seals, and at ventilation inlets and outlets.
- Use open-path detectors along perimeters or between equipment blocks where clouds are likely to drift.
- Place fire detectors with unobstructed line of sight inside their field of view. Account for obstructions, window fouling, and sun reflection.
- Evaluate coverage with scenario analysis, gas dispersion modeling (CFD), and fire modeling, supported by prescriptive guidance where available.

#### Coverage Metrics

A simplified geographic coverage measure is:

$$C_{geo} = \frac{A_{covered}}{A_{total}} \times 100\%$$

For voting systems, the covered area should be evaluated for the number of detectors needed to satisfy voting even after one failure. A location seen by only one detector cannot support 2oo3 action.

[Unverified] The ISA-TR84.00.07 effectiveness approach is commonly presented as combining detector coverage, detection safety availability, and mitigation effectiveness into an overall effectiveness measure. Confirm the exact definitions and calculation in the current technical report before applying.

### Response Time Budget

Total time from hazard to completed mitigation must be shorter than the time the hazard takes to escalate to an unacceptable outcome:

$$t_{response} = t_{T90} + t_{filter} + t_{scan} + t_{vote} + t_{output} + t_{actuator} \le t_{escalation}$$

where $t_{T90}$ is the detector's time to reach 90 % of final reading and $t_{actuator}$ is the final element's operating time, such as valve stroke or damper closure.

**Example** (illustrative values)

| Term | Time |
| --- | --- |
| Detector $t_{T90}$ | 20 s |
| Input filter | 1 s |
| PLC scan and logic | 0.2 s |
| Confirmation delay | 2 s |
| Output module | 0.1 s |
| Damper closure | 10 s |

**Output**

$$t_{response} = 20 + 1 + 0.2 + 2 + 0.1 + 10 = 33.3\ \text{s}$$

If the hazard analysis says the cloud could reach an ignition source in 30 s, this design fails the requirement even though every component works. Detector placement, faster technology (such as ultrasonic detection for pressurized leaks), or relaxed final-element timing would be evaluated.

### Power, Wiring, and Hazardous Areas

- **Power:** Use redundant power supplies and UPS or battery backup sized to the duration required by the safety philosophy. Monitor power health and alarm on failure.
- **Hazardous area protection:** Detectors in classified areas use certified protection methods (intrinsic safety, flameproof enclosures, increased safety) under ATEX, IECEx, or NEC/CEC schemes.
- **Cabling:** Fire-resistant or circuit-integrity cables and routing away from hazards help the system keep working during the event it is meant to respond to.
- **Segregation:** Separate redundant detector cables and power to reduce common-cause failures.
- **Grounding and surge protection:** Outdoor detectors are exposed to lightning-induced surges. Use appropriate surge protection.
- **Diagnostics:** HART or digital diagnostics can report sensor health and calibration state to the maintenance system.

### Testing and Maintenance

| Activity | Purpose | Notes |
| --- | --- | --- |
| Bump (function) test | Confirm the detector responds to test gas | Frequency set by the site's safety plan and manufacturer guidance |
| Calibration | Adjust zero and span against certified gas | Use the correct gas or documented cross-sensitivity factors |
| Optical check | Test flame detector response with approved test sources | Check windows for fouling |
| Loop test | Confirm wiring, I/O, scaling, alarm levels | Include fault injection (open and short) |
| C&E functional test | Verify every cause activates every intended effect | Test in sequence and in combination |
| Final element test | Confirm valves, dampers, and deluge respond | Partial or full stroke depending on risk |
| Proof test | Reveal dangerous undetected failures | Interval $T_I$ feeds the PFD calculation |

**Key Points**

- Sensor service life depends on type and environment. Follow the manufacturer's replacement guidance.
- Every inhibit applied during testing must be removed and verified, and the verification recorded.
- Calibration and test records support both compliance and PFD assumptions.
- Changes to setpoints, voting, or C&E need Management of Change.

### Standards and Regulations

[Unverified] Edition numbers and local applicability vary by jurisdiction and company engineering standards. Confirm the current versions.

| Standard | Scope |
| --- | --- |
| IEC 61508 | Functional safety of electrical, electronic, and programmable systems (general framework) |
| IEC 61511 / ANSI/ISA-84.00.01 | Safety instrumented systems for the process industry |
| ISA-TR84.00.07 | Guidance on evaluating the effectiveness of fire and gas systems |
| IEC 60079-29 series | Flammable gas detector performance, selection, installation, and open-path detectors |
| EN 50402 | Functional safety requirements for fixed gas detection systems |
| NFPA 72 | Fire alarm and signaling |
| NFPA 12, 15, 16, 2001 | CO₂, water spray, foam-water, and clean-agent suppression systems |
| API RP 14C, API RP 14G, ISO 10418 | Offshore process safety systems and fire prevention and control |
| EN 54 series | Fire detection and fire alarm systems for buildings |
| ISA-18.2 / IEC 62682 | Alarm management |
| IEC 62443 | Industrial cybersecurity |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Catalytic sensors poisoned without notice | Detector reads low or zero during a release | Periodic gas response tests, consider IR detectors |
| Hydrogen service with IR-only detectors | Gas not detected | Select a hydrogen-capable technology |
| Fouled flame detector windows | Reduced sensitivity or blindness | Window cleaning schedule and built-in optical integrity checks |
| False flame alarms from welding or sun reflection | Spurious shutdown | Multi-spectrum detectors, hot-work controls, voting |
| Wrong calibration gas | Inaccurate reading | Use the specified gas or correct with documented factors |
| Inhibits left active | Unprotected area | Time limits, alarms, and handover checks |
| Coverage designed on drawings only | Blind spots in the real installation | Verify with site walkdowns and scenario analysis |
| Voting without coverage overlap | Voting cannot be satisfied | Check redundancy of coverage at each release point |
| Common-cause failures | PFD worse than calculated | Diversity, separation, and maintenance discipline |
| Poor alarm rationalization | Operator overload | Prioritize and suppress consequential alarms |

### Worked Example: Compressor Building

**Scenario:** An enclosed natural gas compressor building has forced ventilation, three catalytic or infrared flammable gas detectors in the high zone, and three flame detectors.

**Design choices**

- Gas detectors: three IR point detectors in a 2oo3 group, 4–20 mA, 0–100 %LEL, low alarm 20 %LEL, high alarm 50 %LEL, deadband 2 %LEL.
- Flame detectors: three multi-spectrum detectors, 2oo3 for action.
- Gas HIGH action: horn and beacon, ventilation to high speed, isolate non-rated electrical equipment, compressor ESD.
- Flame action: fire alarm, close dampers, ESD, release deluge after confirmation.

**Trace**

| Step | Detector 1 | Detector 2 | Detector 3 | Result |
| --- | --- | --- | --- | --- |
| t0 | 4.0 mA (0 %LEL) | 4.0 mA | 4.0 mA | Normal |
| t1 | 7.2 mA (20 %LEL) | 4.0 mA | 4.0 mA | LOW alarm only |
| t2 | 12.0 mA (50 %LEL) | 8.0 mA (25 %LEL) | 4.0 mA | D1 HIGH, 1 of 3 votes, no trip |
| t3 | 14.4 mA (65 %LEL) | 12.8 mA (55 %LEL) | 8.0 mA | 2oo3 satisfied, trip actions execute |
| Variant | 14.4 mA | 2.0 mA (fault) | 12.8 mA (55 %LEL) | D2 unavailable, voting degrades to 1oo2, trip on D1 and D3 |

**Output**

At t3 the compressor trips, ventilation runs high, and non-rated equipment isolates. The latched high alarms require operator reset after the gas clears. If detector 2 has failed, the group continues protecting at 1oo2 until repaired, with a maintenance alarm active.

### Checkpoint Questions

1. A gas detector with a 0–50 %LEL span outputs 16 mA. What is the reading?

   *Answer:* $\frac{16-4}{16}\times 50 = 37.5\ \%LEL$.
2. Why does a 2oo3 group degrade to 1oo2 after one detector fault?

   *Answer:* With one detector unavailable, requiring two of the remaining two (2oo2) would remove tolerance to a missed hazard. 1oo2 retains detection at the cost of higher spurious risk.
3. Why can a pellistor be a poor choice where silicone vapors are present?

   *Answer:* Silicone compounds can poison the catalytic bead, reducing sensitivity and potentially causing an unrevealed failure.
4. Why is C&E documentation tested during commissioning?

   *Answer:* It is the specification of every detection-to-action path, so the test confirms the logic and field devices behave as the safety design intends.
5. Why might a system with perfect redundancy still show a poor PFD?

   *Answer:* Common-cause failures (shared environment, calibration error, maintenance error) contribute directly through the $\beta$ term.

### Conclusion

An FGS is only as effective as its weakest link: the detector coverage, the signal integrity, the voting and C&E logic, the final elements, and the testing discipline. The PLC logic is the visible part, but design depends on hazard analysis, physical placement, response-time budgets, and lifecycle maintenance.

### Related Topics

- Safety Integrity Level determination (LOPA, risk graphs)
- Emergency Shutdown systems and ESD hierarchy
- Cause and Effect matrix development and verification
- Hazardous area classification and equipment protection methods
- Gas dispersion and fire modeling for coverage studies
- Alarm management and rationalization
- Safety PLC architectures (TMR, 1oo2D)
- Proof testing strategies and partial stroke testing
- Management of Change and bypass management
- Functional safety assessment and lifecycle documentation