## Biomolecular Condensates


### Overview

**Biomolecular condensates** are membraneless compartments that concentrate specific proteins, nucleic acids, and other molecules relative to the surrounding cytoplasm or nucleoplasm. They typically range from about 100 nm to several micrometers in size. They form through physical processes such as **liquid–liquid phase separation (LLPS)**, in which a homogeneous solution demixes into a dense phase and a dilute phase. This is often coupled to **percolation**, in which reversible multivalent interactions build a system-spanning molecular network. Condensates are also called membraneless organelles, granules, bodies, or droplets, depending on context and history.

**Key Points**

- Condensates organize biochemistry in space without a lipid membrane. Their boundary is a phase interface, not a bilayer.
- Formation is driven by **multivalent, weak, reversible interactions**. Typical sources are intrinsically disordered regions (IDRs), folded interaction domains, and RNA. An IDR is a protein segment that lacks a stable tertiary structure.
- Formation is controlled by concentration, temperature, ionic strength, pH, post-translational modifications (PTMs), RNA levels, ATP, and active (energy-consuming) processes.
- Condensates range from fluid droplets to viscoelastic gels, glasses, and solid-like assemblies. Material state can change with time (**maturation or aging**).
- Reported functions include accelerating or inhibiting reactions, sequestering molecules, buffering concentration noise, forming selective permeability barriers, exerting mechanical forces, and sensing stress.
- Dysregulated condensates are linked to neurodegeneration, cancer, and viral infection.
- The field has real controversies. Condensate formation in cells is hard to prove, "phase separation" is sometimes used loosely, and the functional necessity of many condensates is not established.

---

### Historical Context

| Period | Development |
| --- | --- |
| 1830s–1890s | Early microscopists described the nucleolus and other cellular bodies. E. B. Wilson (1899) proposed that cytoplasm behaves like a foam or emulsion. |
| 1920s–1950s | Oparin and others studied **coacervates** (liquid droplets formed from oppositely charged polymers) as models for protocells. The term "coacervation" was introduced by Bungenberg de Jong and Kruyt in 1929. |
| 1980s–1990s | Flory–Huggins and related polymer theories were applied to proteins and gels. Cytoplasmic structure was debated in terms of gels and sols. |
| 2009 | Brangwynne, Hyman, and colleagues showed that *C. elegans* **P granules** are liquid-like (they drip, fuse, and wet surfaces). |
| 2011 | Brangwynne, Mitchison, and Hyman reported that nucleoli behave as liquid droplets with measurable viscosity and surface tension. |
| 2012 | Li, Rosen, and colleagues showed that multivalent SH3 domain and proline-rich motif (PRM) polymers undergo sharp phase transitions that depend on valence. Kato, McKnight, and colleagues reported that low-complexity domains form hydrogels. |
| 2015 | FUS and hnRNPA1 were shown to undergo liquid-to-solid transitions that are accelerated by ALS-linked mutations (Patel et al.; Molliex et al.). |
| 2016–2017 | Banani, Rosen, and colleagues formalized the scaffold–client model. The term "biomolecular condensates" was popularized (Banani et al., 2017). Heterochromatin protein 1 (HP1) was reported to phase separate (Larson et al.; Strom et al.). |
| 2018 | Transcriptional condensates at super-enhancers were reported (Sabari et al.; Cho et al.; Boija et al.). Optogenetic tools (optoDroplets, Corelets) enabled controlled condensation in living cells. |
| 2019–present | Emphasis shifted to rigorous criteria, multicomponent thermodynamics, viscoelasticity, active processes, condensate-targeting drug discovery, and engineering of synthetic condensates. |

---

### Terminology and Distinctions

| Term | Meaning |
| --- | --- |
| **Phase separation (LLPS)** | Thermodynamic demixing into two (or more) coexisting liquid phases of different composition. |
| **Percolation (gelation)** | Formation of a system-spanning network of reversible bonds. It can occur with or without a large change in density. |
| **Phase separation coupled to percolation (PSCP)** | A framework in which a density transition and a network (connectivity) transition occur together. It is widely used for multivalent associative polymers. |
| **Condensate** | The resulting structure. The term is agnostic about the mechanism. |
| **Scaffold** | A component required for condensate formation. |
| **Client** | A component that partitions into the condensate but is not required for its formation. |
| **Regulator** | A component that tunes assembly or properties (for example, a kinase or helicase). |
| **Saturation concentration ($c_{sat}$)** | The dilute-phase concentration at which a component coexists with the dense phase. |
| **Partition coefficient ($K$)** | The ratio of a component's concentration in the dense phase to that in the dilute phase. |
| **Membraneless organelle** | A functional label for a defined, named condensate such as the nucleolus. |
| **Aggregate or amyloid** | An ordered or irreversibly assembled solid state, typically not exchanging freely with the surroundings. |

**Condensates versus protein aggregates**

| Feature | Liquid-like condensate | Amyloid or irreversible aggregate |
| --- | --- | --- |
| Internal order | Disordered, dynamic network | Cross-β or other ordered structure |
| Exchange with surroundings | Typically rapid to moderate | Very slow or absent |
| Reversibility | Usually reversible by changing concentration, temperature, or PTMs | Often irreversible |
| Shape | Spherical when fluid, because of interfacial tension | Fibrillar or irregular |
| Concentration dependence | Typically a sharp threshold ($c_{sat}$) | Often a nucleation barrier and lag phase |

Condensates can mature into aggregate-like states, so the boundary is not always sharp.

---

### Physical Principles

#### Thermodynamics of Demixing

The classic mean-field description of a polymer (chain length $N$) in solvent is the **Flory–Huggins** model. The free energy of mixing per lattice site, in units of $k_BT$, is:

$$\frac{f(\phi)}{k_BT} = \frac{\phi}{N}\ln\phi + (1-\phi)\ln(1-\phi) + \chi\,\phi(1-\phi)$$

