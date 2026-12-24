## Abrasive Selection and Process Parameters


### Overview

**Abrasive selection** is the choice of abrasive material, grit size, bond or backing, structure, and product form (wheel, belt, disc, brush, pad, or compound) for a given workpiece and finishing goal. **Process parameters** are the machine and robot settings that govern how that abrasive acts on the part: contact force, surface speed, feed rate, stepover, tool angle, dwell, and coolant or lubricant use.

In robotic grinding, sanding, deburring, and polishing, the abrasive and the parameters are a coupled system. A well-chosen abrasive run at the wrong force or speed burns the part or glazes quickly, while a well-tuned parameter set with the wrong abrasive gives low removal, loading, or poor finish. The robot supplies motion and force; the abrasive determines how efficiently that force becomes material removal or surface refinement.

**Key Points**

- Abrasive grain type must be matched to workpiece hardness, toughness, and thermal sensitivity.
- Grit size sets the balance between removal rate and surface roughness.
- Bond, backing, and structure control wear, chip clearance, heat, and conformability.
- Contact force and surface speed are the dominant parameters for removal rate and heat.
- Parameters must be tuned together and revalidated whenever abrasive, material, or tool changes.
- Abrasive wear changes process behavior over time, so wear compensation or scheduled replacement is part of the parameter strategy.

### Abrasive Material Fundamentals

An abrasive grain removes material by microscopic cutting, plowing, or rubbing. Useful grains combine **hardness** (to indent and cut the workpiece), **toughness** or **friability** (to either hold an edge or fracture and expose new edges), and **thermal and chemical stability** (to resist breakdown at cutting temperatures and avoid reaction with the workpiece).

#### Abrasive Types

| Abrasive | Hardness and behavior | Typical workpieces | Notes |
| --- | --- | --- | --- |
| Aluminum oxide (regular and brown) | Tough, blunts gradually, economical | Carbon and alloy steels, general metals, wood | General purpose; lower cut rate than advanced grains |
| White/pink aluminum oxide | Friable, runs cooler | Tool steels, heat-sensitive hardened steels | Fractures readily, reduces burn risk |
| Zirconia alumina | Tough, partly self-sharpening | Stainless steel, heavy stock removal, weld grinding | Good life under high pressure |
| Ceramic alumina (sintered) | Fine-grained, micro-fracturing, aggressive | Hard alloys, stainless, titanium, high-pressure grinding | High cut rate and life, higher cost |
| Silicon carbide | Very hard, sharp, brittle | Non-ferrous metals, cast iron, glass, stone, composites, paint | Reacts with ferrous metals at high temperature, so generally not used on steel |
| Diamond | Hardest known abrasive | Carbide, ceramics, glass, composites | Chemically reacts with iron at high temperature, so generally avoided on steel |
| Cubic boron nitride (CBN) | Very hard, stable on ferrous at high temperature | Hardened steels, superalloys | High cost, long life |
| Garnet, emery (natural) | Softer, tends to polish | Wood, light finishing | Less common in robotic metal finishing |
| Non-woven (nylon with grain) | Flexible, conformable | Blending, scuffing, cosmetic finishes | Produces uniform satin patterns |

[Inference] Compatibility notes such as diamond and silicon carbide with ferrous metals reflect widely cited general guidance; actual limits depend on temperature, pressure, and the specific alloy.

#### Matching Abrasive to Workpiece

```mermaid
flowchart TD
    A[Identify workpiece material] --> B{Ferrous?}
    B -- Yes --> C{Hardened above about 50 HRC?}
    C -- Yes --> D[CBN, ceramic alumina, or friable aluminum oxide]
    C -- No --> E{Stainless or heavy stock removal?}
    E -- Yes --> F[Zirconia alumina or ceramic alumina]
    E -- No --> G[Aluminum oxide]
    B -- No --> H{Soft non-ferrous such as aluminum, brass?}
    H -- Yes --> I[Silicon carbide or open-coat aluminum oxide with anti-loading coating]
    H -- No --> J{Titanium or nickel superalloy?}
    J -- Yes --> K[Ceramic alumina or silicon carbide, low heat strategy]
    J -- No --> L{Glass, ceramic, composite, carbide?}
    L -- Yes --> M[Diamond or silicon carbide]
    L -- No --> N[Test and select based on trials]
```

