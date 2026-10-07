## Vacuum and Pneumatic System Commissioning Checks


### Overview

Vacuum grippers, suction cups, pneumatic parallel and angular grippers, tool changers, and their valves, sensors and tubing form the **fluid-power side of an end-effector**. A mechanically perfect tool will still fail in production if the air supply is contaminated, a hose leaks, a vacuum switch is set at the wrong threshold, or the gripper releases on loss of air. Commissioning checks verify, with measurements and documented acceptance criteria, that the pneumatic and vacuum circuits:

1. are **safe** (stored energy controlled, fail-safe states confirmed),
2. are **correctly connected** (ports, valves, I/O mapping, sensor scaling),
3. **perform to specification** (pressure, flow, force, vacuum level, response time),
4. are **leak-tight** and clean,
5. have **margin** for the real parts, speeds and accelerations,
6. are **documented** so that later drift or damage can be detected.

**Key Points**

- Always distinguish **gauge**, **absolute**, and **vacuum-percentage** pressure notation, because mixing them is a leading cause of wrong setpoints.
- Measure first, then set thresholds. Part-present and hold-safe vacuum setpoints should come from measured values on real parts, not from catalog numbers alone.
- Verify behavior on **loss of air, loss of power, and emergency stop**. The fail-safe state of every valve and gripper is a design decision that must be demonstrated, not assumed.
- Catalog values (holding force, flow rate, stroke time) are test-bench figures. Commissioning confirms them on the actual installation, and conditions on site may differ.
- Standards and manufacturer instructions govern. Examples include ISO 4414 (general rules and safety requirements for pneumatic systems), ISO 8573-1 (compressed air purity classes), ISO 6358 (flow-rate characteristics of components), ISO 1219 (fluid power symbols) and ISO 10218-2 (robot system integration). Confirm the current edition and the requirements that apply to your region and machine.

---

### Circuit Architecture

A typical end-effector fluid-power chain has a supply and conditioning section, a control section, and an actuator and sensing section.

(svg_diagram) A single-ejector vacuum circuit with blow-off is shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" width="100%" font-family="sans-serif" font-size="12">
<title>Ejector Vacuum Circuit with Blow-Off (svg_diagram)</title>
<text x="500" y="22" text-anchor="middle" font-size="15" font-weight="bold">Ejector Vacuum Circuit with Blow-Off (svg_diagram)</text>
<rect x="10" y="80" width="100" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="60" y="105" text-anchor="middle">Compressed</text>
<text x="60" y="122" text-anchor="middle">air supply</text>
<rect x="140" y="80" width="110" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="195" y="105" text-anchor="middle">Filter /</text>
<text x="195" y="122" text-anchor="middle">regulator / gauge</text>
<rect x="280" y="80" width="100" height="60" rx="6" fill="#fff4e5" stroke="#333" />
<text x="330" y="105" text-anchor="middle">Supply valve</text>
<text x="330" y="122" text-anchor="middle">(vacuum ON)</text>
<rect x="410" y="80" width="100" height="60" rx="6" fill="#fff4e5" stroke="#333" />
<text x="460" y="105" text-anchor="middle">Ejector</text>
<text x="460" y="122" text-anchor="middle">(+ silencer)</text>
<rect x="540" y="80" width="100" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="590" y="105" text-anchor="middle">Vacuum filter</text>
<text x="590" y="122" text-anchor="middle">+ check valve</text>
<rect x="670" y="80" width="100" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="720" y="105" text-anchor="middle">Tubing /</text>
<text x="720" y="122" text-anchor="middle">dress pack</text>
<rect x="800" y="80" width="110" height="60" rx="6" fill="#fce8e6" stroke="#333" />
<text x="855" y="105" text-anchor="middle">Suction cups</text>
<text x="855" y="122" text-anchor="middle">on the part</text>
<line x1="110" y1="110" x2="138" y2="110" stroke="#333" marker-end="url(#a2)" />
<line x1="250" y1="110" x2="278" y2="110" stroke="#333" marker-end="url(#a2)" />
<line x1="380" y1="110" x2="408" y2="110" stroke="#333" marker-end="url(#a2)" />
<line x1="510" y1="110" x2="538" y2="110" stroke="#333" marker-end="url(#a2)" />
<line x1="640" y1="110" x2="668" y2="110" stroke="#333" marker-end="url(#a2)" />
<line x1="770" y1="110" x2="798" y2="110" stroke="#333" marker-end="url(#a2)" />
<rect x="540" y="200" width="100" height="50" rx="6" fill="#fff4e5" stroke="#333" />
<text x="590" y="222" text-anchor="middle">Vacuum sensor</text>
<text x="590" y="238" text-anchor="middle">/ switch</text>
<line x1="590" y1="200" x2="590" y2="142" stroke="#333" marker-end="url(#a2)" />
<rect x="280" y="200" width="100" height="50" rx="6" fill="#fff4e5" stroke="#333" />
<text x="330" y="222" text-anchor="middle">Blow-off valve</text>
<text x="330" y="238" text-anchor="middle">(release)</text>
<path d="M 380 225 L 700 225 L 700 142" fill="none" stroke="#333" marker-end="url(#a2)" />
<rect x="10" y="260" width="900" height="50" rx="6" fill="#f5f5f5" stroke="#999" />
<text x="460" y="282" text-anchor="middle" fill="#444">Commissioning measurement points: supply pressure, vacuum at the cups, vacuum sensor value vs a reference gauge, valve states, tubing joints.</text>
<text x="460" y="298" text-anchor="middle" fill="#444">Controller I/O: valve outputs, vacuum sensor input, part-present and hold-safe signals.</text>
</svg>

