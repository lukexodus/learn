## FISCO and FNICO Models


### Overview and Scope

**FISCO** (Fieldbus Intrinsically Safe Concept) and **FNICO** (Fieldbus Non-Incendive Concept) are system-level safety models for fieldbus segments in explosive atmospheres. Both are defined in IEC 60079-27. They apply to the 31.25 kbit/s voltage-mode physical layer of IEC 61158-2 Type 1, which is the physical layer of FOUNDATION Fieldbus H1 and PROFIBUS PA. On this layer, power and Manchester-encoded data share one shielded twisted pair, one power supply feeds the whole segment, and the segment is terminated at both ends.

Two supporting concepts are used throughout:

- **Intrinsic safety (Ex i)** limits circuit energy so that no spark or hot surface can ignite a flammable atmosphere. The levels of protection are *ia* (two-fault tolerant, Zone 0 capable), *ib* (one fault, Zone 1) and *ic* (normal operation only, Zone 2).
- The **entity concept** verifies a circuit by comparing the certified output parameters of the source ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$) with the certified input parameters of the device ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$) and the cable.

FISCO and FNICO replace the per-segment entity calculation with a set of fixed rules for the supply, the field devices, the cable, and the terminators. Any component that complies with the rules can be combined with any other compliant component without a calculation.

**Key Points**

- FISCO is an Ex i model (levels ia and ib). It allows devices in Zone 0, 1 and 2, and permits live work on the segment under site rules.
- FNICO is a non-incendive model corresponding to Ex ic (EPL Gc). It is limited to Zone 2 and allows a higher supply voltage and more devices per segment.
- FISCO has exactly one active source, the FISCO power supply. All other equipment on the segment is passive.
- Field devices carry fixed minimum input ratings and maximum internal reactance, so the device capacitance and inductance need not be summed.
- The cable must have parameters inside defined ranges, and the total cable length (trunk plus spurs) and the spur length are capped.
- The segment's gas group is the lowest gas group of any component on it.
- All figures here are indicative. Limits depend on the standard edition and on the product certificates, so always confirm against both.

### Why FISCO Exists

#### The Entity Concept Applied to Fieldbus

For a single 4–20 mA loop, the entity concept works well. For a multi-drop fieldbus it becomes restrictive. A conventional entity supply states $C_o$ and $L_o$ for a lumped external load, and the verification is:

$$U_o \le U_i,\quad I_o \le I_i,\quad P_o \le P_i$$



$$C_o \ge \sum C_i + C_c,\quad L_o \ge \sum L_i + L_c$$

where $C_c$ and $L_c$ are the total cable capacitance and inductance. With many devices, each contributing $C_i$ and $L_i$, plus a long trunk, the sums quickly exceed what a supply certified for IIC allows. Segments then become short and carry few devices. Mixing devices from different manufacturers also requires a new calculation for every segment.

#### The FISCO Approach

The FISCO analysis treats the segment as a distributed circuit whose parameters are bounded:

1. The cable resistance, inductance and capacitance per unit length must fall within defined ranges.
2. The total cable length is limited.
3. Each field device has small, capped internal $C_i$ and $L_i$.
4. There is one source, so energy from several sources cannot add up.

With those bounds the worst-case ignition behavior is covered by the model itself, so the supply can be certified with higher power than an entity supply would allow. The $C_o$ and $L_o$ summation is replaced by compliance with the fixed rules.

### The FISCO Model

#### Rules for Each Component

