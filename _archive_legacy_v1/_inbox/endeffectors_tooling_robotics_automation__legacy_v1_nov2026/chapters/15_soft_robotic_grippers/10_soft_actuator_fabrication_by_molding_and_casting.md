## Soft actuator fabrication by molding and casting


### Overview

**Molding and casting** is the traditional route for making soft actuators. A liquid elastomer precursor (a two-part silicone or polyurethane) is mixed, degassed, poured or injected into a mold, cured into a solid, demolded, and then assembled with other layers, reinforcements, and fittings. A **soft actuator** is a compliant device, usually elastomeric with a modulus of roughly 10 kPa to 10 MPa. It converts a stimulus (typically fluid pressure) into controlled deformation. The standard examples are pneumatic network (PneuNet) bending fingers, bellows, fiber-reinforced tubes, and hollow membrane chambers.

The process is attractive for four reasons:

1. Cast silicones offer very high elongation (several hundred percent), low hysteresis, wide temperature range, and a large commercial hardness catalog.
2. Molds can be made cheaply with 3D printing, CNC machining, or laser-cut layers, so geometry iteration is fast even though the final parts are cast.
3. The same actuator design can be replicated with consistent material properties across batches.
4. Reinforcements (fabric, paper, fibers), sensors, magnets, and rigid inserts can be embedded during casting.

The central engineering problems are bubble-free filling, controlled wall thickness, reliable bonding between cast layers, release from the mold, and sealing at ports. These problems dominate yield and lifetime more than the choice of material.

**Key Points**

- A cast actuator is usually built from two or more cured layers (an inflating layer with chambers plus a strain-limiting base) bonded with uncured elastomer. The bond quality and the void content set the leak rate and fatigue life.
- Platinum-cure (addition-cure) silicones shrink very little and release no byproducts, but their cure is poisoned by sulfur, tin, some amines, and some 3D printing resins. Always test the cure of the exact mold and material pairing before committing to a design.
- Degassing and pot-life budget are coupled. Heating shortens pot life by a similar factor to the cure speedup, so process time must be planned together.
- Mold design (draft, parting line, vents, core pins, alignment) controls demolding damage, flash, and wall-thickness variation.
- Cure temperature is limited by the mold material, and heat-cured parts shrink on cooling by roughly the thermal expansion coefficient times the temperature drop (about 2 % at 100 °C cure for typical silicone).
- Values quoted here (pot life, cure time, viscosity, hardness) are representative manufacturer-type figures and process heuristics. Confirm them against the current datasheet and with test pours, because behavior varies with lot, temperature, humidity, and mold.

### Process Overview

```mermaid
flowchart TD
    A["Define actuator: stroke, force, pressure, size"] --> B["Select elastomer and reinforcement"]
    B --> C["Design mold: parting line, cores, vents, alignment"]
    C --> D["Fabricate mold: print, machine, or laser-cut"]
    D --> E["Prepare mold: clean, seal, apply release agent"]
    E --> F["Weigh and mix parts A and B"]
    F --> G["Degas under vacuum"]
    G --> H["Pour or inject into mold, vent trapped air"]
    H --> I["Cure at controlled temperature"]
    I --> J["Demold and trim flash"]
    J --> K["Bond layers and insert strain-limiting layer"]
    K --> L["Attach tubing, seal ports"]
    L --> M["Leak test, proof pressure, stroke check"]
    M --> N{"Passes?"}
    N -- "No" --> O["Diagnose: voids, bond, thickness, cure"]
    O --> C
    N -- "Yes" --> P["Characterize and integrate into gripper"]
```

### Materials

#### Elastomer Families for Casting

| Family | Cure chemistry | Strengths | Limitations |
| --- | --- | --- | --- |
| Platinum-cure silicone (addition cure) | Hydrosilylation, two-part, room temperature or heat | Very low shrinkage, no byproducts, tunable cure, wide hardness range, biocompatible grades | Cure inhibition, modest tear strength, high gas permeability, difficult bonding to other materials |
| Tin-cure silicone (condensation cure) | Moisture or catalyst condensation, releases alcohol or other byproducts | Tolerant of contaminants, cheap | Higher shrinkage, byproduct release, thick sections cure slowly, tends to age |
| One-part RTV silicone | Moisture cure | Convenient adhesive and sealant | Very slow in thick sections, used for bonding rather than casting |
| Polyurethane casting resins | Isocyanate-polyol reaction | Better abrasion and tear resistance, higher strength, lower gas permeability | Moisture sensitive (bubbles), shorter pot life, less elongation, stiffer |
| Photocurable elastomer casting resins | UV cure | Fast cure | Limited availability, shallow cure depth for thick sections |
| Hydrogel precursors | Photo or ionic crosslinking | Biocompatibility, ionic and hydraulic functions | Dehydration, low tear strength, bonding to elastomers needs surface chemistry |

Platinum-cure silicone dominates soft pneumatic actuator casting.

#### Representative Silicones (approximate; confirm the current datasheet)

