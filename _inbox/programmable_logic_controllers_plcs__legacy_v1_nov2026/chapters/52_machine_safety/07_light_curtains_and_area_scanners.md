## Light Curtains and Area Scanners


### Overview

Light curtains and area scanners are **electro-sensitive protective equipment (ESPE)**. They detect a person or body part entering a hazardous zone and send a safe stop command to the machine's control system. Both are *non-contact presence-sensing safeguards*. They add no physical barrier, which allows frequent operator access (loading, unloading, adjusting) without the cycle-time penalty of a fixed guard or interlocked door.

- A **safety light curtain** (or safety light grid) projects a planar array of infrared beams between an emitter and a receiver. Interrupting any beam turns the safety outputs OFF.
- An **area scanner** (safety laser scanner) uses a rotating mirror and time-of-flight distance measurement to monitor a two-dimensional area, up to roughly 270° around the device. It detects objects by diffuse reflection and needs no separate receiver.

In a PLC-based machine, these devices are the **input (sensing) subsystem** of a safety function. Their output is evaluated by a safety relay or a safety PLC, which de-energizes redundant output devices such as contactors, safe torque off (STO), or safety valves.

**Key Points**

- Both devices are certified to IEC 61496 (light curtains: parts 1 and 2; scanners: parts 1 and 3).
- Correct **safety distance** calculation (ISO 13855) is as important as the device's own certification.
- Output signals (OSSDs) must be wired to a safety-rated input, never to a standard PLC input, if they perform a safety function.
- Restart interlock, external device monitoring (EDM), and validated stopping-time measurements are mandatory parts of a compliant installation.

---

### Operating Principles

#### Safety Light Curtains

An emitter contains a row of synchronized infrared LEDs, and a receiver contains a matching row of photodiodes. The beams are modulated and scanned sequentially. This lets the receiver reject ambient light, welding flashes, and signals from other curtains.