| Component | FISCO requirement (indicative; confirm in IEC 60079-27 and the certificates) |
| --- | --- |
| FISCO power supply (associated apparatus) | Single active source in the segment. Output voltage $U_o \le 17.5$ V. Rectangular or trapezoidal output characteristic. $I_o$ and $P_o$ limited by gas group and $U_o$ |
| Field device | Certified for $U_i \ge 17.5$ V, $I_i \ge 380$ mA, $P_i \ge 5.32$ W. Internal $C_i \le 5$ nF and $L_i \le 10$ µH. Passive: it draws power and does not feed energy into the bus |
| Cable | Loop resistance $R'$ 15–150 Ω/km, inductance $L'$ 0.4–1.0 mH/km, capacitance $C'$ 45–200 nF/km |
| Terminators | Two, one at each trunk end. Resistance 90–100 Ω, capacitance up to 2.2 µF |
| Total cable length | Trunk plus all spurs. About 1000 m for IIC, and up to about 5000 m for IIB in the standard (edition-dependent), always subject to the fieldbus physical-layer limit |
| Spur length | About 60 m maximum in current editions. Earlier editions used a stricter value, so check the edition |
| Gas group | The segment is limited to the lowest group of any component (IIC, IIB or IIA) |

#### FISCO Supply Parameters

The FISCO power supply is the associated apparatus. It is installed in the safe area or in an enclosure with another protection concept, and is marked in square brackets, for example `[Ex ia Gb] IIC`.

- The standard sets $U_o \le 17.5$ V. Real supplies often operate at about 13.5 V under load, which leaves headroom for the transmitter-side voltage budget.
- The current limit depends on the gas group. IIB supplies can deliver considerably more current than IIC supplies. The exact limit tables are in IEC 60079-27 [Unverified: exact table values depend on edition].
- Typical product ratings are about 110 mA for IIC and about 230–250 mA for IIB, both at about 13.5 V. These are vendor-specific.
- Redundant supplies feeding one segment must be a certified redundant arrangement. Two independent FISCO supplies connected in parallel would create two sources and invalidate the FISCO assumptions.

The supply's power rating for a rectangular characteristic is approximately:

$$P_o \approx U_o \cdot I_o$$

This is the reason FISCO field devices are required to tolerate $P_i \ge 5.32$ W, which is far above what a single low-power device would need. Because $P_i$ covers the worst case, the device is compatible with any compliant supply.

#### Field Device Rules

A device certified as a **FISCO field device** carries the same Ex marking as any intrinsically safe apparatus, plus a statement that it complies with FISCO, for example:

```text
Ex ia IIC T4 Ga    FISCO field device
```

Additional device behaviors assumed by the model:

- The device does not supply energy to the cable while the segment is energized. Its quiescent leakage is very small, commonly cited as about 50 µA or less.
- Each device draws a basic current from the bus, typically 10–20 mA. The model relies on this current being drawn from the supply, not generated in the device.
- The device's internal $C_i$ and $L_i$ are low enough that the sum of all devices does not need to be calculated.

A device that is certified under the entity concept but not for FISCO can still be connected, provided the entity rules are satisfied against the supply's own $U_o$, $I_o$, $P_o$, $C_o$ and $L_o$, with the full cable and all devices counted. This usually restricts cable length and device count.

#### Cable Rules and Parameter Formulas

The line capacitance depends on how the shield is connected:

$$C' = C'_{L\text{-}L} + 0.5\,C'_{L\text{-}S}\quad\text{(both conductors floating relative to the shield)}$$



$$C' = C'_{L\text{-}L} + C'_{L\text{-}S}\quad\text{(shield connected to one conductor)}$$

where $C'_{L\text{-}L}$ is the capacitance between the two conductors and $C'_{L\text{-}S}$ is the capacitance between one conductor and the shield, both per unit length. Use the cable manufacturer's data. The standard Type A fieldbus cable, with about 44 Ω/km loop resistance, falls inside the FISCO ranges.

The total capacitance and inductance of the installed cable follow from the length:

$$C_c = C' \cdot \ell_{total},\qquad L_c = L' \cdot \ell_{total}$$

Under FISCO these totals are informational. The permitted values are controlled by the length cap and by the parameter ranges.

#### Terminators and Topology