Here $\phi$ is the volume fraction of the polymer. The first two terms are mixing entropy, which favors a homogeneous solution. $\chi$ is the Flory interaction parameter, which captures the net energetic preference of polymer for polymer over polymer for solvent. A larger $\chi$ favors demixing. Because $\chi$ often varies roughly as $A + B/T$, many systems show an **upper critical solution temperature (UCST)**, where phase separation occurs on cooling. Others, such as many elastin-like and hydrophobic-driven systems, show a **lower critical solution temperature (LCST)**, where phase separation occurs on heating.

Key boundaries on the phase diagram:

- The **binodal (coexistence curve)** is defined by equal chemical potentials and equal osmotic pressure in the two phases. Compositions outside the binodal are single-phase.
- The **spinodal** is where the curvature of the free energy changes sign:

$$\frac{\partial^2 f}{\partial\phi^2}=0 \;\Rightarrow\; \chi_s(\phi)=\frac{1}{2}\left(\frac{1}{N\phi}+\frac{1}{1-\phi}\right)$$

- The **critical point** is where the binodal and spinodal meet. For this model:

$$\chi_c=\frac{1}{2}\left(1+\frac{1}{\sqrt{N}}\right)^2,\qquad \phi_c=\frac{1}{1+\sqrt{N}}$$

Between the binodal and spinodal, a homogeneous solution is **metastable**. Phase separation needs a nucleation event that overcomes a free-energy barrier. Inside the spinodal, the solution is **unstable** and demixes spontaneously by **spinodal decomposition**, giving an interconnected pattern that coarsens.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 520" width="920" height="520" font-family="Arial, Helvetica, sans-serif" font-size="14">
<title>Condensate Phase Diagram (svg_diagram)</title>
<rect width="920" height="520" fill="#ffffff" />
<text x="460" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#0d47a1">Condensate Phase Diagram: Binodal and Spinodal (svg_diagram)</text>
<text x="425" y="78" text-anchor="middle" font-size="13" fill="#212121">Two-phase region (inside the binodal)</text>
<path d="M150 90 C185 200 270 300 330 300 C420 300 620 200 700 90 Z" fill="#cfe8fc" stroke="none" />
<path d="M240 90 C265 200 300 300 330 300 C380 300 480 200 520 90 Z" fill="#7fb8ea" stroke="none" />
<path d="M150 90 C185 200 270 300 330 300 C420 300 620 200 700 90" fill="none" stroke="#0d47a1" stroke-width="3" />
<path d="M240 90 C265 200 300 300 330 300 C380 300 480 200 520 90" fill="none" stroke="#b71c1c" stroke-width="2.5" stroke-dasharray="7,5" />
<line x1="110" y1="440" x2="110" y2="60" stroke="#212121" stroke-width="2" marker-end="url(#arr)" />
<line x1="110" y1="440" x2="740" y2="440" stroke="#212121" stroke-width="2" marker-end="url(#arr)" />
<line x1="184.5" y1="170" x2="184.5" y2="440" stroke="#616161" stroke-width="1.5" stroke-dasharray="3,4" />
<line x1="621" y1="170" x2="621" y2="440" stroke="#616161" stroke-width="1.5" stroke-dasharray="3,4" />
<line x1="184.5" y1="170" x2="621" y2="170" stroke="#212121" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="184.5" cy="170" r="5" fill="#d84315" stroke="#212121" />
<circle cx="621" cy="170" r="5" fill="#d84315" stroke="#212121" />
<polygon points="300,163 307,170 300,177 293,170" fill="#ffffff" stroke="#212121" stroke-width="1.5" />
<text x="300" y="196" text-anchor="middle" font-size="13" fill="#0b2a4a">c_tot</text>
<text x="402" y="162" text-anchor="middle" font-size="13" fill="#0b2a4a">tie line</text>
<circle cx="330" cy="300" r="6" fill="#e53935" stroke="#212121" />
<text x="330" y="326" text-anchor="middle" font-size="13" fill="#212121">Critical point</text>
<text x="330" y="400" text-anchor="middle" font-size="13" font-style="italic" fill="#555555">Homogeneous (one phase)</text>
<text x="184.5" y="462" text-anchor="middle" font-size="13" fill="#212121">c_sat</text>
<text x="621" y="462" text-anchor="middle" font-size="13" fill="#212121">c_dense</text>
<text x="425" y="490" text-anchor="middle" font-size="14" fill="#212121">Macromolecule concentration (increasing →)</text>
<text x="40" y="250" text-anchor="middle" font-size="14" fill="#212121" transform="rotate(-90 40 250)">Interaction strength (chi, or 1/T) →</text>
<rect x="645" y="255" width="265" height="150" fill="#ffffff" stroke="#9e9e9e" />
<rect x="657" y="270" width="22" height="14" fill="#cfe8fc" stroke="#0d47a1" />
<text x="688" y="282" font-size="13" fill="#212121">Metastable: nucleation, growth</text>
<rect x="657" y="298" width="22" height="14" fill="#7fb8ea" stroke="#0d47a1" />
<text x="688" y="310" font-size="13" fill="#212121">Unstable: spinodal decomposition</text>
<rect x="657" y="326" width="22" height="14" fill="#ffffff" stroke="#9e9e9e" />
<text x="688" y="338" font-size="13" fill="#212121">One phase: homogeneous</text>
<line x1="657" y1="362" x2="679" y2="362" stroke="#0d47a1" stroke-width="3" />
<text x="688" y="366" font-size="13" fill="#212121">Binodal (coexistence)</text>
<line x1="657" y1="388" x2="679" y2="388" stroke="#b71c1c" stroke-width="2.5" stroke-dasharray="7,5" />
<text x="688" y="392" font-size="13" fill="#212121">Spinodal</text>
<text x="460" y="510" text-anchor="middle" font-size="12" fill="#616161">Schematic only: curve shapes and positions are illustrative.</text>
</svg>

**Lever rule.** For a total concentration $c_{tot}$ between $c_{sat}$ and $c_{dense}$, the fraction of the sample volume occupied by the dense phase is:

$$\frac{V_{dense}}{V_{total}}=\frac{c_{tot}-c_{sat}}{c_{dense}-c_{sat}}$$

**Transfer free energy.** The partition coefficient $K=c_{dense}/c_{dilute}$ relates to the free energy of moving a molecule from the dilute to the dense phase:

$$\Delta G_{transfer}=-RT\ln K$$

#### Nucleation, Growth, and Coarsening

In classical nucleation theory, the free-energy barrier for forming a droplet of dense phase is:

$$\Delta G^{*}=\frac{16\pi\gamma^{3}}{3\,|\Delta g_v|^{2}},\qquad r^{*}=\frac{2\gamma}{|\Delta g_v|}$$

Here $\gamma$ is interfacial tension, $|\Delta g_v|$ is the free-energy gain per unit volume of dense phase, and $r^{*}$ is the critical nucleus radius. The driving force grows with supersaturation $S=c/c_{sat}$ (roughly $k_BT\ln S$ per molecule in dilute-limit approximations). Nucleation can be heterogeneous, catalyzed by surfaces, chromatin, RNA, or membranes, which lowers the barrier and positions condensates.

After nucleation, droplets grow by monomer addition and **coalesce** (fuse). Small droplets can also dissolve while large ones grow, a process called **Ostwald ripening**. The Lifshitz–Slyozov–Wagner (LSW) theory predicts that the mean radius cubed grows linearly with time:

$$\langle R\rangle^{3}-\langle R_0\rangle^{3}=k\,t$$

The Laplace pressure inside a spherical droplet is $\Delta P = 2\gamma/R$. Many cellular condensate populations stay small and monodisperse, which suggests that ripening and coalescence are suppressed in cells. Proposed reasons include the elastic cytoskeleton or chromatin network, surface-active components, and active (energy-consuming) reactions. The relative importance of these mechanisms is not settled [Inference].

#### Material Properties

- **Viscosity ($\eta$)** reflects resistance to flow. Reported values for cellular and reconstituted condensates range widely, from roughly 10-fold to over $10^4$-fold the viscosity of water (water is about 0.9 mPa·s at 25 °C). Values vary by system, method, and temperature.
- **Interfacial (surface) tension ($\gamma$)** is generally very low, commonly of order 1 µN/m or below for many reported systems. For comparison, the water–air interface is about 72 mN/m.
- **Viscoelasticity.** Many condensates behave as Maxwell-type viscoelastic fluids, elastic at short times and viscous at long times. The viscosity is related to the plateau modulus $G$ and the stress relaxation time $\tau_R$ by $\eta \approx G\,\tau_R$.
- **Fusion timescale.** Two fluid droplets of characteristic size $\ell$ fuse and relax to a sphere with a timescale of roughly $\tau \approx \eta\,\ell/\gamma$, the "inverse capillary velocity" scaling.
- **Diffusion.** For a probe of hydrodynamic radius $r_h$, the Stokes–Einstein relation $D=\dfrac{k_BT}{6\pi\eta r_h}$ gives an order-of-magnitude link between diffusion and viscosity. It is approximate in crowded, heterogeneous media.

#### Stickers and Spacers

The **stickers-and-spacers** framework treats scaffolds as associative polymers.

- **Stickers** are residues or motifs that make specific, reversible, attractive contacts (for example, aromatic residues, arginines, or folded interaction domains).
- **Spacers** are the segments between stickers. They modulate chain solubility, flexibility, and the effective interaction volume. Gly/Ser-rich spacers tend to favor condensation by giving stickers the freedom to find partners, while highly solvophilic spacers can oppose it.
- **Valence** (the number of stickers per molecule) controls both the saturation concentration and the capacity to form networks.

For percolation in the Flory–Stockmayer mean-field picture, a network of molecules with $f$ equivalent stickers (functionality) becomes system-spanning when the fraction $p$ of stickers engaged in bonds reaches:

$$p_c=\frac{1}{f-1}$$

For $f=2$ (linear chains) the threshold is 1, so no network forms. For $f=3, 4, 6$ the thresholds are 0.5, 0.33, and 0.2. Increasing valence therefore lowers the interaction strength or concentration needed to form a network. The SH3–PRM system of Li and colleagues (2012) experimentally showed that raising valence lowers the concentration needed for phase transitions.

#### Multicomponent Systems

Cells are multicomponent. Several consequences follow.

- Under the Gibbs phase rule at fixed temperature and pressure, the number of coexisting phases cannot exceed the number of components. With many components, the dilute-phase concentration of a scaffold is not necessarily fixed at a single $c_{sat}$, and measured dilute-phase concentrations can change with total expression level (reported for intracellular condensates by Riback et al., 2020).
- **Clients** partition according to their affinities for the scaffolds. The enrichment of a client depends on the relative strength of its contacts in the two phases.
- **Immiscible phases** can nest or layer. The nucleolus has three layers (fibrillar center, dense fibrillar component, granular component) that are consistent with coexisting liquid phases of different surface tensions (Feric et al., 2016).
- **RNA reentrant behavior.** At low RNA-to-protein ratios, RNA can promote condensation by supplying multivalent charge. At high ratios, the RNA can oversaturate protein binding sites and dissolve the condensate. This "reentrant" behavior helps explain how transcription and RNA levels can tune nuclear condensates.

#### Non-Equilibrium and Active Processes

Cells constantly consume ATP. **Chemically active droplets** are droplets in which reactions inside or outside the droplet convert components between phase-separating and non-phase-separating states, which can control droplet size, number, and positioning. Energy-consuming enzymes such as DEAD-box helicases, kinases and phosphatases, and PARP enzymes can therefore tune condensate dynamics beyond what equilibrium thermodynamics predicts.

---

### Molecular Grammar

#### Interaction Types

| Interaction | Typical groups | Examples |
| --- | --- | --- |
| **Cation–π** | Arg or Lys with Tyr, Phe, Trp | Arg/Tyr contacts in FUS-family proteins and in the DEAD-box protein DDX4 (Ddx4) |
| **π–π stacking** | Aromatic side chains, nucleobases | Prion-like domains of hnRNPA1 and FUS |
| **Electrostatic (charge–charge)** | Arg/Lys versus Asp/Glu, RNA phosphates | Complex coacervation of proteins with RNA, charge-patterned IDRs |
| **Hydrophobic** | Aliphatic and aromatic residues | Elastin-like polypeptides, LCST-type behavior |
| **Hydrogen bonding and dipole** | Gln, Asn, Ser, Gly, backbone | Polar low-complexity domains |
| **Modular domain–motif** | SH3–PRM, SUMO–SIM, PDZ–ligand | Synthetic and signaling condensates, PML nuclear bodies |
| **Oligomerization** | Coiled coils, dimerization domains | The NTF2-like dimerization domain of G3BP1/2 in stress granules |
| **Base pairing and stacking** | RNA–RNA | Repeat-expansion RNAs, RNA contributions to stress granules |

