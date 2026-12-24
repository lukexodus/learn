## Elongation and Termination


### Overview

**Transcription elongation** is the phase in which RNA polymerase (RNAP) moves along the DNA template, adding ribonucleotides to the 3′ end of the nascent RNA with high processivity. **Transcription termination** is the phase in which the RNA transcript and the polymerase are released from the DNA at a defined end point, which recycles the enzyme and defines the 3′ end of the RNA. Both phases are actively regulated. Elongation speed, pausing, and termination efficiency determine transcript length, coupling to RNA processing and translation, and the amount of functional RNA produced.

**Key Points**

- The elongation complex (EC) is a remarkably stable ternary complex of RNAP, DNA template, and nascent RNA. It can transcribe tens of kilobases without dissociating.
- Each nucleotide addition cycle comprises NTP binding, catalysis with release of pyrophosphate (PPi), and **translocation** of the enzyme by one base pair.
- Elongation is discontinuous. The enzyme pauses, backtracks, and arrests at certain sequences, and elongation factors modulate these events.
- Bacterial termination occurs through two mechanisms: **intrinsic (Rho-independent)** and **Rho-dependent** termination.
- Eukaryotic Pol II termination is coupled to **3′ end cleavage and polyadenylation** (poly(A)-dependent) or to the Nrd1–Nab3–Sen1 pathway for short non-coding RNAs in yeast. Pol I and Pol III use dedicated terminators.
- Elongation and termination are tightly connected to co-transcriptional RNA processing, chromatin passage, and genome stability.

### The Elongation Complex

#### Architecture

In the EC, the DNA is locally unwound to form a **transcription bubble** of roughly 12–14 nucleotides. An RNA–DNA hybrid of about 8–10 base pairs sits in the main cleft, with the 3′ end of the RNA at the active site. Downstream DNA (about 10–15 bp) is held in the cleft by the clamp and jaw elements, and the upstream DNA re-anneals behind the enzyme. The nascent RNA is separated from the template at the end of the hybrid and exits through the **RNA exit channel**.

