## Viral Envelopes


**Scope note:** The mechanisms below are well established for the model viruses used as examples (influenza A virus, HIV-1, herpes simplex virus, SARS-CoV-2, alphaviruses, flaviviruses, and others). Lipid composition, glycoprotein copy numbers, particle dimensions, and budding pathways vary by virus, strain, host cell type, and growth conditions. Numerical values are approximate unless stated otherwise.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because an envelope is a host-derived membrane that has been remodeled by viral proteins. Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **Phospholipid bilayer** | Phospholipids have a hydrophilic head and two hydrophobic tails. In water they form a two-layer sheet with heads outward and tails inward. The bilayer is fluid and acts as a barrier to ions and large molecules. |
| **Membrane proteins** | **Integral** proteins span or are embedded in the bilayer (often via hydrophobic α-helical **transmembrane domains**). **Peripheral** proteins associate with a membrane surface. |
| **Glycoproteins and glycosylation** | Sugar chains attach to asparagine (**N-linked**) or serine/threonine (**O-linked**) residues. Glycans help folding, shield protein surfaces, and mediate binding. |
| **Secretory pathway** | Membrane and secreted proteins are made on ribosomes at the **endoplasmic reticulum (ER)**, move to the **Golgi apparatus**, and are delivered to the plasma membrane or other compartments in vesicles. Glycans are trimmed and modified along the way. |
| **Capsid and nucleocapsid** | The **capsid** is the protein shell enclosing the viral genome; capsid plus genome is the **nucleocapsid**. |
| **Membrane topology: "outside" equals lumen** | The luminal side of ER and Golgi membranes corresponds topologically to the outside of the cell. A viral glycoprotein domain inside the ER lumen ends up on the **exterior** of the virion. |
| **Membrane curvature and fusion** | Bending a bilayer costs energy. **Fusion** merges two bilayers into one and requires passing through high-energy intermediates. |

**Checkpoint (before continuing):** Can you explain why a protein domain located in the ER lumen ends up on the *outside* of a virion that buds from the plasma membrane? If not, reread the topology row. This idea underlies how envelope glycoproteins are oriented.

---

### Concrete Starting Point: Two Familiar Enveloped Virions

Start with specific particles, then extract principles.

**Example 1: Influenza A virus.** A roughly spherical or filamentous particle about 80–120 nm across. Its surface carries about 300–400 spikes of **hemagglutinin (HA)** (a trimer) and a smaller number of **neuraminidase (NA)** (a tetramer), embedded in a lipid bilayer. Beneath the bilayer lies a layer of **matrix protein M1**, and inside are eight segments of negative-sense RNA, each coated with nucleoprotein.

**Example 2: HIV-1.** An approximately 100–150 nm spherical particle with a lipid envelope that carries only a small number of **Env** glycoprotein trimers (commonly reported as on the order of 10–15 per virion, though estimates vary), over a matrix (MA) layer and a conical capsid.

**Questions this raises:**

1. Where does the lipid come from? (Not from the virus. It is taken from a host membrane.)
2. How do viral proteins get into that membrane?
3. How does the particle leave the cell with its membrane intact?
4. How does the envelope help the virus enter the next cell?

These questions organize the rest of this reference: origin, composition, assembly, budding, entry by fusion, immune interactions, and stability.

---

### Core Principle: A Stolen, Remodeled Membrane

**Key Points**

- A **viral envelope** is a lipid bilayer that surrounds the nucleocapsid (or matrix-coated nucleocapsid) of many viruses.
- The lipids come from the **host cell**; the proteins in it are largely **viral**, although some host proteins are also incorporated.
- Viruses encode no lipid synthesis machinery for the envelope itself. The virion's lipid composition therefore reflects the membrane of origin, with some selective enrichment.
- Envelope glycoproteins perform two principal functions: **receptor binding** and **membrane fusion**.
- The envelope makes virions sensitive to drying, detergents, and organic solvents, which is why enveloped viruses generally require moist, direct transmission routes or protected environments.

---

### Origin of the Envelope

Different viruses acquire their envelope from different cellular membranes. The site of budding reflects where viral glycoproteins accumulate and where capsid or matrix proteins can be recruited.

