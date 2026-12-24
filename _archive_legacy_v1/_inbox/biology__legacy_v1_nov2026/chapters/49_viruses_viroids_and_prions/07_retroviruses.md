## Retroviruses


Retroviruses are enveloped RNA viruses of the family *Retroviridae*. Their defining feature is that they copy their single-stranded RNA genome into double-stranded DNA using a virion-packaged enzyme, **reverse transcriptase (RT)**, and then insert that DNA into the host chromosome. The integrated DNA, called a **provirus**, is inherited by daughter cells and is transcribed by host machinery. Because this reverses the usual DNA-to-RNA flow of information, the group is named "retro" (backward). Retroviruses are classified as **Baltimore Class VI** (positive-sense single-stranded RNA viruses that replicate through a DNA intermediate).

**Key Points**

- The genome is two identical copies of linear, positive-sense, single-stranded RNA (a diploid genome), 7 to 12 kb each, with a 5′ cap and 3′ poly(A) tail.
- The virion carries three essential enzymes: reverse transcriptase (RT), integrase (IN) and protease (PR).
- Integration into host DNA is an obligatory step of the replication cycle, making infection permanent in the infected cell and its descendants.
- RT lacks proofreading activity, producing high mutation rates that drive genetic diversity, immune escape and drug resistance.
- Retroviruses cause immunodeficiency (HIV), leukemias and lymphomas (HTLV-1, murine leukemia virus), sarcomas (Rous sarcoma virus) and other diseases.
- Endogenous retroviruses (ERVs) make up roughly 8% of the human genome, showing that retroviruses have colonized germ lines over evolutionary time.
- Quantitative values (error rates, burst sizes, timing) vary with virus, cell type and experimental conditions.

### Historical Background

| Year | Milestone |
| --- | --- |
| 1911 | Peyton Rous showed that a cell-free filtrate from a chicken sarcoma transmitted cancer (Rous sarcoma virus, RSV). |
| 1960s | Howard Temin proposed the **provirus hypothesis**: RSV replicates through a DNA intermediate. The idea was initially met with skepticism. |
| 1970 | Temin and Mizutani, and independently David Baltimore, discovered reverse transcriptase. Temin and Baltimore shared the 1975 Nobel Prize in Physiology or Medicine with Renato Dulbecco. |
| 1976 | Bishop and Varmus showed that the *src* oncogene of RSV originated from a normal cellular gene (the proto-oncogene *c-src*), earning the 1989 Nobel Prize. |
| 1980–1981 | HTLV-1, the first human retrovirus, was identified by Robert Gallo's group, and linked to adult T-cell leukemia. |
| 1983 | HIV was isolated by Luc Montagnier and Françoise Barré-Sinoussi's group; Montagnier and Barré-Sinoussi shared the 2008 Nobel Prize. |

### Classification

The family *Retroviridae* is divided into two subfamilies, *Orthoretrovirinae* and *Spumaretrovirinae*, and into genera listed below. Genome complexity is a useful organizing concept.

| Genus | Example | Genome | Notable features |
| --- | --- | --- | --- |
| *Alpharetrovirus* | Rous sarcoma virus (RSV), avian leukosis virus | Simple | RSV carries the oncogene *v-src* |
| *Betaretrovirus* | Mouse mammary tumor virus (MMTV) | Simple/complex | Causes mammary tumors in mice |
| *Gammaretrovirus* | Murine leukemia virus (MLV), feline leukemia virus | Simple | Widely used as gene therapy vectors |
| *Deltaretrovirus* | HTLV-1, HTLV-2, bovine leukemia virus | Complex | Encodes Tax and HBZ regulatory proteins |
| *Epsilonretrovirus* | Walleye dermal sarcoma virus | Complex | Fish retroviruses |
| *Lentivirus* | HIV-1, HIV-2, SIV, FIV | Complex | Slow disease course; infects non-dividing cells |
| *Spumavirus* (foamy viruses) | Simian foamy virus | Complex | Non-pathogenic; reverse transcription largely occurs before virion release |

