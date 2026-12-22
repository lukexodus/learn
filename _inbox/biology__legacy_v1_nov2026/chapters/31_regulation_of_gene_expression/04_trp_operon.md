## Trp Operon

### Overview

The **trp operon** is the cluster of genes in *Escherichia coli* (and many other bacteria) that encodes the enzymes for **L-tryptophan biosynthesis**. It is the classic example of a **repressible operon**: it is transcribed when tryptophan is scarce and shut down when tryptophan is plentiful. This makes sense economically, because the cell should not spend energy making an amino acid it can import from the environment.

An **operon** is a group of adjacent genes transcribed from a single promoter as one polycistronic mRNA, so all of the genes are controlled together. The trp operon is regulated at two levels:

1. **Transcription initiation control** by the Trp repressor (TrpR), which is a negative-control, repressible mechanism.
2. **Transcription termination control** by **attenuation**, which relies on coupled transcription and translation of a short leader sequence.

**Key Points**

- The operon is repressible: the end product (tryptophan) acts as a **corepressor**.
- The repressor protein is encoded by a separate gene, *trpR*, located elsewhere on the chromosome.
- Attenuation adds a second, finer layer of control that responds to the level of **charged tRNA^Trp**, not free tryptophan directly.
- Combined, the two mechanisms give a regulatory range of several hundred-fold in expression (see the quantitative section for caveats).

---

### Genetic Organization

The operon, in order from the promoter side, is:

| Element | Type | Function |
| --- | --- | --- |
| *trpP* (promoter) | DNA regulatory site | RNA polymerase binding and initiation |
| *trpO* (operator) | DNA regulatory site | TrpR binding site; overlaps the promoter |
| *trpL* (leader) | Leader region (about 162 nt of mRNA) | Encodes a 14-residue leader peptide and contains the attenuator |
| *trpE* | Structural gene | Anthranilate synthase, component I |
| *trpD* | Structural gene | Anthranilate synthase component II (glutamine amidotransferase) fused to anthranilate phosphoribosyltransferase |
| *trpC* | Structural gene | Bifunctional: phosphoribosylanthranilate isomerase and indole-3-glycerol phosphate synthase |
| *trpB* | Structural gene | Tryptophan synthase, β subunit |
| *trpA* | Structural gene | Tryptophan synthase, α subunit |

The separate regulatory gene is *trpR*. It encodes the **aporepressor** (the inactive form of the repressor, which needs tryptophan to become active).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="Arial, Helvetica, sans-serif">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Trp Operon Map (svg_diagram)</text>
<line x1="20" y1="120" x2="760" y2="120" stroke="#555" stroke-width="2" />
<rect x="40" y="95" width="60" height="50" fill="#f4b183" stroke="#333" />
<text x="70" y="124" text-anchor="middle" font-size="13">P</text>
<rect x="80" y="145" width="50" height="26" fill="#ffd966" stroke="#333" />
<text x="105" y="163" text-anchor="middle" font-size="13">O</text>
<rect x="140" y="95" width="80" height="50" fill="#c9c9c9" stroke="#333" />
<text x="180" y="124" text-anchor="middle" font-size="13">trpL</text>
<rect x="150" y="145" width="60" height="26" fill="#ff9999" stroke="#333" />
<text x="180" y="163" text-anchor="middle" font-size="12">attenuator</text>
<rect x="230" y="95" width="90" height="50" fill="#9dc3e6" stroke="#333" />
<text x="275" y="124" text-anchor="middle" font-size="13">trpE</text>
<rect x="325" y="95" width="90" height="50" fill="#a9d18e" stroke="#333" />
<text x="370" y="124" text-anchor="middle" font-size="13">trpD</text>
<rect x="420" y="95" width="90" height="50" fill="#9dc3e6" stroke="#333" />
<text x="465" y="124" text-anchor="middle" font-size="13">trpC</text>
<rect x="515" y="95" width="90" height="50" fill="#a9d18e" stroke="#333" />
<text x="560" y="124" text-anchor="middle" font-size="13">trpB</text>
<rect x="610" y="95" width="90" height="50" fill="#9dc3e6" stroke="#333" />
<text x="655" y="124" text-anchor="middle" font-size="13">trpA</text>
<path d="M70 90 L70 60 L110 60" fill="none" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="120" y="56" font-size="12" fill="#333">transcription start (5' to 3')</text>
<path d="M150 190 L700 190" stroke="#c00" stroke-width="2" marker-end="url(#arr)" />
<text x="425" y="212" text-anchor="middle" font-size="12" fill="#c00">single polycistronic mRNA (trpL-trpE-trpD-trpC-trpB-trpA)</text>
<text x="390" y="238" text-anchor="middle" font-size="11" fill="#555">Operator (O) overlaps promoter (P); the attenuator lies in the leader region (trpL). Not to scale.</text>
</svg>