### Grit Size

Grit size describes the nominal particle size. Under the common coated-abrasive and bonded-abrasive numbering (such as the FEPA "P" scale or ANSI/CAMI scales), a **lower number means coarser grit** and a **higher number means finer grit**.

| Grit range (approximate) | Class | Typical purpose |
| --- | --- | --- |
| 16 to 40 | Very coarse | Heavy stock removal, weld removal, casting fettling |
| 50 to 80 | Coarse | Rapid removal, shaping, rough blending |
| 100 to 150 | Medium | Blending, surface preparation, deburring |
| 180 to 240 | Fine | Pre-finishing, paint preparation |
| 280 to 400 | Very fine | Fine finishing, between-coat sanding |
| 600 and above | Ultra fine | Pre-polish, high-gloss preparation |

[Inference] Grit-to-purpose ranges are approximate and differ among standards and suppliers; grit numbers from different scales are not strictly interchangeable.

#### Grit Progression

A finishing sequence removes the scratch pattern of the previous stage. A common rule of thumb is to avoid skipping more than about one or two grit steps (for example 80, 120, 180, 240, 320), because a large jump leaves deep scratches that the next stage cannot remove in reasonable time.

Approximate relationship between grit and surface roughness: finer grit gives lower $R_a$, but the relationship is material and process dependent. [Inference] Roughness should be verified by measurement for each material and force setting rather than predicted from grit alone.

### Abrasive Form, Bond, Backing, and Structure

#### Coated Abrasives (Belts, Discs, Sheets)

Grain is bonded to a flexible backing by **make coat** and **size coat** adhesives, sometimes with a **supersize** coat of anti-loading or grinding aid material.

| Element | Options | Effect |
| --- | --- | --- |
| Backing | Paper, cloth (X-weight heavy, J-weight flexible), polyester film, fiber | Strength, flexibility, tear resistance, conformability |
| Bond | Resin over glue, resin over resin | Heat and moisture resistance, wear life |
| Coat density | Open coat (grain covers about 50 to 70 percent of area), closed coat (full coverage) | Open coat resists loading on soft materials; closed coat cuts faster and finishes finer on hard materials |
| Supersize / grinding aid | Stearate, cryolite-type or other additives | Reduce heat and loading, improve life, especially on stainless and titanium |
| Grain placement | Random or electrostatically oriented | Oriented grain increases cut rate and uniformity |
| Engineered shapes | Precision-formed ceramic grains | Consistent cutting, long life, cooler cut |

#### Bonded Abrasives (Wheels, Points, Stones)

Grain is held in a matrix of **vitrified**, **resin**, **rubber**, or **metal** bond.

- **Grade (hardness):** resistance of the bond to grain pull-out. A harder grade holds grains longer and suits soft workpieces, while a softer grade releases dulled grains sooner and suits hard workpieces.
- **Structure:** spacing between grains; open structure improves chip clearance and coolant flow.
- **Superabrasive wheels:** diamond or CBN bonded to a core, used for hard or difficult materials.

[Inference] The "softer wheel for harder workpiece, harder wheel for softer workpiece" guideline is a widely used rule of thumb, but optimum grade depends on the specific operation and machine rigidity.

#### Brushes, Non-Woven Pads, and Flap Discs

| Form | Characteristics | Typical use |
| --- | --- | --- |
| Flap disc | Overlapping abrasive flaps on a backing, wears away to expose fresh abrasive | Blending, weld dressing, contour work; conformable |
| Non-woven wheel or disc | Open web with abrasive and resin | Surface conditioning, satin finishing, light deburring |
| Abrasive filament brush | Nylon filament impregnated with abrasive | Edge radiusing, deburring of complex edges |
| Wire brush | Steel, stainless, or brass wire | Rust, scale, and coating removal; wire loss and contamination risk |
| Buffing wheel (sisal, cotton, felt) | Fabric charged with compound | Cut and color buffing, polishing |

