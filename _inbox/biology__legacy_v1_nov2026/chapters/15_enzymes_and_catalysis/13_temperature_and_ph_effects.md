## Temperature and pH Effects

### Prerequisites

Each prerequisite below includes a short refresher so the later material can build on it.

**Enzyme, active site, and catalysis.** An enzyme is a biological catalyst, usually a protein, that lowers the activation energy of a reaction. Substrate binds in a specific pocket (the active site), where catalytic side chains and the pocket's shape promote conversion to product.

**Michaelis–Menten kinetics.** Reaction velocity $v$ depends on substrate concentration $[S]$:

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

$V_{max} = k_{cat}[E]_T$ is the maximum velocity at saturating substrate, where $k_{cat}$ is the turnover number and $[E]_T$ is total enzyme concentration. $K_m$ is the substrate concentration giving $v = V_{max}/2$. Temperature and pH can change $k_{cat}$, $K_m$, and the amount of functional enzyme.

**Protein structure levels and stabilizing forces.** Primary structure is the amino acid sequence. Secondary structure (α-helices, β-sheets) is held by backbone hydrogen bonds. Tertiary structure is the overall 3D fold, held by hydrophobic packing, hydrogen bonds, ionic interactions (salt bridges), disulfide bonds, and van der Waals contacts. These interactions are individually weak, so the folded state is only marginally more stable than the unfolded state.

**Acids, bases, pH, and pKa.** pH is defined as:

$$\text{pH} = -\log_{10}[\text{H}^+]$$

An ionizable group has an acid dissociation constant $K_a$, with $\text{p}K_a = -\log_{10}K_a$. The Henderson–Hasselbalch equation relates the protonation state to pH:

$$\text{pH} = \text{p}K_a + \log_{10}\frac{[\text{A}^-]}{[\text{HA}]}$$

When $\text{pH} = \text{p}K_a$, the group is half protonated and half deprotonated. When pH is one unit above the pKa, the group is about 91% deprotonated. When it is one unit below, the group is about 9% deprotonated.

**Ionizable amino acid side chains.** Typical approximate pKa values for free amino acids are listed below. Values inside a folded protein can shift substantially because of the local environment.

| Side chain | Group | Approximate pKa (free amino acid) |
| --- | --- | --- |
| Aspartate | Carboxyl | 3.9 |
| Glutamate | Carboxyl | 4.1 |
| Histidine | Imidazole | 6.0 |
| Cysteine | Thiol | 8.3 |
| Tyrosine | Phenol | 10.1 |
| Lysine | ε-Amino | 10.5 |
| Arginine | Guanidinium | 12.5 |

**Arrhenius equation and rate constants.** The rate constant $k$ of a chemical reaction depends on temperature:

$$k = A\,e^{-E_a/(RT)}$$

$A$ is the pre-exponential factor, $E_a$ is the activation energy, $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$, and $T$ is absolute temperature in kelvin.

**Checkpoint (prerequisites).** You should be able to answer: (1) What fraction of a group is deprotonated when pH equals its pKa? (2) Why must $T$ be in kelvin in the Arrhenius equation? The answers are one half, and because the equation uses the ratio of energy to thermal energy $RT$, which requires an absolute temperature scale.

### Core Concept

Enzyme activity depends strongly on temperature and pH because both variables act on the same two things: **the reaction chemistry** and **the protein's structure**.

- **Temperature** changes the kinetic energy of molecules. It speeds up the catalyzed reaction (Arrhenius behavior) while also pushing the protein toward unfolding (denaturation). The two effects compete.
- **pH** changes the protonation state of ionizable groups. This affects the catalytic residues, substrate binding, and the electrostatic interactions that hold the protein together.

Because of these competing effects, most enzymes show a bell-shaped activity curve with a maximum at an **optimum temperature** and an **optimum pH**. The optimum is a property of the specific enzyme under specific assay conditions, not a fixed constant of the enzyme.

**Key Points**

- Rate rises with temperature until denaturation causes a sharp loss of activity.
- The pH–activity profile typically reflects the ionization states of one or more catalytic groups.
- Both the *activity optimum* and the *stability optimum* matter, and they need not coincide.
- Observed optima depend on assay duration, substrate concentration, buffer, ionic strength, and enzyme source.

### Temperature Effects

#### Concrete Example

