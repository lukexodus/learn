## Standard, Tough, Flexible and High Temperature Resins


### Overview

Vat photopolymerization (SLA, DLP, MSLA/LCD) builds parts by selectively curing a liquid photopolymer resin layer by layer with UV or violet light (typically 365-405 nm). Resin performance is set by its formulation: oligomer backbone, reactive diluent monomers, photoinitiator, additives, and fillers. Commercial resins fall into four broad families:

| Family | Design goal | Typical character |
| --- | --- | --- |
| Standard | Detail, surface finish, low cost | Rigid, stiff, somewhat brittle |
| Tough | Impact and fatigue resistance | Rigid-to-semi-rigid, higher elongation, ABS-like or PP-like |
| Flexible | Elastomeric or rubber-like behavior | Low modulus, high elongation, Shore A hardness |
| High Temperature | Dimensional stability and stiffness at elevated temperature | High heat deflection temperature (HDT), stiff, often brittle |

**Key Points**

- No resin is best at everything. Increasing stiffness and heat resistance (higher crosslink density) generally reduces elongation and impact strength.
- Values on vendor datasheets depend on the post-cure protocol, test standard, and specimen orientation. Treat them as indicative, not guaranteed.
- Each family needs different print, wash, and post-cure settings.

---

### Photopolymer Chemistry Behind Resin Performance

#### Resin Components

| Component | Role | Examples |
| --- | --- | --- |
| Oligomers | Define backbone and bulk mechanical behavior | Urethane acrylates, epoxy acrylates, polyester acrylates, silicone or polyether urethane acrylates |
| Reactive monomers (diluents) | Reduce viscosity and tune crosslink density | Isobornyl acrylate (IBOA), HDDA, TMPTA, acryloyl morpholine |
| Photoinitiators | Absorb light and generate radicals or cations | TPO, TPO-L, BAPO (Irgacure 819) |
| Light absorbers / dyes | Limit light penetration for detail and Z accuracy | Dyes, UV blockers |
| Stabilizers | Extend shelf life, prevent dark polymerization | Hydroquinone-class inhibitors |
| Fillers / modifiers | Raise stiffness or heat resistance, or toughen | Ceramic or glass particles, core-shell rubber particles |

#### Cure Chemistries

- **Free-radical acrylate/methacrylate** is the dominant chemistry. It cures fast but is sensitive to oxygen inhibition (tacky surface) and shows noticeable volumetric shrinkage (commonly cited around 5-10%).
- **Cationic epoxy/oxetane** is oxygen-insensitive, lower in shrinkage, and continues to cure after light exposure ("dark cure"). It tends to give accurate, stiff parts but is slower and moisture-sensitive.
- **Hybrid acrylate-epoxy** systems combine fast green strength with epoxy-like final stiffness.
- **Dual-cure systems** (UV plus thermal) use a second thermal stage, such as blocked isocyanate polyurethane or cyanate ester chemistries. They produce engineering-grade elastomers and high-temperature parts, and are used on proprietary platforms.

#### Structure-Property Relationships

Higher crosslink density raises modulus, Tg, and heat resistance but lowers elongation. For lightly crosslinked (rubbery) networks, classical rubber elasticity relates the Young's modulus to the effective crosslink density $\nu_e$ (mol/m³):

$$E \approx 3\,\nu_e\,R\,T$$

where $R$ is the gas constant and $T$ is absolute temperature. This explains why flexible resins use long, low-functionality oligomers: low $\nu_e$ gives a soft, stretchy network.

The glass transition temperature of a copolymer network can be estimated by the Fox equation:

$$\frac{1}{T_g} = \sum_i \frac{w_i}{T_{g,i}}$$

where $w_i$ is the weight fraction and $T_{g,i}$ the Tg (in kelvin) of component $i$. Formulators blend high-Tg and low-Tg components to hit target Tg values, which is one route to tough resins.

**Key Points**

- Toughness comes from energy-dissipating mechanisms (phase-separated rubbery domains, long flexible segments, hydrogen-bonding urethane groups), not from stiffness.
- Heat resistance comes from rigid, highly functional, aromatic or cycloaliphatic networks, fillers, and thermal post-cure that drives conversion higher.

---

### Property Metrics and Test Standards

