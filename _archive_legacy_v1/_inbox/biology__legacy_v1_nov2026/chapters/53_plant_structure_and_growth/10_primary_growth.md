## Primary Growth


### Overview

**Primary growth** is the increase in length of plant organs (roots and shoots) produced by the activity of **apical meristems**, followed by cell expansion and differentiation. It builds the **primary plant body**: the primary tissues of roots, stems, and leaves. In contrast, **secondary growth** increases girth through the vascular cambium and cork cambium (lateral meristems).

**Key Points**

- Primary growth occurs at the root apical meristem (RAM) and shoot apical meristem (SAM).
- It proceeds through three overlapping processes: **cell division**, **cell expansion (elongation)**, and **differentiation (maturation)**.
- Three primary meristems (protoderm, ground meristem, procambium) arise from the apical meristem and give rise to the three tissue systems: dermal, ground, and vascular.
- Primary growth is open-ended (indeterminate) in most plants, because meristem stem cells are maintained throughout the life of the organ.
- Details vary with species, organ, and environment, so the patterns below are typical rather than universal.

### Meristems: Classification

| Meristem type | Location | Product | Growth type |
| --- | --- | --- | --- |
| Apical meristem | Tips of roots and shoots | Primary tissues; length increase | Primary |
| Primary meristems | Just behind apical meristems | Protoderm, ground meristem, procambium | Primary |
| Intercalary meristem | Base of internodes or leaf blades (e.g., grasses) | Localized elongation; regrowth after grazing | Primary |
| Lateral meristem | Vascular cambium, cork cambium | Secondary tissues; girth increase | Secondary |

**Meristem Cell Characteristics**

- Small, isodiametric cells with dense cytoplasm and thin primary walls.
- Small vacuoles (or none), large nuclei relative to cell volume, and few plastids in an undifferentiated state (proplastids).
- High rate of division, with some daughter cells retained as **initials** (stem cells) and others committed to differentiation as **derivatives**.

### Plant Body Organization: Tissue Systems from Primary Meristems

| Primary meristem | Tissue system | Mature tissues |
| --- | --- | --- |
| Protoderm | Dermal | Epidermis (cuticle, stomata, trichomes, root hairs) |
| Ground meristem | Ground | Parenchyma, collenchyma, sclerenchyma; cortex, pith; mesophyll |
| Procambium | Vascular | Primary xylem, primary phloem (and cambium in many eudicots) |

```mermaid
flowchart TD
    A["Apical meristem (initials)"] --> B["Protoderm"]
    A --> C["Ground meristem"]
    A --> D["Procambium"]
    B --> E["Epidermis"]
    C --> F["Cortex, pith, mesophyll"]
    D --> G["Primary xylem and phloem"]
```

### The Three Zones of Primary Growth

Both roots and shoots show a gradient from the tip backward: **division → elongation → maturation**. These zones overlap and merge gradually, and zone boundaries are approximate.

| Zone | Main activity | Cell features |
| --- | --- | --- |
| Zone of cell division | Mitosis; cell number increases | Small, dense, thin-walled cells |
| Zone of elongation | Water uptake and wall loosening; length increases | Large central vacuoles develop; cells lengthen several-fold |
| Zone of differentiation (maturation) | Cells acquire specialized structure | Xylem, phloem, root hairs, and cuticle develop |

**Cell Expansion Mechanism**

- Turgor pressure provides the driving force, and the cell wall controls the direction and rate of expansion.
- **Acid growth hypothesis:** auxin stimulates plasma-membrane H⁺-ATPases, which acidify the apoplast. Low pH activates **expansins**, which loosen the cellulose–hemicellulose network, allowing the wall to yield to turgor.
- **Cellulose microfibril orientation** (guided by cortical microtubules) determines expansion direction. Microfibrils oriented transversely restrict radial expansion and promote elongation.

A common biophysical description is the Lockhart equation for relative volumetric growth rate:

$$\frac{1}{V}\frac{dV}{dt} = \phi\,(P - Y)$$

where $V$ is cell volume, $\phi$ is wall extensibility, $P$ is turgor pressure, and $Y$ is the yield threshold pressure below which the wall does not expand irreversibly. Growth occurs only when $P > Y$.

### Primary Growth of the Root

**Root Apical Meristem and Root Cap**

