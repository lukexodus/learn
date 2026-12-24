## Electromagnetic Gripper Design and Control


### Overview

Electromagnetic grippers hold ferromagnetic workpieces using the magnetic field produced by a current-carrying coil wound around a ferromagnetic core (yoke). Unlike permanent-magnet grippers, the holding field exists only while current flows (or, in hybrid designs, is modulated by current). The holding force is therefore **electrically controllable**: it can be switched on and off in milliseconds, scaled by adjusting current, and actively reduced to zero for clean release.

They are used for handling steel sheets, plates, blanks, bars, tubes, coils, castings, forgings, scrap, and stamped parts in press lines, steel service centers, foundries, shipyards, and warehouse or machine-tending cells. Lifting-magnet variants (round or rectangular, crane-mounted) handle heavy plate and scrap, while compact robot-mounted units handle sheet metal and machined components.

**Key Points**

- Holding force arises from magnetic flux crossing the air gap between the pole faces and the workpiece: $F = \frac{B^2 A}{2\mu_0}$, with flux set by the coil MMF $\mathcal{F} = N I$.
- Force is adjustable through coil current, which allows gentle pick-up of thin sheets, variable holding for different thicknesses, and reduced double-pick risk.
- **Power loss means load loss** unless a backup (battery, capacitor, UPS, mechanical support) is provided. This is the principal safety difference from permanent-magnet and electro-permanent designs.
- Continuous energization causes coil heating, so duty cycle and thermal limits govern rated capacity.
- Only ferromagnetic materials are gripped; capacity depends strongly on thickness, material, air gap, and surface condition.

### Magnetic Circuit Fundamentals

#### Circuit Model

The yoke, air gaps, and workpiece form a magnetic circuit:

$$\Phi = \frac{N I}{\mathcal{R}_{yoke} + \mathcal{R}_{gap} + \mathcal{R}_{part}}, \qquad \mathcal{R} = \frac{l}{\mu_0 \mu_r A}$$

where $N$ is the number of turns, $I$ is coil current, $\Phi$ is flux, $\mathcal{R}$ is reluctance, $l$ is path length, $A$ is cross-sectional area, and $\mu_r$ is relative permeability. Air-gap reluctance ($\mu_r = 1$) usually dominates, so gap control is central to performance.

#### Holding Force

Across pole area $A$ with gap flux density $B$:

$$F = \frac{B^2 A}{2\mu_0}, \qquad B \approx \frac{\Phi}{A}$$

For an idealized circuit with negligible iron reluctance and total gap length $2g$ (two pole faces):

$$B \approx \frac{\mu_0 N I}{2g}, \qquad F \approx \frac{\mu_0 A N^2 I^2}{4 g^2}$$

so force scales with $I^2$ and $1/g^2$ in the linear regime. [Inference] Real grippers deviate because of iron saturation, leakage flux, and fringing, so the idealized law is used for intuition and manufacturer curves or finite element analysis for design.

#### Saturation

Core and workpiece materials saturate at roughly 1.5 to 2.1 T for common steels ([Unverified] exact values depend on grade). Once saturated, increasing current adds heat but little force:

$$F_{max} \lesssim \frac{B_{sat}^2 A}{2\mu_0}$$

Thin workpieces saturate first because their cross-section $A_{part} \approx t \cdot w_{eff}$ limits flux, and excess flux leaks into surrounding air or passes into sheets beneath (double-pick risk).

#### Air Gap Sensitivity

Paint, scale, rust, oil, burrs, curvature, and non-magnetic wear plates all add effective gap. Because $F \propto 1/g^2$ in the linear regime, gaps of a few tenths of a millimeter can reduce force severely. Rated forces are typically specified for thick, clean, ground low-carbon steel at zero gap; real capacity is a fraction of the rating.

### Coil and Thermal Design

#### Electrical Relations

$$R_{coil} = \frac{\rho_{Cu} \, l_w}{A_w}, \qquad P = I^2 R_{coil}, \qquad V = I R_{coil} \ (\text{steady state})$$

