## Fluid Media Handling and Coolant Delivery


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. Beyond compressed air and hydraulic oil, many tools handle **process fluids**: machining coolant, minimum-quantity lubrication (MQL) mist, cleaning and rinse liquids, adhesives and sealants, paint and coatings, water for cooling or waterjet work, and process gases. Robots also carry coolant through the tool for deburring spindles, drilling and machining end effectors, welding torches (water-cooled), laser heads, and dispensing nozzles.

**Fluid media handling** covers the compatibility, conveyance, conditioning, metering, filtration, and containment of these fluids. **Coolant delivery** covers getting the right fluid, at the right flow, pressure, temperature, and direction, to the point of need. Fluid handling differs from pneumatics and hydraulics in three ways: the media are often chemically aggressive or contamination-sensitive, flow may be metered to precise volumes, and leakage means a spill, a hazard, or a defective product rather than only lost energy.

**Key Points**

- Material compatibility comes first. Tube, seals, fittings, valves, and pump wetted parts must all tolerate the fluid, its additives, its temperature, and any cleaning chemistry.
- Coolant effectiveness depends on **flow rate** (heat removal), **pressure** (jet penetration into the cut zone), and **nozzle aim**, which are separate parameters.
- Heat removal follows $\dot Q = \dot m\,c_p\,\Delta T$. A required cooling duty fixes the flow for a chosen temperature rise.
- Fluid-power analogies carry over: $\Delta p$ scales with velocity squared in turbulent flow, and viscosity changes with temperature. Many process fluids are non-Newtonian (pastes, adhesives, some coatings), so Newtonian pressure-drop formulas can fail.
- Metered fluids (adhesives, sealants) are sensitive to dead volume, air entrainment, temperature, and conductor compliance. Compliance in hose creates lag and dribble.
- Contamination control (filtration, tramp oil removal, bacterial growth control) governs coolant life, surface finish, and tool life.
- Spill containment, drip control, mist and vapor control, and electrical safety are part of the design, not afterthoughts.
- Ratings, compatibilities, and fluid properties vary by product and supplier. The values below are representative. Verify against datasheets and safety data sheets (SDS).

### Process Fluid Categories

| Fluid | Typical Function at the Tool | Key Properties | Handling Concerns |
| --- | --- | --- | --- |
| Water-miscible coolant (emulsion, semi-synthetic, synthetic) | Cooling and lubrication in machining, deburring, grinding | Concentration, pH, hardness sensitivity, foaming | Bacterial growth, tramp oil, foaming, concentration drift, skin exposure |
| Neat (straight) cutting oil | Lubrication-dominant cutting | Higher viscosity, flammable | Fire risk, mist, viscosity versus temperature |
| MQL oil (ester-based, fatty alcohol) | Minimal lubrication delivered as aerosol or droplets | Very low flow (often on the order of 5–100 mL/h), air-carried | Droplet stability, line coating, dosing accuracy, mist exposure |
| Deionized or process water | Washing, waterjet, cooling | Conductivity, corrosion potential | Corrosion of carbon steel, biofilm, scale if untreated |
| Cleaning and rinse fluids (solvent, aqueous, alkaline) | Part washing, degreasing, surface preparation | Chemical aggressiveness, flash point | Elastomer attack, vapor, flammability, waste handling |
| Adhesives and sealants (1K and 2K) | Bonding, sealing, gasketing | High viscosity, shear thinning, cure time, pot life | Dead volume, curing in lines, air bubbles, mix ratio, abrasion by filled materials |
| Paint and coatings | Spray or bell application | Solids content, solvent or waterborne, shear sensitivity | Silicone contamination, pigment settling, explosion-proof requirements |
| Lubricating grease and oil (dispensed) | Lubrication of assemblies | Very high viscosity (grease), temperature sensitive | Pump priming, line pressure drop, compatibility |
| Welding torch cooling water or glycol mixture | Removes heat from torch and cables | Conductivity, freeze protection | Flow monitoring, leak detection near electronics |
| Process gases (shielding gas, nitrogen, CO₂ cooling) | Shielding, inerting, cooling | Purity, flow rate | Regulation, leak and asphyxiation risk in enclosed spaces |

### Material Compatibility

#### Wetted Materials

| Material | Strengths | Typical Limitations |
| --- | --- | --- |
| 316 / 304 stainless steel | Broad chemical resistance, strength, cleanable | Chloride pitting in some conditions, cost, weight |
| Brass | Low cost, machinable | Dezincification in some waters, attacked by ammonia and some coolant additives, copper content can affect some processes |
| Aluminum | Light | Attacked by high-pH alkaline cleaners and some coolants |
| Carbon steel | Strong, low cost | Corrodes in water-based media |
| PTFE, PFA, FEP | Near-universal chemical resistance | Stiff, permeable to some gases, cold flow under clamp load |
| Polyamide (PA11/PA12) | Tough, good for many oils | Water absorption, attacked by strong acids and some solvents |
| Polyurethane (ether) | Flexible, abrasion resistant, good with water | Attacked by some solvents |
| Polyurethane (ester) | Better oil resistance | Hydrolysis in warm water-based fluids |
| Polyethylene / polypropylene | Inert, low cost | Stiff, narrow temperature range, creep |
| PVC | Low cost | Narrow chemical range, plasticizers can migrate into fluids or seals |
| EPDM | Good in water, steam, glycols, alkalis | Swells in mineral oils |
| NBR (nitrile) | Good in mineral oils and fuels | Poor in ketones, many solvents, ozone |
| FKM (fluoroelastomer) | Good in oils, fuels, many solvents | Poor in ketones, amines, hot water and steam (grade dependent) |
| FFKM (perfluoroelastomer) | Broadest chemical resistance | High cost |
| Silicone (VMQ) | Wide temperature range, flexible | Poor in oils, **contaminates paint and coating processes**, poor tear strength |

