## Loop Power and Intrinsic Safety Barriers


### Overview

**Loop power** is the practice of supplying a field instrument's operating energy through the same pair of conductors that carries its signal, most commonly a 4-20 mA current loop powered from a 24 VDC source. **Intrinsic safety (IS)** is a protection technique for hazardous areas in which the electrical and thermal energy available in a circuit is limited below the level that can ignite a specific flammable atmosphere, even under normal operation and under defined fault conditions.

The two topics meet at the **intrinsic safety barrier** (a Zener barrier) or **galvanic isolator** (an isolated IS interface). These devices sit between the safe area (control room, marshalling cabinet) and the hazardous area (field), supplying loop power to the field device while limiting voltage, current, and power delivered to the hazardous side. Because a loop-powered transmitter draws very little power, it is an ideal candidate for IS protection.

**Key Points**

- Intrinsic safety prevents ignition by limiting energy, rather than by containing an explosion (as flameproof enclosures do).
- The two main interface types are **Zener barriers** (passive, need a high-integrity safety earth) and **galvanic isolators** (isolated, no dedicated safety earth).
- Every IS loop must satisfy the **entity parameter** comparison between the interface, the field device, and the cable.
- Barriers and isolators add series resistance and voltage drop, which must be included in the loop power budget.
- IS loops are designed, documented, and verified as a system. The individual components are not "safe" in isolation.

---

### Part 1: Loop Power Fundamentals

#### Loop Power Supply Architecture

A loop-powered (two-wire) transmitter is connected in series with a DC supply and a receiver. The transmitter regulates total loop current to represent the measurement.

```mermaid
flowchart LR
    PS["24 V DC Supply"] --> TX["2-Wire Transmitter<br/>(regulates loop current)"]
    TX --> RX["Receiver / Sense Resistor"]
    RX --> PSN["Supply Return (0 V)"]
```

The transmitter's internal electronics must operate below the minimum loop current, so:

$$I_{loop} = I_{circuit} + I_{shunt}, \qquad I_{circuit} < I_{loop,min}$$

Power available to the device at the low end of the range is:

$$P_{avail,min} = V_{tx}\cdot I_{min}$$

At 12 V and 4 mA the device has 48 mW, which is why loop-powered devices use very low-power electronics.

#### Loop Voltage Budget

The supply must cover the transmitter's minimum operating voltage plus all series voltage drops:

$$V_{supply} \ge V_{tx,min} + I_{max}\cdot R_{loop}$$



$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

where $R_{loop}$ is the total of the receiver sense resistor, cable resistance, barrier or isolator resistance, and any indicators. Use $I_{max}$ of about 22 mA to allow for upscale alarm signaling (NAMUR NE43).

#### Loop Supply Types

| Supply type | Description | Notes |
| --- | --- | --- |
| Dedicated 24 VDC supply | Central supply feeding many loops | Common in panels. Needs fusing per loop or per group. |
| Active analog input channel | Module supplies loop power internally | Simplest wiring, and the module's internal drop is part of its spec. |
| Isolator with loop supply | Isolator or barrier powers the field device | Standard for IS loops. |
| Distributed supply with diode isolation | Redundant supplies via diode or-ing | Diode drops reduce available voltage. |

---

### Part 2: Principles of Intrinsic Safety

#### The Ignition Triangle and Energy Limiting

A flammable atmosphere ignites when fuel, oxidizer, and an ignition source of sufficient energy are present together. Intrinsic safety removes the electrical ignition source by limiting three quantities:

| Quantity | Ignition mechanism | Limiting method |
| --- | --- | --- |
| Voltage | Sparks across a gap, and energy stored in capacitance | Voltage limiting (Zener diodes) |
| Current | Sparks from interrupted current, and energy stored in inductance | Current limiting (resistors) |
| Power | Hot surfaces and heating of components | Power limiting and temperature classification |

The energy stored in reactive elements is:

$$E_C = \tfrac{1}{2} C V^2,\qquad E_L = \tfrac{1}{2} L I^2$$

The minimum ignition energy depends on the gas group. Hydrogen and acetylene (the most easily ignited group) need far less energy than methane or propane. [Unverified] Consult the applicable standard for the exact ignition curves and permitted values for each gas group.

