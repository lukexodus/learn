## Antibiotic Resistance


### Overview

**Antibiotic resistance** is the heritable ability of a bacterial strain to grow in the presence of an antibiotic concentration that inhibits susceptible members of the same species. It is usually measured as an increase in the **minimum inhibitory concentration (MIC)**, the lowest drug concentration that prevents visible growth under standardized conditions. Resistance is an evolutionary outcome of selection acting on genetic variation. That variation arises by mutation and by horizontal gene transfer (HGT), and selection favors any variant that survives drug exposure better than its competitors.

Resistance determinants predate clinical antibiotic use. Antibiotic-producing soil organisms carry self-protection genes, and environmental bacteria carry a large "resistome" of genes with latent resistance potential. Clinical resistance reflects the mobilization, amplification, and selection of these genes, together with new mutations, under the pressure of human, veterinary, and agricultural drug use.

**Key Points**

- Resistance is measured as an MIC change. Tolerance and persistence are different phenomena that allow survival without an MIC change.
- Six biochemical strategies account for most resistance: reduced permeability, efflux, enzymatic inactivation, target modification, target protection, and target bypass or overproduction.
- Genes are acquired by mutation (vertical inheritance) and by HGT (conjugation, transformation, transduction), usually through mobile genetic elements such as plasmids, transposons, and integrons.
- Resistance often carries a fitness cost, but compensatory mutations and co-selection frequently erase that cost, so resistance can persist after drug use stops.
- Behavior varies by organism, drug, strain, and environment, so genotype does not always predict phenotype.

### Terminology and Definitions

| Term | Definition | Typical readout |
| --- | --- | --- |
| Intrinsic resistance | Innate property of a species or genus (for example, an impermeable outer membrane or lack of the target) | Species-wide high MIC |
| Acquired resistance | Gained through mutation or HGT in a normally susceptible species | Strain-specific MIC increase |
| Adaptive resistance | Transient, reversible, induced resistance caused by exposure to a drug or stress, without a stable genetic change | MIC increase that reverts when the stimulus is removed |
| Tolerance | Ability of a whole population to survive transient lethal exposure without an MIC change | Longer time to kill; high MBC/MIC ratio |
| Persistence | Tolerance of a small, phenotypically distinct subpopulation of slow-growing or non-growing cells | Biphasic kill curve; regrown cells have the original MIC |
| Heteroresistance | A clonal population containing a minority subpopulation with markedly higher resistance | Population analysis profile |
| Cross-resistance | One mechanism confers resistance to multiple drugs | Correlated MIC increases |
| Co-resistance | Genes for different drugs are physically linked on one genetic element | Linked resistance phenotypes |
| Collateral sensitivity | Acquiring resistance to one drug increases susceptibility to another | Decreased MIC for the second drug |

**Multidrug resistance categories** (a widely used consensus scheme):

- **MDR (multidrug-resistant):** non-susceptible to at least one agent in three or more antimicrobial categories.
- **XDR (extensively drug-resistant):** non-susceptible to at least one agent in all but two or fewer categories.
- **PDR (pandrug-resistant):** non-susceptible to all agents in all categories.

Tuberculosis uses separate, program-specific definitions (for example, MDR-TB means resistance to at least rifampin and isoniazid).

#### Resistance Versus Tolerance

Resistance changes the concentration needed to inhibit growth. Tolerance changes how long a lethal exposure must last to kill. The **minimum duration for killing** (for example, $MDK_{99}$, the time to kill 99% of the population) quantifies tolerance:

| Property | Resistance | Tolerance |
| --- | --- | --- |
| MIC | Increased | Unchanged |
| $MDK_{99}$ | Unchanged at a given multiple of MIC | Increased |
| Growth during exposure | Occurs above the old MIC | Does not occur |
| MBC/MIC ratio | Generally $\leq 4$ if the drug is bactericidal | Often $\geq 32$ |

#### MIC, Breakpoints, and Cutoffs

- **MIC:** determined by two-fold serial dilution (for example, 0.06, 0.125, 0.25, ..., 128 mg/L).
- **Clinical breakpoint:** an MIC (or zone diameter) threshold that sorts isolates into susceptible, intermediate (or "susceptible, increased exposure"), and resistant categories. Breakpoints incorporate pharmacokinetics/pharmacodynamics (PK/PD), clinical outcome data, and the MIC distribution. They are set by bodies such as CLSI and EUCAST, and the two systems differ in some values and category names.
- **Epidemiological cutoff value (ECV or ECOFF):** the upper edge of the wild-type MIC distribution, which separates isolates with and without acquired resistance mechanisms regardless of clinical outcome.

### Origins of Resistance

```mermaid
flowchart TD
    A["Susceptible bacterial population"] --> B["Genetic variation"]
    B --> B1["De novo mutation: target changes, regulator mutations, porin loss"]
    B --> B2["Gene amplification and duplication"]
    B --> B3["Hypermutator states and SOS-induced mutagenesis"]
    B --> B4["Horizontal gene transfer"]
    B4 --> C1["Conjugation: plasmids and ICEs"]
    B4 --> C2["Transformation: free DNA uptake"]
    B4 --> C3["Transduction: bacteriophages"]
    B1 --> D["Selection by antibiotics, biocides, metals, other stresses"]
    B2 --> D
    B3 --> D
    C1 --> D
    C2 --> D
    C3 --> D
    D --> E["Clonal expansion of resistant lineage"]
    E --> F["Compensatory evolution reduces fitness cost"]
    F --> G["Dissemination: hospitals, community, animals, environment"]
```

#### Intrinsic Resistance and the Environmental Resistome

Intrinsic resistance is a property of the species and does not depend on acquired genes. Examples:

| Organism or group | Intrinsic resistance | Basis |
| --- | --- | --- |
| Gram-negative bacteria | Vancomycin, large glycopeptides | The outer membrane excludes large hydrophilic molecules |
| *Pseudomonas aeruginosa* | Many drug classes | Low outer membrane permeability plus constitutive RND efflux (MexAB-OprM) |
| *Enterococcus* spp. | Cephalosporins | Low-affinity penicillin-binding protein (PBP5) |
| *Klebsiella pneumoniae* | Ampicillin | Chromosomal class A β-lactamase (SHV-1) |
| *Enterobacter cloacae*, *Citrobacter freundii* | Ampicillin, first-generation cephalosporins, cefoxitin | Inducible chromosomal AmpC β-lactamase |
| Obligate and facultative anaerobes | Aminoglycosides | Uptake requires an energized membrane (proton motive force) that anaerobic metabolism does not provide |
| *Stenotrophomonas maltophilia* | Carbapenems | Chromosomal L1 metallo-β-lactamase |
| *Mycoplasma* spp. | β-lactams, glycopeptides | No cell wall |
| *Listeria monocytogenes* | Cephalosporins | Low-affinity PBPs |