#### Polishing Compounds and Pastes

Compounds contain fine abrasive in a binder (wax or grease) used with buffing wheels. Typical categories include cutting compounds (coarser, for removing marks), and coloring or finishing compounds (finer, for gloss). Compound choice follows the workpiece: compounds are formulated for steel, stainless, aluminum, brass, plastics, or other classes, and cross-contamination between compounds should be avoided.

### Contact Wheels and Backing Pads

| Element | Effect on process |
| --- | --- |
| Hard contact wheel (high durometer) | Higher pressure at the contact line, more aggressive removal, flatter result |
| Soft contact wheel (low durometer) | Larger contact area, lower pressure, conforms to curves, finer finish |
| Serrated wheel | Aggressive cut, cooler running, better chip clearance |
| Hard backing pad | Even pressure on flats, risk of edge marking |
| Soft or foam pad | Conforms to curves, gentler cutting |
| Interface pad (between backing and disc) | Softens contact further for contoured surfaces |

Contact area affects pressure directly, so changing the wheel or pad changes effective pressure even when the robot-applied force is unchanged.

### Process Parameters

#### Contact Force and Pressure

Contact pressure is:

$$P = \frac{F_n}{A_c}$$

where $F_n$ is the normal force and $A_c$ is the real contact area. Removal rate is often modeled with the Preston relation:

$$\dot{h} = K_p \cdot P \cdot V$$

where $\dot{h}$ is the depth removal rate, $K_p$ is an empirical coefficient (abrasive, material, lubrication dependent), and $V$ is the relative sliding speed.

[Inference] The Preston equation is a first-order approximation, most reliable for light-load polishing; at heavy loads, grain fracture, loading, and thermal effects cause deviation.

**Example**

A flap disc contacts stainless steel over an effective area of 5 cm² (0.0005 m²) with $F_n = 50\ \text{N}$:

$$P = \frac{50}{0.0005} = 100\,000\ \text{Pa} = 0.1\ \text{MPa}$$

Raising force to 75 N at the same area gives 0.15 MPa, about 50 percent higher pressure and, under the Preston model, about 50 percent higher removal rate at constant speed.

**Force guidance.** Too little force makes the grains rub rather than cut, producing glazing and heat without removal. Too much force produces gouging, burn, rapid wear, and tool deflection. There is typically an optimum force window for each abrasive and material pairing, found by trials.

#### Surface Speed

For a rotating abrasive of diameter $D$ (m) at $N$ rpm:

$$V_s = \frac{\pi D N}{60}$$

**Example**

A 180 mm (0.18 m) wheel at 6 600 rpm:

$$V_s = \frac{\pi \cdot 0.18 \cdot 6600}{60} \approx 62.2\ \text{m/s}$$

Every abrasive product has a **maximum operating speed** rating, stated in rpm and/or surface speed, that must not be exceeded. As abrasive diameter wears down, rpm for a fixed surface speed rises, and the rpm limit for the wheel is unchanged, so speed should be checked against the rating whenever wheel size changes.

For belts, belt speed is set by drive pulley diameter and rpm: $V_b = \pi D_p N / 60$.

| Surface speed effect | Result |
| --- | --- |
| Too low | Low cut rate, grains wear without cutting, rubbing |
| Optimum | Efficient cut, controlled heat |
| Too high | Excess heat, burn, loading, accelerated wear, safety risk if above rating |

#### Feed Rate (Traverse Speed)

Feed rate sets how long the abrasive dwells over each point. Slower feed increases removal and heat at each location; faster feed lowers per-pass removal. A rough relationship for material removed per pass is that removal depth is proportional to contact pressure times dwell time:

$$h_{pass} \approx K_p \cdot P \cdot V \cdot t_{dwell}, \qquad t_{dwell} \approx \frac{w_c}{v_f}$$

where $w_c$ is the contact width in the feed direction and $v_f$ is the feed rate.

**Example**

