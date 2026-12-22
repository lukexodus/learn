## Tropisms


### Overview

A **tropism** is a **directional growth response** of a plant organ to a directional environmental stimulus. The organ bends or grows **toward** the stimulus (**positive** tropism) or **away from** it (**negative** tropism). Because plants are rooted, they cannot move to better conditions, so they redirect growth instead: shoots grow toward light, roots grow downward with gravity and toward water and nutrients, and tendrils coil around supports.

The main tropisms are:

| Tropism | Stimulus | Typical response |
| --- | --- | --- |
| **Phototropism** | Directional light (mainly blue) | Shoots bend toward light (positive). Many roots bend away (negative). |
| **Gravitropism** (geotropism) | Gravity | Roots grow down (positive). Shoots grow up (negative). |
| **Thigmotropism** | Touch or contact | Tendrils coil around supports. |
| **Hydrotropism** | Moisture gradient | Roots grow toward higher water availability. |
| **Chemotropism** | Chemical gradient | Pollen tubes grow toward ovules. Roots may grow toward nutrients. |
| **Thermotropism** | Temperature gradient | Reported in some roots and flower organs. |
| **Halotropism** | Salt gradient | Roots grow away from high salt. |
| **Electrotropism / galvanotropism** | Electric field | Reported in some roots [Unverified: physiological relevance is not firmly established]. |

Tropisms differ from **nastic movements** (for example touch-induced leaflet folding in *Mimosa pudica*), which are **non-directional**: the direction of the response is set by the organ's anatomy, not by the direction of the stimulus.

The underlying logic is shared. A **stimulus is perceived**, an **asymmetry is created** across the organ (usually of the hormone **auxin**), and **differential growth** on opposite flanks bends the organ.

### Prerequisite Concepts

We need these ideas first because every later section builds on them.

| Concept | Concise refresher |
| --- | --- |
| Cell elongation | Plant cells grow mainly by taking up water and expanding. The **acid growth** model proposes that auxin activates plasma-membrane H⁺-ATPases, which acidify the cell wall (apoplast). Low pH activates **expansins**, proteins that loosen the wall so the cell can expand. |
| Auxin | A plant hormone, mostly **indole-3-acetic acid (IAA)**. At typical concentrations it promotes elongation in stems and coleoptiles, and **inhibits** elongation in roots (roots are far more sensitive and are inhibited at lower concentrations). |
| Polar auxin transport | Auxin moves cell to cell in a directed way. **PIN-FORMED (PIN)** efflux carriers are positioned at one side of the cell, which sets the direction of flow. **AUX1/LAX** influx carriers and **ABCB** transporters also contribute. |
| Auxin signaling | Auxin binds the receptor **TIR1/AFB**, which targets **Aux/IAA** repressor proteins for degradation, releasing **ARF** transcription factors to regulate genes (for example *SAUR* and *GH3* genes). |
| Photoreceptors | **Phototropins (phot1, phot2)** are blue-light-activated kinases that mediate phototropism. See the separate topic on cryptochromes and phototropins. |
| Statoliths | Dense, starch-filled plastids called **amyloplasts** that sediment under gravity inside specialized cells (**statocytes**). |
| Apical meristem and root cap | The **root cap** covers the root tip and houses gravity-sensing cells (the columella). |
| Cytoskeleton | **Actin filaments** and **microtubules** guide intracellular movement and organization. |
| Differential growth | Unequal growth on two sides of an organ. The faster-growing flank ends up on the **convex (outer)** side of the curve. |

### Concrete Starting Point: Darwin's Coleoptile Experiments

In *The Power of Movement in Plants* (1880), Charles and Francis Darwin studied canary grass (*Phalaris canariensis*) coleoptiles (the protective sheath around the first leaf) bending toward unilateral light.

**Example (classic treatments, qualitative)**

| Treatment | Bends toward light? |
| --- | --- |
| Intact coleoptile | Yes |
| Tip removed | No |
| Tip covered with opaque cap | No |
| Tip covered with transparent cap | Yes |
| Base (below tip) covered with opaque sheath, tip exposed | Yes |

**Output**

