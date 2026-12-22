## Prions


A **prion** (proteinaceous infectious particle) is an infectious agent whose essential component is a misfolded, self-propagating conformer of a host-encoded protein, with no requirement for a agent-specific nucleic acid. In mammals the protein is the **cellular prion protein** (PrP^C), encoded by the *PRNP* gene. Its misfolded, aggregation-prone isoform is called **PrP^Sc** ("Sc" for scrapie). Prions cause **transmissible spongiform encephalopathies (TSEs)**, also called prion diseases: fatal, progressive neurodegenerative disorders that affect humans and many other mammals.

**Key Points**

- PrP^C and PrP^Sc have the same amino acid sequence but different conformations. PrP^C is rich in α-helix, while PrP^Sc is rich in β-sheet and assembles into amyloid-like, protease-resistant aggregates.
- Prions propagate by **templated conversion**: PrP^Sc recruits PrP^C and converts it, most plausibly through nucleated polymerization and fragmentation of fibrils.
- Prion diseases can arise sporadically, through inherited *PRNP* mutations, or by acquisition (dietary, iatrogenic, or environmental exposure).
- Prions occur as **strains**: distinct PrP^Sc conformations that encode heritable phenotypic differences such as incubation period and neuropathology.
- Prions resist many standard sterilization methods, so decontamination requires specialized procedures.
- Diagnosis relies on clinical findings, MRI, EEG, CSF biomarkers, amplification assays such as RT-QuIC, and neuropathology.
- No approved disease-modifying therapy exists, and PrP-lowering strategies are under investigation.
- Prion-like templated misfolding is a broader biological principle seen in yeast, fungal, and neurodegenerative-disease proteins.

### Definition and Scope

| Term | Meaning |
| --- | --- |
| Prion | Infectious, self-propagating protein conformer |
| PrP^C | Normal, cell-surface, GPI-anchored host glycoprotein |
| PrP^Sc | Disease-associated, misfolded, aggregated isoform |
| PrP^res | Protease-resistant PrP detected experimentally (operational term) |
| PrP 27–30 | Protease K-resistant core of PrP^Sc (~27–30 kDa glycoforms) |
| TSE | Transmissible spongiform encephalopathy |
| *PRNP* / *Prnp* | Human / mouse prion protein gene |

**Comparison with other infectious and subviral agents**

| Feature | Conventional virus | Viroid | Prion |
| --- | --- | --- | --- |
| Essential informational molecule | DNA or RNA | Circular RNA | Protein conformation |
| Nucleic acid required for infectivity | Yes | Yes | No |
| Encodes its own proteins | Yes | No | No (uses host *PRNP* product) |
| Typical hosts | All domains of life | Plants | Mammals (also yeast and fungal prion-like elements) |
| Immune response | Usually adaptive immunity | Not applicable (plant RNA silencing) | Generally no classical adaptive immune response |
| Resistance to UV and nucleases | Low | Low to moderate | High |

### Historical Development

| Period | Milestone |
| --- | --- |
| 18th century onward | Scrapie recognized in sheep and goats |
| 1936 | Cuillé and Chelle demonstrated experimental transmission of scrapie |
| 1950s | Kuru described among the Fore people of Papua New Guinea; Gajdusek and colleagues later showed transmissibility to chimpanzees |
| 1959 | Hadlow noted similarities between kuru and scrapie neuropathology |
| 1967 | Alper and colleagues observed that the scrapie agent resisted ionizing radiation that inactivates nucleic acids; Griffith proposed that a self-replicating protein could be responsible |
| 1982 | Prusiner coined "prion" and reported partial purification of a protein-enriched infectious fraction |
| 1985–1986 | *PRNP* gene identified as a host gene; BSE recognized in UK cattle |
| 1993 | *Prnp*-null mice shown to be resistant to scrapie (Büeler et al.) |
| 1996 | Variant CJD (vCJD) reported and linked to BSE exposure |
| 1997 | Nobel Prize in Physiology or Medicine awarded to Prusiner (Gajdusek shared the 1976 prize for kuru research) |
| 2000s | Cell-free conversion and amplification (PMCA, RT-QuIC); infectious prions produced from recombinant PrP |
| 2020s | Near-atomic cryo-EM structures of ex vivo infectious prion fibrils |

### Prion Protein Biology

#### Gene, Biosynthesis, and Processing

