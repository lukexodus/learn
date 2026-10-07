## Tubing, Fittings, and Flow Sizing


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. It is fed by fluid-power utilities, mainly compressed air, vacuum, and hydraulic oil, and sometimes coolant or process gas. Tubing and hoses carry the media, fittings join conductors to ports and to each other, and flow sizing ensures each actuator receives enough flow at enough pressure to meet cycle time and force requirements.

The same relationships apply across media. Flow capacity is set by the smallest restriction in the series path, which is often a fitting, coupling, or tool-changer pass-through rather than the tube itself. Pressure drop rises steeply as bore shrinks and velocity rises. Mechanical routing (bend radius, twist, abrasion) governs whether the conductor survives on a moving robot.

**Key Points**

- Size from required flow and allowable velocity, then verify with a pressure-drop calculation. Do not size from port thread size.
- For turbulent flow in smooth tube at fixed flow rate, pressure drop scales roughly as $\Delta p \propto Q^{1.75} d^{-4.75}$. A modest increase in inner diameter (ID) cuts pressure drop sharply.
- Fittings, quick couplings, and tool-changer pass-throughs frequently dominate the restriction in small-bore tooling circuits. Use manufacturer flow data (Cv, Kv, or sonic conductance and critical pressure ratio) for every element.
- Thread standards (NPT, BSPP, BSPT, metric, SAE O-ring boss) look similar but are not interchangeable. Mixing them causes leaks and thread damage.
- Placing the valve near the actuator reduces dead volume, improves response time, and shortens the high-flow tube run.
- Ratings (pressure, temperature, vacuum, chemical compatibility) are manufacturer-, size-, and temperature-dependent. The tables below give representative values only. Verify against datasheets.

### Media and Typical Operating Ranges

| Medium | Typical EOAT Range | Notes |
| --- | --- | --- |
| Compressed air | 4–8 bar(g) supply, 6 bar(g) nominal | Quality per ISO 8573-1 classes. Moisture and particulates drive wear and icing. |
| Vacuum (ejector or pump) | Up to roughly −90 kPa(g) | Flow is volumetric at low pressure, so tubing velocity is much higher than at atmospheric pressure for the same mass flow. |
| Hydraulic oil | Roughly 50–210 bar in compact tooling, up to 350 bar in some systems | Mineral oil (ISO VG 32/46) is typical. Seal and hose compatibility depend on fluid type. |
| Water or coolant | Low to moderate pressure | Corrosion, hydrolysis of some polyurethanes, and biofilm affect material choice. |
| Process or inert gas | Application dependent | Permeation and purity may require PTFE, FEP, or stainless tube. |

### Tubing

#### Material Selection

| Material | Typical Pressure at 20 °C* | Typical Temperature Range* | Characteristics | Typical EOAT Use |
| --- | --- | --- | --- | --- |
| Polyurethane (PU), polyether grade | Up to about 10 bar (≈145 psi) for standard wall | About −20 to +60 °C (some grades higher) | Flexible, abrasion resistant, good kink recovery. Resists hydrolysis (moisture and warm humid conditions). | Dress packs, gripper and vacuum leads |
| PU, polyester grade | Similar to polyether | Similar | Better oil and fuel resistance. More prone to hydrolysis in warm, humid conditions. | Oily environments |
| Polyamide (PA11/PA12) | Often 10–25 bar or more, wall dependent | About −40 to +80 °C | Stiffer, higher pressure, good chemical resistance, holds shape. | Fixed runs on tooling frames |
| Polyethylene (PE) | Low to moderate, size dependent | Narrow | Low cost, chemically inert, stiff. | Static low-pressure lines |
| Reinforced or braided PU/PVC | Higher pressure and vacuum resistance | Varies | Resists collapse under vacuum and kinking. | Vacuum mains, larger-bore runs |
| FEP / PFA / PTFE | Moderate (PTFE can cold-flow under clamping load) | Up to roughly 200 °C and above, grade dependent | Excellent chemical and temperature resistance. Stiff. | Process gas, aggressive media |
| Silicone | Low | Wide | Soft and flexible. Collapses easily under vacuum. Can contaminate paint-sensitive processes. | Food, medical, low-pressure |
| Stainless steel (316/316L) tube | Hundreds of bar | Wide | Rigid, strong, corrosion resistant. Needs compression or face-seal fittings. | High-pressure hydraulics, washdown |
| Copper / aluminum tube | Moderate | Moderate | Work-hardens and fatigues under vibration. Use for static runs. | Coolant, fixed manifold lines |
| Thermoplastic or rubber hydraulic hose (wire or textile braid) | Roughly 70–350 bar, construction and size dependent | Fluid and hose dependent | Flexible high-pressure conductor, mass and stiffness increase with pressure rating. | Hydraulic tooling, dynamic routing |

*Representative ranges only. Pressure and temperature ratings vary by manufacturer, wall series, size, and temperature. Verify against the datasheet for the specific part.

#### Dimensions and Designations