| Property | Meaning | Common standard |
| --- | --- | --- |
| Tensile strength / modulus / elongation at break | Strength, stiffness, ductility | ASTM D638 (Type IV or V), ISO 527 |
| Flexural strength / modulus | Bending performance | ASTM D790 |
| Notched Izod impact | Impact resistance | ASTM D256 |
| Heat deflection temperature (HDT) | Temperature at which a loaded bar deflects 0.25 mm, commonly at 0.45 MPa or 1.8 MPa | ASTM D648, ISO 75 |
| Glass transition temperature (Tg) | Onset of softening, measured by DMA or DSC | ASTM E1640 (DMA), ASTM E1356 (DSC) |
| Shore hardness (A or D) | Indentation hardness | ASTM D2240 |
| Tear strength | Resistance to tear propagation | ASTM D624 |
| Compression set | Permanent deformation of elastomers | ASTM D395 |
| Water absorption | Moisture uptake | ASTM D570 |

**Key Points**

- Always check which HDT load (0.45 MPa or 1.8 MPa) a datasheet reports. The 0.45 MPa figure is much higher and is often the one marketed.
- Tensile and impact values depend on print orientation and post-cure. Anisotropy in vat-printed parts is smaller than in FDM but not zero.

---

### Standard Resins

Standard (general-purpose or "rigid") resins prioritize resolution, surface finish, speed, and price over mechanical performance.

**Typical characteristics (vendor-dependent):**

- Tensile strength about 40-65 MPa, modulus about 1.6-2.8 GPa, elongation at break about 4-12%
- Notched Izod impact modest (often tens of J/m)
- HDT at 0.45 MPa often 50-80 °C after UV post-cure
- Colors include gray, white, black, and clear. Clear grades can yellow under UV and light exposure.
- Low viscosity and fast cure

**Typical uses:** visual prototypes, form-and-fit models, display pieces, dental and jewelry model patterns, painted miniatures.

**Limitations:** brittle fracture under impact or snap-fits, creep under sustained load, poor temperature resistance, and property drift with aging.

**Variants within the standard family:**

| Variant | Purpose |
| --- | --- |
| Clear / transparent | Light pipes, lenses, fluidics visualization (needs sanding and polishing or a clear coat for full transparency) |
| Water-washable | Uses water instead of IPA, simplifying cleanup, usually at slightly lower mechanical performance |
| Plant-based / low-odor | Reduced VOC and odor |
| Castable / burnout | Low-ash patterns for investment casting (a separate topic) |
| Dental model | High accuracy, matte finish |

---

### Tough Resins

Tough resins trade some stiffness for ductility and impact resistance, aiming to mimic engineering thermoplastics.

#### Subtypes

| Subtype | Behavior | Typical use |
| --- | --- | --- |
| ABS-like | Stiff with moderate elongation and impact | Housings, jigs, functional prototypes |
| PP-like / durable | Lower modulus (about 1 GPa), high elongation (often about 40-50%), high impact | Living hinges, snap-fits, flexible clips, enclosures |
| Engineering "tough" with high modulus | Higher stiffness with improved impact, sometimes with elongation 20-50% | Mechanical assemblies |

**Typical characteristics (vendor-dependent):**

- Tensile strength about 28-55 MPa
- Tensile modulus about 1.0-2.7 GPa
- Elongation at break about 6-50%
- Notched Izod about 40-110 J/m
- Many tough resins show strain-rate dependence and absorb moisture, which shifts properties over time. Some tough formulations also benefit from extended post-cure and conditioning time.

**Design implications:**

- Snap-fits and living hinges are viable with PP-like grades, but fatigue life still falls well below injection-molded polypropylene [Inference].
- Wall thickness, fillet radii, and printing orientation strongly influence fracture behavior. Round inside corners.
- Print thin features such as hinges so layers are parallel to the bending axis where possible.

---

### Flexible Resins

Flexible and elastic resins form lightly crosslinked networks with long, mobile chain segments.

#### Hardness Classes (Shore A)

| Class | Approx. Shore A | Feel | Example uses |
| --- | --- | --- | --- |
| Soft elastomer | 40A-60A | Rubber band or silicone-like | Seals, grips, soft robotics, wearables |
| Medium flexible | 60A-80A | Sneaker sole, TPU-like | Gaskets, dampers, cushioning |
| Semi-flexible / firm | 80A-95A | Hard rubber | Bumpers, flexible hinges, boots |

**Typical characteristics (vendor-dependent):**

- Elongation at break roughly 100-400% or more (high-end elastomer platforms exceed this)
- Tensile strength about 3-12 MPa
- Tear strength about 10-30 kN/m
- Compression set varies widely. Low-cost flexible resins may show noticeable permanent set under sustained compression, so verify with ASTM D395-style testing for sealing applications.

**Printing considerations:**