| Membrane source | Examples | Notes |
| --- | --- | --- |
| **Plasma membrane** | Influenza A virus, HIV-1, measles virus, rabies virus (budding at the plasma membrane), Ebola virus | Virions bud directly from the cell surface into the extracellular space |
| **ER and ER-Golgi intermediate compartment (ERGIC)** | Coronaviruses (e.g., SARS-CoV-2), many other nidoviruses | Particles bud into the lumen of the compartment and exit via the secretory pathway |
| **Golgi apparatus** | Bunyaviruses (many), rubella virus | Budding into Golgi cisternae |
| **Inner nuclear membrane** | Herpesviruses (primary envelopment) | The nucleocapsid acquires a transient envelope at the nuclear membrane |
| **Trans-Golgi network or endosome-derived membranes** | Herpesviruses (secondary envelopment, which gives the final envelope) | Model details are debated, and the exact sites differ by virus |
| **Cytoplasmic membranes (virus factories)** | Poxviruses (e.g., vaccinia) | Membrane origin of the first wrappings has been debated, with the ER-derived and other models proposed |

**Herpesvirus envelopment (a concrete example of complexity):** The capsid assembles in the nucleus, buds through the inner nuclear membrane to acquire a primary envelope, loses that envelope by fusing with the outer nuclear membrane (de-envelopment), and then acquires its final envelope by budding into vesicles of the trans-Golgi network or endosomal compartments. The final particle is carried to the cell surface in a vesicle and released by exocytosis. [Inference] Based on current structural and cell-biological evidence, the precise identity of the secondary envelopment compartment appears to vary by herpesvirus and cell type.

---

### Composition of the Envelope

#### Lipids

The lipid bilayer reflects the host membrane from which the virion buds, with some enrichment.

| Lipid class | Role / observation |
| --- | --- |
| **Phospholipids** (phosphatidylcholine, phosphatidylethanolamine, phosphatidylserine, sphingomyelin) | Form the bilayer. Phosphatidylserine exposure on some virions is exploited for uptake in some systems ("apoptotic mimicry"). |
| **Cholesterol** | Frequently enriched in enveloped virions relative to bulk cell membranes. Important for fusion and stability in several viruses (e.g., HIV-1, influenza A virus). |
| **Sphingolipids and glycosphingolipids** | Often enriched in virions that bud from lipid-ordered microdomains (sometimes called "lipid rafts"). |

**Lipid rafts:** Small, dynamic, cholesterol- and sphingolipid-enriched membrane domains. Several viruses (influenza A virus HA, HIV-1 Gag) appear to concentrate in or near such domains during assembly. [Inference] Raft involvement is supported by biochemical and imaging studies, but the size, stability, and exact role of rafts in living cells remain debated, so treat raft-based explanations as models rather than settled mechanisms.

#### Viral glycoproteins (spikes)

| Feature | Detail |
| --- | --- |
| **Structure** | Type I integral membrane proteins are the most common (N-terminal ectodomain outside, single transmembrane helix, C-terminal cytoplasmic tail inside). Some viruses use Type II or multi-pass proteins. |
| **Oligomeric state** | Usually **trimers** (influenza HA, SARS-CoV-2 S, HIV-1 Env, Ebola GP), sometimes tetramers (influenza NA) or heterodimer-based trimers (alphaviruses: E1/E2 form trimeric spikes). |
| **Glycosylation** | Extensive N-linked glycans in many viruses. HIV-1 Env and its glycan "shield" are a well-known case. |
| **Cytoplasmic tail** | Interacts with matrix or capsid proteins, helping incorporation into virions. |

#### Matrix and other proteins associated with the envelope

- **Matrix proteins** (influenza M1, retroviral MA, rhabdovirus M) line the inner face of the envelope, bind both lipid and nucleocapsid, and drive assembly and budding.
- **Ion channels (viroporins):** Small viral proteins that form pores. Influenza A **M2** is a proton-selective channel that acidifies the virion interior during entry, helping uncoating. M2 is also involved in budding scission in some models.
- **Host proteins:** Virions can carry host membrane proteins (for example, MHC molecules, ICAM-1, tetraspanins, and others), depending on the cell of origin. The incorporation can affect infectivity and immune recognition.

**Composition summary**

| Component | Origin | Main function |
| --- | --- | --- |
| Lipid bilayer | Host membrane | Barrier, fusion substrate |
| Glycoprotein spikes | Viral genome | Receptor binding, fusion, antigenicity |
| Matrix protein | Viral genome | Assembly, linking envelope and nucleocapsid |
| Viroporins (e.g., M2) | Viral genome | Ion conduction, uncoating, assembly |
| Incorporated host proteins | Host cell | Variable (can aid attachment or evade immunity) |

---

### Envelope Glycoproteins in Detail

#### Class I fusion proteins

- Examples: influenza HA, HIV-1 Env (gp41), SARS-CoV-2 S, Ebola GP, paramyxovirus F.
- The fusion machinery is largely **α-helical**. Fusion proteins are usually trimers synthesized as an inactive precursor that is cleaved by a host protease (for example furin or trypsin-like proteases) to produce a **metastable** (spring-loaded) prefusion form.
- A **fusion peptide** (a short hydrophobic segment) is buried in the prefusion form and becomes exposed after a trigger. The protein refolds into a stable **six-helix bundle** (a trimer-of-hairpins), pulling the viral and cellular membranes together.