- The **root cap** covers the apical meristem, protects it during penetration through soil, and secretes mucilage that lubricates passage.
- The **quiescent center (QC)** is a group of slowly dividing cells at the center of the RAM that maintains the surrounding stem cell initials and acts as a reservoir.
- Initials surrounding the QC give rise to the root cap (columella and lateral root cap), epidermis, cortex, endodermis, pericycle, and vascular tissue.
- In *Arabidopsis*, the QC and surrounding initials form a **stem cell niche**, in which the transcription factor WOX5 is expressed in the QC and PLETHORA (PLT) proteins form a gradient that supports meristem maintenance.

**Root Zones**

```mermaid
flowchart TB
    A["Root cap"] --> B["Zone of cell division (apical meristem)"]
    B --> C["Zone of elongation"]
    C --> D["Zone of differentiation / maturation (root hairs)"]
    D --> E["Mature root: lateral roots arise from pericycle"]
```

**Primary Root Tissues (Cross-Section)**

| Region | Tissue | Notes |
| --- | --- | --- |
| Epidermis | Single layer; root hairs | Root hairs are tubular extensions of epidermal cells that increase absorptive surface |
| Cortex | Parenchyma | Storage; apoplastic and symplastic transport toward the stele |
| Endodermis | Single layer with **Casparian strip** | Suberin and lignin band in radial and transverse walls forces water and solutes through the plasma membrane (selective filtering) |
| Pericycle | One or more cell layers | Retains meristematic potential; origin of lateral roots and (in many species) part of the vascular cambium and cork cambium |
| Vascular cylinder (stele) | Xylem and phloem | **Exarch** xylem: protoxylem toward the periphery, metaxylem toward the center |

- In many eudicots, xylem forms a star-shaped (**actinostele**) core, with phloem patches between the arms.
- In many monocots, the stele surrounds a central **pith**, and xylem and phloem alternate around it (a **polyarch** arrangement).
- Eudicot roots are commonly diarch to hexarch, while monocot roots can have many xylem poles.

**Lateral Root Formation**

- Lateral roots arise **endogenously** from pericycle cells (together with endodermis in some species) opposite xylem poles.
- Local auxin maxima specify founder cells, and the new primordium grows through the cortex and epidermis, aided by cell-wall remodeling in overlying tissues.
- They connect vascularly to the parent root, and the pattern of lateral roots depends on environmental signals such as nutrient and water availability.

### Primary Growth of the Shoot

**Shoot Apical Meristem Organization**

- The SAM is a dome of cells at the shoot tip flanked by leaf primordia.
- It is organized into **layers** (tunica–corpus in many angiosperms: L1 and L2 divide anticlinally, forming the tunica, and L3, the corpus, divides in several planes) and into **functional zones**: a **central zone** (stem cells), **peripheral zone** (organ initiation), and **rib zone** (pith formation).
- **Maintenance of stem cells** involves a negative-feedback loop: the **WUSCHEL (WUS)** homeodomain protein, expressed in the organizing center, promotes stem cell identity and induces **CLAVATA3 (CLV3)**, a peptide perceived by the CLV1/CLV2 receptors that in turn restricts WUS expression.
- **KNOX genes** (e.g., *STM*, *KNAT1*) help maintain meristem identity, and their downregulation marks sites of leaf initiation.

**Organogenesis and Phyllotaxis**

- Leaf primordia form at sites of local **auxin maxima** created by PIN1 auxin efflux carriers.
- Successive primordia are inhibited from forming too close to existing ones (inhibitory fields), producing regular arrangements such as the spiral pattern with a divergence angle near the golden angle:

$$\theta = 360^\circ\left(1-\frac{1}{\varphi}\right)\approx 137.5^\circ, \qquad \varphi=\frac{1+\sqrt{5}}{2}$$

- **Plastochron** is the time interval between the initiation of successive leaf primordia.

**Stem Elongation**

- The **node** (leaf attachment point) and **internode** are formed as the shoot grows.
- Internode elongation occurs mainly by cell expansion (and division) in subapical regions, and is promoted by **gibberellins**, **auxin**, and brassinosteroids.
- Intercalary meristems at internode bases enable rapid elongation in grasses and some other species.

**Primary Stem Tissues**

- Epidermis, cortex, vascular bundles (collateral), and pith, derived from protoderm, ground meristem, and procambium respectively.
- Eudicot stems usually show a ring of vascular bundles, while monocot stems show scattered bundles. Procambium differentiates **endarch** xylem in stems (protoxylem toward the pith).

**Axillary Buds and Branching**

- Axillary meristems form in leaf axils and can develop into branches or remain dormant.
- **Apical dominance:** auxin from the shoot tip suppresses outgrowth of axillary buds, partly by promoting strigolactone synthesis and restricting cytokinin supply to buds. Cytokinins promote bud outgrowth, and strigolactones inhibit it. Details of the model are still debated [Inference: the relative contribution of auxin transport versus sugar signaling varies among species].