- Higher peel forces at the vat film can stall prints, so use slow lift speeds, longer lift distances, and wait times as the vendor profile specifies.
- Supports must be robust but easy to remove. Soft parts tear at contact points, so use larger contact tips and fewer, well-distributed supports.
- Thin features and large flat cross-sections can deform under their own weight before cure completes. Consider tilt orientation.
- Soft resins often have lower green strength, so avoid aggressive handling before wash and cure.

**Surface and aging:**

- Surfaces can remain tacky, particularly after incomplete post-cure or oxygen inhibition. A thorough UV cure (sometimes under water or in an inert atmosphere) and a light dusting with talc or cornstarch reduce stickiness.
- IPA can swell flexible parts, so limit wash time as recommended by the vendor.

---

### High Temperature Resins

High temperature (heat-resistant) resins are engineered for tooling, molds, fluid contact, and hot-air flow environments.

**Typical characteristics (vendor-dependent):**

- HDT at 0.45 MPa often 200-290 °C after thermal post-cure; at 1.8 MPa often about 90-140 °C
- Tensile strength about 50-80 MPa; modulus about 2.5 GPa for unfilled grades up to about 10 GPa for ceramic- or glass-filled grades
- Elongation at break low (about 1-5%), so parts are brittle
- Many grades require a multi-hour thermal post-cure in an oven, sometimes as multi-step ramps between roughly 120 and 250 °C. Follow the vendor-specified schedule precisely.
- High-temperature performance is often only achieved after the thermal stage, and UV cure alone leaves HDT much lower.

#### Subtypes

| Subtype | Description | Typical use |
| --- | --- | --- |
| Unfilled high-temp acrylate | Highly crosslinked, rigid, moderate heat resistance | Hot air flow, overmold inserts, heat-resistant prototypes |
| Ceramic- or glass-filled rigid | Very stiff, increased HDT, abrasive | Jigs, fixtures, wind-tunnel models |
| Dual-cure cyanate ester / epoxy | Engineered thermosets with high Tg after thermal bake | Under-hood parts, tooling (platform-specific) |
| Mold / tooling resins | Withstand injection or thermoforming molds for short runs | Short-run injection molding inserts, vacuum-forming tools |

**Cautions:**

- Filled resins can sediment and need mixing before printing, and they accelerate wear on FEP/PFA films and resin vats.
- Filled resins scatter light, which may demand higher exposure, thinner layers, and a different working curve.
- Thermal post-cure can shrink or warp parts. Support geometry during baking if the datasheet advises it.
- Mold applications involve cyclic thermal stress, and tool life is much shorter than for machined metal tooling [Inference].

---

### Comparative Property Ranges

| Property | Standard | Tough | Flexible | High Temperature |
| --- | --- | --- | --- | --- |
| Tensile strength (MPa) | 40-65 | 28-55 | 3-12 | 50-80 |
| Tensile modulus (GPa) | 1.6-2.8 | 1.0-2.7 | 0.001-0.05 | 2.5-10 |
| Elongation at break (%) | 4-12 | 6-50 | 100-400+ | 1-5 |
| Notched Izod (J/m) | 20-40 | 40-110 | not typically reported | 15-40 |
| HDT at 0.45 MPa (°C) | 50-80 | 45-75 | below room-temp usefulness | 200-290 |
| Hardness | Shore D 80-90 | Shore D 70-85 | Shore A 40-95 | Shore D 85-90 |
| Dominant weakness | Brittle | Moisture and creep sensitivity | Tackiness, tear and set | Brittleness |

These are broad vendor-datasheet ranges and not guarantees. Always consult the specific resin's technical data sheet.

#### Property Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Resin Family Property Map (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Resin Family Property Map (svg_diagram)</text>
<line x1="70" y1="330" x2="610" y2="330" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="40" x2="70" y2="330" stroke="currentColor" stroke-width="2" />
<text x="340" y="372" text-anchor="middle" font-size="13" fill="currentColor">Stiffness: tensile modulus (low to high)</text>
<text x="22" y="185" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 22 185)">Elongation at break (low to high)</text>
<ellipse cx="140" cy="95" rx="60" ry="38" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<text x="140" y="99" text-anchor="middle" font-size="13" fill="currentColor">Flexible</text>
<ellipse cx="310" cy="170" rx="95" ry="48" fill="#e0a030" fill-opacity="0.35" stroke="#e0a030" stroke-width="2" />
<text x="310" y="174" text-anchor="middle" font-size="13" fill="currentColor">Tough</text>
<ellipse cx="430" cy="270" rx="62" ry="28" fill="#5cb85c" fill-opacity="0.35" stroke="#5cb85c" stroke-width="2" />
<text x="430" y="274" text-anchor="middle" font-size="13" fill="currentColor">Standard</text>
<ellipse cx="540" cy="305" rx="55" ry="20" fill="#d9534f" fill-opacity="0.35" stroke="#d9534f" stroke-width="2" />
<text x="540" y="309" text-anchor="middle" font-size="13" fill="currentColor">High Temp</text>
<text x="340" y="60" text-anchor="middle" font-size="11" fill="currentColor">Qualitative positions only; specific resins vary</text>
</svg>

