## Levels of Gene Regulation


Gene regulation is the set of mechanisms that determine whether, when, where, and how much of a gene's product is made. Every cell in a multicellular organism carries essentially the same genome, yet a neuron, a hepatocyte, and a lymphocyte express very different gene sets. Even in a single bacterium, gene expression changes within minutes in response to nutrients, temperature, or stress. Control is exerted at multiple, sequential levels between DNA and a functional gene product: genome content and chromatin state, transcription initiation and elongation, RNA processing and decay, RNA export and localization, translation, and protein modification and turnover. This reference organizes these levels, explains the molecular logic at each, compares prokaryotes and eukaryotes, presents quantitative models, and summarizes experimental methods and common pitfalls.

---

### Overview

**Key Points**

- Expression of a gene can be regulated at every step of the pathway from DNA to active protein. The steps are **genomic (DNA-level)**, **chromatin and epigenetic**, **transcriptional**, **post-transcriptional (RNA-level)**, **translational**, and **post-translational**.
- **Transcription initiation** is the most common and most energetically economical control point, because it prevents the cell from making unneeded RNA and protein. Later levels provide speed, precision, and additional layers of integration.
- Regulation is implemented by **cis-regulatory elements** (DNA or RNA sequences on the same molecule, such as promoters, operators, enhancers, and UTR elements) and **trans-acting factors** (diffusible molecules such as transcription factors, regulatory RNAs, and RNA-binding proteins).
- **Prokaryotes** rely predominantly on transcriptional control, organized in operons, with additional control by attenuation, riboswitches, small RNAs, and translational mechanisms. **Eukaryotes** add chromatin structure, extensive RNA processing, nuclear export, and elaborate post-transcriptional and post-translational layers.
- Control levels interact. For example, histone modifications alter transcription factor access, alternative splicing alters the proteins that are translated, and microRNAs alter both mRNA stability and translation.
- Regulation can be **constitutive** (housekeeping genes, roughly constant), **inducible** (activated by a signal), or **repressible** (turned off by a signal). Output can be graded (rheostat-like) or switch-like (bistable).
- The relationship between mRNA and protein levels is only partial. The contribution of each level to protein abundance varies by gene, organism, and condition.

---

### The Central Pathway and Control Points

```mermaid
flowchart TD
    A["Genome: DNA content, rearrangement, amplification"] --> B["Chromatin: nucleosomes, histone marks, DNA methylation, 3D folding"]
    B --> C["Transcription: initiation, elongation, termination"]
    C --> D["RNA processing: capping, splicing, polyadenylation, editing, modification"]
    D --> E["RNA export, localization, stability, decay"]
    E --> F["Translation: initiation, elongation, termination"]
    F --> G["Protein folding, post-translational modification, localization"]
    G --> H["Protein activity, complex assembly, degradation"]
    H -. "feedback" .-> C
```

| Level | Control point | Representative mechanisms | Typical response time |
| --- | --- | --- | --- |
| Genomic | Gene copy number, sequence, arrangement | Gene amplification, programmed DNA rearrangement (V(D)J recombination), phase variation, chromosome diminution | Hours to generations |
| Chromatin and epigenetic | DNA and histone accessibility | DNA methylation, histone modification, chromatin remodeling, histone variants, higher-order folding, X inactivation, imprinting | Minutes to years |
| Transcriptional | Initiation, pausing, elongation, termination | Sigma factors, repressors, activators, enhancers, Mediator, promoter-proximal pausing, attenuation | Minutes |
| Post-transcriptional (RNA processing) | Maturation of RNA | Alternative splicing, alternative polyadenylation, RNA editing, RNA modification (m$^6$A) | Minutes |
| RNA transport and stability | Export, localization, decay | Nuclear export factors, localization signals, AU-rich element decay, nonsense-mediated decay, microRNAs | Minutes to hours |
| Translational | Ribosome recruitment and speed | Initiation factor control, upstream ORFs, riboswitches, sRNAs, IRES elements | Seconds to minutes |
| Post-translational | Protein activity, location, stability | Phosphorylation, ubiquitination, proteolytic activation, allosteric control | Seconds to minutes |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" role="img" aria-labelledby="lvlTitle">
<title id="lvlTitle">Levels of Gene Regulation From DNA to Active Protein (svg_diagram)</title>
<rect x="0" y="0" width="800" height="430" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Levels of Gene Regulation From DNA to Active Protein (svg_diagram)</text>
<rect x="30" y="60" width="150" height="50" rx="6" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="105" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Genome /</text>
<text x="105" y="99" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Chromatin</text>
<rect x="225" y="60" width="150" height="50" rx="6" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="300" y="90" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Transcription</text>
<rect x="420" y="60" width="150" height="50" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="2" />
<text x="495" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. RNA processing</text>
<text x="495" y="99" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">and stability</text>
<rect x="615" y="60" width="150" height="50" rx="6" fill="#cab2d6" stroke="#6a3d9a" stroke-width="2" />
<text x="690" y="90" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">4. Translation</text>
<line x1="180" y1="85" x2="225" y2="85" stroke="#555555" stroke-width="2" />
<line x1="375" y1="85" x2="420" y2="85" stroke="#555555" stroke-width="2" />
<line x1="570" y1="85" x2="615" y2="85" stroke="#555555" stroke-width="2" />
<rect x="615" y="150" width="150" height="50" rx="6" fill="#fb9a99" stroke="#e31a1c" stroke-width="2" />
<text x="690" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">5. Post-translational</text>
<text x="690" y="189" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">control</text>
<line x1="690" y1="110" x2="690" y2="150" stroke="#555555" stroke-width="2" />
<text x="105" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Methylation, histone</text>
<text x="105" y="154" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">marks, remodeling</text>
<text x="300" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Promoters, enhancers,</text>
<text x="300" y="154" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">activators, repressors</text>
<text x="495" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Splicing, editing,</text>
<text x="495" y="154" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">miRNA, decay</text>
<text x="690" y="228" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Phosphorylation, ubiquitin,</text>
<text x="690" y="242" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">cleavage, allostery</text>
<rect x="30" y="270" width="735" height="110" rx="6" fill="#f7f7f7" stroke="#999999" />
<text x="400" y="294" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#222222">Prokaryote vs. eukaryote emphasis</text>
<text x="400" y="318" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Prokaryotes: operons, sigma factors, attenuation, riboswitches, sRNAs; transcription and translation are coupled.</text>
<text x="400" y="340" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Eukaryotes: chromatin, enhancers, RNA processing, nuclear export, miRNAs, extensive protein modification.</text>
<text x="400" y="364" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Control points are layered and interact; feedback loops connect later levels to earlier ones.</text>
<text x="400" y="410" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-style="italic" fill="#555555">Schematic: levels are conceptual and not strictly separable in vivo.</text>
</svg>

