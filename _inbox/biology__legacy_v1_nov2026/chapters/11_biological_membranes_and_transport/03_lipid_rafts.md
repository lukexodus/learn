## Lipid Rafts

### Overview

**Lipid rafts** are proposed dynamic, nanoscale membrane domains enriched in cholesterol, sphingolipids (such as sphingomyelin and glycosphingolipids), and a specific subset of proteins. They are thought to exist in a **liquid-ordered ($L_o$)**-like state that differs in composition and physical properties from the surrounding **liquid-disordered ($L_d$)** bulk membrane. The **liquid-ordered ($L_o$) phase** is a membrane state in which acyl chains are highly extended and ordered (like a gel) yet lipids still diffuse laterally at rates comparable to a fluid membrane.

The 2006 Keystone Symposium on Lipid Rafts and Cell Function produced a consensus definition: membrane rafts are small (10–200 nm), heterogeneous, highly dynamic, sterol- and sphingolipid-enriched domains that compartmentalize cellular processes. Small rafts can sometimes be stabilized to form larger platforms through protein–protein and protein–lipid interactions.

The raft concept has a long history of productive use and sustained controversy. Rafts have been demonstrated unambiguously in model membranes. In living cells, direct observation is difficult because the domains are proposed to be smaller than the diffraction limit of light and to have lifetimes in the sub-millisecond to seconds range. Their size, lifetime, abundance, and functional relevance remain debated [Inference: the field has converged on a view of rafts as transient, nanoscale, composition-driven assemblies rather than stable large islands].

**Key Points**

- Rafts are proposed cholesterol- and sphingolipid-enriched $L_o$-like nanodomains of the plasma membrane and some organelle membranes.
- Phase separation into $L_o$ and $L_d$ phases is well established in model membranes, but the in vivo organization is more nuanced.
- Rafts are proposed to organize signaling, trafficking, pathogen entry, and protein sorting.
- Operational definitions based on detergent insolubility are known to be unreliable and must be interpreted cautiously.

---

### Historical Development

| Year | Milestone |
| --- | --- |
| 1972 | Singer and Nicolson propose the fluid mosaic model, treating the membrane as a largely homogeneous 2D fluid |
| 1982 | Karnovsky and colleagues propose lipid domains from fluorescence lifetime data |
| 1988 | Simons and van Meer propose that sphingolipid-enriched domains sort apical proteins in polarized epithelial cells |
| 1992 | Brown and Rose show that GPI-anchored proteins resist extraction by cold Triton X-100, giving rise to "detergent-resistant membranes" (DRMs) |
| 1997 | Simons and Ikonen publish the influential "Functional rafts in cell membranes" review |
| 2006 | Keystone Symposium consensus definition of membrane rafts |
| 2007 onward | Giant plasma membrane vesicles (GPMVs) show phase separation in isolated cell-derived membranes |
| 2010s | Super-resolution microscopy, single-molecule tracking, and spectroscopy refine the nanoscale picture |
| 2010s onward | Models emphasizing critical fluctuations and active, cytoskeleton-coupled domain formation are developed |

---

### Physical Basis of Raft Formation

#### Lipid Composition and Molecular Interactions

Raft lipids are distinguished by features that favor tight packing:

- **Sphingomyelin and glycosphingolipids** typically have long, saturated acyl chains (such as 16:0, 18:0, 24:0, and 24:1). Their headgroups contain amide and hydroxyl groups that act as hydrogen-bond donors and acceptors.
- **Cholesterol** has a rigid planar steroid ring system and a small hydroxyl headgroup. It preferentially associates with saturated chains, whose straight geometry fits flat against the rigid ring.
- **Glycerophospholipids with unsaturated chains** (such as DOPC) have kinked chains that pack poorly against cholesterol, so they are largely excluded from the ordered domain.

The proposed driving forces are:

1. **Favorable van der Waals packing** between cholesterol and saturated chains.
2. **Hydrogen bonding** among sphingolipid amide and hydroxyl groups, and between sphingolipids and cholesterol.
3. **The umbrella model:** large headgroups of neighboring lipids shield the hydrophobic cholesterol from water, stabilizing cholesterol at high local concentration. This is a conceptual model and its quantitative importance is debated [Inference].
4. **Unfavorable mixing** between ordered and disordered lipid populations, which drives immiscibility.

#### Phase Behavior in Model Membranes

A ternary mixture of a high-melting lipid (such as sphingomyelin or DPPC), a low-melting lipid (such as DOPC), and cholesterol shows coexistence of $L_o$ and $L_d$ phases within a defined composition and temperature range. The Gibbs phase rule for a three-component system at fixed temperature and pressure allows a two-phase region and a three-phase point.

| Property | Liquid-disordered ($L_d$) | Liquid-ordered ($L_o$) | Gel ($S_o$) |
| --- | --- | --- | --- |
| Acyl chain order | Low | High | Very high |
| Lateral diffusion of lipids | Fast (~1–10 µm²/s) | Moderately fast (~2–10 times slower than $L_d$) | Very slow (<0.01 µm²/s) |
| Bilayer thickness | Thinner | Thicker (by roughly 0.5–1 nm) | Thickest |
| Area per lipid | Larger | Smaller (condensed) | Smallest |
| Typical lipid enrichment | Unsaturated glycerophospholipids | Sphingolipids, saturated lipids, cholesterol | Saturated lipids |
| Detergent resistance | Soluble | Relatively resistant | Resistant |

The thickness difference between $L_o$ and $L_d$ regions creates a **line tension** $\lambda$ at the domain boundary, because exposed hydrophobic edges are energetically unfavorable. For a circular domain of radius $R$, the boundary energy is:

$$E_{line} = 2\pi R \lambda$$

Large line tension favors fusion of small domains into one large domain. Typical measured values are on the order of 0.1–1 pN in model membranes. Small line tension, as expected in compositions near a critical point, permits the transient nanoscale domains proposed to occur in cells.

#### Why Nanoscale Domains Instead of Macroscopic Phases?

Several non-exclusive mechanisms have been proposed to explain why cell membranes do not show large stable raft domains:

- **Proximity to a critical point.** Plasma membrane-derived vesicles can phase separate near a miscibility critical temperature. Close to criticality, composition fluctuations occur at nanometer scales with short lifetimes.
- **Microemulsion behavior.** Lipids with a hybrid chain structure (one saturated and one unsaturated chain) can act as line-active molecules that reduce line tension, stabilizing small domains.
- **Cytoskeletal pinning ("picket-fence" and "active composite" models).** Actin filaments and transmembrane pickets corral membrane components and can nucleate or restrict domain growth.
- **Lipid asymmetry and interleaflet coupling.** The outer leaflet is rich in sphingomyelin and the inner leaflet is rich in phosphatidylserine and phosphatidylethanolamine. Long-chain sphingolipids (24:0, 24:1) may interdigitate into the inner leaflet and help couple domains across leaflets.
- **Active processes.** Membrane recycling and cytoskeletal dynamics continually disrupt equilibrium domain growth.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Lipid Raft Organization in a Bilayer (svg_diagram)</title>
<text x="350" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Lipid Raft Organization in a Bilayer (svg_diagram)</text>
<rect x="40" y="70" width="620" height="50" fill="#cfe3f7" stroke="none" />
<rect x="40" y="200" width="620" height="50" fill="#cfe3f7" stroke="none" />
<rect x="40" y="120" width="620" height="80" fill="#fdf1d6" stroke="none" />
<rect x="250" y="62" width="200" height="66" fill="#f4a261" fill-opacity="0.55" stroke="#c0661a" stroke-width="1.5" />
<rect x="250" y="192" width="200" height="66" fill="#f4a261" fill-opacity="0.55" stroke="#c0661a" stroke-width="1.5" />
<rect x="250" y="128" width="200" height="64" fill="#f4a261" fill-opacity="0.25" stroke="none" />
<ellipse cx="350" cy="160" rx="22" ry="48" fill="#7b5ea7" fill-opacity="0.8" stroke="#4b2e83" stroke-width="1.5" />
<path d="M350 60 C350 40 365 36 365 24" stroke="#4b2e83" stroke-width="2" fill="none" />
<circle cx="365" cy="22" r="6" fill="#4b2e83" />
<ellipse cx="130" cy="160" rx="22" ry="48" fill="#999" fill-opacity="0.7" stroke="#555" stroke-width="1.5" />
<ellipse cx="570" cy="160" rx="22" ry="48" fill="#999" fill-opacity="0.7" stroke="#555" stroke-width="1.5" />
<g fill="#c0661a"><circle cx="270" cy="150" r="5" /><circle cx="290" cy="175" r="5" /><circle cx="315" cy="145" r="5" /><circle cx="395" cy="170" r="5" /><circle cx="420" cy="150" r="5" /><circle cx="435" cy="178" r="5" /></g>
<text x="350" y="300" font-size="12" text-anchor="middle" fill="currentColor">Orange: cholesterol and sphingolipid-rich L_o raft; purple: raft-associated GPI-anchored protein</text>
<text x="350" y="318" font-size="12" text-anchor="middle" fill="currentColor">Grey: non-raft transmembrane proteins in the L_d bulk; blue bands: lipid headgroup regions (svg_diagram)</text>
</svg>