### Primary Growth of the Leaf

- Leaves develop from primordia: **marginal** and **plate meristems** (and adaxial/abaxial polarity) shape the blade, as in leaf anatomy of dicots.
- Growth transitions from **cell division** (early) to **cell expansion** (later), with a basipetal wave of maturation (tip maturing first) in many leaves.
- Grass leaves use an **intercalary meristem** at the blade base, so older cells lie toward the tip.
- Final leaf size depends on both cell number and cell size, with compensation mechanisms operating in some species.

### Differentiation of Vascular Tissue

**Procambium and Vascular Patterning**

- Auxin flow canalization through cells promotes strand formation, and procambial strands link new leaf primordia to existing vasculature.
- **Cytokinin**, **brassinosteroids**, and peptide ligands (e.g., the TDIF/PXY pathway) regulate vascular cell division and organization.

**Xylem Differentiation**

- Tracheary elements undergo secondary wall deposition (patterns: annular, helical, scalariform, reticulate, pitted) followed by programmed cell death (PCD) that clears the cell contents.
- **VND/NST** NAC-domain transcription factors act as master switches for secondary wall formation.
- **Protoxylem** forms in elongating regions with annular or helical thickenings, which stretch with the organ. **Metaxylem** forms after elongation is complete, with pitted or reticulate walls and greater conductive capacity.

**Phloem Differentiation**

- Sieve tube elements lose their nucleus and most organelles, forming sieve plates, and rely on companion cells for metabolic support.
- **Protophloem** matures early and is often crushed as the organ elongates, while **metaphloem** matures later.

### Hormonal Regulation of Primary Growth

| Hormone | Principal effects on primary growth |
| --- | --- |
| Auxin | Cell elongation (acid growth), organ initiation, vascular differentiation, apical dominance; root effects are concentration-dependent (high concentrations inhibit root elongation) |
| Cytokinin | Promotes cell division, bud outgrowth; counteracts auxin in shoot/root balance |
| Gibberellin | Promotes internode elongation via degradation of DELLA growth repressors |
| Brassinosteroids | Promote cell elongation and division; vascular differentiation |
| Ethylene | Inhibits elongation, promotes radial swelling; mediates the seedling triple response |
| Abscisic acid | Generally inhibits growth under stress; promotes dormancy |
| Strigolactones | Inhibit axillary bud outgrowth; influence root architecture |

Hormone effects depend on tissue, concentration, and interaction with other hormones and with environmental signals, so the table summarizes typical roles rather than absolute rules.

### Environmental Influences

- **Light:** perceived by phytochromes, cryptochromes, and phototropins. Dark-grown seedlings show **etiolation** (long, pale hypocotyls, unexpanded cotyledons, apical hook), while light triggers **de-etiolation** (**photomorphogenesis**).
- **Gravity:** the root cap's columella cells contain **statoliths** (starch-filled amyloplasts) that sediment and redirect auxin flow, producing **gravitropism**.
- **Phototropism:** phototropins detect blue light, and lateral auxin redistribution produces differential growth bending toward light.
- **Water and nutrients:** drought and nutrient deficiency alter root-to-shoot ratio and root architecture.
- **Temperature:** influences meristem activity and growth rates, and some species require a cold period (**vernalization**) for later developmental transitions.
- **Touch (thigmomorphogenesis):** mechanical stimulation can reduce elongation and increase stem thickness.

### Seedling Development and Early Primary Growth

**Seed Germination to Seedling**

1. Imbibition of water reactivates metabolism.
2. The **radicle** emerges first and establishes the primary root.
3. The shoot emerges as a **hypocotyl** (epigeal germination, with cotyledons lifted above ground) or as an **epicotyl** (hypogeal germination, with cotyledons remaining below ground).
4. The **plumule** (embryonic shoot) develops into the first true leaves.

**Eudicot Versus Monocot Seedling Protection**

- Eudicot seedlings often form an **apical hook** that protects the shoot tip as it pushes through soil.
- Grass seedlings emerge protected by a **coleoptile** (shoot sheath) and **coleorhiza** (root sheath).

### Growth Measurement

**Relative Growth Rate (RGR)**

For a quantity such as length or mass $W$:

$$\text{RGR} = \frac{1}{W}\frac{dW}{dt} = \frac{\ln W_2 - \ln W_1}{t_2 - t_1}$$

**Example: Root Elongation and RGR**