The **tip senses the light**, but the **bending occurs lower down** in the elongation zone. So a signal must travel from the tip to the growing region.

Later experiments identified the signal:

| Experimenter (approximate period) | Experiment | Conclusion |
| --- | --- | --- |
| Boysen-Jensen (1910s) | A thin block of **gelatin** inserted between tip and base still allowed bending. A **mica** barrier on the shaded side blocked it. | The signal is a **chemical** that diffuses through gelatin but not mica, and it travels on the **shaded side**. |
| Paál (1919) | Tip placed off-center on a decapitated coleoptile in darkness | Asymmetric placement caused curvature, so the signal promotes growth and is produced by the tip. |
| Went (1928) | Tips placed on **agar blocks**, then the agar blocks were placed off-center on decapitated stumps | Curvature appeared away from the side with the block. The diffusible growth-promoting substance was named **auxin**. |

Went's **oat coleoptile curvature test** became a quantitative bioassay: the angle of curvature is proportional (over a range) to the amount of auxin in the agar block.

### The Cholodny–Went Hypothesis

The **Cholodny–Went hypothesis** (1920s–1930s) proposes that:

1. The stimulus (light or gravity) is perceived in the tip or a specialized tissue.
2. This leads to **lateral redistribution of auxin** across the organ.
3. The side with higher auxin elongates differently from the side with lower auxin. In shoots, higher auxin promotes elongation. In roots, high auxin inhibits elongation.
4. The resulting differential growth curves the organ.

The core idea is well supported. Modern work has refined it: the redistribution is carried out by PIN and other transporters whose positions and activity are regulated by the stimulus, and the full picture also involves other hormones and signals [Established in Arabidopsis and several other species; mechanisms in some species are still debated].

**Key Points**

- Differential growth bends an organ because **one flank grows faster than the other**.
- **Auxin asymmetry** is the central mechanism for phototropism and gravitropism.
- The **same** auxin asymmetry has **opposite effects** in shoots and roots, because the two organs differ in their auxin dose-response curves.

#### Dose–Response Logic: Why Roots and Shoots Bend Oppositely

Auxin promotes growth over a range of concentrations, with an optimum, and inhibits growth at higher concentrations. Roots have this optimum at a much lower concentration than shoots. A concentration that is stimulatory for a stem is inhibitory for a root.

```mermaid
flowchart TD
    A["Organ placed horizontally (gravity)"] --> B["Auxin accumulates on the lower side"]
    B --> C["Shoot: lower side has more auxin, grows faster"]
    B --> D["Root: lower side has more auxin, growth inhibited"]
    C --> E["Upper side grows less: shoot curves upward (negative gravitropism)"]
    D --> F["Upper side grows faster: root curves downward (positive gravitropism)"]
```

**Example (illustrative numbers, relative growth rate)**

Assume the following hypothetical growth responses (100 = untreated control):

| Auxin level | Stem growth | Root growth |
| --- | --- | --- |
| Low | 100 | 130 |
| Moderate | 160 | 90 |
| High | 120 | 40 |

A horizontal organ ends with **moderate** auxin on the upper side and **high** auxin on the lower side.

- **Stem:** upper = 160, lower = 120 under the table above. This would predict the upper side growing faster, which does not match real shoot behavior. This reveals that the table is only suitable for illustrating the shape of dose–response curves. In real stems, the lower side with auxin increased from a **sub-optimal** level moves **toward** the optimum, which raises its growth.
- A cleaner illustration for the shoot: upper = low auxin level (100), lower = moderate auxin level (160). The lower side grows faster, so the stem curves upward.
- **Root:** upper = moderate (90), lower = high (40). The lower side is inhibited more, so the upper side grows faster and the root curves downward.

**Output**

The shoot example shows the essential result: the same lateral auxin shift (more on the lower side) gives **upward** shoot curvature and **downward** root curvature. The numbers are hypothetical and only demonstrate the logic. Real dose–response curves differ by species, organ and zone.

### Phototropism

#### Phenomenon

**Phototropism** is growth in response to the direction of light. Shoots of seedlings usually show **positive phototropism** and many roots show **negative phototropism** (or are insensitive). The most effective wavelengths are **blue light** (about 400–500 nm), with an action spectrum peaking near 370, 450 and 475 nm.

