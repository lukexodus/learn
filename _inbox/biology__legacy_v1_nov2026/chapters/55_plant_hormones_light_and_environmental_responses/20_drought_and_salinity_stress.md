## Drought and Salinity Stress


Drought and salinity are the two most widespread abiotic constraints on plant productivity. Both lower the water potential of the root environment, so plants experience them first as a water-availability problem. Salinity adds a second, ion-specific component, because accumulated Na⁺ and Cl⁻ are directly toxic. This reference covers the physics of plant water relations, perception and signaling, abscisic acid (ABA) biology, stomatal regulation, osmotic adjustment, ion homeostasis, reactive oxygen species (ROS) management, cross-talk with other hormones, adaptive strategies, and experimental and applied methods.

**Key Points**

- Drought and salinity both reduce external water potential ($\Psi_w$). Salinity additionally causes ionic toxicity and nutrient imbalance.
- Salt stress has two phases: a rapid osmotic phase (minutes to hours) and a slower ionic phase (days to weeks).
- Abscisic acid is the central hormone for both stresses. It closes stomata and reprograms gene expression through the PYR/PYL/RCAR–PP2C–SnRK2 core signaling module.
- Stress signals are also perceived and transmitted through Ca²⁺ signatures, ROS waves, osmosensors, and peptide signals (e.g., CLE25 in roots).
- Tolerance mechanisms include osmotic adjustment (compatible solutes), Na⁺ exclusion and compartmentation (SOS pathway, HKT transporters, NHX antiporters), antioxidant defenses, and root architectural plasticity.
- ABA-dependent and ABA-independent (DREB2/CBF-like) transcriptional pathways operate in parallel and overlap.
- Stress tolerance trades off against growth. Stomatal closure reduces CO₂ uptake as well as water loss.
- Light, temperature, and photoperiod modify stress responses. Combined stresses (e.g., drought with heat) are not simple sums of single stresses.

---

### Water Relations Fundamentals

#### Water Potential

Water moves from higher to lower water potential. The total water potential of a plant cell is:

$$\Psi_w = \Psi_s + \Psi_p + \Psi_m$$

where $\Psi_s$ is the solute (osmotic) potential, $\Psi_p$ is the pressure (turgor) potential, and $\Psi_m$ is the matric potential (usually small in hydrated tissue and often ignored for cells, but important in dry soil and seeds).

The van 't Hoff relation approximates the solute potential of dilute solutions:

$$\Psi_s = -iCRT$$

where $i$ is the ionization constant, $C$ is molar concentration, $R$ is the gas constant, and $T$ is absolute temperature.

**Example: Estimating the osmotic potential of a saline solution**

A 150 mM NaCl solution at 25 °C (298 K), assuming complete dissociation ($i = 2$) and $R = 0.008314\ \text{L·MPa·mol}^{-1}\text{·K}^{-1}$:

$$\Psi_s = -(2)(0.150)(0.008314)(298) \approx -0.74\ \text{MPa}$$

[Inference] Real solutions deviate from ideal behavior, so measured values differ slightly. This calculation is a first approximation.

#### Soil–Plant–Atmosphere Continuum

Water flows along a decreasing water potential gradient: soil → root epidermis → cortex → endodermis (Casparian strip) → xylem → leaf mesophyll → stomata → atmosphere. Transpiration is driven by the very negative water potential of unsaturated air. Drought or salinity lowers the soil end of the gradient, reducing the driving force and potentially causing xylem cavitation if tension becomes extreme.

#### Water Transport Pathways and Aquaporins

- **Apoplastic path:** along cell walls; blocked at the endodermis by Casparian strips and suberin lamellae.
- **Symplastic path:** through plasmodesmata.
- **Transcellular path:** across plasma membranes, facilitated by aquaporins (PIPs and TIPs).
- Aquaporin activity is regulated by gating (phosphorylation, pH, Ca²⁺), transcription, and trafficking. Its regulation shifts root hydraulic conductivity ($L_p$) under stress.
- Root hydraulic conductivity is often reduced under salinity and in dry soil. [Inference] The size and direction of the change depend on species, stress severity, and time course.

#### Plant Water Status Indicators

| Parameter | Definition | Typical use |
| --- | --- | --- |
| Relative water content (RWC) | Hydration relative to full turgor | Whole-leaf hydration status |
| Leaf water potential ($\Psi_{leaf}$) | Measured with a pressure chamber | Integrated water stress indicator |
| Stomatal conductance ($g_s$) | Rate of gas exchange through stomata | Immediate stress response |
| Turgor loss point ($\Psi_{tlp}$) | Water potential at which cells lose turgor | Drought tolerance trait |
| Electrolyte leakage | Membrane damage proxy | Stress injury severity |

$$\text{RWC}\,(\%) = \frac{FW - DW}{TW - DW} \times 100$$

where $FW$ is fresh weight, $TW$ is turgid weight (after rehydration), and $DW$ is dry weight.

---

### Stress Types and Their Physiological Consequences

#### Drought

Drought is a deficit of soil (and sometimes atmospheric) water relative to demand. Effects include:

