## Gene Therapy Vectors


### Overview

A **gene therapy vector** is a delivery vehicle that carries a nucleic acid payload (DNA, RNA, or a ribonucleoprotein) into target cells so that the payload can change cellular function. The payload may add a functional gene copy, silence a gene, edit the genome, or make cells produce a therapeutic protein or antigen. Vectors fall into two broad classes:

- **Viral vectors** are engineered from viruses, with most or all viral genes removed and replaced by a therapeutic cassette. They exploit evolved mechanisms of cell entry, trafficking, and nuclear delivery.
- **Non-viral vectors** are synthetic or physical systems (lipid nanoparticles, polymers, electroporation, transposons) that avoid viral components and usually allow transient expression and easier scale-up.

**Key Points**

- No single vector is best. Choice depends on cargo size, target tissue, required duration of expression, integration risk tolerance, immune environment, and manufacturability.
- Adeno-associated virus (AAV) is the leading vector for in vivo gene delivery to non-dividing tissues. It is limited by a payload of about 4.7 kb, pre-existing immunity, and dose-related toxicity.
- Lentiviral vectors dominate ex vivo applications, such as hematopoietic stem cell (HSC) gene therapy and chimeric antigen receptor (CAR) T cells, because they integrate stably.
- Lipid nanoparticles (LNPs) deliver RNA (mRNA, siRNA, guide RNA) with transient expression and have become the main non-viral platform, especially for liver-directed therapy.
- Safety issues are vector-specific: insertional mutagenesis for integrating vectors, immune reactions and hepatotoxicity for high-dose AAV and adenoviral vectors, and infusion reactions for LNPs.
- Regulatory status, labeling, and clinical program outcomes change frequently. Items marked [Unverified] should be checked against current regulator and sponsor sources.

### Foundational Concepts

#### Therapeutic Strategies

| Strategy | Goal | Typical vector features |
| --- | --- | --- |
| Gene augmentation (replacement) | Supply a functional copy of a defective gene | Durable expression, so AAV or integrating vectors |
| Gene silencing | Reduce expression of a harmful gene (shRNA, miRNA, siRNA) | AAV (shRNA/miRNA) or LNP and conjugates (siRNA) |
| Gene editing | Correct, disrupt, or rewrite a genomic sequence | Transient delivery preferred (LNP, RNP, eVLP), or AAV as a donor template |
| Cell engineering | Add receptors or functions to cells outside the body | Lentiviral or gamma-retroviral vectors, transposons, RNA electroporation |
| Oncolytic or suicide gene therapy | Selectively kill or immunologically activate tumors | Replication-competent HSV or adenovirus, or non-replicating vectors |
| Vaccination | Express an antigen | Adenoviral vectors, mRNA-LNP |

#### In Vivo and Ex Vivo Delivery

- **In vivo:** the vector is administered directly to the patient. Tissue targeting, biodistribution, immune exposure, and off-target transduction are central concerns.
- **Ex vivo:** the patient's (or a donor's) cells are collected, modified in culture, quality-tested, and returned. This allows control of dose per cell, selection and testing of the product, and conditioning of the recipient, but it is complex, costly, and often requires myeloablative conditioning for HSC therapies.

#### Essential Vector Requirements

An ideal vector is safe, efficient, cell- or tissue-specific, able to carry the necessary cargo, capable of the needed expression duration, non-immunogenic, and manufacturable at scale with consistent quality. No platform meets all criteria, so design trades one against another.

#### Key Terms

- **Transduction** is vector-mediated gene transfer (usually viral). **Transfection** is non-viral delivery of nucleic acid to cells.
- **Episomal** vectors persist as extrachromosomal DNA. They are lost by dilution when cells divide. **Integrating** vectors insert into the host genome and are inherited by daughter cells.
- **Vector genome (vg)** is a packaged copy of the cassette. **Genome titer** is vg per mL, and **infectious or functional titer** is transducing units (TU) per mL.
- **Multiplicity of infection (MOI)** is the average number of infectious vector particles per target cell.
- **Pseudotyping** replaces a vector's native envelope or capsid protein with that of another virus to change tropism.
- **Tropism** is the set of cell types a vector can enter and express in.
- **Self-inactivating (SIN)** designs remove viral enhancer or promoter elements from the long terminal repeats (LTRs) to reduce genotoxicity.

#### Vector Classification

```mermaid
flowchart TD
    GTV["Gene therapy vectors"] --> V["Viral"]
    GTV --> NV["Non-viral"]
    V --> V1["AAV: episomal, small cargo"]
    V --> V2["Lentiviral: integrating, about 8 kb"]
    V --> V3["Gamma-retroviral: integrating, dividing cells"]
    V --> V4["Adenoviral: large cargo, immunogenic"]
    V --> V5["HSV: very large cargo, neurotropic"]
    V --> V6["Others: baculovirus, Sendai, vaccinia, foamy virus"]
    NV --> N1["Lipid nanoparticles"]
    NV --> N2["Polymers and conjugates"]
    NV --> N3["Plasmids, minicircles, transposons"]
    NV --> N4["Engineered virus-like particles"]
    NV --> N5["Physical: electroporation, hydrodynamic, gene gun"]
```

### Adeno-Associated Virus Vectors

#### Biology of Wild-Type AAV

AAV (family *Parvoviridae*, genus *Dependoparvovirus*) was first observed as a contaminant of adenovirus preparations in the 1960s. Wild-type AAV is a small, non-enveloped virus with a single-stranded DNA genome of about 4.7 kb. The genome encodes the *rep* gene (replication proteins Rep78, Rep68, Rep52, Rep40) and the *cap* gene (capsid proteins VP1, VP2, VP3, plus assembly-associated proteins). The genome is flanked by **inverted terminal repeats (ITRs)** of about 145 nucleotides that fold into T-shaped hairpins and serve as origins of replication and packaging signals.

Wild-type AAV replicates productively only when a helper virus (for example adenovirus or herpesvirus) is present. In the absence of helper, wild-type AAV2 can establish latency, with a documented preference for integration at the AAVS1 site on human chromosome 19. Recombinant AAV (rAAV) vectors lack *rep*, so they do not integrate site-specifically.

#### Recombinant AAV Structure

