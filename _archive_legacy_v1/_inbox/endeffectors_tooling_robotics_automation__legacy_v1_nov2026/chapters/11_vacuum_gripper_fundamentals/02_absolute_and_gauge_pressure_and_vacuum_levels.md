## Absolute and Gauge Pressure and Vacuum Levels


### Overview

Vacuum gripping works because a pressure difference across a suction cup or a porous surface produces a net force on the workpiece. The atmosphere pushes on the outside of the part, while the pressure inside the cup is lower. Specifying, measuring, and communicating that lower pressure correctly is the foundation of every vacuum gripper calculation, and it is a frequent source of errors because the same physical state is described by several different scales and units.

Three pressure references matter in gripper work:

- **Absolute pressure** is measured relative to a perfect vacuum (zero pressure).
- **Gauge pressure** is measured relative to the local ambient atmospheric pressure.
- **Differential pressure** is measured between two arbitrary points, for example across a filter or a suction cup.

A vacuum level is a statement of how far the pressure inside the system has dropped below ambient. It can be expressed as a negative gauge pressure, as a "vacuum percentage," as a depth in mmHg or inHg below atmosphere, or as an absolute pressure. Datasheets for generators, switches, sensors, and cups use all of these, often without stating the reference explicitly.

**Key Points**

- The holding force depends on the **differential pressure** between ambient and the cup interior, not on the absolute pressure alone.
- Pressure relationships: $p_{abs} = p_{atm} + p_{gauge}$, and for vacuum $p_{gauge}$ is negative, so $p_{vac} = p_{atm} - p_{abs}$.
- The theoretical maximum vacuum level at sea level is about $-101.3\ \text{kPa}$ gauge (equal to 0 kPa absolute). Practical industrial vacuum generators typically reach a fraction of that.
- Gripper force scales approximately **linearly** with vacuum level, but flow, leakage, and cup deformation mean real force is lower than the ideal value.
- Altitude and weather change $p_{atm}$, so the same gauge reading corresponds to different absolute pressures at different sites, and the available holding force differs accordingly.
- Always check the **reference** and **unit** printed in a datasheet. A value of "−80 kPa" and "80 kPa vacuum" mean the same thing, while "20 kPa abs" is a different expression of nearly the same state.

---

### Terminology

| Term | Definition |
| --- | --- |
| Absolute pressure $p_{abs}$ | Pressure measured relative to zero pressure (perfect vacuum). Always positive |
| Gauge pressure $p_g$ | Pressure measured relative to the local atmosphere. Negative for vacuum |
| Atmospheric pressure $p_{atm}$ | Local ambient pressure, about 101.325 kPa at standard sea-level conditions |
| Vacuum level $p_{vac}$ | Magnitude of the pressure deficit below atmosphere: $p_{vac} = p_{atm} - p_{abs}$ |
| Differential pressure $\Delta p$ | Pressure difference between two points |
| Vacuum percentage | Vacuum level expressed as a fraction of ambient pressure |
| Rough (low) vacuum | Range from atmosphere down to about 100 Pa abs, per common vacuum-technology classification |
| Medium, high, ultra-high vacuum | Lower absolute pressure ranges, used in semiconductor and vacuum chamber applications, not typical for grippers |
| Standard conditions | Reference states used to quote volumetric flow, for example ANR (air at normal reference) or Nl/min |
| Hysteresis | Difference between switch-on and switch-off pressure in a vacuum switch |
| Ultimate vacuum | The lowest absolute pressure a generator or pump can reach with a closed, leak-free system |
| Evacuation time | Time needed for a system of volume $V$ to reach a stated vacuum level |

---

### Pressure Scales and Their Relationships

The same physical pressure can be written on three scales. The conversion between them is linear and depends only on the current atmospheric pressure.

$$p_{abs} = p_{atm} + p_{g}$$



$$p_{vac} = p_{atm} - p_{abs} = -p_{g}$$

For example, at standard sea-level pressure $p_{atm} = 101.3\ \text{kPa}$:

| Gauge Pressure (kPa) | Absolute Pressure (kPa) | Vacuum Level (kPa) | Vacuum Level (% of $p_{atm}$) |
| --- | --- | --- | --- |
| 0 | 101.3 | 0 | 0 % |
| −20 | 81.3 | 20 | 19.7 % |
| −40 | 61.3 | 40 | 39.5 % |
| −60 | 41.3 | 60 | 59.2 % |
| −80 | 21.3 | 80 | 79.0 % |
| −90 | 11.3 | 90 | 88.8 % |
| −95 | 6.3 | 95 | 93.8 % |
| −101.3 | 0 | 101.3 | 100 % |

The vacuum percentage is:

$$\text{Vacuum \%} = \frac{p_{atm} - p_{abs}}{p_{atm}} \times 100\% = \frac{p_{vac}}{p_{atm}} \times 100\%$$

Note that a "percent vacuum" quoted by some vendors may use a fixed reference of 101.3 kPa rather than the local pressure. Check the convention in the datasheet.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img" aria-label="Pressure scales">
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#263238">Absolute, Gauge, and Vacuum Pressure Scales (svg_diagram)</text>
<line x1="120" y1="60" x2="120" y2="380" stroke="#263238" stroke-width="3" />
<line x1="110" y1="80" x2="130" y2="80" stroke="#263238" stroke-width="2" />
<line x1="110" y1="380" x2="130" y2="380" stroke="#263238" stroke-width="2" />
<text x="105" y="84" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#263238">101.3 kPa abs</text>
<text x="105" y="384" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#263238">0 kPa abs</text>
<text x="120" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#263238">Absolute scale</text>
<line x1="80" y1="80" x2="860" y2="80" stroke="#1565c0" stroke-width="2" stroke-dasharray="8,4" />
<text x="850" y="72" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1565c0">Local atmosphere (gauge = 0)</text>
<line x1="80" y1="380" x2="860" y2="380" stroke="#c62828" stroke-width="2" stroke-dasharray="8,4" />
<text x="850" y="372" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c62828">Perfect vacuum (gauge = −101.3 kPa)</text>
<rect x="300" y="80" width="60" height="180" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="330" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">p_vac</text>
<text x="330" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0d47a1">(80 kPa)</text>
<rect x="300" y="260" width="60" height="120" fill="#ffe0b2" stroke="#e65100" stroke-width="1.5" />
<text x="330" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#bf360c">p_abs</text>
<text x="330" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#bf360c">(21.3 kPa)</text>
<line x1="300" y1="260" x2="430" y2="260" stroke="#2e7d32" stroke-width="2.5" />
<text x="440" y="256" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#2e7d32">Operating point</text>
<text x="440" y="274" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">p_abs = 21.3 kPa, p_g = −80 kPa</text>
<line x1="540" y1="80" x2="540" y2="258" stroke="#455a64" stroke-width="2" marker-end="url(#aP)" />
<text x="552" y="165" font-family="Arial, sans-serif" font-size="12" fill="#263238">p_vac = p_atm − p_abs</text>
<line x1="640" y1="262" x2="640" y2="378" stroke="#455a64" stroke-width="2" marker-end="url(#aP)" />
<text x="652" y="325" font-family="Arial, sans-serif" font-size="12" fill="#263238">p_abs above zero</text>
<rect x="560" y="95" width="300" height="55" rx="6" fill="#f5f5f5" stroke="#90a4ae" stroke-width="1.2" />
<text x="710" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">p_abs = p_atm + p_g</text>
<text x="710" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">p_vac = −p_g</text>
</svg>

---

### Units and Conversions

Vacuum technology uses an unusually wide variety of units. The SI unit is the pascal (Pa), and kilopascal (kPa) and bar or mbar are the common industrial units.

