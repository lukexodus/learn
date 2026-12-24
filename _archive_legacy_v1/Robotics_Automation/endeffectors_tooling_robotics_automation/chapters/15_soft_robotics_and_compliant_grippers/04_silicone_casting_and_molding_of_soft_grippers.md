## Silicone Casting and Molding of Soft Grippers


### Overview

Silicone casting is the most widely used fabrication route for soft gripper fingers and actuators. A liquid silicone precursor is mixed, degassed, poured or injected into a mold that defines the external and internal geometry, cured into a solid elastomer, and demolded. Molded parts can then be bonded, reinforced, fitted with tubing, and tested.

The method is popular because it is low-cost, needs modest equipment, tolerates complex internal cavities (such as pneumatic chambers), and produces airtight, highly stretchable bodies from platinum-cure or tin-cure silicones. The same principles scale from a bench prototype to production injection or liquid injection molding (LIM).

**Key Points**

- Fabrication quality (bubbles, mix ratio, cure conditions, bond integrity) often limits actuator performance and life more than geometry does.
- Platinum-cure (addition-cure) silicones dominate soft robotics because they cure with little shrinkage, produce no byproducts, and have well-defined mix ratios. Cure inhibition is their main process hazard.
- Molds are usually 3D printed or CNC machined. Mold material, surface finish, and release strategy directly affect part quality.
- Interfaces between cast layers are the most common failure location, so bonding strategy is a core design decision.
- Property values, pot life, and cure times in this reference are typical figures. Confirm them against the manufacturer's technical datasheet, since behavior varies with batch, temperature, and humidity.

---

### Silicone Chemistry and Material Selection

#### Cure Systems

| Cure System | Mechanism | Characteristics | Considerations |
| --- | --- | --- | --- |
| Platinum-cure (addition) | Vinyl-functional polymer crosslinks with hydride crosslinker via Pt catalyst | Low shrinkage, no byproducts, good mechanical properties, food/skin-safe grades available | Cure inhibition by sulfur, tin, amines, some latex, some 3D printing resins |
| Tin-cure (condensation) | Tin catalyst, releases small-molecule byproducts (alcohol) | Tolerant of many mold materials, lower cost | Higher shrinkage (commonly cited as around 0.5 to 1 percent or more), lower long-term stability, not ideal for precision |
| One-part RTV (moisture cure) | Cures via atmospheric moisture | Convenient for sealing and adhesive bonding | Slow through thick sections, unsuitable for bulk casting of actuators |
| UV-curable / 3D-printable silicones | Photo-initiated crosslinking | Enables direct printing | Typically lower elongation and tear strength than cast grades [Unverified: varies by product] |

#### Common Soft Robotics Silicones

| Material Family | Typical Shore Hardness | Approximate Modulus | Typical Use |
| --- | --- | --- | --- |
| Ecoflex 00-10 / 00-30 / 00-50 (Smooth-On) | 00-10 to 00-50 | ~10 to 100 kPa | Highly compliant bodies, large strain |
| Dragon Skin 10 / 20 / 30 | 10A to 30A | ~0.15 to 0.6 MPa | Stronger actuators, strain-limited layers |
| Elastosil M4601 / M4600 series (Wacker) | ~28A (M4601) | ~1 MPa range | Fluidic actuators, good tear resistance |
| Sylgard 184 (PDMS) | ~40A to 50A | ~1 to 2 MPa (varies with cure ratio) | Stiffer layers, microfluidics |
| Mold Star series | 15A to 30A | ~0.2 to 0.7 MPa | Mold making and moderate-stiffness parts |
| Silicone rubbers for food contact (LSR grades) | 20A to 70A | Wide range | Production grippers requiring regulatory compliance |

[Unverified] Exact modulus, elongation at break, and tear strength depend on mix ratio, cure profile, and test method. Use datasheets and direct tensile testing for design inputs.

#### Selection Criteria