where $l_w$ is total wire length, $A_w$ is wire cross-section, and $\rho_{Cu}$ is copper resistivity ($\approx 1.68 \times 10^{-8}\ \Omega\,\text{m}$ at 20 °C, rising about 0.39 % per °C).

Coil resistance increases with temperature:

$$R(T) = R_{20}\left[1 + \alpha (T - 20)\right], \qquad \alpha \approx 0.0039\ /{}^\circ\text{C}$$

In a voltage-driven coil, current and force fall as the coil heats; current-regulated drives hold force constant but dissipate more voltage headroom.

#### Inductance and Response Time

$$L \approx \frac{N^2}{\mathcal{R}_{total}}, \qquad \tau = \frac{L}{R_{coil}}$$

Current rises with time constant $\tau$ when energized. Inductance changes with the air gap: contact (small gap) gives high $L$ and slower rise, while a large gap gives low $L$. Coil energy is $E = \tfrac{1}{2} L I^2$, and this energy must be dissipated or recovered at turn-off.

#### Thermal Model

A first-order lumped thermal model:

$$C_{th}\frac{dT}{dt} = I^2 R(T) - \frac{T - T_{amb}}{R_{th}}$$

where $C_{th}$ is thermal capacitance and $R_{th}$ is thermal resistance to ambient. Steady-state temperature rise is $\Delta T_{ss} = I^2 R \, R_{th}$.

**Key Points**

- **Duty cycle** governs continuous rating: lifting magnets are commonly rated at a stated duty (for example 100 % or 75 %, 50 %, or lower for higher force). [Unverified] Ratings vary by manufacturer and standard.
- Insulation class (for example class F or H) sets maximum winding temperature. Exceeding it shortens coil life.
- Hot workpieces heat the tool and reduce capacity (permeability falls as steel approaches the Curie point of about 770 °C for iron; well below that, properties still change).
- Use **temperature sensors** (PTC, NTC, or thermal switches) in the coil for protection.
- Aluminum or copper windings, potting, and heat-sink housings are common design choices; potting improves heat transfer and vibration resistance.

#### Coil Sizing Trade-Off

More turns give more MMF for a given current but higher resistance and inductance. For fixed coil volume, the achievable MMF at a given power is:

$$N I \propto \sqrt{\frac{P \, A_{win}}{\rho \, l_{mt}}}$$

where $A_{win}$ is winding window area and $l_{mt}$ is mean turn length. In practice the design trades pole area, yoke section, window area, and power to reach a target force within the thermal limit.

**Example**

Size the holding force and thermal power of a compact electromagnetic gripper. The idealized model gives an upper-bound estimate: pole area $A = 2 \times 10^{-3}\ \text{m}^2$ total, $N = 800$ turns, $I = 2\ \text{A}$, effective total gap $2g = 0.2\ \text{mm}$ (so $g = 0.1\ \text{mm}$ per pole), coil resistance $R = 6\ \Omega$.

1. MMF: $NI = 1600\ \text{A-turns}$
2. Gap flux density (ideal): $B \approx \frac{\mu_0 N I}{2g} = \frac{4\pi \times 10^{-7} \times 1600}{2 \times 10^{-4}} \approx 10\ \text{T}$
3. This exceeds saturation, so the ideal model is invalid; cap at $B_{sat} \approx 1.6\ \text{T}$ (assumed)
4. Saturated force: $F \approx \frac{(1.6)^2 \times 2 \times 10^{-3}}{2 \times 4\pi \times 10^{-7}} \approx 2037\ \text{N}$
5. Coil power: $P = I^2 R = 4 \times 6 = 24\ \text{W}$

**Conclusion**

At near-zero gap the design is saturation-limited at roughly 2 kN, so extra current would only add heat. With a realistic gap of 0.5 mm total, $B \approx \frac{4\pi \times 10^{-7} \times 1600}{5 \times 10^{-4}} \approx 4\ \text{T}$ from the ideal formula is still above saturation, which shows this coil is strongly over-driven relative to the pole area; a practical design would reduce current or turns, or enlarge the yoke section. [Unverified] Real force also depends on leakage and material data, so verify with manufacturer curves or finite element analysis and test on actual parts.

