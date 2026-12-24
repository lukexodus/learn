## Translation Termination


Translation termination is the final phase of protein synthesis, in which the ribosome recognizes a stop codon in the A site, hydrolyzes the ester bond linking the finished polypeptide to the P-site transfer RNA (tRNA), and releases the protein. A tRNA is an adaptor RNA of about 76 nucleotides that carries an amino acid on its 3′ CCA end and pairs its anticodon with an mRNA codon. The ribosome is built from a small subunit (SSU, which decodes the messenger RNA, or mRNA) and a large subunit (LSU, which houses the peptidyl transferase center, or PTC, where peptide bonds form and where the termination reaction occurs). The three stop codons (UAA, UAG, UGA) are not read by tRNAs. They are recognized by protein **release factors (RFs)**, which mimic tRNA shape and reach into both the decoding center and the PTC. After release, the post-termination complex is disassembled by **ribosome recycling** so that the subunits can enter another round of initiation.

**Key Points**

- Termination has four stages: **stop codon recognition**, **peptide release (hydrolysis)**, **release factor dissociation**, and **ribosome recycling**.
- **Class I release factors** read the stop codon and catalyze hydrolysis. In bacteria, RF1 reads UAA and UAG and RF2 reads UAA and UGA. In eukaryotes and archaea, a single factor (eRF1 or aRF1) reads all three stop codons.
- **Class II release factors** are GTPases that stimulate Class I factors: RF3 in bacteria, and eRF3 (with GTP) in eukaryotes.
- Class I factors contain a conserved **GGQ motif** that enters the PTC and positions a water molecule for hydrolysis of the peptidyl-tRNA ester bond.
- Stop codon recognition relies on a **peptide anticodon** (a recognition loop of amino acids, such as the PxT and SPF motifs in bacterial RF1 and RF2) and not on base pairing with an RNA anticodon.
- Recycling uses **RRF and EF-G** (with IF3 in bacteria) or **ABCE1** (in eukaryotes and archaea) to split the ribosome into subunits.
- Termination is not perfectly efficient. Stop codon **readthrough** and **recoding** (selenocysteine, pyrrolysine) occur at defined frequencies, and premature termination codons trigger mRNA surveillance (**nonsense-mediated decay**, NMD, in eukaryotes).

### Overview of the Termination Problem

The ribosome must solve four problems at the end of an open reading frame:

1. **Distinguish stop codons from sense codons.** A near-cognate tRNA can pair with a sense codon that differs by one nucleotide from a stop codon, so the factor must discriminate between a stop codon and a similar sense codon with high accuracy.
2. **Convert the peptidyl transferase reaction from aminolysis to hydrolysis.** During elongation the PTC joins the nascent chain to an amine (the A-site aminoacyl-tRNA). During termination it must use water as the nucleophile instead.
3. **Release the protein without releasing it too early.** Premature release of truncated proteins wastes energy and can produce toxic fragments.
4. **Free the ribosome and mRNA.** The post-termination complex still holds mRNA, a deacylated tRNA in the P site, and the release factor in the A site. Recycling must remove these components and separate the subunits.

### The Stop Codons

| Stop codon | Name | Bacterial recognition | Eukaryotic recognition |
| --- | --- | --- | --- |
| UAA | Ochre | RF1 or RF2 | eRF1 |
| UAG | Amber | RF1 | eRF1 |
| UGA | Opal (umber) | RF2 | eRF1 |

The stop codons are not used with equal frequency. UAA is most common in highly expressed bacterial genes, while UGA is more common in some genomes with high GC content (the distribution varies by organism). In *E. coli*, UAA is the most frequently used stop codon, and UAA followed by a U (the "UAAU" tetranucleotide) is among the most efficient termination signals. The nucleotide immediately 3′ of the stop codon (position +4) influences termination efficiency, and its identity affects the frequency of readthrough. In eukaryotes, a cytosine at +4 is associated with higher readthrough for UGA (for example, the UGA-C context).

**Reduced codon table variants.** Some organisms use variant genetic codes in which a standard stop codon encodes an amino acid. For example, in *Mycoplasma* species UGA encodes tryptophan, and in several ciliates UAA and UAG encode glutamine. In such organisms, the release factors have changed specificity or the number of stop codons is reduced.

### Release Factors

#### Class I: Stop Codon Decoding and Peptidyl-tRNA Hydrolysis

