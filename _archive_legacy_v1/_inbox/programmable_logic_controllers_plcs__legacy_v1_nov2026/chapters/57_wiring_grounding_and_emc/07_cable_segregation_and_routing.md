## Cable Segregation and Routing


### Purpose and Scope

Cable segregation and routing is the practice of physically separating cables by their electromagnetic character and laying them out so that coupling between noisy and sensitive circuits stays low. Segregation is the cheapest and most reliable EMC measure available, because coupling falls steeply with distance and with the length of parallel run. Shielding, filtering, and grounding then work on a smaller residual problem.

This topic covers:

- Why separation works (coupling physics and the effect of parallel run length)
- Cable classification into compatibility groups
- Separation distances and how they are derived
- Segregation in cabinets, ducts, trays, conduits, and between buildings
- Crossing, bundling, loop-area, and slack-management rules
- Metallic containment (trays, conduit, ducts) and its bonding
- Fieldbus, Ethernet, and drive-cable routing
- Hazardous-area and safety-circuit considerations
- Documentation, installation checks, and troubleshooting

---

### Why Segregation Works

For two parallel conductors, capacitive and inductive coupling both increase with the length of the parallel run and decrease with the spacing between them. Segregation attacks both variables.

**Capacitive coupling** between a noisy conductor and a victim conductor, in the simple lumped model, injects a current:

$$I_n = C_m \frac{dV}{dt}$$

where $C_m$ is the mutual capacitance, which scales roughly in proportion to parallel length $\ell$ and falls as the spacing $d$ grows.

**Inductive coupling** induces a voltage:

$$V_n = M \frac{dI}{dt}$$

where the mutual inductance $M$ also scales with parallel length and falls with spacing. For a single long straight conductor carrying current $I$, the flux density at distance $r$ is:

$$B = \frac{\mu_0 I}{2\pi r}$$

so doubling the distance roughly halves the field that links the victim loop. [Inference] For bundles of cables and real routing geometries the decay with distance is often steeper than $1/r$, because the outgoing and return conductors partly cancel each other's fields, but the exact behavior depends on the layout.

**Example:** A victim loop of area $A = 0.05\ \text{m}^2$ lies in a 50 Hz field produced by a 40 A conductor.

- At $r = 0.05\ \text{m}$: $B = \frac{4\pi\times10^{-7}\times 40}{2\pi\times 0.05} = 160\ \mu\text{T}$, so $V_n = 2\pi \times 50 \times 160\times10^{-6} \times 0.05 \approx 2.5\ \text{mV}$
- At $r = 0.30\ \text{m}$: $B \approx 26.7\ \mu\text{T}$, so $V_n \approx 0.42\ \text{mV}$

Moving the cable six times farther away cuts the pickup by the same factor, which matters for microvolt-level thermocouple signals and has little effect on 24 V digital signals. This is why separation requirements are tied to the sensitivity of the victim circuit.

**Key Points**

- Coupling grows with the length of the parallel run. Where separation is not possible, shorten the parallel section.
- Coupling falls with spacing. A modest increase in distance is often more effective than extra shielding.
- Segregation works for all frequencies and does not depend on shield termination quality.
- Segregation and shielding are complementary. A shielded cable placed next to a power cable is better than an unshielded one, but a segregated shielded cable is best.

---

### Cable Classification

Cables are grouped by how much noise they emit and how much noise they tolerate. Standards such as IEC 61000-5-2, EN 50174-2, and many PLC vendor installation guides use similar groupings. The exact number and naming of groups differs between documents, so use the project's governing standard for formal classification.