### Gripper Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Single-coil lifting magnet (round) | Coil in a circular steel housing, poles formed by inner core and outer shell | Robust, simple, good for thick plate and scrap | Poor for thin sheet; large stray field |
| Rectangular / bar magnets | Elongated pole faces for bars, tubes, and long plates | Good coverage of long parts | Higher weight |
| Multi-pole (interleaved) magnets | Alternating N-S pole pitch across the face | Confines flux near the surface; suits thin sheet | Force falls quickly with gap |
| Modular array magnets | Several small coils on a frame with individual control | Zoned, adaptive, partial-load handling | Complexity and wiring |
| Hybrid permanent + coil | Permanent magnet holds; coil cancels field for release or boosts | Lower holding power; fail-safe hold (covered separately as electro-permanent designs) | Design complexity |
| Coil with holding-force feedback | Sensors adjust current to measured force or gap | Consistent force over varying conditions | Cost, sensing hardware |

#### Pole Geometry

- **Flat pole faces** for sheet and plate.
- **V-shaped or prismatic poles** center round bar and tube.
- **Narrow pole pitch** limits flux penetration into a stack, reducing double-pick risk for thin sheet. [Inference] Optimal pitch depends on thickness and material.
- **Wear plates** protect pole faces but add gap; use hardened steel plates of minimal thickness and match to the flux path.

### Drive Electronics and Control

#### Power Supply Options

| Drive | Description | Notes |
| --- | --- | --- |
| Constant DC voltage | Simple supply to the coil | Force drifts as coil warms; simple and robust |
| Regulated constant current | Current loop holds $I$ fixed | Stable force over temperature; requires voltage headroom |
| PWM chopper (H-bridge or half-bridge) | Switching converter drives current | Efficient, adjustable, fast; requires EMI management |
| Boost or overexcitation | Brief high voltage or current for fast pick-up, then reduced hold current | Reduces heating; shortens rise time |
| Capacitor-backed supply | Stores energy for ride-through | Holds load briefly on supply loss |

#### Control Strategies

- **Pick-up (excitation) phase**: apply high voltage or peak current to overcome coil time constant and quickly build flux.
- **Hold phase**: reduce to a lower holding current to limit heating, while staying above the force needed with safety factor.
- **Release phase**: remove current and, where residual magnetism is significant, apply a **decaying reverse-polarity demagnetization pulse train** to cancel remanent flux.
- **Force scaling**: choose current by material and thickness recipe to reduce double picks on thin sheet.
- **Soft start and ramp**: current ramp limits mechanical shock on contact.

The current dynamics are described by:

$$V = R I + L\frac{dI}{dt} + I\frac{dL}{dt}$$

where the last term accounts for inductance changes as the gap closes.

#### Turn-Off and Inductive Energy

Switching off an inductive load produces a voltage spike $V = -L\,dI/dt$. Provide:

- **Flyback (freewheeling) diode** with a series resistor or **transient voltage suppressor** to dissipate energy quickly (a plain diode slows current decay and slows release).
- **Active reverse-voltage forcing** through an H-bridge for fast release.
- Rated **insulation and switch voltage** to handle the spike.

#### Demagnetization

Residual magnetism causes parts to cling after release. A common method is a **decaying alternating-polarity current sequence**:

$$I_k = (-1)^k I_0 \, r^k, \qquad 0 < r < 1$$

where $I_0$ is initial amplitude, $r$ is a decay ratio, and $k$ is the pulse index. [Unverified] Optimal amplitude and decay depend on the workpiece and yoke material and should be tuned empirically.