Contact width $w_c = 10\ \text{mm}$ and feed $v_f = 50\ \text{mm/s}$ gives $t_{dwell} = 0.2\ \text{s}$. Doubling feed to 100 mm/s halves dwell to 0.1 s, and halves removal per pass at the same pressure and speed.

#### Stepover (Pass Overlap)

Stepover is the lateral distance between adjacent passes. To avoid uncut stripes, stepover is set to a fraction of the effective contact width:

$$s = (1 - \rho)\, w_{eff}$$

where $\rho$ is the overlap fraction (commonly 0.2 to 0.5 for finishing, [Inference] depending on contact profile) and $w_{eff}$ is the effective contact width perpendicular to the feed. A smaller stepover improves uniformity but increases cycle time.

#### Tool Angle and Contact Geometry

The angle between the tool axis and the surface changes the real contact area and cutting aggressiveness.

| Contact condition | Typical effect |
| --- | --- |
| Large angle to surface (tool nearly flat) | Larger contact area, lower pressure, finer finish |
| Small angle (edge or corner contact) | Small contact area, high pressure, aggressive cut, risk of gouging |
| Constant orientation along path | Consistent finish; changes in angle appear as finish variation |

For flap discs, a working angle of roughly 5 to 15 degrees from the surface is commonly cited to engage the abrasive face rather than the edge. [Inference] Optimum angles vary with product design and the manufacturer's guidance.

#### Dwell, Ramp, and Engagement

Abrupt force application produces gouges and edge marks. Ramping force up on entry and down on exit, and keeping the tool moving while in contact, avoids local over-removal.

#### Coolant, Lubricant, and Grinding Aids

- **Dry:** common in robotic cells because of simplicity; relies on abrasive design and parameter control to manage heat.
- **Wet or minimum-quantity lubrication:** reduces heat and loading, improves finish and wheel life, adds fluid management and cell sealing requirements.
- **Wax and solid lubricants:** applied to belts or wheels to reduce loading on soft or gummy materials.

Heat-sensitive materials (titanium, nickel alloys, hardened steels, thin sections, plastics, and composites) often require lower pressure, cooler abrasives, and sometimes coolant to avoid damage.

### Parameter Interactions

```mermaid
flowchart LR
    F[Contact force] --> P[Pressure]
    A[Contact area] --> P
    P --> R[Removal rate]
    V[Surface speed] --> R
    V --> H[Heat generation]
    P --> H
    FD[Feed rate] --> D[Dwell time]
    D --> R
    D --> H
    G[Grit size] --> RA[Surface roughness]
    R --> W[Abrasive wear]
    H --> W
    W --> R
    W --> RA
```

The parameters interact: raising speed or force raises both removal and heat, reducing feed increases dwell and heat, and abrasive wear feeds back by lowering removal rate and changing roughness. Tuning one parameter in isolation can shift others out of the acceptable window.

### Representative Starting Parameters

The following table gives illustrative starting points for trials. [Inference] Values are general ranges for orientation, vary widely with abrasive product, machine, and part, and must be validated against manufacturer data and process trials.

| Process | Abrasive | Contact force (typical order) | Speed | Feed |
| --- | --- | --- | --- | --- |
| Weld seam blending on stainless | Zirconia or ceramic flap disc, 40 to 80 grit | 30 to 80 N | Within the disc's rated rpm, commonly 5 000 to 10 000 rpm for 115 to 125 mm discs | 10 to 50 mm/s |
| Casting fettling | Resin-bonded or zirconia wheel/belt, 24 to 60 grit | 50 to 200 N | Per wheel rating | 5 to 30 mm/s |
| Edge deburring (steel) | Carbide burr or abrasive filament brush | 5 to 30 N | Brush and burr rated speeds | 20 to 100 mm/s |
| Paint-defect sanding | Fine film or foam abrasive, 1 000 to 3 000 grit | 5 to 20 N | Orbital tool low to mid range | 50 to 200 mm/s |
| Pre-polish / satin finish | Non-woven, 180 to 400 equivalent | 10 to 30 N | Per product | 50 to 150 mm/s |
| Buffing | Sisal or cotton wheel with cutting compound | 10 to 40 N | Often 20 to 40 m/s wheel surface speed | 100 to 300 mm/s |