- **Stiffness**: softer silicones bend at lower pressure but balloon, tear, and creep more readily.
- **Tear strength and elongation**: critical near chamber corners and seams.
- **Viscosity and pot life**: low-viscosity systems flow into fine features and degas easily, while high-viscosity systems trap bubbles.
- **Cure time**: rapid-cure systems reduce cycle time but limit working time.
- **Regulatory requirements**: food-contact (for example, FDA 21 CFR 177.2600 or EU equivalents) or medical grades may be required. Verify current requirements for the region.
- **Chemical resistance**: silicone swells in some oils and non-polar solvents.
- **Adhesion needs**: some formulations bond well to themselves while others need primers for other substrates.

---

### The Casting Process

```mermaid
flowchart TD
    A[Design part and mold in CAD] --> B[Fabricate mold: print or machine]
    B --> C[Post-process mold: cure, seal, coat, apply release]
    C --> D[Measure and mix Part A and Part B]
    D --> E[Degas in vacuum chamber]
    E --> F[Pour or inject into mold]
    F --> G[Optional second degas or pressure cure]
    G --> H[Cure at controlled temperature]
    H --> I[Demold]
    I --> J[Trim flash, inspect]
    J --> K[Bond layers, insert tubing, reinforce]
    K --> L[Leak test and pressure characterization]
```

#### Step 1: Mixing

Most platinum-cure silicones are supplied as two parts (A and B) mixed by weight or volume, commonly 1:1 for Ecoflex and Dragon Skin and 10:1 for Sylgard 184.

- Measure by **weight** using a scale, which is more accurate than volume for viscous materials.
- Pre-stir each component if filler settling is possible.
- Mix thoroughly by scraping the container sides and bottom. Incomplete mixing produces sticky or under-cured regions.
- A planetary centrifugal mixer (for example, a Thinky-type mixer) mixes and partly degasses in one step.

The mass of each component for a total batch mass $m_T$ at a mix ratio $r:1$ (A:B) is:

$$m_A = \frac{r}{r+1}\,m_T, \qquad m_B = \frac{1}{r+1}\,m_T$$

**Estimating batch size from volume:**

$$m_T = \rho\,V_{cavity}\,(1 + f_{waste})$$

where $\rho$ is the mixed density (silicones are typically about 1.0 to 1.2 g/cm³) and $f_{waste}$ (often 0.15 to 0.3) accounts for residue on containers, sprues, and overflow.

#### Step 2: Degassing

Mixing entrains air that becomes visible bubbles. Bubbles in the wall weaken a pneumatic chamber and can cause leaks or premature rupture.

- Place the mixed silicone in a vacuum chamber at roughly −90 to −100 kPa gauge (near full vacuum for the pump used). The silicone expands and foams, then collapses. Use a container at least 3 to 4 times the material volume.
- Degas until bubbling subsides, commonly a few minutes, staying within the pot life.
- Pour slowly in a thin stream to avoid re-introducing air.
- Optionally degas the filled mold again, if the mold tolerates vacuum. [Inference] Whether a printed mold tolerates vacuum without trapping air in its pores or deforming depends on the material and wall thickness.

#### Step 3: Pouring and Filling

- **Open pour**: silicone poured into an open-top cavity. Simple, but limited to geometries that can be filled from above.
- **Closed mold with sprue and vents**: silicone poured through a gate while vents allow air to escape. Place vents at the highest points where air collects.
- **Syringe or injection filling**: a syringe, cartridge, or pressure pot pushes material into the closed mold from the lowest point, allowing air to rise out of the vents.
- **Vacuum-assisted casting**: the mold is filled under vacuum, which improves fill of fine features.

#### Step 4: Curing

Cure time depends strongly on temperature. A common rule of thumb for many chemistries is that reaction rate roughly doubles per 10 °C rise. This is an Arrhenius-type relation:

$$k = A\,e^{-E_a/(RT)}$$