- Reduced cell expansion (growth is among the most sensitive processes).
- Stomatal closure and reduced photosynthesis.
- Diminished root-to-shoot hydraulic supply.
- Metabolic limitation and oxidative stress when CO₂ fixation falls while light absorption continues.
- Leaf senescence, reproductive failure (especially at flowering and grain fill), and mortality in severe cases.

#### Salinity

Salinity is excess soluble salt (typically NaCl) in the root zone. It is commonly quantified by electrical conductivity of a saturated soil extract (ECe); values above about 4 dS/m are conventionally termed saline. [Inference] Crop sensitivity thresholds differ widely by species and growth stage.

**Two-phase model of salt stress (Munns)**

1. **Osmotic phase:** begins immediately on exposure. Reduced water uptake slows expansion of young leaves and lateral roots and closes stomata. It affects tolerant and sensitive genotypes similarly.
2. **Ionic phase:** begins as Na⁺ and Cl⁻ accumulate in leaves (especially older leaves) beyond the capacity of vacuolar compartmentation. Result: chlorosis, necrosis, accelerated senescence, and reduced photosynthetic area. Genotypes differ greatly in this phase.

**Ionic toxicity mechanisms**

- Na⁺ competes with K⁺ for transporter binding sites and inhibits K⁺-dependent enzymes (many require K⁺ as a cofactor).
- Cytosolic K⁺/Na⁺ ratio declines, disrupting enzymatic activity and protein synthesis.
- Na⁺ depolarizes the plasma membrane and causes K⁺ efflux through outward-rectifying channels (e.g., GORK).
- Excess Cl⁻ disrupts chloroplast function in sensitive species.
- Sodic soils (high exchangeable Na⁺) degrade soil structure, reducing infiltration and aeration.

#### Comparison of Drought and Salinity

| Feature | Drought | Salinity |
| --- | --- | --- |
| Primary cause | Low soil water content | High solute concentration in soil water |
| Osmotic effect | Yes | Yes |
| Specific ion toxicity | No | Yes (Na⁺, Cl⁻) |
| Nutrient imbalance | Reduced mobility of nutrients in dry soil | Competition with K⁺, Ca²⁺, NO₃⁻ |
| Reversibility | Rewatering restores supply | Requires leaching or sustained tolerance |
| Shared signaling | ABA, Ca²⁺, ROS, SnRK2 kinases | ABA, Ca²⁺, ROS, SnRK2 kinases |
| Unique signaling | Hydraulic signals | SOS pathway, Na⁺-specific sensing |

---

### Perception and Early Signaling

Plants do not rely on a single stress sensor. Several overlapping systems detect water deficit and salt.

#### Osmosensing and Mechanosensing Candidates

- **OSCA1 (reduced hyperosmolality-induced Ca²⁺ increase 1):** a plasma membrane Ca²⁺-permeable, mechanosensitive channel family implicated in hyperosmotic Ca²⁺ responses.
- **Histidine kinases (e.g., AHK1/ATHK1):** proposed osmosensor; [Unverified] its exact role in sensing remains debated.
- **Cell wall integrity sensors:** FERONIA and related receptor-like kinases (RLKs) monitor wall status under salt stress, and mutants show salt-induced cell bursting.
- **Cell wall–bound pectin sensing:** the extracellular domain of FERONIA binds pectin, and impaired binding affects salt tolerance.
- **GIPC sphingolipids:** reported to bind Na⁺ and gate Ca²⁺ influx in response to salt (the MOCA1 proposal).

#### Calcium Signatures

Stress triggers cytosolic Ca²⁺ elevations whose amplitude, frequency, and spatial pattern encode information.

- **Decoders:** calmodulins (CaMs), calmodulin-like proteins (CMLs), calcineurin B-like proteins (CBLs) with CBL-interacting protein kinases (CIPKs), and Ca²⁺-dependent protein kinases (CDPKs/CPKs).
- **Salt-triggered Ca²⁺ waves** propagate through the root and shoot, partly through vacuolar release (TPC1 channel) and plasma membrane channels. They help coordinate whole-plant responses.

#### ROS as Signals

Plasma membrane NADPH oxidases (respiratory burst oxidase homologs, RBOHs) produce apoplastic superoxide, which is rapidly converted to H₂O₂. This H₂O₂ acts as a signal in ABA-induced stomatal closure and in systemic wave propagation (the ROS wave). RBOHs are regulated by Ca²⁺ binding, phosphorylation (including by CPKs, CIPKs, and SnRK2.6/OST1), and ABA.

#### Long-Distance and Peptide Signals

- **CLE25 peptide:** produced in roots under dehydration, transported to leaves, perceived by BAM receptors, and promotes ABA biosynthesis (via *NCED3*) in shoots.
- **Hydraulic signals:** changes in xylem tension and turgor can propagate faster than chemical signals.
- **Electrical signals and Ca²⁺ waves:** relay stress information from roots to shoots in seconds to minutes.
- **ABA transport:** ABA moves in both xylem and phloem through transporters such as ABCG25, ABCG40, and NRT1.2/AIT1.

---

### Abscisic Acid Biosynthesis, Transport, and Metabolism

#### Biosynthesis

