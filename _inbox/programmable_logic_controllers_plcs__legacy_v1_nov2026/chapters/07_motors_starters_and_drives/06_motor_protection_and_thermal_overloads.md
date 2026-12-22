## Motor Protection and Thermal Overloads


### Purpose and Scope

Electric motors are the largest class of industrial electrical load, and heat is the main cause of their premature failure. Motor protection detects abnormal conditions (overload, short circuit, phase loss, unbalance, ground fault, stall, overtemperature) and removes the motor from the supply before insulation, bearings, or the supply system are damaged. A **thermal overload** is the protective function that tracks sustained over-current as accumulated heat and trips when the winding temperature would exceed safe limits.

This reference covers the physics of motor heating, overload relay technologies, trip classes and curves, sizing and setting, supplementary protection functions, temperature sensors, drives and soft starters, hardwired control circuits, PLC integration (including a Structured Text function block), commissioning, and troubleshooting.

**Key Points**

- Heating is proportional to the square of current ($I^2R$), so a modest sustained overload produces a disproportionately large temperature rise.
- Overload protection (thermal, slow, inverse-time) and short-circuit protection (magnetic, fast, instantaneous) are separate functions that must be coordinated.
- The overload relay's contact should remain in the hardwired contactor coil circuit. The PLC monitors and supplements it but does not replace it unless the system is specifically designed and certified for that.
- Behaviour, parameter names, and default settings differ between manufacturers and firmware versions. Always verify against the device datasheet and the applicable electrical code edition.

---

### Motor Failure Modes and Protection Layers

| Abnormal condition | Typical causes | Primary protective function | Typical device |
| --- | --- | --- | --- |
| Short circuit (phase-phase, phase-ground) | Insulation breakdown, cable damage, contactor weld | Instantaneous over-current (ANSI 50/50G) | Motor circuit protector (MCP), fuses, magnetic-trip breaker |
| Sustained overload | Mechanical overload, blocked pump, worn bearings | Thermal / inverse-time (ANSI 49/51) | Thermal overload relay, electronic overload relay |
| Locked rotor / stall | Jammed load, seized bearing | Stall / long-start trip (ANSI 48/51LR) | Electronic overload relay, motor protection relay |
| Phase loss (single phasing) | Blown fuse, open contactor pole, loose lug | Phase-loss / differential trip | Bimetal differential mechanism, electronic relay |
| Current / voltage unbalance | Uneven supply, single-phase loads | Unbalance (ANSI 46) | Electronic relay |
| Phase reversal | Incorrect rewiring | Phase-sequence (ANSI 47) | Phase monitor relay |
| Undervoltage / overvoltage | Weak supply, utility events | ANSI 27/59 | Voltage monitor relay |
| Ground fault | Insulation leakage to frame | ANSI 50G/51G | Zero-sequence CT with relay |
| Winding or bearing overtemperature | Blocked ventilation, high ambient, VFD at low speed | Direct temperature sensing (ANSI 49T/38) | PTC thermistor, Pt100 RTD, thermostat |
| Excessive starting | Frequent start/stop cycling | Starts-per-hour limit (ANSI 66) | Electronic relay, PLC logic |
| Underload / dry running | Broken coupling, empty pump | Undercurrent (ANSI 37) | Electronic relay, PLC logic |

---

### Motor Heating Fundamentals

#### Heat Generation

Copper losses in the stator and rotor are proportional to current squared:

$$P_{loss} \approx I^2 R$$

If the current doubles, heat generation roughly quadruples. A motor also cools through its frame and ventilation, so its temperature rises exponentially toward a steady-state value. This first-order thermal behaviour is the basis of every thermal overload model:

$$\theta(t) = \theta_{ss}\left(1 - e^{-t/\tau}\right)$$

where $\theta_{ss}$ is the steady-state temperature rise and $\tau$ is the thermal time constant. For motors the heating time constant is typically many minutes, and the cooling time constant of a stopped fan-cooled motor is longer than the heating time constant because the cooling fan is not running.

#### Insulation Classes

| Insulation class | Maximum winding temperature |
| --- | --- |
| A | 105 °C |
| B | 130 °C |
| F | 155 °C |
| H | 180 °C |

A widely used rule of thumb says insulation life roughly halves for every 10 °C of sustained operation above the rated temperature [Inference: an approximation, not a guarantee for a particular motor]. Small, repeated overloads therefore consume motor life even when they never trip a protective device.

#### Nameplate Quantities

- **FLA (Full-Load Amps) / $I_e$:** rated current at rated load and voltage.
- **Service factor (SF):** a multiplier (for example 1.15) indicating the continuous overload the motor can tolerate under defined conditions.
- **LRA (Locked-Rotor Amps):** current at standstill with rated voltage applied, typically 6 to 8 times FLA for general-purpose induction motors.
- **Design letter / insulation class / ambient rating:** determine starting characteristics and thermal limits.

---

### Overload Versus Short-Circuit Protection

| Property | Overload protection | Short-circuit protection |
| --- | --- | --- |
| Current range | Slightly above rated up to several times rated | Many times rated current |
| Response | Inverse-time (seconds to minutes) | Instantaneous (milliseconds) |
| Mechanism | Thermal accumulation ($I^2t$) | Magnetic trip or fuse element melting |
| Interrupting capability | Low. The relay opens the control circuit, and the contactor breaks the current. | High. The device itself interrupts fault current. |
| Typical device | Overload relay | MCP, fuse, circuit breaker |

The overload relay deliberately ignores the brief starting inrush but must trip on sustained overload. The short-circuit device must carry the starting inrush without tripping yet open on a genuine fault. Selecting both so that neither nuisance-trips nor leaves a gap in coverage is the core of motor branch-circuit coordination.

#### Coordination Types (IEC 60947-4-1)