Phototropism also depends on **light intensity**, and there are overlapping response phases:

| Phase | Light | Characteristics |
| --- | --- | --- |
| **First positive curvature** | Low fluence (about $10^{-1}$ to $10^{1}$ µmol m⁻²) | Follows the law of **reciprocity** (response depends on fluence = intensity × time). |
| **Second positive curvature** | Higher, longer exposures | Depends on intensity and time separately. |
| **Negative curvature** (some systems) | Very high fluence | Reduced or reversed bending. |

The fluence values are approximate, and vary with species and tissue, so these numbers are only a rough guide.

#### Photoreceptors

| Receptor | Role |
| --- | --- |
| **phot1** | Primary receptor at low blue-light intensities. Also functions at higher intensities. |
| **phot2** | Contributes mainly at high intensities. |
| **Cryptochromes** | Modulate phototropism, with a mainly indirect role. |
| **Phytochromes** | Modulate sensitivity (for example, red-light pre-treatment alters responsiveness) and also drive some phototropic responses in the fern *Adiantum* via a phytochrome–phototropin chimera called neochrome [Inference, based on phylogenetic analysis]. |

#### Signaling Steps (Arabidopsis Hypocotyl)

1. **Perception.** In unilateral blue light, phot1 (located at the plasma membrane) is activated more on the lit side. Because the tissue is a few cell layers thick and absorbs and scatters light, a **light gradient** forms across the stem.
2. **Phototropin activation.** The LOV domains bind FMN, and light causes an adduct to form that leads to kinase activation and **autophosphorylation**.
3. **Signal transduction.** Phototropin interacts with **NPH3** (NON-PHOTOTROPIC HYPOCOTYL 3), a BTB-domain adaptor protein associated with **CULLIN3-based E3 ligases**, and with the related **RPT2** (ROOT PHOTOTROPISM 2). The phosphorylation state of NPH3 changes with light.
4. **Auxin redistribution.** Phototropin signaling changes the localization and activity of auxin transporters (**PIN3**, **PIN7**, and **ABCB19**), and the activity of AGC kinases such as **PINOID** and the **D6PK** family, which phosphorylate PINs. In the **hypocotyl** (the embryonic stem), more auxin accumulates on the **shaded** side.
5. **Differential growth.** Higher auxin on the shaded side activates auxin signaling, expression of growth-promoting genes (for example *SAUR*s), plasma-membrane H⁺-ATPase activation and cell wall acidification, so shaded-side cells elongate more.
6. **Curvature.** The seedling bends toward the light.
7. **Desensitization.** Phototropin activity and signaling are regulated by dephosphorylation and degradation, so the sensitivity of the system adapts over time. Phytochrome signaling and the antagonistic action of other pathways modulate this.

```mermaid
flowchart LR
    A["Unilateral blue light"] --> B["Light gradient across hypocotyl"]
    B --> C["phot1 (and phot2) activation, strongest on lit side"]
    C --> D["NPH3 / RPT2 / CRL3 signaling"]
    D --> E["PIN3, PIN7, ABCB19 and PINOID/D6PK regulation"]
    E --> F["Auxin accumulates on shaded side"]
    F --> G["Acid growth: H+-ATPase, expansins, SAUR genes"]
    G --> H["Shaded side elongates faster"]
    H --> I["Hypocotyl bends toward light"]
```

#### Roots

Roots of Arabidopsis show **negative phototropism** in blue light, which depends on phot1 and involves auxin transporters such as PIN2 and ABCB proteins. Many species' roots are weakly phototropic or not at all, and the amount of response varies [Established in Arabidopsis; in other species it may differ].

#### Adaptive Value

Bending toward light **increases light capture** by leaves and promotes photosynthesis. In seedlings emerging from soil, phototropism helps position the cotyledons in light after germination.

**Example (phototropism assay, typical protocol, adapt to equipment)**