**Simple retroviruses** encode only *gag*, *pro*, *pol* and *env*. **Complex retroviruses** also encode regulatory and accessory proteins from additional reading frames (for example, HIV-1 Tat, Rev, Nef, Vif, Vpr, Vpu).

### Virion Structure

A mature virion is roughly 80 to 130 nm in diameter, enveloped, and contains the following parts.

- **Envelope:** A host-derived lipid bilayer carrying viral glycoprotein trimers, made of the surface subunit (SU; gp120 in HIV-1) and transmembrane subunit (TM; gp41 in HIV-1).
- **Matrix (MA):** A layer of protein (p17 in HIV-1) beneath the envelope that anchors the particle to the membrane.
- **Capsid (CA):** Forms the protective core around the genome. In lentiviruses the core is conical, assembled from about 1,000 to 1,500 CA monomers into hexamers and 12 pentamers (a fullerene cone).
- **Nucleocapsid (NC):** Coats the RNA genome and chaperones RNA folding and reverse transcription.
- **Enzymes:** RT, IN and PR packaged inside the core.
- **Genome:** Two copies of (+)ssRNA held together near their 5′ ends by the dimer linkage structure, plus a host tRNA hybridized to the genome as the primer for reverse transcription.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 420" width="560" height="420" font-family="Arial, sans-serif" font-size="13">
<title>Retrovirus Virion Architecture (svg_diagram)</title>
<text x="280" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#888">Retrovirus Virion Architecture (svg_diagram)</text>
<circle cx="220" cy="220" r="150" fill="#e0f2fe" stroke="#0369a1" stroke-width="4" />
<circle cx="220" cy="220" r="125" fill="#fef9c3" stroke="#a16207" stroke-width="3" />
<polygon points="220,130 290,250 150,250" fill="#dcfce7" stroke="#15803d" stroke-width="3" />
<path d="M185,205 Q205,175 225,205 T265,225" fill="none" stroke="#b91c1c" stroke-width="3" />
<path d="M180,225 Q200,195 220,225 T260,245" fill="none" stroke="#b91c1c" stroke-width="3" />
<circle cx="200" cy="232" r="5" fill="#6d28d9" />
<circle cx="225" cy="238" r="5" fill="#6d28d9" />
<circle cx="245" cy="232" r="5" fill="#6d28d9" />
<line x1="220" y1="70" x2="220" y2="48" stroke="#0369a1" stroke-width="3" />
<circle cx="220" cy="44" r="6" fill="#0369a1" />
<line x1="320" y1="120" x2="338" y2="104" stroke="#0369a1" stroke-width="3" />
<circle cx="342" cy="100" r="6" fill="#0369a1" />
<line x1="120" y1="120" x2="102" y2="104" stroke="#0369a1" stroke-width="3" />
<circle cx="98" cy="100" r="6" fill="#0369a1" />
<line x1="68" y1="220" x2="46" y2="220" stroke="#0369a1" stroke-width="3" />
<circle cx="42" cy="220" r="6" fill="#0369a1" />
<line x1="372" y1="220" x2="394" y2="220" stroke="#0369a1" stroke-width="3" />
<circle cx="398" cy="220" r="6" fill="#0369a1" />
<line x1="400" y1="60" x2="352" y2="100" stroke="#444" stroke-width="1" />
<text x="404" y="58" fill="#888">Envelope glycoproteins (SU/TM)</text>
<line x1="430" y1="150" x2="340" y2="170" stroke="#444" stroke-width="1" />
<text x="434" y="150" fill="#888">Lipid envelope</text>
<line x1="430" y1="200" x2="330" y2="200" stroke="#444" stroke-width="1" />
<text x="434" y="204" fill="#888">Matrix (MA)</text>
<line x1="430" y1="260" x2="270" y2="240" stroke="#444" stroke-width="1" />
<text x="434" y="264" fill="#888">Capsid (CA)</text>
<line x1="430" y1="310" x2="270" y2="215" stroke="#444" stroke-width="1" />
<text x="434" y="314" fill="#888">RNA genome x2 (+NC)</text>
<line x1="430" y1="360" x2="250" y2="236" stroke="#444" stroke-width="1" />
<text x="434" y="364" fill="#888">RT / IN / PR enzymes</text>
</svg>