| Class | Description | Typical cables | Role |
| --- | --- | --- | --- |
| A: Sensitive analog and measurement | Low-level signals, high impedance, or high gain | Thermocouple, RTD, strain gauge, 4–20 mA, 0–10 V, microphone, load cell, resolver, encoder analog tracks | Victim |
| B: Digital and communication | Digital signals, fieldbus, Ethernet, serial, encoder digital | PROFIBUS, PROFINET, EtherNet/IP, Modbus RTU, CANopen, RS-485, SSI, incremental encoder, 24 VDC sensors | Victim and mild emitter |
| C: Control and auxiliary switching | Switched 24 VDC and AC control for relays, contactors, and valves; unfiltered relay outputs | Coil circuits, solenoid valve lines, motor brake lines, contactor coils up to about 230 V | Moderate emitter |
| D: Power | Mains, motor, and heavy-load supply | AC supply feeds, motor cables, VFD output, transformer secondaries, welding cables, busbars | Emitter |

[Inference] Some documents combine classes or add a fifth group for very noisy sources such as shielded VFD output cable, welding leads, and cables carrying large di/dt. Where such a class exists, treat it as the noisiest group.

```mermaid
flowchart LR
    A["Class A: Sensitive analog"] --- B["Class B: Digital and communication"]
    B --- C["Class C: Control and auxiliary switching"]
    C --- D["Class D: Power and drive output"]
    A -. "Greatest separation" .- D
```

#### Classification Questions

When a cable does not fit neatly into a class, ask:

1. **Does it carry fast edges or large di/dt?** (drive output, switched inductive load, welder) If yes, treat it as an emitter.
2. **Does it carry low-level or high-impedance signals?** If yes, treat it as a victim.
3. **Is it a shielded cable with a noisy conductor inside?** The shield reduces emissions but does not remove them. Keep the class by the conductor inside, then tighten requirements only if the shield is known to be effective.
4. **Does a cable carry both noisy and sensitive conductors?** Do not mix them in the same multi-core cable. Split them into separate cables.

---

### Separation Distances

#### Typical Guideline Values

Separation distances depend on the standard, the cable type, the parallel run length, whether either cable is shielded, and whether a metallic barrier or tray divides them. The following are common starting values found across industrial installation guidance, and they are not a substitute for the project standard or the PLC manufacturer's installation manual. Distances are between the outer surfaces of cables in open air or in non-metallic containment. [Inference] Specific values and their units differ by document; treat these as typical design values only.

| Victim cable class | Aggressor class | Typical minimum spacing, unshielded | Typical minimum spacing, shielded or in separate metal containment |
| --- | --- | --- | --- |
| A (analog) | D (power) | About 200–300 mm or more | About 100 mm or a grounded metal barrier |
| A (analog) | C (control, switched) | About 100–200 mm | About 50 mm or a grounded metal barrier |
| A (analog) | B (digital, comms) | About 50–100 mm | Often permitted in the same shielded bundle or adjacent trays |
| B (digital, comms) | D (power) | About 200–300 mm | About 100 mm or a grounded metal barrier |
| B (digital, comms) | C (control, switched) | About 100 mm | About 50 mm |
| C (control) | D (power) | About 100–200 mm | About 50 mm |

**Rules of thumb that often accompany the table:**

- Increase spacing if the parallel run exceeds about 10–30 m.
- Increase spacing when the power circuit carries high currents, steep edges (VFD output, welders), or when the signal is low-level.
- Reduce spacing only when the cable is properly shielded and terminated, or when a grounded metallic barrier is installed.
- Where runs are very short (for example, within a few tens of centimetres inside a cabinet), distance requirements ease, but crossing rules still apply.

#### Estimating Spacing from Required Attenuation

If a measurement or an analytic estimate gives the coupled noise at a reference spacing $d_0$, a first approximation for noise at spacing $d$ with a magnetic field falling like $1/d$ is:

$$V_n(d) \approx V_n(d_0)\cdot\frac{d_0}{d}$$

**Example:** A signal cable at 50 mm from a power cable picks up 4 mV. The acceptable limit is 0.5 mV.

$$d \approx 50 \times \frac{4}{0.5} = 400\ \text{mm}$$

[Inference] This is a first-order estimate assuming simple inverse-distance behavior. Real layouts with a return conductor in the same bundle fall faster, and layouts with metallic structures nearby can behave differently. Validate by measurement where the signal is critical.

#### Effect of Parallel Length