- Room-temperature cure typically takes 4 to 24 hours depending on the product. Oven cure (for example, 40 to 80 °C) shortens this significantly.
- Check the maximum mold temperature, since printed molds soften above their heat-deflection temperature.
- **Pressure curing** in a pressure pot (commonly 0.3 to 0.4 MPa for resin, verify equipment rating) compresses residual bubbles to a size that is invisible, a common method in mold making. Note that pressure and vacuum equipment must be rated for the intended use.

#### Step 5: Demolding

- Demold after full cure. Under-cured parts tear or deform.
- Flex the mold or use compressed air through small ports to release the part.
- Soft silicones (Ecoflex 00-10) stick and tear easily, so use generous draft angles and release agents.
- Inspect for flash, voids, thin walls, and surface defects.

---

### Mold Design

#### Mold Materials and Manufacturing

| Mold Type | Process | Advantages | Limitations |
| --- | --- | --- | --- |
| FDM (PLA, PETG, ABS) | Fused deposition printing | Cheap, fast, easy | Layer lines, porosity, warping, cure inhibition (some plastics), low heat resistance for PLA |
| SLA/DLP resin | Vat photopolymerization | Smooth surface, fine detail | Uncured resin can inhibit platinum cure, needs thorough post-cure and washing |
| PolyJet / MJF | Jetting or powder fusion | Complex geometry, accurate | Cost, porosity in MJF |
| CNC-machined aluminum | Subtractive | Excellent finish, durable, good heat transfer | Cost, limited internal features |
| Machined acetal (Delrin) or PTFE-like plastics | Subtractive | Low adhesion, inhibition-free | Cost, machining effort |
| Silicone or urethane master molds | Molding from a master | Flexible, easy demolding | Requires master, wear |
| Water-soluble or meltable cores (PVA, wax, low-melt alloys) | Lost-core methods | Seamless internal cavities | Extra steps, core removal residue |

#### Platinum-Cure Inhibition

Sulfur, tin compounds, amines, and some uncured photopolymer resins can poison the platinum catalyst, leaving a tacky or uncured layer at the mold surface. Mitigation:

- Fully post-cure SLA resin molds (UV plus heat) and wash them well.
- Coat molds with a barrier layer (acrylic spray, vacuum-deposited or lacquer coating, or a thin cured silicone or parylene layer).
- Run a **small test cure** on a scrap piece in the same mold material before committing to a full cast.
- Avoid latex gloves and sulfur-containing modeling clays near the casting area. Use nitrile gloves.

#### Draft, Parting, and Undercuts

- Include **draft angles** (commonly 1 to 3 degrees on vertical faces) so parts release cleanly.
- Choose the **parting line** to minimize undercuts and hide flash on non-critical surfaces.
- Silicone tolerates limited undercuts by stretching during demolding, but stress concentrates in thin sections.
- For multi-part molds, add alignment pins, keys, or dowels and clamp features to maintain registration.

#### Gating and Venting

- Place the gate at the lowest point of the cavity for bottom-up injection and vents at the highest points.
- Vents can be small (about 0.5 to 1 mm) channels that let air out while limiting silicone escape.
- Provide an overflow reservoir so bubbles gather outside the functional part.

#### Surface Finish

The mold surface finish transfers directly to the part. Printed layer lines can create stress concentrations and roughness. Sanding, vapor smoothing (for suitable plastics), or coating can improve finish. [Inference] Excessive smoothing can change dimensions or make release harder on some surfaces, so test on a prototype.

#### Shrinkage and Tolerances

Platinum-cure silicone typically shows very low linear shrinkage (often cited as about 0.1 percent or less), while tin-cure is higher. Design tolerances for soft parts are usually larger than for rigid machined parts. Mold accuracy of about ±0.1 to 0.3 mm is typical of desktop printing, and wall thickness variation matters most for pneumatic chambers because thin-wall regions expand first.

---

### Release Agents and Surface Treatments

