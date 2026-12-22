## Intrinsic Safety Fundamentals and the Entity Concept


### Overview and Scope

**Intrinsic safety (IS)** is a protection technique for electrical equipment in explosive atmospheres. It limits the electrical and thermal energy available in a circuit so that neither a spark nor a hot surface can ignite the surrounding flammable gas, vapor, or dust, in normal operation or under defined fault conditions. Its marking is **Ex i**.

The **entity concept** is the verification method used to decide whether an intrinsically safe field device, a cable, and an energy-limiting source (**associated apparatus**, such as a safety barrier or galvanic isolator) can be combined into a safe circuit. It compares the certified output parameters of the source with the certified input parameters of the field device and the cable. It is the foundation of most 4–20 mA/HART loop designs and underlies the later FISCO and FNICO models used for fieldbus.

**Key Points**

- IS makes safety a property of the circuit's energy rather than of an enclosure's strength. Live work on IS circuits is often permitted, subject to site procedures.
- The level of protection (ia, ib, ic) sets how many faults the circuit tolerates and thereby the zones where it may be used.
- The entity concept reduces to five inequalities on voltage, current, power, capacitance, and inductance.
- Cable capacitance and inductance count as part of the circuit and often limit the cable length.
- Zener barriers need a high-integrity IS earth, whereas galvanic isolators do not.
- Practical IS circuits are low-power, typically around 1 W or less [Inference], which suits instrumentation but not motors or heaters.
- Limits and rules in this material are indicative and edition-dependent. Always confirm against the applicable standard edition and the certificates of the actual products.

### Explosion Fundamentals and Ignition Energy

#### Conditions for an Explosion

An explosion requires fuel (gas, vapor, or dust) mixed with air within its flammable range between the **lower explosive limit (LEL)** and **upper explosive limit (UEL)**, plus an ignition source. Hazardous-area protection methods remove or control one or more of these elements. IS controls the ignition source in the electrical system.

#### Electrical Ignition Mechanisms

| Mechanism | Description | IS control |
| --- | --- | --- |
| Capacitive discharge | A charged capacitance discharges across a gap | Limit voltage and capacitance |
| Inductive break spark | A current-carrying inductance is interrupted and the collapsing field drives a spark | Limit current and inductance |
| Resistive (arc) spark | A circuit is made or broken at a contact while carrying current | Limit voltage and current |
| Hot surface | A component dissipating power raises its surface temperature above the ignition temperature | Limit power and assign a temperature class |

The energy stored in a capacitance or inductance is:

$$E_C = \frac{1}{2} C U^2$$



$$E_L = \frac{1}{2} L I^2$$

Whether a spark ignites a mixture depends on the discharge characteristics and the gas, not only on stored energy. For that reason the standards use experimentally derived **ignition curves** with a safety factor, rather than a single energy threshold.

#### Minimum Ignition Energy and Gas Groups

The **minimum ignition energy (MIE)** is the smallest spark energy that ignites the most easily ignited mixture of a gas with air. Gases are grouped by how easily they ignite, with a representative gas for each group.

| IEC group | Representative gas | Approx. MIE (source-dependent) | NEC Class I group | Ignition ease |
| --- | --- | --- | --- | --- |
| IIC | Hydrogen, acetylene | About 16–20 µJ | A (acetylene), B (hydrogen) | Most easily ignited |
| IIB | Ethylene | About 60–80 µJ | C | Intermediate |
| IIA | Propane | About 250 µJ | D | Hardest of the three |
| I | Methane (mining) | About 280 µJ | Not applicable | Underground mining |

Equipment certified for group IIC may be used with IIB and IIA gases. Equipment certified only for IIB or IIA must not be used with IIC gases. The permitted capacitance and inductance for a given source are largest for IIA, smaller for IIB, and smallest for IIC.

**Dust groups:** IIIA (combustible flyings), IIIB (non-conductive dust), IIIC (conductive dust). North American dust groups are E, F, and G under Class II.

#### Temperature Classes

| Class | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The maximum surface temperature of any component, at the stated maximum ambient temperature and under the permitted fault conditions, must stay below the ignition temperature of the gas. A T4-marked device is acceptable in atmospheres whose gas ignition temperature exceeds 135 °C.