- **Gene:** human *PRNP* lies on chromosome 20p13, with the open reading frame contained in a single exon. Mouse *Prnp* lies on chromosome 2.
- **Expression:** highest in neurons of the central nervous system, with lower expression in lymphoid tissue, muscle, and other tissues.
- **Biosynthesis:** the human precursor has 253 residues. The N-terminal signal peptide (residues 1–22) is removed during entry into the endoplasmic reticulum. The C-terminal GPI-signal sequence (residues ~232–253) is replaced by a **glycosylphosphatidylinositol (GPI) anchor**. The mature protein is ~23–231.
- **Post-translational modifications:** N-linked glycosylation at Asn181 and Asn197 (human numbering), giving unglycosylated, mono-, and diglycosylated forms, plus a single disulfide bond between Cys179 and Cys214.
- **Trafficking:** the protein travels through the secretory pathway to the outer leaflet of the plasma membrane, enriched in lipid rafts, and recycles through endocytosis.
- **Endoproteolysis:** α-cleavage near residues 110/111 (involving ADAM10) yields N1 and C1 fragments. β-cleavage, often associated with oxidative conditions, yields N2 and C2 fragments.

#### Domain Architecture

Figure: schematic of human PrP, with positions scaled to residue number.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" role="img" aria-label="Domain architecture of human prion protein">
<title>Human Prion Protein Domain Architecture (svg_diagram)</title>
<rect width="660" height="300" fill="#ffffff" />
<text x="330" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Human Prion Protein Domain Architecture (svg_diagram)</text>
<rect x="40" y="110" width="49" height="50" fill="#c9b6e4" stroke="#111111" />
<rect x="89" y="110" width="62" height="50" fill="#f2cc8f" stroke="#111111" />
<rect x="151" y="110" width="91" height="50" fill="#e07a5f" stroke="#111111" />
<rect x="242" y="110" width="42" height="50" fill="#f2cc8f" stroke="#111111" />
<rect x="284" y="110" width="53" height="50" fill="#81b29a" stroke="#111111" />
<rect x="337" y="110" width="215" height="50" fill="#a8c5e6" stroke="#111111" />
<rect x="552" y="110" width="49" height="50" fill="#c9b6e4" stroke="#111111" />
<text x="64" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP</text>
<text x="120" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">N-term</text>
<text x="196" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Octarepeats</text>
<text x="263" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Flex</text>
<text x="310" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HR</text>
<text x="444" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Globular domain (H1-H3, S1-S2)</text>
<text x="576" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GPI</text>
<text x="40" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">1</text>
<text x="89" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">23</text>
<text x="151" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">51</text>
<text x="242" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">91</text>
<text x="284" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">111</text>
<text x="337" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">135</text>
<text x="552" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">232</text>
<text x="601" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">253</text>
<line x1="441" y1="110" x2="441" y2="88" stroke="#111111" />
<circle cx="441" cy="83" r="5" fill="#e07a5f" stroke="#111111" />
<text x="441" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">N181</text>
<line x1="476" y1="110" x2="476" y2="88" stroke="#111111" />
<circle cx="476" cy="83" r="5" fill="#e07a5f" stroke="#111111" />
<text x="476" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">N197</text>
<path d="M436,160 L436,205 L514,205 L514,160" fill="none" stroke="#111111" />
<text x="475" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Cys179-Cys214 disulfide</text>
<text x="330" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">SP: signal peptide; HR: hydrophobic region; H: helix; S: strand; GPI: GPI-anchor signal.</text>
<text x="330" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Boundaries are approximate. Signal peptide and GPI signal are removed during maturation.</text>
</svg>

- **Unstructured N-terminal region (~23–120):** flexible and includes the **octapeptide repeat region** (residues 51–91; one nonapeptide followed by four octapeptides, consensus PHGGGWGQ), which binds Cu²⁺ through histidine side chains.
- **Hydrophobic region (~111–134):** implicated in membrane association and in the conformational transition.
- **Globular C-terminal domain (~125–228):** three α-helices (H1 ~144–154, H2 ~173–194, H3 ~200–228) and a short two-stranded antiparallel β-sheet (S1 ~128–131, S2 ~161–164).
- **Codon 129 polymorphism:** residue 129 is methionine (M) or valine (V) in humans, and the genotype influences susceptibility and disease phenotype.

**Example:** analysis of the octapeptide repeat region with Python:

```python
import re

OCTA = "PHGGGWGQ"
region = "PQGGGGWGQ" + OCTA * 4     # residues 51-91 of human PrP

print("Region length:", len(region))
print("Octapeptide repeats:", len(re.findall(OCTA, region)))
print("Histidines:", region.count("H"))
```

