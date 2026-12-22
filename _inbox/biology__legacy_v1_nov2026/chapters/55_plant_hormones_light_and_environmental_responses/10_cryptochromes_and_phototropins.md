## Cryptochromes and Phototropins


### Overview

Cryptochromes (CRYs) and phototropins (phots) are the two major families of **blue-light photoreceptors** in plants. Both absorb light in the UV-A/blue range (roughly 320–500 nm), but they work in different ways.

- **Cryptochromes** are mainly nuclear regulators of gene expression. They control seedling de-etiolation, flowering time, circadian clock input and growth responses.
- **Phototropins** are plasma-membrane-associated **protein kinases**. They control rapid, positional and movement responses that optimize light capture: phototropism, chloroplast movement, stomatal opening, leaf positioning and leaf flattening.

Both families are blue-light receptors but belong to different protein families, use different chromophores, and signal through different mechanisms. A third group of blue-light receptors, the ZEITLUPE/FKF1/LKP2 family, controls clock and flowering outputs and is outside the scope of this item.

### Prerequisite Concepts

We need these ideas first because the mechanisms below build on them.

| Concept | Concise refresher |
| --- | --- |
| Photoreceptor and chromophore | A photoreceptor is a protein that senses light through a bound light-absorbing molecule (the chromophore). Absorbing a photon changes the chromophore and then the protein. |
| Flavin cofactors | **FAD** (flavin adenine dinucleotide) and **FMN** (flavin mononucleotide) are derivatives of riboflavin (vitamin B2). Their isoalloxazine ring absorbs blue light and can accept or donate electrons. |
| Redox states of flavin | A flavin can exist as oxidized (FAD$_{ox}$), a one-electron-reduced semiquinone radical (FADH$^\bullet$ or FAD$^{\bullet-}$) or a fully reduced form (FADH$^-$). Color and absorbance differ among them. |
| Protein kinase and phosphorylation | A kinase transfers a phosphate from ATP to a serine, threonine or tyrosine residue on a target protein, changing its activity. **Autophosphorylation** means the kinase phosphorylates itself. |
| Transcription factor | A protein that binds DNA and turns genes on or off. |
| Ubiquitination and the proteasome | An **E3 ubiquitin ligase** tags a protein with ubiquitin so the proteasome destroys it. |
| Photomorphogenesis vs. skotomorphogenesis | Light-controlled development (short stem, open leaves, chlorophyll) vs. dark-grown development (elongated stem, closed cotyledons). A dark-grown seedling is **etiolated**. |
| Auxin | A plant hormone that promotes cell elongation. Its uneven distribution across a stem bends the stem toward the side with more auxin. |
| Photon fluence rate | Photons per unit area per unit time, in µmol m⁻² s⁻¹. |
| Circadian clock | An internal oscillator of roughly 24 hours that is reset by light. |

### Concrete Starting Point: Darwin's Canary Grass Coleoptiles

In the 1880s, Charles and Francis Darwin observed that grass seedling shoots (coleoptiles) bend toward a unilateral light source. Covering the tip with an opaque cap prevented bending, while covering only the lower part did not. The tip senses light and a signal travels downward to cause bending.

Later work established that blue light, not red, was the effective wavelength. A key result is the **action spectrum**, the plot of response size against wavelength, which shows three peaks around 370, 450 and 475 nm, with little response beyond about 500 nm. This three-peaked shape matches the absorption of a flavin-type chromophore, which pointed researchers to flavoprotein photoreceptors. Different blue-light responses share similar action spectra, which made it difficult to tell the receptors apart. Mutant analysis in Arabidopsis eventually separated them.

### Family Comparison at a Glance