---

### Selection Workflow

```mermaid
flowchart TD
    A["Define part requirements"] --> B{"Must it stretch or compress like rubber?"}
    B -- Yes --> C["Flexible resin: choose Shore A class"]
    B -- No --> D{"Sustained use above about 100 C?"}
    D -- Yes --> E["High Temperature resin with thermal post-cure"]
    D -- No --> F{"Needs impact resistance, snap-fits or hinges?"}
    F -- Yes --> G["Tough resin: ABS-like or PP-like"]
    F -- No --> H["Standard resin"]
    C --> I["Validate: compression set, tear, wash time"]
    E --> J["Validate: HDT load basis, warpage during bake"]
    G --> K["Validate: moisture conditioning, fatigue"]
    H --> L["Validate: brittleness, UV yellowing"]
```

---

### Print Parameter Calculation

Vat printing is governed by the Beer-Lambert absorption of light in the resin:

$$I(z) = I_0\,e^{-z/D_p}$$

where $I_0$ is surface irradiance, $z$ is depth, and $D_p$ is the penetration depth of the resin. The Jacobs working curve relates cured depth $C_d$ to exposure energy per area $E = I_0\,t$:

$$C_d = D_p \ln\!\left(\frac{E}{E_c}\right)$$

where $E_c$ is the critical exposure needed to gel the resin. Solving for the required exposure for a target cure depth:

$$E = E_c\,e^{C_d/D_p}$$

Cure depth is typically set above the layer thickness (for example 2-3 times) so each layer bonds to the one below. Over-exposure causes dimensional growth and loss of fine detail.

**Example**

The script computes the exposure time for a 0.05 mm layer using assumed resin constants, then estimates total print time.

```python
import math

def cure_depth(dp_mm, ec_mj_cm2, exposure_mj_cm2):
    return dp_mm * math.log(exposure_mj_cm2 / ec_mj_cm2)

def required_exposure(dp_mm, ec_mj_cm2, target_cd_mm):
    return ec_mj_cm2 * math.exp(target_cd_mm / dp_mm)

dp = 0.15            # penetration depth, mm (assumed)
ec = 8.0             # critical exposure, mJ/cm^2 (assumed)
layer = 0.05         # layer thickness, mm
target_cd = 0.12     # target cure depth, mm
intensity = 5.0      # irradiance at the vat, mW/cm^2
lift_time = 4.0      # lift, peel and settle time per layer, s
part_height = 60.0   # mm

energy = required_exposure(dp, ec, target_cd)
t_exp = energy / intensity
layers = round(part_height / layer)
total_s = layers * (t_exp + lift_time)

print(f"Required dose: {energy:.2f} mJ/cm^2")
print(f"Exposure time: {t_exp:.2f} s")
print(f"Layers: {layers}")
print(f"Estimated print time: {total_s / 3600:.2f} h")
```

**Output**



```
Required dose: 17.80 mJ/cm^2
Exposure time: 3.56 s
Layers: 1200
Estimated print time: 2.52 h
```

Real printers also apply longer bottom-layer exposures, light-source uniformity corrections, and resin-specific lift profiles, so results from this model are approximate and vary by machine.

---

### Workflow Adjustments by Resin Family

| Stage | Standard | Tough | Flexible | High Temperature |
| --- | --- | --- | --- | --- |
| Layer thickness | 25-100 µm | 50-100 µm | 50-100 µm | 50-100 µm |
| Exposure | Baseline | Often slightly higher | Often higher | Higher for filled grades |
| Lift / peel | Normal | Moderate | Slow, longer peel with wait time | Moderate, mind abrasive fillers |
| Supports | Light to medium | Medium | Robust, wide tips | Medium, filled resins are brittle on removal |
| Vat temperature | Ambient (about 20-30 °C) | Warm if recommended | Warm if recommended | Often warm to reduce viscosity |
| Wash | IPA about 5-10 min total | IPA, avoid long soak | IPA short, swelling risk | IPA, then fully dry |
| UV post-cure | About 15-60 min | Longer, often warmed | Thorough, ideally oxygen-limited | Required, then thermal stage |
| Thermal post-cure | Rare | Sometimes | Rare | Required, multi-hour schedule |

Vendor profiles override these generic values.

**Key Points**

