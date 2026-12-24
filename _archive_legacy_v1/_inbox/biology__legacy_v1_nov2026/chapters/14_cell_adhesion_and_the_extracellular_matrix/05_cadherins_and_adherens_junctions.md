## Cadherins and Adherens Junctions


### Scope and Overview

**Cadherins** are a superfamily of calcium-dependent transmembrane glycoproteins that mediate cell–cell adhesion, primarily through **homophilic** (like-to-like) interactions between their extracellular domains. **Adherens junctions (AJs)** are cell–cell adhesive structures in which **classical cadherins** are linked, through the adaptor proteins **catenins**, to the **actin cytoskeleton**. AJs provide mechanical coupling between neighboring cells, transmit and sense force, organize epithelial polarity and tissue architecture, and regulate signaling pathways controlling proliferation, migration, and differentiation.

**Key Points**

- The cadherin superfamily in humans contains roughly 100 members, subdivided into **classical (type I and type II)** cadherins, **desmosomal cadherins** (desmogleins, desmocollins), **protocadherins** (clustered and non-clustered), **atypical cadherins** (for example, FAT, Dachsous, CELSR/Flamingo), and others. Exact family counts depend on the classification scheme.
- Classical cadherins (for example, **E-cadherin/CDH1**, **N-cadherin/CDH2**, **VE-cadherin/CDH5**, **P-cadherin/CDH3**) bind **Ca²⁺** between their extracellular cadherin (EC) repeats, rigidifying the ectodomain and enabling adhesion.
- The cytoplasmic tail binds **p120-catenin** (juxtamembrane domain) and **β-catenin** (catenin-binding domain); β-catenin binds **α-catenin**, which links to actin directly and through vinculin and other partners.
- AJs are **mechanosensitive**: force unfolds α-catenin and recruits vinculin, strengthening the junction; α-catenin–actin binding has catch-bond behavior.
- Cadherin-based adhesion is dynamic, regulated by endocytosis, recycling, phosphorylation, proteolysis, and actin remodeling.
- Loss of E-cadherin is a hallmark of **epithelial–mesenchymal transition (EMT)** and of invasive progression in many carcinomas; germline *CDH1* mutations cause hereditary diffuse gastric cancer.
- Quantitative values (affinities, force thresholds, junction dimensions, turnover times) vary with cell type, cadherin isoform, and measurement method; the numbers below are representative orders of magnitude.

### The Cadherin Superfamily

| Class | Examples | Features |
| --- | --- | --- |
| **Type I classical cadherins** | E- (CDH1), N- (CDH2), P- (CDH3), R- (CDH4) | Five EC domains; HAV motif in EC1; strong homophilic adhesion through a conserved tryptophan-2 (Trp2) strand-swap mechanism |
| **Type II classical cadherins** | Cadherin-6, -7, -11, VE-cadherin (CDH5) | Five EC domains; larger hydrophobic interface (Trp2 and Trp4 docking) in EC1; more promiscuous heterophilic binding within the class |
| **Desmosomal cadherins** | Desmogleins (DSG1–4), desmocollins (DSC1–3) | Link to keratin intermediate filaments through plakoglobin, plakophilins, and desmoplakin |
| **Clustered protocadherins** | Protocadherin-α, -β, -γ | Six EC domains; ~50-60 genes in the *PCDH* cluster; combinatorial homophilic specificity underlying neuronal self-avoidance |
| **Non-clustered protocadherins** | Protocadherin-1, -7, -10, -12, -15, -19, and others | Varied EC counts; neural and sensory functions |
| **Atypical / giant cadherins** | FAT1–4, Dachsous (DCHS1/2), CELSR1–3 (Flamingo) | Many EC repeats; planar cell polarity and growth control |
| **T-cadherin (CDH13)** | CDH13 | GPI-anchored; lacks cytoplasmic domain; adiponectin receptor function |
| **Calsyntenins, cadherin-23, protocadherin-15** | CDH23, PCDH15 | CDH23 and PCDH15 form hair-cell **tip links** |

### Classical Cadherin Structure

#### Domain Architecture

A mature classical cadherin comprises:

| Region | Description |
| --- | --- |
| **Ectodomain** | Five tandem **EC1–EC5** repeats (~110 amino acids each, Ig-like β-sandwich folds) |
| **Ca²⁺-binding sites** | Three Ca²⁺ ions bind at each interface between consecutive EC domains (nine total per ectodomain), coordinated by conserved motifs (**LDRE**, **DXNDN**, **DXD**, and others) |
| **Transmembrane helix** | Single-pass |
| **Cytoplasmic tail** | **Juxtamembrane domain (JMD)** binds p120-catenin; **catenin-binding domain (CBD)** binds β-catenin |
| **Prodomain** | N-terminal prodomain removed by furin-type proprotein convertases in the Golgi, required for functional adhesion |