| Feature | Cryptochromes | Phototropins |
| --- | --- | --- |
| Protein family | Related to DNA photolyases | Serine/threonine kinases with LOV domains |
| Chromophore | FAD (plus possibly a pterin or other antenna cofactor in some members) | FMN (two per protein, one per LOV domain) |
| Light-sensing domain | **PHR** (photolyase homology region) | **LOV1 and LOV2** (Light, Oxygen, Voltage) |
| Output domain | **CCT** (C-terminal extension) | Serine/threonine kinase domain |
| Activity | Signaling by protein–protein interaction, not a kinase in the classic sense | Light-activated kinase (autophosphorylation and substrate phosphorylation) |
| Location | Mainly nucleus (CRY1 also cytoplasm) | Plasma membrane, partly cytosolic after light |
| Arabidopsis genes | *CRY1*, *CRY2* (plus *CRY3* of organelle-targeted DASH type) | *PHOT1*, *PHOT2* |
| Typical responses | De-etiolation, flowering, clock input, stomatal opening, thermo- and shade responses | Phototropism, chloroplast movement, stomatal opening, leaf flattening and positioning |
| Photocycle time scale | Seconds to minutes (activation), minutes to hours (reversal, regulation) | LOV2 adduct decays in tens of seconds to minutes (varies with species and receptor) |

```mermaid
flowchart TD
    B["Blue light (320-500 nm)"] --> C["Cryptochromes (CRY1, CRY2)"]
    B --> P["Phototropins (phot1, phot2)"]
    C --> C1["FAD chromophore in PHR domain"]
    C1 --> C2["Photoactivation, CCT released, oligomerization"]
    C2 --> C3["Inhibit COP1/SPA, bind PIFs and CIB1 transcription factors"]
    C3 --> C4["Gene expression: de-etiolation, flowering, clock"]
    P --> P1["FMN chromophore in LOV1 and LOV2"]
    P1 --> P2["LOV2 cysteinyl adduct, Jalpha helix unfolds"]
    P2 --> P3["Kinase activation, autophosphorylation, substrate phosphorylation"]
    P3 --> P4["Phototropism, chloroplast movement, stomatal opening, leaf flattening"]
```

### Cryptochromes

#### Discovery and Evolutionary Origin

- The Arabidopsis *hy4* mutant, which failed to inhibit hypocotyl elongation in blue light, led to the cloning of *CRY1* in 1993. The name "cryptochrome" came from the "hidden" nature of blue-light responses (sometimes interpreted as referring to cryptogamic plants, such as ferns, algae and fungi, where blue light effects were first noted).
- Cryptochromes share sequence similarity with **DNA photolyases**, flavoproteins that use blue/UV-A light to repair UV-induced DNA damage (pyrimidine dimers). Plant cryptochromes have lost photolyase repair activity and gained a signaling function [Inference, based on sequence and structural comparison among the cryptochrome/photolyase family].
- Animals have cryptochromes too, which act in circadian clocks (Drosophila and mammals) and have been proposed to participate in magnetoreception in some species [Unverified: the mechanism and its generality are still debated].

#### Domain Architecture

| Region | Description |
| --- | --- |
| **PHR domain** (about 500 amino acids) | Binds FAD, and is the photosensory module. |
| **CCT** (C-terminal extension, variable length) | Signaling domain, which stays in a compact, inhibited conformation in darkness and is released upon light. |

#### Photochemistry

Reported mechanisms differ in details, and the following is a widely cited model:

1. In darkness, cryptochrome holds FAD mostly in the **oxidized** state (FAD$_{ox}$).
2. Blue-light absorption by FAD$_{ox}$ triggers **electron transfer along a chain of conserved tryptophan residues** (the "tryptophan triad" or tetrad) from the protein surface to the excited flavin.
3. This produces the flavin **semiquinone radical** (often written FADH$^\bullet$ or FAD$^{\bullet-}$ depending on protonation). This radical form is generally considered the signaling-active state [Inference, supported by spectroscopy but still debated].
4. The conformational change exposes or releases the CCT, enabling new protein interactions.
5. In darkness, the semiquinone is re-oxidized to FAD$_{ox}$, which returns the receptor to the inactive state. Reduction to fully reduced FADH$^-$ has also been observed in vitro, and its role in vivo is debated [Unverified].
6. Whether the radical pair mechanism relevant to magnetoreception applies to plant cryptochromes is unresolved [Speculation].