Pneumatic tube is specified by **outer diameter × inner diameter (OD × ID)**, because push-to-connect fittings seal on the OD.

| Metric (OD × ID, mm) | Inner Area (mm²) | Common Inch Equivalent |
| --- | --- | --- |
| 3 × 2 | 3.14 | 1/8" OD |
| 4 × 2.5 | 4.91 | 5/32" OD × 0.098" |
| 6 × 4 | 12.57 | 1/4" OD × 0.170" |
| 8 × 6 | 28.27 | 5/16" OD × 0.215" (also 3/8" OD × 0.250") |
| 10 × 8 | 50.27 | 3/8" OD × 0.250" |
| 12 × 9 | 63.62 | 1/2" OD × 0.375" |

Metric and inch tubes are not interchangeable even when close in size. 6 mm and 1/4" (6.35 mm), and 4 mm and 5/32" (3.97 mm), differ enough to cause leaks or pull-out in push-in fittings. Wall series also varies between manufacturers, so the same OD can have a different ID.

Hydraulic hose and fittings use **dash sizes**, in sixteenths of an inch. For hose, the dash number is the nominal ID. For tube fittings, it corresponds to the tube OD.

| Dash Size | Fraction | Approx. Hose ID (mm) |
| --- | --- | --- |
| -3 | 3/16" | 4.8 |
| -4 | 1/4" | 6.4 |
| -5 | 5/16" | 7.9 |
| -6 | 3/8" | 9.5 |
| -8 | 1/2" | 12.7 |
| -10 | 5/8" | 15.9 |
| -12 | 3/4" | 19.1 |
| -16 | 1" | 25.4 |

#### Pressure Rating, Temperature Derating, and Safety Factors

- Rated working pressure decreases as temperature rises. Thermoplastic tubing typically retains only a fraction of its 20 °C rating near its upper temperature limit [Inference: the exact fraction varies by polymer and manufacturer]. Use the manufacturer derating curve.
- Hydraulic hose is commonly specified with a burst-to-working-pressure ratio of about 4:1, but the ratio depends on the standard and construction. Confirm for the specific hose.
- For metal tube, the Barlow relation gives an estimated allowable internal pressure:

$$P = \frac{2\,S\,t}{D}$$

where $S$ is allowable stress, $t$ is wall thickness, and $D$ is OD.

**Example**

For 12 mm OD × 1.5 mm wall stainless tube with an assumed allowable stress of 115 MPa (illustrative only; use code tables or manufacturer ratings):

$$P = \frac{2 \times 115 \times 1.5}{12} = 28.75\ \text{MPa} \approx 287\ \text{bar}$$

Manufacturer working-pressure ratings for the tube and the fitting type govern, and the fitting is often the lower limit.

#### Dynamic Routing on Robots

| Concern | Guidance |
| --- | --- |
| Minimum bend radius | Flexible PU is commonly rated around 3–6 × OD static. Nylon and PTFE need more. Dynamic (repeatedly flexing) radius should be larger than the static value. Use the datasheet figure. |
| Torsion | Tube twisted along its axis kinks and fatigues. Route through hollow wrists, allow slack for axis rotation, or use rotary unions. |
| Abrasion and spatter | Use protective sleeves, spatter-resistant or flame-retardant jackets near welding, and abrasion guards at contact points. |
| Strain relief | Clamp tubes at fitting exits so flexing occurs in a free length, not at the fitting collet. |
| Coiled tube | Gives compact slack for limited travel. Extended length is much greater than relaxed length, so account for the added flow resistance. |
| Mass | Hose under pressure is stiff and heavy, and fluid adds mass. Include conductor and fluid mass in payload and inertia budgets. |
| Environment | Check coolant, cutting oil, UV, ozone, and washdown chemistry against the tube polymer. Paint-shop applications may require silicone-free parts. |
| Identification | Color-code or label by function to prevent cross-connection. |

### Fittings

#### Categories

| Category | Typical Use |
| --- | --- |
| Push-to-connect (push-in) | Pneumatic and vacuum tubing up to the manufacturer's rated pressure |
| Compression (single or twin ferrule) | Stainless and PTFE tube, instrumentation lines |
| Hydraulic tube and hose fittings (JIC, ORFS, DIN 24° cone, ORB) | Hydraulic circuits |
| Hose barb with clamp | Low-pressure and vacuum soft tubing |
| Quick disconnect couplings | Frequent tool changes, service disconnects |
| Rotary unions and swivel joints | Continuous or large-angle rotation |
| Manifolds, bulkhead, banjo fittings | Compact distribution on tooling |
| Flow-control and check-valve fittings | Local speed control, hold on supply loss |

#### Push-to-Connect Fittings

A push-in fitting holds the tube with a collet of stainless teeth and seals on the tube OD with an elastomer ring. Pressing the release ring frees the collet.

**Installation Procedure**