- Exactly two terminators, one at each end of the trunk. Each is a resistor of 90–100 Ω in series with a capacitor of up to 2.2 µF. A terminator in the hazardous area is treated as simple apparatus within the FISCO rules.
- Supported topologies are bus with spurs, tree (chicken foot) and point-to-point, with the length caps applying to the sum of trunk and spurs.
- Terminators must not be placed on spurs. A switchable device terminator left ON creates a third terminator and lowers the signal amplitude.
- Fieldbus repeaters and couplers that regenerate the signal act as a new source for the downstream segment. They must be certified, and each side must be assessed on its own.

#### Shield and Earthing

- The shield is commonly connected to earth at a single point, usually at the supply end, and kept insulated from earth elsewhere.
- IEC 60079-14 permits additional capacitive earthing through certified capacitors with limited total capacitance (commonly cited as 10 nF or less, with a high voltage rating) [Inference: confirm the figure in the applicable edition].
- Intrinsically safe wiring must withstand a 500 V AC insulation test to earth. Surge protection devices connected line to earth must not break down below that level.
- Any surge protection device in a FISCO segment must be suitable for the circuit. Its $C_i$ and $L_i$ must be negligible or accounted for according to its certificate.

### FISCO Design Calculations

#### Gas Group and Segment Current

Take the gas group of the segment as the most restrictive of its components:

$$G_{segment} = \min(G_{supply},\ G_{dev,1},\ \dots,\ G_{dev,N})$$

with the order IIA < IIB < IIC in terms of ignition capability the equipment is certified for. A single device certified only for IIB limits the whole segment to IIB.

The supply current must cover all devices with spare capacity for future additions:

$$N_{max} = \left\lfloor \frac{(1 - m)\, I_{supply}}{I_{dev}} \right\rfloor$$

where $m$ is the reserve fraction (a design practice, often 15–25%, not a standard requirement).

| Segment type | Supply current (typical) | Reserve | Devices at 15 mA each |
| --- | --- | --- | --- |
| FISCO IIC | 110 mA | 15% | 6 |
| FISCO IIB | 240 mA | 15% | 13 |

Higher counts in IIB reflect the larger permitted supply current. Slow macrocycles and failure impact also limit practical device counts on FOUNDATION Fieldbus.

#### Voltage Drop

The device terminal voltage under worst-case conditions (all devices at the end of the trunk, high cable temperature, minimum supply voltage) is:

$$V_{dev} = V_{supply} - k_T R'\left(I_{total}\,\ell_{trunk} + I_{dev}\,\ell_{spur}\right)$$

with the copper temperature correction:

$$k_T = 1 + 0.00393\,(T - 20)$$

At 60 °C, $k_T \approx 1.157$. The result must remain at or above the 9 V minimum device voltage of IEC 61158-2, preferably with margin. Because FISCO supplies operate at only about 13.5 V, the voltage budget, not the safety rules, is often the practical limit on segment length and device count.

### FNICO

#### Concept

**FNICO** is the fieldbus version of the non-incendive concept. It corresponds to protection level **ic**, in which the circuit is evaluated in normal operation only and no countable fault is assumed. It belongs to Zone 2 (EPL Gc). This reduces the safety factors that apply, so a higher supply voltage and current are permitted than under FISCO.

| Item | FNICO (indicative; confirm in IEC 60079-27 and certificates) |
| --- | --- |
| Protection level | Ex ic |
| Zone | Zone 2 only |
| Supply marking | `[Ex ic Gc] IIC` or similar |
| Field device marking | `Ex ic IIC T4 Gc` plus an FNICO statement |
| Supply voltage | Higher than FISCO, with $U_o$ up to about 32 V |
| Supply current and power | Set by the standard and the certificate. Typically a larger segment current than a FISCO IIC supply at the same gas group [Inference] |
| Source count | One, as in FISCO |
| Cable | Same type of defined parameter ranges as FISCO |
| Terminators | Two, as in FISCO |
| Device internal reactance | Limited $C_i$ and $L_i$ by rule, so no summation is needed |

#### Practical Consequences