| Unit | Symbol | Equivalent to 1 atm (standard) |
| --- | --- | --- |
| Pascal | Pa | 101 325 Pa |
| Kilopascal | kPa | 101.325 kPa |
| Bar | bar | 1.01325 bar |
| Millibar (hectopascal) | mbar (hPa) | 1013.25 mbar |
| Torr (mmHg approx.) | Torr | 760 Torr |
| Millimeter of mercury | mmHg | ≈ 760 mmHg |
| Inch of mercury | inHg | ≈ 29.92 inHg |
| Pound per square inch | psi | ≈ 14.696 psi |
| Technical atmosphere | at | 1.0332 at |

Useful conversion factors:

| From | To | Multiply by |
| --- | --- | --- |
| kPa | mbar | 10 |
| kPa | bar | 0.01 |
| kPa | mmHg (Torr) | 7.5006 |
| kPa | inHg | 0.2953 |
| kPa | psi | 0.14504 |
| mbar | kPa | 0.1 |
| inHg | kPa | 3.3864 |
| psi | kPa | 6.8948 |

**Unit conventions that cause confusion**

- Vacuum quoted in **inHg or mmHg** is almost always a **vacuum depth below atmosphere**, meaning gauge-style. For example, "25 inHg vacuum" is roughly 84.7 kPa below atmosphere.
- A value quoted in **Torr or mbar abs** is usually an **absolute** pressure. For example, "200 mbar abs" is the same state as roughly −81 kPa gauge at sea level.
- A value written as **"−0.8 bar"** is gauge. The same state could be written "0.2 bar abs" (approximately).
- **"80 % vacuum"** needs the reference stated. It normally means 80 % of atmospheric pressure has been removed.
- The suffix "(g)" or "(a)", or the abbreviations "barg", "bara", "kPa(g)", "kPa(a)", are the clearest ways to state the reference. Some datasheets use "kPa" alone and rely on context.

**Example**

Convert a vacuum switch setting of 600 mmHg vacuum to kPa gauge and to absolute pressure at sea level.

$$p_{vac} = 600\ \text{mmHg} \times \frac{101.325\ \text{kPa}}{760\ \text{mmHg}} \approx 80.0\ \text{kPa}$$



$$p_g \approx -80.0\ \text{kPa}, \qquad p_{abs} = 101.3 - 80.0 = 21.3\ \text{kPa}$$

**Output**

A vacuum depth of 600 mmHg corresponds to about −80 kPa gauge, or about 21.3 kPa absolute.

---

### Atmospheric Pressure and Altitude

Because gauge vacuum is referenced to local atmosphere, the same absolute pressure inside the cup yields a different gauge reading as altitude or weather changes. More importantly, the available **pressure differential** is limited by the local atmosphere.

The International Standard Atmosphere (ISA) approximation for the troposphere is:

$$p_{atm}(h) = 101.325\left(1 - 2.25577\times10^{-5}\,h\right)^{5.25588}\ \text{kPa}$$

where $h$ is altitude in meters above sea level, valid up to about 11 km.

| Altitude (m) | Approximate $p_{atm}$ (kPa) | Maximum Theoretical Vacuum (kPa) |
| --- | --- | --- |
| 0 | 101.3 | 101.3 |
| 500 | 95.5 | 95.5 |
| 1000 | 89.9 | 89.9 |
| 1500 | 84.6 | 84.6 |
| 2000 | 79.5 | 79.5 |
| 3000 | 70.1 | 70.1 |

Weather causes the sea-level pressure to vary by roughly ±3 kPa around the standard value, which is a small but measurable effect on holding force.

**Example**

A vacuum gripper in a plant at 1500 m altitude reaches an absolute cup pressure of 20 kPa. Calculate the gauge reading and the differential pressure.

$$p_{atm} = 84.6\ \text{kPa}, \qquad p_g = 20 - 84.6 = -64.6\ \text{kPa}$$



$$\Delta p = p_{atm} - p_{abs} = 84.6 - 20 = 64.6\ \text{kPa}$$

**Output**

The gauge reads −64.6 kPa, and the differential pressure is 64.6 kPa. Under the same absolute cup pressure at sea level, the gauge would read −81.3 kPa, and the holding force would be approximately 26% higher. The vacuum gripper must therefore be derated for site altitude, and gauge-calibrated switches may need adjustment.