The coupled noise is approximately proportional to parallel length $\ell$ for electrically short runs:

$$V_n \propto \ell$$

**Example:** A run with 20 m of parallel routing at a given spacing couples about twice as much as a 10 m run at the same spacing. Halving the parallel length is therefore equivalent, to first order, to a halving of the coupling, so rerouting a cable to avoid a long parallel run is often more effective than adding distance on the same run.

---

### Routing Inside the Control Cabinet

#### Zoning the Cabinet

Divide the cabinet into zones by function. A well-zoned cabinet makes segregation straightforward because cables follow the zone boundaries.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Control Cabinet Zoning and Cable Routing (svg_diagram)</title>
<text x="20" y="24" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Control Cabinet Zoning and Cable Routing (svg_diagram)</text>
<rect x="30" y="44" width="700" height="380" rx="4" />
<text x="40" y="62" fill="currentColor" stroke="none" font-size="11">Metal cabinet with bonded mounting plate</text>
<rect x="50" y="76" width="200" height="270" />
<text x="150" y="96" fill="currentColor" stroke="none" text-anchor="middle" font-weight="bold">Power zone</text>
<rect x="70" y="112" width="70" height="40" />
<text x="105" y="136" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Main breaker</text>
<rect x="160" y="112" width="70" height="40" />
<text x="195" y="136" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">VFD</text>
<rect x="70" y="170" width="70" height="40" />
<text x="105" y="194" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Contactors</text>
<rect x="160" y="170" width="70" height="40" />
<text x="195" y="194" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">24 V PSU</text>
<rect x="280" y="76" width="200" height="270" />
<text x="380" y="96" fill="currentColor" stroke="none" text-anchor="middle" font-weight="bold">Control zone</text>
<rect x="300" y="112" width="160" height="60" />
<text x="380" y="146" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">PLC CPU and I/O modules</text>
<rect x="300" y="190" width="160" height="40" />
<text x="380" y="214" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Relay and interface modules</text>
<rect x="510" y="76" width="200" height="270" />
<text x="610" y="96" fill="currentColor" stroke="none" text-anchor="middle" font-weight="bold">Field-wiring zone</text>
<rect x="530" y="112" width="160" height="40" />
<text x="610" y="136" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Analog and sensor terminals</text>
<rect x="530" y="170" width="160" height="40" />
<text x="610" y="194" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Shield bar and cable clamps</text>
<line x1="50" y1="366" x2="710" y2="366" stroke-width="3" />
<text x="380" y="384" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Bonded metal mounting plate (equipotential reference)</text>
<path d="M110 76 L110 60 L650 60" stroke-dasharray="6 4" />
<text x="400" y="408" fill="currentColor" stroke="none" text-anchor="middle" font-size="11">Power cables enter and leave on one side; signal cables enter and leave on the opposite side</text>
</svg>

**Typical layout principles:**

- Place power devices (breakers, VFDs, contactors, transformers, power supplies) in one zone and PLC modules in a separate zone.
- Mount noisy devices at the top or on one side of the cabinet, and sensitive electronics on the opposite side. Heat rising from drives also benefits from a top location.
- Bring power cables in through one side of the cabinet and field signal cables in through the opposite side or a separate gland plate.
- Mount the PLC on the same bonded back plate as the shield bar so the shield can be terminated directly where the cable enters.
- Keep the 24 VDC supply wiring for the PLC separate from the mains feed to drives and contactors.

#### Wiring Ducts

- Use separate ducts for each cable class, or one duct with a metallic divider connected to the back plate.
- Do not mix power conductors and analog signal conductors in one duct unless a continuous grounded metal barrier separates them.
- Keep a clear margin from the duct to noisy devices. [Inference] Many installers use at least 50–100 mm from a signal duct to a VFD or contactor, but the manufacturer's installation guide governs.
- Avoid filling ducts to more than the recommended fill factor, because crowded ducts force cables into close contact and complicate later changes. Typical practice is a fill factor of about 40–50% unless the duct manufacturer specifies otherwise.