A simplified photocycle can be written as:

$$\text{FAD}_{ox} \xrightarrow{\text{blue light}} \text{FAD}^{\bullet-}/\text{FADH}^{\bullet} \xrightarrow{\text{dark (reoxidation)}} \text{FAD}_{ox}$$

#### Light-Induced Oligomerization

- **CRY2** forms **homotetramers** (and larger clusters called **photobodies**) in blue light. Oligomerization is required for its function in many models.
- **CRY1** forms homodimers or tetramers under light, depending on conditions.
- **BIC1 and BIC2** (blue-light inhibitors of cryptochromes) bind cryptochromes and block dimerization, providing negative feedback. Their expression is induced by light, so they dampen signaling after prolonged exposure.
- **Photoreceptor phosphorylation:** photoexcited cryptochromes are phosphorylated by kinases, such as PHOTOREGULATORY PROTEIN KINASES (PPKs/MUT9-like kinases). Phosphorylation promotes signaling and subsequent ubiquitin-mediated degradation, particularly of CRY2, which is turned over rapidly in blue light.

#### Signaling Mechanisms

**1. Inhibition of the COP1/SPA ubiquitin ligase**

- In darkness, **COP1** (CONSTITUTIVELY PHOTOMORPHOGENIC 1) with **SPA** (SUPPRESSOR OF PHYA-105) proteins forms an E3 ubiquitin ligase that targets positive regulators of light responses for degradation. Examples are **HY5** (a bZIP transcription factor promoting photomorphogenesis) and **CONSTANS** (CO, a flowering activator).
- Photoactivated cryptochrome binds SPA proteins, disrupting the COP1–SPA interaction and inhibiting the complex. It also reduces COP1 activity through direct contact. HY5 and CO therefore accumulate in light.

**2. Direct regulation of transcription factors**

- Photoexcited CRY2 binds **CIB1** (CRY-interacting basic helix-loop-helix 1) and related CIB proteins in a blue-light-dependent manner, promoting expression of the flowering gene *FT* (FLOWERING LOCUS T).
- Cryptochromes also interact with **PIF** (phytochrome-interacting factor) transcription factors such as PIF4 and PIF5, modulating their activity and thereby influencing growth responses, including those to high temperature and shade.
- Cryptochromes have been reported to interact with regulators of the circadian clock and with proteins involved in hormone signaling (for example, auxin- and brassinosteroid-related factors). Interaction details vary among studies.

#### Physiological Roles

| Response | Main players | Outcome |
| --- | --- | --- |
| **De-etiolation** | CRY1 (dominant in high-intensity blue), CRY2 (low-intensity blue) | Shorter hypocotyl, open cotyledons, anthocyanin accumulation, chlorophyll synthesis |
| **Flowering time** | CRY2 (with CRY1 contributing) | Promotes flowering in long days through CO stabilization and CIB1-dependent *FT* expression |
| **Circadian clock** | CRY1, CRY2 | Light input to the clock (period shortening in blue light, with phytochromes) |
| **Stomatal opening** | CRY1 and CRY2 (alongside phototropins) | Contributes to blue-light-induced opening |
| **Shade and temperature responses** | CRY1, CRY2 | Dampen PIF-driven elongation |
| **Root and other growth** | CRY1, CRY2 | Context-dependent effects |

**Example (qualitative genetic analysis)**

| Genotype | Hypocotyl length in blue light | Flowering in long days |
| --- | --- | --- |
| Wild type | Short | Normal |
| *cry1* | Longer than wild type | Close to normal |
| *cry2* | Close to wild type in bright blue, longer in dim blue | Late |
| *cry1 cry2* | Long | Late |

**Output:** The pattern shows partial redundancy, with CRY1 dominating the high-intensity blue-light hypocotyl response and CRY2 dominating flowering and responses in low light. Magnitudes vary with allele, intensity and growth conditions, so this table shows only the direction.

### Phototropins

#### Discovery

