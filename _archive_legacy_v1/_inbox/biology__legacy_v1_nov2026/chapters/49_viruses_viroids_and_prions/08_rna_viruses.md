## RNA Viruses


RNA viruses are viruses whose genetic material is ribonucleic acid. The genome may be single-stranded or double-stranded, in one piece or several segments. Almost all of them encode an **RNA-dependent RNA polymerase (RdRp)**, an enzyme that copies RNA from an RNA template and has no counterpart in normal host cell metabolism. In current taxonomy, RNA viruses that encode an RdRp belong to the realm *Riboviria*, kingdom *Orthornavirae*. Reverse-transcribing viruses such as retroviruses are also placed in *Riboviria*, but in a separate kingdom (*Pararnavirae*), because they copy RNA into DNA instead of into RNA.

The **Baltimore classification** groups viruses by genome type and by how the genome yields messenger RNA (mRNA), which by convention is the positive (+) sense strand. RNA viruses fall into Classes III (dsRNA), IV ((+)ssRNA), V ((−)ssRNA) and VI (ssRNA with a reverse-transcription step).

**Key Points**

- RNA viruses infect animals, plants, fungi, protists, bacteria and archaea, and they cause many of the most important human diseases, including influenza, COVID-19, measles, polio, hepatitis C, dengue, rabies and Ebola virus disease.
- Their RdRp usually lacks proofreading, so mutation rates are roughly $10^{-6}$ to $10^{-4}$ substitutions per nucleotide per replication round, orders of magnitude above typical DNA genomes. This gives rapid evolution, immune escape and drug resistance.
- High mutation rates limit genome size. Most RNA virus genomes are 2 to 32 kb, and the unusual proofreading exoribonuclease of coronaviruses is associated with the largest known RNA genomes.
- Most RNA viruses replicate in the cytoplasm, often on remodeled host membranes. Influenza viruses, retroviruses and deltaviruses are notable nuclear exceptions.
- Segmented genomes (influenza, rotavirus, bunyaviruses) allow **reassortment**, which can produce abrupt antigenic change.
- Quantitative values (mutation rates, genome lengths, timing) vary by species, strain, cell type and assay, so figures here are representative, not fixed.

### Historical Background

| Year | Milestone |
| --- | --- |
| 1892 and 1898 | Ivanovsky and then Beijerinck showed that the agent of tobacco mosaic disease passes through filters that retain bacteria. Beijerinck called it a *contagium vivum fluidum*. |
| 1935 | Wendell Stanley crystallized tobacco mosaic virus (TMV). Bawden and Pirie soon showed it contains RNA. |
| 1956 | Gierer and Schramm showed that purified TMV RNA alone is infectious, demonstrating that RNA can carry hereditary information. |
| 1970s | Reverse transcriptase was discovered in retroviruses. The bacteriophage MS2 became the first organism to have its complete genome sequenced (1976, RNA). |
| 1980s onward | Infectious cDNA clones of RNA viruses (beginning with poliovirus and Qβ phage) allowed genetics by reverse engineering. |
| 2019 and later | SARS-CoV-2 emerged and caused a pandemic (declared by the WHO in March 2020), driving mRNA vaccine deployment and large-scale genomic surveillance. |

### Classification

#### Baltimore Classes of RNA Viruses

| Class | Genome | Key enzyme in virion | Replication site | Typical families |
| --- | --- | --- | --- | --- |
| III | dsRNA, usually segmented | RdRp inside core | Cytoplasm | *Reoviridae*, *Birnaviridae*, *Cystoviridae* |
| IV | (+)ssRNA | None (genome is translated first) | Cytoplasm | *Picornaviridae*, *Flaviviridae*, *Coronaviridae*, *Togaviridae*, *Caliciviridae* |
| V | (−)ssRNA, segmented or non-segmented | RdRp | Cytoplasm (influenza: nucleus) | *Orthomyxoviridae*, *Paramyxoviridae*, *Rhabdoviridae*, *Filoviridae*, *Arenaviridae*, *Bunyavirales* |
| VI | (+)ssRNA via DNA intermediate | Reverse transcriptase, integrase, protease | Nucleus (provirus) | *Retroviridae* |

Retroviruses are RNA viruses by genome chemistry, but they follow a DNA-based replication route (reverse transcription, integration, then host transcription). They are covered as their own topic.

#### Taxonomic Phyla (ICTV)