### Principle of Intrinsic Safety

IS does not contain an explosion and does not exclude the atmosphere. It guarantees that the circuit cannot release enough energy to start one. It limits three quantities:

1. **Voltage** and **current**, which bound spark energy and arc energy.
2. **Stored energy**, in capacitors and inductors including those of the cable.
3. **Power**, which bounds surface heating.

Because the limit is in the circuit rather than the enclosure, IS apparatus can use lightweight housings, and wiring and calibration can often be done live.

#### Comparison with Other Protection Concepts

| Concept | Marking | Principle | Typical use |
| --- | --- | --- | --- |
| Intrinsic safety | Ex i | Energy limitation | Instrumentation, signaling, low-power field devices |
| Flameproof enclosure | Ex d | Contains an internal explosion and cools escaping gas | Motors, switchgear, lighting |
| Increased safety | Ex e | Eliminates sparks and hot surfaces by construction | Junction boxes, motors, terminals |
| Pressurization | Ex p | Keeps flammable gas out with overpressure | Large cabinets, analyzer houses |
| Encapsulation | Ex m | Embeds ignition-capable parts in resin | Small electronics |
| Non-sparking or type n | Ex n / Ex ec | Prevents ignition in normal operation | Zone 2 equipment |

IS is the only one of these that permits energized work in the field in many cases, and it is the usual concept for Zone 0 electrical equipment.

### Standards and Marking

| Standard | Scope |
| --- | --- |
| IEC 60079-0 | General requirements for explosive-atmosphere equipment |
| IEC 60079-10-1 | Classification of gas hazardous areas |
| IEC 60079-11 | Equipment protection by intrinsic safety "i" |
| IEC 60079-14 | Electrical installations design, selection, and erection |
| IEC 60079-17 | Inspection and maintenance of installations |
| IEC 60079-25 | Intrinsically safe electrical systems |
| IEC 60079-27 | FISCO and FNICO fieldbus concepts |
| ATEX Directive 2014/34/EU | European equipment requirements |
| IECEx scheme | International certification scheme |
| NEC Articles 500–505 | North American area classification and wiring methods |
| UL 913 / ANSI/ISA-60079-11 | North American IS requirements |

Standard edition numbers and clause numbering change over time, so verify against the edition cited in the certificate.

#### Marking Example

```text
Intrinsically safe apparatus:   Ex ia IIC T4 Ga
Associated apparatus (barrier): [Ex ia Ga] IIC
```