1. Depressurize and exhaust the circuit.
2. Cut the tube square with a purpose-made tube cutter. Angled or crushed ends leak.
3. Inspect the tube end for scoring, flats, or deformation. Discard damaged lengths.
4. Push the tube in until it bottoms against the internal stop, then pull gently to confirm it is locked.
5. To release, press the collet square and evenly while pulling the tube.

**Selection Notes**

- Use a fitting rated for the tube OD standard (metric versus inch) in use.
- Soft or thin-wall tube may need a supporting insert for reliable sealing. Check the fitting manufacturer's requirement.
- For vacuum service, use fittings rated for vacuum, because some push-in designs seal differently under vacuum than under pressure.
- Internal bore of compact push-in fittings is often smaller than the tube ID [Inference: varies widely by design]. Use the manufacturer's flow data when the fitting is in a high-flow path.
- Body materials include nickel-plated brass, stainless steel, and engineering plastics such as PBT or PA. Plastic bodies save mass but typically carry lower pressure and temperature ratings.

#### Threaded Ports and Sealing

| Standard | Example Designation | Thread Form | Flank Angle | How It Seals |
| --- | --- | --- | --- | --- |
| NPT / NPTF | 1/4 NPT, 18 TPI | Tapered | 60° | Thread interference plus sealant (NPTF dryseal thread is designed to seal with less sealant) |
| BSPT (R / Rc) | 1/4 R, 19 TPI | Tapered | 55° | Thread interference plus sealant |
| BSPP (G) | G1/4, 19 TPI | Parallel | 55° | Bonded seal, O-ring, or sealing washer. The threads themselves do not seal. |
| Metric | M5×0.8, M7×1, M3×0.5 | Parallel | 60° | Gasket, O-ring, or sealant |
| UN/UNF (SAE O-ring boss) | 7/16-20 UNF | Parallel | 60° | O-ring on the boss face |

**Compatibility Warnings**

- 1/4 NPT (18 TPI, 60°) and G1/4 (19 TPI, 55°) can start threading by hand and then bind, leak, and damage both parts. At 1/2", NPT and BSP share 14 TPI but differ in flank angle, so they are still incompatible.
- Do not rely on tape to rescue a mismatched thread.
- PTFE tape on tapered threads can shred and migrate into valves and cylinders. Anaerobic pipe sealants or pre-applied thread sealant are common alternatives. Follow component manufacturer guidance, and keep tape off the first thread.
- Parallel threads with an elastomer seal (BSPP, ORB, metric with O-ring) need a correctly seated seal and a clean sealing face, and should not be over-torqued.
- Tighten to manufacturer torque or flats-from-resistance values. Over-tightening plastic and aluminum ports cracks them.

#### Hydraulic Fitting Families

| Type | Sealing Mechanism | Typical Standard | Notes |
| --- | --- | --- | --- |
| 37° flare (JIC) | Metal-to-metal cone seat | SAE J514, ISO 8434-2 | Common in North America. Sensitive to over- and under-torque and to vibration. |
| O-ring boss (ORB) | O-ring on straight-thread port | SAE J1926, ISO 11926 | Reliable port seal. Avoids tapered-thread leak paths. |
| O-ring face seal (ORFS) | O-ring compressed on flat face | SAE J1453, ISO 8434-3 | Very low leakage. Common on robots and compact tooling. |
| 24° cone (DIN 2353) | Cutting ring bites into tube and seats in cone | ISO 8434-1 | European standard. Light (L) and heavy (S) series for different pressure ranges. Tube presetting is required. |
| Split flange (Code 61/62) | Flange with O-ring | SAE J518, ISO 6162 | Large bore, uncommon on small tooling. |
| NPT tapered | Thread interference plus sealant | ASME B1.20.1 | Prone to leakage. Avoid in hydraulic circuits where alternatives exist. |
| Twin-ferrule compression | Two ferrules grip and seal | Manufacturer specific | Used on stainless instrumentation tube. |

Do not mix fitting families, for example by forcing a 24° cone nut onto a 37° flare, since the mismatched cones will not seal reliably.

#### Quick Disconnect Couplings and Tool-Changer Interfaces

Tool changers pass air, vacuum, and fluid through modular couplings so the EOAT can be swapped.

- **Poppet-style** couplings close both halves when disconnected, limiting fluid loss and air release.
- **Flat-face** couplings (ISO 16028) minimize air inclusion and spillage in hydraulic service.
- ISO 7241 covers hydraulic quick-action couplings. ISO 6150 covers pneumatic couplings, and profile designations differ by region and manufacturer. Confirm compatibility between plug and socket.
- Couplings add a restriction. Their Cv or Kv is often much lower than the tube feeding them, so include them in the series calculation.
- Seals wear with mating cycles. Plan inspection by cycle count, and keep mating faces clean and aligned.
- Residual pressure trapped downstream of a closed coupling can prevent connection or cause unexpected motion. Provide a means to vent.
- Fail-safe behavior: for grippers and vacuum holds, add check valves, lock valves, or spring-closed gripper designs so loss of supply does not drop the workpiece. Evaluate against the application risk assessment.

#### Rotary Unions and Swivel Joints