1. Surface-sterilize Arabidopsis seeds. Sow on 0.5× Murashige and Skoog (MS) agar in square plates.
2. Stratify at 4 °C in darkness for 2–4 days. Induce germination with a few hours of white light.
3. Grow plates **vertically in darkness** for about 2–3 days at about 22 °C to obtain etiolated seedlings.
4. Illuminate from one side with **unilateral blue light**, commonly about 0.1–10 µmol m⁻² s⁻¹ for several hours. Values vary between laboratories.
5. Photograph and measure **curvature angle** with ImageJ. Use at least 20–30 seedlings per genotype.

**Output (qualitative expected pattern)**

| Genotype | Curvature toward blue light |
| --- | --- |
| Wild type | Strong |
| *phot1* | Strongly reduced at low fluence rates, normal at high |
| *phot2* | Close to wild type at low fluence rates |
| *phot1 phot2* | Essentially none |
| *nph3* | Strongly reduced |
| *pin3 pin4 pin7* | Reduced |

### Gravitropism

#### Phenomenon

**Gravitropism** is growth directed by gravity. Primary roots show **positive gravitropism** (grow down), and primary shoots show **negative gravitropism** (grow up). Lateral roots and branches often grow at an angle to gravity, called the **gravitropic setpoint angle** (**plagiogravitropism**). Gravitropism defines the main body axes of a plant after germination.

#### The Four Phases

1. **Perception.** Specialized cells detect the direction of gravity.
2. **Signal transduction.** The physical event is converted into a biochemical signal.
3. **Auxin redistribution.** Auxin is transported laterally.
4. **Differential growth.** The organ curves until it is aligned with gravity (a **tropic response**), then growth continues straight.

#### Perception: The Statolith Hypothesis

- **Roots:** Statocytes are the **columella cells** of the **root cap**. These contain **amyloplasts** (starch-filled statoliths) that sediment toward the lower wall when the root is tilted.
- **Shoots:** Statocytes are the **endodermal cells** surrounding the vascular tissue in hypocotyls and inflorescence stems, also containing amyloplasts.
- **Evidence:** Removing the root cap (or ablating columella cells by laser) reduces gravitropic bending. **Starchless** mutants (for example the Arabidopsis phosphoglucomutase mutant *pgm*) show a **reduced but not abolished** response, which indicates that starch-dependent sedimentation is important and that some starch-independent mechanisms also exist [Established in Arabidopsis; the relative contributions are still debated].
- **Position-sensor model:** Statolith sedimentation, together with the actin cytoskeleton and cellular compartments, informs the cell about its orientation. The statoliths do not simply press on a receptor, but the details of how force or position is converted into a signal are under investigation. An alternative **protoplast pressure** model has also been proposed [Unverified: the mechanism is not settled].

#### Signal Transduction and Auxin Redistribution (Root)

1. After tilting, statoliths sediment in columella cells.
2. Sedimentation is associated with relocalization of the auxin efflux carrier **PIN3** (and PIN7) to the **new lower plasma membrane** of columella cells. Several proteins in the **LAZY/NEGATIVE GRAVITROPIC IN DARK (NGR)** family help to polarize signaling according to the direction of gravity (LAZY proteins are recruited to the lower plasma membrane in response to sedimentation and, in turn, affect PIN3 polarity) [Established in Arabidopsis; details are evolving].
3. Auxin therefore flows toward the **lower flank** of the root cap. The auxin then moves up the root to the elongation zone through the lateral root cap and epidermis via **PIN2** (and **AUX1**).
4. In the elongation zone, **higher auxin on the lower side inhibits growth**, so the upper side grows faster.
5. The root curves **downward**. As the root approaches vertical, the asymmetry decreases and the curvature stops.

Auxin reporters (such as **DR5::GFP**, which marks auxin-responsive transcription, and the ratiometric sensor **DII-VENUS**) show this lower-side asymmetry in the root tip.

Other signals are also involved, including **cytosolic pH changes** and **Ca²⁺**, and hormones such as **cytokinin**, **ethylene** and **brassinosteroids** modulate the response. The causal roles of pH and Ca²⁺ in perception are debated [Unverified].

#### Shoots