```mermaid
flowchart TD
    A[Part present and position known] --> B[Approach; coil OFF]
    B --> C[Touch-down: pole faces seat on part]
    C --> D[Excitation: apply boost current]
    D --> E{Current and part-presence OK?}
    E -- No --> F[Retry or alarm]
    E -- Yes --> G[Reduce to hold current]
    G --> H[Lift; check double pick and weight]
    H --> I[Transfer; monitor current, temperature, presence]
    I --> J[Lower onto support]
    J --> K[Release: decaying reverse-polarity pulses]
    K --> L{Part released?}
    L -- No --> M[Stripper, lift-off, or alarm]
    L -- Yes --> N[Retract; log cycle]
    N --> A
```

### Sensing and Feedback

- **Coil current sensor** (shunt or Hall): verifies the excitation state and detects open or shorted windings.
- **Coil temperature sensor**: protects against overtemperature and enables duty-cycle management.
- **Part-presence sensing**: inductive or proximity sensors; coil inductance itself changes with a workpiece present, so an **inductance or current-rise-time measurement** can serve as a self-sensing presence and gap indicator. [Inference] Sensitivity depends on design and requires calibration.
- **Hall-effect flux sensors** in the pole face measure the actual flux, allowing closed-loop force control and detection of poor contact.
- **Weight or thickness check**: force-torque sensor at the wrist, or thickness gauge, for double-pick detection.
- **Supply voltage monitoring**: triggers a safe-set-down routine on supply sag.

**Example**

Pseudocode for a current-regulated electromagnetic gripper with hold current reduction:

```plaintext
1. Confirm coil OFF, temperature < limit, supply OK
2. Move to approach height; lower to contact
3. Read recipe: I_boost, t_boost, I_hold, demag pattern (by material and thickness)
4. Apply I_boost for t_boost; verify current reaches target and presence sensor triggers
5. If not: coil OFF, alarm, retry per policy
6. Reduce to I_hold; start hold timer and temperature monitor
7. Lift short distance; read weight/thickness; if double pick, return part and alarm
8. Transfer with jerk-limited motion; abort to safe set-down if current, presence, or supply fault
9. Lower onto support; apply decaying reverse-polarity pulses (demagnetize)
10. Coil OFF; lift tool slightly; verify part stayed; retract
```

### Force Sizing and Safety Factor

#### Required Force

$$F_{req} = S_f \cdot m \,(g + a_v), \qquad \mu \, F_{hold} \geq S_f \cdot m \cdot a_h$$

where $F_{hold}$ is the effective normal holding force under real conditions, $\mu$ is the friction coefficient between pole face and part (often 0.1 to 0.5, and lower on oily sheet), $m$ is mass, and $a_v$, $a_h$ are vertical and horizontal accelerations.

#### Derating

$$F_{hold} = F_{rated} \cdot k_t \cdot k_g \cdot k_m \cdot k_c \cdot k_T \cdot k_D$$

where the factors cover thickness ($k_t$), air gap ($k_g$), material ($k_m$), contact coverage ($k_c$), temperature ($k_T$), and duty-cycle or hold-current reduction ($k_D$). [Unverified] Typical derating data come from supplier charts; use them together with tests on actual workpieces.

**Example**

A 30 kg steel plate, vertical lift $a_v = 2\ \text{m/s}^2$, safety factor 3.0. The rated capacity is 600 N per gripper with $k_t = 0.9$, $k_g = 0.6$, $k_m = 0.85$, $k_c = 1.0$, $k_T = 0.95$, $k_D = 0.9$.

1. Required force: $F_{req} = 3.0 \times 30 \times (9.81 + 2) \approx 1063\ \text{N}$
2. Effective force per gripper: $600 \times 0.9 \times 0.6 \times 0.85 \times 1.0 \times 0.95 \times 0.9 \approx 235.7\ \text{N}$
3. Gripper count: $N \geq 1063 / 235.7 \approx 4.5$, so 5 grippers

**Conclusion**

Five grippers meet the vertical check. Shear requirements should be verified separately, and given the load-loss-on-power-failure characteristic, the design needs a safe-state concept (backup energy, mechanical support, or ride-through time sufficient for safe set-down).

### Stack Handling and Double-Pick Prevention