Consider a hypothetical enzyme assayed for 5 minutes at several temperatures. At 10 °C the reaction is slow. Warming to 30 °C and then 40 °C raises product formation. Above about 50 °C product formation falls sharply, and at 70 °C essentially no product forms. The enzyme was not "working less hard" at high temperature. A growing fraction of it had been irreversibly unfolded. Extracting the principles from this example requires separating two processes: the catalytic rate and the stability of the enzyme.

#### Effect on the Catalytic Rate: Arrhenius Behavior

Raising the temperature increases the fraction of molecular collisions with enough energy to cross the activation barrier. Taking logarithms of the Arrhenius equation gives:

$$\ln k = \ln A - \frac{E_a}{R}\cdot\frac{1}{T}$$

A plot of $\ln k$ against $1/T$ (an **Arrhenius plot**) is a straight line with slope $-E_a/R$, as long as the rate-limiting step and the enzyme's structure do not change over the temperature range.

**Q₁₀ (temperature coefficient).** Q₁₀ is the factor by which a rate increases for a 10 °C rise:

$$Q_{10} = \frac{k_{T+10}}{k_T}$$

Many enzyme-catalyzed reactions have Q₁₀ values in the neighborhood of 2 within the temperature range where the enzyme is stable. This is a rule of thumb, and individual enzymes differ.

**Worked example.** An enzyme-catalyzed reaction has $E_a = 50\ \text{kJ/mol}$. Compare the rate at 37 °C (310.15 K) with the rate at 27 °C (300.15 K).

$$\ln\frac{k_{310}}{k_{300}} = \frac{E_a}{R}\left(\frac{1}{300.15} - \frac{1}{310.15}\right)$$



$$= \frac{50000}{8.314}\times\left(0.0033317 - 0.0032242\right) = 6013.9 \times 0.0001075 \approx 0.646$$



$$\frac{k_{310}}{k_{300}} = e^{0.646} \approx 1.91$$

**Output**

| Quantity | Value |
| --- | --- |
| $E_a$ | 50 kJ/mol |
| $T_1 \to T_2$ | 300.15 K → 310.15 K |
| Rate ratio (≈ Q₁₀) | ≈ 1.9 |

A 10 °C increase nearly doubles the rate, consistent with the typical Q₁₀ of about 2. A higher $E_a$ gives a larger Q₁₀, because the reaction is then more sensitive to temperature.

#### Effect on Stability: Thermal Denaturation

Heating increases thermal motion of the polypeptide chain. When the energy exceeds what the weak stabilizing interactions can hold, the protein unfolds. The simplest model is a two-state unfolding equilibrium between native (N) and unfolded (U) forms:

$$\text{N} \rightleftharpoons \text{U}, \qquad K_U = \frac{[\text{U}]}{[\text{N}]}$$



$$\Delta G_U = -RT\ln K_U = \Delta H_U - T\Delta S_U$$

Unfolding has a positive $\Delta H_U$ (stabilizing interactions are lost) and a positive $\Delta S_U$ (the chain gains conformational freedom). Because the $T\Delta S_U$ term grows with temperature, $\Delta G_U$ decreases as $T$ rises and eventually becomes zero.

**Melting temperature $T_m$.** At $T_m$, half of the protein is unfolded, so $K_U = 1$ and $\Delta G_U = 0$:

$$T_m = \frac{\Delta H_U}{\Delta S_U}$$

This treats $\Delta H_U$ and $\Delta S_U$ as constants. In real proteins they change with temperature through the heat capacity change ($\Delta C_p$ of unfolding), so this equation is an approximation. [Inference] The $\Delta C_p$ term is also the reason many proteins are predicted to unfold at low temperature as well as at high temperature (cold denaturation), although cold denaturation of most enzymes occurs at temperatures not reached in typical assays.

**Reversible versus irreversible loss.** Moderate unfolding may reverse on cooling. Prolonged or extreme heating usually leads to irreversible changes such as aggregation, which is why denaturation is often modeled with a second, irreversible step:

$$\text{N} \rightleftharpoons \text{U} \xrightarrow{k_d} \text{D}$$

where D is the irreversibly inactivated form. This is the **Lumry–Eyring model**. When the second step is slow relative to the first, loss of activity follows first-order kinetics over time.

#### Thermal Inactivation Kinetics

If the active enzyme decays by a first-order process with rate constant $k_d$:

$$[\text{E}]_t = [\text{E}]_0\,e^{-k_d t}, \qquad t_{1/2} = \frac{\ln 2}{k_d}$$