In shoots, gravity sensing in the **endodermis** leads to relocalization of auxin transporters (PIN3 and related PINs) toward the lower side. Auxin accumulation on the lower side then **promotes** elongation, so the shoot curves upward. As in roots, LAZY proteins and statolith-related components are involved.

#### Gravitropic Setpoint Angle

Lateral organs maintain an angle relative to gravity through a **balance between gravitropic and anti-gravitropic offset (AGO) components**. Different branch and lateral-root angles result from changing this balance. Developmental stage, light and hormones such as auxin and cytokinin can shift the angle.

**Example (gravitropism assay, typical protocol)**

1. Grow Arabidopsis seedlings vertically on 0.5× MS agar for about 4–5 days in light.
2. Rotate the plate by 90° (the **gravistimulation**), so roots are now horizontal.
3. Photograph at intervals (for example every 30 min for 6–12 h) and measure **root tip angle** relative to the vertical.
4. Plot angle versus time. Wild type typically reaches near-vertical growth again over several hours.

**Output (qualitative expected pattern)**

| Genotype | Root curvature after 90° reorientation |
| --- | --- |
| Wild type | Rapid downward bending |
| *pgm* (starchless) | Slower and reduced |
| *pin2/eir1* | Strongly reduced (agravitropic) |
| *aux1* | Reduced |
| Root cap ablated | Strongly reduced |
| *pin3* | Weak to moderate reduction |

**Example (simple quantification)**

A root tip is initially at 90° from vertical. After 6 hours it is at 20° from vertical.

$$\text{percent of reorientation} = \frac{90 - 20}{90} \times 100 \approx 78\%$$

**Output**

The root has completed about 78% of the realignment after 6 hours. These numbers are hypothetical.

### Thigmotropism (Touch Responses)

**Thigmotropism** is directional growth in response to contact with a solid object. The best-known example is the **coiling of tendrils** around supports.

- A tendril is a modified stem, leaf or leaflet that grows straight until it touches an object.
- **Perception:** Specialized epidermal cells on the contact side detect mechanical stimulation. Mechanosensitive ion channels and Ca²⁺ signaling are implicated in the initial signal [Inference, based on known mechanosensation in plants].
- **Response:** The side opposite the contact (the outer side) grows faster than the contact side, causing the tendril to curl around the object. Once coiled, the free section forms a **spring-like helix** by differential contraction of internal tissues, pulling the plant toward the support. Hormones such as **auxin**, **ethylene** and **jasmonic acid** have been implicated in tendril coiling [Established for some species, for example pea and cucurbits; other details vary].
- **Other thigmotropic examples:** Twining vines (such as morning glory) wind around supports, and roots can bend around obstacles.

**Related but different:** **Thigmomorphogenesis** is a change in overall form after repeated mechanical stress such as wind: shorter and thicker stems. It is **not** a directional bending toward a stimulus, so it is not a tropism in the strict sense.

**Example**

A pea tendril touches a stick on its **right** side.

**Output:** The side that was touched grows slower, and the opposite side grows faster, so the tendril curves **toward the stick** and wraps around it. The response depends on the species and tendril type.

### Hydrotropism

**Hydrotropism** is directional growth toward higher water availability (a **moisture gradient**).

- Roots grow toward wetter regions, even against gravity if the moisture gradient is strong enough.
- **Perception** occurs in the **root cap**, and probably in the cortex of the elongation zone, with the cortex essential for the response in Arabidopsis [Established in Arabidopsis; mechanism of water-gradient sensing remains unclear].
- A key gene in Arabidopsis is ***MIZU-KUSSEI1* (*MIZ1*)**, discovered in a screen for mutants lacking hydrotropism. *miz1* mutants show normal gravitropism but no hydrotropism. **MIZ2** (a GNOM-related ARF-GEF) is also required. **ABA signaling** (SnRK2.2 and related components) is involved in the cortex.
- Unlike gravitropism, hydrotropic bending does not depend on **amyloplast sedimentation** in the same way, and it appears to involve **differential growth driven largely by ABA-related mechanisms rather than by a simple PIN-mediated auxin gradient** [Established for Arabidopsis; the role of auxin is still debated].
- **Interaction with gravity:** The root balances gravitropism and hydrotropism. Under strong moisture gradients, hydrotropism may dominate. Wet-air gradients can be used in agar-based assays.