| Method | Notes |
| --- | --- |
| Reduced excitation current | Lower flux limits penetration into lower sheets; adjust by thickness recipe |
| Narrow pole pitch | Confines flux to the top layer |
| Fanning magnets at the stack | Field at stack edges separates sheets |
| Air knife or air blast | Breaks oil adhesion |
| Double-blank detection | Thickness, weight, ultrasonic, eddy-current, or inductive sensing |
| Coil self-sensing | Inductance or current-rise variation with sheet count [Unverified] requires calibration |

**Key Points**

- Electromagnetic control allows **force tailored to sheet thickness**, an advantage over fixed-strength permanent magnets.
- Double-blank detection remains recommended in press lines because a double blank can damage dies.

### Diagram: Electromagnetic Gripper Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<title>Electromagnetic Gripper Cross-Section (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Electromagnetic Gripper Cross-Section (svg_diagram)</text>

<rect x="140" y="50" width="360" height="30" fill="#d0d7de" stroke="#333" />
<text x="320" y="70" text-anchor="middle" font-size="11">Steel yoke (flux return)</text>

<rect x="140" y="80" width="40" height="80" fill="#d0d7de" stroke="#333" />
<rect x="460" y="80" width="40" height="80" fill="#d0d7de" stroke="#333" />

<rect x="300" y="80" width="40" height="80" fill="#d0d7de" stroke="#333" />

<rect x="185" y="85" width="110" height="70" fill="#ffb366" stroke="#333" />
<text x="240" y="125" text-anchor="middle" font-size="11">Coil</text>
<rect x="345" y="85" width="110" height="70" fill="#ffb366" stroke="#333" />
<text x="400" y="125" text-anchor="middle" font-size="11">Coil</text>

<rect x="120" y="170" width="400" height="12" fill="#f4b183" stroke="#333" />
<text x="320" y="205" text-anchor="middle">Steel workpiece</text>

<path d="M160,160 C160,168 160,168 170,172 L310,172 C320,168 320,165 320,160" fill="none" stroke="#c00" stroke-width="2" />
<path d="M480,160 C480,168 480,168 470,172 L330,172" fill="none" stroke="#c00" stroke-width="2" />
<text x="320" y="235" text-anchor="middle" fill="#c00" font-size="11">Flux: yoke, poles, air gap, workpiece</text>

<rect x="500" y="100" width="40" height="20" fill="#c9a0dc" stroke="#333" />
<text x="520" y="114" text-anchor="middle" font-size="9">Temp</text>
<text x="320" y="275" text-anchor="middle" font-size="11">Current in coil produces flux; removing current releases the part</text>
<text x="320" y="300" text-anchor="middle" font-size="11">Schematic only; actual geometries vary by manufacturer</text>
</svg>

### Fail-Safe and Safety Design

- **Power or supply loss**: the part is released unless a backup is used. Options include:
  - **Battery or supercapacitor backup** sized to hold the load through a safe set-down time (energy $E = I_{hold}^2 R \, t_{hold}$ plus converter losses).
  - **Hybrid or electro-permanent designs** that hold without power (covered as a separate topic).
  - **Mechanical backup** (forks, safety hooks, catch pins) for suspended loads.
- **Dropped-load hazards**: especially in crane and lifting-magnet use. Lifting magnets fall under lifting-attachment standards; verify applicable regional standards (for example EN 13155 and ISO/EN safety standards for lifting equipment) and load-handling regulations. [Unverified] Requirements differ by region and application.
- **Controller faults**: detect open coil, short circuit, overtemperature, and undervoltage; define a fault reaction (alarm, safe set-down, or motion stop) using safety-rated components where required (for example per ISO 13849).
- **Interlocks**: prevent release while the load is suspended, and prevent activation without part presence where required.
- **Strong magnetic fields**: interfere with pacemakers and other implants, sensors, and electronics. Establish exclusion zones and signage.
- **Personnel safety**: no persons under suspended loads; guarding of robot cells per ISO 10218.
- **Residual magnetism and stray attraction**: unwanted attraction of tools and chips while energized.

### Environmental and Material Considerations

