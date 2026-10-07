## Two-Wire, Three-Wire, and Four-Wire Transmitters


### Overview

A **transmitter** converts a sensor's raw signal (pressure, temperature, level, flow, pH, and so on) into a standardized signal, most commonly a 4-20 mA current, that can be carried over long cables to a controller. The **wire count** of a transmitter describes how many conductors connect it to the rest of the system and, more importantly, **how it receives its operating power** relative to how it sends its signal.

- A **two-wire** transmitter shares one pair of conductors for both power and signal (loop-powered).
- A **three-wire** transmitter has separate power conductors, but the signal current returns through the common power conductor.
- A **four-wire** transmitter has two conductors for power and two independent conductors for the signal output.

The correct choice depends on the transmitter's power demand, the required isolation, the control system's input type (active or passive), the hazardous-area requirements, and the installation cost.

**Key Points**

- Two-wire devices draw all their power from the loop, so they must operate on less than 4 mA at the low end of the signal range.
- Three-wire devices are simple but share a return conductor, so ground offsets and supply currents can affect the signal.
- Four-wire devices can consume far more power, and their outputs can be isolated from their supply.
- Whether an output is **active** (sources loop current) or **passive** (sinks loop current and needs an external loop supply) must be matched to the input it connects to.
- The wire count is counted by function (power plus signal), not by physical cores in the cable. A two-wire transmitter may use a two-core cable, while a four-wire device typically needs at least four cores.

---

### Part 1: Fundamentals of Loop Power

#### The 4 mA Constraint

A loop-powered device must operate its electronics from the current that flows in the signal loop itself. Since the lowest valid signal is 4 mA (0% of span), the entire device must run on a budget below 4 mA. The transmitter regulates the **total** loop current to represent the measurement, and any current not needed by its own electronics is bypassed through a controlled shunt path so that the sum equals the desired signal.

$$I_{loop} = I_{circuit} + I_{shunt}$$

The transmitter adjusts $I_{shunt}$ so that $I_{loop}$ equals the value corresponding to the measured variable, and $I_{circuit}$ must always be smaller than the minimum $I_{loop}$ (about 3.6 mA when downscale fault signaling is included, per the NAMUR NE43 convention).

#### Available Power

At the transmitter terminals, the available power at minimum signal current is:

$$P_{avail,min} = V_{tx}\cdot I_{min} = V_{tx} \times 0.004\ \text{A}$$

**Worked example.** With a terminal voltage of 12 V at 4 mA, the device has only 48 mW at the low end of the range. A device that needs more than this cannot be loop-powered and must use a separate supply (three-wire or four-wire).

| Topology | Power source | Typical power available to the device |
| --- | --- | --- |
| Two-wire | The loop | Tens of milliwatts |
| Three-wire | Separate supply conductor | Hundreds of milliwatts, up to a few watts |
| Four-wire | Separate supply | Watts to tens of watts (or more, including AC-powered units) |

[Inference] The figures above are indicative orders of magnitude. Actual limits depend on the specific transmitter, and the minimum terminal voltage, supply tolerance, and HART or diagnostic features all reduce the usable budget.

#### Compliance Voltage and Loop Budget

For any topology in which the loop supply drives the signal current, the loop must supply enough voltage for the transmitter's minimum operating voltage plus the drop across every series resistance:

$$V_{supply} \ge V_{tx,min} + I_{max}\cdot R_{loop}$$



$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

where $R_{loop}$ includes the receiver's sense resistor, cable resistance, barriers, isolators, and indicators. Use $I_{max}$ of 20 mA, or 21 to 22 mA if upscale alarm currents are possible.

**Worked example.** A 24 V supply, a transmitter minimum operating voltage of 10.5 V, and $I_{max} = 22$ mA:

$$R_{loop,max} = \frac{24 - 10.5}{0.022} \approx 614\ \Omega$$



---

### Part 2: Two-Wire (Loop-Powered) Transmitters

#### Operating Principle

The transmitter is connected in series with a DC power supply and a receiver. The same two conductors deliver power and carry the signal. Loop current flows from the supply positive terminal, through the transmitter, through the receiver's sense resistor, and back to the supply negative terminal.

```mermaid
flowchart LR
    PS["+24 V DC Supply"] --> TX["2-Wire Transmitter<br/>(regulates loop current)"]
    TX --> RX["Receiver<br/>(250 ohm sense resistor)"]
    RX --> PSN["Supply Return (0 V)"]
```

