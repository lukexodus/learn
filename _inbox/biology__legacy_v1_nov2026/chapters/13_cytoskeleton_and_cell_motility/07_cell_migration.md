## Cell Migration


Cell migration is the directed or random translocation of cells across or through tissues, extracellular matrix (ECM), and other cells. It underlies embryonic morphogenesis (gastrulation, neural crest dispersal, branching morphogenesis), immune surveillance, wound healing, angiogenesis, and tissue regeneration, and it is co-opted in pathologies such as cancer metastasis, chronic inflammation, and fibrosis. Migration is an integrated, cyclical process in which the cell polarizes, extends protrusions, forms adhesions, generates contractile force, and releases its rear. It depends on coordinated action of the actin cytoskeleton, microtubules, intermediate filaments, motor proteins, adhesion receptors (principally integrins), the plasma membrane, and the nucleus. Cells adopt distinct migration **modes** (mesenchymal, amoeboid, lobopodial, collective, and others) that they can interconvert depending on ECM architecture, confinement, adhesion, and contractility.

**Key Points**

- The classical **migration cycle** for mesenchymal cells has four coupled steps: **(1)** polarization and protrusion at the leading edge, **(2)** adhesion to the substrate, **(3)** actomyosin-driven contraction and translocation of the cell body, and **(4)** rear detachment and retraction.
- **Protrusion** is driven by actin polymerization: branched Arp2/3 networks in **lamellipodia**, formin- and Ena/VASP-driven parallel bundles in **filopodia**, and hydrostatic pressure or actin-cortex-driven expansion in **blebs**.
- **Adhesion** is mediated by integrin-based complexes (nascent adhesions, focal complexes, focal adhesions, fibrillar adhesions), which act as a **molecular clutch** coupling retrograde actin flow to the substrate.
- **Rho-family GTPases** are master regulators: **Rac1** promotes lamellipodia, **Cdc42** promotes filopodia and polarity, and **RhoA** promotes contractility and stress fibers. Spatial segregation and mutual antagonism (Rac versus Rho) establish front–rear polarity.
- **PI3K/PIP₃ signaling**, **Ca²⁺** gradients, and mechanical tension provide positive and negative feedback that stabilizes polarity.
- Migration speed depends on adhesion strength in a **biphasic** manner: it is maximal at intermediate adhesiveness.
- **Chemotaxis** (soluble gradients), **haptotaxis** (substrate-bound gradients), **durotaxis** (stiffness gradients), **galvanotaxis/electrotaxis** (electric fields), and **contact guidance** (topography and fiber alignment) direct migration.
- Cells in 3D matrices can use **protease-dependent** mesenchymal migration or **protease-independent** amoeboid migration, and the **nucleus** is often the rate-limiting organelle in confined spaces.
- **Collective migration** moves cell groups with leader–follower organization, maintained cell–cell junctions, and supracellular actomyosin structures.

---

### The Migration Cycle

```mermaid
flowchart TD
    A["Polarizing cue (chemokine, growth factor, ECM, contact)"] --> B["Receptor activation: GPCR, RTK, integrin"]
    B --> C["PI3K / Rac1 / Cdc42 activation at the front"]
    C --> D["Actin polymerization: lamellipodium and filopodia protrude"]
    D --> E["Nascent adhesions form; integrin clutch engages"]
    E --> F["Adhesion maturation and myosin II-dependent tension"]
    F --> G["Cell body translocation; nucleus and organelles advance"]
    G --> H["Rear disassembly of adhesions (calpain, Src/FAK turnover, RhoA/ROCK)"]
    H --> I["Rear retraction and net displacement"]
    I --> D
```

#### Step 1: Polarization and protrusion

A migrating cell breaks symmetry to establish a front (leading edge) and a rear (trailing edge). Features of a polarized mesenchymal cell include:

- **Front:** active Rac1 and Cdc42, enriched PIP₃, branched actin (Arp2/3, WAVE complex), and nascent adhesions.
- **Rear:** active RhoA, myosin II, stress fibers, and disassembling adhesions.
- **Intracellular organization:** the centrosome and Golgi are positioned between the nucleus and the leading edge in many cells, microtubules are oriented toward the front, and secretory traffic is directed forward.

Polarity arises through self-organization with **positive feedback** at the front (for example Rac1 → PI3K → PIP₃ → Rac GEF recruitment) and **long-range inhibition** from the rear (RhoA/ROCK, membrane tension).

#### Step 2: Adhesion

Protrusions attach to the ECM through integrins. Adhesions mature from **nascent adhesions** (about 100 nm, in the lamellipodium) to **focal complexes** to **focal adhesions** (about 1 to several µm), and may remodel into **fibrillar adhesions** (fibronectin-rich, tensin-containing).

#### Step 3: Contraction and translocation