**Role of calcium.** In the presence of physiological extracellular calcium (~1–2 mM), the ectodomain is rigid and rod-like (extended, slightly curved). At low Ca²⁺, the interdomain linkers become flexible, the ectodomain collapses, and adhesion is lost. Cadherins were originally named for this calcium dependence ("calcium-dependent adhesion"). Cadherin-mediated adhesion and the resistance to trypsin digestion in the presence of Ca²⁺ were key early assays for their discovery.

#### Homophilic Binding Interfaces

| Interaction | Description |
| --- | --- |
| ***trans* (adhesive) dimer** | Between cadherins on opposing cells. Type I cadherins form a **strand-swap dimer** in which the conserved **Trp2** of one EC1 inserts into a hydrophobic pocket of the partner's EC1 (and vice versa). Type II cadherins additionally use **Trp4**. |
| **X-dimer (intermediate)** | A transient, weaker EC1–EC2 interface proposed as a kinetic intermediate preceding strand-swapping |
| ***cis* interaction** | Lateral interaction between cadherins on the same cell surface (EC1–EC2 contacts), thought to promote **clustering** into lattices; individually weak |
| **Cluster formation** | Combined *trans* and *cis* contacts, strengthened by cytoplasmic actin-linked scaffolds, produce nanoscale-to-micron-scale clusters |

The strength of a single *trans* bond is modest (dissociation constants on the order of µM to tens of µM in solution for classical cadherins), so tissue-level adhesion arises from **avidity**: the multiplicity of weak bonds in a cluster. A simplified description of cluster avidity treats the effective off rate as decreasing with the number $N$ of bonds that must break simultaneously:

$$k_{\text{off,cluster}} \approx \frac{k_{\text{off,single}}^{\,}}{N}\quad\text{(rebinding-dominated limit; illustrative scaling)}$$

This is an illustrative scaling argument rather than a quantitative model; real cluster stability also depends on rebinding, cooperativity, and cortical actin.

#### Force-Dependent Bond Behavior

Cadherin *trans* bonds show **slip, catch, and ideal-bond behavior** depending on the cadherin type, the dimer conformation (X-dimer versus strand-swapped), and the measurement technique. For a simple slip bond, the Bell model describes the force-dependent dissociation rate:

$$k_{\text{off}}(F) = k_0\exp\!\left(\frac{F x_b}{k_B T}\right)$$

For catch-slip behavior, a two-pathway expression is used:

$$k_{\text{off}}(F) = k_c\exp\!\left(-\frac{F x_c}{k_B T}\right) + k_s\exp\!\left(\frac{F x_s}{k_B T}\right)$$

Reported catch-bond behavior for E-cadherin in single-molecule experiments has been interpreted as force-induced stabilization of the strand-swapped state, whereas other studies report slip-like behavior; the discrepancy reflects differences in methodology and constructs and is not fully resolved.

### Catenins and Cytoplasmic Linkage

| Protein | Gene(s) | Binding site and role |
| --- | --- | --- |
| **p120-catenin** | *CTNND1* | Binds the cadherin juxtamembrane domain; **stabilizes surface cadherin** by masking endocytic motifs and recruiting regulators; modulates Rho GTPases (inhibits RhoA, activates Rac1 and Cdc42 in many contexts) |
| **β-catenin** | *CTNNB1* | Armadillo-repeat protein; binds the cadherin CBD and α-catenin; also a **Wnt pathway** transcriptional coactivator (with TCF/LEF) |
| **Plakoglobin (γ-catenin)** | *JUP* | β-catenin homolog; binds classical and desmosomal cadherins |
| **α-catenin** | *CTNNA1* (αE-catenin), *CTNNA2* (αN), *CTNNA3* (αT) | Binds β-catenin (N-terminus) and F-actin (C-terminal actin-binding domain); a vinculin-homology (VH) domain with a force-regulated vinculin-binding site; related to vinculin |
| **Vinculin** | *VCL* | Recruited to AJs under tension by binding unfolded α-catenin; reinforces actin linkage |
| **Afadin (AF-6)** | *AFDN* | Binds nectins and α-catenin; links nectin-based adhesion to actin; important in AJ assembly |
| **EPLIN** | *LIMA1* | Binds α-catenin and actin filaments; stabilizes actin at junctions |
| **ZO-1** | *TJP1* | Associates with α-catenin at nascent junctions; later segregates to tight junctions |
| **Myosin VI, Myosin IIA/IIB, Myosin-1c** | various | Contractile and trafficking motors associated with AJ remodeling |
| **Formins, Arp2/3** | *FMNL*, *DIAPH1*, *ARPC* | Actin nucleators supporting junction assembly and maintenance |