ABA is a C₁₅ sesquiterpenoid derived from the C₄₀ carotenoid pathway in plastids.

1. Zeaxanthin is converted to all-trans-violaxanthin by zeaxanthin epoxidase (ZEP/ABA1).
2. Violaxanthin and neoxanthin are isomerized and cleaved by 9-cis-epoxycarotenoid dioxygenase (NCED) to form xanthoxin (C₁₅). **NCED is the rate-limiting step**, and its expression is strongly induced by drought and salinity.
3. Xanthoxin is exported to the cytosol and converted to abscisic aldehyde by a short-chain dehydrogenase/reductase (ABA2).
4. Abscisic aldehyde oxidase (AAO3), requiring a molybdenum cofactor sulfurase (ABA3), produces ABA.

#### Catabolism and Storage

- **Hydroxylation** by CYP707A cytochrome P450 enzymes (ABA 8′-hydroxylase) yields phaseic acid (PA), the main catabolic route. CYP707A genes are induced on rehydration.
- **Conjugation** to glucose by UDP-glucosyltransferases (e.g., UGT71B6) produces ABA–glucose ester (ABA-GE), a storage and transport form stored in the vacuole and ER. β-glucosidases (BG1, BG2) release free ABA rapidly on demand.

#### Sites of Synthesis

ABA is made in vascular tissues (including leaf phloem companion cells and guard cells) and in roots. Guard cells can synthesize ABA autonomously and also take it up from the apoplast.

---

### The Core ABA Signaling Pathway

#### Components

| Component | Gene family | Function |
| --- | --- | --- |
| Receptors | PYR/PYL/RCAR (14 members in Arabidopsis) | Bind ABA and inhibit PP2Cs |
| Co-receptor phosphatases | Clade A PP2Cs (ABI1, ABI2, HAB1, HAB2, PP2CA/AHG3) | Negative regulators; dephosphorylate SnRK2s |
| Kinases | Subclass III SnRK2s (SnRK2.2, 2.3, 2.6/OST1) | Positive regulators; phosphorylate downstream targets |
| Targets | ABF/AREB bZIP transcription factors, SLAC1, KAT1, RBOHF, others | Execute gene expression and ion channel changes |

#### Mechanism

1. **No ABA:** PP2Cs bind and dephosphorylate SnRK2s, keeping them inactive.
2. **ABA binding:** ABA binds the PYR/PYL/RCAR pocket and induces a conformational change (gate closure) that lets the receptor dock onto and inhibit the PP2C active site.
3. **SnRK2 release:** inhibited PP2C releases SnRK2, which autophosphorylates and activates.
4. **Targets phosphorylated:** SnRK2s phosphorylate ABFs (gene expression) and guard cell channels (stomatal closure).

```mermaid
flowchart TD
    A["Drought or salinity"] --> B["Increased ABA synthesis: NCED3 induction"]
    B --> C["ABA binds PYR/PYL/RCAR receptor"]
    C --> D["Receptor inhibits clade A PP2C"]
    D --> E["SnRK2 released from PP2C and activated"]
    E --> F["Phosphorylation of ABF/AREB transcription factors"]
    E --> G["Phosphorylation of SLAC1, RBOHF, KAT1"]
    F --> H["ABA-responsive genes: LEA, osmolyte synthesis, ion transporters"]
    G --> I["Stomatal closure"]
    J["No ABA"] --> K["PP2C active"]
    K --> L["SnRK2 dephosphorylated and inactive"]
```

#### Additional Layers

- **Raf-like kinases (B2/B3 subgroups, e.g., RAF/M3Ks):** SnRK2-activating kinases that act early in osmotic stress, including ABA-independent SnRK2 activation. Subclass I SnRK2s respond to osmotic stress in an ABA-independent manner.
- **ABA receptor turnover:** PYR/PYLs are degraded via ubiquitination and the 26S proteasome. PP2Cs are also regulated by E3 ligases (e.g., PUB12/13). [Inference] The relative contributions vary by tissue and context.
- **ABA-induced gene examples:** *RD29B*, *RAB18*, *LEA* genes (late embryogenesis abundant), *RD22*.
- **Promoter element:** ABA-responsive element (ABRE) with core motif PyACGTGGC, bound by ABFs.

---

### Stomatal Regulation

Stomata balance CO₂ uptake against water loss. Each pore is bounded by a pair of guard cells whose turgor controls aperture.

#### Closure Mechanism

1. ABA is perceived by guard cell PYR/PYLs, which inhibit PP2Cs and activate OST1 (SnRK2.6).
2. OST1 phosphorylates the **SLAC1** anion channel (activated by Ca²⁺-dependent CPKs and by OST1). It also activates RBOHF, which produces ROS.
3. Cytosolic Ca²⁺ rises. Anion efflux (Cl⁻, NO₃⁻, malate) depolarizes the membrane, which activates outward K⁺ channels (GORK) and inhibits inward K⁺ channels (KAT1, KAT2).
4. K⁺ and anions leave the guard cell, and water leaves osmotically. Turgor falls and the pore closes.
5. Vacuolar solute efflux also contributes to volume reduction.

#### Opening Mechanism (for contrast)