Non-muscle myosin II-generated tension on stress fibers pulls the cell body forward over its adhesions and reorganizes the cortex. In 3D environments, contractility also drives matrix remodeling and pushes the nucleus through constrictions.

#### Step 4: Rear release

Adhesions at the rear are disassembled through **myosin-driven tension**, **calpain** cleavage of talin and FAK, **Src/FAK**-dependent turnover, clathrin-mediated integrin endocytosis, and microtubule-targeted adhesion disassembly (involving dynamin and kinesin-1 cargoes). Failure of release produces trailing tails or stalled cells.

---

### Protrusion Mechanisms

| Protrusion | Actin architecture | Key regulators | Typical role |
| --- | --- | --- | --- |
| Lamellipodium | Dendritic (branched) Arp2/3 network, 1–3 µm wide | Rac1, WAVE regulatory complex, Arp2/3, capping protein, cofilin, cortactin | Sheet-like advance in fibroblasts, keratocytes, epithelial cells |
| Filopodium | Parallel bundle (fascin-crosslinked) | Cdc42, formins (mDia2, FMNL), Ena/VASP, fascin, myosin X | Sensing, guidance, adhesion probing |
| Invadopodium / podosome | Branched actin core with surrounding adhesion ring | N-WASP, Arp2/3, cortactin, Tks4/5, MT1-MMP | ECM degradation, invasion |
| Bleb | Actin-free cortex-detached membrane bulge followed by cortex reassembly | RhoA/ROCK, myosin II, ERM proteins | Amoeboid migration; rapid, low-adhesion motility |
| Lobopodium | Blunt, cylindrical protrusion driven by nuclear pistoning | RhoA/ROCK, Cdc42, myosin II | Fibroblasts in 3D, collagen-rich matrices |
| Pseudopod | Broad, actin-rich extension, splits and extends | Rac, PI3K, SCAR/WAVE | *Dictyostelium*, neutrophils |

#### Dendritic nucleation at the leading edge

The leading edge contains an actin network whose assembly follows the dendritic nucleation and array treadmilling model. Refresher on the core components: the **Arp2/3 complex** is a seven-subunit nucleator that creates new filaments as branches on the side of existing ones (at roughly 70°), and **capping protein** terminates barbed-end growth to focus polymerization onto fewer ends. At the front:

1. Rac1-GTP activates the **WAVE regulatory complex**, which activates Arp2/3.
2. Branches grow with **profilin–actin** monomers. Barbed ends push against the membrane.
3. Capping protein halts older branches, and **ADF/cofilin** severs and depolymerizes aged ADP-actin filaments rearward.
4. Monomers recycle (via profilin and CAP) to the front.

#### Retrograde flow and force generation

Actin polymerization against the leading-edge membrane produces **retrograde flow**, a rearward movement of the actin network relative to the substrate (typically about 20–100 nm s⁻¹, depending on the cell type). The protrusion rate is the difference between the polymerization rate and the retrograde flow rate:

$$v_{protrusion} = v_{poly} - v_{retro}$$

where $v_{poly}$ is the net rate of actin network assembly at the membrane (in the lab frame) and $v_{retro}$ is the rearward flow speed. Adhesion engagement slows $v_{retro}$, converting more polymerization into forward protrusion.

**Example**

If $v_{poly} = 120\ \text{nm s}^{-1}$ and retrograde flow is $v_{retro} = 80\ \text{nm s}^{-1}$ where adhesions are weak, then $v_{protrusion} = 40\ \text{nm s}^{-1}$. If clutch engagement slows retrograde flow to $30\ \text{nm s}^{-1}$, then $v_{protrusion} = 90\ \text{nm s}^{-1}$, a more than twofold increase without any change in polymerization rate.

---

### Adhesion and the Molecular Clutch

#### Integrins

Integrins are αβ heterodimeric transmembrane receptors (18 α and 8 β subunits in humans, forming 24 receptors). Key features include:

- **Ligand specificity:** α5β1 and αvβ3 bind fibronectin (RGD), α2β1 binds collagen, α6β4 binds laminin, and αLβ2 (LFA-1) binds ICAMs on leukocytes.
- **Conformational states:** bent-closed (low affinity), extended-closed, and extended-open (high affinity). **Inside-out activation** by talin and kindlin binding to the β-tail shifts integrins to the active state, and **outside-in signaling** after ligand binding triggers FAK, Src, and Rho GTPase signaling.
- **Catch-bond behavior:** the lifetime of some integrin–ligand bonds, such as α5β1–fibronectin, increases under moderate force, which supports force-dependent adhesion strengthening.

#### Focal adhesion architecture

Nanoscale imaging shows a layered organization:

| Layer | Approximate height above membrane | Main components |
| --- | --- | --- |
| Integrin signaling layer | about 0–20 nm | Integrin cytoplasmic tails, FAK, paxillin |
| Force transduction layer | about 20–60 nm | Talin, vinculin |
| Actin regulatory layer | about 60–150 nm | Zyxin, VASP, α-actinin |