| Feature | RF1 (bacteria) | RF2 (bacteria) | eRF1 (eukaryotes) | aRF1 (archaea) |
| --- | --- | --- | --- | --- |
| Stop codons recognized | UAA, UAG | UAA, UGA | UAA, UAG, UGA | UAA, UAG, UGA |
| Size (approximate) | About 40 kDa | About 41 kDa | About 49 kDa | Similar to eRF1 |
| Peptide anticodon | PxT (Pro-x-Thr) | SPF (Ser-Pro-Phe) | TASNIKS and YxCxxxF (N-terminal domain motifs) | Similar to eRF1 |
| Catalytic motif | GGQ | GGQ | GGQ | GGQ |
| Shape | tRNA-like L-shape, four domains | tRNA-like L-shape, four domains | Y-shaped, three domains (N, M, C) | Similar to eRF1 |

Release factors are **molecular mimics of tRNA**. The domain that reads the stop codon in the decoding center of the small subunit and the domain that carries the GGQ motif in the PTC of the large subunit are separated by a distance of about 75 Å, which matches the distance between the anticodon and the acceptor end of a tRNA (the same geometry that tRNAs satisfy). The RF therefore occupies the A site as a protein-based tRNA analog.

**Peptide anticodon and the stop codon pocket.** In bacterial RF1 and RF2, the recognition loop contacts the first two stop codon positions through amino acid side chains. Selectivity between purines at the second and third positions arises from specific hydrogen bonds. For example, a Thr residue in the PxT motif of RF1 reads the second adenine of UAA and UAG, and the SPF motif in RF2 reads UGA through contacts with the second guanine. In eukaryotic eRF1, the N-terminal domain contains conserved motifs (including the TASNIKS and YxCxxxF loops) that together recognize all three stop codons by remodeling the mRNA in the decoding center. In the eRF1-bound ribosome, the mRNA stop codon adopts a compact, U-turn conformation, and the +4 nucleotide is pulled into the decoding site, which allows the first nucleotide (always U) and the other positions to be read in a pocket made up of eRF1 residues and 18S rRNA nucleotides. The pocket arrangement explains why only the three canonical stop codons are accepted.

#### Class II: GTPase Release Factors

| Feature | Bacterial RF3 | Eukaryotic eRF3 |
| --- | --- | --- |
| Family | Translational GTPase (related to EF-Tu and EF-G) | Translational GTPase (related to eEF1A) |
| Nucleotide binding | Binds GDP tightly, exchanged for GTP on the ribosome | Binds GTP in complex with eRF1 |
| Role | Recycles RF1 and RF2 off the ribosome, speeds up termination | Stimulates eRF1 activity and increases efficiency and accuracy of release |
| Essential | Not essential in *E. coli* (many bacteria lack RF3) | Essential |
| GEF | The ribosome itself acts as the exchange factor (with the pre-termination complex) | Not required in the same way |
| Additional role | Not applicable | Interacts with poly(A)-binding protein (PABP) through the PAM2 motif, which couples termination to mRNA 3′-end features |

In bacteria, RF3·GDP binds the ribosome after peptide release, the ribosome promotes exchange of GDP for GTP, and RF3·GTP then triggers dissociation of RF1 or RF2. Hydrolysis of GTP by RF3 releases RF3 itself. In eukaryotes, eRF3·GTP and eRF1 form a ternary complex that binds the ribosome together. GTP hydrolysis by eRF3 is followed by dissociation of eRF3 and accommodation of eRF1 into the PTC. Accommodation then permits peptide release. This design provides a proofreading-like checkpoint that improves discrimination between stop and sense codons.

### Stages of Termination (Bacteria)

1. **Arrival at a stop codon.** The elongation cycle proceeds until the stop codon enters the A site. No tRNA can bind it with high affinity, and a bacterial RF (RF1 or RF2) binds the A site, sometimes with RF3.
2. **Codon recognition.** The peptide anticodon of the RF reads the stop codon. Specific recognition triggers a conformational change in the RF that moves its GGQ-bearing domain into the PTC.
3. **Peptide release.** The GGQ loop, positioned next to the 3′ end of the P-site tRNA, helps coordinate a water molecule for nucleophilic attack on the ester bond of the peptidyl-tRNA. The nascent polypeptide is released into the exit tunnel and leaves through it.
4. **RF3-mediated RF release.** RF3·GTP binds, promotes subunit rotation, and drives release of RF1 or RF2. RF3 then hydrolyzes GTP and leaves.
5. **Post-termination complex (post-TC).** The ribosome still contains mRNA and a deacylated tRNA in the P site.
6. **Recycling.** RRF and EF-G·GTP split the subunits, with IF3 preventing their reassociation and removing the tRNA and mRNA.