### Genome Organization

#### Proviral Structure

The integrated provirus is flanked by identical **long terminal repeats (LTRs)**, each divided into three regions: U3, R and U5. The LTR contains the promoter, enhancers and the polyadenylation signal.

```plaintext
5' LTR [U3 | R | U5] - PBS - Ψ - gag - pro - pol - env - PPT - [U3 | R | U5] 3' LTR
```

| Element | Function |
| --- | --- |
| U3 | Contains promoter and enhancer sequences for host RNA polymerase II |
| R | Repeated sequence at both ends of the RNA genome; essential for the first template switch |
| U5 | Unique 5′ sequence; reverse transcription starts here |
| PBS (primer binding site) | Complementary to the 3′ end of a host tRNA (tRNA-Lys3 for HIV-1; tRNA-Pro for MLV) that primes minus-strand DNA synthesis |
| Ψ (psi) | Packaging signal that selects genomic RNA for encapsidation |
| PPT (polypurine tract) | RNase H-resistant purine-rich site that primes plus-strand DNA synthesis |

#### Major Genes

- ***gag*:** Encodes the structural polyprotein, cleaved into MA, CA, NC and smaller peptides.
- ***pro*:** Encodes protease, which processes polyproteins. In some retroviruses it is fused with *gag* or *pol*.
- ***pol*:** Encodes RT (with RNase H domain) and IN.
- ***env*:** Encodes the surface and transmembrane glycoproteins.

#### Accessory and Regulatory Genes of HIV-1

| Protein | Function |
| --- | --- |
| Tat | Transactivator; recruits P-TEFb to the TAR RNA hairpin to boost transcriptional elongation |
| Rev | Binds the Rev response element (RRE) and exports unspliced and singly spliced mRNAs from the nucleus |
| Nef | Downregulates CD4 and MHC class I from the cell surface; enhances infectivity and immune evasion |
| Vif | Degrades APOBEC3G, a host cytidine deaminase that would otherwise hypermutate viral DNA |
| Vpr | Induces G2/M cell-cycle arrest and assists nuclear import in some contexts |
| Vpu | Degrades CD4 and counteracts the restriction factor tetherin (BST-2) |

### Replication Cycle

```mermaid
flowchart TD
    A["Attachment: SU binds receptor and co-receptor"] --> B["Fusion: TM mediates membrane fusion"]
    B --> C["Core release and partial uncoating"]
    C --> D["Reverse transcription: RNA to dsDNA in cytoplasm"]
    D --> E["Nuclear import of pre-integration complex"]
    E --> F["Integration: provirus inserted by integrase"]
    F --> G["Transcription from LTR by host RNA Pol II"]
    G --> H["RNA processing and export: splicing, Rev"]
    H --> I["Translation: Gag, Gag-Pol, Env"]
    I --> J["Assembly at plasma membrane"]
    J --> K["Budding via ESCRT"]
    K --> L["Maturation: protease cleaves Gag and Gag-Pol"]
    L --> M["Infectious progeny virion"]
```

#### 1. Attachment and Entry

The envelope glycoprotein SU binds a specific receptor, and for HIV-1 a co-receptor. Receptor choice defines tropism.

| Virus | Receptor | Co-receptor / notes |
| --- | --- | --- |
| HIV-1 | CD4 | CCR5 (R5, macrophage-tropic) or CXCR4 (X4, T-cell-tropic) |
| HTLV-1 | GLUT1, neuropilin-1, heparan sulfate proteoglycans | Multiple factors cooperate |
| Ecotropic MLV | mCAT-1 (mouse cationic amino acid transporter) | Restricted to mouse and rat cells |

After binding, conformational changes in TM (gp41 for HIV-1) insert the fusion peptide into the host membrane and pull the two membranes together through a six-helix bundle. Most retroviruses fuse at the plasma membrane at neutral pH, though some use endocytic routes.

#### 2. Reverse Transcription

Reverse transcription occurs inside the partly intact capsid core, which protects the viral genome from cytoplasmic sensors and shields the process from host defenses. RT has three activities:

1. **RNA-dependent DNA polymerase:** Copies RNA into DNA.
2. **DNA-dependent DNA polymerase:** Copies the first DNA strand into a second strand.
3. **RNase H:** Degrades RNA in RNA:DNA hybrids.

**Steps of reverse transcription (conceptual summary):**

1. The host tRNA bound at the PBS primes synthesis of **minus-strand strong-stop DNA** copying the U5 and R regions.
2. RNase H removes the RNA template portion (R and U5). The newly made DNA contains R, which base-pairs with the R at the 3′ end of the genome. This is the **first strand transfer (template switch)**.
3. Minus-strand synthesis continues along the full genome. RNase H degrades the RNA template except for the PPT.
4. The PPT primes **plus-strand synthesis**, copying U3, R and the tRNA primer region (generating plus-strand strong-stop DNA).
5. RNase H removes the tRNA. The PBS sequences in the plus strand anneal to the minus strand PBS. This is the **second strand transfer**.
6. Both strands are extended to completion, producing a linear double-stranded DNA with an LTR at each end (U3-R-U5). Each LTR is longer than the RNA ends because U3 and U5 are duplicated.

**Example**

A simplified representation of the sequence arrangement before and after reverse transcription:

```plaintext
Genomic RNA:   5'-[R-U5]--PBS--...gag-pol-env...--PPT--[U3-R]-3'
Proviral DNA:  5'-[U3-R-U5]--...gag-pol-env...--[U3-R-U5]-3'
```

**Error rate and recombination:**

HIV-1 RT has no 3′→5′ exonuclease proofreading. Its error rate is commonly estimated on the order of $10^{-5}$ to $10^{-4}$ errors per nucleotide per replication cycle. For a genome of about 9,700 nucleotides, the expected number of mutations per newly made genome is approximately:

$$\mu_{\text{genome}} = \mu \times L \approx 3\times10^{-5} \times 9700 \approx 0.3$$

This means that roughly one in three new genomes carries a point mutation, though the estimate varies by study and conditions. In addition, because virions carry two RNA copies and RT frequently switches templates, **recombination** between the two strands is common when a cell is co-infected by genetically different viruses, generating further diversity.

#### 3. Nuclear Import and Integration

The viral DNA, bound by viral and host proteins, forms the **pre-integration complex (PIC)**. Lentiviruses such as HIV-1 can cross the nuclear pore in non-dividing cells (the capsid interacts with nuclear pore proteins such as Nup153 and CPSF6), whereas gammaretroviruses such as MLV require mitosis (nuclear envelope breakdown) to gain access to chromatin.

**Integrase** catalyzes two reactions:

1. **3′ processing:** Removes two nucleotides (usually GT) from each 3′ end of the viral DNA, exposing reactive CA-OH ends. This occurs in the cytoplasm.
2. **Strand transfer:** In the nucleus, the processed ends attack the host DNA phosphodiester backbone at staggered positions (4 to 6 bp apart, depending on the virus). Host repair enzymes fill the gaps, creating short **direct repeats** of host sequence flanking the provirus.

Integration site preferences differ by virus. HIV-1 favors actively transcribed gene bodies (guided by host factor LEDGF/p75), MLV favors transcription start sites and promoters, and HTLV-1 integrates with weaker preferences. Integration near cellular proto-oncogenes can cause **insertional mutagenesis**, a concern in retroviral gene therapy.

#### 4. Transcription and RNA Processing

The provirus is transcribed by host RNA polymerase II from the promoter in the 5′ LTR, using host transcription factors such as NF-κB and Sp1. Full-length transcripts serve as both genomic RNA and as mRNA for Gag and Gag-Pol. Alternative splicing produces mRNAs for Env and accessory proteins.

In HIV-1:

- **Tat** binds the TAR hairpin at the 5′ end of nascent transcripts and recruits P-TEFb (CDK9/cyclin T1), which phosphorylates RNA polymerase II and enhances elongation. Without Tat, transcripts are short and abortive.
- **Rev** binds the RRE in unspliced and singly spliced RNAs and exports them from the nucleus through the CRM1 (exportin 1) pathway, bypassing the usual restriction that retains unspliced RNAs.

#### 5. Translation