The same logic, drawn as a commissioning sequence:

```mermaid
flowchart TD
    A[Lockout and verify zero stored energy] --> B[Documentation check: schematic vs as-built, ratings, labels]
    B --> C[Supply air quality and pressure setting]
    C --> D[Tubing, fittings, routing and dress pack inspection]
    D --> E[Pressurize in steps and check for leaks]
    E --> F[Valve and I/O mapping with forced outputs]
    F --> G[Sensor zero, scaling and comparison to a reference gauge]
    G --> H{Vacuum or gripper circuit?}
    H -- Vacuum --> I[Evacuation time, decay test, threshold setting, release test]
    H -- Gripper --> J[Stroke, open/close time, force vs pressure, position sensors]
    I --> K[Payload tests on real parts at worst-case motion]
    J --> K
    K --> L[Fail-safe tests: air loss, power loss, E-stop]
    L --> M{All acceptance criteria met?}
    M -- No --> N[Diagnose, correct, repeat the failed tests]
    N --> E
    M -- Yes --> O[Record baseline values, sign off, label setpoints]
```

---

### Safety and Preparation

#### Stored Energy and Lockout

- Isolate and lock out the air supply to the tool before any mechanical work. A pneumatic system can retain energy in cylinders, reservoirs, long tubes and trapped volumes after the supply is closed.
- Fit and verify a **depressurizing (exhaust) valve** so that the tool circuit can be vented. Confirm with a gauge that pressure is zero before disconnecting fittings.
- Confirm the **gravity-loaded** state of any gripper or tool changer that could move or drop its payload when pressure is removed.
- Re-pressurize **gradually** (soft-start valve or manually throttled) so that a miscabled valve does not slam a gripper or whip a loose hose.

#### Documentation Checks

| Item | Check |
| --- | --- |
| Schematic vs as-built | Every valve, port and tube matches the drawing and labels |
| Component ratings | Maximum operating pressure of every component is above the regulator setting and the relief setting |
| Tubing | Material, outer diameter and wall thickness suit the fittings and pressure, and tubes are cut square |
| Port threads and sealing | Thread types (for example, G, NPT, M5) match, and sealants are appropriate and do not enter the valve |
| Labels | Supply, exhaust, vacuum, blow-off and gripper open/close lines are identified |
| Safety function | Fail-safe state of each valve (spring return, detent) is documented and matches the risk assessment |

---

### Supply Air Quality and Pressure

#### Air Quality

