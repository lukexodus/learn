## Environmental Limits on Photosynthesis


### Overview

Photosynthesis converts light energy into chemical energy by reducing CO₂ to carbohydrate. Its simplified net reaction is:

$$6CO_2 + 12H_2O \xrightarrow{\text{light}} C_6H_{12}O_6 + 6O_2 + 6H_2O$$

The process has two coupled stages:

- **Light-dependent reactions** occur in the thylakoid membranes. Photosystem II (PSII), the cytochrome $b_6f$ complex, and Photosystem I (PSI) move electrons from water to NADP⁺, producing ATP and NADPH.
- **Calvin–Benson–Bassham (CBB) cycle** occurs in the chloroplast stroma. The enzyme Rubisco (ribulose-1,5-bisphosphate carboxylase/oxygenase) fixes CO₂ onto ribulose-1,5-bisphosphate (RuBP). ATP and NADPH then drive reduction and regeneration of RuBP.

Because both stages depend on the surrounding environment, the realized rate of photosynthesis is almost always lower than the biochemical maximum. The environmental factors that cap the rate include light, CO₂, temperature, water, mineral nutrients, and O₂. This reference covers how each factor limits photosynthesis, how the limits interact, how to measure and model them, and how organisms adapt.

**Key Points**

- A **limiting factor** is the resource or condition that currently constrains the overall rate. Increasing a non-limiting factor produces little or no change.
- Blackman's classical law of limiting factors (1905) describes a sharp switch between limitations. Real leaves usually show **co-limitation**, a smooth transition in which several factors constrain the rate at once.
- Net photosynthesis (A) equals gross carbon fixation minus respiration and photorespiratory CO₂ loss. Environmental factors affect all three terms.
- Rates are conventionally expressed as µmol CO₂ m⁻² s⁻¹ (leaf-area basis).
- Behavior varies by species, genotype, growth conditions, leaf age, and measurement protocol. The numerical values below are typical orders of magnitude, not universal constants.

### Foundational Concepts

#### Limiting Factor Theories

| Concept | Statement | Practical consequence |
| --- | --- | --- |
| Liebig's Law of the Minimum | Growth is controlled by the scarcest essential resource. | Applied mainly to nutrients (for example N, P, Fe). |
| Blackman's Law of Limiting Factors | At a given moment the rate is set by the factor nearest its minimum. | Produces a sharp "break" between linear and plateau phases. |
| Co-limitation (modern view) | Several resources or processes constrain the rate at once. | Produces smooth, curved response functions. |