**Output:**



```
Region length: 41
Octapeptide repeats: 4
Histidines: 4
```

Inherited insertions that increase the number of octapeptide repeats are associated with familial prion disease.

#### PrP^C Compared with PrP^Sc

| Property | PrP^C | PrP^Sc |
| --- | --- | --- |
| Origin | Normal host gene product | Misfolded conformer of the same polypeptide |
| Secondary structure (spectroscopy, approximate) | ~40% α-helix, ~3% β-sheet | ~30% α-helix, ~45% β-sheet |
| Quaternary state | Monomeric | Oligomers and fibrils (amyloid-like) |
| Solubility in mild detergent | Soluble | Insoluble |
| Protease K digestion | Fully digested | N-terminus removed, resistant core (PrP 27–30) remains |
| Localization | Cell surface (GPI-anchored) | Extracellular and endolysosomal deposits |
| Infectivity | None | Associated with infectivity |

Some infectious or toxic PrP species are protease-sensitive, so protease resistance is an operational property and not a perfect proxy for infectivity.

#### Proposed Functions of PrP^C

The physiological role of PrP^C is not fully settled. *Prnp*-null mice are viable, which indicates that PrP^C is not essential for development. Reported roles include:

- **Myelin maintenance:** PrP^C acts as an agonist of the adhesion G-protein-coupled receptor GPR126 (ADGRG6) in Schwann cells, and its loss leads to peripheral demyelination in knockout mice (Kuffer et al., 2016).
- **Copper and metal homeostasis:** through binding at the octarepeat region.
- **Synaptic and neuroprotective signaling:** modulation of receptors and stress responses. [Inference: many of these functions are inferred from cell and animal models, and findings vary between systems.]

Besides PrP^C, the prion protein gene family includes *Prnd* (Doppel) and *Sprn* (Shadoo). Ectopic Doppel expression causes ataxia in some knockout lines.

### Mechanism of Prion Replication

#### The Protein-Only Hypothesis

The protein-only hypothesis states that infectivity is encoded by the conformation of PrP^Sc, not by a nucleic acid. Supporting evidence includes:

- Infectivity is resistant to UV, ionizing radiation, and nucleases, but sensitive to procedures that denature proteins.
- *Prnp*-null mice are resistant to prion infection, and neurografts of PrP-null tissue in wild-type hosts are not damaged by neighboring PrP^Sc (Brandner et al., 1996).
- Prions can be generated from defined components: PrP^C with lipid and RNA cofactors (Deleault et al., 2007), and recombinant PrP converted in vitro to an infectious form (Wang et al., 2010; Legname et al., 2004).
- Strain information is retained in PrP^Sc conformation, as shown by strain-specific cryo-EM and biochemical differences.

Remaining questions concern the contribution of cofactors and the exact composition of the infectious unit.

#### Conversion Models

```mermaid
flowchart TD
    subgraph T ["Template-assisted refolding model"]
        T1["PrP^C monomer"] --> T2["Binds PrP^Sc: heterodimer"]
        T2 --> T3["Conformational conversion"]
        T3 --> T4["Two PrP^Sc molecules"]
        T4 --> T2
    end
    subgraph N ["Nucleated polymerization model"]
        N1["PrP^C monomer"] -->|"unfavorable equilibrium"| N2["Misfolded monomer"]
        N2 -->|"slow nucleation"| N3["Ordered oligomeric nucleus"]
        N3 -->|"rapid monomer addition"| N4["Elongating PrP^Sc fibril"]
        N4 -->|"fragmentation"| N5["More seeds"]
        N5 --> N4
    end
```

- **Template-assisted refolding:** a PrP^Sc molecule catalyzes the refolding of PrP^C through a heterodimer, with a high kinetic barrier that spontaneous conversion rarely overcomes.
- **Nucleated polymerization (seeding):** formation of a stable nucleus is the slow, rate-limiting step. Once a nucleus exists, monomers add rapidly, and **fragmentation** of fibrils creates additional growing ends. The model explains the long lag phases of prion disease and the dose-dependence of incubation time.
- **Cofactors:** lipids (e.g., phosphatidylethanolamine, POPG), polyanions, and RNA can promote conversion in vitro. [Inference: which cofactors operate in vivo, and in which tissues, is not established.]

#### Kinetics

