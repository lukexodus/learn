## Aging, UV Stability and Long Term Property Change


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time, and the finished green part is then washed and post-cured to complete polymerization.
- **Crosslinked polymer network:** Cured photopolymers are thermoset networks, meaning monomers and oligomers are linked by covalent bonds into a three-dimensional structure. Thermosets do not melt on heating, so their long-term behavior is governed by chemistry, residual reactivity and environment rather than by remelting.
- **Degree of conversion (DC):** The fraction of reactive groups (for example, acrylate double bonds) that have reacted. A part with incomplete conversion contains unreacted monomer and residual photoinitiator that can keep changing the part over time.
- **Glass transition temperature ($T_g$):** The temperature range over which a polymer shifts from a rigid, glassy state to a softer, rubbery state. Aging rates and creep depend strongly on how close the service temperature is to $T_g$.
- **Photoinitiator:** A molecule that absorbs light and creates reactive species to start polymerization. Residual photoinitiator left in a cured part can absorb light later and drive further reactions or color change.
- **Post-cure:** Exposure of the washed part to UV light, heat or both to raise conversion and stabilize properties.
- **Terms used below:**
  - *Aging:* any gradual change in properties of a material with time under storage or service conditions.
  - *Photodegradation:* chain scission, crosslinking or chemical change caused by absorbed light, most often UV.
  - *Chromophore:* a chemical group that absorbs visible or UV light and produces color.
  - *Creep:* slow, permanent deformation under constant load.
  - *Stress relaxation:* gradual decrease of stress in a part held at constant deformation.

We need these first because aging is a continuation of the same chemistry that built the part. A cured photopolymer is not a finished, inert object. It contains residual reactive groups, trapped small molecules and frozen-in stress, and it sits in an environment of light, heat, oxygen and moisture that continues to act on it.

### Why Long-Term Behavior Matters

A printed part that looks and measures correctly on the day it is made may change in:

| Property | Typical aging concern |
| --- | --- |
| **Color and clarity** | Yellowing, browning, haze or surface chalking |
| **Stiffness and strength** | Gradual increase (further cure) or decrease (degradation) |
| **Toughness and elongation** | Often decreases, so parts become brittle |
| **Dimensions** | Slow shrinkage, moisture swelling, creep, warp |
| **Surface condition** | Cracking, crazing, tackiness returning or fading, residue bloom |
| **Fit and function** | Snap-fits that lose retention, threads that loosen, seals that harden |

[Unverified] Many photopolymer resins are formulated primarily for rapid prototyping, and the manufacturer may provide limited or no data on multi-year outdoor performance. The resin datasheet, any available aging data and the manufacturer are the authoritative sources, and users commonly report that some general-purpose resins degrade noticeably within months of sun exposure.

### Mechanisms of Aging

```mermaid
flowchart TD
    A[Aging of cured photopolymer] --> B[Continued cure]
    A --> C[Photodegradation]
    A --> D[Thermal and oxidative aging]
    A --> E[Moisture and solvent effects]
    A --> F[Mechanical aging]
    A --> G[Chemical attack]
    B --> B1[Residual initiator and monomer react further]
    C --> C1[UV absorbed by chromophores]
    C --> C2[Chain scission and yellowing]
    D --> D1[Oxidation of network]
    D --> D2[Loss of volatiles and plasticizers]
    E --> E1[Water uptake and swelling]
    E --> E2[Hydrolysis of ester groups]
    F --> F1[Creep and stress relaxation]
    F --> F2[Fatigue and microcracking]
    G --> G1[Solvents, oils, cleaners]
```

#### Continued Cure (Post-Print Hardening)

If conversion was not complete after post-cure, residual reactive groups continue reacting slowly, especially when exposed to light or warmth. Effects:

- Stiffness and hardness rise over time.
- Parts shrink slightly and may warp as the network tightens.
- Toughness and elongation can fall.
- Residual stress can build and cause cracking.

[Inference] Because vitrification traps reactive groups in a rigid network, much of this slow continued reaction is limited by mobility, so it proceeds faster when parts are warm or exposed to light.

#### Photodegradation

UV and short-wavelength visible light carry enough energy per photon to break chemical bonds. Photon energy is:

$$E_{photon} = \frac{hc}{\lambda}$$

where $h$ is Planck's constant, $c$ is the speed of light and $\lambda$ is the wavelength.

**Worked example.** For $\lambda = 365$ nm:

$$E_{photon} = \frac{(6.626\times10^{-34}\ \text{J·s})(2.998\times10^{8}\ \text{m/s})}{365\times10^{-9}\ \text{m}} \approx 5.44\times10^{-19}\ \text{J} \approx 3.4\ \text{eV}$$

Per mole of photons this is about $3.4\ \text{eV} \times 96.5\ \text{kJ/(mol·eV)} \approx 328\ \text{kJ/mol}$. Typical C–C bond energies are on the order of 350 kJ/mol and C–O bonds similar. Near-UV photons therefore carry energy comparable to some bond energies in the network, which is why UV exposure can drive degradation, especially when the polymer or its additives absorb that wavelength. Shorter wavelengths (for example, 300 nm sunlight at ground level, with $E \approx 4.1$ eV) carry still more energy. This is a simplified comparison because degradation also depends on absorption, quantum yield and the presence of oxygen.

Key photodegradation pathways:

| Pathway | Description | Result |
| --- | --- | --- |
| **Direct absorption by network** | Aromatic, carbonyl or unsaturated groups absorb UV and break bonds | Chain scission, radical formation |
| **Photoinitiator by-products** | Residual or spent photoinitiator fragments absorb light and form colored species | Yellowing |
| **Photo-oxidation** | Radicals react with oxygen to form peroxides, then carbonyl and hydroxyl groups | Embrittlement, surface cracking, chalking |
| **Additional crosslinking** | Radicals recombine | Stiffening and loss of elongation |

[Unverified] Aromatic-containing monomers and oligomers (common in many acrylate and epoxy systems) are often reported to be more prone to UV yellowing than aliphatic ones, and aliphatic urethane acrylates are often described as more UV-stable. Confirm with the specific resin's chemistry or data.

**Surface versus bulk.** UV is absorbed as it enters the material, following the Beer–Lambert relation:

$$I(z) = I_0\,e^{-\alpha z}$$

where $\alpha$ is the absorption coefficient at the wavelength of interest. For opaque or strongly absorbing resins, most UV damage stays in a thin surface layer, which can still crack and propagate flaws inward. For clear parts, UV penetrates deeper, so yellowing can be more visible through the volume.

#### Thermal and Oxidative Aging

Heat accelerates nearly all chemical aging processes. The Arrhenius relation describes the dependence of reaction rate on temperature:

$$k = A\,e^{-E_a/(RT)}$$

where $E_a$ is activation energy, $R$ is the gas constant and $T$ is absolute temperature.

A common practical consequence is the acceleration factor between two temperatures:

$$AF = \exp\left[\frac{E_a}{R}\left(\frac{1}{T_{use}} - \frac{1}{T_{test}}\right)\right]$$

**Worked example.** Assume an activation energy of $E_a = 80$ kJ/mol, use temperature of 25 °C (298.15 K) and test temperature of 60 °C (333.15 K):

$$AF = \exp\left[\frac{80000}{8.314}\left(\frac{1}{298.15} - \frac{1}{333.15}\right)\right]$$



$$\frac{1}{298.15} - \frac{1}{333.15} = 0.0033540 - 0.0030018 = 0.0003522\ \text{K}^{-1}$$



$$AF = \exp(9622.3 \times 0.0003522) = \exp(3.389) \approx 29.6$$

Under these assumptions, one day at 60 °C ages the material roughly as much as 30 days at 25 °C. This is only valid if a single mechanism with a constant activation energy dominates and the material stays well below $T_g$. [Inference] Real polymers often have several mechanisms with different activation energies, and heating near $T_g$ changes mobility dramatically, so treat Arrhenius extrapolation as a rough screening tool, not a prediction of service life.

Oxidation proceeds through radical chain reactions, forming hydroperoxides that decompose and cause chain scission and discoloration. Oxygen availability and temperature both matter, and thin parts oxidize through more of their volume than thick ones.

Loss of small molecules (unreacted monomer, residual solvent, plasticizing additives) can also embrittle a part and cause slow shrinkage.