| Product class | Hardness | Mix ratio | Approx. pot life | Approx. cure (room temperature) | Typical role |
| --- | --- | --- | --- | --- | --- |
| Ecoflex 00-10 | Shore 00-10 | 1A:1B | about 30 min | about 4 h | Very soft membranes (fragile, tacky) |
| Ecoflex 00-30 | Shore 00-30 | 1A:1B | about 45 min | about 4 h | Inflating chambers |
| Ecoflex 00-50 | Shore 00-50 | 1A:1B | about 18 min | about 3 h | Slightly stiffer bodies |
| Dragon Skin 10 Medium | Shore A 10 | 1A:1B | about 20 min | about 5 h | Stiffer chambers, strain-limiting layers |
| Dragon Skin 10 Fast | Shore A 10 | 1A:1B | about 8 min | about 75 min | Fast-cure layers |
| Dragon Skin 30 | Shore A 30 | 1A:1B | about 45 min | about 16 h | Stiffer fingers, skins, caps |
| Sylgard 184 | Shore A about 40 to 50 | 10:1 base to curing agent by weight | long at room temperature | about 48 h, or tens of minutes at 100 to 150 °C | Stiff passive layers, microchannels, clear parts |

Mix ratios are given by weight or volume depending on the product, so follow the datasheet. Weighing on a scale (resolution 0.01 g for small batches) is more accurate than volume measurement.

#### Polyurethane Casting Resins

Polyurethane casting products (for example soft two-part urethanes in the Shore A 10 to 60 range) have typical pot lives of tens of minutes and overnight cures [Unverified: product-specific, check the datasheet]. Isocyanate components react with moisture to form carbon dioxide bubbles, so keep containers sealed, use dry tools, and limit humidity. Typical benefits are higher abrasion resistance and lower gas permeability than silicone, at the cost of less elongation and more hysteresis.

#### Additives and Modifiers

| Additive | Purpose | Cautions |
| --- | --- | --- |
| Softening additive (for example a "slacker" type silicone fluid) | Lowers hardness and increases tackiness | Can bleed over time and reduce bond strength |
| Thickener (thixotropic agent) | Raises viscosity for brush or doctor-blade coating and keeps material on vertical surfaces | Changes cure and may trap bubbles |
| Fumed silica | Reinforcing filler, rheology control | Increases stiffness and tear strength, dispersion needs care |
| Pigment | Visual inspection of layers, bond lines, and voids | Use silicone-compatible pigments at low loading, since some pigments inhibit cure |
| Conductive fillers (carbon black, CNT, metal powders) | Conductive channels or sensors | Strong effect on cure and stiffness |
| Silicone fluid or solvent | Viscosity reduction for thin films | Solvents shrink the part when they evaporate and can swell molds |

#### Cure Inhibition

Platinum catalysts are poisoned by certain chemistries. The effect appears as a tacky, uncured, or partially cured surface or layer.

| Inhibitor source | Examples |
| --- | --- |
| Sulfur compounds | Sulfur-containing modeling clays, some natural rubbers and vulcanized rubber, some latex and gloves |
| Tin compounds | Tin-cure silicones, tin catalyst residues, some PVC stabilizers |
| Amines and nitrogen compounds | Amine curing epoxy, some urethanes |
| Uncured photoresin | SLA and DLP printed molds with residual resin or photoinitiator |
| Other | Some solder fluxes, some oils, some solvents, some pigments |

Mitigation steps commonly used: fully post-cure and thoroughly wash printed resin molds, bake to drive off volatiles, seal the mold surface with a compatible coating, switch to FFF molds, and always cast a small test patch in the mold before a full pour.

### Mold Design

#### Mold Materials

| Material | Strengths | Limitations |
| --- | --- | --- |
| FFF-printed PLA | Cheap and fast, good for prototypes | Glass transition roughly 55 to 65 °C limits heat curing. Layer lines transfer to the part. Porous, may need sealing |
| FFF-printed PETG or ABS | Higher temperature tolerance than PLA (ABS higher than PETG) | Warping, layer lines, ABS fumes |
| Resin-printed (SLA or DLP) | Smooth surface, fine detail | Cure inhibition risk, brittleness, possible swelling by silicone additives |
| CNC-machined aluminum or acetal | Excellent finish and tolerance, durable, high-temperature cure possible | Cost, machining time, difficult undercuts |
| Laser-cut acrylic layers | Fast for extruded shapes and spacers | Limited to 2.5D, solvent and heat limits |
| Silicone secondary mold | Flexible, easy demolding of complex shapes | Needs a master pattern, silicone-on-silicone release agent needed |

Layer lines and surface texture on a mold transfer into the cast part and can act as stress concentrators or initiators for tear propagation, so sand, coat, or smooth critical surfaces.

#### Design Rules (starting points; confirm by test)

| Feature | Guideline | Reason |
| --- | --- | --- |
| Draft angle | 1 to 3° on vertical walls where rigid molds are used | Easier demolding |
| Parting line | Place away from high-strain walls and from sealing surfaces | Flash lines and seams are weak and leak-prone |
| Minimum wall thickness for soft silicone | About 0.8 to 1.5 mm for pneumatic walls | Thinner walls tear during demolding, trap bubbles, and vary in thickness |
| Corner fillets | Radius of about 0.5 mm or larger on chamber corners | Reduces stress concentration and tearing |
| Vents | At the highest points of every cavity, about 0.5 to 1 mm | Lets air escape as viscous silicone fills |
| Sprue and gate | Large enough to pour, positioned low or at one end to push air forward | Avoids air entrapment |
| Overflow reservoir | Include a small excess volume | Accommodates trapped air, volume error, and cure shrinkage |
| Core pins and inserts | Tapered, with a locating feature at both ends | Positioning and extraction |
| Alignment features | Pegs, keyed holes, or registration pins | Ensures that two-part molds mate repeatably |
| Mold sealing | Gaskets, O-ring grooves, clamps, or tape on the parting line | Uncured silicone leaks through very small gaps |
| Mold volume margin | Cavity volume known by CAD and checked by weighing water or test pours | Accurate mix mass |
| Standoffs for sheet casting | Spacer shims of known thickness | Sets uniform layer thickness |