#### Sequence Features

- **Intrinsically disordered regions (IDRs)** and **low-complexity domains (LCDs)** are enriched in a small set of amino acids (Gly, Ser, Gln, Asn, Tyr, Arg, and others). They provide many weak, distributed contacts.
- **Prion-like domains (PLDs)** are Gln/Asn-rich LCDs similar to yeast prion domains. In hnRNPA1 and FUS-family proteins, aromatic residues act as stickers. Martin et al. (2020) reported that the number and patterning of aromatic residues determine PLD phase behavior.
- **RGG/RG regions** are rich in Arg and Gly. Arg residues pair with Tyr in prion-like domains. Wang et al. (2018) proposed that Tyr and Arg are the principal stickers for FUS-family proteins. Arginine methylation tends to weaken these interactions.
- **Charge patterning** matters. A sequence with oppositely charged residues segregated into blocks interacts more strongly than one with the same overall charge evenly mixed. Common descriptors include $\kappa$ (charge patterning) and sequence charge decoration (SCD).
- **Folded domains** with multiple binding sites (for example, SH3 domains, RNA-recognition motifs (RRMs), SUMO-interacting motifs) supply high-affinity or specific stickers.
- **RNA** supplies polyanionic charge, base stacking, and RNA–RNA interactions. Long RNAs act as multivalent scaffolds, and RNA sequence and structure influence which proteins join.

---

### Regulation of Condensate Assembly and Dissolution

| Regulator | Mechanism and examples |
| --- | --- |
| **Concentration** | Condensates assemble above $c_{sat}$. Expression level, degradation, and nuclear–cytoplasmic partitioning change local concentrations. |
| **Phosphorylation** | Adds negative charge and bulk. It can promote assembly (for some signaling scaffolds) or dissolve condensates (for example, phosphorylation of FUS or TDP-43 regions in some contexts). Kinases such as DYRK3 are reported to dissolve several condensate types at mitosis. |
| **Arginine methylation** | PRMT-mediated methylation of RGG regions weakens cation–π interactions in FUS-family proteins. |
| **Other PTMs** | Acetylation, SUMOylation, ubiquitination, and ADP-ribosylation (PARylation) can alter valence or charge. |
| **RNA** | RNA concentration and type determine nucleation and reentrant dissolution. Transcription and RNA processing feed back on nuclear condensates (Henninger et al., 2021 reported RNA-mediated feedback on transcriptional condensates). |
| **ATP** | At millimolar concentrations, ATP can act as a hydrotrope (a molecule that increases solubility of hydrophobic or aromatic species) and dissolve some condensates (Patel et al., 2017). ATP also fuels helicases and kinases. |
| **Helicases and ATPases** | DEAD-box helicases (for example, DDX3X, Ded1p) and AAA+ ATPases regulate RNA-containing and aggregation-prone condensates. |
| **Chaperones and import receptors** | Heat shock proteins (Hsp70 and Hsp40 families) and nuclear-import receptors such as karyopherin-β2 can suppress or reverse aberrant FUS-family condensates (Guo et al., 2018; Hofweber et al., 2018). |
| **Temperature and pH** | UCST- and LCST-type behavior make some condensates temperature sensors. Acidification promotes stress granule-like assemblies in yeast. |
| **Ionic strength** | Shields electrostatic interactions. Salt typically weakens charge-driven condensation but can strengthen hydrophobic or aromatic-driven condensation. |
| **Surfaces and scaffolds** | Chromatin, membranes, the cytoskeleton, and nuclear pores promote or position condensation (surface nucleation, wetting, and elastic confinement). |
| **Cell cycle and development** | Many condensates dissolve at mitosis and reassemble afterward. Polarity cues (for example, PAR proteins in the *C. elegans* zygote) position germ granules. |

```mermaid
flowchart TD
    A["Multivalent scaffolds: IDRs, folded interaction domains, RNA"] --> B{"Local concentration above c_sat under current conditions?"}
    B -->|"No"| C["Dispersed molecules or small sub-saturated clusters"]
    B -->|"Yes"| D["Nucleation: spontaneous or seeded by RNA, chromatin, membranes"]
    D --> E["Growth, fusion, and coarsening"]
    E --> F["Condensate: dense phase enriched in clients"]
    F --> G["Functions: reaction control, sequestration, mechanics, sensing"]
    F --> H["Maturation: gelation, glass-like arrest, fibril formation"]
    I["Regulators: PTMs, RNA level, ATP, chaperones, pH, temperature, salt"] -.-> B
    I -.-> F
    F --> J["Dissolution: dephosphorylation, helicase action, import receptors"]
    J --> C
```

---

### Material States and Aging

| State | Properties | Examples |
| --- | --- | --- |
| Fluid liquid | Spherical, fuses and relaxes quickly, rapid internal mixing | Many reconstituted droplets, P granules early in development |
| Viscoelastic liquid | Fluid over long times, elastic over short times | Many nucleolar and stress granule components |
| Gel | Network with an elastic response, slow exchange | Hydrogels of LCDs, nuclear pore FG-Nup assemblies |
| Glass or arrested state | Slow dynamics from crowding and strong contacts | Dense, aging droplets |
| Solid or fibrillar | Ordered β-sheet structure, essentially irreversible | Amyloid fibrils from aged FUS or hnRNPA1 condensates |

**Aging.** Over minutes to hours, some condensates stiffen and lose liquid-like behavior. ALS-associated mutations in FUS, hnRNPA1, and TDP-43 can accelerate the liquid-to-solid transition in vitro (Patel et al., 2015; Molliex et al., 2015). Cells also contain mechanisms to hold condensates in a fluid state, including chaperones, ATP-dependent remodelers, and PTMs. How much condensate aging contributes to disease in vivo is an active research question [Inference].