Antibiotic producers (for example, *Streptomyces*) protect themselves with resistance genes, and metagenomic studies of ancient permafrost sediments and remote caves have detected resistance gene homologs, which supports the antiquity of resistance. Resistance genes in clinical pathogens often trace to environmental or commensal progenitors. For example, CTX-M extended-spectrum β-lactamase genes derive from chromosomal genes of *Kluyvera* species.

#### Mutation

Spontaneous mutation supplies resistance variants before any drug is present. The Luria–Delbrück fluctuation experiment (1943) showed that mutants arise at random during growth and are not induced by the selective agent. Parallel cultures show a highly skewed ("jackpot") distribution of mutant counts when mutations arise early and expand.

**Types of resistance mutations:**

- **Target-site point mutations:** for example, *gyrA* and *parC* quinolone resistance-determining region (QRDR) substitutions, *rpoB* substitutions (rifampin), *rpsL* (streptomycin), 23S rRNA substitutions (macrolides, linezolid).
- **Regulatory mutations:** loss of repressors that raise efflux or enzyme expression (*marR*, *acrR*, *mexR*, *ampD*) or promoter-up mutations in resistance genes.
- **Permeability mutations:** deletion or inactivation of porins (OmpF, OmpC, OprD, OmpK35/36).
- **Gene amplification:** tandem duplications raise gene dosage (for example, of a β-lactamase or efflux gene). They arise at high frequency and can revert, producing heteroresistance.
- **Mutations in metabolic or transport genes:** for example, loss of fosfomycin uptake transporters (GlpT, UhpT) and loss of nitroreductases for nitrofurantoin.

**Mutation supply.** Genome-wide spontaneous mutation rates in bacteria are on the order of $10^{-3}$ per genome per generation (a widely cited approximate figure). The frequency of resistance to a single drug through a single-step mutation commonly ranges from about $10^{-6}$ to $10^{-10}$ per cell, depending on drug, target, and organism.

**Hypermutators and stress-induced mutagenesis.** Strains with defective mismatch repair (*mutS*, *mutL*) show elevated mutation rates and are enriched in chronic infections such as cystic fibrosis lung infection by *P. aeruginosa*. Antibiotic-induced stress responses (such as the SOS response, which derepresses error-prone polymerases Pol IV and Pol V) can raise mutation rates transiently. How general this is across drugs and species is debated [Unverified as a universal mechanism].

#### Horizontal Gene Transfer

| Mechanism | Process | Resistance relevance |
| --- | --- | --- |
| Conjugation | A relaxase nicks the plasmid origin of transfer (*oriT*); a type IV secretion system moves single-stranded DNA into a recipient cell | Main route for spreading plasmid-borne genes (β-lactamases, *qnr*, *mcr*, aminoglycoside methyltransferases) across species |
| Integrative conjugative elements (ICEs) | Chromosomally integrated elements that excise and transfer by conjugation | Tn916-family elements carry *tet(M)* in Gram-positive bacteria |
| Natural transformation | Competent cells take up free DNA and integrate it through homologous recombination | Generates mosaic *pbp* genes in *Streptococcus pneumoniae* and mosaic *penA* in *Neisseria gonorrhoeae* |
| Transduction | Bacteriophages package host DNA by mistake (generalized) or carry adjacent genes (specialized) | Moves plasmids and genomic islands in *Staphylococcus aureus*; contribution varies by species |
| Membrane vesicles and gene transfer agents | DNA carried in vesicles or phage-like particles | Reported but quantitatively less characterized |

Antibiotic exposure can raise HGT frequencies. DNA-damaging drugs such as fluoroquinolones trigger the SOS response, which increases expression of integron integrases and the induction of some ICEs and prophages, and some antibiotics induce competence in *S. pneumoniae*. The magnitude varies by species and conditions.

#### Mobile Genetic Elements

| Element | Description | Resistance examples |
| --- | --- | --- |
| Conjugative and mobilizable plasmids | Extrachromosomal replicons classified by incompatibility (Inc) group (IncF, IncI, IncN, IncX, IncHI2, IncA/C, IncL/M, IncP) | IncF (*bla*CTX-M-15), IncX3 (*bla*NDM), IncI2 (*mcr-1*), pKpQIL-like (*bla*KPC) |
| Insertion sequences (IS) | Small transposable elements encoding a transposase | ISEcp1 mobilizes *bla*CTX-M and supplies a promoter; ISAba1 upregulates *bla*OXA-23 and *ampC*-like genes; IS26 drives cointegrate formation and gene clustering |
| Transposons | Larger transposable elements, sometimes composite (flanked by IS copies) | Tn4401 (*bla*KPC), Tn1546 (*vanA*), Tn3-family (*bla*TEM-1) |
| Integrons | Site-specific recombination platforms that capture and express gene cassettes | Class 1 integrons (*intI1*, often with *sul1* and *qacE*Δ1) carry arrays of resistance cassettes |
| SCC*mec* | Staphylococcal cassette chromosome carrying *mecA* or *mecC*, with recombinase genes | Methicillin resistance in *S. aureus* |
| Genomic islands | Chromosomal multi-resistance regions | Salmonella genomic island 1 (SGI1); AbaR islands in *Acinetobacter baumannii* |

**Class 1 integron mechanism.** The integrase IntI1 catalyzes recombination between a cassette's *attC* site and the integron's *attI1* site. Cassettes are expressed from a shared promoter (Pc), and cassettes nearest the promoter are generally expressed most strongly. Integrase expression is under SOS (LexA) control, linking DNA damage to cassette rearrangement.

**Plasmid maintenance.** Plasmids persist through partitioning systems, toxin–antitoxin addiction systems, and multimer resolution. Plasmid fitness costs are often reduced by compensatory chromosomal or plasmid mutations.