(svg_diagram) The diagram below shows the packaged genome layout and the capsid.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" font-family="Arial, Helvetica, sans-serif">
<title>AAV vector genome and capsid (svg_diagram)</title>
<rect x="0" y="0" width="780" height="350" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">AAV Vector Genome and Capsid (svg_diagram)</text>
<text x="30" y="58" font-size="13" font-weight="bold" fill="#1f4e79">Packaged recombinant genome (single-stranded DNA, up to about 4.7 kb including ITRs)</text>
<rect x="30" y="72" width="70" height="44" fill="#cfd8dc" stroke="#546e7a" />
<text x="65" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">5' ITR</text>
<text x="65" y="108" text-anchor="middle" font-size="10" fill="#333333">145 nt</text>
<rect x="100" y="72" width="120" height="44" fill="#bbdefb" stroke="#1565c0" />
<text x="160" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Promoter</text>
<text x="160" y="108" text-anchor="middle" font-size="10" fill="#333333">+ enhancer</text>
<rect x="220" y="72" width="90" height="44" fill="#eceff1" stroke="#546e7a" stroke-dasharray="4,3" />
<text x="265" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Intron</text>
<text x="265" y="108" text-anchor="middle" font-size="10" fill="#333333">(optional)</text>
<rect x="310" y="72" width="240" height="44" fill="#c8e6c9" stroke="#2e7d32" />
<text x="430" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Transgene coding sequence</text>
<text x="430" y="108" text-anchor="middle" font-size="10" fill="#333333">codon-optimized, low CpG</text>
<rect x="550" y="72" width="100" height="44" fill="#ffe0b2" stroke="#e65100" />
<text x="600" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">PolyA</text>
<text x="600" y="108" text-anchor="middle" font-size="10" fill="#333333">signal</text>
<rect x="650" y="72" width="70" height="44" fill="#cfd8dc" stroke="#546e7a" />
<text x="685" y="92" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3' ITR</text>
<text x="685" y="108" text-anchor="middle" font-size="10" fill="#333333">145 nt</text>
<line x1="100" y1="132" x2="650" y2="132" stroke="#444444" stroke-width="1.5" />
<line x1="100" y1="126" x2="100" y2="138" stroke="#444444" stroke-width="1.5" />
<line x1="650" y1="126" x2="650" y2="138" stroke="#444444" stroke-width="1.5" />
<text x="375" y="154" text-anchor="middle" font-size="11" fill="#222222">Regulatory elements plus coding sequence must fit in about 4.4 kb (4.7 kb minus two ITRs)</text>
<polygon points="130,200 177.6,227.5 177.6,282.5 130,310 82.4,282.5 82.4,227.5" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="130" cy="255" r="26" fill="#fff8e1" stroke="#8d6e00" />
<path d="M112 255 q9 -16 18 0 t18 0" fill="none" stroke="#8d6e00" stroke-width="2" />
<text x="130" y="332" text-anchor="middle" font-size="11" fill="#222222">Capsid with packaged genome</text>
<text x="230" y="214" font-size="12" fill="#222222">Non-enveloped, about 25 nm, T=1 icosahedral capsid of 60 VP subunits</text>
<text x="230" y="237" font-size="12" fill="#222222">VP1 : VP2 : VP3 is roughly 1 : 1 : 10 (one cap gene, alternative start sites)</text>
<text x="230" y="260" font-size="12" fill="#222222">ssAAV needs second-strand synthesis; scAAV packages a self-complementary</text>
<text x="230" y="283" font-size="12" fill="#222222">dimer, so it expresses faster but holds only about 2.2 kb of sequence</text>
<text x="230" y="306" font-size="12" fill="#222222">Rep and Cap are supplied in trans during production and are not packaged</text>
</svg>

#### Packaging Capacity

The packaging limit is about 4.7 kb of single-stranded DNA. The usable coding capacity is the limit minus the ITRs and regulatory elements:

$$L_{\text{coding}} \approx L_{\text{pack}} - 2L_{\text{ITR}} - L_{\text{promoter}} - L_{\text{polyA}}$$

**Example**

With a 0.6 kb promoter and a 0.25 kb polyadenylation signal:

$$L_{\text{coding}} \approx 4.7 - 0.29 - 0.6 - 0.25 \approx 3.5\ \text{kb}$$

Cargo above the limit is sometimes packaged as truncated or fragmented genomes, which lowers potency and adds impurities. Strategies for larger genes include compact promoters and polyA signals, truncated or "mini" transgenes (for example micro-dystrophin), and **dual-vector systems**:

- **Trans-splicing:** two vectors carry the 5' and 3' halves of the gene, joined by ITR-mediated concatemerization and splicing.
- **Overlapping:** the halves share a homologous region that mediates recombination.
- **Hybrid:** combines both mechanisms.
- **Protein trans-splicing with split inteins:** the two halves are expressed as separate polypeptides and joined at the protein level. This is used for large proteins such as Cas9-based editors.

Dual-vector approaches generally give lower reconstitution efficiency than a single vector and need higher total doses. Efficiency varies by gene and tissue.

#### Serotypes and Tropism

Serotype is determined by the capsid. Natural serotypes and isolates differ in receptor use and tissue tropism. AAV receptor (AAVR, KIAA0319L) is a broadly used entry factor, and different serotypes also bind distinct glycans, for example heparan sulfate (AAV2), terminal galactose (AAV9), and α2,3-linked sialic acid (AAV5).

| Capsid | Commonly reported tropism (varies by species, route, and dose) |
| --- | --- |
| AAV1 | Skeletal muscle, CNS neurons |
| AAV2 | Retina, CNS (local injection), liver (modest) |
| AAV5 | Airway, retina, CNS, liver |
| AAV6 | Muscle, heart, airway; widely used with HSCs and T cells ex vivo |
| AAV8 | Liver (strong in mice) |
| AAV9 | Heart, muscle, liver, CNS (crosses the blood-brain barrier in neonates and young animals) |
| AAVrh10 | CNS |
| AAVrh74 | Skeletal and cardiac muscle |
| AAV-DJ | Engineered chimera, strong in vitro and liver transduction |
| AAV-PHP.eB | Engineered; strong CNS transduction in some mouse strains, with poor translation to primates |

#### Transduction Pathway

```mermaid
flowchart LR
    A["Attachment to glycan and AAVR"] --> B["Endocytosis"]
    B --> C["Endosomal trafficking"]
    C --> D["Endosomal escape via VP1 PLA2 domain"]
    D --> E["Nuclear pore entry"]
    E --> F["Capsid uncoating"]
    F --> G["Second-strand synthesis or strand annealing"]
    G --> H["Circularization and concatemer formation"]
    H --> I["Episomal expression"]
```