#### Class II fusion proteins

- Examples: flavivirus E (dengue, Zika, West Nile), alphavirus E1, bunyavirus Gc.
- Built mainly from **β-sheets**. In the prefusion state they lie flat on the virion surface (often as dimers) and rearrange to **trimers** at low pH, inserting a **fusion loop** into the target membrane.
- Class II proteins are often activated by a prior cleavage of a companion protein (e.g., prM cleavage by furin in flaviviruses, or E3/E2 processing in alphaviruses).

#### Class III fusion proteins

- Examples: vesicular stomatitis virus (VSV) G, herpesvirus gB, baculovirus gp64.
- Structurally mixed (α and β elements). Fusion is typically pH-triggered and can be reversible in some cases (VSV G).

#### Comparison table

| Feature | Class I | Class II | Class III |
| --- | --- | --- | --- |
| Dominant secondary structure | α-helices | β-sheets | α and β combined |
| Prefusion oligomer | Trimer | Dimer (or trimer-based spike with partner proteins) | Trimer |
| Activation | Proteolytic cleavage of precursor, then trigger | Cleavage of a chaperone-like partner, then low pH | Often low pH, sometimes other triggers |
| Fusion element | N-terminal or internal fusion peptide | Internal fusion loop | Fusion loops (bipartite in many cases) |
| Final structure | Six-helix bundle | Trimeric hairpin | Trimeric hairpin |
| Examples | HA, Env, S, F, GP | Flavivirus E, alphavirus E1 | VSV G, gB |

#### Receptor-binding proteins

In some viruses, binding and fusion are separate proteins:

- Influenza: HA binds sialic acid receptors and also fuses. NA cleaves sialic acid to release progeny.
- Paramyxoviruses: attachment protein (HN, H, or G) binds the receptor; F fuses.
- Herpes simplex virus: gD binds receptors; gH/gL and gB execute fusion.

---

### Envelope Assembly and Budding

#### Concrete example: HIV-1

1. **Gag polyprotein** is synthesized in the cytoplasm. Its N-terminal **matrix (MA)** domain is myristoylated and has a patch of basic residues that bind the lipid **PI(4,5)P2** at the plasma membrane.
2. Gag molecules multimerize at the membrane, forming an immature lattice and curving the membrane outward.
3. **Env** glycoprotein, which is synthesized in the ER, glycosylated, and cleaved by furin into gp120 and gp41, is delivered to the plasma membrane and incorporated into the bud.
4. The **late domain** of Gag (the p6 region) recruits the cellular **ESCRT** (Endosomal Sorting Complexes Required for Transport) machinery.
5. ESCRT-III polymers constrict the bud neck, and the ATPase **VPS4** remodels them, leading to membrane scission and particle release.
6. After release, the viral **protease** cleaves Gag into its mature components, and the capsid rearranges into the mature conical core.

```mermaid
flowchart TD
    A["Gag synthesized in cytoplasm"] --> B["MA binds PI(4,5)P2 at plasma membrane"]
    B --> C["Gag multimerization and membrane curvature"]
    D["Env made in ER, glycosylated, cleaved by furin"] --> E["Env delivered to plasma membrane"]
    E --> C
    C --> F["p6 late domain recruits ESCRT proteins"]
    F --> G["ESCRT-III constricts bud neck"]
    G --> H["VPS4 ATPase drives scission"]
    H --> I["Immature virion released"]
    I --> J["Protease cleaves Gag, capsid matures"]
    J --> K["Infectious virion"]
```

#### Driving forces for budding

| Strategy | Description | Examples |
| --- | --- | --- |
| **Capsid- or Gag-driven budding** | The internal protein layer polymerizes against the membrane and provides the driving force to bend it | Retroviruses, filoviruses (VP40), rhabdoviruses (M protein) |
| **Glycoprotein-nucleocapsid interaction** | Specific binding between cytoplasmic tails of spikes and the nucleocapsid or capsid drives wrapping | Alphaviruses (regular T=4 glycoprotein lattice interacting with the nucleocapsid) |
| **Matrix-mediated assembly** | A matrix layer coordinates spike and nucleocapsid incorporation | Influenza M1, paramyxovirus M |
| **Scission by ESCRT or viral factors** | Final neck constriction by host ESCRT complexes or viral proteins | HIV-1, Ebola, many others; influenza A virus uses a mechanism that involves M2 (and may be partly ESCRT-independent) |

[Inference] The relative importance of ESCRT versus virus-encoded scission factors appears to differ among viruses, and for influenza A virus the evidence points to more than one contributing mechanism.