---

### Vacuum Level Ranges and Terminology in Gripper Work

Vacuum technology classifies pressure by absolute range. Industrial vacuum gripping occupies only the rough (low) vacuum end.

| Range | Absolute Pressure | Typical Context |
| --- | --- | --- |
| Atmospheric | ≈ 101 kPa | Reference condition |
| Rough (low) vacuum | 100 kPa to 100 Pa | Industrial suction grippers, pick-and-place, vacuum lifters |
| Medium vacuum | 100 Pa to 0.1 Pa | Vacuum drying, coating processes |
| High vacuum | 0.1 Pa to $10^{-7}$ Pa | Thin-film and semiconductor equipment |
| Ultra-high vacuum | Below $10^{-7}$ Pa | Surface science, specialized processing |

Within the rough vacuum range, grippers use informal categories that are specific to the industry:

| Descriptor | Typical Gauge Vacuum Level | Typical Use |
| --- | --- | --- |
| Low vacuum | −10 to −40 kPa | Porous or air-permeable goods, foam, bags, cartons with high flow |
| Medium vacuum | −40 to −70 kPa | General handling, sealed surfaces, moderate leakage |
| High vacuum | −70 to −90 kPa | Non-porous, smooth, heavy parts, high holding force |

These ranges are common practice descriptors and not formal standards, and vendors define them differently.

**Flow versus vacuum level trade-off**

Vacuum generators fall into two broad design philosophies:

| Generator Class | Typical Characteristic | Best Suited For |
| --- | --- | --- |
| High-vacuum, low-flow | Reaches high vacuum levels (−85 to −93 kPa typical, product-dependent) but has a lower volumetric flow rate | Sealed, smooth, non-porous surfaces |
| High-flow, lower-vacuum | Provides large flow but plateaus at a lower vacuum level, for example −60 to −75 kPa | Porous or leaky surfaces, cardboard, bags, wood |

Selecting a generator that reaches a deeper vacuum is not always better. On a leaky surface, a high-vacuum, low-flow generator can collapse to a low vacuum level, while a high-flow device may hold a higher effective vacuum because it can keep up with the leakage flow.

---

### Holding Force from Vacuum Level

The theoretical holding force of one suction cup is the product of the differential pressure and the effective sealed area:

$$F_{th} = \Delta p \cdot A_{eff} = (p_{atm} - p_{abs})\,A_{eff}$$

For a circular cup with effective diameter $d$:

$$A_{eff} = \frac{\pi d^2}{4}$$



$$F_{th} = \Delta p \,\frac{\pi d^2}{4}$$

Using practical units, with $\Delta p$ in kPa and $d$ in mm:

$$F_{th}\,[\text{N}] = \Delta p\,[\text{kPa}] \times \frac{\pi d^2\,[\text{mm}^2]}{4} \times 10^{-3}$$

For multiple cups, the forces add:

$$F_{total} = n \cdot \Delta p \cdot A_{eff}$$

The effective area is generally smaller than the nominal cup diameter, since the sealing lip and cup deformation reduce the pressurized area. Vendors publish a "theoretical holding force" for each cup size and vacuum level. The values in the table below were computed from $F = \Delta p\,A$ with nominal cup diameters and are idealized.

| Cup Diameter (mm) | Area (mm²) | F at −40 kPa (N) | F at −60 kPa (N) | F at −80 kPa (N) |
| --- | --- | --- | --- | --- |
| 20 | 314 | 12.6 | 18.8 | 25.1 |
| 30 | 707 | 28.3 | 42.4 | 56.5 |
| 40 | 1257 | 50.3 | 75.4 | 100.5 |
| 50 | 1963 | 78.5 | 117.8 | 157.1 |
| 80 | 5027 | 201.1 | 301.6 | 402.1 |
| 100 | 7854 | 314.2 | 471.2 | 628.3 |

Real force is lower because of leakage, cup deformation, uneven surface contact, and the friction conditions for shear loading. Practical sizing applies a **safety factor** $S$ (often 2 or higher for horizontal lifting, and 4 or higher for vertical or high-acceleration handling, depending on guidelines and the vendor).