---

### Raft-Associated Components

#### Lipids

| Lipid | Features | Role in rafts |
| --- | --- | --- |
| Cholesterol | Rigid ring, small polar head | Orders chains, promotes $L_o$ phase |
| Sphingomyelin | Saturated long chain, amide and hydroxyl groups | Primary raft phospholipid, hydrogen bonding with cholesterol |
| Glycosphingolipids (cerebrosides, gangliosides such as $\text{GM}_1$) | Bulky glycan headgroups | Strong raft partitioning, serve as receptors for toxins and viruses |
| Ceramide | Small headgroup, can self-associate | Can coalesce small rafts into signaling platforms |
| Saturated phosphatidylcholine | Straight chains | Moderate raft partitioning |
| Phosphoinositides (such as $\text{PI(4,5)P}_2$) | Anionic, inner leaflet | Debated enrichment in inner-leaflet raft-like domains |

#### Proteins

Proteins preferentially associate with rafts through lipid modification or intrinsic transmembrane features.

- **Glycosylphosphatidylinositol (GPI)-anchored proteins:** the saturated chains of the GPI lipid anchor promote partitioning into ordered domains (examples include Thy-1, alkaline phosphatase, and the prion protein $\text{PrP}^C$).
- **Dually acylated proteins:** Src family kinases (Lck, Fyn, Lyn) carry N-terminal myristoyl and palmitoyl groups, and Gα subunits of heterotrimeric G proteins are similarly lipidated.
- **Caveolins and flotillins (reggie proteins):** scaffolding proteins that associate with cholesterol-rich microdomains.
- **Transmembrane proteins:** palmitoylation, short transmembrane domains, and specific residue patterns (for example, the influenza hemagglutinin transmembrane domain and the LAT adaptor) influence partitioning. Palmitoylation is reversible and acts as a regulatable raft-targeting signal.

Proteins with unsaturated prenyl groups (such as Ras farnesyl/geranylgeranyl) generally prefer non-raft regions, though some Ras isoforms show nuanced domain behavior depending on activation state and additional lipid modifications.

---

### Types of Raft-Related Structures

| Structure | Description | Marker proteins |
| --- | --- | --- |
| Planar (non-caveolar) rafts | Flat, dynamic nanodomains continuous with the bulk membrane | Flotillins, GPI-anchored proteins |
| Caveolae | Flask-shaped, 50–100 nm invaginations stabilized by a protein coat | Caveolin-1, caveolin-3, cavins |
| Clustered raft signaling platforms | Rafts coalesced by crosslinking of receptors, ligands, or toxins | Receptor-dependent (for example the B cell and T cell receptors) |
| Viral assembly sites | Domains used for budding by enveloped viruses | Viral envelope proteins (for example influenza hemagglutinin and neuraminidase) |

