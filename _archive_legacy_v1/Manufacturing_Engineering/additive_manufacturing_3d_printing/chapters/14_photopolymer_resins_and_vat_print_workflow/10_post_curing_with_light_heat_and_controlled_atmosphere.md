## Post Curing with Light, Heat and Controlled Atmosphere


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time, and the finished part comes out as a "green part" that is not fully polymerized.
- **Photopolymerization:** A photoinitiator absorbs light and generates reactive species (free radicals for acrylate resins, cations for epoxy resins). These species link monomers and oligomers into a crosslinked polymer network.
- **Degree of conversion (DC):** The fraction of reactive groups (for example, acrylate double bonds) that have reacted. A green part is typically only partly converted, and post-cure raises conversion.
- **Glass transition temperature ($T_g$):** The temperature range over which a polymer shifts from a rigid, glassy state to a softer, rubbery state. Higher conversion generally raises $T_g$.
- **Vitrification:** As crosslinking proceeds, the network stiffens and reactive groups lose mobility. Reaction slows sharply even though unreacted groups remain. Heat raises mobility again, which is why heat can push conversion further than light alone.
- **Radiant exposure (dose):** Energy delivered per unit area, $H = E \cdot t$, where $E$ is irradiance (for example mW/cm²) and $t$ is time. Dose is the product that matters, not irradiance alone.
- **Oxygen inhibition:** Oxygen reacts with free radicals to form unreactive peroxy radicals, which slows or stops free-radical curing at surfaces exposed to air.
- **Washing:** Removal of uncured resin from the green part before curing, covered by a separate wash protocol. Post-curing a poorly washed part bakes residue onto the surface.

We need these first because post-curing is a controlled continuation of the same chemistry that built the part. Light drives new reactions, heat restores the mobility the network lost as it stiffened, and atmosphere decides whether oxygen interferes at the surface.

### Why Post-Cure

A green part has partly reacted networks, trapped unreacted monomer and oligomer, and residual photoinitiator. Post-curing addresses this.

| Property | Typical effect of adequate post-cure |
| --- | --- |
| Strength and stiffness | Increase as conversion and crosslink density rise |
| Hardness | Increases |
| Heat deflection and $T_g$ | Increase |
| Surface tackiness | Decreases |
| Leachable residual monomer | Decreases, which matters for skin contact and biocompatibility |
| Dimensional stability | Improves as the network stabilizes, though shrinkage occurs |
| Color | May shift (often yellowing) |

[Unverified] The size of each effect depends strongly on the resin. Some resins reach their datasheet properties only with a specified combined light-and-heat protocol, so the resin manufacturer's datasheet is the authoritative source.

Post-curing is not always beneficial in every direction. Over-curing can increase brittleness, cause yellowing, induce warping and cracking, and reduce impact resistance in tough or flexible resins.

### Physical Basis

#### Dose and Conversion

Conversion increases with dose but saturates. A simple empirical picture is:

$$DC(H) = DC_{\infty}\left(1 - e^{-kH}\right)$$

where $DC_{\infty}$ is the conversion plateau for the conditions used, $k$ is a rate constant that depends on resin, temperature and atmosphere, and $H$ is radiant exposure. This is a descriptive model, not a universal law. [Inference] Real systems show diffusion-limited plateaus because of vitrification, so the curve flattens earlier than first-order kinetics predicts unless temperature is raised.

**Key consequence:** Doubling time past the plateau adds little conversion but can add yellowing and stress.

#### Dose Worked Example

A UV chamber delivers an irradiance of 15 mW/cm² at the part surface (a value you would measure with a radiometer, not assume). Exposure for 30 minutes gives:

$$H = E \cdot t = 15\ \text{mW/cm}^2 \times 1800\ \text{s} = 27{,}000\ \text{mJ/cm}^2 = 27\ \text{J/cm}^2$$

If a different chamber delivers 5 mW/cm² at the part, matching the same dose requires:

$$t = \frac{H}{E} = \frac{27{,}000\ \text{mJ/cm}^2}{5\ \text{mW/cm}^2} = 5400\ \text{s} = 90\ \text{min}$$