- A rotary union passes fluid across a rotating interface and allows continuous rotation with fewer twisting failures than a fixed hose. Single and multi-passage versions exist.
- Check rated pressure, speed, leakage, torque, and media compatibility, plus the added pressure drop through the internal passages.
- Swivel banjo and elbow fittings relieve torsion and permit compact routing on small EOATs.

#### Flow-Control Fittings and Accessories

- **Inline speed controllers**: meter-out control (restricting exhaust) generally gives smoother, more stable actuator speed than meter-in for a double-acting cylinder, because it keeps back-pressure on the load. Behavior depends on load type and cylinder.
- **Check-valve fittings**: hold pressure or vacuum on supply loss.
- **Silencers and mufflers**: reduce exhaust noise. Clogged silencers add back-pressure, so inspect them.
- **Screen or sintered filters in fittings**: protect small valves and ejectors from particulates, but add restriction.
- **Shut-off fittings**: isolate a tool for service.

#### Fitting Selection Checklist

1. Medium and compatibility: seal elastomer (NBR, FKM, EPDM) and body material versus oil, coolant, and cleaning chemicals.
2. Pressure, vacuum level, and transient spikes.
3. Temperature range, including nearby weld heat.
4. Tube OD standard and wall series.
5. Port thread standard and sealing method.
6. Flow data (Cv, Kv, or C and b) at the required flow.
7. Mass and envelope on the EOAT.
8. Vibration, motion, and cycle count.
9. Serviceability and vent or lockout provisions.

### Supply Path to the Tool

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" width="820" height="310" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Supply Path to End-of-Arm Tool (svg_diagram)</title>
<rect x="0" y="0" width="820" height="310" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Supply Path to End-of-Arm Tool (svg_diagram)</text>
<rect x="30" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="82.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Filter / Reg.</text>
<text x="82.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">+ shutoff</text>
<rect x="160" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="212.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Base valve</text>
<text x="212.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">manifold</text>
<rect x="290" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="342.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Dress pack</text>
<text x="342.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">tubing</text>
<rect x="420" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="472.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tool changer</text>
<text x="472.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">pass-through</text>
<rect x="550" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="602.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Local valve</text>
<text x="602.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">island</text>
<rect x="680" y="50" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="732.5" y="75" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Actuators</text>
<text x="732.5" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">grip / vacuum</text>
<line x1="135" y1="80" x2="158" y2="80" stroke="#1a4d8f" stroke-width="2" marker-end="url(#arr)" />
<line x1="265" y1="80" x2="288" y2="80" stroke="#1a4d8f" stroke-width="2" marker-end="url(#arr)" />
<line x1="395" y1="80" x2="418" y2="80" stroke="#1a4d8f" stroke-width="2" marker-end="url(#arr)" />
<line x1="525" y1="80" x2="548" y2="80" stroke="#1a4d8f" stroke-width="2" marker-end="url(#arr)" />
<line x1="655" y1="80" x2="678" y2="80" stroke="#1a4d8f" stroke-width="2" marker-end="url(#arr)" />
<text x="82.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Source ~6 bar(g)</text>
<text x="82.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Set pressure here</text>
<text x="212.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Large ports</text>
<text x="212.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Low velocity</text>
<text x="342.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Longest run</text>
<text x="342.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Biggest ID</text>
<text x="342.5" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Dominant ΔP</text>
<text x="472.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Coupling Cv</text>
<text x="472.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">often limiting</text>
<text x="472.5" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Check valves</text>
<text x="602.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Valve near load</text>
<text x="602.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Short leads</text>
<text x="602.5" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Less dead volume</text>
<text x="732.5" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Small ID ok</text>
<text x="732.5" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">if lead is short</text>
<text x="732.5" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Check speed</text>
<text x="410" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Pressure along the path (illustrative)</text>
<line x1="30" y1="285" x2="790" y2="285" stroke="#999999" stroke-width="1" />
<polyline points="82.5,215 212.5,222 342.5,240 472.5,256 602.5,262 732.5,270" fill="none" stroke="#b03a2e" stroke-width="2" />
<circle cx="82.5" cy="215" r="4" fill="#b03a2e" />
<circle cx="212.5" cy="222" r="4" fill="#b03a2e" />
<circle cx="342.5" cy="240" r="4" fill="#b03a2e" />
<circle cx="472.5" cy="256" r="4" fill="#b03a2e" />
<circle cx="602.5" cy="262" r="4" fill="#b03a2e" />
<circle cx="732.5" cy="270" r="4" fill="#b03a2e" />
<text x="82.5" y="302" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">p supply (high)</text>
<text x="732.5" y="302" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">p at actuator (lower)</text>
</svg>

Pressure at the actuator equals supply pressure minus the sum of every segment's drop: $p_{act} = p_{supply} - \sum \Delta p_i$.

### Flow Sizing Fundamentals

#### Quantities and Standard Conditions