| Element | Meaning |
| --- | --- |
| Ex | Explosion-protected equipment |
| ia | Level of protection (two-fault tolerant) |
| IIC | Gas group the apparatus is certified for |
| T4 | Temperature class (135 °C maximum surface) |
| Ga | Equipment protection level for Zone 0 |
| Square brackets [ ] | Associated apparatus, which must be installed in the safe area (or in another protection concept's enclosure) |

A certificate number ending in **X** means special conditions of use apply and must be read and followed.

### Zones, Levels of Protection, and Equipment Categories

| Level of protection | Faults tolerated | EPL | ATEX category | Permitted zones |
| --- | --- | --- | --- | --- |
| ia | Two countable faults | Ga (gas), Da (dust), Ma (mining) | 1G / 1D | 0, 1, 2 |
| ib | One countable fault | Gb, Db, Mb | 2G / 2D | 1, 2 |
| ic | No fault (normal operation) | Gc, Dc | 3G / 3D | 2 |

**Zone definitions (gas):** Zone 0 means a flammable atmosphere is present continuously or for long periods. Zone 1 means it is likely in normal operation. Zone 2 means it is unlikely and, if it occurs, short-lived. North American Division 1 broadly corresponds to Zones 0 and 1, and Division 2 broadly to Zone 2, though the systems are not equivalent.

### Fault Counting and Safety Factors

#### Countable and Non-Countable Faults

IEC 60079-11 requires the designer to assume specified **countable faults**, which are faults of components that are not "infallible". An apparatus is evaluated in normal operation, with the number of countable faults assumed for its level of protection, and with the most onerous combination of those faults.

- A **non-countable fault** is one that cannot occur under the standard's rules, for example a failure of an infallible component or correctly specified spacing.
- Examples of **infallible components or assemblies** include certain transformers meeting construction rules, wound components with specified constructions, correctly rated resistors under defined conditions, and adequate segregation distances and encapsulation meeting the standard.

#### Safety Factors

IEC 60079-11 applies a safety factor to the ignition curves. As a general summary (confirm against the applicable edition):

| Level | Safety factor on voltage or current |
| --- | --- |
| ia | 1.5 in normal operation and with one fault, and 1.0 with two faults |
| ib | 1.5 in normal operation and with one fault |
| ic | Applied to normal operation only |

This is why the Uo and Io values on certificates sit comfortably below the raw ignition thresholds.

#### Spacing and Insulation

IS circuits rely on **segregation** between IS and non-IS circuits, and between separate IS circuits:

- Required clearances, creepage distances, and distances through insulation are defined in IEC 60079-11 by voltage.
- IS wiring must withstand a 500 V AC dielectric test to earth, which affects how surge protection and earthing components are selected.
- At terminals, a typical rule is at least 50 mm between bare conductors of IS and non-IS circuits, or a suitable partition, per IEC 60079-14.

### Energy-Limiting Components and Barrier Architectures

#### Zener Barrier (Shunt-Diode Safety Barrier)

A zener barrier is the classic passive energy limiter, placed in the safe area. Its main elements are:

1. **Fuse** that opens permanently if the zeners are forced to carry sustained overcurrent.
2. **Series resistor** that sets the maximum short-circuit current Io.
3. **Zener diodes** (commonly three redundant ones for ia) that clamp the voltage to Uo and divert excess current to the IS earth.

For a source with a series resistance $R$ and clamp voltage $U_z$:

$$I_o = \frac{U_z}{R}$$



$$P_o = \frac{U_o I_o}{4}\quad\text{(linear output characteristic)}$$

**Example:** A 28 V, 300 Ω barrier has $I_o = 28/300 \approx 93$ mA and $P_o \approx 28 \times 0.093 / 4 \approx 0.65$ W.

The barrier needs a high-integrity **IS earth**, because the zeners divert fault current into it. A typical requirement is a dedicated conductor (for example at least 4 mm² copper, or two independent 1.5 mm² conductors) with a resistance of 1 Ω or less to the plant equipotential bonding system. Confirm against IEC 60079-14 and the manufacturer's data.

A barrier that has operated, or whose fuse has blown, must be replaced, not repaired.

#### Galvanic Isolator

A galvanic isolator separates the safe-area and hazardous-area circuits with a transformer, optocoupler, or relay, and has its own energy-limiting output. It also usually conditions, powers, and re-transmits the signal.

| Property | Zener barrier | Galvanic isolator |
| --- | --- | --- |
| Isolation | None (shunt-diode, passes through) | Galvanic between the sides |
| IS earth required | Yes, 1 Ω or less | No |
| Series resistance | Significant (for example 300 Ω), reduces loop voltage | Typically much lower voltage drop |
| Supply | Passive, no extra supply | Needs a supply, often 24 V DC |
| Signal conditioning | None | Often provided (HART transparent, line fault detection) |
| Cost and size | Lower cost, compact | Higher cost, larger |
| Typical use | Simple loops where an IS earth is easy | Floating loops, difficult earthing, many channels |

#### Output Characteristics

| Characteristic | Behavior | Maximum power |
| --- | --- | --- |
| Linear (resistive) | Voltage falls linearly with current, as a resistor-limited source | $P_o = U_oI_o/4$ |
| Rectangular (electronically regulated) | Voltage held to the limit until the current limit is reached | Approaches $U_oI_o$ at the corner |
| Trapezoidal | Between the two | Stated on the certificate |

The certificate states Po. Do not recompute it from Uo and Io unless the output characteristic is known to be linear.

### Apparatus Categories

| Category | Definition | Examples | Requirements |
| --- | --- | --- | --- |
| Intrinsically safe apparatus | Apparatus in which all circuits are intrinsically safe | Transmitters, I/P converters, positioners | Certified, with entity input parameters (Ui, Ii, Pi, Ci, Li) |
| Associated apparatus | Apparatus with IS circuits but which also has non-IS circuits | Zener barriers, galvanic isolators, IS power supplies | Certified, installed outside the hazardous area, marked in square brackets |
| Simple apparatus | Components that neither generate nor store more than defined limits | Switches, junction boxes, resistors, thermocouples, RTDs, LEDs | Not required to be certified but must meet the simple-apparatus conditions |

**Simple apparatus** is generally accepted when it does not generate or store more than about 1.5 V, 100 mA, and 25 mW, or when it is a passive component whose stored energy is accounted for in the system calculation. The installer must assign a temperature class from the power involved. A common assignment is T4 at up to about 1.3 W at 40 °C ambient. Confirm the limits and the temperature rules in the applicable standard.

### The Entity Concept

#### Parameter Definitions

| Symbol (IEC) | North American name | Meaning | Belongs to |
| --- | --- | --- | --- |
| $U_o$ | $V_{oc}$ or $V_t$ | Maximum open-circuit voltage at the IS terminals | Source (associated apparatus) |
| $I_o$ | $I_{sc}$ or $I_t$ | Maximum short-circuit current | Source |
| $P_o$ | $P_o$ | Maximum power that can be taken from the source | Source |
| $C_o$ | $C_a$ | Maximum external capacitance permitted | Source |
| $L_o$ | $L_a$ | Maximum external inductance permitted | Source |
| $L_o/R_o$ | $L_a/R_a$ | Maximum permitted external inductance-to-resistance ratio | Source |
| $U_i$ | $V_{max}$ | Maximum voltage the IS apparatus can safely receive | Field device |
| $I_i$ | $I_{max}$ | Maximum current the IS apparatus can safely receive | Field device |
| $P_i$ | $P_i$ | Maximum power the IS apparatus can safely receive | Field device |
| $C_i$ | $C_i$ | Internal unprotected capacitance | Field device |
| $L_i$ | $L_i$ | Internal unprotected inductance | Field device |
| $U_m$ | $V_{max}$ (safe side) | Maximum non-IS voltage allowed at the safe-area terminals of associated apparatus, commonly 250 V | Source |

#### The Five Entity Rules

For a circuit to be intrinsically safe, all of the following must hold:

$$U_o \le U_i$$



$$I_o \le I_i$$



$$P_o \le P_i$$



$$C_o \ge \sum C_i + C_c$$



$$L_o \ge \sum L_i + L_c$$

where $C_c$ and $L_c$ are the total cable capacitance and inductance. The first three rules ensure the device can tolerate the worst-case energy the source can deliver. The last two ensure the total energy stored in the circuit's reactive elements stays within what the source's certification allows.

**Notes on applying the rules:**

1. **Every device must satisfy the first three rules individually.** Where several devices are connected, each must tolerate the source's Uo, Io, and Po.
2. **The reactive parameters add up.** Sum the Ci and Li of every device on the circuit, then add the cable.
3. **The gas group matters.** Use the Co and Lo values for the gas group of the area. If the certificate lists IIC, IIB, and IIA values, use the column for the most demanding group of the installation.
4. **Simple apparatus** has no Ui, Ii, Pi values to verify but its Ci and Li (if any) still count.
5. **The associated apparatus must be mounted in the safe area** (or protected by another concept).

#### Cable Parameters

Cable capacitance and inductance are distributed along the length:

$$C_c = c' \cdot \ell \qquad L_c = l' \cdot \ell$$

where $c'$ and $l'$ are per-unit-length values and $\ell$ is the length. Use the cable manufacturer's data when available. If not, IEC 60079-14 permits default values such as about 200 pF/m and 1 µH/m, and North American practice uses similar conservative values. Confirm the current figures in the applicable edition.

The **L/R method** may be used when the cable inductance would exceed Lo. If the lumped device inductance $\sum L_i$ is no more than about 1% of $L_o$, the cable may be accepted on the basis of its inductance-to-resistance ratio:

$$\frac{L_c}{R_c} \le \frac{L_o}{R_o}$$

#### Combined Lumped Capacitance and Inductance

When the device has both significant lumped capacitance and significant lumped inductance, the combination is more incendive than either alone. The standards then reduce the permitted values. A commonly applied rule is that if both $\sum C_i$ and $\sum L_i$ exceed about 1% of $C_o$ and $L_o$, the permitted capacitance is halved. The exact conditions and the reduction factor depend on the standard and its edition, so confirm in the applicable text.

#### Multiple Devices and Multiple Sources

- Devices connected in series or parallel on one circuit: sum Ci and Li, and check that the combined source current and voltage do not exceed any device's Ii and Ui.
- Several associated apparatus feeding one circuit: Uo, Io, and Po cannot simply be added. Combined parameters must be derived according to IEC 60079-14 and IEC 60079-25, or by the manufacturer's system certificate.
- A **system certificate** (or **system documentation**) covering a specific combination of apparatus and cable is a valid alternative to repeating the entity calculation.

#### Entity Concept, System Concept, and FISCO

| Aspect | Entity concept | Specific system certificate | FISCO / FNICO |
| --- | --- | --- | --- |
| Basis | Match certified parameters of independent products | Certification of a defined combination | Pre-defined rules for fieldbus segments |
| Flexibility | Mix products from any manufacturer | Limited to listed combination | Any FISCO-compliant devices and supply |
| Cable | Calculated using actual C and L | Specified in the certificate | Defined cable parameter ranges, length limits |
| Typical use | 4–20 mA/HART loops, discrete I/O | Packaged systems | FOUNDATION Fieldbus H1, PROFIBUS PA |
| Calculation effort | Per loop | Low | Low, rule-based |

(svg_diagram) of an entity-concept circuit:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 430" width="960" height="430" font-family="Arial, sans-serif" font-size="13">
<rect width="960" height="430" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Entity Concept: Associated Apparatus, Cable, and Field Device (svg_diagram)</text>
<rect x="10" y="45" width="440" height="290" fill="#eef5ff" stroke="#9bb4d9" stroke-width="1" />
<rect x="450" y="45" width="500" height="290" fill="#fff3e0" stroke="#e0b070" stroke-width="1" />
<text x="230" y="68" text-anchor="middle" font-weight="bold" fill="#1a3c6e">Safe area</text>
<text x="700" y="68" text-anchor="middle" font-weight="bold" fill="#8a4b00">Hazardous area (Zone 0, 1, or 2)</text>
<line x1="450" y1="45" x2="450" y2="335" stroke="#b71c1c" stroke-width="3" stroke-dasharray="10,6" />
<rect x="25" y="125" width="120" height="100" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="85" y="165" text-anchor="middle" fill="#111111">Control system</text>
<text x="85" y="183" text-anchor="middle" fill="#111111">I/O card, 24 V</text>
<line x1="145" y1="175" x2="200" y2="175" stroke="#333333" stroke-width="3" />
<rect x="200" y="115" width="190" height="120" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="295" y="145" text-anchor="middle" font-weight="bold" fill="#111111">Associated apparatus</text>
<text x="295" y="163" text-anchor="middle" fill="#111111">[Ex ia] barrier or isolator</text>
<text x="295" y="190" text-anchor="middle" fill="#111111">Uo, Io, Po</text>
<text x="295" y="208" text-anchor="middle" fill="#111111">Co, Lo (Lo/Ro)</text>
<line x1="390" y1="175" x2="700" y2="175" stroke="#1a56c4" stroke-width="5" />
<text x="545" y="155" text-anchor="middle" fill="#1a56c4">Cable: Cc, Lc, Rc</text>
<text x="545" y="200" text-anchor="middle" fill="#444444" font-size="12">crosses the zone boundary</text>
<rect x="700" y="115" width="200" height="120" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="800" y="145" text-anchor="middle" font-weight="bold" fill="#111111">IS field device</text>
<text x="800" y="163" text-anchor="middle" fill="#111111">Ex ia IIC T4 Ga</text>
<text x="800" y="190" text-anchor="middle" fill="#111111">Ui, Ii, Pi</text>
<text x="800" y="208" text-anchor="middle" fill="#111111">Ci, Li</text>
<line x1="295" y1="235" x2="295" y2="290" stroke="#2e7d32" stroke-width="3" />
<rect x="225" y="290" width="140" height="22" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="295" y="306" text-anchor="middle" fill="#111111">IS earth, 1 Ω or less</text>
<text x="295" y="328" text-anchor="middle" fill="#444444" font-size="11">(zener barrier only)</text>
<text x="480" y="365" text-anchor="middle" fill="#111111">Rules: Uo ≤ Ui, Io ≤ Ii, Po ≤ Pi</text>
<text x="480" y="385" text-anchor="middle" fill="#111111">Co ≥ ΣCi + Cc, Lo ≥ ΣLi + Lc</text>
<text x="480" y="410" text-anchor="middle" fill="#444444" font-size="12">Use the Co and Lo values for the gas group of the installation.</text>
</svg>

#### Verification Workflow

```mermaid
flowchart TD
    A["Classify area: zone, gas group, temperature class"] --> B["Select apparatus with suitable level of protection and group"]
    B --> C["Collect certified parameters: Uo, Io, Po, Co, Lo and Ui, Ii, Pi, Ci, Li"]
    C --> D{"Uo ≤ Ui and Io ≤ Ii and Po ≤ Pi?"}
    D -- No --> X["Select a different barrier, isolator, or device"]
    X --> B
    D -- Yes --> E["Determine cable Cc, Lc, and L/R from datasheet or defaults"]
    E --> F{"Co ≥ ΣCi + Cc and Lo ≥ ΣLi + Lc?"}
    F -- No --> Y["Shorten cable, change cable, or apply the L/R method"]
    Y --> E
    F -- Yes --> G{"Both ΣCi and ΣLi above 1 percent of Co and Lo?"}
    G -- Yes --> H["Apply the derating required by the standard"]
    H --> I{"Still within limits?"}
    I -- No --> Y
    I -- Yes --> J
    G -- No --> J{"Gas group and temperature class suitable for the area?"}
    J -- No --> X
    J -- Yes --> K["Check IS earth, segregation, labeling, and certificate X conditions"]
    K --> L["Document in the loop diagram and file certificates"]
```

### Worked Example: Loop Verification

**Example**

A 4–20 mA transmitter in a Zone 1 IIC area is powered through a zener barrier. All values are illustrative and must be replaced with certificate data in a real design.

| Item | Parameters |
| --- | --- |
| Barrier (linear output) | Uo = 28 V, Io = 93 mA, Po = Uo·Io/4 = 651 mW, Co = 83 nF, Lo = 4200 µH (IIC) |
| Transmitter | Ui = 30 V, Ii = 100 mA, Pi = 1000 mW, Ci = 5 nF, Li = 10 µH |
| Cable | 150 pF/m, 1 µH/m |

The script below applies the five entity rules, the 1% derating rule, and the maximum cable length.

```python
import operator

SRC = {"uo": 28.0, "io": 93.0, "co": 83.0, "lo": 4200.0}   # V, mA, nF, uH
SRC["po"] = SRC["uo"] * SRC["io"] / 4.0                      # mW, linear source

def verify(label, dev, length_m, c_nf_m=0.15, l_uh_m=1.0, src=SRC):
    derate = dev["ci"] > 0.01 * src["co"] and dev["li"] > 0.01 * src["lo"]
    co_eff = src["co"] * (0.5 if derate else 1.0)
    c_tot = dev["ci"] + c_nf_m * length_m
    l_tot = dev["li"] + l_uh_m * length_m
    checks = [
        ("Uo vs Ui", src["uo"], "<=", dev["ui"]),
        ("Io vs Ii", src["io"], "<=", dev["ii"]),
        ("Po vs Pi", src["po"], "<=", dev["pi"]),
        ("Co vs Ctot", co_eff, ">=", c_tot),
        ("Lo vs Ltot", src["lo"], ">=", l_tot),
    ]
    ops = {"<=": operator.le, ">=": operator.ge}
    print(f"{label} (derating {'applied' if derate else 'not applied'})")
    ok_all = True
    for name, a, op, b in checks:
        ok = ops[op](a, b)
        ok_all = ok_all and ok
        print(f"  {name:<10} {a:8.1f} {op} {b:8.1f}  {'PASS' if ok else 'FAIL'}")
    print(f"  Result: {'ACCEPTABLE' if ok_all else 'NOT ACCEPTABLE'}")
    c_max = (co_eff - dev["ci"]) / c_nf_m
    l_max = (src["lo"] - dev["li"]) / l_uh_m
    print(f"  Max cable length: {min(c_max, l_max):.0f} m")

xmtr = {"ui": 30.0, "ii": 100.0, "pi": 1000.0, "ci": 5.0, "li": 10.0}
xmtr_hi_l = dict(xmtr, li=60.0)

verify("Case A: 300 m cable", xmtr, 300)
verify("Case B: 600 m cable", xmtr, 600)
verify("Case C: 300 m cable, device Li = 60 uH", xmtr_hi_l, 300)
```

**Output**

```text
Case A: 300 m cable (derating not applied)
  Uo vs Ui       28.0 <=     30.0  PASS
  Io vs Ii       93.0 <=    100.0  PASS
  Po vs Pi      651.0 <=   1000.0  PASS
  Co vs Ctot     83.0 >=     50.0  PASS
  Lo vs Ltot   4200.0 >=    310.0  PASS
  Result: ACCEPTABLE
  Max cable length: 520 m
Case B: 600 m cable (derating not applied)
  Uo vs Ui       28.0 <=     30.0  PASS
  Io vs Ii       93.0 <=    100.0  PASS
  Po vs Pi      651.0 <=   1000.0  PASS
  Co vs Ctot     83.0 >=     95.0  FAIL
  Lo vs Ltot   4200.0 >=    610.0  PASS
  Result: NOT ACCEPTABLE
  Max cable length: 520 m
Case C: 300 m cable, device Li = 60 uH (derating applied)
  Uo vs Ui       28.0 <=     30.0  PASS
  Io vs Ii       93.0 <=    100.0  PASS
  Po vs Pi      651.0 <=   1000.0  PASS
  Co vs Ctot     41.5 >=     50.0  FAIL
  Lo vs Ltot   4200.0 >=    360.0  PASS
  Result: NOT ACCEPTABLE
  Max cable length: 243 m
```

**Conclusion** of the example:

- In Case A the loop is acceptable. The cable capacitance, not the inductance, limits the length to about 520 m.
- In Case B doubling the cable length makes the capacitance rule fail even though the inductance rule still passes.
- In Case C a device with higher internal inductance triggers the combined-reactance derating. The permitted capacitance halves and the same 300 m cable no longer qualifies.
- The derating logic shown is a simplified form of the standard's rule, so confirm the exact conditions in the applicable edition.

### Loop Voltage Budget Example

An IS barrier limits energy with a series resistance, which also reduces the voltage available to the field device. The terminal voltage at the transmitter is:

$$U_{xmtr} = U_{supply} - I\left(R_{barrier} + R_{cable} + R_{load}\right)$$

**Example**

- Supply: 24.0 V at the safe-area side
- Loop current at the alarm level: 20.5 mA
- Barrier end-to-end resistance: 340 Ω (including fuse and any tolerance)
- Cable: 300 m, copper conductors of 12.1 Ω/km each, loop resistance 7.26 Ω
- Load (receiver and HART resistor): 250 Ω

| Element | Voltage drop at 20.5 mA |
| --- | --- |
| Barrier | 340 Ω × 0.0205 A ≈ 6.97 V |
| Cable | 7.26 Ω × 0.0205 A ≈ 0.15 V |
| Load | 250 Ω × 0.0205 A ≈ 5.13 V |
| Total | ≈ 12.24 V |

$$U_{xmtr} \approx 24.0 - 12.24 = 11.76\ V$$

If the transmitter's minimum operating terminal voltage is 10.5 V (a typical figure, [Inference] model-dependent), the margin is about 1.3 V. A transmitter that needs 12 V or more would fail, and the remedies would be a galvanic isolator with lower voltage drop, a lower load resistance, or a higher supply voltage within the barrier's rated working voltage.

### Installation Requirements

| Topic | Requirement (summary of typical IEC 60079-14 practice) |
| --- | --- |
| IS earth for zener barriers | Dedicated, insulated conductor to the main equipotential bonding point, 1 Ω or less, adequate cross-section |
| Segregation | Keep IS and non-IS wiring separated, with at least 50 mm between bare conductors or an insulating or earthed partition |
| Identification | IS wiring and terminals commonly light blue where color coding is used, plus clear labeling |
| Cable | Conductor diameter and insulation adequate, insulation withstanding a 500 V AC test |
| Multicore cables | Rules depend on whether circuits are individually screened and on the cable type, so mixed IS and non-IS circuits need special care |
| Shield grounding | Commonly grounded at one point, to avoid ground loops and unintended currents, following the site's earthing policy |
| Equipotential bonding | Hazardous-area equipment and structure bonded to a common system |
| Enclosures and entries | Enclosure ingress protection adequate for the environment, with cable entries consistent with the certificate |
| Associated apparatus location | Safe area, or inside an enclosure with another protection concept |
| Surge protection | Use SPDs certified for IS circuits, with their Ci, Li, and 500 V isolation considered |
| Temperature | Operate within the ambient range on the certificate |

### Inspection, Maintenance, and Documentation

- **Initial and periodic inspection** follows IEC 60079-17. Check the marking, certificate conformity, installation against the loop diagram, IS earth integrity, segregation, cable condition, and absence of unauthorized modification.
- **IS earth resistance** should be re-measured periodically for zener barriers, since a degraded earth defeats the protection.
- **Modifications** to cable, devices, or barriers require re-verification of the entity rules and an updated record.
- **Repairs** of certified IS apparatus are restricted to the manufacturer or authorized repairers. Never repair a barrier or alter a certified component.
- **Documentation**: loop or system diagrams (control drawings in North American practice), entity parameter tables, certificates and their X conditions, cable data, and the area classification and equipment selection records.

### Common Errors

| Error | Consequence | Prevention |
| --- | --- | --- |
| Ignoring cable capacitance and inductance | Circuit exceeds Co or Lo, protection invalid | Include cable C and L in every loop calculation |
| Using Co and Lo for the wrong gas group | Unsafe parameters for IIC gas | Use the column for the most demanding group present |
| Treating Po as Uo·Io | Rejecting or misjudging a valid device | Use the certificate Po (Uo·Io/4 only for linear sources) |
| Forgetting the Ci and Li of every device | Underestimated reactive load | Sum the Ci and Li of all devices on the circuit |
| Poor or shared IS earth for zener barriers | Zener fault current cannot be diverted safely | Dedicated 1 Ω or less connection, checked periodically |
| Mixing IS and non-IS wiring in one terminal block without separation | Loss of segregation | 50 mm clearance or partition, blue marking |
| Installing associated apparatus in the hazardous area | Source may be unprotected | Mount in the safe area or in a suitable enclosure |
| Ignoring certificate X conditions | Unsafe use outside certified limits | Read and record the special conditions |
| Insufficient loop voltage through a high-resistance barrier | Transmitter drops out | Do a voltage budget, consider a galvanic isolator |
| Repairing or reusing a barrier after a fuse blown | Unknown degradation | Replace the barrier |
| Using unspecified cable parameters | Non-conservative length estimates | Use datasheet values or standard defaults |

### Conclusion

Intrinsic safety makes electrical circuits safe in explosive atmospheres by limiting voltage, current, power, and stored energy below the ignition thresholds of the gas group, with defined safety factors and fault assumptions. The level of protection (ia, ib, ic) determines the zones where apparatus may be used, and the gas group and temperature class must suit the area. The entity concept verifies a circuit by comparing the certified source parameters (Uo, Io, Po, Co, Lo) against the device parameters (Ui, Ii, Pi, Ci, Li) and the cable, using five inequalities. Cable capacitance often limits length, and combined lumped reactance can trigger derating. Sound installation, with proper IS earthing for zener barriers, segregation, and documentation, is as essential as the calculation. Rules and limits vary by standard edition and by product, so confirm all values against the certificates, datasheets, and the applicable standards.

### Related Topics

- IEC 60079-11 ignition curves, safety factors, and component ratings
- Hazardous-area classification: zones, divisions, and IEC 60079-10-1
- FISCO and FNICO intrinsic safety models for fieldbus (IEC 60079-27)
- High-energy trunk (Ex e) with Ex i spur architecture
- IEC 60079-25 intrinsically safe systems and system certificates
- Zener barrier and galvanic isolator selection, including HART transparency
- Ex d, Ex e, Ex p, Ex m, and Ex n protection concepts
- Dust explosion protection and Ex i for Zone 20/21/22
- Surge protection and equipotential bonding in hazardous areas
- IEC 60079-17 inspection and maintenance of IS installations
- Ethernet-APL and the 2-WISE intrinsic safety approach