- The Arabidopsis *nph1* (nonphototropic hypocotyl 1) mutant lacked phototropism. NPH1 was later renamed **phototropin 1 (phot1)**.
- Phototropin 1 was identified as a **blue-light-activated autophosphorylating protein** in plasma membrane preparations.
- *PHOT2* (originally *NPL1*) was found by sequence homology. Mutation of both *phot1* and *phot2* eliminates phototropism, chloroplast movement and several other responses.

#### Domain Architecture

| Region | Description |
| --- | --- |
| N-terminal photosensory region | Two **LOV domains**, **LOV1** and **LOV2**, each binding one FMN. Both are PAS-family domains. LOV2 is the main light-regulatory domain for kinase control. |
| **Jα helix** | An amphipathic helix located immediately C-terminal to LOV2, docked against the LOV2 core in darkness. |
| C-terminal kinase domain | A serine/threonine protein kinase of the AGC family. |

LOV domains are named for related sensor proteins that respond to **L**ight, **O**xygen and **V**oltage.

#### Photochemistry of the LOV Domain

1. In darkness, FMN sits in the LOV pocket in its oxidized ground state (absorbing near 450 nm).
2. Blue light excites FMN, which then forms a **covalent adduct (a thioether bond) between the C4a carbon of FMN and the sulfur of a conserved cysteine** in the LOV domain. This takes place through a short-lived triplet state of the flavin. The adduct form no longer absorbs at about 450 nm, so the characteristic absorbance decreases.
3. Adduct formation triggers a **conformational change** that propagates to the Jα helix, which **partially unfolds or detaches** from the LOV2 core.
4. The change relieves the inhibition of the kinase domain by the LOV2–Jα module, so the kinase becomes active.
5. In darkness, the adduct breaks spontaneously and FMN returns to the ground state. The **lifetime of the adduct** differs between receptors and conditions (roughly seconds to minutes for LOV2 in many studies), which sets how quickly the receptor resets [Unverified, since reported values vary by species, construct and temperature].

The reversible reaction can be written as:

$$\text{LOV}_{447}\ (\text{dark}) \underset{\text{dark (thermal)}}{\overset{\text{blue light}}{\rightleftharpoons}} \text{LOV}_{390}\ (\text{adduct})$$

The subscripts refer to approximate absorption maxima (nm).

**Example (kinetics, illustrative numbers)**

If the LOV adduct decays by first-order kinetics with half-life $t_{1/2} = 30$ s, the decay rate constant is:

$$k = \frac{\ln 2}{t_{1/2}} = \frac{0.693}{30\ \text{s}} \approx 0.023\ \text{s}^{-1}$$

The fraction remaining after 90 s is:

$$e^{-kt} = e^{-0.023 \times 90} = e^{-2.07} \approx 0.13$$

**Output:** About 13% of the adduct remains after 90 s. The numbers are illustrative and not measured values for a particular phototropin.

#### Phot1 versus Phot2

| Property | phot1 | phot2 |
| --- | --- | --- |
| Light sensitivity | Functions across a wide intensity range, especially important at **low** blue light | Mainly functions at **high** blue light intensity |
| Phototropism | Primary receptor at low intensity, both contribute at high intensity | Contributes at high intensity |
| Chloroplast **accumulation** (movement toward light, in weak light) | Contributes (with phot2) | Contributes (with phot1) |
| Chloroplast **avoidance** (movement away from light, in strong light) | Little role | **Required** |
| Stomatal opening | Contributes | Contributes |
| Leaf flattening and positioning | Contributes | Contributes |
| Subcellular behavior | Partly released from plasma membrane to cytosol on light exposure | Associates with Golgi and also with the plasma membrane |

#### Signaling Components

Details are still being worked out, and the following are well-supported examples.