| Condition | Effect | Mitigation |
| --- | --- | --- |
| Hot workpiece | Reduced permeability and force; coil overheating | Duty-cycle limits, temperature sensing, heat shields, high-temperature insulation |
| Oil, coolant, and chips | Added gap, slip, contamination | Wipers, blow-off, chip guards |
| Corrosion and moisture | Insulation degradation, pole rust | Potted coils, sealed housings, corrosion-resistant finishes |
| Stainless and hardened steels | Lower permeability and saturation | Derate; verify material response by test |
| Perforated or slotted parts | Lower effective contact | Larger poles, more modules, recipe-specific current |
| Wide supply-voltage variation | Force variation in voltage-driven coils | Current regulation or feedback |
| EMI | PWM drives generate noise | Shielded cable, filtering, layout discipline |
| Vibration | Wire fatigue and insulation wear | Potting, strain relief |

### Advantages and Limitations

#### Advantages

- Adjustable holding force and fast, controllable release with demagnetization
- Works on perforated, slotted, rough, oily, and porous ferrous parts
- Thin-sheet handling through low-current recipes and narrow pole pitch
- No vacuum system or compressed air required
- Electrical state easy to monitor and log

#### Limitations

- Power dependent: drops the load on power loss unless backed up
- Coil heating limits duty cycle and continuous hold
- Ferromagnetic workpieces only, with strong dependence on thickness, gap, and material
- Larger and heavier than permanent-magnet designs for the same force
- Residual magnetism and chip attraction
- Control electronics and safety concept add cost and complexity

### Design Guidelines

1. **Characterize the part**: material, thickness, surface, temperature, oil condition, mass, and cycle time.
2. **Choose the architecture**: single-coil lifting magnets for thick plate, multi-pole or modular arrays for thin sheet, hybrids where fail-safe hold is needed.
3. **Size for the saturated force** and derate for real gap and material; validate by test.
4. **Design the thermal budget**: define duty cycle, hold-current reduction, and temperature protection.
5. **Choose a drive**: current-regulated PWM with boost and hold phases is a common approach.
6. **Provide fast, safe turn-off** with a proper clamp or active reverse drive, and implement demagnetization.
7. **Instrument** current, temperature, presence, and (optionally) flux.
8. **Define the safe state** for power loss and faults with backup energy or mechanical support.
9. **Prevent double picks** through recipes, pole pitch, and detection.
10. **Document safety**, magnetic-field exposure, and standards compliance.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Weak grip | Air gap, saturation, thin sheet, wrong current | Clean surface, verify contact, adjust current recipe, check material |
| Force falls during long holds | Coil heating (voltage-driven), supply sag | Use current regulation, reduce duty cycle, improve cooling |
| Part sticks after switch-off | Residual magnetism | Apply decaying reverse-polarity pulses, stripper or lift-off |
| Slow release | Diode-only freewheeling, high inductance | Use active reverse voltage or TVS clamp |
| Two sheets picked | Excess current, wide pole pitch | Lower current, narrow pitch, fanning magnets, double-blank detection |
| Overtemperature trips | Excess duty cycle or hold current | Reduce hold current, add cooling, adjust cycle |
| Part slides | Low friction, shear overload | Add stops or guides, reduce acceleration, raise force within limits |
| Load drops on power loss | No backup | Add battery or capacitor backup, mechanical support, or hybrid design |
| Controller faults or EMI | PWM noise, cabling | Shielded cable, filters, grounding |
| Coil open or shorted | Insulation failure, overheating, vibration | Inspect coil, replace, improve thermal and strain relief |

### Related Topics

- Electro-permanent magnet gripper physics and pulse-control electronics
- Magnetic circuit analysis and finite element modelling for gripper optimization
- Lifting-magnet standards, duty ratings, and crane-mounted safety systems
- Demagnetization techniques and residual-magnetism management
- Destacking, fanning magnets, and double-blank detection
- PWM drive design, EMI, and inductive-load switching
- Thermal modelling and protection of coil windings
- Backup power and safe-state design for load-holding actuators
- Hybrid permanent-magnet and coil gripper architectures