**Complex composition.** The E-cadherin–β-catenin complex is formed in the endoplasmic reticulum before reaching the cell surface, which helps shield the cadherin tail from degradation and mis-sorting. α-Catenin binds β-catenin as a monomer, but it forms **homodimers** with high affinity for F-actin when not bound to β-catenin. The currently accepted picture is that the cadherin–catenin complex (CCC) is not a rigid, constitutively actin-bound "bridge" but a **dynamic, force-regulated linkage** whose actin attachment is promoted by tension (the earlier "static bridge" model was revised after in vitro reconstitution showed that α-catenin cannot bind β-catenin and F-actin simultaneously with high affinity in the absence of force or other partners).

#### α-Catenin as a Mechanosensor

- **Autoinhibition and force-induced unfolding.** The α-catenin **M-domain** (M1–M3 helical bundles) contains a cryptic vinculin-binding site in M1. Under force (a few pN, reported in the single-digit to ~10 pN range), the M1 bundle unfolds, exposing the site and recruiting vinculin.
- **Catch-bond with actin.** The α-catenin actin-binding domain forms a **directional catch bond** with F-actin: lifetime increases under force applied in the direction that biases toward the pointed end of the filament, and force stabilizes a strongly bound state.
- **Consequences.** Tension reinforces the junction (vinculin recruitment, EPLIN, formin-driven actin assembly), producing the **tension-dependent strengthening** observed in epithelial junctions.

### Adherens Junction Architecture

#### Epithelial Organization

In polarized epithelia, AJs form a **continuous adhesion belt (zonula adherens)** just below the tight junctions (zonula occludens), encircling the apico-lateral perimeter of each cell. The belt is associated with a **circumferential actomyosin ring** (contractile bundle containing non-muscle myosin II) that supplies tension and regulates apical area. Vertebrate junction arrangement from apical to basal:

```mermaid
flowchart TD
    A["Apical surface"] --> B["Tight junction (claudins, occludin, ZO-1/2): barrier and fence"]
    B --> C["Adherens junction / zonula adherens (E-cadherin, nectin, catenins, circumferential actin belt)"]
    C --> D["Desmosomes (desmogleins, desmocollins; keratin filaments)"]
    D --> E["Gap junctions (connexins) and lateral E-cadherin contacts"]
    E --> F["Basal surface: integrin adhesions to basement membrane"]
```

In *Drosophila* epithelia, the **zonula adherens** lies apical to **septate junctions**, reflecting a different junctional arrangement than in vertebrates (where tight junctions are apical to AJs).

#### Other AJ Forms

| Type | Location | Features |
| --- | --- | --- |
| **Zonula adherens (belt AJ)** | Polarized epithelia | Continuous belt with circumferential actomyosin |
| **Punctate or spot AJs (*puncta adherentia*)** | Fibroblasts, endothelial cells | Discrete contacts; associated with radial actin cables |
| **Focal AJs / nascent contacts** | Migrating cells and early contact | Filopodia- and lamellipodia-driven zippering |
| **Cadherin-based junctions in endothelium** | Vessel walls | VE-cadherin; regulates permeability and angiogenesis; linked with VEGFR2 and PECAM-1 |
| **N-cadherin junctions** | Neural, cardiac, muscle | Intercalated discs in cardiomyocytes; neuronal synapses (with other adhesion molecules) |
| **Nectin–afadin system** | Epithelia | Nectins (immunoglobulin-like) initiate contacts, recruit afadin, and cooperate with cadherins |

**Cardiac intercalated discs** contain **N-cadherin-based fascia adherens**, desmosomes (or area composita in some species), and gap junctions that together transmit contractile force and electrical signals between cardiomyocytes.

### Assembly and Maturation of Adherens Junctions

```mermaid
flowchart TD
    A["Cell-cell contact via filopodia or lamellipodia"] --> B["Initial trans-binding of cadherin ectodomains; nectin engagement"]
    B --> C["Cadherin clustering via cis-interactions and actin-driven lateral coalescence"]
    C --> D["Recruitment of p120-catenin, beta-catenin, alpha-catenin; actin nucleation by Arp2/3 and formins"]
    D --> E["Cortical tension and myosin II engagement; alpha-catenin unfolding and vinculin recruitment"]
    E --> F["Zippering and expansion of contact; junction maturation"]
    F --> G["Formation of mature zonula adherens with circumferential actomyosin belt"]
    G --> H["Steady-state turnover: endocytosis, recycling, remodeling"]
```

**Stages in detail:**