### Biochemical Mechanisms of Resistance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 480" width="840" height="480" role="img" aria-labelledby="ar-title">
<title id="ar-title">Antibiotic Resistance Mechanisms in a Gram-Negative Cell (svg_diagram)</title>
<rect width="840" height="480" fill="#ffffff" />
<text x="420" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Antibiotic Resistance Mechanisms in a Gram-Negative Cell (svg_diagram)</text>
<rect x="180" y="212" width="480" height="230" fill="#f9fbf6" stroke="#8aa66a" stroke-width="2" />
<rect x="180" y="190" width="480" height="22" fill="#e4e9f5" stroke="#3b5b94" stroke-width="2" />
<rect x="180" y="90" width="480" height="22" fill="#fbe5d6" stroke="#c0612b" stroke-width="2" />
<line x1="180" y1="150" x2="660" y2="150" stroke="#5b7f3a" stroke-width="3" stroke-dasharray="8 4" />
<text x="300" y="105" font-family="Arial, sans-serif" font-size="10" fill="#7a3a12">Outer membrane</text>
<text x="190" y="144" font-family="Arial, sans-serif" font-size="10" fill="#2f4a1c">Peptidoglycan</text>
<text x="590" y="172" font-family="Arial, sans-serif" font-size="10" fill="#444444">Periplasm</text>
<text x="190" y="204" font-family="Arial, sans-serif" font-size="10" fill="#1b2e57">Inner membrane</text>
<text x="190" y="236" font-family="Arial, sans-serif" font-size="10" fill="#2f4a1c">Cytoplasm</text>
<circle cx="265" cy="44" r="6" fill="#d9534f" />
<text x="265" y="34" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#b5483a">Antibiotic</text>
<rect x="242" y="86" width="6" height="30" fill="#c0612b" />
<rect x="282" y="86" width="6" height="30" fill="#c0612b" />
<line x1="265" y1="52" x2="265" y2="82" stroke="#b5483a" stroke-width="2" marker-end="url(#ar-arrow)" />
<line x1="255" y1="92" x2="275" y2="110" stroke="#d9534f" stroke-width="3" />
<line x1="275" y1="92" x2="255" y2="110" stroke="#d9534f" stroke-width="3" />
<rect x="420" y="84" width="24" height="70" fill="#f4c9a8" stroke="#c0612b" stroke-width="2" />
<rect x="416" y="150" width="32" height="44" fill="#e9dfa8" stroke="#a77a1f" stroke-width="2" />
<rect x="404" y="190" width="56" height="34" fill="#c9d7ee" stroke="#3b5b94" stroke-width="2" />
<text x="432" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1b2e57">Pump</text>
<line x1="432" y1="262" x2="432" y2="58" stroke="#b5483a" stroke-width="2.5" stroke-dasharray="5 3" marker-end="url(#ar-arrow)" />
<circle cx="432" cy="48" r="6" fill="#d9534f" />
<circle cx="330" cy="168" r="14" fill="#f1d9a8" stroke="#a77a1f" stroke-width="2" />
<text x="330" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a3f00">βL</text>
<rect x="545" y="186" width="26" height="32" fill="#dfe8f6" stroke="#3b5b94" stroke-width="2" />
<text x="558" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1b2e57">PBP</text>
<ellipse cx="280" cy="300" rx="26" ry="14" fill="#dfe8f6" stroke="#3b5b94" stroke-width="2" />
<text x="280" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1b2e57">30S</text>
<ellipse cx="280" cy="332" rx="36" ry="22" fill="#c9d7ee" stroke="#3b5b94" stroke-width="2" />
<text x="280" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1b2e57">50S</text>
<circle cx="322" cy="334" r="7" fill="#d9534f" />
<text x="322" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" fill="#ffffff">Me</text>
<circle cx="232" cy="392" r="13" fill="#e6d4f0" stroke="#8a3d73" stroke-width="2" />
<text x="232" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" fill="#5a1f4a">RPP</text>
<line x1="238" y1="380" x2="262" y2="350" stroke="#8a3d73" stroke-width="2" />
<path d="M470 310 C 490 280, 510 340, 530 310 S 570 280, 590 310 S 610 340, 630 310" fill="none" stroke="#b5483a" stroke-width="3" />
<circle cx="550" cy="310" r="14" fill="#f1d9a8" stroke="#a77a1f" stroke-width="2" />
<text x="550" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#5a3f00">Gyr</text>
<text x="566" y="298" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#d9534f">*</text>
<circle cx="596" cy="352" r="11" fill="#e6d4f0" stroke="#8a3d73" stroke-width="2" />
<text x="596" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" fill="#5a1f4a">Qnr</text>
<rect x="430" y="392" width="200" height="36" rx="6" fill="#f6e3f0" stroke="#8a3d73" stroke-width="2" />
<text x="530" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#5a1f4a">Replacement enzyme (dfr, mecA)</text>
<rect x="8" y="66" width="164" height="56" fill="#fbe5d6" stroke="#c0612b" />
<text x="16" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7a3a12">1 Reduced permeability</text>
<text x="16" y="100" font-family="Arial, sans-serif" font-size="11" fill="#222222">Porin loss or</text>
<text x="16" y="114" font-family="Arial, sans-serif" font-size="11" fill="#222222">downregulation</text>
<line x1="172" y1="94" x2="242" y2="101" stroke="#c0612b" stroke-width="2" />
<rect x="8" y="140" width="164" height="70" fill="#faf0d8" stroke="#a77a1f" />
<text x="16" y="158" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a3f00">3 Drug inactivation</text>
<text x="16" y="174" font-family="Arial, sans-serif" font-size="11" fill="#222222">Beta-lactamases,</text>
<text x="16" y="188" font-family="Arial, sans-serif" font-size="11" fill="#222222">aminoglycoside-modifying</text>
<text x="16" y="202" font-family="Arial, sans-serif" font-size="11" fill="#222222">enzymes, CAT</text>
<line x1="172" y1="170" x2="316" y2="168" stroke="#a77a1f" stroke-width="2" />
<rect x="8" y="290" width="164" height="84" fill="#dfe8f6" stroke="#3b5b94" />
<text x="16" y="308" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b2e57">4 Target alteration</text>
<text x="16" y="324" font-family="Arial, sans-serif" font-size="11" fill="#222222">rRNA methylation (erm,</text>
<text x="16" y="338" font-family="Arial, sans-serif" font-size="11" fill="#222222">cfr), gyrase or rpoB</text>
<text x="16" y="352" font-family="Arial, sans-serif" font-size="11" fill="#222222">mutations, altered PBPs</text>
<line x1="172" y1="332" x2="244" y2="332" stroke="#3b5b94" stroke-width="2" />
<rect x="672" y="56" width="160" height="56" fill="#eef5e6" stroke="#5b7f3a" />
<text x="680" y="74" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2f4a1c">2 Active efflux</text>
<text x="680" y="90" font-family="Arial, sans-serif" font-size="11" fill="#222222">RND, MFS, MATE, SMR</text>
<text x="680" y="104" font-family="Arial, sans-serif" font-size="11" fill="#222222">pumps expel the drug</text>
<line x1="672" y1="80" x2="444" y2="84" stroke="#5b7f3a" stroke-width="2" />
<rect x="672" y="290" width="160" height="76" fill="#f6e3f0" stroke="#8a3d73" />
<text x="680" y="308" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1f4a">5 Target protection</text>
<text x="680" y="324" font-family="Arial, sans-serif" font-size="11" fill="#222222">Qnr, Tet(M), ABC-F</text>
<text x="680" y="338" font-family="Arial, sans-serif" font-size="11" fill="#222222">proteins shield the</text>
<text x="680" y="352" font-family="Arial, sans-serif" font-size="11" fill="#222222">target or dislodge drug</text>
<line x1="672" y1="330" x2="607" y2="346" stroke="#8a3d73" stroke-width="2" />
<rect x="672" y="380" width="160" height="64" fill="#f6e3f0" stroke="#8a3d73" />
<text x="680" y="398" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1f4a">6 Target bypass</text>
<text x="680" y="414" font-family="Arial, sans-serif" font-size="11" fill="#222222">Alternative enzyme or</text>
<text x="680" y="428" font-family="Arial, sans-serif" font-size="11" fill="#222222">target overproduction</text>
<line x1="672" y1="410" x2="630" y2="410" stroke="#8a3d73" stroke-width="2" />
</svg>