#### PneuNet Mold Geometry

A **pneumatic network (PneuNet)** actuator is a row of connected chambers inside an elastomer body. Pressurizing the chambers expands them and curls the actuator toward the stiffer, strain-limiting base. The mold for the top (chambered) layer has raised ribs that form the chamber voids, and the layer has a thin top skin and thin side walls so that the chambers expand preferentially. A second, flat mold (or a spacer plate) forms the base layer. Chamber count, wall thickness, and gap width are the main design parameters for bending angle and required pressure.

### Casting and Molding Techniques

| Technique | Description | Best for | Watch out for |
| --- | --- | --- | --- |
| Open pour casting | Pour into an open cavity and cure | Flat layers, base layers, simple bodies | Meniscus, dust, free-surface thickness variation |
| Two-part closed mold | Mold halves clamped, filled through sprue and vented | Hollow shapes, accurate outer surfaces | Trapped air, leakage at parting line |
| Multi-step layer casting | Cast, partially or fully cure, then add the next layer | Layered actuators, reinforcement embedding | Interface bond strength |
| Core-and-cavity (removable core) | Core pin or rod forms an internal channel | Tubular actuators, bellows, channels | Core extraction tearing, core-wall wall-thickness variation |
| Sacrificial (lost) core | A meltable or soluble core cast in place and removed | Complex internal channels | Residue, core stability, solvent compatibility |
| Rotational casting | Mold with a measured volume of liquid rotated on two axes while the elastomer gels | Hollow thin-walled bodies without seams | Uniformity depends on viscosity, rotation, gel timing |
| Dip casting | Mandrel dipped in elastomer for coating | Thin skins, balloons | Thickness uniformity |
| Injection into a closed mold | Syringe or pressurized injection with a separate vent | Thin or intricate cavities | Pressure can deform the mold, bubble entrapment |
| Vacuum-assisted casting | Mold filled under vacuum or cast then degassed in mold | Bubble-free polyurethane or silicone | Mold must withstand vacuum, material outgassing |
| Liquid injection molding (industrial) | Two-part liquid silicone pumped into a heated metal mold | Mass production | Tooling cost and equipment |
| Overmolding | Elastomer molded over a rigid or flexible insert | Rigid mounting flanges, fabric, sensors | Surface preparation and interlocks needed |
| Fiber winding and overcast | Wind inextensible thread around a cast tube, then cast a second layer | Fiber-reinforced bending, twisting, or extending actuators | Winding accuracy, bond between layers |

#### Sheet Thickness Control

For a layer cast between a base plate and a spacer-defined top plate or leveled surface, thickness equals the spacer height. For a free-surface pour in a cavity of planform area $A$ and poured volume $V$, the thickness is:

$$t=\frac{V}{A}$$

Doctor-blade drawing, a press plate with shims, or a spin coater gives better uniformity than a free pour.

#### Rotational Casting Wall Thickness

For a thin hollow body of cavity inner area $A_c$ with an elastomer volume $V_s$ poured and gelled as a uniform coating, the wall thickness is approximately:

$$t\approx\frac{V_s}{A_c}$$

For example, 5 mL (5000 mm³) of silicone in a cavity with 5000 mm² of inner surface gives about 1 mm. Real thickness is not uniform because drainage, rotation speed, and the gelation timing redistribute material, so verify by sectioning and by weighing.

#### Fiber-Reinforced Tube Fabrication

1. Cast an inner elastomer tube around a core rod (the rod sets the inner diameter). Keep the tube on a rod or in a sleeve to support it.
2. Wind inextensible thread (for example aramid or nylon) at a controlled helix angle, using a lathe or winding fixture. Add a flat inextensible strip or fabric along one side to bias bending, if bending is the target.
3. Overcast a thin second layer to embed the fiber and strip.
4. Cap the distal end with a cast plug and attach a tube at the base.

For an idealized thin-walled cylinder with inextensible helical fiber at angle $\beta$ from the axis, the enclosed volume scales as:

$$V\propto \sin^2\beta\,\cos\beta$$

This is maximal at $\tan\beta=\sqrt{2}$, or $\beta\approx54.7^\circ$. On pressurization, the fiber constraint drives the angle toward $54.7^\circ$. Fiber angles above this value tend to produce axial elongation, and angles below tend to produce axial shortening. The relation assumes inextensible fiber, negligible elastomer stiffness, and a thin wall, so real actuators deviate.

### Standard Workflow: Pneumatic Bending Finger

The following is a generic two-layer PneuNet protocol. Adapt times and temperatures to the specific product.