**Worked example.** At 55 °C an enzyme has $k_d = 0.023\ \text{min}^{-1}$.

$$t_{1/2} = \frac{0.693}{0.023} \approx 30\ \text{min}$$

After 60 minutes the remaining active fraction is $e^{-0.023\times 60} = e^{-1.38} \approx 0.25$.

**Output**

| Time (min) | Active fraction |
| --- | --- |
| 0 | 1.00 |
| 30 | 0.50 |
| 60 | 0.25 |
| 90 | 0.13 |

The thermal inactivation rate constant $k_d$ also increases with temperature, with its own (typically much larger) activation energy than the catalytic step. Over an assay's duration, the amount of active enzyme therefore decays faster at higher temperatures.

#### The Optimum Temperature Emerges from Two Competing Processes

The measured rate at temperature $T$ over an assay of duration $t$ reflects the catalytic rate multiplied by the enzyme remaining active. A simple model for the average observed rate is:

$$v_{obs}(T) \approx k_{cat}(T)\,[\text{E}]_T\,f_{active}(T,t)$$

At low $T$, $k_{cat}$ is the limiting factor and rises with temperature. At high $T$, $f_{active}$ falls sharply. The product has a maximum, the apparent optimum temperature.

The following diagram shows the typical shape.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Enzyme activity versus temperature showing catalytic rate rising and active enzyme fraction falling">
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Temperature Dependence of Enzyme Activity (svg_diagram)</text>
<line x1="70" y1="310" x2="590" y2="310" stroke="#222222" stroke-width="2" />
<line x1="70" y1="310" x2="70" y2="50" stroke="#222222" stroke-width="2" />
<text x="330" y="355" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Temperature</text>
<text x="22" y="180" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111" transform="rotate(-90 22 180)">Relative value</text>
<path d="M 80 295 C 200 270, 300 200, 420 100 C 470 60, 520 40, 580 30" fill="none" stroke="#1a56b0" stroke-width="3" stroke-dasharray="8,5" />
<path d="M 80 60 C 250 60, 330 62, 400 80 C 450 100, 480 200, 520 300 C 530 308, 540 309, 580 309" fill="none" stroke="#b3261e" stroke-width="3" stroke-dasharray="3,4" />
<path d="M 80 295 C 180 270, 280 200, 360 150 C 410 125, 440 150, 470 230 C 490 285, 510 305, 580 309" fill="none" stroke="#1e7a3c" stroke-width="4" />
<line x1="405" y1="130" x2="405" y2="310" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="405" y="326" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">T optimum</text>
<rect x="86" y="60" width="205" height="62" rx="6" fill="#f6f6f6" stroke="#999999" />
<line x1="96" y1="76" x2="126" y2="76" stroke="#1a56b0" stroke-width="3" stroke-dasharray="8,5" />
<text x="134" y="80" font-family="sans-serif" font-size="12" fill="#111111">Catalytic rate constant</text>
<line x1="96" y1="94" x2="126" y2="94" stroke="#b3261e" stroke-width="3" stroke-dasharray="3,4" />
<text x="134" y="98" font-family="sans-serif" font-size="12" fill="#111111">Active enzyme fraction</text>
<line x1="96" y1="112" x2="126" y2="112" stroke="#1e7a3c" stroke-width="4" />
<text x="134" y="116" font-family="sans-serif" font-size="12" fill="#111111">Observed activity</text>
</svg>

**Note on the diagram.** The curves are schematic. The actual shape and the position of the optimum depend on the enzyme and assay conditions.

#### Temperature Adaptation Across Organisms

Organisms live across a wide temperature range, and their enzymes are adapted accordingly.

| Organism class | Typical growth temperature | Enzyme features (general trends) |
| --- | --- | --- |
| Psychrophiles | Below about 15 °C | Flexible structures, more active at low $T$, often lose stability at moderate $T$ |
| Mesophiles | About 20–45 °C | Intermediate stability and activity (e.g., human enzymes near 37 °C) |
| Thermophiles | About 45–80 °C | More rigid, additional stabilizing interactions |
| Hyperthermophiles | Above about 80 °C | Highly stabilized structures, optimum can exceed 90 °C |

Examples include *Thermus aquaticus*, the source of Taq DNA polymerase, which remains active through repeated cycles at about 95 °C and is the basis of the polymerase chain reaction.