```mermaid
flowchart TD
    A["Ribosome reaches stop codon in A site"] --> B["RF1 or RF2 binds A site; peptide anticodon reads stop codon"]
    B --> C{"Stop codon correctly recognized?"}
    C -- "No: near-cognate sense codon" --> D["RF rejected; elongation continues"]
    C -- "Yes" --> E["RF domain 3 with GGQ motif swings into PTC"]
    E --> F["Water-mediated hydrolysis of peptidyl-tRNA ester bond"]
    F --> G["Nascent polypeptide released via exit tunnel"]
    G --> H["RF3·GDP binds; GDP-GTP exchange on ribosome"]
    H --> I["RF3·GTP triggers rotation; RF1/RF2 dissociates"]
    I --> J["GTP hydrolysis; RF3·GDP released"]
    J --> K["Post-termination complex: mRNA, deacylated P-site tRNA, 70S"]
    K --> L["RRF + EF-G·GTP split subunits; IF3 binds 30S"]
    L --> M["Free 30S and 50S ready for new initiation"]
```

### Stages of Termination (Eukaryotes)

1. **Stop codon in the A site.** eRF1 in a ternary complex with eRF3·GTP binds the A site, with eRF1 reading the stop codon through its N-terminal domain.
2. **GTP hydrolysis by eRF3.** Correct codon recognition stimulates GTP hydrolysis by eRF3 (mediated by contacts with the sarcin–ricin loop of 28S rRNA), and eRF3·GDP dissociates (or is repositioned).
3. **Accommodation of eRF1.** After eRF3 leaves, the M domain of eRF1, carrying the GGQ motif, swings into the PTC.
4. **Peptide release.** The GGQ loop (with the glutamine side chain methylated at the backbone amide-bearing Gln in many species by the methyltransferase HEMK2/N6AMT1–TRMT112) positions water for hydrolysis of the ester bond.
5. **ABCE1 recruitment.** The ATPase **ABCE1** (Rli1 in yeast) binds the ribosome, in part displacing eRF3 as it engages the factor-binding region.
6. **Subunit splitting.** ATP binding to ABCE1 triggers closure of its nucleotide-binding domains and drives dissociation of the 60S subunit from the 40S, with eRF1 remaining bound for a time. ATP hydrolysis then resets ABCE1.
7. **Release of tRNA and mRNA.** Factors (including eIF1, eIF1A, eIF3, and others) and the **ABCE1/eRF1** cascade promote removal of the deacylated tRNA and mRNA from the 40S, a step often termed **post-termination complex recycling**.

| Step | Bacteria | Eukaryotes |
| --- | --- | --- |
| Stop codon reader and hydrolysis factor | RF1 or RF2 | eRF1 |
| GTPase accessory factor | RF3 | eRF3 |
| Energy-requiring recycling factors | RRF + EF-G (GTP), IF3 | ABCE1 (ATP), plus initiation factors eIF3, eIF1, eIF1A |
| Product of recycling | 30S + 50S | 40S + 60S |
| mRNA 3′ end coupling | Not defined | eRF3–PABP interaction |

### The Chemistry of Peptide Release

During elongation, the nucleophile attacking the P-site peptidyl-tRNA ester is an amine. During termination it is water. The reaction is:

$$\text{peptidyl-tRNA} + \text{H}_2\text{O} \rightarrow \text{tRNA-OH} + \text{peptide-COOH}$$

The glutamine of the GGQ motif is a key element: its backbone amide (and in some descriptions, its side chain) positions a water molecule for attack on the ester carbonyl carbon, and the 2′-OH of A76 of the P-site tRNA participates in a proton shuttle, as in peptide bond formation. [The detailed mechanism, including which groups act as general base, remains under active investigation.] Replacing the glutamine with other residues (for example, GGA or GGN) severely reduces peptide release, even though the factor can still read the stop codon.

Conserved nucleotides in 23S rRNA (A2451, U2506, and U2585, *E. coli* numbering) help to orient the substrate and the water molecule, and U2585 and A2602 change conformation upon RF binding. Because the PTC is an RNA catalytic center and release factors are proteins that complete it, termination involves both RNA and protein partners.

**Energetics.** Hydrolysis of the peptidyl-tRNA ester is strongly favorable, since the ester bond has a standard free energy of hydrolysis of about −29 kJ/mol (an approximate value that depends on conditions). The energy from GTP (RF3, eRF3) and ATP (ABCE1) hydrolysis is used for speed, factor recycling, and subunit splitting, and not for the chemistry of peptide release itself.

### Fidelity of Stop Codon Recognition

Release factors discriminate stop codons from sense codons with an error rate of roughly $10^{-5}$ or lower for premature termination (values depend on codon context and organism). This is more accurate than the average tRNA selection error of about $10^{-3}$ to $10^{-4}$. Two mechanisms contribute:

- **Structural exclusion.** The recognition pocket (peptide anticodon in bacteria and eRF1 N-domain motifs) accommodates only the three stop codon sequences. Sense codons that differ by one nucleotide are rejected by steric clashes or loss of hydrogen bonds.
- **Kinetic proofreading.** GTP hydrolysis by RF3 or eRF3 separates initial binding from accommodation of the GGQ domain, so incorrect factor binding events can dissociate before hydrolysis of the peptidyl-tRNA.

A simple model for overall termination accuracy is:

$$\varepsilon_{\text{term}} \approx \varepsilon_{\text{recognition}} \times \varepsilon_{\text{accommodation}}$$

and, as for elongation, the product of independent checkpoints is smaller than either alone.

**Competition between release factors and near-cognate tRNAs.** The probability that a ribosome at a stop codon is terminated rather than read through is approximately:

$$P_{\text{termination}} = \frac{k_{\text{RF}}[\text{RF}]}{k_{\text{RF}}[\text{RF}] + k_{\text{tRNA}}[\text{nc-tRNA}]}$$

where $k_{\text{RF}}[\text{RF}]$ is the effective rate of productive release factor action and $k_{\text{tRNA}}[\text{nc-tRNA}]$ is the effective rate at which a near-cognate tRNA decodes the stop codon. Readthrough frequency is $1 - P_{\text{termination}}$. In typical cellular conditions, readthrough is on the order of $10^{-3}$ to $10^{-2}$ in contexts that favor it, and much lower in efficient termination contexts (illustrative; real values vary by codon, context, and organism).

### Ribosome Recycling

After peptide release, the ribosome is still bound to mRNA, a deacylated P-site tRNA, and (briefly) a release factor. Recycling must dissociate the subunits to free them for initiation.

#### Bacterial Recycling

| Factor | Role |
| --- | --- |
| **RRF** (ribosome recycling factor, about 20 kDa) | A tRNA-like L-shaped protein that binds the A site of the post-termination ribosome, with domain 1 near the PTC and domain 2 toward the 30S |
| **EF-G·GTP** | Binds with RRF, and GTP hydrolysis drives subunit splitting by moving RRF and disrupting intersubunit bridge B2a |
| **IF3** | Binds the 30S after splitting, prevents rejoining of the 50S, and promotes release of deacylated tRNA and mRNA |
| **RF3** (in some models) | Helps release RF1 and RF2 before recycling |

The sequence is: EF-G and RRF split the 70S into 50S and the 30S (still bound to tRNA and mRNA), and IF3 releases the remaining tRNA and mRNA. The exact order in which tRNA and mRNA leave remains debated. [The identity of the energetic step that drives splitting (GTP hydrolysis versus factor binding) is still discussed.]

#### Eukaryotic and Archaeal Recycling

| Factor | Role |
| --- | --- |
| **ABCE1** (Rli1 in yeast, aABCE1 in archaea) | ATP-binding cassette protein with two nucleotide-binding domains and an iron–sulfur cluster domain. Binds the factor-binding site, and ATP-dependent closing drives splitting of the 80S into 60S and 40S |
| **eRF1** | Stimulates the ATPase activity of ABCE1 and remains bound during splitting |
| **eIF3, eIF1, eIF1A** | Bind the 40S after splitting, prevent rejoining of the 60S, and assist in removing tRNA and mRNA |
| **eIF6** | Binds the free 60S and prevents premature subunit joining (and has additional roles in biogenesis) |
| **DENR–MCT-1** | Helps release tRNA and mRNA from the 40S after splitting, and promotes reinitiation after short uORFs |
| **Ligatin (eIF2D)** | Involved in release of deacylated tRNA in some contexts |

ABCE1 is one of the most conserved proteins across archaea and eukaryotes, and it also couples termination to recycling and initiation, because it remains on the 40S and can interact with initiation factors (eIF2, eIF3) in the early stages of initiation.

```mermaid
flowchart TD
    A["Peptide released; post-termination complex"] --> B{"Domain of life"}
    B -- "Bacteria" --> C["RRF binds A site; EF-G·GTP binds"]
    C --> D["GTP hydrolysis; intersubunit bridges break"]
    D --> E["50S released; 30S still holds mRNA and tRNA"]
    E --> F["IF3 binds 30S; tRNA and mRNA released"]
    B -- "Eukaryotes and archaea" --> G["ABCE1·ATP binds with eRF1/aRF1 present"]
    G --> H["ATP-driven closure of ABCE1 nucleotide-binding domains"]
    H --> I["60S released; 40S still holds mRNA and tRNA"]
    I --> J["eIF3, eIF1, eIF1A, DENR-MCT-1 remove tRNA and mRNA"]
    F --> K["Free subunits enter initiation"]
    J --> K
```