Blue light activates phototropins (phot1/phot2), which activate the plasma membrane H⁺-ATPase (via BLUS1 signaling). Proton extrusion hyperpolarizes the membrane, drives K⁺ uptake through KAT1, and the guard cell swells. ABA counters this by inhibiting H⁺-ATPase and inward K⁺ channels.

#### Dynamics and Limits

- **Stomatal conductance model (simplified):** transpiration rate $E$ is approximated by:

$$E = g_s \cdot \frac{(e_i - e_a)}{P}$$

where $g_s$ is stomatal conductance to water vapor, $e_i - e_a$ is the leaf-to-air vapor pressure difference, and $P$ is atmospheric pressure. Closing stomata reduces $g_s$ and therefore $E$.

- **Water-use efficiency (WUE):**

$$\text{WUE}_i = \frac{A}{g_s}$$

where $A$ is net CO₂ assimilation. Partial stomatal closure often raises intrinsic WUE because $g_s$ declines proportionally more than $A$ over the moderate range. [Inference] This relationship depends on species and on the shape of the $A$–$g_s$ response.

- **Stomatal development:** drought and ABA also modulate stomatal density and size through the EPF/EPFL–ERECTA–TMM–SPCH/MUTE/FAMA pathway. Plants grown under water deficit often develop fewer or smaller stomata.
- **Mesophyll and non-stomatal limitations:** severe stress reduces carboxylation capacity (Rubisco activity, ATP synthesis) independent of stomatal effects.

---

### Transcriptional Control

#### ABA-Dependent and ABA-Independent Branches

| Branch | Key transcription factors | cis-element | Example targets |
| --- | --- | --- | --- |
| ABA-dependent (bZIP) | AREB1/ABF2, AREB2/ABF4, ABF3 | ABRE | *RD29B*, *RAB18* |
| ABA-dependent (MYC/MYB) | MYC2, MYB2 | MYC/MYB recognition sites | *RD22* |
| ABA-independent | DREB2A, DREB2B | DRE/CRT (A/GCCGAC) | *RD29A*, heat/drought genes |
| Also involved | NAC (e.g., SNAC1, ANAC019/055/072), WRKY, HD-ZIP, ERF families | Varies | Varies |

DREB1/CBF factors are primarily cold-responsive, while DREB2 factors are induced by drought, salinity, and heat. DREB2A stability is controlled by the E3 ligases DRIP1/2, and a regulatory domain deletion (DREB2A-CA) produces a constitutively active, stable form.

#### Chromatin and Epigenetic Regulation

- Stress induces histone modifications (e.g., H3K4me3 at induced genes) and changes in nucleosome positioning.
- Prior stress exposure can leave a transcriptional memory in which a gene responds faster on repeat stress. [Inference] The persistence of such memory ranges from days to weeks, and heritability across generations is debated.
- Small RNAs (miRNAs such as miR398, miR399) are stress-regulated and tune antioxidant and nutrient pathways.

---

### Osmotic Adjustment and Compatible Solutes

Osmotic adjustment (OA) is the active accumulation of solutes that lowers $\Psi_s$, helping maintain turgor as external water potential falls.

#### Solute Classes

| Class | Examples | Notes |
| --- | --- | --- |
| Amino acids | Proline | Accumulates strongly; also scavenges ROS and stabilizes proteins and membranes |
| Quaternary ammonium compounds | Glycine betaine | Protects PSII and enzymes; synthesized from choline via CMO and BADH |
| Sugars and sugar alcohols | Sucrose, trehalose, raffinose family oligosaccharides, mannitol, sorbitol | Trehalose and trehalose-6-phosphate also act as signaling metabolites |
| Polyamines | Putrescine, spermidine, spermine | Modulate channels and ROS |
| Inorganic ions | K⁺, vacuolar Na⁺ and Cl⁻ (in halophytes) | Cheap osmotic contribution when compartmentalized |

Compatible solutes accumulate at high concentration without interfering with metabolism. They are thought to act as osmolytes, molecular chaperone–like stabilizers ("chemical chaperones"), and ROS scavengers.

#### Proline Metabolism

- **Biosynthesis (stress-induced):** glutamate → glutamate-5-semialdehyde (P5CS1, the key enzyme) → pyrroline-5-carboxylate (P5C) → proline (P5CR).
- **Catabolism (relief of stress):** proline → P5C (ProDH) → glutamate (P5CDH).
- *P5CS1* is induced by stress and ABA, while *ProDH* is repressed during stress and induced on rehydration.

#### Protective Proteins

- **LEA proteins:** hydrophilic, largely intrinsically disordered proteins that protect membranes and enzymes and bind water and ions.
- **Dehydrins (LEA group 2):** accumulate in dehydrating tissue.
- **Heat shock proteins and chaperones:** support protein folding under stress.
- **Aquaporins:** regulated to balance water movement.

[Inference] The relative contribution of osmotic adjustment itself versus protective functions of solutes to stress tolerance varies by species and is debated.

---

### Ion Homeostasis Under Salinity

The goal is to keep a high cytosolic K⁺/Na⁺ ratio. Plants use three strategies: limit Na⁺ entry, export Na⁺ from cells, and sequester Na⁺ in vacuoles.

