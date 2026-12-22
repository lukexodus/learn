## Mutagens and Carcinogens


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and base pairing** | DNA is a double helix of two antiparallel strands. Adenine (A) pairs with thymine (T) through 2 hydrogen bonds, and guanine (G) pairs with cytosine (C) through 3. |
| **Mutation** | A heritable change in the nucleotide sequence of DNA. Types include base substitutions (transitions are purine↔purine or pyrimidine↔pyrimidine, transversions are purine↔pyrimidine), insertions and deletions (indels), and chromosomal rearrangements. |
| **DNA replication** | DNA polymerases copy each strand using the other as a template. A damaged or chemically altered base can be misread, so a mutation is "fixed" in the sequence at the next replication round. |
| **DNA repair** | Cellular enzyme systems (such as mismatch repair and nucleotide excision repair) detect and fix damage. Whether a lesion becomes a permanent mutation depends on whether it is repaired before replication. |
| **Proto-oncogenes and tumor suppressors** | Proto-oncogenes (e.g., *RAS*) promote cell growth, and gain-of-function mutations turn them into oncogenes. Tumor suppressors (e.g., *TP53*, *RB1*) restrain growth, and loss-of-function mutations remove that restraint. |
| **Somatic vs. germline cells** | Somatic mutations occur in body cells and are not inherited. Germline mutations occur in gametes or their precursors and can be passed to offspring. |

We need these first because mutagens and carcinogens are defined by what they do to DNA, and cancer arises when those changes land in growth-control genes and escape repair.

---

### Core Definitions

**Mutagen**: Any physical, chemical, or biological agent that increases the rate of mutation above the spontaneous background level.

**Carcinogen**: Any agent that increases the incidence of cancer. Carcinogens can act through mutation or through other mechanisms.

**Mutagenesis** is the process of producing mutations. **Carcinogenesis** is the multistep process by which a normal cell becomes a malignant tumor.

**Key Points**

- Most established carcinogens are mutagens, but the two sets only partly overlap.
- **Genotoxic carcinogens** damage DNA directly or after metabolic activation. Examples are benzo[a]pyrene, aflatoxin B₁, and ionizing radiation.
- **Non-genotoxic carcinogens** (also called epigenetic carcinogens or tumor promoters) raise cancer risk without directly damaging DNA. They act through sustained cell proliferation, chronic inflammation, hormonal signaling, or suppressed apoptosis. Examples include estrogen and phorbol esters (TPA).
- Some mutagens do not cause cancer in practice. The mutation may fall in a non-critical gene, be repaired, or occur in a cell that dies.
- The background mutation rate is low but never zero. Replication errors that survive proofreading and mismatch repair occur at roughly $10^{-10}$ to $10^{-9}$ per base pair per cell division (values vary by organism and cell type).

```plaintext
Venn-style overview (text only)

  [ Mutagens ]                  [ Carcinogens ]
  ┌──────────────────────┐      ┌──────────────────────┐
  │ Mutagenic, not       │      │ Carcinogenic, not    │
  │ carcinogenic         │      │ mutagenic            │
  │ (e.g., many Ames     │      │ (non-genotoxic:      │
  │ positives that are   │      │ hormones, TPA,       │
  │ repaired or lethal)  │      │ chronic inflammation)│
  │      ┌───────────────┴──────┴───┐                  │
  │      │ Genotoxic carcinogens    │                  │
  │      │ (UV, X-rays, aflatoxin,  │                  │
  │      │ benzo[a]pyrene, EMS ...) │                  │
  └──────┴──────────────────────────┴──────────────────┘
```

---

### Sources of Mutation: Spontaneous vs. Induced

Before studying external mutagens, it helps to know what the cell already faces without them.

