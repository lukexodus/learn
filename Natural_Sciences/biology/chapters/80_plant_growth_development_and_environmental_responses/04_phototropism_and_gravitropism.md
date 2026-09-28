## Phototropism and Gravitropism

### Definitions and Overview

Phototropism is the directional growth response of a plant organ to a unilateral (one-sided) light source. Gravitropism (also called geotropism) is the directional growth response of a plant organ to the gravitational vector. Both are examples of tropisms — growth curvatures driven by differential cell elongation on opposite sides of an organ, distinguishing them from nastic movements (non-directional responses, e.g., turgor-driven movements) and taxes (locomotion toward or away from a stimulus, seen in motile organisms).

**Key Points**

- Positive tropism: growth toward the stimulus (e.g., shoots toward light).
- Negative tropism: growth away from the stimulus (e.g., roots away from light).
- Both phenomena converge mechanistically on asymmetric auxin (indole-3-acetic acid, IAA) distribution across the responding organ.

---

### Phototropism

#### Photoreceptors Involved

Blue light (390–500 nm) is the primary effective wavelength range for phototropic bending. The principal photoreceptors are:

- **Phototropins (phot1, phot2)**: Plasma-membrane-associated Ser/Thr kinases containing two LOV (Light, Oxygen, Voltage) domains that bind flavin mononucleotide (FMN). Blue light absorption induces a conformational change in the LOV domain, activating the kinase domain via autophosphorylation.
  - **phot1**: High-affinity receptor, dominant under low fluence rates.
  - **phot2**: Lower-affinity receptor, contributes under high fluence rates and also mediates chloroplast avoidance movement.
- Cryptochromes (cry1, cry2) modulate phototropic sensitivity but are not the primary phototropic photoreceptors; their main role is in photomorphogenesis and circadian entrainment.

#### Molecular Mechanism: The Cholodny–Went Model

The classical Cholodny–Went model proposes that unilateral light causes lateral redistribution of auxin from the illuminated to the shaded side of the shoot tip, resulting in a higher auxin concentration on the shaded flank, faster cell elongation there, and consequent curvature toward the light.

**Modern molecular elaboration:**

1. Phototropin activation at the illuminated flank triggers phosphorylation of **PIN3** (and related PIN auxin efflux carriers), a component of polar auxin transport located in the plasma membrane of cells surrounding the vascular tissue in the stem or hypocotyl tip.
2. This phosphorylation event relocalizes PIN3 laterally within the cell, redirecting auxin efflux toward the shaded side.
3. Auxin, synthesized primarily in the shoot apex via the **TAA1/YUCCA (indole-3-pyruvate) pathway**, moves basipetally through the polar auxin transport stream but is now asymmetrically channeled to the shaded flank.
4. On the shaded side, elevated auxin binds the **TIR1/AFB** co-receptor complex, promoting ubiquitination and proteasomal degradation of **Aux/IAA repressor proteins**.
5. Degradation of Aux/IAA proteins de-represses **ARF (Auxin Response Factor)** transcription factors, activating expression of genes mediating cell wall loosening (e.g., expansins, **SAUR** genes).
6. Acid growth response: auxin-induced activation of plasma membrane **H⁺-ATPases** pumps protons into the cell wall, lowering apoplastic pH, which activates expansins that loosen cellulose–hemicellulose cross-links, permitting turgor-driven cell elongation.
7. Differential elongation (greater on the shaded side) produces curvature toward the light source.

$$\text{Curvature rate} \propto \Delta[\text{Auxin}]_{\text{shaded} - \text{illuminated}}$$

#### NPH3 and Signal Transduction

**NPH3 (Non-Phototropic Hypocotyl 3)** is a BTB-domain scaffold protein that constitutively associates with phot1. Upon blue-light activation, phot1 phosphorylates NPH3, which is required for downstream signal relay to PIN3 relocalization. Loss-of-function *nph3* mutants are phototropically blind despite normal phot1 expression, underscoring NPH3's essential adaptor role.

#### Fluence-Rate Dependence (Dual Sensitivity)