Internally, a typical two-wire transmitter contains:

| Block | Function |
| --- | --- |
| Sensor front end | Excites and measures the sensor |
| Microcontroller / ASIC | Linearization, damping, diagnostics, HART protocol |
| Voltage regulator | Derives a stable internal supply from the loop voltage |
| Current control stage (DAC plus output transistor) | Sets total loop current to represent the measurement |
| Reverse-polarity and surge protection | Protects against wiring faults and transients |

#### Advantages

- Only two conductors per instrument, minimizing cabling cost.
- Signal and power travel together, and the same pair can be used for HART digital communication.
- Low power consumption suits **intrinsically safe** installations, where energy in the field wiring must be limited.
- Simple wiring, and a single loop supply can feed several loops through separate channels.
- Live-zero fault detection (0 mA means a fault, not a valid reading).

#### Limitations

- Severe power limits: about 3.6 mA at minimum, which constrains sensor excitation, display backlights, radio modules, and processing.
- Loop compliance limits the maximum series resistance.
- Not suitable for high-power sensors (for example magnetic flowmeters with coil drive, or analyzers with heaters or pumps).

#### Typical Applications

Pressure, differential pressure, temperature (thermocouple and RTD head-mounted transmitters), basic level (hydrostatic, some radar and guided-wave radar devices), and valve positioner feedback.

#### Wiring Notes

- Polarity matters: the positive supply goes to the transmitter's positive terminal. Most devices tolerate reversed polarity without damage but will not operate.
- Ground the loop at a single point only.
- A **test jack** or diode across the transmitter terminals allows a meter to be connected without breaking the loop.

---

### Part 3: Three-Wire Transmitters

#### Operating Principle

Three conductors connect the transmitter: **supply positive (+V)**, **common (0 V)**, and **signal output**. The device is powered from +V and common, and the signal output sources (or in some designs sinks) a current or voltage relative to the common conductor. The common conductor therefore carries both the transmitter's supply current and the signal return current.

```mermaid
flowchart LR
    PS["+24 V DC Supply"] -- "+V" --> TX["3-Wire Transmitter"]
    TX -- "Signal (4-20 mA or 0-10 V)" --> RX["Receiver<br/>(sense resistor to common)"]
    PS -- "Common (0 V)" --> TX
    RX -- "Common (0 V)" --> PS
```

The same topology is widespread for sensors with voltage outputs (0-10 V, 1-5 V, 0.5-4.5 V ratiometric) and for sourcing current outputs.

#### The Shared Common Problem

Because the common wire carries both supply current $I_{supply}$ and signal return current $I_{sig}$, the voltage drop along the common conductor adds to the measured signal:

$$V_{error} = (I_{supply} + I_{sig})\cdot R_{common}$$

For a voltage signal this error adds directly to the reading. For a current signal, the error is smaller in effect because the receiver measures current, but the shared return still allows ground offsets and supply-current variations to disturb the measurement if the receiver is not properly isolated or referenced.

**Worked example.** A 0-10 V output sensor draws 25 mA of supply current, and the common conductor has 5 Ω of resistance:

$$V_{error} = 0.025 \times 5 = 0.125\ \text{V}$$

This is a 1.25% of span offset. The remedy is a dedicated signal return (sometimes marketed as a four-wire connection in sensors with a separate signal ground), a heavier conductor, or a differential input at the receiver.

#### Advantages

- More power available than a two-wire device, so features such as displays, relays, and higher sensor excitation are possible.
- Fewer conductors than a four-wire device.
- Simple and inexpensive, common in OEM and building-automation sensors.

#### Limitations

- Shared common conductor makes the signal susceptible to voltage drop and ground offsets.
- Typically **non-isolated**: supply and signal share a reference.
- Susceptible to ground loops when the sensor and receiver have different ground references.
- Less common in traditional process plants than two-wire and four-wire devices.

#### Typical Applications

Ratiometric and voltage-output pressure sensors, HVAC sensors (temperature, humidity, CO2), level and position sensors in machinery, and some older analyzers.

---

### Part 4: Four-Wire Transmitters

#### Operating Principle

Four conductors are used: two for **power** (AC line or DC supply) and two for the **signal output**. The power and signal circuits are separate, and the output stage can be galvanically isolated from the supply.

