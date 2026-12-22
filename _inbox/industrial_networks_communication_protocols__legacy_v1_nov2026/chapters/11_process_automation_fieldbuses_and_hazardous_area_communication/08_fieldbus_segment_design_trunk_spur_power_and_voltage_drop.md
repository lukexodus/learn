## Fieldbus Segment Design: Trunk, Spur, Power, and Voltage Drop

### Overview and Scope

A **fieldbus segment** is one galvanically continuous cable run, terminated at both ends, that carries both communication and DC power to field devices. This material covers the 31.25 kbit/s voltage-mode physical layer defined in IEC 61158-2 (Physical Layer Type 1, called **H1** in FOUNDATION Fieldbus and used as the physical layer of **PROFIBUS PA**). The same physical-layer rules govern Ex-protected segments such as FISCO.

Segment design balances four interdependent quantities:

1. **Trunk**: the main cable between the power supply and the far-end terminator.
2. **Spurs**: short branches from the trunk, or from a coupler or junction box, to individual devices.
3. **Power**: the current budget available from the segment power supply, which also determines how many devices fit.
4. **Voltage drop**: the DC loss along the cable, which must leave at least the minimum operating voltage at every device terminal.

**Key Points**

- The physical layer carries a Manchester-encoded signal superimposed on DC power on the same twisted pair.
- Total cable length (trunk plus all spurs) and spur length limits come from signal attenuation and reflection.
- Device count is limited by supply current, voltage drop, spur rules, and also by control-loop and macrocycle considerations.
- Hazardous-area segments (FISCO and entity) add energy limits that cap current, voltage, and cable length.
- Worst-case design assumes minimum supply voltage, maximum cable temperature, and all devices at the far end.

### Physical Layer Fundamentals (IEC 61158-2 Type 1)

| Parameter | Typical value (non-IS, standard power) |
| --- | --- |
| Data rate | 31.25 kbit/s |
| Encoding | Manchester, bipolar, self-clocking |
| Signaling | Voltage mode, current-source transmitter |
| Transmit amplitude | 0.75–1.0 V peak-to-peak (across a 50 Ω load) |
| Receiver sensitivity | 0.15 V peak-to-peak minimum |
| Device terminal voltage | 9–32 V DC |
| Maximum devices per segment | 32 (including host or link-master interfaces) |
| Network load | Two terminators in parallel, about 50 Ω AC |
| Terminator | 100 Ω ±2% in series with 1 µF ±20%, at each segment end |
| Repeaters | Up to 4 in series (maximum 5 segments); count rules vary with implementation |

Transmitters modulate current by about ±10 mA (15–20 mA peak-to-peak) into the 50 Ω AC load formed by the two terminators. Missing or additional terminators therefore change the signal amplitude directly. One terminator gives about 100 Ω and an excessive signal. Three terminators give about 33 Ω and a signal that is too low.

The power supply or conditioner must present a high impedance to the communication band. Otherwise it would short-circuit the signal. A power supply impedance conditioner provides this and typically also hosts one of the two terminators.

### Segment Topologies

| Topology | Description | Typical use | Notes |
| --- | --- | --- | --- |
| Bus with spurs | Trunk with devices on spurs of limited length | General process plants | Standard IEC 61158-2 arrangement |
| Point-to-point | One device directly on the trunk | Single-loop installations | Counts as a segment with one device |
| Tree (chicken foot) | Trunk ends at a junction box with several spurs | Clustered instruments, skids | Most common in practice; spur limits apply |
| Daisy chain | Trunk passes through each device's terminals | Compact skids | Device removal breaks the segment unless bypassed |
| Combination | Mixture of the above | Large units | Total length limits still apply |