Contaminants (particles, water and oil) damage seals, clog ejector nozzles and orifices, foul vacuum filters and make suction cups slip. ISO 8573-1 classifies compressed-air purity by particle, water and oil content. Required classes depend on the components, so use the manufacturer's stated requirement. Commissioning checks:

- A **filter** (and where required a coalescing filter or dryer) is installed upstream of the tool circuit, with an automatic or manual drain that works.
- The filter element is not saturated and the bowl is not already filled with condensate.
- Downstream **lubrication**: most modern components are designed for non-lubricated air. If lubricated air was ever used on a component, follow the manufacturer's guidance, because oil can wash out the factory grease and cannot simply be switched off again. [Inference]: when in doubt, specify non-lubricated air for new installations.
- Piping from the main to the robot is free of rust and weld slag. Blow through the line before connecting the tool.

#### Regulator Setting

Set the regulator with **flow** (for example, while the gripper or ejector is cycling), not only at dead-head, because a regulator held at its setpoint with no flow can read very differently than under load. Typical process:

1. Close the supply to the tool, open the regulator, and set a low pressure.
2. Cycle the tool and raise the pressure to the value required for the application, as indicated by a **calibrated reference gauge** located near the tool.
3. Check that the pressure during the fastest cycle does not sag. Log the supply pressure with a pressure transducer when practical.
4. Lock the regulator knob or use a locking cover so the setting cannot be changed by accident.
5. Record the setting and add a label.

Many vacuum ejectors and pneumatic grippers have an optimal supply pressure stated by the manufacturer (often in the region of 4–6 bar gauge, but this varies by product). Running above that pressure wastes air and may lower ejector efficiency, while running below it reduces force and speed.

---

### Pressure Notation and Unit Conversion

| Quantity | Meaning | Example |
| --- | --- | --- |
| **Gauge pressure** | Relative to ambient | Supply at 6 bar(g) |
| **Absolute pressure** | Relative to perfect vacuum | 6 bar(g) is about 7.0 bar(a) |
| **Vacuum, gauge notation** | Negative gauge pressure | -60 kPa(g) |
| **Vacuum, absolute** | Pressure remaining | 101.3 - 60 = 41.3 kPa(a) |
| **Vacuum, percent** | Fraction of atmosphere removed | 60 / 101.3 ≈ 59 % |

Define one convention in the project documentation and show the unit on every display, sensor scaling and PLC variable.

---

### Pneumatic Gripper Commissioning

#### Force and Pressure

A pneumatic piston produces a force $F=\eta\,p\,A$, with $p$ the gauge pressure, $A$ the effective piston area and $\eta$ an efficiency factor for friction. For a piston with diameter $d$,

$$A=\frac{\pi d^2}{4}$$

Example: a 20 mm piston at 5 bar(g) (0.5 MPa) has $A=3.14\times10^{-4}\ \mathrm{m^2}$, so $pA\approx157$ N before friction. The **finger grip force** depends on the gripper kinematics (wedge, lever, rack and pinion) and the finger length. Use the manufacturer's grip-force-versus-pressure and finger-length curve and not the piston force.

#### Checks

| Check | Method | Notes |
| --- | --- | --- |
| Orientation and valve function | Command each valve with forced outputs; observe open and close | Confirms I/O mapping and tube connection (a swapped pair is common) |
| Stroke and finger travel | Measure open and closed positions with feeler gauges or calipers | Compare with the datasheet and the application's required stroke |
| Open and close times | Log valve command and position sensor edges | Define an upper limit for each direction and a timeout for the program |
| Speed adjustment | Use **meter-out** flow controls on the gripper ports and adjust slowly | Meter-out gives smoother, more stable motion than meter-in for most grippers. Avoid slamming at end-stops |
| Position sensors | Check the sensor positions and switching points at open, closed and part-gripped states | Magnetic or inductive sensors must switch reliably over the whole tolerance of the part |
| Grip force | Measure with a force gauge or a calibrated load cell at the working pressure | Compare with the curve. Re-check when the finger design changes |
| Finger mass and offset | Compare the mounted finger mass and lever with the permitted maximum | Excess moment and inertia shorten life and reduce force |
| Fail-safe behavior | Remove air with the gripper holding a part, and cut power to the valves | Spring-assisted or **mechanically self-locking** grippers should hold. Standard double-acting grippers will not, unless a valve is used to trap the pressure |