**Structural strategies associated with thermostability.** Comparative studies report that thermostable proteins often have more salt bridges and ionic networks, more hydrophobic core packing, shorter loops, more proline in loops, extra disulfide bonds (in some extracellular proteins), and higher oligomerization. Not every thermostable protein uses all of these features, and the relative importance of each differs between protein families. [Inference] The activity–stability trade-off is commonly explained by the idea that psychrophilic enzymes gain catalytic flexibility at the cost of stability, and the reverse for thermophilic enzymes, but the generality of this explanation is debated.

#### Thermodynamic View: Transition State Theory

Activation parameters can be extracted by Eyring analysis. Transition state theory expresses the rate constant as:

$$k = \frac{k_B T}{h}\,e^{-\Delta G^{\ddagger}/(RT)} = \frac{k_B T}{h}\,e^{\Delta S^{\ddagger}/R}\,e^{-\Delta H^{\ddagger}/(RT)}$$

$k_B$ is Boltzmann's constant, $h$ is Planck's constant, and $\Delta G^{\ddagger}$, $\Delta H^{\ddagger}$, and $\Delta S^{\ddagger}$ are the free energy, enthalpy, and entropy of activation. An **Eyring plot** of $\ln(k/T)$ against $1/T$ is linear with slope $-\Delta H^{\ddagger}/R$.

#### Practical Consequences

- Enzyme assays must use a controlled, reported temperature, because a few degrees can change the rate by 10–20% or more.
- Storage is usually at low temperature (4 °C, –20 °C, or –80 °C), often with glycerol, to minimize inactivation.
- Fever, and the optimum of about 37 °C for human enzymes, reflect the narrow range in which enzyme activity and stability are balanced.
- Industrial processes (detergent proteases, starch-processing amylases) use engineered or naturally thermostable enzymes.

### pH Effects

#### Concrete Example

Pepsin, secreted in the stomach, shows maximal activity near pH 2. Trypsin, secreted into the small intestine, is most active near pH 8. Each enzyme works best in the compartment where it normally functions. If trypsin is placed at pH 2 it is inactive. The principle behind this difference is that pH controls the charge state of the groups that carry out catalysis and hold the structure together.

**Representative pH optima.**

| Enzyme | Location or role | Approximate pH optimum |
| --- | --- | --- |
| Pepsin | Stomach | About 1.5–2 |
| Lysosomal acid hydrolases (e.g., acid phosphatase) | Lysosome | About 4.5–5 |
| Salivary α-amylase | Mouth | About 6.5–7 |
| Catalase | Peroxisome (cytosol) | About 7 |
| Chymotrypsin, trypsin | Small intestine | About 7.5–8.5 |
| Alkaline phosphatase | Various tissues | About 9–10 |
| Arginase | Liver | About 9.5–10 |

These values are approximate and vary with the source, assay, substrate, and buffer.

#### Mechanisms by Which pH Affects Enzymes

1. **Ionization of catalytic residues.** Many catalytic mechanisms need a residue to be in a particular protonation state (for example, a general base that must be deprotonated and a general acid that must be protonated).
2. **Ionization of the substrate.** Substrates with ionizable groups may bind only in a specific charge state.
3. **Binding interactions.** Salt bridges and hydrogen bonds between enzyme and substrate depend on charge.
4. **Protein stability.** Extreme pH disrupts electrostatic interactions throughout the protein and can lead to unfolding, usually irreversibly at the extremes.
5. **Cofactor or metal ion binding.** Protonation can affect metal coordination and cofactor binding.

#### The Bell-Shaped pH Profile and the Two-Group Model

Consider an enzyme that needs one group (B) to be **deprotonated** and another group (A) to be **protonated** for activity. The active form is the species with A protonated and B deprotonated. Let $K_{a1}$ be the acid dissociation constant of the group that must be deprotonated (the lower pKa, ionizing as pH rises into the active range), and $K_{a2}$ that of the group that must remain protonated (the higher pKa).

The fraction of enzyme in the active ionization state is:

$$f_{active} = \frac{1}{1 + \dfrac{[\text{H}^+]}{K_{a1}} + \dfrac{K_{a2}}{[\text{H}^+]}}$$

Expressed with pH and pKa:

$$f_{active} = \frac{1}{1 + 10^{\,\text{p}K_{a1}-\text{pH}} + 10^{\,\text{pH}-\text{p}K_{a2}}}$$