Phototropic response exhibits a biphasic (first-positive/second-positive) curvature curve:

| Fluence Regime | Dominant Receptor | Response |
| --- | --- | --- |
| Low fluence rate | phot1 | First positive curvature |
| Intermediate | — | Transient reduction ("first negative," organism/species-dependent) [Inference: magnitude and presence vary by species and tissue] |
| High fluence rate | phot1 + phot2 | Second positive curvature |

#### Illustrative Diagram

```mermaid
flowchart LR
    A[Unilateral Blue Light] --> B[phot1/phot2 activation - illuminated flank]
    B --> C[NPH3 phosphorylation]
    C --> D[PIN3 lateral relocalization]
    D --> E[Asymmetric auxin flow to shaded side]
    E --> F[TIR1/AFB - Aux/IAA degradation]
    F --> G[ARF-mediated gene expression: expansins, SAUR]
    G --> H[Differential cell elongation]
    H --> I[Curvature toward light source]
```

**Example**

A dark-grown oat (*Avena sativa*) coleoptile, when illuminated unilaterally, bends toward the light within 30–90 minutes. Excising the coleoptile tip abolishes the response, and re-application of auxin (as in the original Went experiment) restores curvature — direct historical evidence for the Cholodny–Went hypothesis.

---

### Gravitropism

#### Perception: The Statolith Hypothesis

Gravity is sensed via sedimentation of dense, starch-filled **amyloplasts** (called **statoliths** in this context) within specialized cells called **statocytes**.

- **Roots**: Statocytes reside in the **columella cells** of the root cap (central region).
- **Shoots**: Statocytes are located in the **starch sheath** (endodermis-equivalent layer surrounding the vascular bundle).

Upon reorientation (e.g., a plant laid horizontally), statoliths sediment to the new physical "bottom" of the statocyte within seconds to minutes, mechanically or biochemically triggering a signal that ultimately induces lateral auxin redistribution.

[Inference] The precise mechanotransduction link between statolith position and auxin transporter relocalization (whether via direct pressure on the endoplasmic reticulum, mechanosensitive ion channels, or cytoskeletal signaling) remains an active area of research, and multiple partially overlapping models are supported by current evidence.

#### Molecular Mechanism

1. Amyloplast sedimentation in columella cells alters local calcium ion (Ca²⁺) flux and cytoplasmic pH.
2. This triggers relocalization of **PIN3** (and **PIN7**) to the new lower (physically downward-facing) membrane of the columella cell.
3. Auxin is redirected laterally and then transported basipetally (toward the elongation zone) via the epidermal and cortical cell files, using **PIN2** for shootward-directed efflux in the root.
4. In roots, the redistributed auxin accumulates on the lower side of the elongation zone.
5. Because root cells are exquisitely auxin-sensitive, high auxin at the lower side **inhibits** cell elongation there (via a distinct, higher-sensitivity dose-response curve than shoots).
6. The upper side, with relatively less auxin, elongates faster, producing downward curvature (positive gravitropism) in the root.
7. In shoots, the same lateral auxin asymmetry (higher auxin at the bottom) instead **promotes** elongation at the lower flank, since shoot tissue requires higher auxin concentrations for maximal growth stimulation, producing upward curvature (negative gravitropism).

#### The Differential Auxin Sensitivity Principle

This root-versus-shoot divergence is best summarized by the classic auxin dose-response curve:

$$\text{Growth rate} = f([\text{Auxin}])$$

where $f$ is a bell-shaped (shoot) or inhibitory-at-low-concentration (root) function. Roots are inhibited by auxin concentrations that stimulate shoot elongation — the same signal (elevated basal auxin) produces opposite morphological outcomes depending on tissue-specific sensitivity thresholds.

| Organ | Auxin Effect at Elevated Concentration | Net Curvature Direction |
| --- | --- | --- |
| Root | Inhibits elongation | Downward (toward gravity vector) — positive gravitropism |
| Shoot | Promotes elongation | Upward (away from gravity vector) — negative gravitropism |

#### Illustrative Diagram