**Example (hydrotropism assay, concept)**

Place seedlings on agar with a **water-potential gradient** created by adding sorbitol to one part of the plate. Roots curve toward the region with higher water potential (less sorbitol). Wild type shows bending, *miz1* mutants do not.

**Output:** Wild-type roots bend toward the wetter side and *miz1* roots keep growing straight down. Exact setups and gradient strengths vary between laboratories.

### Other Tropisms

| Tropism | Description |
| --- | --- |
| **Chemotropism** | Pollen tubes grow through the style toward the ovule, guided by peptide signals such as **LURE** peptides secreted by synergid cells (identified in *Torenia* and Arabidopsis) and by receptor kinases on the pollen tube. Fungal hyphae and roots also respond to chemical gradients. |
| **Halotropism** | Roots grow away from a salt gradient, with PIN2 and auxin redistribution implicated in Arabidopsis [Established in Arabidopsis; the general relevance is still being tested]. |
| **Thermotropism** | Directional growth in a temperature gradient. Phototropin-dependent root responses to warmth have been reported [Unverified: still an active research area]. |
| **Skototropism** | Growth of some seedlings or vines toward dark objects (for example tropical vines toward tree trunks), an example of a search strategy for finding a host to climb [Inference, based on field and lab observations of a few species]. |
| **Trophotropism / nutrient tropism** | Roots can proliferate and orient toward nutrient-rich patches, though this is often **a change in branching** rather than a classic bending response. |

### Integration of Multiple Tropisms

A plant is exposed to several stimuli at the same time, so organs must weigh them.

- **Light and gravity:** In a horizontal seedling, phototropic and gravitropic signals both act on the hypocotyl. Under low light, gravity can dominate, while under stronger light, the shoot bends toward the light. Both pathways converge on **auxin redistribution** through partially shared PIN proteins.
- **Phytochrome–phototropin interactions:** Red light pre-treatment modulates phototropic sensitivity, and PHYTOCHROME KINASE SUBSTRATE (PKS) proteins link phytochrome and phototropin signaling [Established in Arabidopsis].
- **Hydrotropism versus gravitropism:** Water gradients can override gravity.
- **Hormone cross-talk:** Ethylene, cytokinin, brassinosteroids, gibberellin and ABA influence the strength of the response. For example, ethylene can inhibit growth on one side and affect root curvature.

**Key Points**

- Each tropism has **its own** perception system but most **converge on auxin** (or ABA in hydrotropism) to create growth asymmetry.
- Organs combine signals, and the final direction is a **net outcome** of competing tropisms.

### Cellular Basis of Bending

1. **Auxin signaling** raises the expression of auxin-responsive genes and activates plasma-membrane H⁺-ATPases (partly through SAUR proteins that inhibit PP2C.D phosphatases, which keeps the pumps phosphorylated and active).
2. **Apoplast acidification** loosens the wall through expansins and wall-modifying enzymes.
3. **Turgor-driven expansion** follows. Water uptake into the cell, with the loosened wall, drives elongation.
4. **Microtubule orientation** and **cellulose microfibril patterns** determine the direction of expansion. Cells elongate mainly along the organ's long axis.
5. **Asymmetry** in the rate of elongation on opposite flanks bends the organ.

**Example (geometry of bending)**

A cylindrical stem segment of initial length $L$ and diameter $d$ has its two flanks growing at different rates. If the lit side elongates by a factor $(1+g_1)$ and the shaded side by $(1+g_2)$, with $g_2 > g_1$, the difference in length across the diameter produces a radius of curvature $R$ approximately given by:

$$R \approx \frac{d\,(1+g_1)}{g_2 - g_1}$$

and the curvature is $\kappa = 1/R$.

For $d = 1\ \text{mm}$, $g_1 = 0.05$ and $g_2 = 0.25$:

$$R \approx \frac{1 \times 1.05}{0.20} \approx 5.25\ \text{mm}$$

**Output**

The stem segment bends with a radius of curvature of about 5 mm. The numbers are hypothetical, and the formula is a simple geometric approximation that treats both flanks as arcs of concentric circles.