The maximum occurs midway between the two pKa values when they are well separated:

$$\text{pH}_{opt} = \frac{\text{p}K_{a1} + \text{p}K_{a2}}{2}$$

**Worked example.** An enzyme with a catalytic carboxylate (pKa₁ = 4.0, must be deprotonated) and a catalytic lysine (pKa₂ = 10.0, must be protonated).

$$\text{pH}_{opt} = \frac{4.0 + 10.0}{2} = 7.0$$

At pH 7:

$$f_{active} = \frac{1}{1 + 10^{4.0-7.0} + 10^{7.0-10.0}} = \frac{1}{1 + 0.001 + 0.001} \approx 0.998$$

At pH 5:

$$f_{active} = \frac{1}{1 + 10^{4.0-5.0} + 10^{5.0-10.0}} = \frac{1}{1 + 0.1 + 0.00001} \approx 0.909$$

At pH 4:

$$f_{active} = \frac{1}{1 + 1 + 10^{-6}} \approx 0.500$$

**Output**

| pH | Fraction active ($f_{active}$) |
| --- | --- |
| 3 | ≈ 0.091 |
| 4 | ≈ 0.50 |
| 5 | ≈ 0.91 |
| 7 | ≈ 0.998 |
| 9 | ≈ 0.91 |
| 10 | ≈ 0.50 |
| 11 | ≈ 0.091 |

The profile is symmetric about pH 7 and half-maximal at each pKa, a quick way to read pKa values from experimental curves.

**Caveat.** The two-group model is a simplification. Real enzymes can have several ionizing groups, and the pKa of each group in the enzyme can differ greatly from the free amino acid value because of the local microenvironment.

#### Effects on Kinetic Parameters

Dissecting how pH changes kinetic constants gives mechanistic information:

- A pH dependence of $k_{cat}$ (or $V_{max}$) reflects ionizations of groups in the **enzyme–substrate complex**.
- A pH dependence of $k_{cat}/K_m$ reflects ionizations of groups in the **free enzyme** or **free substrate**.

Plotting $\log(k_{cat})$ or $\log(k_{cat}/K_m)$ against pH gives a profile with slopes of +1 and –1 on the limbs (the slope changes by one unit each time an essential group ionizes). The pH values where the slope changes (the bends) approximate the pKa values.

**Interpretation of experiments.** [Inference] A measured pKa near 6–7 in such a plot is often assigned to histidine, and a pKa near 4 to a carboxylate, but assigning a group from a number alone is uncertain because of microenvironment shifts. Confirmation requires other evidence, such as chemical modification, site-directed mutagenesis, or structural data.

#### Case Study: Lysozyme

Hen egg-white lysozyme hydrolyzes bacterial cell wall polysaccharide. The pH–activity curve is bell-shaped with an optimum near pH 5. Two catalytic carboxylate residues, Glu35 and Asp52, are involved: Glu35 acts as a general acid (it must be protonated), and Asp52 stabilizes the reaction intermediate (it must be deprotonated). The activity profile therefore matches a two-group model, in which the apparent pKa values of the two residues are shifted by their environments from the values of the free amino acids. This is a classic example of the principle that the local environment tunes pKa.

#### Case Study: Chymotrypsin and the Catalytic Histidine

In chymotrypsin, activity rises with pH, with a midpoint near pH 7, and then levels off, with a decline at higher pH. The rising limb is attributed to deprotonation of His57, which acts as a general base in the catalytic triad (Asp102, His57, Ser195). The decline at high pH is attributed to deprotonation of the amino-terminal group of Ile16, which is needed for the salt bridge with Asp194 that holds the active conformation (see the zymogen activation process for chymotrypsinogen). This example shows that the descending limb of a pH curve can reflect loss of structure rather than a catalytic group.

#### pH and Stability

Stability has its own pH profile. Proteins generally have maximum stability near their isoelectric point range or near the pH of their native environment, and extremes of pH produce net charge, electrostatic repulsion, and unfolding. An enzyme might be active over a narrow pH range yet stable over a wider range. The practical consequence is that an assay's pH optimum may differ from the pH for best storage.

**Isoelectric point (pI).** The pH at which a protein carries no net charge. It is calculated from the pKa values of the ionizable groups and determined experimentally by isoelectric focusing. Proteins tend to be least soluble near their pI, which can contribute to aggregation.