- **NPH3 (NON-PHOTOTROPIC HYPOCOTYL 3)** and related **NRL** (NPH3/RPT2-like) proteins are phosphoproteins that bind phot1 and act as adaptors to **CULLIN3-based E3 ubiquitin ligases**. NPH3 is dephosphorylated and, depending on light intensity, can ubiquitinate phot1 itself.
- **RPT2 (ROOT PHOTOTROPISM 2)** is an NPH3-like protein needed for phototropism at high light intensity.
- **PKS (PHYTOCHROME KINASE SUBSTRATE) proteins** (PKS1, PKS2, PKS4) participate in phototropism and leaf positioning.
- **BLUS1** (BLUE LIGHT SIGNALING 1), a protein kinase phosphorylated directly by phototropins, is required for stomatal opening [Established by genetics and in vitro phosphorylation; additional steps are under study].
- **BHP** (BLUS1 kinase-binding partner) and **PPI** (protein phosphatase 1) and related proteins are also implicated in the stomatal pathway.
- **PM H$^+$-ATPase** activation: in guard cells, phototropin signaling leads to phosphorylation of the plasma membrane proton pump, which hyperpolarizes the membrane and drives ion and water uptake.
- **Calcium** changes (cytosolic Ca$^{2+}$ elevation) have been reported in response to blue light and are linked to phototropin signaling in some responses.
- **Auxin transport proteins:** In phototropism, phototropin signaling changes the localization and activity of auxin transporters (for example PIN proteins and ABCB transporters) and auxin-regulated kinases, so that auxin accumulates on the shaded side.

#### Physiological Roles

**1. Phototropism**

Stems bend toward a directional blue light source (positive phototropism), while roots usually bend away (negative phototropism, in many species).

The widely accepted explanation is the **Cholodny–Went hypothesis**, expanded by later work:

1. Phototropins detect a **light gradient** across the stem, with the highest activation on the lit side.
2. Signaling redistributes auxin so that **auxin concentrates on the shaded side**.
3. Cells on the shaded side elongate more than those on the lit side, so the stem curves toward the light.

```mermaid
flowchart LR
    A["Unilateral blue light"] --> B["Phototropin activation gradient (strongest on lit side)"]
    B --> C["NPH3/RPT2 and PKS signaling, change in auxin transporter activity"]
    C --> D["Auxin accumulates on shaded side"]
    D --> E["Greater cell elongation on shaded side"]
    E --> F["Stem bends toward light"]
```

**2. Chloroplast Movement**

| Condition | Response | Receptors | Benefit |
| --- | --- | --- | --- |
| Weak light | **Accumulation response**: chloroplasts gather at the cell faces perpendicular to the light | phot1 and phot2 | Maximizes light absorption |
| Strong light | **Avoidance response**: chloroplasts move to the cell faces parallel to the light | phot2 | Reduces photodamage |

Movement depends on **actin filaments**. A short, specialized form of chloroplast-associated actin (cp-actin) has been described and is required for the movement [Established in Arabidopsis; the extent in other species may vary].

**3. Stomatal Opening**

- Blue light is a strong stimulus for **stomatal opening**, in addition to the role of photosynthesis in guard cells.
- Phototropin signaling in guard cells (through BLUS1) leads to activation of the plasma membrane H$^+$-ATPase, hyperpolarization, uptake of K$^+$ and anions, and water influx, which swells the guard cells and opens the pore.
- Cryptochromes also contribute, and the abscisic acid (ABA) pathway antagonizes opening in water stress.

**4. Leaf Flattening, Positioning and Other Responses**

- Phototropins help orient leaves perpendicular to incident light to improve capture.
- They contribute to **leaf expansion**, and in some contexts to **rapid inhibition of hypocotyl growth** upon exposure to blue light.
- In some plants, phototropins also function in **solar tracking**.
- In the **fern** *Adiantum*, a chimeric receptor called **neochrome** (a phytochrome fused to a phototropin) mediates red- and blue-light phototropism, reportedly acquired by horizontal gene transfer from a hornwort lineage [Inference, based on phylogenetic analysis].

### Integration with Other Photoreceptors