This only holds when the spectral match and temperature are similar. A weaker lamp is not simply a slower version of a stronger lamp, because reaction rate and heating also differ.

#### Penetration and Shadowing

Light is absorbed as it travels into the part. Intensity at depth $z$ follows the Beer–Lambert law:

$$I(z) = I_0 \, e^{-\alpha z}$$

where $\alpha$ is the absorption coefficient of the (partly cured) material at the wavelength used. Consequences:

- Thick sections cure less at the core than at the surface for opaque or pigmented resins.
- Surfaces that face away from the lamp, or sit in shadow behind other features, receive less dose.
- Dark pigments and dyes absorb more, so dark parts need longer or more uniform exposure than clear parts. [Unverified] Many users report that clear and light-colored resins need shorter cures than dark ones.

Rotating the part or using a turntable, reflective chamber walls and multi-angle LED placement all improve uniformity.

#### Wavelength Matching

The photoinitiator absorbs within a limited spectral window. Most vat resins are formulated for roughly the 365–405 nm range. [Unverified] A lamp whose output does not overlap the resin's initiator absorption can cure slowly regardless of nominal power. Match the post-cure source to the resin datasheet.

| Source | Typical emission | Notes |
| --- | --- | --- |
| 405 nm LED | Narrow band near 405 nm | Common in consumer chambers, efficient, low heat from the lamp itself |
| 365–385 nm LED | Narrow band in near-UV | Common for resins requiring shorter-wavelength initiation |
| Broad-spectrum / mercury-type lamps | Broad UV output | Wide coverage, but more heat, ozone concerns with some lamps, and variable output over lifetime |
| Sunlight | Broad, variable | Free but inconsistent: depends on weather, season and time of day, and parts may overheat or warp |

#### Role of Heat

Heat helps in three ways.

1. **Raises molecular mobility.** Reactive groups trapped by vitrification can move and react again.
2. **Accelerates reaction rate.** Rate constants increase with temperature (roughly Arrhenius behavior).
3. **Drives off volatiles.** Residual solvent and unreacted small molecules escape.

The Arrhenius relation expresses how rate depends on temperature:

$$k = A \, e^{-E_a/(RT)}$$

where $E_a$ is activation energy, $R$ is the gas constant and $T$ is absolute temperature in kelvin.

Heat also carries risks. Parts near or above $T_g$ soften and can sag, warp or relax internal stress in unwanted ways, and heating a part that still contains trapped solvent can crack it. [Unverified] Some resins specify a light-then-heat protocol (for example, a UV stage followed by a thermal stage at a defined temperature and hold time) while others warn against heat altogether. Follow the datasheet.

#### Role of Atmosphere

For free-radical (acrylate or methacrylate) resins, oxygen at the surface scavenges radicals, leaving a thin under-cured, tacky layer during air curing. Strategies:

| Approach | How it works | Trade-offs |
| --- | --- | --- |
| **Cure in air** | Simple, no extra equipment | Possible tacky surface, requires a thorough post-wash or longer cure |
| **Cure under water (or glycerin)** | Liquid blocks oxygen and also absorbs heat from the part | Water must not affect the resin, parts must be clean, water-sensitive resins may be harmed, and light is partly absorbed by the liquid and container |
| **Inert gas (nitrogen or argon) chamber** | Displaces oxygen | Needs gas supply and sealed or purged chamber, higher cost, asphyxiation hazard in enclosed spaces |
| **Vacuum** | Removes oxygen and volatiles | Chamber must be rated for vacuum, can pull trapped liquid out of cavities violently |
| **Oxygen-barrier film or coating** | Physical oxygen barrier on the surface | Extra step, residue to remove |

[Unverified] Some resins are formulated to be less oxygen-sensitive, and cationic (epoxy-type) systems are not inhibited by oxygen in the same way. Check the resin chemistry. Cationic cures can instead be sensitive to moisture and basic contaminants.

Water-immersion curing also changes heat behavior. Water is a thermal sink, so peak part temperature stays lower, which can reduce warping but also limits any thermal benefit.

### Post-Cure Equipment