### Experimental Approaches

| Approach | Purpose |
| --- | --- |
| **Classical coleoptile assays** (agar block, Went test) | Show diffusible auxin and its asymmetry. |
| **Arabidopsis mutant screens** | Identify genes essential for each tropism (for example *nph1* (phot1), *nph3*, *pgm*, *eir1/pin2*, *aux1*, *miz1*, *lazy1*). |
| **Auxin reporters** | **DR5::GUS or DR5::GFP** (auxin-responsive transcription) and **DII-VENUS** (auxin-triggered degradation of a fluorescent sensor) for mapping auxin response. |
| **Live imaging** | Confocal or light-sheet imaging of PIN-GFP fusions, amyloplast movement and growth during gravistimulation. |
| **Clinostat** | A device that rotates plants slowly so gravity acts equally from all sides (it averages out the gravity vector). Used to study gravity-dependent processes. |
| **Microgravity experiments** | Spaceflight and parabolic flights allow tests in near-zero gravity. They show that plants can still orient using light and that gravity influences root growth patterns. |
| **Laser ablation or micro-surgery** | Remove or damage statocytes or the root cap. |
| **Pharmacology** | Auxin transport inhibitors such as **NPA** (naphthylphthalamic acid) and **TIBA** reduce phototropic and gravitropic curvature. |
| **Computational modeling** | Models of PIN polarity and auxin flux have been used to explain lateral auxin gradients [Established as modeling approaches; specific assumptions vary]. |

**Example (interpreting an inhibitor experiment)**

Seedlings are treated with NPA and then gravistimulated.

**Output:** Root and shoot curvature are strongly reduced. This is consistent with a requirement for polar auxin transport in gravitropism. NPA has several effects at higher doses, so conclusions should be supported by genetic evidence.

### Worked Examples

#### Example 1: Predicting a Mutant Phenotype

An Arabidopsis mutant lacks a functional **PIN2** protein. What is expected during root gravistimulation?

**Output:** PIN2 transports auxin from the root tip toward the elongation zone along the epidermis. Without it, the lateral auxin gradient is poorly transmitted to the elongation zone and the root shows a **strongly reduced gravitropic response** (agravitropic roots). Gravity sensing in the columella is still normal.

#### Example 2: Distinguishing Perception from Response

A seedling with normal blue-light-induced growth inhibition (a cryptochrome response) fails to bend toward unilateral blue light.

**Output:** The defect lies in **phototropin signaling** (for example *phot1 phot2* or *nph3*) and not in general blue-light perception, since growth inhibition by cryptochromes is intact.

#### Example 3: Clinostat Logic

A seedling is placed on a clinostat rotating slowly in the dark.

**Output:** Gravity acts equally from all sides over time, so there is **no net gravity direction** and no sustained gravitropic bending. Roots and shoots grow in less predictable directions. This shows the effect of the gravity vector on organ orientation. The details depend on rotation speed.

#### Example 4: Tendril Coiling

A cucumber tendril touches a wire.

**Output:** Cells on the contact side grow slower and those on the opposite side grow faster, so the tendril wraps around the wire. After wrapping, the free part forms a coiled spring that draws the plant closer to its support.

#### Example 5: Hydrotropism versus Gravitropism

A root grows downward in a plate where there is a water-potential gradient pulling toward one side.

**Output:** The root growth direction is a balance between gravity and the moisture gradient. In wild type, a strong gradient can redirect the root toward higher water availability. A *miz1* mutant ignores the gradient and continues to follow gravity.

### Checkpoints

Try answering each before reading the answer.

1. **What is the difference between a tropism and a nastic movement?**

   *Answer:* A tropism's direction depends on the direction of the stimulus. A nastic movement's direction is determined by the organ's structure, regardless of the stimulus direction.
2. **What did Went's agar block experiment show?**

   *Answer:* A diffusible, growth-promoting chemical (auxin) from the tip causes curvature when applied asymmetrically to a decapitated coleoptile.
3. **Why does the same lateral auxin gradient bend roots down and shoots up?**

   *Answer:* High auxin promotes shoot elongation but inhibits root elongation, so the faster-growing side is the lower side in a shoot and the upper side in a root.
