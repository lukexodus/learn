## Translesion Synthesis

Translesion synthesis (TLS) is a DNA damage tolerance mechanism in which specialized, low-fidelity DNA polymerases replicate across a damaged template base that would block the replicative polymerase. TLS does not remove the lesion. It lets replication continue past it, so it trades some accuracy for completion of genome duplication and cell survival.

**Key Points**

- Replicative polymerases (bacterial Pol III; eukaryotic Pol δ and Pol ε) have tight active sites and proofreading exonucleases. They stall at bulky or distorting lesions.
- TLS polymerases have spacious, solvent-exposed active sites, lack intrinsic proofreading, and are distributive (they add one to a few nucleotides per binding event).
- TLS can be error-free (for example, human Pol η inserting two adenines opposite a thymine-thymine cyclobutane pyrimidine dimer) or mutagenic (for example, insertion opposite abasic sites).
- Access of TLS polymerases to the primer terminus is regulated mainly by PCNA monoubiquitination in eukaryotes and by the SOS response in bacteria.
- Most TLS polymerases belong to the Y-family, but B-family (Pol ζ, Pol II), A-family (Pol θ), and primase-polymerase (PrimPol) enzymes also contribute.
- Defective TLS causes disease (xeroderma pigmentosum variant), while overactive or misregulated TLS contributes to mutagenesis, carcinogenesis, antibiotic resistance, and chemotherapy resistance.

### Biological Context

#### Why Replicative Polymerases Stall

Replicative polymerases achieve high accuracy through three layers:

1. **Geometric base selection.** The active site is a snug pocket that accepts only correctly shaped Watson–Crick pairs. Base-selection error rates are roughly $10^{-4}$ to $10^{-5}$.
2. **3'→5' exonucleolytic proofreading.** This improves accuracy by about 10- to 100-fold.
3. **Postreplicative mismatch repair.** This improves accuracy by a further 100- to 1000-fold.

The same tight geometry that gives high fidelity makes these enzymes intolerant of distorted templates. Bulky adducts (UV photoproducts, benzo[a]pyrene diol epoxide adducts, cisplatin crosslinks) and noncoding lesions (abasic sites) cannot be accommodated, so the polymerase stalls. Prolonged stalling risks fork collapse, double-strand breaks, and cell death.

#### Damage Tolerance Versus Repair

DNA repair pathways (nucleotide excision repair, base excision repair) remove lesions from DNA. **DNA damage tolerance (DDT)** pathways handle lesions that persist when the replication fork arrives. Three DDT strategies exist:

- **Translesion synthesis:** a specialized polymerase copies across the lesion.
- **Template switching (error-free damage avoidance):** the stalled primer terminus uses the newly synthesized sister chromatid as an undamaged template.
- **Repriming:** a primase (for example, PrimPol in human cells) restarts synthesis downstream of the lesion, leaving a single-stranded gap that is filled after the fork has passed.

```mermaid
flowchart TD
    A["Replicative polymerase stalls at lesion"] --> B["RPA coats exposed single-stranded DNA"]
    B --> C["RAD6-RAD18 E2/E3 ubiquitin ligase recruited"]
    C --> D["PCNA monoubiquitinated at K164"]
    C --> E["Repriming downstream of lesion by PrimPol"]
    D --> F["Y-family polymerase recruited via UBZ/UBM and PIP motifs"]
    D --> G["K63-linked polyubiquitination of PCNA by HLTF/SHPRH with MMS2-UBC13"]
    F --> H["Inserter places nucleotide opposite lesion"]
    H --> I["Extender Pol zeta extends terminus"]
    I --> J["Polymerase switch back to Pol delta/epsilon"]
    G --> K["Template switching using sister chromatid"]
    E --> L["Postreplicative gap filling"]
    J --> M["Replication resumes"]
    K --> M
    L --> M
```

### Structural and Biochemical Properties of TLS Polymerases

#### Y-Family Architecture

Y-family polymerases share a right-hand polymerase core with palm, fingers, and thumb subdomains, plus a unique C-terminal **little finger** (also called the polymerase-associated domain, PAD). Compared with replicative polymerases, they have:

- **Small, stubby fingers and thumb subdomains** that make few contacts with the DNA and the incoming nucleotide, giving a loose, solvent-accessible active site.
- **No 3'→5' proofreading exonuclease domain.**
- **Low processivity**, often one to a few nucleotides per binding event.
- **Low fidelity on undamaged templates**, typically in the range of $10^{-1}$ to $10^{-4}$ errors per nucleotide, varying by enzyme and sequence context.

Archaeal Dpo4 from *Sulfolobus solfataricus* is the best-characterized structural model of a Y-family polymerase.

#### Phylogenetic Subfamilies

| Subfamily | Bacterial | Archaeal | Eukaryotic |
| --- | --- | --- | --- |
| DinB | Pol IV (DinB) | Dpo4, Dbh | Pol κ |
| UmuC | Pol V (UmuC) | – | – |
| Rad30 | – | – | Pol η, Pol ι |
| Rev1 | – | – | Rev1 |

#### Principal TLS and Related Enzymes

| Enzyme | Family | Gene (human) | Notes |
| --- | --- | --- | --- |
| Pol η | Y | *POLH* | Accurate bypass of cis-syn TT CPDs; mutated in XP-V |
| Pol ι | Y | *POLI* | Prefers Hoogsteen pairing; inserts G opposite template T efficiently |
| Pol κ | Y | *POLK* | Bypasses minor-groove N2-dG adducts; good extender |
| Rev1 | Y | *REV1* | Deoxycytidyl transferase; scaffold for other TLS polymerases |
| Pol ζ | B | *REV3L*, *MAD2L2* (REV7), *POLD2*, *POLD3* | Extender; lacks effective proofreading |
| PrimPol | AEP primase-polymerase | *PRIMPOL* | Repriming; limited TLS activity in vitro |
| Pol θ | A | *POLQ* | Can bypass some lesions in vitro; main role in theta-mediated end joining |
| Pol IV | Y | – (*dinB*, *E. coli*) | SOS-inducible; N2-dG adduct bypass |
| Pol V | Y | – (*umuDC*, *E. coli*) | Requires RecA filament; major SOS mutagenesis polymerase |
| Pol II | B | – (*polB*, *E. coli*) | SOS-inducible; role in error-free bypass and fork restart |