Second-strand synthesis of single-stranded AAV (ssAAV) is often rate-limiting and delays onset of expression. Self-complementary AAV (scAAV) bypasses it by packaging two copies of the cassette as a hairpin dimer, giving faster and higher expression at the cost of half the capacity. In post-mitotic tissues (neurons, muscle, retina, liver in adults) episomal genomes can persist for years [observed in clinical and animal follow-up; duration varies by tissue and patient]. In dividing cells, episomes are diluted. This matters for treating infants whose livers are still growing.

#### Production

| Platform | Description | Notes |
| --- | --- | --- |
| HEK293 triple transfection | Three plasmids (ITR-cassette, Rep/Cap, helper genes from adenovirus) transfected into HEK293 cells (which supply E1) | Most widely used. Flexible but plasmid-intensive, with variable empty-capsid fractions |
| Producer cell lines | Stable lines with Rep/Cap and helper elements, induced with a trigger | Better scalability and consistency; development effort is high |
| Baculovirus/Sf9 | Recombinant baculoviruses provide Rep/Cap and the cassette in insect cells | Highly scalable; potency of product can differ and needs characterization |
| HSV-based systems | Recombinant herpes helper viruses | Used by some manufacturers; requires removal of helper |

Downstream processing usually includes lysis, nuclease treatment (for example Benzonase), clarification, tangential-flow filtration, affinity chromatography (serotype-specific ligands), anion-exchange chromatography for separating full from empty capsids, and formulation with a stabilizing surfactant.

#### Immunogenicity and Safety

- **Pre-existing neutralizing antibodies (NAbs):** a large fraction of people have antibodies from natural AAV exposure, with reported prevalence ranging widely (roughly 20% to 70%) depending on serotype, assay, age, and region. NAbs can block transduction, so most in vivo trials screen and exclude patients above a titer threshold.
- **Innate responses:** capsid and genome can activate TLR9, TLR2, and complement pathways. Complement activation has been linked to thrombotic microangiopathy (TMA) at high systemic doses.
- **Adaptive responses:** capsid-specific CD8+ T cells can eliminate transduced hepatocytes, which appears as rising transaminases and loss of transgene expression. Transgene-specific immunity can arise in patients who lack the native protein (for example certain dystrophin mutations).
- **Dose-related toxicity:** high systemic doses (on the order of $10^{14}$ vg/kg) have been associated with acute liver injury or failure, myocarditis, TMA, and in some trials deaths. Intrathecal and high-dose CNS delivery have been associated with dorsal root ganglion toxicity in animal studies and some clinical observations.
- **Genotoxicity:** rAAV integration into the genome is infrequent but detectable. Some mouse studies reported hepatocellular tumors after neonatal AAV exposure, with strong dependence on vector design. Clinical relevance remains under investigation, and long-term follow-up is required.
- **Redosing:** NAbs generated after a first dose generally prevent redosing with the same capsid. Strategies under study include capsid switching, IgG-cleaving enzymes, plasmapheresis, and immunosuppression.

Behavior varies by capsid, dose, route, species, and patient factors, so preclinical findings do not always transfer to humans.

**Example**

A worked weight-based dose calculation (illustrative figures similar in scale to an approved systemic AAV9 product):

$$N_{\text{total}} = d \times m = (1.1\times10^{14}\ \text{vg/kg}) \times 8\ \text{kg} = 8.8\times10^{14}\ \text{vg}$$



$$V = \frac{N_{\text{total}}}{T} = \frac{8.8\times10^{14}\ \text{vg}}{2.0\times10^{13}\ \text{vg/mL}} = 44\ \text{mL}$$

Here $d$ is dose per kg, $m$ is body weight, $T$ is the vector concentration, and $V$ is the infusion volume. This is a teaching calculation, not dosing guidance.

### Lentiviral Vectors

#### Biology

Lentiviruses (genus *Lentivirus*, family *Retroviridae*) have enveloped virions of about 100 to 120 nm with a diploid positive-strand RNA genome. After entry, reverse transcriptase makes double-stranded DNA, which forms a pre-integration complex and enters the nucleus of **both dividing and non-dividing cells**, assisted by a central DNA flap (cPPT). Integrase inserts the provirus into the host genome. Integration preferentially occurs in actively transcribed gene bodies, partly directed by the host protein LEDGF/p75.

Most clinical vectors derive from HIV-1, with the envelope typically replaced by the **vesicular stomatitis virus G glycoprotein (VSV-G)**. VSV-G pseudotyping broadens tropism (via LDL receptor family members) and allows concentration by ultracentrifugation or chromatography.

#### Vector Generations and Safety Features

| Generation | Plasmid system | Safety features |
| --- | --- | --- |
| First | Packaging plasmid with *gag*, *pol*, accessory genes (*vif*, *vpr*, *vpu*, *nef*), *tat*, *rev*; separate envelope and transfer plasmids | Replication-incompetent but retains many HIV genes |
| Second | Accessory genes deleted; *tat* retained | Fewer HIV proteins |
| Third | *Tat* removed; *rev* on its own plasmid; heterologous promoter drives transfer-vector transcription (four plasmids total: transfer, *gag-pol*, *rev*, envelope) | Lower risk of recombination to a replication-competent virus |
| SIN | Deletion in the U3 region of the 3' LTR, copied to the 5' LTR after reverse transcription | Both LTRs transcriptionally inactive after integration, which reduces promoter-driven activation of neighboring genes |

Additional cassette elements include the cPPT, a Rev-response element, and sometimes the woodchuck hepatitis virus post-transcriptional regulatory element (WPRE) to boost expression.

#### Capacity and Integration

The practical insert size is about 8 kb, but titer typically falls as insert size increases. Integrated vectors are inherited by daughter cells, which suits ex vivo HSC and T cell therapies where the product must persist through proliferation and differentiation.

**Insertional genotoxicity** is the main safety concern. Integration near proto-oncogenes can activate them through enhancer insertion, promoter insertion, or aberrant splicing. Hematologic malignancies have been reported after some lentiviral HSC therapies, and regulators require long-term monitoring.

Integration-defective lentiviral vectors (IDLVs) carry a mutated integrase and persist as episomes, giving transient expression in non-dividing cells. They are used in some vaccine and editing-delivery contexts.

#### Titer, MOI, and Transduction Statistics