#### Spike incorporation: selective or passive?

Some viruses incorporate their own spikes very selectively (through cytoplasmic-tail interactions with matrix or capsid), while host proteins are often incorporated by passive inclusion or partial exclusion. HIV-1 Env incorporation, for example, depends on interactions involving the long gp41 cytoplasmic tail and MA, and its incorporation is notably low in number per virion.

#### Maturation by proteolysis

Many envelope proteins are made as precursors that need cleavage:

- **HIV-1 Env:** gp160 is cleaved by furin into gp120 (surface, receptor-binding) and gp41 (transmembrane, fusion).
- **Influenza HA:** HA0 is cleaved into HA1 and HA2. Cleavage at a monobasic site by trypsin-like proteases limits infection to tissues expressing such proteases (respiratory and, in some species, intestinal tracts). Highly pathogenic avian influenza viruses carry a **polybasic cleavage site** cleavable by furin-like proteases that are widespread, allowing systemic infection in birds.
- **Flavivirus prM:** cleaved by furin to M in the trans-Golgi network, a step necessary for infectivity.
- **SARS-CoV-2 S:** cleaved at the S1/S2 junction by furin-like proteases, and further at S2′ by TMPRSS2 or cathepsins depending on entry route.

---

### Envelope-Mediated Entry: Membrane Fusion

Enveloped virus entry requires merging the viral envelope with a cell membrane to deliver the nucleocapsid into the cytoplasm. Two broad entry routes exist:

| Route | Trigger | Examples |
| --- | --- | --- |
| **Fusion at the plasma membrane** (pH-independent) | Receptor binding (and sometimes co-receptor binding or protease cleavage) | HIV-1 (generally), measles virus, many paramyxoviruses, SARS-CoV-2 via TMPRSS2 (in cell types expressing it) |
| **Fusion in endosomes** (pH-dependent) | Low pH in the endosome (plus sometimes proteases such as cathepsins) | Influenza A virus, VSV, flaviviruses, alphaviruses, SARS-CoV-2 via cathepsin route (in cells lacking TMPRSS2) |

#### Stages of membrane fusion (the stalk model)

1. **Attachment:** The spike binds receptor(s) on the host cell.
2. **Trigger:** A conformational signal (low pH, receptor binding, or protease cleavage) destabilizes the prefusion spike.
3. **Fusion peptide insertion:** The newly exposed fusion peptide or loop inserts into the target membrane, forming an extended **pre-hairpin intermediate** that bridges the two membranes.
4. **Hairpin formation:** The protein folds back on itself, bringing the viral and cellular membranes close.
5. **Hemifusion stalk:** The outer (contacting) leaflets of the two membranes merge, while the inner leaflets remain distinct.
6. **Fusion pore:** The inner leaflets merge, producing a pore that connects the virion interior with the cytoplasm.
7. **Pore expansion and release:** The pore enlarges so the nucleocapsid can enter the cytoplasm.

```mermaid
flowchart TD
    A["Spike binds receptor"] --> B["Trigger: low pH, receptor binding, or protease cleavage"]
    B --> C["Fusion peptide or loop exposed and inserted into target membrane"]
    C --> D["Pre-hairpin intermediate bridges both membranes"]
    D --> E["Refolding into hairpin or six-helix bundle"]
    E --> F["Hemifusion: outer leaflets merge"]
    F --> G["Fusion pore forms: inner leaflets merge"]
    G --> H["Pore expands, nucleocapsid released into cytoplasm"]
```

#### Energetics

Membrane fusion has a significant energy barrier. The free energy released by the spike's refolding from a metastable prefusion state to a stable postfusion state is thought to pay for the intermediates. In rough terms, with $\Delta G_{\text{refold}}$ the free energy released per spike and $n$ the number of spikes cooperating at the fusion site:

$$n \cdot |\Delta G_{\text{refold}}| \gtrsim \Delta G^{\ddagger}_{\text{fusion}}$$

where $\Delta G^{\ddagger}_{\text{fusion}}$ is the activation barrier for forming the hemifusion stalk and pore. This is a conceptual simplification. [Inference] Experimental work suggests that several (often estimated at roughly 3–8) spikes act cooperatively in a fusion event for viruses such as influenza, but the exact number depends on the virus and conditions, and the inequality above should be read as an organizing idea, not a measured relationship.

#### Influenza HA: a worked mechanistic example

1. The virus binds sialic acid-containing glycans via HA1.
2. The virion is taken up by endocytosis and the endosome acidifies (to approximately pH 5–6 depending on strain).
3. Low pH triggers HA2 to extend, throwing the **fusion peptide** (N-terminus of HA2) toward the endosomal membrane.
4. HA2 refolds into a six-helix bundle, merging membranes.
5. In parallel, the M2 channel acidifies the virion interior, helping release the ribonucleoprotein complexes from M1.
6. The ribonucleoproteins enter the cytoplasm and then the nucleus, where influenza RNA replication occurs.