1. **Prepare molds.** Wash, dry, and inspect. Seal porous printed surfaces and apply a release agent compatible with the elastomer. Test cure in a small area first if cure inhibition is possible.
2. **Weigh and mix.** Compute the mass from the cavity volume and density with a waste allowance of roughly 15 to 25 %. Weigh parts A and B to the specified ratio and mix thoroughly for the datasheet time, scraping sides and bottom.
3. **Degas.** Place the mix in a container with ample headspace (three to four times the liquid volume, to accommodate foaming) under vacuum until foaming collapses. Keep this step within the pot life.
4. **Pour.** Pour in a thin stream into the lowest point or a gate, letting air escape through the vents. Tap or vibrate gently. Do not trap air under ribs.
5. **Cure.** Cure at room temperature or at a modest elevated temperature allowed by the mold material.
6. **Demold.** Release the layer slowly, peeling from the ribs and supporting thin walls. Trim flash with a sharp blade.
7. **Prepare the base layer.** Cast a thin flat layer with a strain-limiting insert (paper, fabric mesh, or a stiffer silicone), or embed it within the base. Cure partially or fully.
8. **Bond.** Spread a thin film of uncured elastomer of the same type on the base. Press the chambered layer onto it and cure. Check that the film fills the gaps without flooding the chamber openings.
9. **Install tubing.** Insert silicone tubing into the inlet. Seal with silicone adhesive and, if needed, a cast collar or sleeve.
10. **Test.** Check for leaks (low pressure underwater), proof pressure, and stroke versus pressure, then record the batch data.

### Process Physics and Calculations

#### Mass Budget

For a cavity of volume $V$ and elastomer density $\rho$ with waste fraction $w$:

$$m_{mix}=\rho V(1+w)$$

Split by the mix ratio, for example 1A:1B gives half of $m_{mix}$ to each part.

#### Degassing

Entrained bubbles expand under vacuum. For an isothermal ideal gas bubble, ignoring surface tension and viscous resistance:

$$\frac{V_2}{V_1}=\frac{P_1}{P_2},\qquad\frac{r_2}{r_1}=\left(\frac{P_1}{P_2}\right)^{1/3}$$

At a vacuum of 90 kPa below atmosphere, the absolute pressure is about 11 kPa, so the bubble volume increases by about nine times and the radius by about 2.1 times. The expanded bubble rises faster (rise speed scales with $r^2$), which is why vacuum degassing works. The foam can also rise several times the original liquid height, so use a large container.

For a small spherical bubble of radius $r$ in a Newtonian liquid of viscosity $\mu$ and density $\rho_l$, the terminal rise velocity at low Reynolds number is:

$$v=\frac{2}{9}\frac{(\rho_l-\rho_g)\,g\,r^2}{\mu}\quad(\text{rigid-sphere Stokes})$$

A bubble with a mobile (clean) interface rises faster, up to $v=\frac{1}{3}\frac{\rho_l g r^2}{\mu}$ (about 1.5 times larger). Uncured silicone mixtures can be shear thinning, so these formulas are estimates. A bubble with $r=0.5$ mm in a 3 Pa·s liquid at atmospheric pressure rises at roughly 0.2 to 0.3 mm/s, so a 20 mm deep pour needs about 70 to 100 s to clear it without vacuum, and a stiffer, more viscous mixture of 23 Pa·s takes about 7 times longer. Pouring thin layers and degassing under vacuum shortens the time. Total degassing, pouring, and filling time must be well under pot life.

#### Temperature, Pot Life, and Cure Time

Cure speed increases with temperature. A common engineering rule is that reaction rate roughly doubles for each 10 °C rise ($Q_{10}\approx2$), so for times $t_1$ at temperature $T_1$ and $t_2$ at $T_2$:

$$t_2=t_1\,Q_{10}^{-(T_2-T_1)/10}$$

This is a rough estimate for a single thermally activated reaction and is not a substitute for the datasheet [Inference: real behavior depends on product and catalyst]. The same acceleration applies to pot life, so a mixed batch poured into a hot mold may gel before the cavity fills. A more rigorous form is the Arrhenius relation, in which the rate constant is $k=A\,e^{-E_a/(RT)}$ with activation energy $E_a$ and gas constant $R$.

#### Thermal Shrinkage

Parts cured at elevated temperature contract on cooling. The linear shrinkage from cure temperature $T_c$ to room temperature $T_r$ is approximately:

$$\Delta L=L\,\alpha\,(T_c-T_r)$$

For a silicone with $\alpha\approx3\times10^{-4}$ K⁻¹ (typical order for PDMS), a 100 mm part cured at 100 °C shrinks by about 2.4 mm after cooling. Dimensional accuracy tasks (for example press-fit ports) should account for this or cure at room temperature. Cure shrinkage of platinum-cure silicone itself is very small (typically well below 1 %, check the datasheet), whereas condensation-cure systems shrink more.

#### Leak Rate from Pressure Decay

For a sealed chamber of internal volume $V$ whose gauge or absolute pressure drops by $\Delta P$ in time $\Delta t$, the equivalent leak flow at atmospheric pressure is approximately (isothermal ideal gas):

$$Q_{leak}\approx\frac{V}{P_{atm}}\frac{\Delta P}{\Delta t}$$

For silicone, a component of this loss is **permeation through the wall** rather than a defect. Compare with a known good reference actuator.

#### Wall Stress Sanity Check