For a gripper that holds a part when the supply fails, test it with the worst-case part mass, at the worst-case orientation and at the highest acceleration. Do not rely on a nominal hold-on-air-loss specification without testing it on the installed unit, because residual air in the line and seal wear influence the result.

#### Air Consumption

Free-air consumption per stroke of a chamber with volume $V_c=A\,s$ at gauge pressure $p$ is

$$V_{free}\approx A\,s\,\frac{p+p_{atm}}{p_{atm}}$$

With the 20 mm piston, 10 mm stroke and 0.5 MPa(g): $A\,s=3.14$ mL, and the ratio is about 5.9, so roughly 18.6 mL of free air per stroke per chamber. Multiply by the cycle rate to size the supply and to evaluate compressor load across many grippers.

---

### Vacuum Gripper Commissioning

#### Holding Force

The ideal holding force of a suction cup of effective diameter $d$ at gauge vacuum $\Delta p=p_{atm}-p_{cup}$ is

$$F_{cup}=\Delta p\,\frac{\pi d^2}{4}$$

Real cups develop less force because of leakage, cup deformation and surface roughness. For $n$ cups, a first-order check for a **vertical lift (load pulls the cup away from the surface)** is

$$n\,\eta\,\Delta p\,\frac{\pi d^2}{4}\;\ge\;S\,m\,(g+a)$$

where $m$ is the part mass, $a$ the peak acceleration along the lift direction, $S$ a safety factor and $\eta\le1$ an efficiency factor. For **side loading (shear)**, the friction between cup and part limits the transmitted force:

$$\mu\,n\,\eta\,\Delta p\,\frac{\pi d^2}{4}\;\ge\;S\,m\,a_{eff}$$

with $\mu$ the friction coefficient between cup material and part and $a_{eff}$ the combined horizontal acceleration and gravity component acting in shear. Typical safety factors are often cited in the range of about 1.5 to 2 or more depending on direction, surface and consequence of dropping the part. [Inference]: use the factor given by your cup supplier or your risk assessment, and test the real surface, because friction and sealing depend strongly on oil films, dust and surface texture.

**Example: numeric check**

Four cups with $d=40$ mm hold a 5 kg part. Vacuum at the cups is $\Delta p=60$ kPa and peak acceleration is 5 m/s².

- Cup area: $A=\pi(0.04)^2/4=1.257\times10^{-3}\ \mathrm{m^2}$
- Ideal force per cup: $60\,000\times1.257\times10^{-3}\approx75.4$ N, so 301.6 N for four cups
- Required (vertical): $S\,m(g+a)=2\times5\times(9.81+5)\approx148$ N
- Ratio of ideal capacity to requirement: about 2.0. With $\eta=0.6$ (a conservative placeholder for surface and leakage losses) the capacity is about 181 N, which still exceeds 148 N but with a smaller margin than the ideal calculation suggests.

This is why measured, loaded tests (below) are required in addition to the calculation.

#### Evacuation Time

For a vacuum source with constant pumping speed $S_p$, ignoring leaks, the time to evacuate a volume $V$ from $p_0$ to $p_1$ (absolute) is

$$t=\frac{V}{S_p}\ln\frac{p_0}{p_1}$$

Example: $V=0.1$ L (cups and tubing), $S_p=20$ L/min, from 101.3 kPa(a) to 40 kPa(a) (about -61 kPa gauge): $t=0.005\ \text{min}\times\ln(2.53)\approx0.28$ s. Real ejectors lose pumping speed as the vacuum deepens, so measured times are longer than this ideal figure. Use the formula to judge plausibility, and use the measurement for acceptance. Record the evacuation time for **each** gripper at the final supply pressure with a **sealed** (blanked) cup and with a **real part**.

#### Leak Rate by Pressure or Vacuum Decay