#### Physiological Regulation of pH

The cell and organism maintain pH in each compartment because enzymes are tuned to it.

| Compartment | Approximate pH |
| --- | --- |
| Stomach lumen | 1.5–3.5 |
| Lysosome | 4.5–5 |
| Cytosol | About 7.2 |
| Mitochondrial matrix | About 7.8–8 |
| Blood plasma | 7.35–7.45 |
| Pancreatic secretions / small intestine | About 7.5–8.5 |

Acidosis and alkalosis shift enzyme activity throughout the body because many enzymes have pH optima within a narrow window. Blood buffers (bicarbonate, phosphate, proteins) and respiratory and renal control keep the pH in range.

**Buffer choice in the lab.** A buffer is most effective within about ±1 pH unit of its pKa. Buffers can also interact with enzymes. For example, phosphate can inhibit some kinases and dehydrogenases and precipitate with certain metal ions, while Tris has a pKa that varies noticeably with temperature (about –0.03 pH units per °C), so a Tris buffer adjusted at 25 °C will have a different pH at 37 °C.

### Interaction of Temperature and pH

The two variables are not independent.

- **Buffer pKa depends on temperature.** The pH of a buffer changes with temperature, as the Tris example shows.
- **Water ionization depends on temperature.** The neutral pH of water is 7.0 only near 25 °C and is lower at higher temperatures.
- **Stability limits interact.** The denaturation temperature of a protein usually depends on pH, because the charge state changes the stabilizing interactions. An enzyme can be stable at pH 7 at 50 °C but denature at pH 4 at the same temperature.
- **Ionization enthalpy.** Each ionizable group has an enthalpy of ionization, so its pKa shifts with temperature. Groups with large ionization enthalpies, such as amino groups, shift more than carboxyl groups.

### Experimental Design

#### Determining the Temperature Optimum

1. Prepare identical reaction mixtures in a buffer chosen so its pH stays stable across the temperature range (or adjust the buffer at each temperature).
2. Pre-equilibrate substrate and enzyme separately at each target temperature.
3. Start the reaction by adding enzyme and measure the initial rate (the linear part of the progress curve).
4. Plot initial velocity against temperature. The apex gives the apparent optimum.
5. Separately, **pre-incubate the enzyme** at each temperature without substrate for a fixed time, cool it, and then assay at one standard temperature. This measures stability independently of catalytic speed.

**Checkpoint (design).** Why is step 5 needed? Because the apparent optimum in step 4 mixes together catalysis and denaturation. Step 5 separates the loss of enzyme from the speed of the reaction.

#### Determining the pH Optimum

1. Use overlapping buffers with pKa values spanning the pH range, and keep ionic strength constant to avoid confounding salt effects.
2. Measure initial rates at each pH at saturating substrate (for $V_{max}$ or $k_{cat}$) and at low substrate (for $k_{cat}/K_m$).
3. Plot rate against pH and fit the two-group model equation to estimate pKa values.
4. Test stability by pre-incubating the enzyme at each pH, returning to a standard pH, and assaying.

#### Common Pitfalls

- Using a single time point at high temperature, which mixes initial rate and inactivation.
- Using different buffers at different pH values without confirming that the buffers themselves do not affect activity.
- Failing to correct for temperature-dependent buffer pH.
- Ignoring substrate stability, since many substrates also degrade at extreme temperature or pH.
- Assuming that an optimum determined in vitro equals the intracellular optimum. Cellular conditions (crowding, ionic strength, cofactors, binding partners) can change the observed behavior.

### Denaturation versus Inhibition

| Feature | Denaturation by heat or extreme pH | Reversible inhibition |
| --- | --- | --- |
| Cause | Loss of native structure | Binding of an inhibitor to the enzyme |
| Typical reversibility | Often irreversible | Reversible on removal of the inhibitor |
| Effect on kinetics | Reduces active enzyme concentration (lowers $V_{max}$, $K_m$ unchanged for the remaining active enzyme) | Competitive: raises apparent $K_m$. Noncompetitive: lowers $V_{max}$ |
| Time dependence | Progressive loss during incubation | Usually immediate equilibrium |

Distinguishing the two requires checking whether activity recovers after returning to mild conditions and whether the loss is time-dependent.

### Process Overview