| Spontaneous process | Description | Typical outcome |
| --- | --- | --- |
| **Replication errors** | Polymerase inserts a wrong base. Most are fixed by proofreading (3'→5' exonuclease) and mismatch repair. | Base substitutions, small indels |
| **Tautomeric shifts** | Bases briefly adopt rare isomeric forms (keto↔enol, amino↔imino) with altered pairing. | Transitions |
| **Depurination** | Loss of A or G from the sugar-phosphate backbone, leaving an abasic site. Estimates are on the order of thousands of events per human cell per day. | Substitutions or indels if unrepaired |
| **Deamination** | Cytosine → uracil. 5-methylcytosine → thymine, which is harder to detect because T is a normal base. | C→T transitions, with hotspots at CpG sites |
| **Oxidative damage** | Reactive oxygen species (ROS) from metabolism produce 8-oxoguanine (8-oxoG). | G→T transversions |

Induced mutagenesis adds to this background load and often produces characteristic patterns, discussed under mutational signatures below.

---

### Classification of Mutagens and Carcinogens

#### Physical Agents

1. **Ultraviolet (UV) radiation**
   - DNA absorbs maximally near 260 nm.
   - UVC (100–280 nm) is largely absorbed by the atmosphere. UVB (280–315 nm) is directly absorbed by DNA and drives most skin mutagenesis. UVA (315–400 nm) acts mainly indirectly through ROS, with some direct photoproduct formation.
   - Main lesions are **cyclobutane pyrimidine dimers (CPDs)**, formed between adjacent pyrimidines (TT, TC, CT, CC), and **6-4 photoproducts**. Both distort the helix and block replication.
2. **Ionizing radiation** (X-rays, γ-rays, α and β particles, neutrons)
   - It causes damage directly, and indirectly by radiolysis of water to hydroxyl radicals (•OH).
   - Lesions include base damage, single-strand breaks, and clustered damage. The most dangerous are **double-strand breaks (DSBs)**, which lead to deletions, translocations, and other chromosomal rearrangements.
   - Dose units: the gray (Gy) is absorbed energy per mass (1 Gy = 1 J/kg). The sievert (Sv) weights the dose by radiation type and tissue sensitivity.
   - As an order-of-magnitude figure, about 1 Gy of low-LET radiation yields on the order of tens of DSBs and roughly a thousand single-strand breaks per cell.

#### Chemical Agents

| Class | Examples | Mechanism | Typical mutation |
| --- | --- | --- | --- |
| **Base analogs** | 5-bromouracil (5-BU), 2-aminopurine | Incorporated into DNA in place of a normal base, with altered pairing | Transitions |
| **Deaminating agents** | Nitrous acid, nitrites, nitrosamine metabolites | Remove amino groups: C→U, A→hypoxanthine, G→xanthine | Transitions |
| **Alkylating agents** | EMS, MMS, nitrogen mustards, N-nitroso compounds, temozolomide | Transfer alkyl groups to DNA bases, e.g., O⁶-alkylguanine, N7-alkylguanine. Bifunctional agents form cross-links. | Transitions (O⁶-alkylG pairs with T), cross-links, breaks |
| **Intercalating agents** | Ethidium bromide, proflavin, acridine orange, ICR-191 | Insert between stacked base pairs, distorting the helix and causing polymerase slippage | Frameshifts (+1 or −1 indels) |
| **Bulky adduct formers** | Benzo[a]pyrene (via BPDE), aflatoxin B₁ epoxide, 2-acetylaminofluorene, heterocyclic amines (e.g., PhIP) | Covalent attachment of large molecules to bases, usually guanine, blocking replication | G→T transversions |
| **Oxidizing agents / ROS generators** | Hydrogen peroxide, redox-cycling compounds, some metals | Oxidize bases (8-oxoG) and break strands | G→T transversions, breaks |
| **Aldehydes** | Acetaldehyde (ethanol metabolite), formaldehyde | Form DNA adducts and DNA–protein or DNA–DNA cross-links | Substitutions, breaks |

#### Biological Agents