#### Wire Management Inside Cabinets

- Keep wire runs short and run them along the grounded back plate. The metal surface reduces loop area and gives a nearby return path for high-frequency currents.
- Twist signal conductors in pairs, and twist the outgoing and return conductors of any switched DC load to reduce the loop area.
- Keep outgoing and return conductors of a circuit together, so the enclosed loop area is minimal. The induced voltage is proportional to loop area, so separating the two conductors by a large gap produces a large antenna.
- Do not run a conductor in a loop around the cabinet door or around the back plate.
- Route door-mounted devices (pushbuttons, HMIs) through a flexible, bundled harness that is bonded to the door and the cabinet frame, to avoid wires acting as antennas across the hinge.
- Use ferrule-terminated cables dressed neatly. Do not leave excess conductor length coiled inside the cabinet, because the coil behaves as an inductor and a pickup loop.

---

### Routing Outside the Cabinet

#### Cable Trays, Ladders, and Troughs

Metallic trays provide partial shielding and serve as a low-impedance return path if properly bonded. Typical practice:

- Use separate trays for different cable classes, or use a single tray with a continuous metal divider.
- When sharing one tray without a divider, apply the spacing table above.
- Place the most sensitive cables at the bottom or in the corner of the tray against the wall, where the metal side surrounds them, and place power cables in the opposite corner or a separate tray.
- Where a tray runs in parallel with a power tray, stack them with a spacing as per the table, or place them on opposite sides of a supporting structure.
- Bond every tray section with short, wide, low-impedance connections at joints, and bond the tray to the building steel or the earthing system at both ends and at regular intervals. Rely on the bonding conductor or the tray itself, not on loose jumper wires, at high frequency.
- Use closed (solid-sided and covered) trays or conduit for the most sensitive signals or the noisiest power cables where practical.

**Tray-type effectiveness (qualitative):**

| Containment | Electric-field screening | Magnetic-field screening | Comment |
| --- | --- | --- | --- |
| Open ladder (steel) | Low | Low | Mostly mechanical support |
| Perforated tray (steel) | Moderate | Low to moderate | Better with a cover |
| Solid-bottom tray with cover (steel) | High | Moderate to high | Preferred for sensitive circuits |
| Steel conduit (threaded, rigid) | Very high | High | Best magnetic screening at low frequency |
| Aluminum conduit or tray | High | Lower at power frequency | Non-magnetic, so low-frequency magnetic screening is weaker, though it is excellent for RF and electric fields |
| Plastic tray or conduit | None | None | Provides only spacing |

[Inference] Steel provides better low-frequency magnetic screening than aluminum because of its permeability, whereas aluminum's higher conductivity helps at higher frequencies. Actual performance depends on wall thickness, joint quality, and tray fill.

#### Conduit

- Use rigid metal conduit or EMT with proper bonding fittings for signal cables that must pass through noisy areas.
- Do not mix power and signal cables in the same conduit unless the cables are rated, shielded, and permitted by code for that configuration.
- Maintain electrical continuity along the entire length of the conduit, including at fittings, junction boxes, and couplings. Install bonding jumpers where couplings do not guarantee continuity.
- Do not use flexible conduit with a plastic jacket as a shielding conduit without an integral metallic layer and proper terminations.
- Do not run a shielded cable's drain wire out through a conduit connector, because it breaks the conduit's shielding function.

#### Underground Duct Banks and Trenches

- Separate cable classes into different ducts within the bank, with the most sensitive circuits in the duct farthest from power.
- Use concrete or soil as a spacer between power and signal ducts. Typical practice places signal ducts a minimum of several tens of centimetres from power ducts, subject to local codes.
- For long runs between buildings, use fibre-optic cable for critical communication and for analog signals via digital transmitters, because fibre has no electrical continuity and no susceptibility to EMI or ground potential differences.

#### Between Buildings and Machines

- Long cables between separately earthed structures are exposed to ground potential differences and surges. Bond the structures with a parallel equipotential conductor, or use fibre optic or isolated signal paths.
- Route signal cables through a defined entry point and install surge protection at the building entry.
- Avoid overhead runs for signal cables, or use shielded and armored cable with surge protection at both ends.