- **Type 1:** after a short circuit, the starter may be damaged and require repair or replacement, but there must be no danger to persons.
- **Type 2:** after a short circuit, the starter must remain suitable for further use, with only light, easily separable contact welding permitted.

---

### Thermal Overload Relay Technologies

#### Bimetallic Overload Relays

Motor current (directly or through a heater) warms a bimetal strip composed of two metals with different expansion coefficients. Heating bends the strip, which moves a trip mechanism and opens a contact. Typical features:

- Adjustable current dial (for example 24 to 32 A range).
- Ambient temperature compensation through a second bimetal element.
- Differential trip mechanism that trips faster when one phase carries less current than the others (phase-loss sensitivity).
- Trip-free manual or automatic reset, selected by a switch.
- Test and stop buttons.

#### Melting Alloy (Solder Pot) Relays

A heater warms a eutectic alloy that holds a ratchet wheel. On sustained overload the alloy softens, the wheel rotates, and the contact opens. The relay cannot be reset until the alloy re-solidifies, so it inherently provides a cool-down interval. Heaters are selected from the manufacturer's table for the motor FLA.

#### Electronic (Solid-State) Overload Relays

Current transformers measure each phase and a microprocessor calculates a thermal model. Typical capabilities:

- Selectable trip class (for example 5, 10, 15, 20, 30), often adjustable by software.
- Wide current range per frame size (for example 1:5 or 1:10).
- Thermal memory that retains heat state across power interruptions in many designs [behaviour varies by model].
- Phase loss, current unbalance, ground fault, stall, jam, and underload functions.
- Analog or fieldbus data: phase currents, % thermal capacity used, time to trip, time to reset, trip history.

#### Thermistor and RTD-Based Protection

These measure winding temperature directly rather than inferring it from current. See the dedicated temperature sensing section below.

#### Multifunction Motor Protection Relays

Used on larger or critical motors, they combine the electronic overload with voltage inputs, RTD inputs, event recording, and communications. ANSI/IEEE device numbers commonly used:

| ANSI No. | Function |
| --- | --- |
| 49 | Thermal overload (stator thermal model) |
| 50 / 51 | Instantaneous / time over-current |
| 50G / 51G (or 50N / 51N) | Ground (earth) over-current |
| 46 | Current unbalance (negative sequence) |
| 47 | Phase sequence (voltage) |
| 27 / 59 | Undervoltage / overvoltage |
| 37 | Undercurrent / underpower |
| 48 / 51LR | Incomplete sequence / locked rotor |
| 66 | Limit on starts per time period |
| 38 | Bearing temperature |
| 86 | Lockout (latched trip requiring manual reset) |

---

### Trip Classes and Trip Curves

A trip class defines how long a relay takes to trip at a standard multiple of its current setting. The IEC 60947-4-1 limits are:

| Test condition (from stated state) | Class 10A | Class 10 | Class 20 | Class 30 |
| --- | --- | --- | --- | --- |
| $1.05 \times I_r$, cold | No trip within 2 h | No trip within 2 h | No trip within 2 h | No trip within 2 h |
| $1.2 \times I_r$, hot | Trip within 2 h | Trip within 2 h | Trip within 2 h | Trip within 2 h |
| $1.5 \times I_r$, hot | < 2 min | < 4 min | < 8 min | < 12 min |
| $7.2 \times I_r$, cold | 2 to 10 s | 4 to 10 s | 6 to 20 s | 9 to 30 s |

NEMA ICS 2 expresses classes 10, 20, and 30 as the maximum time to trip at 600% of the current setting (10, 20, and 30 s respectively).

**Selection guidance**

- **Class 10 / 10A:** general-purpose, quick-starting loads (small pumps, conveyors with light inertia). It protects the motor tightly but can nuisance-trip on slow starts.
- **Class 20:** common default for industrial motors, including most loads with moderate starting time.
- **Class 30:** high-inertia loads with long acceleration times (large fans, centrifuges, crushers).
- Choose the **lowest class** that rides through the longest legitimate start. A motor with a low locked-rotor thermal withstand time may require a lower class than convenient for the load.