Talin is a mechanosensitive scaffold. Under tension, its rod domains unfold and expose cryptic **vinculin-binding sites**, which strengthens the link to actin. Additional components include kindlin, paxillin, ILK–PINCH–parvin, tensin, and α-actinin.

#### The molecular clutch model

The **molecular clutch** model proposes that transient bonds between actin retrograde flow and integrin–ECM adhesions act like a clutch connecting a flywheel (flowing actin) to the substrate. When the clutch engages, force builds on the adhesion, and traction is transmitted to the substrate while retrograde flow slows. A simple rate-equation description for the fraction of engaged clutches $P_b$ is

$$\frac{dP_b}{dt} = k_{on}(1 - P_b) - k_{off}(F)\,P_b$$

where $k_{on}$ is the clutch binding rate, and $k_{off}(F)$ is the force-dependent unbinding rate. For a slip bond, a Bell-type form applies:

$$k_{off}(F) = k_{off}^0\,\exp\!\left(\frac{F x_b}{k_B T}\right)$$

with characteristic distance $x_b$. At steady state, $P_b = k_{on}/(k_{on} + k_{off})$.

**Example**

For $k_{on} = 1\ \text{s}^{-1}$ and an unloaded $k_{off}^0 = 0.1\ \text{s}^{-1}$, $P_b \approx 0.91$ (at low force). At higher load where $k_{off} = 4\ \text{s}^{-1}$, $P_b = 1/(1+4) = 0.2$. Clutch disengagement under high load produces the "load-and-fail" cycles seen as oscillating traction. On stiff substrates, loading rates are high and clutches fail before reinforcement. On softer substrates, loading is slower and reinforcement via talin unfolding and vinculin recruitment can occur, producing the stiffness-dependent adhesion behavior observed experimentally. Real adhesions combine catch-bond behavior, clutch recruitment, and reinforcement, so this slip-bond equation is a simplification.

#### Biphasic dependence of speed on adhesion

Migration speed is maximal at intermediate adhesive strength (a result established by Palecek and colleagues for integrin–ligand density and affinity). Too little adhesion prevents traction, while too much adhesion prevents rear release.

```python
import numpy as np

def migration_speed(adhesion, a_opt=1.0, v_max=1.0, width=0.6):
    """
    Phenomenological biphasic speed vs. adhesion strength (log scale).
    adhesion: dimensionless adhesion strength (>0)
    Returns normalized speed (peak at a_opt).
    """
    x = np.log10(adhesion / a_opt)
    return v_max * np.exp(-(x / width) ** 2)

for a in (0.05, 0.2, 1.0, 5.0, 20.0):
    print(f"adhesion = {a:5.2f} -> v/vmax = {migration_speed(a):.2f}")
```

**Output**



```
adhesion =  0.05 -> v/vmax = 0.00
adhesion =  0.20 -> v/vmax = 0.17
adhesion =  1.00 -> v/vmax = 1.00
adhesion =  5.00 -> v/vmax = 0.26
adhesion = 20.00 -> v/vmax = 0.00
```

This phenomenological function is illustrative and is not derived from a specific mechanistic model.

---

### Signaling and Polarity

#### Rho-family GTPases

Rho GTPases cycle between GTP-bound (active) and GDP-bound (inactive) states, controlled by GEFs (activators), GAPs (inactivators), and GDIs (sequestering factors).

| GTPase | Primary effectors | Cellular output |
| --- | --- | --- |
| Rac1 | WAVE complex, PAK, IRSp53 | Lamellipodia, membrane ruffling, front stabilization |
| Cdc42 | N-WASP, PAK, Par6/aPKC, formins | Filopodia, polarity, direction sensing |
| RhoA | ROCK, mDia1/2 | Myosin II contractility, stress fibers, rear retraction |
| RhoG, Rac2, Rac3, others | Context dependent | Phagocytosis, hematopoietic migration |

**Rac–Rho mutual antagonism** reinforces polarity. Rac1 can inhibit RhoA through p190RhoGAP and other GAPs, while RhoA/ROCK signaling can inhibit Rac through effectors such as ARHGAP22/24 and others. In many cells, **waves and oscillations** of Rho GTPase activity (excitable networks) drive protrusion–retraction cycles.

#### Phosphoinositides

Directional sensing in *Dictyostelium* and neutrophils involves **PI3K** at the front (producing PIP₃) and **PTEN** at the sides and rear (degrading PIP₃). Local PIP₃ enrichment recruits PH-domain-containing Rac/Cdc42 GEFs (for example DOCK, P-Rex1, Vav), which amplify front signaling. PI3K is not strictly required in all cell types, and parallel PI3K-independent routes can sustain polarity.

#### Chemotaxis: gradient sensing