| Agent | Use | Note |
| --- | --- | --- |
| Silicone-compatible release sprays (for example, Ease Release) | General mold release | Ensure compatibility with the silicone and any later bonding |
| Petroleum jelly or wax | Simple release | May inhibit cure or contaminate surfaces, use sparingly and test |
| Soap solutions | Release from certain molds | Compatibility depends on the mold and silicone |
| Fluoropolymer coatings, parylene | Permanent release surface | Cost, process availability |
| Sealing coat (acrylic, epoxy, or lacquer) | Seal porous printed molds and block inhibition | Must be compatible and fully cured |

Release agents can leave residues that weaken later bonding to other silicone layers. Wash or wipe bonded surfaces with isopropyl alcohol where suitable.

---

### Typical Soft Actuator Casting Workflows

#### Two-Part PneuNet Finger (Body plus Base Layer)

1. **Cast the top body** in a chambered mold. The mold defines the internal air chambers and the connecting channel.
2. **Cast or prepare the base layer**, often a thin flat silicone layer, possibly with an embedded fabric or paper strain-limiting layer.
3. **Bond**: apply a thin film of uncured silicone to the base layer, place the partially or fully cured body on it, and cure.
4. **Insert tubing** through a punched inlet and seal with silicone adhesive.
5. **Leak and pressure test**.

Bond quality determines the burst pressure and cycle life. Typical practice is to bond a fully cured part to a wet uncured layer. The two cure together to form a chemical and mechanical bond.

#### Seamless Casting With Lost Cores

Using a dissolvable (PVA, water-soluble filament) or meltable (wax, low-melting alloy) core allows one-shot casting of internal cavities without an adhesive seam, removing a common failure interface. [Unverified] Core removal completeness, residue, and dimensional accuracy depend on core material and geometry.

#### Multi-Material and Multi-Hardness Casting

- Cast a soft chamber layer and a stiffer strain-limiting layer in sequence.
- Use **partial cure** before the second pour so the layers crosslink together at the interface (typically the first layer is cured until tacky-firm and then covered).
- Embed fabric, mesh, paper, or fibers in the stiff layer to provide inextensibility.

#### Fiber-Reinforced Actuators

- Cast an inner bladder in a mold around a core.
- Wind fiber (Kevlar, nylon, or polyester thread) at a controlled helical angle around the bladder, often using a lathe or winding fixture.
- Overcoat with silicone in a second mold to embed and protect the fibers.

#### Casting Around Rigid Inserts

- Rigid frames, fittings, sensors, and stiffening backbones can be embedded in the silicone.
- Use mechanical interlocks (holes, barbs, undercuts) because silicone does not adhere strongly to many rigid plastics.
- Prime rigid surfaces with a compatible primer for improved bonding where required.

---

### Bonding and Assembly

| Method | Description | Strength and Notes |
| --- | --- | --- |
| Uncured-silicone bonding | Thin layer of same silicone between cured parts | Good, forms chemical bonds with platinum-cure surfaces, needs clean surfaces |
| Silicone adhesives (for example, Sil-Poxy, RTV) | Applied to joint and cured | Convenient, can be weaker than cast interfaces |
| Plasma or corona treatment | Activates surfaces (especially PDMS) before contact | Strong permanent bond, needs equipment [Unverified: effectiveness varies by silicone grade] |
| Primers | Increase adhesion to plastics, metals, fabrics | Match primer to substrate and silicone |
| Mechanical interlocks | Holes, mesh embedded, barbs | Adds robustness for rigid-soft interfaces |
| Fabric or mesh embedment | Silicone infiltrates fibers | Strong for strain-limiting layers |

Surface preparation is typically: clean with isopropyl alcohol, dry fully, apply a thin uniform bond layer, and clamp lightly to avoid squeezing out the film to zero thickness.

---

### Design Guidelines for Castable Soft Grippers