#### Standards and Ratings

| Topic | Reference |
| --- | --- |
| General IS requirements | IEC 60079-11 (equipment protection by intrinsic safety "i") |
| Intrinsically safe systems | IEC 60079-25 |
| Installation in explosive atmospheres | IEC 60079-14 |
| North America | NEC Article 504 and 500 series, CEC Section 18, ANSI/UL 913, FM 3610 |
| Europe | ATEX Directive 2014/34/EU |
| International certification scheme | IECEx |

[Unverified] Standard numbers and current editions should be verified with the authority having jurisdiction, and local rules may differ.

#### Levels of Protection

IEC 60079-11 defines levels of protection based on the number of faults tolerated while the circuit remains safe:

| Level | Faults tolerated | Typical use |
| --- | --- | --- |
| **ia** | Two faults, plus safety factor of 1.5 | Zone 0 (and 1, 2). Continuous hazard. |
| **ib** | One fault, plus safety factor of 1.5 | Zone 1 (and 2). |
| **ic** | No faults, normal operation only | Zone 2. |

#### Hazardous Area Classification

| System | Classes |
| --- | --- |
| IEC / ATEX (gas) | Zone 0 (continuous or long periods), Zone 1 (likely in normal operation), Zone 2 (unlikely, short duration) |
| IEC / ATEX (dust) | Zone 20, 21, 22 |
| North America | Class I (gas), II (dust), III (fibers), Division 1 and 2, with Groups A to G |

Gas groups in the IEC system are IIA, IIB, and IIC, and IIC is the most demanding. Devices are also assigned a **temperature class** (T1 to T6), which limits the maximum surface temperature. T6 corresponds to 85 °C.

---

### Part 3: Zener Barriers

#### Circuit Principle

A Zener barrier is a passive network placed in the safe area. It has three protection elements:

1. **Fuse**: protects the Zener diodes by opening if the safe-area voltage exceeds their rating.
2. **Zener diodes** (usually two or three in parallel for redundancy): clamp the voltage delivered to the hazardous area.
3. **Current-limiting resistor**: limits the short-circuit current.

```mermaid
flowchart LR
    subgraph SAFE["Safe Area"]
        S["Supply (24 V)"]
    end
    subgraph BARRIER["Zener Barrier"]
        F["Fuse"] --> R["Current-limiting<br/>resistor"]
        Z["Zener diodes<br/>(voltage clamp)"]
    end
    subgraph HAZ["Hazardous Area"]
        T["Field device<br/>(certified IS)"]
    end
    S --> F
    R --> T
    F -.-> Z
    Z -.-> G["High-integrity<br/>safety earth"]
```

Under normal conditions the Zeners are not conducting. If a fault raises the safe-area voltage above the Zener voltage, the Zeners conduct and shunt the excess to earth, and the fuse blows if the fault persists. The current-limiting resistor keeps the current that can reach the hazardous area within the certified limit.

#### Barrier Output Parameters

A barrier is certified with maximum output values:

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Open-circuit voltage | $U_o$ (or $V_{oc}$) | Maximum voltage on the hazardous side |
| Short-circuit current | $I_o$ (or $I_{sc}$) | Maximum current on the hazardous side |
| Maximum power | $P_o$ | Maximum power transferable |
| Maximum external capacitance | $C_o$ | Maximum allowed cable plus device capacitance |
| Maximum external inductance | $L_o$ | Maximum allowed cable plus device inductance |

The short-circuit current is set by the resistor and the clamp voltage. For a resistor $R$ and a Zener clamp voltage $V_Z$:

$$I_o \approx \frac{V_Z}{R}$$

The maximum power delivered to a load by a linear source with open-circuit voltage $U_o$ and short-circuit current $I_o$ occurs at half the open-circuit voltage:

$$P_o = \frac{U_o\cdot I_o}{4}$$

**Worked example.** A barrier rated for $U_o = 28\ \text{V}$ and $I_o = 93\ \text{mA}$ has:

$$P_o = \frac{28 \times 0.093}{4} = 0.651\ \text{W}$$