#### Na⁺ Entry

Na⁺ enters roots largely through nonselective cation channels (NSCCs, which include CNGCs and GLRs) and some HKT and KUP/HAK transporters. These are poorly selective and may be blocked partly by Ca²⁺.

#### The SOS Pathway

The **Salt Overly Sensitive (SOS)** pathway (identified in Arabidopsis genetic screens) exports Na⁺ across the plasma membrane:

1. Salt stress triggers a cytosolic Ca²⁺ signal.
2. SOS3 (CBL4) and SCaBP8 (CBL10, in shoots) sense Ca²⁺ and bind SOS2 (CIPK24).
3. The SOS3–SOS2 complex phosphorylates and activates **SOS1**, a plasma membrane Na⁺/H⁺ antiporter driven by the proton motive force generated by the H⁺-ATPase.
4. SOS1 loads Na⁺ out of root epidermal cells and into xylem parenchyma regulation. [Inference] Its relative role in efflux versus xylem loading depends on tissue and species.

SOS2 also regulates vacuolar NHX antiporters and H⁺-ATPases.

#### Vacuolar Sequestration

**NHX1–NHX4** Na⁺(K⁺)/H⁺ antiporters on the tonoplast move Na⁺ into the vacuole, using the pH gradient from V-ATPase and V-PPase. This both detoxifies the cytosol and contributes to osmotic adjustment. Overexpression of *NHX* or *AVP1* (a V-PPase) often improves tolerance in transgenic plants, although results vary by background.

#### Long-Distance Na⁺ Control

**HKT1 (high-affinity K⁺ transporter) family:**

- **Class 1 HKTs (e.g., AtHKT1;1, OsHKT1;5, TaHKT1;5-D / Nax2 / Kna1):** Na⁺-selective transporters that unload Na⁺ from xylem sap into xylem parenchyma cells, which reduces Na⁺ delivery to leaves. They are a major source of natural variation in salt tolerance in Arabidopsis, rice, and wheat.
- **Class 2 HKTs:** Na⁺–K⁺ symporters found mainly in monocots.

Additional mechanisms include Na⁺ retranslocation through the phloem to roots, storage in older leaves or leaf sheaths, and salt excretion via glands or bladders in halophytes.

#### Potassium Uptake and Retention

- **AKT1 channel and HAK5 transporter:** root K⁺ uptake systems regulated by CBL1/CBL9–CIPK23 and by K⁺ status.
- **K⁺ retention in roots:** limiting GORK-mediated K⁺ efflux under salt is correlated with salt tolerance in several species (e.g., barley).
- **Chloride:** transport through NPF2.4/2.5 and SLAH/SLAC anion channels; mechanisms are less well characterized than for Na⁺.

```mermaid
flowchart TD
    A["Na+ in soil solution"] --> B["Entry via NSCCs, CNGCs, HKTs"]
    B --> C["Cytosolic Na+ rise and Ca2+ signal"]
    C --> D["SOS3/CBL4 and SOS2/CIPK24 activate SOS1"]
    D --> E["SOS1 pumps Na+ out across plasma membrane"]
    C --> F["NHX antiporters load Na+ into vacuole"]
    G["Xylem sap with Na+"] --> H["HKT1 unloads Na+ into xylem parenchyma"]
    H --> I["Less Na+ reaches shoot"]
    F --> J["Detoxified cytosol and osmotic contribution"]
    E --> K["Maintained cytosolic K+/Na+ ratio"]
    I --> K
    J --> K
```

---

### Oxidative Stress and Antioxidant Defense

When stomata close and CO₂ fixation slows while photon capture continues, the photosynthetic electron transport chain over-reduces. Excess electrons reduce O₂ to superoxide (at PSI, the Mehler reaction) and generate singlet oxygen (at PSII). Peroxisomal photorespiration, mitochondrial respiration, and NADPH oxidases add to the ROS load.

#### ROS Species and Properties

| ROS | Main source under stress | Properties |
| --- | --- | --- |
| Superoxide ($O_2^{\bullet-}$) | PSI, NADPH oxidases | Dismutated to H₂O₂ by SOD |
| Hydrogen peroxide ($H_2O_2$) | SOD products, peroxisomes | Relatively stable, signaling molecule, crosses membranes through aquaporins |
| Hydroxyl radical ($\bullet OH$) | Fenton reaction (Fe²⁺ + H₂O₂) | Extremely reactive, no enzymatic scavenger |
| Singlet oxygen ($^1O_2$) | PSII reaction center | Triggers retrograde signaling and photodamage |

#### Antioxidant Systems

- **Enzymatic:** superoxide dismutase (SOD), catalase (CAT), ascorbate peroxidase (APX), glutathione reductase (GR), monodehydroascorbate reductase (MDHAR), dehydroascorbate reductase (DHAR), glutathione peroxidases, peroxiredoxins.
- **Non-enzymatic:** ascorbate, glutathione, tocopherols, carotenoids, flavonoids, proline.
- **Ascorbate–glutathione (Foyer–Halliwell–Asada) cycle:** regenerates ascorbate using glutathione and NADPH, and detoxifies H₂O₂ in chloroplasts, cytosol, and mitochondria.

