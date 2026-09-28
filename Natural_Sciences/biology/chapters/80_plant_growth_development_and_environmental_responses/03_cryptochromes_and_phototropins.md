## Cryptochromes and Phototropins

### Overview

Cryptochromes and phototropins are the two principal blue-light photoreceptor families in plants, structurally and mechanistically distinct from both phytochromes and each other. Cryptochromes primarily regulate de-etiolation, circadian entrainment, and flowering time through nuclear signaling and protein-protein interactions, while phototropins are plasma-membrane-associated kinases that direct chloroplast movement, stomatal opening, and phototropic bending. This section documents the structure, photochemistry, and physiological output of each family.

### Cryptochrome Structure and Photochemistry

**Key Points**

- Cryptochromes (cry1, cry2 in Arabidopsis, with a partially distinct cry3 in some species) are flavoproteins structurally related to DNA photolyase enzymes but lacking DNA-repair activity themselves; they retain the photolyase-homology region (PHR) domain that binds the chromophore.
- The chromophore is **flavin adenine dinucleotide (FAD)**, non-covalently bound within the PHR domain; a C-terminal extension (CCT, cryptochrome C-terminal domain) mediates downstream signaling interactions and is intrinsically disordered in the dark-inactive state.
- Blue light absorption drives a photoreduction reaction of the FAD cofactor (involving electron transfer through a conserved tryptophan triad/tetrad), producing a change in redox state that triggers a conformational change, including partial unfolding/ordering of the CCT domain and receptor homo-oligomerization.
- Unlike phytochrome's reversible Pr/Pfr photoconversion, cryptochrome activation is better described as a light-driven redox/conformational switch, with signal deactivation occurring through a combination of dark-state reversion of the flavin redox state and proteolytic turnover of the activated receptor.

### Cryptochrome Signaling Mechanism

**Key Points**

- Activated (blue-light-exposed) cryptochromes undergo homo-oligomerization and directly bind **COP1–SPA complex** components, inhibiting COP1's E3 ubiquitin ligase activity in a manner functionally analogous to phytochrome's inhibition of COP1, despite the distinct photoreceptor structures involved.
- This inhibition allows accumulation of **HY5** and other positive photomorphogenic regulators, driving the same broad transcriptional de-etiolation program described for phytochrome signaling, indicating substantial downstream convergence between the two photoreceptor systems on the COP1/HY5 hub.
- Cryptochromes also physically interact with **PIF4/PIF5** transcription factors in some contexts and participate in circadian clock entrainment by influencing the stability and activity of core clock components.
- **cry2** is notably light-labile (degraded under blue light exposure, particularly under high fluence), while **cry1** is comparatively more stable, giving the two paralogs distinct roles across a range of light intensities — broadly analogous to the phyA/phyB stability distinction, though the two photoreceptor families are not homologous and arrived at this functional pattern independently.

### Cryptochrome Physiological Roles

| Response | Cryptochrome Role |
| --- | --- |
| De-etiolation / hypocotyl growth inhibition | Blue-light-induced COP1 inhibition, HY5 stabilization |
| Circadian clock entrainment | Direct interaction with core clock oscillator components |
| Photoperiodic flowering | cry2 stabilizes CONSTANS (CO) protein, promoting *FT* expression under long days |
| Anthocyanin accumulation | Blue-light-responsive pigment biosynthesis induction |
| Stomatal opening (secondary/modulatory) | Contributes alongside phototropins, generally a smaller effect size |
| Magnetoreception (proposed in some species/systems) | Radical-pair mechanism involving cryptochrome flavin photochemistry [Speculation — magnetoreceptive function is well-supported in some animal cryptochrome systems but remains actively debated and not firmly established for plant cryptochromes specifically] |

### Phototropin Structure and Photochemistry

**Key Points**

- Phototropins (phot1, phot2 in Arabidopsis) are plasma-membrane-localized serine/threonine kinases, structurally distinct from both phytochromes and cryptochromes.
- Each phototropin contains two **LOV (Light, Oxygen, Voltage) domains** (LOV1 and LOV2) in its N-terminal region, each non-covalently binding a **flavin mononucleotide (FMN)** chromophore, followed by a C-terminal serine/threonine kinase domain.
- Blue light absorption by the LOV2 domain (the primary photoactive domain for kinase regulation) drives formation of a transient covalent cysteinyl-flavin adduct, causing a conformational change that displaces an adjacent α-helix (the Jα helix), relieving autoinhibition of the kinase domain and permitting autophosphorylation.
- The adduct is thermally unstable and reverts spontaneously in the dark over a timescale of seconds to minutes (species- and condition-dependent), restoring the autoinhibited kinase state — a self-resetting photocycle distinct from cryptochrome's redox-based mechanism and phytochrome's bistable Pr/Pfr system.

### Phototropin Signaling and Physiological Roles

**Key Points**