| Element | Location and function |
| --- | --- |
| Active site with two Mg²⁺ ions | Catalyzes phosphodiester bond formation |
| Bridge helix | Spans the cleft next to the active site; bending or kinking is associated with translocation |
| Trigger loop | Folds upon correct NTP binding to promote catalysis, and contributes to fidelity and to pausing when disordered or trapped |
| Clamp | Mobile domain that closes to hold the nucleic acid scaffold during elongation |
| Secondary (pore) channel | Funnel through which NTPs enter and backtracked RNA 3′ ends can extrude |
| RNA exit channel | Carries nascent RNA out of the enzyme; hairpins can form near the exit |
| Rudder and lid | Help separate the RNA from the DNA template at the end of the hybrid |
| Downstream DNA jaw | Grips the DNA ahead of the active site |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Transcription elongation complex (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Transcription elongation complex (svg_diagram)</text>
<ellipse cx="380" cy="150" rx="130" ry="85" fill="#e8f0fe" stroke="#1f2937" stroke-width="2" />
<text x="380" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">RNA polymerase</text>
<circle cx="380" cy="150" r="14" fill="#fce8e6" stroke="#1f2937" />
<text x="380" y="154" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">active site</text>
<line x1="30" y1="140" x2="250" y2="140" stroke="#1f2937" stroke-width="3" />
<line x1="30" y1="160" x2="250" y2="160" stroke="#1f2937" stroke-width="3" />
<text x="140" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">upstream DNA (re-annealed)</text>
<line x1="510" y1="140" x2="730" y2="140" stroke="#1f2937" stroke-width="3" />
<line x1="510" y1="160" x2="730" y2="160" stroke="#1f2937" stroke-width="3" />
<text x="620" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">downstream DNA</text>
<line x1="250" y1="140" x2="350" y2="130" stroke="#1f2937" stroke-width="3" />
<line x1="250" y1="160" x2="350" y2="172" stroke="#1f2937" stroke-width="3" />
<line x1="410" y1="130" x2="510" y2="140" stroke="#1f2937" stroke-width="3" />
<line x1="410" y1="172" x2="510" y2="160" stroke="#1f2937" stroke-width="3" />
<text x="380" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">transcription bubble</text>
<path d="M370,150 C330,200 270,240 180,262" fill="none" stroke="#9a3412" stroke-width="3" marker-end="url(#e1)" />
<text x="160" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#9a3412">nascent RNA exits</text>
<line x1="380" y1="60" x2="380" y2="95" stroke="#1f2937" stroke-width="2" marker-end="url(#e1)" />
<text x="392" y="62" font-family="sans-serif" font-size="12" fill="#111111">NTP entry (secondary channel)</text>
<text x="690" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">direction of transcription →</text>
</svg>

### The Nucleotide Addition Cycle

Each cycle of RNA extension includes:

1. **Pre-translocated state:** After PPi release, the RNA 3′ end occupies the position of the just-added nucleotide (the *i+1* site), so the addition site is blocked.
2. **Translocation:** The enzyme moves one base pair downstream relative to the nucleic acid scaffold, placing the 3′ end in the *i* site and opening the *i+1* site for the next NTP.
3. **NTP binding:** The correct NTP pairs with the template base in the *i+1* site. The trigger loop folds over it.
4. **Catalysis:** Using the two-metal-ion mechanism, the 3′-OH of the RNA attacks the α-phosphate of the NTP, releasing PPi.
5. **PPi release:** The cycle returns to the pre-translocated state.

$$\text{RNA}_n + \text{NTP} \rightleftharpoons \text{RNA}_{n+1} + \text{PP}_i$$

**Translocation mechanisms.** Two non-exclusive models are discussed. In the **power stroke** model, a chemical event such as PPi release drives forward motion through a conformational change (for example, bridge-helix bending). In the **Brownian ratchet** model, the enzyme thermally fluctuates between pre- and post-translocated registers, and NTP binding to the post-translocated state rectifies the movement forward. Experimental data (including single-molecule force measurements) support a significant ratchet component, but the relative contributions remain debated.

#### Kinetic Description

A simplified scheme for a single nucleotide addition, with a translocation equilibrium and NTP binding, gives the Michaelis–Menten-like rate:

$$v = \frac{k_{cat}[\text{NTP}]}{K_M + [\text{NTP}]}$$

When the pre- and post-translocated states interconvert quickly relative to catalysis and the NTP binds only to the post-translocated state, the effective $K_M$ depends on the translocation equilibrium constant $K_{trans} = [\text{post}]/[\text{pre}]$:

$$K_M^{app} = \frac{K_d\,(1 + K_{trans})}{K_{trans}}$$

where $K_d$ is the dissociation constant of the NTP from the post-translocated complex. This relationship shows why sequences that favor the pre-translocated state (small $K_{trans}$) increase the apparent $K_M$, slow elongation, and promote pausing [simplified model; real systems have additional states].

**Example (elongation time with pauses)**

If a bacterial RNAP transcribes a gene of 3,000 nt at a pause-free velocity of 80 nt/s, and encounters 10 pauses with a mean duration of 1.5 s:

$$t_{total} = \frac{L}{v} + N_{pause}\,\bar{t}_{pause}$$

```python
def total_time(length_nt, velocity_nt_per_s, n_pauses, mean_pause_s):
    return length_nt / velocity_nt_per_s + n_pauses * mean_pause_s

t = total_time(3000, 80, 10, 1.5)
effective_rate = 3000 / t
print(f"total time = {t:.1f} s")
print(f"effective rate = {effective_rate:.1f} nt/s")
```

**Output**



```
total time = 52.5 s
effective rate = 57.1 nt/s
```

Pausing therefore lowers the average rate below the maximum catalytic rate. The parameter values are illustrative.

### Fidelity and Proofreading During Elongation

- **Selection:** Correct Watson–Crick pairing, ribose 2′-OH recognition (to exclude dNTPs), and trigger-loop folding discriminate against wrong substrates.
- **Error rates:** About $10^{-5}$ to $10^{-4}$ errors per nucleotide in cells [approximate; varies with enzyme, sequence, and conditions].
- **Proofreading:** A misincorporated nucleotide slows extension and favors backtracking. The enzyme's intrinsic endonuclease activity, stimulated by **GreA/GreB** (bacteria) or **TFIIS** (Pol II, with Pol I and Pol III using intrinsic subunits such as A12.2 and C11), cleaves the RNA and resets the active site.
- **Consequence:** Because RNA is a transient intermediate, transcription errors are tolerated at higher levels than replication errors.

### Pausing, Backtracking, and Arrest

| State | Description | Resolution |
| --- | --- | --- |
| **Elemental pause** | Short-lived (seconds) pause caused by sequence-dependent rearrangement of the active site (for example, a half-translocated state and trigger-loop or clamp rearrangements). A consensus pause sequence in bacteria is approximately G₋₁₀Y₋₁G₊₁ (a G at the RNA 3′ end region and a pyrimidine near the end of the RNA), often described as G-10 and Y-1G+1 [approximate consensus]. | Spontaneous escape |
| **Hairpin-stabilized pause** | An RNA hairpin forms in the exit channel and allosterically stabilizes the paused state. The classic *his* and *ops* pauses are examples. | Spontaneous escape or action of NusA and NusG |
| **Backtracked pause** | The enzyme slides backward on the template, extruding the RNA 3′ end into the secondary channel. | Diffusive return, GreA/B cleavage, or pushing by a trailing polymerase |
| **Arrest** | A long-lived backtracked state from which the enzyme cannot recover unaided. | Cleavage-stimulating factors (GreB, TFIIS), or termination |

**Functions of pausing:**

- Allows time for co-transcriptional RNA folding.
- Synchronizes transcription with translation in bacteria.
- Provides windows for recruitment of regulatory factors (for example, antiterminators) and for splicing decisions in eukaryotes.
- Contributes to promoter-proximal pausing in metazoans (Pol II, DSIF/NELF).

**Trailing polymerases.** On highly transcribed genes, several RNAPs travel together. A trailing polymerase can push a backtracked leading polymerase forward, which reduces pausing, and "traffic" can increase effective elongation rates.

### Elongation Factors in Bacteria

| Factor | Mechanism | Effect |
| --- | --- | --- |
| **NusA** | Binds RNAP near the RNA exit channel and contacts hairpins | Enhances hairpin-stabilized pausing; stimulates intrinsic termination; part of antitermination complexes |
| **NusG** | Binds the clamp and bridges to downstream DNA; its C-terminal domain contacts either Rho or the ribosomal protein S10 (NusE) | Suppresses backtracking, accelerates elongation, promotes Rho-dependent termination; couples transcription to translation |
| **NusB–NusE (S10)** | Binds boxA RNA elements in antitermination complexes | Assembles ribosomal RNA operon antitermination and λ N/Q-type modification |
| **GreA / GreB** | Insert into the secondary channel and stimulate the RNAP's intrinsic RNA cleavage | Rescue backtracked complexes and improve fidelity |
| **DksA with (p)ppGpp** | Binds in the secondary channel | Destabilizes open complexes at initiation; also modulates elongation and pausing |
| **Mfd (transcription-repair coupling factor)** | ATP-dependent translocase that binds the EC | Displaces stalled RNAP at DNA lesions and recruits nucleotide excision repair machinery |
| **RfaH** | Binds the *ops* element on non-template DNA, then NusG-like action | Suppresses termination and recruits ribosomes on long operons (virulence and conjugation genes) |

#### Antitermination

Antitermination modifies RNAP so it reads through terminators. Examples include:

- **Phage λ N and Q proteins.** λ N binds the *nut* RNA site and assembles with host Nus factors, allowing read-through of terminators that would otherwise limit early gene expression. Q binds the *qut* DNA element near the promoter and loads onto a paused RNAP.
- **Ribosomal RNA operon antitermination:** Nus factors and a boxA element allow completion of long rRNA transcripts.
- **Transcription attenuation (regulatory termination):** Leader-region RNA structures decide between terminator and antiterminator hairpins in response to metabolites, tRNA charging, or RNA-binding proteins (see the Attenuation section).

### Elongation in Eukaryotes: Pol II

#### The CTD Cycle and Elongation Factors

During elongation, the C-terminal domain (CTD) of Rpb1 is phosphorylated at **Ser2** (by CDK9 within P-TEFb, and by CDK12/CDK13), whereas Ser5 phosphorylation (deposited at initiation by CDK7) declines. The CTD serves as a platform for factors that couple elongation to RNA processing and chromatin modification.

| Factor | Function |
| --- | --- |
| **DSIF (Spt4/Spt5)** | Clamps over DNA and RNA; with NELF establishes pausing, and when phosphorylated by P-TEFb becomes a positive elongation factor |
| **NELF** | Negative elongation factor; stabilizes pausing, and is released upon P-TEFb phosphorylation |
| **P-TEFb (CDK9–cyclin T1)** | Phosphorylates DSIF, NELF, and CTD Ser2 to release pausing |
| **PAF1 complex (PAF1C)** | Associates with elongating Pol II; links elongation to histone H2B ubiquitination and H3K4 and H3K36 methylation |
| **SPT6** | Histone chaperone and elongation factor; promotes nucleosome re-assembly behind Pol II |
| **TFIIS** | Stimulates RNA cleavage to rescue backtracked Pol II |
| **Elongin and ELL (super elongation complex components)** | Suppress transient pausing and increase catalytic rate |
| **FACT** | Histone chaperone that removes and restores H2A–H2B dimers during passage |
| **SETD2 (and yeast Set2)** | Deposits H3K36me3, which signals repression of cryptic internal transcription and helps maintain splicing fidelity |

#### Transcription Through Chromatin

Nucleosomes form a significant barrier. Pol II passage involves partial unwrapping of DNA from the histone octamer, transfer of the octamer or loss of an H2A–H2B dimer, and re-deposition behind the polymerase. The histone chaperones FACT, SPT6, and others assist, and chromatin remodelers also contribute. Histone marks vary along genes: H3K4me3 is enriched near promoters, and H3K36me3 is enriched over gene bodies.

#### Promoter-Proximal Pausing

In metazoans, Pol II often pauses 20–60 nt downstream of the TSS. Release requires P-TEFb, and the balance between pausing and release regulates gene expression for heat-shock, immediate early, and developmental genes. The mechanism is described in more detail in material on initiation and on Pol II regulation.

#### Co-transcriptional RNA Processing

- **5′ capping:** The capping enzyme binds the Ser5-phosphorylated CTD and caps the nascent RNA when it is about 20–30 nt long.
- **Splicing:** Many introns are removed co-transcriptionally. The elongation rate influences splice-site choice (the **kinetic coupling** model). Slow elongation may favor inclusion of weak exons, while fast elongation may favor skipping.
- **Cleavage and polyadenylation:** Factors are loaded onto the Ser2-phosphorylated CTD, and become engaged when the polyadenylation signal is transcribed.

### Termination in Bacteria

#### Intrinsic (Rho-Independent) Termination

An **intrinsic terminator** consists of:

1. A **GC-rich inverted repeat** that forms a stem-loop (hairpin) in the RNA of about 7–20 bp.
2. A **U-rich tract** (typically about 7–9 nucleotides, with a run of about 4 or more U's at the 3′ end) immediately downstream of the hairpin on the non-template strand.



```
5'-...GCCCGCC AAAA GGCGGGC UUUUUUUU-3'    (RNA)
|||||||      |||||||
     stem    loop   stem   U-tract
```

**Mechanism.** The polymerase pauses at the U-tract because the rU–dA hybrid is the weakest of the base-pairing combinations. The hairpin forms in the exit channel, and two non-exclusive models describe how it triggers release. In the **allosteric** model, hairpin formation induces conformational changes (such as clamp opening) in the polymerase. In the **forward-translocation (shearing)** model, hairpin nucleation exerts force that pulls the RNA 3′ end forward without catalysis, shortening the hybrid and disrupting it. Hairpin formation and the weak hybrid together lead to dissociation of the transcript and DNA. NusA stimulates this process, whereas NusG can modulate termination efficiency in context-dependent ways.

$$\text{Termination efficiency} = \frac{\text{terminated transcripts}}{\text{terminated} + \text{read-through transcripts}} \times 100\%$$

Terminator strength depends on hairpin stability, the A–T content of the tract, the distance between hairpin and tract (usually 6–9 nt downstream of the stem foot in strong terminators), and the pause dwell time.

#### Rho-Dependent Termination

**Rho** is a hexameric ATP-dependent RNA translocase and helicase (ring-shaped, with primary RNA-binding sites on the N-terminal domains and secondary sites in the central channel).

| Step | Description |
| --- | --- |
| 1. Loading | Rho binds a **Rho utilization (*rut*) site**, a C-rich, G-poor, relatively unstructured RNA stretch of about 70–100 nt that is not occupied by ribosomes |
| 2. Translocation | Using ATP hydrolysis, Rho translocates 5′ → 3′ along the RNA toward the polymerase |
| 3. Catching up | Rho reaches a paused polymerase (pause sites are important because Rho is generally faster than RNAP in effect, but must overtake or catch the enzyme) |
| 4. Dissociation | Rho contacts the EC and promotes release through a combination of pulling or pushing the RNA, and allosteric changes in the polymerase [mechanism details continue to be investigated] |

Rho-dependent termination is crucial for:

- Terminating untranslated or poorly translated RNAs, and preventing pervasive transcription, including antisense transcripts.
- Resolving conflicts between transcription and replication (R-loop suppression).
- Polarity: a nonsense mutation within an operon gene can expose *rut* sites and lead to premature termination of downstream genes.
- Silencing of foreign DNA, together with H-NS.

**Inhibitor:** Bicyclomycin blocks Rho ATPase activity. It is an antibiotic that provides a tool for studying Rho function.

```mermaid
flowchart TD
    A["Elongating RNAP"] --> B{"Terminator type"}
    B -->|"Intrinsic"| C["RNA hairpin forms in exit channel"]
    C --> D["Pause at U-rich tract: weak rU-dA hybrid"]
    D --> E["Hairpin-induced hybrid shortening or clamp opening"]
    E --> H["RNA and DNA released, RNAP recycled"]
    B -->|"Rho-dependent"| F["Rho loads on rut site (C-rich, unstructured RNA)"]
    F --> G["Rho translocates 5' to 3' using ATP"]
    G --> I["Rho reaches paused RNAP"]
    I --> J["Rho contacts EC and drives dissociation"]
    J --> H
```

#### Attenuation: Regulated Termination

In **transcriptional attenuation**, a leader region between the promoter and the first structural gene contains alternative RNA structures. Depending on a cellular signal, either a terminator or an antiterminator forms.

**The *trp* operon of *E. coli*:** The leader RNA has four regions (1–4) that can form hairpins 1:2, 2:3, or 3:4. Region 1 contains two adjacent tryptophan codons.

| Condition | Ribosome behavior | Hairpin formed | Result |
| --- | --- | --- | --- |
| High tryptophan | Ribosome translates region 1 and covers region 2 | 3:4 terminator | Termination; operon off |
| Low tryptophan | Ribosome stalls at Trp codons in region 1 | 2:3 antiterminator | Read-through; operon on |

This system couples transcription to translation of the leader peptide. Other bacterial mechanisms include **riboswitches** (metabolite-binding RNA elements that control terminator formation, such as the FMN, TPP, and lysine riboswitches), and RNA-binding protein regulation (for example, TRAP in *Bacillus subtilis*).

### Termination in Eukaryotes

#### Pol II: Poly(A)-Dependent Termination

For most protein-coding genes, Pol II continues transcribing past the **polyadenylation signal (PAS)**, typically AAUAAA, flanked by a U- or GU-rich downstream element. The cleavage and polyadenylation machinery (CPSF, CstF, CFIm, CFIIm, and others) cleaves the pre-mRNA at about 10–30 nt downstream of the PAS, and poly(A) polymerase adds a tail. The remaining RNA still being transcribed is the substrate for termination.

| Component | Function |
| --- | --- |
| CPSF (CPSF160, CPSF100, CPSF73, CPSF30, WDR33, hFip1) | Recognizes AAUAAA (via WDR33 and CPSF30); CPSF73 is the endonuclease |
| CstF | Binds GU-rich element downstream of the cleavage site |
| CFIm, CFIIm | Auxiliary processing factors |
| Poly(A) polymerase (PAP) | Adds ~200 adenosines in mammals (~70–90 in yeast) |
| PABPN1 | Binds the growing poly(A) tail and stimulates PAP |
| **Xrn2 (Rat1 in yeast)** | 5′→3′ exonuclease that degrades the downstream RNA |

Two models, which may act together, explain the release of Pol II:

1. **Torpedo model.** After cleavage, the free 5′ end of the downstream RNA is monophosphorylated (and capped-end pathways differ), which Xrn2/Rat1 can attack. Xrn2 degrades the RNA 5′→3′ and eventually catches the polymerase, causing dissociation. Pol II pausing downstream of the PAS (aided by termination-associated pause sites) gives the exonuclease time to catch up.
2. **Allosteric (anti-terminator) model.** Transcription through the PAS leads to loss of elongation factors (for example, parts of Spt5 and PAF1C), changes in CTD phosphorylation, and gain of termination factors, making the EC termination-competent even without a trailing exonuclease.

Evidence supports elements of both models, and they are often presented as a combined "**torpedo–allosteric**" view [the relative importance may vary between genes].

**Additional factors:**

- **Senataxin (SETX; Sen1 in yeast)** is an RNA–DNA helicase that resolves R-loops and contributes to termination at some loci.
- **PCF11** (a CFIIm subunit) can bind the CTD and has been proposed to dismantle the elongation complex.
- **CTD Ser2-P and Thr4-P** recruit processing and termination factors.
- **Pausing downstream of the PAS** (for example, at G-rich sequences or by co-transcriptional R-loops and protein roadblocks) increases termination efficiency.

#### Histone mRNAs

Replication-dependent histone mRNAs in metazoans are not polyadenylated. Their 3′ ends are formed by cleavage downstream of a conserved stem-loop, directed by the stem-loop binding protein (SLBP) and U7 snRNP, followed by termination.

#### Pol II: Non-Polyadenylated Short RNAs (Yeast Nrd1–Nab3–Sen1 Pathway)

In *Saccharomyces cerevisiae*, snRNAs, snoRNAs, and cryptic unstable transcripts (CUTs) terminate by the **NNS complex**: Nrd1 binds the Ser5-phosphorylated CTD and GUAA/GUAG motifs, Nab3 binds UCUU motifs, and the helicase Sen1 translocates on the nascent RNA to dislodge Pol II. The terminated RNAs are processed or degraded by the nuclear exosome with the TRAMP complex. In metazoans, analogous functions are performed by the **Integrator** complex (for snRNAs and some paused or short transcripts), whose subunit INTS11 is an endonuclease related to CPSF73.

#### Pol I Termination

- Transcription terminates downstream of the 3′ end of the rRNA coding region at **Sal box** terminators (mouse) or **Reb1-binding sites** (yeast *S. cerevisiae*), bound by TTF1 or Reb1 respectively.
- The bound terminator protein acts as a roadblock that pauses Pol I. In yeast, Rat1 (the Xrn2 homolog) degrades the downstream RNA in a torpedo-like step. Release is further assisted by Pol I's own subunit A12.2 [details differ among species].
- Termination is also coupled to replication fork arrest at the nearby replication fork barrier, which prevents head-on collisions of the replication fork with transcription.

#### Pol III Termination

Pol III recognizes a run of four or more **T residues** on the non-template strand (U's in the RNA) as a terminator. The enzyme's C37/C53 and C11 subunits promote pausing and release. The mechanism requires no additional termination factors and is similar to bacterial intrinsic termination in using a weak rU:dA hybrid, but without a requirement for an upstream hairpin.

#### Comparison of Termination Strategies

| Feature | Bacterial intrinsic | Bacterial Rho-dependent | Pol II poly(A)-dependent | Pol II NNS or Integrator | Pol I | Pol III |
| --- | --- | --- | --- | --- | --- | --- |
| Signal | Hairpin and U-tract | *rut* site, pause site | PAS and downstream sequences | Sequence motifs recognized by Nrd1/Nab3; Integrator on short transcripts | Terminator protein (TTF1, Reb1) | T-run (≥4 T) |
| Factors | NusA, NusG modulate | Rho, NusG, NusA | CPSF, CstF, Xrn2/Rat1, PCF11 | Nrd1, Nab3, Sen1; Integrator | TTF1/Reb1, Rat1 | Intrinsic subunits |
| Energy requirement | No external ATP | ATP hydrolysis by Rho | ATP for some factors; exonuclease drives release | Sen1 ATP-dependent | Not required for roadblock | Not required |
| RNA 3′ end | Defined by terminator | Variable | Cleaved and polyadenylated | Processed by exosome or snRNA machinery | Processed rRNA | Short run of U |

### Termination in Archaea

Archaeal RNAP termination is less characterized. Many genes terminate at **intrinsic-like** signals consisting of a run of U residues, sometimes without a clear hairpin (in species such as *Sulfolobus* and *Thermococcus*), and factors such as the Eta (aCPSF1, a CPSF73 homolog) are implicated in a **factor-dependent** pathway that resembles eukaryotic termination [active research area; mechanisms may vary between species].

### Connections to Genome Stability

- **Transcription-coupled repair (TCR):** A lesion on the template strand stalls the EC. In bacteria, Mfd removes the stalled polymerase and recruits UvrA/B/C. In eukaryotes, CSB (Rad26 in yeast) and CSA initiate TC-NER.
- **R-loops:** Nascent RNA can hybridize with the template DNA behind the polymerase and form R-loops. Rho, Sen1/SETX, topoisomerase I, RNase H, and RNA-processing factors suppress or resolve them. Unresolved R-loops cause DNA damage.
- **Transcription–replication conflicts:** Head-on collisions between the replisome and RNAP are more detrimental than co-directional ones. Genes in bacteria, especially highly expressed and essential genes, are enriched on the leading strand, which reduces head-on conflicts.
- **Topological stress:** Positive supercoils accumulate ahead of the polymerase, and negative supercoils behind it. Topoisomerases (gyrase and topoisomerase I in bacteria, topoisomerases I and II in eukaryotes) relieve this stress.

### Experimental Approaches

| Method | Application |
| --- | --- |
| *In vitro* transcription with stalled complexes (walking the polymerase with NTP omission) | Dissect pausing, backtracking, and termination steps |
| Run-off and terminator read-through assays | Measure termination efficiency |
| Single-molecule optical tweezers, magnetic tweezers, and smFRET | Real-time velocity, pausing, and force dependence |
| NET-seq, PRO-seq, GRO-seq | Strand-specific mapping of nascent RNA 3′ ends and polymerase position |
| 3′-end sequencing (3′ READS, PAS-seq, QuantSeq) | Identify cleavage and polyadenylation sites |
| ChIP-seq of RNAP, Rho, NusG, or Spt5 | Genome-wide occupancy of the elongation machinery |
| Degron systems and rapid depletion (for example, auxin-inducible degron) | Test acute functions of factors such as Xrn2, Spt5, or CPSF |
| Cryo-EM of elongation complexes and termination intermediates | Structural basis of nucleotide addition, pausing, and release |
| Reporter constructs with terminator cassettes | Quantify termination strength |

**Example (calculating termination efficiency from read counts)**

```python
def termination_efficiency(upstream_reads, downstream_reads):
    """Fraction of polymerases that terminated at the site."""
    readthrough = downstream_reads / upstream_reads
    return 1.0 - readthrough

# Reads before and after a candidate terminator (illustrative data)
sites = {
    "strong_terminator": (10000, 400),
    "weak_terminator": (10000, 6500),
    "no_terminator": (10000, 9900),
}
for name, (up, down) in sites.items():
    print(f"{name:<18} efficiency = {termination_efficiency(up, down)*100:.1f}%")
```

**Output**



```
strong_terminator  efficiency = 96.0%
weak_terminator    efficiency = 35.0%
no_terminator      efficiency = 1.0%
```

This simple ratio assumes comparable read-count normalization and ignores differences in RNA stability downstream, so experimental designs should include normalization controls.

### Inhibitors Acting on Elongation and Termination

| Compound | Target | Effect |
| --- | --- | --- |
| **Actinomycin D** | DNA intercalator | Blocks elongation by all RNAPs |
| **α-Amanitin** | Pol II (and Pol III at higher concentrations) | Binds near the bridge helix and trigger loop; slows translocation |
| **DRB (5,6-dichloro-1-β-D-ribofuranosylbenzimidazole)** | CDK9 and other kinases | Inhibits P-TEFb, preventing pause release |
| **Flavopiridol** | CDK9 | Inhibits P-TEFb |
| **Streptolydigin** | Bacterial RNAP | Binds near the bridge helix and trigger loop; inhibits nucleotide addition |
| **Bicyclomycin** | Rho | Inhibits ATP hydrolysis |
| **Cordycepin (3′-deoxyadenosine)** | Chain terminator | Lacks a 3′-OH, so incorporation stops RNA extension and also blocks polyadenylation |
| **Pladienolide and others** | Splicing factor SF3B | Used to study co-transcriptional splicing links to elongation |

### Common Misconceptions

1. **"Elongation is a smooth, constant-rate process."** Elongation is punctuated by pauses and backtracking, with large variations in local velocity.
2. **"Termination simply happens when the polymerase runs out of template."** Termination requires specific signals and factors, and run-off transcription occurs only on linear templates in vitro.
3. **"Rho-dependent termination needs a hairpin."** It needs a *rut* site and ATP-driven translocation; hairpins are required for intrinsic termination.
4. **"Eukaryotic Pol II terminates at the polyadenylation site."** The RNA is cleaved at the PAS, but Pol II transcribes onward (often hundreds to thousands of nucleotides) before termination.
5. **"Pausing is always a defect."** Pausing is a regulatory feature used for co-transcriptional folding, factor recruitment, and coordination with translation or splicing.
6. **"The 3′ end of an mRNA is where the polymerase stopped."** In eukaryotes, the mRNA 3′ end is created by cleavage, not by the position where Pol II terminates.
7. **"All termination is Rho or hairpin-based in bacteria."** Mixed and context-dependent mechanisms exist, and factors such as NusA, NusG, and ribosome coupling modify outcomes.

### Summary Workflow

1. After promoter escape, RNAP forms a stable EC and repeats the nucleotide addition cycle at tens to hundreds of nucleotides per second, with pauses.
2. Elongation factors (Nus factors, GreA/B in bacteria; DSIF, PAF1C, SPT6, TFIIS, FACT in eukaryotes) regulate speed, rescue arrest, and coordinate with RNA processing and chromatin.
3. Terminator signals (hairpin and U-tract, *rut* site, PAS, terminator protein, or T-run) are transcribed.
4. Specific machinery acts (intrinsic hybrid destabilization, Rho, Xrn2 and CPSF, NNS or Integrator, roadblock proteins).
5. The transcript is released, the polymerase and DNA template dissociate, and the polymerase is recycled for new rounds of initiation.

**Conclusion**

Elongation and termination are dynamic, highly regulated stages of transcription. The elongation complex combines high processivity with sequence-dependent pausing, which enables co-transcriptional processes such as RNA folding, splicing, and translation coupling, and offers points for control by regulatory factors. Termination mechanisms range from RNA-hairpin-driven and helicase-driven release in bacteria to exonuclease- and cleavage-coupled pathways in eukaryotes. Failures in these processes lead to aberrant transcripts, R-loops, genome instability, and disease, and many antibiotics and experimental tools target these steps.

**Related Topics**

- Promoter-proximal pausing and pause release by P-TEFb
- Co-transcriptional splicing and kinetic coupling
- 3′ end processing and alternative polyadenylation
- Transcription–translation coupling in bacteria (expressome)
- Riboswitches and attenuation in bacterial gene regulation
- Transcription-coupled DNA repair
- R-loops and genome instability
- Chromatin dynamics during transcription (FACT, SPT6, histone modifications)
- Integrator complex and processing of snRNAs
- Nonsense-mediated decay and nuclear RNA surveillance (exosome, TRAMP)
- Structural biology of RNAP elongation and termination complexes
- Antibiotics targeting bacterial RNAP and Rho