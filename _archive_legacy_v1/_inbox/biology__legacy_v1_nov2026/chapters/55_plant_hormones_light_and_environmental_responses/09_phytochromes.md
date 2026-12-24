## Phytochromes

### Overview

Phytochromes are red/far-red light photoreceptors, proteins that sense light and convert it into a biochemical signal. They are best characterized in plants, but related proteins occur in bacteria, fungi and algae. Plant phytochromes exist in two interconvertible forms, Pr and Pfr. This lets a plant read the color of the light around it (not just its brightness) and adjust germination, seedling development, shade responses, flowering time and temperature responses.

### Prerequisite Concepts

We need these ideas first because every later section builds on them.

| Concept | Concise refresher |
| --- | --- |
| Photoreceptor | A protein that binds a light-absorbing molecule (a **chromophore**). Light absorption changes the chromophore's shape, which changes the protein's shape and activity. |
| Wavelength and photon | Light comes in packets (photons). Wavelength is measured in nanometers (nm). Red is about 660 nm, far-red about 730 nm, blue about 450 nm. |
| Photon fluence rate | Photons hitting a surface per unit area per unit time, in µmol m⁻² s⁻¹. |
| Photon fluence | Fluence rate × time, in µmol m⁻². Example: 5 µmol m⁻² s⁻¹ for 10 s gives 50 µmol m⁻². |
| Photomorphogenesis | Light-controlled development (short stems, open leaves, green chloroplasts). Its opposite, **skotomorphogenesis**, is dark-grown development (long stems, closed cotyledons, no chlorophyll). A dark-grown seedling is called **etiolated**. |
| Transcription factor | A protein that binds DNA and turns genes on or off. |
| Ubiquitination and the proteasome | Tagging a protein with ubiquitin (done by an **E3 ubiquitin ligase**) marks it for destruction by the proteasome. |
| Plant hormones (auxin, gibberellin, abscisic acid) | Auxin promotes cell elongation. Gibberellin (GA) promotes germination and growth by destabilizing DELLA growth-repressor proteins. Abscisic acid (ABA) promotes seed dormancy. |
| Circadian clock | An internal roughly 24-hour oscillator, entrained (reset) by light. |

### Concrete Starting Point: The Red/Far-Red Reversibility Experiment

In the 1950s, researchers working with light-requiring lettuce seeds (cultivar 'Grand Rapids') gave seeds brief flashes of red (R) or far-red (FR) light and then scored germination.

**Example**

| Light treatment (in order) | Germination |
| --- | --- |
| Darkness only | Low |
| R | High |
| R → FR | Low |
| R → FR → R | High |
| R → FR → R → FR | Low |

**Output (the pattern)**

The last flash decides the result. Red promotes germination and far-red cancels it, no matter how many flashes came before. A single pigment that flips between two states explains this: red pushes it to one state, far-red pushes it back. That pigment was later named **phytochrome**.

### The Core Idea: Two Interconvertible Forms

- **Pr** absorbs red light maximally (about 660–667 nm). It is synthesized in darkness and is generally the inactive form.
- **Pfr** absorbs far-red light maximally (about 730 nm). It is generally the physiologically active form.
- The two forms interconvert:

$$\text{Pr} \underset{\text{far-red}}{\overset{\text{red}}{\rightleftharpoons}} \text{Pfr}$$

- Pfr also slowly reverts to Pr without light (**dark reversion**, also called thermal reversion).
- Both forms absorb some light across the spectrum, including blue, so phytochromes also contribute to blue-light responses.