- **Phototropism**: Activated phototropin at the plasma membrane on the illuminated side of a stem or coleoptile triggers asymmetric auxin redistribution (partly via effects on PIN-mediated auxin transport), producing differential cell elongation and bending toward the light source; this is the classical basis of the Cholodny-Went hypothesis, later substantially validated and refined with modern molecular auxin-transport evidence.
- **Chloroplast relocation movement**: Under low light, phototropins drive chloroplast accumulation response (movement toward the cell surface to maximize light capture); under high, potentially photodamaging light, they drive chloroplast avoidance response (movement to cell walls parallel to the light direction, minimizing exposure) — a dose-dependent bidirectional response to the same photoreceptor activation.
- **Stomatal opening**: Phototropins in guard cells activate the plasma membrane H⁺-ATPase, driving proton extrusion, hyperpolarization, and subsequent K⁺ influx that increases guard cell turgor and stomatal aperture — phot1 and phot2 act largely redundantly in this response.
- **Leaf flattening and positioning (leaf phototropism)**: Contributes to optimal leaf blade orientation relative to incident light, complementing the shade-avoidance elongation responses driven primarily by phytochrome.
- **phot1** typically dominates responses under low fluence rates, while **phot2** becomes increasingly important at higher fluence rates, with substantial functional redundancy between the two across most response categories — paralleling, but mechanistically independent from, the phyA/phyB fluence-rate specialization pattern.

### Blue-Light Photoreceptor Signal Transduction (Mermaid Diagram)

```mermaid
flowchart TD
    A["Blue light"] --> B["Cryptochrome FAD photoreduction"]
    A --> C["Phototropin LOV2 cysteinyl-flavin adduct formation"]
    B --> D["CCT domain conformational change, oligomerization"]
    D --> E["COP1-SPA inhibition"]
    E --> F["HY5 stabilization"]
    F --> G["De-etiolation, anthocyanin accumulation"]
    B --> H["CONSTANS stabilization (cry2)"]
    H --> I["FT expression, photoperiodic flowering"]
    C --> J["Jα helix displacement, kinase autoinhibition relieved"]
    J --> K["Kinase autophosphorylation"]
    K --> L["Asymmetric auxin redistribution"]
    L --> M["Phototropic bending"]
    K --> N["Chloroplast relocation (accumulation/avoidance)"]
    K --> O["Guard cell H+-ATPase activation"]
    O --> P["Stomatal opening"]
```

### Comparative Photoreceptor Mechanism Table

| Feature | Phytochrome | Cryptochrome | Phototropin |
| --- | --- | --- | --- |
| Chromophore | Phytochromobilin (bilin) | Flavin adenine dinucleotide (FAD) | Flavin mononucleotide (FMN), two LOV domains |
| Light sensed | Red / far-red | Blue / UV-A | Blue |
| Activation mechanism | Reversible Z/E isomerization (Pr/Pfr) | Photoreduction / redox conformational change | Covalent cysteinyl-flavin adduct, thermally reversible |
| Subcellular localization | Cytoplasm, translocates to nucleus upon activation | Nucleus and cytoplasm | Plasma membrane |
| Primary downstream mechanism | Direct PIF binding/degradation; COP1 inhibition | COP1 inhibition; CO stabilization | Intrinsic kinase autophosphorylation |
| Signature physiological output | De-etiolation, shade avoidance, germination, flowering | De-etiolation, circadian entrainment, flowering | Phototropism, chloroplast movement, stomatal opening |

### Photoreceptor Cross-Talk and Integration

**Key Points**

- Cryptochrome and phytochrome signaling converge substantially on the COP1/HY5 regulatory hub, meaning full de-etiolation under natural white light (containing both red and blue wavelengths) reflects combined, partially redundant input from both systems rather than either acting as a sole determinant.
- Phototropin-driven phototropism and phytochrome/cryptochrome-driven de-etiolation are largely independent response categories (kinase-cascade-driven cytoplasmic/membrane signaling versus nuclear transcriptional reprogramming), though both ultimately depend on auxin-related output pathways at some point in their respective mechanisms.
- Physical interactions between phytochrome and cryptochrome proteins (and between cryptochrome and core circadian clock components) have been documented in several systems, supporting a model of extensively interconnected rather than strictly parallel photoreceptor pathways [Inference — the full extent and functional significance of direct physical phytochrome-cryptochrome interaction across tissue types and species remains an active research area].

### Example: Distinguishing Phototropin- from Phytochrome/Cryptochrome-Mediated Responses

**Scenario**: A seedling exposed to unilateral blue light shows normal bending toward the light source (phototropism) but a mutant line under the same conditions fails to bend while still showing normal blue-light-induced hypocotyl growth inhibition (de-etiolation).

**Diagnostic reasoning:**

1. Normal de-etiolation under blue light indicates functional cryptochrome-COP1-HY5 signaling, ruling out a general blue-light-perception defect.
2. Selective loss of phototropic bending with preserved de-etiolation points to a defect specific to the phototropin-driven kinase/auxin-redistribution pathway, since these two blue-light response categories are mechanistically and genetically separable.
3. Candidate loci would include *PHOT1*/*PHOT2* themselves, or downstream auxin-transport machinery specific to the asymmetric redistribution required for bending (e.g., components affecting lateral PIN protein localization), rather than cryptochrome pathway genes.
4. This separability is a standard genetic argument for treating phototropins and cryptochromes as mechanistically distinct blue-light systems despite both responding to the same wavelength range, and is a commonly tested conceptual distinction in photobiology coursework.

**Related Topics**

- Phytochrome structure and the COP1/HY5/PIF signaling hub (see Photomorphogenesis and Phytochromes)
- Auxin transport mechanisms and PIN protein polarity
- Circadian clock architecture and photoperiodic flowering pathways
- Guard cell ion transport and stomatal physiology
- UVR8-mediated UV-B signaling
- Chloroplast biogenesis and photoprotection mechanisms