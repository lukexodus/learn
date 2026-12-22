## Beacons, Horns, and Indicators

### Overview

Beacons, horns, and indicators are **annunciation devices**: output-side field devices that convert PLC logic states into signals a human can see or hear. They are classed as final control elements because the PLC drives them through discrete (digital) outputs, but they act on people rather than on the process. Their purpose is to communicate:

- Machine and process state (running, stopped, idle, waiting)
- Abnormal conditions (warnings, faults, alarms)
- Required operator action (material low, assistance requested, acknowledge)
- Imminent hazards (pre-start warnings, moving equipment, emergency conditions)

Effective annunciation depends on both electrical interfacing (output module type, load current, wiring) and human factors (color meaning, sound level, flash rate, alarm priority).

**Key Points**

- Indicators and beacons give visual signals; horns, sirens, and sounders give audible signals. Combination units provide both.
- Signal meaning must be consistent and based on standardized color and tone conventions.
- Output module type (relay, sourcing/sinking transistor, triac) and load characteristics (LED, incandescent, electromechanical coil, strobe capacitor) decide whether a device will work reliably.
- Annunciation logic (priority, flashing, acknowledgment, silencing) is as important as the hardware.
- Signaling devices are normally not safety functions. Where a warning is part of a risk-reduction measure, apply the relevant machine-safety standards and do not rely on ordinary PLC outputs alone.

### Classification of Signaling Devices

| Category | Device | Typical Use | Signal Type |
| --- | --- | --- | --- |
| Visual, local | Panel pilot light (22.5 mm / 30.5 mm) | Power on, mode, valve open/closed, status on an operator panel | Steady or flashing light |
| Visual, local | Stack light / signal tower | Machine status visible across a production area | Multi-color steady, flashing, or segmented |
| Visual, area | Beacon (rotating, strobe, LED flashing) | Warning, alarm, restricted-area entry, pre-start | High-intensity flashing or rotating light |
| Audible | Horn / electronic sounder | Alarm, warning before start, evacuation | Continuous, pulsed, or multi-tone sound |
| Audible | Buzzer (piezo or electromechanical) | Short-range operator alert, panel keypress or fault tone | Low-level tone |
| Audible | Siren | Wide-area alarm | Rising/falling or warbling tone |
| Combined | Beacon-horn / strobe-sounder | Alarm and warning in noisy or large areas | Light and sound together |
| Smart | IO-Link / fieldbus stack light | Segment-level control over one cable, diagnostics | Configurable colors and effects |

### Standards and Color Conventions

Color meaning is defined by standards so operators interpret signals the same way across machines. Exact requirements depend on region, industry, and the edition in force, so verify against current documents.

| Standard / Guideline | Scope |
| --- | --- |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, including colors of indicator lights and flashing usage |
| IEC 60073 / EN 60073 | Coding principles for indicators and actuators (colors and meaning) |
| IEC 61310-1 | Machine safety: requirements for visual, acoustic, and tactile signals |
| ISO 11428 | Ergonomics: visual danger signals |
| ISO 7731 | Ergonomics: auditory danger signals |
| ISO 11429 | System of auditory and visual danger and information signals |
| ANSI/ISA-18.2 / IEC 62682 | Alarm management lifecycle (prioritization, acknowledgment states, rationalization) |
| OSHA 29 CFR 1910.165 | Employee alarm systems (US); alarms must be recognizable and perceivable above ambient conditions |

**Indicator light and stack light color meanings (typical IEC 60204-1 / NFPA 79 practice)**

| Color | Typical Meaning | Typical Operator Response |
| --- | --- | --- |
| Red | Emergency, fault, dangerous condition | Immediate action |
| Yellow / Amber | Abnormal condition, warning, impending critical state | Monitor or intervene |
| Green | Normal condition, safe, running | None |
| Blue | Mandatory action, operator assistance required | Perform the indicated task |
| White / Clear | Neutral, general information, process status | None specific |