**Caveolae** form when caveolin-1 oligomers bind cholesterol and cavin proteins assemble a coat, bending the membrane. Caveolae are abundant in adipocytes, endothelial cells, and muscle. They contribute to endocytosis, mechanical buffering during membrane stretch, and signaling regulation. The ATPase EHD2 stabilizes caveolae at the plasma membrane, and dynamin facilitates their scission.

---

### Methods for Studying Rafts

#### Biochemical Approaches

**Detergent-resistant membrane (DRM) isolation** treats cells with a nonionic detergent (often 1% Triton X-100) at 4 °C and then separates the insoluble material by sucrose density gradient ultracentrifugation. Raft-like material floats at a low-density interface because of its high lipid-to-protein ratio.

A major caution: **DRMs are not equivalent to rafts.** Detergent can itself induce phase separation, merge domains, and redistribute components. The result depends strongly on detergent type, concentration, temperature, and lipid-to-detergent ratio. DRM association therefore indicates only a propensity for ordered lipid association, not proof of native raft localization.

**Cholesterol manipulation** is used to test raft dependence:

- **Methyl-β-cyclodextrin (MβCD)** extracts cholesterol from the plasma membrane.
- **Filipin, nystatin, and other sterol-binding agents** sequester cholesterol.
- **Statins** and other biosynthesis inhibitors deplete cholesterol over longer times.
- **Cholesterol loading** with MβCD–cholesterol complexes.

Cholesterol depletion has pleiotropic effects on the cytoskeleton, membrane tension, protein conformation, and signaling, so effects cannot be attributed to raft disruption alone.

**Cell-derived membrane preparations** such as **giant plasma membrane vesicles (GPMVs)** are blebs from cells that retain plasma membrane lipids and proteins. They separate into coexisting $L_o$-like and $L_d$-like phases at low temperature, permitting direct measurement of protein partitioning without detergent.

#### Biophysical and Imaging Approaches

| Method | Principle | What it reports |
| --- | --- | --- |
| Fluorescence microscopy of GUVs | Phase-selective dyes visualize $L_o$/$L_d$ domains | Phase diagrams and partitioning in model membranes |
| Laurdan generalized polarization (GP) | Emission shift with membrane hydration and packing | Membrane order in live cells |
| Förster resonance energy transfer (FRET) | Distance-dependent energy transfer | Clustering and colocalization at nanometer scale |
| Fluorescence correlation spectroscopy (FCS) and STED-FCS | Diffusion at sub-diffraction spots | Transient confinement and trapping |
| Single-particle tracking | Trajectories of labeled molecules | Confinement zones and anomalous diffusion |
| Super-resolution microscopy (PALM, STORM, STED) | Sub-diffraction localization | Cluster size and density |
| Atomic force microscopy | Topography of supported bilayers | Height differences between phases |
| Neutron scattering and small-angle X-ray scattering | Contrast between domains | Domain size in vesicles |
| Fluorescence lifetime imaging | Lifetime depends on local environment | Packing in live cells |
| Molecular dynamics simulation | Atomistic and coarse-grained models | Domain formation, partitioning energetics |
| Electron microscopy of freeze-fracture or immunogold | Ultrastructure | Caveolae and protein clusters |

#### Key Equations

**Partition coefficient** of a probe or protein between $L_o$ and $L_d$ phases:

$$K_p = \frac{[X]_{L_o}}{[X]_{L_d}}$$

A value of $K_p > 1$ indicates raft preference; $K_p < 1$ indicates non-raft preference. The **free energy of partitioning** is:

$$\Delta G_{L_d \to L_o} = -RT \ln K_p$$

**Laurdan generalized polarization:**

$$GP = \frac{I_{440} - I_{490}}{I_{440} + I_{490}}$$

Higher GP indicates more ordered, less hydrated lipid environments.

**Anomalous diffusion** from single-molecule tracking uses the mean square displacement:

$$\langle r^2(t) \rangle = 4D_\alpha t^\alpha$$

For free Brownian diffusion, $\alpha = 1$. For confined or trapped motion (as in transient raft association), $\alpha < 1$.

**Diffusion in obstructed environments** can be compared using the ratio of effective to free diffusion, $D_{eff}/D_0$. For example, STED-FCS has reported that certain sphingolipids and GPI-anchored proteins undergo transient trapping lasting a few milliseconds in nanoscale regions, whereas phosphoglycerolipids diffuse more freely.

---

### Functional Roles of Lipid Rafts

```mermaid
flowchart TD
    A["Lipid rafts"] --> B["Signal transduction"]
    A --> C["Membrane trafficking and sorting"]
    A --> D["Pathogen and toxin entry"]
    A --> E["Cell adhesion and migration"]
    A --> F["Neurobiology and disease"]
    B --> B1["Immune receptor activation (T cell, B cell, Fc receptors)"]
    B --> B2["Receptor tyrosine kinases (EGFR, insulin receptor)"]
    B --> B3["G protein signaling"]
    C --> C1["Apical sorting in epithelia"]
    C --> C2["Clathrin-independent endocytosis"]
    C --> C3["Caveolar endocytosis"]
    D --> D1["Cholera toxin binding to GM1"]
    D --> D2["Virus entry and budding (HIV, influenza)"]
    D --> D3["Bacterial adhesion"]
    E --> E1["Integrin clustering"]
    E --> E2["Polarization of migrating cells"]
    F --> F1["Amyloid precursor protein processing"]
    F --> F2["Prion conversion"]
    F --> F3["Synaptic function"]
```

#### Signal Transduction

The central proposal is that rafts **concentrate signaling molecules and exclude negative regulators**, thereby enhancing signal specificity and amplitude.

**Example: T cell receptor (TCR) signaling.** Upon antigen engagement, TCR clustering increases the association of the receptor with ordered domains containing the dually acylated kinase Lck and the palmitoylated adaptor LAT. This brings Lck into proximity with TCR immunoreceptor tyrosine-based activation motifs (ITAMs) for phosphorylation and assembles downstream signaling complexes. The phosphatase CD45 is largely excluded from these domains, shifting the kinase/phosphatase balance toward activation. The magnitude of raft involvement in TCR signaling is a topic of continuing study, and kinetic segregation models offer a complementary explanation.

**Example: Epidermal growth factor receptor (EGFR).** EGFR distribution between raft and non-raft regions has been reported to affect ligand binding and activation, and cholesterol depletion alters EGFR signaling in several cell types. Reported effects vary by cell type and method.

#### Membrane Trafficking and Protein Sorting

- **Apical sorting.** In polarized epithelial cells such as MDCK cells, the trans-Golgi network is proposed to sort apical-bound cargo (including many GPI-anchored proteins) into sphingolipid- and cholesterol-enriched carriers.
- **Clathrin-independent endocytosis.** Raft-dependent routes, including caveolar and flotillin-dependent uptake and the CLIC/GEEC pathway, internalize specific cargo.
- **Recycling and degradation.** Raft domains participate in sorting within endosomes and in the formation of intraluminal vesicles.

#### Pathogen and Toxin Interactions

- **Cholera toxin B subunit** binds five $\text{GM}_1$ ganglioside molecules and is a widely used raft marker. Binding of pentameric toxin clusters $\text{GM}_1$ and can itself induce domain reorganization.
- **Simian virus 40 (SV40)** enters cells through caveolae and raft-dependent pathways.
- **Enveloped viruses** such as influenza and HIV-1 assemble and bud from raft-like domains. The envelope lipid composition of these viruses is enriched in cholesterol and sphingolipids compared with the host bulk membrane.
- **Bacterial toxins and adhesins** (for example, certain pore-forming toxins) use raft-associated receptors.
- **Plasmodium and other parasites** have been reported to rely on host or parasite raft-like domains during invasion.