In *Saccharomyces cerevisiae*, the corresponding genes are *RAD30* (Pol η), *REV1*, and *REV3*/*REV7*/*POL31*/*POL32* (Pol ζ).

### Bacterial TLS

#### The SOS Response

In *E. coli*, DNA damage that produces single-stranded DNA triggers the SOS response:

1. RecA polymerizes on single-stranded DNA, forming an activated nucleoprotein filament (RecA*).
2. RecA* stimulates autocleavage of the LexA repressor.
3. Loss of LexA derepresses SOS genes, including *dinB*, *umuDC*, and *polB*.
4. RecA* also promotes autocleavage of UmuD to UmuD'.

```mermaid
flowchart LR
    A["DNA damage creates ssDNA"] --> B["RecA filament assembles on ssDNA"]
    B --> C["RecA* stimulates LexA autocleavage"]
    C --> D["SOS genes derepressed: dinB, umuDC, polB"]
    B --> E["RecA* promotes UmuD to UmuD' cleavage"]
    D --> F["Pol IV and Pol II accumulate"]
    E --> G["UmuD'2C assembles with RecA* into Pol V Mut"]
    F --> H["TLS at stalled replication fork"]
    G --> H
```

#### Pol IV and Pol V

- **Pol IV (DinB)** is expressed at a basal level and increases after SOS induction. It bypasses N2-deoxyguanosine adducts accurately and is prone to -1 frameshifts at some repetitive sequences.
- **Pol V** is the primary SOS mutator. Its active form (Pol V Mut) is UmuD'2C bound to RecA and ATP. Pol V is tightly regulated at the transcriptional, post-translational, and proteolytic levels. It can bypass cyclobutane pyrimidine dimers, (6-4) photoproducts, and abasic sites. At abasic sites, it tends to insert adenine, a pattern known as the A-rule.
- **Pol II** can perform error-free bypass of certain lesions and contributes to replication restart.

Both Pol IV and Pol V compete for access to the β sliding clamp, the bacterial processivity factor that encircles DNA. The β clamp has two binding sites per protomer, supporting a proposed "tool belt" model in which more than one polymerase can be loaded simultaneously [Inference: the extent of tool-belt switching in vivo is still debated].

### Eukaryotic TLS

#### Inserter Polymerases

**Pol η**

- Accurately bypasses cis-syn thymine-thymine cyclobutane pyrimidine dimers by inserting two adenines. Crystal structures show both thymines of the dimer accommodated in the active site and base-pairing with incoming dATP.
- Also bypasses cisplatin 1,2-d(GpG) intrastrand crosslinks with relatively high accuracy in vitro.
- Is error-prone on undamaged templates (error rates on the order of $10^{-2}$ to $10^{-3}$).
- Mutations in *POLH* cause xeroderma pigmentosum variant (XP-V).

**Pol ι**

- Uses Hoogsteen base pairing, which places the template purine in a *syn* conformation and allows efficient incorporation of dGMP opposite template thymine.
- Has additional 5'-deoxyribose phosphate lyase activity.
- Physiological substrates remain incompletely defined.

**Pol κ**

- Efficiently bypasses minor-groove N2-dG adducts, such as those from benzo[a]pyrene diol epoxide, often with high accuracy.
- Is an efficient extender from some mismatched or distorted termini.
- Has also been implicated in gap filling during nucleotide excision repair.

**Rev1**

- Is a deoxycytidyl transferase that inserts dCMP opposite template G and abasic sites.
- Uses an arginine side chain, a protein-templating mechanism, in place of base pairing with the template.
- Its C-terminal domain is a protein scaffold that binds the Rev1-interacting regions (RIRs) of Pol η, Pol ι, and Pol κ, and the REV7 subunit of Pol ζ.

#### Extender Polymerase: Pol ζ

Pol ζ is a B-family polymerase related to Pol δ. The human complex (sometimes termed Pol ζ4) contains the catalytic subunit REV3L, the accessory subunit REV7 (MAD2L2), and POLD2 and POLD3, which are shared with Pol δ. It is inefficient at inserting opposite a lesion but efficiently extends from mispaired or distorted termini. It lacks proofreading, so extension by Pol ζ commonly fixes a misinsertion as a mutation. In mice, loss of *Rev3l* is embryonic lethal [documented in knockout studies].

#### Other Contributors

- **PrimPol** reprimes synthesis downstream of lesions, particularly on the leading strand, generating gaps that are filled postreplicatively.
- **Pol θ** is an A-family polymerase that can bypass some lesions (for example, abasic sites) in vitro, but its principal role is theta-mediated end joining.

### Two-Step Inserter–Extender Model

Many lesions are bypassed in two steps. An **inserter** places a nucleotide opposite the lesion, and an **extender** (frequently Pol ζ) extends the resulting distorted terminus. After a short stretch of extension, the replicative polymerase resumes. The polymerase switches are coordinated by PCNA and its modifications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 460" width="820" height="460" font-family="sans-serif">
<title>Two-Step Translesion Synthesis Model (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Two-Step Translesion Synthesis Model (svg_diagram)</text>
<text x="40" y="52" font-size="13" fill="currentColor">1. Replicative polymerase stalls at the lesion</text>
<rect x="315" y="64" width="80" height="46" rx="8" fill="#3b82f6" fill-opacity="0.25" stroke="#3b82f6" stroke-width="2" />
<line x1="40" y1="98" x2="780" y2="98" stroke="currentColor" stroke-width="4" opacity="0.55" />
<line x1="40" y1="78" x2="385" y2="78" stroke="#3b82f6" stroke-width="4" />
<circle cx="400" cy="98" r="7" fill="#ef4444" />
<text x="355" y="126" text-anchor="middle" font-size="12" fill="currentColor">Pol δ/ε (replicative)</text>
<text x="40" y="147" font-size="13" fill="currentColor">2. Ub-PCNA triggers a polymerase switch: inserter places a nucleotide opposite the lesion</text>
<rect x="340" y="159" width="80" height="46" rx="8" fill="#22c55e" fill-opacity="0.25" stroke="#22c55e" stroke-width="2" />
<line x1="40" y1="193" x2="780" y2="193" stroke="currentColor" stroke-width="4" opacity="0.55" />
<line x1="40" y1="173" x2="385" y2="173" stroke="#3b82f6" stroke-width="4" />
<line x1="385" y1="173" x2="410" y2="173" stroke="#f59e0b" stroke-width="4" />
<circle cx="400" cy="193" r="7" fill="#ef4444" />
<text x="380" y="221" text-anchor="middle" font-size="12" fill="currentColor">Inserter: Pol η / ι / κ / Rev1</text>
<text x="40" y="242" font-size="13" fill="currentColor">3. Extender (Pol ζ) extends from the terminus opposite the lesion</text>
<rect x="380" y="254" width="80" height="46" rx="8" fill="#a855f7" fill-opacity="0.25" stroke="#a855f7" stroke-width="2" />
<line x1="40" y1="288" x2="780" y2="288" stroke="currentColor" stroke-width="4" opacity="0.55" />
<line x1="40" y1="268" x2="385" y2="268" stroke="#3b82f6" stroke-width="4" />
<line x1="385" y1="268" x2="410" y2="268" stroke="#f59e0b" stroke-width="4" />
<line x1="410" y1="268" x2="445" y2="268" stroke="#a855f7" stroke-width="4" />
<circle cx="400" cy="288" r="7" fill="#ef4444" />
<text x="420" y="316" text-anchor="middle" font-size="12" fill="currentColor">Extender: Pol ζ</text>
<text x="40" y="337" font-size="13" fill="currentColor">4. Switch back: replicative polymerase resumes high-fidelity synthesis</text>
<rect x="530" y="349" width="80" height="46" rx="8" fill="#3b82f6" fill-opacity="0.25" stroke="#3b82f6" stroke-width="2" />
<line x1="40" y1="383" x2="780" y2="383" stroke="currentColor" stroke-width="4" opacity="0.55" />
<line x1="40" y1="363" x2="385" y2="363" stroke="#3b82f6" stroke-width="4" />
<line x1="385" y1="363" x2="410" y2="363" stroke="#f59e0b" stroke-width="4" />
<line x1="410" y1="363" x2="445" y2="363" stroke="#a855f7" stroke-width="4" />
<line x1="445" y1="363" x2="600" y2="363" stroke="#3b82f6" stroke-width="4" />
<circle cx="400" cy="383" r="7" fill="#ef4444" />
<text x="570" y="411" text-anchor="middle" font-size="12" fill="currentColor">Pol δ/ε (replicative)</text>
<circle cx="50" cy="441" r="6" fill="#ef4444" />
<text x="62" y="445" font-size="12" fill="currentColor">DNA lesion</text>
<line x1="150" y1="441" x2="175" y2="441" stroke="#3b82f6" stroke-width="4" />
<text x="180" y="445" font-size="12" fill="currentColor">high-fidelity primer</text>
<line x1="320" y1="441" x2="345" y2="441" stroke="#f59e0b" stroke-width="4" />
<text x="350" y="445" font-size="12" fill="currentColor">nucleotide opposite lesion</text>
<line x1="530" y1="441" x2="555" y2="441" stroke="#a855f7" stroke-width="4" />
<text x="560" y="445" font-size="12" fill="currentColor">extension by Pol ζ</text>
</svg>

### Regulation and Polymerase Recruitment

#### Key Players (Refresher)

- **PCNA** (proliferating cell nuclear antigen) is a homotrimeric sliding clamp that encircles DNA and tethers polymerases and other factors.
- **RPA** (replication protein A) is the single-stranded DNA binding complex that coats exposed template strands at stalled forks.
- **Ubiquitin (Ub)** is a small protein tag covalently attached to lysine residues of target proteins.

#### The PCNA Ubiquitination Switch

1. Stalled polymerase–helicase uncoupling exposes single-stranded DNA that is coated by RPA.
2. The E2/E3 pair **RAD6–RAD18** is recruited and **monoubiquitinates PCNA at lysine 164 (K164)**.
3. Y-family polymerases bind Ub-PCNA through ubiquitin-binding motifs (UBZ in Pol η and Pol κ; UBM in Pol ι and Rev1) and through PCNA-interacting peptide (PIP) motifs or, in Rev1, the BRCT domain.
4. Alternatively, **K63-linked polyubiquitination** of PCNA, catalyzed by the E3 ligases HLTF or SHPRH (Rad5 in yeast) with the MMS2–UBC13 E2 complex, promotes error-free template switching.
5. **USP1** (with UAF1) deubiquitinates PCNA, resetting the system after bypass.
6. In yeast, SUMOylation of PCNA recruits the anti-recombinase Srs2, which limits unscheduled recombination.

#### Fork-Coupled Versus Gap-Filling TLS

- **On-the-fly TLS** occurs at the replication fork immediately when the lesion is encountered.
- **Postreplicative gap filling** occurs behind the fork on single-stranded gaps left after repriming. Evidence supports both modes, and their relative contributions depend on organism, lesion, and cell-cycle phase.

### Lesion-Specific Bypass

Outcomes are context-dependent. They vary with sequence, organism, and assay conditions, so the entries below are representative rather than universal.

| Lesion | Major polymerases | Typical outcome |
| --- | --- | --- |
| cis-syn TT cyclobutane pyrimidine dimer | Pol η | Largely error-free (inserts AA) |
| (6-4) photoproduct | Inserter (Pol η, Pol ι, Rev1) plus Pol ζ extender | More mutagenic; Pol ζ required for extension |
| Abasic site | Rev1 inserter (dCMP), Pol ζ extender; Pol V in *E. coli* | Mutagenic |
| 8-oxoguanine | Pol η, replicative polymerases, Pol λ | Context-dependent; 8-oxoG:A mispairing can yield G→T transversions |
| BPDE-N2-dG adduct | Pol κ, Pol IV (*E. coli*) | Often accurate |
| Cisplatin 1,2-d(GpG) | Pol η; Rev1/Pol ζ contribute | Pol η bypass relatively accurate; Rev1/Pol ζ promote mutagenesis |
| Unhooked interstrand crosslink remnant | Rev1, Pol ζ | Part of Fanconi anemia pathway repair |

A widely accepted model for the UV mutation signature (C→T at dipyrimidine sites, including CC→TT tandem changes) is that cytosines inside cyclobutane pyrimidine dimers deaminate readily to uracil. Pol η then inserts adenine opposite the deaminated base, fixing the C→T change [documented model; the relative contribution of other polymerases varies].

### Quantitative Description

#### Kinetic Parameters

For steady-state single-nucleotide incorporation, the Michaelis–Menten rate is:

$$v = \frac{k_{\text{cat}}[E][S]}{K_m + [S]}$$

The specificity constant $k_{\text{cat}}/K_m$ compares incorporation efficiencies. The misinsertion frequency of an incorrect nucleotide relative to the correct one is:

$$f_{\text{ins}} = \frac{(k_{\text{cat}}/K_m)_{\text{incorrect}}}{(k_{\text{cat}}/K_m)_{\text{correct}}}$$

When all four dNTPs are equimolar and subsaturating, the overall probability of an incorrect insertion is:

$$\varepsilon = \frac{\sum_{i \neq c} (k_{\text{cat}}/K_m)_i}{\sum_{i} (k_{\text{cat}}/K_m)_i}$$

where $c$ denotes the correct nucleotide. Relative bypass efficiency compares lesion and undamaged templates:

$$E_{\text{bypass}} = \frac{(k_{\text{cat}}/K_m)_{\text{lesion}}}{(k_{\text{cat}}/K_m)_{\text{undamaged}}}$$

#### Cell-Based Readouts

In site-specific lesion plasmid assays, TLS efficiency and mutagenicity are commonly expressed as:

$$\text{TLS}\% = \frac{N_{\text{progeny, lesion}}}{N_{\text{progeny, control}}} \times 100$$



$$\text{Mutation frequency} = \frac{N_{\text{mutant progeny}}}{N_{\text{total progeny}}}$$

### Example: Misinsertion Frequency Calculation

The following Python script computes misinsertion frequencies and overall error probability from steady-state kinetic data. The values are **illustrative, hypothetical numbers** for a TLS polymerase inserting opposite the 3' thymine of a TT cyclobutane pyrimidine dimer, not measured data.

**Example**

```python
# Hypothetical k_cat/K_m values (uM^-1 min^-1), illustrative only
kinetics = {"dATP": 12.0, "dGTP": 0.06, "dCTP": 0.02, "dTTP": 0.01}
correct = "dATP"

eff_correct = kinetics[correct]
total = sum(kinetics.values())

for nt, eff in kinetics.items():
    if nt != correct:
        f_ins = eff / eff_correct
        print(f"{nt}: f_ins = {f_ins:.2e}")

error_prob = (total - eff_correct) / total
print(f"Overall error probability per insertion: {error_prob:.2e}")
```

**Output**

```text
dGTP: f_ins = 5.00e-03
dCTP: f_ins = 1.67e-03
dTTP: f_ins = 8.33e-04
Overall error probability per insertion: 7.44e-03
```

The overall error probability of about $7.4 \times 10^{-3}$ means that roughly 1 in 135 insertions is expected to be incorrect under these hypothetical conditions, which is consistent with the moderate accuracy of a polymerase specialized for this lesion.

### Experimental Approaches

- **Primer extension assays** on synthetic oligonucleotide templates containing a site-specific lesion (cis-syn TT dimer, tetrahydrofuran abasic-site analog, 8-oxoG), with products resolved by denaturing polyacrylamide gel electrophoresis.
- **Steady-state and pre-steady-state kinetics** to determine $k_{\text{cat}}$, $K_m$, and burst amplitudes for correct versus incorrect nucleotides.
- **X-ray crystallography and cryo-EM** of polymerase–DNA–dNTP ternary complexes, often with lesion-containing DNA.
- **Site-specific lesion plasmid assays** in mammalian or yeast cells, followed by progeny sequencing to determine bypass efficiency and mutation spectra.
- **Forward mutation reporters**, such as *CAN1* in yeast or *supF* in mammalian shuttle vectors.
- **DNA fiber assays and replication foci imaging** to monitor fork progression and polymerase recruitment (for example, Pol η foci after UV).
- **Genetic analysis** using *POLH*, *REV1*, or *REV3L* knockouts, CRISPR-engineered cell lines, and clonogenic survival after UV or cisplatin.
- **Chromatin fractionation and immunoblotting** for PCNA-Ub status.

### Biological and Clinical Significance

#### Xeroderma Pigmentosum Variant

Loss-of-function mutations in *POLH* cause XP-V, characterized by sun sensitivity and a high incidence of skin cancers. Nucleotide excision repair is intact in XP-V, but cells are hypermutable after UV because cyclobutane pyrimidine dimers are bypassed by alternative, more error-prone polymerases.

#### Somatic Hypermutation

In activated B cells, activation-induced cytidine deaminase (AID) converts cytosine to uracil in immunoglobulin variable regions. Processing of these lesions involves TLS polymerases:

- Pol η contributes mutations at A:T base pairs.
- Rev1 inserts dCMP opposite abasic sites, producing C→G transversions.

XP-V patients show a reduced frequency of A:T mutations in hypermutated immunoglobulin genes, supporting a role for Pol η.

#### Cancer Therapy

- Cisplatin and other crosslinking agents induce lesions that TLS polymerases can bypass. Rev1 and Pol ζ contribute to chemotherapy-induced mutagenesis and to acquired resistance in preclinical models.
- Small molecules that disrupt the REV1–REV7 interaction (for example, JH-RE-06) sensitize tumor models to cisplatin in preclinical studies, motivating TLS inhibition as an adjuvant strategy [preclinical; clinical benefit is unestablished].

#### Microbial Evolution

SOS-induced Pol IV and Pol V increase mutation supply under stress and have been linked to the evolution of antibiotic resistance in laboratory studies. The magnitude of this contribution in natural populations is debated [Inference].

**Conclusion**

Translesion synthesis resolves the conflict between replication fidelity and replication completion. By using polymerases with permissive active sites, regulated tightly through PCNA ubiquitination (eukaryotes) or the SOS response (bacteria), cells bypass otherwise blocking lesions, at some cost to accuracy. The two-step inserter–extender model, the scaffolding role of Rev1, and lesion-specific polymerase selection explain much of the observed diversity in bypass outcomes. Its dysregulation is implicated in cancer predisposition, immune diversification, and chemotherapy resistance.

**Related Topics**

- Nucleotide excision repair and base excision repair
- Template switching and homologous recombination at stalled forks
- Fanconi anemia pathway and interstrand crosslink repair
- Mismatch repair and replication fidelity
- Replication stress response (ATR–CHK1 signaling)
- PCNA post-translational modifications (ubiquitin, SUMO)
- Somatic hypermutation and class-switch recombination
- Theta-mediated end joining (Pol θ)
- Mutational signatures in cancer genomes
- TLS polymerase inhibitors and combination chemotherapy