## Okazaki Fragments and DNA Ligase

**Key Points**

- DNA polymerases extend DNA only in the 5'→3' direction and need a free 3'-OH, so the strand whose template runs the "wrong way" at the replication fork is made discontinuously as short pieces called **Okazaki fragments**.
- Each fragment starts with an RNA primer made by a primase. The primers are removed and replaced with DNA, and the remaining **nicks** are sealed by **DNA ligase**.
- Bacterial fragments are roughly 1,000–2,000 nt long. Eukaryotic fragments are roughly 100–200 nt long, and in budding yeast they are about 165 nt on average.
- DNA ligase catalyzes a three-step, adenylylation-dependent reaction. It uses ATP (eukaryotes, phage T4) or NAD⁺ (most bacteria) and joins a 3'-OH to a 5'-phosphate across a nick.
- Failure to process or ligate Okazaki fragments causes single-strand breaks, flap-driven mutations, and genome instability.

### Overview

**DNA replication** copies both strands of the double helix at a moving **replication fork**. The two parental strands are **antiparallel**, so one template strand is read in the direction the fork moves and the other is read against it.

- The **leading strand** is synthesized continuously toward the fork.
- The **lagging strand** is synthesized as a series of **Okazaki fragments**, each built away from the fork. The fragments are then joined into one continuous strand.

Joining requires three activities: removing the RNA primers, filling the resulting gaps with DNA, and sealing the final nick with **DNA ligase**.

### Why Replication Is Discontinuous

**Directionality of polymerization.** DNA polymerases add a nucleotide to the 3'-OH of the growing chain, and the incoming deoxynucleoside triphosphate supplies the energy:

$$(\text{dNMP})_n + \text{dNTP} \rightarrow (\text{dNMP})_{n+1} + \text{PP}_i$$

Growth in the 3'→5' direction would require the energy to come from the triphosphate at the 5' end of the growing chain. That triphosphate would be lost whenever a proofreading exonuclease removed a mismatched terminal nucleotide, which would stall synthesis. Extension therefore occurs only in the 5'→3' direction, which keeps proofreading compatible with continued synthesis.

**Consequence at the fork.** The helicase unwinds the parental duplex in one direction. On the lagging-strand template, a polymerase moving 5'→3' on the new strand must travel away from the fork. It can only synthesize a segment, then wait for more template to be exposed and start again.

**Need for primers.** DNA polymerases cannot start a chain de novo. A **primase** synthesizes a short RNA primer that supplies the 3'-OH. Every Okazaki fragment therefore needs its own primer, so the lagging strand needs many primers while the leading strand needs very few.

### Historical Discovery and Experimental Evidence

Reiji Okazaki and Tsuneko Okazaki, working with collaborators in the mid-to-late 1960s, tested the idea that both strands are made continuously.

- **Pulse labeling.** Cells (*Escherichia coli* and phage T4-infected *E. coli*) were exposed to a very brief pulse of radioactive thymidine. A large share of the label appeared in **short DNA pieces** rather than in long chromosomal DNA.
- **Pulse-chase.** When the pulse was followed by a chase with unlabeled thymidine, the label moved from the short pieces into high-molecular-weight DNA, showing that the short pieces are intermediates that get joined.
- **Ligase-deficient mutants.** Temperature-sensitive ligase mutants accumulate short fragments at the nonpermissive temperature, which showed that joining depends on DNA ligase.
- **Detection method.** Denaturing conditions, such as alkaline sucrose gradients and later denaturing gels, separate the short newly made strands from template DNA.

### Properties of Okazaki Fragments

| Property | Bacteria (e.g., *E. coli*) | Eukaryotes (e.g., yeast, humans) |
| --- | --- | --- |
| Typical fragment length | ~1,000–2,000 nt | ~100–200 nt (~165 nt average in budding yeast) |
| Primase | DnaG | Primase subunits of Pol α–primase |
| Primer composition | ~10–12 nt RNA | ~7–10 nt RNA followed by ~20 nt DNA (a hybrid primer of roughly 30 nt) |
| Main lagging-strand polymerase | DNA polymerase III holoenzyme | DNA polymerase δ |
| Sliding clamp / loader | β clamp / γ-complex | PCNA / RFC |
| Primer removal | RNase H and DNA polymerase I (5'→3' exonuclease) | FEN1, with Dna2 for long flaps; RNase H2 contributes |
| Ligase | LigA (NAD⁺-dependent) | LIG1 (ATP-dependent) |