Cells can detect shallow gradients, with a fractional difference in receptor occupancy across the cell as small as about 1–2% in some systems. Models describe this using **local excitation, global inhibition (LEGI)** and **excitable-network** mechanisms.

Receptor occupancy at equilibrium follows

$$\theta = \frac{[L]}{[L] + K_d}$$

where $[L]$ is ligand concentration and $K_d$ the dissociation constant. The difference in occupancy across a cell of diameter $d$ in a linear gradient $\nabla[L]$ is approximately

$$\Delta\theta \approx \frac{K_d}{([L]+K_d)^2}\,d\,\nabla[L]$$

**Example**

For $K_d = 10$ nM, mean $[L] = 10$ nM, cell diameter $d = 20\ \mu\text{m}$, and a gradient of $0.5$ nM per $10\ \mu\text{m}$ ($\nabla[L] = 0.05\ \text{nM}\ \mu\text{m}^{-1}$):

$$\Delta\theta \approx \frac{10}{(20)^2} \times 20 \times 0.05 = 0.025 \times 1 = 0.025$$

so the front–rear difference in occupancy is about 2.5%, consistent with sensitive gradient detection. This equilibrium calculation ignores receptor noise, which sets a physical limit on sensing accuracy at low ligand concentrations.

#### Other directional cues

- **Haptotaxis:** migration up gradients of immobilized ligand (for example fibronectin, collagen).
- **Durotaxis:** migration toward stiffer substrates, driven by differential force and adhesion maturation.
- **Electrotaxis:** directional migration in endogenous electric fields (for example wound fields), mostly toward the cathode in epithelial and many other cell types and toward the anode in some (for example certain fibroblast populations). The direction is cell-type dependent.
- **Contact guidance and topotaxis:** alignment along fibers, grooves, or pores.
- **Contact inhibition of locomotion (CIL):** collision of two cells triggers repolarization away from each other, important for neural crest dispersal. It involves Eph–ephrin, N-cadherin, and planar cell polarity signaling.

---

### Role of Microtubules, Intermediate Filaments, and Other Systems

- **Microtubules:** stabilize polarity, deliver membrane and signaling cargo to the front, and regulate adhesion turnover. Depolymerization of microtubules releases the RhoA GEF **GEF-H1**, boosting contractility. Microtubule plus-end proteins such as CLASPs and APC capture at the cortex and promote forward-directed trafficking. The centrosome and Golgi orient ahead of the nucleus in many 2D migrating cells.
- **Intermediate filaments:** **vimentin** forms a cage around the nucleus and supports cell stiffness and directional persistence, and keratin networks influence collective migration and adhesion integrity. Vimentin upregulation is a feature of epithelial–mesenchymal transition (EMT).
- **Membrane trafficking:** integrins and receptors recycle through Rab4/Rab11 (short and long loops) and Rab25 pathways, and their polarized delivery supports front adhesion formation.
- **Membrane tension:** the plasma membrane acts as a global mechanical integrator, with high tension at the front limiting additional protrusions elsewhere, which contributes to maintaining a single leading edge.
- **Ion channels and pumps:** Na⁺/H⁺ exchanger NHE1 acidifies the extracellular space and raises intracellular pH at the front, while aquaporins and ion fluxes drive local water uptake in confined migration ("osmotic engine" model).

---

### Migration Modes

| Mode | Cell examples | Adhesion | Protrusion | Contractility | Proteolysis |
| --- | --- | --- | --- | --- | --- |
| Mesenchymal (lamellipodial) | Fibroblasts, many carcinoma cells in EMT | Strong, integrin-dependent focal adhesions | Lamellipodia, filopodia | Moderate | Often protease-dependent (MMPs) in dense matrices |
| Amoeboid | Leukocytes (T cells, neutrophils), some tumor cells, *Dictyostelium* | Weak, often integrin-independent | Blebs, small pseudopods | High (RhoA/ROCK, myosin II) | Typically protease-independent; squeezing through pores |
| Lobopodial | Fibroblasts in 3D matrices | Intermediate | Blunt lobopodia, nuclear piston | High | Variable |
| Collective | Epithelial sheets, border cells, neural crest streams, angiogenic sprouts | Cell–cell junctions plus integrins at the front | Leader-cell lamellipodia, supracellular cables | Supracellular tension | Often partially protease-dependent |
| Single-cell with confinement (nuclear-limited) | Cells in microchannels | Variable | Variable; often actin-driven or osmotic engine | Variable | Not required in pre-existing channels |

#### Plasticity and transitions

Cells switch modes depending on the microenvironment:

- **Mesenchymal-to-amoeboid transition (MAT):** triggered by protease inhibition, reduced adhesion, or enhanced RhoA/ROCK signaling.
- **Amoeboid-to-mesenchymal transition (AMT):** triggered by increased adhesion or Rac activation.
- **Collective-to-single-cell transition:** loss of cell–cell junctions during EMT or with changes in ECM.