#### Reduced Permeability

Hydrophilic drugs such as β-lactams, some fluoroquinolones, and carbapenems cross the Gram-negative outer membrane mainly through water-filled **porins**. Reduced expression, mutation, or replacement of porins decreases influx:

- *E. coli* and *Klebsiella*: loss or altered function of OmpF/OmpC (OmpK35/OmpK36 in *K. pneumoniae*). Combined with an ESBL or AmpC enzyme, this can produce carbapenem resistance.
- *P. aeruginosa*: loss of OprD reduces carbapenem (especially imipenem) uptake.
- Regulatory control: the MarA/SoxS/Rob system lowers *ompF* translation through the small RNA MicF while upregulating efflux.
- Gram-positive bacteria: cell wall thickening and altered envelope charge reduce effective exposure to glycopeptides and daptomycin in some strains.

Permeability changes seldom cause high-level resistance alone. They typically act synergistically with efflux or enzymatic inactivation.

#### Efflux

Efflux pumps export drugs before they reach their targets. Pumps can be drug-specific (for example, Tet(A) for tetracycline) or multidrug (for example, AcrAB-TolC).

| Family | Energy source | Examples | Typical substrates |
| --- | --- | --- | --- |
| RND (resistance-nodulation-division) | Proton motive force | AcrAB-TolC (*E. coli*), MexAB-OprM, MexXY (*P. aeruginosa*), AdeABC (*A. baumannii*) | β-lactams, fluoroquinolones, tetracyclines, macrolides, chloramphenicol, many others |
| MFS (major facilitator superfamily) | Proton motive force | NorA (*S. aureus*), Tet pumps, Mef(A), QepA | Fluoroquinolones, tetracyclines, macrolides |
| SMR (small multidrug resistance) | Proton motive force | EmrE, QacC | Biocides, quaternary ammonium compounds |
| MATE | Na⁺ or H⁺ gradient | NorM, MepA | Fluoroquinolones, aminoglycosides, dyes |
| ABC | ATP hydrolysis | MacAB-TolC | Macrolides |

**Structure of tripartite RND pumps.** An inner-membrane transporter (AcrB, a trimer), a periplasmic adaptor (AcrA), and an outer membrane channel (TolC) form a continuous conduit that exports drugs directly across both membranes.

**Regulation.** Overexpression arises from mutations in local repressors (*acrR*, *mexR*, *nfxB*) or global regulators (*marR*, *soxR*, *ramR*), yielding multidrug phenotypes by a single mutation. Efflux pump inhibitors such as phenylalanine-arginine β-naphthylamide (PAβN) are research tools. No efflux inhibitor is established clinically as an antibacterial adjunct.

The ABC-F protein Msr(A) was historically classed with efflux determinants, but current evidence supports ribosomal protection as its mechanism.

#### Enzymatic Inactivation

**β-Lactamases** hydrolyze the amide bond of the β-lactam ring. The Ambler classification groups them by sequence:

| Ambler class | Active site | Examples | Substrates | Inhibition |
| --- | --- | --- | --- | --- |
| A | Serine | TEM-1, SHV-1 (penicillinases); CTX-M (ESBLs); KPC (carbapenemase) | Penicillins; ESBLs add oxyimino-cephalosporins and aztreonam; KPC also hydrolyzes carbapenems | Clavulanate, sulbactam, tazobactam inhibit most (not KPC); avibactam, relebactam, vaborbactam inhibit KPC |
| B (metallo-β-lactamases) | Zn²⁺ | NDM, VIM, IMP | Nearly all β-lactams including carbapenems; monobactams (aztreonam) are stable | Chelators such as EDTA in vitro; not inhibited by serine-targeting inhibitors |
| C | Serine | Chromosomal AmpC; plasmid CMY, DHA | Penicillins, cephalosporins, cephamycins | Not inhibited by clavulanate; inhibited by avibactam and vaborbactam |
| D | Serine | OXA-48, OXA-23, OXA-24/40, OXA-58, OXA-10 | Variable; OXA-48 hydrolyzes carbapenems but spares extended-spectrum cephalosporins; OXA-23-like enzymes are major carbapenemases in *A. baumannii* | Variable; avibactam inhibits OXA-48 |

**ESBLs** are class A enzymes (TEM, SHV, or CTX-M derivatives) with active-site substitutions that broaden activity to oxyimino-cephalosporins (cefotaxime, ceftriaxone, ceftazidime) and aztreonam. They are inhibited by clavulanate but typically do not hydrolyze cephamycins or carbapenems.

**AmpC induction.** In organisms such as *Enterobacter*, *Citrobacter freundii*, and *P. aeruginosa*, AmpC expression is tied to peptidoglycan recycling:

1. Normal cell wall turnover releases anhydro-MurNAc peptides, which the permease AmpG imports into the cytoplasm.
2. The amidase AmpD normally degrades these fragments, keeping AmpR (a LysR-type regulator) in a repressor state.
3. β-Lactam exposure (strong inducers include cefoxitin, imipenem, and clavulanate) increases accumulation of anhydromuropeptides, which converts AmpR into an activator and raises *ampC* transcription.
4. Loss-of-function mutations in *ampD* cause stable derepression, so AmpC remains overexpressed without an inducer.

**Other inactivating enzymes:**