| Guideline | Rationale |
| --- | --- |
| Keep wall thickness uniform where possible, and typically at least 1 mm for pneumatic walls | Thin regions expand and rupture first, and small features are hard to fill and demold [Inference: minimum depends on silicone, mold, and pressure] |
| Add fillets at chamber corners | Reduces stress concentration and tear initiation |
| Provide generous draft | Eases demolding of soft parts |
| Avoid very deep, narrow cavities | Hard to fill and degas |
| Design vent and gate paths into the mold from the start | Prevents trapped air |
| Reinforce inlets with molded barbs or embedded fittings | Prevents tube tear-out |
| Add registration features between mold halves | Ensures wall thickness accuracy |
| Choose the strain-limiting layer material for bond compatibility | Delamination is a common failure |
| Include markings or witness features | Assists inspection and orientation |

---

### Worked Example: Batch Sizing and Cure Planning

**Problem:** A two-part mold for a PneuNet finger has a cavity volume of $V = 18\ \text{mL}$ (18 cm³) for the body. Two fingers will be cast in one batch. A 15 percent excess is added for sprue and residue. The silicone (Dragon Skin 20-type) has a mixed density of $\rho \approx 1.08\ \text{g/cm}^3$ and a 1A:1B mix ratio by weight. Estimate the mass to prepare.

**Step 1: Total cavity volume**

$$V_{total} = 2 \times 18 = 36\ \text{cm}^3$$

**Step 2: Total mass with waste allowance**

$$m_T = \rho\,V_{total}(1 + f_{waste}) = 1.08 \times 36 \times 1.15 \approx 44.7\ \text{g}$$

**Step 3: Component masses** (1:1 ratio)

$$m_A = m_B = \frac{44.7}{2} \approx 22.4\ \text{g}$$

**Step 4: Degassing container size.** The silicone expands roughly 2 to 4 times in volume under vacuum, so the mixed volume of about $44.7 / 1.08 \approx 41\ \text{mL}$ needs a container of at least 160 mL. A 250 mL cup gives margin.

**Step 5: Time budget.** If the pot life is about 20 minutes, mixing (2 min), degassing (5 min), and pouring (3 min) use roughly 10 minutes, leaving a margin of 10 minutes. This is a comfortable buffer for a small batch. [Inference] Pot life shortens at higher ambient temperature and with larger batch mass due to exotherm and heat retention, so verify with the datasheet and a trial batch.

**Step 6: Cure plan.** Room-temperature cure of roughly 4 to 5 hours or a 60 °C oven cure of about 1 hour, provided the mold material's heat deflection temperature exceeds the oven temperature (PLA, for example, softens near 55 to 60 °C, so PETG or ABS or a machined mold is preferable for oven cure).

---

### Molding Approaches at Scale

| Process | Description | Suited For |
| --- | --- | --- |
| Hand casting in printed molds | Manual mix, degas, pour | Prototypes, research |
| Vacuum casting / pressure casting | Machine-assisted degas and fill | Small-batch, higher quality |
| Compression molding | Silicone charge pressed between heated mold halves | Simple geometries, moderate volume |
| Transfer molding | Silicone forced from a pot into a closed cavity | Medium volume, inserts |
| Liquid silicone rubber (LSR) injection molding | Two-part pumped, mixed in-line, injected into heated tool | High-volume production, tight tolerance, food and medical grades |
| Overmolding | Silicone molded onto rigid or textile substrates | Integrated gripper fingers with mounting hardware |
| Silicone 3D printing (DIW, SLA-type) | Direct printing of soft parts | Complex internal channels, custom parts |

LSR injection molding requires machined steel or aluminum tooling and process development, and is economical mainly for larger volumes. [Unverified] Break-even volume depends on the tooling cost and part complexity.

---

### Quality Control and Testing

- **Visual inspection** against a light source for bubbles, voids, and thin spots.
- **Dimensional checks**: wall thickness (calipers on cut sections or CT for critical parts) and overall dimensions.
- **Hardness measurement**: Shore durometer (00 or A scale, as appropriate) on a test coupon cast with each batch. Soft materials need appropriate scale and sample thickness.
- **Tensile test coupons** (for example, dumbbell specimens per ASTM D412 or ISO 37) cast alongside actuators to record batch properties.
- **Leak test**: pressurize under water or with soapy water and inspect for bubbles, or perform a pressure-decay test.
- **Proof and burst test**: increase pressure to a proof level (typically a multiple of operating pressure) inside a protective enclosure.
- **Cycle test**: inflate and deflate to the planned number of cycles and watch for drift, leaks, and delamination.
- **Batch records**: record material lot numbers, mix ratios, cure conditions, ambient temperature, and operator to trace any variation.