#### Moisture and Solvent Effects

Many cured photopolymers absorb water, and polar networks absorb more.

- **Plasticization:** absorbed water lowers $T_g$ and stiffness and raises elongation, sometimes reversibly.
- **Swelling:** dimensions increase as water enters, then reverse as the part dries, which can cause cyclic stress and warping.
- **Hydrolysis:** ester linkages (common in acrylate networks) can hydrolyze slowly, especially in warm, humid or alkaline conditions, causing chain scission and embrittlement.
- **Solvent and chemical absorption:** alcohols, oils, greases, cleaners and fuels can swell or craze parts and extract components.

A simple model for water uptake in a thin plate uses Fickian diffusion, where the fractional uptake approaches saturation roughly as:

$$\frac{M_t}{M_\infty} \approx \frac{4}{\sqrt{\pi}}\sqrt{\frac{D\,t}{L^2}} \quad \text{(for short times, plate of thickness } L \text{ exposed on both faces)}$$

where $D$ is the diffusion coefficient. This short-time form holds only while $M_t/M_\infty$ is small, roughly below 0.6.

**Worked example.** Take $D = 1\times10^{-12}\ \text{m}^2/\text{s}$ and a 2 mm thick plate (so $L = 2\times10^{-3}$ m, with both faces exposed). Time to reach about half saturation ($M_t/M_\infty = 0.5$):

$$\sqrt{\frac{D t}{L^2}} = \frac{0.5\sqrt{\pi}}{4} = 0.2216 \quad\Rightarrow\quad \frac{Dt}{L^2} = 0.0491$$



$$t = \frac{0.0491 \times (2\times10^{-3})^2}{1\times10^{-12}} = \frac{0.0491\times 4\times10^{-6}}{10^{-12}} \approx 1.96\times10^{5}\ \text{s} \approx 2.3\ \text{days}$$

This uses an assumed diffusion coefficient for illustration. Real values depend on the resin, temperature and humidity and are measured experimentally. Because time scales with $L^2$, doubling thickness quadruples the time to equilibrate.

#### Mechanical Aging

- **Creep:** parts under sustained load deform slowly. The rate rises with stress and with temperature, particularly as service temperature approaches $T_g$.
- **Stress relaxation:** clips, snap-fits, press-fits and threaded joints can lose preload over time.
- **Fatigue:** repeated loading causes microcracks to grow, and photopolymer parts, often with low toughness, can be notch-sensitive.
- **Residual stress release:** stress frozen in during printing and curing can release slowly, causing warp or cracks days or weeks later.

A simple viscoelastic picture for stress relaxation is exponential decay with a characteristic time $\tau$:

$$\sigma(t) = \sigma_0\,e^{-t/\tau}$$

This single-time-constant model is a simplification, because real polymers show a spectrum of relaxation times. It still shows why a snap-fit held in deflection for a long time may not return fully.

### Yellowing and Color Change

Yellowing has several contributions.

| Contribution | Notes |
| --- | --- |
| **Residual photoinitiator and its by-products** | Often a major contributor in clear resins |
| **Aromatic chemistry in the network** | Photo-oxidation forms conjugated, colored species |
| **Heat during post-cure or service** | Thermal oxidation can brown parts |
| **Over-cure** | Extra exposure can create more colored by-products |
| **Dyes and pigments** | May fade, shift or bleach under UV |
| **Contaminants** | Residual wash solvent, skin oils and dust can discolor surfaces |

[Unverified] Users commonly report that clear resins yellow noticeably on aging, particularly after prolonged post-cure or sun exposure, while some formulations are marketed as having improved yellowing resistance. The degree depends strongly on resin and storage conditions.

Color change can be quantified with the CIELAB color difference:

$$\Delta E^*_{ab} = \sqrt{(\Delta L^*)^2 + (\Delta a^*)^2 + (\Delta b^*)^2}$$

where $L^*$, $a^*$ and $b^*$ are lightness and the two chromatic coordinates, measured with a colorimeter or spectrophotometer. For yellowing, the $b^*$ coordinate (blue-yellow axis) rises.

**Worked example.** A clear part measures $(L^*, a^*, b^*) = (92.0, -0.5, 1.0)$ at the start and $(90.5, -0.2, 6.0)$ after exposure:

$$\Delta E^*_{ab} = \sqrt{(-1.5)^2 + (0.3)^2 + (5.0)^2} = \sqrt{2.25 + 0.09 + 25.0} = \sqrt{27.34} \approx 5.2$$

[Unverified] A $\Delta E^*$ of about 1 is often cited as roughly the smallest difference an average observer notices, and values above about 3 to 5 are generally considered clearly visible, but acceptability thresholds depend on the application.

The yellowness index change, often tracked in standardized testing, is another way to report yellowing. Use the same method and instrument settings for before and after measurements.

### Dimensional Stability Over Time

| Mechanism | Direction of change | Time scale |
| --- | --- | --- |
| Residual conversion | Shrink | Days to months |
| Loss of volatiles | Shrink | Days to months |
| Moisture uptake | Expand | Hours to weeks, reversible |
| Moisture loss | Shrink | Hours to weeks |
| Stress relaxation or creep | Warp, sag or relax | Weeks to years |
| Thermal expansion | Expand when warm, shrink when cool | Immediate, reversible |

Thermal expansion is described by:

$$\Delta L = \alpha_{CTE}\, L_0\, \Delta T$$

where $\alpha_{CTE}$ is the coefficient of thermal expansion.

**Worked example.** For a 100 mm part with $\alpha_{CTE} = 80\times10^{-6}\ \text{K}^{-1}$ (an assumed value for illustration; real values vary by resin and typically rise sharply above $T_g$), warmed by 30 K:

$$\Delta L = 80\times10^{-6} \times 100 \times 30 = 0.24\ \text{mm}$$

A part that fits at room temperature can be 0.24 mm longer in a warm vehicle or workshop, which matters for tight fits and for assemblies that mix materials with different expansion coefficients.

### Factors That Control Aging Rate

| Factor | Effect |
| --- | --- |
| **Resin chemistry** | Aliphatic versus aromatic, presence of stabilizers, crosslink density |
| **Degree of conversion** | Higher conversion leaves less residual reactive material, but over-cure raises yellowing and brittleness |
| **Wash quality** | Residue on the surface can cure unevenly, yellow or stay tacky |
| **Post-cure protocol** | Dose, temperature and atmosphere set the starting state |
| **Part thickness** | Thick sections retain stress and take longer to equilibrate with moisture |
| **Pigment and color** | Dark parts absorb more UV and heat, clear parts transmit UV deeper |
| **UV exposure** | Intensity, wavelength and duration, including sunlight through windows |
| **Temperature** | Raises reaction, diffusion and creep rates, particularly near $T_g$ |
| **Humidity and immersion** | Drive water uptake, hydrolysis and swelling |
| **Chemical environment** | Solvents, oils, cleaners and fuels can swell, craze or extract components |
| **Mechanical load** | Sustained loads cause creep, and cyclic loads cause fatigue |
| **Surface condition** | Sanding scratches and notches concentrate stress and start cracks |

### Resin Categories and Typical Aging Concerns

[Unverified] The following are general tendencies reported across resin families. Individual products differ, so use datasheets and testing.

| Resin type | Typical aging concerns |
| --- | --- |
| **Standard (general purpose)** | Yellowing, embrittlement under UV, moisture absorption |
| **Clear resins** | Most visible yellowing and surface haze, sensitive to residue |
| **Tough and engineering resins** | Property drift as conversion continues, moisture sensitivity, creep |
| **Flexible and elastomeric resins** | Stiffening with time, loss of elongation, compression set, sensitivity to oils and over-cure |
| **High-temperature resins** | May need thermal post-cure to stabilize, can be brittle |
| **Water-washable resins** | Greater water uptake and sensitivity to humidity |
| **Castable and burnout resins** | Designed for burnout, not for long-term service, can be sensitive to storage conditions |
| **Dental and medical resins** | Validated only within the manufacturer's specified process and use period |
| **Ceramic- or glass-filled resins** | Typically stiffer, with different moisture behavior, and filler can abrade tooling |

Do not assume that a resin marketed as durable or weatherproof is suitable for outdoor service without evidence, because such claims are not standardized.