- A higher available voltage gives more voltage budget, so longer trunks and more devices per segment are possible than with a FISCO IIC supply.
- Because the model is based on normal operation only, **live work on an energized Ex ic circuit in the hazardous area is not generally permitted** unless the specific apparatus and site procedure allow it. Hot work and gas-free permits follow site rules.
- FNICO devices cannot be used in Zone 0 or Zone 1.
- Devices marked Ex ia and certified as FISCO can often operate on an FNICO supply only if the voltage and current ratings cover the supply. Check the certificate.
- In North American installations the equivalent practice is non-incendive field wiring for Division 2, with the specific listings and rules set by the authority having jurisdiction.

### Comparison of Fieldbus Safety Approaches

| Aspect | Entity concept | FISCO | FNICO | High-energy trunk with Ex i spurs |
| --- | --- | --- | --- | --- |
| Basis | Match certified parameters per segment | Predefined rules for segment | Predefined rules for segment | Ex e or non-IS trunk, field barriers on spurs |
| Protection level | ia, ib or ic | ia or ib | ic | Trunk Ex e or non-IS, spurs ia or ib |
| Zones for devices | 0, 1, 2 | 0, 1, 2 | 2 | 0, 1, 2 (spurs) |
| Calculation of $C_o$, $L_o$ | Required | Not required (rules instead) | Not required | Per spur, from the barrier certificate |
| Supply voltage | By barrier | $\le 17.5$ V | Higher, up to about 32 V | Trunk 24 V class |
| Typical devices per segment | Few | Roughly 6 (IIC) to 13 (IIB), supply-limited | More than FISCO | Many, limited by the supply and macrocycle |
| Live work in field | Typically allowed for ia and ib | Typically allowed | Generally not allowed | Allowed on Ex i spurs, subject to rules |
| Typical use | Single loops, mixed vendors | Ex i fieldbus segments | Zone 2 segments with many devices | Large zone 1 and 2 installations |