```mermaid
flowchart TD
    A[Cured part] --> B{Visual: bubbles, voids, flash?}
    B -- Fail --> X[Reject or rework]
    B -- Pass --> C{Dimensions and wall thickness OK?}
    C -- Fail --> X
    C -- Pass --> D{Leak test at low pressure}
    D -- Fail --> X
    D -- Pass --> E{Proof pressure test}
    E -- Fail --> X
    E -- Pass --> F[Sample cycle-life and property tests per batch]
    F --> G[Release for assembly]
```

---

### Troubleshooting

| Problem | Likely Cause | Remedy |
| --- | --- | --- |
| Tacky or uncured surface | Cure inhibition, wrong mix ratio, incomplete mixing | Barrier-coat mold, verify materials, weigh accurately, mix longer |
| Trapped bubbles | Insufficient degassing, poor vent design, fast pour | Degas, redesign vents, pour slowly, use pressure curing |
| Part tears on demolding | Silicone too soft, insufficient release, sharp corners | Add draft, fillets, release agent, use tougher silicone |
| Delamination at the seam | Contaminated or fully cured surfaces without adequate bond layer | Clean surfaces, bond with wet uncured silicone, add mechanical interlocks or embedded mesh |
| Uneven bending or ballooning | Wall thickness variation, mold misalignment | Improve mold registration, inspect wall thickness |
| Leaks at tubing inlet | Poor seal or stress at the joint | Molded-in barb, silicone adhesive collar, strain relief |
| Surface layer lines from printed mold | Mold finish | Sand, coat, or use higher-resolution printing |
| Silicone starts to gel before pour | Pot life too short, warm environment | Smaller batches, slower cure grade, cooler working temperature |
| Dimensional drift between batches | Inconsistent mixing, cure temperature, mold wear | Standardize procedure, track temperature, replace worn molds |

---

### Safety and Handling

- Work in a ventilated area. Silicone precursors and cleaning solvents can have vapors or skin-irritant properties.
- Wear nitrile gloves and eye protection, and consult the Safety Data Sheet (SDS) for each product.
- Use vacuum chambers and pressure pots only within their rated limits, with appropriate guarding, since a failure can be violent.
- Ovens used with molds should be dedicated (not used for food) and kept within the mold material's temperature limits.
- Keep pneumatic burst tests behind a shield or inside an enclosure.
- Dispose of chemical waste according to local regulations.

---

### Conclusion

Silicone casting and molding give soft gripper builders a flexible path from CAD geometry to a functioning pneumatic finger. Success depends on selecting the right silicone chemistry and hardness, designing molds with proper draft, vents, and registration, avoiding platinum cure inhibition, degassing effectively, and creating robust bonded or seamless interfaces. Multi-material layering, fiber reinforcement, and lost-core techniques extend the design space, while quality control and batch testing turn a one-off prototype into a repeatable process. For high volume, liquid silicone rubber injection molding provides consistency and regulatory-grade materials, at the cost of tooling investment.

---

**Related Topics**

- Platinum-cure inhibition testing and mold sealing coatings
- Lost-core and dissolvable-mold casting for seamless chambers
- Liquid silicone rubber (LSR) injection molding for grippers
- 3D printing of flexible molds and direct silicone printing
- Fiber winding and reinforcement of elastomer actuators
- Strain-limiting layer design and bonding
- Food-grade and medical-grade silicone gripper compliance
- Tensile testing and hyperelastic parameter fitting of cured silicones
- Leak detection and burst testing of pneumatic soft actuators
- Fatigue and aging of silicone soft actuators