- Cryptochromes, phytochromes and phototropins act **together**. For example, in de-etiolation, phytochromes and cryptochromes both inhibit COP1/SPA and PIF activity, so their effects are partly additive and partly synergistic.
- Phytochromes (red/far-red receptors) and cryptochromes both feed into the **circadian clock**.
- Phototropism is modulated by phytochromes. For example, pre-treatment with red light affects the sensitivity of the phototropic response.
- UV-B light is sensed separately by **UVR8**, and its signaling converges on COP1 and HY5 as well.
- Cross-talk with hormones: Light regulates auxin, gibberellin and brassinosteroid pathways. Cryptochromes and phototropins act on auxin distribution and response, while PIFs integrate several signals.

### Experimental Approaches

#### Phototropism Assay (Arabidopsis Seedlings)

**Example (typical protocol, to be adjusted for equipment)**

1. Sterilize seeds and sow on 0.5× Murashige and Skoog (MS) agar in square plates.
2. Stratify at 4 °C in darkness for 2–4 days.
3. Induce germination with a few hours of white light, then grow vertically in darkness for about 2–3 days at about 22 °C to obtain etiolated seedlings.
4. Illuminate from one side with unilateral blue light (commonly in the range of about 0.1–10 µmol m⁻² s⁻¹ for a few hours; exact values vary between laboratories).
5. Photograph plates and measure the **curvature angle** of hypocotyls with ImageJ for at least 20–30 seedlings per genotype.

**Output (qualitative expected pattern)**

| Genotype | Curvature toward blue light |
| --- | --- |
| Wild type | Strong |
| *phot1* | Reduced at low intensity, near normal at high intensity |
| *phot2* | Near normal at low intensity |
| *phot1 phot2* | Essentially none |
| *nph3* | Strongly reduced |

#### Chloroplast Movement Assay

- Detached leaves are placed under a microscope or measured with a **red-light transmittance** method. Chloroplast accumulation increases the leaf's light absorption and therefore **decreases** transmittance of a weak red measuring beam. Avoidance increases transmittance.
- Weak blue light (about 1–5 µmol m⁻² s⁻¹) induces accumulation. Strong blue light (about 50–100 µmol m⁻² s⁻¹ or more) induces avoidance. These numbers are starting points and vary by species and growth conditions.
- The *phot2* mutant lacks the avoidance response, and the double mutant lacks both.

#### Other Standard Tools

- **Genetics:** *cry1*, *cry2*, *cry1 cry2*, *phot1*, *phot2*, *phot1 phot2*, and *hy5*, *cop1* mutants.
- **Spectroscopy:** UV-visible absorption of purified LOV domains (loss of the 450 nm peak on illumination) and of cryptochrome flavin states.
- **Biochemistry:** In vitro kinase assays with $\gamma$-$^{32}$P-ATP, western blots showing mobility shifts of phot1 upon phosphorylation, and co-immunoprecipitation to test CRY–SPA or CRY2–CIB1 interactions.
- **Imaging:** GFP-tagged receptors to follow CRY2 photobodies and phototropin relocalization.
- **Optogenetics:** The CRY2–CIB1 interaction and CRY2 clustering are widely used in animal and yeast cells to control protein interactions with blue light. Isolated **LOV2–Jα** modules have been engineered to cage peptides and make them light-controllable (for example, the LOVTRAP and iLID tools).

### Worked Examples

#### Example 1: Which Receptor Is Missing?

A mutant seedling shows normal hypocotyl shortening in blue light, but fails to bend toward unilateral blue light.

**Output:** The pattern points to loss of phototropin signaling (for example *phot1 phot2* or *nph3*), because cryptochrome-dependent growth inhibition is intact.

#### Example 2: Mutants and Flowering

A plant has normal phototropism and chloroplast movement but flowers late in long days and has a lengthened hypocotyl under dim blue light.

**Output:** This pattern is consistent with a *cry2* defect, because CRY2 acts in flowering and in low-intensity blue responses. Phototropins are not obviously impaired.

#### Example 3: High-Light Leaf Protection

A plant leaf is exposed to strong blue light, and its chloroplasts normally move to the side walls. A mutant leaf fails to show this and shows more photodamage.

**Output:** The *phot2* gene is the best candidate, because phot2 is required for the avoidance response. Direct testing (for example, with a red-light transmittance assay) would be needed to confirm.