The required theoretical force for a lifted mass $m$ under acceleration $a$ is:

$$F_{th,req} = S\,m\,(g + a)$$

In a typical horizontal lift without friction reliance, the number of cups of a chosen diameter is:

$$n \ge \frac{S\,m\,(g+a)}{\Delta p\,A_{eff}}$$

**Example**

A smooth steel plate of mass 6 kg is lifted horizontally. The worst-case acceleration is $a = 3\ \text{m/s}^2$, the safety factor is $S = 2$, the cups have a nominal diameter of 50 mm, and the system sustains a vacuum level of −60 kPa at the cups.

$$F_{th,req} = 2 \times 6 \times (9.81 + 3) = 153.7\ \text{N}$$



$$F_{cup} = 60 \times \frac{\pi \times 50^2}{4} \times 10^{-3} \approx 117.8\ \text{N}$$



$$n \ge \frac{153.7}{117.8} = 1.30 \;\Rightarrow\; n = 2$$

**Output**

Two 50 mm cups at −60 kPa are sufficient on the stated assumptions. A prudent design would also check the cup position relative to the center of gravity, the lateral load capability, and the leakage level of the actual surface.

**Sensitivity to vacuum level**

Because force is proportional to $\Delta p$, a drop in vacuum level reduces force directly. If the system vacuum falls from −80 kPa to −60 kPa because of leakage, the holding force drops by 25 %:

$$\frac{F_{60}}{F_{80}} = \frac{60}{80} = 0.75$$

For lift applications, this relationship is why vacuum monitoring and switch thresholds are critical.

---

### Measurement: Pressure Sensors and Gauges

Vacuum measurement in grippers uses transducers that are either gauge-referenced or absolute-referenced.

| Sensor / Gauge Type | Reference | Principle | Typical Use in Gripper Systems |
| --- | --- | --- | --- |
| Gauge pressure sensor (vented) | Ambient (through a vent port) | Diaphragm deflection, piezoresistive or capacitive | Vacuum switches, digital pressure sensors on generators |
| Absolute pressure sensor (sealed reference) | Sealed vacuum cavity | Diaphragm vs. internal reference | Altitude-independent vacuum level, process monitoring |
| Differential pressure sensor | Two ports | Differential diaphragm | Filter clogging, flow estimation across an orifice |
| Mechanical vacuum gauge (Bourdon) | Ambient | Bourdon tube deformation | Local visual indication |
| Pirani, capacitance manometer | Absolute | Thermal conductivity, diaphragm capacitance | Deep vacuum in chambers, not typical for gripper tooling |

**Gauge vs. absolute sensors in gripping**

- A **gauge sensor** reports a negative value that tracks the pressure difference to ambient, which is directly relevant to holding force. Its reading changes with weather or altitude for a fixed absolute pressure, though the holding force changes in the same way, so the signal is representative of the physical outcome.
- An **absolute sensor** reports the true pressure and is independent of ambient. It is useful for consistent monitoring across sites, but the holding force then requires computing $p_{atm} - p_{abs}$ with a reliable estimate of $p_{atm}$.

**Sensor specifications to check**

| Specification | Meaning |
| --- | --- |
| Range | Min and max pressure, for example 0 to −100 kPa gauge |
| Reference type | Gauge, absolute, or differential |
| Accuracy | Often expressed as ±% of full scale |
| Repeatability, hysteresis | Stability across cycles |
| Response time | Time to reach 90% of a pressure step, which affects detection of fast seal loss |
| Output | Analog (0–10 V, 4–20 mA), switched PNP/NPN, IO-Link |
| Temperature compensation | Drift across operating temperature |
| Media compatibility | Dust, humidity, oil mist, filters |
| Zero offset | Zero point stability and zero-adjust function |

---

### Vacuum Switches and Setpoints

Vacuum switches (mechanical, electronic, or IO-Link) compare the measured vacuum level with thresholds and output a binary signal. The setpoints and hysteresis need to be chosen to match the process.