```mermaid
flowchart LR
    SYN["Synthesis in darkness"] --> PR["Pr (red-absorbing, generally inactive)"]
    PR -->|"Red light, about 660 nm"| PFR["Pfr (far-red-absorbing, generally active)"]
    PFR -->|"Far-red light, about 730 nm"| PR
    PFR -->|"Dark reversion (temperature-dependent)"| PR
    PFR -->|"Degradation (especially phyA)"| DEG["Degraded"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="pt pd">
<title id="pt">Schematic absorption spectra of Pr and Pfr (svg_diagram)</title>
<desc id="pd">Two overlapping curves: Pr peaks near 660 nm and Pfr peaks near 730 nm. Schematic only.</desc>
<text x="320" y="28" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Schematic absorption spectra of Pr and Pfr (svg_diagram)</text>
<line x1="60" y1="300" x2="600" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="120" y1="300" x2="120" y2="306" stroke="currentColor" />
<line x1="240" y1="300" x2="240" y2="306" stroke="currentColor" />
<line x1="360" y1="300" x2="360" y2="306" stroke="currentColor" />
<line x1="480" y1="300" x2="480" y2="306" stroke="currentColor" />
<line x1="600" y1="300" x2="600" y2="306" stroke="currentColor" />
<text x="120" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">400</text>
<text x="240" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">500</text>
<text x="360" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">600</text>
<text x="480" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">700</text>
<text x="600" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">800</text>
<text x="330" y="345" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Wavelength (nm)</text>
<text x="22" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor" transform="rotate(-90 22 180)">Relative absorbance</text>
<line x1="432" y1="80" x2="432" y2="300" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="516" y1="80" x2="516" y2="300" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<path d="M70 292 C80 262 92 255 100 262 C112 272 118 288 140 292 C250 300 330 296 372 280 C402 262 416 108 432 96 C448 108 462 230 490 280 C520 296 560 298 600 299" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<path d="M70 294 C80 270 92 264 100 270 C112 280 120 290 140 294 C230 300 330 298 372 292 C400 286 430 250 456 215 C470 190 482 150 500 135 C508 128 520 122 530 132 C552 160 572 260 600 298" fill="none" stroke="#c53030" stroke-width="2.5" />
<text x="400" y="92" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#2b6cb0">Pr</text>
<text x="548" y="122" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#c53030">Pfr</text>
<text x="432" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~660 nm</text>
<text x="516" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~730 nm</text>
<text x="320" y="368" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only: curve shapes are illustrative, not measured data.</text>
</svg>

#### The Photostationary State

When a population of phytochrome molecules sits in light of a given color, the fraction in the Pfr form settles at a steady value:

$$\varphi = \frac{[\text{Pfr}]}{[\text{Pr}] + [\text{Pfr}]}$$

Let $k_1$ be the effective rate of Pr → Pfr conversion and $k_2$ the effective rate of Pfr → Pr conversion under the given light. Each rate is the sum, over wavelengths, of photon flux times the photoconversion cross-section, which combines how strongly the form absorbs and how efficiently absorption causes conversion:

$$k_1 = \int \sigma_{\text{Pr}}(\lambda)\,N(\lambda)\,d\lambda \qquad k_2 = \int \sigma_{\text{Pfr}}(\lambda)\,N(\lambda)\,d\lambda$$

Here $N(\lambda)$ is the photon flux at wavelength $\lambda$. Starting from the rate balance:

$$\frac{d[\text{Pfr}]}{dt} = k_1[\text{Pr}] - k_2[\text{Pfr}]$$

At steady state this rate is zero, so:

$$\varphi = \frac{k_1}{k_1 + k_2}$$

If all phytochrome starts as Pr (total $P_{tot}$), the approach to steady state is exponential:

$$[\text{Pfr}](t) = \varphi\,P_{tot}\left(1 - e^{-(k_1+k_2)t}\right)$$

**Example (illustrative numbers, arbitrary units)**

| Light | $k_1$ | $k_2$ | $\varphi$ |
| --- | --- | --- | --- |
| Saturating red | 8 | 2 | $8/(8+2) = 0.80$ |
| Saturating far-red | 0.1 | 3.9 | $0.1/4.0 = 0.025$ |

**Output**

With $P_{tot} = 100$ units, red light gives about 80 Pfr at steady state, and far-red leaves about 2.5. The half-time to reach the steady state under red is $\ln 2/(k_1+k_2) = 0.693/10 \approx 0.07$ time units. Real values vary by phytochrome species, wavelength mix and conditions; measurements on isolated phytochromes typically report roughly 80–90% Pfr under saturating red and a few percent under saturating far-red.

### Molecular Architecture

Plant phytochromes are **homodimers**, two identical polypeptides joined together. Each monomer is about 1100–1200 amino acids (about 125 kDa) and has two halves.

| Region | Domains | Role |
| --- | --- | --- |
| N-terminal **photosensory module** | N-terminal extension (NTE), **PAS**, **GAF**, **PHY** domains | Binds the chromophore and senses light. The GAF domain holds the chromophore pocket. |
| C-terminal **output module** | Two PAS repeats (PAS-A, PAS-B), **HKRD** (histidine kinase-related domain) | Dimerization, interaction with signaling partners, nuclear localization and regulation. |

PAS, GAF and PHY are names of conserved protein folds. PAS and GAF are found in many sensor proteins. In bacterial phytochromes the C-terminal region is a true histidine kinase. In plants the HKRD lacks the conserved histidine, and whether plant phytochromes have physiologically meaningful kinase activity remains debated.

#### The Chromophore

- Plant phytochromes use **phytochromobilin (PΦB)**, a linear **tetrapyrrole** (four pyrrole rings, A–D) covalently attached to a conserved cysteine in the GAF domain through a thioether bond.
- Biosynthesis in plastids: heme → biliverdin IXα (heme oxygenase, encoded by *HY1* in Arabidopsis) → phytochromobilin (PΦB synthase, encoded by *HY2*). Mutants in these genes cannot make functional phytochromes of any type.
- The protein alone (apoprotein) is inactive. Attachment of the chromophore produces the holoprotein, which can photoconvert.

#### What Happens at the Atomic Level

1. A photon is absorbed by the chromophore in the Pr state.
2. The double bond between rings C and D (the C15=C16 bond) isomerizes from the **Z** to the **E** configuration, rotating ring D.
3. The chromophore pocket rearranges, and a protein segment of the PHY domain (the "tongue") refolds from a β-hairpin to an α-helix. This was observed in crystal structures of bacterial phytochromes.
4. The change propagates through the dimer to the output module, altering how it binds signaling partners.
5. Far-red light, or dark reversion, drives the reverse isomerization.

### Phytochrome Family and Response Modes

Arabidopsis has five phytochrome genes, *PHYA* to *PHYE*. Rice has three (*PHYA*, *PHYB*, *PHYC*). The PHYA and PHYB lineages are inferred to have diverged by gene duplication in a seed-plant ancestor [Inference, based on phylogenetic reconstruction].

| Class | Members | Stability in light | Main roles |
| --- | --- | --- | --- |
| **Type I (light-labile)** | phyA | Abundant in dark-grown seedlings, rapidly degraded after Pfr formation | Detects very low light and continuous far-red. Drives germination and de-etiolation under deep shade or buried conditions. |
| **Type II (light-stable)** | phyB, phyC, phyD, phyE | Stable in light | phyB is the dominant red-light receptor, and the main sensor of R:FR ratio (shade). phyD and phyE overlap partly with phyB. |

Phytochrome responses fall into three **response modes**, defined by how much light is needed (fluence values are approximate and vary by species and assay):

| Mode | Fluence needed | Reversible by far-red? | Main receptor |
| --- | --- | --- | --- |
| **VLFR** (very low fluence response) | About 0.0001–0.05 µmol m⁻² | No (so little Pfr is formed that far-red cannot meaningfully reverse it) | phyA |
| **LFR** (low fluence response) | About 1–1000 µmol m⁻² | Yes (the classic R/FR reversibility) | phyB (and other type II) |
| **HIR** (high irradiance response) | Prolonged or continuous light, scales with irradiance rather than total fluence | No | phyA (far-red HIR), phyB (red HIR) |

### Signaling Mechanism

#### Step-by-step Core Pathway

1. **Photoconversion.** Red light converts Pr to Pfr.
2. **Nuclear translocation.** Pfr moves into the nucleus. For phyA this requires the helper proteins FHY1 and FHL. In the nucleus, phytochromes form subnuclear aggregates called **photobodies**. Some studies propose that these behave like biomolecular condensates (membraneless droplets of concentrated protein) [Unverified, this is an active research area].
3. **PIFs.** Nuclear Pfr binds **PHYTOCHROME-INTERACTING FACTORS (PIFs)**, a family of basic helix-loop-helix transcription factors (PIF1, PIF3, PIF4, PIF5, PIF7 and others). In darkness PIFs are active and maintain the skotomorphogenic program. Pfr binding leads to PIF phosphorylation (candidate kinases include photoregulatory protein kinases, PPKs), ubiquitination (by CUL3-LRB E3 ligases), proteasomal degradation, and in some cases direct inhibition of PIF DNA binding. Light-induced degradation is clearest for PIF1 and PIF3, while PIF4, PIF5 and PIF7 are regulated by a mix of degradation and inhibition.
4. **COP1/SPA.** Pfr binds **SPA** proteins and inhibits the **COP1/SPA** E3 ubiquitin ligase, which in darkness destroys positive regulators of light responses such as **HY5**. Light therefore stabilizes HY5 and related factors (for example HFR1), which activate photomorphogenic genes. COP1/SPA also contributes to phyA degradation.
5. **Reprogramming.** The combined effect is a large shift in gene expression. In low R:FR or darkness, phytochrome signaling falls and PIFs regain activity.

```mermaid
flowchart TD
    L["Red light"] --> PR["Pr converts to Pfr"]
    PR --> NT["Pfr accumulates in the nucleus (photobodies)"]
    NT --> PIF["Pfr binds PIFs (bHLH transcription factors)"]
    NT --> SPA["Pfr binds SPA, inhibiting the COP1/SPA E3 ligase"]
    PIF --> PD["PIF phosphorylation, ubiquitination (LRB E3), degradation or loss of DNA binding"]
    SPA --> HY5["HY5, HFR1 and other positive regulators stabilized"]
    PD --> GE["Gene expression reprogrammed"]
    HY5 --> GE
    GE --> RESP["Photomorphogenesis: short hypocotyl, open cotyledons, chlorophyll synthesis, germination"]
    FR["Far-red light or shade (low R:FR)"] --> PRb["Pfr converts back to Pr"]
    PRb --> PIFa["PIFs stabilized and active"]
    PIFa --> SAS["Shade avoidance: elongation, hyponasty, early flowering"]