For a thin cylindrical wall of radius $r$ and thickness $t$ under internal pressure $P$, the hoop stress is $\sigma=Pr/t$. This ignores large strain, nonuniform thickness, and stress concentrations, so use it as an order-of-magnitude check only.

### Reinforcements and Strain-Limiting Layers

| Option | Function | Comments |
| --- | --- | --- |
| Printer paper | Inextensible base layer, easy to embed | Wicks uncured silicone, which can stiffen the interface. Thin and low cost |
| Woven or mesh fabric (nylon, polyester) | Inextensible but flexible base layer | Allows bonding through the weave, good peel resistance |
| Thin polymer film (PET, polyimide) | Stiff, smooth strain limiter | Needs surface treatment for adhesion, peels easily |
| Stiffer silicone (higher durometer) | Extensible but stiffer limiter | Simple, gives less restriction than inextensible layers |
| Aramid or nylon thread (helical) | Circumferential reinforcement | Controls radial expansion and gives twisting or elongation |
| Embedded wire or spring | Axial support | Stiffness added, risk of delamination |
| Mechanical stops or rigid caps | Limit inflation | Prevent ballooning and overstroke |

Place the inextensible layer on the side of the actuator that should resist elongation. Distance of the limiter from the neutral axis and its stiffness govern the bending curvature.

### Bonding, Tubing, and Sealing

| Task | Method | Notes |
| --- | --- | --- |
| Bond cured layer to uncured layer | A thin film of uncured same-type elastomer between them, then cure | Typically the strongest bond for silicone-on-silicone |
| Bond two fully cured surfaces | Silicone adhesive, or a thin film of uncured silicone, or plasma treatment | Adhesion between fully cured platinum silicone surfaces is weak without a bonding agent |
| Bond to fabric | Cast through the weave | Wicking can change local stiffness |
| Bond to rigid parts | Plasma or primer, mechanical interlocks (holes, undercuts, barbs) | Overmolding with interlocks resists peel |
| Install tubing | Insert barbed tube through a hole, seal with silicone adhesive, add a collar | Tube movement fatigues the junction, so strain-relieve |
| Close the distal end | Cast a cap, or bond a pre-cured cap with uncured silicone | Cap thickness is a common burst point |

Silicone adhesives that cure by moisture are slow in thick sections, so keep bond lines thin. Plasma treatment improves bonding for PDMS and many surfaces, but effectiveness varies with the formulation and the time between treatment and bonding.

### Embedded Features

- **Fabric, mesh, and fibers**: placed in the mold or between layers before the second pour.
- **Magnets and rigid inserts**: held in position by locating pockets or a pre-pour, and locked in by undercuts.
- **Sensor channels**: molded channels filled afterward with conductive liquid metal or ink and sealed, or conductive layers cast between elastomer layers.
- **Sacrificial cores**: wax, low-melting-point materials, soluble polymers, or gel cores that are removed after curing to form channels. Choose a core compatible with the cure (no inhibition) and with the cure temperature, and check residue and complete removal.
- **Pneumatic manifolds**: rigid printed parts overmolded or bonded to the soft body for multi-finger distribution.

### Demolding and Post-Processing

| Step | Advice |
| --- | --- |
| Release agent | Use a product compatible with the elastomer and with the cure chemistry. Silicone-on-silicone molds need a dedicated release agent |
| Demolding | Remove the part slowly, supporting thin walls, working around ribs |
| Flash trimming | Use a sharp blade or scissors, avoiding nicks that can grow into tears |
| Surface tack | Very soft silicones are tacky. Dusting with talc or cornstarch, or a thin coating, reduces sticking |
| Post-cure | Some systems benefit from a post-cure to drive off volatiles and complete crosslinking, within the mold temperature limits |
| Conditioning | Cycle the actuator several times at working pressure to settle initial stress softening before final characterization |

### Quality Control and Testing

| Check | Method | What it reveals |
| --- | --- | --- |
| Mass check | Weigh the part and compare with density times volume | Voids and missing material |
| Visual and transillumination | Backlight under magnification | Bubbles, thin spots, delamination |
| Dimension and thickness | Calipers, section one part per batch, thickness gauge | Wall variation |
| Hardness | Durometer on a cured test coupon (Shore 00 or A, ASTM D2240) | Mix ratio and cure state |
| Tensile coupon | Tensile test on a cast dumbbell (ASTM D412 or ISO 37) | Modulus and elongation actually achieved |
| Leak test | Underwater at low pressure or pressure decay (see leak rate formula) | Pinholes, port leaks, bond defects |
| Proof pressure | Hold at a multiple of the working pressure for a short time | Weak interfaces and thin walls |
| Stroke and force | Bending angle and blocked force versus pressure | Functional performance and batch consistency |
| Burst test (sample) | Raise pressure slowly in a protective enclosure | Burst margin and failure location |