| Parameter | Description |
| --- | --- |
| Switch-on point $p_{on}$ | Vacuum level at which the "part gripped" signal is asserted |
| Switch-off point $p_{off}$ | Vacuum level at which the signal drops out |
| Hysteresis $H = p_{on} - p_{off}$ | Difference between switch points that prevents chatter |
| Hold threshold | Minimum acceptable vacuum for continued transport |
| Leak alarm threshold | Level below which the system indicates a leak or part loss |

A typical logic uses three thresholds:

1. **Part present:** vacuum rises above a threshold $p_{1}$ within a time limit after suction is activated.
2. **Safe to move:** vacuum exceeds a higher threshold $p_{2}$ that provides the required holding force with margin.
3. **Part lost or leak:** vacuum falls below $p_{3}$ during the hold.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Evacuating: Vacuum ON
    Evacuating --> PartPresent: p_vac above P1 within timeout
    Evacuating --> NoPart: Timeout, p_vac stays below P1
    PartPresent --> SafeToMove: p_vac above P2 (hold-force reached)
    SafeToMove --> Transport: Robot moves
    Transport --> PartLost: p_vac falls below P3
    Transport --> Release: Place position reached
    Release --> Blow_off: Vacuum OFF, blow-off pulse
    Blow_off --> Idle: p_vac near 0
    NoPart --> Idle: Acknowledge
    PartLost --> Idle: Stop and acknowledge
```

**Setpoint selection guidance**

- Set the "safe to move" threshold at the **vacuum level used in the sizing calculation** or higher, so that the real holding force at motion start matches the design value.
- Keep the part-lost threshold well above the part-present threshold, with enough separation for hysteresis and noise.
- Set a **timeout** on evacuation, because a leaky system can approach the threshold slowly or not at all.
- Include **blow-off** or release logic that returns the cup pressure to atmosphere so that parts do not stick.

---

### Vacuum Generators and Achievable Vacuum Level

The vacuum level a system can reach depends on the generator type and on system leakage.

| Generator | Principle | Typical Maximum Vacuum (rough, product-dependent) | Characteristics |
| --- | --- | --- | --- |
| Single-stage ejector (Venturi) | Compressed air accelerates through a nozzle and entrains air | ≈ −80 to −90 kPa | Compact, no moving parts, consumes compressed air |
| Multi-stage ejector | Several nozzle stages in series | ≈ −85 to −93 kPa with higher flow at moderate levels | Better air efficiency, higher flow |
| Vacuum pump (rotary vane, claw, diaphragm) | Mechanical displacement | ≈ −85 to −95 kPa or more, depending on type | Continuous flow, energy-efficient for many cups |
| Blower or side-channel | Centrifugal or regenerative compression | ≈ −10 to −40 kPa | High flow, low vacuum for porous, bulky goods |
| Electric vacuum gripper with integrated pump | Miniature pump inside the gripper | Product-dependent, often −50 to −80 kPa | No compressed air, cleanliness, mobile robot use |

The numerical ranges above are general and vary between products. Use vendor curves of vacuum level versus flow for the specific device.

**Evacuation time**

For an isothermal pump with effective volumetric flow $S_{eff}$ (at the system pressure) and a closed volume $V$, the pressure decay follows:

$$p(t) = p_{u} + (p_0 - p_u)\,e^{-S_{eff}\,t/V}$$

where $p_0$ is the initial absolute pressure, $p_u$ is the ultimate pressure of the generator, and $t$ is time. For a constant-speed pump, the time to evacuate from $p_0$ to $p_1$ is approximately:

$$t = \frac{V}{S_{eff}}\ln\frac{p_0 - p_u}{p_1 - p_u}$$

A simplified version for ejectors uses the manufacturer's published **evacuation time** for a given volume and target vacuum, because the effective flow of an ejector falls as the vacuum level increases. [Inference] The exponential model with constant $S_{eff}$ is a first-order approximation, and the real ejector curve typically takes longer near the ultimate vacuum.

**Example**

A gripper system has a total internal volume of $V = 0.15\ \text{L}$. The ejector has an average effective flow of $S_{eff} = 6\ \text{L/s}$ in the relevant range and an ultimate pressure of $p_u = 10\ \text{kPa abs}$. How long does it take to go from $p_0 = 101.3\ \text{kPa}$ to $p_1 = 30\ \text{kPa abs}$ (about −71 kPa gauge)?

$$t = \frac{0.15}{6}\ln\frac{101.3 - 10}{30 - 10} = 0.025\ln(4.565) \approx 0.025 \times 1.518 \approx 0.038\ \text{s}$$

**Output**

The evacuation time is about 38 ms on the idealized model. Real times are longer because of flow losses in tubing and fittings, the drop in ejector flow near the target vacuum, valve response, and cup deformation as it seals. Measure the actual response time for time-critical cycles.

---

### Leakage, Flow, and Their Effect on Vacuum Level

When a cup does not seal perfectly, air continuously leaks into the system. The steady-state vacuum level is where the generator's suction flow equals the leakage flow.

For flow through a small leak orifice of area $A_L$, with a pressure ratio below the critical value (choked flow occurs when $p_{abs}/p_{atm}$ drops below about 0.528 for air), the leak behaves as choked:

$$\dot{m}_{leak} \approx C_d\,A_L\,p_{atm}\sqrt{\frac{\gamma}{R\,T}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

Choked leak flow is constant, independent of the downstream vacuum level, so the generator must supply at least that flow throughout. For design, vendors often use an equivalent volumetric rate in Nl/min per cup for different surfaces, and test or measure the actual leakage.

At steady state:

$$Q_{gen}(p_{abs}) = Q_{leak}$$

and the achieved vacuum level is the intersection of the generator curve and the leakage curve.

```mermaid
flowchart LR
    A[Cup contacts part] --> B{Surface sealed?}
    B -- Yes --> C[Small leakage flow]
    B -- No, porous or rough --> D[Large leakage flow]
    C --> E[Generator reaches high vacuum level]
    D --> F[Generator curve meets leak curve at a lower vacuum]
    E --> G[High holding force]
    F --> H[Reduced holding force]
    H --> I[Increase flow capacity, add cups, use seal pads, or lower required vacuum]