- **Synchronization** is either optical (the receiver locks onto the emitter's first beam) or via a dedicated sync wire.
- **Beam interruption** by an opaque object of a size equal to or larger than the device's *resolution* (detection capability) turns the two OSSD outputs OFF within the response time.
- **Self-monitoring** continuously checks emitter, receiver, internal logic, and output stages. Type 4 devices do this internally. Type 2 devices need an external test signal.

Typical resolutions (detection capabilities):

| Resolution | Typical protection role |
| --- | --- |
| 14 mm | Finger protection (point-of-operation) |
| 20–30 mm | Hand protection |
| 40 mm | Hand/arm, limited |
| 50–90 mm | Body or limb detection (access) |
| Multi-beam (2, 3, 4 beams) | Access protection, body detection |

#### Area Scanners (AOPDDR)

A scanner emits short laser pulses (infrared, Class 1) reflected by a rotating mirror. It measures the time of flight of each pulse returning from an object and computes the distance as:

$$d = \frac{c \cdot \Delta t}{2}$$

where $c$ is the speed of light and $\Delta t$ is the round-trip time. The device compares each measured distance against configured **protective fields** (safety-rated) and **warning fields** (non-safety, for early signaling).

- **Protective field:** an intrusion turns the OSSDs OFF.
- **Warning field:** outside the protective field, it triggers a non-safe output to slow or alert.
- **Field sets (monitoring cases):** several field pairs are stored and switched at runtime by safe inputs, for example on speed, position, or machine mode.
- Scanners are classified as *active opto-electronic protective devices responsive to diffuse reflection* (AOPDDR), generally Type 3 (up to PL d / SIL 2).

---

### Standards Landscape

| Standard | Scope |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction (determines whether an ESPE is needed) |
| IEC 61496-1 | General requirements and tests for ESPE |
| IEC 61496-2 | Particular requirements for AOPDs (light curtains) |
| IEC 61496-3 | Particular requirements for AOPDDRs (scanners) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13857 | Safety distances to prevent reaching hazard zones |
| ISO 13849-1 | Safety-related parts of control systems (Performance Level, Category) |
| IEC 62061 / IEC 61508 | Functional safety (SIL) |
| IEC 62046 | Application of protective equipment to detect the presence of persons (includes muting guidance) |
| ISO 3691-4 | Driverless industrial trucks (typical scanner application) |
| ANSI B11.19, ANSI/RIA R15.06, OSHA 1910.217 | North American machine safeguarding and press requirements |

Regulatory note: In the EU, the Machinery Directive 2006/42/EC is being replaced by Regulation (EU) 2023/1230, applicable from 20 January 2027. Always confirm which regulation and harmonized standard editions apply to the specific installation.

---

### ESPE Types and Achievable Safety Levels

| Type (IEC 61496) | Fault behavior | Typical maximum capability |
| --- | --- | --- |
| Type 2 | A single fault between tests may cause loss of safety function. Requires periodic test. | PL c, SIL 1, Category 2 |
| Type 3 | Single-fault tolerant, but accumulation of faults may cause loss of safety function. | PL d, SIL 2, Category 3 |
| Type 4 | Single-fault tolerant with additional fault accumulation resistance. | PL e, SIL 3, Category 4 |

The real PL of the safety function depends on the entire chain (sensor, logic, actuators), not just the ESPE type. See the Performance Level section below.

IEC 61496-2 also limits the *effective aperture angle* (EAA) of the optics, which prevents misaligned or reflected beams from bypassing detection: ±5° for Type 2 and ±2.5° for Type 4 at ranges above 3 m.

---

### Light Curtains vs. Area Scanners

| Attribute | Light Curtain | Area Scanner |
| --- | --- | --- |
| Detection geometry | Plane between emitter and receiver | Sector (up to ~270°) from a single device |
| Components | Two units (or one with mirror) | Single unit |
| Typical protection role | Hazardous point, access, perimeter opening | Area guarding, floor-level access, AGV/AMR obstacle protection |
| Typical resolution | 14–90 mm | 30–150 mm (leg or body detection) |
| Field flexibility | Fixed geometry | Software-configurable, switchable fields |
| Reflective surfaces | Can cause beam bypass | Sensitive to reflectivity and dust; geometry matters |
| Typical Type/PL | Type 4, PL e | Type 3, PL d |
| Muting/blanking | Widely supported | Not applicable in the same way (field masking or field switching instead) |

---

### Safety Distance Calculation (ISO 13855)

The most important installation parameter is the **minimum distance** between the detection zone and the hazard. The machine must reach a safe state before a person can reach the hazard.

$$S = (K \times T) + C$$

where:

- $S$ is the minimum distance from the detection zone to the hazard (mm)
- $K$ is the approach speed (mm/s)
- $T = t_1 + t_2$ is the total stopping time (s)
  - $t_1$ is the response time of the protective device and its safety logic, including the output switching (sensor + safety PLC + output devices)
  - $t_2$ is the machine's stopping time (measured, including brake wear allowance)
- $C$ is an intrusion distance (mm) that accounts for reaching toward the hazard before detection

Many manufacturers add tolerance terms ($Z_G$ for general measurement tolerance, $Z_R$ for reflection-related tolerance on scanners) to $S$. Follow the device manual.

#### Vertical Detection Zone (Light Curtain)

For detection capability $d \leq 40$ mm and approach perpendicular to the detection plane:

$$S = 2000\,T + 8\,(d - 14)$$

If the result exceeds 500 mm, a lower approach speed may be used and the calculation repeated:

$$S = 1600\,T + 8\,(d - 14), \quad S_{min} = 500\ \text{mm}$$

For $d \leq 40$ mm, the minimum value of $S$ is 100 mm. For $d > 40$ mm (multi-beam arrangements) with approach perpendicular to the plane:

$$S = 1600\,T + 850$$

Common beam heights for multi-beam devices are 750 mm (single beam), 400 mm and 900 mm (two beams), 300/700/1100 mm (three beams), and 300/600/900/1200 mm (four beams). Verify these against the current edition of ISO 13855.

#### Horizontal Detection Zone (Scanner, Parallel Approach)

For a detection plane above the floor at height $H$ (mm) with parallel approach (person walks into the field along the plane):

$$S = 1600\,T + (1200 - 0.4H), \quad H \leq 1000\ \text{mm}$$

with a minimum detection-plane height of $H_{min} = 15\,(d - 50)$ mm for detection capability $d$. If $H$ is above about 300 mm, consider whether a person could crawl beneath the detection plane, and add measures if so.

#### Worked Example

**Example**

A light curtain with $d = 30$ mm guards a press opening. Measured values:

- Light curtain response time: 14 ms
- Safety PLC response (input filter, scan, output): 10 ms
- Contactor drop-out: 30 ms
- Machine stopping time (measured): 150 ms

$$t_1 = 14 + 10 + 30 = 54\ \text{ms}, \quad t_2 = 150\ \text{ms}, \quad T = 0.204\ \text{s}$$

Step 1, with $K = 2000$ mm/s:

$$S = 2000 \times 0.204 + 8\,(30 - 14) = 408 + 128 = 536\ \text{mm}$$

Step 2, since $S > 500$ mm, repeat with $K = 1600$ mm/s:

$$S = 1600 \times 0.204 + 128 = 326.4 + 128 = 454.4\ \text{mm}$$

Step 3, since the result is below 500 mm, use the minimum value for this method.

**Output**

```text
Minimum safety distance S = 500 mm (plus any manufacturer tolerance Z)
```

A second case: an area scanner with $d = 50$ mm monitors a horizontal field at $H = 200$ mm, with the same $T = 0.204$ s. Here $H_{min} = 15(50 - 50) = 0$, so the height is acceptable.

$$S = 1600 \times 0.204 + (1200 - 0.4 \times 200) = 326.4 + 1120 = 1446.4\ \text{mm}$$

**Output**

```text
Minimum protective field depth to hazard ≈ 1450 mm (before Z tolerances)
```

#### North American Equivalent

ANSI B11.19 and OSHA 1910.217 use a hand-speed constant of 63 in/s (1600 mm/s):

$$D_s = K\,(T_s + T_c + T_r + T_{spm}) + D_{pf}$$

where $T_s$ is the machine stopping time, $T_c$ the control system response, $T_r$ the response of the presence-sensing device and its interface, $T_{spm}$ a brake-monitor allowance, and $D_{pf}$ a depth-penetration factor. Confirm the current edition for the applicable jurisdiction.

#### Mobile Applications (AGVs/AMRs)

For vehicle-mounted scanners the protective field length must cover the full stopping distance:

$$s_{field} \geq v \cdot t_{resp} + s_{brake} + Z$$

where $v$ is the maximum vehicle speed, $t_{resp}$ the scanner and control response time, $s_{brake}$ the braking distance (including worst-case load and floor conditions), and $Z$ the sum of tolerances. Scanner field sets are typically switched by safe speed or steering inputs so that field length grows with speed.

---

### Safety Distance Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Safety distance geometry for a vertical light curtain (svg_diagram)</title>
<rect width="720" height="300" fill="#f8f9fa" stroke="#adb5bd" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#212529">Safety Distance S for a Vertical Light Curtain (svg_diagram)</text>
<line x1="20" y1="250" x2="700" y2="250" stroke="#495057" stroke-width="2" />
<circle cx="90" cy="150" r="12" fill="none" stroke="#212529" stroke-width="2" />
<line x1="90" y1="162" x2="90" y2="205" stroke="#212529" stroke-width="2" />
<line x1="90" y1="205" x2="75" y2="250" stroke="#212529" stroke-width="2" />
<line x1="90" y1="205" x2="105" y2="250" stroke="#212529" stroke-width="2" />
<line x1="90" y1="175" x2="150" y2="170" stroke="#212529" stroke-width="2" />
<text x="90" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212529">Operator</text>
<text x="200" y="165" font-family="Arial, sans-serif" font-size="12" fill="#212529">approach direction →</text>
<rect x="325" y="70" width="10" height="180" fill="#1c7ed6" />
<line x1="330" y1="70" x2="330" y2="250" stroke="#74c0fc" stroke-width="2" stroke-dasharray="6,4" />
<text x="330" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1864ab">Detection plane</text>
<rect x="520" y="110" width="170" height="140" fill="#ffe3e3" stroke="#c92a2a" stroke-width="2" />
<text x="605" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#c92a2a">Machine / hazard</text>
<text x="605" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c92a2a">(nearest hazard point)</text>
<line x1="330" y1="272" x2="520" y2="272" stroke="#212529" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="425" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#212529">S = K·T + C</text>
</svg>

---

### Electrical Interface and Safety Chain

#### OSSD Outputs

Safety light curtains and scanners provide two redundant **Output Signal Switching Devices (OSSDs)**, usually PNP semiconductor outputs at 24 V DC:

- **ON state:** both OSSDs at about 24 V (minus a small drop), meaning the zone is clear and the machine may run.
- **OFF state:** both OSSDs at 0 V, meaning a detection or a fault, so the machine is stopped.

The devices typically apply short *test pulses* (on the order of hundreds of microseconds) to the OSSDs to detect short circuits and cross-faults. The safety input must tolerate these pulses. Standard PLC digital inputs with slow filters may interpret them incorrectly. Safety input modules are designed for this.

#### Typical Signal Connections

| Terminal / signal | Purpose |
| --- | --- |
| 24 V DC / 0 V | Supply (must meet the device's PELV/SELV supply requirements) |
| OSSD1, OSSD2 | Safe outputs to the safety logic |
| RES / Reset | Restart interlock input (monitored manual reset) |
| EDM / feedback | Monitoring of contactor feedback contacts |
| Sync / Config | Synchronization or configuration inputs |
| Muting / Override | Muting inputs or override (where supported) |
| Aux / Diagnostic outputs | Non-safety status signals for the standard PLC |

#### Safety Chain

```mermaid
flowchart LR
    LC["Light Curtain / Scanner<br/>(OSSD1, OSSD2)"] --> SL["Safety Logic<br/>(Safety Relay or Safety PLC F-DI)"]
    RST["Reset Pushbutton<br/>(monitored)"] --> SL
    SL --> K1["Output Device K1<br/>(Contactor / STO channel 1)"]
    SL --> K2["Output Device K2<br/>(Contactor / STO channel 2)"]
    K1 --> HZ["Hazardous Motion<br/>(Motor / Drive / Valve)"]
    K2 --> HZ
    K1 -. "feedback contact (EDM)" .-> SL
    K2 -. "feedback contact (EDM)" .-> SL
    LC -. "non-safety status" .-> PLC["Standard PLC<br/>(diagnostics, HMI)"]
    SL -. "non-safety status" .-> PLC
```

#### Connection Options

1. **Hardwired to a safety relay.** Simple and cost-effective for a single function. The relay provides monitored reset and EDM.
2. **Hardwired to a safety PLC F-DI module.** Allows flexible logic, muting, and diagnostics. The input module performs discrepancy monitoring between the two OSSD channels.
3. **Safety fieldbus or networked devices.** Devices exchange safe data over PROFIsafe, CIP Safety, FSoE (FailSafe over EtherCAT), or similar protocols, and some use IO-Link Safety, reducing wiring and enabling richer diagnostics. Device availability varies by manufacturer.

**Important:** Connecting OSSDs to a standard (non-safety) PLC input removes the safety integrity of the function. A standard PLC may be used to *read* non-safety diagnostics only.

---

### Functional Features

#### Start/Restart Interlock

A **start/restart interlock** prevents automatic restart after a detection. After the zone is cleared, a deliberate, monitored reset action is required. This is essential when a person can stand in the danger zone beyond the detection plane without being detected (for example, stepping fully through a light curtain). The reset must be placed where the operator has a clear view of the entire danger zone.

#### External Device Monitoring (EDM)

EDM monitors the force-guided feedback contacts of the downstream contactors or relays. If a contactor welds or fails to drop out, the next start is blocked. EDM is a typical Category 3 or 4 requirement.

#### Blanking

Blanking disables detection for part of the field so that a fixed or moving object (a conveyor, a tooling fixture) can remain in the field.

- **Fixed blanking** is a stationary object at a defined position, and the device monitors the object's presence.
- **Floating blanking** allows an object to move within defined beams.
- **Reduced resolution** increases the allowable object size while preserving a defined detection capability.

Blanking increases the effective detection capability or leaves gaps, so the **safety distance must be recalculated** using the effective resolution at the blanked region.

#### Muting

Muting **temporarily suppresses** the protective function so that material (pallets, products) can pass while the system distinguishes it from a person. It is common at material entry/exit points on palletizers and robot cells.

Requirements (IEC 62046 and device manuals):

- At least two independent muting signals (sequential or parallel arrangements), usually from through-beam photoelectric sensors.
- A defined time limit for muting, after which a stop is issued.
- A muting indicator lamp visible to the operator.
- A monitored muting override with time limitation and hold-to-run control for recovery after a fault.
- Muting signals must come from the safety logic or from safety-rated paths, because a standard PLC signal can corrupt the safety function.

```mermaid
stateDiagram-v2
    [*] --> Guarding
    Guarding --> Muting: M1 then M2 activated in valid sequence
    Muting --> Guarding: M1 and M2 cleared and field clear
    Muting --> Stopped: muting timeout or invalid sequence
    Guarding --> Stopped: beam interrupted, OSSD OFF
    Stopped --> WaitReset: field clear
    WaitReset --> Guarding: valid monitored reset
```

#### Cascading

Several light curtains can be linked in series so that one pair of OSSDs serves multiple zones. Response times typically accumulate, and the PL of a cascade may be limited by the weakest device or by the cascading method. Check the manufacturer's data.

#### Beam Coding and Interference

Where multiple curtains are close together, beam coding or physical shielding prevents crosstalk. Where a curtain is deflected by **mirrors**, range drops per mirror (typical reductions are on the order of 10–15% per mirror, model dependent), and alignment becomes more critical.

#### Scanner-Specific Features

- **Field set switching:** The scanner stores multiple configurations, and the safety logic selects one via safe inputs (for example, by AGV speed or by machine mode).
- **Simultaneous monitoring cases:** Some scanners monitor several independent field sets at once for multi-zone cells.
- **Contour monitoring:** The scanner monitors a reference contour such as a wall or machine edge, which protects against tampering or displacement.
- **Warning fields:** Non-safety outputs for early slowdown.
- **Encoder inputs:** Supply speed for automatic field selection on vehicles.

---

### PLC Integration

#### Allocation of Roles

| Item | Handled by |
| --- | --- |
| OSSD evaluation, reset, EDM, muting logic | Safety PLC (or safety relay) |
| Status display, diagnostics, alarms, production counters | Standard PLC / HMI |
| Field-set selection (scanner) | Safe outputs from safety PLC |
| Process logic, sequencing | Standard PLC |

#### Example: Light Curtain with Restart Interlock and EDM

The following structured text sketch uses PLCopen Safety-style function blocks. Block names, parameters, and data types (for example `SAFEBOOL`) vary by vendor and library version. Use the certified safety library of the actual platform.

```pascal
PROGRAM Safety_LightCurtain
VAR
    // Safe inputs (mapped from dual-channel F-DI with discrepancy monitoring)
    S_LC_OSSD    : SAFEBOOL;   // Light curtain OSSD pair evaluated as one safe signal
    S_ResetPB    : SAFEBOOL;   // Monitored reset pushbutton
    S_K1K2_FB    : SAFEBOOL;   // Contactor feedback (series NC force-guided contacts)

    // Function block instances
    fbESPE       : SF_ESPE;
    fbEDM        : SF_EDM;

    // Safe output
    S_Enable     : SAFEBOOL;   // To contactors K1/K2 or to STO via F-DO
END_VAR

// 1. Evaluate the ESPE with manual restart interlock
fbESPE(
    Activate    := TRUE,
    S_OSSD_In   := S_LC_OSSD,
    S_StartReset:= FALSE,        // Require manual reset after power-up
    S_AutoReset := FALSE,        // Restart interlock active
    Reset       := S_ResetPB
);

// 2. Monitor the output devices
fbEDM(
    Activate        := TRUE,
    S_OutControl    := fbESPE.S_OSSD_Out,
    S_EDM1          := S_K1K2_FB,
    S_EDM2          := S_K1K2_FB,
    MonitoringTime  := T#300ms,
    S_StartReset    := FALSE,
    Reset           := S_ResetPB
);

S_Enable := fbEDM.S_EDM_Out;
```

**Explanation**

- `S_LC_OSSD` is only TRUE when both OSSD channels are ON and consistent within the discrepancy time.
- `fbESPE` holds its output OFF after a detection until a valid reset edge occurs while the field is clear.
- `fbEDM` blocks `S_Enable` if the contactor feedback does not match the expected state within `MonitoringTime`.
- Typical vendor libraries provide equivalent blocks (for example, a Siemens `MUTING` and `FDBACK` pair in S7 Distributed Safety, or a Light Curtain instruction in Rockwell Logix safety), so confirm the exact name and parameters in the platform documentation.

#### Diagnostics to the Standard PLC

Non-safety diagnostic signals worth mapping to the standard PLC and HMI:

- Beam interrupted / field infringed
- Waiting for reset
- Muting active / muting timeout / muting lamp fault
- Contamination or dirty optics warning
- EDM fault
- Device fault code (communication or configuration)
- Scanner warning field state and active field set

These signals must never be used to *enable* hazardous motion. They only inform operators and maintenance.

---

### Performance Level Verification (ISO 13849-1)

The safety function "stop hazardous motion when a person enters the zone" is typically split into three subsystems:

$$PFH_D = PFH_{D,sensor} + PFH_{D,logic} + PFH_{D,actuator}$$

For each subsystem, the PL depends on the **Category** (structure), **MTTF$_d$**, **DC** (diagnostic coverage), and **CCF** (common cause failure measures). The total average probability of dangerous failure per hour maps to a PL:

| PL | PFH$_D$ range (1/h) |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

**Example**

A Type 4 light curtain ($PFH_D = 8 \times 10^{-9}$ 1/h), a safety PLC input/logic/output path ($PFH_D = 2 \times 10^{-9}$ 1/h), and two redundant contactors with EDM ($PFH_D = 3 \times 10^{-8}$ 1/h) give:

$$PFH_D = 8 \times 10^{-9} + 2 \times 10^{-9} + 3 \times 10^{-8} = 4 \times 10^{-8}\ \text{1/h}$$

**Output**

```text
PFH_D = 4.0e-8 1/h  →  within PL e range (1e-8 to < 1e-7)
(PL e also requires Category 4 structure, adequate DC and CCF measures)
```

PL e is only claimed if the Category and other qualitative requirements are met as well. The numeric PFH$_D$ alone is insufficient. Use manufacturer-supplied data for each component and a validated calculation tool.

---

### Installation Guidelines

**Placement and geometry**

- Calculate and verify $S$ for the worst-case stopping time, then add tolerance terms.
- Prevent **reaching around, over, under, or through** the detection zone. Use fixed guards, additional beams, or scanner field extensions where needed.
- Ensure a person cannot stand undetected between the detection zone and the hazard. If they can, use a restart interlock and consider additional detection in the danger zone.
- Maintain the minimum distance to **reflective surfaces** (typically specified in the device manual) to prevent beam bypass.

**Environment**

- Avoid direct strong light in line with the receiver optics.
- Control welding sparks, steam, fog, and heavy dust, which reduce range or cause false trips. Scanners are especially affected by airborne contamination.
- Provide shock and vibration isolation and robust mounting brackets, because slight misalignment can cause nuisance stops.
- Keep cables short and shielded. Avoid running OSSD cables next to high-power drive cables.

**Scanner-specific**

- Define protective field contours with margins for floor irregularities, ramps, and load height.
- Test fields against dark, low-reflectivity objects (for example, black clothing at defined remission) in line with the standard's test requirements.
- Protect the scanner from mechanical impact and lens damage, since a damaged front window can cause faults or reduced performance.

---

### Commissioning and Validation

A recommended validation sequence:

1. **Document review:** Verify risk assessment, required PL, safety distance calculation, and wiring diagrams.
2. **Visual inspection:** Check mounting, alignment, cable routing, correct device type and resolution.
3. **Function test with test rod:** Introduce a test object matching the device resolution at the start, middle, and end of the detection zone, and confirm that the OSSDs turn OFF every time.
4. **Stopping-time measurement:** Measure the total stopping time $T$ with calibrated instruments. Compare it to the value used in the safety distance calculation.
5. **Reset and EDM tests:** Verify that restart requires a valid reset, that a simulated contactor feedback fault blocks restart, and that a reset button held down does not bypass the function.
6. **Muting tests (if applicable):** Verify valid and invalid sequences, timeouts, and override behavior.
7. **Scanner field tests:** Walk test at the field boundary from each possible approach direction, with the machine in each operating mode and each field set.
8. **Power-cycle and fault injection:** Confirm a safe state at power-up and after wire-break, short-circuit, and cross-fault tests on OSSD wiring.
9. **Documentation:** Record the results and archive them with the machine's technical file.

---

### Maintenance and Periodic Testing

- Perform a **function test** at defined intervals (daily or per shift for Type 2 and press applications, otherwise per the manufacturer and risk assessment) using a test rod.
- Clean optical windows with recommended materials only.
- Re-measure stopping time periodically (and after brake or drive service), since wear increases $t_2$ and may invalidate $S$.
- Re-verify safety distances after any machine, tooling, or speed change.
- Check mounting bolts, cable connections, and bracket integrity.
- Replace devices only with identical or manufacturer-approved equivalents and re-validate.
- Lock out and protect configuration software, with controlled change management for scanner field sets and muting parameters.

---

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Frequent nuisance stops | Misalignment, vibration, dirty optics, interference from another curtain | Realign, clean, add beam coding or shielding, stabilize brackets |
| OSSDs stay OFF with a clear field | Waiting for reset, EDM fault, wiring fault, internal error | Check status LEDs and diagnostic code, verify reset and feedback wiring |
| Scanner trips randomly | Dust, reflective surface, field set mismatch, floor irregularity | Inspect lens, review contour margins, check active field set |
| Safety PLC reports discrepancy | Channels not switching together, wiring defect, input filter mismatch | Check both OSSD paths, verify test-pulse tolerance |
| Muting never starts | Sensor sequence or timing wrong, sensor fault | Verify sensor positions, timing windows, and signal states |
| Cannot restart after contactor replacement | EDM monitoring time too short, feedback contact mismatch | Verify force-guided contacts and the monitoring time |

Fault codes and behavior vary by manufacturer and model. Always consult the device manual.

---

### Common Design Mistakes

- Using a standard PLC input to read OSSDs for a safety function.
- Calculating $S$ with the nominal brake time instead of the measured worst-case stopping time.
- Ignoring the extra distance caused by blanking or reduced resolution.
- Omitting restart interlock where a person can stand beyond the detection plane.
- Placing the reset button where the whole danger zone cannot be seen.
- Allowing muting signals from non-safe sources, or no time limit on muting.
- Using mirrors without recalculating range and alignment tolerance.
- Treating a Type 2 device as equivalent to Type 4 for high-risk applications.
- Forgetting to re-validate after changes to machine speed, tooling, or software.
- Relying on a scanner's warning field as a safety function.

---

**Conclusion**

Light curtains and area scanners are the primary non-contact safeguards for machines that need frequent, unobstructed operator access. A compliant solution combines the correct device type and resolution, an accurate ISO 13855 safety distance based on measured stopping times, properly wired and monitored OSSD outputs, a restart interlock, EDM, and a verified Performance Level for the complete safety function. Safety PLCs add flexibility through muting, field switching, and diagnostics, while the standard PLC handles non-safety status and production logic. Careful validation and periodic testing keep the protection effective over the machine's life.

**Related Topics**

- Risk assessment and risk reduction (ISO 12100)
- Performance Level determination and calculation (ISO 13849-1)
- SIL determination and verification (IEC 62061, IEC 61508)
- Safety relays and safety PLC architecture
- PLCopen Safety function blocks
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE)
- Muting and bypass design (IEC 62046)
- Safety interlock switches and guard locking
- Emergency stop and safe stop functions (STO, SS1, SLS)
- Safety mats, safety edges, and other pressure-sensitive protective equipment
- Safe speed and safe position monitoring
- Mobile robot (AGV/AMR) safety and ISO 3691-4
- Safeguard validation and documentation (technical file)