```mermaid
flowchart LR
    MAINS["Power Supply<br/>(24 VDC or 100-240 VAC)"] -- "2 wires: power" --> TX["4-Wire Transmitter"]
    TX -- "2 wires: 4-20 mA output" --> RX["Receiver / PLC Input"]
```

#### Active Versus Passive Output

The signal output of a four-wire transmitter takes one of two forms:

| Output type | Description | Loop supply | Connects to |
| --- | --- | --- | --- |
| **Active** (sourcing) | The transmitter generates loop power internally and drives current into the receiver | None needed | A passive (sinking) input, one that only measures current |
| **Passive** (sinking) | The transmitter behaves like a 2-wire device on its output pair and regulates current from an external loop supply | Required (24 VDC typical) | An active input or a loop supply plus a passive input |

Connecting an active output to an active input (both supply voltage), or a passive output to a passive input (neither supplies voltage), results in no current flow or a conflict. Check the datasheets of both devices before wiring.

| Output | Input | Result |
| --- | --- | --- |
| Active | Passive (measures only) | Works |
| Active | Active (supplies loop power) | Conflict: two supplies in series or opposition, possible damage or wrong reading |
| Passive | Active (supplies loop power) | Works |
| Passive | Passive (measures only) | No loop current unless an external supply is added |

[Unverified] Some devices are configurable for either mode by terminal selection or jumper, so consult the manufacturer's documentation.

#### Advantages

- High power availability, which supports analyzers, magnetic flowmeters, Coriolis meters, ultrasonic flowmeters, radar devices with high transmit power, heated sensors, and large displays.
- **Galvanic isolation** between power and signal is possible, which breaks ground loops and improves safety.
- Higher accuracy and richer features are possible because of the larger power budget.
- The signal loop is not constrained by the 4 mA operating budget.

#### Limitations

- More cabling and terminations, so higher installation cost.
- Requires a power source at the field location (mains or 24 VDC), which is harder in remote sites and hazardous areas.
- Mains-powered units introduce electrical safety requirements (protective earth, fusing, and enclosure ratings).
- Power supply failure and signal failure are independent, so a failed supply must be detected separately (a transmitter with no power may output 0 mA, which a live-zero input flags as a fault).

#### Typical Applications

Magnetic and Coriolis flowmeters, process analyzers (pH, conductivity, dissolved oxygen, gas), high-power radar and ultrasonic level devices, and some vibration monitors.

---

### Part 5: Comparison

| Feature | 2-wire | 3-wire | 4-wire |
| --- | --- | --- | --- |
| Conductors (power plus signal) | 2 | 3 | 4 |
| Power source | Loop | Separate supply | Separate supply |
| Available power | Very low (< about 4 mA budget) | Moderate | High |
| Isolation of output from supply | Not applicable (single loop) | Usually none | Often provided |
| Ground-loop sensitivity | Low with single-point ground | Higher (shared common) | Low when isolated |
| Wiring cost | Lowest | Low | Highest |
| Intrinsic safety suitability | Excellent | Limited | Limited (needs isolators and special design) |
| HART capability | Common | Possible | Possible |
| Typical measurands | Pressure, temperature, basic level | Voltage-output sensors, HVAC | Flow, analytical, high-power devices |
| Typical output | 4-20 mA | 4-20 mA, 0-10 V, ratiometric | 4-20 mA (active or passive), plus pulse and relay outputs |

---

### Part 6: Compatibility with Controller Inputs

The PLC or DCS analog input module determines what kind of transmitter can be connected directly.

| Input module type | What it does | Compatible transmitters |
| --- | --- | --- |
| **Passive (measure only)** | Presents a sense resistor and measures current, with no loop supply | Active-output 4-wire and 3-wire current sources, or 2-wire with an external loop supply |
| **Active (loop-supplying)** | Supplies loop power (typically about 24 V) and measures current | 2-wire loop-powered transmitters, passive-output 4-wire |
| **Universal/configurable** | Selectable by terminal or software | Either, depending on wiring and configuration |

```mermaid
flowchart TD
    A["What powers the transmitter?"] --> B{"Loop only?"}
    B -- "Yes (2-wire)" --> C["Needs a loop supply:<br/>active AI module, or external 24 V + passive AI"]
    B -- "No" --> D{"Output type?"}
    D -- "Active output" --> E["Passive (measure-only) AI module"]
    D -- "Passive output" --> F["Loop supply required:<br/>active AI or external 24 V"]
```

#### Wiring Examples

**2-wire transmitter to an active input channel:**