#### Neurobiology

- **Amyloid precursor protein (APP) processing.** Cleavage by β-secretase (BACE1) and γ-secretase, which generates amyloid-β peptide, has been linked to cholesterol-rich domains. Cholesterol levels modulate the balance between amyloidogenic and non-amyloidogenic processing, though the mechanism remains under investigation.
- **Prion protein.** The cellular prion protein $\text{PrP}^C$ is a GPI-anchored raft-associated protein, and its conversion to the scrapie isoform $\text{PrP}^{Sc}$ is thought to be influenced by the raft environment.
- **Synapses.** Postsynaptic densities and presynaptic release sites contain raft-associated components, and cholesterol is required for synaptic vesicle recycling.

---

### Worked Examples

**Example: Interpreting a cholesterol-depletion experiment**

A researcher treats cells with 5 mM MβCD for 30 minutes and observes reduced receptor-induced calcium signaling. Reasoning about the result:

1. Cholesterol depletion would be expected to disrupt $L_o$-like domains, supporting a raft-dependent mechanism.
2. Controls are required: a cholesterol add-back experiment (MβCD–cholesterol complex) should rescue the phenotype if cholesterol specifically is responsible.
3. Alternative explanations must be excluded, such as changes in actin organization, membrane tension, receptor internalization, or direct effects on receptor conformation.
4. A complementary measurement (such as Laurdan GP or single-molecule tracking) should demonstrate that membrane order actually changed.

**Example: Calculating raft partitioning free energy**

A fluorescent probe has $K_p = 4$ between $L_o$ and $L_d$ phases at 298 K. The free energy of transfer is:

$$\Delta G = -RT \ln K_p = -(8.314\ \text{J/(mol·K)})(298\ \text{K})\ln(4) \approx -3.43\ \text{kJ/mol}$$

The negative value indicates that the probe prefers the $L_o$ phase.

**Example: Line tension and domain stability**

For a domain of radius $R = 50$ nm with line tension $\lambda = 0.5$ pN:

$$E_{line} = 2\pi R \lambda = 2\pi (50\ \text{nm})(0.5\ \text{pN}) \approx 157\ \text{pN·nm}$$

Thermal energy at 310 K is $k_B T \approx 4.28\ \text{pN·nm}$, so $E_{line}/k_B T \approx 37$. This is large enough that such a domain would resist spontaneous dissolution and favor coalescence. Domains in cells appear to be smaller or have much lower effective line tension, consistent with the proximity-to-criticality proposals. These numbers are illustrative, since measured line tensions vary widely with composition.

**Example: Python calculation of partition free energy and line energy**

```python
import math

R_GAS = 8.314  # J/(mol K)
KB_PN_NM = 0.013806  # pN nm / K (k_B in pN nm per K)

def delta_g_partition(kp, T_kelvin):
    """Free energy of transfer L_d -> L_o in kJ/mol."""
    return -R_GAS * T_kelvin * math.log(kp) / 1000.0

def line_energy(radius_nm, tension_pn):
    """Boundary energy of a circular domain in pN nm."""
    return 2 * math.pi * radius_nm * tension_pn

def thermal_energy(T_kelvin):
    return KB_PN_NM * T_kelvin

T = 310.0
print(f"dG for Kp=4 at 298 K  = {delta_g_partition(4, 298):.2f} kJ/mol")
print(f"dG for Kp=0.25 at 298 K = {delta_g_partition(0.25, 298):.2f} kJ/mol")

e = line_energy(50, 0.5)
kt = thermal_energy(T)
print(f"Line energy (R=50 nm, lambda=0.5 pN) = {e:.1f} pN nm")
print(f"kBT at {T:.0f} K = {kt:.2f} pN nm")
print(f"Ratio E/kBT = {e / kt:.1f}")
```

**Output**

```plaintext
dG for Kp=4 at 298 K  = -3.43 kJ/mol
dG for Kp=0.25 at 298 K = 3.43 kJ/mol
Line energy (R=50 nm, lambda=0.5 pN) = 157.1 pN nm
kBT at 310 K = 4.28 pN nm
Ratio E/kBT = 36.7
```