For a population of cells exposed at average MOI $m$, an idealized Poisson model gives the fraction of cells receiving $k$ vectors:

$$P(k) = \frac{e^{-m}m^{k}}{k!}$$

The fraction receiving at least one vector is $1 - e^{-m}$, and the average copy number among transduced cells is $m/(1-e^{-m})$. This model assumes homogeneous cells and vector particles. Real cultures show heterogeneity, so observed values deviate.

**Example**

```python
import math

def poisson_summary(moi):
    p0 = math.exp(-moi)
    p_ge1 = 1 - p0
    p_ge2 = 1 - p0 * (1 + moi)
    mean_per_transduced = moi / p_ge1
    return p_ge1, p_ge2, mean_per_transduced

print(f"{'MOI':>4}{'P(>=1)':>10}{'P(>=2)':>10}{'Mean/transduced':>18}")
for moi in (1, 2, 3, 5):
    p1, p2, mean = poisson_summary(moi)
    print(f"{moi:>4}{p1:>10.2%}{p2:>10.2%}{mean:>18.2f}")
```

**Output**

```plaintext
 MOI    P(>=1)    P(>=2)   Mean/transduced
   1    63.21%    26.42%              1.58
   2    86.47%    59.40%              2.31
   3    95.02%    80.09%              3.16
   5    99.33%    95.96%              5.03
```

Raising MOI increases the fraction transduced with diminishing returns, while the fraction carrying multiple integrations (and therefore the genotoxic risk per cell) rises quickly. Developers therefore balance transduction efficiency against average vector copy number.

A volume calculation follows from the definition of MOI. For $10^{6}$ cells at MOI 5 with a functional titer of $10^{8}$ TU/mL:

$$V = \frac{m \times N_{\text{cells}}}{T} = \frac{5\times10^{6}}{10^{8}\ \text{TU/mL}} = 0.05\ \text{mL} = 50\ \mu\text{L}$$

Functional titers measured on a reference cell line may not predict transduction in primary cells, so titer is usually confirmed on the actual target cell type.

#### Clinical Applications

- **Hemoglobinopathies:** autologous HSCs transduced with a vector expressing a β-globin variant (betibeglogene autotemcel for β-thalassemia; lovotibeglogene autotemcel for sickle cell disease).
- **Neurometabolic and immune disease:** autologous HSCs for cerebral adrenoleukodystrophy (elivaldogene autotemcel) and metachromatic leukodystrophy (atidarsagene autotemcel).
- **CAR-T therapy:** lentiviral vectors encoding CARs against CD19 (tisagenlecleucel, lisocabtagene maraleucel) and BCMA (idecabtagene vicleucel, ciltacabtagene autoleucel). Regulators required labeling about secondary T cell malignancies for autologous CAR-T products.

### Gamma-Retroviral Vectors

Gamma-retroviral vectors derive from murine leukemia virus (MLV). They carry about 8 kb and **require cell division** for nuclear entry because they lack a nuclear import mechanism, which suits proliferating cells such as activated T cells. Integration favors transcription start sites and promoter and enhancer regions, directed by the BET family of proteins, which raises insertional risk relative to lentiviral integration profiles.

Early gamma-retroviral HSC trials for X-linked severe combined immunodeficiency (X-SCID) cured many patients but caused T cell leukemia in several, due to activation of the *LMO2* proto-oncogene by the vector's LTR enhancer. Similar events occurred in other early trials. These findings drove the development of SIN designs, cellular promoters, and lentiviral platforms. Gamma-retroviral vectors remain in use for some CAR-T products (axicabtagene ciloleucel, brexucabtagene autoleucel), an ADA-SCID HSC therapy (Strimvelis, Europe), and a gene-corrected epidermal sheet therapy for recessive dystrophic epidermolysis bullosa (prademagene zamikeracel).

### Adenoviral Vectors

Human adenovirus (family *Adenoviridae*) has a non-enveloped icosahedral capsid and a linear double-stranded DNA genome of about 36 kb. Adenoviral genomes remain episomal in the nucleus and the vectors transduce dividing and non-dividing cells efficiently.

| Type | Genome | Capacity | Properties |
| --- | --- | --- | --- |
| First-generation | E1 (and often E3) deleted | About 8 kb | Produced in E1-complementing cells (HEK293); residual viral gene expression drives strong immune responses |
| Second-generation | Additional deletions (E2, E4) | Up to about 10 to 12 kb | Reduced viral gene expression; moderate improvement |
| Helper-dependent ("gutless") | All viral coding genes removed; retains ITRs and packaging signal | Up to about 36 kb | Needs a helper virus for production; lower immunogenicity and longer expression; helper contamination must be controlled |

**Immunogenicity.** Adenoviral vectors strongly activate innate and adaptive immunity, and pre-existing immunity to common serotypes (such as Ad5) is widespread. In 1999, a systemic high-dose adenoviral vector infusion in a trial for ornithine transcarbamylase deficiency caused a fatal systemic inflammatory response, a landmark event in gene therapy safety. Modern uses mainly involve local administration, vaccines, and oncology.

**Applications.** Nadofaragene firadenovec (intravesical, bladder cancer) is an approved non-replicating adenoviral gene therapy delivering interferon alfa-2b. Recombinant adenovirus-p53 was approved in China in 2003 for head and neck cancer. Adenoviral vectors are widely used as vaccine platforms and in oncolytic virotherapy.

### Herpes Simplex Virus Vectors

Herpes simplex virus type 1 (HSV-1) has a double-stranded DNA genome of about 152 kb and a large capacity for foreign DNA (tens of kb in replication-defective recombinants, and more in amplicon systems). The virus is neurotropic and establishes latency in sensory neurons, which has been exploited for neuronal delivery.

- **Replication-defective HSV vectors:** deletion of immediate-early genes allows production in complementing cells. Cytotoxicity must be minimized.
- **Oncolytic HSV:** replication-competent, attenuated viruses that selectively lyse tumor cells and often encode immune-stimulating transgenes. Talimogene laherparepvec (T-VEC) was approved in 2015 for melanoma.
- **Topical gene therapy:** beremagene geperpavec is a replication-defective HSV-1 vector delivering *COL7A1* topically for dystrophic epidermolysis bullosa (approved in 2023).

### Other Viral and Viral-Derived Platforms