### Improving Long-Term Stability

#### Process-Side Measures

1. **Wash thoroughly.** Remove uncured resin with fresh solvent so residues do not cure into a tacky, discoloring skin.
2. **Dry completely** before post-cure, since trapped solvent drives cracking and haze.
3. **Follow the manufacturer's post-cure schedule.** Under-cure leaves reactive residue, and over-cure adds yellowing and brittleness.
4. **Use controlled atmosphere** (water immersion or inert gas) for surface cure of oxygen-sensitive resins, which can reduce tackiness without extra dose.
5. **Cool slowly after thermal stages** to reduce residual stress.
6. **Design for low stress.** Use uniform walls, fillets, ribs and generous radii, and avoid sharp internal corners.
7. **Let parts rest** before final machining, assembly or measurement, so early-stage dimensional change has settled.

#### Protective Coatings and Finishing

| Measure | Purpose | Notes |
| --- | --- | --- |
| **UV-resistant clear coat** | Blocks or absorbs UV before it reaches the part | Surface must be clean and compatible with the coating |
| **Paint or opaque coatings** | Shields from UV and hides color change | Primer compatibility matters |
| **Sealant or varnish** | Reduces moisture uptake and surface wear | May change dimensions and appearance |
| **Sanded and polished surface** | Removes surface flaws that start cracks | Sanding of under-cured parts raises dust hazards |
| **Gel coat or epoxy coating** | Adds a protective barrier | Adds thickness and may alter fit |

[Unverified] Coating performance varies by product and substrate. Test on a sample and consult the coating manufacturer, because some solvents in coatings can craze photopolymer surfaces.

#### Design and Usage Measures

- **Avoid sustained loads** on snap-fits, clips and threads, or design them so deflection is low and can be relieved.
- **Specify metal inserts or separate hardware** for high-load fasteners.
- **Keep parts away from sustained heat** near their $T_g$ or heat deflection temperature.
- **Shield from sunlight** when possible, including window glass that transmits near-UV.
- **Avoid contact with oils, solvents and fuels** unless tested.
- **Store spare parts** in dark, cool, dry conditions, preferably in sealed bags with desiccant.
- **Plan replacement intervals** for parts that must keep specific properties, and track part age.

#### Resin Storage Stability (Uncured)

Aging also applies to uncured resin in the bottle.

- Store in the original opaque, tightly closed container, away from light and heat.
- Follow the datasheet for storage temperature and shelf life.
- Stir or shake before use, because pigments and fillers settle.
- Discard resin that has thickened, gelled, cloudy or full of cured particles.
- [Unverified] Resin that has aged in storage can change cure speed, so re-run exposure calibration when using old stock.

### Testing and Evaluating Aging

#### Accelerated Aging Concepts

Accelerated tests raise temperature, UV intensity or humidity to compress years into days or weeks. They rest on the assumption that the stressed mechanism is the same one that acts in service.

| Test type | Stressor | Typical measurement |
| --- | --- | --- |
| **UV or weathering exposure** | Fluorescent UV lamps or xenon-arc lamps, with condensation or water spray cycles | Color change, gloss, cracking, strength |
| **Heat aging** | Elevated temperature in an oven | Mechanical properties, color, dimensions |
| **Humidity aging** | High humidity at moderate temperature | Weight gain, dimensions, properties |
| **Immersion** | Water, solvents or chemicals | Weight change, swelling, strength |
| **Thermal cycling** | Repeated hot and cold cycles | Cracking, dimensional change, fit |
| **Creep or relaxation test** | Constant load or deflection over time | Strain or force versus time |
| **Fatigue test** | Cyclic loading | Cycles to failure |

[Unverified] Standardized practices for plastics weathering, heat aging and water absorption exist from standards bodies (for example ASTM and ISO). Specific test method numbers and exposure conditions should be taken from the current standards rather than from memory.

[Inference] Correlation between accelerated and real-world aging is imperfect. Raising UV intensity too far can change the degradation pathway, and heating near $T_g$ can introduce effects that do not occur at service temperature. Use accelerated tests to rank materials and protocols against each other, not to promise absolute lifetimes.

#### Home and Workshop Evaluation

For non-critical comparison without lab equipment:

1. **Print identical test coupons** (for example, a small bar, a thin clip and a clear plate) from each resin and protocol under comparison.
2. **Keep control samples** sealed in the dark at room temperature.
3. **Expose test samples** to the condition of interest (a sunny window, outdoor shelf, warm shelf, humid location).
4. **Record at intervals:** photographs under consistent lighting, mass, key dimensions, and a simple flex or snap test on matching coupons.
5. **Compare against controls** at each interval, and keep notes of date, exposure and handling.

Weighing coupons gives a simple measure of moisture uptake:

$$\text{Uptake (\%)} = \frac{m_t - m_0}{m_0}\times 100$$

where $m_0$ is the initial dry mass and $m_t$ is the mass at time $t$. Use a balance with enough resolution for the coupon mass.

**Worked example.** A coupon of initial dry mass 5.000 g weighs 5.140 g after a week of humid storage:

$$\text{Uptake} = \frac{5.140 - 5.000}{5.000}\times 100 = 2.8\%$$

Record the ambient conditions along with the mass, because uptake depends on humidity and temperature, and dry the sample under consistent conditions to establish the dry baseline.

#### Property Tracking Table (Example Template)

| Interval | Color (photo or $\Delta E^*$) | Mass (g) | Key dimension (mm) | Flex or snap test | Notes |
| --- | --- | --- | --- | --- | --- |
| 0 (post-cure) |  |  |  |  |  |
| 1 week |  |  |  |  |  |
| 1 month |  |  |  |  |  |
| 3 months |  |  |  |  |  |
| 6 months |  |  |  |  |  |

### Troubleshooting Aging Problems

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Clear part turns yellow | Residual photoinitiator, over-cure, UV exposure, heat | Reduce cure dose, wash thoroughly, use UV-protective coating, use a resin marketed for yellowing resistance |
| Part becomes brittle over weeks | Continued cure, photo-oxidation, loss of volatiles | Follow post-cure schedule, avoid UV and heat, consider a tougher resin |
| Surface cracks or crazes | UV photo-oxidation, solvent attack, residual stress | Coat the part, avoid solvents, anneal gently within resin guidance |
| Surface turns chalky or hazy | UV weathering, hydrolysis, residue bloom | Re-wash if residue, protect from UV and humidity |
| Part becomes sticky again | Residual uncured monomer migrating to surface, under-cure | Re-wash, then post-cure again with controlled atmosphere |
| Parts warp slowly | Residual stress release, moisture changes | Reduce stress in design, post-cure in stages, fixture during cure |
| Dimensions drift | Moisture, shrinkage, creep | Condition parts before measuring, seal surface, redesign for tolerance |
| Snap-fits lose grip | Stress relaxation and creep | Reduce preload, redesign, use a different material or hardware |
| Flexible part stiffens | Continued crosslinking, loss of plasticizing species | Avoid over-cure and heat, replace on schedule |
| Parts swell or soften in humid conditions | Water absorption | Seal surfaces, choose a lower-uptake resin, store dry |
| Color fades or shifts in pigmented parts | Dye or pigment degradation by UV | Use UV-stable pigments, coating or opaque finish |
| Property loss after solvent contact | Swelling, extraction | Test chemicals on samples before use |
| Parts crack in storage | Residual stress, thermal cycling | Anneal within resin guidance, avoid thermal cycling |
| Inconsistent aging between batches | Resin lot variation, process variation | Fix the protocol and log lot numbers |

### Application Guidance

| Application | Aging priorities |
| --- | --- |
| **Display models and miniatures** | Yellowing, surface condition. Coating and UV avoidance are usually enough |
| **Functional prototypes** | Dimensional stability and short-term mechanical properties, with a test of the actual conditions |
| **Jigs and fixtures** | Creep, wear and chemical exposure |
| **Outdoor parts** | UV, moisture, thermal cycling. Test thoroughly and use protective coatings, or choose a different process or material |
| **Transparent parts** | Yellowing and haze, since optical clarity is the goal |
| **Hinged, flexing or snap-fit parts** | Fatigue and stress relaxation |
| **Parts for skin or food contact** | Do not assume safety from general-purpose resins. Use only materials and processes validated for that purpose |
| **Dental and medical devices** | Follow the manufacturer's validated use period, storage and re-processing |
| **Casting patterns** | Short storage life. Cast soon after printing, and follow the resin guidance |