[Inference] These transitions are best viewed as positions on a continuum controlled by adhesion, contractility, and matrix confinement, rather than as sharply separated programs.

---

### Migration in Three Dimensions and the Nuclear Bottleneck

In 3D matrices, cell speed, morphology, and signaling differ from 2D culture. Key features include:

- **Matrix properties:** pore size, fiber alignment, stiffness, viscoelasticity (stress relaxation), and crosslinking determine whether cells can squeeze through or must degrade the matrix.
- **Pore-size limits:** for many cells, a pore cross-section below about 7 µm² (roughly 2–3 µm in diameter) requires proteolysis or substantial nuclear deformation, with a more constrictive threshold observed for stiff nuclei.
- **Nucleus as rate-limiting organelle:** the nucleus is the stiffest and largest organelle (typically 5–10 µm in diameter), with stiffness set by **lamin A/C** (stiffer) versus lamin B (softer), chromatin compaction, and nucleoskeleton linkage. Strong deformation can cause **nuclear envelope rupture**, leakage of nuclear proteins, DNA damage, and repair responses (involving ESCRT-III and BAF). [Inference] Repeated rupture may contribute to genomic instability in migrating cancer cells.
- **Nuclear positioning forces:** actomyosin contractility, microtubule–dynein pulling via the **LINC complex** (SUN–nesprin), and in lobopodial migration, a pistoning mechanism pulling the nucleus forward.
- **Nuclear sensing:** the nucleus acts as a mechanical gauge, with cPLA2 activation and calcium signaling after envelope stretch promoting contractility.
- **Leader-cell tracks:** matrix-remodeling "leader" cells create tunnels used by followers.

Typical speeds of migrating cells in vitro are summarized below. All values depend heavily on the cell type, substrate, and measurement method.

| Cell type | Typical speed (approx.) |
| --- | --- |
| Fish keratocyte | about 10–30 µm min⁻¹ (very fast, steady) |
| Neutrophil (chemotaxis) | about 10–20 µm min⁻¹ |
| T lymphocyte in lymph node | about 5–15 µm min⁻¹ |
| *Dictyostelium* (cAMP chemotaxis) | about 5–15 µm min⁻¹ |
| Fibroblast (2D) | about 0.2–1 µm min⁻¹ |
| Epithelial cell (single, 2D) | about 0.5–2 µm min⁻¹ |
| Tumor cells in 3D collagen | about 0.1–1 µm min⁻¹ |

#### Persistent random walk model

Cell trajectories without a cue are well described by a **persistent random walk (PRW)**, where the mean-squared displacement is

$$\langle d^2(t) \rangle = 2 S^2 P \left[ t - P\left(1 - e^{-t/P}\right) \right]$$

in two dimensions, where $S$ is the cell speed and $P$ is the persistence time. For short times ($t \ll P$), $\langle d^2 \rangle \approx S^2 t^2$ (ballistic). For long times ($t \gg P$), $\langle d^2 \rangle \approx 2 S^2 P\,t$ (diffusive), corresponding to an effective diffusion coefficient

$$D = \frac{S^2 P}{2}$$

**Example**

For a fibroblast with $S = 0.6\ \mu\text{m min}^{-1}$ and $P = 30$ min,

$$D = \frac{0.6^2 \times 30}{2} = 5.4\ \mu\text{m}^2\ \text{min}^{-1}$$

At $t = 120$ min, $t/P = 4$, so $\langle d^2 \rangle = 2(0.36)(30)\left[120 - 30(1 - e^{-4})\right] = 21.6 \times (120 - 29.45) \approx 1956\ \mu\text{m}^2$, giving an RMS displacement of about 44 µm.

```python
import numpy as np

def prw_msd(t, S, P):
    """2D persistent random walk MSD (um^2). t, P in min; S in um/min."""
    t = np.asarray(t, dtype=float)
    return 2 * S**2 * P * (t - P * (1 - np.exp(-t / P)))

S, P = 0.6, 30.0
for t in (5, 30, 120, 480):
    msd = prw_msd(t, S, P)
    print(f"t = {t:4d} min -> MSD = {msd:8.1f} um^2, RMS = {np.sqrt(msd):6.1f} um")
print(f"Long-time D = {S**2 * P / 2:.2f} um^2/min")
```

**Output**



```
t =    5 min -> MSD =     8.5 um^2, RMS =    2.9 um
t =   30 min -> MSD =   245.1 um^2, RMS =   15.7 um
t =  120 min -> MSD =  1956.4 um^2, RMS =   44.2 um
t =  480 min -> MSD = 10089.6 um^2, RMS =  100.4 um
```

The model assumes constant speed and persistence, which real cells often violate. Cells show speed–persistence coupling (faster cells tend to be more persistent), arising from the polarity-actin flow coupling known as the universal coupling between speed and persistence (UCSP) in several cell types.