| Phylum | Examples of members |
| --- | --- |
| *Pisuviricota* | Picornaviruses, coronaviruses, astroviruses, many insect and plant viruses |
| *Kitrinoviricota* | Flaviviruses, togaviruses, hepatitis E virus, many plant viruses |
| *Lenarviricota* | Leviviruses (bacteriophages MS2, Qβ), narnaviruses |
| *Duplornaviricota* | dsRNA viruses such as reoviruses and cystoviruses |
| *Negarnaviricota* | Negative-sense viruses such as influenza, measles, rabies, Ebola |

Taxonomy changes as new sequence data accumulate, so phylum and family assignments should be checked against the current ICTV release.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, sans-serif" font-size="13">
<title>Routes from RNA Virus Genome to mRNA (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#888">Routes from RNA Virus Genome to mRNA (svg_diagram)</text>
<rect x="20" y="50" width="220" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="74" text-anchor="middle" font-weight="bold" fill="#111">Class III: dsRNA</text>
<text x="130" y="94" text-anchor="middle" fill="#111">e.g., rotavirus</text>
<line x1="240" y1="78" x2="528" y2="78" stroke="#444" stroke-width="2" marker-end="url(#arr2)" />
<text x="384" y="70" text-anchor="middle" fill="#111">Virion RdRp transcribes (+) strand in core</text>
<rect x="530" y="50" width="230" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="84" text-anchor="middle" font-weight="bold" fill="#111">mRNA (+)</text>
<rect x="20" y="124" width="220" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="148" text-anchor="middle" font-weight="bold" fill="#111">Class IV: (+)ssRNA</text>
<text x="130" y="168" text-anchor="middle" fill="#111">e.g., poliovirus</text>
<line x1="240" y1="152" x2="528" y2="152" stroke="#444" stroke-width="2" marker-end="url(#arr2)" />
<text x="384" y="144" text-anchor="middle" fill="#111">Genome itself acts as mRNA</text>
<rect x="530" y="124" width="230" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="158" text-anchor="middle" font-weight="bold" fill="#111">mRNA (+)</text>
<rect x="20" y="198" width="220" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="222" text-anchor="middle" font-weight="bold" fill="#111">Class V: (-)ssRNA</text>
<text x="130" y="242" text-anchor="middle" fill="#111">e.g., influenza, measles</text>
<line x1="240" y1="226" x2="528" y2="226" stroke="#444" stroke-width="2" marker-end="url(#arr2)" />
<text x="384" y="218" text-anchor="middle" fill="#111">Virion RdRp transcribes mRNA</text>
<rect x="530" y="198" width="230" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="232" text-anchor="middle" font-weight="bold" fill="#111">mRNA (+)</text>
<rect x="20" y="272" width="220" height="56" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="130" y="296" text-anchor="middle" font-weight="bold" fill="#111">Class VI: (+)ssRNA-RT</text>
<text x="130" y="316" text-anchor="middle" fill="#111">e.g., HIV-1</text>
<line x1="240" y1="300" x2="528" y2="300" stroke="#444" stroke-width="2" marker-end="url(#arr2)" />
<text x="384" y="292" text-anchor="middle" fill="#111">RT, integration, host Pol II transcription</text>
<rect x="530" y="272" width="230" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="306" text-anchor="middle" font-weight="bold" fill="#111">mRNA (+)</text>
</svg>

### Virion Structure

RNA virus particles show a range of architectures.

| Feature | Description | Examples |
| --- | --- | --- |
| Icosahedral, non-enveloped | Capsid of repeating protein subunits (about 28 to 30 nm for picornaviruses, built from 60 copies each of VP1, VP2, VP3 and VP4) | Poliovirus, rhinovirus, norovirus |
| Icosahedral, enveloped | Capsid surrounded by a host-derived lipid bilayer carrying viral glycoproteins | Togaviruses, flaviviruses |
| Helical nucleocapsid, enveloped | RNA coated with nucleoprotein in a helical ribonucleoprotein (RNP), inside an envelope | Influenza, measles, coronaviruses, rabies (bullet-shaped), Ebola (filamentous, up to micrometre lengths) |
| Helical rod, non-enveloped | Rigid rod of coat protein subunits winding around the RNA | Tobacco mosaic virus (about 300 nm long, 18 nm wide) |
| Multi-layered core | One or more concentric protein shells enclosing segmented dsRNA and polymerase | Reoviruses, rotavirus |

The RNA of a helical RNP is bound along its length by nucleoprotein, which protects it from RNases and hides it from some cytoplasmic sensors. In many negative-strand viruses the naked RNA is never free in the cell, because the RNP is the template for the polymerase.

### Genome Organization

#### Genome Architectures

- **Non-segmented (monopartite):** One RNA molecule carries all genes (poliovirus, SARS-CoV-2, measles, rabies).
- **Segmented:** Genes are split among several RNA molecules. Influenza A has 8 segments (about 13.5 kb in total), rotavirus has 11 dsRNA segments, and bunyaviruses have 3 (L, M and S).
- **Ambisense:** Some segments of arenaviruses and some bunyaviruses encode proteins in both the genomic and the antigenomic sense, so that one gene is translated from mRNA made off the genome and another from mRNA made off the antigenome.
- **Multipartite:** In some plant viruses, segments are packaged into separate particles, and all must enter the same cell for infection.

#### Structural Elements of Viral RNA

| Element | Role |
| --- | --- |
| 5′ cap | Recruits eIF4E for cap-dependent translation, protects RNA, and helps avoid detection. Many viruses carry out capping with their own enzymes (coronaviruses) or steal host caps (influenza). |
| VPg (viral protein genome-linked) | Covalently attached protein at the 5′ end of picornaviruses, used to prime RNA synthesis in place of a cap |
| IRES (internal ribosome entry site) | Structured RNA that recruits ribosomes without a 5′ cap, used by picornaviruses and HCV |
| 3′ poly(A) tail or tRNA-like structure | Stability, translation and replication signals |
| Untranslated regions (UTRs) | RNA structures, such as cloverleaf and stem-loop elements, that act as promoters for the RdRp and in packaging |
| Programmed ribosomal frameshift signals | Allow one RNA to encode two overlapping proteins (coronavirus ORF1a/1ab) |

### The RNA-Dependent RNA Polymerase

The RdRp is the central enzyme of every RNA virus. It has a "right hand" fold with palm, fingers and thumb domains, and a set of conserved catalytic motifs in the palm domain (including the Gly-Asp-Asp, "GDD", motif of Mg²⁺-binding residues). That conservation allows RdRp sequences to be used to place viruses on a single phylogeny.

Characteristics:

- **Template:** RNA, either single- or double-stranded.
- **Initiation:** Primer-dependent (protein-primed with VPg in picornaviruses) or de novo.
- **Fidelity:** Typically low, with no 3′→5′ proofreading in most families.
- **Host relevance:** Humans have no equivalent of the viral RdRp for general RNA replication, which makes it a selective drug target.

Coronaviruses are an exception to the low-fidelity rule. They encode a 3′→5′ exoribonuclease (nsp14-ExoN, working with the cofactor nsp10) that excises misincorporated nucleotides, lowering the error rate relative to other RNA viruses. This repair activity also reduces the efficacy of some nucleoside analogue drugs.

### Replication Strategies by Class

```mermaid
flowchart TD
    A["Entry and uncoating"] --> B{"Genome polarity"}
    B -->|"(+)ssRNA"| C["Translate genome: make RdRp and replicase"]
    B -->|"(-)ssRNA"| D["Virion RdRp transcribes mRNA from genome"]
    B -->|"dsRNA"| E["Core-bound RdRp extrudes mRNA"]
    C --> F["Synthesize (-) strand template"]
    D --> G["Translate mRNA: make N, P, L and glycoproteins"]
    E --> H["Translate mRNA: make core and outer capsid proteins"]
    F --> I["Copy many (+) genomes and subgenomic mRNAs"]
    G --> J["Make (+) antigenome then new (-) genomes"]
    H --> K["Package (+) RNAs into new cores, synthesize second strand"]
    I --> L["Assembly"]
    J --> L
    K --> L
    L --> M["Release by budding, exocytosis or lysis"]
```

#### Class IV: Positive-Sense ssRNA Viruses

The genome can be translated immediately after uncoating. The sequence of events is:

1. Host ribosomes translate the genome into a **polyprotein** or into replicase polyproteins.
2. Viral proteases cleave these into the RdRp, helicase, protease and other non-structural proteins.
3. The RdRp copies the genome into a full-length (−) strand, forming a dsRNA replicative intermediate.
4. The (−) strand serves as a template for many new (+) genomes, typically in large excess over (−) strands.
5. New (+) RNA is either translated again, packaged into virions, or (in some families) used to make subgenomic mRNAs.

Expression strategies vary:

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| Single polyprotein | One open reading frame (ORF) translated, then proteolytically processed | Poliovirus, hepatitis C virus, dengue virus |
| Subgenomic mRNAs | Shorter mRNAs transcribed from the (−) strand to express genes at the 3′ end | Alphaviruses (26S RNA), coronaviruses, many plant viruses |
| Ribosomal frameshifting | A fraction of ribosomes slip by one nucleotide to read a second ORF | Coronavirus ORF1a/1b |
| Stop-codon readthrough | Occasional suppression of a stop codon extends the protein | TMV replicase, alphaviruses (nsP4) |

**Picornaviruses (e.g., poliovirus)**

- Entry occurs after the virus binds CD155. Capsid rearrangement forms a membrane pore through which RNA is released.
- Translation uses an IRES. The viral 2A protease cleaves host eIF4G, shutting off cap-dependent host translation.
- The 3C protease and its precursor process the polyprotein, and the 3D polymerase copies the genome, primed by VPg-pUpU.
- Replication occurs on virus-induced vesicles derived from host membranes.
- Virions typically leave by cell lysis, though non-lytic release in vesicles has been described.

**Flaviviruses (e.g., dengue, Zika, yellow fever, HCV)**

- A single ORF is translated at the endoplasmic reticulum (ER) and processed by viral NS2B/NS3 protease and host proteases into structural (C, prM, E) and non-structural (NS1 to NS5) proteins.
- Replication occurs in membrane invaginations (replication organelles) in the ER.
- Immature virions bud into the ER. The host protease furin cleaves prM to M in the trans-Golgi network, producing infectious virions.

**Coronaviruses (e.g., SARS-CoV-2)**

- The genome is about 30 kb, the largest of any known RNA virus group commonly infecting vertebrates.
- ORF1a and ORF1ab (reached through a −1 frameshift) yield polyproteins pp1a and pp1ab, cleaved by the papain-like protease (PLpro) and the main protease (Mpro, 3CLpro) into non-structural proteins (nsps).
- Replication takes place within double-membrane vesicles (DMVs). Transcription uses **discontinuous transcription**, producing a nested set of 3′-coterminal subgenomic mRNAs, each carrying a common 5′ leader.
- Spike (S) mediates attachment (to ACE2 for SARS-CoV-2) and fusion. Assembly occurs at the ER-Golgi intermediate compartment (ERGIC).

**Togaviruses (alphaviruses, e.g., chikungunya)**

Non-structural polyproteins nsP1 to nsP4 are translated from the genome. A subgenomic 26S mRNA expresses the structural proteins in large amounts late in infection.

#### Class V: Negative-Sense ssRNA Viruses

The genome cannot be translated, so the virion carries its own RdRp (L protein with cofactors).

- **Primary transcription:** The incoming RNP is transcribed by the virion polymerase to make capped, polyadenylated mRNAs.
- **Replication:** After enough nucleoprotein (N) accumulates, the polymerase switches mode to copy full-length (+) antigenomes, which are used to make progeny (−) genomes. Both genomic and antigenomic RNAs are always coated with N protein.
- **Non-segmented viruses (measles, rabies, Ebola)** transcribe genes sequentially from a single 3′ promoter. Polymerase can fall off at each gene junction, so genes nearer the 3′ end are transcribed more (a **transcription gradient**).
- **Influenza A** is segmented and unusual in replicating in the nucleus. Its polymerase (PB1, PB2, PA) uses **cap-snatching**: PB2 binds the 5′ cap of host pre-mRNA, and the PA endonuclease cleaves it 10 to 13 nucleotides downstream to create a primer for viral mRNA synthesis. The antiviral baloxavir targets this endonuclease.
- **Bunyaviruses and arenaviruses** also use cap-snatching or related mechanisms, and arenaviruses and some bunyaviruses employ ambisense coding.
- Replication of many negative-strand viruses occurs in cytoplasmic inclusion bodies (for example Negri bodies in rabies), which concentrate viral and host factors. Some of these appear to form by liquid-liquid phase separation [Inference, an active research area].

#### Class III: Double-Stranded RNA Viruses

Cytoplasmic dsRNA triggers strong innate immune sensing, so these viruses never expose their genome.

1. The outer capsid is lost, leaving a transcriptionally active **core particle**.
2. The core-bound RdRp transcribes each segment conservatively, extruding capped (+) mRNAs through channels at the core vertices.
3. These mRNAs are translated, and some are assembled with RdRp and capsid proteins into new cores.
4. Inside the nascent core, the (+) RNA is used as a template to synthesize the complementary strand, regenerating dsRNA.

Rotavirus (11 segments) is the leading cause of severe diarrhoeal disease in young children. Segment assortment during packaging is thought to rely on specific RNA-RNA interactions [Inference regarding the detailed mechanism].

#### Replication Organelles

Positive-strand RNA viruses remodel host membranes (ER, Golgi, endosomes, mitochondria) into vesicles or invaginations that:

- Concentrate replication proteins, host factors and nucleotides.
- Shield double-stranded intermediates from cytoplasmic RNA sensors.
- Allow coordination of replication, translation and packaging.

Coronavirus DMVs contain a molecular pore spanning both membranes that is proposed to export newly made RNA to the cytosol.

### Mutation, Evolution and Genetic Exchange

#### Mutation Rate and Mutational Load

Because most RdRps lack proofreading, the per-nucleotide error rate is high. The expected number of new mutations in a genome of length $L$ with per-nucleotide error rate $\mu$ is $\mu L$. If mutations are independent, the probability that a progeny genome carries exactly $k$ new mutations follows a Poisson distribution:

$$P(k) = \frac{(\mu L)^k e^{-\mu L}}{k!}$$

and the probability of an exact copy is $P(0) = e^{-\mu L}$.

#### Quasispecies and Error Threshold

An RNA virus population within a host is a swarm of closely related variants called a **quasispecies**, with the consensus sequence maintained by selection acting on the whole cloud. Manfred Eigen's theoretical model predicts an **error threshold**: if $\mu$ rises above a critical value, information is lost and the population collapses. A simple approximation for the maximum sustainable genome length is

$$L_{max} \approx \frac{\ln \sigma}{\mu}$$

where $\sigma$ is the selective superiority of the master sequence over its mutants. This is a theoretical model, and real viruses may deviate from it. It nevertheless helps explain why RNA genomes are short and why **lethal mutagenesis**, pushing replication past the threshold with mutagenic drugs such as ribavirin or molnupiravir, is a viable antiviral approach [mechanism of action in patients is still being studied].

#### Recombination

- **Copy-choice recombination:** The RdRp switches templates during synthesis, producing chimeric genomes. It is common in picornaviruses and coronaviruses, and it is the basis of vaccine-derived poliovirus strains regaining virulence through recombination with related enteroviruses.
- **Reassortment:** Co-infection of one cell with two segmented viruses allows exchange of whole segments. With $n$ segments, there are $2^n$ possible genome combinations, of which $2^n - 2$ are reassortants distinct from both parents:

$$N_{\text{reassortants}} = 2^n - 2$$

For influenza A ($n=8$) this gives $2^8 - 2 = 254$ reassortants. For rotavirus ($n=11$), it gives $2^{11} - 2 = 2046$. Many of these combinations will be non-viable.

#### Antigenic Drift and Shift

- **Drift:** Gradual accumulation of point mutations in surface proteins (influenza HA and NA), causing seasonal vaccine mismatch.
- **Shift:** Abrupt change from reassortment, introducing a novel HA or NA subtype into the human population. The influenza pandemics of 1957, 1968 and 2009 are associated with reassortment events.

**Example**

This Python script estimates the expected mutations per genome and the probability of an unchanged copy for several representative RNA viruses. The error rates are illustrative round numbers, since published estimates differ between studies and systems.

```python
import math

viruses = {
    "Poliovirus": (1e-4, 7500),
    "Influenza A (total)": (2e-5, 13500),
    "SARS-CoV-2": (1e-6, 29900),
    "Hepatitis C virus": (1e-4, 9600),
}

for name, (mu, L) in viruses.items():
    lam = mu * L
    p0 = math.exp(-lam)
    print(f"{name:22s} mu*L = {lam:.3f}  P(no mutation) = {p0:.4f}")

for n in (3, 8, 11):
    print(f"{n} segments -> {2**n - 2} possible reassortants")
```

**Output**

```plaintext
Poliovirus             mu*L = 0.750  P(no mutation) = 0.4724
Influenza A (total)    mu*L = 0.270  P(no mutation) = 0.7634
SARS-CoV-2             mu*L = 0.030  P(no mutation) = 0.9705
Hepatitis C virus      mu*L = 0.960  P(no mutation) = 0.3829
3 segments -> 6 possible reassortants
8 segments -> 254 possible reassortants
11 segments -> 2046 possible reassortants
```

A virus with a high $\mu L$ (poliovirus, HCV) produces mostly mutant progeny, so a population is a diverse cloud. The proofreading coronavirus has a far lower $\mu L$ despite a genome four times longer.

### Assembly and Release

| Stage | Description |
| --- | --- |
| Genome selection | Packaging signals in the RNA, recognized by capsid or nucleocapsid proteins, select viral RNA from the large pool of host RNA. Segmented viruses must package one copy of each segment. |
| Capsid or RNP formation | Self-assembly of coat protein around RNA (non-enveloped) or nucleoprotein-RNA complexes recruited to membranes (enveloped) |
| Envelopment | Budding at the plasma membrane (influenza, measles, Ebola), ER, ERGIC or Golgi (flaviviruses, coronaviruses, bunyaviruses) |
| Maturation | Proteolytic activation, such as furin cleavage of flavivirus prM and influenza HA0 into HA1 and HA2 by host proteases |
| Release | Lysis (poliovirus, rotavirus), exocytosis through the secretory pathway (coronaviruses, flaviviruses), budding (influenza, Ebola), or cell-to-cell spread |

Influenza neuraminidase (NA) cleaves sialic acid from the cell surface and from viral glycoproteins so that progeny virions do not clump and remain attached to the producer cell. Neuraminidase inhibitors such as oseltamivir block this step.

### Major Groups and Representative Viruses

| Virus | Class | Family | Genome | Disease and notes |
| --- | --- | --- | --- | --- |
| Poliovirus | IV | *Picornaviridae* | (+)ssRNA, about 7.5 kb | Poliomyelitis; fecal-oral spread; vaccine-preventable |
| Rhinovirus | IV | *Picornaviridae* | (+)ssRNA | Common cold; over 150 serotypes |
| Hepatitis A virus | IV | *Picornaviridae* | (+)ssRNA | Acute hepatitis; vaccine available |
| Hepatitis C virus | IV | *Flaviviridae* | (+)ssRNA, about 9.6 kb | Chronic hepatitis, cirrhosis, liver cancer; curable with direct-acting antivirals |
| Dengue, Zika, yellow fever, West Nile viruses | IV | *Flaviviridae* | (+)ssRNA | Mosquito-borne; dengue has four serotypes, and secondary infection can be more severe |
| Chikungunya virus | IV | *Togaviridae* | (+)ssRNA | Mosquito-borne; severe joint pain |
| SARS-CoV-2, SARS-CoV, MERS-CoV, seasonal coronaviruses | IV | *Coronaviridae* | (+)ssRNA, about 26 to 32 kb | Respiratory disease; zoonotic origins |
| Norovirus | IV | *Caliciviridae* | (+)ssRNA | Gastroenteritis; highly transmissible |
| Influenza A, B | V | *Orthomyxoviridae* | 8 (−)ssRNA segments | Seasonal epidemics; influenza A also pandemics and animal reservoirs (birds, pigs) |
| Measles, mumps viruses | V | *Paramyxoviridae* | (−)ssRNA | Very high transmissibility for measles; vaccine-preventable |
| Rabies virus | V | *Rhabdoviridae* | (−)ssRNA | Fatal encephalitis once symptoms begin; transmitted through animal bites |
| Ebola, Marburg viruses | V | *Filoviridae* | (−)ssRNA | Hemorrhagic fever; zoonotic outbreaks |
| Lassa virus | V | *Arenaviridae* | 2 ambisense segments | Lassa fever; rodent reservoir |
| Hantaviruses, Rift Valley fever virus | V | *Bunyavirales* | 3 segments | Pulmonary and renal syndromes, hemorrhagic fever |
| Rotavirus | III | *Reoviridae* | 11 dsRNA segments | Infant diarrhoea; vaccines reduce severe disease |
| HIV-1 | VI | *Retroviridae* | 2 copies (+)ssRNA | AIDS (see retroviruses) |

#### Hepatitis Delta Virus

Hepatitis delta virus (HDV) has a small, circular, single-stranded negative-sense RNA genome of about 1.7 kb, the smallest known animal virus genome. It folds into a rod-like structure with ribozyme activity, is replicated by host RNA polymerase II in the nucleus (an unusual use of a DNA-dependent enzyme on an RNA template), and requires the envelope proteins of hepatitis B virus to form infectious particles. It resembles plant viroids in genome structure, though it encodes the delta antigen protein.

### RNA Viruses of Plants, Fungi and Bacteria

- **Plant RNA viruses:** Most plant viruses have RNA genomes, including TMV, potyviruses (potato virus Y), cucumber mosaic virus and tombusviruses. They spread between cells through plasmodesmata using a **movement protein** and are transmitted between plants by insects (aphids, whiteflies), nematodes, fungi or mechanical damage. Plants defend themselves by **RNA silencing**: Dicer cleaves viral dsRNA into small interfering RNAs (siRNAs) that guide Argonaute-containing RISC complexes to destroy viral RNA. Many plant viruses encode suppressors of silencing (for example, p19 of tombusviruses and HC-Pro of potyviruses).
- **Mycoviruses:** Fungal viruses are mostly dsRNA or (+)ssRNA viruses, often with no extracellular stage and transmitted through spores or hyphal fusion.
- **RNA bacteriophages:** The *Leviviridae* (MS2, Qβ) are small icosahedral (+)ssRNA phages that infect bacteria through pili. The *Cystoviridae* (φ6) are enveloped dsRNA phages with three segments. MS2 and Qβ have been foundational model systems for translational control and RNA evolution.

### Host Immune Responses and Viral Evasion

#### Innate Sensing

| Sensor | Location | Ligand |
| --- | --- | --- |
| RIG-I | Cytosol | Short dsRNA with 5′-triphosphate |
| MDA5 | Cytosol | Long dsRNA |
| TLR3 | Endosome | dsRNA |
| TLR7 and TLR8 | Endosome | ssRNA |
| PKR and OAS | Cytosol | dsRNA, triggering translational shutdown (PKR) and RNase L-mediated RNA degradation (OAS) |

RIG-I and MDA5 signal through MAVS to activate IRF3 and NF-κB, which drive **type I and type III interferon** production. Interferon induces hundreds of interferon-stimulated genes (ISGs) that create an antiviral state.

#### Viral Counter-Strategies

- Shielding dsRNA within membrane compartments or nucleoprotein.
- Capping and 2′-O-methylation of viral RNA to mimic host mRNA (coronavirus nsp14 and nsp16).
- Blocking sensor signaling or interferon response. Influenza NS1, for example, inhibits RIG-I activation and general host mRNA processing.
- Host shutoff, in which viral proteins degrade host mRNA or block host translation (poliovirus 2A, coronavirus nsp1).
- Antigenic variation and glycan shielding of surface proteins.

#### Adaptive Immunity

Neutralizing antibodies to surface glycoproteins (HA, spike, E) and cytotoxic T cells recognizing viral peptides are the main protective responses. Persistent RNA viruses such as HCV evade them through high mutation rates and by exhausting T cell responses.

### Transmission and Pathogenesis

| Route | Examples |
| --- | --- |
| Respiratory (droplets, aerosols) | Influenza, measles, SARS-CoV-2, rhinovirus |
| Fecal-oral | Poliovirus, norovirus, rotavirus, hepatitis A |
| Vector-borne | Dengue, Zika, chikungunya, West Nile, yellow fever |
| Bloodborne or sexual | HCV, HIV, Ebola (body fluids) |
| Zoonotic (animal bite or contact) | Rabies, Lassa, Nipah, hantaviruses |

Disease outcomes include **acute self-limiting infection** (influenza, rhinovirus), **persistent or chronic infection** (HCV, in most infected people), **latent or integrated infection** (retroviruses) and **neurotropic infection** (rabies, poliovirus). Pathology arises from direct cell killing, immune-mediated damage, such as cytokine release, and disruption of normal organ function.

#### Emergence of New RNA Viruses

High mutation rates, large population sizes and frequent zoonotic exposure make RNA viruses the dominant source of emerging infectious disease. Factors include:

- Spillover from animal reservoirs (bats for coronaviruses, filoviruses and henipaviruses; birds and pigs for influenza; rodents for arenaviruses and hantaviruses).
- Adaptation of the receptor-binding protein to human receptors.
- Human-driven factors such as land-use change, urbanization, travel and trade.

Metagenomic surveys have revealed a very large diversity of previously unknown RNA viruses, especially in invertebrates and aquatic environments, and the known fraction of RNA virus diversity is generally considered small [Inference about the total extent].

### Diagnosis and Measurement

| Method | Measures |
| --- | --- |
| RT-PCR / RT-qPCR | Viral RNA copies (reverse transcription is required first, because PCR amplifies DNA) |
| Antigen detection (ELISA, lateral flow) | Viral proteins |
| Serology | Host antibodies (IgM suggests recent infection, IgG past exposure or vaccination) |
| Plaque assay, TCID50 | Infectious virus (PFU/mL or TCID50/mL) |
| Hemagglutination assay | Agglutination of red blood cells by influenza and some other viruses |
| Next-generation sequencing | Genomes, variants, outbreak tracing |

**Example**

In a hemagglutination assay, influenza virus is serially diluted two-fold and mixed with red blood cells. Suppose wells at dilutions from 1:2 to 1:64 show complete agglutination, and 1:128 does not. The HA titer is the reciprocal of the last positive dilution, which is 64 HA units (HAU) in the volume tested. If $50\ \mu\text{L}$ ($0.05\ \text{mL}$) was used per well:

$$\text{HAU/mL} = \frac{64}{0.05\ \text{mL}} = 1280\ \text{HAU/mL}$$

### Prevention and Treatment

#### Vaccines

| Type | Principle | Examples |
| --- | --- | --- |
| Live attenuated | Replicating but weakened virus | Sabin oral polio vaccine, measles, mumps and rubella (MMR), yellow fever 17D, rotavirus |
| Inactivated | Killed whole virus | Salk polio vaccine, hepatitis A, some influenza vaccines |
| Subunit or recombinant protein | Purified viral protein | Recombinant influenza HA vaccines, protein-based COVID-19 vaccines |
| mRNA | Lipid-nanoparticle-delivered mRNA encoding a viral antigen | COVID-19 vaccines |
| Viral vector | Harmless virus carrying a viral antigen gene | Ebola (rVSV-ZEBOV), some COVID-19 vaccines |

Rinderpest, a morbillivirus of cattle, was declared eradicated in 2011, making it the first animal disease and the second infectious disease overall (after smallpox) to be eradicated. Polio eradication efforts have succeeded for wild poliovirus types 2 and 3, while the status of type 1 transmission changes over time and should be checked against current WHO data.

#### Antivirals

| Target | Drug examples | Virus |
| --- | --- | --- |
| RdRp (nucleoside analogues) | Remdesivir, sofosbuvir (NS5B), molnupiravir | SARS-CoV-2, HCV |
| RdRp (other) | Favipiravir (approved for influenza in some countries) | Influenza, others |
| Cap-snatching endonuclease | Baloxavir marboxil | Influenza |
| Neuraminidase | Oseltamivir, zanamivir | Influenza |
| Main protease (Mpro) | Nirmatrelvir | SARS-CoV-2 |
| NS3/4A protease, NS5A | Glecaprevir, velpatasvir | HCV |
| Fusion or entry inhibition | Monoclonal antibodies, such as palivizumab (RSV) | RSV and others |
| Ribonucleoside analogue (broad) | Ribavirin | HCV, RSV, Lassa |

Combination direct-acting antivirals now cure over 95% of treated chronic HCV infections. Resistance can emerge quickly under single-drug pressure because of the quasispecies, and treatment guidelines change over time, so current clinical sources should be consulted.

### Evolutionary Context

RdRp phylogenies suggest that RNA virus lineages are ancient and that RNA viruses have existed alongside cellular life for a very long time. Viruses with RdRp may have origins connected to the RNA world hypothesis, but this link is not established [Speculation]. RNA viruses frequently exchange hosts and show signs of long-term codivergence with some hosts alongside frequent cross-species jumps.

### Common Misconceptions

- **"All RNA viruses replicate in the cytoplasm."** Influenza viruses, retroviruses and hepatitis delta virus use the nucleus.
- **"RNA viruses all lack proofreading."** Coronaviruses encode an exoribonuclease that corrects some replication errors.
- **"Positive-sense RNA is the same as a gene."** A (+) genome serves as mRNA and as a replication template, and it also contains structural RNA signals needed for replication and packaging.
- **"Negative-sense viruses can start infection with naked RNA."** Their naked genomic RNA is not infectious, because the polymerase, supplied in the virion, is needed first.
- **"Mutation rate equals evolution rate."** Selection, population bottlenecks and transmission dynamics determine how quickly changes spread and become fixed.
- **"RNA viruses are always acute."** HCV, retroviruses and some measles-related complications involve persistence.

**Conclusion**

RNA viruses solve the problem of replicating an RNA genome through virus-encoded RdRps, and the way they obtain mRNA defines their classes (dsRNA, (+)ssRNA, (−)ssRNA and reverse-transcribing). They remodel host membranes, use unusual translation and transcription strategies (polyproteins, subgenomic mRNAs, frameshifting, cap-snatching), and evolve rapidly through low-fidelity copying, recombination and reassortment. This explains their capacity for zoonotic emergence, seasonal and pandemic spread, and drug and immune escape, and it also supplies targets for polymerases, proteases, entry proteins and mRNA-based and other vaccines.

**Related Topics**

- Baltimore classification and Class I, II and VII viruses
- Retroviruses and reverse transcription
- Viral oncogenesis and persistence
- Animal virus replication cycle
- Innate immunity: RIG-I, MDA5, interferon signaling
- RNA interference as an antiviral defense in plants and invertebrates
- Viroids and hepatitis delta virus
- Prions and other non-viral infectious agents
- Viral evolution: quasispecies, error catastrophe, antigenic drift and shift
- Vaccine platforms and antiviral drug resistance
- Emerging zoonotic diseases and One Health surveillance