| Agent | Example | Mechanism |
| --- | --- | --- |
| **Oncogenic viruses** | HPV (E6/E7 inactivate p53 and RB), HBV, HCV, EBV, HTLV-1, KSHV | Viral oncoproteins disable tumor suppressors. Chronic infection also drives inflammation and proliferation. Integration can disrupt host genes. |
| **Retroviral insertional mutagenesis** | Avian leukosis virus, some retroviral vectors | Provirus integrates near a proto-oncogene and activates it. |
| **Bacteria** | *Helicobacter pylori* | Chronic gastric inflammation; strains with the CagA toxin carry higher risk. |
| **Parasites** | *Schistosoma haematobium*, *Opisthorchis viverrini* | Chronic inflammation and tissue irritation increase bladder or bile duct cancer risk. |
| **Transposable elements** | LINE-1, Alu | Insertions can disrupt genes, and in some cancers they are reactivated. |

**Key Points**

- Many biological carcinogens are **not** mutagens in the Ames-test sense. They act by disabling cell-cycle control or by sustaining inflammation.
- The three classes can act together. For example, aflatoxin exposure combined with chronic HBV infection raises liver cancer risk more than either alone.

---

### Mechanisms in Detail

#### Base Analog Mutagenesis: 5-Bromouracil (5-BU)

5-BU is a thymine analog in which bromine replaces the methyl group.

- In its common **keto** form it pairs with adenine, like thymine.
- In its rare **enol** (or ionized) form it pairs with guanine.

**Example**



```
Round 1 (incorporation):    A:T  →  A:5-BU          (5-BU taken up in place of T)
Round 2 (mispairing):       A:5-BU → G:5-BU         (5-BU in enol form pairs with G)
Round 3 (fixation):         G:5-BU → G:C            (normal pairing resumes)

Net result: A:T → G:C transition
```

5-BU can also act in the reverse direction, giving G:C → A:T, when it is incorporated opposite G in its enol form and later pairs with A in its keto form. The overall result is that 5-BU induces transitions in both directions.

#### Deamination by Nitrous Acid

| Base | Product | Pairs with | Resulting change after replication |
| --- | --- | --- | --- |
| Cytosine | Uracil | A | C:G → T:A |
| Adenine | Hypoxanthine | C | A:T → G:C |
| Guanine | Xanthine | C (mostly unchanged) | Largely silent |
| 5-methylcytosine | Thymine | A | C:G → T:A (CpG hotspots) |

Uracil in DNA is recognized and removed by uracil-DNA glycosylase. Thymine arising from 5-methylcytosine deamination is a normal base, so it escapes this check. This is why CpG dinucleotides are mutational hotspots.

#### Alkylation: Ethyl Methanesulfonate (EMS)

EMS ethylates guanine at the O⁶ position, forming O⁶-ethylguanine, which mispairs with thymine.

**Example**



```
Original duplex:           G:C
After EMS ethylation:      O6-eG : C
Replication 1:             O6-eG pairs with T  →  O6-eG:T  (one daughter)
                           C pairs with G      →  G:C      (other daughter, normal)
Replication 2:             T pairs with A      →  A:T

Net result: G:C → A:T transition (in one daughter lineage)
```

The enzyme **MGMT** (O⁶-methylguanine-DNA methyltransferase) can reverse this lesion by transferring the alkyl group to one of its own cysteine residues. This is a one-time "suicide" reaction, so the enzyme is consumed. Low MGMT activity makes a cell more sensitive to alkylating agents. This is why MGMT promoter methylation is relevant to temozolomide response in glioblastoma.

#### Intercalation and Frameshifts

Intercalators are flat, aromatic molecules that slip between adjacent base pairs. They unwind the helix and increase the spacing between base pairs. During replication or recombination, the polymerase can slip, adding or skipping a nucleotide.



```
Template:   5'-A T G G G A T C-3'   (reading frame ATG GGA TC...)
Insertion:  5'-A T G G G G A T C-3' (+1 G added in a G-run)
Effect:     Every codon downstream is shifted → usually a truncated, nonfunctional protein
```