1. **Initiation.** Membrane protrusions (filopodia, lamellipodia) from neighboring cells probe and engage cadherins (and nectins) in *trans*. Initial contacts are labile.
2. **Clustering.** *Trans* binding with *cis* interactions and **actin-dependent** lateral diffusion traps cadherins into nanoclusters; Arp2/3-nucleated branched actin and formin-based linear filaments stabilize them.
3. **Reinforcement.** Tension from neighboring cells' cortices and **myosin II** engages α-catenin; vinculin is recruited to unfolded α-catenin; EPLIN and other actin-binding proteins stabilize bundles.
4. **Maturation and compaction.** Contacts elongate by **zippering**, producing linear junctions; the circumferential actin belt forms and anchors the AJ.
5. **Polarity integration.** AJ assembly is coupled to the establishment of apico-basal polarity through **Par3–Par6–aPKC**, **Crumbs**, and **Scribble** complexes; AJs in turn help position tight junctions.

#### Calcium Switch Assay

A classical experimental approach: epithelial monolayers are grown in normal Ca²⁺, then transferred to low-Ca²⁺ medium (junctions disassemble, cadherin internalizes), and then Ca²⁺ is restored to observe synchronized **de novo junction assembly** over minutes to hours. This approach is useful for dissecting kinetics, though the manipulation is non-physiological.

### Dynamics: Trafficking, Turnover, and Regulation

#### Endocytosis and Recycling

- **Clathrin-mediated endocytosis** is a principal route for cadherin internalization; **p120-catenin** inhibits it by shielding endocytic signals in the juxtamembrane domain, thereby stabilizing surface E-cadherin.
- **Caveolin-dependent and macropinocytic pathways** are also reported, especially after Ca²⁺ depletion or growth factor stimulation.
- **Hakai (CBLL1)**, an E3 ubiquitin ligase, ubiquitinates phosphorylated E-cadherin and promotes endocytosis and lysosomal degradation in response to Src signaling.
- **Recycling** via Rab11-positive recycling endosomes, Rab4, and Arf6 returns cadherin to the junction; sorting nexins and the retromer pathway also contribute.
- Surface residence times: E-cadherin at stable junctions shows slow turnover (FRAP half-times on the order of tens of minutes to hours in many cell types), whereas actin and some catenins exchange faster. The values vary widely with cell type and junction maturity.

#### Post-Translational Regulation

| Modification | Effect |
| --- | --- |
| **Src-family tyrosine phosphorylation** (cadherin, β-catenin, p120) | Often weakens adhesion; promotes Hakai-mediated endocytosis |
| **Receptor tyrosine kinase signaling** (EGFR, HGF/c-Met, FGFR) | Phosphorylation of β-catenin and p120; junction disassembly and scattering |
| **Casein kinase phosphorylation of E-cadherin cytoplasmic domain** | Can increase β-catenin binding and strengthen adhesion |
| **β-catenin phosphorylation (GSK3β, CK1)** | Controls proteasomal degradation of free (non-junctional) β-catenin |
| **N-glycosylation** | Modulates cadherin clustering; N-glycan-branching can reduce cluster stability and adhesion, while bisecting GlcNAc (GnT-III) stabilizes E-cadherin |
| **O-mannosylation** | Required for correct cadherin function in some contexts (for example, protocadherins and classical cadherins) |
| **Proteolytic shedding** (ADAM10, MMPs, γ-secretase) | Cleaves ectodomain and cytoplasmic fragments; soluble E-cadherin ectodomain is elevated in some cancers |

#### Cross-Regulation with Rho GTPases

- **Rac1** and **Cdc42** promote cadherin accumulation and actin polymerization at nascent junctions.
- **RhoA–ROCK–myosin II** governs contractility; moderate activation strengthens junctions, whereas excessive contractility can tear them.
- **p120-catenin** modulates Rho GTPase activity at the junction (inhibits RhoA via p190RhoGAP in some contexts).
- Junction-associated GEFs and GAPs (for example, **Ect2**, **GEF-H1**, **Tiam1**, **p190RhoGAP**) fine-tune local GTPase activity.

### Mechanics and Mechanotransduction at Adherens Junctions

- **Force transmission.** Cadherin–catenin complexes transmit tension between the actomyosin cortices of adjacent cells. Tension across E-cadherin has been measured with FRET-based sensors at roughly the **1–10 pN per molecule** range in epithelial monolayers; reported values vary with cell type and sensor design.
- **Junction tension and cell shape.** Cell–cell contact length reflects a balance between **cortical (actomyosin) tension** and **adhesion energy**. A common minimal model for the equilibrium contact angle between two identical cells relates adhesion strength to cortical tension:

$$\cos\theta = \frac{\sigma_{\text{contact}}}{2\,\gamma_{\text{cortex}}}\quad\text{(simplified force balance)}$$

where $\theta$ is the contact angle at the cell–cell edge, $\gamma_{\text{cortex}}$ is the cortical tension, and $\sigma_{\text{contact}}$ is the effective tension of the contact interface (which is reduced by adhesion and increased by cortical contractility at the contact). The decomposition of this term between adhesion energy and contact cortical tension remains debated, and the relation should be treated as a qualitative guide.