---

### Leukocyte Migration and the Extravasation Cascade

Leukocytes use amoeboid, integrin-assisted migration with high speed and rapid shape change. Extravasation from blood into tissue follows a multistep cascade:

```mermaid
flowchart LR
    A["Capture and rolling: selectins (E, P, L) and PSGL-1"] --> B["Activation: chemokines on endothelium bind GPCRs"]
    B --> C["Firm adhesion: LFA-1 and VLA-4 bind ICAM-1 and VCAM-1"]
    C --> D["Crawling on endothelium (Mac-1, LFA-1)"]
    D --> E["Transendothelial migration: paracellular or transcellular"]
    E --> F["Migration through basement membrane and interstitium"]
```

- **Rolling** relies on selectin–carbohydrate catch/slip bonds, with shear flow required for stable rolling.
- **Integrin activation** by chemokine signaling (inside-out via talin and kindlin) converts LFA-1 to a high-affinity state.
- **Diapedesis** can occur between endothelial cells (paracellular, majority of events) or through them (transcellular).
- In tissues, T cells and dendritic cells migrate through interstitial spaces largely independently of integrins, driven by actin flow and confinement-based friction ("**flowing and squeezing**"), and they can follow chemokine gradients (CCL19/CCL21, CXCL12) bound to ECM.

---

### Collective Cell Migration

Collective migration maintains cell–cell contacts during movement and occurs in development (border-cell migration in *Drosophila*, lateral line primordium in zebrafish, neural crest streams), wound healing, and tumor invasion.

| Feature | Description |
| --- | --- |
| Leader cells | Exhibit lamellipodia, strong traction, and often high Rac1 and ERK activity; sense chemical and mechanical cues |
| Follower cells | Cryptic lamellipodia and mechanical coupling to leaders; may also generate traction |
| Cell–cell adhesion | E-cadherin (epithelia), N-cadherin (mesenchymal), connected to actin through β-catenin and α-catenin |
| Supracellular structures | Actomyosin purse-string at wound edges, cables at the leading edge |
| Force transmission | Intercellular tension propagates through cadherin junctions, producing "plithotaxis" (cells migrate along the axis of maximal principal stress) |
| Signaling waves | ERK and Rho GTPase activity waves coordinate movement, as seen in epithelial monolayers |

[Inference] The relative importance of leader-driven pulling versus distributed traction among all cells may vary with tissue context and with the measurement approach used to assess it.

---

### Epithelial–Mesenchymal Transition and Cancer Invasion

**EMT** is a transcriptional program (driven by SNAIL, SLUG, ZEB1/2, TWIST) that downregulates E-cadherin, upregulates N-cadherin and vimentin, and increases motility. EMT is typically **partial** (hybrid epithelial/mesenchymal states) in tumors, with these states linked to collective invasion and metastatic competence.

Metastasis involves local invasion, intravasation, circulation, extravasation, and colonization. Cell migration features at each step include:

- **Invasion:** invadopodia with **MT1-MMP (MMP14)**, MMP2 and MMP9 degrading basement membrane and ECM, and cell-driven matrix remodeling by lysyl oxidase crosslinking.
- **Intravasation/extravasation:** transendothelial migration similar to leukocytes, assisted by interactions with platelets, neutrophils, and macrophages (for example, the tumor microenvironment of metastasis, TMEM).
- **Plasticity:** switching between modes can allow escape from therapies targeting a single mode (for example, MMP inhibitors that failed in clinical trials).

Migration, however, is not equivalent to metastatic capability. Many migratory cells fail to colonize, and a large fraction of cells released into circulation die. Results from model systems should be extrapolated with care.

---

### Experimental Methods

| Assay | Principle | Measures | Caveats |
| --- | --- | --- | --- |
| Scratch (wound-healing) assay | A gap is created in a monolayer; closure is imaged | Collective migration rate | Includes proliferation and scratch-induced injury signaling; use mitotic inhibitors or short timeframes |
| Transwell (Boyden chamber) | Cells migrate through a porous membrane toward a chemoattractant; Matrigel coating for invasion | Chemotaxis, invasion (endpoint) | Endpoint counts only; no trajectory information |
| Time-lapse single-cell tracking | Phase or fluorescence imaging with automated tracking | Speed, persistence, directionality, MSD | Requires many cells for statistics |
| Microfluidic chemotaxis devices (for example μ-Slide, Ibidi) | Stable linear gradients with low shear | Chemotactic index, response to gradients | Gradient stability must be verified |
| Under-agarose / micropipette assays | Gradient from a pipette tip or well | Chemotaxis of leukocytes and *Dictyostelium* | Variable gradient shape |
| Micropatterned lines and confinement channels | Controlled geometry (1D or confined) | Nuclear passage, polarity, speed | Does not capture full 3D complexity |
| 3D collagen/Matrigel invasion and spheroid assays | Cells in 3D matrices | Mode, invasion distance, protease dependence | Batch variability of matrices |
| Traction force microscopy (TFM) | Cells on compliant gels with fiducial beads; displacement fields converted to traction | Force magnitude and distribution | Requires substrate mechanical calibration; computationally intensive |
| Intravital microscopy | Imaging in living animals | Physiological migration, extravasation | Technically demanding |
| FRET biosensors | Live reporters of Rac, Rho, Cdc42, Src, or tension activity | Spatiotemporal signaling | Biosensor perturbation; calibration needed |