Record lot numbers, mix ratio, temperatures, humidity, degassing time, and cure schedule for every batch, because these are the primary sources of unit-to-unit variation.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Surface remains tacky or uncured | Cure inhibition, wrong mix ratio, poor mixing | Change mold material or seal it, verify ratio by weight, mix longer |
| Bubbles in the part | Air entrapped during mixing or pour, inadequate degassing | Degas, pour thin, vent at high points, use vacuum or pressure during cure |
| Incomplete fill | Viscosity too high, vents blocked, pot life exceeded | Warm mold slightly, enlarge gates and vents, work faster |
| Flash at the parting line | Mold halves not sealed | Add gaskets, clamp, tape seam |
| Part tears during demolding | Thin walls, no draft, sharp corners, high tack | Add draft and fillets, use a release agent, use a flexible secondary mold |
| Wall thickness varies | Core misalignment, free-surface pour, rotation not uniform | Add registration features, use spacers, sectioned verification |
| Delamination at the bond line | Cured-to-cured bonding without adhesive, contamination | Bond to uncured film, treat surfaces, add interlocks |
| Leak at the tube joint | Weak or flexing joint | Collar, adhesive, strain relief, larger bond area |
| Actuator balloons sideways | Weak strain limiter or thick sidewalls | Stiffer base, thinner roof and side walls only where intended, thicker floor |
| Low stroke at expected pressure | Stiffer than expected, thick walls, too much adhesive, wrong durometer | Verify modulus by coupon, thin the walls, reduce the adhesive film |
| Surface texture copied from mold | Layer lines or tool marks | Sand, vapor smooth, coat the mold |
| Printed mold deforms in oven | Cure temperature above the material's softening range | Lower the temperature, use a higher-temperature mold material |
| Part warps or dimension off | Thermal shrinkage on cooling | Cure at room temperature or compensate dimensions |

### Safety and Environment

- Use a vacuum chamber rated for vacuum, with a shield or guard, and never use a damaged chamber. Do not use unrated glass or thin plastic containers.
- Wear gloves, eye protection, and suitable clothing. Check glove compatibility with the cure chemistry to avoid inhibition and skin exposure.
- Ventilate the workspace for urethane (isocyanates), solvents, and heat-cured fumes. Follow the supplier's safety data sheet.
- Heating ovens with printed molds can release fumes and deform molds, so monitor the temperature.
- Liquid-metal conductors (gallium alloys) attack aluminum and need contained handling and clean-up.
- Cure leftover mixed material before disposal and follow local regulations for waste.

### Comparison With Additive Manufacturing

| Aspect | Molding and casting | Additive manufacturing (refresher: layer-by-layer printing of the part itself) |
| --- | --- | --- |
| Material choice | Wide silicone and polyurethane range, high elongation, low hysteresis | Narrower elastomer range, anisotropic, lower elongation in many cases |
| Geometry | Limited by demolding and core removal | Internal channels and gradients possible |
| Iteration | Mold changes needed per design change | Direct CAD to part |
| Repeatability | High once the process is controlled | Varies with machine and settings |
| Throughput | Parallel pours per batch, but long cure times | Sequential, per-part time |
| Labor | Manual steps (mixing, pouring, bonding) | Mostly automated |
| Interfaces | Bonded layers can leak or delaminate | Monolithic parts avoid bonded seams, but have layer lines |

Cast silicone is generally preferred when stroke, softness, and cyclic repeatability matter most, and hybrid approaches (printed molds plus cast silicone) combine design freedom with material quality.

### Worked Example

The script below performs a resin budget, estimates the temperature scaling of pot life and cure time, quantifies bubble expansion and rise time, estimates thermal shrinkage, converts a pressure-decay test into a leak rate, and evaluates the fiber-angle volume relation. All inputs are illustrative. Real values vary with the product, lot, temperature, and geometry.