Isolate the circuit (close the ejector valve, or switch off the pump, with a check valve or isolation valve holding the vacuum), then log pressure versus time. The equivalent free-air leak rate is approximately

$$Q_{leak}\approx\frac{V\,\Delta p}{p_{atm}\,\Delta t}$$

(isothermal assumption, so temperature changes during the test will affect the result). Example: $V=0.5$ L, vacuum decays by 5 kPa in 3 s: $Q=0.5\times5/(101.3\times3)\approx0.0082$ L/s, which is about 0.49 L/min of free air.

Compare the leak rate with the ejector's or pump's capacity at the working vacuum level. A leak that is a large fraction of the source capacity prevents the system from reaching its target vacuum and wastes energy on continuous running.

**Example: decay analysis script**

```python
import numpy as np

P_ATM_KPA = 101.325

def leak_rate_from_decay(t_s, p_kpa_abs, volume_l):
    """
    t_s        : time stamps in seconds (monotonic)
    p_kpa_abs  : absolute pressure in kPa at those times (circuit isolated, no source running)
    volume_l   : internal volume of the isolated circuit in litres (cups + tubing + fittings)
    Returns (dp_dt_kpa_per_s, q_free_air_l_per_min).
    """
    t = np.asarray(t_s, dtype=float)
    p = np.asarray(p_kpa_abs, dtype=float)
    slope, _ = np.polyfit(t, p, 1)           # linear fit over the analysed window
    q_l_per_s = volume_l * abs(slope) / P_ATM_KPA
    return slope, q_l_per_s * 60.0

def gauge_to_abs(p_gauge_kpa):
    return P_ATM_KPA + np.asarray(p_gauge_kpa, dtype=float)

# Illustrative data: vacuum decays from -60 kPa(g) to -55 kPa(g) over 3 s
t = np.linspace(0.0, 3.0, 31)
p_g = -60.0 + (5.0 / 3.0) * t
slope, q = leak_rate_from_decay(t, gauge_to_abs(p_g), volume_l=0.5)
print(f"dp/dt = {slope:.2f} kPa/s, leak = {q:.2f} L/min (free air)")
```

**Output (illustrative)**

```text
dp/dt = 1.67 kPa/s, leak = 0.49 L/min (free air)
```

Use a window in which the decay is approximately linear and well above the sensor resolution. Over long windows the curve is not linear because leakage depends on the pressure difference.

#### Vacuum Threshold Setting

A vacuum switch or analog sensor produces at least two logic signals:

- **Part present / seal achieved:** the vacuum exceeds a threshold that proves the cups have sealed on a part.
- **Hold-safe:** the vacuum is high enough to carry the load with the required safety factor, so motion may begin.

Procedure for setting them from measurements:

1. Measure the **free (open-cup) vacuum** $V_{open}$, with the cups in air.
2. Measure the **vacuum on a good part** $V_{hold}$ on a clean part, at several positions inside the tolerance of the pick point.
3. Measure the **worst-case sealed vacuum**, using the roughest, dirtiest or most porous acceptable part or a deliberately partial seal.
4. Compute the minimum vacuum for hold-safe from the force check above, then confirm it with a loaded test.
5. Set **part present** between $V_{open}$ and the worst-case sealed value (well clear of noise), and set **hold-safe** at or above the computed minimum and below the worst-case sealed value so that good parts are not rejected. If the worst case sealed value does not exceed the hold-safe threshold, the process lacks margin and the cups, ejector or pick strategy must change.
6. Set **hysteresis** wide enough to avoid chatter but small enough to detect a drop in vacuum.
7. Define timeouts. If hold-safe is not reached within a defined time after the valve opens, raise a fault. If vacuum falls below hold-safe during transport, stop the motion safely and raise a fault.

#### Release (Blow-Off)

- Verify that the blow-off valve operates and that the **blow-off pressure and time** release the part cleanly without displacing it (blowing a light part off the target is as undesirable as sticking).
- Confirm that the vacuum signal has risen above the release threshold before the robot retracts, so the part is not carried away on a residual vacuum or a sticky cup.
- Use a flow control or a regulated blow-off to tune the pulse. Light parts may need very short, low-pressure pulses.
- Ensure the vacuum generator's valve and the blow-off valve are never driven together in normal operation (verify the interlock in logic).