---

### The Tryptophan Biosynthetic Pathway

The operon's enzymes convert **chorismate**, the branch-point metabolite of the shikimate pathway, into tryptophan in five steps:

| Step | Reaction | Enzyme (gene) | Co-substrate |
| --- | --- | --- | --- |
| 1 | Chorismate to anthranilate | Anthranilate synthase (*trpE* + *trpD* glutamine-amidotransferase domain) | Glutamine (amino donor) |
| 2 | Anthranilate to N-(5'-phosphoribosyl)-anthranilate (PRA) | Anthranilate phosphoribosyltransferase (*trpD*) | PRPP |
| 3 | PRA to 1-(o-carboxyphenylamino)-1-deoxyribulose 5-phosphate (CdRP) | PRA isomerase (*trpC*) | n/a |
| 4 | CdRP to indole-3-glycerol phosphate (InGP) | InGP synthase (*trpC*) | n/a (decarboxylative ring closure) |
| 5 | InGP + serine to tryptophan + glyceraldehyde 3-phosphate | Tryptophan synthase α2β2 (*trpA* + *trpB*) | Serine, PLP cofactor (β subunit) |

**Key Points**

- Tryptophan synthase is an α2β2 complex. The α subunit cleaves InGP to indole and glyceraldehyde 3-phosphate, and indole travels through an **intramolecular tunnel** (about 25 Å) to the β subunit active site, where it condenses with serine.
- Several enzymes are bifunctional (*trpD*, *trpC*), which reflects gene fusion events during evolution.
- Anthranilate synthase is also subject to **feedback inhibition** by tryptophan. This is a fast, post-translational layer that complements the slower transcriptional controls.

---

### Level 1: Repression by the Trp Repressor

#### The Components

- **TrpR (aporepressor):** a homodimer of 107-residue subunits encoded by *trpR*. Each subunit uses a **helix-turn-helix (HTH)** motif to read the major groove of the operator DNA.
- **Tryptophan (corepressor):** binds to TrpR, inducing a conformational change that **positions the HTH motifs correctly** for operator binding. Without tryptophan, the aporepressor has low affinity for the operator.
- **Operator (*trpO*):** a roughly 21-bp palindromic-like sequence that overlaps the promoter, so a bound repressor sterically blocks RNA polymerase.

#### Mechanism

1. **Low tryptophan:** TrpR remains an inactive aporepressor and does not bind *trpO*. RNA polymerase binds the promoter and initiates transcription, and the structural genes are expressed.
2. **High tryptophan:** Tryptophan binds TrpR and the holorepressor binds *trpO*. This blocks RNA polymerase access, so transcription initiation is strongly reduced.

#### Autoregulation of *trpR*

The *trpR* gene has its own promoter, and its operator is bound by the TrpR-tryptophan complex. TrpR therefore **represses its own synthesis**, a negative autoregulatory loop that buffers the repressor concentration. Two other operons of amino acid metabolism, *aroH* and *mtr*, are also controlled by TrpR in *E. coli*.

**Key Points**

- This is **negative control**: the regulator turns expression off.
- This is **repressible** control: the effector (tryptophan) activates the repressor. In the contrasting inducible case (such as the lac operon), the effector inactivates the repressor.
- The overall magnitude of repression by TrpR is on the order of 70-fold in classical measurements. Exact values vary with strain, growth medium, and assay.

---

### Level 2: Attenuation

#### Why a Second Layer?

Repression is incomplete, and some transcription escapes it. Attenuation provides fine-tuned, rapid regulation that uses **tryptophanyl-tRNA^Trp availability** as the signal. It exploits a property of bacteria: **transcription and translation are coupled**, so ribosomes can begin translating an mRNA while RNA polymerase is still transcribing it.

#### The Leader Region

The 5' leader of the trp mRNA (*trpL*) contains:

- A short open reading frame encoding a **14-amino-acid leader peptide** (sequence approximately Met-Lys-Ala-Ile-Phe-Val-Leu-Lys-Gly-**Trp-Trp**-Arg-Thr-Ser). Its two **adjacent tryptophan codons** (positions 10 and 11) are the sensor.
- **Four regions of RNA (1, 2, 3, and 4)** that can pair in alternative hairpins.
- A run of uracil residues after region 4, which acts as a **Rho-independent (intrinsic) terminator** when region 3 pairs with region 4.

#### Alternative RNA Secondary Structures

| Hairpin | Name | Consequence |
| --- | --- | --- |
| 1:2 | Pause structure | RNA polymerase pauses until a ribosome engages the leader |
| 2:3 | **Antiterminator** | Prevents 3:4 formation, so transcription continues into the structural genes |
| 3:4 | **Terminator** | Together with the downstream U-run, causes RNA polymerase to release the transcript (attenuation) |

Region 1 contains the two Trp codons. Region 2 contains the leader peptide's stop codon. Region numbering and nucleotide positions are approximate and vary slightly between descriptions.

#### Step-by-Step Mechanism

1. **RNA polymerase pauses.** After transcribing regions 1 and 2, the nascent RNA forms the 1:2 hairpin and polymerase pauses. This pause lets a ribosome load onto the leader and begin translating before polymerase proceeds, which synchronizes transcription with translation.
2. **The ribosome translates the leader peptide** and moves toward the tryptophan codons. Its progress dissolves the 1:2 hairpin and releases the pause.
3. The outcome depends on the supply of charged tRNA^Trp:

**Case A: High tryptophan (plentiful charged tRNA^Trp)**

- The ribosome translates the two Trp codons without delay and continues to the stop codon in region 2.
- The ribosome covering region 2 prevents the 2:3 antiterminator from forming.
- Region 3 is free to pair with region 4, forming the **3:4 terminator**. Transcription terminates, and the structural genes are not transcribed.

**Case B: Low tryptophan (scarce charged tRNA^Trp)**

- The ribosome **stalls at the Trp codons** in region 1 because the cognate charged tRNA is limiting.
- Region 2 is not covered by the ribosome, so it pairs with region 3, forming the **2:3 antiterminator**.
- Region 4 has no partner, the terminator cannot form, and RNA polymerase **reads through** into *trpE* through *trpA*.

**Case C: General starvation or no translation of the leader**

- Without a ribosome on the leader, the pause structure (1:2) forms, and then 3:4 forms once polymerase is released. In practice, the pause ensures that the system waits for the ribosome rather than defaulting to termination, which is why ribosome loading is built into the mechanism.

**Key Points**

- Attenuation responds to **charged tRNA^Trp**, a more direct indicator of the cell's tryptophan supply than free tryptophan.
- The relative positions of ribosome and RNA polymerase decide which hairpin forms. This is a kinetic, **coupling-dependent** mechanism that cannot occur in eukaryotes, where transcription and translation are separated by the nuclear envelope.
- Attenuation reduces expression by roughly an order of magnitude (about 8 to 10-fold in classical estimates, which can vary by condition).

```mermaid
flowchart TD
    A[RNA polymerase transcribes trpL leader] --> B[1:2 pause hairpin forms]
    B --> C[Ribosome loads and begins translating leader peptide]
    C --> D{Is charged tRNA-Trp abundant?}
    D -- "Yes (high Trp)" --> E[Ribosome passes Trp codons and covers region 2]
    E --> F[Region 3 pairs with region 4: 3:4 terminator]
    F --> G[Transcription terminates: structural genes OFF]
    D -- "No (low Trp)" --> H[Ribosome stalls at Trp codons in region 1]
    H --> I[Region 2 pairs with region 3: 2:3 antiterminator]
    I --> J[Terminator cannot form: RNAP reads through]
    J --> K[trpE-D-C-B-A transcribed: structural genes ON]
```

---

### Integrated Regulation

The two mechanisms operate in series. Repression controls whether RNA polymerase **initiates**, and attenuation controls whether an initiated transcript is **completed**.

| Tryptophan level | TrpR status | Initiation | Attenuation | Net expression |
| --- | --- | --- | --- | --- |
| Very low | Inactive aporepressor | High | Readthrough (antiterminator) | Maximal |
| Intermediate | Partly active | Reduced | Partial termination | Intermediate |
| High | Active holorepressor | Strongly reduced | Frequent termination | Minimal |

The overall dynamic range can be expressed approximately as a product of the contributions:

$$R_{total} \approx R_{repression} \times R_{attenuation}$$

With classical estimates of about $70$ for repression and about $8$ to $10$ for attenuation, the product suggests a total range of roughly several hundred-fold. [Inference] These figures are approximate and depend on strain and growth conditions. A **third layer** is the feedback inhibition of anthranilate synthase by tryptophan, which acts on the enzyme itself rather than on gene expression.

#### A Simplified Quantitative Model

A toy model can show how the two layers combine. Let $[Trp]$ be the tryptophan concentration, $K$ the concentration giving half-maximal repressor activation, and $n$ a cooperativity exponent. The fraction of active repressor is

$$f_{active} = \frac{[Trp]^n}{K^n + [Trp]^n}$$

Operator occupancy is then $P_{bound} = \frac{a}{1 + a}$ with $a = r \cdot f_{active}$, where $r$ is the ratio of total repressor to its operator dissociation constant. A bound operator leaves a residual fraction $1/70$ of transcription, so relative initiation is $(1 - P_{bound}) + P_{bound}/70$. Attenuation readthrough is modeled as $0.1 + 0.9(1 - c)$, where $c$ is the fraction of tRNA^Trp that is charged.

**Example**

```python
def trp_expression(trp_uM, K=10.0, n=2, r=50.0, Km_trna=2.0):
    """Toy model of trp operon expression (relative units, 0-1).
    Parameters are illustrative, not measured values."""
    f_active = trp_uM**n / (K**n + trp_uM**n)      # active repressor fraction
    a = r * f_active
    p_bound = a / (1.0 + a)                         # operator occupancy
    initiation = (1 - p_bound) + p_bound / 70.0     # leaky repression (70-fold)
    charged = trp_uM / (trp_uM + Km_trna)           # charged tRNA-Trp fraction
    readthrough = 0.1 + 0.9 * (1 - charged)         # attenuation (about 10-fold)
    return initiation, readthrough, initiation * readthrough

print(f"{'Trp (uM)':>8} {'init':>7} {'readthru':>9} {'expr':>7}")
for trp in [0.1, 1, 10, 100]:
    i, rt, e = trp_expression(trp)
    print(f"{trp:8.1f} {i:7.4f} {rt:9.4f} {e:7.4f}")
```

**Output**



```
Trp (uM)    init  readthru    expr
     0.1  0.9951    0.9571  0.9524
     1.0  0.6736    0.7000  0.4715
    10.0  0.0522    0.2500  0.0130
   100.0  0.0338    0.1176  0.0040
```

The simulated expression falls by roughly two orders of magnitude as tryptophan rises, with both layers contributing. The parameters are arbitrary, so the model illustrates the logic and does not predict real concentrations.

---

### Genetic Analysis: Mutations and Phenotypes

Mutations in different elements produce diagnostic phenotypes. **Merodiploid** (partial diploid) strains carry two copies of part of the genome, for example an F' plasmid, and are used to test whether a mutation acts in *cis* (only on its own DNA) or in *trans* (diffusible product).

| Mutation | Effect | Phenotype (with tryptophan present) | Cis/trans behavior |
| --- | --- | --- | --- |
| *trpR*⁻ (null repressor) | No functional repressor | Constitutive expression (still partly attenuated) | Recessive; complemented in *trans* by *trpR*⁺ |
| *trpO*ᶜ (operator-constitutive) | Operator cannot bind TrpR | Constitutive expression of genes on the same DNA | *Cis*-dominant (affects only the linked operon) |
| Attenuator deletion (in *trpL*) | Terminator lost | Increased expression, even under repression | *Cis*-acting |
| Leader Trp codon mutations (for example, changed to non-Trp codons) | Sensor lost | Terminator forms even in low tryptophan, so expression stays low | *Cis*-acting |
| Mutations disrupting the 3:4 hairpin | Terminator weakened | Readthrough, derepressed expression | *Cis*-acting |
| *trpR* mutant plus attenuator deletion | Both layers removed | Very high constitutive expression | Combination |
| Superrepressor *trpR* alleles | Repressor binds the operator even without tryptophan | Low expression (sometimes tryptophan auxotrophy) | Dominant in *trans* |

**Key Points**

- *trpR*⁻ mutants are **not fully derepressed in the sense of losing all regulation**, because attenuation still operates. This observation helped lead to the discovery of attenuation.
- Operator-constitutive mutants affect only the genes on the same DNA molecule (*cis*), whereas repressor mutants are complemented by a wild-type copy (*trans*).

---

### Comparison With the Lac Operon

The **lac operon** controls lactose catabolism. It is an **inducible** system: the repressor is active by default and lactose (via allolactose) inactivates it.

| Feature | Trp operon | Lac operon |
| --- | --- | --- |
| Pathway type | Anabolic (biosynthetic) | Catabolic (degradative) |
| Control class | **Repressible** | **Inducible** |
| Default state | ON (repressor inactive) | OFF (repressor active) |
| Effector | Tryptophan (corepressor) activates the repressor | Allolactose (inducer) inactivates the repressor |
| Repressor gene | *trpR* | *lacI* |
| Second regulatory layer | **Attenuation** | Catabolite activation (cAMP-CAP) |
| Regulatory signal for second layer | Charged tRNA^Trp | Glucose level via cAMP |

---

### Attenuation in Other Systems

Attenuation is widespread among bacterial amino acid biosynthetic operons, and each operon's leader peptide is rich in codons for its own amino acid:

- ***his* operon:** the leader peptide contains seven consecutive histidine codons, so attenuation provides most of the regulation.
- ***leu*, *ilv*, *thr*, *phe* operons:** these have leader peptides enriched in leucine, isoleucine/valine, threonine, or phenylalanine codons respectively.

A different mechanism controls the *trp* genes in ***Bacillus subtilis***:

- **TRAP (trp RNA-binding attenuation protein)** forms an 11-subunit ring that binds multiple triplets (UAG and GAG repeats) in the leader RNA when activated by bound tryptophan.
- TRAP binding prevents the antiterminator from forming, so the terminator forms and transcription stops.
- A second regulator, **AT (anti-TRAP)**, is induced under tryptophan starvation (via uncharged tRNA^Trp) and sequesters TRAP.

This is a **protein-mediated** attenuation system, in contrast with the **translation-coupled** mechanism of *E. coli*.

---

### Experimental Approaches

Common methods for studying the trp operon include:

- **Reporter fusions:** fusing the *trp* promoter and leader to *lacZ* and measuring β-galactosidase activity under different tryptophan concentrations.
- **Northern blots or RT-qPCR:** comparing levels of the short attenuated leader transcript with the full-length polycistronic mRNA.
- **In vitro transcription:** using purified RNA polymerase, TrpR, and tryptophan to test repression and termination.
- **Footprinting (DNase I):** mapping the TrpR-operator contact region.
- **Structure probing of the leader RNA (such as SHAPE or enzymatic mapping):** testing the alternative hairpins. Results may vary with ionic conditions and polymerase speed.
- **Mutational analysis:** point mutations in the leader Trp codons or hairpin stems, to test the model predictions.

---

### Common Misconceptions

- **"Tryptophan binds the DNA."** Tryptophan binds the repressor protein, not the operator DNA.
- **"Attenuation senses free tryptophan."** It senses charged tRNA^Trp through the speed of ribosome translation.
- **"Attenuation occurs after the full mRNA is made."** It acts **during** transcription of the leader, before the structural genes are transcribed.
- **"Repressor loss means complete derepression."** Attenuation continues to modulate expression in *trpR* mutants.
- **"Attenuation exists in eukaryotes."** The mechanism requires coupled transcription and translation, which is a bacterial feature.

---

### Summary Table

| Level | Mechanism | Signal | Target step | Approximate effect |
| --- | --- | --- | --- | --- |
| Transcriptional repression | TrpR + Trp binds the operator | Free tryptophan | Initiation | About 70-fold |
| Attenuation | Leader peptide translation, alternative RNA hairpins | Charged tRNA^Trp | Termination vs. readthrough | About 8 to 10-fold |
| Feedback inhibition | Trp binds anthranilate synthase | Free tryptophan | Enzyme activity | Rapid post-translational control |

**Conclusion**

The trp operon shows how bacteria couple gene expression to metabolic need through layered controls: a repressor that reads free tryptophan, an RNA-based attenuation switch that reads the charged tRNA pool, and direct enzyme feedback inhibition. Its study established concepts such as corepressors, *cis*-acting regulatory sites, and translation-coupled transcription termination that recur throughout molecular biology.

**Related Topics**

- Lac operon and inducible negative control
- Catabolite repression and CAP-cAMP activation
- Helix-turn-helix DNA-binding motifs
- Rho-independent and Rho-dependent transcription termination
- Riboswitches and other RNA-based regulation
- Attenuation in the *his*, *leu*, and *thr* operons
- TRAP-mediated regulation in *Bacillus subtilis*
- Tryptophan synthase structure and substrate channeling
- Feedback inhibition of biosynthetic enzymes
- Merodiploid genetic analysis and complementation tests