#### Photoprotection

- Non-photochemical quenching (NPQ) via the xanthophyll cycle (violaxanthin → zeaxanthin) dissipates excess excitation energy as heat.
- Alternative electron sinks (photorespiration, water–water cycle, cyclic electron flow) reduce over-reduction.
- Leaf movement and chloroplast avoidance relocation decrease light absorption.

**Concept: ROS balance.** ROS are both damaging and essential signals. Tolerance is not about eliminating ROS but maintaining a regulated balance, so that signaling is preserved while oxidative damage to lipids, proteins, and DNA is limited. Lipid peroxidation is commonly quantified as malondialdehyde (MDA) equivalents using the thiobarbituric acid reactive substances (TBARS) assay.

---

### Hormonal Cross-Talk

| Hormone | Role under drought/salinity | Interaction with ABA |
| --- | --- | --- |
| Ethylene | Increases under stress; promotes senescence and can inhibit growth. In some contexts, ethylene supports salt tolerance via EIN3/EIL1 and ROS regulation | ABA and ethylene act antagonistically on root growth and stomatal behavior in different contexts |
| Jasmonate (JA) | Induced by salt; modulates root growth, stomatal closure, and ROS | JA-ABA synergy and antagonism both reported. MYC2 is a shared node |
| Cytokinin | Declines under stress; its reduction can promote tolerance (e.g., *ipt* and *ahk* mutant phenotypes) | Antagonistic to ABA in many assays. Cytokinin-degrading enzymes (CKX) can be induced |
| Auxin | Redistribution drives root architecture changes (e.g., lateral root suppression under salt) | ABA inhibits lateral root emergence via interaction with auxin signaling |
| Gibberellin | Reduced under stress; DELLA proteins accumulate and restrain growth | DELLAs support tolerance by lowering ROS and restraining growth |
| Brassinosteroid | Can enhance tolerance in some systems, effects dose- and context-dependent | Interaction through BIN2 and transcription factors such as BES1, BZR1 |
| Strigolactone | Contributes to drought and salt responses; mutants show altered stomatal and root phenotypes | Modulates ABA sensitivity [Inference] |
| Salicylic acid | Modulates antioxidant capacity and ROS | Interaction is concentration-dependent |

**Growth restriction as adaptive response.** Stress-induced decreases in gibberellin and cytokinin with rises in ABA and DELLA activity slow growth, conserve resources, and increase survival. This growth–survival trade-off explains why highly tolerant genotypes are not always the highest-yielding under favorable conditions.

---

### Root Responses and Architecture

- **Hydrotropism:** roots bend toward higher water potential in a process requiring MIZ1 and ABA signaling in the cortex of the elongation zone.
- **Halotropism:** roots grow away from high-salt side through PIN2 and auxin redistribution, and through phospholipase D–dependent endocytosis.
- **Root system plasticity:** drought often promotes deeper rooting and increased root-to-shoot ratio. Salinity usually reduces root length and lateral root density.
- **Hydropatterning and xerobranching:** lateral root formation is positioned toward moist soil contact and suppressed in air gaps.
- **Suberin and Casparian strip changes:** ABA and salt increase suberin deposition in the endodermis, reducing apoplastic bypass flow of ions and water. This increases selectivity but also resistance to water flow.
- **Hydraulic redistribution:** deep roots can pass water to dry shallow soil at night in some species.
- **Root hairs, aerenchyma, and mycorrhizal associations** shape water and ion uptake.

---

### Adaptive Strategies

#### Drought Response Categories

| Strategy | Description | Examples |
| --- | --- | --- |
| Escape | Complete life cycle before severe drought | Desert annuals, early-flowering crop varieties |
| Avoidance | Maintain high tissue water status through reduced loss or increased uptake | Deep roots, thick cuticle, leaf rolling, stomatal control, reduced leaf area |
| Tolerance | Maintain function at low tissue water status | Osmotic adjustment, protective proteins, antioxidants |
| Recovery | Resume growth after rewatering | Resurrection plants, grasses |

**Resurrection plants** (e.g., *Craterostigma plantagineum*, *Selaginella lepidophylla*) tolerate desiccation to very low water content, relying on sugar glasses, LEA proteins, and antioxidant systems.

#### Photosynthetic Adaptations

- **C₄ photosynthesis:** concentrates CO₂ at Rubisco, supporting higher WUE and tolerance of partial stomatal closure.
- **Crassulacean acid metabolism (CAM):** nocturnal CO₂ uptake with daytime stomatal closure, giving very high WUE (e.g., cacti, agaves, pineapple). Facultative CAM can be induced by drought or salinity in plants such as *Mesembryanthemum crystallinum*.

#### Salt Tolerance Categories

| Category | Description | Examples |
| --- | --- | --- |
| Glycophytes | Salt-sensitive; most crops | Rice, maize, bean, Arabidopsis |
| Halophytes | Complete life cycle in ≥200 mM NaCl | *Salicornia*, *Suaeda*, *Atriplex* |
| Includers | Accumulate Na⁺ in shoots and sequester in vacuoles | Many halophytes, sugar beet |
| Excluders | Keep Na⁺ low in shoots | Wheat (bread), barley partly |
| Excreters | Remove salt through glands or bladder hairs | Mangroves (*Avicennia*), *Limonium* |