### Abrasive Wear and Life Management

#### Wear Modes

| Mode | Description | Consequence |
| --- | --- | --- |
| Attritious wear | Gradual flattening of grain tips | Declining cut rate, rising heat |
| Grain fracture | Controlled breakdown exposing new edges | Desirable self-sharpening in friable grains |
| Grain pull-out | Bond failure releases whole grains | Rapid wear, rough cut |
| Loading | Workpiece material clogs between grains | Reduced cut, burn, finish defects |
| Glazing | Bond and grain surface becomes smooth and shiny | Rubbing, heat, no cut |

#### Life and Compensation Strategies

- **Fixed-count replacement:** change abrasive after a set number of parts or time; simple and predictable.
- **Condition-based replacement:** use force, motor current, vibration, or measured removal to decide when to change.
- **Parameter compensation:** increase force or reduce feed gradually to maintain removal; limited by the force window and heat.
- **Dimensional compensation:** for wheels and belts that lose diameter, adjust the programmed tool center point.

Removal rate decay is often approximated as exponential or linear over life. [Inference] The decay form depends on abrasive type and process, and should be characterized empirically.

### Selection Workflow

```mermaid
flowchart TD
    A[Define goal: stock removal, blending, or finishing] --> B[Specify target Ra, removal depth, and tolerance]
    B --> C[Identify material, hardness, and heat sensitivity]
    C --> D[Select abrasive grain type]
    D --> E[Select grit and progression]
    E --> F[Select form, backing, bond, and coat]
    F --> G[Select contact wheel or pad stiffness]
    G --> H[Set initial force, speed, feed, stepover]
    H --> I[Trial run on sample parts]
    I --> J{Meets finish, removal, and burn criteria?}
    J -- No --> K[Adjust parameters, then grit or abrasive type]
    K --> I
    J -- Yes --> L[Characterize wear and define replacement strategy]
    L --> M[Lock parameters and document process window]
```

### Design of Experiments for Parameter Tuning

Because parameters interact, structured experiments find the process window efficiently.

1. **Fix** abrasive, material, and tool geometry.
2. **Select factors:** force, surface speed, feed, and stepover, each at two or three levels.
3. **Run** a factorial or fractional factorial design, with replicates.
4. **Measure responses:** removal depth or mass loss, $R_a$ and $R_z$, burn or discoloration, cycle time, and abrasive wear.
5. **Fit** response models and identify the region that meets all criteria.
6. **Verify** at the chosen setpoint with a confirmation run.

**Example**

A two-level factorial with factors force (30 N, 60 N), speed (5 000 rpm, 8 000 rpm), and feed (20 mm/s, 40 mm/s) has $2^3 = 8$ runs. With 3 replicates, 24 runs give main effects and two-factor interactions on removal and $R_a$.

### Quality Metrics and Measurement

- **Surface roughness:** $R_a$ (arithmetic mean deviation) and $R_z$ (mean peak-to-valley), measured by contact profilometer or optical methods.
- **Material removal:** mass change, height scan, or gauge measurement.
- **Gloss and reflectivity:** for polished or cosmetic parts.
- **Burn and thermal damage:** visual discoloration, hardness testing, or etch inspection for critical parts.
- **Defect classes:** scratches, chatter, orange peel, rounded edges beyond tolerance, embedded abrasive or wire fragments.

### Material-Specific Considerations