```
Transmitter (+)  ----> AI channel "+ (loop supply out)"
Transmitter (-)  ----> AI channel "signal in"
```

**2-wire transmitter to a passive input with an external supply:**



```
24 V (+) ---> Transmitter (+)
Transmitter (-) ---> AI channel (+)
AI channel (-) ---> 24 V (0 V)
```

**4-wire active-output transmitter to a passive input:**



```
Transmitter power terminals ---> mains or 24 VDC
Transmitter out (+) ---> AI channel (+)
Transmitter out (-) ---> AI channel (-)
```

Terminal labels differ between vendors, so confirm them in the manuals of both devices.

---

### Part 7: Power Budget Calculations

#### Two-Wire Design Margin

The transmitter's minimum terminal voltage requirement, the supply tolerance, and worst-case current together define whether a loop works.

**Example: loop budget calculator**

```python
def loop_ok(v_supply, v_supply_tol_pct, v_tx_min, i_max_ma, r_items_ohm):
    v_low = v_supply * (1 - v_supply_tol_pct / 100.0)
    r_total = sum(r_items_ohm)
    v_tx_at_max = v_low - (i_max_ma / 1000.0) * r_total
    return round(v_low, 2), round(r_total, 1), round(v_tx_at_max, 2), v_tx_at_max >= v_tx_min

# 24 V supply, -10% tolerance, transmitter min 10.5 V, 22 mA,
# 250 ohm receiver + 100 ohm barrier + 5 ohm cable
print(loop_ok(24.0, 10.0, 10.5, 22.0, [250, 100, 5]))
# Same loop with a 500 ohm receiver instead
print(loop_ok(24.0, 10.0, 10.5, 22.0, [500, 100, 5]))
```

**Output**



```
(21.6, 355.0, 13.79, True)
(21.6, 605.0, 8.29, False)
```

The second case leaves only 8.29 V at the transmitter terminals at maximum current, which is below the 10.5 V minimum. The loop would saturate or misbehave near full scale.

#### Two-Wire Available Current Budget

Sum the device's internal consumption at the minimum loop current and confirm it stays below the lower current limit:

$$I_{circuit,max} < I_{loop,min} - I_{margin}$$

For a device with a 3.5 mA internal consumption and a 3.6 mA downscale alarm current, the margin is only 0.1 mA, which illustrates why loop-powered designs are tightly constrained. [Inference] Real devices use very low-power processors, sensors, and display drivers for this reason.

#### Four-Wire Supply Sizing

For a supply feeding several four-wire devices:

$$P_{supply} \ge \frac{\sum P_{device}}{\eta}\times k_{margin}$$

where $\eta$ is the supply efficiency and $k_{margin}$ is a design factor (commonly 1.2 to 1.5). For example, three devices of 8 W each on a supply with 85% efficiency and a 1.25 margin need about $\frac{24}{0.85}\times 1.25 \approx 35\ \text{W}$.

---

### Part 8: Hazardous Areas and Intrinsic Safety

Intrinsic safety (IS) limits the electrical energy available in a hazardous location so that it cannot ignite a flammable atmosphere. Two-wire transmitters are especially suited to IS because their power comes from a limited loop.

| Component | Role |
| --- | --- |
| Zener barrier | Limits voltage and current, needs a high-integrity safety ground |
| Galvanic isolator (IS interface) | Provides isolation and energy limiting, with no separate safety ground |
| Certified transmitter | Rated with entity parameters ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$) |

**Entity concept checks.** The barrier's output parameters must not exceed the transmitter's input limits, and the cable's capacitance and inductance must not exceed the barrier's allowable values:

$$U_o \le U_i,\quad I_o \le I_i,\quad P_o \le P_i$$



$$C_i + C_{cable} \le C_o,\quad L_i + L_{cable} \le L_o$$

Four-wire devices with high power draw are generally not intrinsically safe. They are installed in **explosion-proof** or **flameproof** enclosures, or use other protection concepts such as increased safety or purge and pressurization. [Unverified] Confirm the applicable protection concept, marking, and installation rules with the local hazardous-area standards (for example the IEC 60079 series, or NEC and CEC in North America).

Barriers and isolators add series resistance and voltage drop, so include them in the loop budget.

---

### Part 9: HART and Digital Communication

HART (Highway Addressable Remote Transducer) superimposes a Bell 202 FSK signal (1200 Hz for a mark, 2200 Hz for a space, about ±0.5 mA) on the 4-20 mA current, so the analog value is preserved.