| Drug class | Enzymes | Reaction |
| --- | --- | --- |
| Aminoglycosides | AAC (acetyltransferases), ANT (nucleotidyltransferases), APH (phosphotransferases) | Covalent modification reduces ribosome binding; plazomicin is stable to many of these |
| Chloramphenicol | Chloramphenicol acetyltransferase (CAT) | Acetylation |
| Macrolides | Esterases (Ere), phosphotransferases (Mph) | Ring hydrolysis or phosphorylation |
| Lincosamides | Nucleotidyltransferases (Lnu) | Adenylylation |
| Streptogramins | Acetyltransferases (Vat), lyase (Vgb) | Acetylation or ring cleavage |
| Tetracyclines | Tet(X) flavin monooxygenase ("destructases") | Oxidative degradation |
| Fosfomycin | FosA (glutathione S-transferase), FosB, FosX | Ring opening |
| Rifamycins | Arr (ADP-ribosyltransferase), glycosyltransferases, monooxygenases | Covalent modification |
| Quinolones | AAC(6')-Ib-cr | Acetylation of ciprofloxacin and norfloxacin |

#### Target Modification

The antibiotic still enters the cell but binds its altered target poorly:

| Drug class | Target alteration | Examples |
| --- | --- | --- |
| β-Lactams | Low-affinity PBPs | PBP2a (*mecA*/*mecC*) in MRSA; mosaic PBP2x/2b/1a in *S. pneumoniae*; mosaic PBP2 (*penA*) in *N. gonorrhoeae* |
| Glycopeptides | Replacement of D-Ala-D-Ala in cell wall precursors | VanA/VanB operons produce D-Ala-D-Lac (about a 1000-fold affinity drop); VanC produces D-Ala-D-Ser (about 7-fold) |
| Fluoroquinolones | Substitutions in the QRDR of *gyrA* and *parC* | *E. coli* GyrA S83L and D87N; ParC S80I |
| Rifamycins | Substitutions in the RNA polymerase β subunit (*rpoB*) | *rpoB* S531L (*E. coli* numbering; S450L in *M. tuberculosis* numbering) |
| Macrolides, lincosamides, streptogramin B (MLS_B) | Dimethylation of A2058 in 23S rRNA by Erm methyltransferases, or point mutations | *erm(A)*, *erm(B)*, *erm(C)* |
| Phenicols, lincosamides, oxazolidinones, pleuromutilins, streptogramin A | C8 methylation of A2503 by Cfr | *cfr* |
| Oxazolidinones | 23S rRNA mutations (for example G2576T), ribosomal protein changes | Linezolid resistance |
| Aminoglycosides | 16S rRNA methylation (G1405 by ArmA and Rmt enzymes) | Pan-aminoglycoside high-level resistance |
| Polymyxins | Lipid A modification with phosphoethanolamine or 4-amino-4-deoxy-L-arabinose | *mcr-1*; PmrAB, PhoPQ, MgrB changes |
| Daptomycin | Altered membrane phospholipid and surface charge | *mprF* gain-of-function, *dltABCD*, *walKR* |
| Trimethoprim | Mutated or acquired DHFR | *dfr* genes |
| Sulfonamides | Altered or acquired DHPS | *folP* mutations, *sul1/2/3* |
| Fusidic acid | Altered EF-G | *fusA* mutations |
| Mupirocin | Altered or acquired isoleucyl-tRNA synthetase | *ileS* mutation, *mupA* |

**Vancomycin resistance in detail (VanA).** The *vanHAX* gene cluster, regulated by the VanRS two-component system, produces three activities: VanH (a dehydrogenase making D-lactate), VanA (a ligase forming D-Ala-D-Lac), and VanX (a dipeptidase eliminating normal D-Ala-D-Ala precursors). Replacing the terminal amide with an ester removes one hydrogen bond to vancomycin.

#### Target Protection

Protection proteins act on the target without altering it permanently:

- **Qnr proteins** (pentapeptide repeat family) bind DNA gyrase and topoisomerase IV and reduce quinolone binding. They confer low-level resistance that facilitates selection of higher-level mutants.
- **Tet(M) and Tet(O)** are ribosomal protection proteins homologous to the translation factor EF-G. They dislodge tetracycline from the ribosome using GTP hydrolysis.
- **ABC-F proteins** (Vga, Lsa, Msr, OptrA, PoxtA) bind the ribosome and displace or counteract bound drugs. They confer resistance to combinations of macrolides, lincosamides, streptogramins, phenicols, pleuromutilins, and oxazolidinones, depending on the protein.
- **FusB/FusC** bind EF-G and rescue it from fusidic acid inhibition.

#### Target Bypass and Overproduction

- **Bypass:** *mecA* provides a PBP (PBP2a) that continues cell wall cross-linking when native PBPs are acylated. Acquired *dfr* and *sul* genes provide drug-insensitive enzymes that bypass inhibited folate steps. Thymidine-dependent mutants can scavenge thymidine to circumvent folate inhibition.
- **Overproduction:** increased target abundance (for example, by promoter mutation or gene amplification) titrates the drug.

### Regulation of Resistance Gene Expression

Many resistance determinants are inducible, so expression is tuned to need and costs are limited:

- **β-Lactam sensing (BlaR1-BlaI and MecR1-MecI):** β-lactam binding to the sensor domain triggers autoproteolysis of a membrane-bound sensor-transducer, which leads to cleavage of the repressor (BlaI or MecI) and derepression of *blaZ* or *mecA*.
- **Translational attenuation of *erm*:** the *erm* leader peptide stalls on a ribosome that has bound a macrolide, causing an mRNA conformational shift that exposes the ribosome-binding site of the methyltransferase gene. This produces **inducible** MLS_B resistance, detected by the D-test.
- **Two-component systems:** PmrAB and PhoPQ (polymyxin resistance through lipid A modification), VanRS (glycopeptide resistance), GraRS and WalKR (cell wall and cationic peptide responses in *S. aureus*), CpxAR and BaeSR (envelope stress).
- **Global regulons:** MarA, SoxS, and Rob upregulate efflux and downregulate porins.
- **SOS response:** DNA damage derepresses LexA targets, including error-prone polymerases and integrase genes.
- **Quorum sensing and biofilm programs** contribute to phenotypic protection.

### Phenotypic Resistance: Tolerance, Persistence, Heteroresistance, and Biofilms

#### Persistence and Tolerance

A **persister** population shows a **biphasic kill curve**. The surviving cell count is a sum of two exponential decays:

$$N(t) = N_s\,e^{-k_s t} + N_p\,e^{-k_p t}$$

where $N_s$ and $k_s$ are the size and kill rate of the normal, susceptible subpopulation, and $N_p$ and $k_p$ are the size and (much smaller) kill rate of the persister subpopulation, with $k_p \ll k_s$. Persister cells, once regrown, are as susceptible as the parent population, so persistence is not heritable resistance.

- Persister fractions in laboratory populations are reported from roughly $10^{-6}$ to $10^{-2}$, depending on species, growth phase, and drug.
- Proposed contributors include toxin–antitoxin modules, the stringent response alarmone (p)ppGpp, ATP depletion, and stochastic expression of stress pathways. The relative importance of these mechanisms is actively debated [Unverified in generality].
- **Tolerance by lag:** mutations that lengthen lag phase can evolve under intermittent high-dose treatment, which increases survival without changing the MIC.
- Persisters are implicated in relapsing and chronic infections and can serve as reservoirs from which resistant mutants emerge.

#### Heteroresistance

Heteroresistance is commonly defined as a subpopulation (frequency roughly $\geq 10^{-7}$) that grows at drug concentrations at least eight-fold above the highest concentration that does not affect the main population. It is detected by **population analysis profiling** (plating serial dilutions on a gradient of drug concentrations). Gene amplification is a frequent mechanism, and it is often unstable and can be missed by standard MIC testing.

#### Biofilms

Biofilms are surface-attached communities in an extracellular matrix of polysaccharides, proteins, and extracellular DNA. Reduced susceptibility arises from:

- Limited drug penetration or binding to matrix components.
- Nutrient and oxygen gradients that create slow-growing, tolerant zones.
- Elevated persister formation.
- Increased HGT frequency in dense communities.

Biofilm-grown cells can tolerate concentrations hundreds of times above the planktonic MIC. The magnitude varies widely with species and drug.

**Small-colony variants (SCVs)** are slow-growing subpopulations (for example, thymidine-dependent or menaquinone/hemin auxotrophs in *S. aureus*) that survive intracellularly and resist some drugs (such as aminoglycosides and trimethoprim-sulfamethoxazole).

### Population Genetics and Evolutionary Dynamics

#### Mutation Supply

The probability that a population of $N$ cells contains at least one mutant with per-cell mutation probability $\mu$ is

$$P = 1 - e^{-N\mu}$$

**Example.** For $N = 10^9$ and $\mu = 10^{-9}$, $P = 1 - e^{-1} \approx 0.63$. A large infection may therefore contain preexisting single-step mutants.

**Rationale for combination therapy.** If two drugs select for independent, non-cross-resistant mutations, the probability that a single cell carries both is approximately $\mu_1 \mu_2$. For $\mu_1 = \mu_2 = 10^{-9}$ and $N = 10^9$, $N\mu_1\mu_2 = 10^{-9}$, so double mutants are very unlikely to preexist. This holds only if both drugs reach effective concentrations at the infection site and no cross-resistance, efflux, or shared mechanism exists.

#### Estimating Mutation Rate by the Fluctuation Test

In a fluctuation assay, many parallel small cultures are grown from a tiny inoculum and then plated on selective medium. The **$p_0$ method** uses the fraction of cultures with no resistant colonies to estimate the mutation rate:

$$\mu = \frac{-\ln p_0}{N_t}$$

where $p_0$ is the fraction of cultures with zero mutants and $N_t$ is the final number of cells per culture.

**Example**

```python
import math

cultures = 30
cultures_without_mutants = 12
n_final = 2e8          # cells per culture at plating

p0 = cultures_without_mutants / cultures
mu = -math.log(p0) / n_final
print(f"p0 = {p0:.2f}, mu = {mu:.3g} per cell per division (approx.)")
```

**Output**

```plaintext
p0 = 0.40, mu = 4.58e-09 per cell per division (approx.)
```

The $p_0$ method is most reliable when $p_0$ lies in an intermediate range (roughly 0.1 to 0.7) and assumes constant mutation rates, no cost for mutants, and no phenotypic lag, which real experiments may violate.

#### Mutant Selection Window

The **mutant selection window (MSW)** is the concentration range between the MIC (which blocks growth of the susceptible population) and the **mutant prevention concentration (MPC)** (which blocks growth of the least susceptible single-step mutant):

$$\text{MSW} = [\,MIC,\; MPC\,]$$

Drug concentrations inside the window suppress susceptible cells while allowing partially resistant mutants to expand. Selection can also occur below the MIC: the **minimal selective concentration (MSC)** is the lowest concentration at which a resistant strain outgrows its susceptible counterpart. For some drug–organism pairs, experimental MSC values have been reported one to two orders of magnitude below the MIC, so low-level exposure in wastewater, soil, or tissue can maintain resistance. Values depend on strain, medium, and fitness cost.

#### Selection Dynamics and Fitness Cost

For a resistant genotype with relative fitness $w$ (growth rate relative to the susceptible strain) the selection coefficient is $s = w - 1$. When one genotype has a growth advantage $s$ per generation, the odds of the resistant fraction multiply by $(1+s)$ each generation:

$$\frac{p_{t+1}}{1-p_{t+1}} = (1+s)\,\frac{p_t}{1-p_t}$$

The number of generations to reach 50% frequency from initial frequency $p_0$ is

$$t_{50} = \frac{\ln\!\left(\dfrac{1-p_0}{p_0}\right)}{\ln(1+s)}$$

In the absence of drug, resistant strains with a fitness cost have $s<0$ and decline. In the presence of drug, $s>0$ and they sweep.

**Example**

```python
p0 = 1e-6   # initial resistant fraction
s = 0.5     # illustrative advantage per generation under drug

for t in (0, 10, 20, 30, 40):
    odds = (p0 / (1 - p0)) * (1 + s) ** t
    p = odds / (1 + odds)
    print(t, f"{p:.4g}")
```

**Output**

```plaintext
0 1e-06
10 5.766e-05
20 0.003314
30 0.1609
40 0.9171
```

Under these illustrative parameters, the resistant fraction rises from one in a million to a majority in about 34 generations ($\ln(999999)/\ln(1.5) \approx 34.1$). Real systems add complications such as spatial structure, drug concentration gradients, and variable cost.

#### Compensatory Evolution and Epistasis

- **Compensatory mutations** reduce the fitness cost of a resistance mutation without losing resistance. Examples: second-site mutations in *rpsD*/*rpsE* after streptomycin-resistance *rpsL* mutations, and *rpoC*/*rpoA* mutations after rifampin-resistance *rpoB* mutations. Once compensated, reversion to susceptibility is selected against, so withdrawing drug does not reliably restore susceptibility.
- **Epistasis** shapes which mutational paths are accessible. For example, evolution of TEM-1 β-lactamase toward cefotaxime hydrolysis through five specific substitutions has many of the 120 possible mutation orders blocked by fitness valleys, and only a minority are accessible.
- **Collateral sensitivity** (resistance to drug A causing hypersusceptibility to drug B) has motivated proposals for drug cycling or pairing. Its robustness across strains and conditions is limited, and clinical benefit is not established [Unverified].

#### Co-selection

Resistance to one agent can be maintained by selection for another trait on the same element:

- **Cross-resistance:** a single mechanism (for example, an RND pump) acts on multiple drugs.
- **Co-resistance:** different genes are linked on one plasmid or integron.
- **Co-regulation:** one regulator controls several resistance genes.
- Biocides (quaternary ammonium compounds) and heavy metals (copper, zinc, mercury) can select for elements that also carry antibiotic resistance genes.

### Resistance in Key Pathogens

| Pathogen | Notable phenotype | Principal mechanisms |
| --- | --- | --- |
| *Staphylococcus aureus* | MRSA; VISA/hVISA; VRSA; daptomycin non-susceptibility | *mecA*/*mecC* on SCC*mec* (PBP2a); thickened cell wall (VISA); *vanA* acquired from enterococci (VRSA); *mprF* changes |
| *Enterococcus faecium*, *E. faecalis* | VRE; linezolid resistance | *vanA*, *vanB* operons; 23S rRNA mutations, *optrA*, *cfr*; intrinsic low-affinity PBP5 |
| *Streptococcus pneumoniae* | Penicillin and macrolide non-susceptibility | Mosaic *pbp2x*, *pbp2b*, *pbp1a* from transformation; *erm(B)*, *mef(A)*; *tet(M)* on Tn916 family elements |
| Enterobacterales (*E. coli*, *Klebsiella*, *Enterobacter*) | ESBL, AmpC, carbapenem-resistant (CRE) | CTX-M, plasmid AmpC (CMY, DHA), KPC, NDM, VIM, IMP, OXA-48; porin loss; efflux; *mcr* for colistin; *qnr*, QRDR mutations; high-risk clones (for example *E. coli* ST131, *K. pneumoniae* ST258) |
| *Pseudomonas aeruginosa* | MDR/XDR, carbapenem resistance | MexAB-OprM, MexXY and other efflux pumps; OprD loss; AmpC derepression; VIM/IMP metallo-β-lactamases; hypermutators; biofilm |
| *Acinetobacter baumannii* | Carbapenem-resistant, often XDR | OXA-23/24/58 carbapenemases (ISAba1 promoters); AdeABC efflux; 16S rRNA methylases; lipid A modification or loss for colistin |
| *Neisseria gonorrhoeae* | Reduced cephalosporin, azithromycin, and fluoroquinolone susceptibility | Mosaic *penA*; *mtrR* efflux changes; 23S rRNA mutations; *gyrA*/*parC* |
| *Mycobacterium tuberculosis* | MDR-TB, XDR-TB | *rpoB* (rifampin); *katG* and *inhA* promoter (isoniazid); *embB* (ethambutol); *pncA* (pyrazinamide); *gyrA* (fluoroquinolones); *rrs* (aminoglycosides); *Rv0678* and *atpE* (bedaquiline) |

Mycobacterial resistance arises almost entirely by chromosomal mutation rather than HGT, which makes adherence to full multidrug regimens central to preventing resistance emergence.

### Detection and Surveillance

#### Phenotypic Methods

| Method | Principle | Notes |
| --- | --- | --- |
| Broth microdilution | Two-fold dilutions in liquid medium | Reference method for MIC |
| Agar dilution | Drug incorporated into agar | Also used for MPC and population analysis |
| Disk diffusion | Zone of inhibition around drug-loaded disks | Interpreted via zone-diameter breakpoints |
| Gradient strips (Etest) | Continuous gradient of drug on a strip | MIC read at the ellipse intersection |
| Double-disk synergy or combination disk test | Enhanced zone near clavulanate | ESBL confirmation |
| D-test | Erythromycin disk placed near clindamycin disk | Flattened zone indicates inducible *erm* |
| Cefoxitin screening | Cefoxitin induces *mecA* phenotype | Surrogate marker for MRSA |
| Modified carbapenem inactivation (mCIM/eCIM) | Isolate inactivates a carbapenem disk; EDTA distinguishes metallo-enzymes | Phenotypic carbapenemase detection |
| Nitrocefin test | Chromogenic cephalosporin changes color on hydrolysis | Rapid β-lactamase detection |
| Population analysis profile | Plating across a drug gradient | Detects heteroresistance |
| Time-kill assays | CFU counts over time at multiples of MIC | Measures killing kinetics and tolerance |

#### Genotypic Methods

- **PCR and multiplex assays** detect specific genes (*mecA*, *vanA*, *bla*KPC, *bla*NDM, *bla*OXA-48-like) rapidly.
- **Lateral flow immunoassays** detect carbapenemase proteins (KPC, NDM, OXA-48-like, VIM, IMP).
- **Whole-genome sequencing** with curated databases (for example, CARD, ResFinder/PointFinder, AMRFinderPlus) identifies genes and point mutations. Genotype–phenotype concordance is imperfect because of silent genes, expression differences, novel mechanisms, and incomplete databases. Database content and tool versions change, so results should be interpreted with current versions.

```mermaid
flowchart TD
    A["Enterobacterales isolate non-susceptible to ceftriaxone or ceftazidime"] --> B{"Carbapenem non-susceptible?"}
    B -->|"Yes"| C["Carbapenemase testing: mCIM/eCIM, lateral flow, PCR"]
    C --> C1["Serine carbapenemase: KPC, OXA-48-like"]
    C --> C2["Metallo-beta-lactamase: NDM, VIM, IMP"]
    C --> C3["No carbapenemase found: consider porin loss plus ESBL or AmpC"]
    B -->|"No"| D{"Cefoxitin resistant?"}
    D -->|"Yes"| E["Suspect AmpC: plasmid-mediated or derepressed chromosomal"]
    D -->|"No"| F{"Clavulanate synergy present?"}
    F -->|"Yes"| G["Suspect ESBL: CTX-M, TEM, SHV variants"]
    F -->|"No"| H["Consider other mechanisms and confirm with molecular testing"]
```

This flow is a simplified teaching schematic. Cefoxitin resistance can also reflect porin loss, and mixed mechanisms are common, so real workflows follow current laboratory guidelines.

#### Surveillance

National and international programs (for example, WHO's Global Antimicrobial Resistance and Use Surveillance System, national notifiable-organism reporting, and hospital antibiograms) aggregate susceptibility data. Cumulative antibiograms guide empiric therapy but can mask unit-level and patient-level variation.

### Ecology and Epidemiology

**One Health.** Resistance circulates among humans, livestock, companion animals, wildlife, food, water, and soil:

- **Selection pressure** arises from clinical use, veterinary use, agricultural use (growth promotion is banned in some jurisdictions but not all), and pollution from pharmaceutical manufacturing.
- **Reservoirs and conduits** include hospital and municipal wastewater, manure-amended soil, and aquaculture.
- **Zoonotic and food-chain transfer** are documented for several determinants (for example, *mcr-1* was first reported in livestock isolates in 2015, *mecC* MRSA in livestock and wildlife, and ESBL-producing *E. coli* in poultry).
- **Hospital dynamics:** transmission through contaminated surfaces, hands, and devices; high antibiotic selection pressure; vulnerable patients; and high-risk clones.

**Burden.** Modeled global estimates (Global Research on Antimicrobial Resistance, GRAM) reported about 1.27 million deaths attributable to bacterial AMR and about 4.95 million associated with it in 2019. A later analysis estimated roughly 1.14 million attributable deaths and 4.71 million associated deaths in 2021, with projections of tens of millions of cumulative deaths by 2050. These figures are model-based, carry substantial uncertainty, and are revised as data improve, so current publications should be consulted.

### Strategies to Limit and Counter Resistance

| Strategy | Principle | Notes |
| --- | --- | --- |
| Antimicrobial stewardship | Right drug, dose, duration, and route; de-escalation; avoid unnecessary use | Reduces selection pressure; shorter courses are supported for many infections |
| Diagnostics | Rapid identification and susceptibility testing | Enables targeted rather than broad empiric therapy |
| Infection prevention | Hand hygiene, contact precautions, decolonization, device care | Limits transmission of resistant clones |
| Vaccination | Fewer infections and fewer antibiotic courses | Pneumococcal conjugate vaccines reduced disease from resistant serotypes |
| PK/PD-optimized dosing | Match exposure to the index linked to efficacy and to resistance suppression | Aims to avoid prolonged time in the mutant selection window |
| Combination therapy | Independent mechanisms lower the chance of resistant mutants | Benefit depends on synergy, tissue penetration, and toxicity |
| β-Lactamase inhibitor combinations | Protect β-lactams from hydrolysis | Spectrum differs by inhibitor and enzyme class |
| Siderophore conjugates | Exploit iron uptake for entry | Example: cefiderocol |
| Efflux and permeability adjuvants | Restore intracellular drug levels | Investigational |
| Bacteriophages and endolysins | Targeted lysis | Under active clinical investigation; efficacy and phage resistance issues remain |
| Antivirulence and immunotherapies | Disarm rather than kill pathogens; monoclonal antibodies | Selection pressure may be lower, but clinical evidence is still emerging |
| CRISPR-based antimicrobials | Sequence-specific elimination of resistance genes or resistant cells | Preclinical; delivery is a major barrier |
| Drug cycling or mixing | Alternate or diversify agents to reduce selection | Evidence is mixed [Unverified as a general solution] |

**Reversibility.** Because of compensatory evolution, linkage to other selected genes, and persistence of mobile elements, resistance often declines slowly or not at all after use is reduced. Outcomes vary by drug, organism, and setting.

### Resistance Gene Quick Reference

| Gene or locus | Product or alteration | Affected drugs | Mechanism |
| --- | --- | --- | --- |
| *bla*TEM-1, *bla*SHV-1 | Class A β-lactamase | Penicillins, early cephalosporins | Hydrolysis |
| *bla*CTX-M-15 | Class A ESBL | Oxyimino-cephalosporins, aztreonam | Hydrolysis |
| *bla*KPC-2 | Class A carbapenemase | Most β-lactams including carbapenems | Hydrolysis |
| *bla*NDM-1 | Metallo-β-lactamase | Nearly all β-lactams except aztreonam | Zn²⁺-dependent hydrolysis |
| *bla*OXA-48 | Class D carbapenemase | Penicillins, carbapenems | Hydrolysis |
| *bla*CMY-2, *ampC* | Class C cephalosporinase | Cephalosporins, cephamycins | Hydrolysis |
| *mecA* | PBP2a | Most β-lactams | Low-affinity target |
| *vanA* | D-Ala-D-Lac ligase | Vancomycin, teicoplanin | Precursor modification |
| *erm(B)* | rRNA methyltransferase | Macrolides, lincosamides, streptogramin B | A2058 dimethylation |
| *cfr* | rRNA methyltransferase | Phenicols, lincosamides, oxazolidinones, pleuromutilins, streptogramin A | A2503 methylation |
| *tet(M)* | Ribosomal protection protein | Tetracyclines | Drug dislodgement |
| *tet(A)* | MFS efflux pump | Tetracyclines | Efflux |
| *aac(6')-Ib-cr* | Acetyltransferase | Aminoglycosides, ciprofloxacin | Modification |
| *armA*, *rmtB* | 16S rRNA methyltransferases | Aminoglycosides | G1405 methylation |
| *qnrS1* | Pentapeptide repeat protein | Quinolones | Target protection |
| *mcr-1* | Phosphoethanolamine transferase | Polymyxins | Lipid A modification |
| *sul1*, *sul2* | Insensitive DHPS | Sulfonamides | Target bypass |
| *dfrA1* | Insensitive DHFR | Trimethoprim | Target bypass |
| *catA1* | Chloramphenicol acetyltransferase | Chloramphenicol | Acetylation |
| *optrA*, *poxtA* | ABC-F protein | Oxazolidinones, phenicols | Ribosomal protection |
| *fosA* | Glutathione S-transferase | Fosfomycin | Inactivation |
| *gyrA*, *parC* QRDR mutations | Altered topoisomerase | Fluoroquinolones | Reduced binding |
| *rpoB* mutations | Altered RNA polymerase | Rifamycins | Reduced binding |
| *katG*, *inhA* promoter | Loss of prodrug activation; target overexpression | Isoniazid | Prodrug failure or titration |
| *mprF*, *dltABCD* | Altered membrane charge | Daptomycin, cationic peptides | Charge repulsion |

**Conclusion**

Antibiotic resistance emerges from the interaction of genetic variation, selection, and transmission. Bacteria evade drugs through reduced entry, active export, enzymatic destruction, altered or protected targets, and bypass pathways. They acquire these capabilities by mutation and through horizontal transfer on plasmids, transposons, and integrons, and they survive without genetic change through tolerance, persistence, heteroresistance, and biofilm growth. Fitness costs are often offset by compensatory evolution, and co-selection links resistance to other selective pressures, which makes resistance durable and difficult to reverse. Effective responses combine accurate detection, stewardship, infection prevention, PK/PD-informed dosing, and development of new agents and alternatives. Specific numerical estimates, mechanisms (such as the roles of toxin–antitoxin modules in persistence), and clinical strategies continue to be revised as evidence accumulates.

**Related Topics**

- Antibiotic mechanisms of action and target biology
- Ambler β-lactamase classification and inhibitor design
- Efflux pump structure, regulation, and inhibitor development
- Bacterial persistence, tolerance, and heteroresistance
- Plasmid biology, conjugation, and mobile genetic element evolution
- Integrons and gene cassette dynamics
- Experimental evolution and fitness landscapes of resistance
- Antimicrobial susceptibility testing standards (CLSI and EUCAST)
- Pharmacokinetics/pharmacodynamics and the mutant selection window
- Antimicrobial stewardship and infection prevention programs
- Phage therapy and CRISPR-based antimicrobials
- Drug-resistant tuberculosis and mycobacterial genetics
- One Health surveillance and environmental resistomes