Aggregation kinetics typically show a lag phase, an exponential phase, and a plateau. A simple fragmentation-elongation model uses the monomer concentration $m_0$, the elongation rate constant $k_+$, and the fragmentation rate constant $k_-$. At early times, when monomer depletion is negligible, the aggregate mass $M$ grows exponentially:

$$\frac{d^2 M}{dt^2} = k_+ k_- m_0 M \quad\Rightarrow\quad \kappa = \sqrt{k_+ k_- m_0}, \qquad M(t) \approx M_0 e^{\kappa t}$$

The doubling time is $t_d = \ln 2 / \kappa$, and the time to reach a detection threshold $M_{th}$ from a starting seed mass $M_0$ is:

$$t_{detect} = \frac{1}{\kappa}\ln\frac{M_{th}}{M_0}$$

Because $t_{detect}$ depends on $\ln M_0$, each 10-fold dilution of seed lengthens the lag by a constant amount $\ln(10)/\kappa$. This is the logic behind estimating seed quantity from lag time in amplification assays and behind the roughly log-linear relation between inoculum dose and incubation period in animal bioassays. [Inference: this is an idealized model, and real systems deviate because of secondary nucleation, clearance, and host factors.]

Figure: schematic aggregation curves for unseeded and seeded reactions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" role="img" aria-label="Seeded and unseeded aggregation kinetics">
<title>Prion Aggregation Kinetics Schematic (svg_diagram)</title>
<rect width="660" height="300" fill="#ffffff" />
<text x="330" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Prion Aggregation Kinetics Schematic (svg_diagram)</text>
<line x1="60" y1="240" x2="620" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="50" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="64" x2="620" y2="64" stroke="#888888" stroke-dasharray="4 4" />
<path d="M60,235 C200,235 280,232 320,205 C360,178 380,90 430,75 C470,66 560,64 620,64" fill="none" stroke="#e07a5f" stroke-width="3" />
<path d="M60,232 C90,228 120,190 150,150 C180,110 200,80 240,70 C280,64 400,64 620,64" fill="none" stroke="#3d405b" stroke-width="3" />
<text x="340" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Time</text>
<text x="22" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 22 145)">Aggregate mass</text>
<text x="200" y="224" font-family="Arial, sans-serif" font-size="11" fill="#444444">Lag phase</text>
<text x="355" y="130" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">Exponential growth</text>
<text x="560" y="54" font-family="Arial, sans-serif" font-size="11" fill="#444444">Plateau</text>
<line x1="400" y1="185" x2="430" y2="185" stroke="#e07a5f" stroke-width="3" />
<text x="438" y="189" font-family="Arial, sans-serif" font-size="11" fill="#111111">Unseeded (de novo nucleation)</text>
<line x1="400" y1="205" x2="430" y2="205" stroke="#3d405b" stroke-width="3" />
<text x="438" y="209" font-family="Arial, sans-serif" font-size="11" fill="#111111">Seeded (preformed PrP^Sc)</text>
</svg>

**Example:** estimating growth rate and detection time under the model:

```python
import math

k_plus, k_minus, m0 = 0.05, 0.01, 20.0   # illustrative units
kappa = math.sqrt(k_plus * k_minus * m0) # growth rate, 1/h

print("kappa (1/h):", round(kappa, 3))
print("doubling time (h):", round(math.log(2) / kappa, 2))
for dilution in (1e-3, 1e-6, 1e-9):
    t_detect = math.log(1.0 / dilution) / kappa
    print(f"seed {dilution:.0e}: time to detection (h) = {t_detect:.2f}")
```

**Output:**



```
kappa (1/h): 0.1
doubling time (h): 6.93
seed 1e-03: time to detection (h) = 69.08
seed 1e-06: time to detection (h) = 138.16
seed 1e-09: time to detection (h) = 207.23
```

#### Structure of PrP^Sc

- Early models proposed either a **β-helical (β-solenoid)** or a **parallel in-register intermolecular β-sheet (PIRIBS)** arrangement.
- Cryo-EM structures of ex vivo infectious fibrils, including hamster 263K (Kraus et al., 2021) and mouse RML (Manka et al., 2022; Hoyt et al., 2022), show PIRIBS-type architectures in which stacked PrP monomers form parallel β-sheet rungs, with glycans and GPI anchors projecting outward.
- Different strains show different fold details. [Inference: the number of structures solved remains small, and structural generality across species and strains is not yet established.]

### Prion Strains and Transmission Barriers

**Prion strains** are distinct heritable prion isolates that, when passaged in the same host genotype, produce reproducibly different phenotypes. They occur despite identical PrP primary sequence.