- Pre-warm viscous resins (tough, flexible, filled) according to the printer's guidance. Cold resin raises viscosity and failure risk.
- Stir or shake filled and tough resins before use to redisperse particles and additives.
- Check that the resin profile matches the printer's wavelength and light-source power. Mismatched profiles are a common source of under-cured or over-cured parts.

---

### Post-Processing

1. **Remove excess resin.** Drain, then wash in IPA (commonly 90% or higher) or the vendor-specified solvent. Use fresh solvent for a final rinse. Alternative solvents (TPM, glycol ethers) and water-washable resins have their own procedures.
2. **Dry fully.** Residual solvent causes tackiness and cracking when UV-cured. Flexible parts may need extra time because solvent diffuses out slowly.
3. **Remove supports.** Do this before or after cure as the resin's guidance says. Flexible parts are often easier to trim before full cure, and brittle high-temperature parts are easier to damage after.
4. **UV post-cure.** Use the recommended wavelength, time, and temperature. Under-curing leaves parts weak and tacky. Over-curing can embrittle some resins and yellow clear grades.
5. **Thermal post-cure.** Mandatory for many high-temperature grades. Ramp rates, hold temperatures, and cool-down rates matter, so use the vendor's schedule exactly and consider supporting the part against warping.
6. **Finish.** Sanding, polishing, clear coating, painting, and (for flexible parts) talc dusting.

---

### Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Print detaches or fails mid-build | Excess peel force (flexible, tough), insufficient bottom exposure | Slow lift, increase wait time, add bottom-layer exposure, reorient part |
| Brittle failure of tough or standard parts | Over-curing, long UV post-cure, thin features | Reduce post-cure, thicken sections, add fillets |
| Tacky surface | Oxygen inhibition, residual resin, under-cure | Re-wash, dry, cure under water or inert gas, dust with talc |
| Warping or cracking after thermal cure | Residual stress, fast ramp, unsupported overhangs | Slow the ramp, support the part, anneal slowly |
| Dimensional growth, blocked holes | Over-exposure, light bleed | Lower exposure, apply XY compensation, enlarge holes |
| Yellowing | UV or heat aging, over-cure | Reduce cure time, store away from light, use UV-stable coating |
| Soft or weak parts | Under-cure, cold resin, expired resin | Increase post-cure, warm resin, replace resin |
| Layer lines or delamination | Low exposure, thick layers | Increase exposure, reduce layer height |
| Vat film cloudy or scratched quickly | Abrasive filled resin | Replace film more often and use a vat suited to filled resins |

---

### Safety, Storage and Waste

- Liquid resins can sensitize skin and irritate eyes. Wear nitrile gloves (change them when contaminated), eye protection, and long sleeves, and work with ventilation.
- Uncured resin vapors and IPA fumes require ventilation, and open flames and sparks must be kept away from solvents.
- Store resins in sealed, opaque bottles away from light and heat according to the vendor's temperature range. Shelf life varies by formulation and commonly ranges from months to a couple of years.
- Cure waste resin and contaminated tools in sunlight or a UV chamber before disposal, and dispose of liquids per local regulations. Never pour uncured resin down a drain.
- Read the Safety Data Sheet (SDS) for each resin. Cured parts are generally inert but not intended for food or skin contact unless the resin is certified for that purpose.

---

### Applications

| Family | Example applications |
| --- | --- |
| Standard | Concept models, display pieces, miniatures, dental models, masters for casting or molding |
| Tough | Functional prototypes, snap-fit assemblies, jigs and fixtures, enclosures, hinged parts |
| Flexible | Gaskets and seals, grips, soft robotics, wearables, shoe midsole prototypes, vibration dampers |
| High Temperature | Hot-air and fluid-flow models, injection-mold inserts, thermoforming molds, under-hood prototypes, heat-resistant fixtures |

**Conclusion**

Selecting a vat photopolymer is a trade among stiffness, toughness, flexibility, and heat resistance, all controlled by network structure and post-cure. Choose the family by the dominant requirement (elastic behavior, impact, temperature, or surface quality), then follow the vendor's exposure and post-cure protocol exactly, because parts do not reach datasheet properties without it.

**Related Topics**

- Photoinitiators and light-source wavelength matching
- Working curve calibration and exposure test prints
- Support strategies and part orientation for vat printing
- Biocompatible and dental resins
- Castable and burnout resins for investment casting
- Ceramic and composite-filled photopolymers
- Dual-cure polyurethane and cyanate ester elastomers and thermosets
- Resin shrinkage, warpage, and dimensional compensation
- Aging, creep, and fatigue testing of printed polymers
- Waste resin handling and solvent management