- **Volumetric flow** $Q$ is volume per unit time at the stated pressure and temperature.
- **Free-air flow** (also written Nl/min or ANR L/min) is flow referred to reference atmospheric conditions, commonly 20 °C, 100 kPa, 65% relative humidity (ISO 8778 ANR). Pneumatic catalogs usually quote this.
- Air compresses with pressure. For gauge pressure $p_g$ and atmospheric pressure $p_{atm}$ (about 1.013 bar), volume at line pressure relates to free-air volume by:

$$V_{free} = V_{line}\,\frac{p_g + p_{atm}}{p_{atm}}$$

- At 6 bar(g), the compression ratio is $\frac{7.013}{1.013} \approx 6.92$.
- **Velocity** in a conductor of ID $d$ is $v = \frac{Q_{line}}{A}$, with $A = \frac{\pi d^2}{4}$ and $Q_{line}$ the flow at line pressure, not free-air flow.
- **Reynolds number** $Re = \frac{\rho v d}{\mu} = \frac{v d}{\nu}$. Flow in round tube is generally laminar below about 2300 and turbulent above about 4000, with a transition band between.

#### Flow Coefficients

| Coefficient | Definition | Used For |
| --- | --- | --- |
| $C_v$ | US gallons per minute of water at 1 psi drop, specific gravity 1 | Liquids and valves from US suppliers |
| $K_v$ | m³/h of water at 1 bar drop | Liquids and valves from metric suppliers |
| $C$ and $b$ (ISO 6358) | Sonic conductance and critical pressure ratio | Compressible air flow through pneumatic components |
| $Q_n$ | Rated flow at a stated reference upstream pressure and 1 bar pressure drop (commonly a 6 bar reference; confirm the conditions in the datasheet) | Catalog comparison of pneumatic components |
| $S$ | Effective area (mm²) | Quick comparison of restrictions |

**Approximate Conversions**

$$K_v \approx 0.865\,C_v \qquad C_v \approx 1.156\,K_v$$

$S\ [\text{mm}^2] \approx 17\text{–}18\,C_v$ and $S \approx 5\,C$ with $C$ in dm³/(s·bar). These relations are approximate, and component definitions vary by manufacturer. A common approximation is $Q_n\ [\text{L/min}] \approx 1000\,K_v$ at the standard reference conditions.

#### Governing Equations

**Liquids (hydraulic oil, water)**

$$Q = K_v \sqrt{\frac{\Delta p}{SG}}$$

with $Q$ in m³/h, $\Delta p$ in bar, and $SG$ the specific gravity. In US units, $Q = C_v\sqrt{\Delta p / SG}$ with $Q$ in gpm and $\Delta p$ in psi.

**Air through a component (ISO 6358)**

Mass flow when choked ($p_2/p_1 \le b$):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}$$

Mass flow when subsonic ($p_2/p_1 > b$):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}\sqrt{1-\left(\frac{p_2/p_1 - b}{1-b}\right)^2}$$

where $p_1$ and $p_2$ are absolute upstream and downstream pressures, $T_1$ is upstream temperature, and $\rho_0$ and $T_0$ are the reference density and temperature (about 1.185 kg/m³ at 293.15 K for ANR conditions). Component data (C, b) should come from the manufacturer's ISO 6358 test results.

**Series and Parallel Combinations**

For flow elements in series (applies to $K_v$ or $C_v$ in the subsonic regime; the approximation degrades for compressible flow near choking):

$$\frac{1}{K_{v,tot}^2} = \sum_i \frac{1}{K_{v,i}^2}$$

For elements in parallel:

$$K_{v,tot} = \sum_i K_{v,i}$$

The smallest $K_v$ in a series chain dominates. A tube with $K_v$ ten times a coupling's adds little resistance.

**Pressure Drop in a Straight Conductor (Darcy–Weisbach)**

$$\Delta p = f\,\frac{L}{d}\,\frac{\rho v^2}{2}$$

- Laminar: $f = \frac{64}{Re}$
- Smooth tube, turbulent, $4\times10^3 < Re < 10^5$ (Blasius): $f = 0.3164\,Re^{-0.25}$

For compressible gas this uses the average density along the run and is reasonable when $\Delta p$ is small relative to absolute pressure (roughly under 10%). Larger drops need a compressible-flow treatment.

**Fitting Losses**

$$\Delta p = K\,\frac{\rho v^2}{2}$$

where $K$ is a loss coefficient. For compact fittings, the manufacturer's flow data is more reliable than a generic $K$.

**Scaling Relation**

For turbulent flow in smooth tube, since $f \propto (Q/d)^{-0.25}$ and $v \propto Q/d^2$:

$$\Delta p \propto L\,Q^{1.75}\,d^{-4.75}$$

Increasing ID from 4 mm to 6 mm at the same flow cuts straight-tube pressure drop to about $(4/6)^{4.75} \approx 0.15$ of its original value.

### Pneumatic Sizing Procedure