---

### Crossings, Bundling, and Parallel Runs

#### Crossing Cables

When a signal cable must cross a power cable:

- Cross at 90°. At a right angle the coupled flux from a straight conductor is nearly perpendicular to the plane of the victim loop's sensitive area, so mutual inductance falls to approximately zero in the ideal geometry.
- Maintain at least the minimum spacing at the crossing point, or use a metal barrier.
- Keep the crossing distance short. Do not allow the cables to run diagonally in parallel for long distances.

```mermaid
flowchart TD
    A["Signal cable must cross power cable"] --> B{"Can routes be arranged to avoid crossing?"}
    B -->|"Yes"| C["Reroute to avoid crossing"]
    B -->|"No"| D["Cross at 90 degrees"]
    D --> E{"Spacing at crossing at least minimum?"}
    E -->|"No"| F["Add grounded metal barrier or raise spacing"]
    E -->|"Yes"| G["Keep crossing short and secure both cables"]
    F --> G
```

#### Bundling and Tying

- Bundle cables of the same class together, and tie bundles at intervals appropriate for the cable weight and type.
- Do not bundle power cables with signal cables, even if the bundle is tied tightly.
- For paralleled runs of multi-phase power cables (such as three-phase), lay the phases in a symmetric (trefoil or flat-with-grouping) arrangement and keep the phases of each circuit together. This reduces the net external magnetic field. Where several three-phase circuits are paralleled, lay them in repeating phase groups instead of separating each phase into its own group.
- Keep the outgoing and return conductors of any DC supply together in the same cable or tightly bundled. The return current flowing alongside the outgoing conductor cancels most of the external field.

#### Loop Area

The voltage induced in a wiring loop by an external alternating field is proportional to its area:

$$V_n = 2\pi f B A$$

**Example:** A 24 VDC sensor with its supply and signal conductors run apart creates a loop of 0.3 m². In a 50 Hz field of 20 µT:

$$V_n = 2\pi \times 50 \times 20\times10^{-6} \times 0.3 \approx 1.9\ \text{mV}$$

If the same conductors are twisted together, the effective loop area reduces to a small fraction of that value, and the pickup falls accordingly. [Inference] Practical reductions of the order of 10× to 100× are commonly cited for well-twisted pairs, but the actual value depends on twist rate and uniformity.

#### Slack and Excess Length

- Do not coil excess cable. A coil is an inductor and an antenna. If slack must be stored, fold it in a flat figure-eight, or cut the cable to the correct length at installation.
- Never coil a shielded power cable (such as a VFD motor cable) inside a cabinet for slack. The coil's inductance and the extra loop area degrade the cable's performance.
- Coil flexible cables (such as those on moving machines) only to the manufacturer's bend-radius and rated flexing practice.

---

### Special Cable Groups

#### Variable Frequency Drive and Servo Cables

VFD output cables are the strongest source of conducted and radiated EMI within a typical machine.

- Use a symmetrical shielded motor cable (three phase conductors plus symmetric protective earth conductors with an overall shield) and terminate the shield 360° at both the drive and the motor.
- Keep the drive-to-motor cable as short as practical and always shorter than the drive manufacturer's stated maximum.
- Route the motor cable apart from all signal cables. Maintain at least 300 mm (and preferably more) from sensitive signal cables and cross at 90° when crossing is unavoidable. [Inference] Manufacturer guides typically cite values between about 200 mm and 500 mm; use the drive's installation manual as the governing figure.
- Do not route more than one VFD motor cable in the same unshielded bundle with another, unless the manufacturer permits it.
- Keep the VFD input (line) cable separate from the output (motor) cable. The input cable carries harmonics and the output carries fast edges, and bundling them transfers noise from the output to the input, where it bypasses the line filter.
- Run the motor cable within its own metallic tray or conduit if the plant has a large number of drives.
- Route feedback cables (encoder and resolver) separately from the motor cable, and use separate shielded cable for each, with 360° shield termination at the drive end.