---

### Basic Logic of Regulation

#### Cis-regulatory elements and trans-acting factors

| Term | Definition | Examples |
| --- | --- | --- |
| Cis-acting element | A sequence that regulates a gene on the same DNA or RNA molecule. It acts only on its own molecule (or linked region) | Promoter, operator, enhancer, silencer, insulator, 5' UTR uORF, 3' UTR AU-rich element |
| Trans-acting factor | A diffusible product (usually protein or RNA) that can act on any target molecule with the appropriate cis element | Transcription factors, sigma factors, microRNAs, RNA-binding proteins, kinases |

A classic genetic test separates the two. A mutation in a cis element affects only the gene it sits next to (including on the same chromosome in a diploid or merodiploid), whereas a mutation in a trans factor affects all its targets and can be complemented by a wild-type copy elsewhere in the cell.

#### Positive and negative control

- **Negative control.** A repressor binds DNA (or RNA) and reduces expression. Expression is turned on by removing or inactivating the repressor.
- **Positive control.** An activator is required to achieve expression. Without it, the promoter is weak or inactive.
- **Inducible vs. repressible systems.** In an inducible system (such as the *lac* operon), an inducer inactivates a repressor and turns expression on. In a repressible system (such as the *trp* operon), a corepressor activates a repressor and turns expression off.

#### Signal integration

Many promoters and enhancers function as logic gates. For example, the *E. coli lac* operon is expressed at high levels only when lactose is present (relief of LacI repression) and glucose is absent (cAMP-CAP activation), which approximates an AND-type input function. Eukaryotic enhancers combine inputs from many transcription factors, often with cooperative binding.

---

### Level 1: Genome and DNA Content

Although most somatic cells retain the same DNA sequence, regulation can occur through changes to the DNA itself.

| Mechanism | Description | Example |
| --- | --- | --- |
| Gene amplification | Increase in gene copy number to raise dosage | Amplification of dihydrofolate reductase (*DHFR*) under methotrexate selection. Amplification of oncogenes (for example, *MYCN*, *ERBB2*) in cancer. Amplified chorion genes in *Drosophila* follicle cells |
| Programmed DNA rearrangement | Site-specific recombination creates new gene arrangements | V(D)J recombination in B and T lymphocytes (assembly of immunoglobulin and T-cell receptor genes by RAG1/RAG2). Mating-type switching in yeast |
| Class-switch recombination and somatic hypermutation | Activation-induced cytidine deaminase (AID) alters antibody constant region usage and variable region sequence | Antibody maturation |
| Phase variation in bacteria | Reversible DNA inversion or slipped-strand mispairing switches genes on or off | *Salmonella* flagellin H1/H2 switching by the Hin invertase. *Neisseria* pilin antigenic variation |
| Chromatin diminution and genome loss | Programmed elimination of DNA in somatic lineages | Ciliates and some nematodes. Mammalian red blood cells lose the nucleus entirely |
| Transposable elements | Insertions can disrupt or alter regulation | Transposon-mediated variegation, such as the maize *Ac/Ds* system |

**Example: Salmonella flagellar phase variation.** The Hin recombinase inverts a short DNA segment that contains the promoter for the *fljBA* operon. In one orientation the promoter drives expression of the H2 flagellin (*fljB*) and the repressor FljA, which silences the H1 flagellin gene (*fliC*). In the opposite orientation, *fljBA* is off and *fliC* is expressed. The switch occurs at a low frequency (on the order of $10^{-3}$ to $10^{-5}$ per cell per generation, and it varies by condition), which diversifies the population and helps evade the host immune response.

---

### Level 2: Chromatin and Epigenetic Regulation (Eukaryotes)

Eukaryotic DNA is wrapped around histone octamers (two copies each of H2A, H2B, H3, and H4) to form nucleosomes, each containing about 147 bp of DNA. Chromatin structure determines whether regulatory sequences are accessible.

#### Chromatin states

| State | Features | Expression |
| --- | --- | --- |
| Euchromatin | Open, accessible, enriched in histone acetylation and H3K4me3 | Generally permissive for transcription |
| Heterochromatin (constitutive) | Condensed, enriched in H3K9me3 bound by HP1, with DNA methylation | Generally repressed (centromeres, telomeres, repeats) |
| Facultative heterochromatin | Enriched in H3K27me3 deposited by Polycomb repressive complex 2 (PRC2) | Reversibly repressed (developmental genes, inactive X) |

#### Mechanisms

- **DNA methylation.** DNA methyltransferases (DNMT3A/B for de novo and DNMT1 for maintenance) add a methyl group to cytosine, mostly at CpG dinucleotides in mammals. Methylation of CpG islands at promoters is generally associated with stable silencing, whereas gene-body methylation has more complex associations. Methylation is removed passively by dilution during replication or actively through TET enzymes (which oxidize 5-methylcytosine).
- **Histone modification.** Writers (acetyltransferases, methyltransferases), erasers (deacetylases, demethylases), and readers (bromodomains, chromodomains) deposit and interpret marks. Acetylation neutralizes lysine charge and generally promotes accessibility. Methylation effects depend on residue and state (for example, H3K4me3 at active promoters, H3K27me3 for Polycomb repression). These are general associations, not absolute rules.
- **Chromatin remodeling.** ATP-dependent remodeling complexes (SWI/SNF, ISWI, CHD, INO80 families) slide, evict, or restructure nucleosomes.
- **Histone variants.** H2A.Z, H3.3, and CENP-A change nucleosome properties and mark specific genomic regions.
- **Higher-order genome organization.** Chromosomes are organized into topologically associating domains (TADs) and compartments, mediated in part by cohesin and the insulator protein CTCF through loop extrusion. Altering boundaries can rewire enhancer-promoter contacts.
- **Pioneer factors.** Certain transcription factors (for example, FOXA, GATA, OCT4, SOX2) can bind nucleosomal DNA and open chromatin to allow other factors to bind.