#### Vacuum Filters and Cups

- The **inline vacuum filter** between cup and ejector or pump is clean, and its housing seals well. A partly clogged filter lengthens evacuation time even if there is no leak.
- **Cup material** (for example, NBR, silicone, polyurethane) is matched to the part surface, temperature and chemicals. Silicone, for example, can mark or contaminate some surfaces, so check with the product requirements.
- Cup shape (flat, bellows, oval) suits the part geometry and any tilt. Bellows cups and spring-loaded plungers compensate for height variation, but they also add compliance that affects positioning.
- Cups are not cracked, worn flat or contaminated. Record the baseline lip condition and the replacement interval.

---

### Tubing, Fittings and Dress Pack

| Check | What to look for |
| --- | --- |
| **Bend radius and kinks** | No tube is bent tighter than the manufacturer's minimum radius, and no tube kinks at joint extremes. Check at full axis range, not only in the home pose |
| **Slack and strain relief** | Enough slack for the full motion without tension, but not so much that loops snag. Tubes are clamped near the tool and the arm |
| **Abrasion and routing** | No contact with sharp edges, moving covers or hot parts. Use sleeves or guides where needed |
| **Internal diameter** | Too small an inner diameter increases pressure drop and slows evacuation or gripper stroke. Avoid long thin lines to a large volume |
| **Rotary unions** | Seals and rotation limits match the application, and no leak appears during continuous rotation |
| **Quick-connect couplings** | Fully seated and locked, with no leak when pressurized, and the right flow rating |
| **Tool changer air passages** | Each channel is leak-tested in the coupled state, the valve for each channel is correct, and the master and tool sides align. The lock and unlock sensing and the air pressure interlocks match ISO 11593-type tool changer characteristics as specified by the maker |
| **Fitting integrity** | Tubes are fully inserted and cut square, and push-in fittings are pulled lightly to verify retention (follow the manufacturer's guidance) |

Cycle the robot slowly through its **full range of motion** with the circuit pressurized. Watch for kinks, tension, flicker in the pressure reading, or air leaks that appear only in particular orientations.

---

### Valve, Sensor and I/O Verification

#### Valve Mapping

1. Use the controller's forced-output (or force I/O) function to drive each valve one at a time.
2. Confirm that the physical result matches the label and the PLC tag, including the **default state** with no signal.
3. Check the **manual override** on each solenoid valve, reset it to the normal state afterward and add a visible marker if it was used.
4. Verify the valve response times (open and close) and confirm that the control logic allows for them.
5. For valve islands and fieldbus-connected valves, confirm addressing, module order, and the behavior on **bus failure** (configure the fail-safe or hold-last-state option deliberately).

#### Sensor Scaling and Zero

- Check a vacuum or pressure sensor's **zero at atmosphere**. Open the circuit to atmosphere, and compare the displayed value with zero. Use the sensor's auto-zero function if it has one, and record the offset.
- Compare the sensor reading with a **calibrated reference gauge** at two or three points (for example, ambient, a mid vacuum level and the working vacuum). Record any offset.
- Check the **units and scaling** in the controller (kPa vs bar, gauge vs absolute, negative-going vs positive-going vacuum). Confirm the sign convention of analog or IO-Link process data against the vendor description.
- Check **response time and filtering** configured in the sensor so that threshold crossings are detected quickly enough for the cycle time.

---

### Functional and Performance Tests

#### Sequence and Timing Test

Run each operation in isolation, then as a full cycle, and log timing and pressure. A minimal vacuum pick sequence has these states:

```pascal
(* IEC 61131-3 Structured Text sketch. Adapt to the controller, safety concept and naming. *)
CASE state OF
  0: (* IDLE *)
     vac_valve := FALSE; blow_valve := FALSE;
     IF cmd_pick THEN state := 10; t_pick(IN := FALSE); END_IF;

  10: (* EVACUATE *)
     vac_valve := TRUE; blow_valve := FALSE;
     t_pick(IN := TRUE, PT := T#1500MS);                 (* timeout, set from measured evacuation time plus margin *)
     IF vac_kpa >= VAC_HOLD_SAFE_KPA THEN state := 20; END_IF;
     IF t_pick.Q THEN state := 90; END_IF;               (* no seal within the time limit *)

  20: (* HOLDING, motion allowed *)
     vac_valve := TRUE;
     IF vac_kpa < VAC_HOLD_SAFE_KPA - VAC_HYST_KPA THEN  (* vacuum lost during transport *)
        motion_enable := FALSE; state := 90;
     END_IF;
     IF cmd_release THEN state := 30; t_blow(IN := FALSE); END_IF;

  30: (* RELEASE *)
     vac_valve := FALSE; blow_valve := TRUE;
     t_blow(IN := TRUE, PT := T#150MS);                  (* tune on real parts *)
     IF t_blow.Q AND vac_kpa <= VAC_RELEASED_KPA THEN state := 0; END_IF;

  90: (* FAULT *)
     vac_valve := FALSE; blow_valve := FALSE;
     fault := TRUE;                                      (* require acknowledgement and a safe recovery *)
END_CASE;
```

Here `vac_kpa` is the magnitude of the vacuum (gauge, positive number of kPa below atmosphere). Document that convention in the project.

#### Loaded and Worst-Case Tests

- **Static hold test:** pick the heaviest part, lift it slightly and hold it with no motion. Confirm the vacuum level and hold time. Lower the supply pressure until the part is lost, then record the **margin** between the working and the failure supply pressure. [Inference]: a larger margin generally indicates more robustness, and the margin you require depends on how the process varies in production.
- **Dynamic test:** run the real motion profile at maximum speed and acceleration with the heaviest part and the worst orientation. Add the worst-case surface condition (for example, a lightly oiled or dusty part) if that occurs in production.
- **Repeat test:** run many consecutive cycles (the number is project-specific) without a drop, a fault, or a drifting vacuum value. Record the vacuum value on each pick and watch the trend.
- **Partial seal test:** deliberately misalign the pick point within the tolerance of the pick position and verify that the part is still held or the fault is reliably detected.
- **Cycle-time check:** the evacuation, grip and release times fit within the cycle time with margin.

#### Failure-State Tests

| Scenario | Expected behavior (to be defined in the design) | Verification |
| --- | --- | --- |
| Loss of supply air while holding a part | Part retained by a check valve, vacuum reservoir, or mechanical lock, or the system detects the loss and the robot stops safely | Close the supply with the part held and at maximum payload, then log the vacuum decay and observe |
| Loss of electrical power to valves | Valves go to the designed default state | Cut power and observe, with the part held |
| Emergency stop | The robot stops according to the risk assessment, and the gripper does not release a held part unintentionally (or releases as designed) | Trigger the E-stop during a carry |
| Sensor failure or wire break | Detected by the controller and treated as a fault | Disconnect the sensor and check the diagnostics |
| Blocked filter or clogged cup | Slow evacuation or an incomplete seal is detected by the timeout | Partially block the line or cup and check the fault |
| Bus communication loss | The configured fail-safe state is reached | Pull the bus connector in a controlled test |

Run failure tests with safe precautions (guarding, a catch tray or foam under the part, and low-risk test parts first).

---

### Commissioning Record

Capture the baseline so later drift can be detected:

| Parameter | Value | Method / instrument | Date and signature |
| --- | --- | --- | --- |
| Supply pressure setting (gauge) |  | Reference gauge near the tool |  |
| Pressure sag during the fastest cycle |  | Logged pressure transducer |  |
| Vacuum on a sealed cup (max) |  | Reference gauge |  |
| Evacuation time to hold-safe level |  | Controller timestamp |  |
| Vacuum decay leak rate |  | Decay test |  |
| Part-present, hold-safe and hysteresis settings |  | Controller parameters |  |
| Blow-off pressure and time |  | Valve and timer settings |  |
| Gripper open and close times |  | Logged sensor edges |  |
| Measured grip force |  | Force gauge or load cell |  |
| Filter and cup condition, part numbers |  | Inspection |  |
| Fail-safe test results |  | Test protocol |  |
| Software and firmware versions |  | Controller and valve island |  |

Acceptance limits come from the application. As an example of how to define them, require the evacuation time to be under a chosen fraction of the pick dwell time, the leak rate to be a small fraction of the source capacity at the working vacuum, and the vacuum margin on the worst-case part to exceed the hold-safe threshold by a defined amount. [Inference]: the specific fractions and margins are project decisions and are not set by a universal standard.

---

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Vacuum never reaches the target level | Large leak, clogged filter or silencer, low supply pressure, worn cup, wrong ejector | Decay test, inspect the filter, measure the supply pressure under flow, test with a sealed (blanked) cup |
| Slow evacuation | Tubing too long or too narrow, partial blockage, ejector undersized or the supply sagging | Compare with the calculated time, test with a shorter tube, log supply pressure |
| Part drops during motion | Insufficient margin, acceleration too high, oil on the surface, cup tilt, vacuum lost mid-move | Log vacuum during motion, check the force margin and the cup condition, reduce acceleration |
| Part sticks after release | Blow-off too short or too weak, residual vacuum, a sticky cup material | Increase blow-off time or pressure carefully, check the check-valve and release logic |
| Part blown off position | Blow-off too strong or too long | Reduce pressure or time, use a regulated pulse |
| Vacuum switch chatters | Hysteresis too small, signal noise, tubing pulsation | Increase hysteresis, add filtering, check cup fit |
| Gripper slow or erratic | Flow control set too tight, supply pressure low, a kinked or small tube, worn seals | Check the meter-out settings, pressure at the gripper, tubing, and the seals |
| Gripper does not hold on air loss | Wrong gripper type or valve circuit, a leak, spring weak | Review the design, test with the worst-case part, re-evaluate the circuit |
| Leak appears only in some robot poses | Fitting or tube stressed in certain orientations, a rotary union or tool changer leaking | Test through the full range of motion, reroute and re-seat |
| Air consumption too high | Continuous ejector running, leaks, over-pressure | Add a vacuum-holding check valve and air-saving function if the ejector supports it, fix the leaks, lower the supply pressure to the recommended value |

---

### Maintenance Handover

- Hand over the baseline record, the schematic with final changes, the part numbers of consumables (cups, filter elements, seals) and the **inspection intervals**.
- Recommend a periodic re-check of supply pressure, vacuum level on a reference part, evacuation time and leak rate. Trends often reveal a failing cup, filter or seal before production is affected.
- Define a procedure for cup and filter replacement, and for re-verifying the thresholds after maintenance or a part change.
- Keep a **change log** for any setpoint, valve or tooling modification, since small changes in tubing or cups can shift vacuum and timing.

**Conclusion**

Commissioning a vacuum or pneumatic end-effector is a sequence of measured checks: confirm that stored energy is controlled, verify the supply and pressure, prove that every valve, sensor and tube does what the documents say, and measure the circuit's real performance (evacuation time, leak rate, grip force and response times). Thresholds and timeouts should be derived from measurements on real parts, tested at worst-case motion, and then protected by failure-state tests that show what happens when air or power disappears. The results should be recorded as a baseline so that later maintenance can compare against it. The numerical formulas here are first-order estimates under stated assumptions, and manufacturer data, applicable standards and on-site testing take precedence.

**Related Topics**

- Ejector and vacuum pump sizing and selection
- Suction cup selection and surface interaction
- Pneumatic gripper selection, kinematics and grip-force curves
- Tool changer commissioning and air/electrical pass-through verification
- Compressed-air system design, dryers and filtration (ISO 8573-1)
- Valve islands and fieldbus integration (IO-Link, PROFINET, EtherNet/IP)
- Energy-saving vacuum control and air consumption monitoring
- Risk assessment and safety functions for gripper hold-on-loss behavior
- Condition monitoring and predictive maintenance for vacuum and pneumatic tooling
- Calibration and verification of pressure and vacuum sensors