- **Gag** is translated from full-length RNA.
- **Gag-Pol** arises through **programmed −1 ribosomal frameshifting** at a slippery sequence near the gag-pol junction, occurring in about 5% of translation events (roughly one Gag-Pol per 20 Gag). This sets the correct ratio of structural proteins to enzymes.
- **Env** is translated from spliced mRNA on ER-bound ribosomes, glycosylated, folded, cleaved by the host protease furin into SU and TM, and transported through the secretory pathway to the plasma membrane.

#### 6. Assembly, Budding and Maturation

1. **Assembly:** Gag polyproteins are targeted to the plasma membrane by the myristoylated N-terminus of MA and by interaction with phosphatidylinositol-(4,5)-bisphosphate (PI(4,5)P2). Gag multimerizes, and NC selects two copies of full-length genomic RNA through the Ψ signal. Env is incorporated through interactions with MA.
2. **Budding:** The p6 domain of HIV-1 Gag recruits the host **ESCRT** machinery (via TSG101 and ALIX) to pinch off the bud neck. The virion is released as an immature particle.
3. **Maturation:** Viral protease, activated by autoprocessing from Gag-Pol, cleaves Gag and Gag-Pol at specific sites. Cleavage releases MA, CA, NC and enzymes, and CA reassembles into the mature conical core. Immature particles are non-infectious. **Protease inhibitors block this step.**

### Replication Strategies Compared with Other RNA Viruses

| Feature | Retroviruses | Typical (+)ssRNA viruses (e.g., poliovirus) |
| --- | --- | --- |
| Genome copies per virion | 2 | 1 |
| Genome is mRNA on entry | No (it is reverse transcribed first) | Yes |
| Virion carries polymerase | Yes (RT) | No |
| DNA intermediate | Yes (provirus) | No |
| Replication site | Nucleus for integration and transcription | Cytoplasm |
| Persistence | Lifelong (integration) | Usually cleared |

### Host Restriction Factors and Viral Countermeasures

Cells encode intrinsic antiviral proteins that target retroviruses. Several are well characterized in HIV-1.

| Restriction factor | Mechanism | Viral antagonist |
| --- | --- | --- |
| APOBEC3G/3F | Deaminates cytosine to uracil in minus-strand DNA, causing G-to-A hypermutation | Vif (targets for proteasomal degradation) |
| TRIM5α | Binds the incoming capsid lattice and promotes its premature disassembly; species-specific | Capsid sequence variation |
| Tetherin (BST-2) | Tethers budded virions to the cell surface | Vpu |
| SAMHD1 | Depletes cellular dNTPs, limiting reverse transcription in myeloid and resting cells | Vpx (HIV-2/SIV) |
| SERINC3/5 | Incorporated into virions and reduce infectivity | Nef |

### Pathogenesis and Disease

#### Human Immunodeficiency Virus (HIV)

HIV-1 primarily infects CD4+ T helper cells, macrophages and dendritic cells. Progressive loss of CD4+ T cells, through direct killing, immune-mediated killing and chronic immune activation, leads to **acquired immunodeficiency syndrome (AIDS)** if untreated. AIDS is characterized by opportunistic infections and certain cancers. Key features include:

- **Acute phase:** High viremia with flu-like symptoms.
- **Clinical latency:** Years of lower viral replication, though replication continues.
- **AIDS:** Typically defined clinically by a CD4 count below 200 cells/μL or by AIDS-defining illnesses.
- **Latent reservoir:** Provirus persists in resting memory CD4+ T cells, which are transcriptionally silent and invisible to the immune system and to antiretroviral drugs. This reservoir is the principal obstacle to a cure.

#### Oncogenic Retroviruses

| Mechanism | Description | Example |
| --- | --- | --- |
| Transduction of a viral oncogene | The virus captured a cellular proto-oncogene (*v-onc*), which is expressed from the viral genome, often at the cost of replication competence | RSV (*v-src*), Abelson MLV (*v-abl*) |
| Insertional activation (cis-activation) | The provirus integrates near a proto-oncogene, and the LTR promoter or enhancer drives its overexpression, typically with long latency | Avian leukosis virus (*c-myc*) |
| Trans-acting viral protein | A viral regulatory protein alters host gene expression | HTLV-1 Tax |