[Inference: the table summarizes common compatibility patterns. Individual grades, concentrations, and temperatures change the result, so confirm with the supplier's chemical resistance chart for each fluid and temperature.]

#### Compatibility Workflow

1. Obtain the fluid's SDS and datasheet. Identify all constituents including additives, biocides, and cleaning agents used on the line.
2. List every wetted material: tube, fittings, seals, valve internals, pump wetted parts, filter media, sensor surfaces, lubricants on seals.
3. Check each pair against supplier resistance data at the maximum operating and cleaning temperature.
4. Check **galvanic coupling** between dissimilar metals in conductive fluids.
5. Check **leachables and extractables** where purity matters (paint-shop silicone, food and medical contact).
6. Where data are missing, run an immersion test at temperature with swell, hardness, and mass change measured.

**Example**

A water-miscible semi-synthetic coolant at 8% concentration, pH 9, 35 °C, is delivered through a robot dress pack with brass fittings and ester-grade polyurethane tube.

- Brass fittings: check dezincification and additive compatibility. A nickel-plated or stainless fitting is a safer choice.
- Ester PU tube: hydrolysis risk in warm, wet service, so an ether-grade PU or polyamide tube is preferable [Inference: depends on grade and temperature].
- Seals: EPDM or FKM may suit, depending on whether the concentrate contains mineral oil.

**Output**

The compatibility review would replace brass with stainless or plated fittings and the ester PU with ether PU or PA tube, and would select seals after checking the coolant supplier's elastomer table.

### Fluid Properties That Drive Design

#### Viscosity and Rheology

- **Newtonian fluids** (water, thin oils) have constant viscosity at a given temperature.
- **Shear-thinning** fluids (many adhesives, paints, greases) drop in apparent viscosity as shear rate rises, so flow through a small nozzle needs less pressure than low-shear viscosity suggests.
- **Thixotropic** fluids thin under shear and recover viscosity at rest, so lines left idle need higher restart pressure.
- **Viscosity falls with temperature**, sometimes sharply. Heated hose or temperature-controlled supply keeps flow consistent for adhesives and sealants.

#### Power-Law Model

For shear-thinning pastes, the power-law model gives a first-order estimate:

$$\tau = K\,\dot\gamma^{\,n}$$

with consistency index $K$, shear rate $\dot\gamma$, and flow behavior index $n$ ($n<1$ for shear thinning). For laminar pipe flow of a power-law fluid, the pressure drop is:

$$\Delta p = \frac{2KL}{R}\left[\frac{(3n+1)\,Q}{n\,\pi R^{3}}\right]^{n}$$

where $R$ is the tube inner radius, $L$ the length, and $Q$ the volumetric flow.

**Example**

A sealant has $K = 400\ \text{Pa·s}^n$ and $n = 0.5$. It flows at $Q = 2\ \text{mL/s}$ ($2\times10^{-6}\ \text{m}^3/\text{s}$) through 3 m of tube with 6 mm inner diameter ($R = 0.003\ \text{m}$).

- $\frac{(3n+1)Q}{n\pi R^3} = \frac{2.5 \times 2\times10^{-6}}{0.5 \times \pi \times 2.7\times10^{-8}} = \frac{5\times10^{-6}}{4.241\times10^{-8}} = 117.9\ \text{s}^{-1}$
- $[117.9]^{0.5} = 10.86$
- $\Delta p = \frac{2 \times 400 \times 3}{0.003} \times 10.86 = 8.0\times10^{5} \times 10.86 \approx 8.69\times10^{6}\ \text{Pa} \approx 87\ \text{bar}$

**Output**

Predicted drop is about 87 bar for this tube, which exceeds the rating of many thermoplastic and light-duty hoses. Doubling the inner diameter to 12 mm cuts the drop by a large factor (the wall shear rate falls, and the geometric term scales roughly with $R^{-(3n+1)}$, here $R^{-2.5}$, giving about a 5.7× reduction). Real sealant data (K, n) must come from the supplier, and the power-law model is only an estimate.

#### Density, Specific Heat, and Thermal Conductivity

| Fluid | Density (kg/m³, approx.) | Specific Heat (kJ/(kg·K), approx.) |
| --- | --- | --- |
| Water at 20 °C | 998 | 4.18 |
| 8% emulsion coolant | About 990 | About 4.0 |
| Mineral cutting oil | About 850–900 | About 1.9 |
| Ethylene glycol / water 50% | About 1,070 | About 3.3 |
| Compressed air | Pressure dependent | About 1.0 |

Water-based coolants carry roughly twice the heat per unit mass compared with oils, which is why water-miscible fluids dominate where cooling is the main function. Values are representative.

### Flow, Pressure, and Heat Removal

#### Heat Removal Relation

For a coolant stream absorbing heat $\dot Q$ with allowable temperature rise $\Delta T$:

$$\dot Q = \dot m\,c_p\,\Delta T, \qquad \dot V = \frac{\dot m}{\rho}$$

**Example**

A water-cooled welding torch rejects 3 kW of heat. The coolant (water-glycol, $c_p \approx 3.6\ \text{kJ/(kg·K)}$, $\rho \approx 1{,}030\ \text{kg/m}^3$) may rise by at most 8 K.

- $\dot m = \frac{3000}{3600 \times 8} = 0.104\ \text{kg/s}$
- $\dot V = \frac{0.104}{1030} = 1.01\times10^{-4}\ \text{m}^3/\text{s} \approx 6.1\ \text{L/min}$

**Output**

A minimum flow of about 6 L/min is needed. The torch manufacturer's minimum flow and pressure requirement governs, and a flow switch should trip the weld if flow falls below it.

#### Pressure Drop in Straight Conductors

For turbulent flow, use Darcy–Weisbach:

$$\Delta p = f\,\frac{L}{d}\,\frac{\rho v^2}{2}, \qquad f_{smooth} \approx 0.3164\,Re^{-0.25}\ \ (4\times10^3 < Re < 10^5)$$



$$Re = \frac{\rho v d}{\mu}$$

For laminar flow, $f = 64/Re$.

**Example**

Coolant ($\rho = 990\ \text{kg/m}^3$, $\mu = 1.0\times10^{-3}\ \text{Pa·s}$) flows at 15 L/min through 5 m of 10 mm inner-diameter hose.

- $Q = 2.5\times10^{-4}\ \text{m}^3/\text{s}$, $A = 7.854\times10^{-5}\ \text{m}^2$, $v = 3.18\ \text{m/s}$
- $Re = \frac{990 \times 3.18 \times 0.010}{1.0\times10^{-3}} = 31{,}500$ (turbulent)
- $f = 0.3164 \times 31{,}500^{-0.25} = 0.3164 / 13.32 = 0.0238$
- $\Delta p = 0.0238 \times \frac{5}{0.010} \times \frac{990 \times 3.18^2}{2} = 0.0238 \times 500 \times 5{,}006 \approx 5.96\times10^{4}\ \text{Pa} \approx 0.60\ \text{bar}$

**Output**

The hose drops about 0.6 bar at this flow. Corrugated or braided hose has higher roughness than the smooth-tube assumption, so real drop is higher. Fittings, valves, and quick couplings add further drop and are best taken from manufacturer flow data (Kv or Cv).

#### Velocity Guidance

| Line Type | Typical Velocity | Reason |
| --- | --- | --- |
| Suction lines | About 0.5–1.5 m/s | Avoid cavitation and pump starvation |
| Pressure lines (coolant) | About 2–4 m/s | Balance drop against hose size |
| Return and drain lines | About 1–2 m/s (gravity drain lower) | Avoid back-up and foaming |
| Abrasive or particle-laden fluids | Lower end, and avoid dead legs | Reduce erosion and settling |
| Adhesive and paste lines | Set by pressure budget, very low | Viscosity dominates |

[Inference: guidance varies by source and application.]

#### Jet Velocity and Nozzle Sizing

Through-tool and external coolant nozzles convert pressure to jet velocity. For a nozzle of exit area $A_n$ and discharge coefficient $C_d$ (often about 0.6–0.95, geometry dependent):

$$Q = C_d\,A_n\sqrt{\frac{2\,\Delta p_n}{\rho}}, \qquad v_{jet} = \frac{Q}{A_n}$$

**Example**

A single 2 mm diameter coolant nozzle with $C_d = 0.8$ operates at a 6 bar drop with a coolant density of 990 kg/m³.

- $A_n = \frac{\pi}{4}(0.002)^2 = 3.142\times10^{-6}\ \text{m}^2$
- $Q = 0.8 \times 3.142\times10^{-6}\sqrt{\frac{2 \times 6\times10^5}{990}} = 2.513\times10^{-6} \times 34.8 = 8.75\times10^{-5}\ \text{m}^3/\text{s} \approx 5.25\ \text{L/min}$
- $v_{jet} = \frac{8.75\times10^{-5}}{3.142\times10^{-6}} = 27.8\ \text{m/s}$

**Output**

The nozzle delivers about 5.3 L/min at roughly 28 m/s. Flow scales with $\sqrt{\Delta p}$, so quadrupling the pressure doubles the flow and jet velocity. A multi-nozzle manifold divides flow among nozzles and the total area sets the system curve.

#### Pump and System Curve

Match a pump to the system by intersecting the **pump curve** (head versus flow) with the **system curve**:

$$\Delta p_{sys}(Q) = \Delta p_{static} + k\,Q^{2}$$

with $k$ lumping nozzle, hose, and fitting resistances. The operating point is where the curves cross. If the pump is oversized, the operating point shifts to high flow and high drop. A bypass or a variable-speed drive trims delivery without wasting energy on throttling.

| Pump Type | Characteristics | Typical EOAT and Coolant Use |
| --- | --- | --- |
| Centrifugal | High flow, moderate pressure, low pulsation, pressure falls as flow rises | Flood coolant, torch cooling circulation |
| Gear | Constant flow per speed, moderate pressure, tolerant of viscous fluid | Oil, lubricant, adhesive supply |
| Progressive cavity | Smooth flow, handles viscous and abrasive fluids | Sealant, paste, filled adhesives |
| Diaphragm (air-operated or electric) | Self-priming, handles solids and aggressive fluids, pulsating flow | Chemicals, paint, adhesives, general transfer |
| Piston / plunger | High pressure, accurate volume | High-pressure through-tool coolant, metering |
| Peristaltic | Fluid touches only the tube, no seals, accurate low flow | Small-volume dosing, sterile or aggressive media |
| Gear-type metering (positive displacement) | Precise volumetric metering | Adhesive and sealant bead control |

### Coolant Delivery Methods

| Method | Description | Typical Pressure | Notes |
| --- | --- | --- | --- |
| Flood (external) | Low-pressure nozzles aimed at the cut zone | About 2–10 bar | Simple, high flow, mist and splash |
| High-pressure external | Narrow jet directed at the tool-chip interface | About 20–70 bar | Breaks chips, improves cooling at the edge |
| Through-tool (through-spindle) | Coolant routed through the spindle and tool body to the cutting edge | About 10–70 bar, higher in specialized systems | Needs a rotary union, tool with internal passages, and filtered coolant |
| MQL (external or internal) | Droplets or aerosol in air, tiny oil quantities | Air about 3–7 bar | Little cleanup, dry parts, dosing and aerosol stability are critical |
| Air blast or cold air | Compressed or chilled air for chip clearing and cooling | About 3–7 bar | No liquid, used where liquids are unacceptable |
| Cryogenic (LN₂ or CO₂) | Liquid gas jet for cooling | Per supplier | Specialized hardware, asphyxiation hazard, extreme-temperature materials |
| Mist (flood-mist) | Fine spray created by atomizing air | Low | Mist control and ventilation required |
| Immersed or recirculating | Tool or part submerged | Low | Washing and cleaning stations |

Pressure ranges are representative and depend on the machine and tool manufacturer.

#### Nozzle Aim and Placement

- Direct the jet at the **tool-chip interface**, not the bulk of the part, for effective cooling and chip removal.
- Use adjustable or lockable articulated nozzles (modular coolant hose) to hold aim under vibration.
- On a robot-carried tool, fix nozzles to the tool body rather than loose hose, so aim does not change with arm motion.
- Multiple nozzles at different angles give coverage. A nozzle too close to the cut zone can clog with chips, and one too far loses jet coherence.

#### Through-Tool Coolant and Rotary Unions

A **rotary union** passes fluid from a stationary line to a rotating spindle or tool.

- Rated for maximum pressure, speed, and fluid type. Dry-running a mechanical-face seal destroys it quickly, so a minimum flow or a lubricating fluid must be present.
- Add a **drawbar or tool-holder passage** matched to the tool's coolant inlet, with a sealed connection (such as a coolant tube or sealed pull stud).
- Add a **fine filter** upstream. Particles block small tool coolant holes and wear union faces.
- A pressure rating mismatch, a worn seal, or misalignment shows up as leakage, rising temperature, or a drop in spindle-side pressure.

#### Minimum Quantity Lubrication

MQL delivers a very small quantity of lubricant oil, typically atomized in an air stream, so the fluid evaporates or leaves with the chips, and the part stays nearly dry.

| Type | Mechanism | Notes |
| --- | --- | --- |
| External single-channel | Pre-mixed aerosol sprayed from outside | Simple, aerosol can separate in long lines |
| External two-channel | Oil and air flow through separate lines and mix at the nozzle | Better droplet control, more tubing |
| Internal (through-tool) | Aerosol passes through the spindle and tool | Needs tool and rotary union rated for aerosol, and short mist path |

MQL design points:

- Use **dedicated MQL-rated hose** and avoid abrupt diameter changes and sharp bends where droplets coalesce and deposit.
- Keep the aerosol path short, since oil collects on wall surfaces.
- Dose accuracy matters: on-demand pumps (piston-type metering) are often used.
- Use an **ester-based or otherwise MQL-formulated oil**, and confirm the supplier's exposure guidance, because aerosol is inhaled.
- **Extraction** of mist from the work zone is part of the design.

**Dose Calculation**

Convert a specified oil mass flow to a pump stroke setting:

$$\dot V_{oil} = \frac{\dot m_{oil}}{\rho_{oil}}$$

**Example**

A tool needs 30 mL/h of ester oil ($\rho \approx 920\ \text{kg/m}^3$) delivered by a piston metering pump that dispenses 0.02 mL per stroke.

- Strokes per hour: $\frac{30}{0.02} = 1{,}500\ \text{strokes/h} = 25\ \text{strokes/min}$

**Output**

The pump is set to about 25 strokes per minute. The conversion applies for volumetric dosing, and the actual aerosol delivered at the tip depends on line losses, so verify at the tool exit.

### Coolant Conditioning and Maintenance

#### Concentration and Condition Control

For water-miscible coolant, **concentration** governs lubrication, corrosion protection, and bacterial resistance.

$$C_{\%} = \frac{V_{concentrate}}{V_{concentrate} + V_{water}}\times 100\%$$

| Parameter | How Measured | Typical Concern |
| --- | --- | --- |
| Concentration | Refractometer (Brix reading times a supplier factor) | Low: corrosion, bacteria, poor finish. High: foaming, residue, skin irritation, cost |
| pH | pH meter or strips | Low pH signals bacterial activity and acid byproducts. High pH irritates skin |
| Hardness and conductivity of make-up water | Test kit, conductivity meter | Hard water destabilizes emulsions and leaves scale |
| Tramp oil | Visual, skimmer sampling | Reduces emulsion stability and fuels bacteria |
| Bacteria and fungi | Dip slides | Odor, slime, corrosion, dermatitis |
| Temperature | Probe | High temperature accelerates bacteria and evaporation |
| Particle load | Particle counter or visual inspection | Tool wear, nozzle blockage |

**Example (mixing to target concentration)**

A sump holds 400 L and must be topped up to 8% from a current reading of 5%, without changing the volume.

- Required concentrate in the sump: $0.08 \times 400 = 32\ \text{L}$
- Current concentrate: $0.05 \times 400 = 20\ \text{L}$
- Add concentrate $x$ and remove an equal volume of existing mix to keep volume constant: $20 - 0.05x + x = 32$, so $0.95x = 12$, giving $x = 12.6\ \text{L}$ of concentrate added, replacing $12.6\ \text{L}$ of removed mix.

**Output**

About 12.6 L of concentrate replaces 12.6 L of existing mix. In practice, topping up by adding concentrate and monitoring the refractometer gives the same result gradually. Always add concentrate into water (or follow the supplier's mixing order) to avoid unstable emulsion.

#### Filtration

| Filter | Removes | Typical Rating | Notes |
| --- | --- | --- | --- |
| Magnetic separator | Ferrous fines | N/A | Pre-filter for ferrous work |
| Settling tank and drag conveyor | Heavy chips | N/A | Bulk removal |
| Bag or cartridge filter | Particles | About 10–100 µm | Disposable, cost per change |
| Paper-band (indexing) filter | Fine particles | About 10–30 µm | Continuous, generates waste paper |
| Hydrocyclone | Dense particles by centrifugal action | Size depends on cut point | No consumables |
| Centrifuge | Fine solids and tramp oil | Fine | Higher cost, effective |
| Pressure filter at the tool | Protects nozzles and rotary unions | Often about 5–25 µm | Match to through-tool hole diameters |
| Membrane filtration | Fine solids, emulsion breakdown products | Sub-micron | Specialized |

**Rule of thumb.** Filter rating should be considerably finer than the smallest passage in the system (for example, through-tool holes of about 1 mm may call for filtration at 25 µm or finer). Confirm with tool and union manufacturers.

#### Tramp Oil, Bacteria, and Foam

- **Tramp oil** (hydraulic and way oils leaking into coolant) is removed with skimmers (belt, disc, or tube type) or coalescers.
- **Bacterial growth** is slowed by correct concentration, cleanliness, aeration of idle sumps, and, where permitted, biocide dosing under supplier guidance.
- **Foam** is controlled by lowering pump return velocity, avoiding free-falling returns, correcting concentration, and using water of proper hardness. Antifoam additives are a last resort.
- **Idle periods** (weekends) allow anaerobic growth. Recirculate or aerate to prevent odor.

#### Temperature Control

Coolant temperature drives tool and part accuracy, bacterial growth, and viscosity. A chiller or heat exchanger holds temperature in a band.

**Example**

A coolant circuit dissipates 4 kW into a 300 L sump with specific heat 4.0 kJ/(kg·K) and density 990 kg/m³ (mass about 297 kg), with no cooling.

$$\dot T = \frac{4000}{297 \times 4000} = 3.37\times10^{-3}\ \text{K/s} \approx 12\ \text{K/h}$$

**Output**

Without cooling the sump warms about 12 K per hour. A chiller sized for at least the heat load (plus margin), or surface losses at equilibrium, is needed to hold temperature.

### Dispensing and Metered Fluids

#### Dispensing System Types

| Type | Principle | Typical Use |
| --- | --- | --- |
| Time-pressure | Regulated pressure applied to a syringe or reservoir for a set time | Low-viscosity fluids, simple dots and lines. Sensitive to viscosity and temperature drift |
| Volumetric piston | Fixed volume stroke | Accurate dots and beads |
| Progressive cavity | Continuous volumetric flow | Beads of sealant and adhesive |
| Gear metering | Precisely metered flow, often in a closed loop with a flow signal | Bead dispensing on moving robots |
| Jetting valve | Discrete droplets at high frequency | Electronics, small dots |
| 2K meter-mix | Two components metered in ratio and mixed in a static mixer | Structural adhesives, potting |
| Spray and atomization | Nozzle or rotary bell | Paint, coatings, release agent |

#### Bead Volume and Robot Speed Matching

For a line bead of cross-sectional area $A_b$ laid at robot path speed $v_r$, the required volumetric flow is:

$$Q = A_b\,v_r$$

**Example**

A sealant bead 4 mm wide and 2 mm high, approximated as a semi-elliptical cross-section ($A_b = \frac{\pi}{4}\,w\,h \times \ldots$ use $A_b \approx \frac{\pi}{4}\cdot w \cdot h \cdot \frac{1}{1}$ for an ellipse, halved for a half-ellipse) is laid at 200 mm/s. Using a half-ellipse, $A_b = \frac{\pi}{4}\times4\times2\times\frac{1}{1}\times\frac{1}{1}$ is the full ellipse area of $\frac{\pi}{4}\times 4\times 2 = 6.28\ \text{mm}^2$, and the half-ellipse bead (width $w$, height $h$) has area $\frac{\pi}{4}\,w\,h \cdot$ with $w = 4$ mm and $h = 2$ mm giving $6.28\ \text{mm}^2$.

- Using $A_b = 6.28\ \text{mm}^2$: $Q = 6.28 \times 200 = 1{,}257\ \text{mm}^3/\text{s} = 1.26\ \text{mL/s} = 75\ \text{mL/min}$

**Output**

The metering device must deliver about 75 mL/min at 200 mm/s. If the robot slows at corners, flow must slow in proportion, which requires a flow command tied to the robot's speed signal. Without that tie, beads thicken in slow regions and thin in fast ones.

#### Dispensing Design Issues

| Issue | Cause | Remedy |
| --- | --- | --- |
| Dribble or stringing at stop | Hose compliance, stored pressure, no suck-back | Short, stiff conductors, a snuff-back or needle shutoff valve at the nozzle, valve close at the tip |
| Start-of-bead gap | Lag filling the line, valve delay | Open the valve slightly ahead of motion, shorten line, use a close-coupled valve |
| Air in the bead | Air entrapped on cartridge change, leaks on suction side | Bleed, use follower plate and degassing, check fittings |
| Bead size drifts | Viscosity changes with temperature | Heat or cool the material, use closed-loop volumetric metering |
| Clogged nozzle | Cured or settled material | Purge, use a flush cycle, wipe or cap station, and keep material within pot life |
| Mix ratio error (2K) | Pump wear, check valve leakage, partial blockage | Ratio monitor, periodic ratio check cup, replace worn parts |
| Filled material wear | Abrasive fillers erode pumps and valves | Hardened or ceramic wear parts, progressive cavity pumps |

**Dead volume** matters in metering. A line holding $V_{dead}$ of compressible fluid and elastic hose of compliance $C_h$ (volume change per pressure) stores a volume $\Delta V = C_h\,\Delta p$ when pressurized. After valve closure, this stored volume leaks out as dribble. Stiff conductors (steel or stiff PTFE) and a valve at the nozzle reduce it.

### Fluid Path Hardware

| Component | Function | Selection Notes |
| --- | --- | --- |
| Quick couplings | Tool-changer fluid pass-through, service disconnects | Choose flat-face or dry-break types (for example ISO 16028 flat-face for hydraulics) to limit spill and air inclusion. Check Kv, since couplings often dominate the pressure drop |
| Rotary unions | Pass fluid to rotating tools | Match pressure, speed, media, and dry-run behavior |
| Check valves | Block back-flow and drip | Cracking pressure sets the drain-down behavior |
| Drip-free or shutoff nozzles | Stop dribble | Use at the tool tip for coolant, adhesive, and cleaning fluid |
| Solenoid valves | On-off control | Wetted materials must suit the fluid, and normally-closed types give a safe default. Pilot-operated types need minimum pressure differential |
| Proportional valves | Variable flow | Closed-loop with flow sensor for repeatability |
| Pressure regulators | Hold downstream pressure | Fluid-rated versions with compatible diaphragms |
| Flow sensors | Monitor flow for interlocks | Turbine, vortex, thermal, or Coriolis according to fluid type and accuracy |
| Pressure transducers | Monitor line pressure | Wetted material and fill-fluid compatibility |
| Strainers and filters | Protect valves and nozzles | Place upstream of valves, nozzles, and unions |
| Manifolds | Distribute to multiple nozzles | Keep dead legs short, ensure drainability |
| Heated hose and heated manifolds | Hold viscosity of adhesives and sealants | Thermostat control, thermal insulation |
| Pulsation dampers | Smooth diaphragm pump flow | Gas or spring-loaded dampers with diaphragm compatible with the fluid |
| Hose and tube | Conveyance | See compatibility table. Select pressure rating with surge margin and respect bend radius |

Fittings and thread standards (NPT, BSPP, BSPT, metric, JIC, ORFS) follow the same compatibility rules as other fluid-power fittings: threads that look alike may not mate. Sanitary (tri-clamp) connections are used where cleanability matters.

### Routing and Containment on Robots

- **Dress pack routing.** Route fluid hoses through the arm or along a dress pack with strain relief, slack for axis motion, and no twist. Respect minimum bend radius, especially for stiff PTFE and braided hose.
- **Separation.** Keep fluid lines away from electrical cable bundles where leaks could short connections. Route fluid below or in separate sleeves from power and signal cables, and use drip loops.
- **Hose mass.** A filled hose adds mass and inertia. Include fluid mass in the payload budget.

$$m_{fluid} = \rho\,\frac{\pi d^2}{4}\,L$$

**Example**

3 m of 10 mm inner-diameter hose filled with coolant at 990 kg/m³.

$$m_{fluid} = 990 \times \frac{\pi (0.010)^2}{4} \times 3 = 0.233\ \text{kg}$$

**Output**

The coolant in the hose adds about 0.23 kg, which matters on small robots with tight payload limits.

- **Drip control.** Provide shutoff valves close to the nozzle, drip trays under tool-change stations, and drain-back avoidance (check valves with suitable cracking pressure) so lines do not drain onto work or fixtures.
- **Splash and mist.** Use shields, enclosures with extraction, and tool-side covers. Protect robot joints and cables with IP-rated sealing, and where coolant is aggressive use sleeves and covers rated for the fluid.
- **Tool changer.** Fluid couplings at the tool changer need flat-face or dry-break types, and a defined sequence: depressurize and flush before decoupling, and re-pressurize after coupling is confirmed locked.
- **Drainage.** Slope returns, avoid sumps and air locks in return lines, and allow vent paths so lines drain and fill without trapped air.
- **Priming and purging.** Provide bleed points at high spots, since trapped air produces erratic flow and spitting at nozzles.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 340" width="880" height="340" role="img" aria-labelledby="svgC1">
<title id="svgC1">Coolant Delivery Path to the Tool (svg_diagram)</title>
<rect x="0" y="0" width="880" height="340" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Coolant Delivery Path to the Tool (svg_diagram)</text>
<rect x="15" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="62" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Sump +</text>
<text x="62" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">chiller</text>
<rect x="130" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="177" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Pump</text>
<text x="177" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">+ bypass</text>
<rect x="245" y="70" width="95" height="60" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="292" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Filter</text>
<text x="292" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(fine)</text>
<rect x="360" y="70" width="95" height="60" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="407" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Valve +</text>
<text x="407" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">flow sensor</text>
<rect x="475" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="522" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Dress pack</text>
<text x="522" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">hose</text>
<rect x="590" y="70" width="95" height="60" rx="6" fill="#fdecea" stroke="#b03a2e" stroke-width="2" />
<text x="637" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tool changer</text>
<text x="637" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">dry-break</text>
<rect x="705" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="752" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Nozzle or</text>
<text x="752" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">rotary union</text>
<line x1="110" y1="100" x2="128" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<line x1="225" y1="100" x2="243" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<line x1="340" y1="100" x2="358" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<line x1="455" y1="100" x2="473" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<line x1="570" y1="100" x2="588" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<line x1="685" y1="100" x2="703" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ac)" />
<text x="62" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Concentration,</text>
<text x="62" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">temperature</text>
<text x="177" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Sets flow</text>
<text x="177" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">and pressure</text>
<text x="292" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Protects nozzles</text>
<text x="407" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Interlock on</text>
<text x="407" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">low flow</text>
<text x="522" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Strain relief,</text>
<text x="522" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">bend radius</text>
<text x="637" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Limits spill</text>
<text x="752" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Aim at the</text>
<text x="752" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">cut zone</text>
<path d="M752 130 L752 215 L62 215 L62 132" fill="none" stroke="#9a6b00" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ac)" />
<text x="407" y="236" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Return and drain: sloped, vented, filtered, tramp oil removed</text>
<text x="440" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Place the shutoff valve near the nozzle to limit drip and dead volume.</text>
</svg>