[Inference] The classification of halophytes by 200 mM NaCl is a widely used convention, not a strict physiological boundary.

---

### Priming, Memory, and Combined Stress

- **Priming:** a mild prior stress (or chemical/hormonal pretreatment) can improve performance under later severe stress through stress memory in chromatin, metabolite pools, and signaling components.
- **Seed priming:** controlled hydration followed by drying improves germination uniformity and vigor under stress. Common agents include water (hydropriming), osmotic solutions (osmopriming), and hormones or beneficial compounds.
- **Combined drought and heat:** high temperature raises transpiration demand, while stomatal closure reduces evaporative cooling. Plants face a conflict between cooling and water conservation, and the transcriptome response to the combination includes unique elements not predicted from either single stress.
- **Combined drought and salinity:** shared osmotic components make the stresses partly overlapping. Ion toxicity adds a unique burden.
- **Light interaction:** high irradiance with water stress increases photoinhibition risk. Shade and low red:far-red ratio can alter stress responses through phytochrome and PIF signaling. [Inference] The direction of interaction varies across species and conditions.

---

### Measurement and Experimental Methods

[Inference] Concentrations, durations, and thresholds below are typical starting points. Results depend on species, developmental stage, growth conditions, and instrumentation, so optimize for your system.

| Assay | Readout | Typical details |
| --- | --- | --- |
| Controlled drought (gravimetric) | Soil water content | Pot weight tracked to target field capacity percentage (e.g., 30–40%) |
| PEG-induced osmotic stress | Seedling growth, gene expression | PEG-6000 solutions or PEG-infused agar plates set to a target water potential (e.g., −0.5 to −1.0 MPa) |
| Salt treatment | Growth, ion content, survival | Gradual NaCl increments (e.g., 50 mM steps) to avoid osmotic shock; 100–200 mM NaCl for Arabidopsis seedlings on agar |
| Stomatal aperture | Epidermal peels, thermal imaging, porometry | Peel width/length ratio; leaf temperature as a proxy for $g_s$ |
| Gas exchange | Net assimilation, $g_s$, transpiration | Infrared gas analyzer (e.g., LI-COR) |
| Chlorophyll fluorescence | $F_v/F_m$, NPQ, $\Phi_{PSII}$ | Pulse-amplitude modulated (PAM) fluorometry |
| Water potential | Pressure chamber (Scholander) | Leaf excised and pressurized until sap appears |
| Proline | Colorimetric (ninhydrin), absorbance at ~520 nm | Extraction in sulfosalicylic acid |
| Ion content | Flame photometry, ICP-OES, atomic absorption | Dried, digested tissue; Na⁺, K⁺, Cl⁻ |
| Membrane injury | Electrolyte leakage, MDA/TBARS | Conductivity before and after boiling |
| ABA quantification | LC-MS/MS | Internal deuterated standards |
| Gene expression | qRT-PCR, RNA-seq | Marker genes: *RD29A*, *RD29B*, *RAB18*, *NCED3*, *P5CS1* |
| Reverse genetics | T-DNA mutants, CRISPR knockouts, overexpressors | Phenotype under controlled stress |
| Field phenotyping | NDVI, canopy temperature, yield components | Remote sensing, drones, thermal cameras |

#### Core Calculations

Relative growth reduction:

$$\text{Salt Tolerance Index} = \frac{\text{Biomass}_{\text{stress}}}{\text{Biomass}_{\text{control}}} \times 100$$

Drought susceptibility index (Fischer and Maurer):

$$\text{DSI} = \frac{1 - Y_s/Y_p}{1 - \bar{Y}_s/\bar{Y}_p}$$

where $Y_s$ and $Y_p$ are genotype yield under stress and non-stress conditions, and $\bar{Y}_s$ and $\bar{Y}_p$ are the corresponding means across all genotypes. Values below 1 indicate better-than-average stability.

Selectivity of K⁺ over Na⁺ transport (SK,Na), often estimated from tissue concentrations:

$$S_{K,Na} = \frac{[K^+]/[Na^+]_{\text{tissue}}}{[K^+]/[Na^+]_{\text{medium}}}$$

**Example: Quantifying salt tolerance traits in a screening experiment**

```python
import math

def rwc(fw, tw, dw):
    """Relative water content (%)."""
    return (fw - dw) / (tw - dw) * 100

def osmotic_potential(conc_molar, i=2, temp_c=25):
    """van 't Hoff osmotic potential in MPa for a solute."""
    r = 0.008314  # L MPa mol^-1 K^-1
    return -i * conc_molar * r * (temp_c + 273.15)

def tolerance_index(biomass_stress, biomass_control):
    return biomass_stress / biomass_control * 100

def dsi(ys, yp, mean_ys, mean_yp):
    return (1 - ys / yp) / (1 - mean_ys / mean_yp)

# Leaf measurements for one genotype
print(f"RWC: {rwc(fw=0.62, tw=0.85, dw=0.12):.1f} %")

# 150 mM NaCl
print(f"Osmotic potential: {osmotic_potential(0.150):.2f} MPa")

# Biomass (g) under 150 mM NaCl vs control
print(f"Salt tolerance index: {tolerance_index(1.8, 3.0):.1f} %")

# Yield data in t/ha: genotype vs population means
print(f"DSI: {dsi(ys=2.4, yp=4.0, mean_ys=2.0, mean_yp=4.2):.2f}")

# Na+ and K+ in tissue (mmol/kg DW), K+/Na+ ratio
na, k = 180, 420
print(f"K+/Na+ ratio: {k / na:.2f}")
```