HTLV-1 causes **adult T-cell leukemia/lymphoma (ATL)** in a minority of infected people, typically after decades, and **HTLV-1-associated myelopathy/tropical spastic paraparesis (HAM/TSP)**. Tax activates NF-κB and other pathways and disrupts cell-cycle control. HBZ (HTLV-1 bZIP factor) is expressed in most ATL cells.

#### Slow-Transforming vs Acute-Transforming Retroviruses

Acute-transforming viruses carry a *v-onc* and cause tumors within days to weeks, but are usually replication-defective and need a helper virus. Slow-transforming viruses lack an oncogene and induce tumors after months to years through insertional activation.

### Endogenous Retroviruses and Retrotransposons

**Endogenous retroviruses (ERVs)** are proviruses that integrated into germ-line cells and are inherited in Mendelian fashion. Human ERVs (HERVs) make up approximately 8% of the genome, though most are defective through accumulated mutations and recombination between LTRs.

- Some ERV-derived genes have been co-opted for host functions. **Syncytin-1** and **syncytin-2**, derived from ERV *env* genes, mediate cell fusion in the formation of the placental syncytiotrophoblast.
- ERVs are evolutionary relatives of **LTR retrotransposons** (such as Ty1 in yeast and Ty3/gypsy elements), which transpose through an RNA intermediate but lack an extracellular infectious stage.
- Some ERV expression may be associated with disease in certain contexts, but causal links in humans remain unproven or debated [Unverified for most proposed associations].

### Antiretroviral Therapy

Antiretroviral drugs target specific steps. In clinical practice, combination therapy (**cART** or **ART**) of at least three drugs from two or more classes is standard, which suppresses viremia and limits resistance.

| Drug class | Target | Examples |
| --- | --- | --- |
| Nucleoside/nucleotide RT inhibitors (NRTIs) | RT; act as chain terminators lacking a 3′-OH after incorporation | Zidovudine (AZT), tenofovir, lamivudine, emtricitabine, abacavir |
| Non-nucleoside RT inhibitors (NNRTIs) | Allosteric site on RT | Efavirenz, nevirapine, rilpivirine |
| Integrase strand transfer inhibitors (INSTIs) | Integrase | Raltegravir, dolutegravir, bictegravir |
| Protease inhibitors (PIs) | Viral protease | Darunavir, atazanavir, lopinavir, ritonavir (as pharmacokinetic booster) |
| Entry inhibitors | CCR5 antagonist, fusion inhibitor, attachment inhibitor | Maraviroc, enfuvirtide, fostemsavir |
| Capsid inhibitors | Capsid function at multiple steps | Lenacapavir |

**Resistance** arises because RT errors and high replication rates generate mutants, which are selected under incomplete drug pressure. Example mutations include M184V (lamivudine/emtricitabine) and K103N (efavirenz). Combination therapy makes simultaneous resistance to all drugs very unlikely. Treatment guidelines and approved agents change over time, so current clinical guidance should be consulted for any specific recommendation.

### Retroviral Vectors and Biotechnology

Retroviruses are engineered into gene delivery vehicles because they integrate stable copies of a transgene into target cell chromosomes.

- **Gammaretroviral vectors (MLV-based):** Require dividing cells. Early clinical trials for X-linked severe combined immunodeficiency (SCID-X1) achieved immune reconstitution but some patients developed leukemia through insertional activation of the *LMO2* proto-oncogene.
- **Lentiviral vectors (HIV-1-based):** Transduce non-dividing cells and are used in ex vivo gene therapy (for example, CAR-T cell manufacturing). Safety features include self-inactivating (SIN) LTRs, splitting the viral genes across multiple plasmids, and deleting accessory genes.
- **Pseudotyping:** Replacing the native Env with another glycoprotein (commonly VSV-G) broadens host range.

A typical **third-generation lentiviral packaging system** separates the transfer vector (transgene flanked by LTRs and Ψ), a *gag-pol* plasmid, a *rev* plasmid and an envelope plasmid, so no replication-competent virus can arise by a single recombination event.

### Laboratory Detection and Quantification