1. Determine each actuator's required motion time, stroke, and bore.
2. Compute free-air consumption per stroke: $V_{free} = A\,s\,\frac{p_g+p_{atm}}{p_{atm}}$. For double-acting cylinders, compute extend and retract separately using the rod-corrected area on the rod side.
3. Convert to average flow by dividing by stroke time.
4. Apply a peak factor (commonly 1.5–2.0), because instantaneous flow during acceleration exceeds the average.
5. Choose a trial tube ID from a velocity target. Common design heuristics are about 6–10 m/s for main lines and up to about 15–20 m/s for short leads, and sources differ.
6. Calculate pressure drop for tube, fittings, couplings, and valve, and compare to the allowable budget (a typical heuristic is 5–10% of supply pressure).
7. Iterate: increase ID, shorten the run, or move the valve closer.
8. Validate by measuring pressure at the actuator port while the actuator moves.

**Example**

A 32 mm bore cylinder with 100 mm stroke must extend in 0.3 s at 6 bar(g) supply.

- Piston area: $A = \frac{\pi}{4}(32)^2 = 804\ \text{mm}^2$
- Swept volume: $804 \times 100 = 80{,}400\ \text{mm}^3 = 0.0804\ \text{L}$
- Free air per stroke: $0.0804 \times 6.92 = 0.557\ \text{L}$
- Average free-air flow: $\frac{0.557}{0.3} = 1.86\ \text{L/s} \approx 111\ \text{L/min}$
- Line-pressure flow: $\frac{111}{6.92} = 16.1\ \text{L/min} = 2.68\times10^{-4}\ \text{m}^3/\text{s}$

Velocity check for a 1 m lead:

| Tube | ID Area | Velocity | Re (air, 7 bar abs, 20 °C) | $\Delta p$ over 1 m |
| --- | --- | --- | --- | --- |
| 6 × 4 | 12.57 mm² | 21.3 m/s | ≈ 39,000 | ≈ 0.11 bar |
| 8 × 6 | 28.27 mm² | 9.5 m/s | ≈ 26,000 | ≈ 0.016 bar |

Calculation basis: $\rho = \frac{p}{RT} = \frac{7\times10^5}{287 \times 293} = 8.32\ \text{kg/m}^3$, $\mu = 1.81\times10^{-5}\ \text{Pa·s}$, and the Blasius friction factor. For 6 × 4: $f = 0.0225$ and $\Delta p = 0.0225 \times \frac{1}{0.004} \times \frac{8.32 \times 21.3^2}{2} \approx 10.6\ \text{kPa}$.

**Output**

- The 6 × 4 tube is workable on the average flow, but at a 1.5× peak the velocity reaches about 32 m/s and drop and noise increase. Fitting and valve restrictions would add to the 0.11 bar.
- The 8 × 6 tube is a more robust choice for this stroke time, with large margin. For runs beyond about 2 m, consider 10 × 8.
- The result is an estimate. Actual cylinder pressure varies through the stroke, and the real drop must include the valve, fittings, couplings, and silencer.

**Quick Tube-Size Lookup (Free-Air L/min at 6 bar(g))**

| Tube (OD × ID, mm) | Flow at 10 m/s | Flow at 20 m/s |
| --- | --- | --- |
| 4 × 2.5 | ≈ 20 | ≈ 41 |
| 6 × 4 | ≈ 52 | ≈ 104 |
| 8 × 6 | ≈ 117 | ≈ 235 |
| 10 × 8 | ≈ 209 | ≈ 417 |
| 12 × 9 | ≈ 264 | ≈ 528 |

Values assume a compression ratio of 6.92 and ignore temperature effects. They bound velocity only. Pressure drop over the real length and fittings still has to be checked.

### Vacuum Sizing

Vacuum circuits use the same tubing but different physics. At low absolute pressure, the volumetric flow for a given mass flow is large, so velocity is higher and restrictions matter more.

**Evacuation Time**

For a volume $V$ pumped by an effective pumping speed $S_{eff}$, assuming constant speed:

$$t = \frac{V}{S_{eff}}\,\ln\frac{p_{initial}}{p_{final}}$$

Real ejector and pump speed falls as vacuum deepens, so actual times are typically longer than this ideal estimate.

**Effective Speed Through Tubing**

$$\frac{1}{S_{eff}} = \frac{1}{S_{pump}} + \frac{1}{C_{tube}}$$

In the viscous (laminar) regime, tube conductance at mean pressure $\bar p$ is:

$$C_{tube} = \frac{\pi d^4}{128\,\eta\,L}\,\bar p$$

with $\eta$ the dynamic viscosity of air. As a design heuristic, tube conductance should exceed pump speed by a wide margin (commonly several times or more) so the tube does not limit it.

**Example**

An ejector with 20 L/min (0.333 L/s) suction flow evacuates a cup and 1 m of 6 × 4 tube. Cup volume is 30 cm³.