| Strain-defining property | Description |
| --- | --- |
| Incubation period | Time to clinical disease after inoculation |
| Lesion profile | Regional distribution and severity of neuropathology |
| PrP^res signature | Size of PK-resistant fragment and glycoform ratio on Western blot |
| Cell tropism and deposition pattern | Neurons, glia, lymphoid cells; plaques versus diffuse deposits |
| Stability | Resistance to denaturants such as guanidine hydrochloride |

- **Conformational selection:** strain information is thought to be enciphered in PrP^Sc conformation and copied during templated replication.
- **Prion evolution:** prion populations behave like quasispecies, in which a "cloud" of conformers can be selected by environment, drug pressure, or host (Li et al., 2010).
- **Species barrier:** transmission between species is often inefficient or yields long incubation. The barrier depends on PrP sequence compatibility, strain, and conformational compatibility, and it can diminish on serial passage.
- **Human strain typing:** PK-resistant PrP types 1 and 2 (~21 and ~19 kDa unglycosylated fragments) combined with codon 129 genotype define sCJD subtypes (e.g., MM1, MV2, VV2). vCJD shows a distinctive type 2B glycoform pattern with predominant diglycosylated PrP^res, which matched BSE in strain-typing studies (Collinge et al., 1996).

### Prion Diseases

```mermaid
flowchart TD
    A["Prion diseases"] --> B["Humans"]
    A --> C["Animals"]
    B --> B1["Sporadic: sCJD, sFI, VPSPr"]
    B --> B2["Genetic: gCJD, GSS, FFI"]
    B --> B3["Acquired: kuru, iatrogenic CJD, vCJD"]
    C --> C1["Scrapie: sheep, goats"]
    C --> C2["BSE: cattle, classical and atypical"]
    C --> C3["CWD: cervids"]
    C --> C4["Others: TME, FSE, camel prion disease"]
```

#### Human Prion Diseases

| Disease | Etiology | Key features |
| --- | --- | --- |
| Sporadic CJD (sCJD) | Spontaneous misfolding or somatic mutation (~85% of human cases) | Rapidly progressive dementia, myoclonus, ataxia; typical onset 60s; median survival ~4–6 months |
| Genetic CJD (gCJD) | *PRNP* mutations (e.g., E200K, V210I) | Variable onset; resembles sCJD in many families |
| Gerstmann–Sträussler–Scheinker (GSS) | *PRNP* mutations (e.g., P102L) | Slowly progressive cerebellar ataxia; multicentric PrP amyloid plaques |
| Fatal familial insomnia (FFI) | D178N with codon 129 M | Intractable insomnia, autonomic dysfunction, thalamic degeneration |
| Sporadic fatal insomnia (sFI) | Sporadic | Similar clinical phenotype to FFI without mutation |
| Variably protease-sensitive prionopathy (VPSPr) | Sporadic | Atypical protease sensitivity of PrP^Sc; rare |
| Kuru | Oral exposure through mortuary practices | Cerebellar ataxia; incubation periods up to several decades; epidemic among the Fore |
| Iatrogenic CJD (iCJD) | Contaminated growth hormone, dura mater grafts, neurosurgical instruments, corneal transplants | Phenotype reflects route of exposure |
| Variant CJD (vCJD) | Dietary exposure to BSE | Younger onset (median ~26–28 years), prominent psychiatric and sensory symptoms, longer survival (~13–14 months), florid plaques |

- **D178N dichotomy:** with 129M the phenotype is FFI, and with 129V it is a CJD-like disease.
- **Codon 129 effect:** homozygosity (MM or VV) is over-represented in sCJD, and heterozygosity is protective in several settings, including kuru (Mead et al., 2003). Nearly all confirmed vCJD cases have been 129MM. A rare naturally occurring G127V variant confers strong resistance to kuru (Asante et al., 2015).
- **Epidemiology:** sCJD incidence is about 1–2 cases per million per year worldwide.

#### Animal Prion Diseases