| Method | What it measures |
| --- | --- |
| Reverse transcriptase activity assay | Enzymatic activity in culture supernatant |
| p24 antigen ELISA | HIV-1 capsid protein (Gag p24) |
| RT-qPCR | Viral RNA load (copies/mL) in plasma |
| Western blot / immunoassays | Antibodies to viral proteins |
| Proviral DNA PCR | Integrated or total viral DNA in cells |
| Reporter assays | Infection of indicator cells (luciferase, GFP, β-galactosidase) |

**Example: Doubling of viral load from exponential growth**

Early in untreated infection, viral load $V$ grows approximately exponentially:

$$V(t) = V_0 e^{rt}$$

where $r$ is the net growth rate. The doubling time is

$$t_d = \frac{\ln 2}{r}$$

For $r = 1.5\ \text{day}^{-1}$, the doubling time is about $0.69/1.5 \approx 0.46$ days (about 11 hours). Values are illustrative, since actual rates vary between hosts and stages of infection.

**Example: Python calculation of mutation expectation and viral growth**

```python
import math

def expected_mutations(error_rate, genome_length):
    return error_rate * genome_length

def prob_no_mutation(error_rate, genome_length):
    return math.exp(-error_rate * genome_length)

def doubling_time(r):
    return math.log(2) / r

mu = 3e-5
L = 9700
print(f"Expected mutations per genome: {expected_mutations(mu, L):.3f}")
print(f"P(no mutation): {prob_no_mutation(mu, L):.3f}")
print(f"Doubling time (r=1.5/day): {doubling_time(1.5):.2f} days")
```

**Output**

```plaintext
Expected mutations per genome: 0.291
P(no mutation): 0.748
Doubling time (r=1.5/day): 0.46 days
```

This indicates about 75% of newly synthesized genomes are expected to carry no new point mutation under these assumptions, while the remaining quarter carry at least one. Across billions of virions produced daily in a host, nearly every possible single-point mutation arises repeatedly, which is why monotherapy fails.

### Common Misconceptions

- **"Retroviruses and HIV are the same."** HIV is one lentivirus within the broader family. Many retroviruses cause cancer rather than immunodeficiency, and many are harmless.
- **"Reverse transcriptase is unique to retroviruses."** RT-like enzymes also occur in hepadnaviruses (HBV), caulimoviruses, LTR retrotransposons, non-LTR retrotransposons (LINEs), telomerase (TERT) and group II introns.
- **"The provirus is a latent genome of a dormant virus only."** In many retroviruses, provirus is the template for active replication. Latency is specific to a subset of infected cells, as in the HIV-1 reservoir.
- **"Reverse transcription happens in the nucleus."** It begins in the cytoplasm within the capsid core. Evidence suggests that, in HIV-1, uncoating may be completed near or inside the nucleus [Inference, as the exact site and timing remain debated].
- **"ART cures HIV."** ART suppresses replication but does not eliminate the integrated reservoir, so interruption typically leads to viral rebound.

**Conclusion**

Retroviruses are defined by reverse transcription of their RNA genome into DNA and integration of that DNA into the host chromosome. This strategy creates a permanent, heritable proviral copy, enables lifelong infection, and gives rise to cancers through insertional mutagenesis and oncogene capture. The low-fidelity RT drives rapid evolution and drug resistance, while the same biology has been repurposed to build gene therapy vectors. Knowledge of the cycle (entry, reverse transcription, integration, transcription, assembly, budding and maturation) explains both pathogenesis and every major class of antiretroviral drug.

**Related Topics**

- Baltimore classification and Class VII (hepadnaviruses)
- HIV life cycle and AIDS pathogenesis in depth
- Antiretroviral drug resistance and pharmacology
- Oncogenes, proto-oncogenes and tumor suppressors
- Viral oncogenesis (HTLV-1, HPV, EBV)
- Transposable elements and LTR retrotransposons
- Telomerase and reverse transcription in eukaryotes
- Gene therapy vectors (lentiviral, AAV, adenoviral)
- Innate immune restriction factors (APOBEC, TRIM5α, tetherin, SAMHD1)
- Viral evolution: quasispecies and recombination