| Platform | Features | Typical use |
| --- | --- | --- |
| Baculovirus | Insect virus; can transduce mammalian cells without replicating; large capacity | Production tool for AAV and recombinant proteins; experimental delivery |
| Sendai virus (RNA) | Cytoplasmic, non-integrating negative-strand RNA virus | Cell reprogramming |
| Vaccinia and poxviruses | Large DNA genomes, cytoplasmic replication | Oncolytic and vaccine vectors |
| Alphavirus replicons | Self-amplifying RNA | Vaccine and gene expression research |
| Foamy virus (spumaviruses) | Integrating, broad tropism, non-pathogenic in humans | Research and preclinical HSC work |
| Engineered virus-like particles (eVLPs) | Retrovirus-derived particles that package protein or RNP cargo instead of a genome | Transient delivery of genome editors |

### Non-Viral Vectors

#### Lipid Nanoparticles

LNPs are the clinically validated non-viral platform for nucleic acids. A typical formulation has four lipid components:

| Component | Role |
| --- | --- |
| Ionizable amino lipid | Complexes negatively charged RNA at acidic pH during formulation; drives endosomal escape after cellular uptake (neutral at physiological pH, protonated in endosomes) |
| Helper phospholipid (for example DSPC) | Structural lipid that supports particle stability |
| Cholesterol | Fills gaps in the lipid shell and aids membrane fusion and stability |
| PEG-lipid | Controls particle size, reduces aggregation, and affects circulation time |

A commonly cited molar ratio for a clinically used mRNA-LNP is roughly 50:10:38.5:1.5 (ionizable lipid : DSPC : cholesterol : PEG-lipid). The ionizable lipid's apparent pKa is typically around 6.2 to 6.7. After intravenous injection, LNPs adsorb apolipoprotein E and are taken up by hepatocytes through LDL-receptor-mediated endocytosis, which explains their strong liver tropism. Typical quality attributes are size of about 60 to 100 nm, polydispersity index below about 0.2, and RNA encapsulation efficiency above roughly 90%.

**Example**

Formulation is often specified by the N/P ratio (moles of ionizable amine nitrogen per mole of RNA phosphate):

$$\frac{N}{P} = \frac{n_{\text{amine}}}{n_{\text{phosphate}}}$$

For 1 mg of mRNA (average nucleotide mass about 340 g/mol), $n_{\text{phosphate}} \approx 2.94\ \mu\text{mol}$. At N/P = 6 with one ionizable amine per lipid, $n_{\text{lipid}} \approx 17.6\ \mu\text{mol}$. For an ionizable lipid with a molecular weight near 710 g/mol, this is about 12.5 mg of lipid per mg of mRNA. The values are illustrative and formulations are optimized empirically.

**Clinical context.** LNP-siRNA (patisiran) was approved in 2018. LNP-mRNA vaccines were deployed worldwide. LNP delivery of CRISPR components for in vivo liver editing (for example targeting *TTR*) has reached late-stage clinical testing, with safety events reported in some programs [Unverified: confirm current status]. A bespoke LNP-delivered adenine base editor for an infant with CPS1 deficiency was reported in 2025.

**Limits.** Tropism is dominated by liver. Extrahepatic delivery is an active research area, including selective organ targeting (SORT) lipids, antibody-conjugated LNPs, and ligand-targeted designs. Expression is transient, which is an advantage for editors and a limitation for protein replacement.

#### Oligonucleotide Conjugates

siRNA conjugated to **N-acetylgalactosamine (GalNAc)** binds the asialoglycoprotein receptor on hepatocytes and enables subcutaneous, liver-targeted silencing without a lipid carrier. Approved examples include givosiran and inclisiran. Conjugates are chemically defined molecules rather than particles, so they are usually classed with oligonucleotide therapeutics, but they solve the same delivery problem.

#### Polymeric and Other Nanocarriers

- **Cationic polymers** (polyethylenimine, chitosan, poly-L-lysine) form polyplexes with DNA or RNA. Efficiency can be high in vitro, but toxicity and poor in vivo performance have limited clinical use.
- **Biodegradable polymers** (PLGA, poly(β-amino ester)s) and **dendrimers** allow tunable release and chemistry.
- **Inorganic nanoparticles** (gold, silica) and **extracellular vesicles** are explored for targeted or tissue-penetrating delivery.

#### Plasmid DNA, Minicircles, and Transposons

- **Plasmid DNA** is simple and inexpensive. Bacterial backbone sequences can trigger silencing and innate immunity. **Minicircles** and closed-linear DNA remove the backbone and often extend expression.
- **DNA transposons** (Sleeping Beauty, piggyBac) mediate cut-and-paste integration when a transposase is co-delivered, often as mRNA. They allow non-viral, stable engineering of T cells and have entered clinical studies for CAR-T. Integration profiles and genotoxicity need assessment like any integrating vector.

#### Physical Delivery

| Method | Use |
| --- | --- |
| Electroporation and nucleofection | Ex vivo delivery of DNA, mRNA, or RNP to T cells, HSCs, and other cells |
| Hydrodynamic injection | Rapid high-volume injection for hepatocyte delivery in rodents (not suited to humans) |
| Gene gun | Particle bombardment for skin, plants, and DNA vaccines |
| Sonoporation and magnetofection | Experimental local delivery enhancement |

Ex vivo editing therapies delivered as electroporated Cas9 RNP (such as the approved CRISPR-Cas9 therapy for sickle cell disease and transfusion-dependent β-thalassemia) show that a gene-modifying product need not use any vector.

### Vector Genome Design

Expression cassette elements determine specificity, strength, and duration of expression.

| Element | Options and considerations |
| --- | --- |
| Promoter | Ubiquitous strong (CMV, CAG, EF1α); cellular promoters for lower silencing risk; tissue-specific (TBG or LP1 for liver, MHCK7 for muscle, hSyn for neurons, GFAP for astrocytes, rhodopsin kinase for photoreceptors). Viral promoters such as CMV can be silenced in vivo over time |
| Enhancer | Increases transcription; must fit within capacity |
| Intron | Can enhance expression; increases size |
| Coding sequence | Codon optimization for expression; reducing CpG dinucleotides can lower TLR9 stimulation [Inference: effect size depends on vector and context] |
| Post-transcriptional element | WPRE improves mRNA stability, with a modified version that removes a partial X-protein open reading frame because of oncogenic concerns |
| PolyA signal | bGH, SV40, or minimal synthetic sequences when space is tight |
| Detargeting elements | miRNA target sites (for example miR-122 for liver, miR-183 for DRG neurons) in the 3' UTR to suppress expression in unwanted cells |
| Regulatory switches | Inducible systems or suicide genes to control expression or eliminate cells |