Runs of identical bases are particularly prone to slippage.

#### UV Photoproducts and the UV Signature

1. UVB photons cause adjacent pyrimidines on one strand to join covalently, forming a CPD.
2. DNA polymerase stalls at the distortion.
3. Translesion polymerase η (Pol η) can bypass a thymine dimer accurately by inserting AA opposite TT.
4. If cytosine is part of a dimer, it deaminates readily to uracil (or thymine, if methylated), and A is inserted opposite it.
5. The result is a **C→T transition at dipyrimidine sites**, and sometimes **CC→TT tandem substitutions**.

These changes are called the **UV signature**. Both *TP53* in squamous cell carcinoma and *BRAF* in melanoma carry mutations consistent with this pattern.

**Key Points**

- **Xeroderma pigmentosum (XP)** is caused by inherited defects in nucleotide excision repair (NER) or in Pol η (the XP variant form). Affected people have a markedly elevated risk of skin cancer after sun exposure.
- Many placental mammals, including humans, lack the photolyase enzyme that directly reverses CPDs. Humans rely on NER.

#### Metabolic Activation of Procarcinogens

Many carcinogens are not reactive themselves. They are **procarcinogens** that the body converts into reactive **ultimate carcinogens**. Phase I enzymes, mainly cytochrome P450s, add oxygen, often producing electrophilic epoxides. Phase II enzymes (e.g., glutathione S-transferases) usually detoxify, but sometimes their products are also reactive.

```mermaid
flowchart TD
    A["Procarcinogen (e.g., benzo[a]pyrene, aflatoxin B1)"] --> B["Phase I metabolism (cytochrome P450)"]
    B --> C["Reactive electrophile (e.g., diol epoxide, epoxide)"]
    C --> D{"Fate"}
    D -->|"Phase II conjugation"| E["Detoxification and excretion"]
    D -->|"Binds DNA"| F["Bulky DNA adduct"]
    F --> G{"Repaired before replication?"}
    G -->|"Yes (NER, BER)"| H["No mutation"]
    G -->|"No"| I["Replication across adduct (translesion synthesis)"]
    I --> J["Mutation fixed (e.g., G to T)"]
    J --> K{"Hit growth-control gene?"}
    K -->|"No"| L["Silent or neutral change"]
    K -->|"Yes (oncogene, tumor suppressor)"| M["Contributes to initiation of cancer"]
```

**Example: Benzo[a]pyrene (BaP)**

1. BaP, a polycyclic aromatic hydrocarbon (PAH) found in tobacco smoke and charred food, is metabolized by CYP1A1/1B1 and epoxide hydrolase.
2. The product, benzo[a]pyrene-7,8-diol-9,10-epoxide (BPDE), binds covalently to the N² position of guanine.
3. Replication across the adduct frequently inserts A opposite the adducted G, producing **G→T transversions**.
4. G→T mutations are found in hotspot codons of *TP53* in lung cancers from smokers, and these hotspots correspond to sites where BPDE binds preferentially.

**Example: Aflatoxin B₁ (AFB₁)**

1. AFB₁ is produced by *Aspergillus flavus* and related molds growing on stored grains and nuts.
2. CYP enzymes convert it into AFB₁-exo-8,9-epoxide.
3. The epoxide forms a bulky adduct at the N7 position of guanine.
4. In regions with high aflatoxin exposure, hepatocellular carcinoma frequently carries a **G→T transversion at codon 249 of *TP53*** (AGG→AGT, Arg→Ser).
5. Concurrent HBV infection substantially increases risk.

---

### Mutational Signatures

Different mutagens leave characteristic patterns of base changes in their trinucleotide context. Sequencing tumor genomes lets researchers decompose the mutation catalog into **mutational signatures**. The COSMIC catalog numbers single-base-substitution (SBS) signatures.