The **non-rectangular hyperbola** captures the Blackman-to-co-limitation continuum with a curvature parameter $\theta$ ($\theta = 0$ is a rectangular hyperbola; $\theta \to 1$ approaches Blackman's sharp break):

$$\theta A_g^2 - (\phi I + A_{max})A_g + \phi I A_{max} = 0$$

Here $A_g$ is gross assimilation, $\phi$ is the apparent quantum yield, $I$ is photon flux density, and $A_{max}$ is the light-saturated gross rate.

#### How Photosynthesis Is Measured

- **Gas exchange (infrared gas analysis):** measures net CO₂ assimilation $A$, stomatal conductance to water vapor $g_{sw}$, transpiration $E$, and intercellular CO₂ concentration $C_i$.
- **Chlorophyll fluorescence:** a non-invasive probe of PSII. The maximum quantum efficiency of dark-adapted PSII is $F_v/F_m = (F_m - F_0)/F_m$, which is about 0.83 in healthy leaves of many species. The operating efficiency in light is $\Phi_{PSII} = (F_m' - F_s)/F_m'$.
- **O₂ evolution (Clark-type electrode, optode, or membrane-inlet mass spectrometry):** common for algae, cyanobacteria, and isolated chloroplasts.
- **Carbon isotope discrimination ($\delta^{13}C$):** integrates long-term $C_i/C_a$ and water-use behavior.

#### Fundamental Gas-Exchange Relationships

CO₂ diffuses from the atmosphere (concentration $C_a$) through the stomata to the intercellular spaces ($C_i$). The flux is:

$$A = g_{sc}(C_a - C_i), \qquad g_{sc} = \frac{g_{sw}}{1.6}$$

The factor 1.6 is the ratio of the diffusivities of water vapor and CO₂ in air. Transpiration is approximately:

$$E = g_{sw}\,\frac{w_i - w_a}{P} \approx g_{sw}\,\frac{VPD}{P}$$

where $VPD$ is the leaf-to-air vapor pressure deficit and $P$ is atmospheric pressure.

### Light as a Limiting Factor

#### The Light Response Curve

Net assimilation rises with photosynthetic photon flux density (PPFD, 400–700 nm) along a saturating curve:

- **Dark respiration ($R_d$):** at zero light, the net rate is negative.
- **Light compensation point (LCP):** the PPFD at which gross photosynthesis equals respiration, so net $A = 0$.
- **Light-limited region:** the rate rises nearly linearly. Its slope is the apparent quantum yield $\phi$, and electron transport (light capture) is limiting.
- **Light saturation:** the rate plateaus at $A_{max}$. Light no longer limits, and CO₂ supply, Rubisco capacity, or RuBP regeneration take over.
- **Photoinhibition:** at very high light the rate may decline because of PSII damage and regulatory energy dissipation.

A common empirical model is the rectangular hyperbola:

$$A_g = \frac{\phi I A_{g,max}}{\phi I + A_{g,max}}, \qquad A_n = A_g - R_d$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 400" width="620" height="400" font-family="sans-serif" font-size="12">
<title>Light Response Curve of Net Photosynthesis (svg_diagram)</title>
<text x="310" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Light Response Curve of Net Photosynthesis (svg_diagram)</text>

<line x1="70" y1="330" x2="570" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />

<line x1="70" y1="295.2" x2="570" y2="295.2" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.6" />
<text x="575" y="299" fill="currentColor" font-size="11">A = 0</text>

<line x1="70" y1="63.2" x2="570" y2="63.2" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.6" />
<text x="575" y="67" fill="currentColor" font-size="11">A(max)</text>

<polyline points="70,312.6 77.7,295.2 94,265.5 118,233.5 142,210.1 173,188 214,167.4 262,150.4 310,138.3 430,118.8 550,107.3" fill="none" stroke="currentColor" stroke-width="3" />

<line x1="70" y1="312.6" x2="190" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="6 3" opacity="0.5" />

<circle cx="77.7" cy="295.2" r="5" fill="currentColor" />
<text x="85" y="285" fill="currentColor">Light compensation point (LCP)</text>

<text x="120" y="262" fill="currentColor" transform="rotate(-38 120 262)" font-size="11">Light-limited: slope = quantum yield</text>
<text x="330" y="100" fill="currentColor">Saturated: CO2, Rubisco, or RuBP regeneration limits</text>

<text x="320" y="365" text-anchor="middle" fill="currentColor">Photon flux density (umol photons m-2 s-1), 0 to 2000</text>
<text x="22" y="185" text-anchor="middle" fill="currentColor" transform="rotate(-90 22 185)">Net CO2 assimilation (umol m-2 s-1)</text>
<text x="62" y="316" text-anchor="end" fill="currentColor" font-size="11">-Rd</text>
</svg>

#### Quantum Yield

The theoretical maximum quantum yield, based on the minimum of about 8–10 absorbed photons per CO₂ fixed through the Z-scheme, is roughly 0.10–0.125 mol CO₂ per mol photons. Measured values for C₃ leaves are lower, about 0.05–0.09 mol CO₂ per mol absorbed photons at 25 °C and ambient O₂, because of photorespiration and other losses. C₄ plants maintain a fairly constant yield (about 0.05–0.06 on an incident basis) across temperature because their CO₂-concentrating mechanism suppresses photorespiration.

#### Sun versus Shade Adaptation

| Trait | Sun leaves/plants | Shade leaves/plants |
| --- | --- | --- |
| Light saturation (typical C₃) | ~1000–1500+ µmol m⁻² s⁻¹ | ~200–500 µmol m⁻² s⁻¹ |
| $A_{max}$ | High | Low |
| $R_d$ and LCP | Higher | Lower (cheaper to maintain) |
| Leaf anatomy | Thick, multiple palisade layers | Thin, large surface area |
| Chlorophyll a/b ratio | Higher | Lower (more light-harvesting complex II, LHCII) |
| Rubisco and electron carriers per area | High | Low |

Full midday sunlight delivers about 2000 µmol photons m⁻² s⁻¹ of PAR. Many C₃ leaves saturate well below this, so excess absorbed energy must be dissipated safely. C₄ species often show little or no saturation up to full sun.

#### Photoprotection and Photoinhibition

When absorbed light exceeds what the CBB cycle can consume, reactive oxygen species (ROS) form. Plants respond with several mechanisms:

- **Non-photochemical quenching (NPQ):** the energy-dependent component (qE) is triggered by lumen acidification, involves the PsbS protein, and works together with the xanthophyll cycle (violaxanthin → antheraxanthin → zeaxanthin) to dissipate excess energy as heat.
- **State transitions:** LHCII is redistributed between PSII and PSI.
- **Photoinhibition:** photodamage to the PSII reaction-center protein D1 occurs continuously at all light levels. It becomes net inhibition when damage outpaces the repair cycle (D1 degradation by FtsH protease and resynthesis).
- **Chloroplast avoidance movements and leaf movements:** reduce absorbed light under high irradiance.
- **Antioxidant systems:** ascorbate, glutathione, and carotenoids detoxify ROS.

#### Spectral Quality and Light Fluctuations

- Photosynthesis is driven mainly by red and blue light. Green light is absorbed less but penetrates deeper into leaves and canopies.
- Under forest canopies, light is enriched in far-red and depleted in red. This alters the balance of excitation between PSII and PSI.
- **Sunflecks** (brief bursts of direct light) can supply a large share of daily carbon gain in understory plants. The speed of induction (Rubisco activation, stomatal opening) then limits the response.

### Carbon Dioxide as a Limiting Factor

#### Atmospheric CO₂ Supply

Atmospheric CO₂ is currently above 420 µmol mol⁻¹ (ppm), compared with about 280 ppm before industrialization. At this concentration, CO₂ is often a limiting substrate for C₃ photosynthesis, mainly for two reasons:

1. Rubisco's affinity for CO₂ is modest, so it is not saturated at current $C_i$.
2. Rubisco also reacts with O₂ (**oxygenation**), and this competes directly with carboxylation.

#### Photorespiration

When Rubisco oxygenates RuBP, it produces 2-phosphoglycolate, a toxic compound. The **photorespiratory (C₂) pathway** spans the chloroplast, peroxisome, and mitochondrion and recovers about 75% of that carbon as 3-phosphoglycerate. It still releases CO₂ and consumes ATP and reducing power. The ratio of oxygenation to carboxylation depends on the CO₂:O₂ ratio at Rubisco and on Rubisco's specificity:

$$\Gamma^* = \frac{0.5\,O}{S_{c/o}}, \qquad \frac{v_o}{v_c} = \frac{2\Gamma^*}{C_i}$$

$\Gamma^*$ is the CO₂ compensation point in the absence of mitochondrial respiration, $O$ is the O₂ concentration at Rubisco, and $S_{c/o}$ is Rubisco's relative specificity for CO₂ over O₂. At 25 °C, $\Gamma^*$ is about 40–45 µmol mol⁻¹ for C₃ plants.

**Example (oxygenation ratio):** with $\Gamma^* = 42.75$ µmol mol⁻¹ and $C_i = 270$ µmol mol⁻¹:

$$\frac{v_o}{v_c} = \frac{2(42.75)}{270} \approx 0.32$$

This is about one oxygenation event per three carboxylations. Photorespiration is therefore a major flux in C₃ leaves under typical conditions.

#### The Farquhar–von Caemmerer–Berry (FvCB) Model

The FvCB model is the standard biochemical model of C₃ photosynthesis. It treats net assimilation as the minimum of three potential limitations:

$$A = \min(A_c, A_j, A_p)$$



$$A_c = V_{cmax}\,\frac{C_i - \Gamma^*}{C_i + K_c\left(1 + \dfrac{O}{K_o}\right)} - R_d$$



$$A_j = J\,\frac{C_i - \Gamma^*}{4C_i + 8\Gamma^*} - R_d$$



$$A_p = 3\,TPU - R_d \quad \text{(simplified form)}$$

| Symbol | Meaning |
| --- | --- |
| $A_c$ | Rubisco-limited rate |
| $A_j$ | RuBP-regeneration-limited rate (electron transport, $J$) |
| $A_p$ | Triose-phosphate-utilization (TPU)-limited rate |
| $V_{cmax}$ | Maximum Rubisco carboxylation rate |
| $K_c$, $K_o$ | Michaelis constants of Rubisco for CO₂ and O₂ |
| $J$ | Rate of electron transport |
| $R_d$ | Day respiration (non-photorespiratory CO₂ release) |

#### The A/Ci Curve

Plotting $A$ against $C_i$ reveals which process limits assimilation:

- **Low $C_i$:** Rubisco-limited ($A_c$). The initial slope reflects Rubisco activity and mesophyll conductance.
- **Intermediate to high $C_i$:** RuBP-regeneration-limited ($A_j$), controlled by electron transport.
- **Very high $C_i$:** TPU-limited ($A_p$). Phosphate recycling from triose-phosphate use (starch and sucrose synthesis) caps the rate.

**Example (worked FvCB calculation):** the following parameters are illustrative values at 25 °C and 210 mmol mol⁻¹ O₂: $V_{cmax} = 60$, $J = 110$ (both µmol m⁻² s⁻¹), $R_d = 1.0$, $\Gamma^* = 42.75$ µmol mol⁻¹, $K_c = 404.9$ µmol mol⁻¹, and $K_o = 278.4$ mmol mol⁻¹.

```python
def fvcb(Ci, Vcmax=60.0, J=110.0, Rd=1.0,
         Gamma=42.75, Kc=404.9, Ko=278400.0, O=210000.0):
    Ac = Vcmax * (Ci - Gamma) / (Ci + Kc * (1 + O / Ko)) - Rd
    Aj = J * (Ci - Gamma) / (4 * Ci + 8 * Gamma) - Rd
    return Ac, Aj, min(Ac, Aj)

print(" Ci     Ac     Aj      A   limitation")
for Ci in [100, 270, 400, 600]:
    Ac, Aj, A = fvcb(Ci)
    lim = "Rubisco" if Ac <= Aj else "RuBP regeneration"
    print(f"{Ci:4d} {Ac:6.2f} {Aj:6.2f} {A:6.2f}   {lim}")
```

**Output** (computed from the parameters above; real leaves will differ):

```text
 Ci     Ac     Aj      A   limitation
 100   3.24   7.49   3.24   Rubisco
 270  12.91  16.58  12.91   Rubisco
 400  18.31  19.23  18.31   Rubisco
 600  24.52  21.36  21.36   RuBP regeneration
```

With these parameters, the transition from Rubisco limitation to RuBP-regeneration limitation occurs at $C_i \approx 443$ µmol mol⁻¹. It is found by setting $A_c = A_j$ and solving for $C_i$.

#### Stomatal Limitation Analysis

Stomatal limitation $l$ quantifies how much stomatal closure reduces assimilation relative to a hypothetical leaf with no diffusion limitation ($C_i = C_a$):

$$l = 1 - \frac{A}{A_0}$$

Here $A_0$ is the assimilation rate at $C_i = C_a$.

**Example:** with $C_a = 420$, the model gives $A_0 \approx 19.03$ µmol m⁻² s⁻¹. If stomata hold $C_i$ at 270, then $A = 12.91$ and:

$$l = 1 - \frac{12.91}{19.03} \approx 0.32$$

Stomatal closure is costing about 32% of potential carbon gain. The implied conductance is $g_{sc} = 12.91/(420 - 270) \approx 0.086$ mol m⁻² s⁻¹, or $g_{sw} \approx 0.14$ mol m⁻² s⁻¹.

#### C₃, C₄, and CAM Responses to CO₂

| Feature | C₃ | C₄ | CAM |
| --- | --- | --- | --- |
| Primary carboxylase | Rubisco | PEP carboxylase (mesophyll), then Rubisco (bundle sheath) | PEP carboxylase (night), then Rubisco (day) |
| CO₂ compensation point | ~40–50 µmol mol⁻¹ | ~0–5 µmol mol⁻¹ | Variable |
| Photorespiration | Substantial | Strongly suppressed | Suppressed during Phase III |
| CO₂ response at current levels | Strongly CO₂-responsive | Saturated at low $C_i$ | Depends on phase and species |
| Water-use efficiency | Lower | Higher | Highest |
| Typical optimum temperature | ~20–30 °C | ~30–40 °C | Wide range |

**Elevated CO₂ effects:**

- Free-air CO₂ enrichment (FACE) experiments typically report increases of roughly 30% in light-saturated photosynthesis of C₃ plants at about 550 ppm, though results vary widely by species, nutrients, and water supply.
- C₄ plants usually show smaller direct photosynthetic gains. They may still benefit indirectly through improved water status.
- Prolonged exposure often causes **photosynthetic acclimation**, in which $V_{cmax}$ and Rubisco content decline. Nutrient limitation and sink limitation (carbohydrate accumulation) strengthen this downregulation.
- Stomatal conductance generally decreases under elevated CO₂, which improves water-use efficiency.

#### Altitude

CO₂ mole fraction changes little with altitude, but total atmospheric pressure falls. The **partial pressure** of CO₂ is therefore lower at altitude, which reduces the driving force for diffusion. Lower O₂ partial pressure partly offsets this by reducing photorespiration.

### Temperature as a Limiting Factor

#### Thermal Response of Photosynthesis

The response of $A$ to leaf temperature is a **peaked (optimum) curve**. It is the product of several temperature-dependent processes that respond differently:

- **Enzyme kinetics** (Rubisco, CBB cycle enzymes) generally increase with temperature, often with $Q_{10} \approx 2$ over the moderate range.
- **Rubisco specificity ($S_{c/o}$) declines** as temperature rises. $\Gamma^*$ increases, and the solubility of CO₂ falls faster than that of O₂, so photorespiration rises.
- **Respiration** also increases with temperature, reducing net gain.
- **Membrane and protein stability** limit the upper range.

Useful temperature functions:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$



$$k(T) = k_{25}\,\exp\!\left[\frac{E_a\,(T - 298.15)}{298.15\,R\,T}\right]$$

In the second equation (Arrhenius form), $T$ is in kelvin, $E_a$ is the activation energy, and $R$ is the gas constant. Above the optimum, peaked variants add a deactivation term to describe the decline.

#### High-Temperature Limitation

| Mechanism | Description |
| --- | --- |
| Rubisco activase inhibition | This heat-labile enzyme can no longer keep Rubisco active at moderately high temperatures (commonly reported in roughly the mid-30s to ~40 °C range, species-dependent). |
| Photorespiration increase | Lower CO₂:O₂ selectivity and solubility raise oxygenation. |
| Thylakoid membrane changes | Increased fluidity and leakiness dissipate the proton gradient; PSII oxygen-evolving complex disruption occurs. |
| Stomatal responses | Elevated VPD often accompanies high temperature and can close stomata. |
| Respiration increase | Raises carbon loss and lowers net assimilation. |
| Protein denaturation | Severe heat damages enzymes and photosystems. |

Plants respond with heat-shock proteins (HSPs), isoprene and other volatile emissions (which may stabilize membranes; the extent of the effect is still debated [Unverified in detail]), changes in membrane lipid composition, and leaf orientation changes.

#### Low-Temperature (Chilling and Freezing) Limitation

- Enzyme rates fall, especially for CBB cycle enzymes and sucrose synthesis. This can cause **triose-phosphate and inorganic phosphate (Pi) limitation (TPU)**.
- If the CBB cycle slows while light absorption continues, electron carriers over-reduce. This leads to ROS and **chilling-induced photoinhibition**, which is particularly damaging to chilling-sensitive species such as many tropical crops.
- Freezing causes ice formation, cellular dehydration, and membrane damage.
- Cold-acclimated plants raise Rubisco and sucrose-synthesis capacity, increase unsaturated membrane lipids, and accumulate cryoprotective solutes.

#### Thermal Acclimation and Adaptation

The thermal optimum shifts with growth temperature. Within a species, warm-grown leaves typically show a higher optimum than cool-grown leaves. Across species, C₄ plants generally have higher optima than C₃ plants, and alpine and Arctic species operate efficiently at low temperatures.

### Water Availability as a Limiting Factor

#### The Carbon–Water Trade-off

Opening stomata admits CO₂ but also loses water vapor. Because the diffusion gradient for water vapor is much steeper than for CO₂, plants typically lose hundreds of water molecules per CO₂ fixed (the exact number depends strongly on conditions and plant type). This trade-off is the central constraint on photosynthesis in terrestrial environments.

**Water-use efficiency (WUE):**

$$WUE_i = \frac{A}{g_{sw}} \;\; \text{(intrinsic)}, \qquad WUE_{inst} = \frac{A}{E} \;\; \text{(instantaneous)}$$

**Example:** for $A = 15$ µmol m⁻² s⁻¹, $g_{sw} = 0.30$ mol m⁻² s⁻¹, $VPD = 2$ kPa, and $P = 101.3$ kPa:

$$E = 0.30 \times \frac{2}{101.3} \approx 5.9 \text{ mmol m}^{-2}\text{ s}^{-1}$$



$$WUE_i = \frac{15}{0.30} = 50\ \mu\text{mol mol}^{-1}, \qquad WUE_{inst} = \frac{15}{5.9} \approx 2.5\ \mu\text{mol mmol}^{-1}$$

If VPD doubles to 4 kPa with the same $g_{sw}$ and $A$, transpiration doubles (~11.8 mmol m⁻² s⁻¹) and $WUE_{inst}$ halves (~1.3 µmol mmol⁻¹). Dry air therefore lowers water-use efficiency even when photosynthesis itself is unchanged.

#### Stomatal Regulation

- **Hydropassive and hydroactive responses:** guard-cell turgor responds to leaf water status, VPD, and CO₂.
- **Abscisic acid (ABA) signaling:** water deficit raises ABA, which activates signaling kinases (for example OST1/SnRK2.6) and anion channels (for example SLAC1) in guard cells. Ion efflux and water loss then close the stomata.
- **Light and CO₂ signals:** blue light and low intercellular CO₂ promote opening; high CO₂ and darkness promote closure.
- **Isohydric versus anisohydric behavior:** isohydric species close stomata early to hold leaf water potential nearly constant, while anisohydric species let water potential fall and keep stomata open longer. The strict dichotomy is debated, and many species fall on a continuum.

#### Stomatal versus Non-Stomatal Limitation

| Type | Mechanism | Diagnostic |
| --- | --- | --- |
| Stomatal | Reduced $g_{sw}$ lowers $C_i$ | $C_i$ falls as $A$ falls |
| Mesophyll | Reduced conductance $g_m$ from the intercellular air spaces to the chloroplast stroma (cell wall thickness, aquaporins) | $C_c$ lower than $C_i$; requires $g_m$ estimation |
| Biochemical (metabolic) | Lower $V_{cmax}$, $J$, or Rubisco activation; reduced ATP synthesis; photosystem damage | $C_i$ constant or rising as $A$ falls |

Mild-to-moderate water deficit usually acts mainly through stomatal closure. Severe or prolonged deficit adds mesophyll and biochemical limitations, so that photosynthesis cannot recover quickly after rewatering. The exact thresholds vary by species and are still debated.

#### Hydraulic Limitation

- Declining soil water potential reduces root uptake. High transpiration demand lowers leaf water potential.
- **Xylem cavitation (embolism)** blocks water transport. Hydraulic failure can precede and cause stomatal closure and eventual tissue death.
- Plants with greater hydraulic capacity (higher leaf-specific conductance) can generally sustain higher $g_{sw}$ and $A$.

#### Drought Adaptations

- **Anatomical:** thick cuticle, sunken stomata, leaf hairs, small leaves, deep roots.
- **Physiological:** osmotic adjustment, stomatal sensitivity to ABA.
- **Metabolic:** C₄ and CAM pathways that save water.
- **Phenological:** drought-deciduous leaf shedding and rapid life cycles.

### Mineral Nutrients as Limiting Factors

Photosynthetic capacity depends heavily on nutrient supply because the photosynthetic apparatus is protein- and cofactor-rich.

| Nutrient | Role in photosynthesis | Deficiency effect |
| --- | --- | --- |
| Nitrogen (N) | Rubisco (often the largest single N pool in C₃ leaves, commonly a quarter or more of leaf N), chlorophyll-protein complexes, electron carriers | Lower $V_{cmax}$, $J$, and chlorophyll; paler leaves; reduced $A_{max}$ |
| Phosphorus (P) | ATP, NADPH, RuBP, triose-phosphates; Pi recycling via the triose-phosphate/phosphate translocator | TPU limitation; slower RuBP regeneration |
| Potassium (K) | Stomatal movement; maintenance of the thylakoid proton gradient | Impaired stomatal control; reduced ATP synthesis |
| Magnesium (Mg) | Central atom of chlorophyll; Rubisco activation cofactor | Interveinal chlorosis; lower Rubisco activity |
| Iron (Fe) | Cytochrome $b_6f$, ferredoxin, PSI iron-sulfur clusters; chlorophyll synthesis | Chlorosis; poor electron transport |
| Manganese (Mn) | Oxygen-evolving complex of PSII | Disrupted water splitting |
| Copper (Cu) | Plastocyanin electron carrier | Impaired electron transport |
| Sulfur (S) | Iron–sulfur clusters; cysteine-containing proteins | Chlorosis; reduced photosynthesis |
| Chloride (Cl) | Cofactor in water oxidation | Reduced PSII function |

**Photosynthetic nitrogen-use efficiency (PNUE)** is photosynthesis per unit leaf N. C₄ plants generally have higher PNUE than C₃ plants because their CO₂-concentrating mechanism lets them operate with less Rubisco. Leaf N and $A_{max}$ usually correlate positively, but the relationship saturates, and N is partitioned within canopies so that upper, sunnier leaves hold more N per area.

Nutrient limitation can also cause **sink limitation**, because low demand for photosynthate causes carbohydrate accumulation and feedback downregulation of photosynthesis.

### Oxygen and Atmospheric Gases

- **O₂ concentration:** ambient O₂ (~21%) competes with CO₂ at Rubisco. Reducing O₂ to ~2% typically increases net C₃ photosynthesis, an observation known as the **Warburg effect**. C₄ plants are largely insensitive to this change.
- **Ozone (O₃):** a major air pollutant that enters through stomata, forms ROS, damages membranes and photosynthetic proteins, accelerates senescence, and lowers $A$ and crop yield.
- **Sulfur dioxide (SO₂), nitrogen oxides, and particulates:** can cause stomatal dysfunction, chlorophyll degradation, and shading of leaf surfaces.

### Other Environmental Constraints

| Factor | Mechanism of limitation |
| --- | --- |
| Salinity | Osmotic stress reduces water uptake and closes stomata; ion toxicity (Na⁺, Cl⁻) damages chloroplasts; nutrient imbalance |
| Flooding and hypoxia | Root oxygen deficiency lowers hydraulic conductance and nutrient uptake, causing stomatal closure |
| Wind and boundary layer | A thick boundary layer slows gas exchange and raises leaf temperature; strong wind can cause stomatal closure and abrasion |
| UV-B radiation | Damages DNA and PSII; plants synthesize UV-absorbing flavonoids |
| Heavy metals | Replace Mg²⁺ in chlorophyll, inhibit enzymes, and generate ROS |
| Biotic stress | Pathogens and herbivores reduce leaf area, interfere with stomata, and divert resources |
| Leaf age and senescence | Declining Rubisco and chlorophyll content; nutrient remobilization |
| Sink limitation | Accumulated sugars repress photosynthetic gene expression and inhibit assimilation |

### Interactions Among Limiting Factors

Environmental factors interact rather than act independently:

- **Light × CO₂:** elevated CO₂ raises light-saturated photosynthesis and improves quantum yield in C₃ plants by suppressing photorespiration.
- **Light × temperature:** at high temperatures, light-saturated rates are limited by enzyme capacity. At low temperatures, excess light increases photoinhibition risk.
- **Temperature × water:** heat raises VPD and transpiration demand, so stomata close and $C_i$ falls just when photorespiration increases.
- **CO₂ × nutrients:** the benefit of elevated CO₂ is smaller when N or P is scarce.
- **Water × nutrients:** dry soil reduces nutrient mobility and uptake.

**Example (combined stress on a hot, dry day):** a C₃ leaf under full sun at midday reaches high leaf temperature and VPD. Stomata close to conserve water, lowering $C_i$. Photorespiration rises due to low $C_i$ and high temperature. Absorbed light remains high while CO₂ fixation falls, so NPQ and the xanthophyll cycle are heavily engaged, and photoinhibition risk is high. Photosynthesis is simultaneously limited by CO₂ supply (stomatal), temperature (Rubisco kinetics, possible Rubisco activase inhibition), and the capacity to use light.

(Mermaid diagram of limiting-factor interaction)

```mermaid
flowchart TD
    A["Environmental factors"] --> B["Light"]
    A --> C["CO2 supply"]
    A --> D["Temperature"]
    A --> E["Water availability"]
    A --> F["Mineral nutrients"]
    B --> G["Electron transport and ATP/NADPH supply"]
    C --> H["Rubisco carboxylation vs oxygenation"]
    D --> H
    D --> I["Enzyme kinetics and membrane stability"]
    E --> J["Stomatal conductance"]
    J --> C
    F --> K["Rubisco, chlorophyll and carrier content"]
    G --> L["RuBP regeneration"]
    H --> M["Net CO2 assimilation"]
    I --> M
    K --> M
    L --> M
    M --> N["Sink demand and feedback"]
    N --> M
```

### Aquatic Photosynthesis

Aquatic environments impose distinct limits.

- **Light attenuation:** light decays exponentially with depth following the Beer–Lambert law:

$$I_z = I_0\,e^{-K_d z}$$

Here $K_d$ is the diffuse attenuation coefficient. The **euphotic zone** is the depth where light falls to about 1% of surface irradiance:

$$z_{eu} = \frac{\ln(100)}{K_d} \approx \frac{4.6}{K_d}$$

Water also absorbs wavelengths selectively (red light is removed first), so deeper organisms rely on blue-green light. Phytoplankton and macroalgae have accessory pigments (phycobilins, fucoxanthin) that capture these wavelengths.

- **CO₂ diffusion:** CO₂ diffuses roughly 10⁴ times more slowly in water than in air.
- **Inorganic carbon chemistry:** at typical seawater pH (~8), most dissolved inorganic carbon is bicarbonate (HCO₃⁻), not CO₂. Many aquatic photosynthesizers possess **carbon-concentrating mechanisms (CCMs)**: cyanobacteria use carboxysomes, and many algae use pyrenoids.
- **Nutrient limitation:** nitrogen, phosphorus, and iron commonly limit marine primary production. In **high-nutrient, low-chlorophyll (HNLC)** regions, iron availability limits phytoplankton growth despite abundant macronutrients.
- **Stratification:** a stable warm surface layer limits nutrient upwelling from deeper water, restricting production in many open-ocean regions.

### Ecosystem and Global Scale

Environmental limits also scale up to whole ecosystems. Gross primary production (GPP) is often modeled with a light-use-efficiency approach:

$$GPP = \varepsilon \cdot fAPAR \cdot PAR$$

Here $\varepsilon$ is the light-use efficiency (reduced by temperature and water stress scalars), $fAPAR$ is the fraction of PAR absorbed by vegetation, and $PAR$ is incident photosynthetically active radiation.

Global analyses of terrestrial vegetation (for example, classic satellite-based studies) suggest that climate constraints on plant growth differ regionally: **water** limits growth over a large fraction of vegetated land, **temperature** limits it at high latitudes and altitudes, and **radiation (cloudiness)** limits it in some humid tropical regions. The exact percentages depend on the dataset and method, so treat quoted figures as approximate.

### Adaptations to Environmental Limits

| Limit | Adaptive strategy |
| --- | --- |
| Low light | Shade-leaf morphology, high chlorophyll b ratio, low respiration, large leaf area |
| High light | Thick leaves, leaf angle changes, NPQ, xanthophyll cycle, high Rubisco and carrier content |
| Low CO₂ / high photorespiration | C₄ pathway, CAM, carbon-concentrating mechanisms, photorespiratory bypasses (engineering) |
| Heat | Heat-shock proteins, stable Rubisco activase variants, transpirational cooling, reflective leaves |
| Cold | Cold-acclimated enzymes, membrane lipid remodeling, antifreeze proteins and solutes |
| Drought | Deep roots, small thick leaves, stomatal control, CAM, osmotic adjustment |
| Nutrient scarcity | Mycorrhizae, root exudates, nutrient remobilization, high PNUE (C₄) |
| Salinity | Salt exclusion or compartmentation, osmolyte synthesis, salt glands |

Crop improvement targets related to these limits include faster recovery from photoprotection (shortening NPQ relaxation), improved Rubisco activase thermostability, engineered photorespiratory bypasses, and installation of CCMs in C₃ crops. The benefit of each strategy depends on field conditions and is under active investigation [Unverified for general field performance].

### Practical Diagnostics: Identifying the Limiting Factor

A systematic approach for a researcher or grower:

1. **Measure a light response curve.** If $A$ rises steeply with light, the leaf is light-limited. If it plateaus, other factors limit it.
2. **Measure an A/Ci curve.** Compare the initial slope (Rubisco, $V_{cmax}$), the plateau (RuBP regeneration, $J$), and any decline at high $C_i$ (TPU).
3. **Compare $C_i/C_a$ and $g_{sw}$ with reference values.** A low $C_i/C_a$ ratio (well below ~0.7 for typical C₃ leaves) suggests stomatal limitation.
4. **Check chlorophyll fluorescence.** Low $F_v/F_m$ indicates photoinhibition or damage. Low $\Phi_{PSII}$ with high NPQ indicates excess energy.
5. **Test nutrients.** Compare leaf N, P, and chlorophyll content with reference ranges for the species, and consider tissue analysis.
6. **Record microclimate.** Log leaf temperature, VPD, and soil moisture alongside gas exchange.

Interpretation depends on species, growth conditions, and instrument calibration, so results should be treated as indicative rather than definitive.

**Conclusion**

Photosynthesis is rarely limited by one factor for long. Light sets the supply of ATP and NADPH, CO₂ and Rubisco kinetics set the carbon-fixation capacity, temperature shapes every enzymatic and membrane-dependent step, water governs stomatal gas exchange, and mineral nutrients determine how much photosynthetic machinery a leaf can build. Models such as the FvCB model, light response functions, and stomatal-limitation analysis make these limits quantitative and allow diagnosis in the field and lab. In nature and in agriculture, the practical task is to identify which factor is currently limiting and how it interacts with the others.

**Related Topics**

- Light-dependent reactions and electron transport chains
- The Calvin–Benson–Bassham cycle and Rubisco regulation
- C₄ photosynthesis and Kranz anatomy
- Crassulacean acid metabolism (CAM)
- Photorespiration and engineered bypass pathways
- Stomatal physiology and guard-cell signaling
- Chlorophyll fluorescence and NPQ analysis
- Plant responses to drought, heat, cold, and salinity stress
- Carbon-concentrating mechanisms in algae and cyanobacteria
- Primary production in terrestrial and marine ecosystems
- Photosynthetic acclimation to elevated CO₂ and climate change
- Crop photosynthesis improvement strategies