**Output:** The fusion pH threshold of HA (strain-dependent) tunes where in the endocytic pathway fusion occurs, and is a recognized factor in host adaptation and transmissibility.

---

### Antigenicity and Immune Interactions

**Key Points**

- Envelope glycoproteins are the main targets of **neutralizing antibodies** because they are exposed on the virion surface and mediate entry.
- Viruses evade immunity through several mechanisms that exploit envelope features:
  - **Antigenic drift:** gradual accumulation of point mutations in surface proteins (influenza HA and NA), driven by immune selection.
  - **Antigenic shift:** reassortment of genome segments, producing a new HA or NA subtype (relevant to influenza A pandemics).
  - **Glycan shielding:** dense N-linked glycans hide conserved protein surfaces (HIV-1 Env).
  - **Conformational masking and metastability:** receptor-binding sites are hidden or transiently exposed.
  - **Low spike density:** HIV-1 virions carry few Env trimers, which makes it harder for antibodies to bind bivalently and cross-link spikes (a hypothesis commonly cited, with some experimental support).
- **Complement and antibody-dependent mechanisms:** Antibodies bound to the envelope can recruit complement (which can lyse enveloped virions) or Fc receptor-bearing cells.
- **Host protein incorporation** can alter immune recognition and tropism.

#### Neuraminidase and release

Influenza **neuraminidase** cleaves sialic acid from glycoproteins and glycolipids. This prevents virions from clumping at the cell surface and from binding to decoy receptors in mucus, allowing release and spread. Neuraminidase inhibitors (such as oseltamivir and zanamivir) act on this enzyme. [Unverified] Resistance prevalence and clinical recommendations for these drugs change over time and by season, so consult current public health guidance.

---

### Stability, Inactivation, and Practical Consequences

| Property | Consequence for enveloped viruses |
| --- | --- |
| **Lipid dependence** | Disruption of the bilayer inactivates the virion |
| **Sensitivity to detergents, alcohols, and organic solvents** | Soap, alcohol-based hand rubs, and lipid solvents generally inactivate enveloped viruses efficiently |
| **Sensitivity to drying and heat** | Many enveloped viruses lose infectivity relatively quickly outside the host, although survival time depends on humidity, temperature, surface type, and the protective matrix (mucus, proteins) |
| **Transmission routes** | Often require close contact, respiratory droplets or aerosols, bodily fluids, or vectors, with fewer cases of long-term environmental persistence |
| **Release mode** | Budding can release virions without killing the cell immediately (e.g., HIV-1, influenza), though cell damage often follows |

Non-enveloped viruses tend to be more resistant to desiccation, detergents, and many disinfectants, though susceptibility varies. Specific disinfection recommendations should be confirmed against current guidance from public health authorities, since efficacy depends on contact time, concentration, and conditions.

---

### Structural Organization Across Representative Viruses

| Virus | Envelope origin | Glycoproteins | Internal layer | Spike organization | Notes |
| --- | --- | --- | --- | --- | --- |
| Influenza A | Plasma membrane | HA (trimer), NA (tetramer), M2 | M1 matrix, eight ribonucleoprotein segments | Irregular, dense array | Pleomorphic, spherical or filamentous |
| HIV-1 | Plasma membrane | Env (gp120/gp41 trimer) | MA, then conical capsid (CA) | Few spikes per virion | Immature lattice transforms on maturation |
| SARS-CoV-2 | ERGIC | S (trimer), M, E | Helical nucleocapsid (N protein with RNA) | Irregularly distributed S trimers | M protein is the most abundant structural membrane protein |
| Sindbis and other alphaviruses | Plasma membrane | E1/E2 heterodimers forming trimeric spikes | Icosahedral nucleocapsid (T=4) | Regular T=4 icosahedral lattice | Rare example of icosahedral glycoprotein shell |
| Dengue and Zika (flaviviruses) | ER | E (and prM/M) | Nucleocapsid (the capsid protein C with RNA), not clearly icosahedral | Herringbone arrangement of E dimers on a smooth particle | Maturation involves prM cleavage |
| Herpes simplex virus | Trans-Golgi network or endosome-derived membranes | gB, gD, gH/gL, others | Tegument layer around icosahedral capsid (T=16) | Sparse, irregular | Tegument sits between capsid and envelope |
| Ebola virus | Plasma membrane | GP (trimer) | VP40 matrix, helical nucleocapsid | Irregular | Filamentous particles |
| Vaccinia (poxvirus) | Cytoplasmic membrane compartments | Several envelope proteins | Dumbbell-shaped core | Complex | Multiple infectious forms with different membrane layers |