---

### Controversies and Limitations

| Issue | Description |
| --- | --- |
| Existence in living cells | Direct, unambiguous visualization is difficult because domains are proposed to be small and transient |
| Detergent artifacts | DRMs do not necessarily reflect native membrane organization |
| Size and lifetime | Estimates range from a few nanometers to hundreds of nanometers and from sub-millisecond to seconds |
| Cholesterol depletion artifacts | MβCD also alters the cytoskeleton, membrane tension, and protein function |
| Crosslinking artifacts | Antibody or toxin crosslinking can induce domain formation that does not exist at rest |
| Heterogeneity | Different raft populations likely exist with distinct compositions |
| Functional necessity | Evidence that rafts are required, rather than merely correlated with, specific processes is variable |
| Terminology | Alternatives such as "membrane nanodomains," "ordered domains," and "lipid-protein condensates" are used by some authors |

Current thinking tends to favor a view of the plasma membrane as a **composition-heterogeneous, actively organized medium** in which lipid-driven ordered nanodomains, protein scaffolds, and the cortical actin cytoskeleton jointly determine organization [Inference]. Details of this synthesis continue to evolve.

---

### Common Misconceptions

- **"Rafts are fixed islands floating in the membrane."** Raft domains are proposed to be dynamic, with components exchanging rapidly.
- **"Detergent-resistant membranes are lipid rafts."** DRMs are an operational, method-dependent fraction and are not equivalent to native domains.
- **"Rafts are solid or gel-like."** The $L_o$ phase is liquid-like in lateral mobility even though chains are highly ordered.
- **"All GPI-anchored proteins are always in rafts."** Raft association is partial and condition-dependent.
- **"Cholesterol depletion proves raft involvement."** It is a necessary but insufficient control because of pleiotropic effects.
- **"Rafts exist only in the plasma membrane."** Ordered domains have been proposed in the Golgi, endosomes, and other membranes, and some bacteria have functional membrane microdomains organized by flotillin-like proteins.

---

**Key Points**

- Lipid rafts are cholesterol- and sphingolipid-rich $L_o$-like nanodomains, well defined in model membranes and more elusive in living cells.
- Formation is driven by cholesterol–saturated chain packing, sphingolipid hydrogen bonding, and immiscibility with unsaturated lipids, and is modulated by line tension, criticality, and the cytoskeleton.
- Protein targeting uses GPI anchors, acylation, transmembrane domain features, and scaffolds such as caveolins and flotillins.
- Rafts have been implicated in signaling, trafficking, pathogen entry, and neurodegeneration.
- Methods include DRM isolation (with caveats), GPMVs, fluorescence techniques, super-resolution microscopy, single-molecule tracking, and simulation. Cholesterol manipulation requires careful controls.

**Conclusion**

Lipid rafts represent a physically grounded hypothesis for how cell membranes achieve lateral organization beyond simple homogeneous fluidity. The $L_o$/$L_d$ phase separation underlying the concept is firmly established in model systems, and many cell biological observations are consistent with transient ordered nanodomains that cluster specific proteins and lipids. At the same time, methodological pitfalls and the nanoscale, dynamic nature of putative domains mean that claims about rafts in living cells require converging evidence from multiple complementary techniques. Understanding rafts as one component of a multi-scale, actively regulated membrane organization is the most defensible modern framing.

**Related Topics**

- Membrane fluidity and homeoviscous adaptation
- Caveolae, caveolins, and cavins
- Lipid asymmetry and interleaflet coupling
- Phase diagrams of ternary lipid mixtures and miscibility critical points
- Cytoskeleton–membrane interactions and the picket-fence model
- Protein lipidation (palmitoylation, myristoylation, GPI anchoring)
- Clathrin-independent endocytosis
- Immunological synapse and T cell receptor signaling
- Membrane contributions to viral entry and budding
- Super-resolution and single-molecule methods for membrane biophysics