| Equipment | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **UV curing chamber with turntable** | Enclosed box with LED array and rotating platform | Consistent, repeatable, safe shielding | Shadowing under the part, limited volume |
| **Chamber with heated bed or heated enclosure** | UV plus controlled temperature | Combines light and heat for resins that need both | More expensive, temperature uniformity varies |
| **Open UV lamp or torch** | Handheld or fixed lamp | Cheap, flexible | Uneven dose, eye and skin exposure, operator-dependent |
| **Oven** | Convection oven for thermal-only stage | Good for thermal protocols and large parts | Cannot UV cure, should not be shared with food use after resin or solvent exposure |
| **Nitrogen-purged chamber** | Sealed box with gas inlet and exhaust | Prevents oxygen inhibition | Cost, gas handling, safety |
| **Vacuum chamber** | Rated vessel with pump | Removes oxygen and gases | Hazards from implosion if not rated, liquid boiling from cavities |

**Calibration.** LED output drops with age and temperature. [Unverified] Many users report longer cure times needed as chambers age. A UV radiometer or photometer rated for the lamp's wavelength is the reliable way to check delivered irradiance.

### Process Design

```mermaid
flowchart TD
    A[Washed and dried part] --> B[Remove or keep supports per resin guidance]
    B --> C[Inspect: dry, no trapped liquid]
    C --> D{Resin needs heat stage?}
    D -- No --> E[Light cure: UV chamber]
    D -- Yes --> F[Light cure then thermal stage]
    E --> G{Surface tacky in air?}
    F --> G
    G -- Yes --> H[Cure under water or inert gas, or re-wash and re-cure]
    G -- No --> I[Cool slowly to room temperature]
    H --> I
    I --> J[Inspect: color, warping, tackiness]
    J --> K[Finish: sand, paint, assemble]
```

#### Pre-Cure Checklist

1. **Dry the part.** Solvent trapped in the part turns to vapor and can crack it during heating or vacuum.
2. **Open all cavity holes.** Do not seal hollow parts before cure. Liquid or vapor inside must be able to leave.
3. **Check support strategy.** Removing delicate supports before cure is easier, but thin features can distort during cure if left unsupported. Heavy parts that sag under heat may need supports left on, or a fixture.
4. **Orient for uniform exposure.** Raise the part off the platform on a clear stand if possible, and rotate so large faces see light.
5. **Mind thin and flat parts.** Thin plates and long members warp. Support them flat or use a fixture, and consider lower-temperature cures.

#### Light-Only Protocol

1. Place the washed, dried part in the chamber.
2. Cure for the datasheet time at the specified wavelength and irradiance.
3. For parts that remain tacky, repeat with surface-oxygen exclusion (water immersion, inert gas) rather than simply extending the time.
4. Allow the part to return to room temperature before handling.

#### Light-Plus-Heat Protocol

1. Complete the UV stage per the datasheet.
2. Place the part in a thermal chamber that has been verified with an independent thermometer.
3. Ramp temperature slowly. [Unverified] A gentle ramp is commonly advised to reduce thermal shock, but specific rates vary by resin.
4. Hold at the specified temperature for the specified time.
5. Cool slowly inside the oven, since fast cooling induces residual stress and warping.

For engineering resins with a stated thermal post-cure, the datasheet's hold temperatures and times are typically what unlock the published heat deflection and mechanical values. [Unverified] Departing from the specified schedule may leave the properties well below datasheet values.

#### Temperature Relative to $T_g$

A practical design rule is to keep the cure temperature below the part's softening range during the stage where the part is unsupported, and to understand where the final protocol sits relative to $T_g$.

| Part temperature vs $T_g$ | Likely behavior |
| --- | --- |
| Well below $T_g$ | Rigid, little added mobility, conversion limited by vitrification |
| Approaching $T_g$ | Mobility rising, conversion can increase, but dimensional creep and warping risk grow |
| Above $T_g$ | Rubbery state, sagging likely, fixture or support needed |

[Inference] Because $T_g$ rises as conversion rises, staged heating (a lower-temperature step followed by a higher one) lets the network stiffen as temperature climbs, which is why multi-step thermal profiles exist.

### Dimensional Effects

Post-curing causes additional shrinkage and sometimes warping.