(svg_diagram) of a typical bus-with-spurs/tree segment:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="Arial, sans-serif" font-size="13">
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Fieldbus Segment Topology: Trunk and Spurs (svg_diagram)</text>
<rect x="20" y="115" width="120" height="80" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="80" y="148" text-anchor="middle" fill="#111111">Power Supply</text>
<text x="80" y="166" text-anchor="middle" fill="#111111">+ Conditioner</text>
<text x="80" y="184" text-anchor="middle" fill="#111111">(24 V DC)</text>
<rect x="150" y="135" width="40" height="40" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="170" y="160" text-anchor="middle" fill="#111111">T1</text>
<line x1="140" y1="155" x2="150" y2="155" stroke="#333333" stroke-width="3" />
<line x1="190" y1="155" x2="800" y2="155" stroke="#1a56c4" stroke-width="5" />
<text x="400" y="140" text-anchor="middle" fill="#1a56c4">Trunk (Type A cable, shielded twisted pair)</text>
<line x1="300" y1="155" x2="300" y2="250" stroke="#2e7d32" stroke-width="3" />
<rect x="265" y="250" width="70" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="300" y="275" text-anchor="middle" fill="#111111">Device A</text>
<text x="312" y="205" fill="#2e7d32">Spur</text>
<rect x="470" y="135" width="120" height="40" fill="#f3e8ff" stroke="#333333" stroke-width="2" />
<text x="530" y="160" text-anchor="middle" fill="#111111">Junction Box</text>
<line x1="490" y1="175" x2="490" y2="250" stroke="#2e7d32" stroke-width="3" />
<line x1="515" y1="175" x2="515" y2="250" stroke="#2e7d32" stroke-width="3" />
<line x1="545" y1="175" x2="545" y2="250" stroke="#2e7d32" stroke-width="3" />
<line x1="570" y1="175" x2="570" y2="250" stroke="#2e7d32" stroke-width="3" />
<rect x="460" y="250" width="60" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="490" y="275" text-anchor="middle" fill="#111111">Dev B</text>
<rect x="525" y="250" width="40" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="545" y="275" text-anchor="middle" fill="#111111">Dev C</text>
<rect x="575" y="250" width="40" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="595" y="275" text-anchor="middle" fill="#111111">Dev D</text>
<rect x="800" y="135" width="40" height="40" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="820" y="160" text-anchor="middle" fill="#111111">T2</text>
<text x="450" y="315" text-anchor="middle" fill="#444444">T1/T2: 100 Ω + 1 µF terminators. Total length = trunk + all spurs.</text>
</svg>

### Trunk Design

#### Cable Types

IEC 61158-2 defines four cable types. **Type A** is the reference cable and is strongly preferred for new installations.

| Property | Type A | Type B |
| --- | --- | --- |
| Construction | Single twisted pair, overall shield | Multi-pair twisted, overall shield |
| Conductor cross-section | 0.8 mm² (about 18 AWG) | 0.32 mm² (about 22 AWG) |
| Characteristic impedance at 31.25 kHz | 100 Ω ±20% | 100 Ω ±30% |
| DC resistance per conductor | ≤ 22 Ω/km | ≤ 56 Ω/km |
| Loop resistance (out and back) | ≤ 44 Ω/km | ≤ 112 Ω/km |
| Max attenuation at 39 kHz | 3 dB/km | 5 dB/km |
| Max capacitive unbalance | 2 nF/km | 2 nF/km |
| Shield coverage | ≥ 90% | ≥ 90% |
| Maximum total segment length | 1900 m | 1200 m |

Type C (unshielded multi-pair, about 400 m) and Type D (multi-core unshielded, about 200 m) are legacy options with much shorter reach and weaker noise immunity. Confirm exact parameters against the standard and the cable datasheet.

#### Length Rules

- **Total segment length** is the trunk plus the sum of all spurs. The Type A limit is 1900 m without repeaters.
- With up to four repeaters, the overall length with Type A can reach about 9500 m (five segments of 1900 m).
- For intrinsically safe FISCO installations, the total cable length is limited to 1000 m (Type A cable and typical FISCO parameters), and no spur may exceed 60 m. Confirm against IEC 60079-27 and the certificates of the actual components.
- Entity-concept segments use the certified cable parameters (capacitance and inductance per length). The attainable length is often shorter than 1900 m, depending on the barrier's allowed Co and Lo.

#### Terminators

- Exactly **two terminators** are required, one at each physical end of the trunk.
- One terminator is commonly built into the power supply conditioner or the coupler. The other sits at the far end, often in a junction box or an instrument housing.
- A terminator must not be placed on a spur. Terminating at the end of the longest run is correct, even if that run is short of the physical end of the cable.
- Some devices include a switchable internal terminator. Check that the switch is OFF unless the device is the last one on the trunk.