| Signature (COSMIC SBS) | Pattern | Associated process |
| --- | --- | --- |
| SBS1 | C>T at CpG | Spontaneous deamination of 5-methylcytosine (clock-like, correlates with age) |
| SBS4 | C>A (= G>T on the opposite strand) | Tobacco smoking |
| SBS7 (a–d) | C>T at dipyrimidines | UV exposure |
| SBS22 | T>A | Aristolochic acid |
| SBS24 | C>A | Aflatoxin |
| SBS2 / SBS13 | C>T / C>G in TpC contexts | APOBEC cytidine deaminase activity |

**Key Points**

- Signatures let researchers infer past exposures and repair defects from tumor DNA alone.
- Signature numbering and the assigned etiologies are revised as new data appear, so consult the current COSMIC release for the authoritative list.

---

### DNA Repair as the Counterbalance

A mutagen's effect depends on whether the cell repairs the lesion before replication.

| Lesion type | Main repair pathway | Defect / associated syndrome |
| --- | --- | --- |
| O⁶-alkylguanine | Direct reversal (MGMT) | Low MGMT increases sensitivity to alkylators |
| 8-oxoG, deaminated bases, abasic sites, small alkylation | **Base excision repair (BER)**: glycosylases (e.g., OGG1, UNG, MUTYH) | *MUTYH*-associated polyposis |
| CPDs, 6-4 photoproducts, bulky adducts | **Nucleotide excision repair (NER)** | Xeroderma pigmentosum, Cockayne syndrome |
| Base-base mismatches, small indel loops | **Mismatch repair (MMR)** (MLH1, MSH2, MSH6, PMS2) | Lynch syndrome (hereditary non-polyposis colorectal cancer) |
| Double-strand breaks | **Homologous recombination** (BRCA1/2) or **non-homologous end joining** | *BRCA1/2* mutation, ataxia-telangiectasia (ATM) |
| Inter-strand cross-links | Fanconi anemia pathway, NER, HR | Fanconi anemia |

---

### Multistage Carcinogenesis