```mermaid
flowchart TD
    A["Change in temperature or pH"] --> B["Effect on catalytic chemistry"]
    A --> C["Effect on protein structure"]
    B --> B1["Temperature: rate constant rises per Arrhenius"]
    B --> B2["pH: ionization state of catalytic groups changes"]
    C --> C1["Temperature: thermal unfolding above Tm"]
    C --> C2["pH: altered charges disrupt salt bridges and folding"]
    B1 --> D["Observed activity"]
    B2 --> D
    C1 --> D
    C2 --> D
    D --> E["Bell-shaped profile with an optimum"]
```

### Summary Table

| Property | Temperature | pH |
| --- | --- | --- |
| Main mechanism of rate change | Higher thermal energy raises $k$ (Arrhenius) | Ionization state of catalytic and binding groups |
| Main mechanism of inactivation | Thermal unfolding and aggregation | Charge disruption, unfolding, and altered binding |
| Characteristic parameter | $T_m$, $Q_{10}$, $E_a$, $t_{1/2}$ | pKa values of essential groups, $\text{pH}_{opt}$ |
| Typical activity curve | Rise then sharp drop | Bell-shaped |
| Quantitative model | Arrhenius, Eyring, Lumry–Eyring | Henderson–Hasselbalch, two-group model |
| Reversibility of extreme effect | Often irreversible at high $T$ | Often irreversible at extreme pH, but sometimes reversible after mild exposure |

### Checkpoints

**Checkpoint 1.** An enzyme-catalyzed reaction has $E_a = 60\ \text{kJ/mol}$. Estimate how the rate changes between 25 °C (298.15 K) and 35 °C (308.15 K).

*Answer:* $\ln(k_2/k_1) = \dfrac{60000}{8.314}\left(\dfrac{1}{298.15}-\dfrac{1}{308.15}\right) = 7217 \times 0.0001088 \approx 0.785$, so $k_2/k_1 \approx 2.19$. The rate increases about 2.2-fold.

**Checkpoint 2.** An enzyme has a half-life of 20 minutes at 60 °C. What fraction of its activity remains after 80 minutes?

*Answer:* 80 minutes is four half-lives, so the fraction is $(1/2)^4 = 1/16 \approx 0.0625$.

**Checkpoint 3.** An enzyme has catalytic groups with pKa values of 5.5 (must be deprotonated) and 9.5 (must be protonated). What is the expected pH optimum?

*Answer:* $\text{pH}_{opt} = (5.5 + 9.5)/2 = 7.5$.

**Checkpoint 4.** Why might an enzyme's activity decline at high pH even though no catalytic residue is deprotonated at that pH?

*Answer:* A residue that stabilizes the active conformation (such as the N-terminus of Ile16 in chymotrypsin) can lose its charge and disrupt a structural salt bridge, so the loss reflects change in structure, not in catalytic chemistry.

**Checkpoint 5.** Why does a Tris buffer adjusted to pH 8.0 at 25 °C give a different pH at 37 °C?

*Answer:* The pKa of Tris decreases as temperature rises (about –0.03 per °C), so the pH falls. At 37 °C the pH would be roughly 0.3–0.4 units lower.

### Key Points

- Temperature and pH both affect catalytic chemistry and protein stability, producing bell-shaped activity profiles.
- Rate increases with temperature by Arrhenius behavior (Q₁₀ often near 2) until thermal denaturation reduces the amount of active enzyme.
- The apparent temperature optimum depends on assay duration, because inactivation is time-dependent.
- Thermal stability is described by $T_m$, and inactivation kinetics by $k_d$ and $t_{1/2}$.
- pH acts through the protonation state of catalytic residues, substrate, and structural groups. Curves can be analyzed with the two-group model to estimate pKa values.
- The pH dependence of $k_{cat}$ reports on the enzyme–substrate complex, and that of $k_{cat}/K_m$ reports on the free enzyme and substrate.
- Temperature and pH interact, so buffer selection and temperature control are essential for reliable measurements.
- Organisms adapt enzyme optima to their environments through sequence and structural changes.

### Related Topics

- Enzyme kinetics: Michaelis–Menten, Lineweaver–Burk, and $k_{cat}/K_m$
- Reversible and irreversible enzyme inhibition
- Acid–base catalysis and catalytic triads
- Protein folding, stability, and chaperones
- Differential scanning calorimetry and thermal shift assays
- Extremophile enzymes and protein engineering for stability
- Buffer systems and physiological pH regulation
- Allosteric and covalent regulation of enzymes