- **Mechanosensing responses.** Tension promotes vinculin and EPLIN recruitment, increases actin bundling, activates **RhoA**, and can alter **YAP/TAZ** and **β-catenin** signaling. Cyclic stretch of epithelia increases AJ-associated actin and promotes cell-cycle entry through mechanosensitive pathways.
- **Epithelial sheet behaviors.** Collective migration, wound closure (purse-string and lamellipodial crawling), apical constriction, cell intercalation, and cytokinesis all depend on AJ remodeling. During **cytokinesis**, AJs rearrange so that neighbors maintain contact with the dividing cell.
- **Planar cell polarity.** Atypical cadherins (Fat/Dachsous, Flamingo/CELSR) and the core PCP pathway coordinate tissue-scale polarity and mechanical anisotropy.

### Cadherin Signaling

#### β-Catenin: Dual Roles

β-Catenin has two functionally separate pools: a **junctional pool** bound to cadherin and α-catenin, and a **cytosolic/nuclear pool** that regulates transcription. In the absence of Wnt signaling, free cytosolic β-catenin is phosphorylated by the **destruction complex** (APC, Axin, GSK3β, CK1α) and degraded by the proteasome. Wnt signaling stabilizes β-catenin, allowing nuclear translocation and association with **TCF/LEF** to activate target genes (for example, *MYC*, *CCND1*). E-cadherin can sequester β-catenin at the membrane, reducing signaling, but the extent to which this sequestration limits Wnt-driven transcription is context dependent and debated.

#### Other Signaling Connections

- **p120-catenin** has nuclear roles, notably relieving Kaiso (ZBTB33) transcriptional repression.
- **Hippo pathway:** AJ components (α-catenin, Merlin/NF2, Kibra, Amot) regulate **YAP/TAZ**; α-catenin sequesters YAP in some contexts, and high cell density and strong junctions favor cytoplasmic YAP retention.
- **Receptor tyrosine kinase coupling:** E-cadherin engagement modulates EGFR signaling; VE-cadherin organizes a complex with VEGFR2, PECAM-1, and VE-PTP to regulate endothelial permeability and growth responses.
- **Contact inhibition of proliferation and locomotion** involves cadherin signaling, Rho GTPase regulation, and Hippo pathway outputs.

### Physiological Roles