- **Shrinkage:** Polymerization converts van der Waals distances into shorter covalent bonds, so volume decreases. [Unverified] Typical post-cure shrinkage is small, often a fraction of a percent to a few tenths of a percent depending on resin, but it varies and should be measured for tight-tolerance work.
- **Warping:** Differential curing, thermal gradients and supports that restrain only part of a feature all produce distortion. Large flat surfaces are most vulnerable.
- **Compensation:** For fits, print a calibration piece through the full wash and cure protocol, measure it, and apply scaling or offset in the slicer or CAD.

A simple scale compensation uses the measured dimension $L_m$ and the target $L_t$:

$$s = \frac{L_t}{L_m}$$

**Worked example.** A 40.00 mm calibration cube measures 39.84 mm after the full protocol:

$$s = \frac{40.00}{39.84} \approx 1.0040$$

Scale the model by about 0.40% in that axis. Check each axis separately, since shrinkage is often anisotropic, and re-verify after applying the correction.

### Color and Optical Effects

- **Yellowing:** Residual photoinitiator, over-exposure and heat can yellow clear and light resins. [Unverified] Users commonly report that long UV and heat cures yellow clear resins more noticeably.
- **Clarity:** Clear parts depend on surface finish. Under-washed residue and tacky surfaces both cloud the part. Sanding, polishing and clear coating improve transparency after cure.
- **Dark and pigmented resins:** Pigment attenuates light, so cure depth and uniformity are limiting. Rotating or flipping the part helps.

### Property Verification

| Test | What it checks | Notes |
| --- | --- | --- |
| Tack test | Surface cure | A clean gloved finger should not stick or leave a print |
| Hardness (Shore D) | Relative degree of cure | Compare cured samples to the datasheet value |
| Solvent rub or soak test | Conversion | Under-cured surfaces soften or become tacky when exposed to a small solvent drop. Only use on sacrificial samples |
| Tensile or flexural coupon | Mechanical properties | Print coupons with the same orientation and protocol as the real part |
| Dimensional check | Shrinkage and warping | Use calipers or a gauge on critical features |
| Dose measurement | Chamber output | Use a radiometer rated for the wavelength |

[Unverified] Simple tack and hardness tests are screening tools only. They do not replace the datasheet's characterization or mechanical testing for load-bearing parts.

### Special Cases

- **Flexible and elastomeric resins:** Often sensitive to over-cure, which reduces elongation and tear strength. Follow datasheet times closely.
- **Tough and engineering resins:** Often rely on a specified thermal stage to reach published properties.
- **High-temperature and ceramic-filled resins:** May require multi-step thermal cycles, and parts can be brittle in the green state.
- **Castable and burnout resins:** Cure protocol must preserve clean burnout, so over-cure or residue can cause casting defects.
- **Dental and medical resins:** Biocompatibility claims apply only when the exact validated wash, cure and sterilization protocol is followed, using validated equipment. Do not infer biocompatibility from a generic process.
- **Water-washable resins:** Dry fully, and note that residual water can interfere with cure and cause cloudiness.
- **Transparent parts:** Cure under water or inert gas to reduce surface tack and haze, and consider shorter cures to limit yellowing.

### Safety