| Disease | Host | Notes |
| --- | --- | --- |
| Scrapie | Sheep, goats | Known for centuries; susceptibility influenced by *PRNP* codons 136, 154, 171 (ARR/ARR sheep are highly resistant); used in genetic breeding programs |
| Bovine spongiform encephalopathy (BSE) | Cattle | Classical BSE linked to contaminated meat-and-bone meal; atypical H-type and L-type BSE thought to arise spontaneously [Inference] |
| Chronic wasting disease (CWD) | Deer, elk, moose, reindeer | First recognized in the 1960s in North America; later found in Scandinavia and South Korea; shed in saliva, urine, feces |
| Transmissible mink encephalopathy (TME) | Farmed mink | Rare, feed-associated |
| Feline spongiform encephalopathy (FSE) | Domestic and captive cats | Linked to BSE-contaminated food |
| Camel prion disease | Dromedary camels | Reported in Algeria in 2018 |

### Transmission, Epidemiology, and Public Health

#### Routes of Transmission

- **Dietary or oral:** kuru, BSE, vCJD, and CWD.
- **Iatrogenic:** cadaver-derived human growth hormone and dura mater grafts, contaminated neurosurgical instruments and EEG depth electrodes, and corneal grafts.
- **Blood-borne:** a small number of vCJD transmissions via blood transfusion have been documented, which prompted donor-deferral policies and leukoreduction measures in several countries.
- **Environmental:** CWD and scrapie prions can persist in soil, and binding to soil minerals can modify infectivity. [Unverified: the contribution of plant uptake or contact to natural transmission.]
- **Vertical or maternal:** documented for some scrapie transmission via placenta, and not established for human disease.

#### BSE and Variant CJD

- BSE was identified in UK cattle in 1986 and peaked around 1992 with cumulative UK cases exceeding 180,000. The epizootic was linked to rendered ruminant protein fed to cattle.
- Control measures included the ruminant feed ban, removal of **specified risk materials** (brain, spinal cord, and other high-infectivity tissues) from the food chain, and surveillance testing.
- vCJD cases were first reported in 1996, with a total on the order of 230 cases worldwide. [Unverified: exact current counts vary by source and date.]

#### Kuru

Kuru reached epidemic levels among the Fore people of the Papua New Guinea highlands, driven by funerary consumption of deceased relatives. It caused approximately 2,700 cases, and cases declined after the practice ceased. Kuru provided a natural experiment in prion incubation periods, human susceptibility genetics, and selection at *PRNP* codon 129.

#### Chronic Wasting Disease

CWD is the only known prion disease affecting free-ranging wildlife at scale. Spread occurs through direct contact and environmental contamination. No confirmed human CWD cases have been established as of this writing, but experimental transmission studies in non-human primates and transgenic mice give mixed results, and surveillance continues. [Unverified: zoonotic potential remains under active investigation, so consult current public-health guidance.]

### Pathogenesis

#### Neuroinvasion

```mermaid
flowchart TD
    A["Oral exposure to prions"] --> B["Gut lumen: uptake via M cells"]
    B --> C["Peyer's patches and lymphoid tissue"]
    C --> D["Replication in follicular dendritic cells"]
    D --> E["Spread to peripheral nerve terminals"]
    E --> F["Spinal cord via sympathetic and parasympathetic pathways"]
    F --> G["Brain"]
    G --> H["PrP^Sc accumulation, gliosis, vacuolation, neuronal loss"]
    H --> I["Clinical disease and death"]
    J["Sporadic or genetic disease"] --> G
```

- **Lymphoreticular phase:** in many acquired TSEs, prions first replicate in lymphoid tissue, where **follicular dendritic cells** (FDCs) are important and B cells and lymphotoxin signaling contribute. This phase is minor or absent in sporadic CJD, which originates within the central nervous system. Behavior varies with strain and host.
- **Neural spread:** prions travel along peripheral nerves and spread within the CNS along connected pathways.

#### Mechanisms of Neurotoxicity

Neurotoxicity requires neuronal PrP^C: neurons lacking PrP^C are spared even in the presence of PrP^Sc (Brandner et al., 1996), and depleting neuronal PrP^C in infected mice reversed early neurodegeneration (Mallucci et al., 2003). The toxic species are thought to be intermediate oligomers more than mature fibrils, and may differ from the infectious species. Contributing mechanisms include:

- **Unfolded protein response:** sustained PERK-mediated phosphorylation of eIF2α represses translation and contributes to synaptic loss (Moreno et al., 2012).
- **Synaptic dysfunction:** altered receptor signaling and calcium dyshomeostasis.
- **Mitochondrial and autophagic dysfunction.**
- **Neuroinflammation:** microglial activation and astrogliosis.

Pathological signatures include **spongiform change** (vacuoles in the neuropil), neuronal loss, gliosis, and in some diseases PrP amyloid plaques (kuru plaques, florid plaques in vCJD, multicentric plaques in GSS).