#### Shielding and Grounding

- Maintain shield continuity through every junction box and device terminal.
- A common recommended practice is to ground the shield at one point, typically at the power supply end or at the marshalling cabinet, and to use capacitive grounding (for example 1 nF) at other locations. This avoids ground loops while preserving high-frequency screening.
- Some plants use direct grounding at multiple points where equipotential bonding is solid and low-impedance. Policies differ and should follow the site's earthing philosophy and relevant standards.
- Never use the shield as a signal or power conductor.
- Signal polarity is not fixed in the physical layer, but many devices are polarity-insensitive. Maintain polarity discipline anyway to simplify troubleshooting.

#### Routing Practice

- Separate fieldbus cable from power and motor cables per the site's EMC guidelines.
- Cross power cables at 90° rather than running parallel.
- Use a continuous cable rather than splicing. Where splices are unavoidable, use proper terminals and maintain shield continuity.

### Spur Design

#### Spur Length Limits

Spur length limits depend on the total number of devices on the segment and the number of devices per spur. The table below follows the commonly cited FOUNDATION Fieldbus application guide (AG-140) arrangement, which is consistent with IEC 61158-2 guidance.

| Total devices on segment | 1 device/spur | 2 devices/spur | 3 devices/spur | 4 devices/spur |
| --- | --- | --- | --- | --- |
| 1–12 | 120 m | 90 m | 60 m | 30 m |
| 13–14 | 90 m | 60 m | 30 m | 1 m |
| 15–18 | 60 m | 30 m | 1 m | 1 m |
| 19–24 | 30 m | 1 m | 1 m | 1 m |
| 25–32 | 1 m | 1 m | 1 m | 1 m |

The "1 m" entries mean that devices may only be connected through a very short stub, effectively directly on the trunk. Each spur's length counts toward the 1900 m total.

#### Spur Practice

- **Prefer one device per spur.** Multi-drop spurs make live maintenance risky. Disconnecting one device can interrupt others.
- **Use short-circuit-protected spur outputs.** Segment protectors and field barriers typically limit each spur to roughly 40–60 mA (vendor-specific), so that a shorted device or spur does not collapse the whole segment.
- **Count the junction box.** A junction box with a built-in short-circuit protection stage adds a small series voltage drop. Include it in the budget.
- **Match spur cable to trunk cable** where possible, because spur capacitance and unbalance add to line loading.
- **Do not place a terminator on a spur**, and do not exceed the connector's spur count (commonly 4, 6, 8, or 12 outputs).

#### Device Count Beyond Electrical Limits

The electrical maximum is 32 devices, but practical design usually targets far fewer.

- Typical recommendations for FOUNDATION Fieldbus control-in-the-field segments are around 12–16 devices at most, and fewer (for example 4–8) for fast or critical loops, to keep macrocycle times and loss-of-segment impact acceptable.
- Plan for spare capacity (for example, 20–25% of spare current and spare spur ports) for future additions.
- A segment carrying critical loops should not combine unrelated units, because a single cable fault then affects them all.

#### PROFIBUS PA Differences

| Item | FOUNDATION Fieldbus H1 | PROFIBUS PA |
| --- | --- | --- |
| Physical layer | IEC 61158-2 Type 1 | IEC 61158-2 Type 1 |
| Max stations per segment | 32 | 32 |
| Typical IS (IIC, FISCO) device count | Depends on supply current | [Inference] Roughly 8–10 for IIC; more for IIB, depending on quiescent current |
| Coupler | Segment protector, field barrier | Segment coupler (DP/PA) or link |
| Cable length | Same limits | Same limits |

### Fieldbus Power

#### Power Supply Types

| Supply | Typical output | Use |
| --- | --- | --- |
| Non-IS conditioned supply | 24 V DC (19–32 V), up to about 350–500 mA per segment | Safe area or Ex e installations |
| FISCO IIC barrier or supply | About 13.5 V DC, about 110 mA | Ex ia IIC (gas group IIC) |
| FISCO IIB barrier or supply | About 13.5 V DC, about 230–250 mA | Ex ia IIB |
| Entity-concept barrier | Up to about 24 V, current limited by certification | Ex ia installations using entity parameters |
| High-energy trunk (Ex e) with Ex i spurs | 24 V trunk, spur outputs about 40–60 mA | Large zone 1/2 installations |