A conceptual layout for an AAV cassette (not a protocol):

```plaintext
5' ITR
  - enhancer + tissue-specific promoter
  - optional intron
  - codon-optimized transgene (with epitope tag for research only)
  - miRNA target sites (detargeting)
  - polyA signal
3' ITR
```

### Capsid and Envelope Engineering

Natural capsids and envelopes often fail to match therapeutic needs, so they are engineered for tropism, potency, immune evasion, and manufacturability.

- **Directed evolution:** libraries of capsid variants (error-prone PCR, DNA shuffling, peptide insertions) are selected for transduction in vivo or in vitro. Cre-dependent selection in transgenic mice (CREATE) produced AAV-PHP.B and AAV-PHP.eB, whose CNS transduction depends on the mouse receptor LY6A and does not translate to primates.
- **Rational design:** structure-guided mutation of receptor-binding residues, glycan-binding sites, or antibody epitopes.
- **Receptor-targeted capsids:** capsids engineered to bind the human transferrin receptor 1 (TfR1) have shown blood-brain barrier crossing in humanized mouse models [Inference: clinical translation remains to be shown].
- **Machine-learning-guided design:** models trained on large capsid libraries to predict packaging, tropism, and immune escape [Inference: early-stage technique].
- **Envelope engineering for lentiviral vectors:** alternative glycoproteins (for example measles virus H/F fusion, baboon endogenous virus envelope) and targeted envelopes with displayed antibody fragments enable cell-type-specific delivery, including in vivo T cell targeting.
- **Immune-evading designs:** removal of T and B cell epitopes, chemical shielding, and capsid decoys such as empty capsids in the dosing mixture.

### Routes of Administration and Biodistribution

| Route | Examples | Considerations |
| --- | --- | --- |
| Intravenous | Liver, muscle, heart, CNS (neonates) | Systemic exposure and high doses; immune activation; liver burden |
| Intramuscular | Skeletal muscle, vaccine depot | Local; may reach circulation |
| Intrathecal or intracisternal | Spinal cord, CNS, DRG | Lower dose than systemic; DRG exposure risk |
| Intracerebroventricular or intraparenchymal | Focal brain delivery | Surgical; convection-enhanced delivery improves spread |
| Subretinal or intravitreal | Retina | Small volumes; immune privilege of the eye; surgical for subretinal |
| Intratumoral | Oncolytic viruses | Local tumor effects; possible systemic immune response |
| Intravesical or topical | Bladder, skin | Mucosal or epithelial exposure with minimal systemic spread |
| Inhaled | Airway | Mucus and clearance barriers |
| Ex vivo then infusion | HSCs, T cells | Product testing; conditioning needs |

**Biodistribution and shedding studies** measure vector genomes in tissues, blood, and excreta by quantitative PCR (qPCR) or digital droplet PCR (ddPCR), usually normalized per microgram of genomic DNA. Preclinical studies assess potential germline exposure (vector detection in gonadal tissue) and clinical studies monitor shedding in blood, saliva, urine, and stool.

**Vector copy number (VCN)** for integrating vectors is calculated relative to a single-copy reference gene in a diploid genome:

$$\text{VCN} = 2\times\frac{N_{\text{vector}}}{N_{\text{reference}}}$$

**Example**

If ddPCR measures 3,000 vector copies/µL and 2,400 reference-gene (for example *RPP30*) copies/µL:

$$\text{VCN} = 2\times\frac{3000}{2400} = 2.5\ \text{copies per diploid cell}$$

If only 60% of cells carry the vector, the average among transduced cells is about $2.5/0.6 \approx 4.2$ copies. Regulatory guidance has historically recommended keeping average VCN in integrating-vector drug products at or below about five copies per cell. Check current guidance for specific products.

### Immunogenicity and Safety

| Vector | Principal risks | Typical mitigations |
| --- | --- | --- |
| AAV | NAbs blocking transduction; capsid T cell response and hepatotoxicity; complement activation and TMA; DRG toxicity (CNS delivery); rare integration | Serological screening; corticosteroids and other immunosuppression; dose limits; capsid and promoter engineering; monitoring of liver enzymes and platelets |
| Lentiviral and gamma-retroviral | Insertional oncogenesis; replication-competent virus formation; clonal expansion | SIN designs; cellular promoters; lower VCN; replication-competent virus assays; integration-site analysis; long-term follow-up |
| Adenoviral | Severe innate inflammatory response; pre-existing immunity; vector-associated toxicity at high doses | Local delivery; lower doses; helper-dependent vectors; alternative serotypes |
| HSV | Cytotoxicity of replication-defective vectors; reactivation or recombination concerns for replication-competent vectors | Attenuated backbones; deletion of neurovirulence genes; local administration |
| LNP | Infusion reactions; complement activation; liver enzyme elevations; anti-PEG antibodies | Premedication; optimized lipids; dose control |
| Plasmid and transposon | Innate sensing of bacterial DNA; random integration (transposons); electroporation cell toxicity | Minicircles; transposase as mRNA; product testing |

**Genotoxicity assessment** uses integration-site analysis (for example linear amplification-mediated PCR, LAM-PCR, and shearing extension primer tag selection amplification, S-EPTS/LAM-PCR) to identify clonal dominance and proximity to oncogenes. In-vitro immortalization assays can test vector design.

**Long-term follow-up.** Regulators generally require extended post-treatment monitoring for gene therapy products, commonly up to 15 years for integrating vectors and genome-editing products and shorter periods (often around 5 years, extendable depending on risk) for non-integrating vectors such as AAV. Requirements vary by agency and product.

Safety behavior depends strongly on dose, route, patient age and disease state, and manufacturing quality, so observed outcomes in one program may not apply to another.

### Manufacturing and Quality Control

```mermaid
flowchart TD
    A["Cell bank and plasmid or helper virus production"] --> B["Upstream: cell expansion and transfection or infection"]
    B --> C["Harvest and lysis"]
    C --> D["Nuclease treatment and clarification"]
    D --> E["Tangential-flow filtration"]
    E --> F["Affinity or ion-exchange chromatography"]
    F --> G["Empty and full capsid separation for AAV"]
    G --> H["Buffer exchange and formulation"]
    H --> I["Sterile filtration and fill-finish"]
    I --> J["Frozen storage and release testing"]
```