The series resistance implied by these figures is $R \approx 28/0.093 \approx 301\ \Omega$, which is typical of a 28 V, 300 Ω barrier. [Inference] Actual barrier resistance must be taken from the datasheet, since the certified value includes tolerance.

#### The Safety Earth Requirement

A Zener barrier needs a **high-integrity earth connection**, commonly specified as a dedicated conductor with a resistance to the plant earth electrode below 1 Ω, and isolated from other equipment earthing. The barrier's protection depends on the Zeners being able to divert fault current to earth. A poor earth connection compromises the safety function. Follow the installation standard and the barrier's certificate for the exact requirement.

#### Advantages and Limitations of Zener Barriers

| Advantages | Limitations |
| --- | --- |
| Low cost | Needs a high-integrity safety earth |
| Small, simple, and passive | No galvanic isolation, so ground loops can occur |
| Fast, with negligible signal delay | Series resistance and voltage drop reduce loop compliance |
| Reliable and well understood | Fuse replacement means the barrier is often replaced entirely after a fault |
| No power supply needed for the barrier itself | Signal source and field device must share compatible grounding (typically the field device must be floating) |

---

### Part 4: Galvanic Isolators (Isolated IS Interfaces)

#### Circuit Principle

A galvanic isolator transfers the signal and power across an isolation barrier (transformer, optocoupler, or capacitive link), so the hazardous-area circuit is electrically separate from the safe-area circuit. The energy-limiting elements sit on the hazardous side and are protected from safe-area faults by the isolation itself.

```mermaid
flowchart LR
    subgraph SAFE["Safe Area"]
        S["24 V supply and<br/>control system"]
    end
    subgraph ISO["Galvanic Isolator"]
        A["Input stage"] --> B["Isolation<br/>(transformer / optical / capacitive)"]
        B --> C["Energy-limited<br/>output stage"]
    end
    subgraph HAZ["Hazardous Area"]
        T["Field device"]
    end
    S --> A
    C --> T
```

#### Common Types

| Type | Function |
| --- | --- |
| Transmitter power supply (loop-powered isolator) | Powers a 2-wire transmitter and passes the 4-20 mA signal to the control system |
| Isolating driver for I/P and positioners | Passes a controller output signal to a field actuator |
| Repeater power supply | Powers a 2-wire device and repeats the signal as an active or passive output |
| Temperature converter | Accepts thermocouple or RTD, isolates, and outputs 4-20 mA |
| Switch/proximity amplifier | Interfaces NAMUR-type proximity sensors and switches |
| Solenoid driver | Provides energy-limited output to solenoids and lamps |

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| No high-integrity safety earth needed | Higher cost than Zener barriers |
| Galvanic isolation removes ground loops | Needs a power supply (often 24 VDC) |
| Wider compatibility (grounded or floating field devices) | Some add slight signal delay |
| Often provides additional functions (HART pass-through, line fault detection, signal conversion) | HART transparency must be confirmed for the specific model |
| Lower voltage drop than many Zener barriers, so more loop compliance | Larger size and heat dissipation per channel |

#### Comparison of Zener Barriers and Galvanic Isolators

| Feature | Zener barrier | Galvanic isolator |
| --- | --- | --- |
| Isolation | None | Yes |
| Safety earth | Required (high integrity) | Not required |
| Power supply for the interface | None | Required |
| Cost per channel | Low | Higher |
| Loop voltage drop | Higher (resistor plus Zener margin) | Lower, and often lower than a Zener barrier at equal safety rating |
| Ground-loop immunity | Poor | Good |
| Signal conditioning | None | Optional (conversion, scaling, line fault detection) |
| Typical application | Simple, low-cost, floating loops | Complex installations, mixed grounding, smart devices |

---

### Part 5: The Entity Concept

The **entity concept** is the method of verifying that an IS loop is safe by comparing the certified parameters of each component. Three items are involved: the **associated apparatus** (the barrier or isolator, in the safe area), the **intrinsically safe apparatus** (the field device), and the **interconnecting cable**.

#### Parameters

| Item | Parameters |
| --- | --- |
| Associated apparatus (barrier / isolator) | Output: $U_o$, $I_o$, $P_o$, $C_o$, $L_o$ |
| Field device (IS apparatus) | Input: $U_i$, $I_i$, $P_i$, $C_i$, $L_i$ |
| Cable | $C_{cable}$, $L_{cable}$ (or $L/R$ ratio) |