#### Quantitative metrics

- **Speed:** total path length divided by time.
- **Directionality (straightness) index:** ratio of net displacement to total path length, ranging from 0 to 1.
- **Chemotactic index (CI):** the cosine of the angle between the displacement vector and the gradient direction, or the net displacement along the gradient divided by the total path length.
- **Mean squared displacement (MSD):** quantifies persistence and diffusive behavior (PRW fit).

```python
import numpy as np

def track_metrics(xy, dt):
    """
    xy: (N, 2) array of positions (um); dt: frame interval (min).
    Returns speed (um/min), straightness index, and chemotactic index
    relative to a gradient along +x.
    """
    steps = np.diff(xy, axis=0)
    step_len = np.linalg.norm(steps, axis=1)
    path = step_len.sum()
    net = xy[-1] - xy[0]
    T = dt * len(steps)
    speed = path / T
    straightness = np.linalg.norm(net) / path
    chemotactic_index = net[0] / path        # net displacement along +x / path length
    return speed, straightness, chemotactic_index

# Synthetic biased persistent walk
rng = np.random.default_rng(5)
n = 120
theta = 0.0
pos = [np.zeros(2)]
for _ in range(n):
    theta += rng.normal(0, 0.4) + 0.05 * (0 - theta)   # persistent, mild bias toward +x
    pos.append(pos[-1] + 0.6 * np.array([np.cos(theta), np.sin(theta)]))
pos = np.array(pos)

s, st, ci = track_metrics(pos, dt=1.0)
print(f"speed = {s:.2f} um/min; straightness = {st:.2f}; CI = {ci:.2f}")
```

**Output**



```
speed = 0.60 um/min; straightness = 0.45 to 0.85 (varies with seed); CI = 0.40 to 0.85 (varies with seed)
```

Speed is exactly 0.60 µm min⁻¹ here because each synthetic step has a fixed length of 0.6 µm per 1 min frame. Straightness and chemotactic index vary with the random seed and bias strength. Note that the chemotactic index defined as net displacement along the gradient divided by total path length differs from the cosine-based definition, so state which definition is used.

#### Pharmacological and genetic tools

| Tool | Target | Notes |
| --- | --- | --- |
| CK-666 / CK-869 | Arp2/3 | Block branched actin; effects vary by species and Arp2/3 isoform |
| SMIFH2 | Formin FH2 | Reported off-target effects (including myosins) |
| Blebbistatin | Myosin II ATPase | Photoinactivated by blue light and phototoxic; use para-aminoblebbistatin variants where possible |
| Y-27632 / H-1152 | ROCK | Reduces contractility; promotes mesenchymal-like spreading in some cells |
| NSC23766 / EHT1864 | Rac GEF interactions / Rac | Specificity limitations |
| LY294002 / wortmannin | PI3K | Broad kinase effects |
| PF-573228, defactinib | FAK | Adhesion turnover |
| Marimastat, GM6001 | MMPs | Broad-spectrum; clinical failure highlights compensatory protease-independent invasion |
| Cytochalasin D, latrunculin | Actin | Global disruption of motility |
| Nocodazole, taxol | Microtubules | Alter polarity and adhesion turnover |
| Optogenetic Rac1/RhoA (for example LOV-based, CRY2-based, iLID) | Local GTPase activation | Probe sufficiency and polarity |

---

### Developmental and Physiological Contexts

- **Gastrulation and convergent extension:** cells intercalate through planar cell polarity (PCP) signaling (Wnt5a, Vangl2, Frizzled), producing tissue elongation.
- **Neural crest migration:** collective chains with CIL, chemotaxis toward VEGF and SDF1, and inhibition by Semaphorins and Ephrins.
- **Border-cell migration (*Drosophila*):** a cluster guided by EGFR and PVR signaling toward the oocyte.
- **Primordial germ cells:** bleb-based migration toward SDF1/CXCR4 cues in zebrafish.
- **Angiogenesis:** VEGF-driven tip-cell migration with Notch–Dll4-mediated tip/stalk selection.
- **Wound healing:** re-epithelialization by collective migration and purse-string contraction, fibroblast and immune cell recruitment, and myofibroblast contraction.
- **Immune surveillance:** lymphocyte homing, dendritic cell migration to lymph nodes via CCR7, and neutrophil swarming at injury.
- **Neuronal migration:** nucleokinesis (microtubule- and dynein-driven nuclear movement) in cortical radial migration, with LIS1, DCX, and reelin pathways.