Cancer rarely arises from one mutation. It develops through successive genetic and epigenetic changes, classically described in three operational stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Multistage carcinogenesis">
<title>Multistage Carcinogenesis (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Multistage Carcinogenesis (svg_diagram)</text>
<rect x="20" y="60" width="210" height="120" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="125" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">1. Initiation</text>
<text x="125" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Irreversible genetic change</text>
<text x="125" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(mutagen, DNA adduct,</text>
<text x="125" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">fixed by replication)</text>
<text x="125" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Single exposure can suffice</text>
<rect x="275" y="60" width="210" height="120" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="380" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">2. Promotion</text>
<text x="380" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Clonal expansion of</text>
<text x="380" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">initiated cells (non-genotoxic:</text>
<text x="380" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TPA, hormones, inflammation)</text>
<text x="380" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Early stage reversible</text>
<rect x="530" y="60" width="210" height="120" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="635" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">3. Progression</text>
<text x="635" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Additional mutations, genomic</text>
<text x="635" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">instability, invasion,</text>
<text x="635" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">angiogenesis, metastasis</text>
<text x="635" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Malignant tumor</text>
<line x1="230" y1="120" x2="271" y2="120" stroke="#444444" stroke-width="2.5" marker-end="url(#arrowhead)" />
<line x1="485" y1="120" x2="526" y2="120" stroke="#444444" stroke-width="2.5" marker-end="url(#arrowhead)" />

<text x="125" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#333333`">Normal cell → initiated cell</text>

<text x="380" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#333333`">Initiated cell → pre-neoplastic lesion</text>

<text x="635" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#333333`">Lesion → invasive cancer</text>

<text x="380" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#555555`">Complete carcinogens act at all three stages; initiators and promoters act at one.</text>

</svg>

**Key Points**

- A **complete carcinogen** can both initiate and promote (e.g., benzo[a]pyrene at high doses). An **initiator** only starts the process, and a **promoter** only helps initiated cells expand.
- Classic skin-painting experiments in mice showed that initiation with a subthreshold dose of a PAH followed by repeated TPA application produced tumors, whereas either agent alone produced few or none.

#### Quantitative Models

The **Armitage–Doll model** proposes that cancer needs $k$ successive rate-limiting events, and relates age-specific incidence $I$ to age $t$:

$$I(t) \approx c \cdot t^{\,k-1}$$

Here $c$ is a constant. Fitted exponents for many adult epithelial cancers suggest several rate-limiting steps, though the estimated number varies by cancer type and by the model assumptions.

**Knudson's two-hit hypothesis** (developed from studies of retinoblastoma) states that both copies of a tumor suppressor gene must be inactivated for a cell to lose its function. Hereditary cases inherit one defective allele, so a single somatic hit can complete the process.

In colorectal cancer, the classic Vogelstein model describes progression from normal epithelium through adenoma to carcinoma, accumulating alterations in genes such as *APC*, *KRAS*, *SMAD4*, and *TP53*.

---

### Dose–Response and Risk Assessment

For genotoxic carcinogens, a regulatory default is the **linear no-threshold (LNT) model**:

$$R = \alpha D$$

where $R$ is excess risk, $D$ is dose, and $\alpha$ is a slope coefficient. It assumes that any dose carries some risk, because a single DNA-damaging event could in principle initiate a cancer.

- The alternative **threshold model** holds that below a certain dose, repair and detoxification capacity eliminate the risk. It is commonly applied to non-genotoxic carcinogens, whose effects depend on sustained tissue-level changes.
- Whether LNT accurately describes risk at very low doses is debated, and the epidemiological data at low doses have limited statistical power. **Hormesis**, the proposal that low doses might be protective, remains contested.
- Regulatory frameworks for mutagenic impurities (e.g., ICH M7 for pharmaceuticals) use a **threshold of toxicological concern** of about 1.5 µg/day for lifetime exposure, derived from linear extrapolation of carcinogenic potency data.

---

### Detecting Mutagens and Carcinogens

#### The Ames Test (Bacterial Reverse Mutation Assay)

**Principle:** Strains of *Salmonella typhimurium* carry mutations in the histidine biosynthesis operon (*his⁻*), so they cannot grow without histidine. A mutagen can cause a **reverse mutation** (reversion) that restores the ability to make histidine, and revertant colonies grow on histidine-deficient plates.

Components:

- **Tester strains** with different sensitivities. TA98 detects frameshift mutagens, and TA100 detects base-pair substitution mutagens. Additional strains (e.g., TA1535, TA102) broaden coverage.
- **S9 fraction:** a rat liver homogenate with metabolic enzymes (cytochrome P450s), added to test whether a compound is mutagenic after metabolic activation. Bacteria lack the relevant enzymes, so the S9 mix supplies them.
- **Controls:** a negative (solvent) control to measure spontaneous revertants, and positive controls with known mutagens (e.g., sodium azide for TA100 without S9, 2-aminoanthracene with S9).

**Procedure:**

1. Mix the tester strain, the test compound at several doses, and either S9 mix or buffer.
2. Plate on minimal agar with a trace of histidine (allowing a few divisions, which are needed for mutations to be fixed).
3. Incubate at 37 °C for 48 h.
4. Count revertant colonies.

**Example (worked calculation)**

A procarcinogen is tested in strain TA98, with a mean of 25 spontaneous revertants per plate in the solvent control.

| Dose (µg/plate) | Revertants − S9 | Fold increase − S9 | Revertants + S9 | Fold increase + S9 |
| --- | --- | --- | --- | --- |
| 0 (control) | 25 | 1.00 | 25 | 1.00 |
| 10 | 24 | 0.96 | 52 | 2.08 |
| 50 | 27 | 1.08 | 130 | 5.20 |
| 100 | 26 | 1.04 | 410 | 16.4 |

Fold increase = revertants at test dose ÷ revertants in control. For example, 410 ÷ 25 = 16.4.

**Output interpretation:** Without S9, the counts remain near background. With S9, counts rise dose-dependently, passing a commonly used two-fold criterion at 10 µg/plate. The compound is therefore a **mutagen that requires metabolic activation**, in other words a promutagen.

**Key Points**

- Very high doses may be toxic to the bacteria and reduce the colony count, so a dose-response curve that falls at the top does not indicate the compound is safe.
- The Ames test detects gene mutations in bacteria. It does not detect non-genotoxic carcinogens and may miss mutagens requiring other metabolic pathways. A negative result alone does not establish safety.
- Concordance between Ames results and rodent carcinogenicity is substantial but not perfect, so Ames is used as one part of a battery of tests.

#### Other Standard Assays

| Assay | What it detects | Common reference (OECD Test Guideline) |
| --- | --- | --- |
| Bacterial reverse mutation (Ames) | Gene mutations (point mutations, frameshifts) | TG 471 |
| In vitro chromosomal aberration | Structural chromosome damage in mammalian cells | TG 473 |
| In vitro micronucleus | Chromosome breakage or loss (micronuclei in daughter cells) | TG 487 |
| In vitro mouse lymphoma / TK assay | Gene mutations and some clastogenic events | TG 490 |
| In vivo micronucleus (rodent bone marrow or blood) | Chromosome damage in a whole animal | TG 474 |
| In vivo comet assay (single-cell gel electrophoresis) | DNA strand breaks and alkali-labile sites | TG 489 |
| Rodent carcinogenicity bioassay (~2 years) | Tumor incidence | TG 451 |

Computational approaches also use **structural alerts**, chemical substructures associated with DNA reactivity, such as epoxides, aziridines, aromatic amines, N-nitroso groups, and alkyl halides. These are used to flag compounds for testing.

---

### Classification of Carcinogenic Risk

The International Agency for Research on Cancer (IARC) classifies agents by the **strength of evidence** that they can cause cancer, not by how potent they are.

| IARC group | Meaning | Examples |
| --- | --- | --- |
| **Group 1** | Carcinogenic to humans | Tobacco smoking, alcohol, asbestos, UV radiation, ionizing radiation, aflatoxins, benzene, HPV, HBV, HCV, *H. pylori*, processed meat |
| **Group 2A** | Probably carcinogenic to humans | Red meat, acrylamide, night-shift work |
| **Group 2B** | Possibly carcinogenic to humans | Some solvents and metals, certain food additives |
| **Group 3** | Not classifiable as to carcinogenicity to humans | Many agents with inadequate evidence |

Classifications are revised as new evidence arrives, and category placement for individual agents can change. Consult the current IARC Monographs listing for the authoritative status of any agent.

**Key Points**

- Placement in Group 1 means the evidence of carcinogenicity is strong. It does not mean that all Group 1 agents carry the same risk. Smoking and processed meat are both Group 1 but differ greatly in risk magnitude.
- Regulators and agencies may reach different conclusions than IARC because hazard identification (IARC) differs from risk assessment (which accounts for exposure levels).

---

### Historical Milestones

| Year | Discovery |
| --- | --- |
| 1775 | Percivall Pott links scrotal cancer in chimney sweeps to soot exposure. |
| 1911 | Peyton Rous shows a filterable agent (a retrovirus) transmits sarcoma in chickens. |
| 1915 | Yamagiwa and Ichikawa induce skin cancer in rabbits by painting coal tar on their ears. |
| 1927 | Hermann J. Muller demonstrates that X-rays induce mutations in *Drosophila*. |
| 1940s | Charlotte Auerbach and colleagues show that mustard gas is mutagenic, establishing chemical mutagenesis. |
| 1970s | Bruce Ames develops the *Salmonella* reversion assay and shows that most carcinogens tested are mutagenic. |
| 1990s | Links among *TP53* hotspot mutations, aflatoxin, and tobacco-smoke carcinogens establish molecular "fingerprints" of exposures. |

---

### Germline vs. Somatic Effects

- **Somatic mutagenesis** affects the exposed individual and is the main route to cancer.
- **Germline mutagenesis** can produce heritable variation. Muller's work and later studies established that radiation raises mutation rates in germ cells of experimental organisms.
- In humans, studies of children of atomic-bomb survivors have not detected a clear increase in heritable genetic disease, whereas increased cancer risk in survivors themselves is well documented.

---

### Practical Applications and Risk Reduction

**Laboratory safety**

- Ethidium bromide, a classic intercalating stain, is handled with gloves and disposed of as hazardous waste. Alternative dyes are marketed as less hazardous, but still require careful handling.
- Experimental alkylating agents (EMS, MNU) are handled in fume hoods with decontamination procedures.

**Population-level prevention (examples)**

- Reducing tobacco use removes a major source of PAHs, nitrosamines, and aromatic amines.
- Sun protection reduces UV-induced DNA damage.
- Food storage practices that limit mold growth reduce aflatoxin exposure.
- Vaccination against HPV and HBV prevents infection-associated cancers.

**Biotechnology and genetics**

- Controlled mutagenesis (EMS, radiation) is used in plant breeding and model-organism genetics to generate variation for screening.
- Alkylating chemotherapeutics (cyclophosphamide, temozolomide) and radiotherapy deliberately exploit DNA damage to kill rapidly dividing cells, at the cost of a small increase in secondary cancer risk.

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. Why can a non-mutagenic agent still be a carcinogen? Give two mechanisms.

   *Answer:* It can act as a promoter by driving cell proliferation (e.g., hormones, TPA), or by causing chronic inflammation that increases cell turnover and oxidative stress. These raise the chance that initiated cells expand and accumulate further mutations.
2. A compound is negative in the Ames test without S9 but strongly positive with S9. What does this tell you?

   *Answer:* The compound is a promutagen that requires metabolic activation to become reactive.
3. Which mutation type is most characteristic of benzo[a]pyrene, and why?

   *Answer:* G→T transversions, because BPDE adducts form on guanine and replication across them tends to insert A opposite the adducted G.
4. Why are CpG sites mutational hotspots?

   *Answer:* 5-methylcytosine deaminates to thymine, a normal DNA base that repair systems do not recognize as damage as readily as uracil, so C→T changes accumulate.
5. A person with xeroderma pigmentosum is at very high risk of skin cancer. Which repair pathway is typically impaired, and which lesion is therefore not removed efficiently?

   *Answer:* Nucleotide excision repair, and UV-induced lesions such as cyclobutane pyrimidine dimers.

---

**Conclusion**

Mutagens are agents that raise the rate of DNA sequence change, and carcinogens are agents that raise cancer incidence. The two categories overlap heavily but are not identical. Genotoxic carcinogens act by creating DNA lesions (adducts, dimers, breaks, oxidized bases) that cause mutations if not repaired before replication. Non-genotoxic carcinogens act by promoting proliferation and survival of already-initiated cells. Many chemicals require metabolic activation, and DNA repair capacity strongly modulates outcomes. Cancer typically requires multiple sequential alterations in growth-control genes. Experimental tools (the Ames test, micronucleus and comet assays, rodent bioassays) and tumor-genome sequencing allow identification and characterization of these agents.

**Related Topics**

- DNA repair pathways (BER, NER, MMR, HR, NHEJ) in mechanistic detail
- Types of mutations and their effects on protein function (missense, nonsense, frameshift, silent)
- Oncogenes and tumor suppressor genes
- The hallmarks of cancer and tumor evolution
- Translesion synthesis polymerases
- Epigenetic changes in carcinogenesis (DNA methylation, histone modification)
- Mutational signatures and cancer genomics (COSMIC)
- Radiation biology and dosimetry
- Chemical metabolism: cytochrome P450 and phase II enzymes
- Hereditary cancer syndromes (Lynch syndrome, Li-Fraumeni syndrome, XP, BRCA-related cancers)
- Genetic toxicology regulatory testing (ICH S2(R1), ICH M7)