---

### Structural Methods for Envelopes

| Method | What it shows | Typical use |
| --- | --- | --- |
| **Cryo-electron tomography** | 3D structure of individual, non-identical enveloped virions, including spike distribution | Pleomorphic virions (influenza, HIV-1, SARS-CoV-2) |
| **Cryo-electron microscopy (single-particle)** | Near-atomic structure of purified glycoprotein ectodomains or symmetric virions | Spike structures, antibody complexes |
| **Subtomogram averaging** | Averages many spike positions from tomograms to improve resolution | Spikes on intact virions |
| **X-ray crystallography** | Atomic structures of glycoprotein ectodomains and fragments | Early fusion protein structures (e.g., HA) |
| **Mass spectrometry (lipidomics)** | Lipid composition of purified virions | Comparing virion and host membrane lipids |
| **Fluorescence microscopy and FRET-based fusion assays** | Timing and kinetics of fusion events | Hemifusion and pore formation studies |

**Limitation:** Spikes on enveloped virions are often flexible and sparsely distributed, so symmetry averaging (which works well for icosahedral capsids) cannot be applied to the whole particle. Tomographic methods address this at the cost of lower resolution.

---

### Quantitative Tools

#### Surface area and spike density

For an approximately spherical virion of radius $r$, the envelope surface area is:

$$A = 4\pi r^2$$

Spike density (spikes per unit area) is:

$$\sigma = \frac{N_{\text{spikes}}}{4\pi r^2}$$

**Worked example (influenza-like, illustrative values):** A virion of diameter 100 nm ($r = 50$ nm) with 350 spikes:

$$A = 4\pi (50)^2 \approx 31{,}416\ \text{nm}^2$$



$$\sigma = \frac{350}{31{,}416} \approx 0.011\ \text{spikes/nm}^2$$

The mean center-to-center spacing, assuming even distribution, is approximately:

$$d \approx \frac{1}{\sqrt{\sigma}} \approx \frac{1}{\sqrt{0.011}} \approx 9.5\ \text{nm}$$

**Output:** Roughly 11 spikes per 1000 nm², with a mean spacing near 10 nm. Real distributions are uneven, so this is only an order-of-magnitude illustration.

**Worked example (HIV-1-like, illustrative values):** A virion of diameter 120 nm ($r=60$ nm) with 14 Env trimers:

$$A = 4\pi (60)^2 \approx 45{,}239\ \text{nm}^2$$



$$\sigma = \frac{14}{45{,}239} \approx 3.1\times10^{-4}\ \text{spikes/nm}^2$$



$$d \approx \frac{1}{\sqrt{3.1\times10^{-4}}} \approx 57\ \text{nm}$$

**Output:** The mean spacing is about 57 nm, far larger than influenza's, consistent with the idea that sparse spikes complicate bivalent antibody binding (a typical IgG spans roughly 10–15 nm between its two antigen-binding sites).

#### Lipid-to-protein area estimate

If the bilayer area is $A$ and the average area per lipid headgroup per leaflet is $a_L \approx 0.6\ \text{nm}^2$ (a typical order of magnitude), the number of lipid molecules in the bilayer is approximately:

$$N_{\text{lipid}} \approx \frac{2A}{a_L}$$

**Worked example:** For $A = 31{,}416\ \text{nm}^2$:

$$N_{\text{lipid}} \approx \frac{2 \times 31{,}416}{0.6} \approx 1.05\times10^{5}$$

**Output:** On the order of $10^5$ lipid molecules, ignoring the area occupied by proteins.

#### Hemifusion and fusion kinetics (conceptual)

If fusion proceeds through a sequence of $m$ roughly irreversible steps, each with rate constant $k$, the waiting time distribution for the whole event is approximately gamma-distributed with mean:

$$\langle t \rangle = \frac{m}{k}$$

Single-virion fusion experiments commonly fit such multi-step models. [Inference] The best-fit number of steps in published single-particle studies is sometimes interpreted as reflecting the number of spikes or conformational transitions required, but that interpretation is model-dependent.

#### Python helper for spike statistics

```python
import math

def spike_stats(diameter_nm, n_spikes, area_per_lipid_nm2=0.6):
    r = diameter_nm / 2.0
    area = 4.0 * math.pi * r**2
    density = n_spikes / area
    spacing = 1.0 / math.sqrt(density)
    n_lipid = 2.0 * area / area_per_lipid_nm2
    return {
        "area_nm2": round(area, 1),
        "density_per_nm2": density,
        "mean_spacing_nm": round(spacing, 1),
        "approx_lipids": round(n_lipid, -3),
    }

print("Influenza-like:", spike_stats(100, 350))
print("HIV-1-like   :", spike_stats(120, 14))
```