Values are indicative and vary by manufacturer and certificate. Always use the certified output parameters (Uo, Io, Po) from the component's certificate.

#### Device Current Budget

- Typical device quiescent consumption is about 10–25 mA (many field transmitters are 12–20 mA). Valve positioners and analyzers often draw more.
- Add the maximum demand of every device on the segment, plus any junction-box overhead.
- Reserve spare capacity for future devices.

$$I_{budget} \ge \sum_{i=1}^{N} I_{dev,i} + I_{spare}$$

For an intrinsically safe segment with a 110 mA supply, six devices at 15 mA draw 90 mA, leaving about 18% headroom. A seventh device would reach the limit and leave no margin.

#### Redundancy

- Redundant power supplies and conditioners are often used so that a single supply failure does not drop the segment.
- Redundant supplies must be decoupled (diode-OR, or purpose-built redundant conditioners) to prevent one failed unit from loading the other.

### Voltage Drop Calculation

#### Governing Relationships

DC current flows out on one conductor and returns on the other, so the **loop resistance** (both conductors) is used:

$$R_{loop} = 2 R_{conductor}$$

For Type A, $R'_{loop} \approx 44\ \Omega/km$ at 20 °C.

**Worst case (all devices at the far end of the trunk):**

$$V_{dev,min} = V_{PS,min} - I_{total} \cdot R'_{loop} \cdot L_{trunk} - I_{spur} \cdot R'_{loop} \cdot L_{spur} - V_{other}$$

where $V_{other}$ covers junction box or protector drops, connector drops, and any supply tolerance margin. The result must satisfy:

$$V_{dev,min} \ge 9\ V$$

Many designers target a margin above 9 V (for example, at least 10–12 V on non-IS segments) to allow for aging, contact resistance, and future devices.

**Temperature correction.** Copper resistance rises with temperature:

$$R(T) = R_{20}\left[1 + \alpha (T - 20)\right], \quad \alpha \approx 0.00393\ /^{\circ}C$$

At 60 °C the resistance factor is about 1.157.

**Distributed loads.** When devices are spread along the trunk, compute the drop segment by segment. Each cable section carries the sum of the currents of all devices beyond it:

$$\Delta V = R'_{loop} \sum_{k} I_k L_k$$

where $I_k$ is the current flowing through section $k$ and $L_k$ is its length. For loads uniformly distributed along a trunk, the drop is roughly half the all-at-the-end value.

#### Worked Example 1: Non-IS Segment

**Example**

- Supply: 24 V nominal, 19 V minimum
- Cable: Type A, 800 m trunk
- 12 devices at 18 mA each = 216 mA, all at the far end (worst case)
- Longest spur: 100 m carrying 18 mA
- Ambient: cable at 60 °C (factor 1.157)

At 20 °C:

$$\Delta V_{trunk} = 0.216 \times 44 \times 0.8 = 7.60\ V$$



$$\Delta V_{spur} = 0.018 \times 44 \times 0.1 = 0.08\ V$$

At 60 °C the combined drop is about $(7.60 + 0.08) \times 1.157 \approx 8.89\ V$.

- With 24 V supply: $V_{dev} \approx 15.1\ V$.
- With 19 V minimum supply: $V_{dev} \approx 10.1\ V$.

**Conclusion:** Both exceed 9 V. The 19 V case leaves about 1 V margin, which is acceptable but not generous. Adding devices or lengthening the trunk would erode it quickly.

#### Worked Example 2: FISCO IIC Segment

**Example**

- Supply: 13.5 V, 110 mA (FISCO IIC)
- Cable: Type A, trunk 900 m plus a 60 m spur (total 960 m, inside the 1000 m FISCO limit)
- 6 devices at 15 mA = 90 mA, all at the far end
- Spur current: 15 mA
- Cable at 60 °C

At 20 °C:

$$\Delta V_{trunk} = 0.090 \times 44 \times 0.9 = 3.56\ V$$



$$\Delta V_{spur} = 0.015 \times 44 \times 0.06 = 0.04\ V$$