```mermaid
flowchart TD
    A[Reorientation of organ] --> B[Amyloplast statolith sedimentation in statocytes]
    B --> C[Ca2+ flux and pH change]
    C --> D[PIN3/PIN7 relocalization to lower membrane]
    D --> E[Lateral auxin redistribution - higher on lower side]
    E --> F{Organ type}
    F -->|Root| G[Auxin inhibits elongation on lower side]
    F -->|Shoot| H[Auxin promotes elongation on lower side]
    G --> I[Downward curvature - positive gravitropism]
    H --> J[Upward curvature - negative gravitropism]
```

#### The Root Cap and Central Role

Removal of the root cap (decapping) abolishes gravitropic curvature in roots without eliminating growth itself, confirming that gravity perception (in the columella) is spatially and functionally separable from the response (in the elongation zone) — signal transduction occurs across a distance via auxin transport.

**Example**

A germinating seedling placed horizontally on moist filter paper will, within 2–24 hours (species-dependent), exhibit root curvature downward and shoot (hypocotyl/coleoptile) curvature upward, re-establishing the normal vertical axis — a phenomenon easily demonstrated with clinostat controls (which negate the gravity vector by continuous rotation, preventing statolith sedimentation and abolishing curvature).

---

### Comparative Summary

| Feature | Phototropism | Gravitropism |
| --- | --- | --- |
| Stimulus | Unilateral blue light | Gravitational vector |
| Photoreceptor/Sensor | Phototropin (phot1, phot2) | Amyloplast statoliths |
| Sensing cells | Various (epidermis, phototropin-expressing cells near tip) | Columella cells (root), starch sheath (shoot) |
| Key transporter | PIN3 (light-regulated relocalization) | PIN3/PIN7/PIN2 (gravity-regulated relocalization) |
| Root response to high auxin | N/A (typically not light-directional in same way) | Inhibited elongation |
| Shoot response to high auxin | Reduced elongation on illuminated side | Promoted elongation on lower side |
| Timescale | Minutes to hours | Minutes (perception) to hours (visible curvature) |

---

### Interacting Pathways and Environmental Integration

- **Antagonism and cooperation**: In shoots, gravitropism and phototropism can act synergistically (both promoting upward, light-directed growth) or antagonistically when light and gravity vectors conflict (e.g., a horizontally illuminated but vertically oriented shoot).
- **Ethylene and gravitropism**: Mechanical stress accompanying curvature can transiently elevate ethylene biosynthesis, which in some species modulates the rate but not the directionality of the response. [Inference: species- and condition-dependent]
- **Starch-statolith mutants**: Arabidopsis mutants deficient in starch synthesis (e.g., *pgm1*, phosphoglucomutase-deficient) show markedly reduced but not entirely absent gravitropic response, indicating auxiliary, statolith-independent gravity-sensing mechanisms may exist. [Unverified as a universal mechanism; supports a supplementary rather than sole-pathway role for starch statoliths]

**Conclusion**

Phototropism and gravitropism, though triggered by distinct environmental stimuli and perceived by distinct sensory organelles (phototropins versus statoliths), converge on a shared downstream effector system: asymmetric PIN-mediated auxin transport culminating in differential cell elongation via the TIR1/AFB–Aux/IAA–ARF signaling axis and the acid growth mechanism. The divergence in root versus shoot curvature direction under identical auxin gradients is explained by tissue-specific differences in auxin dose-response sensitivity, illustrating how a single signaling molecule generates organ-appropriate, adaptive growth outcomes.

**Related Topics**

- Auxin biosynthesis (TAA1/YUCCA pathway) and polar auxin transport
- Aux/IAA–ARF signaling and the TIR1/AFB auxin receptor complex
- Acid growth hypothesis and expansin-mediated cell wall loosening
- Thigmotropism and hydrotropism as additional tropic responses
- Statolith sedimentation dynamics and columella cell ultrastructure
- Phytochrome-mediated photomorphogenesis (contrast with phototropin signaling)
- Clinostat and space biology studies of gravitropism (microgravity research)