### Checkpoints

Try answering each before reading the answer.

1. **What is the main structural difference between how cryptochromes and phototropins transmit a light signal?**

   *Answer:* Cryptochromes change conformation to release their CCT domain and form complexes (for example with SPA or CIB1) without relying on kinase activity. Phototropins are kinases whose LOV2–Jα module unlocks a kinase domain.
2. **Which chromophore does each family use?**

   *Answer:* Cryptochromes use FAD, and phototropins use FMN.
3. **What happens to the LOV domain after photon absorption?**

   *Answer:* A covalent bond forms between FMN (C4a) and a conserved cysteine, causing a conformational change that unfolds the Jα helix. It reverses in the dark.
4. **Why do cryptochromes stabilize HY5 and CONSTANS?**

   *Answer:* Photoactivated cryptochromes inhibit the COP1/SPA E3 ligase, which otherwise tags these proteins for degradation.
5. **A leaf is placed in strong blue light. Which receptor drives chloroplast avoidance?**

   *Answer:* phot2.
6. **How does the Cholodny–Went model explain bending toward light?**

   *Answer:* Phototropin signaling causes auxin to accumulate on the shaded side, where cells elongate more.

If any answer felt unclear, return to the prerequisites: flavin chemistry for questions 2–3, ubiquitination for question 4, and auxin for question 6.

### Common Misconceptions

- **"Cryptochromes and phototropins are the same thing because both respond to blue light."** They are structurally and functionally distinct. One is a photolyase-related signaling protein, the other a kinase with LOV domains.
- **"Phototropins only control phototropism."** They also control chloroplast movement, stomatal opening, leaf positioning and others.
- **"Cryptochromes work by phosphorylating targets."** Cryptochromes act largely by binding partners and changing their stability or activity. They are themselves phosphorylated by other kinases, and whether they have intrinsic kinase activity in vivo is not established.
- **"Blue light is sensed only by cryptochromes and phototropins."** Phytochromes also absorb some blue light, the ZTL/FKF1/LKP2 family also senses blue light, and UVR8 senses UV-B.
- **"A photocycle is the same as a light response."** The photocycle is the receptor's own reversible chemistry. The response is the downstream physiology, which may last far longer than the photocycle.

### Conclusion

Plants use two complementary blue-light receptor families. **Cryptochromes** use an FAD chromophore and act mainly in the nucleus. They inhibit COP1/SPA and regulate transcription factors, thereby controlling de-etiolation, flowering and the clock. **Phototropins** use FMN in LOV domains to switch on a membrane-associated kinase, which controls movement and positioning responses: phototropism, chloroplast relocation, stomatal opening and leaf orientation. Together with phytochromes and UVR8, they let plants measure the quality, quantity and direction of light.

**Key Points**

- Cryptochromes are photolyase-related flavoproteins (FAD) that signal through light-dependent oligomerization and protein–protein interaction.
- Phototropins are LOV-domain serine/threonine kinases (FMN) that signal through a Jα-helix-controlled kinase switch.
- CRY1 and CRY2 differ in light-intensity ranges, and phot1 and phot2 differ in sensitivity, with phot2 required for chloroplast avoidance.
- Cryptochromes inhibit COP1/SPA, which stabilizes HY5 and CO.
- Phototropin signaling redirects auxin in phototropism and activates the H$^+$-ATPase in guard cells.
- Photoreceptor signaling is integrated with phytochrome, UVR8 and hormone pathways.

**Related Topics**

- Phytochromes and red/far-red signaling
- UVR8 and UV-B perception
- ZEITLUPE, FKF1 and LKP2 blue-light F-box proteins
- Circadian clock entrainment
- Photoperiodism and FT/florigen signaling
- Auxin transport and the Cholodny–Went model
- Guard cell signaling and ABA in stomatal regulation
- COP1/SPA and the ubiquitin–proteasome pathway
- Optogenetic tools from LOV domains and CRY2
- Animal cryptochromes, circadian clocks and magnetoreception