### Monitoring and Interlocks

| Signal | Sensor | Typical Action |
| --- | --- | --- |
| Coolant flow | Flow switch or flow meter | Stop the process or alarm on low flow (essential for water-cooled welding torches and laser heads) |
| Coolant pressure | Pressure transducer or switch | Detect blocked nozzle (high) or leak or pump fault (low) |
| Coolant temperature | RTD or thermistor | Chiller control, alarm on over-temperature |
| Reservoir level | Float or level sensor | Refill, alarm, protect pump from dry running |
| Concentration | Inline refractometer or conductivity probe | Auto-dosing, alarm |
| Leak detection | Conductive leak sensor, drip tray sensor | Shut off supply, alarm |
| Cure state or pot life timer (adhesive) | Timer, temperature, viscosity | Purge before material exceeds pot life |
| Dispense verification | Bead vision, flow monitor, weight check | Reject part, alarm |
| Mist level | Particle sensor in extraction | Control extraction, alarm |

Interlock cooling-critical functions so that flow loss stops the heat source (weld, laser, spindle) before damage occurs. Select the safe default state for each valve so that power loss does not cause a spill or leave a heat source uncooled.

### Cleaning, Flushing, and Changeover

- **Flush** lines with a compatible fluid before switching media or after shutdown to prevent curing (adhesives), sedimentation (paint), or bacterial growth (coolant).
- **Purge** with compressed air or inert gas to clear lines, with the end of the line directed into a safe collection vessel.
- Do not mix incompatible fluids. Mixing some coolants and cleaners forms precipitates or foams, and mixing reactive 2K components in the wrong place cures the line.
- **Pot life and cure time** limit how long a mixed 2K material may remain in a static mixer. A purge or mixer change schedule is part of the process.
- Maintain **seal and fluid compatibility** with cleaning agents, not only with the process fluid.
- Treat flush waste and spent coolant as regulated waste under local rules.