### Worked End-to-End Example

**Goal:** A clear light-guide part that must stay colorless for at least a year indoors, near a window.

1. **Select the resin.** Choose a clear resin whose datasheet states improved yellowing resistance, and note its post-cure schedule.
2. **Print and process.** Print at the calibrated exposure, wash with fresh solvent in a two-bath routine, dry fully and post-cure exactly to the datasheet, under water or inert gas to avoid a tacky surface.
3. **Make test coupons.** Print three identical clear plates alongside the real part.
4. **Establish a baseline.** Measure color ($L^*$, $a^*$, $b^*$) with a colorimeter if available, or photograph against a white card under consistent lighting. Weigh each coupon and measure thickness.
5. **Assign conditions.** Keep coupon A sealed in the dark (control), place coupon B on a sunny window sill, and coat coupon C with a UV-blocking clear coat and place it next to B.
6. **Monitor.** At weekly, then monthly intervals, photograph and measure each coupon. Compute $\Delta E^*$ relative to the baseline and to the control.
7. **Interpret.** If B shows a clear $b^*$ rise and C does not, the coating is protecting the part. If A also yellows, the cause is internal (residual initiator or over-cure), and the protocol or resin should change.
8. **Decide.** Choose the resin, protocol and finish that keep $\Delta E^*$ below the application's limit, document them, and set a re-check or replacement interval.

```mermaid
flowchart TD
    A[Define service conditions and requirements] --> B[Select resin and review datasheet]
    B --> C[Print, wash, dry and post-cure per protocol]
    C --> D[Print coupons alongside real parts]
    D --> E[Measure baseline: color, mass, dimensions, mechanical]
    E --> F[Expose coupons to service or accelerated conditions]
    F --> G[Measure at intervals and compare to sealed control]
    G --> H{Meets requirements?}
    H -- No --> I[Change resin, protocol, coating or design]
    I --> C
    H -- Yes --> J[Freeze protocol, log lot, set inspection interval]
```

### Illustration of Aging Pathways

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" role="img">
<title>Aging Stressors and Effects (svg_diagram)</title>
<text x="380" y="20" font-size="14" text-anchor="middle" fill="currentColor">Aging Stressors and Effects (svg_diagram)</text>
<rect x="20" y="50" width="130" height="40" rx="6" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="85" y="75" font-size="12" text-anchor="middle" fill="currentColor">UV light</text>
<rect x="20" y="105" width="130" height="40" rx="6" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="85" y="130" font-size="12" text-anchor="middle" fill="currentColor">Heat</text>
<rect x="20" y="160" width="130" height="40" rx="6" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="85" y="185" font-size="12" text-anchor="middle" fill="currentColor">Moisture and chemicals</text>
<rect x="20" y="215" width="130" height="40" rx="6" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="85" y="240" font-size="12" text-anchor="middle" fill="currentColor">Load and stress</text>
<rect x="300" y="110" width="150" height="50" rx="6" fill="#888888" fill-opacity="0.3" stroke="#555555" stroke-width="2" />
<text x="375" y="140" font-size="12" text-anchor="middle" fill="currentColor">Cured photopolymer</text>
<rect x="590" y="50" width="150" height="40" rx="6" fill="#e8892b" fill-opacity="0.3" stroke="#b3541e" stroke-width="2" />
<text x="665" y="75" font-size="12" text-anchor="middle" fill="currentColor">Yellowing, chalking</text>
<rect x="590" y="105" width="150" height="40" rx="6" fill="#e8892b" fill-opacity="0.3" stroke="#b3541e" stroke-width="2" />
<text x="665" y="130" font-size="12" text-anchor="middle" fill="currentColor">Embrittlement, cracking</text>
<rect x="590" y="160" width="150" height="40" rx="6" fill="#e8892b" fill-opacity="0.3" stroke="#b3541e" stroke-width="2" />
<text x="665" y="185" font-size="12" text-anchor="middle" fill="currentColor">Swelling, softening</text>
<rect x="590" y="215" width="150" height="40" rx="6" fill="#e8892b" fill-opacity="0.3" stroke="#b3541e" stroke-width="2" />
<text x="665" y="240" font-size="12" text-anchor="middle" fill="currentColor">Creep, warp, relaxation</text>
<line x1="150" y1="70" x2="300" y2="125" stroke="#2a5c99" stroke-width="2" />
<line x1="150" y1="125" x2="300" y2="132" stroke="#2a5c99" stroke-width="2" />
<line x1="150" y1="180" x2="300" y2="145" stroke="#2a5c99" stroke-width="2" />
<line x1="150" y1="235" x2="300" y2="155" stroke="#2a5c99" stroke-width="2" />
<line x1="450" y1="125" x2="590" y2="70" stroke="#b3541e" stroke-width="2" />
<line x1="450" y1="132" x2="590" y2="125" stroke="#b3541e" stroke-width="2" />
<line x1="450" y1="140" x2="590" y2="180" stroke="#b3541e" stroke-width="2" />
<line x1="450" y1="150" x2="590" y2="235" stroke="#b3541e" stroke-width="2" />
</svg>