#### Heritable epigenetic phenomena

- **X-chromosome inactivation.** In female mammals, one X chromosome is silenced in each cell, initiated by the long noncoding RNA *Xist*, which coats the chromosome in cis and recruits silencing complexes. The pattern is stably propagated through cell division.
- **Genomic imprinting.** A subset of genes is expressed from only one parental allele, dependent on differential DNA methylation established in the germline (for example, *IGF2/H19*).
- **Position-effect variegation.** A gene placed near heterochromatin is silenced stochastically in some cells.
- **Transgenerational inheritance.** Evidence for the inheritance of epigenetic states across generations exists in plants and some animals, but its extent in mammals is debated.

**Example: modeling nucleosome occupancy.** If a promoter site is accessible with probability $p$ (not covered by a nucleosome), and the transcription factor binding is independent and requires accessibility, the fraction of time the site is bound is approximately:

$$f_{\text{bound}} = p \cdot \frac{[TF]}{[TF] + K_d}$$

For $p = 0.2$, $[TF] = 10\ \text{nM}$, and $K_d = 10\ \text{nM}$:

$$f_{\text{bound}} = 0.2 \times \frac{10}{10 + 10} = 0.1$$

Increasing accessibility to $p = 0.8$ (for example, through remodeling) gives $f_{\text{bound}} = 0.4$, a fourfold increase without any change in factor concentration. This is a simplified equilibrium model that ignores competition, cooperativity, and dynamics.

---

### Level 3: Transcriptional Regulation

#### Prokaryotic transcription control

Bacterial genes are often organized in **operons**, clusters of genes transcribed together as a polycistronic mRNA from a single promoter and controlled by a shared operator.

| Mechanism | Description | Example |
| --- | --- | --- |
| Alternative sigma factors | Different $\sigma$ factors direct RNA polymerase to distinct promoter classes | $\sigma^{70}$ (housekeeping), $\sigma^{S}$ (stationary phase and general stress), $\sigma^{32}$ (heat shock), $\sigma^{54}$ (nitrogen, requires an enhancer-binding protein with ATPase activity) |
| Repressors | Bind operators to block RNA polymerase binding or progression | LacI (*lac* operon), TrpR (*trp* operon), $\lambda$ cI repressor |
| Activators | Help recruit RNA polymerase or promote open complex formation | CAP-cAMP, AraC with arabinose, $\lambda$ cI at P$_{RM}$ |
| Antitermination | Proteins allow RNA polymerase to read through terminators | $\lambda$ N and Q proteins |
| Attenuation | A leader region couples translation of a short peptide to transcription termination | *trp* operon leader |
| Two-component systems | A sensor histidine kinase phosphorylates a response regulator that acts on DNA | EnvZ-OmpR, NtrB-NtrC |
| Global regulators and alarmones | Broad effects on many promoters | cAMP-CAP (catabolite repression), (p)ppGpp in the stringent response |
| DNA supercoiling and nucleoid-associated proteins | Modulate promoter strength | H-NS silences horizontally acquired genes, Fis, IHF |
| Quorum sensing | Cell-density-dependent signaling controls gene sets | LuxR-type regulators |

**Example: the lac operon.** The operon contains the *lacZ*, *lacY*, and *lacA* genes. The LacI repressor binds the operator and blocks transcription. When allolactose (the natural inducer, formed from lactose by $\beta$-galactosidase) binds LacI, the repressor releases DNA. CAP-cAMP binds upstream of the promoter and activates transcription, but cAMP is high only when glucose is low. The resulting expression states are:

| Glucose | Lactose | LacI state | CAP-cAMP | *lac* expression |
| --- | --- | --- | --- | --- |
| High | Absent | Bound to operator | Low | Off |
| High | Present | Released | Low | Low (basal) |
| Low | Absent | Bound to operator | High | Off |
| Low | Present | Released | High | High |

```mermaid
flowchart TD
    G["Glucose low"] --> CAMP["cAMP rises: CAP-cAMP forms"]
    L["Lactose present"] --> AL["Allolactose binds LacI"]
    AL --> REL["LacI released from operator"]
    CAMP --> ACT["CAP-cAMP activates promoter"]
    REL --> RNAP["RNA polymerase can transcribe"]
    ACT --> RNAP
    RNAP --> OUT["lacZYA expressed"]
```

**Example: tryptophan operon.** The *trp* operon uses two layers of control. At the transcriptional initiation level, tryptophan acts as a corepressor that activates TrpR, which binds the operator. At the elongation level, attenuation uses the coupling of transcription and translation. When tryptophan is abundant, the ribosome translates the leader peptide (which contains tandem Trp codons) quickly and the mRNA forms a terminator hairpin, so transcription stops. When tryptophan is scarce, the ribosome stalls at the Trp codons, an antiterminator hairpin forms, and RNA polymerase continues through the structural genes.

#### Quantitative models of promoter regulation

A thermodynamic model treats the promoter as being in a set of binding states with statistical weights. For simple RNA polymerase recruitment, the probability that RNA polymerase is bound is:

$$p_{\text{bound}} = \frac{\dfrac{[P]}{K_P}}{1 + \dfrac{[P]}{K_P}}$$

where $[P]$ is the free RNA polymerase concentration and $K_P$ is its effective dissociation constant for the promoter. If the transcription rate is proportional to $p_{\text{bound}}$, then a repressor that competes for the site, present at concentration $[R]$ with dissociation constant $K_R$, gives:

$$p_{\text{bound}} = \frac{\dfrac{[P]}{K_P}}{1 + \dfrac{[P]}{K_P} + \dfrac{[R]}{K_R}}$$

The **fold-change** in expression due to the repressor is therefore:

$$\text{fold-change} = \frac{p_{\text{bound}}(R)}{p_{\text{bound}}(0)} = \frac{1 + \dfrac{[P]}{K_P}}{1 + \dfrac{[P]}{K_P} + \dfrac{[R]}{K_R}}$$

**Example.** Take $[P]/K_P = 0.05$ and $[R]/K_R = 5$. Then:

$$\text{fold-change} = \frac{1.05}{1 + 0.05 + 5} = \frac{1.05}{6.05} \approx 0.174$$

This predicts about 17% of the unrepressed expression. In real cells the model is refined with a nonspecific DNA binding background, DNA looping, and multiple operator sites, which can make repression far stronger (for example, *lac* repression of about 100-fold or more with looping). Parameter values here are illustrative.

#### Cooperativity and ultrasensitivity

When multiple factors bind cooperatively, the response curve steepens. The Hill equation gives the fraction of promoters occupied or activated as a function of ligand or factor concentration $x$:

$$\theta = \frac{x^{n}}{K^{n} + x^{n}}$$

where $K$ is the half-maximal concentration and $n$ is the Hill coefficient. With $n = 1$ the response goes from 10% to 90% over an 81-fold change in $x$, whereas with $n = 4$ it goes over only about a 3-fold change ($81^{1/4} = 3$). Steep responses support switch-like decisions, such as the $\lambda$ phage lysis-lysogeny decision.

#### Eukaryotic transcription control

Eukaryotic regulation involves RNA polymerases I, II, and III (II transcribes protein-coding genes and many noncoding RNAs) and a large set of general transcription factors.

| Component | Role |
| --- | --- |
| Core promoter | Contains elements such as the TATA box, initiator (Inr), and downstream promoter element where the pre-initiation complex (PIC) assembles |
| General transcription factors | TFIID (with TBP), TFIIA, TFIIB, TFIIE, TFIIF, TFIIH, which assemble with RNA polymerase II into the PIC |
| Proximal promoter elements | Sequences within a few hundred base pairs of the start site that bind specific transcription factors |
| Enhancers | Distal elements (kilobases to megabases away) that increase transcription in an orientation- and position-independent manner, typically by looping to the promoter |
| Silencers and insulators | Elements that repress or block enhancer action. Insulators such as CTCF sites define regulatory domains |
| Transcription factors (TFs) | DNA-binding domains (for example, zinc fingers, homeodomains, bHLH, bZIP, nuclear receptors) with activation or repression domains |
| Coactivators and corepressors | Mediator complex, histone acetyltransferases (p300/CBP), HDAC-containing complexes, chromatin remodelers |
| Promoter-proximal pausing | After initiation, RNA polymerase II pauses 30-60 nucleotides downstream (stabilized by DSIF and NELF) until P-TEFb phosphorylates the pausing factors and the polymerase. This enables rapid and synchronous activation of many genes |

**Combinatorial control.** A small number of transcription factors (on the order of 1,600 in humans) generate a large number of expression patterns because enhancers integrate signals from multiple factors. Regulatory output depends on factor combinations and relative concentrations.

**Example: the nuclear receptor pathway.** A steroid hormone such as glucocorticoid diffuses across the membrane and binds the cytoplasmic glucocorticoid receptor. Hormone binding releases heat-shock proteins, and the receptor translocates to the nucleus and binds glucocorticoid response elements (GREs), recruiting coactivators and altering chromatin to activate target genes. This illustrates signal-regulated, trans-acting control that links extracellular signals to transcription.

**Example: the lysis-lysogeny decision of phage lambda.** The cI repressor and Cro protein mutually antagonize each other's expression, forming a bistable genetic switch. High cI maintains lysogeny and represses lytic genes, whereas high Cro favors the lytic program. Cooperative binding of cI dimers to adjacent operator sites provides ultrasensitivity, and the system can maintain either state for many generations.

#### Transcriptional bursting and noise

Transcription in single cells often occurs in bursts. A two-state (telegraph) model describes the promoter switching between OFF and ON states with rate constants $k_{\text{on}}$ and $k_{\text{off}}$, producing mRNA at rate $k_{\text{tx}}$ during the ON state and degrading it at rate $\delta$. The fraction of time ON is:

$$f_{\text{ON}} = \frac{k_{\text{on}}}{k_{\text{on}} + k_{\text{off}}}$$

and the mean mRNA copy number is:

$$\langle m\rangle = \frac{k_{\text{tx}}\, f_{\text{ON}}}{\delta}$$

**Example.** For $k_{\text{on}} = 0.1\ \text{min}^{-1}$, $k_{\text{off}} = 0.4\ \text{min}^{-1}$, $k_{\text{tx}} = 10\ \text{min}^{-1}$, and $\delta = 0.05\ \text{min}^{-1}$ (mRNA half-life about 14 minutes):

$$f_{\text{ON}} = \frac{0.1}{0.5} = 0.2, \qquad \langle m\rangle = \frac{10 \times 0.2}{0.05} = 40$$

Regulators can change expression by modulating burst frequency ($k_{\text{on}}$), burst size ($k_{\text{tx}}/k_{\text{off}}$), or both. Burst frequency modulation is commonly reported for enhancer activity, though results vary by gene and system. Values above are illustrative.

---

### Level 4: Post-Transcriptional Regulation

Post-transcriptional regulation encompasses everything from RNA processing to mRNA decay.

#### RNA processing (eukaryotes)