#### Critical Quality Attributes

| Attribute | Typical method | Why it matters |
| --- | --- | --- |
| Genome titer (vg/mL) | ddPCR or qPCR | Defines dose |
| Capsid or particle titer | ELISA, SEC-MALS, analytical ultracentrifugation, mass photometry | Capsid load drives immune response |
| Full, empty, and partial capsid ratio | Analytical ultracentrifugation, charge-detection mass spectrometry, anion-exchange HPLC, cryo-EM | Empty capsids add immune load and no payload |
| Infectious or functional titer | TU/mL by flow cytometry, TCID50 | Potency relevant to cell-based therapies |
| Potency | Cell-based transduction plus transgene expression or activity assay | Links product to biological effect |
| Genome integrity | Long-read sequencing, alkaline gel | Detects truncated or chimeric genomes |
| Process-related impurities | Residual host-cell DNA and protein, residual plasmid, nuclease, serum components | Safety |
| Replication-competent virus | Cell-based assays and PCR | Safety for retroviral, lentiviral, adenoviral, AAV vectors |
| Sterility, endotoxin, mycoplasma, adventitious agents | Compendial and rapid methods | Safety |
| Aggregation | Dynamic light scattering, SEC | Potency and immunogenicity |

Typical post-purification AAV titers fall in the $10^{12}$ to $10^{14}$ vg/mL range, and concentrated lentiviral vectors in the $10^{8}$ to $10^{9}$ TU/mL range, both depending on construct and process [Inference: representative ranges; values vary widely].

### Approved Products

The table lists representative products. Approval status, indications, and labeling change over time and differ by region. Confirm current details with regulators.

| Product (nonproprietary name) | Vector | Payload and target | Route | First major approval |
| --- | --- | --- | --- | --- |
| Luxturna (voretigene neparvovec) | AAV2 | *RPE65* for inherited retinal dystrophy | Subretinal | 2017 (US) |
| Zolgensma (onasemnogene abeparvovec) | AAV9 | *SMN1* for spinal muscular atrophy | Intravenous | 2019 (US) |
| Hemgenix (etranacogene dezaparvovec) | AAV5 | Factor IX Padua for hemophilia B | Intravenous | 2022 (US) |
| Roctavian (valoctocogene roxaparvovec) | AAV5 | Factor VIII for hemophilia A | Intravenous | 2022 (EU), 2023 (US) |
| Elevidys (delandistrogene moxeparvovec) | AAVrh74 | Micro-dystrophin for Duchenne muscular dystrophy | Intravenous | 2023 (US); labeling restricted in 2025 after liver-failure reports [Unverified: confirm current label] |
| Beqvez (fidanacogene elaparvovec) | AAV (rh74 variant) | Factor IX Padua for hemophilia B | Intravenous | 2024 (US); later withdrawn by sponsor [Unverified: confirm] |
| Kebilidi (eladocagene exuparvovec) | AAV2 | *DDC* for AADC deficiency | Intraputaminal | 2024 (US) |
| Zynteglo (betibeglogene autotemcel) | Lentiviral | β-globin in autologous HSCs | Ex vivo, then infusion | 2022 (US) |
| Skysona (elivaldogene autotemcel) | Lentiviral | *ABCD1* for cerebral adrenoleukodystrophy | Ex vivo, then infusion | 2022 (US) |
| Lyfgenia (lovotibeglogene autotemcel) | Lentiviral | Modified β-globin for sickle cell disease | Ex vivo, then infusion | 2023 (US) |
| Lenmeldy (atidarsagene autotemcel) | Lentiviral | *ARSA* for metachromatic leukodystrophy | Ex vivo, then infusion | 2024 (US) |
| Kymriah (tisagenlecleucel) | Lentiviral | Anti-CD19 CAR T cells | Ex vivo, then infusion | 2017 (US) |
| Yescarta (axicabtagene ciloleucel) | Gamma-retroviral | Anti-CD19 CAR T cells | Ex vivo, then infusion | 2017 (US) |
| Strimvelis | Gamma-retroviral | *ADA* in autologous HSCs for ADA-SCID | Ex vivo, then infusion | 2016 (EU) |
| Adstiladrin (nadofaragene firadenovec) | Adenoviral (non-replicating) | Interferon alfa-2b for bladder cancer | Intravesical | 2022 (US) |
| Imlygic (talimogene laherparepvec) | HSV-1 (oncolytic) | GM-CSF in melanoma lesions | Intratumoral | 2015 (US) |
| Vyjuvek (beremagene geperpavec) | HSV-1 (non-replicating) | *COL7A1* for dystrophic epidermolysis bullosa | Topical | 2023 (US) |
| Onpattro (patisiran) | LNP | siRNA targeting *TTR* | Intravenous | 2018 (US) |

### Vector Comparison and Selection

#### Viral Vector Properties

| Property | AAV | Lentiviral | Gamma-retroviral | Adenoviral | HSV-1 |
| --- | --- | --- | --- | --- | --- |
| Genome | ssDNA | RNA (reverse transcribed) | RNA (reverse transcribed) | dsDNA | dsDNA |
| Practical capacity | About 4.7 kb (about 2.2 kb for scAAV) | About 8 kb | About 8 kb | About 8 kb (first-generation) to about 36 kb (helper-dependent) | Tens of kb |
| Integration | Mostly episomal | Yes (gene-body preference) | Yes (promoter and TSS preference) | Episomal | Episomal (latent in neurons) |
| Transduces non-dividing cells | Yes | Yes | No | Yes | Yes |
| Typical expression | Long-term in post-mitotic cells | Stable, heritable | Stable, heritable | Transient to medium (longer with helper-dependent) | Transient (or latent) |
| Immunogenicity | Moderate to high at systemic doses | Low in ex vivo use | Low in ex vivo use | High | Moderate to high |
| Main use | In vivo gene replacement | Ex vivo HSC and T cell engineering | Ex vivo T cell and HSC engineering | Vaccines, oncology, local delivery | Neurons, oncolytic, skin |

#### Non-Viral Platform Properties

| Property | LNP (RNA) | Plasmid with electroporation | Transposon system | eVLP |
| --- | --- | --- | --- | --- |
| Cargo | mRNA, siRNA, guide RNA | DNA | DNA plus transposase | Protein or RNP |
| Capacity | Limited by RNA length and stability | Large | Large (tens of kb reported for some systems) | Limited by capsid |
| Integration | No | Rare | Yes | No |
| Expression | Transient | Transient to moderate | Stable | Transient |
| Main use | In vivo liver-directed therapy, vaccines, editing | Ex vivo cell engineering | Ex vivo cell engineering | Editor delivery |