| Topology | HART considerations |
| --- | --- |
| 2-wire | Most common. A minimum loop resistance (commonly cited as about 230 to 250 Ω) is needed so the FSK signal produces a detectable voltage. |
| 3-wire | Possible, depending on the output stage and receiver configuration. |
| 4-wire | Possible. Passive outputs behave like 2-wire loops, while active outputs need the HART modem placed correctly (across a sense resistor in the loop). |

Avoid filters or isolators that block the 1200 to 2200 Hz band. In **multidrop** mode, each transmitter's loop current is fixed at 4 mA and several devices share one pair using digital addressing, which gives up the analog signal. [Unverified] Confirm HART physical layer limits in the protocol specification.

Newer devices may also offer wireless or Ethernet-based communication (such as WirelessHART, Bluetooth for configuration, or Ethernet-APL), but the wire-count concept still describes how the analog output and power are arranged.

---

### Part 10: Selection Guidelines

| Question | Guidance |
| --- | --- |
| How much power does the measurement need? | Low (sensor plus small electronics): two-wire. Moderate: three-wire. High (coils, heaters, pumps, transmit power): four-wire. |
| Is the area hazardous? | Prefer two-wire intrinsically safe devices where possible. |
| Is galvanic isolation required? | Use four-wire with isolated output, or add signal isolators. |
| Is the distance long? | Current signaling (two-wire or four-wire) tolerates long runs. Three-wire voltage outputs suit short runs. |
| What are the input module capabilities? | Match active and passive types before selecting devices. |
| Is mains power available at the point of measurement? | If not, favor loop-powered or battery and wireless options. |
| What is the installation cost? | Fewer conductors reduce cost, but the transmitter's price and required accuracy may dominate. |
| Is fault detection needed? | Choose live-zero 4-20 mA, and configure the failure direction (downscale or upscale). |
| Are diagnostics or digital data needed? | Choose HART or fieldbus-capable devices. |

**Decision aid:**

```mermaid
flowchart TD
    A["New measurement point"] --> B{"Power demand<br/>< about 40 mW at 4 mA?"}
    B -- "Yes" --> C["2-wire loop-powered<br/>(best for IS and simple wiring)"]
    B -- "No" --> D{"Isolation from supply<br/>or high power needed?"}
    D -- "Yes" --> E["4-wire<br/>(check active vs passive output)"]
    D -- "No" --> F["3-wire<br/>(short runs, watch the common)"]
```

---

### Part 11: Installation and Wiring Practice

- Use **twisted shielded pair** for the signal conductors. Ground the shield at one end only in most industrial practice, following the site standard.
- Ground the loop at a **single point** to avoid ground loops.
- Route signal cables away from AC power and VFD output cables. Keep the mains supply wiring of four-wire devices separated from signal wiring, in line with local electrical code.
- Use adequate conductor size for the supply of high-current devices, and check the voltage drop for 24 VDC supplies:

$$V_{drop} = I\cdot R_{cable} = I\cdot\rho\,\frac{2L}{A}$$

with copper $\rho \approx 0.0175\ \Omega\cdot\text{mm}^2/\text{m}$.

**Example: supply voltage drop for a remote 24 VDC four-wire device**

```python
def supply_drop(i_a, length_m, area_mm2, v_supply=24.0):
    r = 0.0175 * 2 * length_m / area_mm2
    v_drop = i_a * r
    return round(r, 3), round(v_drop, 3), round(v_supply - v_drop, 2)

# 0.5 A device, 150 m cable, 1.5 mm2 conductors
print(supply_drop(0.5, 150, 1.5))
# Same load with 0.75 mm2 conductors
print(supply_drop(0.5, 150, 0.75))
```

**Output**



```
(3.5, 1.75, 22.25)
(7.0, 3.5, 20.5)
```

The smaller conductor loses 3.5 V, so the device might drop out if its minimum supply is close to 20 V. Always compare against the device's minimum supply voltage at the worst-case supply tolerance.

- Fit surge protection on long outdoor runs.
- Label both ends of every conductor and record polarity.
- Keep terminal enclosures sealed against moisture. Moisture and corrosion create leakage paths that alter a two-wire loop's current.
- Provide test jacks or disconnect terminals for calibration access.

---

### Part 12: Testing and Troubleshooting

#### Measurement Techniques