### Clinical Features and Diagnosis

#### Clinical Course

Typical features of sporadic CJD include rapidly progressive dementia, myoclonus, cerebellar ataxia, visual disturbance, extrapyramidal and pyramidal signs, and akinetic mutism in late stages. vCJD often begins with psychiatric symptoms and painful sensory disturbances. FFI features insomnia and dysautonomia, and GSS features slowly progressive ataxia.

#### Diagnostic Tools

| Test | Specimen | Utility and notes |
| --- | --- | --- |
| MRI (DWI/FLAIR) | Brain | Cortical ribboning and basal ganglia hyperintensity in sCJD; pulvinar sign in vCJD |
| EEG | Scalp | Periodic sharp-wave complexes in a subset of sCJD cases; late finding |
| CSF 14-3-3, total tau | CSF | Surrogate markers of rapid neuronal injury; limited specificity |
| **RT-QuIC** | CSF, nasal brushings, skin | Detects seeding activity; sensitivity generally above 90% and specificity near 98–100% for sCJD in CSF [values vary by protocol and subtype] |
| PMCA | Brain, CSF, blood (research) | Amplification of PrP^Sc by cycles of sonication and incubation |
| *PRNP* sequencing | Blood | Identifies pathogenic mutations and codon 129 genotype |
| Neuropathology and PrP immunohistochemistry | Brain (biopsy or autopsy) | Definitive diagnosis; Western blot defines PrP^res type |

**Real-time quaking-induced conversion (RT-QuIC)** mixes the specimen with recombinant PrP substrate and thioflavin T (ThT), a dye whose fluorescence increases on binding amyloid. Cycles of shaking and rest promote seeded conversion, and fluorescence is read over time.

**Example:** threshold-based analysis of RT-QuIC fluorescence traces:

```python
import statistics as st

times = [0, 5, 10, 15, 20, 25, 30]   # hours
neg_ctrl = [100, 102, 101, 103, 102, 104, 103]
wells = {
    "sample_A": [100, 101, 105, 400, 3000, 9000, 12000],
    "sample_B": [101, 100, 102, 103, 104, 103, 105],
}

threshold = st.mean(neg_ctrl) + 10 * st.stdev(neg_ctrl)
print("Threshold:", round(threshold, 1))
for name, rfu in wells.items():
    crossing = next((t for t, v in zip(times, rfu) if v > threshold), None)
    status = "positive" if crossing is not None else "negative"
    print(name, status, "lag time (h):", crossing)
```

**Output:**



```
Threshold: 115.6
sample_A positive lag time (h): 15
sample_B negative lag time (h): None
```

Real protocols use replicate wells, defined positivity criteria (e.g., a minimum fraction of positive replicates), and validated positive and negative controls. Thresholds and cutoffs vary between laboratories.

### Experimental Models and Assays

| System | Description | Use |
| --- | --- | --- |
| Rodent bioassay | Intracerebral or other inoculation; read incubation period and pathology | Infectivity titration (ID₅₀), strain typing |
| Transgenic mice | Overexpress PrP (e.g., Tga20, ~10-fold PrP^C, short incubation) or express human or other-species PrP | Species barrier and zoonotic risk studies |
| *Prnp*-null mice | No PrP^C expression | Show PrP^C is required for susceptibility |
| Cell lines | ScN2a, CAD5, RK13 expressing PrP | Replication, strain adaptation, compound screening |
| Organotypic slice cultures | Cerebellar slices | Neurotoxicity and long-term propagation |
| PMCA and RT-QuIC | Cell-free amplification | Detection, strain studies, in vitro generation of prions |
| Common lab strains | Mouse-adapted RML, 22L, ME7; hamster 263K | Reference strains |

Incubation time $t_{inc}$ is related to dose by an approximately log-linear relation:

$$\log_{10} t_{inc} \approx a - b \log_{10} D$$

where $D$ is the inoculum dose and $a$, $b$ are empirical constants. [Inference: the relation is empirical, and its parameters depend on strain, route, and host PrP genotype.]

### Decontamination and Biosafety

Prions are unusually resistant to heat, formaldehyde fixation, ionizing radiation, UV, and alcohols. Standard autoclave cycles for ordinary pathogens may be insufficient. Commonly cited approaches (e.g., from WHO infection control guidance) include:

| Approach | Typical conditions | Notes |
| --- | --- | --- |
| Prevacuum autoclave | 134 °C for ~18 minutes | Dependent on loading and equipment |
| Sodium hydroxide | 1 N NaOH for ~1 hour, then rinse and autoclave | Corrosive to some materials |
| Sodium hypochlorite | ~20,000 ppm available chlorine for ~1 hour | Corrosive; solutions must be fresh |
| Incineration | For high-risk waste and disposable items | Preferred for high-infectivity tissue |

Procedures and risk categories vary by institution and jurisdiction, so consult current national guidance and institutional biosafety policies. Work with prion-infected material is performed under enhanced precautions, commonly with single-use or dedicated instruments.

### Therapeutics and Prevention

| Approach | Examples | Status |
| --- | --- | --- |
| Small molecules | Quinacrine, pentosan polysulfate, doxycycline, flupirtine | Failed to show survival benefit in clinical studies (e.g., Collinge et al., 2009; Haïk et al., 2014) |
| Anti-PrP antibodies | PRN100 | Compassionate use in two patients showed brain penetration and a good safety profile (Mead et al., 2022); efficacy unproven |
| PrP-lowering antisense oligonucleotides | Preclinical ASOs extended survival of infected mice (Raymond et al., 2019; Minikel et al., 2020) | Early-phase clinical evaluation underway [Unverified: current trial status] |
| Gene editing and epigenetic silencing | Reduction of PrP expression in preclinical models | Preclinical |
| Prevention | Feed bans, SRM removal, donor deferral, validated sterilization, *PRNP*-genotype-based breeding in sheep | Established public-health measures |

Lowering PrP^C is a rational strategy because *Prnp*-null mice are viable and PrP^C is required for prion replication and toxicity. Early treatment is likely to matter because of rapid progression after symptom onset. [Inference]

### Prion-Like Phenomena

Templated conformational conversion is observed beyond mammalian prion diseases.

| System | Protein | Notes |
| --- | --- | --- |
| Yeast [*PSI*⁺] | Sup35 (translation termination factor) | Protein-based epigenetic inheritance; [*URE3*] involves Ure2 (Wickner, 1994) |
| *Podospora anserina* [Het-s] | HET-s | Functional prion in heterokaryon incompatibility |
| Memory-associated proteins | CPEB / Orb2 in invertebrates | Proposed functional amyloid-like role in persistent synaptic changes |
| Neurodegenerative disease | Aβ, tau, α-synuclein, TDP-43, SOD1, huntingtin | Evidence for prion-like seeding and spread in experimental systems; classical epidemiological infectivity in humans is not established for these diseases |

### Common Misconceptions

- Prions are not viruses or bacteria and contain no genome of their own, yet the host *PRNP* gene is required for their propagation.
- PrP^C and PrP^Sc have the same amino acid sequence, and they differ in folding and assembly.
- Protease resistance is a useful operational marker, but it does not perfectly track infectivity or toxicity.
- Prion diseases are usually not transmitted by casual contact. Most cases are sporadic or genetic.
- Cooking, formaldehyde, and standard autoclaving do not reliably inactivate prions.
- Not all prion-like proteins cause infectious disease. Some, such as yeast Sup35 and fungal HET-s, function as inheritable or functional elements.

**Conclusion**

Prions demonstrate that a protein conformation can serve as a heritable, transmissible information carrier. PrP^Sc propagates by templating the conversion of PrP^C, most plausibly through nucleated polymerization and fibril fragmentation. The resulting strains explain diverse disease phenotypes and transmission barriers. Prion diseases arise sporadically, through *PRNP* mutations, or through acquisition, and they have shaped public-health policy through the BSE and vCJD episodes. Advances in cryo-EM, ultrasensitive amplification assays such as RT-QuIC, and PrP-lowering therapeutics are transforming diagnosis and the prospects for intervention, while the prion paradigm continues to inform research on neurodegeneration and protein-based inheritance.

**Related Topics**

- Protein folding, misfolding, and chaperone systems
- Amyloid structure and cross-β architecture
- Alzheimer's disease, Parkinson's disease, and prion-like spread of tau, Aβ, and α-synuclein
- Yeast prions and protein-based epigenetic inheritance
- Cryo-EM structural biology of amyloid fibrils
- Protein misfolding cyclic amplification (PMCA) and RT-QuIC methodology
- Transmissible spongiform encephalopathies in veterinary medicine and food safety
- Antisense oligonucleotide and gene-silencing therapeutics for neurodegeneration
- Unfolded protein response and ER stress in neurodegeneration
- Biosafety, sterilization, and decontamination of unconventional agents