- Tube volume: $\frac{\pi}{4}(0.004)^2(1) = 1.26\times10^{-5}\ \text{m}^3 = 12.6\ \text{cm}^3$
- Total volume: $V \approx 42.6\ \text{cm}^3 = 0.0426\ \text{L}$
- Target: −61 kPa(g), about 40 kPa absolute, from 101.3 kPa absolute
- Ideal time: $t = \frac{0.0426}{0.333}\ln\frac{101.3}{40} = 0.128 \times 0.929 \approx 0.12\ \text{s}$
- Tube conductance at $\bar p = 70$ kPa: $C = \frac{\pi (0.004)^4 \times 7\times10^4}{128 \times 1.81\times10^{-5} \times 1} \approx 0.024\ \text{m}^3/\text{s} = 24\ \text{L/s}$

**Output**

Tube conductance (about 24 L/s) is far above ejector speed (0.33 L/s), so the tube does not limit the pump-down. The ideal time is about 0.12 s, and a real ejector will typically take longer.

**Vacuum Design Notes**

- Shorten the line and place the ejector at the tool to cut dead volume and pump-down time.
- Vacuum-rated or reinforced tube resists collapse. Thin-wall soft tube can flatten at bends under vacuum.
- Leaks at suction cups dominate on porous or uneven parts. The achieved vacuum level is set by the balance between pump flow at that vacuum level and leak flow, so size the pump for the leak, not only the volume.
- Check valves and screen filters add restriction, so include them in the path.
- Use vacuum-rated push-in fittings and check the cup fitting's bore.

### Hydraulic Sizing

#### Velocity-Based Sizing

Common design guidance for oil velocity (sources vary):

| Line | Typical Velocity |
| --- | --- |
| Suction | About 0.5–1.5 m/s |
| Return | About 2–4 m/s |
| Pressure | About 3–6 m/s, with higher values sometimes used at higher pressures |

Required ID from flow and velocity:

$$d = \sqrt{\frac{4Q}{\pi v}} \quad\Rightarrow\quad d_{mm} \approx 4.61\sqrt{\frac{Q_{L/min}}{v_{m/s}}}$$

**Example**

A tooling circuit carries 12 L/min on a pressure line with a 4 m/s target.

- $d = 4.61\sqrt{12/4} = 7.98\ \text{mm}$
- A -5 hose (7.9 mm ID) or 10 × 1 mm tube (8 mm ID) is suitable.
- Actual velocity with 8 mm ID: $v = \frac{2\times10^{5}\ \text{mm}^3/\text{s}}{50.27\ \text{mm}^2} = 3.98\ \text{m/s}$

**Pressure Drop**

For laminar flow (Hagen–Poiseuille):

$$\Delta p = \frac{128\,\mu\,L\,Q}{\pi d^4}$$

Taking ISO VG 46 mineral oil at 40 °C ($\nu \approx 46\ \text{mm}^2/\text{s}$, $\rho \approx 870\ \text{kg/m}^3$, so $\mu \approx 0.040\ \text{Pa·s}$), $L = 2\ \text{m}$, $d = 8\ \text{mm}$, $Q = 2\times10^{-4}\ \text{m}^3/\text{s}$:

- $Re = \frac{3.98 \times 0.008}{46\times10^{-6}} \approx 690$ (laminar)
- $\Delta p = \frac{128 \times 0.040 \times 2 \times 2\times10^{-4}}{\pi (0.008)^4} \approx 1.6\times10^5\ \text{Pa} \approx 1.6\ \text{bar}$
- Power lost to friction: $P_{loss} = \Delta p\,Q = 1.6\times10^5 \times 2\times10^{-4} \approx 32\ \text{W}$

**Output**

Drop over 2 m is about 1.6 bar at operating temperature. Oil viscosity rises sharply as temperature falls, so drop increases at cold start. Check the viscosity–temperature curve of the specific fluid.

#### Pressure Spikes

Rapid valve closure produces a pressure surge (Joukowsky relation):

$$\Delta p = \rho\,a\,\Delta v$$

where $a$ is the pressure-wave speed in the line. For $\rho = 870\ \text{kg/m}^3$, $\Delta v = 4\ \text{m/s}$, and $a \approx 1300\ \text{m/s}$ (rigid steel tube; hose is lower and depends on construction):

$$\Delta p \approx 870 \times 1300 \times 4 \approx 4.5\ \text{MPa} \approx 45\ \text{bar}$$

This is an upper bound for closure faster than about $2L/a$. Actual spikes depend on valve timing, accumulators, and hose compliance. Select hose and fittings with margin over working pressure plus expected spikes.

#### Hydraulic Material and Fluid Compatibility

| Fluid | Seal / Hose Considerations |
| --- | --- |
| Mineral oil | NBR is common. FKM for higher temperature. |
| Water-glycol | Verify NBR or FKM compatibility. Check hose inner-tube compatibility. |
| Phosphate ester | Needs compatible elastomers, typically FKM or EPDM, not standard NBR. |
| Biodegradable (ester-based) | Check seal and hose compatibility with the specific fluid. |

Always confirm compatibility with fluid and seal manufacturers' charts.

#### Hose Installation