**Dynamic exchange and permeability.** Even viscous condensates can exchange molecules with the surroundings. Fluorescence recovery after photobleaching (FRAP) measures this exchange, but a slow recovery by itself does not distinguish a viscous liquid from a gel or solid.

---

### Major Condensates and Their Roles

```mermaid
flowchart LR
    ROOT["Biomolecular condensates"] --> N["Nuclear"]
    ROOT --> CY["Cytoplasmic"]
    ROOT --> M["Membrane-associated"]
    ROOT --> P["Plant, algal, and bacterial"]
    N --> N1["Nucleolus"]
    N --> N2["Nuclear speckles"]
    N --> N3["Cajal bodies"]
    N --> N4["PML bodies"]
    N --> N5["Paraspeckles"]
    N --> N6["Heterochromatin and transcriptional condensates"]
    N --> N7["Nuclear pore FG-Nup barrier"]
    CY --> C1["Stress granules"]
    CY --> C2["P-bodies"]
    CY --> C3["Germ granules"]
    CY --> C4["Centrosome pericentriolar material"]
    CY --> C5["Autophagy cargo condensates"]
    M --> M1["Postsynaptic density"]
    M --> M2["Synaptic vesicle clusters"]
    M --> M3["T cell receptor signaling clusters"]
    M --> M4["Tight junction ZO-1 assemblies"]
    M --> M5["TIS granules at the ER"]
    P --> P1["Pyrenoid"]
    P --> P2["Carboxysome biogenesis"]
    P --> P3["ELF3 and FLL2 condensates"]
    P --> P4["Bacterial BR-bodies and PopZ"]
```

#### Summary Table

| Condensate | Location | Representative scaffolds | Reported function |
| --- | --- | --- | --- |
| **Nucleolus** | Nucleus | Fibrillarin (FBL), nucleophosmin (NPM1), RNA polymerase I, rRNA | Ribosome biogenesis. Three coexisting subcompartments. |
| **Nuclear speckles** | Nucleus | SON, SRRM2, splicing factors | Storage and assembly of splicing and RNA-processing factors. |
| **Cajal bodies** | Nucleus | Coilin | Maturation of small nuclear and nucleolar ribonucleoproteins (snRNPs, snoRNPs). |
| **PML nuclear bodies** | Nucleus | PML, SUMO, SUMO-interacting motifs, Daxx | Stress response, antiviral defense, and protein modification hubs. |
| **Paraspeckles** | Nucleus | NEAT1 lncRNA, NONO, SFPQ | Core–shell architecture built on a long noncoding RNA. Reported roles in RNA retention and stress response. |
| **Histone locus body** | Nucleus | NPAT, FLASH | Histone mRNA processing. |
| **Heterochromatin domains** | Nucleus | HP1α, H3K9me3 chromatin | Gene silencing and chromatin compaction. Reports on whether it behaves as a classic liquid are mixed. |
| **Transcriptional condensates** | Nucleus | BRD4, Mediator (MED1), RNA polymerase II C-terminal domain, transcription factors | Concentrate transcriptional machinery at enhancers. Their causal role in gene activation is debated. |
| **Nuclear pore permeability barrier** | Nuclear envelope | FG-repeat nucleoporins (for example, Nup98) | Selective passage of transport receptors and cargoes. |
| **Stress granules** | Cytoplasm | G3BP1/2, TIA1, caprin-1, UBAP2L, mRNA | Reversible storage of stalled translation initiation complexes during stress. Core–shell structure reported. |
| **P-bodies** | Cytoplasm | DDX6, DCP1/2, EDC3/4, XRN1, LSM14A | mRNA decay factor and repressed mRNA storage. Decay can occur without visible P-bodies in some contexts. |
| **Germ granules** | Cytoplasm | PGL-1/3 and MEG-3 (*C. elegans* P granules), Vasa/DDX4, Balbiani body proteins | Germline specification and small-RNA pathways. Segregate asymmetrically during early embryonic divisions. |
| **Centrosome pericentriolar material** | Cytoplasm | SPD-5 (*C. elegans*), Cnn (*Drosophila*), PCNT, CDK5RAP2 | Concentrate tubulin and microtubule nucleators. |
| **p62/SQSTM1 bodies** | Cytoplasm | p62, NBR1, ubiquitinated proteins | Sequester ubiquitinated cargo for selective autophagy. |
| **Postsynaptic density** | Synapse | PSD-95, SynGAP, SHANK, Homer | Organizes receptors and scaffolds. Reconstituted from purified proteins in vitro. |
| **Synaptic vesicle clusters** | Presynapse | Synapsin | Cluster synaptic vesicles near release sites. |
| **T cell receptor signaling clusters** | Plasma membrane | LAT, GRB2, SOS1 | Two-dimensional condensation at the membrane that tunes signaling. |
| **Tight junction assemblies** | Cell–cell contacts | ZO-1 and related proteins | Organizes tight junction formation. |
| **TIS granules** | Endoplasmic reticulum surface | TIS11B, RNA | Network associated with the ER that enables specific 3′ UTR-mediated protein–protein interactions. |
| **Pyrenoid** | Chloroplast of many algae and hornworts | Rubisco, EPYC1 linker (*Chlamydomonas*) | Rubisco concentrating body as part of a CO₂-concentrating mechanism. |
| **Carboxysome precursors** | Bacterial cytoplasm | Rubisco with CsoS2 (α-type) or CcmM (β-type) | Rubisco condensation during carboxysome assembly. |
| **ELF3 and FLL2 condensates** | Plant cell | ELF3 prion-like domain, FLL2 | ELF3 acts as a temperature sensor, and FLL2 promotes polyadenylation complex condensation in *Arabidopsis*. |
| **Bacterial condensates** | Bacterial cytoplasm | RNase E (BR-bodies), PopZ | Show that condensation is not restricted to eukaryotes. |

---

### Reported Cellular Functions

The evidence for function varies. For some condensates, a specific biochemical function is well supported. For others, formation is demonstrated but its functional necessity is not [Inference].