| Process | Mechanism | Regulatory consequence |
| --- | --- | --- |
| 5' capping | Addition of an inverted 7-methylguanosine cap | Protects mRNA, supports export and translation |
| Splicing | Spliceosome removes introns, with splice-site choice influenced by SR proteins, hnRNPs, and sequence elements (exonic and intronic enhancers and silencers) | Alternative splicing produces multiple isoforms from one gene. It is estimated that the large majority of human multi-exon genes undergo alternative splicing |
| Alternative polyadenylation | Choice among multiple polyadenylation sites | Changes 3' UTR length, which alters miRNA binding sites and stability |
| RNA editing | Enzymatic base changes | ADAR enzymes deaminate adenosine to inosine (read as guanosine). APOBEC1 edits C to U in *APOB* mRNA to create a truncated protein in intestine |
| RNA modifications | Chemical marks on mRNA | N$^6$-methyladenosine (m$^6$A), installed by METTL3-METTL14 and read by YTH-domain proteins, affects splicing, stability, and translation |
| 3' end processing | Cleavage and polyadenylation | Poly(A) tail length affects stability and translation |

**Example: alternative splicing of *Drosophila Sxl* and sex determination.** In female flies, Sex-lethal (Sxl) protein is produced and regulates splicing of *transformer* (*tra*) pre-mRNA to give the functional female isoform. In males, no functional Sxl is made, and *tra* is spliced into a nonfunctional form. The Tra protein then directs sex-specific splicing of *doublesex*. This is a regulatory cascade operating at the level of splicing.

**Example: calcitonin and CGRP.** The *CALCA* gene encodes calcitonin in thyroid C cells and calcitonin gene-related peptide (CGRP) in neurons through tissue-specific alternative polyadenylation and splicing, so a single gene produces two different hormones.

**Quantitative note on isoforms.** If a cassette exon is included in a fraction $\psi$ (percent spliced in, PSI) of transcripts, then isoform ratios can be modeled as:

$$\psi = \frac{N_{\text{inc}}}{N_{\text{inc}} + N_{\text{exc}}}$$

where $N_{\text{inc}}$ and $N_{\text{exc}}$ are the numbers of transcripts that include or exclude the exon. For example, 70 inclusion reads and 30 exclusion reads give $\psi = 0.70$. Differential splicing analysis uses count-based statistics that account for read depth and replicate variability.

#### RNA export and localization

Mature mRNAs are packaged as ribonucleoprotein particles and exported through nuclear pore complexes by export receptors (for example, NXF1-NXT1). Export is coupled to processing, so unspliced or aberrant RNAs are often retained and degraded. Some retained introns serve as regulated checkpoints. Localization signals, usually in 3' UTRs, direct mRNAs to specific cytoplasmic sites, such as *oskar* mRNA to the posterior pole of the *Drosophila* oocyte and $\beta$-actin mRNA to the leading edge of migrating cells. In neurons, localized translation supports synaptic plasticity.

#### mRNA stability and decay

Steady-state mRNA level $m$ depends on the balance of synthesis rate $\alpha$ and the first-order decay rate $\delta$:

$$\frac{dm}{dt} = \alpha - \delta\, m \quad\Rightarrow\quad m_{ss} = \frac{\alpha}{\delta}, \qquad t_{1/2} = \frac{\ln 2}{\delta}$$

After a step change in synthesis rate, the new steady state is approached with a time constant $\tau = 1/\delta$, so mRNAs with short half-lives respond faster. The fraction of the approach completed at time $t$ is $1 - e^{-\delta t}$.

**Example.** For an mRNA with a half-life of 30 minutes, $\delta = \ln 2/30 = 0.0231\ \text{min}^{-1}$. If transcription is increased tenfold, the mRNA reaches 50% of the way to the new steady state in 30 minutes and about 94% of the way in 2 hours ($1 - e^{-0.0231 \times 120} = 0.937$). An mRNA with a 6-hour half-life would take much longer to respond, which explains why transient signaling genes (for example, immediate-early genes) typically have unstable mRNAs.

| Decay pathway | Features |
| --- | --- |
| Deadenylation-dependent decay | Poly(A) shortening by the CCR4-NOT and PAN2-PAN3 complexes, followed by decapping (DCP2) and 5' to 3' exonucleolytic degradation (XRN1), or 3' to 5' degradation by the exosome |
| AU-rich element (ARE) mediated decay | ARE-binding proteins (for example, TTP, AUF1, HuR) alter stability of cytokine and proto-oncogene mRNAs. TTP promotes decay, whereas HuR generally stabilizes |
| Nonsense-mediated decay (NMD) | Degrades mRNAs with premature termination codons or certain long 3' UTRs, with UPF1 as a central factor. It also regulates some normal transcripts |
| No-go and non-stop decay | Respond to stalled ribosomes or mRNAs lacking stop codons |
| Endonucleolytic cleavage | Argonaute-mediated cleavage (siRNA, highly complementary miRNA), and others |

#### Regulatory RNAs