4. **Which cells sense gravity in roots, and what moves inside them?**

   *Answer:* Columella cells of the root cap, in which starch-filled amyloplasts sediment.
5. **Which receptor mediates phototropism, and which adaptor proteins are involved?**

   *Answer:* Phototropins (phot1 and phot2), with NPH3 and RPT2 as signaling components.
6. **Which side of the stem accumulates more auxin during phototropism?**

   *Answer:* The shaded side.
7. **How is hydrotropism genetically separable from gravitropism?**

   *Answer:* *miz1* mutants lack hydrotropism but show normal gravitropism.

If any answer felt unclear, return to the prerequisite it depends on: auxin and acid growth for questions 2, 3 and 6, statoliths for question 4, photoreceptors for question 5.

### Common Misconceptions

- **"Tropisms are caused by light or gravity pushing the plant."** The stimulus is **sensed** and converted into a hormonal and cellular signal. The plant actively grows asymmetrically.
- **"Auxin always promotes growth."** Auxin promotes elongation in stems and coleoptiles at typical concentrations, but it **inhibits** root elongation at concentrations that stimulate stems.
- **"Phototropism is caused by the light destroying auxin on the lit side."** Early ideas considered this, but the current model is that light causes **lateral transport** (redistribution) of auxin, not simple destruction [Established in Arabidopsis and other systems].
- **"Gravity is sensed by the whole root."** In roots, the main gravity-sensing cells are in the **root cap columella**.
- **"All tropisms are explained by the Cholodny–Went model."** It describes phototropism and gravitropism well, but hydrotropism and some other tropisms involve other mechanisms, such as ABA signaling.
- **"Tropisms and nastic movements are the same."** The direction of a tropism depends on the stimulus direction, while nastic responses do not.
- **"Plants bend toward light because cells on the lit side shrink."** Bending is mainly due to **faster elongation on the shaded side** rather than shrinkage of the lit side.
- **"Roots always grow straight down."** Roots integrate gravity with water, nutrients, light, touch and obstacles, so growth direction often deviates from vertical.

### Conclusion

Tropisms are directional growth responses that let plants position organs relative to light, gravity, water, touch and chemicals. They share a common logic: a stimulus is perceived by specialized cells or receptors (phototropins, statocytes, mechanosensors), a lateral asymmetry is created (largely of auxin, and in hydrotropism ABA-related signals), and differential cell elongation bends the organ. The opposite responses of roots and shoots to gravity are explained by their different auxin dose-response relationships. Modern genetics, live imaging and modeling have refined the Cholodny–Went hypothesis, revealing roles for PIN and ABCB transporters, LAZY proteins, NPH3, MIZ1 and others, although some perception steps remain debated.

**Key Points**

- A tropism is a **directional** growth response, and its direction depends on the stimulus direction.
- **Auxin redistribution** underlies phototropism and gravitropism (Cholodny–Went hypothesis).
- **Phototropins** sense blue light, and shaded-side auxin accumulation in the hypocotyl bends it toward light.
- **Statoliths** (amyloplasts) in columella and endodermal cells sense gravity.
- Roots and shoots respond **oppositely** to the same auxin gradient because of different dose–response curves.
- Hydrotropism relies on **MIZ1/MIZ2** and ABA signaling in the root cortex, while thigmotropism relies on mechanosensing and hormones such as ethylene, jasmonate and auxin.
- Plants integrate multiple tropisms to determine net growth direction.

**Related Topics**

- Auxin biosynthesis, transport and signaling (PIN, AUX1, TIR1/AFB)
- Cryptochromes and phototropins
- Nastic movements and rapid plant movements (*Mimosa*, Venus flytrap)
- Plant mechanosensing and thigmomorphogenesis
- Abscisic acid signaling and root water-stress responses
- Root system architecture and lateral root gravitropic setpoint angle
- Pollen tube guidance and LURE peptide signaling
- Cell wall loosening, expansins and the acid growth theory
- Plant responses in microgravity (spaceflight biology)
- Ethylene and jasmonate roles in mechanical responses