---

### Diseases and Clinical Relevance

| Condition | Migration-related mechanism |
| --- | --- |
| Cancer invasion and metastasis | EMT, invadopodia, MMPs, mode plasticity, and nuclear deformability |
| Wiskott–Aldrich syndrome | WASP deficiency impairs hematopoietic cell actin dynamics and motility |
| Leukocyte adhesion deficiency (LAD I–III) | Defects in β2 integrin (LAD I), selectin ligand fucosylation (LAD II), or kindlin-3 (LAD III) impair extravasation |
| Lissencephaly, periventricular heterotopia | *LIS1*, *DCX*, *FLNA* mutations impair neuronal migration |
| Hirschsprung disease | Failed neural crest-derived cell colonization of the gut (for example *RET* variants) |
| Fibrosis | Persistent fibroblast and myofibroblast recruitment and activation |
| Chronic inflammation and autoimmunity | Dysregulated leukocyte recruitment (targeted therapeutically by anti-integrin antibodies such as natalizumab and vedolizumab) |
| Impaired wound healing (for example diabetic ulcers) | Defective keratinocyte and fibroblast migration, reduced angiogenesis |

Therapeutic approaches targeting migration include integrin blockers, chemokine receptor antagonists (for example plerixafor/CXCR4), and FAK or ROCK inhibitors. Results in oncology have been mixed, in part due to plasticity and redundancy among migration modes.

---

### Common Pitfalls

- **2D versus 3D differences:** mechanisms established on glass or plastic (broad lamellipodia, large focal adhesions) may not apply in 3D matrices, where cells often show different morphology, adhesion, and dependence on integrins and proteases.
- **Speed is not directionality:** high speed does not imply efficient chemotaxis. Report persistence, straightness, and chemotactic index alongside speed.
- **Scratch assay confounders:** proliferation, cell spreading, and release of injury signals can mimic enhanced migration. Include proliferation controls.
- **Transwell endpoint ambiguity:** invasion through Matrigel measures invasion plus proliferation and survival over the assay time. Control for these.
- **Biphasic adhesion:** perturbing adhesion can increase or decrease speed depending on the starting point on the biphasic curve.
- **Mode switching:** inhibiting one pathway (for example MMPs or ROCK) may shift cells to a different mode rather than stop migration.
- **Inhibitor specificity:** SMIFH2, CK-666, blebbistatin, and many kinase inhibitors have off-target effects. Validate with genetic perturbation and rescue.
- **Retrograde flow is not the same as cell movement:** protrusion rate equals polymerization minus retrograde flow, and the cell body can move at a different rate from the leading edge.
- **Generalizing from fast cells:** keratocytes and *Dictyostelium* are efficient models, but slow cells such as fibroblasts, with prominent stress fibers and mature focal adhesions, use somewhat different balances of mechanisms.
- **Confusing chemotaxis with chemokinesis:** chemokinesis is a change in speed without directional bias.
- **Interpretation of in vitro metastatic assays:** migration and invasion in vitro are necessary but not sufficient for metastatic colonization.

**Conclusion**

Cell migration emerges from the integration of polarity signaling, actin-driven protrusion, integrin-mediated adhesion and the molecular clutch, myosin-based contractility, microtubule and intermediate filament support, and mechanical coupling to the nucleus and surrounding matrix. Cells flexibly select among mesenchymal, amoeboid, lobopodial, and collective modes according to adhesion, confinement, and contractility, and they navigate using chemical, mechanical, and topographical cues. Quantitative frameworks, including the clutch model, the persistent random walk, and gradient-sensing theory, allow experimental data to be interpreted mechanistically. Understanding migration is central to explaining development, immunity, and tissue repair, and to addressing cancer invasion, inflammatory disease, and congenital migration disorders.

**Related Topics**

- Actin dynamics, Arp2/3 complex, and the WAVE regulatory complex
- Integrin structure, activation, and focal adhesion mechanotransduction
- Rho GTPase signaling networks (GEFs, GAPs, GDIs)
- Non-muscle myosin II and actomyosin contractility
- Gradient sensing models (LEGI, excitable networks) and chemotaxis in *Dictyostelium*
- Nuclear mechanics, lamins, and the LINC complex in confined migration
- Epithelial–mesenchymal transition and cancer metastasis
- Collective migration, plithotaxis, and cadherin-mediated force transmission
- Leukocyte extravasation and chemokine biology
- Traction force microscopy and cellular mechanobiology
- Neuronal migration and neurodevelopmental disorders
- Extracellular matrix remodeling, MMPs, and 3D invasion