At 60 °C: $\Delta V \approx 3.60 \times 1.157 \approx 4.17\ V$, so $V_{dev} \approx 13.5 - 4.17 = 9.33\ V$.

**Conclusion:** The segment passes at 9.33 V, but with only about 0.3 V margin at high temperature. In practice, the designer should shorten the trunk, reduce device count, use lower-consumption devices, or select a higher-current (IIB) supply where the area classification allows it.

#### Calculation Script

```python
R_LOOP_20C = 44.0     # ohm/km, Type A loop resistance at 20 C
ALPHA = 0.00393       # copper temperature coefficient (1/C)

def temp_factor(t_c):
    return 1.0 + ALPHA * (t_c - 20.0)

def device_voltage(v_ps, trunk_m, spur_m, i_total_a, i_spur_a,
                   t_c=20.0, r_loop=R_LOOP_20C, v_other=0.0):
    k = r_loop * temp_factor(t_c)
    d_trunk = i_total_a * k * trunk_m / 1000.0
    d_spur = i_spur_a * k * spur_m / 1000.0
    return v_ps - d_trunk - d_spur - v_other, d_trunk, d_spur

def max_spur_length(total_devices, devices_per_spur):
    # AG-140 style table: rows are device-count ranges, columns are devices/spur (1-4)
    table = [
        (12, [120, 90, 60, 30]),
        (14, [90, 60, 30, 1]),
        (18, [60, 30, 1, 1]),
        (24, [30, 1, 1, 1]),
        (32, [1, 1, 1, 1]),
    ]
    for upper, lengths in table:
        if total_devices <= upper:
            return lengths[devices_per_spur - 1]
    raise ValueError("More than 32 devices on one segment")

cases = {
    "Non-IS, 19 V min, 60 C": (19.0, 800, 100, 0.216, 0.018, 60),
    "FISCO IIC, 13.5 V, 60 C": (13.5, 900, 60, 0.090, 0.015, 60),
}
for name, args in cases.items():
    v, dt, ds = device_voltage(*args)
    status = "PASS" if v >= 9.0 else "FAIL"
    print(f"{name}: V_dev = {v:.2f} V "
          f"(trunk {dt:.2f} V, spur {ds:.2f} V) -> {status}")

print("Max spur length, 10 devices, 1 per spur:", max_spur_length(10, 1), "m")
print("Max spur length, 16 devices, 2 per spur:", max_spur_length(16, 2), "m")
```

**Output**

```text
Non-IS, 19 V min, 60 C: V_dev = 10.11 V (trunk 8.80 V, spur 0.09 V) -> PASS
FISCO IIC, 13.5 V, 60 C: V_dev = 9.33 V (trunk 4.12 V, spur 0.05 V) -> PASS
Max spur length, 10 devices, 1 per spur: 120 m
Max spur length, 16 devices, 2 per spur: 30 m
```

Output values are rounded and follow from the stated assumptions. Real designs should use the actual cable datasheet resistance and the vendor's published component drops.

### Signal Integrity Considerations

#### Attenuation Budget

The signal is attenuated along the cable. For Type A at 39 kHz:

$$A = 3\ dB/km \times 1.9\ km = 5.7\ dB$$

The transmit level (0.75 V peak-to-peak minimum) against a 0.15 V receiver threshold gives:

$$20 \log_{10}\left(\frac{0.75}{0.15}\right) \approx 14\ dB$$

The roughly 8 dB of difference is reserve for spur loading, device capacitance, reflections, and noise. This is why length limits are conservative and why spur and device-count rules must not be relaxed informally.

#### Other Factors

- **Device input impedance**: each device must present at least about 3 kΩ over the signal band, so every device added lowers the segment's effective impedance slightly.
- **Capacitance**: long spurs and many devices add capacitance, which distorts edges.
- **Reflections**: unterminated or mis-terminated stubs create reflections. Keeping spurs short and terminating correctly controls this.
- **Noise**: induced noise from variable-frequency drives, welding, and radio sources can break communication. The shield, correct grounding, and cable separation are the main defenses.

### Design Workflow