The curves below are idealised cold-start curves generated from a first-order $I^2t$ model calibrated to representative mid-range trip times at $7.2 \times I_e$. [Inference: illustrative curves only, not manufacturer data.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" font-family="sans-serif" font-size="11">
<text x="350" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Idealised Overload Trip Curves, Cold Start (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="60" x2="70" y2="340" />
<line x1="229.5" y1="60" x2="229.5" y2="340" />
<line x1="322.9" y1="60" x2="322.9" y2="340" />
<line x1="440.5" y1="60" x2="440.5" y2="340" />
<line x1="600" y1="60" x2="600" y2="340" />
<line x1="70" y1="60" x2="600" y2="60" />
<line x1="70" y1="130" x2="600" y2="130" />
<line x1="70" y1="200" x2="600" y2="200" />
<line x1="70" y1="270" x2="600" y2="270" />
<line x1="70" y1="340" x2="600" y2="340" />
</g>
<rect x="70" y="60" width="530" height="280" fill="none" stroke="currentColor" stroke-width="1.5" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="357">1x</text>
<text x="229.5" y="357">2x</text>
<text x="322.9" y="357">3x</text>
<text x="440.5" y="357">5x</text>
<text x="600" y="357">10x</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="344">1 s</text>
<text x="62" y="274">10 s</text>
<text x="62" y="204">100 s</text>
<text x="62" y="134">1000 s</text>
<text x="62" y="64">10000 s</text>
</g>
<text x="335" y="380" text-anchor="middle" fill="currentColor">Current as multiple of Ie (log scale)</text>
<text x="14" y="200" text-anchor="middle" fill="currentColor" transform="rotate(-90 14 200)">Trip time (log scale)</text>
<line x1="524.4" y1="60" x2="524.4" y2="340" stroke="currentColor" stroke-opacity="0.5" stroke-dasharray="5,4" />
<text x="520" y="76" text-anchor="end" fill="currentColor">7.2x (IEC test point)</text>
<polyline fill="none" stroke="#2e7d32" stroke-width="2" points="91.9,137.2 112,152.8 163.3,176.2 229.5,198.5 322.9,226 440.5,258.3 524.4,280.8 600,301" />
<polyline fill="none" stroke="#1565c0" stroke-width="2" points="91.9,118.4 112,134 163.3,157.3 229.5,179.7 322.9,207.2 440.5,239.5 524.4,262 600,282.2" />
<polyline fill="none" stroke="#c62828" stroke-width="2" points="91.9,105.3 112,120.9 163.3,144.2 229.5,166.6 322.9,194.1 440.5,226.4 524.4,248.9 600,269.1" />
<line x1="90" y1="296" x2="120" y2="296" stroke="#2e7d32" stroke-width="2" />
<text x="126" y="300" fill="currentColor">Class 10</text>
<line x1="90" y1="312" x2="120" y2="312" stroke="#1565c0" stroke-width="2" />
<text x="126" y="316" fill="currentColor">Class 20</text>
<line x1="90" y1="328" x2="120" y2="328" stroke="#c62828" stroke-width="2" />
<text x="126" y="332" fill="currentColor">Class 30</text>
</svg>

---

### Thermal Model Mathematics

Normalise current as $m = I / I_e$ and normalise heat so that $\theta = 1$ corresponds to steady state at rated current. The model is:

$$\frac{d\theta}{dt} = \frac{1}{\tau}\left(m^2 - \theta\right)$$

The relay trips when $\theta$ reaches $k^2$, where $k$ is the trip factor (commonly about 1.05 to 1.15, depending on design). The time to trip from an initial thermal state $\theta_0$ at constant current multiple $m$ is:

$$t_{trip} = \tau \ln\left(\frac{m^2 - \theta_0}{m^2 - k^2}\right)$$

For a cold start ($\theta_0 = 0$) this becomes $t_{trip} = -\tau \ln\left(1 - k^2/m^2\right)$. The thermal capacity used is:

$$TCU = \frac{\theta}{k^2} \times 100\%$$

When the motor is stopped, the state decays as $\theta(t) = \theta_0 e^{-t/\tau_c}$ with cooling time constant $\tau_c$, so the time to cool from a trip back to a restart threshold $TCU_r$ is:

$$t_{cool} = \tau_c \ln\left(\frac{100}{TCU_r}\right)$$

**Example**

A motor has $I_e = 50$ A, trip factor $k = 1.05$, and a Class 10 relay that should trip in about 7 s at $7.2 \times I_e$.

1. Calibrate $\tau$: at $m = 7.2$, $m^2 = 51.84$ and $k^2 = 1.1025$, so $\ln\left(\dfrac{51.84}{51.84 - 1.1025}\right) \approx 0.0215$. Then $\tau = 7 / 0.0215 \approx 325$ s.
2. Cold trip at $1.5 \times I_e$ (75 A): $t = -325 \ln(1 - 1.1025/2.25) = 325 \times 0.6733 \approx 219$ s (about 3.6 min).
3. Hot trip at $1.5 \times I_e$ when the motor was previously running at $0.894 \times I_e$ ($\theta_0 = 0.8$): $t = 325 \ln\left(\dfrac{2.25 - 0.8}{2.25 - 1.1025}\right) \approx 76$ s. A motor that is already warm trips much faster.
4. Thermal cost of one start of 6 times $I_e$ lasting 3 s: $\dfrac{36 \times 3}{325 \times 1.1025} \approx 0.30$, so about 30% of thermal capacity per start.
5. Cool-down from 100% to 60% with $\tau_c = 1200$ s: $t_{cool} = 1200 \ln(100/60) \approx 613$ s (about 10 min).

**Output**

Thermal capacity used for a constant $1.5 \times I_e$ overload starting from a cold motor, using $TCU(t) = 204.1 \times (1 - e^{-t/325})$:

| Time (s) | Thermal capacity used (%) | Status |
| --- | --- | --- |
| 0 | 0.0 | Normal |
| 60 | 34.4 | Normal |
| 120 | 63.0 | Normal |
| 175 | 85.0 | Warning threshold reached |
| 180 | 86.8 | Warning |
| 219 | 100.0 | Trip |

---

### Sizing and Setting Overload Protection

#### General Principles

1. Set the overload relay current from the motor **nameplate** FLA (or $I_e$), not from a generic table of full-load currents, for overload protection. Tables of full-load current are generally used for sizing conductors and short-circuit devices.
2. The relay must have a current range that brackets the setting, ideally with the setting near the middle of the adjustment range.
3. Account for ambient temperature differences between the motor and the relay enclosure, and for altitude, when the manufacturer specifies derating.
4. Use a trip class consistent with the longest legitimate start.

#### North American Practice (NEC Article 430)

For separate overload devices, NEC 430.32(A)(1) specifies maximum trip ratings as a percentage of nameplate FLA:

| Motor marking | Maximum overload trip rating |
| --- | --- |
| Service factor not less than 1.15 | 125% of nameplate FLA |
| Temperature rise not over 40 °C | 125% of nameplate FLA |
| All other motors | 115% of nameplate FLA |

If these values do not allow the motor to start or carry its load, 430.32(C) permits higher values (up to 140% and 130% respectively) under conditions defined by the code. [Version-dependent: verify against the code edition and local amendments in force.]

#### IEC Practice

Set the relay to the motor rated current $I_e$ on the nameplate at the operating voltage. The IEC trip curve already provides the margin required for normal service-factor operation.

#### Wye-Delta (Star-Delta) Starters

When the overload relay is in series with the motor winding (inside the delta), it carries phase current, which is $1/\sqrt{3} \approx 0.58$ of line current. Set the relay to about $0.58 \times I_e$. When the relay is in the line ahead of the starter contactors, set it to $I_e$ as usual. Confirm the arrangement against the starter manufacturer's documentation.

#### Short-Circuit Device Sizing

The instantaneous-trip setting must be above the peak starting inrush to avoid nuisance tripping, yet below the point where it would fail to protect the conductors and starter. NEC 430.52 gives maximum percentages of motor full-load current (from the code tables), for example about 800% for instantaneous-trip breakers (up to 1300% for certain high-efficiency designs), 250% for inverse-time breakers, 175% for time-delay fuses, and 300% for non-time-delay fuses [verify against the applicable edition].

**Example**

A 460 V, 40 hp motor, nameplate FLA 50 A, service factor 1.15.

- **Overload setting limit:** $1.25 \times 50 = 62.5$ A maximum trip rating (typical practice is to set the relay at nameplate, 50 A, and raise it only if nuisance trips occur and the code allows it).
- **Relay selection:** an electronic overload with a 20 to 100 A range, set to 50 A, Class 20.
- **MCP sizing:** with a table full-load current of 52 A, an instantaneous-trip device at 800% gives about 416 A as the upper limit under the cited rule.

**Example (IEC)**

A 400 V, 15 kW motor with $I_e = 29.5$ A on a bimetallic relay with range 24 to 32 A: set the dial to 29.5 A, choose a Class 10A or Class 10 relay for a normal start, and coordinate with a Type 2 rated short-circuit device from the manufacturer's coordination tables.

#### Reset Mode

| Reset mode | Behaviour | Use |
| --- | --- | --- |
| Manual | Operator must press reset after cool-down | Default for machinery where unexpected restart is hazardous |
| Automatic | Relay re-closes its contact after cooling | Only where an automatic restart cannot create a hazard and the control circuit uses a two-wire arrangement designed for it |
| Remote (electrical) | A reset coil is energised by a PLC output or push button | Panels where the relay is not accessible |

Machine electrical standards such as NFPA 79 and IEC 60204-1 address overload protection and restart behaviour. In general, resetting a protective device must not itself restart the machine. [Verify the specific clauses and editions that apply to the installation.]

---

### Supplementary Protection Functions

#### Phase Loss (Single Phasing)

With one supply phase open, a three-phase motor may continue to run at reduced torque, and the remaining phases carry increased current. For the same mechanical load the current in the remaining lines can rise to roughly $\sqrt{3}$ times normal [Inference: idealised; actual values depend on winding connection, load, and slip]. A standard three-phase thermal relay without a differential mechanism may take a long time to trip in this case. Bimetallic relays with a differential trip bar, electronic relays, or phase-failure monitor relays respond faster.

#### Voltage and Current Unbalance

Percent voltage unbalance (NEMA definition):

$$\%VU = \frac{\text{maximum deviation from average}}{\text{average}} \times 100$$

**Example**

Line voltages are 460 V, 467 V, and 450 V. The average is 459 V. The largest deviation is $|450 - 459| = 9$ V, so $\%VU = 9/459 \times 100 \approx 1.96\%$.

Current unbalance is typically several times larger than voltage unbalance (often cited as 6 to 10 times) [Inference: rule of thumb]. NEMA MG 1 provides derating guidance for integral-horsepower motors on unbalanced supplies:

| Voltage unbalance (%) | Approximate derating factor |
| --- | --- |
| 1 | 1.00 |
| 2 | 0.95 |
| 3 | 0.88 |
| 4 | 0.82 |
| 5 | 0.75 |

Negative-sequence current produces a counter-rotating field that heats the rotor strongly, so ANSI 46 functions in electronic relays are valuable even when phase currents seem within limits.

#### Ground Fault

Ground-fault detection uses either a residual connection of the phase CTs or a core-balance (zero-sequence) CT encircling all three conductors. A core-balance CT gives better sensitivity and is preferred for low-level ground-fault settings. Pickup and delay are manufacturer-specific. Starting-current asymmetry can cause false residual signals on residual-connected CTs, so delays or start-time blocking are often applied.

#### Stall, Jam, and Long Start

- **Long-start / stall during start:** current stays above a threshold (for example 2.5 times $I_e$) longer than the permitted acceleration time.
- **Jam (running):** a sudden rise to several times $I_e$ after the motor has reached speed. Often has a short delay and a threshold such as 200 to 400% of $I_e$ [typical; set per application].
- **Locked-rotor withstand:** the motor manufacturer's locked-rotor thermal limit (hot and cold stall time) constrains the maximum safe start time.

#### Underload

Detects a drop in current (for example below 30 to 60% of $I_e$ for a set delay) indicating a broken shaft or coupling, loss of prime, or a closed discharge valve. It is a process protection function and not a substitute for thermal protection.

#### Starts per Hour and Minimum Off-Time

Each start deposits heat in the rotor. Motor manufacturers specify allowable starts per hour and minimum rest times. Electronic relays and PLC logic can enforce these limits (ANSI 66).

---

### Direct Temperature Sensing

Current-based thermal models infer temperature and may not detect problems such as blocked ventilation, high ambient temperature, or reduced cooling at low drive speeds. Direct sensors detect these.

| Sensor | Principle | Typical use | Notes |
| --- | --- | --- | --- |
| PTC thermistor | Resistance rises sharply at its nominal response temperature (NAT) | Stator winding, one per phase (three in series) | Requires a thermistor relay; trip at a few kΩ; NAT selected by insulation class |
| Pt100 RTD | Resistance 100 Ω at 0 °C, about 0.385 Ω per °C | Large motors, bearings | Read by RTD module or protection relay; supports alarm and trip setpoints |
| Bimetal thermostat (NC) | Opens at a fixed temperature | Small to medium motors | Wired directly into the control circuit; no analog data |
| Thermocouple / other | Voltage proportional to temperature | Special applications | Requires conditioning |

**Example**

For a Class F motor (155 °C), a typical practice is an alarm setpoint set at a margin below the class limit and a trip near the limit, with exact values taken from the motor datasheet. [Inference: margins vary by manufacturer and application.]

A PTC chain should be wired through a thermistor relay that also detects sensor short circuit and wire break (as specified in IEC 60947-8). Do not connect a PTC chain directly to a PLC digital input without a suitable relay, because the sensor resistance and measurement requirements differ from standard I/O.

For analog RTD measurement, a three-wire or four-wire connection compensates for lead resistance. The approximate relationship near ambient is:

$$R(T) \approx 100\left(1 + 0.00385\,T\right)\ \Omega$$

with $T$ in °C (use the standard Callendar-Van Dusen tables for accurate conversion).

---

### Drives, Soft Starters, and Overloads

#### Variable Frequency Drives (VFDs)

- Most drives include an electronic motor overload function based on an $I^2t$ model that is referenced to the motor rated current parameter.
- A fan-cooled (TEFC) motor loses cooling at low speed, so constant-torque operation at low frequency can overheat the motor even at or below rated current. Many drives allow a **speed-dependent derating** of the thermal model, or the motor should have PTC/RTD sensing wired to the drive or to a relay.
- Conventional bimetallic relays and many electronic relays are not designed for the high-frequency content of the drive output. Place protection ahead of the drive or use devices rated for drive output. Confirm with the manufacturer.
- If a contactor is placed between drive and motor, interlock it so that it does not open under load unless the drive is prepared for it.
- NEC 430.126 addresses motor overtemperature protection for adjustable-speed-drive systems [verify the edition].

#### Soft Starters

- Most soft starters include a built-in electronic overload with a selectable trip class.
- Behaviour during bypass operation (internal CTs still active or external overload required) is design-dependent. Check the manufacturer's manual.
- Starting-current limitation reduces thermal stress, but the thermal protection class still needs to cover the extended start.

---

### Control Circuit and Wiring Practice

The standard arrangement places the overload relay's normally closed contact (terminals 95-96 on IEC devices) in series with the contactor coil, so that a trip opens the coil circuit regardless of what the PLC is doing. The normally open auxiliary contact (97-98) reports the trip state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="11">
<text x="350" y="16" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Motor Power and Control Circuit (svg_diagram)</text>
<g fill="currentColor" text-anchor="middle">
<text x="60" y="38">L1</text>
<text x="90" y="38">L2</text>
<text x="120" y="38">L3</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="60" y1="44" x2="60" y2="70" />
<line x1="90" y1="44" x2="90" y2="70" />
<line x1="120" y1="44" x2="120" y2="70" />
<line x1="60" y1="100" x2="60" y2="140" />
<line x1="90" y1="100" x2="90" y2="140" />
<line x1="120" y1="100" x2="120" y2="140" />
<line x1="60" y1="170" x2="60" y2="210" />
<line x1="90" y1="170" x2="90" y2="210" />
<line x1="120" y1="170" x2="120" y2="210" />
<line x1="60" y1="240" x2="60" y2="280" />
<line x1="90" y1="240" x2="90" y2="280" />
<line x1="120" y1="240" x2="120" y2="280" />
<rect x="40" y="70" width="100" height="30" />
<rect x="40" y="140" width="100" height="30" />
<rect x="40" y="210" width="100" height="30" />
<rect x="40" y="280" width="100" height="60" />
</g>
<g fill="currentColor">
<text x="90" y="89" text-anchor="middle">Q1</text>
<text x="90" y="159" text-anchor="middle">K1</text>
<text x="90" y="229" text-anchor="middle">F2</text>
<text x="90" y="314" text-anchor="middle">M 3~</text>
<text x="150" y="89">Short-circuit device</text>
<text x="150" y="159">Contactor</text>
<text x="150" y="229">Overload relay</text>
<text x="150" y="314">Motor</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="300" y1="44" x2="300" y2="340" />
<line x1="640" y1="44" x2="640" y2="340" />
<line x1="300" y1="100" x2="340" y2="100" />
<line x1="380" y1="100" x2="430" y2="100" />
<line x1="470" y1="100" x2="520" y2="100" />
<line x1="560" y1="100" x2="590" y2="100" />
<line x1="630" y1="100" x2="640" y2="100" />
<polyline points="420,100 420,150 430,150" />
<polyline points="470,150 480,150 480,100" />
<rect x="340" y="88" width="40" height="24" />
<rect x="430" y="88" width="40" height="24" />
<rect x="520" y="88" width="40" height="24" />
<rect x="430" y="138" width="40" height="24" />
<circle cx="610" cy="100" r="20" />
<line x1="300" y1="230" x2="400" y2="230" />
<rect x="400" y="218" width="40" height="24" />
<line x1="440" y1="230" x2="560" y2="230" />
<rect x="560" y="216" width="70" height="28" />
<line x1="630" y1="230" x2="640" y2="230" />
<line x1="300" y1="310" x2="400" y2="310" />
<rect x="400" y="298" width="40" height="24" />
<line x1="440" y1="310" x2="560" y2="310" />
<rect x="560" y="296" width="70" height="28" />
<line x1="630" y1="310" x2="640" y2="310" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="300" y="36">L1 control</text>
<text x="640" y="36">L2 / N</text>
<text x="360" y="80">S1 Stop NC</text>
<text x="450" y="80">S2 Start NO</text>
<text x="540" y="80">F2 95-96 NC</text>
<text x="610" y="70">K1 coil</text>
<text x="450" y="182">K1 13-14 seal-in</text>
<text x="420" y="212">F2 97-98 NO</text>
<text x="595" y="234">PLC DI</text>
<text x="500" y="252">Overload trip status to PLC</text>
<text x="420" y="292">K1 53-54 NO</text>
<text x="595" y="314">PLC DI</text>
<text x="500" y="332">Contactor feedback to PLC</text>
<text x="350" y="366">The overload NC contact stays in the hardwired coil circuit; the PLC only monitors.</text>
</g>
</svg>

**Wiring good practice**

- Keep the 95-96 contact in the coil circuit even when a PLC output drives the contactor. If the PLC is used to energise the coil, wire the 95-96 contact in series with the coil (or its interposing relay) so that the trip acts independently of PLC software.
- For PLC monitoring, either wire 97-98 (NO, closes on trip) or an additional NC contact (open on trip). The NC "healthy" scheme (1 = OK) also detects a broken wire, which makes it fail-safe.
- Use a separate auxiliary contact (for example 53-54 on the contactor) for run feedback.
- Tighten power and control terminals to the manufacturer's torque values. Loose terminations are a common cause of heating and unbalance.
- Use the manufacturer's recommended conductor size and type at the relay terminals, since conductor heat conduction affects bimetallic relay behaviour.

---

### PLC Integration

#### Signals and Data

| Signal | Type | Description |
| --- | --- | --- |
| Overload healthy / tripped | Digital input | From 95-96 or 97-98 auxiliary contact |
| Contactor feedback | Digital input | Auxiliary contact on contactor |
| Thermistor relay status | Digital input | From thermistor relay output contact |
| Motor current | Analog input (4-20 mA) or fieldbus | From transducer or electronic overload |
| Winding / bearing temperature | Analog RTD input or fieldbus | Pt100 module or protection relay |
| Run command | Digital output | Drives contactor coil or interposing relay |
| Remote reset | Digital output | Energises reset coil of the relay where fitted |
| Fieldbus data | EtherNet/IP, PROFINET, Modbus TCP, IO-Link | Phase currents, % thermal capacity used, time to trip, time to reset, starts count, run hours, trip cause codes |

Examples of product families with fieldbus-capable overload or motor management functions include Rockwell E300, Siemens SIRIUS 3RB, Schneider TeSys T, and Eaton C441. [Availability, parameter names, and data maps vary by vendor and firmware.]

#### Event Sequence

```mermaid
flowchart TD
    A["Motor running"] --> B{"Current above Ie?"}
    B -- "No" --> A
    B -- "Yes" --> C["Winding heat accumulates (I squared t)"]
    C --> W{"Thermal capacity above warning level?"}
    W -- "Yes" --> W1["PLC raises pre-alarm"]
    W1 --> D
    W -- "No" --> D{"Thermal capacity used 100 percent or more?"}
    D -- "No" --> A
    D -- "Yes" --> E["Overload relay opens NC contact 95-96"]
    E --> F["Contactor coil de-energised, motor stops"]
    F --> G["PLC detects trip and latches fault"]
    G --> H["Cooling period, thermal capacity falls"]
    H --> I{"Cooled and cause cleared?"}
    I -- "No" --> H
    I -- "Yes" --> J["Operator reset, then new start command"]
    J --> A
```

#### Classic Ladder Rung

```text
|--[ OL_HEALTHY ]--[/ FAULT_ANY ]--[ START_PB ]--+--( RUN_CMD )
|                                                |
|--[ OL_HEALTHY ]--[/ FAULT_ANY ]--[ RUN_CMD ]---+
|--[ STOP_OK    ]------------------------------- (series with both branches)
```

This is a software seal-in. The hardwired circuit remains the primary trip path.

#### Structured Text Function Block

The following IEC 61131-3 function block adds a software thermal model, starts-per-hour limiting, minimum off-time, stall/long-start supervision, and contactor feedback supervision on top of the hardwired overload contact. It is a supplementary supervisory layer, not a certified replacement for a motor protection relay.

```iecst
FUNCTION_BLOCK FB_MotorProtect
VAR_INPUT
    i_xStartReq       : BOOL;           // Start request (rising edge starts the motor)
    i_xFaultReset     : BOOL;           // Operator reset (rising edge)
    i_xOLHealthy      : BOOL;           // TRUE = overload relay NC contact closed (no trip)
    i_xContactorFB    : BOOL;           // TRUE = contactor auxiliary contact closed
    i_rCurrent_A      : REAL;           // Average motor current (A)
    i_rIe_A           : REAL;           // Rated / setpoint current (A)
    i_rTripFactor     : REAL := 1.05;   // Thermal model trips at this multiple of Ie
    i_rTauHeat_s      : REAL := 325.0;  // Heating time constant (s)
    i_rTauCool_s      : REAL := 1200.0; // Cooling time constant, motor stopped (s)
    i_rWarnPct        : REAL := 85.0;   // Warning level (% thermal capacity used)
    i_rStartCostPct   : REAL := 30.0;   // Thermal capacity consumed by one start (%)
    i_rStallFactor    : REAL := 2.5;    // Current multiple that indicates a start or stall
    i_tMaxStartTime   : TIME := T#15S;  // Longest allowed time above the stall threshold
    i_tFeedbackTime   : TIME := T#2S;   // Contactor feedback supervision time
    i_tMinOffTime     : TIME := T#30S;  // Minimum off time before a restart
    i_iMaxStartsPerHr : INT  := 6;      // Maximum starts per hour
    i_rScan_s         : REAL := 0.1;    // Task cycle time (s)
END_VAR

VAR_OUTPUT
    o_xRunCmd         : BOOL;
    o_xStartPermit    : BOOL;
    o_xWarning        : BOOL;
    o_xFaultOL        : BOOL;   // Hardwired overload trip (latched)
    o_xFaultThermal   : BOOL;   // Software thermal model trip (latched)
    o_xFaultStall     : BOOL;   // Long start / stall (latched)
    o_xFaultFB        : BOOL;   // Contactor feedback mismatch (latched)
    o_xAnyFault       : BOOL;
    o_rTCU_Pct        : REAL;   // Thermal capacity used (%)
END_VAR

VAR RETAIN
    rTheta            : REAL := 0.0;  // Normalised thermal state (1.0 = steady state at Ie)
END_VAR

VAR
    rRatio            : REAL;
    rTarget           : REAL;
    rTau              : REAL;
    rStartBucket      : REAL := 0.0;  // Leaky bucket for starts per hour
    xRun              : BOOL;
    xStartsOK         : BOOL;
    xOffOK            : BOOL;
    fbReset           : R_TRIG;
    fbStartReq        : R_TRIG;
    fbRunEdge         : R_TRIG;
    tonFeedback       : TON;
    tonStall          : TON;
    tonOff            : TON;
END_VAR

// 1. Thermal model (Euler integration of d(theta)/dt = (m^2 - theta) / tau)
IF i_rIe_A > 0.0 THEN
    rRatio := i_rCurrent_A / i_rIe_A;
ELSE
    rRatio := 0.0;
END_IF;
rTarget := rRatio * rRatio;

IF i_xContactorFB THEN
    rTau := i_rTauHeat_s;
ELSE
    rTau := i_rTauCool_s;
END_IF;
IF rTau < i_rScan_s THEN
    rTau := i_rScan_s;
END_IF;

rTheta := rTheta + (rTarget - rTheta) * (i_rScan_s / rTau);
o_rTCU_Pct := 100.0 * rTheta / (i_rTripFactor * i_rTripFactor);

// 2. Supervision timers
tonStall(IN := i_xContactorFB AND (i_rCurrent_A > i_rStallFactor * i_rIe_A),
         PT := i_tMaxStartTime);
tonFeedback(IN := (xRun <> i_xContactorFB), PT := i_tFeedbackTime);
tonOff(IN := NOT i_xContactorFB, PT := i_tMinOffTime);
xOffOK := tonOff.Q;

// 3. Fault latching
IF NOT i_xOLHealthy THEN o_xFaultOL := TRUE; END_IF;
IF o_rTCU_Pct >= 100.0 THEN o_xFaultThermal := TRUE; END_IF;
IF tonStall.Q THEN o_xFaultStall := TRUE; END_IF;
IF tonFeedback.Q THEN o_xFaultFB := TRUE; END_IF;

// 4. Fault reset (rising edge, only when the cause has cleared)
fbReset(CLK := i_xFaultReset);
IF fbReset.Q THEN
    IF i_xOLHealthy THEN
        o_xFaultOL := FALSE;
    END_IF;
    IF (o_rTCU_Pct + i_rStartCostPct) < 100.0 THEN
        o_xFaultThermal := FALSE;
    END_IF;
    o_xFaultStall := FALSE;
    o_xFaultFB    := FALSE;
END_IF;
o_xAnyFault := o_xFaultOL OR o_xFaultThermal OR o_xFaultStall OR o_xFaultFB;

// 5. Starts-per-hour leaky bucket (drains at max/3600 per second)
rStartBucket := MAX(0.0, rStartBucket - (INT_TO_REAL(i_iMaxStartsPerHr) / 3600.0) * i_rScan_s);
xStartsOK := (rStartBucket + 1.0) <= INT_TO_REAL(i_iMaxStartsPerHr);

// 6. Start permission and run command (edge-triggered, no automatic restart after a fault)
o_xStartPermit := (NOT o_xAnyFault)
                  AND i_xOLHealthy
                  AND ((o_rTCU_Pct + i_rStartCostPct) < 100.0)
                  AND xStartsOK
                  AND xOffOK;

fbStartReq(CLK := i_xStartReq);
IF (NOT i_xStartReq) OR o_xAnyFault OR (NOT i_xOLHealthy) THEN
    xRun := FALSE;
ELSIF fbStartReq.Q AND o_xStartPermit THEN
    xRun := TRUE;
END_IF;

fbRunEdge(CLK := xRun);
IF fbRunEdge.Q THEN
    rStartBucket := rStartBucket + 1.0;
END_IF;

o_xRunCmd  := xRun;
o_xWarning := (o_rTCU_Pct >= i_rWarnPct);
END_FUNCTION_BLOCK
```

**Example**

Instantiation and use in a periodic task of 100 ms:

```iecst
VAR
    fbPump01      : FB_MotorProtect;
    xHmiStart     : BOOL;
    xHmiReset     : BOOL;
    xDI_OL_OK     : BOOL;   // %I0.0  overload NC contact: 1 = healthy
    xDI_K1_FB     : BOOL;   // %I0.1  contactor feedback
    rAI_Current_A : REAL;   // scaled analog input or fieldbus value
    xDO_K1        : BOOL;   // %Q0.0  contactor output
END_VAR

fbPump01(
    i_xStartReq     := xHmiStart,
    i_xFaultReset   := xHmiReset,
    i_xOLHealthy    := xDI_OL_OK,
    i_xContactorFB  := xDI_K1_FB,
    i_rCurrent_A    := rAI_Current_A,
    i_rIe_A         := 50.0,
    i_rScan_s       := 0.1
);

xDO_K1 := fbPump01.o_xRunCmd;
```

**Design notes**

- The thermal model state is declared `RETAIN` so that it survives a PLC power cycle. Cooling that occurs while the PLC is powered down is not modelled, so the retained value is conservative. [Retain behaviour is platform-dependent.]
- If measured current is unavailable (no CT, no transducer), this block cannot estimate heating. Use the relay's own thermal model and read its status over the fieldbus instead.
- The Euler step $\Delta t/\tau$ must be much smaller than 1. With $\Delta t = 0.1$ s and $\tau \ge 100$ s this holds comfortably.
- Parameter defaults here are illustrative and must be set from the motor and relay data.

#### Alarms and Diagnostics Worth Exposing to HMI/SCADA

- Overload tripped, thermal pre-alarm, thermal capacity used (%), time to trip, time to reset.
- Phase currents L1/L2/L3, average current as % of $I_e$, current unbalance %.
- Ground fault current, winding and bearing temperatures.
- Starts in last hour, total starts, run hours, last trip cause and timestamp.

---

### Commissioning, Testing, and Maintenance

1. **Verify nameplate data** against the relay setting, trip class, and the motor starting time.
2. **Inspect and torque terminals** to specification. Check for discolouration or heat damage.
3. **Test the trip mechanism** with the relay's test button and confirm the 95-96 contact opens and the PLC receives the trip status.
4. **Primary or secondary current injection** on electronic and bimetallic relays to confirm trip time at one or more multiples of the setting, comparing against the curve. Bimetallic relays tested hot trip faster than cold.
5. **Check phase-loss behaviour** by simulating an open phase (with proper lockout/tagout and a safe test method).
6. **Verify reset behaviour** (manual, auto, remote) and confirm that resetting does not start the machine.
7. **Measure running current** under real load on all three phases and compare to the relay setting. If current is consistently near or above the setting, investigate the mechanical load before raising the setting.
8. **Insulation resistance and winding resistance tests** on the motor as part of routine maintenance.
9. **Thermographic inspection** under load to find hot connections and unbalance.
10. **Record settings** and keep a revision-controlled record. Re-verify after any relay replacement or firmware update.

Perform all live-work tests only under the site's electrical safety procedures.

---

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Nuisance trips during start | Trip class too low, start time too long, relay set too low, low supply voltage | Measure start current and time, compare to class curve, check voltage at motor during start |
| Trips after running for some time | Real mechanical overload, high ambient, blocked ventilation, unbalanced supply, worn bearings | Measure running current on each phase, check temperature, inspect fan and ducting |
| One phase current higher than others | Voltage unbalance, loose connection, winding fault | Measure line voltages, retorque terminals, perform winding resistance test |
| Relay will not reset | Not cooled (bimetal or alloy), reset mode set incorrectly, relay damaged | Wait for cooling time, check reset selector, check contact continuity |
| Motor burns out without trip | Setting too high, relay bypassed, wrong heater (melting alloy), CT ratio mismatch, single phasing without differential trip | Audit settings, inspect for jumpers, verify heater table, verify CT configuration |
| Trips only with VFD in operation | Harmonics heating a bimetal relay, relay not rated for drive output, low-speed overheating | Relocate or replace protection with drive-rated device, use PTC/RTD, enable speed-derated thermal model |
| PLC shows trip but relay is not tripped | Wiring fault, wrong contact (NO vs NC) used in logic, input filter or cable fault | Check contact wiring polarity, I/O LED, terminal continuity |
| PLC thermal model disagrees with relay | Different time constants, measurement scaling error, different trip factor | Compare model parameters, verify current scaling, treat relay as the authority |

---

### Best Practices and Common Mistakes

**Key Points**

- Keep the overload contact in the hardwired control circuit and monitor it from the PLC.
- Set overload relays from the nameplate, not from the supply or breaker rating.
- Choose the lowest trip class that tolerates the legitimate start.
- Do not raise a setting to cure nuisance trips before measuring current and investigating the mechanical load.
- Use direct temperature sensors for critical motors, motors on drives, motors with poor ventilation, and motors with frequent starts.
- Prefer manual reset on machinery where an unexpected restart is hazardous.
- Never bypass or jumper an overload contact for production reasons.
- Document settings and review them after any motor replacement, rewind, or process change (a rewound motor can have different thermal characteristics).
- Do not assume a PLC thermal model provides the same assurance as a tested, listed protection device.

---

### Standards and Reference Documents

- IEC 60947-4-1: contactors and motor starters, including overload relay trip classes and coordination types.
- IEC 60947-8: control units for built-in thermal protection (PTC thermistors).
- NEMA ICS 2: industrial control devices, controllers, and assemblies (overload relay classes).
- NEMA MG 1: motors and generators (service factor, unbalanced voltage derating).
- NFPA 70 (NEC) Article 430: motors, motor circuits, and controllers.
- NFPA 79 and IEC 60204-1: electrical equipment of industrial machinery.
- IEEE Std 3004.8: recommended practice for motor protection in industrial and commercial power systems.
- UL 508 and related product standards: industrial control equipment.

Edition, local amendments, and the authority having jurisdiction determine the binding requirements for a given installation.

---

**Conclusion**

Thermal overload protection translates sustained over-current into a heat estimate and removes the motor from service before insulation damage occurs. A sound design combines a correctly sized and classed overload device, coordinated short-circuit protection, supplementary functions for phase loss, unbalance, ground fault, stall, and starts, and direct temperature sensing where inferred heating is not enough. In PLC-based systems, keep the protective trip hardwired, monitor the relay state and analog or fieldbus diagnostics from the controller, and enforce restart discipline in software so that a trip is never followed by an unexpected automatic start.

**Related Topics**

- Motor Starter Types: DOL, Reversing, Star-Delta, and Autotransformer
- Soft Starter Configuration and Bypass Operation
- Variable Frequency Drive Motor Thermal Models and Low-Speed Derating
- Motor Control Centers (MCCs) and Intelligent Motor Control
- Short-Circuit Coordination and Selectivity Studies
- Ground Fault Protection and Core-Balance CT Selection
- RTD and Thermistor Input Modules for PLCs
- Fieldbus Integration of Electronic Overload Relays (EtherNet/IP, PROFINET, Modbus TCP, IO-Link)
- Condition Monitoring and Predictive Maintenance of Motors
- Safety Functions and Restart Prevention (NFPA 79, IEC 60204-1)