- Respect minimum bend radius and avoid bends close to the fitting.
- Avoid twist during installation. Twist cuts hose life and can loosen fittings.
- Allow for length change under pressure, which is typically a small percentage and depends on construction.
- Protect against abrasion and heat. Support long runs.
- Replace on a schedule based on application severity, not only on visible damage.

### Design Workflow

```mermaid
flowchart TD
    A["Define actuator loads and cycle times"] --> B["Compute free-air flow per actuator"]
    B --> C["Apply peak factor 1.5 to 2.0"]
    C --> D["Pick tube ID from velocity target"]
    D --> E["Estimate dP per segment: tube, fittings, couplings, valves"]
    E --> F{"Total dP within the allowed budget?"}
    F -- No --> G["Increase ID, shorten run, move valve closer"]
    G --> D
    F -- Yes --> H["Select fittings: thread, seal, rating"]
    H --> I["Verify pressure, temperature, media compatibility"]
    I --> J["Verify routing: bend radius, strain relief, motion envelope"]
    J --> K["Validate by measuring pressure at the actuator port under motion"]
```

### Safety Considerations

- Compressed air and hydraulic circuits store energy. Depressurize and verify zero pressure before disconnecting. Pneumatic standard ISO 4414 and hydraulic standard ISO 4413 define general safety requirements. Verify the current revisions.
- A pinhole leak in a high-pressure hydraulic line can inject oil through skin, which is a medical emergency. Never check for leaks with a hand. Use cardboard or a detection fluid.
- Disconnected pressurized tube whips. Restrain lines and use whip-restraints on high-pressure hose where appropriate.
- Loss of supply can drop a workpiece or release a clamp. Use check valves, lock valves, or mechanically held grippers per the risk assessment.
- Exhaust cooling from rapid expansion can condense or freeze moisture. Condition the air to the required ISO 8573-1 class for the application.

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Slow actuator despite adequate supply | Undersized tube, restrictive fitting, coupling, or silencer | Measure pressure at the actuator port during motion. Upsize or shorten. |
| Leak at push-in fitting | Tube not cut square, scored tube, wrong OD standard, damaged collet or seal | Recut, replace damaged parts, confirm metric versus inch. |
| Tube kinks or cracks on dress pack | Bend radius too small, torsion, aging, wrong polymer for environment | Increase radius, add rotation relief, change material. |
| Vacuum cup slow to grip or release | Long line, small ID, ejector far from cup, fitting leak | Shorten line, move ejector to tool, check fittings. |
| Leak at hydraulic flare fitting | Over- or under-torque, damaged cone, vibration | Retorque per specification or replace parts. |
| Hose failure | Abrasion, bend or twist, spikes, incompatible fluid, age | Reroute, protect, verify rating and fluid compatibility. |
| Thread leak or galling | Mixed thread standards, over-tightening, tape debris | Identify the thread, use the correct sealing method. |
| Tool-changer coupling leak | Worn seals, contamination, misalignment | Clean, inspect by cycle count, replace seals. |
| Moisture or ice in lines | Wet air, expansion cooling | Dry the air, check drains and dryer, insulate or relocate. |

Behavior varies by component design, temperature, media, and installation. Treat the table as a diagnostic starting point.

### Applicable Standards

Verify current revisions and applicability.

| Standard | Subject |
| --- | --- |
| ISO 6358 | Flow-rate characteristics of pneumatic components (C and b) |
| ISO 8778 | Standard reference atmosphere for pneumatic testing |
| ISO 8573-1 | Compressed air purity classes |
| ISO 4414 / ISO 4413 | Safety requirements for pneumatic / hydraulic systems |
| ISO 228-1, ISO 1179 | Parallel pipe threads (BSPP) and related ports |
| ISO 7-1 | Tapered pipe threads (BSPT) |
| ISO 8434-1, -2, -3 | 24° cone, 37° flare, and O-ring face seal tube fittings |
| ISO 11926, SAE J1926 | O-ring boss ports |
| SAE J514, SAE J1453 | 37° flare and O-ring face seal fittings |
| ISO 6162, SAE J518 | Split-flange connections |
| ISO 7241, ISO 16028 | Hydraulic quick-action and flat-face couplings |
| SAE J517 | Hydraulic hose |

### Related Topics

- Vacuum generation and ejector sizing
- Valve selection and manifold layout for EOATs
- Tool-changer utility modules and coupling selection
- Robot dress pack design and cable-carrier routing
- Compressed air treatment (filtration, drying, regulation)
- Hydraulic fluid selection and contamination control
- Cylinder and gripper sizing and speed control
- Seal materials and elastomer compatibility
- Pressure testing, leak detection, and preventive maintenance of fluid circuits

**Conclusion**

Sizing starts from actuator flow demand, sets conductor ID by velocity, and checks cumulative pressure drop across tube, fittings, couplings, and valves, with the series chain governed by its tightest restriction. Fitting family, thread standard, and seal method must match the port and media. Routing, derating, and compatibility determine service life on a moving robot. Finally, validate with pressure measured at the actuator port under real motion.