| Measurement | How |
| --- | --- |
| Loop current (2-wire, or 4-wire output pair) | Meter in series (mA range) with the loop opened, or across a test diode or test jack |
| Terminal voltage at the transmitter | Voltmeter across the transmitter terminals under load |
| Supply voltage (3-wire and 4-wire) | Voltmeter at the transmitter's power terminals under operating load |
| Sense resistor voltage | Voltmeter across the receiver's resistor, converted with $I = V/R$ |

Do not connect a meter set to a current range across a voltage source, because the very low input resistance can blow the fuse or damage the supply.

#### Troubleshooting Table

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Loop current 0 mA (2-wire) | Open circuit, no supply, wrong active/passive matching, blown fuse | Check supply, continuity, polarity, and module type |
| Loop current 0 mA (4-wire) | Transmitter unpowered, output not enabled, active output to an active input | Check the power terminals, then the output configuration |
| Current stuck near 3.6 mA or below | Downscale alarm from a sensor fault or a device diagnostic | Read HART diagnostics, inspect the sensor |
| Current stuck at 21 mA or above | Upscale alarm or a fault | Read diagnostics, check for loop shorts |
| Current fixed and unresponsive | Fixed-current (loop test) mode or multidrop mode | Check HART status and exit test mode |
| Signal saturates near full scale | Insufficient compliance voltage (2-wire) | Recalculate the loop budget and measure the voltage at the transmitter |
| Offset on a 3-wire voltage output | Voltage drop in the shared common conductor | Measure common-wire voltage under load, use a dedicated return |
| Noisy signal | Poor shielding, ground loop, shared ground | Check the shield termination, cable routing, and grounding, add isolators |
| Works on the bench but not in the field | Voltage drop in long cables, wrong supply, ground offsets | Measure voltages at the field terminals under operating conditions |
| Two receivers give different readings | One input loads the loop, or a ground fault exists | Measure at both ends, check for multiple grounds |
| HART communication fails | Loop resistance too low, filter blocking the signal, wrong polarity | Check the resistance (about 230 to 250 Ω minimum), remove blocking devices |
| Device resets intermittently (4-wire) | Supply voltage sag, noisy supply | Measure the supply at the device under load |

---

### Part 13: Design and Commissioning Checklist

1. Determine the transmitter's power demand and choose the topology (two-wire, three-wire, or four-wire) accordingly.
2. Identify the output type (active or passive) and confirm compatibility with the input module.
3. For two-wire loops, compute the loop budget with worst-case supply voltage, maximum current, and all series resistances.
4. For three-wire devices, plan a low-resistance common conductor or a dedicated signal return, and consider a differential input.
5. For four-wire devices, size the power supply and cable for voltage drop and provide protective devices (fuses, breakers) and correct earthing.
6. Select intrinsic safety interfaces or protection concepts appropriate to the hazardous area classification.
7. Configure the failure direction (downscale or upscale) for the safe state of the process.
8. Plan grounding at a single point, shield termination, and cable segregation.
9. Perform loop checks at 0%, 50%, and 100% with a calibrator, and verify scaling at the control system.
10. Test fault behavior: open the loop, remove power (four-wire), and confirm that alarms and safe states operate.
11. Document polarity, tag numbers, terminals, ranges, and configuration, and keep calibration records.

---

### Conclusion

The wire count of a transmitter is a compact description of its power and signal architecture. Two-wire devices deliver power and signal on a single pair and are ideal for low-power measurements, long cable runs, and intrinsically safe installations, provided the loop budget and the 4 mA operating limit are respected. Three-wire devices provide more power at low cost but share a common conductor, so voltage drop and ground offsets must be managed. Four-wire devices separate power and signal entirely, supporting high-power instruments and isolated outputs at the price of more cabling and a local power source. Correct matching of active and passive outputs and inputs, a verified loop budget, sound grounding and shielding, and a deliberate failure-direction choice make each topology dependable in service.

**Related Topics**

- 4-20 mA current loop standard and NAMUR NE43 fault signaling
- Intrinsic safety, barriers, and galvanic isolators
- HART protocol and device configuration
- Active versus passive analog input and output modules
- Signal isolators and loop-powered converters
- Magnetic, Coriolis, and ultrasonic flowmeter power requirements
- Explosion-proof and other hazardous-area protection concepts
- Grounding, shielding, and surge protection for instrumentation cabling
- Wireless transmitters and energy-harvesting field devices