| Class | Size | Mechanism |
| --- | --- | --- |
| microRNAs (miRNAs) | ~22 nt | Guide Argonaute proteins in RISC to partially complementary sites (usually in 3' UTRs; seed nucleotides 2-8). They repress translation and promote deadenylation and decay. Over half of human protein-coding genes are estimated to be miRNA targets |
| Small interfering RNAs (siRNAs) | ~21-23 nt | Derived from double-stranded RNA. High complementarity leads to target cleavage by Argonaute 2 |
| PIWI-interacting RNAs (piRNAs) | ~24-31 nt | Silence transposons in the germline through PIWI proteins |
| Long noncoding RNAs (lncRNAs) | >200 nt | Diverse roles: scaffolds, guides for chromatin complexes (*Xist*), decoys, enhancer-associated RNAs. The functional proportion of annotated lncRNAs is still debated |
| Circular RNAs | variable | Can act as miRNA or protein sponges in some cases. The generality of function is under study |
| Bacterial small RNAs (sRNAs) | ~50-300 nt | Often with Hfq, pair with target mRNAs to block or activate translation or alter stability (for example, RyhB, MicF) |
| CRISPR RNAs | ~30-40 nt | Guide Cas proteins in prokaryotic adaptive immunity |

**Bacterial riboswitches.** A riboswitch is a structured element in the 5' UTR of an mRNA that binds a small molecule (for example, thiamine pyrophosphate, S-adenosylmethionine, cobalamin, flavin mononucleotide, and guanine) and changes conformation to control transcription termination or translation initiation. They offer protein-free feedback regulation.

---

### Level 5: Translational Regulation

Translational control adjusts how efficiently an mRNA is decoded. Initiation is usually rate-limiting and is the main control point (see below for key regulators).

| Mechanism | Description | Example |
| --- | --- | --- |
| Global control of initiation | Phosphorylation of eIF2$\alpha$ reduces ternary complex availability, and mTORC1 phosphorylates 4E-BPs to regulate eIF4F assembly | Integrated stress response, nutrient signaling |
| mRNA-specific control | uORFs, 5' UTR structure, IRES elements, RNA-binding proteins, miRNAs | *ATF4* uORF-dependent induction under stress |
| Iron-responsive control | Iron regulatory proteins (IRPs) bind iron-responsive elements (IREs) in mRNAs | Ferritin mRNA has a 5' IRE, so IRP binding under low iron blocks translation. Transferrin receptor mRNA has 3' IREs, so IRP binding stabilizes the mRNA |
| Cytoplasmic polyadenylation | Poly(A) tail extension activates dormant mRNAs | CPEB-controlled maternal mRNAs in oocytes |
| Bacterial mechanisms | Shine-Dalgarno accessibility, RNA thermometers, riboswitches, sRNAs, translational coupling, ribosomal protein autoregulation | *E. coli* ribosomal protein operons |
| Elongation and termination control | Codon usage, ribosome pausing, programmed frameshifting, stop codon readthrough | HIV-1 *gag-pol* frameshifting |

**Example: ferritin and transferrin receptor.** The same trans factor (IRP1/2) regulates two mRNAs in opposite directions by binding the same type of cis element at different positions. In iron-depleted cells, IRP binding to the 5' IRE of ferritin mRNA represses translation (less iron storage) and binding to 3' IREs of transferrin receptor mRNA stabilizes it (more iron uptake). With high iron, IRP loses RNA-binding activity (IRP1 acquires an iron-sulfur cluster, and IRP2 is degraded), so ferritin is produced and transferrin receptor mRNA is destabilized. The position of the cis element determines the outcome.

**Relationship between mRNA and protein.** The steady-state protein level depends on synthesis and degradation rates:

$$P_{ss} = \frac{m \cdot k_{\text{tl}}}{k_{\text{deg}}}$$

where $m$ is mRNA abundance, $k_{\text{tl}}$ is the translation rate per mRNA, and $k_{\text{deg}}$ is the protein degradation or dilution rate. Because each factor varies independently across genes, mRNA abundance explains only part of the variance in protein abundance. Reported correlations between mRNA and protein levels in large-scale studies are often moderate, and the magnitude depends on the system, method, and normalization.

---

### Level 6: Post-Translational Regulation

Even after a protein is synthesized, its activity, location, and lifetime can be controlled.

| Mechanism | Description | Example |
| --- | --- | --- |
| Allosteric regulation | Ligand binding at a site distinct from the active site changes activity | Feedback inhibition of aspartate transcarbamoylase by CTP, glycolytic enzyme PFK-1 regulation |
| Covalent modification | Phosphorylation, acetylation, methylation, glycosylation, lipidation, ubiquitination | Phosphorylation of glycogen phosphorylase and cell-cycle CDKs |
| Proteolytic activation | Cleavage of inactive precursors | Zymogens (trypsinogen), caspases, insulin processing |
| Regulated degradation | Ubiquitin-proteasome system and autophagy | Cyclin degradation by APC/C, p53 turnover through MDM2 |
| Subcellular localization | Regulated nuclear import and export, membrane targeting | NF-$\kappa$B release from I$\kappa$B and nuclear entry, nuclear shuttling of transcription factors |
| Protein-protein interactions and complex assembly | Subunit availability and inhibitors | Regulatory subunits of kinases, I$\kappa$B binding to NF-$\kappa$B |
| Chaperone-mediated regulation | Folding state and stability | Hsp90 clients (steroid receptors, kinases) |

**Example: NF-$\kappa$B activation.** In unstimulated cells, NF-$\kappa$B is held in the cytoplasm by I$\kappa$B proteins. Signals such as TNF activate the IKK kinase complex, which phosphorylates I$\kappa$B. Phosphorylated I$\kappa$B is ubiquitinated and degraded by the proteasome, which frees NF-$\kappa$B to enter the nucleus and activate transcription. NF-$\kappa$B also induces I$\kappa$B$\alpha$ expression, creating a negative feedback loop that can generate oscillations in some cells.

Post-translational control is the fastest regulatory layer because it acts on proteins already present and does not require new synthesis.

---

### Prokaryotes vs. Eukaryotes: Comparison

| Feature | Prokaryotes | Eukaryotes |
| --- | --- | --- |
| Genome organization | Compact, often operons (co-regulated gene clusters) | Larger genomes, mostly monocistronic genes, with extensive noncoding DNA |
| Chromatin | Nucleoid with nucleoid-associated proteins (H-NS, HU, Fis), no histone-based nucleosomes in most bacteria | Nucleosomes, histone modifications, higher-order folding |
| Transcription machinery | One RNA polymerase core with interchangeable $\sigma$ factors | Three nuclear RNA polymerases, general transcription factors, Mediator |
| Regulatory distance | Regulatory sites mostly near the promoter | Enhancers may act over kilobases to megabases |
| Default state | Often permissive. RNA polymerase can access promoters, and regulation is often via repressors | Often repressive due to chromatin, and activation requires opening chromatin and assembling large complexes |
| Compartmentation | Transcription and translation occur simultaneously in the cytoplasm | Transcription and processing occur in the nucleus, with translation in the cytoplasm |
| RNA processing | Minimal (no splicing in most genes; no cap or poly(A) tail for stability) | Capping, splicing, polyadenylation, editing, extensive modification |
| mRNA half-life | Typically minutes | Typically from minutes to many hours |
| Post-transcriptional regulation | sRNAs with Hfq, riboswitches, RNA thermometers, RNase E-dependent decay | miRNAs, RNA-binding proteins, NMD, localization, alternative splicing |
| Regulatory complexity | Typically fewer inputs per promoter | Combinatorial enhancer logic, many inputs |
| Heritable memory | Limited (some methylation systems, bistable switches, phase variation) | DNA methylation, histone marks, Polycomb and Trithorax systems |

---

### Integration, Feedback, and Network Motifs

Gene regulatory networks combine the levels above into circuits with recurring patterns.

| Motif | Structure | Typical function |
| --- | --- | --- |
| Negative autoregulation | A factor represses its own gene | Speeds response time and reduces noise (for example, many bacterial repressors, TetR) |
| Positive autoregulation | A factor activates its own gene | Slows response and can create bistability and memory |
| Feed-forward loop (coherent type 1) | X activates Y, and both X and Y activate Z (AND logic) | Filters out brief input pulses (persistence detector) |
| Feed-forward loop (incoherent type 1) | X activates Z and also activates Y, which represses Z | Pulse generation and response acceleration, fold-change detection |
| Toggle switch | Two mutually repressing genes | Bistability and cell-fate decisions (for example, $\lambda$ cI and Cro; synthetic toggle switch) |
| Negative feedback with delay | Repressor acts after a time lag | Oscillations (circadian clocks, NF-$\kappa$B and p53 dynamics) |
| Cascade | Sequential activation | Temporal ordering of gene expression (for example, sporulation in *Bacillus*, flagellar assembly) |

**Example: negative autoregulation speeds response.** A gene whose repressor binds its own promoter can use a strong promoter to produce a fast rise toward the steady state, because production starts high and is then throttled as repressor accumulates. Compared with an unregulated gene reaching the same steady state, the time to reach half of the steady state can be substantially shorter. The model relies on rapid, tight repressor binding and ignores noise and other regulators.

```mermaid
flowchart LR
    X["Signal X"] -->|activates| Y["Regulator Y"]
    X -->|activates| Z["Target Z"]
    Y -->|activates| Z
    Z --> OUT["Output only if X is sustained (coherent FFL, AND gate)"]
```

---

### Regulation in Development and Cell Identity

- **Cell differentiation.** Lineage-specific transcription factors establish and maintain cell identity. The forced expression of OCT4, SOX2, KLF4, and MYC (Yamanaka factors) can reprogram differentiated cells to induced pluripotent stem cells, which shows that transcription factor networks and chromatin states define identity.
- **Pattern formation.** Morphogen gradients (for example, Bicoid in *Drosophila*, Sonic hedgehog in vertebrates) provide positional information through concentration-dependent activation of target genes with different affinities. *Hox* genes specify segment identity and are arranged along chromosomes in an order that corresponds to their expression domains (colinearity).
- **Epigenetic memory.** Polycomb and Trithorax group proteins maintain repressed or active states of developmental regulators after the initial patterning signal disappears.
- **Hormonal and environmental control.** Hormones, nutrients, and stress signals act through signal transduction pathways that converge on transcription factors, RNA-binding proteins, and translation regulators.
- **Circadian clocks.** Transcription-translation feedback loops with delayed repression, post-translational modification, and regulated degradation produce roughly 24-hour oscillations in gene expression.

---

### Regulation in Disease

| Area | Examples |
| --- | --- |
| Cancer | Oncogene amplification (*MYCN*, *ERBB2*), promoter hypermethylation silencing tumor suppressors (for example, *MLH1*, *CDKN2A*), histone-modifier mutations (EZH2, KMT2D), enhancer hijacking, altered splicing factors (SF3B1), and dysregulated miRNAs |
| Genetic disease | Mutations in cis elements (for example, promoter mutations in $\beta$-globin causing $\beta$-thalassemia), mutations in transcription factors (for example, *FOXP2*, *PAX6*), imprinting disorders (Prader-Willi and Angelman syndromes), and trinucleotide repeat expansions that silence genes (Fragile X syndrome, *FMR1* promoter methylation) |
| Metabolic disease | Dysregulated nuclear receptor signaling (PPARs), altered insulin signaling that affects transcription and translation |
| Infectious disease | Viral hijacking of host transcription or translation, latency in herpesviruses and HIV maintained by chromatin silencing, antigenic variation by regulated gene switching |
| Neurological disease | Rett syndrome (*MECP2*, a methyl-DNA-binding protein), RNA-binding protein mutations in ALS, repeat expansions |

**Example: Fragile X syndrome.** Expansion of a CGG repeat in the 5' UTR of *FMR1* beyond about 200 repeats triggers hypermethylation of the repeat and promoter, silencing transcription and eliminating the FMRP protein. The case shows how a DNA sequence change leads to epigenetic silencing, which alters regulation at the chromatin and transcriptional levels.

---

### Experimental Approaches by Level

| Level | Methods |
| --- | --- |
| Genome | Whole-genome sequencing, copy number analysis, karyotyping, fluorescence in situ hybridization |
| Chromatin accessibility and state | ATAC-seq, DNase-seq, MNase-seq, ChIP-seq for histone marks, CUT&RUN and CUT&Tag, bisulfite sequencing and long-read methylation calling, Hi-C and related 3D genome methods, imaging-based chromatin tracing |
| Transcription factor binding | ChIP-seq, CUT&RUN, SELEX and protein-binding microarrays, electrophoretic mobility shift assay (EMSA), DNase I footprinting |
| Transcription | RNA-seq, single-cell RNA-seq, nascent RNA methods (GRO-seq, PRO-seq, NET-seq), reporter assays (luciferase, GFP), massively parallel reporter assays, CAGE for start sites |
| Functional perturbation | CRISPR knockout, CRISPR interference and activation (dCas9-KRAB, dCas9-VP64), base editing, enhancer deletions, pooled screens |
| RNA processing and stability | Splicing-sensitive RNA-seq, 3' end sequencing, metabolic labeling (4sU), actinomycin D chase experiments, RNA immunoprecipitation, CLIP-seq for RNA-protein interactions |
| Translation | Polysome profiling, ribosome profiling, reporter assays, puromycin labeling, mass-spectrometry-based synthesis measurement |
| Protein level and modification | Western blot, mass spectrometry proteomics and phosphoproteomics, pulse-chase and cycloheximide chase for half-life, immunofluorescence, FRET biosensors |
| Dynamics and noise | Live-cell imaging with MS2/PP7 RNA tagging, single-molecule FISH, flow cytometry, dual-reporter noise measurements |

**Example analysis: estimating mRNA half-life from a transcription-shutoff experiment.** After adding a transcription inhibitor such as actinomycin D, mRNA abundance decays approximately exponentially:

$$m(t) = m_0\, e^{-\delta t}$$

Taking logarithms gives a straight line whose slope is $-\delta$:

$$\ln m(t) = \ln m_0 - \delta t$$

```python
import numpy as np

# Illustrative qPCR data: time (min) and relative mRNA level after transcription shutoff
t = np.array([0, 30, 60, 120, 240], dtype=float)
m = np.array([1.00, 0.72, 0.52, 0.27, 0.07])

# Linear regression on log-transformed data
slope, intercept = np.polyfit(t, np.log(m), 1)
delta = -slope
half_life = np.log(2) / delta

print(f"decay rate = {delta:.4f} per min")
print(f"half-life  = {half_life:.1f} min")
```

**Output**



```
decay rate = 0.0110 per min
half-life  = 63.0 min
```

The output values are approximate and depend on the exact regression. Transcription inhibitors can perturb cell physiology and stress responses and may bias half-life estimates. Metabolic labeling with nucleotide analogs offers an alternative that avoids global transcription blockade, though it has its own limitations.

---

### Common Pitfalls

- Assuming transcription is the only or main level of control. For many genes, post-transcriptional, translational, and post-translational mechanisms contribute substantially, and mRNA level is an imperfect proxy for protein level or activity.
- Treating chromatin marks as deterministic switches. Associations such as H3K4me3 with active promoters and H3K27me3 with repression are general trends, and marks are often consequences as well as causes of transcription. Causality should be tested by perturbation.
- Confusing cis and trans effects. A cis mutation affects only the linked gene, whereas a trans mutation affects all targets, and the distinction is often revealed by complementation or allele-specific analyses.
- Applying prokaryotic concepts directly to eukaryotes (for example, expecting polycistronic operons or the absence of chromatin), or the reverse.
- Assuming that an enhancer always regulates the nearest gene. Enhancers can act over long distances and skip genes, and their targets are often assigned using 3D contact data and perturbation experiments.
- Treating ChIP-seq or ATAC-seq peaks as proof of function. Binding or accessibility does not always translate into regulatory activity, and functional validation is needed.
- Interpreting bulk expression data as describing all cells. Population averages can hide bursting, bimodality, and subpopulations that single-cell methods reveal.
- Overlooking mRNA half-life when interpreting dynamics. Response speed depends on decay rate as well as synthesis rate.
- Using transcription inhibitors for long chase experiments without considering toxicity and indirect effects.
- Ignoring feedback and cross-level interactions when predicting the effect of a perturbation. A change at one level can be buffered or amplified at another (for example, mRNA changes buffered by translation or protein turnover).
- Overstating the function of noncoding RNAs. Many are transcribed at low levels, and functional claims require evidence beyond expression.
- Quoting numerical estimates (such as numbers of transcription factors, alternative splicing frequency, or half-lives) without noting that they vary by annotation, organism, cell type, and method.

---

### Consolidated Summary Table

| Level | Main question answered | Key players | Primary advantage |
| --- | --- | --- | --- |
| Genome | Which DNA is present and in what arrangement? | Recombinases, amplification, transposons | Permanent or heritable change |
| Chromatin | Is the gene accessible? | Histone modifiers, DNA methyltransferases, remodelers, CTCF | Stable, heritable states |
| Transcription | Is the gene transcribed, and how often? | Sigma factors, TFs, enhancers, Mediator, RNA polymerase | Economical and strongly combinatorial |
| RNA processing | Which RNA isoform is made? | Spliceosome, polyadenylation machinery, ADARs | Diversifies products from one gene |
| RNA export and decay | Does the RNA reach the cytoplasm and persist? | Export factors, miRNAs, RNA-binding proteins, exonucleases | Tunes timing and magnitude |
| Translation | How efficiently is mRNA decoded? | eIFs, ribosomes, uORFs, sRNAs, riboswitches | Fast and gene-specific |
| Post-translational | Is the protein active, localized, and stable? | Kinases, ubiquitin ligases, proteases, chaperones | Fastest response, no new synthesis |

---

### Conclusion

Gene expression is controlled at every step between the genome and the active protein. Transcription initiation is the most prominent control point, but chromatin state, RNA processing, mRNA stability, translation, and post-translational modification each add specificity, speed, and robustness. Prokaryotes emphasize rapid transcriptional switching through operons, sigma factors, and RNA-based regulators, whereas eukaryotes add chromatin, enhancer-based combinatorial control, RNA processing, and extensive post-transcriptional layers. These levels are connected through feedback and network motifs that produce switches, oscillators, filters, and memory. Quantitative models of binding, bursting, and decay help explain responses, but real systems require experimental validation at multiple levels. Understanding the hierarchy of control is the framework for analyzing development, physiology, evolution, disease, and the design of synthetic gene circuits.

**Related Topics**

- Operons and the lac and trp systems
- Sigma factors and bacterial transcription control
- Chromatin structure, histone modifications, and remodeling
- DNA methylation, imprinting, and X-chromosome inactivation
- Enhancers, insulators, and 3D genome organization
- Transcription factors and combinatorial control
- Alternative splicing and RNA processing
- microRNAs, siRNAs, and long noncoding RNAs
- Riboswitches and bacterial small RNAs
- mRNA stability, decay, and nonsense-mediated decay
- Translational control and the integrated stress response
- Regulated proteolysis and the ubiquitin-proteasome system
- Gene regulatory network motifs and synthetic biology
- Epigenetic inheritance and cell reprogramming
- Genome-wide methods: ChIP-seq, ATAC-seq, and Hi-C