#### Biochemical Reaction Control

- **Acceleration through concentration.** Concentrating enzymes and substrates can raise reaction rates. For a reaction with a bimolecular rate $v=k[A][B]$, the rate in the dense phase scales with the product of the elevated concentrations. The overall effect depends on the partitioning of reactants, on diffusion in the dense phase, and on the volume fraction occupied.
- **Inhibition through sequestration.** Excluding or trapping a component can slow its reaction in the dilute phase.
- **Assembly lines and compartmentalized pathways.** Rubisco in the pyrenoid and the nucleolar subcompartments are examples where spatial organization is linked to pathway efficiency.
- **Local environment.** The dense phase has a different solvent environment (polarity, pH, and viscosity). This can change reaction kinetics and substrate conformation.

#### Sequestration, Storage, and Buffering

- Stress granules and P-bodies temporarily hold mRNA and translation factors.
- Nuclear speckles store splicing factors.
- **Noise buffering.** Phase separation can clamp the dilute-phase concentration near $c_{sat}$ and reduce cell-to-cell variability in the concentration of a component (Klosin et al., 2020).

#### Selective Permeability and Filtration

FG-nucleoporins form a condensate-like meshwork in the nuclear pore that blocks inert macromolecules and admits transport receptors (Schmidt and Görlich, 2015 reconstituted pore-like selectivity with Nup98 FG domains).

#### Mechanical Roles and Organization

- Condensates exert capillary forces that can deform chromatin or bring genomic loci together (Shin et al., 2018 used light-induced nuclear condensates to demonstrate this).
- TPX2 condensates promote branching microtubule nucleation in spindle assembly (King and Petry, 2020).
- Pericentriolar material condensates scaffold centrosome assembly.

#### Sensing and Stress Adaptation

- Heat or acid stress can trigger condensation of specific proteins. Pab1 in yeast is a reported heat-sensing example (Riback et al., 2017). ELF3 in plants is reported as a temperature sensor (Jung et al., 2020).
- Many condensate properties respond directly to physical-chemical conditions, which makes them natural candidates for stress sensors.

#### Signaling

Signaling condensates at membranes (T cell receptor clusters) and in the cytoplasm (for example, cGAS–DNA condensates in innate immunity, Du and Chen, 2018) can sharpen thresholds and create switch-like responses.

---

### Relationships to Membrane-Bound Organelles

- **Membrane contacts.** Endoplasmic reticulum (ER) tubules contact stress granules and P-bodies and can influence their fission (Lee et al., 2020).
- **Lysosome hitchhiking.** RNA granules have been reported to ride on lysosomes for long-distance transport in neurons.
- **Wetting.** Condensates can wet membranes. This can bend membranes, cluster membrane-bound proteins, or form two-dimensional condensates (as with LAT and tight junction proteins).
- **Organelle biogenesis.** The pyrenoid inside the algal chloroplast illustrates a condensate that forms within a membrane-bound organelle. Condensates also take part in autophagosome formation (the Atg1 complex and the p62 bodies that feed cargo into autophagy).
- **Lipid phase separation is different.** Lipid "raft" or liquid-ordered and liquid-disordered domains in membranes are a phase behavior of lipid bilayers and are distinct from protein-RNA condensates, though the two can interact.

---

### Disease Relevance

| Area | Examples | Reported mechanisms |
| --- | --- | --- |
| **Neurodegeneration** | ALS and frontotemporal dementia (FUS, TDP-43, hnRNPA1, C9orf72 dipeptide repeats), tau and α-synuclein pathology, Huntington's disease | Mutations or PTM changes that favor liquid-to-solid conversion. Arginine-rich dipeptide repeats can disrupt nucleolar, nuclear pore, and stress granule condensates. Seeding of fibrils from condensates. |
| **Cancer** | Fusion oncoproteins (EWS::FLI1, NUP98 fusions), SPOP mutations | Fusion proteins carrying IDRs can form aberrant transcriptional condensates. Cancer-associated SPOP mutations disrupt SPOP-substrate condensates (Bouchard et al., 2018). |
| **Viral infection** | Negri bodies (rabies), respiratory syncytial virus inclusion bodies, SARS-CoV-2 nucleocapsid (N) protein | Viruses can form replication factories as condensates or hijack host condensates. N protein forms condensates with RNA in vitro. |
| **Innate immunity** | cGAS–DNA condensates | Condensation can enhance DNA sensing and signaling. |
| **Genetic repeat disorders** | CAG, CUG, and GGGGCC repeat RNAs | Repeat RNAs can self-assemble into condensates or gels (Jain and Vale, 2017). |

Condensate-targeted therapeutics are an emerging area. Some small molecules partition into condensates and can alter drug concentration at targets (Klein et al., 2020 reported that cancer therapeutics partition differently into nuclear condensates). Companies and academic groups are exploring "condensate-modifying" compounds. Clinical success is not established [Speculation].

---

### Experimental Approaches

#### Criteria Commonly Used to Characterize Condensates

| Observation | Interpretation and caveats |
| --- | --- |
| Spherical shape | Consistent with interfacial tension, but not unique to liquids. Aged gels can stay round. |
| Fusion and relaxation | Droplets that fuse and round up supply the strongest visual evidence for liquid-like behavior. |
| Dripping, wetting, flow | Shows fluidity under shear or on surfaces. |
| Rapid FRAP recovery | Shows molecular mobility, but also occurs in non-liquid assemblies. |
| Concentration threshold | A sharp onset above a saturation concentration supports phase separation. Stoichiometric complexes can also show thresholds. |
| Sensitivity to salt, temperature, or PTMs | Consistent with weak multivalent interactions. |
| Reversibility | Dissolution on dilution or perturbation. |
| Phase diagram | Mapping binodal boundaries across concentration and condition is the most rigorous in vitro demonstration. |

#### Methods