- **UV radiation:** UV can injure eyes and skin. Use enclosed chambers with interlocks, UV-blocking glasses and covered or shielded sources. Never look at an unshielded UV source.
- **Heat:** Ovens and heated chambers cause burns and fire risk. Use temperature-controlled equipment, and do not exceed the resin's recommended limits.
- **Food-use equipment:** Do not use a kitchen oven that will later cook food for curing resin parts. Residues and fumes can contaminate it.
- **Flammable solvents:** Residual wash solvent on parts is flammable and can ignite near heating elements. Dry parts fully before they go in a heated chamber.
- **Vapors and odor:** Heated or under-cured resin gives off vapors. Ventilate the area, and consider exhaust or filtration.
- **Inert gas:** Nitrogen or argon displaces oxygen and can cause asphyxiation in enclosed spaces. Use only in well-ventilated areas and follow gas handling rules.
- **Vacuum chambers:** Use only vessels rated for vacuum. Glass and thin plastic can implode.
- **Pressure and trapped liquid:** Heating or evacuating a part with sealed liquid inside can rupture it and project fragments. Make sure cavities are open and dry.
- **Waste and residues:** Water used for immersion curing may contain traces of resin and should be handled as resin-contaminated waste according to the SDS and local rules.
- **Sensitization:** Handle under-cured parts with gloves, since uncured surface resin can sensitize skin.

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Part remains tacky after cure | Oxygen inhibition, under-washed surface, weak lamp | Re-wash, cure under water or inert gas, check lamp output |
| Part is brittle or cracks | Over-cure, excess heat, residual stress | Shorten cure, lower temperature, anneal slowly |
| Warping or sagging | Heat near or above $T_g$, asymmetric cure, inadequate support | Lower temperature, fixture the part, rotate for even exposure |
| Part cracks during heating | Trapped solvent or resin in cavities | Dry thoroughly, ensure holes are open |
| Yellow discoloration | Over-exposure, high heat, residual initiator | Reduce cure time and temperature, use water immersion |
| Uneven color or soft spots | Shadowed regions, pigment attenuation | Rotate, reposition, add reflective surfaces |
| Sticky film appears after cure | Dried residue from saturated wash solvent | Re-wash in fresh solvent and re-cure |
| Dimensions out of tolerance | Shrinkage, warping | Calibrate with test pieces and apply scale compensation |
| Surface crazing or cloudy finish | Excess solvent absorption or aggressive cure | Dry fully before cure, shorten wash, use a gentler schedule |
| Datasheet properties not reached | Missing thermal stage, wrong wavelength, low dose | Follow manufacturer protocol, measure irradiance |

### Protocol Template

The following is an example starting point. Treat every time, temperature and dose as a placeholder to validate for your resin and equipment.

1. **Prepare:** Wear gloves and eye protection. Confirm the part is washed, dry and all cavities are open.
2. **Position:** Place the part on a clear stand or rotating platform so all faces receive light.
3. **Light stage:** Cure per the resin datasheet. If unspecified, begin with a conservative time and evaluate tackiness and hardness.
4. **Atmosphere:** If the surface is tacky, repeat the light stage under water or in an inert atmosphere.
5. **Thermal stage (if specified):** Ramp slowly to the specified temperature, hold for the specified time, then cool slowly.
6. **Rest:** Let the part reach room temperature.
7. **Inspect:** Check tackiness, warping, color and dimensions.
8. **Record:** Log resin lot, dose, temperature, atmosphere, time and results to refine the protocol.

**Key Points**

- Post-curing completes polymerization, raising conversion, strength, hardness, $T_g$ and surface quality while reducing residual monomer.
- Dose ($H = E \cdot t$) matters, but conversion saturates, so extra time beyond the plateau adds yellowing, brittleness and stress rather than strength.
- Wavelength must match the resin's photoinitiator, and irradiance should be measured, not assumed.
- Heat restores mobility lost to vitrification and can push conversion further than light alone, but it risks softening, warping and cracking, especially near $T_g$.
- Oxygen inhibits free-radical surface curing. Water immersion, inert gas or oxygen barriers mitigate tackiness.
- Shadowing and pigment attenuation make uniform exposure essential, so use turntables and reflective surfaces.
- Dry parts and open cavities fully before any heating or vacuum step.
- Always follow the resin datasheet. Times, temperatures and atmosphere requirements vary widely between resins.

**Conclusion**

Post-curing is a controlled process with three levers: light to drive new reactions, heat to unlock the stiffened network, and atmosphere to protect the surface from oxygen inhibition. Good results come from matching wavelength and dose to the resin, preparing the part so it is clean, dry and uniformly exposed, and verifying outcomes with calibration pieces and simple tests. Since dimensional change, color shift and brittleness all trade off against conversion, the best protocol is the one validated for the specific resin, equipment and application.

**Related Topics**

- Washing solvents and cleaning protocols
- Photoinitiator chemistry and absorption spectra
- Glass transition, heat deflection temperature and thermal analysis
- Shrinkage compensation and dimensional calibration
- Fixturing and supports for warp-prone parts
- Biocompatible, dental and medical resin validation
- Resin color, yellowing and UV stabilizers
- Nitrogen and vacuum curing equipment safety