```python
import math

days = [0, 1, 2, 3, 4]
length_mm = [10.0, 14.0, 19.0, 26.0, 36.0]  # primary root length

for i in range(1, len(days)):
    dt = days[i] - days[i-1]
    rgr = (math.log(length_mm[i]) - math.log(length_mm[i-1])) / dt
    rate = (length_mm[i] - length_mm[i-1]) / dt
    print(f"Day {days[i-1]}->{days[i]}: absolute rate={rate:.1f} mm/day, RGR={rgr:.3f} per day")
```

**Output**

```plaintext
Day 0->1: absolute rate=4.0 mm/day, RGR=0.336 per day
Day 1->2: absolute rate=5.0 mm/day, RGR=0.305 per day
Day 2->3: absolute rate=7.0 mm/day, RGR=0.314 per day
Day 3->4: absolute rate=10.0 mm/day, RGR=0.325 per day
```

The absolute growth rate increases each day, while the RGR remains roughly constant (near 0.3 per day), consistent with approximately exponential growth over this short interval. Real roots eventually deviate from this pattern as resources and developmental programs change.

**Marking Experiments**

- **Ink-mark method:** draw equally spaced marks (e.g., every 1 mm) on a young root and measure their separation after 24 hours. Marks within the elongation zone spread apart, while marks in the division and maturation zones remain nearly unchanged. This visualizes the region of expansion.
- **Cell-length profile:** measure cell lengths along the root axis in a stained longitudinal section to identify transition points between zones.

### Laboratory Methods

**Root Tip Mitosis Squash**

1. Germinate onion or garlic bulbs (or seeds) in water until roots reach 1–2 cm.
2. Cut the terminal 2–3 mm and fix (e.g., in ethanol–acetic acid).
3. Hydrolyze gently (e.g., in warm dilute HCl) to soften the middle lamella.
4. Stain with acetocarmine, acetoorcein, or toluidine blue.
5. Squash under a coverslip and observe the mitotic stages. Compute a **mitotic index**:

$$\text{Mitotic index} = \frac{\text{cells in mitosis}}{\text{total cells counted}} \times 100$$

**Longitudinal Section of Shoot Tip**

- Section the shoot tip of *Coleus* or *Hydrilla*, stain with safranin and fast green, and observe the dome-shaped apical meristem flanked by leaf primordia, with procambial strands below.

**Safety and technique note:** follow local laboratory safety rules when handling acids and stains.

### Comparison: Primary Versus Secondary Growth

| Feature | Primary growth | Secondary growth |
| --- | --- | --- |
| Meristem | Apical (and intercalary) | Vascular cambium, cork cambium |
| Direction | Length increase | Girth increase |
| Tissues produced | Primary xylem and phloem, epidermis, cortex, pith | Secondary xylem (wood), secondary phloem, periderm |
| Occurrence | All vascular plants | Many gymnosperms and woody eudicots; absent in most monocots |
| Timing | Throughout organ development | Begins after primary growth in the same region |

### Common Misconceptions

- **Trees do not grow taller from the base.** Height increases by primary growth at shoot apices, so marks on the trunk do not rise over time.
- **Cell division alone does not drive most length increase.** Cell expansion in the elongation zone contributes the majority of final length.
- **The root cap is not the meristem.** It protects the meristem, and the apical meristem lies just behind it.
- **The quiescent center is not inactive.** It divides slowly but plays a key role in maintaining the surrounding stem cells.
- **Apical dominance is not controlled by auxin alone.** Cytokinins, strigolactones, and sugar signals also contribute.

### Summary of Key Points

**Key Points**

- Primary growth lengthens roots and shoots through apical meristems, producing the primary body.
- Protoderm, ground meristem, and procambium form dermal, ground, and vascular tissues.
- Growth proceeds through division, elongation (driven by turgor and wall loosening), and differentiation.
- Root and shoot apical meristems are maintained by stem cell niches (QC/WOX5/PLT in roots; WUS–CLV in shoots).
- Hormones such as auxin, cytokinin, gibberellin, and strigolactone, along with light, gravity, and other environmental signals, coordinate growth.

**Conclusion**

Primary growth establishes plant architecture by continuously adding new tissues at the tips of roots and shoots. Understanding meristem organization, cell expansion, and hormonal control explains how plants build their bodies, respond to their environment, and prepare the foundation for later secondary growth.

**Related Topics**

- Secondary growth: vascular cambium and cork cambium
- Root structure and modifications
- Stem structure and modifications
- Leaf anatomy
- Plant hormones and signal transduction
- Tropisms and plant movements
- Shoot and root stem cell niches (molecular genetics)
- Cell wall structure and expansion