(svg_diagram) of a FISCO segment with its main limits:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 430" width="960" height="430" font-family="Arial, sans-serif" font-size="13">
<rect width="960" height="430" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">FISCO Segment: Source, Trunk, Spurs and Limits (svg_diagram)</text>
<rect x="10" y="45" width="290" height="275" fill="#eef5ff" stroke="#9bb4d9" stroke-width="1" />
<rect x="300" y="45" width="650" height="275" fill="#fff3e0" stroke="#e0b070" stroke-width="1" />
<text x="155" y="68" text-anchor="middle" font-weight="bold" fill="#1a3c6e">Safe area</text>
<text x="625" y="68" text-anchor="middle" font-weight="bold" fill="#8a4b00">Hazardous area (Zone 0, 1 or 2)</text>
<line x1="300" y1="45" x2="300" y2="320" stroke="#b71c1c" stroke-width="3" stroke-dasharray="10,6" />
<rect x="20" y="130" width="100" height="90" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="70" y="168" text-anchor="middle" fill="#111111">Host</text>
<text x="70" y="186" text-anchor="middle" fill="#111111">interface</text>
<line x1="120" y1="175" x2="150" y2="175" stroke="#333333" stroke-width="3" />
<rect x="150" y="105" width="145" height="140" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="222" y="135" text-anchor="middle" font-weight="bold" fill="#111111">FISCO supply</text>
<text x="222" y="153" text-anchor="middle" fill="#111111">[Ex ia] IIC</text>
<text x="222" y="175" text-anchor="middle" fill="#111111">Uo ≤ 17.5 V</text>
<text x="222" y="193" text-anchor="middle" fill="#111111">one active source</text>
<text x="222" y="215" text-anchor="middle" fill="#111111">terminator T1</text>
<line x1="295" y1="175" x2="860" y2="175" stroke="#1a56c4" stroke-width="5" />
<text x="580" y="155" text-anchor="middle" fill="#1a56c4">Trunk (shielded twisted pair, R' 15–150 Ω/km)</text>
<line x1="420" y1="175" x2="420" y2="250" stroke="#2e7d32" stroke-width="3" />
<rect x="385" y="250" width="70" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="420" y="275" text-anchor="middle" fill="#111111">Device 1</text>
<line x1="590" y1="175" x2="590" y2="250" stroke="#2e7d32" stroke-width="3" />
<rect x="555" y="250" width="70" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="590" y="275" text-anchor="middle" fill="#111111">Device 2</text>
<line x1="760" y1="175" x2="760" y2="250" stroke="#2e7d32" stroke-width="3" />
<rect x="725" y="250" width="70" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="760" y="275" text-anchor="middle" fill="#111111">Device 3</text>
<text x="432" y="215" fill="#2e7d32">spur ≤ 60 m</text>
<rect x="860" y="155" width="60" height="40" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="890" y="180" text-anchor="middle" fill="#111111">T2</text>
<text x="480" y="345" text-anchor="middle" fill="#111111">Total length (trunk + spurs): IIC about 1000 m, IIB up to about 5000 m in the standard</text>
<text x="480" y="365" text-anchor="middle" fill="#111111">Device: Ui ≥ 17.5 V, Ii ≥ 380 mA, Pi ≥ 5.32 W, Ci ≤ 5 nF, Li ≤ 10 µH</text>
<text x="480" y="385" text-anchor="middle" fill="#111111">Cable: L' 0.4–1.0 mH/km, C' 45–200 nF/km. Terminators: 90–100 Ω, ≤ 2.2 µF, exactly two</text>
<text x="480" y="410" text-anchor="middle" fill="#444444" font-size="12">Segment gas group = lowest group of any component. Limits are edition and certificate dependent.</text>
</svg>

### Selection and Verification Workflow

```mermaid
flowchart TD
    A["Classify area: zone, gas group, temperature class"] --> B{"Highest zone on the segment?"}
    B -- "Zone 0 or 1" --> C["Use FISCO supply and FISCO field devices"]
    B -- "Zone 2 only" --> D{"Need more devices or longer trunk than FISCO allows?"}
    D -- Yes --> E["Use FNICO supply and FNICO field devices"]
    D -- No --> C
    C --> F{"All devices certified FISCO?"}
    E --> G{"All devices certified FNICO?"}
    F -- No --> H["Assess non-FISCO devices with entity rules, or replace them"]
    G -- No --> H
    F -- Yes --> I["Set segment gas group to the lowest component group"]
    G -- Yes --> I
    H --> I
    I --> J{"Cable R', L', C' in range, total length and spurs within limits?"}
    J -- No --> K["Change cable, shorten runs, or split the segment"]
    K --> J
    J -- Yes --> L{"Exactly two terminators and one active source?"}
    L -- No --> M["Correct terminators or remove extra source"]
    M --> L
    L -- Yes --> N["Check current budget and worst-case device voltage"]
    N --> O{"Within supply current and at least 9 V at every device?"}
    O -- No --> P["Reduce devices or length, use IIB supply, or consider FNICO or high-energy trunk"]
    P --> J
    O -- Yes --> Q["Record certificates, X conditions, loop documentation"]
```

### Worked Example: FISCO Segment Check

**Example**

A Zone 1 IIC segment uses a 13.5 V, 110 mA FISCO supply (assumed to hold 13.5 V under load) and six FISCO field devices, each drawing 15 mA. The cable has 44 Ω/km loop resistance, 0.60 mH/km and 100 nF/km. The cable is at 60 °C. The script applies the main FISCO rules and the voltage budget. Case A is a compliant design. Case B introduces four deliberate errors: a device with excessive $C_i$, a longer trunk, a longer spur, and a third terminator.

```python
GROUP_RANK = {"IIA": 0, "IIB": 1, "IIC": 2}
LEN_MAX_M = {"IIA": 5000.0, "IIB": 5000.0, "IIC": 1000.0}
SPUR_MAX_M = 60.0
ALPHA = 0.00393


def make_devices(n=6):
    return [{"tag": f"TT-10{i + 1}", "ui": 17.5, "ii": 380.0, "pi": 5320.0,
             "ci": 5.0, "li": 10.0, "group": "IIC", "i_ma": 15.0}
            for i in range(n)]


def check_fisco(label, sup, devs, cable, trunk_m, spurs_m, terms, t_c=60.0):
    n_term, term_r, term_c_uf = terms
    group = min([sup["group"]] + [d["group"] for d in devs], key=GROUP_RANK.get)
    total_m = trunk_m + sum(spurs_m)
    fails = 0
    print(f"{label} (segment gas group {group})")

    def chk(name, ok, detail):
        nonlocal fails
        fails += 0 if ok else 1
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {detail}")

    chk("Supply Uo <= 17.5 V", sup["uo"] <= 17.5, f"{sup['uo']:.1f} V")

    bad = [d["tag"] for d in devs
           if not (sup["uo"] <= d["ui"] and sup["io"] <= d["ii"]
                   and sup["po"] <= d["pi"])]
    chk("Device Ui/Ii/Pi cover supply Uo/Io/Po", not bad,
        "all devices OK" if not bad else "fails: " + ", ".join(bad))

    bad = [d["tag"] for d in devs if not (d["ci"] <= 5.0 and d["li"] <= 10.0)]
    chk("Device Ci <= 5 nF and Li <= 10 uH", not bad,
        "all devices OK" if not bad else "fails: " + ", ".join(bad))

    r, l, c = cable["r"], cable["l"], cable["c"]
    chk("Cable R'/L'/C' in FISCO ranges",
        15.0 <= r <= 150.0 and 0.4 <= l <= 1.0 and 45.0 <= c <= 200.0,
        f"{r:.0f} ohm/km, {l:.2f} mH/km, {c:.0f} nF/km")

    chk(f"Total length <= {LEN_MAX_M[group]:.0f} m ({group})",
        total_m <= LEN_MAX_M[group], f"{total_m:.0f} m")
    chk(f"Each spur <= {SPUR_MAX_M:.0f} m", max(spurs_m) <= SPUR_MAX_M,
        f"longest {max(spurs_m):.0f} m")
    chk("Two terminators, 90-100 ohm, <= 2.2 uF",
        n_term == 2 and 90.0 <= term_r <= 100.0 and term_c_uf <= 2.2,
        f"{n_term} x {term_r:.0f} ohm / {term_c_uf:.1f} uF")

    i_tot_ma = sum(d["i_ma"] for d in devs)
    chk("Device current with >= 15% spare", i_tot_ma <= 0.85 * sup["io"],
        f"{i_tot_ma:.0f} mA of {sup['io']:.0f} mA")

    k = 1.0 + ALPHA * (t_c - 20.0)
    i_max_ma = max(d["i_ma"] for d in devs)
    drop = k * r * (i_tot_ma * trunk_m + i_max_ma * max(spurs_m)) / 1e6
    v_dev = sup["v_load"] - drop
    chk("Worst-case device voltage >= 9 V", v_dev >= 9.0,
        f"{v_dev:.2f} V (drop {drop:.2f} V)")

    print(f"  Result: {'FISCO-COMPLIANT' if fails == 0 else 'NOT FISCO-COMPLIANT'}")
    print(f"  Info: cable C = {c * total_m / 1000.0:.1f} nF, "
          f"L = {l * total_m:.0f} uH (informational under FISCO)")


sup = {"uo": 13.5, "io": 110.0, "group": "IIC", "v_load": 13.5}
sup["po"] = sup["uo"] * sup["io"]          # mW, rectangular characteristic
cable = {"r": 44.0, "l": 0.60, "c": 100.0}

check_fisco("Case A: compliant segment", sup, make_devices(), cable,
            700.0, [20, 30, 40, 50, 60, 25], (2, 100.0, 1.0))

devs_b = make_devices()
devs_b[3]["ci"] = 8.0                       # TT-104 exceeds the 5 nF limit
check_fisco("Case B: faulty segment", sup, devs_b, cable,
            800.0, [20, 30, 75, 50, 60, 25], (3, 100.0, 1.0))
```

**Output**

```text
Case A: compliant segment (segment gas group IIC)
  [PASS] Supply Uo <= 17.5 V: 13.5 V
  [PASS] Device Ui/Ii/Pi cover supply Uo/Io/Po: all devices OK
  [PASS] Device Ci <= 5 nF and Li <= 10 uH: all devices OK
  [PASS] Cable R'/L'/C' in FISCO ranges: 44 ohm/km, 0.60 mH/km, 100 nF/km
  [PASS] Total length <= 1000 m (IIC): 925 m
  [PASS] Each spur <= 60 m: longest 60 m
  [PASS] Two terminators, 90-100 ohm, <= 2.2 uF: 2 x 100 ohm / 1.0 uF
  [PASS] Device current with >= 15% spare: 90 mA of 110 mA
  [PASS] Worst-case device voltage >= 9 V: 10.25 V (drop 3.25 V)
  Result: FISCO-COMPLIANT
  Info: cable C = 92.5 nF, L = 555 uH (informational under FISCO)
Case B: faulty segment (segment gas group IIC)
  [PASS] Supply Uo <= 17.5 V: 13.5 V
  [PASS] Device Ui/Ii/Pi cover supply Uo/Io/Po: all devices OK
  [FAIL] Device Ci <= 5 nF and Li <= 10 uH: fails: TT-104
  [PASS] Cable R'/L'/C' in FISCO ranges: 44 ohm/km, 0.60 mH/km, 100 nF/km
  [FAIL] Total length <= 1000 m (IIC): 1060 m
  [FAIL] Each spur <= 60 m: longest 75 m
  [FAIL] Two terminators, 90-100 ohm, <= 2.2 uF: 3 x 100 ohm / 1.0 uF
  [PASS] Device current with >= 15% spare: 90 mA of 110 mA
  [PASS] Worst-case device voltage >= 9 V: 9.78 V (drop 3.72 V)
  Result: NOT FISCO-COMPLIANT
  Info: cable C = 106.0 nF, L = 636 uH (informational under FISCO)
```

**Conclusion** of the example:

- Case A satisfies every rule. The 10.25 V worst-case device voltage leaves roughly 1.25 V of margin above the 9 V minimum, and the current has about 18% spare.
- Case B passes the electrical budget checks yet is not FISCO-compliant, because four structural rules fail. This shows that a voltage and current calculation alone does not demonstrate compliance with the safety model.
- The script is a simplified checker built on assumed values. Real designs must use the certificate parameters of the actual supply and devices.

### Marking, Certification and Documentation

| Item | Content |
| --- | --- |
| FISCO supply | Marked as associated apparatus in square brackets with its gas group, and stating FISCO compliance |
| FISCO field device | Ex ia (or ib) marking, gas group, temperature class, and a FISCO statement |
| FNICO supply and device | Ex ic marking, Gc EPL, and an FNICO statement |
| Certificate conditions | A certificate number ending in **X** means special conditions of use apply and must be followed |
| Segment documentation | Loop or segment diagram, certificate list, cable data, lengths, gas group, temperature class, terminator locations |
| Temperature class | The lowest class among the devices and any simple apparatus on the segment |

Because certificate wording and standard editions change, record the edition under which each component was certified.

### Installation, Inspection and Maintenance

- **Segregation.** Keep intrinsically safe wiring separated from non-IS wiring, with clearance or partitions as set by IEC 60079-14. Mark IS terminals and cables, commonly light blue.
- **Associated apparatus location.** Install the supply in the safe area or in an enclosure with another protection concept.
- **Changes.** Adding a device, extending the cable or replacing a component requires re-checking the rules, since any of them can break the length, spur or terminator limits.
- **Spurs and junction boxes.** Prefer one device per spur. Use junction boxes with short-circuit-protected spurs where the design allows. Include their series drop in the voltage budget.
- **Live work.** Under FISCO ia and ib, live work on the segment may be permitted by the site's procedures. Under FNICO (ic), assume it is not permitted unless the specific equipment and permit system allow it.
- **Inspection.** Follow IEC 60079-17 for initial and periodic inspection. Check markings, certificate conformity, terminator count, shield and earthing arrangement, and cable condition.
- **Diagnostics.** Online physical-layer diagnostics can trend voltage, signal amplitude and noise to show a degrading segment before it fails. Typical commissioning figures are device voltage of at least 9 V, signal amplitude of about 350–700 mV peak-to-peak, and noise below about 75 mV peak-to-peak. Acceptance limits are set by the project and host vendor.
- **Repairs.** Certified supplies and devices must be repaired only by the manufacturer or an authorized repairer.

### Common Errors

| Error | Consequence | Prevention |
| --- | --- | --- |
| Assuming the segment gas group equals the supply group | A lower-group device makes the segment non-compliant | Take the lowest gas group among all components |
| Adding a second active source (parallel supply, uncertified redundant pair) | FISCO assumptions invalid | Use a certified redundant arrangement only |
| Connecting a non-FISCO device without an entity check | Reactance and energy limits unverified | Apply the entity rules with the supply's parameters, or replace the device |
| Exceeding total length or spur length | Safety rules and signal integrity both violated | Check trunk plus all spurs against the limit |
| Third terminator from a device with its terminator switched on | Reduced signal, intermittent faults | Audit terminator count after every change |
| Using cable outside the R', L', C' ranges | Model invalid | Verify cable datasheet against the ranges |
| Ignoring the voltage budget at 13.5 V | Devices fall below 9 V | Calculate worst-case drop at high temperature |
| Treating FNICO like FISCO for live work | Ignition risk | Follow the ic limits and site permit rules |
| Using FNICO devices in Zone 0 or 1 | Insufficient level of protection | Restrict FNICO to Zone 2 |
| Omitting SPD parameters or the 500 V insulation requirement | Loss of intrinsic safety | Use surge protection certified for the circuit |
| Overlooking certificate X conditions | Use outside certified limits | Read and record the special conditions |

### Conclusion

FISCO and FNICO simplify fieldbus hazardous-area design by replacing the per-segment entity calculation with fixed, certifiable rules for the supply, the field devices, the cable and the terminators. FISCO is an Ex i model with one active source, a supply voltage of no more than 17.5 V, devices with small internal reactance, a defined cable envelope, and caps on total and spur length. It supports devices in Zone 0, 1 and 2 and typically allows live work. FNICO extends the idea to Zone 2 under the non-incendive (ic) level of protection, which permits higher voltage and more devices at the cost of live-work flexibility. In practice, the design checks combine the safety rules (gas group, source count, terminators, lengths, cable parameters) with the operational budgets (current and worst-case device voltage). Limits and values vary with the standard edition and with each product's certificate, so confirm them in IEC 60079-27 and the component documentation before finalizing a design.

### Related Topics

- Intrinsic safety fundamentals, ignition curves and the entity concept
- IEC 60079-11 levels of protection ia, ib and ic and safety factors
- IEC 60079-14 installation rules for intrinsically safe and non-incendive circuits
- Fieldbus segment design: trunk, spur, power and voltage drop
- Segment couplers, power conditioners, field barriers and segment protectors
- High-energy trunk (Ex e) with Ex i spur architecture
- Surge protection and equipotential bonding in hazardous areas
- PROFIBUS PA and FOUNDATION Fieldbus H1 device and segment commissioning
- Online physical-layer diagnostics for fieldbus segments
- Non-incendive field wiring for Division 2 installations
- Ethernet-APL and the 2-WISE (two-wire intrinsically safe Ethernet) approach