**Output**



```
RWC: 68.5 %
Osmotic potential: -0.74 MPa
Salt tolerance index: 60.0 %
DSI: 0.76
K+/Na+ ratio: 2.33
```

---

### Applications in Crop Improvement and Management

#### Genetic and Genomic Approaches

- **QTL and GWAS mapping:** identified loci such as *Nax1*/*Nax2* (Na⁺ exclusion in wheat, HKT-family genes), *SKC1* (OsHKT1;5, rice), and *qDTY* loci (drought yield in rice).
- **Marker-assisted breeding:** introgression of tolerance QTLs into elite lines (e.g., *Saltol* in rice, *Sub1* for submergence as a related example).
- **Transgenic and genome-editing strategies:** overexpression of *NHX*, *AVP1*, *DREB* family, osmolyte biosynthesis genes, or modification of ABA signaling nodes. [Inference] Many lab successes show reduced benefit in field trials because of yield penalties, genetic background, or environmental complexity.
- **Stomatal engineering:** altering stomatal density (e.g., EPF overexpression) or guard cell kinetics to improve WUE.
- **Wild relatives and landraces:** sources of novel alleles (e.g., wild barley, *Aegilops*, *Oryza coarctata*).

#### Agronomic and Biological Approaches

- **Irrigation scheduling:** deficit irrigation, partial rootzone drying, drip irrigation, and soil moisture sensing.
- **Soil management:** mulching, conservation tillage, organic matter increase, leaching of salts with good-quality water, gypsum (CaSO₄) application on sodic soils, and drainage.
- **Crop and variety choice:** salt-tolerant species and cultivars; drought-escaping phenology.
- **Biostimulants and microbes:** plant growth–promoting rhizobacteria (PGPR), arbuscular mycorrhizal fungi, and ACC deaminase–producing bacteria (lowering stress ethylene) can improve tolerance. [Inference] Effect sizes are variable and context-dependent.
- **Exogenous protectants:** application of proline, glycine betaine, silicon, or hormone analogs; efficacy varies by crop, dose, and timing.
- **Halophyte agriculture:** cultivation of salt-tolerant species on saline land and with saline water.

---

### Common Misconceptions

- **"Drought and salinity are the same stress."** They share osmotic effects and signaling, but salinity adds ion toxicity and requires distinct mechanisms such as SOS1, HKT1, and NHX.
- **"ABA is only a stomatal hormone."** ABA also regulates seed dormancy, root architecture, gene expression, and growth.
- **"Proline accumulation always means tolerance."** Proline often correlates with stress severity as well as tolerance. Its causal contribution varies by species and context.
- **"Closing stomata is always beneficial."** It saves water but limits carbon gain and raises leaf temperature, and prolonged closure can cause carbon starvation.
- **"Salt tolerance means high shoot Na⁺."** Excluders keep Na⁺ low, and includers tolerate high Na⁺. Strategies differ by species.
- **"Lab stress screens predict field performance."** Controlled acute stress often differs from gradual field stress with fluctuating conditions.
- **"Osmotic adjustment equals tolerance."** It is one component among several and can carry a metabolic cost.

**Conclusion**

Drought and salinity stress trigger a coordinated response that begins with perception of osmotic change, Ca²⁺ and ROS signals, and hydraulic and peptide messages, and converges on ABA synthesis and the PYR/PYL/RCAR–PP2C–SnRK2 module. Downstream, stomata close, transcription is reprogrammed through ABF/AREB and DREB-type factors, compatible solutes and protective proteins accumulate, and ion transporters (SOS1, HKT1, NHX) establish a favorable K⁺/Na⁺ balance under salt. Antioxidant systems and hormone cross-talk adjust growth to survival. Effective crop improvement combines understanding of these mechanisms with sound agronomy and field-relevant phenotyping.

**Related Topics**

- ABA receptor structure and PP2C–SnRK2 regulation
- Guard cell ion channel biophysics
- Aquaporin regulation and root hydraulics
- SOS pathway and calcium decoding (CBL–CIPK networks)
- HKT transporter evolution and Na⁺ exclusion in cereals
- Compatible solute biosynthesis and engineering
- ROS signaling and antioxidant networks
- Cold, heat, and freezing stress responses
- Stomatal development and patterning
- Stress memory and epigenetic regulation
- C₄ and CAM photosynthesis in water-limited environments
- Root system architecture and hydrotropism
- Halophyte biology and saline agriculture
- Phenomics and genome editing for stress tolerance