Exact values vary by organism, growth conditions, and measurement method.

### Bacterial Lagging-Strand Synthesis

(svg_diagram) The SVG below shows a replication fork with the lagging strand in several stages of fragment maturation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-label="Lagging-strand synthesis at a replication fork (svg_diagram)">
<title>Lagging-Strand Synthesis at the Replication Fork (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Lagging-Strand Synthesis at the Replication Fork (svg_diagram)</text>
<text x="640" y="56" font-family="Arial, sans-serif" font-size="12" fill="#333333">Fork movement</text>
<line x1="640" y1="66" x2="765" y2="66" stroke="#444444" stroke-width="2" marker-end="url(#arrGray)" />
<polyline points="60,120 540,120 565,208 745,208" fill="none" stroke="#444444" stroke-width="3" />
<polyline points="60,320 540,320 565,232 745,232" fill="none" stroke="#444444" stroke-width="3" />
<line x1="600" y1="208" x2="600" y2="232" stroke="#bbbbbb" stroke-width="2" />
<line x1="630" y1="208" x2="630" y2="232" stroke="#bbbbbb" stroke-width="2" />
<line x1="660" y1="208" x2="660" y2="232" stroke="#bbbbbb" stroke-width="2" />
<line x1="690" y1="208" x2="690" y2="232" stroke="#bbbbbb" stroke-width="2" />
<line x1="720" y1="208" x2="720" y2="232" stroke="#bbbbbb" stroke-width="2" />
<text x="38" y="124" font-family="Arial, sans-serif" font-size="12" fill="#333333">3'</text>
<text x="750" y="212" font-family="Arial, sans-serif" font-size="12" fill="#333333">5'</text>
<text x="750" y="236" font-family="Arial, sans-serif" font-size="12" fill="#333333">3'</text>
<text x="38" y="324" font-family="Arial, sans-serif" font-size="12" fill="#333333">5'</text>
<text x="60" y="108" font-family="Arial, sans-serif" font-size="12" fill="#444444">Leading-strand template</text>
<line x1="80" y1="140" x2="528" y2="140" stroke="#1f5fbf" stroke-width="6" marker-end="url(#arrBlue)" />
<text x="62" y="144" font-family="Arial, sans-serif" font-size="12" fill="#333333">5'</text>
<text x="80" y="164" font-family="Arial, sans-serif" font-size="12" fill="#1f5fbf">Leading strand (continuous)</text>
<rect x="430" y="148" width="100" height="26" rx="6" fill="#dbe8fb" stroke="#1f5fbf" />
<text x="480" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Pol III / Pol ε</text>
<ellipse cx="568" cy="220" rx="30" ry="42" fill="#fff3c4" fill-opacity="0.8" stroke="#b58900" stroke-width="2" />
<line x1="612" y1="270" x2="590" y2="250" stroke="#888888" stroke-dasharray="3,3" />
<text x="614" y="282" font-family="Arial, sans-serif" font-size="12" fill="#333333">Helicase (DnaB / CMG)</text>
<text x="60" y="226" font-family="Arial, sans-serif" font-size="12" fill="#333333">Lagging strand: built as discrete fragments, each 5'→3' away from the fork</text>
<line x1="70" y1="300" x2="335" y2="300" stroke="#1f5fbf" stroke-width="6" />
<line x1="335" y1="300" x2="350" y2="300" stroke="#c0392b" stroke-width="6" />
<line x1="455" y1="300" x2="380" y2="300" stroke="#1f5fbf" stroke-width="6" marker-end="url(#arrBlue)" />
<line x1="455" y1="300" x2="470" y2="300" stroke="#c0392b" stroke-width="6" />
<line x1="495" y1="300" x2="510" y2="300" stroke="#c0392b" stroke-width="6" />
<circle cx="210" cy="300" r="9" fill="#27ae60" stroke="#1e8449" stroke-width="2" />
<text x="56" y="304" font-family="Arial, sans-serif" font-size="12" fill="#333333">3'</text>
<text x="140" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fragment 1</text>
<text x="275" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fragment 2</text>
<text x="60" y="338" font-family="Arial, sans-serif" font-size="11" fill="#444444">Lagging-strand template</text>
<line x1="210" y1="309" x2="210" y2="346" stroke="#888888" stroke-dasharray="3,3" />
<text x="210" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">DNA ligase</text>
<text x="210" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">seals the nick</text>
<line x1="342" y1="309" x2="342" y2="346" stroke="#888888" stroke-dasharray="3,3" />
<text x="342" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Primer removal</text>
<text x="342" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">(Pol I / FEN1, RNase H)</text>
<text x="418" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pol III / Pol δ</text>
<text x="418" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">extends fragment</text>
<line x1="418" y1="268" x2="418" y2="293" stroke="#888888" stroke-dasharray="3,3" />
<line x1="502" y1="309" x2="502" y2="346" stroke="#888888" stroke-dasharray="3,3" />
<text x="502" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Primase lays</text>
<text x="502" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">new RNA primer</text>
<rect x="40" y="404" width="22" height="6" fill="#1f5fbf" />
<text x="68" y="411" font-family="Arial, sans-serif" font-size="11" fill="#333333">New DNA</text>
<rect x="140" y="404" width="22" height="6" fill="#c0392b" />
<text x="168" y="411" font-family="Arial, sans-serif" font-size="11" fill="#333333">RNA primer</text>
<rect x="250" y="404" width="22" height="3" fill="#444444" />
<text x="278" y="411" font-family="Arial, sans-serif" font-size="11" fill="#333333">Template strand</text>
<circle cx="400" cy="407" r="6" fill="#27ae60" stroke="#1e8449" stroke-width="2" />
<text x="412" y="411" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ligase action site</text>
</svg>

**Sequence of events in *E. coli*:**

1. **Unwinding.** The replicative helicase DnaB (a hexameric ring) encircles the lagging-strand template and translocates 5'→3', separating the duplex. **Single-strand binding protein (SSB)** coats the exposed single-stranded DNA.
2. **Priming.** DnaG primase interacts with DnaB and synthesizes a short RNA primer (roughly 10–12 nt) on the lagging-strand template.
3. **Clamp loading.** The γ-complex clamp loader uses ATP to open and place a **β sliding clamp** at the primer–template junction.
4. **Extension.** DNA polymerase III holoenzyme binds the clamp and extends the primer 5'→3', moving away from the fork until it reaches the 5' end of the previous fragment.
5. **Recycling.** Pol III releases the finished fragment and the clamp, then re-engages a new primer–clamp complex near the fork. The lagging-strand template forms a loop in the replisome, as described by the **trombone model**.
6. **Primer removal and gap filling.** DNA polymerase I uses its 5'→3' exonuclease together with its polymerase activity (**nick translation**) to remove the RNA and replace it with DNA. RNase H can also degrade the RNA of the RNA–DNA hybrid.
7. **Ligation.** Once Pol I has filled the gap, a nick remains between the last DNA nucleotide it added and the 5'-phosphate of the next fragment. **LigA** seals this nick using NAD⁺.

**Fragment release.** Two models, which are not mutually exclusive, are commonly discussed for how Pol III decides to release a finished fragment: a *collision* model (release on contact with the previous fragment) and a *signaling* model (release triggered by synthesis of the next primer). Their relative contributions in vivo are debated and may depend on conditions.

### Eukaryotic Okazaki Fragment Synthesis and Maturation

Eukaryotic replication uses specialized polymerases and a more elaborate removal pathway:

- The **CMG helicase** (Cdc45–MCM–GINS) translocates along the leading-strand template 3'→5'. The lagging-strand template is therefore excluded from the central channel.
- **Pol α–primase** synthesizes a hybrid primer (~7–10 nt RNA, then ~20 nt DNA). Pol α lacks 3'→5' proofreading, so this DNA segment is more error-prone and is thought to be removed with the primer.
- **RFC** loads the **PCNA** clamp, and **Pol δ** replaces Pol α (**polymerase switching**). Pol δ has proofreading activity.
- Pol δ extends the fragment until it meets the downstream fragment, and it then **displaces** the 5' end of that fragment into a **flap**.

```mermaid
flowchart TD
    A["Lagging-strand template exposed by CMG helicase"] --> B["Pol alpha-primase: RNA primer plus short DNA segment"]
    B --> C["RFC loads PCNA clamp"]
    C --> D["Pol delta extends the fragment"]
    D --> E["Pol delta reaches downstream fragment and displaces a 5' flap"]
    E --> F{"Flap length"}
    F -->|"Short flap"| G["FEN1 cleaves the flap"]
    F -->|"Long flap, bound by RPA"| H["Dna2 shortens the flap"]
    H --> G
    G --> I["Nick with 3'-OH and 5'-phosphate"]
    I --> J["LIG1 seals the nick using ATP"]
    J --> K["Continuous, mature lagging strand"]
```

**Key mechanistic points:**

- **Short-flap pathway.** FEN1 (flap endonuclease 1) recognizes the displaced 5' flap and cleaves at its base, creating a ligatable 5'-phosphate. Cycles of strand displacement and cleavage by Pol δ and FEN1 can remove the whole RNA–DNA primer region.
- **Long-flap pathway.** If a flap grows long enough to be bound by RPA (commonly cited as roughly 20–30 nt or more), FEN1 cannot cleave it efficiently. The nuclease-helicase Dna2 trims it, and FEN1 then completes the cut. How much of the cell's flap processing uses this pathway is debated.
- **RNase H2.** It can remove RNA and ribonucleotides in this process, and it also removes misincorporated ribonucleotides elsewhere in the genome.
- **PCNA as a platform.** Pol δ, FEN1, and LIG1 contain PCNA-interacting motifs (PIP boxes) and can be recruited together to the same clamp, which supports efficient hand-off between steps.
- **Chromatin link.** In budding yeast, Okazaki fragment length distributions track the spacing of nucleosomes, which suggests fragment ends are shaped by nucleosome assembly on the newly replicated strand. Extending this to human cells is an [Inference], since the evidence is strongest in yeast.

### DNA Ligase: Chemistry and Mechanism

**DNA ligase** forms a phosphodiester bond between a 3'-hydroxyl and an adjacent 5'-phosphate in a double-stranded context. The reaction proceeds in three steps.

**Step 1: Ligase adenylylation.** The enzyme attacks the α-phosphate of its cofactor and forms a covalent **lysyl-AMP** intermediate at a conserved lysine (in the KxDG motif). The leaving group is pyrophosphate (ATP-dependent ligases) or nicotinamide mononucleotide (NAD⁺-dependent ligases):

$$\text{E} + \text{ATP} \rightarrow \text{E–AMP} + \text{PP}_i$$



$$\text{E} + \text{NAD}^+ \rightarrow \text{E–AMP} + \text{NMN}$$

**Step 2: AMP transfer to DNA.** The AMP moves from the enzyme to the 5'-phosphate at the nick, forming a **5'–5' DNA–adenylate** (AppDNA) intermediate:

$$\text{E–AMP} + \text{5'-p-DNA} \rightarrow \text{E} + \text{AppDNA}$$

**Step 3: Nick sealing.** The adjacent 3'-OH attacks the activated 5' phosphate, forming the phosphodiester bond and releasing AMP:

$$\text{AppDNA} + \text{3'-OH-DNA} \rightarrow \text{DNA}_{\text{sealed}} + \text{AMP}$$

```mermaid
flowchart LR
    A["Ligase + ATP or NAD+"] -->|"Step 1: adenylylation"| B["Ligase-AMP (lysine adduct)"]
    B -->|"Step 2: AMP transfer to 5' phosphate of the nick"| C["AppDNA intermediate"]
    C -->|"Step 3: 3'-OH attack"| D["Sealed phosphodiester bond + AMP"]
```

**Requirements and limits:**

| Requirement | Detail |
| --- | --- |
| Substrate | A nick in duplex DNA with a 3'-OH on one side and a 5'-phosphate on the other |
| Divalent cation | Mg²⁺ (or similar) is required |
| Cofactor | ATP (eukaryotes, phage T4, archaea) or NAD⁺ (most bacteria) |
| Cannot seal | **Gaps** (missing nucleotides) or **flaps** (displaced 5' ends); these must be processed to a nick first |
| Energy | The high-energy bond of ATP/NAD⁺ is spent in step 1 and carried through the intermediates, so net ligation is thermodynamically favorable |

### Ligase Families and Cellular Roles

| Ligase | Cofactor | Main roles |
| --- | --- | --- |
| Bacterial LigA | NAD⁺ | Okazaki fragment joining; repair ligation |
| Eukaryotic LIG1 (yeast Cdc9) | ATP | Okazaki fragment joining; long-patch base excision repair; other nick-sealing repair steps |
| LIG3 (with XRCC1) | ATP | Short-patch base excision repair and single-strand break repair; mitochondrial DNA maintenance; alternative end-joining |
| LIG4 (with XRCC4) | ATP | Non-homologous end joining of double-strand breaks; V(D)J recombination |
| Bacteriophage T4 DNA ligase | ATP | Phage DNA replication; widely used in molecular cloning |
| Taq DNA ligase | NAD⁺ | Thermostable; used in ligase chain reaction and Gibson assembly |

LIG1 binds PCNA through a PIP box, which positions it at the lagging strand. Reduced LIG1 function has been reported in human patient cell lines and is associated with immunodeficiency and sensitivity to DNA-damaging agents.

### Structural Features

- **Catalytic core.** Ligases share an adenylylation domain (containing the active-site lysine) and an OB-fold domain, which together contact the nick.
- **DNA-binding domain.** In human LIG1, accessory DNA-binding domains help the enzyme **encircle** the DNA duplex around the nick.
- **Nick sensing.** Ligases engage the nick and distort the DNA locally. Active-site contacts ensure the 3'-OH and 5'-phosphate are positioned for catalysis.
- **Regulatory regions.** Eukaryotic ligases contain N-terminal regions that mediate protein interactions (such as PCNA binding in LIG1 or XRCC1/XRCC4 binding in LIG3/LIG4).

### Fidelity and Abortive Ligation

- **Mismatch discrimination.** Ligases are generally less tolerant of mismatches at the 3' side of a nick than of those on the 5' side. This contributes to fidelity downstream of polymerase proofreading, but efficiency depends on the ligase, the mismatch, and conditions.
- **Abortive ligation.** If step 3 fails (for example, because the 3'-OH is blocked or damaged), the 5'-adenylylated DNA can be released. Repair enzymes such as **aprataxin (APTX)** remove the AMP and give ligase another chance to seal the nick. Defects in aprataxin cause the neurological disorder ataxia with oculomotor apraxia type 1.

### Consequences of Defective Maturation

| Defect | Likely consequence |
| --- | --- |
| Ligase deficiency | Accumulation of nicks and unligated fragments; single-strand breaks that can become double-strand breaks when the fork collides with them |
| FEN1 or Dna2 deficiency | Persistent or incorrectly processed flaps, causing duplications, deletions, or mutagenic repeats |
| Primer removal failure | Ribonucleotides or primer remnants left in DNA, triggering repair or genome instability |
| PCNA loading or unloading defects | Disruption of fragment processing and downstream mismatch repair |

Unligated Okazaki fragments are reported to be sensed by PARP1 in S phase, which can signal for repair. Because nicks in the lagging strand can also serve as strand-discrimination signals in mismatch repair, fragment maturation connects replication to replication-error correction.

### Quantitative Perspective

The number of Okazaki fragments and the time to make each can be estimated from three quantities: the amount of DNA replicated ($L_{\text{rep}}$), the average fragment length ($\ell$), and the fork speed ($v$). Each replicated base pair contributes one nucleotide to a lagging strand, so:

$$N_{\text{frag}} \approx \frac{L_{\text{rep}}}{\ell}$$



$$t_{\text{frag}} \approx \frac{\ell}{v}$$

**Example**

```python
def lagging_fragment_stats(replicated_bp, fragment_nt, fork_speed_nt_per_s):
    n_fragments = replicated_bp / fragment_nt
    seconds_per_fragment = fragment_nt / fork_speed_nt_per_s
    return n_fragments, seconds_per_fragment

systems = {
    "E. coli (one chromosome)": (4_640_000, 1500, 1000),
    "S. cerevisiae (haploid)": (12_100_000, 165, 30),
    "Human (diploid)": (6_400_000_000, 165, 25),
}

for name, (bp, frag_nt, speed) in systems.items():
    n, t = lagging_fragment_stats(bp, frag_nt, speed)
    print(f"{name}: ~{n:,.0f} fragments, ~{t:.1f} s per fragment")
```

**Output**

```plaintext
E. coli (one chromosome): ~3,093 fragments, ~1.5 s per fragment
S. cerevisiae (haploid): ~73,333 fragments, ~5.5 s per fragment
Human (diploid): ~38,787,879 fragments, ~6.6 s per fragment
```

These numbers are order-of-magnitude estimates. Real fragment lengths and fork speeds vary with organism, cell state, and region of the genome.

### Worked Example: Sealing a Nick

Consider a template strand with two adjacent new fragments before ligation. Fragment A ends in a 3'-OH and Fragment B begins with a 5'-phosphate (`p`):

```plaintext
5'-ATGCCTAGGA-OH  p-TCCGATTCGAA-3'     (new strand: two fragments)
3'-TACGGATCCT       AGGCTAAGCTT-5'     (template strand)
```

After ligase acts, the nick is replaced by a phosphodiester bond:

```plaintext
5'-ATGCCTAGGATCCGATTCGAA-3'
3'-TACGGATCCTAGGCTAAGCTT-5'
```

Ligase needs both the 3'-OH and the 5'-phosphate in place. If the 5' fragment end still carries RNA or a flap, or if a gap remains, no sealing can occur until the end has been processed.

### Experimental Approaches

- **Pulse-chase with radiolabeled or modified nucleotides.** A short pulse followed by a chase shows precursor-to-product conversion, from short fragments to high-molecular-weight DNA.
- **Denaturing gel or alkaline sucrose gradient analysis.** These separate newly synthesized fragments by size.
- **Ligase-deficient or conditional mutants.** Fragments accumulate when ligase is inactivated, as in temperature-sensitive bacterial or yeast ligase mutants.
- **Okazaki fragment sequencing (OK-seq).** Purified Okazaki fragments are sequenced, and their strand bias reveals fork direction. One common convention defines replication fork directionality as $\text{RFD} = \frac{C - W}{C + W}$, where $C$ and $W$ are read counts on the Crick and Watson strands. Switches in the sign mark initiation and termination zones. Sign conventions differ across publications.
- **In vitro ligation assays.** A labeled nicked substrate is incubated with ligase and cofactor, and the sealed product is resolved on a denaturing gel.
- **Molecular cloning.** T4 DNA ligase is the standard enzyme for joining restriction fragments and can also join blunt ends. Many bacterial NAD⁺-dependent ligases cannot join blunt ends efficiently.

### Common Misconceptions

- **"The lagging strand is synthesized backward."** Polymerases always synthesize 5'→3'. The lagging strand is made in short 5'→3' segments, and the overall direction relative to the fork is what looks "backward."
- **"Ligase fills gaps."** Ligase only seals nicks. Gaps are filled by polymerases first.
- **"RNA primers remain in the genome."** They are removed and replaced with DNA during fragment maturation.
- **"Eukaryotes and bacteria use the same ligase cofactor."** Most bacterial replicative ligases use NAD⁺, while eukaryotic ligases use ATP.

**Conclusion**

Okazaki fragments are the solution to the 5'→3' constraint of DNA polymerases at an antiparallel replication fork. Each fragment is primed, extended, trimmed of its primer, and finally joined to its neighbor. DNA ligase performs the last chemical step using a three-step adenylylation mechanism. Defects in any part of this pathway threaten genome integrity, which is why the pathway is tightly coordinated by the sliding clamp and by dedicated nucleases and ligases.

**Related Topics**

- Replisome architecture and the trombone model
- Leading-strand synthesis and CMG helicase mechanics
- Pol α–primase structure and primer handoff
- Flap endonuclease 1 (FEN1) and Dna2 mechanisms
- PCNA and sliding clamp loading and unloading
- Base excision repair and ligase involvement
- Non-homologous end joining and LIG4
- Mismatch repair and lagging-strand strand discrimination
- Replication origin mapping with OK-seq
- Ribonucleotide excision repair and RNase H2