| Method | Purpose and notes |
| --- | --- |
| **In vitro reconstitution** | Purified proteins and RNA are mixed at defined concentration, pH, and salt. Crowding agents (polyethylene glycol (PEG), Ficoll, dextran) are common but can change behavior. Test with and without crowders. |
| **Turbidity (absorbance at 350–600 nm)** | Rapid readout of droplet formation. Used to build phase diagrams. |
| **Differential interference contrast and fluorescence microscopy** | Direct imaging of droplets, fusion, and wetting. |
| **Sedimentation assay** | Centrifuge to separate dense and dilute phases. Measure dilute-phase concentration (for example, by absorbance at 280 nm) to estimate $c_{sat}$. |
| **FRAP and fluorescence correlation spectroscopy** | Measure exchange and diffusion in the dense phase. |
| **Droplet fusion analysis and micropipette aspiration** | Estimate viscosity-to-surface-tension ratios or viscoelasticity. |
| **Optical tweezers and passive microrheology** | Estimate viscosity and elasticity from probe motion. |
| **NMR, small-angle X-ray scattering (SAXS), and cryo-electron tomography** | Probe molecular conformations and organization in dense phases. |
| **Optogenetic condensation** | OptoDroplets (Shin et al., 2017) and Corelets (Bracha et al., 2018) use light-triggered oligomerization to map intracellular phase behavior. CasDrop (Shin et al., 2018) targets condensates to genomic loci. |
| **Single-molecule tracking in live cells** | Measures binding, residence times, and diffusion at condensates. |
| **Stress induction** | Sodium arsenite (oxidative stress), heat shock, or thapsigargin trigger stress granules in cultured cells. Conditions and timing vary by cell line. |
| **Purification of condensates** | Biochemical enrichment of stress granule cores or P-bodies, followed by proteomics or sequencing. |
| **Proximity labeling (BioID, APEX)** | Identifies neighbors of a scaffold. |
| **1,6-Hexanediol** | An aliphatic alcohol that dissolves some weakly bound condensates. It also perturbs kinases, phosphatases, and chromatin, so interpret with care. |

**Example: Quantifying a Phase Diagram and Material Properties**

The code below computes Flory–Huggins critical parameters, transfer free energy, a lever-rule dense-phase volume fraction, a FRAP-derived diffusion coefficient (for a circular bleach spot of radius $r$, using $D\approx0.224\,r^2/t_{1/2}$), an effective Stokes–Einstein viscosity, and a fusion timescale. The numerical values for concentrations, bleach size, and surface tension are illustrative assumptions, not measurements.

```python
import math

kB = 1.380649e-23   # J/K
R = 8.314462618     # J/(mol K)
T = 298.15          # K


def flory_huggins_critical(N):
    chi_c = 0.5 * (1 + 1 / math.sqrt(N)) ** 2
    phi_c = 1 / (1 + math.sqrt(N))
    return chi_c, phi_c


print("N      chi_c   phi_c")
for N in (1, 10, 100, 1000):
    chi_c, phi_c = flory_huggins_critical(N)
    print(f"{N:<6d} {chi_c:.3f}   {phi_c:.3f}")

# Partitioning and transfer free energy (uM)
c_dense, c_dilute, c_total = 400.0, 2.0, 10.0
K = c_dense / c_dilute
dG = -R * T * math.log(K) / 1000.0  # kJ/mol
print(f"K = {K:.0f}, dG_transfer = {dG:.2f} kJ/mol ({-math.log(K):.2f} kT)")

# Lever rule: dense-phase volume fraction
frac = (c_total - c_dilute) / (c_dense - c_dilute)
print(f"Dense volume fraction = {frac * 100:.2f} %")

# FRAP: circular bleach spot
r_bleach_um = 1.0   # um
t_half_s = 5.0      # s
D_um2_s = 0.224 * r_bleach_um**2 / t_half_s
print(f"D = {D_um2_s:.4f} um^2/s")

# Effective viscosity from Stokes-Einstein for a 2.5 nm probe
r_h = 2.5e-9
D_si = D_um2_s * 1e-12
eta = kB * T / (6 * math.pi * r_h * D_si)
print(f"eta ~ {eta:.2f} Pa s ({eta / 8.9e-4:.0f}x water)")

# Fusion timescale: tau ~ eta * length / gamma
gamma = 1e-6   # N/m (1 uN/m)
length = 2e-6  # m
tau = eta * length / gamma
print(f"Fusion relaxation time ~ {tau:.2f} s")
```

**Output**

```text
N      chi_c   phi_c
1      2.000   0.500
10     0.866   0.240
100    0.605   0.091
1000   0.532   0.031
K = 200, dG_transfer = -13.13 kJ/mol (-5.30 kT)
Dense volume fraction = 2.01 %
D = 0.0448 um^2/s
eta ~ 1.95 Pa s (2191x water)
Fusion relaxation time ~ 3.90 s
```

Interpretation: longer chains reduce the critical interaction strength and shift the critical composition to lower polymer fraction, which is why long, multivalent scaffolds condense at low concentrations. The Stokes–Einstein viscosity is an order-of-magnitude estimate that treats the probe as a sphere in a continuum fluid. In real condensates, probe size, interactions, and heterogeneity change the apparent viscosity. Numerical output may differ slightly with floating-point details.

**Example: Image-Based Quantification of Cellular Condensates**

A basic workflow segments condensates from a fluorescence channel and computes number, size, and partition ratio. This sketch assumes a single-channel image and a precomputed cell mask.

```python
import numpy as np
from skimage import io, filters, measure, morphology

img = io.imread("condensate_channel.tif").astype(float)
cell_mask = io.imread("cell_mask.tif").astype(bool)

smoothed = filters.gaussian(img, sigma=1)
threshold = filters.threshold_otsu(smoothed[cell_mask])
mask = (smoothed > threshold) & cell_mask
mask = morphology.remove_small_objects(mask, min_size=9)

labels = measure.label(mask)
props = measure.regionprops(labels, intensity_image=img)

dilute_mean = img[cell_mask & ~mask].mean()
for p in props:
    ratio = p.mean_intensity / dilute_mean
    print(f"label {p.label}: area={p.area} px, partition ratio={ratio:.1f}")
```