```python
import numpy as np

def mix_masses(volume_ml, density_g_ml, waste=0.20, ratio=(1, 1)):
    total = volume_ml * (1.0 + waste) * density_g_ml
    parts = float(sum(ratio))
    return total, [total * r / parts for r in ratio]

def cure_time(t_ref, T_ref_c, T_c, q10=2.0):
    return t_ref * q10 ** (-(T_c - T_ref_c) / 10.0)

def bubble_expansion(p_atm_kpa, vacuum_gauge_kpa):
    p_abs = p_atm_kpa - vacuum_gauge_kpa
    vol_ratio = p_atm_kpa / p_abs
    return p_abs, vol_ratio, vol_ratio ** (1.0 / 3.0)

def rise_velocity(r_m, mu_pa_s, rho_l, rho_g=1.2, g=9.81, model="stokes"):
    k = 2.0 / 9.0 if model == "stokes" else 1.0 / 3.0
    return k * (rho_l - rho_g) * g * r_m ** 2 / mu_pa_s

def thermal_shrink(length_mm, alpha_per_k, dT):
    return length_mm * alpha_per_k * dT

def leak_rate_ml_min(volume_ml, p0_kpa, p1_kpa, dt_s, p_atm_kpa=101.3):
    return volume_ml / p_atm_kpa * (p0_kpa - p1_kpa) / dt_s * 60.0

def fiber_volume_rel(beta_deg):
    b = np.radians(beta_deg)
    return np.sin(b) ** 2 * np.cos(b)

print("Resin budget")
for name, vol, rho in [("Ecoflex-class top layer", 24.0, 1.07), ("Base layer", 8.0, 1.07)]:
    total, parts = mix_masses(vol, rho)
    print(f"  {name:24s} cavity {vol:5.1f} mL -> mix {total:5.1f} g (A {parts[0]:5.1f} g, B {parts[1]:5.1f} g)")

print("\nTemperature scaling of pot life and cure (Q10 = 2, rough estimate)")
for T in [23.0, 40.0, 50.0, 60.0]:
    pot = cure_time(45.0, 23.0, T)
    cure = cure_time(240.0, 23.0, T)
    print(f"  {T:4.0f} C: pot life ~ {pot:5.1f} min, cure ~ {cure:6.1f} min")

print("\nBubble expansion under vacuum")
p_abs, vr, rr = bubble_expansion(101.3, 90.0)
print(f"  absolute pressure = {p_abs:.1f} kPa, volume x{vr:.2f}, radius x{rr:.2f}")

print("\nBubble rise time over 20 mm depth (atmospheric, r = 0.5 mm)")
for name, mu, rho in [("Low viscosity (3 Pa.s)", 3.0, 1070.0), ("High viscosity (23 Pa.s)", 23.0, 1070.0)]:
    for model in ["stokes", "free"]:
        v = rise_velocity(0.5e-3, mu, rho, model=model)
        t = 0.020 / v
        print(f"  {name:25s} {model:6s}: v = {v*1e3:6.3f} mm/s, t = {t:7.1f} s")

print("\nSame bubble expanded under vacuum (radius x2.08 -> r = 1.04 mm), low viscosity")
r_exp = 0.5e-3 * rr
for model in ["stokes", "free"]:
    v = rise_velocity(r_exp, 3.0, 1070.0, model=model)
    print(f"  {model:6s}: v = {v*1e3:6.3f} mm/s, t(20 mm) = {0.020 / v:6.1f} s")

print("\nThermal shrinkage on cooling")
for Tc in [25.0, 60.0, 80.0, 100.0]:
    d = thermal_shrink(100.0, 3.1e-4, Tc - 23.0)
    print(f"  cure at {Tc:5.0f} C -> {d:5.2f} mm shrink per 100 mm (cooling to 23 C)")

print("\nLeak rate from pressure decay")
q = leak_rate_ml_min(12.0, 150.0, 145.0, 60.0)
print(f"  12 mL chamber, 150 -> 145 kPa abs in 60 s: ~{q:.2f} mL/min at atmospheric pressure")

print("\nFiber angle and relative enclosed volume (V ~ sin^2(b) cos(b))")
bmax = np.degrees(np.arctan(np.sqrt(2)))
print(f"  volume-maximizing angle = {bmax:.2f} deg")
for b in [30.0, 54.74, 80.0]:
    print(f"  beta = {b:5.2f} deg: V/V_max = {fiber_volume_rel(b)/fiber_volume_rel(bmax):.3f}")
```

**Output**

```text
Resin budget
  Ecoflex-class top layer  cavity  24.0 mL -> mix  30.8 g (A  15.4 g, B  15.4 g)
  Base layer               cavity   8.0 mL -> mix  10.3 g (A   5.1 g, B   5.1 g)

Temperature scaling of pot life and cure (Q10 = 2, rough estimate)
    23 C: pot life ~  45.0 min, cure ~  240.0 min
    40 C: pot life ~  13.9 min, cure ~   73.9 min
    50 C: pot life ~   6.9 min, cure ~   36.9 min
    60 C: pot life ~   3.5 min, cure ~   18.5 min

Bubble expansion under vacuum
  absolute pressure = 11.3 kPa, volume x8.96, radius x2.08

Bubble rise time over 20 mm depth (atmospheric, r = 0.5 mm)
  Low viscosity (3 Pa.s)    stokes: v =  0.194 mm/s, t =   103.0 s
  Low viscosity (3 Pa.s)    free  : v =  0.291 mm/s, t =    68.7 s
  High viscosity (23 Pa.s)  stokes: v =  0.025 mm/s, t =   789.7 s
  High viscosity (23 Pa.s)  free  : v =  0.038 mm/s, t =   526.5 s

Same bubble expanded under vacuum (radius x2.08 -> r = 1.04 mm), low viscosity
  stokes: v =  0.838 mm/s, t(20 mm) =   23.9 s
  free  : v =  1.257 mm/s, t(20 mm) =   15.9 s

Thermal shrinkage on cooling
  cure at    25 C ->  0.06 mm shrink per 100 mm (cooling to 23 C)
  cure at    60 C ->  1.15 mm shrink per 100 mm (cooling to 23 C)
  cure at    80 C ->  1.77 mm shrink per 100 mm (cooling to 23 C)
  cure at   100 C ->  2.39 mm shrink per 100 mm (cooling to 23 C)

Leak rate from pressure decay
  12 mL chamber, 150 -> 145 kPa abs in 60 s: ~0.59 mL/min at atmospheric pressure

Fiber angle and relative enclosed volume (V ~ sin^2(b) cos(b))
  volume-maximizing angle = 54.74 deg
  beta = 30.00 deg: V/V_max = 0.562
  beta = 54.74 deg: V/V_max = 1.000
  beta = 80.00 deg: V/V_max = 0.438
```