```mermaid
flowchart TD
    A[Define devices and plant layout] --> B[Assign devices to segments by unit and criticality]
    B --> C[Select area classification and protection concept]
    C --> D{Ex ia IS segment?}
    D -- Yes --> E[Apply FISCO or entity limits: Io, length, spur max]
    D -- No --> F[Apply standard 1900 m Type A limit]
    E --> G[Choose topology and coupler/junction boxes]
    F --> G
    G --> H[Sum device currents and add spare capacity]
    H --> I{Current within supply rating?}
    I -- No --> J[Split segment or upgrade supply]
    J --> B
    I -- Yes --> K[Calculate worst-case voltage drop at minimum supply and high temperature]
    K --> L{V at every device above 9 V with margin?}
    L -- No --> M[Shorten trunk, reduce devices, change supply]
    M --> B
    L -- Yes --> N[Check spur lengths against device-count table]
    N --> O{Total length within limit?}
    O -- No --> P[Add repeater or re-route]
    P --> G
    O -- Yes --> Q[Place two terminators, plan shielding and grounding]
    Q --> R[Document and commission with measurements]
```

### Commissioning and Verification

Typical acceptance measurements follow common industry practice. Specific acceptance limits are set by the project and the host-system vendor.

- **DC voltage at each device**: at least 9 V under normal and worst-case conditions.
- **Signal amplitude at the device**: commonly about 350–700 mV peak-to-peak is regarded as healthy, against a 150 mV minimum threshold.
- **Noise level**: commonly kept below about 75 mV peak-to-peak.
- **Terminator check**: segment resistance and capacitance tests to confirm exactly two terminators.
- **Shield continuity and isolation**: verify continuity along the run and the absence of unintended grounds.
- **Cable insulation**: perform insulation tests before connecting devices.
- **Device live list**: confirm all expected devices are present and communicating.
- **Diagnostic tools**: use an online physical-layer diagnostic module or portable fieldbus analyzer for trending of voltage, signal, noise, and jitter.

### Common Design Errors

| Error | Consequence | Prevention |
| --- | --- | --- |
| Missing or extra terminator | Signal too large or too small, reflections | Exactly two terminators, one at each end |
| Excessive spur length | Signal distortion, intermittent communication | Apply the spur table, prefer one device per spur |
| Ignoring temperature and minimum supply voltage | Voltage under 9 V in summer or at low supply | Calculate at worst case |
| Overloading an IS supply | Current limit collapses the segment | Keep current under the certified limit with spare |
| Shield grounded at multiple points without equipotential bonding | Ground-loop noise | Follow a single-point or capacitive grounding policy |
| Too many devices on one segment | Slow macrocycle, large failure impact | Limit device count by process criticality |
| Mixed cable types without recalculation | Wrong length and resistance assumptions | Use one cable type, or recompute |
| Shorted device collapsing the whole segment | Loss of all devices | Use short-circuit-protected spur outputs |

### Conclusion

Fieldbus segment design reduces to a disciplined set of checks. The trunk and spur geometry must respect the 1900 m (or 1000 m for FISCO) and spur-length limits. The two terminators must be placed correctly. The device current budget must fit the supply, with spare capacity. The worst-case voltage at the farthest device must stay at or above 9 V, with margin, at minimum supply voltage and high cable temperature. Hazardous-area segments tighten each of these limits through certified energy parameters. Design should be documented with a calculation record and verified by commissioning measurements. Exact limits and behavior can vary with the standard edition, cable, device, and vendor components, so always confirm against the manufacturer's certificates and datasheets.

### Related Topics

- IEC 61158-2 Physical Layer Type 1 signal characteristics and Manchester encoding
- FISCO and FNICO intrinsic safety models (IEC 60079-27) and entity parameter calculation
- High-energy trunk (Ex e) with Ex i spur architecture and segment protectors
- Fieldbus power supply conditioners, redundancy, and diagnostic-enabled power hubs
- Online physical-layer diagnostics, including jitter, noise, and signal-level trending
- Grounding, shielding, and EMC practice for fieldbus installations
- Macrocycle scheduling and device-count planning for FOUNDATION Fieldbus H1
- PROFIBUS PA segment couplers and DP/PA link design
- Repeaters, and segment extension rules
- Ethernet-APL (advanced physical layer) as a successor to 31.25 kbit/s fieldbus cabling