Practical notes: Otsu thresholds can fail when expression levels vary across cells, so per-cell thresholds or background subtraction may be needed. Intensity ratios depend on fluorophore, imaging settings, and out-of-focus light, so they approximate $K$ rather than measuring it. Fluorescent tags can alter condensation, so confirm key results with orthogonal tags or in untagged systems.

**Example: In Vitro Phase Diagram Protocol (Outline)**

1. Express and purify the scaffold protein, and keep a storage condition in which it remains soluble (for example, high salt or a solubilizing tag that is later cleaved).
2. Prepare a grid of protein concentrations and salt (or temperature) in multi-well plates.
3. Trigger condensation (for example, by lowering salt or cleaving the tag) and incubate for a defined time.
4. Record turbidity and image wells. Score each well as one phase or two phases.
5. For selected wells, centrifuge (for example, 10 min at 15,000 × g, conditions vary with droplet density and size), then measure the supernatant concentration to estimate $c_{sat}$.
6. Plot a phase diagram of condition versus concentration and fit the boundary.

---

### Computational Approaches

| Approach | Notes |
| --- | --- |
| **Sequence-based predictors** | Examples include PLAAC (prion-like domains), PScore (planar π–π contacts), catGRANULE, FuzDrop, and LLPhyScore. They give probabilistic scores. They are useful for prioritizing candidates but are not proof of phase separation. |
| **Coarse-grained simulations** | Residue-level models such as HPS (Dignon et al., 2018), CALVADOS (Tesei et al., 2021), and Mpipi (Joseph et al., 2021) simulate slab coexistence and estimate saturation concentrations from sequence. |
| **Lattice and field-theory models** | Stickers-and-spacers lattice simulations, Flory–Huggins and Cahn–Hilliard models, and active droplet theory describe larger scales. |
| **Databases** | PhaSepDB, LLPSDB, DrLLPS, PhaSePro, and CD-CODE collect reported proteins and condensates. Entries differ in the strength of the underlying experimental evidence. |

---

### Controversies and Limitations

- **Definitions.** "Phase separation" is sometimes used when only a punctate pattern is observed. Alberti, Gladfelter, and Mittag (2019) and Mittag and Pappu (2022) proposed that claims should be backed by quantitative evidence, such as concentration-dependent phase boundaries and material-property measurements.
- **Overexpression and tags.** High expression levels or fluorescent tags can induce condensation that is absent at physiological levels.
- **Fixation artifacts.** Chemical fixation can change the appearance of condensates in cells (Irgen-Gioro et al., 2022 reported examples), so live imaging is preferred.
- **Crowders and in vitro conditions.** Crowding agents, buffers, and concentrations often differ from the cell. Results should be validated near physiological concentrations when possible.
- **Chemical perturbations.** 1,6-Hexanediol has off-target effects.
- **Heterochromatin and nuclear bodies.** Some studies of chromatin-embedded compartments report behavior that does not match a simple liquid (Erdel et al., 2020 for mouse heterochromatin), and the relative roles of binding, bridging, and phase separation are debated.
- **Function versus formation.** Showing that a protein can phase separate does not establish that phase separation is required for its function. Mutants that selectively disrupt condensation without affecting other binding properties are the strongest evidence, and they are difficult to design.
- **Non-liquid assemblies.** Not every membraneless compartment is an equilibrium liquid. Stoichiometric complexes, gels, and polymers can produce similar-looking foci.
- **Terminology.** Using "condensate" as a neutral, mechanism-agnostic term for the structure helps to separate the observation from the proposed mechanism.

---

### Applications and Engineering

- **Synthetic condensates.** Researchers design artificial disordered proteins (for example, elastin-like or resilin-like sequences) that form condensates in cells (Dzuricky et al., 2020) and use them to cluster enzymes, tune metabolic flux, or restrict translation machinery. Designer membraneless organelles have been used to reassign codons for selected mRNAs in eukaryotic cells (Reinkemeier et al., 2019).
- **Optogenetic control.** Light-controlled condensation enables precise timing and positioning for testing function.
- **Metabolic engineering.** Co-localizing pathway enzymes in condensates can raise local substrate concentrations. Reported gains depend on the pathway and host, and results vary.
- **Photosynthesis engineering.** Building Rubisco-containing condensates and pyrenoid-like structures in crop chloroplasts is an experimental strategy to concentrate CO₂ near Rubisco. This remains an active research goal, and field-level benefits are not established [Speculation].
- **Drug discovery.** Approaches include modulating condensate formation with small molecules, exploiting drug partitioning into condensates, and targeting condensate-specific interactions.
- **Biomaterials.** Complex coacervates are used for adhesives, encapsulation, and drug delivery.
- **Origins of life.** Coacervate and condensate droplets are studied as protocell-like compartments that can concentrate prebiotic molecules and support RNA catalysis [Inference as to their relevance for early life].

---

**Conclusion**

Biomolecular condensates are membraneless compartments formed through multivalent, reversible interactions that drive phase separation, often coupled to percolation. Their behavior can be framed by polymer physics, including Flory–Huggins thermodynamics, nucleation and coarsening, and the stickers-and-spacers picture. They organize biochemistry in the nucleus, cytoplasm, at membranes, and in plant and bacterial cells. Cells regulate them with concentration, PTMs, RNA, ATP, chaperones, and energy-consuming enzymes. The field combines quantitative in vitro reconstitution, live-cell imaging, optogenetics, and simulation, and is working to separate demonstrated phase separation from looser uses of the term. Dysregulated condensates contribute to neurodegeneration, cancer, and viral pathology, and engineered condensates offer routes to new therapeutics and synthetic organelles.

---

**Related Topics**

- Intrinsically disordered proteins and low-complexity domains
- Polymer physics of associative polymers and Flory–Huggins theory
- Stress granules, P-bodies, and RNA metabolism
- Nucleolus structure and ribosome biogenesis
- Nuclear organization, chromatin compaction, and transcriptional condensates
- Protein aggregation, amyloid formation, and neurodegeneration
- Pyrenoid, carboxysomes, and CO₂-concentrating mechanisms
- Membrane contact sites and organelle interactions
- Optogenetic and synthetic biology tools for condensate control
- Coarse-grained simulation of protein phase behavior
- Complex coacervates and origin-of-life models