#### Decision Guide

```mermaid
flowchart TD
    S["Define therapeutic goal"] --> Q1{"Ex vivo or in vivo?"}
    Q1 -->|"Ex vivo"| Q2{"Need permanent, heritable change in dividing cells?"}
    Q2 -->|"Yes"| LV["Lentiviral or gamma-retroviral vector, or transposon"]
    Q2 -->|"No, transient is enough"| EP["Electroporated mRNA or RNP"]
    Q1 -->|"In vivo"| Q3{"Liver target and transient expression acceptable?"}
    Q3 -->|"Yes"| LNP["LNP with mRNA, siRNA, or editor"]
    Q3 -->|"No"| Q4{"Cargo under about 4.4 kb?"}
    Q4 -->|"Yes"| AAV["AAV with suitable capsid and promoter"]
    Q4 -->|"No"| Q5{"Can the gene be split or shortened?"}
    Q5 -->|"Yes"| DUAL["Dual AAV or truncated transgene"]
    Q5 -->|"No"| LRG["Helper-dependent adenovirus, HSV, or non-viral large DNA"]
```

### Delivery of Genome Editors

Delivery format shapes the safety and efficiency of genome editing.

- **Plasmid or viral expression:** prolonged editor expression increases the chance of off-target editing and, with immune-visible proteins, of immune responses.
- **AAV:** often used to deliver a donor template for homology-directed repair, and sometimes the editor itself via compact nucleases or split designs. Large editors (base editors, prime editors) usually exceed AAV capacity and are delivered by dual AAV with split inteins.
- **LNP-mRNA and guide RNA:** transient expression with a short exposure window, effective for liver targets.
- **RNP electroporation:** short-lived editing in ex vivo cells and the basis of an approved ex vivo editing therapy.
- **eVLPs:** package editor RNPs for transient delivery to cells in culture and in some in vivo targets.

A typical combined strategy for HSC editing is Cas9 RNP electroporation followed by AAV6-delivered donor template, which separates the short-lived nuclease from the template.

### Emerging Directions

- **Targeted in vivo CAR-T generation:** delivering CAR genes to T cells inside the body using receptor-targeted lentiviral vectors or targeted LNP-mRNA. Early clinical results are being reported [Unverified: confirm current status].
- **Next-generation capsids:** receptor-guided and AI-designed capsids aimed at improved CNS delivery, muscle selectivity, and liver detargeting.
- **Redosing and immune management:** IgG-cleaving enzymes, empty-capsid decoys, and transient immunomodulation.
- **Self-amplifying and circular RNA:** longer-lasting expression from lower doses.
- **Extrahepatic LNPs:** SORT lipids, antibody-conjugated LNPs, and optimized ionizable lipids for lung, spleen, and other tissues.
- **Endogenous capsid-like delivery systems:** engineered proteins such as Arc- and PEG10-based capsids are explored as non-viral delivery particles [Inference: preclinical stage].
- **Large-cargo integration:** programmable recombinases and integrases combined with editing to insert full-length genes at defined sites, which reduces dependence on viral capacity limits.
- **Allogeneic and off-the-shelf cell products:** edited donor cells with reduced immunogenicity, enabled by non-viral or viral engineering.

### Troubleshooting

| Symptom | Likely causes | Suggested actions |
| --- | --- | --- |
| Low AAV yield | Suboptimal plasmid ratios; poor transfection; cell health | Optimize plasmid ratio, transfection reagent, harvest time, and cell density |
| High empty-capsid fraction | Inefficient packaging; process conditions | Optimize production parameters; add polishing steps such as anion-exchange chromatography |
| Truncated genomes | Cargo near or above capacity; ITR instability | Reduce cassette size; verify ITR integrity; sequence the packaged genomes |
| Low lentiviral titer | Large insert; toxic transgene; poor packaging cell health | Reduce insert size; use inducible packaging; optimize transfection and harvest timing |
| Poor ex vivo transduction | Low receptor expression; cell state; inhibitors in medium | Pre-activate cells; use transduction enhancers; confirm titer on target cells |
| Transgene silencing | Viral promoter silencing; integration into repressive chromatin | Use cellular promoters or insulators; test alternative cassettes |
| Off-target liver expression after IV AAV | Natural liver tropism | Use detargeting miRNA sites, liver-detargeted capsids, or tissue-specific promoters |
| Loss of expression with rising transaminases | Capsid-specific T cell response | Clinical immunosuppression as protocol-defined; monitoring |
| Failure in NAb-positive patients | Pre-existing neutralizing antibodies | Serological screening; alternative capsid; investigational IgG cleavage |
| Weak LNP-mediated expression | Poor encapsulation; wrong lipid ratios; mRNA integrity | Check encapsulation efficiency, particle size, and RNA quality; retune lipids and N/P ratio |

**Conclusion**

Gene therapy vectors translate the biology of viruses and the chemistry of nanoparticles into delivery systems for therapeutic nucleic acids. AAV has become the standard for in vivo gene replacement in post-mitotic tissues, but is limited by small capacity, immunity, and dose-dependent toxicity. Lentiviral and gamma-retroviral vectors enable stable engineering of cells ex vivo, with insertional genotoxicity as the defining risk. Adenoviral and HSV vectors provide large cargo capacity and local or oncolytic utility. LNPs and other non-viral systems deliver transient RNA payloads, now supporting both RNA therapeutics and in vivo genome editing. Vector choice is an optimization across cargo size, tissue target, expression duration, safety, and manufacturability, and ongoing work in capsid and envelope engineering, immune management, and extrahepatic delivery aims to widen the range of treatable diseases.

**Related Topics**

- AAV capsid structure, receptors, and directed evolution
- Lentiviral packaging systems and HSC gene therapy conditioning regimens
- CAR-T cell engineering and manufacturing
- Lipid nanoparticle chemistry and ionizable lipid design
- mRNA therapeutics and siRNA chemistry
- Innate and adaptive immune responses to gene therapy vectors
- Insertional mutagenesis and integration-site analysis
- Genome editing delivery formats (RNP, mRNA, AAV donor templates)
- Gene therapy regulation, long-term follow-up, and CMC requirements
- Oncolytic virotherapy
- Transposon systems and programmable recombinases