### Safety and Practical Notes

- **Handling aged parts:** Fully cured parts are generally safer than uncured resin, but under-cured or surface-tacky parts can still carry reactive residue. Wear gloves if a part is sticky or smells strongly of resin.
- **Dust:** Sanding aged or brittle parts produces fine particles. Use wet sanding and a suitable respirator.
- **Brittle failure:** Aged parts can fracture suddenly with sharp fragments. Wear eye protection when testing, flexing or cutting.
- **Thermal and UV equipment:** Use shielded UV sources and temperature-controlled ovens. Never use a food-preparation oven for accelerated aging of resin parts.
- **Biocompatibility claims:** Aging can release residual components. Do not assume that parts remain safe for skin, food or medical contact over time unless validated by the manufacturer for that purpose.
- **Disposal:** Dispose of aged and failed parts as cured solid waste per local rules, and treat any part still wet or tacky with uncured resin according to the resin SDS.

**Key Points**

- Cured photopolymers keep changing after printing: continued cure, photodegradation, thermal and oxidative aging, moisture uptake, hydrolysis, creep and stress relaxation all contribute.
- UV photons at about 365 nm carry energy comparable to some polymer bond energies, so UV exposure can cause chain scission, photo-oxidation, yellowing and embrittlement.
- Yellowing comes mainly from residual photoinitiator and its by-products, aromatic chemistry, over-cure and heat, and it can be quantified with $\Delta E^*_{ab}$ or a yellowness index.
- Heat accelerates aging roughly following Arrhenius behavior, but extrapolating accelerated results to service life is only approximate, and behavior changes near $T_g$.
- Moisture causes swelling and plasticization, and hydrolysis can slowly degrade ester-containing networks. Time to equilibrium scales with the square of thickness.
- Good washing, a correct post-cure schedule, low-stress design, protective coatings and dark, cool, dry storage all improve long-term stability.
- Use sealed controls and matched coupons to measure aging in your own conditions, and track color, mass, dimensions and mechanical response over time.
- Numerical values for diffusion, activation energy, expansion and color thresholds here are illustrative, and the resin datasheet, manufacturer data and standardized tests are the authoritative references.

**Conclusion**

A cured photopolymer part is a chemically active material that continues to respond to light, heat, moisture and load for as long as it exists. Long-term performance is set by the starting state (resin chemistry, wash quality and post-cure) and by the environment the part lives in. Control the process so that the part starts with high but not excessive conversion and low residual stress, protect it from UV, heat, moisture and chemicals, design to tolerate creep and relaxation, and verify behavior with controlled coupons and logged measurements. Where the application is demanding, rely on the manufacturer's aging data and standardized testing rather than on assumptions.

**Related Topics**

- Post-curing with light, heat and controlled atmosphere
- Shrinkage, warpage and accuracy compensation
- Photoinitiator chemistry and absorption spectra
- Glass transition, heat deflection temperature and thermal analysis
- Standardized weathering, heat aging and water absorption test methods
- UV-resistant coatings, paints and clear finishes
- Creep, stress relaxation and fatigue of photopolymers
- Resin storage, shelf life and temperature management