| Material | Concerns | Typical approach |
| --- | --- | --- |
| Carbon steel | Sparks, burn at high pressure | Aluminum oxide or zirconia, controlled force |
| Stainless steel | Work hardening, heat tint, loading, iron contamination | Zirconia or ceramic, iron-free abrasives for corrosion-critical parts, lower heat |
| Aluminum | Loading, combustible dust | Silicon carbide or open-coat with anti-loading, dust control |
| Titanium | Heat, spark and fire risk, low thermal conductivity | Ceramic or silicon carbide, low pressure, sharp abrasive, careful dust control |
| Nickel superalloys | Work hardening, heat | Ceramic alumina, CBN, controlled thermal load |
| Cast iron | Abrasive dust, hard inclusions | Silicon carbide or aluminum oxide |
| Composites | Delamination, fiber dust, health hazards | Diamond or silicon carbide, low heat, strong extraction |
| Plastics | Melting, smearing | Fine abrasives, low speed, light force |
| Painted and coated surfaces | Burn-through, load-up | Fine abrasives, controlled force, anti-loading coatings |

### Dust, Heat, and Environmental Considerations

- **Extraction:** capture dust close to the contact area; match airflow to the abrasive and tool.
- **Combustible dust:** fine aluminum, titanium, magnesium, and some composites and organic dusts can burn or explode under ignition. Extraction design, spark management, and housekeeping should follow applicable standards.
- **Ferrous spark segregation:** avoid sparks from steel entering systems collecting combustible non-ferrous dust.
- **Exposure:** respirable dust, silica, hexavalent chromium (from stainless and coated parts), and beryllium or other toxic metals require appropriate controls.
- **Contamination:** cross-contamination between ferrous and stainless or aluminum work can embed particles; dedicated abrasives per material are often used.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Low removal rate | Force or speed too low, glazed or worn abrasive, grit too fine | Increase force or speed within limits, replace abrasive, move to coarser grit |
| Burn or heat tint | Excess force, speed, or dwell; loaded abrasive | Lower force, raise feed, use cooler abrasive, add grinding aid |
| Gouging | Force spike, hard contact wheel, excessive angle | Ramp force, use softer wheel, adjust angle |
| Deep scratches remain | Grit progression jumped too far, contamination | Use finer progression steps, clean part and cell |
| Loading | Soft or gummy material, closed coat, fine grit | Open-coat, anti-loading coating, wax lubricant |
| Inconsistent finish | Varying force, worn wheel, large stepover | Improve force control, reduce stepover, true or replace wheel |
| Short abrasive life | High pressure, overheating, wrong grade | Reduce pressure, select tougher or ceramic grain |
| Chatter marks | Low stiffness, resonance, unbalanced wheel | Change speed, shorten stickout, balance or replace wheel |
| Edge rounding beyond tolerance | Excess force at edges, abrupt exit | Reduce edge force, ramp in and out |
| Embedded abrasive | Soft workpiece, shedding grain | Use bonded or closed-coat product, or different abrasive |

### Safety Considerations

- Never exceed the abrasive's rated maximum speed, and verify rpm limits against the actual spindle or motor speed.
- Inspect wheels and discs before mounting and follow mounting, flange, and balancing instructions.
- Guard the abrasive and enclose the cell against fragments, sparks, and dust.
- Use appropriate personal protective equipment for eyes, hearing, and respiratory protection.
- Control combustible dust and fire risk with extraction, ignition-source control, and cleaning routines.
- Apply lockout/tagout when changing abrasives or servicing tools.
- Ratings, limits, and requirements vary by manufacturer and jurisdiction; consult product documentation and applicable standards for the installation.

### Conclusion

Abrasive selection and process parameter setting determine whether a robotic finishing process is productive, repeatable, and safe. Selection begins with matching grain type to the workpiece, choosing grit for the removal-versus-finish balance, and picking bond, backing, and contact element for conformability and heat control. Parameter setting then tunes contact force, surface speed, feed, stepover, and angle within a window bounded by burn, gouging, loading, and wear limits. Because the factors interact and the abrasive wears, effective practice combines designed trials, measured quality metrics, a defined replacement or compensation strategy, and disciplined dust and safety control.

**Related Topics**

- Grinding and polishing end-effector architecture
- Constant force actuators and active contact flanges
- Abrasive wear monitoring and automatic abrasive changers
- Surface roughness measurement and metrology
- Design of experiments for process optimization
- Heat-sensitive material finishing (titanium, superalloys, composites)
- Combustible dust extraction and cell safety design
- Robotic paint-defect repair and sanding processes