| Context | Cadherin(s) | Function |
| --- | --- | --- |
| **Preimplantation embryo (compaction)** | E-cadherin | Compaction of the morula; polarity and lineage specification; *Cdh1*-null embryos fail at the blastocyst stage |
| **Gastrulation and EMT** | E-cadherin down, N-cadherin up (cadherin switch) | Cell delamination and migration |
| **Neural tube formation** | E- to N-cadherin transition, cadherin-6B | Neural tube closure; neural crest delamination |
| **Neural crest migration** | Cadherin-6B, -7, -11 (type II) | Transition between epithelial and migratory states |
| **Neural circuit wiring** | Protocadherins, type II cadherins, N-cadherin | Synapse specificity; clustered protocadherins enable neuronal self-avoidance |
| **Cardiac development and function** | N-cadherin | Intercalated disc integrity; cardiomyocyte cohesion |
| **Vascular barrier and angiogenesis** | VE-cadherin | Endothelial integrity, permeability, sprouting |
| **Epidermis** | E- and P-cadherin | Keratinocyte cohesion; AJs initiate desmosome formation |
| **Intestinal epithelium** | E-cadherin | Barrier function, crypt–villus organization; deletion causes disruption and inflammation |
| **Bone and cartilage** | Cadherin-11, N-cadherin | Osteoblast and chondrocyte differentiation |
| **Hearing** | Cadherin-23, protocadherin-15 | **Tip links** gate mechanotransduction channels in hair cells |
| **Immune system** | E-cadherin on Langerhans cells and keratinocytes | Positioning of dendritic cells; some interactions with T-cell integrins (αEβ7/CD103 binds E-cadherin) |
| **Cell sorting and tissue boundaries** | Differential cadherin type and level | Cells with different cadherin expression segregate (Steinberg's differential adhesion hypothesis; complemented by cortical tension contributions) |

**Differential adhesion hypothesis.** Cell sorting can be explained as minimizing interfacial free energy; in its simplest form, cell populations with higher cohesion (stronger cadherin adhesion) tend to occupy the interior. Later work showed that cortical tension regulated by cadherins and actomyosin contributes substantially, and the relative importance of the two depends on the system.

### Diseases

#### Cancer

- **Loss of E-cadherin function** is associated with invasion and metastasis, and E-cadherin has been described as a tumor suppressor. Mechanisms include genetic mutation, promoter hypermethylation, and transcriptional repression by **SNAIL, SLUG, ZEB1, ZEB2, TWIST** (EMT transcription factors).
- **Hereditary diffuse gastric cancer (HDGC) and lobular breast cancer:** germline truncating mutations in *CDH1* confer a high lifetime risk of diffuse gastric cancer and lobular breast cancer; somatic *CDH1* loss is a defining feature of **invasive lobular carcinoma**.
- **Cadherin switching:** upregulation of N-cadherin (and cadherin-11) in carcinomas is associated with increased motility and is linked to FGFR signaling. Many tumors retain E-cadherin and migrate collectively as clusters, so the role of E-cadherin in cancer is context dependent and not simply anti-metastatic.
- **β-catenin mutations or APC loss** in colorectal and other cancers cause constitutive Wnt signaling independent of cadherin.

#### Other Diseases

| Disease | Gene(s) | Features |
| --- | --- | --- |
| **Hereditary diffuse gastric cancer** | *CDH1* | Early-onset diffuse gastric cancer; lobular breast cancer risk |
| **Arrhythmogenic cardiomyopathy** | *DSP*, *PKP2*, *DSG2*, *DSC2*, *JUP* (desmosomal); area composita defects | Cardiomyocyte detachment; arrhythmia |
| **Pemphigus vulgaris / foliaceus** | Autoantibodies to **DSG3** / **DSG1** | Loss of keratinocyte cohesion; blistering |
| **Hearing loss (Usher syndrome type 1D/1F, DFNB12 / DFNB23)** | *CDH23*, *PCDH15* | Disrupted tip links; deafness with or without retinal degeneration |
| **Ectodermal dysplasia–syndactyly (CEDNIK-related)** | *PVRL1* (nectin-1) and others | Hypohidrotic ectodermal dysplasia in some variants; cleft lip/palate |
| **Neurodevelopmental disorders** | *CDH2*, protocadherin genes (for example, *PCDH19*) | *PCDH19* variants cause epilepsy in females with cognitive impairment (a distinctive X-linked pattern with mosaic expression) |
| **Vascular permeability and inflammation** | VE-cadherin regulation | Edema, sepsis-associated leak; VE-cadherin phosphorylation and internalization contribute |
| **Inflammatory bowel disease** | *CDH1* polymorphisms; barrier dysfunction | Disrupted epithelial integrity |
| **Pathogens** | *Listeria monocytogenes* internalin A binds E-cadherin; some bacterial toxins cleave cadherins (for example, *Bacteroides fragilis* toxin cleaves E-cadherin; *Staphylococcus aureus* exfoliative toxins cleave desmoglein 1) | Pathogen entry and epithelial barrier breach |

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| **Immunofluorescence** (E-cadherin, β-catenin, p120, α-catenin, vinculin) | Visualize junction morphology (linear, punctate, zig-zag) | Junction continuity and linearity are common readouts |
| **Calcium switch assay** | Junction assembly and disassembly kinetics | Synchronized, non-physiological |
| **Aggregation and dispersion assays (hanging drop, Dispase, trypsin-protection)** | Quantify cell–cell cohesion | Ca²⁺-dependent aggregation and trypsin-resistance are classical cadherin tests |
| **Cell sorting and spheroid assays** | Test differential adhesion | Combine with cell-line mixing of different cadherin expression |
| **FRAP and photoactivation** | Junction protein turnover | Mobile fraction and half-time depend on junction maturity |
| **FRET-based tension sensors (E-cadherin TSMod, α-catenin sensors)** | Molecular tension across cadherin or catenin | pN-range calibrated springs |
| **Laser ablation of junctions** | Tissue and junction tension | Initial recoil velocity scales with tension and inversely with viscous drag |
| **Dual micropipette assay; AFM and optical tweezers force spectroscopy** | Single-molecule and cell-pair adhesion strength | Detachment forces, bond lifetimes, catch-bond tests |
| **Surface force apparatus and biomembrane force probe** | *Trans* binding kinetics and force dependence | Provide 2D (membrane-bound) affinities |
| **Super-resolution (STORM, PALM)** | Cadherin nanoclusters | Cluster size and spacing differ among cell types |
| **TEM and cryo-electron tomography** | AJ ultrastructure | Intercellular gap of about 20–30 nm at classical cadherin junctions |
| **Proximity labeling (BioID, APEX)** | AJ proteomics | Identify junction-associated proteins |
| **CRISPR knockouts, rescue with point mutants (for example, W2A in EC1 that prevents strand swapping)** | Test mechanism | W2A mutants reveal the role of strand-swap |
| **Organoid and 3D culture** | Epithelial morphogenesis | Cadherin function in cyst formation and lumen formation |
| **Transepithelial electrical resistance (TEER)** | Barrier function | Indirect for AJ; tight-junction-dominated |
| **Soluble ectodomain ELISA** | Shedding in cancer | Biomarker research |

#### Example: Estimating Junctional Cadherin Enrichment from Fluorescence Images

A common quantitative readout is the **junction-to-cytoplasm intensity ratio** of a cadherin-GFP or antibody signal.

$$R_J = \frac{\langle I_{\text{junction}}\rangle - I_{\text{bg}}}{\langle I_{\text{cytoplasm}}\rangle - I_{\text{bg}}}$$

where $I_{\text{bg}}$ is the background intensity. For a mean junction intensity of 1200, cytoplasm of 300, and background of 100 (arbitrary units):

$$R_J = \frac{1200 - 100}{300 - 100} = \frac{1100}{200} = 5.5$$

**Output**

| Junction (a.u.) | Cytoplasm (a.u.) | Background (a.u.) | Enrichment ratio |
| --- | --- | --- | --- |
| 1200 | 300 | 100 | 5.5 |

A ratio well above 1 indicates strong junctional enrichment; values should be compared within the same imaging settings, and checked against saturation and expression-level effects.

#### Example: Fitting a FRAP Recovery Curve (Python, illustrative)

The following script fits a single-exponential recovery model to synthetic FRAP data for a junctional protein and reports the mobile fraction and half-time.

```python
import numpy as np
from scipy.optimize import curve_fit

# Synthetic FRAP data: normalized intensity after bleaching at t = 0
rng = np.random.default_rng(5)
t = np.linspace(0, 600, 61)                  # seconds
true_mobile, true_tau = 0.45, 140.0          # mobile fraction and time constant (s)
true_I0 = 0.10                               # intensity immediately after bleach
I = true_I0 + true_mobile * (1.0 - np.exp(-t / true_tau))
I = I + rng.normal(0.0, 0.015, size=t.size)  # measurement noise

def frap_model(t, I0, mobile, tau):
    """Single-exponential FRAP recovery."""
    return I0 + mobile * (1.0 - np.exp(-t / tau))

popt, pcov = curve_fit(frap_model, t, I, p0=[0.1, 0.5, 100.0], bounds=([0, 0, 1], [1, 1, 5000]))
I0_fit, mobile_fit, tau_fit = popt
t_half = tau_fit * np.log(2)

print(f"Mobile fraction : {mobile_fit:.2f}")
print(f"Time constant   : {tau_fit:.0f} s")
print(f"Half-time       : {t_half:.0f} s")
```

**Output**



```
Mobile fraction : 0.45
Time constant   : 140 s
Half-time       : 97 s
```

The exact fitted values vary with the noise realization and library version; the data are synthetic. For real data, correct for acquisition photobleaching, normalize to a reference region, and consider whether a single-exponential model is adequate (many junctional proteins show multi-component recovery).

#### Example: Calcium Switch Experiment Design

**Goal:** monitor E-cadherin junction assembly kinetics in an epithelial monolayer (for example, MDCK or Caco-2).

1. Grow cells to confluence in normal medium (~1.8 mM Ca²⁺) to form mature junctions.
2. Replace medium with low-Ca²⁺ medium (for example, ~5 µM, with EGTA if needed) for 30–60 min to disassemble junctions.
3. Restore normal Ca²⁺ and fix cells at time points (0, 15, 30, 60, 120 min).
4. Stain for E-cadherin, β-catenin, ZO-1, and F-actin.
5. Quantify junction continuity (percent of perimeter positive for E-cadherin) and enrichment ratio.
6. Controls: a function-blocking antibody (for example, anti-E-cadherin ectodomain antibody such as DECMA-1), a Src inhibitor, a myosin II inhibitor (blebbistatin), or an Arp2/3 inhibitor (CK-666) to test dependencies.

**Output (typical expected trend)**

| Time after Ca²⁺ restoration | E-cadherin at cell–cell contacts | Notes |
| --- | --- | --- |
| 0 min | Diffuse or internalized | Junctions open |
| 15–30 min | Punctate, discontinuous | Zippering begins |
| 60–120 min | Linear, continuous | AJs re-formed; tight junction markers follow |

Rates depend on cell type, density, and culture conditions.

### Evolution and Model Organisms

- Cadherin-like molecules occur in **choanoflagellates** (for example, *Monosiga brevicollis*), the closest unicellular relatives of animals, indicating that cadherin domains predate multicellular animals; the classical cadherin–catenin complex appears in **metazoans** and is a feature of animal epithelia.
- ***Drosophila melanogaster*:** DE-cadherin (*shotgun*), DN-cadherin, Armadillo (β-catenin homolog), α-catenin; a premier model for AJ dynamics in epithelial morphogenesis, including germband extension and dorsal closure.
- ***C. elegans*:** HMR-1 (cadherin), HMP-2 (β-catenin), HMP-1 (α-catenin), and the **cadherin–catenin complex** (CCC) in epidermal morphogenesis; the system is used for studies of junction assembly and a simplified AJ architecture.
- **Zebrafish and *Xenopus*:** gastrulation movements, convergent extension, and neural crest studies rely on cadherin perturbation.
- **Mouse knockouts:** *Cdh1* null (preimplantation lethality), *Cdh2* null (cardiac defects), *Cdh5* null (vascular defects), *Ctnnb1* and *Ctnna1* conditional alleles (tissue-specific barrier and architecture defects).

### Cadherin-Based Therapeutic and Engineering Directions

- **Cadherin-targeted antibodies and peptides:** function-blocking anti-E-cadherin and anti-N-cadherin antibodies, and peptides targeting the HAV sequence (for example, the cyclic peptide ADH-1, exherin, which targets N-cadherin), have been explored in cancer and to modulate vascular permeability; clinical benefit has been limited and variable.
- **Transient junction opening:** cadherin- and tight-junction-modulating strategies (for example, E-cadherin-targeting peptides, ADAM10-dependent approaches) are investigated for improving drug delivery across epithelial or endothelial barriers; safety and selectivity are open challenges.
- **Synthetic lethality in *CDH1*-deficient tumors:** E-cadherin-deficient cells show sensitivity to **ROS1 inhibition** in preclinical studies, an approach under investigation.
- **Gene therapy and cell therapy:** approaches for desmosomal and AJ-related cardiomyopathies are in preclinical development.
- **Biomaterials:** cadherin-functionalized surfaces (for example, E-cadherin–Fc coated substrates) support stem cell culture and epithelial studies by presenting *trans* binding partners.

### Common Pitfalls and Interpretation Notes

- **Cadherin does not equal AJ.** The presence of E-cadherin at the plasma membrane does not guarantee an actin-linked, mature AJ; assess catenins, actin association, and tension.
- **Non-redundant roles of cadherin types.** Cadherin switching and co-expression of multiple cadherins can complicate loss-of-function studies; compensation by other cadherins (for example, N-cadherin or P-cadherin) can mask phenotypes.
- **β-Catenin signaling is not simply the inverse of junction strength.** Junctional β-catenin and Wnt-responsive β-catenin are partly separate pools; manipulating E-cadherin may or may not alter transcription depending on context.
- **Calcium manipulations affect many processes.** Low-Ca²⁺ treatments and EGTA affect integrins, desmosomes, and signaling, so effects are not exclusively cadherin dependent.
- **Single-molecule bond measurements differ from cluster behavior.** Slip, catch, and ideal-bond observations depend on construct design, force direction, and whether X-dimers or strand-swapped dimers are probed.
- **Pharmacological off-target effects.** Blebbistatin (phototoxic and photo-unstable), Y-27632 (inhibits multiple kinases), and Src inhibitors (affect many pathways) require orthogonal controls.
- **Cancer interpretation.** E-cadherin loss is not universally required for metastasis, and collective invasion with retained E-cadherin is well documented.
- **Behavior may vary.** Affinities, tension values, and turnover rates differ among cadherin isoforms, cell types, and experimental systems; values should be compared only within matched protocols.

### Conclusion

Cadherins are calcium-dependent, homophilic adhesion receptors whose extracellular domains assemble into *trans* and *cis* interactions to form clustered, avidity-based cell–cell contacts. Through p120-catenin, β-catenin, and α-catenin, classical cadherins connect dynamically to the actin cytoskeleton, forming adherens junctions that are tension-regulated: force unfolds α-catenin, recruits vinculin, and strengthens the actin linkage. AJs coordinate epithelial polarity, collective cell behavior, morphogenesis, and signaling (Wnt/β-catenin, Rho GTPases, Hippo/YAP). Their stability is controlled by trafficking, phosphorylation, glycosylation, and proteolysis. Disruption of cadherin function contributes to hereditary cancer syndromes, tumor invasion, cardiomyopathy, deafness, neurodevelopmental disorders, and barrier dysfunction.

**Related Topics**

- Cadherin ectodomain structure and strand-swap dimerization
- α-Catenin mechanosensing and vinculin recruitment
- Desmosomes and keratin intermediate filament anchoring
- Tight junctions and epithelial barrier function
- Nectins, afadin, and the nectin–cadherin system
- Epithelial–mesenchymal transition and cadherin switching
- Wnt/β-catenin signaling and the destruction complex
- Hippo pathway and YAP/TAZ regulation by junctions
- Planar cell polarity and atypical cadherins (Fat, Dachsous, Flamingo)
- Clustered protocadherins and neuronal self-avoidance
- Collective cell migration and tissue mechanics
- VE-cadherin and endothelial permeability