#### Verification Conditions

All of the following must be satisfied:

$$U_o \le U_i,\qquad I_o \le I_i,\qquad P_o \le P_i$$



$$C_i + C_{cable} \le C_o,\qquad L_i + L_{cable} \le L_o$$

If the field device has several IS apparatuses connected to one barrier (for example, several devices on a multi-drop or a shared cable), the capacitance and inductance of all devices and all cable add, and the current and power comparisons follow the rules of the system standard. [Unverified] Consult IEC 60079-25 and the barrier certificate for multi-device rules.

The cable parameters are usually taken as:

$$C_{cable} = c\cdot L,\qquad L_{cable} = l\cdot L$$

where $c$ is capacitance per unit length (for example 100 pF/m for a typical instrument cable), $l$ is inductance per unit length (for example 1 µH/m), and $L$ is the cable length. If the cable's parameters are not known, standards give default values (commonly 200 pF/m and 1 µH/m as conservative assumptions). [Unverified] Verify the default values in the applicable installation standard.

#### Maximum Cable Length

The permitted length is set by the tighter of the capacitance and inductance limits:

$$L_{max,C} = \frac{C_o - C_i}{c},\qquad L_{max,L} = \frac{L_o - L_i}{l}$$



$$L_{max} = \min\!\left(L_{max,C},\ L_{max,L}\right)$$

**Worked example.** A barrier has $C_o = 83\ \text{nF}$ and $L_o = 3.5\ \text{mH}$. The transmitter has $C_i = 5\ \text{nF}$ and $L_i = 10\ \mu\text{H}$. The cable has 200 pF/m and 1 µH/m.

$$L_{max,C} = \frac{83 - 5}{0.2}\ \text{m} = 390\ \text{m}$$



$$L_{max,L} = \frac{3500 - 10}{1}\ \text{m} = 3490\ \text{m}$$



$$L_{max} = 390\ \text{m}$$

The capacitance limit governs, so the cable can be at most 390 m.

**Example: entity parameter check in Python**

```python
def entity_check(barrier, device, cable_c_pf_per_m, cable_l_uh_per_m, length_m):
    c_cable_nf = cable_c_pf_per_m * length_m / 1000.0
    l_cable_uh = cable_l_uh_per_m * length_m
    checks = {
        "Uo <= Ui": barrier["Uo"] <= device["Ui"],
        "Io <= Ii": barrier["Io"] <= device["Ii"],
        "Po <= Pi": barrier["Po"] <= device["Pi"],
        "Ci + Ccable <= Co": device["Ci"] + c_cable_nf <= barrier["Co"],
        "Li + Lcable <= Lo": device["Li"] + l_cable_uh <= barrier["Lo"],
    }
    return c_cable_nf, l_cable_uh, checks

barrier = {"Uo": 28.0, "Io": 93.0, "Po": 0.65, "Co": 83.0, "Lo": 3500.0}   # V, mA, W, nF, uH
device  = {"Ui": 30.0, "Ii": 100.0, "Pi": 0.75, "Ci": 5.0, "Li": 10.0}     # V, mA, W, nF, uH

for length in (100, 390, 500):
    c, l, res = entity_check(barrier, device, 200, 1.0, length)
    print(f"{length:3d} m: Ccable={c:5.1f} nF, Lcable={l:5.0f} uH, all_ok={all(res.values())}")
```

**Output**



```
100 m: Ccable= 20.0 nF, Lcable=  100 uH, all_ok=True
390 m: Ccable= 78.0 nF, Lcable=  390 uH, all_ok=True
500 m: Ccable=100.0 nF, Lcable=  500 uH, all_ok=False
```

The 500 m run fails because the total capacitance (105 nF) exceeds $C_o$ of 83 nF. All values in this example are illustrative, and real designs must use the certified parameters on the equipment certificates.

---

### Part 6: Loop Budget with a Barrier or Isolator

A barrier adds series resistance and reduces the voltage available to the transmitter. The loop equation becomes:

$$V_{supply} \ge V_{tx,min} + I_{max}\cdot\left(R_{sense} + R_{cable} + R_{barrier}\right) + V_{barrier,fixed}$$

where $V_{barrier,fixed}$ represents any fixed voltage drop (such as the Zener margin or diode drops in an isolator).

**Worked example (Zener barrier).** A 24 V supply with -10% tolerance gives 21.6 V. A 300 Ω barrier is in series with a 250 Ω receiver and 5 Ω of cable. The transmitter needs at least 10.5 V. At 22 mA:

$$V_{tx} = 21.6 - 0.022\times(300 + 250 + 5) = 21.6 - 12.21 = 9.39\ \text{V}$$

This is below 10.5 V, so the loop does not work at worst-case conditions. Options: a supply of higher voltage (where the barrier's rated input voltage permits), a lower-resistance barrier or a galvanic isolator, a transmitter with lower minimum voltage, or a lower sense resistance.

**Example: comparing a Zener barrier and an isolator**

```python
def tx_voltage(v_supply, tol_pct, i_ma, r_list, v_fixed=0.0):
    v_low = v_supply * (1 - tol_pct / 100.0)
    return v_low - v_fixed - (i_ma / 1000.0) * sum(r_list)

# Zener barrier: 300 ohm, 250 ohm receiver, 5 ohm cable
v_zener = tx_voltage(24.0, 10.0, 22.0, [300, 250, 5])
# Isolator: 24 V supply on hazardous side modeled as ~ 17 V at the terminals
# for illustration, with a 20 mA-class drive and 250 ohm receiver on the safe side
v_iso = 17.0 - 0.022 * 5   # only cable resistance in hazardous-side loop
print(f"Zener barrier: transmitter sees {v_zener:.2f} V -> {'OK' if v_zener >= 10.5 else 'FAIL'}")
print(f"Isolator (illustrative): transmitter sees {v_iso:.2f} V -> {'OK' if v_iso >= 10.5 else 'FAIL'}")
```

**Output**



```
Zener barrier: transmitter sees 9.39 V -> FAIL
Isolator (illustrative): transmitter sees 16.89 V -> OK
```

The isolator figure is an illustrative model. It assumes the isolator regulates a fixed terminal voltage on the hazardous side and takes the receiver load on its safe-side output, so the receiver resistance does not appear in the hazardous-side loop. Actual isolator output characteristics vary by model, and the datasheet gives the available voltage as a function of current.

---

### Part 7: Selecting Barriers and Isolators

| Selection factor | Considerations |
| --- | --- |
| Hazardous-area classification | Zone or Division, gas group (IIA, IIB, IIC), and temperature class must be covered by the associated apparatus and field device certificates |
| Signal type | 4-20 mA transmitter, positioner or I/P output, thermocouple, RTD, switch, NAMUR sensor, solenoid, or fieldbus |
| Entity parameters | $U_o$, $I_o$, $P_o$, $C_o$, $L_o$ must satisfy the entity comparison with the field device and cable |
| Loop voltage budget | Verify the transmitter's minimum voltage at maximum current with worst-case supply |
| Grounding | Zener barrier needs a high-integrity earth. Isolated devices avoid this |
| HART | Confirm that the interface passes HART signals (transparent) and does not block the 1200 to 2200 Hz FSK band |
| Density and heat | Isolators dissipate heat and are wider per channel, so plan panel space and ventilation |
| Diagnostics | Line-fault detection, open and short-circuit monitoring, and fault relay outputs |
| Approvals | ATEX, IECEx, UL/FM, CSA, and any regional certificate needed |
| Maintenance | Availability of hot-swappable modules and terminal-mounted power rails |

#### Special Application Notes

- **NAMUR proximity sensors** are two-wire devices that change their current (typically about 1 mA when off and 3 mA or more when on, per the NAMUR standard EN 60947-5-6). They pair with switch amplifiers that also perform line-fault detection. [Unverified] Confirm the exact current thresholds against the standard and the amplifier datasheet.
- **Solenoids and positioners** need enough energy-limited power to actuate, so the certified output power must exceed what the device requires.
- **Fieldbus (FOUNDATION Fieldbus and PROFIBUS PA)** uses IS concepts such as FISCO and FNICO, which simplify entity calculations for multi-device segments. [Unverified] Verify the parameters and rules for each concept in the applicable standard.

---

### Part 8: Installation Practice

#### Segregation and Marking

- Keep IS wiring **separate** from non-IS wiring, following the installation standard's rules for spacing, separate trunking, or physical barriers, so that a fault in non-IS wiring cannot inject energy into an IS circuit.
- Identify IS cables, terminals, and enclosures, and the standard commonly uses **light blue** as the identifying color for IS wiring and terminals. [Unverified] Confirm the color requirement with the local code.
- Provide clear labeling of barriers, isolators, and IS junction boxes.
- Maintain the specified clearances between IS and non-IS terminals within the same enclosure.

#### Cabling

- Use cable whose capacitance and inductance are known and meet the entity limits.
- Twisted shielded pair is normal practice. The shield's grounding follows the installation documents, since IS systems often prescribe a specific method (for example, grounding at a single point in the safe area, with the shield insulated in the hazardous area).
- Keep cable lengths within the calculated maximum.

#### Grounding of Zener Barriers

- Provide a dedicated safety earth bar connected to the plant earth electrode through a conductor of the specified cross-section, and keep it separate from instrument signal ground and power ground where the documentation requires it.
- Verify the earth resistance and record it at commissioning, and re-test periodically.
- Never share the IS earth conductor with high-current equipment.

#### Field Device Installation

- Verify that the field device carries a certificate and marking that match the zone, gas group, and temperature class.
- Confirm that any additional protection (for example the enclosure ingress rating) is appropriate to the environment.
- Do not replace or modify certified devices without a re-evaluation of the certification.

#### Documentation

An IS installation is normally supported by a **system description** or **loop drawing** for each loop, listing the associated apparatus, the field device, entity parameters, cable data, and the calculation showing the entity conditions are met. Maintain this documentation for the life of the installation and update it when any component is changed.

---

### Part 9: Testing, Inspection, and Maintenance

#### Live Work in Hazardous Areas

Work on IS circuits in a hazardous area is subject to permit-to-work rules. IS circuits are often permitted to be worked on live, but only with **certified test equipment** (IS-rated multimeters, loop calibrators) and following the site's procedures. Standard multimeters and calibrators are not IS-approved and could introduce energy beyond the limits.

#### Periodic Inspection

| Item | Check |
| --- | --- |
| Barrier and isolator condition | No damage, correct mounting, no discoloration or corrosion |
| Certification and labeling | Labels present and legible, and the installed device matches the documentation |
| Earth connection (Zener barriers) | Resistance within limit, connections tight and corrosion free |
| Cable and terminals | No damage, correct segregation, correct color coding |
| Loop performance | Signal accuracy, terminal voltage at the transmitter, and comparison with commissioning values |
| Documentation | Loop drawings match the as-installed configuration |
| Modifications | Any change reviewed against the entity parameters |

#### Barrier Testing

- **Zener barriers** should be tested according to the manufacturer's procedure, which typically involves measuring the resistance across the barrier with the appropriate instrument, and, in some cases, using a special test set to verify the Zener and fuse condition. A barrier with a blown fuse must be replaced, not repaired, and the cause of the overvoltage investigated. [Unverified] Follow the manufacturer's test method exactly, since incorrect testing can damage the barrier.
- **Galvanic isolators** are usually verified by checking the input and output signal at known points and the status indicators, with an isolation test only where the manufacturer permits it.

---

### Part 10: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No loop current | Blown barrier fuse, open circuit, no supply, wrong polarity, isolator unpowered | Check supply voltage, barrier condition, continuity, and isolator power |
| Loop current low or transmitter dropping out near full scale | Insufficient loop voltage due to barrier resistance | Recalculate the loop budget, and measure the voltage at the transmitter terminals |
| Blown barrier fuse | Overvoltage or wiring fault on the safe side, reversed polarity, ground fault | Investigate the cause before replacing the barrier |
| Noisy or offset signal with a Zener barrier | Ground loop, poor safety earth, ground fault | Measure the earth resistance, check for multiple grounds |
| HART communication fails | Barrier or isolator blocking the FSK signal, loop resistance too low or too high | Confirm HART transparency, check the loop resistance |
| Isolator fault indication | Line fault detection (open or short circuit), or a power supply failure | Check field wiring and device, and check the isolator supply |
| Reading correct at one end but not the other | Voltage drop in the barrier, wrong scaling, or unexpected shunting | Measure at both ends and compare with the design values |
| Device works in the workshop but not in the field | Cable capacitance and resistance higher than assumed, or supply voltage drop | Measure the actual cable parameters and voltages |
| Nuisance trips of ground fault monitoring | Isolation degradation in wet conditions | Inspect junction boxes for moisture, and test the insulation with a suitable, IS-safe method |

---

### Part 11: Alternatives to Intrinsic Safety

Intrinsic safety is one of several protection concepts. Others may be more appropriate depending on power needs and site practice.

| Concept | Principle | Typical use |
| --- | --- | --- |
| Flameproof enclosure (Ex d) | Contains an internal explosion and prevents propagation | High-power devices, motors, four-wire instruments |
| Increased safety (Ex e) | Prevents sparks and hot surfaces through robust construction | Terminal boxes, lighting |
| Pressurization or purge (Ex p) | Keeps flammable gas out with protective gas | Analyzer houses, large enclosures |
| Encapsulation (Ex m) | Encloses ignition sources in resin | Small electronic components |
| Non-incendive or Type n (Ex nA/nC) | No ignition capability in normal operation | Zone 2, Division 2 |
| Intrinsic safety (Ex i) | Limits the energy available | Instrumentation, live maintenance possible |

A major advantage of intrinsic safety is that IS circuits can be maintained live without gas clearance certificates in many jurisdictions, when suitable tools and procedures are used. [Unverified] Confirm this allowance with the local regulations and the site's safety rules.

---

### Part 12: Design and Commissioning Checklist

1. Classify the hazardous area (zone or division, gas group, temperature class) and confirm the required equipment protection level.
2. Select certified IS field devices, and record their entity parameters ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$).
3. Choose Zener barriers or galvanic isolators according to grounding, isolation, HART, and density requirements.
4. Verify the entity conditions for every loop: $U_o \le U_i$, $I_o \le I_i$, $P_o \le P_i$, and the capacitance and inductance limits with the cable included.
5. Calculate the maximum cable length from the capacitance and inductance limits.
6. Verify the loop voltage budget at worst-case supply voltage and maximum current, including the barrier or isolator drop.
7. Provide a high-integrity safety earth for Zener barriers, and record the resistance.
8. Segregate and mark IS wiring, and maintain the required clearances.
9. Prepare loop drawings and a system description for every IS loop.
10. Commission with IS-approved test instruments, verify signal accuracy and fault behavior (open and short circuit, downscale and upscale alarm), and confirm HART communication where used.
11. Establish a periodic inspection and maintenance plan, and control any modification through a management-of-change process that re-checks entity parameters.

---

### Conclusion

Loop power lets a single twisted pair deliver both energy and measurement, and intrinsic safety makes that arrangement safe in hazardous areas by limiting the energy that can reach the field. Zener barriers provide a simple, low-cost, passive solution that depends on a high-integrity safety earth, while galvanic isolators provide isolation, easier grounding, and lower voltage drop at higher cost and with a power supply requirement. Whichever is chosen, safety rests on the entity concept: the certified parameters of the associated apparatus, the field device, and the cable must be compared and documented for every loop. Combining that verification with a realistic loop voltage budget, correct segregation and earthing, appropriate test equipment, and disciplined change control produces installations that are both functional and safe.

**Related Topics**

- IEC 60079 series: gas group, zone, and temperature class definitions
- FISCO and FNICO concepts for fieldbus in hazardous areas
- HART transparency in barriers and isolators
- NAMUR sensors and switch amplifiers
- Explosion-proof (Ex d) and increased safety (Ex e) protection concepts
- Safety earthing and equipotential bonding in hazardous areas
- Loop drawings, system descriptions, and management of change
- Two-wire, three-wire, and four-wire transmitter power requirements
- 4-20 mA current loops and NAMUR NE43 fault signaling