```

**Practical consequences**

- Porous or rough materials (cardboard, wood, foam, textured plastics) require generators with high flow, even if the achieved vacuum level is only moderate.
- Multi-cup grippers share the generator flow. If one cup is uncovered, the vacuum level of the entire manifold falls unless the cup has a **flow-limiting valve**.
- Vacuum level and holding force degrade as cups wear, because the sealing lip loses compliance.

---

### Temperature, Humidity, and Altitude Effects

| Factor | Effect on Vacuum Gripping |
| --- | --- |
| Altitude | Lower $p_{atm}$ reduces maximum differential pressure and force proportionally |
| Weather | Barometric variation of a few percent changes $\Delta p$ slightly |
| Temperature | Changes cup elastomer stiffness, seal quality, and gas density, which modifies flow and sensor offsets |
| Humidity and condensation | Water vapor can condense in the vacuum path or filters, and in vacuum of very low absolute pressure water can evaporate, although this is rarely a limitation at gripper pressures |
| Oil, dust, particulates | Contaminate filters and cup seals, increase leakage and pressure drop |
| Compressed-air supply pressure (ejectors) | Lower supply pressure reduces achievable vacuum and flow, so keep it within the vendor's optimum range |

---

### Practical Specification Checklist

**Defining and communicating vacuum levels**

- State the **reference** explicitly (gauge or absolute) and the **unit** (kPa, mbar, bar, mmHg, inHg).
- State the **site altitude** or use the local $p_{atm}$ when quoting absolute values.
- Write negative gauge values with sign and unit, for example "−60 kPa (gauge)", or use "60 kPa vacuum".
- When quoting a percent vacuum, state the reference pressure.

**Sizing and design**

- Use the **minimum** guaranteed vacuum level under realistic leakage, not the generator's no-load maximum.
- Apply a safety factor to the theoretical force, with a higher factor for vertical, dynamic, or lateral loads.
- Derate force for altitude.
- Use vendor-published holding force data for specific cups where available, since real effective area differs from nominal diameter.

**Monitoring and control**

- Fit a pressure sensor or switch close to the cups to measure the vacuum seen by the part.
- Set three thresholds (part present, safe to move, part lost) and a timeout.
- Use hysteresis to avoid signal chatter.
- Log vacuum level versus time per cycle for diagnostics, such as detecting cup wear (a falling plateau) or filter clogging (a slower rise).

---

### Common Pitfalls

- Mixing gauge and absolute values, for example comparing "−80 kPa" with "20 kPa" as though they were different states, or entering an absolute value where a gauge value is required in a formula.
- Using the generator's **maximum vacuum** in force calculations instead of the lower vacuum reached on the real, leaky workpiece.
- Ignoring altitude, so that a design validated at sea level fails at a high-altitude site.
- Assuming that deeper vacuum is always better, and selecting a low-flow generator for a porous surface.
- Using nominal cup diameter instead of effective area, which overestimates force.
- Confusing **mmHg or inHg vacuum depth** (below atmosphere) with absolute pressure in those same units.
- Interpreting "% vacuum" without checking the reference pressure.
- Setting the "part present" threshold too low, so that the signal triggers before the holding force is sufficient for motion.
- Placing the pressure sensor far from the cups, so that tube pressure drop and delay mask real conditions at the part.
- Forgetting that vacuum sensors have zero drift, and leaving them uncalibrated or unzeroed.
- Neglecting the evacuation and release times in cycle time estimates.
- Treating vacuum holding force as a safety function. A vacuum-loss detection or a check valve is a process measure unless validated as part of a safety-rated design.

---

### Standards and References

| Reference | Relevance |
| --- | --- |
| ISO 80000-4 | Quantities and units for mechanics, including pressure |
| ISO 3529 series | Vacuum technology vocabulary and classification |
| ISO 21360 series | Vacuum technology, standard methods for measuring vacuum-pump performance (verify scope for the specific pump type) |
| ISO 2533 | Standard Atmosphere (ISA) definition |
| ISO 8573 series | Compressed air quality (relevant to ejector supply air) |
| ISO 6358 | Flow rate characteristics of pneumatic components (relevant to nozzle and valve flow data) |
| ISO 14118, ISO 13849-1 | Safety of machinery topics, relevant where vacuum loss may create hazards |
| ISO 10218-1 / -2, ISO/TS 15066 | Robot and collaborative robot safety (verify current editions) |

Edition numbers, titles, and scope change over time, so verify the current version for compliance-critical work. Vendor datasheets define the product-specific conventions for reference, units, and test conditions.

---

**Conclusion**

Absolute pressure, gauge pressure, and vacuum level describe one physical quantity with different references. Holding force is set by the differential pressure between the local atmosphere and the cup interior, so what matters in vacuum gripping is how much the cup pressure sits below ambient and how reliably that level is sustained during transport. Correct handling of the conversions, with attention to altitude, units, and the stated reference, prevents sizing errors. Real vacuum levels depend on leakage, flow capacity, generator type, and cup condition, so designs should use the vacuum level actually reached on the workpiece, apply an appropriate safety factor, and monitor vacuum with well-chosen thresholds and a timeout. All numerical examples in this reference are illustrative, and real projects should rely on product datasheets and measurements on the actual application.

**Related Topics**

- Suction cup selection, materials, and effective area
- Vacuum generators: ejector and pump characteristics and curves
- Flow rate, leakage, and the sizing of vacuum systems
- Vacuum sensors, switches, and IO-Link monitoring for part detection
- Holding force calculations for friction, shear, and dynamic loads
- Porous and sealed surface handling strategies
- Release methods: blow-off, vented release, and timing
- Energy-saving and air-saving vacuum control
- Altitude and environmental derating of vacuum grippers
- Safety considerations for vacuum loss and dropped payloads