### Design Workflow

```mermaid
flowchart TD
    A["Identify fluid, function, and delivery point"] --> B["Obtain SDS and datasheet: properties and hazards"]
    B --> C["Check wetted-material compatibility"]
    C --> D{"All materials compatible at temperature?"}
    D -- No --> E["Change material, seal, or fluid"]
    E --> C
    D -- Yes --> F["Set flow from heat load or bead volume"]
    F --> G["Set pressure from nozzle, drop, and jet needs"]
    G --> H["Select pump type and size on the system curve"]
    H --> I["Add filtration, conditioning, and temperature control"]
    I --> J["Select valves, couplings, and rotary unions"]
    J --> K["Route and contain: strain relief, drip control, drainage"]
    K --> L["Add sensors and interlocks, define safe states"]
    L --> M["Commission: verify flow, pressure, aim, and leak-tightness"]
    M --> N["Set maintenance: concentration, filters, seals, cleaning"]
```

### Safety Considerations

- **Chemical exposure.** Review the SDS for each fluid. Specify gloves, eye protection, and skin-care practice. Coolant mist and aerosols are respiratory irritants, and prolonged skin contact causes dermatitis. Use enclosure and extraction, and check applicable occupational exposure limits.
- **Fire and explosion.** Neat oils, solvents, and MQL aerosols are flammable, and some solvent and paint processes require explosion-protected (ATEX or equivalent) equipment. Keep ignition sources away from fluid paths, and use fire-resistant fluids near welding where required.
- **Slip hazards.** Spilled coolant and oil on floors cause falls. Provide containment, drain pans, and cleanup procedures.
- **Electrical.** Water and conductive coolant near electrical equipment require suitable IP ratings, drip loops, and separation. Ground fault protection applies near wet areas.
- **Pressure.** High-pressure coolant jets can penetrate skin, and pressurized lines can burst or whip. Never check a leak by hand, and depressurize and verify zero pressure before service.
- **Hot fluid.** Heated adhesive, sealant, and coolant can scald or burn. Insulate and label hot surfaces.
- **Cryogenic and gas hazards.** Liquid nitrogen and CO₂ cause cold burns and displace oxygen in enclosed spaces. Provide oxygen monitoring and ventilation.
- **Biological hazard.** Contaminated coolant carries bacteria and endotoxins. Follow supplier guidance on biocides and handling.
- **Dry-running pumps and rotary unions.** Loss of fluid destroys seals and can create heat and sparks. Interlock on level and flow.
- **Tool changing.** Depressurize and flush before decoupling, and verify that a coupling is locked before re-pressurizing.
- **Robot integration.** Follow ISO 10218-1/-2 and verify safe-state behavior on e-stop, including controlled pressure release and no uncontrolled fluid discharge.
- **Environmental.** Spent coolant, flush solvents, and contaminated filters are regulated waste. Follow local rules for storage, treatment, and disposal.

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Weak jet or low flow at the tool | Clogged filter or nozzle, worn pump, air in line, pressure drop in couplings | Check differential pressure, clean or replace filter, bleed, verify coupling Kv |
| Nozzle blocked by chips or sludge | Filtration too coarse, settled debris, long idle | Finer filtration, flush, drain and clean sump |
| Rotary union leaks or overheats | Dry running, pressure over rating, misalignment, abrasive particles | Verify flow, pressure, alignment, filter upstream, replace seal |
| Seal swelling, hardening, or cracking | Wrong elastomer for the fluid or cleaner | Check compatibility chart, change to a compatible compound |
| Hose stiffening, cracking, or hydrolysis | Wrong polymer, temperature, or biocide attack | Change hose material, verify temperature and chemistry |
| Foaming in the sump | High return velocity, low concentration, hard water, air leaks on suction | Reduce turbulence, correct concentration, check suction fittings |
| Bacterial odor, slime, low pH | Idle sump, tramp oil, low concentration, high temperature | Skim oil, correct concentration, aerate, treat per supplier guidance, clean sump |
| Corrosion on parts or machine | Low concentration, low pH, wrong brass or aluminum in the circuit | Correct concentration, verify materials |
| Dribble from nozzle after stop | Hose compliance, no shutoff at tip, residual pressure | Valve at nozzle, stiffer hose, suck-back function |
| Inconsistent bead size | Viscosity drift, air in material, pump wear, robot speed not tied to flow | Temperature control, bleed, replace wear parts, link flow to path speed |
| Mix ratio drift (2K) | Check-valve leakage, pump wear, blockage | Ratio monitoring and calibration |
| Cured material in lines | Pot life exceeded, no purge | Purge schedule, replace mixer, flush |
| Paint defects (craters, fisheyes) | Silicone, oil, or incompatible lubricant in fluid path or components | Silicone-free components, check seals and lubricants |
| Pump cavitation or noise | Suction restriction, high fluid temperature, clogged inlet strainer | Reduce suction losses, enlarge inlet lines, clean strainer |
| Overheating of coolant | Insufficient cooling capacity, high duty | Chiller, larger sump, reduce losses |
| Torch or laser head overheating | Low or blocked coolant flow, air lock, fouled heat exchanger | Verify flow switch, bleed, clean exchanger, check coolant condition |
| Fluid in electrical enclosure | Hose or union leak, condensation | Reroute, add drip loops and drain, check IP seals |
| Pump runs dry | Low level, blocked suction, leak | Level interlock, check suction line |