#### Fieldbus and Industrial Ethernet Cables

- Treat fieldbus and Ethernet cables as class B. Keep them in dedicated containment or spaced from class C and D cables according to the project's guidance.
- Follow the protocol's installation guide for minimum bend radius, maximum segment length, and permitted number of connectors.
- Keep the shield continuous through every connector and junction. Use industrial connectors (such as M12 or shielded RJ45 with metal housings) in harsh environments.
- Where a fieldbus cable must pass a noisy area, use shielded cable in metal conduit or tray, or substitute fibre optic cable.
- Avoid parallel routing of two different networks on the same tray without agreed spacing, particularly for redundant networks, where physical separation also protects availability.
- Do not exceed the maximum cable length or mix cable types within a segment. Specific rules vary by protocol and are published by the respective organization.

#### Analog and Instrumentation Cables

- Use individually shielded twisted pairs or twisted triples for low-level signals, with a shield termination scheme chosen according to the signal and grounding conditions.
- Run analog and thermocouple cables in their own trays or conduits whenever feasible.
- Use thermocouple extension cable of the correct type, and do not break the cable with copper wire.
- Keep intrinsically safe cables physically separate from non-intrinsically safe cables, as required by the hazardous-area standard.

#### 24 VDC Discrete I/O Cables

- Digital inputs and outputs of the same type can share a multi-core cable.
- Do not mix input and output conductors in the same multicore cable when output conductors switch inductive loads or high currents. Shielded multicore cable that mixes both is less effective at preventing crosstalk, and the output-to-input coupling can cause false inputs.
- For long runs, consider placing a remote I/O block near the field device, then run only a network cable back to the cabinet.

#### Encoders and High-Speed Pulse Signals

- Use shielded twisted-pair cable with differential signaling where the device supports it (for example, RS-422 line drivers on incremental encoders).
- Keep pulse cables short and separate from power and motor cables.
- Where an encoder is on a motor with a VFD, take extra care to separate the encoder cable from the motor cable and terminate shields as described by the drive and encoder manufacturers.

#### Safety Circuit Cables

- Route safety-related wiring (emergency stop, safety light curtains, safety door interlocks) so that a single fault in one cable cannot disable both channels of a redundant circuit. Dual-channel safety cables are commonly run in the same cable but must be of a type that supports fault exclusion or diagnostic coverage per the relevant machinery safety standard.
- Keep safety circuits away from sources of EMI that could induce false signals, and follow the safety device manufacturer's installation requirements.
- [Inference] Where the safety function relies on cross-fault detection, routing of both channels in one multicore cable is usually acceptable, but confirm against the safety relay or safety PLC manual and the applicable standard.

---

### Metallic Containment and Bonding

Metallic containment improves segregation only if it is electrically continuous and bonded.

- **Bonding frequency:** bond the tray, duct, or conduit at both ends and at every joint. [Inference] Many installation guides recommend bonding at intervals of a few metres along long runs, depending on the frequency range of concern.
- **Joint quality:** use bonding straps with a low length-to-width ratio (wide, flat braid) or bolted joint plates with serrated washers cutting through paint and galvanizing. Round wire jumpers have much more inductance than flat braid at high frequency.
- **Do not use the tray as the only safety earth.** Follow the applicable electrical code for protective earth conductors.
- **Cable entry:** bond the tray or conduit directly to the cabinet where it enters, using a bonding gland, hub, or clamp, so the screening effect continues into the enclosure and the shield bar.
- **Transitions:** where a metal tray transitions to plastic or air, keep the cable class separation, because the screening function stops at the transition.
- **Mixed metals:** consider galvanic corrosion at joints between dissimilar metals, and use appropriate hardware.

**Effectiveness of a continuous metallic tray (qualitative):** A grounded metal tray with a cover can reduce high-frequency electric-field coupling very strongly, and low-frequency magnetic coupling moderately (steel) to weakly (aluminum). A discontinuous or unbonded tray provides much less reduction and may resonate at frequencies related to its length. [Inference] The resonance behavior depends on the tray length, the bonding positions, and the surroundings.