### Structure of the Termination Complex

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img" aria-labelledby="termTitle" font-family="sans-serif">
<title id="termTitle">Release Factor as a tRNA Mimic in the A Site (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Release Factor as a tRNA Mimic in the A Site (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.08">
<rect x="60" y="60" width="300" height="150" rx="16" />
<rect x="60" y="230" width="300" height="140" rx="16" />
<rect x="440" y="60" width="260" height="150" rx="16" />
<rect x="440" y="230" width="260" height="140" rx="16" />
</g>
<g stroke="currentColor" stroke-width="3" fill="none">
<line x1="100" y1="300" x2="320" y2="300" />
<path d="M200 115 L200 225" />
<path d="M480 135 L480 265" />
<path d="M660 135 L660 265" />
</g>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.3">
<rect x="190" y="105" width="20" height="95" rx="6" />
<rect x="245" y="105" width="20" height="95" rx="6" fill-opacity="0.12" />
<rect x="470" y="105" width="20" height="95" rx="6" />
<rect x="650" y="105" width="20" height="95" rx="6" fill-opacity="0.12" />
<rect x="185" y="262" width="30" height="30" rx="4" />
<rect x="225" y="262" width="30" height="30" rx="4" />
<rect x="265" y="262" width="30" height="30" rx="4" />
<rect x="525" y="262" width="30" height="30" rx="4" />
<rect x="565" y="262" width="30" height="30" rx="4" />
<rect x="605" y="262" width="30" height="30" rx="4" />
</g>
<g fill="currentColor" font-size="12" text-anchor="middle">
<text x="210" y="80" font-weight="bold">Elongation: aa-tRNA in A site</text>
<text x="210" y="96" font-size="11">CCA end with amino acid at PTC</text>
<text x="210" y="225" font-size="11">anticodon pairs with codon</text>
<text x="210" y="340" font-size="11">sense codon</text>
<text x="570" y="80" font-weight="bold">Termination: release factor in A site</text>
<text x="570" y="96" font-size="11">GGQ loop at PTC</text>
<text x="570" y="225" font-size="11">peptide anticodon reads stop codon</text>
<text x="570" y="340" font-size="11">stop codon (UAA, UAG, UGA)</text>
<text x="210" y="395" font-size="12" font-weight="bold">tRNA: anticodon to CCA distance about 75 Å</text>
<text x="570" y="395" font-size="12" font-weight="bold">RF: recognition loop to GGQ distance about 75 Å</text>
<text x="380" y="440" font-size="11">Schematic: domain shapes and sizes are simplified and not to scale</text>
</g>
</svg>

Key structural observations from crystal and cryo-EM structures of termination complexes (including *Thermus thermophilus* 70S–RF1/RF2 complexes and human 80S–eRF1–eRF3 complexes):

- The release factor binds the A site in a position almost identical to that of a tRNA, with its stop-codon-reading domain contacting the decoding center nucleotides (A1492, A1493, G530 in bacteria, with equivalent positions in 18S rRNA).
- When the stop codon is read, A1492 and A1493 flip out of helix 44 as in tRNA decoding, but the contacts to the mRNA come from the factor and not from a codon–anticodon helix.
- The GGQ loop sits at the PTC close to the ester linkage of the P-site tRNA, and the conserved PTC nucleotides rearrange to a conformation that is different from the one used in peptide bond formation, which favors water over the amine as the nucleophile.
- In eukaryotes, the stop codon region of the mRNA is remodeled, with the +4 nucleotide drawn into the decoding site by contacts with eRF1 (such a rearrangement helps explain why codon context at +4 influences readthrough efficiency).

### Termination Efficiency, Readthrough, and Recoding

#### Context Effects

Several features determine how efficiently a stop codon terminates translation:

- **Nucleotide at +4.** Pyrimidines or purines at +4 modulate readthrough in a codon-dependent fashion.
- **Upstream sequences.** The last codons of the ORF and the identity of the P-site tRNA affect release factor binding.
- **Downstream mRNA structures.** Stem-loops or pseudoknots can raise readthrough.
- **Concentrations of release factors and near-cognate tRNAs.** Changes in release factor levels or in suppressor tRNA availability shift the balance toward termination or readthrough.
- **3′ UTR environment (eukaryotes).** The distance between the stop codon and the poly(A) tail, and the PABP–eRF3 interaction, influence efficiency. Termination at a stop codon located far from the poly(A) tail is less efficient and can trigger decay.

#### Stop Codon Readthrough

Readthrough happens when a near-cognate tRNA (or a suppressor tRNA) decodes a stop codon, and the ribosome continues into the 3′ UTR (or the downstream region), producing a C-terminally extended protein. Programmed readthrough is used by many viruses, including alphaviruses and tobamoviruses, to produce a small fraction of extended protein products at defined ratios. Cellular examples exist in eukaryotes, including the extension of some proteins that alter localization (such as peroxisomal targeting signal exposure). [The frequency of functional readthrough among human genes is still under study.]

Therapeutic readthrough compounds such as **aminoglycosides** (for example, gentamicin and G418) and the non-aminoglycoside **ataluren** have been studied as ways to suppress premature termination codons in genetic diseases (for example, cystic fibrosis and Duchenne muscular dystrophy), with variable and context-dependent efficacy in clinical trials.

#### Recoding of Stop Codons

| Recoding event | Codon | Mechanism |
| --- | --- | --- |
| **Selenocysteine (Sec)** | UGA | A SECIS element in the mRNA (in the 3′ UTR in eukaryotes, adjacent to the codon in bacteria) and a dedicated elongation factor (SelB in bacteria, EFSec with SBP2 in eukaryotes) deliver Sec-tRNA^Sec^ and compete with RF2 or eRF1 |
| **Pyrrolysine (Pyl)** | UAG | PylRS/tRNA^Pyl^ pair in certain archaea and bacteria, with context features that favor suppression over termination |
| **Non-canonical amino acids (genetic code expansion)** | UAG (amber) | An orthogonal aminoacyl-tRNA synthetase/tRNA pair suppresses the amber codon. Deleting RF1 (for example, in recoded *E. coli* strains) improves efficiency |

### Quality Control at Termination

#### Nonsense-Mediated Decay (NMD)

In eukaryotes, a stop codon located far upstream of the normal 3′ end (a **premature termination codon**, PTC) triggers **nonsense-mediated decay**. In mammals, one common trigger is a stop codon located more than about 50–55 nucleotides upstream of the last exon–exon junction, where an exon junction complex (EJC) remains bound downstream of the termination site. UPF1, UPF2, UPF3B, and the SMG proteins (SMG1, SMG5–7) then mediate decay of the mRNA. A second route depends on a long 3′ UTR, in which inefficient termination due to the distance from PABP promotes UPF1 recruitment. NMD removes defective mRNAs and also regulates the levels of some normal transcripts.

#### Non-Stop Decay and No-Go Decay

| Pathway | Trigger | Key factors | Outcome |
| --- | --- | --- | --- |
| **Non-stop decay** | mRNA lacks a stop codon (for example, premature polyadenylation inside an ORF), so the ribosome translates into the poly(A) tail | Ski complex, Ski7/HBS1L, exosome, and the Dom34/Pelota–Hbs1 system | The mRNA is degraded and the ribosome is rescued |
| **No-go decay** | Ribosome stalled by strong mRNA structure, a rare codon cluster, or a damaged mRNA | Dom34/Pelota, Hbs1, ABCE1, and endonucleolytic cleavage | The mRNA is cleaved and the ribosome subunits are separated |
| **Ribosome-associated quality control (RQC)** | Stalled ribosomal subunit with nascent chain after splitting | Listerin (Ltn1), NEMF (Rqc2), VCP/p97 | The nascent chain is ubiquitinated and degraded, and in yeast and mammals can be modified by C-terminal Ala/Thr (CAT) tails |

#### Bacterial Rescue Systems

Bacteria also encounter ribosomes stalled at the 3′ end of mRNAs that lack a stop codon. The main rescue systems are:

- **tmRNA–SmpB (trans-translation).** The tmRNA has both a tRNA-like and an mRNA-like domain. It enters the A site of the stalled ribosome, adds an Ala to the nascent chain, and moves the ribosome onto a short ORF in the tmRNA, which ends with a stop codon and adds a degradation tag (the ssrA tag, ANDENYALAA in *E. coli*) to the protein.
- **ArfA (alternative ribosome-rescue factor A).** Recruits RF2 to a ribosome stalled on a truncated mRNA, which hydrolyzes the peptidyl-tRNA without a stop codon.
- **ArfB (YaeJ).** Has a GGQ domain that releases the peptide from the stalled ribosome independently of release factors and codon recognition.

### Termination in Organelles and Archaea

- **Archaea.** aRF1 (eRF1 homolog) reads all three stop codons, and aEF1A (the eEF1A homolog) with an eRF3-like function stimulates it in some species. Recycling uses aABCE1. The mechanism is eukaryote-like.
- **Mammalian mitochondria.** Termination uses **mtRF1a** (reads UAA and UAG) with a GGQ motif, and **mtRF1** (also called MTRF1) has been proposed to handle the AGA and AGG codons that serve as stop codons in the human mitochondrial code, though the mechanism for AGA/AGG termination appears to involve −1 frameshifting by the ribosome so that UAG is placed in the A site. [This remains under study.] Recycling uses mtRRF and mtEF-G2.
- **Chloroplasts.** Use bacteria-like RF1/RF2/RF3/RRF homologs.

### Antibiotics, Toxins, and Chemical Modulators

| Agent | Target | Effect on termination |
| --- | --- | --- |
| Puromycin | PTC A site | Mimics the 3′ end of aminoacyl-tRNA, accepts the nascent chain, and causes premature release (this occurs through aminolysis, not hydrolysis) |
| Aminoglycosides (G418, gentamicin) | Decoding center (h44 of 16S rRNA, or 18S rRNA equivalent) | Reduce discrimination and promote stop codon readthrough |
| Ataluren (PTC124) | Reported to affect near-cognate tRNA pairing at premature stop codons | Increases readthrough in some assays. [Mechanism and clinical efficacy are debated.] |
| Fusidic acid | EF-G | Traps EF-G on the ribosome after GTP hydrolysis and blocks recycling in bacteria |
| Viomycin | Intersubunit bridge B2a region | Blocks translocation and inhibits ribosome recycling |
| Hygromycin B | Decoding center | Affects translocation and recycling in some systems |
| Blasticidin S, sparsomycin | PTC | Can interfere with peptide release in some systems |
| Ricin, α-sarcin | Sarcin–ricin loop of 28S rRNA | Block GTPase activation of eRF3 and other factors |

### Experimental Methods

| Method | What it reveals |
| --- | --- |
| In vitro release assays (using [³⁵S]fMet-tRNA or formylmethionyl-peptidyl-tRNA with a stop codon) | Rate and efficiency of peptide release and the effects of factor mutations |
| Rapid kinetics (quench flow, stopped flow) | Rate constants of release factor binding, hydrolysis, and RF3-mediated dissociation |
| Single-molecule FRET and ZMW fluorescence | Real-time dynamics of factor binding, subunit rotation, and recycling |
| Cryo-EM and X-ray crystallography | Structures of ribosomes with RF1, RF2, RF3, eRF1, eRF3, ABCE1, and recycling intermediates |
| Ribosome profiling (Ribo-seq) | Ribosome density at stop codons, which gives termination dwell times and sites of readthrough |
| Dual-luciferase or fluorescent reporter assays | Readthrough frequency in different codon contexts |
| Toeprinting | Positions of ribosomes at stop codons in vitro |
| Mass spectrometry of C-terminal extensions | Identification of products of readthrough |
| Genetic selection (suppressor mutations, amber suppressors) | Identification of factors that affect termination and discrimination |

**Example**

The script below finds the first in-frame stop codon in an mRNA, reports its +4 context, classifies which bacterial release factor recognizes it, and estimates the fractional readthrough from illustrative competition rates. The rate constants are illustrative values and not measurements for a specific system.

```python
STOPS = {"UAA", "UAG", "UGA"}
BACTERIAL_RF = {"UAA": "RF1 or RF2", "UAG": "RF1", "UGA": "RF2"}


def find_stop(mrna, start=0):
    """Return (index, codon) of the first in-frame stop codon at or after start."""
    for i in range(start, len(mrna) - 2, 3):
        codon = mrna[i:i + 3]
        if codon in STOPS:
            return i, codon
    return None, None


def readthrough_fraction(k_rf, rf_conc, k_nc, nc_conc):
    """Fraction of ribosomes that read through, from competition between
    release factor action and a near-cognate (or suppressor) tRNA."""
    rate_rf = k_rf * rf_conc
    rate_nc = k_nc * nc_conc
    p_term = rate_rf / (rate_rf + rate_nc)
    return 1.0 - p_term


mrna = "AUGGCUAAAGAAUUCGGCUAGCAUGAA"   # AUG GCU AAA GAA UUC GGC UAG CAU GAA
idx, stop = find_stop(mrna, 0)

print(f"First in-frame stop: {stop} at position {idx} (0-based)")
print(f"Nucleotide at +4 (immediately 3' of the stop): {mrna[idx + 3] if idx + 3 < len(mrna) else 'none'}")
print(f"Recognized in bacteria by: {BACTERIAL_RF[stop]}")

# Illustrative competition parameters
k_rf, rf_conc = 1.0e6, 1.0e-6      # M^-1 s^-1 and M
k_nc, nc_conc = 1.0e4, 1.0e-7      # M^-1 s^-1 and M
rt = readthrough_fraction(k_rf, rf_conc, k_nc, nc_conc)
print(f"Illustrative readthrough fraction: {rt:.2e}")
print(f"Illustrative termination efficiency: {1 - rt:.4f}")
```

**Output**



```
First in-frame stop: UAG at position 18 (0-based)
Nucleotide at +4 (immediately 3' of the stop): C
Recognized in bacteria by: RF1
Illustrative readthrough fraction: 1.00e-03
Illustrative termination efficiency: 0.9990
```

The mRNA is read as AUG GCU AAA GAA UUC GGC UAG, so the first in-frame stop is the UAG at 0-based position 18. The +4 nucleotide is the C of the following CAU codon. UAG is recognized by RF1 in bacteria and by eRF1 in eukaryotes. With the illustrative parameters, the release factor's effective rate ($1\ \text{s}^{-1}$) is 1,000-fold larger than the near-cognate rate ($10^{-3}\ \text{s}^{-1}$), which gives a readthrough fraction near $10^{-3}$. Real readthrough values depend on the codon, its context, and the cellular concentrations of release factors and competing tRNAs.

### Diseases and Therapeutic Relevance

| Area | Examples |
| --- | --- |
| Genetic diseases from premature termination codons | About 10–15% of disease-causing mutations in many genetic disorders introduce nonsense codons (for example, in cystic fibrosis, Duchenne muscular dystrophy, and some forms of β-thalassemia), which motivates readthrough therapy and NMD modulation |
| NMD and cancer | Tumor suppressor genes with truncating mutations may be silenced by NMD, and NMD modulation is being studied as a therapeutic approach |
| Ribosome recycling and cancer | ABCE1 is overexpressed in some tumors, and altered recycling affects reinitiation and translation of uORF-containing mRNAs |
| Mitochondrial translation disorders | Mutations in mitochondrial release factors and recycling factors (such as *MTRF1L* and *GFM2*) have been linked to mitochondrial disease |
| Antibiotic development | Release factors and RRF are not the targets of widely used drugs, although they have been proposed as targets. Fusidic acid inhibits EF-G-dependent recycling in some bacteria |
| Synthetic biology | Recoded organisms lacking RF1 and with reassigned UAG codons support incorporation of non-canonical amino acids at high efficiency |

### Common Misconceptions

- **There is no tRNA for the stop codons.** Release factors read stop codons, and the exceptions (suppressor tRNAs, near-cognate misreading) cause readthrough.
- **Release factors do not read stop codons by base pairing.** They use a peptide anticodon, a protein-based recognition structure.
- **GTP hydrolysis by RF3 or eRF3 is not the source of energy for peptide release.** The chemistry is driven by the ester bond itself, and the GTPase activity increases speed and accuracy.
- **Termination does not end when the protein is released.** The ribosome must still be recycled, and failure to recycle prevents reuse of the subunits and can lead to reinitiation or stalled complexes.
- **Eukaryotes do not use two separate release factors for stop codon recognition.** A single factor, eRF1, reads all three stop codons.
- **Stop codons are not always stops.** Context-dependent recoding allows UGA, UAG, and in some organisms other stop codons to encode amino acids.
- **A premature stop codon does not always produce a truncated protein.** In eukaryotes the mRNA is often degraded by NMD before extensive translation.

**Conclusion**

Translation termination converts a ribosome carrying a completed nascent chain into free subunits and a released protein. Release factors act as tRNA mimics: a recognition domain reads the stop codon in the decoding center, and the conserved GGQ motif reaches the peptidyl transferase center and promotes hydrolysis of the peptidyl-tRNA ester. GTPase factors (RF3 and eRF3) improve speed and accuracy, and recycling factors (RRF with EF-G and IF3 in bacteria, and ABCE1 with initiation factors in eukaryotes and archaea) split the post-termination complex. Competition between release factors and near-cognate tRNAs sets the readthrough frequency, and cells exploit this competition for recoding. Surveillance pathways (NMD, non-stop decay, no-go decay, RQC, and tmRNA-based rescue) handle aberrant termination events. These mechanisms ensure that proteins have the correct C-termini, that ribosomes return to the initiation pool, and that defective mRNAs are removed, and they provide targets for readthrough therapies and synthetic biology.

**Related Topics**

- Translation elongation and the decoding of sense codons
- Translation initiation and ribosome recycling for reinitiation
- Ribosome structure and the peptidyl transferase center
- Nonsense-mediated mRNA decay and mRNA surveillance
- Ribosome-associated quality control and ribosome collisions
- Selenocysteine and pyrrolysine incorporation
- Stop codon readthrough and nonsense suppression therapies
- Genetic code expansion and recoded organisms
- tmRNA and bacterial ribosome rescue pathways
- Mitochondrial translation and its release factors
- Ribosome-targeting antibiotics and resistance