The temperature table shows why heating a mold to shorten cure also shortens working time. At 50 °C the mix has only about 7 minutes of pot life on this estimate, which is too short for a careful degas and fill. Degassing under vacuum shortens the bubble-clearing time from minutes to seconds by expanding bubbles, but mixed viscosity, foaming, and the real (non-ideal) bubble dynamics make the numbers approximate. The leak figure includes any permeation loss, so compare it with a reference part.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="mc1">
<title id="mc1">(svg_diagram) Casting a two-layer pneumatic network actuator</title>
<rect width="720" height="340" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">(svg_diagram) Casting a two-layer pneumatic network actuator</text>
<text x="125" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">1 Pour, degas, cure</text>
<rect x="30" y="88" width="190" height="42" fill="#cfe3f5" stroke="#2b5d8a" stroke-width="1.5" />
<rect x="45" y="100" width="20" height="30" fill="#8c8c8c" stroke="#1a1a1a" />
<rect x="85" y="100" width="20" height="30" fill="#8c8c8c" stroke="#1a1a1a" />
<rect x="125" y="100" width="20" height="30" fill="#8c8c8c" stroke="#1a1a1a" />
<rect x="165" y="100" width="20" height="30" fill="#8c8c8c" stroke="#1a1a1a" />
<rect x="20" y="130" width="210" height="36" fill="#8c8c8c" stroke="#1a1a1a" stroke-width="2" />
<rect x="20" y="88" width="10" height="42" fill="#8c8c8c" stroke="#1a1a1a" />
<rect x="220" y="88" width="10" height="42" fill="#8c8c8c" stroke="#1a1a1a" />
<line x1="125" y1="70" x2="125" y2="86" stroke="#c0392b" stroke-width="2" />
<polygon points="125,86 121,78 129,78" fill="#c0392b" />
<text x="140" y="78" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">pour</text>
<text x="125" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">ribs in the mold form the chambers</text>
<text x="360" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">2 Demold top layer</text>
<rect x="265" y="100" width="190" height="45" fill="#cfe3f5" stroke="#2b5d8a" stroke-width="1.5" />
<rect x="280" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="320" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="360" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="400" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<text x="360" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">open chambers face down</text>
<text x="595" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">3 Bond, tube, seal</text>
<rect x="500" y="100" width="190" height="45" fill="#cfe3f5" stroke="#2b5d8a" stroke-width="1.5" />
<rect x="515" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="555" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="595" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="635" y="115" width="20" height="30" fill="#ffffff" stroke="#2b5d8a" />
<rect x="500" y="145" width="190" height="14" fill="#8c8c8c" stroke="#1a1a1a" stroke-width="1.5" />
<rect x="470" y="124" width="30" height="8" fill="#e3b27a" stroke="#9a6320" />
<text x="595" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">strain-limiting base closes the chambers</text>
<text x="20" y="232" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Blue: cast elastomer (thin roof and side walls inflate). Gray: mold block with ribs (panel 1) or strain-limiting base (panel 3).</text>
<text x="20" y="252" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Orange: inlet tube. The base is bonded with a thin film of uncured elastomer of the same type, then cured.</text>
<text x="20" y="272" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Pressurizing the chambers expands the thin walls and curls the actuator toward the stiffer base layer.</text>
<text x="20" y="300" font-family="Arial, sans-serif" font-size="12" fill="#555555">Schematic only: proportions, wall thickness, and chamber count are not to scale.</text>
</svg>

### Method Selection Guide

```mermaid
flowchart TD
    S["Need a cast soft actuator"] --> Q1{"Hollow body without a seam?"}
    Q1 -- "Yes" --> R["Rotational casting or sacrificial core"]
    Q1 -- "No" --> Q2{"Chambers with a strain-limiting base?"}
    Q2 -- "Yes" --> P["Two-layer cast: ribbed top mold plus bonded base"]
    Q2 -- "No" --> Q3{"Need helical or fiber reinforcement?"}
    Q3 -- "Yes" --> F["Cast tube on core, wind fiber, overcast"]
    Q3 -- "No" --> Q4{"Need rigid inserts or fabric embedded?"}
    Q4 -- "Yes" --> O["Overmolding with interlocks and surface treatment"]
    Q4 -- "No" --> Q5{"Production volume high?"}
    Q5 -- "Yes" --> L["Liquid injection molding with metal tooling"]
    Q5 -- "No" --> C["Open or closed pour casting in printed molds"]
```

**Conclusion**

Molding and casting produces soft actuators with the best elastomer quality (high elongation, low hysteresis, stable properties) at low tooling cost, and it suits both prototypes and moderate production. Success depends on controlling a few process variables: mix ratio by weight, thorough degassing within the pot life, mold compatibility with the cure chemistry, wall thickness set by mold geometry and spacers, bond quality between layers, and careful sealing at ports. Design the mold for demolding and venting from the start, plan temperature and time together because heat shortens pot life, and account for thermal shrinkage if parts are heat cured. Validate each batch with mass, leak, proof-pressure, and stroke checks, and treat all datasheet-type numbers as starting points to be verified on the actual materials and molds.

**Related Topics**

- Pneumatic network (PneuNet) actuator geometry and design optimization
- Fiber-reinforced soft actuators: fiber angle, winding, and kinematics
- Cure inhibition of platinum silicones and mold preparation
- Silicone and polyurethane material selection for soft grippers
- Sacrificial and soluble core techniques for internal channels
- Rotational casting of hollow soft bodies
- Plasma, primer, and adhesive bonding of silicones
- Overmolding of rigid inserts, fabric, and sensors in elastomers
- Liquid injection molding and scalable manufacturing of soft actuators
- Embedded sensing: liquid-metal channels and conductive composites in cast actuators
- Quality control, leak testing, and statistical process control for cast actuators
- Fatigue and lifetime testing of cast soft actuators