---

### Routing and Segregation Decision Process

```mermaid
flowchart TD
    A["List every cable and its function"] --> B["Assign class A, B, C, or D"]
    B --> C["Define zones in cabinet and routes in plant"]
    C --> D{"Do cables of different classes share a route?"}
    D -->|"No"| E["Verify route lengths and entry points"]
    D -->|"Yes"| F{"Can they be separated by distance?"}
    F -->|"Yes"| G["Apply minimum spacing from guideline"]
    F -->|"No"| H{"Can a grounded metal barrier or separate tray be used?"}
    H -->|"Yes"| I["Install bonded metal divider or separate containment"]
    H -->|"No"| J["Use shielded cable, shorten parallel run, or use fibre"]
    E --> K["Specify crossings at 90 degrees"]
    G --> K
    I --> K
    J --> K
    K --> L["Document in cable schedule and drawings"]
    L --> M["Inspect and test after installation"]
```

---

### Worked Example: Routing a Packaging Line

**Scenario:** A PLC cabinet controls a packaging line. It has a 15 kW VFD-driven conveyor motor 18 m from the cabinet, six 4–20 mA pressure transmitters up to 25 m away, a PROFINET network to two remote I/O stations, and 24 VDC solenoid valves.

**Step 1: Classification.**

| Cable | Class |
| --- | --- |
| Mains feed and VFD motor cable | D |
| Solenoid valve cables | C |
| PROFINET cables | B |
| 4–20 mA transmitter cables | A |

**Step 2: Routing plan.**

- Place the VFD in the power zone on the same bonded plate and mount the PLC in the opposite zone.
- Route the motor cable in its own steel tray, with 360° shield termination at both the VFD and the motor.
- Run the 4–20 mA cables in a separate covered tray on the opposite side of the aisle, with at least 300 mm of clearance from the motor cable tray.
- Run the solenoid cables in the same tray as the PROFINET cable only if a metal divider is installed. Otherwise use separate trays or maintain the class C–B spacing.
- Cross the motor cable tray at one point only, at 90°, using a bridge with a continuous metal barrier.
- Terminate all shields at the shield bar at the cable entry, and bond the trays to the cabinet frame.

**Step 3: Check against the spacing table.**

| Pair | Specified spacing or arrangement | Guideline value (typical) | Result |
| --- | --- | --- | --- |
| A to D (analog to motor cable) | 300 mm and separate metal trays | About 100–300 mm | Meets |
| B to D (PROFINET to motor cable) | Separate trays | About 100–300 mm | Meets |
| A to C (analog to solenoid) | Separate trays | About 50–200 mm | Meets |
| B to C (PROFINET to solenoid) | Metal divider | About 50–100 mm | Meets |

**Step 4: Document.** Enter the routes, spacing, and containment in the cable schedule so that future modifications preserve the separation.

---

### Installation Practices and Quality Checks

**During installation:**

- Mark every cable at both ends with its class, ID, and destination.
- Do not pull signal cables with power cables through the same conduit or sleeve.
- Respect minimum bend radius (commonly a multiple of the outer diameter, typically 6–10× for flexible multicore and larger for shielded or fibre cables, but follow the cable datasheet).
- Avoid over-tightening cable ties on twisted-pair and fieldbus cables, because crushing alters impedance.
- Secure cables so that they cannot move against sharp edges, and use grommets or glands at enclosure entries.
- Keep cable runs away from heat sources, vibration, and mechanical damage, within the temperature rating of the cable.

**Post-installation checks:**

- Visual inspection against the cable schedule for class, spacing, and crossings.
- Continuity and bonding measurement of metallic trays and conduits.
- Shield continuity and isolation checks, per the shield scheme.
- Functional testing with the plant running at representative loads, including drive start-up and stop, and watching analog values, communication error counters, and fault logs.
- Record results as a baseline for later comparison.

---