```

**Key Points**

- Light-activated phytochrome works largely by **removing or inhibiting repressors of light responses** (PIFs) and by **protecting activators** (HY5, HFR1) from COP1/SPA.
- Both pathways run in the nucleus, and the same Pfr protein can feed into both.
- Cytoplasmic phytochrome functions have also been reported, but the nuclear pathway is the best characterized.

### Physiological Roles

#### Seed Germination

- Many small-seeded species germinate only in light, a useful cue that the seed is near the soil surface.
- In Arabidopsis, **PIF1** (also called PIL5) represses germination. It raises expression of genes for DELLA proteins and ABA synthesis and lowers expression of GA biosynthesis genes (for example *GA3ox1*). Pfr triggers PIF1 degradation, shifting the hormone balance toward gibberellin, which relieves dormancy.
- phyB mediates the classic red/far-red reversible germination. phyA mediates germination in response to very low light (VLFR).

#### De-etiolation (Seedling Emergence)

A dark-grown seedling has a long hypocotyl (the embryonic stem), a closed apical hook and unexpanded cotyledons. On reaching light, phytochromes (together with blue-light cryptochromes) trigger:

- Inhibition of hypocotyl elongation.
- Cotyledon opening and expansion.
- Chlorophyll biosynthesis and chloroplast development. Without PIF control, dark-grown seedlings accumulate excess protochlorophyllide, which causes photobleaching on first illumination.
- Anthocyanin (pigment) accumulation.

#### Shade Avoidance

Chlorophyll absorbs red and blue light strongly but transmits and reflects far-red. Light under or beside other plants therefore has a lower **R:FR ratio**. R:FR is conventionally defined as photon irradiance in a 10 nm band centered on 660 nm divided by that centered on 730 nm:

$$\text{R:FR} = \frac{E_{655\text{–}665}}{E_{725\text{–}735}}$$

- Open sunlight has an R:FR of about 1.1–1.2. Under dense canopy it can fall to roughly 0.1–0.5.
- Low R:FR lowers Pfr/total phytochrome (φ), which weakens phyB signaling and stabilizes or activates PIF4, PIF5 and PIF7.
- PIFs then increase expression of auxin biosynthesis genes (such as *YUCCA* and *TAA1* genes) and growth-related genes, producing the **shade avoidance syndrome**: elongated stems and petioles, upward leaf movement (**hyponasty**), reduced branching and often earlier flowering.
- Because even neighbors that have not yet shaded a plant reflect far-red, phytochrome gives early warning of competition.

**Example (hypothetical measurements)**

| Environment | R band (655–665 nm) | FR band (725–735 nm) | R:FR |
| --- | --- | --- | --- |
| Open sunlight | 1.20 | 1.04 | $1.20/1.04 \approx 1.15$ |
| Beneath a dense canopy | 0.12 | 0.30 | $0.12/0.30 = 0.40$ |

Units are µmol m⁻² s⁻¹ per 10 nm band. The numbers are illustrative.

**Output**

The canopy site is below a threshold that typically triggers shade avoidance in many species, because its R:FR is well below the open-sun value. Specific threshold values vary by species and are not universal.

#### Photoperiodism and Flowering

- Many plants flower in response to day length. **Short-day plants** (for example cocklebur, soybean) flower when nights are longer than a critical length, while **long-day plants** flower when nights are shorter.
- In **night-break** experiments, a brief red flash in the middle of a long night prevents flowering in short-day plants, and a following far-red flash reverses this. This is the same R/FR reversibility seen in seeds.
- Phytochromes (with cryptochromes) also influence the **circadian clock** and, in Arabidopsis, stabilize the flowering regulator CONSTANS in long days partly by inhibiting COP1/SPA. Flowering time is controlled by the clock and several signals, not by Pfr levels alone.

#### Other Responses

Phytochromes also participate in stomatal development, root growth, leaf senescence, seed maturation, bud dormancy and anthocyanin and flavonoid synthesis. Their relative contributions differ among species.

### Phytochromes as Temperature Sensors

In dark or low light, Pfr reverts to Pr at a rate that rises with temperature. phyB can therefore act as a thermosensor: warmer temperatures reduce the active Pfr pool and release PIF4-dependent growth (**thermomorphogenesis**, for example elongated hypocotyls and petioles). This was established in Arabidopsis; how large the effect is in other species may vary.

### Phytochrome Diversity Beyond Plants

| Group | Examples | Notes |
| --- | --- | --- |
| Cyanobacteria | Cph1 (*Synechocystis*) | First prokaryotic phytochrome identified (1997). Uses phycocyanobilin as chromophore, a histidine kinase output. |
| Bacteria | Bacteriophytochromes (BphP) | Use biliverdin as chromophore, attached in the N-terminal PAS domain. Some ("bathy" phytochromes) have Pfr as the dark-adapted ground state. |
| Fungi | FphA (*Aspergillus*) | Control developmental programs. |
| Algae and plants | Many | Chromophore is typically PΦB or related bilins. |

The photosensory module is structurally conserved across these groups, which is why bacterial phytochromes have been so useful for crystallography.

#### Applications

- **Near-infrared fluorescent proteins** (for example the iRFP series) are engineered from bacteriophytochromes, taking advantage of biliverdin, which is abundant in animal cells.
- **Optogenetics:** red/far-red switchable PhyB–PIF binding has been used to control protein localization and gene expression in yeast and mammalian cells. Because mammalian cells lack PΦB, the chromophore phycocyanobilin must be supplied or its biosynthesis engineered.
- Manipulating phytochrome signaling to modify shade-avoidance responses in crops has been explored, with outcomes that depend on species and field conditions.

### Experimental Approaches

#### Detecting Phytochrome Spectrally

Spectrophotometry of extracts or etiolated tissue after saturating red and then far-red irradiation gives the **difference spectrum**. A dual-wavelength measurement reports total photoreversible phytochrome:

$$\Delta\Delta A = (A_{660} - A_{730})_{\text{after FR}} - (A_{660} - A_{730})_{\text{after R}}$$

$\Delta\Delta A$ is proportional to the amount of photoreversible phytochrome, which is how phytochrome was first detected and purified.

#### Hypocotyl Elongation Assay (Arabidopsis)

**Example (typical protocol; light intensities are starting points to tune for your equipment)**

1. Surface-sterilize seeds and sow on half-strength Murashige and Skoog (0.5× MS) agar plates.
2. Stratify at 4 °C in darkness for 2–4 days to synchronize germination.
3. Expose plates to white light for 1–4 hours to induce germination, then return them to darkness for about 24 hours.
4. Transfer plates to monochromatic LED light (continuous red, continuous far-red, or darkness) at about 22 °C for about 4 days. Starting intensities of roughly 10–20 µmol m⁻² s⁻¹ red and 3–10 µmol m⁻² s⁻¹ far-red are common but vary by lab.
5. Scan plates and measure hypocotyl lengths with ImageJ. Measure at least 20–30 seedlings per genotype per condition.

**Output (qualitative expected pattern)**

| Genotype | Continuous red | Continuous far-red | Dark |
| --- | --- | --- | --- |
| Wild type | Short | Short | Long |
| *phyA* mutant | Short (near wild type) | Long (far-red blind) | Long |
| *phyB* mutant | Longer than wild type | Short | Long |
| *phyA phyB* double | Long | Long | Long |
| *hy1* or *hy2* (chromophore-deficient) | Long | Long | Long |

Magnitudes vary by allele, intensity and conditions. This table shows direction only. Because phyA mediates far-red HIR and phyB is the main red receptor, the *phyA* mutant fails under far-red and the *phyB* mutant is impaired mainly under red.

#### Other Standard Tools

- **Genetics:** *phyA*, *phyB*, *pifq* (quadruple *pif1 pif3 pif4 pif5*) and chromophore mutants.
- **Biochemistry:** Western blots for phyA/phyB abundance, co-immunoprecipitation, and yeast two-hybrid assays that show Pfr-specific binding to PIF3.
- **Light quantification:** a spectroradiometer to measure R:FR and photon fluence rates.
- **Imaging:** fluorescent protein fusions to follow nuclear import and photobody formation.

### Worked Examples

#### Example 1: Predicting a Seed Outcome

A lettuce seed receives R, then FR, then R, then FR, then is placed in darkness.

**Output:** The last flash was far-red, so Pfr is low and germination is low. Pfr also decays slowly in darkness, which does not change the conclusion.

#### Example 2: Interpreting a Shade Experiment

A seedling is grown in white light with extra far-red LEDs added so that R:FR falls from 1.2 to 0.3.

**Output:** Total light intensity barely changes, but φ drops, phyB signaling weakens and PIF4/5/7 become active. The expected result is elongated hypocotyl and petioles and more upright leaves, compared with the same seedling under R:FR 1.2.

#### Example 3: Pr vs Pfr in the Dark

An etiolated seedling that has never seen light contains phytochrome mostly as Pr. After a 1-minute red flash, what happens?

**Output:** A substantial fraction converts to Pfr (low-fluence response). Within the nucleus, Pfr starts to bind PIFs. If the seedling then receives far-red, Pfr drops again and the response is reversed. This works if the red dose is in the LFR range and the far-red follows promptly.

### Checkpoints

Try answering each before reading the answer.

1. **Why does the last flash decide germination in lettuce seeds?**

   *Answer:* R and FR flip phytochrome between Pr and Pfr, and the proportion in Pfr (the active form) at the end determines the response.
2. **What does φ represent, and how is it related to $k_1$ and $k_2$?**

   *Answer:* φ is the Pfr fraction of total phytochrome, equal to $k_1/(k_1+k_2)$ at the photostationary state.
3. **Why is phyA essential in deep shade or buried seedlings?**

   *Answer:* It responds to very low light and to far-red-rich light through VLFR and far-red HIR, conditions in which phyB has little Pfr.
4. **What are two ways active phytochrome weakens PIF signaling?**

   *Answer:* It promotes PIF degradation (through phosphorylation and LRB-mediated ubiquitination) and in some cases inhibits PIF DNA binding.
5. **Predict the hypocotyl of a *hy2* mutant in red light.**

   *Answer:* Long, because without PΦB no functional phytochrome forms.
6. **How can phyB act as a thermometer?**

   *Answer:* Dark reversion of Pfr to Pr speeds up as temperature rises, lowering the active Pfr pool.

If any answer felt shaky, return to the prerequisite it depends on: the Pr/Pfr photocycle for questions 1–3, transcription factors and ubiquitination for question 4, the chromophore for question 5.

### Common Misconceptions

- **"Pfr is always active and Pr is always inactive."** This is a useful simplification for plant phytochromes. Some bacterial phytochromes behave differently, and both forms of plant phytochromes can have signaling roles.
- **"Phytochrome only senses red light."** It senses the balance of red and far-red, and also absorbs blue light.
- **"The far-red reversal works at every fluence."** The reversibility is a feature of the LFR. VLFR and HIR are not far-red reversible.
- **"Phytochromes measure night length by simply timing Pfr decay."** Photoperiod measurement involves the circadian clock and multiple photoreceptors. Dark reversion of Pfr alone is not sufficient to explain it.
- **"All plant phytochromes behave like phyB."** phyA is light-labile and has distinct response modes.

### Conclusion

Phytochromes turn the red/far-red composition of light into a quantitative internal signal. A single protein switches between Pr and Pfr, the Pfr fraction φ reports the light environment, and the nuclear Pfr pool regulates PIFs and COP1/SPA to reprogram gene expression. This one mechanism underlies germination, seedling emergence, shade avoidance, flowering and temperature responses.

**Key Points**

- Phytochromes are dimeric proteins carrying a bilin chromophore (phytochromobilin in plants) that photoconverts between **Pr** (absorbs red) and **Pfr** (absorbs far-red).
- $\varphi = k_1/(k_1+k_2)$ at the photostationary state, and the R:FR ratio sets φ in nature.
- phyA (light-labile) handles very low light and far-red. phyB and other type II phytochromes handle red light and shade.
- Core signaling: nuclear Pfr removes or inhibits PIF repressors and inhibits COP1/SPA, stabilizing HY5.
- Dark reversion makes phyB a temperature sensor as well as a light sensor.

**Related Topics**

- Cryptochromes and phototropins (blue-light photoreceptors)
- Photoperiodism and florigen (FT) signaling
- Circadian clock entrainment
- Gibberellin, ABA and DELLA proteins in germination
- Auxin biosynthesis and transport in shade avoidance
- COP1/SPA and the ubiquitin–proteasome pathway in light signaling
- Thermomorphogenesis and PIF4
- Bacterial phytochrome structure and engineered fluorescent proteins
- Optogenetic tools based on phytochrome–PIF interactions