Behavior varies with fluid, temperature, component design, and installation, so treat the table as a diagnostic starting point.

### Commissioning Checklist

1. Verify wetted-material compatibility and that no silicone or incompatible lubricants are present where prohibited.
2. Flush new lines and components before connecting to the tool, to remove swarf, cutting oil, and fitting debris.
3. Fill and bleed. Purge air from high points.
4. Set pump pressure low, check for leaks (never by hand), then raise to the working pressure in steps.
5. Measure flow and pressure at the tool, not only at the pump.
6. Verify nozzle aim with the tool in representative orientations, and lock adjusters.
7. Test interlocks: low flow, low level, over-temperature, leak sensor, e-stop.
8. Verify drip and spill behavior at tool change and at stop.
9. Record concentration, pH, filter ratings, set pressures, flow rates, and dates.
10. Set maintenance intervals for fluid checks, filter changes, seal replacement, and sump cleaning.

### Applicable Standards and Guidance

Verify current revisions and applicability.

| Standard or Guidance | Subject |
| --- | --- |
| ISO 4413 | Hydraulic fluid power safety (relevant to pressurized liquid circuits) |
| ISO 4414 | Pneumatic fluid power safety (MQL air side) |
| ISO 10218-1, -2 | Industrial robot safety |
| ISO 13849-1 | Safety-related parts of control systems |
| ISO 16028 | Flat-face hydraulic quick couplings |
| ISO 4406 | Fluid cleanliness coding |
| ISO 6743-7 / ISO 6743-9 | Lubricant classification (metalworking fluids, family M) |
| ISO 21940 / ISO 1940-1 | Balance requirements for rotating machinery (rotary union and tool spindle context) |
| IEC 60529 | IP ingress protection ratings |
| IEC 60079 series / ATEX directives | Equipment in explosive atmospheres (paint, solvent, mist) |
| Chemical safety regulations (GHS/CLP, OSHA HazCom) | SDS and hazard communication |
| Local occupational exposure limits for oil mist | Worker exposure |
| Local waste and wastewater regulations | Coolant and flush disposal |

### Related Topics

- Tubing, fittings, and flow sizing
- Hydraulic circuits and accumulators for tooling
- Tool changers and utility pass-through modules
- Robotic dispensing: adhesive, sealant, and gasket application
- Water-cooled welding and laser process heads
- Through-spindle coolant and rotary union selection
- Compressed air quality and filtration standards
- Dress pack design and cable-carrier routing
- Chemical compatibility testing and material qualification
- Environmental health and safety for metalworking fluids

**Conclusion**

Fluid media handling starts with compatibility of every wetted material with the fluid, its additives, and its cleaning chemistry. Coolant delivery then sets flow from the heat load, pressure from nozzle and jet requirements, and pump selection from the system curve, with filtration and conditioning keeping the fluid within concentration, temperature, and cleanliness limits. Metered fluids add rheology, dead-volume, and robot-speed matching concerns. Routing, containment, drip control, interlocks, and safe default states protect people, product, and equipment, and commissioning must verify flow, pressure, aim, and leak-tightness at the tool under representative conditions.