### Troubleshooting Segregation Problems

| Symptom | Likely routing cause | Corrective action |
| --- | --- | --- |
| Analog value moves when a drive starts | Signal cable parallel to motor or line cable | Increase spacing, cross at 90°, add grounded barrier, shorten parallel run |
| Hum on analog signal at mains frequency | Signal cable close to power feed or large loop area | Use twisted pair, reduce loop area, increase spacing |
| Digital input flickers when a nearby contactor switches | Control and input wiring bundled together | Separate into different ducts, add coil suppression at the contactor |
| Fieldbus errors rise when a welder runs | Network cable parallel to welding leads or in plastic containment | Reroute away, use metal tray, check shield continuity |
| Problems after a machine modification | New cables placed in the wrong tray or bundle | Review against the cable schedule and reroute |
| Intermittent faults when doors move | Door-mounted device wiring loops or unbonded door | Use bundled, bonded harness, bond door to frame |
| Noise rising with tray fill over the years | Overfilled tray with mixed classes | Audit and re-segregate, add dividers or a new tray |

**Diagnostic approach:**

1. Identify which cable shows the problem and which cable(s) run closest to it.
2. Temporarily increase the spacing, or operate the suspect source on and off, and observe the effect.
3. Measure noise on the victim cable with a current probe or an oscilloscope, referencing a short ground lead.
4. Correct the routing first, since it is generally the cheapest remedy, and then reassess shielding, grounding, and filtering.

---

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Running power and analog cables in the same duct without a barrier | Coupled hum and switching noise |
| Letting signal cables follow a VFD motor cable for the full run | Coupling proportional to parallel length |
| Crossing at shallow angles over long distances | Large effective parallel run |
| Mixing input and output conductors in one multicore cable | Crosstalk and false inputs |
| Coiling excess cable | Inductive loops and antennas |
| Unbonded or discontinuous metal tray | Little or no screening, and possible resonance |
| Using the tray lid as a loose, unbonded piece | No screening at high frequency |
| Separating conductors of one circuit | Large loop area and high pickup |
| Treating shielded cable as a license to ignore spacing | Residual coupling still present, especially at low frequency |
| Failing to update the cable schedule after changes | Gradual erosion of segregation over the life of the plant |

---

### Standards and References

These documents are commonly applied. Editions and applicability vary by region and industry:

- **IEC 61000-5-2:** installation and mitigation guidelines for earthing and cabling
- **EN 50174-2 and EN 50174-3:** cabling installation planning and practices, including separation from power cables
- **ISO/IEC 11801:** generic cabling for customer premises
- **IEC 60204-1:** electrical equipment of machines, including wiring practices
- **IEC 61800-3:** EMC requirements for adjustable-speed drive systems
- **PROFIBUS and PROFINET installation guidelines (PI), ODVA EtherNet/IP planning and installation guide:** network-specific routing rules
- **NFPA 70 (NEC) and local electrical codes:** conduit, tray, and cable-class rules for North America
- **Manufacturer installation manuals (PLC, VFD, and encoder vendors):** governing for product-specific distances and routing

---

**Conclusion**

Cable segregation and routing reduce interference at the source of coupling by controlling how far apart cables run and how long they run together. Classify cables by emission and sensitivity, zone the cabinet, keep different classes in separate ducts or trays, cross at right angles, minimize loop area, bond all metallic containment, and keep excess length out of coils. Treat distance, barriers, and shielding as complementary layers: choose the cheapest layer that meets the immunity requirement of the most sensitive circuit, and document the routing so that later changes do not erode it.

**Related Topics**

- Shielding and shield termination
- Electromagnetic interference sources
- Grounding and equipotential bonding in control cabinets
- Cabinet layout and thermal design for PLC panels
- Twisted-pair design and differential signaling
- VFD installation practice and motor cable selection
- Fibre-optic links for noisy or long-distance connections
- Cable schedules, labeling, and documentation
- Hazardous-area wiring and intrinsically safe circuit segregation
- Surge protection and entry-point protection for field cables