Flashing generally signals higher urgency, a discrepancy between commanded and actual state, or a transition in progress. A common flash rate is roughly 1–2 Hz; keeping flash rates low also reduces photosensitivity concerns [common guidance; verify against applicable standards and the device datasheet].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Stack Light Color Semantics (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Stack Light Color Semantics (svg_diagram)</text>
<rect x="80" y="48" width="100" height="12" rx="4" fill="#555555" />
<rect x="85" y="64" width="90" height="46" fill="#d32f2f" stroke="#222222" />
<rect x="85" y="114" width="90" height="46" fill="#ffb300" stroke="#222222" />
<rect x="85" y="164" width="90" height="46" fill="#388e3c" stroke="#222222" />
<rect x="85" y="214" width="90" height="46" fill="#1976d2" stroke="#222222" />
<rect x="85" y="264" width="90" height="46" fill="#f5f5f5" stroke="#222222" />
<rect x="80" y="312" width="100" height="18" rx="3" fill="#555555" />
<line x1="180" y1="87" x2="205" y2="87" stroke="#888888" />
<line x1="180" y1="137" x2="205" y2="137" stroke="#888888" />
<line x1="180" y1="187" x2="205" y2="187" stroke="#888888" />
<line x1="180" y1="237" x2="205" y2="237" stroke="#888888" />
<line x1="180" y1="287" x2="205" y2="287" stroke="#888888" />
<text x="212" y="92" font-size="13" fill="#222222">Red: fault, emergency stop, immediate action required</text>
<text x="212" y="142" font-size="13" fill="#222222">Amber: warning, impending abnormal condition</text>
<text x="212" y="192" font-size="13" fill="#222222">Green: normal operation, machine running</text>
<text x="212" y="242" font-size="13" fill="#222222">Blue: mandatory action, operator assistance requested</text>
<text x="212" y="292" font-size="13" fill="#222222">White: neutral information, general status</text>
<text x="350" y="360" text-anchor="middle" font-size="12" fill="#555555">Color meanings follow IEC 60204-1 / IEC 60073 conventions; site standards may differ.</text>
</svg>

### Device Technologies

#### Pilot Lights (Panel Indicators)

- Mounted in 22.5 mm or 30.5 mm panel cutouts; the lamp module may be integral or replaceable.
- LED modules dominate: low current (a few mA to tens of mA), long life, vibration resistant, and available for 24 VDC, 24 VAC/DC, and 120/230 VAC.
- Legacy incandescent lamps draw higher current and have a cold-filament inrush that is typically around 10× the steady-state current.
- A **push-to-test** feature lets the operator verify the lamp. The same function can be implemented in PLC logic (lamp test).
- IP/NEMA ratings (for example IP65, NEMA 4X) apply to the mounted device, not just the module.

#### Stack Lights (Signal Towers)

- Modular stacks of 1–5 (or more) colored segments, optionally topped with a sounder.
- Segment diameters are commonly in the range of 30–70 mm. Diameter affects visible distance.
- Operating modes per segment: steady, flashing, and in some units rotating or strobe effects.
- Wired as individual discrete outputs (one wire per segment plus common) or connected through a fieldbus interface.

#### Beacons

| Type | Characteristics | Considerations |
| --- | --- | --- |
| Rotating (motor-driven reflector) | Sweeping light pattern with high conspicuity | Moving parts wear; motor inrush |
| Xenon strobe | Very high peak intensity, short bright flashes | Capacitor-charging inrush; EMI; limited life of the flash tube |
| LED steady / flashing | Long life, low current, selectable patterns | Intensity specified in candela or effective intensity; check ambient light visibility |
| LED multi-pattern | Selectable steady, flash, double-flash, rotate effects via DIP switch or wiring | Pattern selection is hardware-defined per model |

Beacons for hazardous areas must carry the appropriate certification (for example ATEX/IECEx zone ratings or NEC Class/Division ratings) and be installed per the manufacturer's control drawing.

#### Horns, Sirens, and Sounders

| Type | Mechanism | Typical Characteristics |
| --- | --- | --- |
| Piezo buzzer | Piezoelectric diaphragm driven by an oscillator | Compact, low current, moderate level |
| Electromechanical horn | Diaphragm driven by a coil/armature interrupter | Higher current, inductive load, loud |
| Electronic horn/sounder | Oscillator and speaker driver | Multiple selectable tones, lower current for sound level |
| Siren | Rotary or electronic | Wide-area coverage, high level |

Key datasheet parameters include sound pressure level (dB, usually specified at 1 m or 10 ft), operating voltage range, current draw, tone selection, frequency content, ingress protection, and operating temperature. Sound with significant energy in roughly the 500–3000 Hz range is commonly considered easier to perceive and locate than very low or very high frequencies.

#### Smart Signaling Devices

- **IO-Link stack lights and indicators** use one M12 cable for power and control, with per-segment color, intensity, and effect configuration.
- **Fieldbus-connected beacons** (for example over EtherNet/IP, PROFINET, or Modbus, depending on model) accept process data from the PLC.
- Features vary by manufacturer and may include run/level-bar modes, segment brightness, audible tone selection, and device diagnostics.
- They reduce wiring but add a dependency on the network and device configuration. Confirm the behavior on communication loss (last state, off, or a configured fallback) in the device documentation.

### Electrical Interfacing to PLC Outputs

#### Output Module Compatibility

A **sourcing** DC transistor output switches the positive supply to the load, and a **sinking** output switches the load's return to 0 V. A **relay** output isolates the load with a mechanical contact, and a **triac** output switches AC loads electronically.

| Output Type | Suitable Loads | Cautions |
| --- | --- | --- |
| DC transistor (sourcing or sinking) | 24 VDC LED indicators, LED beacons, electronic sounders | Match polarity and current ratings; add flyback diode for coil-based horns |
| Relay | Mixed AC/DC loads, higher current, isolated circuits | Contact wear from incandescent inrush or inductive loads; limited switching cycles; avoid rapid flashing with relay contacts |
| Triac (AC solid-state) | 120/230 VAC pilot lights and beacons | Off-state leakage current can partially light LEDs; minimum load current requirement |
| Interposing relay or contactor | Loads exceeding module rating (large horns, multiple strobes) | Adds a component and a coil to suppress |

> Use a relay output for fast flashing only if the relay's rated electrical life supports the cycle count. Flashing at 1 Hz equals $86400$ operations per day, so use a solid-state output or a beacon with its own internal flasher where possible.

#### Load Current Budgeting

Every output point and output common group has a rated current. The total load on a common should not exceed the group rating:

$$I_{total}=\sum_{k=1}^{n} I_k$$

**Example:** One stack light has four LED segments at 40 mA each and a 24 VDC horn at 250 mA. With all devices on:

$$I_{total}=4(0.04)+0.25=0.41\ \text{A}$$

This stays under a typical per-point rating of 0.5 A and a per-common rating of 2 A, but always verify against the specific module's datasheet.

#### Voltage Drop on Long Runs

Copper conductor resistance for a round-trip cable:

$$R=\frac{\rho\,(2L)}{A}$$

where $\rho\approx0.0172\ \Omega\cdot\text{mm}^2/\text{m}$ for copper at about 20 °C, $L$ is one-way length in meters, and $A$ is conductor cross-section in $\text{mm}^2$.

**Example:** A 0.5 A load on a 100 m run of 1.5 mm² cable:

$$R=\frac{0.0172\times200}{1.5}\approx2.29\ \Omega$$



$$V_{drop}=I\cdot R=0.5\times2.29\approx1.15\ \text{V}$$

On a 24 VDC supply, the device sees roughly $22.85$ V, a drop of about 4.8%. This is generally acceptable for devices with a ±10% tolerance, but confirm the minimum operating voltage on the device datasheet.

#### Inductive Loads: Flyback Protection

Electromechanical horns and some sirens contain coils. When a transistor output switches off, the collapsing field produces a voltage spike that can damage the output. Place a diode across the load with the cathode toward the positive side.

```plaintext
 +24 V ──[ PLC sourcing output ]──┬──────────────┐
                                  │              │
                                 (+)            ─┴─  Flyback diode
                              Horn coil         ▲    (cathode to the + side)
                                 (-)            ─┬─
                                  │              │
  0 V  ───────────────────────────┴──────────────┘
```

AC loads can instead use an RC snubber or MOV across the load, depending on the output module's recommendations.

#### Triac Leakage and "Ghost" Lighting

A triac output conducts a small leakage current when "off." An LED indicator with a high-impedance input can glow faintly. A **bleeder resistor** in parallel with the load shunts the leakage so the voltage across the LED stays below its turn-on threshold:

$$V_{off}=I_{leak}\cdot R_{bleed}$$

**Example:** For $I_{leak}=1.5$ mA and a target off-state voltage below 10 V, choose $R_{bleed}=5\ \text{k}\Omega$. This gives $V_{off}=7.5$ V. When the output is on, the resistor dissipates:

$$P=\frac{V^2}{R}=\frac{120^2}{5000}\approx2.9\ \text{W}$$

Select a resistor with an appropriate power rating, or switch to a relay or DC solution to avoid the dissipation.

#### Typical Wiring Summary

```plaintext
DC discrete output (sourcing PLC output, 24 VDC):
    PLC Q0.x ──────────► Beacon (+)
    0 V (common) ◄────── Beacon (-)

AC output through triac:
    L1 ──[ PLC AC output ]──► Beacon ──► N

Large or multiple loads:
    PLC output ──► Interposing relay coil (with suppression)
    Relay contact ──► Supply ──► Horn/Beacon
```

```mermaid
flowchart LR
    A[PLC Logic: alarm and status conditions] --> B[Annunciation Logic: priority, flash, acknowledge]
    B --> C[Output Module: transistor, relay, or triac]
    C --> D{Load within module rating?}
    D -- Yes --> E[Direct to device]
    D -- No --> F[Interposing relay or contactor]
    F --> E
    E --> G[Indicator or Stack Light]
    E --> H[Beacon]
    E --> I[Horn or Sounder]
```

### Audible and Visual Performance Calculations

#### Distance Attenuation of Sound

For a point source in a free field (no reflections), the sound pressure level at distance $r$ is:

$$L(r)=L_{ref}-20\log_{10}\left(\frac{r}{r_{ref}}\right)$$

A horn rated at 100 dB at 1 m produces approximately $100-20\log_{10}(8)\approx81.9$ dB at 8 m. Reflective factory environments change this result, so treat it as a first estimate and verify by measurement.

#### Required Level Over Ambient Noise

A signal must be audible above ambient noise. A common rule of thumb is that the signal should exceed the ambient level at the listener by roughly 10–15 dB, while ISO 7731 provides formal criteria based on masked thresholds. Excessively loud signals can startle workers or add to hearing damage risk.

**Example:** Ambient noise is 85 dB(A) and the farthest listener is 10 m away. Target level at the listener is $85+15=100$ dB(A). The required source level at 1 m is:

$$L_1=100+20\log_{10}(10)=120\ \text{dB}$$

This is near the upper limit of practical horns, so the design should instead use several horns closer to the listeners, add visual beacons, or reduce ambient noise.

#### Combining Multiple Sources

For uncorrelated sources:

$$L_{total}=10\log_{10}\left(\sum_{i=1}^{n}10^{L_i/10}\right)$$

Two identical 110 dB sources give $10\log_{10}(2\times10^{11})\approx113$ dB, a gain of about 3 dB.

#### Visual Detectability

- Mount beacons and stacks at heights and positions with a clear line of sight to the people who must see them.
- Intensity (candela) needs to be matched to ambient lighting; a beacon that is clearly visible indoors can wash out in direct sunlight.
- Use color plus flash pattern so the signal remains distinguishable for color-vision-deficient personnel.
- For hearing-protected or noisy areas, rely on visual signals and not audible ones alone.

### Alarm Annunciation Logic

#### Priority Mapping

| Priority Level | Visual | Audible | Operator Action |
| --- | --- | --- | --- |
| Emergency | Red, fast flash | Continuous tone | Immediate action |
| Fault | Red, steady or flashing | Pulsed tone | Respond and clear |
| Warning | Amber | Slow pulsed beep or silent | Monitor, plan correction |
| Information | Green / blue / white | None | None, or perform the prompted task |

Use distinct tone patterns for different priorities, and limit the number of different tones so they stay distinguishable.

#### Alarm State Model (ISA-18.2)

ANSI/ISA-18.2 defines alarm states that determine how annunciation behaves. An **unacknowledged** alarm is active and requires operator attention, and an **acknowledged** alarm has been recognized but its condition persists. A **return-to-normal unacknowledged** alarm has cleared before the operator acknowledged it. **Shelved** alarms are temporarily suppressed by the operator, and the standard defines further states for alarms suppressed by design or taken out of service.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnack: Alarm condition occurs
    ActiveUnack --> ActiveAck: Operator acknowledges
    ActiveUnack --> RTNUnack: Condition clears before acknowledgment
    ActiveAck --> Normal: Condition clears
    RTNUnack --> Normal: Operator acknowledges
    ActiveUnack --> Shelved: Operator shelves
    ActiveAck --> Shelved: Operator shelves
    Shelved --> Normal: Shelve expires and condition is clear
    Shelved --> ActiveUnack: Shelve expires and condition persists
```

Typical annunciation behavior by state:

| State | Light | Horn |
| --- | --- | --- |
| Normal | Off or normal-status color | Off |
| Active, unacknowledged | Flashing | On |
| Active, acknowledged | Steady | Silenced |
| Return-to-normal, unacknowledged | Slow flash or distinct indication (site-defined) | Usually off |
| Shelved | Indicator for shelved status (site-defined) | Off |

#### Alarm Load and Alarm Fatigue

Too many alarms make operators ignore them. A frequently cited benchmark (originating in EEMUA 191) is about one new alarm per ten minutes as a manageable long-term average [Unverified: confirm against the current edition of EEMUA 191 and ISA-18.2 guidance]. Horns should therefore be reserved for conditions that need prompt operator action, with lower-priority events shown only visually.

### Programming Examples

Behavior of timers, edge detection, and scan-dependent logic varies by PLC platform. Adapt the examples to the target controller.

#### Example 1: Stack Light Controller with Acknowledge, Horn, and Lamp Test

This IEC 61131-3 Structured Text program drives a four-color stack light and a horn. It flashes unacknowledged alarms, silences the horn on acknowledgment, auto-silences after 30 seconds, and supports a lamp test.

```pascal
PROGRAM SignalManager
VAR_INPUT
    iEStopActive   : BOOL;  // TRUE while emergency stop condition exists
    iFaultActive   : BOOL;  // TRUE while a fault exists
    iWarningActive : BOOL;  // TRUE while a warning exists
    iRunning       : BOOL;  // TRUE while machine is in production
    iAssistReq     : BOOL;  // TRUE when operator assistance is requested
    iAckPB         : BOOL;  // Acknowledge pushbutton
    iLampTestPB    : BOOL;  // Lamp test pushbutton
    iHornInhibit   : BOOL;  // Horn inhibit selector (site policy)
END_VAR
VAR_OUTPUT
    qRed    : BOOL;
    qAmber  : BOOL;
    qGreen  : BOOL;
    qBlue   : BOOL;
    qHorn   : BOOL;
END_VAR
VAR
    tFlashOff   : TON;
    tFlashOn    : TON;
    fFlash      : BOOL;     // 1 Hz square wave (500 ms on / 500 ms off)
    rtFault     : R_TRIG;
    rtWarning   : R_TRIG;
    rtAck       : R_TRIG;
    fFaultUnack : BOOL;
    fWarnUnack  : BOOL;
    tHornMax    : TON;      // Horn auto-silence timer
    fAnyFault   : BOOL;
END_VAR

// ---- 1 Hz flash generator ----
tFlashOff(IN := NOT fFlash, PT := T#500ms);
tFlashOn(IN := fFlash, PT := T#500ms);
IF tFlashOff.Q THEN
    fFlash := TRUE;
ELSIF tFlashOn.Q THEN
    fFlash := FALSE;
END_IF;

// ---- Alarm latch and acknowledge logic ----
fAnyFault := iFaultActive OR iEStopActive;
rtFault(CLK := fAnyFault);
rtWarning(CLK := iWarningActive);
rtAck(CLK := iAckPB);

IF rtFault.Q THEN
    fFaultUnack := TRUE;
END_IF;
IF rtWarning.Q THEN
    fWarnUnack := TRUE;
END_IF;
IF rtAck.Q THEN
    fFaultUnack := FALSE;
    fWarnUnack  := FALSE;
END_IF;
// Design choice: unacknowledged flags clear when the condition returns to normal.
IF NOT fAnyFault THEN
    fFaultUnack := FALSE;
END_IF;
IF NOT iWarningActive THEN
    fWarnUnack := FALSE;
END_IF;

// ---- Horn: continuous for faults, pulsed for warnings, auto-silence after 30 s ----
tHornMax(IN := fFaultUnack OR fWarnUnack, PT := T#30s);
qHorn := (fFaultUnack OR (fWarnUnack AND fFlash))
         AND NOT tHornMax.Q
         AND NOT iHornInhibit
         AND NOT iLampTestPB;
// Note: Do not allow horn inhibit to defeat safety-related warnings.

// ---- Lamps ----
qRed   := iLampTestPB OR (fAnyFault AND (NOT fFaultUnack OR fFlash));
qAmber := iLampTestPB OR (iWarningActive AND (NOT fWarnUnack OR fFlash));
qGreen := iLampTestPB OR (iRunning AND NOT fAnyFault);
qBlue  := iLampTestPB OR iAssistReq;
```

**Output**

| Condition | Red | Amber | Green | Blue | Horn |
| --- | --- | --- | --- | --- | --- |
| Normal running | Off | Off | On | Off | Off |
| New fault, unacknowledged | Flashing 1 Hz | Off | Off | Off | Continuous (up to 30 s) |
| Fault acknowledged, still present | Steady | Off | Off | Off | Off |
| New warning, unacknowledged | Off | Flashing 1 Hz | On if running | Off | Pulsed 1 Hz (up to 30 s) |
| Warning acknowledged | Off | Steady | On if running | Off | Off |
| Operator assistance requested | Off | Off | Per state | On | Off |
| Lamp test held | On | On | On | On | Off |

#### Example 2: Pre-Start Warning Sequence

A horn and beacon operate for 5 seconds before a conveyor starts, giving personnel time to clear the area.

```pascal
PROGRAM ConveyorPreStart
VAR_INPUT
    iStartPB    : BOOL;
    iStopPB     : BOOL;
    iEStopOK    : BOOL;   // TRUE when emergency stop circuit is healthy
END_VAR
VAR_OUTPUT
    qBeacon     : BOOL;
    qHorn       : BOOL;
    qMotorCmd   : BOOL;
END_VAR
VAR
    rtStart     : R_TRIG;
    tPreStart   : TON;
    fWarnActive : BOOL;
    fRunning    : BOOL;
    fFlash      : BOOL;   // Supplied by a flash generator (see Example 1)
END_VAR

rtStart(CLK := iStartPB);

IF rtStart.Q AND NOT fWarnActive AND NOT fRunning AND iEStopOK THEN
    fWarnActive := TRUE;
END_IF;

tPreStart(IN := fWarnActive, PT := T#5s);

IF tPreStart.Q THEN
    fWarnActive := FALSE;
    fRunning    := TRUE;
END_IF;

IF iStopPB OR NOT iEStopOK THEN
    fWarnActive := FALSE;
    fRunning    := FALSE;
END_IF;

qBeacon   := fWarnActive OR fRunning;   // Beacon stays on while the conveyor runs
qHorn     := fWarnActive AND fFlash;    // Pulsed horn during the countdown only
qMotorCmd := fRunning;
```

A pre-start warning does not replace guarding, interlocks, or safety-rated start/stop circuits. If personnel could be exposed to hazardous motion, the risk assessment under machine-safety standards (for example ISO 12100) governs the design.

#### Example 3: I/O List for Signaling Devices

| Tag | Address | Type | Description |
| --- | --- | --- | --- |
| qRed | Q0.0 | DO, 24 VDC sourcing | Red segment |
| qAmber | Q0.1 | DO, 24 VDC sourcing | Amber segment |
| qGreen | Q0.2 | DO, 24 VDC sourcing | Green segment |
| qBlue | Q0.3 | DO, 24 VDC sourcing | Blue segment |
| qHorn | Q0.4 | DO, 24 VDC sourcing | Horn, 250 mA with flyback diode |
| iAckPB | I0.0 | DI | Acknowledge pushbutton |
| iLampTestPB | I0.1 | DI | Lamp test pushbutton |

### Selection Criteria

| Factor | Questions to Ask |
| --- | --- |
| Purpose | Status, warning, alarm, or safety warning? |
| Visibility / audibility | Distance, line of sight, ambient light, and ambient noise |
| Voltage and current | Supply voltage, current draw, inrush, output module rating |
| Environment | IP/NEMA rating, temperature range, UV exposure, chemical washdown, vibration |
| Hazardous area | Required zone or division certification |
| Pattern and tone options | Fixed-function or selectable steady/flash/rotate and multi-tone |
| Interface | Discrete wiring or IO-Link/fieldbus |
| Lifecycle | LED lifetime, strobe tube replacement, availability of spare modules |
| Regulatory / site standard | Color code, tone assignment, and alarm philosophy |

### Diagnostics and Testing

- **Lamp test:** A PLC-based lamp test drives all indicators at once so burned-out or failed devices are visible.
- **Horn test:** Provide a momentary horn test input, ideally limited to a short duration so it does not become a nuisance.
- **Open-load detection:** Some output modules and smart devices report wire breaks or missing loads. Low-current LED loads can fall below the minimum current for a module's diagnostic threshold, so confirm module behavior [varies by module].
- **Device diagnostics:** IO-Link and similar devices can report supply voltage, temperature, or internal faults to the PLC.
- **Periodic inspection:** Check lens clarity, mounting, sound level at the listener position, and correct tone selection settings as part of preventive maintenance.
- **Commissioning checklist:**
  1. Verify wiring polarity and voltage at the device.
  2. Confirm DIP-switch tone and pattern selection matches the design.
  3. Force each output (with the machine in a safe state) and confirm the correct device responds.
  4. Measure sound level at the farthest and noisiest listener positions.
  5. Test acknowledge, silence, and auto-silence behavior.
  6. Confirm behavior on loss of PLC power, network loss (for fieldbus devices), and PLC stop mode.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| LED indicator glows faintly when off (AC output) | Triac leakage current | Add a bleeder resistor, or use a relay or DC output |
| Beacon flashes erratically or resets | Low supply voltage or voltage drop on long cable | Measure at the device; increase conductor size or supply voltage |
| Horn does not sound | Wrong polarity, wrong voltage, tone selection not set, or output not energized | Check wiring, polarity, and DIP switches; force the output to test |
| Output module fails repeatedly | Inductive kickback from horn coil, or inrush exceeding the rating | Add flyback diode or snubber; use an interposing relay |
| Relay contacts weld or wear quickly | Incandescent inrush or fast flashing | Use LED devices or a solid-state output; reduce switching frequency |
| Horn sounds but is not audible in the work area | Level insufficient versus ambient noise or distance | Add horns, relocate, or supplement with beacons |
| Fieldbus stack light shows wrong colors or stays dark | Configuration or process data mapping error | Verify device configuration and the process data layout |
| Signal on at power-up or PLC stop | Output state on stop/fault not configured | Configure the module's fault-state behavior and verify during commissioning |

### Best Practices and Common Pitfalls

**Key Points**

- Standardize color meaning and tone assignments across a facility and document them in a signaling philosophy.
- Use color and a second distinguishing attribute (flash pattern, tone, position) for each critical signal.
- Do not rely on a single PLC output to perform a safety function. Use appropriately rated safety devices where the risk assessment requires them.
- Reserve audible alarms for conditions needing prompt action to avoid alarm fatigue.
- Define the default state of each output on PLC stop, fault, and power-up, and verify it.
- Provide acknowledge and lamp test functions, and document auto-silence timing.
- Keep a hardwired path for essential warnings, such as the emergency stop beacon, where a PLC failure must not remove the indication.
- Document devices in the I/O list, drawings, and alarm philosophy so replacements match the original specification.

**Common pitfalls**

- Using non-standard colors that conflict with operator expectations.
- Running horns continuously with no acknowledge or silence function.
- Ignoring output module current limits and inrush.
- Skipping flyback protection on coil-based sounders.
- Installing devices where they are hidden by equipment or out of the sightline.
- Using relay outputs for high-rate flashing.

**Conclusion**

Beacons, horns, and indicators translate PLC states into signals that operators can see and hear. Reliable systems combine correct electrical interfacing (output type, load current, suppression, voltage drop) with disciplined annunciation logic (priority, flashing, acknowledgment, silencing) and standards-based color and tone conventions. Performance should be verified by measurement and commissioning tests, because device ratings, module behavior, and environmental conditions vary by product and installation.

**Related Topics**

- Discrete (digital) output module types: relay, sourcing/sinking transistor, triac
- Interposing relays, contactors, and load suppression (flyback diodes, RC snubbers, MOVs)
- Alarm management and rationalization (ANSI/ISA-18.2, IEC 62682)
- HMI alarm displays and alarm banners
- IO-Link and fieldbus-connected signaling devices
- Machine safety signaling (ISO 12100, IEC 61310-1, ISO 7731, ISO 11428)
- Hazardous area equipment (ATEX, IECEx, NEC Class/Division)
- Andon systems and production monitoring with stack lights
- Output fault-state configuration and fail-safe design in PLCs