[Inference] Running this code should reproduce the hand calculations above (area about 31,416 nm² and spacing near 9.5 nm for the influenza-like case; area about 45,239 nm² and spacing near 57 nm for the HIV-1-like case); the code has not been executed here.

---

### Illustration

(Enveloped Virion Cross-Section diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" role="img">
<title>Enveloped Virion Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="900" height="560" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Enveloped Virion Cross-Section (svg_diagram)</text>
<circle cx="300" cy="290" r="200" fill="#fdf6e8" stroke="#8a5a00" stroke-width="3" />
<circle cx="300" cy="290" r="178" fill="#ffffff" stroke="#8a5a00" stroke-width="3" />
<circle cx="300" cy="290" r="165" fill="#e8f1fb" stroke="#1a5fb4" stroke-width="2" />
<circle cx="300" cy="290" r="95" fill="#f3e8fb" stroke="#6a2c91" stroke-width="3" />
<path d="M240,290 C260,240 340,240 360,290 C340,340 260,340 240,290 Z" fill="#fde8d0" stroke="#aa5500" stroke-width="2" />
<text x="300" y="295" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Genome</text>
<line x1="300" y1="90" x2="300" y2="60" stroke="#aa0000" stroke-width="3" />
<polygon points="288,60 312,60 300,42" fill="#aa0000" />
<line x1="440" y1="148" x2="462" y2="126" stroke="#aa0000" stroke-width="3" />
<polygon points="452,118 472,138 478,116" fill="#aa0000" />
<line x1="500" y1="290" x2="530" y2="290" stroke="#aa0000" stroke-width="3" />
<polygon points="530,278 530,302 548,290" fill="#aa0000" />
<line x1="440" y1="432" x2="462" y2="454" stroke="#aa0000" stroke-width="3" />
<polygon points="452,462 472,442 478,464" fill="#aa0000" />
<line x1="160" y1="148" x2="138" y2="126" stroke="#aa0000" stroke-width="3" />
<polygon points="148,118 128,138 122,116" fill="#aa0000" />
<line x1="100" y1="290" x2="70" y2="290" stroke="#aa0000" stroke-width="3" />
<polygon points="70,278 70,302 52,290" fill="#aa0000" />
<text x="600" y="90" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Labels</text>
<line x1="600" y1="105" x2="560" y2="105" stroke="#aa0000" stroke-width="3" />
<text x="610" y="110" font-family="sans-serif" font-size="12" fill="#111111">Glycoprotein spikes (trimers)</text>
<line x1="600" y1="150" x2="560" y2="150" stroke="#8a5a00" stroke-width="5" />
<text x="610" y="155" font-family="sans-serif" font-size="12" fill="#111111">Lipid bilayer (host-derived)</text>
<line x1="600" y1="195" x2="560" y2="195" stroke="#1a5fb4" stroke-width="5" />
<text x="610" y="200" font-family="sans-serif" font-size="12" fill="#111111">Matrix protein layer</text>
<line x1="600" y1="240" x2="560" y2="240" stroke="#6a2c91" stroke-width="5" />
<text x="610" y="245" font-family="sans-serif" font-size="12" fill="#111111">Capsid / nucleocapsid</text>
<line x1="600" y1="285" x2="560" y2="285" stroke="#aa5500" stroke-width="5" />
<text x="610" y="290" font-family="sans-serif" font-size="12" fill="#111111">Nucleic acid genome</text>
<text x="590" y="350" font-family="sans-serif" font-size="12" fill="#111111">Schematic only: layer thicknesses,</text>
<text x="590" y="368" font-family="sans-serif" font-size="12" fill="#111111">spike number, and arrangement differ</text>
<text x="590" y="386" font-family="sans-serif" font-size="12" fill="#111111">greatly between virus families.</text>
</svg>

---

### Envelopes in Vaccines, Therapeutics, and Biotechnology

**Key Points**

- **Subunit and mRNA vaccines** frequently target an envelope glycoprotein (for example SARS-CoV-2 S, stabilized in its prefusion conformation, or respiratory syncytial virus F stabilized in prefusion form). Structure-based stabilization of the metastable prefusion state is an established design strategy.
- **Neutralizing antibodies** and **entry inhibitors** act on envelope proteins or the receptor interaction. Examples include fusion inhibitor peptides that mimic gp41 helices, receptor or co-receptor blockers, and monoclonal antibodies against HA stem or spike receptor-binding domains. [Unverified] Specific approved products, indications, and resistance patterns change over time, so confirm against current regulatory and clinical sources.
- **Pseudotyped viral vectors:** Lentiviral or VSV-based vectors can be given a different envelope glycoprotein (for example VSV-G) to change host range (tropism) and increase stability. Pseudotyping works because many envelope glycoproteins can be incorporated into a heterologous virion core.
- **Viral glycoproteins as research tools:** Cell-cell fusion assays and pseudovirus neutralization assays use envelope proteins to measure entry and antibody activity without handling fully replicating pathogenic viruses.
- **Envelope-targeting disinfection:** Because the lipid envelope is vulnerable, detergent- and alcohol-based inactivation is a standard biosafety tool for enveloped viruses.

---

### Common Misconceptions

- **"The virus makes its own envelope lipids."** Envelope lipids come from the host membrane. Viral proteins modify and select, but do not synthesize the lipids.
- **"All enveloped viruses bud from the plasma membrane."** Budding sites include the ER, ERGIC, Golgi, nuclear membrane, and others.
- **"The envelope and the capsid are the same thing."** The capsid is protein and encloses the genome. The envelope is a lipid bilayer that surrounds the nucleocapsid.
- **"Envelope spikes are only for binding."** Spikes typically mediate both receptor binding and membrane fusion, and sometimes enzymatic activity (neuraminidase).
- **"Enveloped viruses are more dangerous because they have more structure."** Environmental fragility and pathogenicity are separate properties. Many enveloped viruses are highly transmissible through direct or respiratory routes despite poor environmental stability.
- **"Fusion is a single step."** Fusion proceeds through ordered intermediates (pre-hairpin, hemifusion stalk, pore).
- **"Budding always kills the cell."** Release by budding can occur without immediate lysis, although infection often eventually damages or kills the cell.
- **"Spike number is similar across enveloped viruses."** It ranges from roughly a dozen (HIV-1) to several hundred (influenza), a difference with consequences for antibody binding and neutralization.

---

### Checkpoints

Try to answer before reading the answers.

1. Why does a viral glycoprotein domain inside the ER lumen end up on the outside of the virion?
2. What are the two principal functions of envelope glycoproteins?
3. In the HIV-1 budding sequence, which cellular machinery performs the final scission, and what viral element recruits it?
4. Why can a polybasic cleavage site in influenza HA broaden the range of tissues infected?
5. Why are enveloped viruses generally inactivated more easily by soap and alcohol-based hand rubs than non-enveloped viruses?
6. Calculate the envelope surface area of a spherical virion with a diameter of 80 nm.

**Checkpoint Answers**

1. Topologically, the ER and Golgi lumen is equivalent to the cell exterior. When a vesicle or bud forms and pinches off, the luminal-facing side of the membrane becomes the outer face of the virion envelope.
2. Receptor binding (attachment) and membrane fusion. (Some viruses add enzymatic activity such as neuraminidase.)
3. The cellular ESCRT machinery (with the VPS4 ATPase) performs scission, recruited by the late domain in the p6 region of Gag.
4. A polybasic site can be cleaved by furin-like proteases that are present in many tissues, rather than only by trypsin-like proteases restricted to certain tissues, so HA can be activated in more tissues.
5. Soap and alcohol disrupt lipid bilayers, destroying the envelope and the glycoproteins needed for entry. Non-enveloped virions lack that lipid layer.
6. $r = 40$ nm, so $A = 4\pi (40)^2 = 4\pi \times 1600 \approx 20{,}106\ \text{nm}^2$.

---

### Conclusion

A viral envelope is a host-derived lipid bilayer remodeled by viral proteins. Its lipids come from the membrane at the site of budding (plasma membrane, ER, ERGIC, Golgi, or nuclear membrane), while its glycoproteins, matrix proteins, and sometimes viroporins are virus-encoded. Envelope glycoproteins attach the virion to the host cell and drive membrane fusion through metastable conformational changes, using class I, II, or III fusion machinery. Assembly and budding are driven by matrix or capsid proteins and completed by host ESCRT machinery or virus-specific factors. The envelope shapes antigenicity, immune evasion, environmental stability, and the design of vaccines, antivirals, and viral vectors.

---

### Related Topics

- Viral membrane fusion mechanisms and fusion protein classes
- Viral entry pathways: receptor-mediated endocytosis and macropinocytosis
- ESCRT machinery and viral budding
- Viral glycoprotein structure and glycan shielding
- Influenza antigenic drift and shift
- HIV-1 assembly, maturation, and Env incorporation
- Coronavirus structure and the spike protein
- Herpesvirus envelopment and egress
- Lipid rafts and membrane microdomains in viral assembly
- Pseudotyping and viral vector design
- Neutralizing antibodies and vaccine immunogen design
- Cryo-electron tomography of enveloped viruses