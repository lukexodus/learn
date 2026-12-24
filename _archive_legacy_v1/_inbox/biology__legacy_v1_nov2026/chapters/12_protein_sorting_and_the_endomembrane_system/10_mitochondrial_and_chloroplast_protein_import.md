## Mitochondrial and Chloroplast Protein Import


### Overview

Mitochondria and chloroplasts descend from bacterial endosymbionts, but most of their proteins are now encoded in the nucleus and made on cytosolic ribosomes. The organelles therefore need import machinery with three jobs:

1. **Recognize** the right precursor proteins in the cytosol.
2. **Translocate** them across one or two limiting membranes.
3. **Sort** them to the correct sub-compartment: outer membrane, intermembrane space (IMS), inner membrane, matrix or stroma, or thylakoid.

Scale illustrates the problem:

- Human mitochondrial DNA encodes 13 proteins, and yeast mitochondrial DNA about 8. The rest of the mitochondrial proteome (roughly 1,100 human proteins in MitoCarta3.0, about 1,000 in yeast) is imported.
- The plastid genome of most land plants encodes roughly 80–90 proteins, while the chloroplast proteome is on the order of 2,000–3,000 proteins in *Arabidopsis*. More than 95% of chloroplast proteins are therefore imported.

Component names below follow *Saccharomyces cerevisiae* for mitochondria and *Arabidopsis*/pea for chloroplasts, with human orthologs noted where relevant. Details differ between species and cell types.

**Key Points**

- Mitochondrial precursors usually carry a cleavable N-terminal **presequence**: an amphipathic α-helix that is positively charged and low in acidic residues. Chloroplast precursors carry a **transit peptide (cTP)**: unstructured, rich in Ser/Thr, and low in acidic residues.
- Both organelles import mostly post-translationally, with precursors held in a translocation-competent, loosely folded state by chaperones. A subset of mitochondrial precursors is imported co-translationally.
- Mitochondrial outer-membrane entry uses a single translocase, **TOM**. The inner membrane has two translocases, **TIM23** (presequence pathway) and **TIM22** (carrier pathway). Separate machineries handle β-barrel proteins (**SAM**), cysteine-rich IMS proteins (**MIA40**), and outer-membrane α-helical proteins (**MIM**/MTCH2).
- Chloroplasts use **TOC** (outer envelope) and **TIC** (inner envelope) translocons. Thylakoid targeting adds four routes: cpSec1, cpTat, cpSRP/Alb3 and spontaneous insertion.
- Energetics differ. Mitochondrial presequence import needs the inner-membrane potential $\Delta\psi$ plus matrix ATP. Chloroplast envelope import is driven by GTP and ATP and has not been shown to need an electrical potential. Thylakoid Tat transport is driven by the pH gradient.
- Defects cause human disease (Mohr–Tranebjærg syndrome, Sengers syndrome, DCMA, early-onset Parkinson's disease via PINK1) and albino or pale phenotypes in plants.

### Organelle Architecture and Targeting Destinations

| Organelle | Compartments that receive imported proteins | Typical destination examples |
| --- | --- | --- |
| Mitochondrion | Outer membrane (OM), IMS, inner membrane (IM; inner boundary and cristae), matrix | Porin/VDAC and Tom40 (OM); cytochrome c, small TIM proteins (IMS); ADP/ATP carrier (IM); Hsp60, TCA enzymes (matrix) |
| Chloroplast | Outer envelope (OE), IMS, inner envelope (IE), stroma, thylakoid membrane, thylakoid lumen | Toc75 (OE); Tic110 (IE); Rubisco small subunit (stroma); LHCPs (thylakoid membrane); plastocyanin, PsbO (lumen) |

### Targeting Signals

| Signal | Location | Key features | Destination and pathway |
| --- | --- | --- | --- |
| Cleavable mitochondrial presequence | N-terminus | About 15–50 residues; amphipathic α-helix with a basic face and a hydrophobic face; few or no Asp/Glu; typically cleaved by MPP | Matrix or inner membrane through TOM then TIM23 |
| Internal signals of carrier proteins | Internal, not cleaved | Hydrophobic transmembrane segments with flanking features; recognized by Tom70 | Inner membrane through TOM, small TIMs, TIM22 |
| IMS cysteine motifs | Internal | Twin CX₃C or twin CX₉C patterns, plus a hydrophobic sorting signal that binds MIA40 | IMS through TOM then MIA40 |
| β-signal | Last β-strand of β-barrel proteins | Conserved polar and hydrophobic residue pattern recognized by Sam35 | Outer membrane through TOM, small TIMs, SAM |
| Signal-anchor and tail-anchor (TA) segments | N-terminal or C-terminal transmembrane domain | Moderately hydrophobic transmembrane segment with positively charged flanks | Outer membrane through MIM or MTCH2 (animals) |
| Chloroplast transit peptide (cTP) | N-terminus | About 20–120 residues (often ~50–60); enriched in Ser/Thr/Pro; few acidic residues; unstructured in solution; weak consensus near the cleavage site, (V/I)-X-(A/C)↓A | Stroma through TOC then TIC |
| Bipartite signal | cTP followed by a thylakoid signal | cTP removed in the stroma, exposing a thylakoid signal peptide | Thylakoid lumen or membrane |
| Outer-envelope signals | Internal or transmembrane | Often no cleavable cTP; signal-anchor and β-barrel signals | Outer envelope |

**Key Points**

- Presequences and cTPs do not share a strict consensus sequence. Recognition depends on physicochemical properties (charge distribution, amphipathicity, hydroxylated-residue content) and on how well the signal fits the receptor.
- Statistical differences separate the two classes: mitochondrial presequences are Arg- and hydrophobic-rich, while cTPs are Ser/Thr-rich with fewer Arg. These are tendencies, not absolute rules. Predictors such as TargetP, MitoFates and DeepLoc integrate such features.

### Sorting Logic

```mermaid
flowchart TD
    A["Nuclear-encoded precursor synthesized on cytosolic ribosomes"] --> B{"Targeting information"}
    B -->|"N-terminal presequence: amphipathic and basic"| C["Mitochondrion: TOM then TIM23"]
    B -->|"Internal hydrophobic signals"| D["Mitochondrion: TOM, small TIMs, TIM22"]
    B -->|"Twin CX3C or CX9C cysteines"| E["Mitochondrion: TOM then MIA40"]
    B -->|"Beta-signal"| F["Mitochondrion: TOM, small TIMs, SAM"]
    B -->|"N-terminal transit peptide: Ser/Thr-rich, acidic-poor"| G["Chloroplast: TOC then TIC"]
    B -->|"Ambiguous presequence"| H["Dual targeting to both organelles"]
    C --> I["MPP cleaves presequence in matrix"]
    G --> J["SPP cleaves transit peptide in stroma"]
    J --> K{"Thylakoid signal present?"}
    K -->|Yes| L["cpSec1, cpTat, cpSRP/Alb3, or spontaneous insertion"]
    K -->|No| M["Remains in stroma or inner envelope"]
```

### Mitochondrial Import

#### Cytosolic Preparation of Precursors

Cytosolic chaperones (Hsp70 family, Hsp90, and co-chaperones such as Ydj1) keep precursors unfolded and prevent aggregation. Tightly folded domains hinder translocation, which is why artificially stabilized folded domains such as dihydrofolate reductase (DHFR) bound to methotrexate can trap translocation intermediates. Import is predominantly post-translational. For a subset of precursors, mRNAs localize to the mitochondrial surface and translation is coupled to import.

#### The TOM Complex (Outer Membrane Gateway)

The translocase of the outer membrane (TOM) is the entry point for nearly all imported mitochondrial proteins.

| Subunit | Role |
| --- | --- |
| Tom40 | 19-stranded β-barrel; the protein-conducting channel (pore diameter about 2 nm) |
| Tom22 | Central receptor and organizer of the complex; its cytosolic acidic domain interacts with the basic face of presequences |
| Tom20 | Presequence receptor; binds the hydrophobic face of the amphipathic helix in a groove |
| Tom70 | Receptor for internal signals of multispanning proteins and carriers; docking site for cytosolic Hsp70/Hsp90 |
| Tom5, Tom6, Tom7 | Small subunits that stabilize and assemble the core complex |

The TOM core complex (Tom40, Tom22, Tom5, Tom6, Tom7) is dimeric in recent cryo-EM structures, while holo-complexes also contain Tom20 and Tom70. The presequence is thought to move along an increasingly high-affinity "acid chain" of negatively charged binding sites from the cytosolic receptors to the IMS side of Tom22, and then to Tim50 and Tim23.

#### The Presequence Pathway: TIM23 and the PAM Motor

The presequence translocase (TIM23) transfers precursors across or into the inner membrane.

| Module | Components (yeast; human ortholog in brackets where distinct) | Function |
| --- | --- | --- |
| Channel core | Tim23, Tim17 (TIMM23, TIMM17A/B) | Membrane-embedded, voltage-activated channel; Tim23 N-terminal IMS domain links to the outer membrane |
| Receptor | Tim50 (TIMM50) | IMS receptor that binds the presequence and gates the channel |
| Lateral gate / sorting | Mgr2 (fungal), Tim21 | Controls lateral release of transmembrane segments (stop-transfer); Tim21 interacts with TOM and respiratory-chain supercomplexes |
| Import motor (PAM) | Tim44, mtHsp70 (Ssc1; HSPA9), Pam16 (PAM16/MAGMAS), Pam18 (DNAJC19, DNAJC15), Mge1 (GRPEL1), Pam17 (fungal) | ATP-driven pulling of the polypeptide into the matrix |

**Mechanism in outline**

1. The positively charged presequence crosses the outer membrane through Tom40 and binds Tim50 and the IMS domain of Tim23.
2. The membrane potential $\Delta\psi$ (matrix side negative) pulls the positively charged presequence electrophoretically through the Tim23 channel and activates the channel.
3. Once a stretch of polypeptide emerges in the matrix, Tim44-anchored mtHsp70 binds it. The J-protein Pam18 (with Pam16) stimulates mtHsp70 ATP hydrolysis, which tightens binding. Mge1 exchanges ADP for ATP to release mtHsp70.
4. Two non-exclusive models describe how mtHsp70 drives translocation: a Brownian ratchet that traps spontaneous backward-diffusion-limited movement, and an active power-stroke in which mtHsp70 pulls on the chain.
5. The mitochondrial processing peptidase (MPP) cleaves the presequence. Hsp60/Hsp10 assist folding of the mature protein.

For inner-membrane proteins that carry a hydrophobic stop-transfer segment after the presequence, the TIM23 sorting module arrests translocation and releases the segment laterally into the lipid bilayer. For some proteins (for example classic IMS-exposed cytochrome b₂), the IMS peptidase Imp1/Imp2 then cleaves the remaining sorting signal to release a soluble form.

#### Energetics of Presequence Import

The electrical work of moving a charge $z$ across a potential difference $\Delta\psi$ is

$$\Delta G = zF\Delta\psi$$

where $F = 96.485\ \mathrm{kJ\,V^{-1}\,mol^{-1}}$. With the matrix negative, a single positive charge moving toward the matrix gains free energy (negative $\Delta G$).

| $\Delta\psi$ (matrix relative to IMS) | $\Delta G$ per positive charge |
| --- | --- |
| −120 mV | −11.6 kJ/mol |
| −150 mV | −14.5 kJ/mol |
| −180 mV | −17.4 kJ/mol |

**Example**

A presequence with a net charge of +5 would, in the idealized case where all five charges experience a full $\Delta\psi$ of −180 mV, experience a maximum electrophoretic contribution of $5 \times 17.4 \approx 87\ \mathrm{kJ/mol}$. [Inference] In practice, the potential drop is distributed across the membrane and channel, so only a fraction of this is realized at a given moment, and $\Delta\psi$ acts mainly to drive initial presequence translocation and to gate the channel. Matrix ATP hydrolysis (physiologically roughly −50 to −60 kJ/mol) powers the motor for the remainder of the polypeptide. Both inputs are needed: dissipating $\Delta\psi$ or depleting matrix ATP each blocks import of matrix-targeted proteins.

#### Presequence Processing and Degradation

| Enzyme | Compartment | Function |
| --- | --- | --- |
| MPP (Mas1/Mas2; PMPCB/PMPCA) | Matrix | Main presequence-cleaving peptidase; commonly recognizes Arg at position −2 or −3 relative to the cleavage site |
| Icp55 | Matrix | Removes one residue after MPP cleavage, often stabilizing the new N-terminus |
| Oct1 (MIP) | Matrix | Removes an octapeptide from certain precursors after MPP cleavage |
| Imp1/Imp2 | IMS side of inner membrane | Cleaves sorting signals to release soluble IMS or exposed proteins |
| PreP/Cym1 (PITRM1 in humans) | Matrix | Degrades cleaved presequence peptides, which can otherwise disrupt membranes |

#### The Carrier Pathway: TIM22

Multispanning inner-membrane proteins of the SLC25 carrier family (for example the ADP/ATP carrier and phosphate carrier) lack cleavable presequences.

1. Tom70, together with cytosolic Hsp70/Hsp90, recognizes internal signals.
2. The precursor passes through Tom40 as loops into the IMS.
3. The small TIM chaperone complexes (Tim9–Tim10, and Tim8–Tim13 for some substrates) bind the hydrophobic segments, preventing aggregation in the aqueous IMS.
4. The TIM22 complex (yeast: Tim22, Tim54, Tim18, and the bridging factor Tim12; human: TIMM22, TIMM29, AGK, TIMM10B) inserts the carrier into the inner membrane in a $\Delta\psi$-dependent manner without a matrix ATP motor.

#### The MIA Pathway for Cysteine-Rich IMS Proteins

Small IMS proteins with twin CX₃C or twin CX₉C motifs (small TIM proteins, Cox17, Cox19) are retained by oxidative folding rather than by a membrane potential.

- **Mia40** (CHCHD4 in humans) recognizes a hydrophobic internal signal and forms an intermolecular disulfide with the substrate, then releases it with an intramolecular disulfide.
- **Erv1** (GFER/ALR in humans) re-oxidizes Mia40 and passes electrons onward to cytochrome c, and then to cytochrome c oxidase or to oxygen.
- The oxidized, folded protein cannot cross back through TOM, so it is retained in the IMS.

#### Outer-Membrane Protein Biogenesis

| Substrate class | Machinery | Notes |
| --- | --- | --- |
| β-barrel proteins (Tom40, porin/VDAC, Sam50) | TOM, small TIMs, **SAM** (Sam50, Sam35, Sam37) | Sam50 is a β-barrel of the Omp85 family (a BamA relative); Sam35 binds the β-signal; Mdm10 contributes in fungi |
| α-helical signal-anchored and polytopic OM proteins (Tom20, Tom70, Tom22) | **MIM** complex (Mim1/Mim2) in fungi | Animals use MTCH2 as an OM insertase for helical proteins (reported) |
| Tail-anchored (TA) proteins (for example Fis1) | Spontaneous or MIM/MTCH2-assisted insertion | Mislocalized TA proteins are extracted by the AAA+ ATPase Msp1 (ATAD1 in humans) |

#### Conservative Sorting and Mitochondrially Encoded Proteins

- **Oxa1** (YidC/Alb3/Oxa1 family) inserts proteins into the inner membrane from the matrix side. Mitochondrial ribosomes dock at Oxa1 for co-translational insertion of mtDNA-encoded subunits (for example Cox1, Cox2).
- A subset of imported inner-membrane proteins follows "conservative sorting": full import into the matrix through TIM23, then re-export and insertion from the matrix side via Oxa1.

#### Contact Sites and Supercomplexes

TOM and TIM23 can form a transient supercomplex that spans both membranes, allowing direct hand-off of precursors. The MICOS complex (Mic60) connects the inner membrane to Sam50 in the MIB assembly, linking protein biogenesis to cristae architecture.

#### Quality Control and Stress Signaling

| Process | Description |
| --- | --- |
| mPOS / mitoCPR / UPRam | Stalled or excess precursors accumulate in the cytosol (mitochondrial precursor over-accumulation stress), triggering proteasomal clearance and transcriptional responses (mitoCPR in yeast) |
| Msp1/ATAD1 | Extracts mistargeted TA proteins and arrested precursors from the outer membrane |
| mitoTAD | Removal of precursors stalled in TOM–TIM23 translocation sites (reported) |
| UPRmt | Matrix proteostasis stress activates transcription factors (ATFS-1 in *C. elegans*; ATF4/ATF5 involvement in mammals) |
| PINK1 import-sensing | In healthy mitochondria, PINK1 is imported through TOM and TIM23, cleaved by MPP and PARL, and degraded. When $\Delta\psi$ collapses, PINK1 is stabilized on the TOM complex, phosphorylates ubiquitin and Parkin, and triggers mitophagy |
| OMA1–DELE1–HRI (mammals) | Mitochondrial stress signal that activates the integrated stress response (reported) |

### Illustration: Mitochondrial Import Routes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-label="Mitochondrial protein import pathways (svg_diagram)">
<title>Mitochondrial Protein Import Pathways (svg_diagram)</title>
<rect width="900" height="450" fill="#ffffff" stroke="#d1d5db" />
<text x="450" y="18" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111827">Mitochondrial Protein Import Pathways (svg_diagram)</text>
<rect x="20" y="120" width="860" height="20" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="20" y="250" width="860" height="20" fill="#e5e7eb" stroke="#9ca3af" />
<text x="30" y="60" font-family="Arial, sans-serif" font-size="12" fill="#374151">Cytosol</text>
<text x="28" y="134" font-family="Arial, sans-serif" font-size="10" fill="#374151">Outer membrane</text>
<text x="30" y="200" font-family="Arial, sans-serif" font-size="12" fill="#374151">Intermembrane space</text>
<text x="28" y="264" font-family="Arial, sans-serif" font-size="10" fill="#374151">Inner membrane; Δψ ≈ −150 to −180 mV</text>
<text x="30" y="330" font-family="Arial, sans-serif" font-size="12" fill="#374151">Matrix</text>
<rect x="270" y="30" width="150" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="345" y="47" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Presequence precursor</text>
<text x="345" y="61" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">unfolded, chaperone-bound</text>
<rect x="470" y="30" width="150" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="545" y="47" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Carrier precursor</text>
<text x="545" y="61" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">internal signals (Tom70)</text>
<rect x="700" y="30" width="170" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="785" y="47" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">β-barrel or Cys-rich</text>
<text x="785" y="61" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">precursors</text>
<rect x="280" y="104" width="130" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="345" y="122" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">TOM complex</text>
<text x="345" y="138" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Tom40, Tom20/22/70</text>
<rect x="720" y="104" width="130" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="785" y="122" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">SAM complex</text>
<text x="785" y="138" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Sam50, Sam35, Sam37</text>
<rect x="470" y="185" width="130" height="34" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="535" y="199" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Tim9–Tim10</text>
<text x="535" y="212" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">IMS chaperones</text>
<rect x="720" y="190" width="130" height="34" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="785" y="204" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">MIA40 / Erv1</text>
<text x="785" y="217" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Cys oxidation</text>
<rect x="280" y="238" width="130" height="44" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="345" y="256" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">TIM23</text>
<text x="345" y="271" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Tim23, Tim17, Tim50</text>
<rect x="520" y="238" width="140" height="44" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="590" y="256" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">TIM22</text>
<text x="590" y="271" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Tim22, Tim54, Tim18</text>
<rect x="280" y="305" width="130" height="50" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="345" y="322" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">PAM motor</text>
<text x="345" y="336" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Tim44, mtHsp70</text>
<text x="345" y="348" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Pam16/18, Mge1 (ATP)</text>
<rect x="450" y="310" width="130" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="515" y="326" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">MPP</text>
<text x="515" y="341" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">cleaves presequence</text>
<text x="600" y="305" font-family="Arial, sans-serif" font-size="10" fill="#111827">Carrier inserted in inner membrane,</text>
<text x="600" y="318" font-family="Arial, sans-serif" font-size="10" fill="#111827">Δψ-driven, no ATP motor</text>
<text x="450" y="378" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Mature matrix protein folds with Hsp60/Hsp10</text>
<line x1="345" y1="70" x2="345" y2="102" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<line x1="520" y1="70" x2="412" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<line x1="785" y1="70" x2="785" y2="102" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<text x="793" y="90" font-family="Arial, sans-serif" font-size="9" fill="#111827">enter via TOM</text>
<line x1="345" y1="156" x2="345" y2="236" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<text x="353" y="200" font-family="Arial, sans-serif" font-size="10" fill="#111827">Tim50 receptor</text>
<line x1="400" y1="156" x2="472" y2="190" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<line x1="560" y1="219" x2="580" y2="236" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<line x1="345" y1="282" x2="345" y2="303" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<line x1="410" y1="330" x2="448" y2="330" stroke="#374151" stroke-width="2" marker-end="url(#arrM)" />
<text x="20" y="402" font-family="Arial, sans-serif" font-size="10" fill="#374151">TOM/TIM = translocase of the outer/inner membrane; SAM = sorting and assembly machinery; PAM = presequence translocase-associated motor;</text>
<text x="20" y="416" font-family="Arial, sans-serif" font-size="10" fill="#374151">MPP = mitochondrial processing peptidase; MIA40 = mitochondrial intermembrane space import and assembly protein 40.</text>
<text x="20" y="430" font-family="Arial, sans-serif" font-size="10" fill="#374151">β-barrel precursors cross TOM and small TIMs before SAM; Cys-rich precursors cross TOM before MIA40.</text>
</svg>

### Chloroplast Import

#### Transit Peptides and Cytosolic Guidance

The cTP is an N-terminal extension, typically around 50–60 residues but ranging from about 20 to more than 100. It is rich in Ser, Thr and Pro, poor in Asp and Glu, and largely unstructured in solution. Some precursors are phosphorylated within the cTP by cytosolic STY kinases (STY8, STY17, STY46). A "guidance complex" containing Hsp70 and 14-3-3 proteins has been reported to bind phosphorylated precursors and improve delivery to the TOC complex, mostly from in vitro and some in vivo studies. Its general importance across substrates is still debated.

#### The TOC Complex (Outer Envelope)

The translocon at the outer envelope membrane of chloroplasts (TOC) recognizes precursors and conducts them across the outer membrane.

| Subunit | Role |
| --- | --- |
| Toc159 (and paralogs Toc132, Toc120) | GTPase receptor; A-domain (acidic, disordered), G-domain (GTPase), M-domain (membrane anchor, helps drive translocation) |
| Toc33/Toc34 | GTPase receptors in the outer membrane; interact with Toc159 through GTP-dependent dimerization |
| Toc75 | β-barrel protein-conducting channel; an Omp85-family protein related to bacterial BamA, with POTRA domains in the IMS |
| Toc64, Toc12 (accessory; reported) | Accessory factors whose essential roles are less certain |

Receptor specificity has been reported: the Toc159/Toc33 pair preferentially handles highly expressed photosynthetic precursors (such as the Rubisco small subunit and light-harvesting proteins), while Toc132/Toc120 with Toc34 handles many housekeeping precursors. GTP binding and hydrolysis regulate precursor recognition and hand-off.

#### The TIC Complex (Inner Envelope) and Motor

Two models for the inner-envelope translocon are discussed, and the field continues to refine how they relate.

| Model | Components | Notes |
| --- | --- | --- |
| Classical Tic110/Tic40 model | Tic20 (channel candidate), Tic110 (scaffold in the stroma that binds transit peptides in vitro), Tic40 (co-chaperone), Tic22 (IMS), Hsp93/ClpC (AAA+ chaperone), stromal Hsp70 | Chaperone-driven ATP-dependent pulling in the stroma |
| ~1 MDa TIC complex model | Tic20, Tic56, Tic100, Tic214 (Ycf1), with the Ycf2–FtsHi AAA+ ATPase motor | Proposed as a motor complex linking TIC to the stromal motor; recent cryo-EM work on algal TOC–TIC supercomplexes has added structural detail |

The relative contributions of the two assemblies, and the identity of the inner-membrane channel, remain debated. In most land plants Ycf1/Tic214 and Ycf2 are encoded in the plastid genome.

Redox- and metabolite-sensing TIC components (Tic32, Tic55, Tic62) have been proposed to link import to the chloroplast redox state.

#### Energetics of Envelope Import

| Step | Energy input | Notes |
| --- | --- | --- |
| Precursor binding at TOC | GTP (Toc159, Toc33/34) | Energy-independent initial binding, GTP-regulated engagement |
| Early intermediate at the envelope | Low ATP (on the order of 0.1 mM in vitro) in the IMS | Hsp70 in the IMS is implicated [Inference] |
| Complete translocation | Higher ATP (roughly 1 mM or more in vitro) in the stroma | Hsp93/ClpC, stromal Hsp70, and the Ycf2–FtsHi motor |
| Electrical potential across the envelope | Not found to be required | Contrasts with mitochondrial import |

#### Stromal Processing

The stromal processing peptidase (SPP) cleaves the cTP. The cleaved cTP is then degraded by the presequence protease PreP (PreP1 and PreP2 in *Arabidopsis*, which is also found in mitochondria). The mature protein folds with the help of Hsp70, Hsp60/Cpn60 and Cpn20/Cpn10. For some precursors, the plastidic type I signal peptidase Plsp1 completes processing (for example Toc75, which has a bipartite signal).

#### Thylakoid Targeting

Proteins destined for the thylakoid membrane or lumen carry a second signal, exposed after cTP removal. Four pathways deliver them.

| Pathway | Machinery | Example cargo | Cargo state | Energy |
| --- | --- | --- | --- | --- |
| cpSec1 | cpSecA, cpSecY, cpSecE | Plastocyanin (PetE), PsbO (OE33), cytochrome f (SecY-dependent, plastid-encoded) | Unfolded | ATP (SecA), stimulated by the proton gradient |
| cpTat | cpTatC, Hcf106 (TatB-like), Tha4 (TatA-like) | PsbP (OE23), PsbQ (OE17), Rieske Fe–S protein (PetC) | Folded | Thylakoid pH gradient ($\Delta\mathrm{pH}$), no ATP requirement |
| cpSRP/Alb3 | cpSRP43, cpSRP54, cpFtsY, Alb3 | Light-harvesting chlorophyll-binding proteins (LHCPs) | Post-translational, held by cpSRP43 | GTP |
| Spontaneous | None reported | CF₀II, PsbW and other small proteins with one or two transmembrane domains | Folded or partially folded | Not dependent on nucleotide |

**Key signal features**

- cpSec1 lumenal signals contain a hydrophobic signal peptide with an Ala-X-Ala (AXA) cleavage motif recognized by the thylakoid processing peptidase (TPP; Plsp1).
- Tat signals contain a twin-arginine motif with the consensus (S/T)-R-R-x-F-L-K, followed by a hydrophobic region and an AXA site. Tat can transport folded cargo across the thylakoid membrane.
- The cpSRP pathway uses the cpSRP43 chromodomain-containing subunit to bind the L18 motif of LHCP and also to act as a chaperone that keeps hydrophobic LHCP soluble in the stroma. The cpSRP–LHCP "transit complex" docks at cpFtsY and Alb3 (a YidC/Oxa1 relative) for GTP-dependent insertion. Plastid-encoded proteins such as the D1 protein are inserted co-translationally via cpSRP54, cpFtsY, and Alb3 or cpSecY.

The thylakoid pH gradient across the membrane under illumination supplies free energy of roughly

$$\Delta G_{\mathrm{H^+}} = 2.303RT\,\Delta\mathrm{pH}$$

per mole of protons. At 25 °C, $2.303RT \approx 5.7\ \mathrm{kJ/mol}$ per pH unit. A $\Delta\mathrm{pH}$ of 2 to 3 units in the light therefore corresponds to roughly 11–17 kJ/mol per mole of protons.

```mermaid
flowchart LR
    A["Precursor with bipartite presequence"] --> B["Import via TOC and TIC"]
    B --> C["SPP removes transit peptide in stroma"]
    C --> D{"Thylakoid signal features"}
    D -->|"Hydrophobic signal peptide with Ala-X-Ala"| E["cpSec1: unfolded translocation, then TPP cleavage"]
    D -->|"Twin-arginine motif S/T-R-R-x-F-L-K"| F["cpTat: folded translocation driven by pH gradient"]
    D -->|"LHCP-type with cpSRP43 and cpSRP54"| G["cpSRP/Alb3: integration into membrane"]
    D -->|"Single hydrophobic transmembrane segment"| H["Spontaneous insertion"]
    E --> I["Mature lumenal protein"]
    F --> I
    G --> J["Integral thylakoid membrane protein"]
    H --> J
```

#### Envelope Membrane Proteins and Non-Canonical Routes

- Many outer-envelope proteins lack a cleavable cTP. Signal-anchored and tail-anchored proteins can insert with the help of cytosolic factors such as AKR2A and with lipid contributions (reported); β-barrel proteins use the Omp85-type Toc75 channel.
- Inner-envelope proteins follow several routes, including stop-transfer through TIC and insertion from the stroma. The mechanisms are varied and incompletely resolved.
- A small number of nuclear-encoded plastid proteins (for example certain glycosylated carbonic anhydrases and amylases) reach the chloroplast through the ER and Golgi, bypassing TOC/TIC (reported).

#### Regulation and Degradation

The chloroplast-associated protein degradation (CHLORAD) pathway remodels the import machinery. The outer-envelope E3 ubiquitin ligase SP1 ubiquitinates TOC components such as Toc33, Toc159 and Toc75. The Omp85-type channel SP2 and the AAA+ ATPase CDC48 help extract them for proteasomal degradation. This allows plastids to adjust the composition of their TOC receptors during development and stress (reported).

### Illustration: Chloroplast Import Routes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-label="Chloroplast protein import routes (svg_diagram)">
<title>Chloroplast Protein Import Routes (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" stroke="#d1d5db" />
<text x="450" y="18" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111827">Chloroplast Protein Import Routes (svg_diagram)</text>
<rect x="20" y="120" width="860" height="20" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="20" y="215" width="860" height="20" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="20" y="354" width="860" height="20" fill="#e5e7eb" stroke="#9ca3af" />
<text x="30" y="60" font-family="Arial, sans-serif" font-size="12" fill="#374151">Cytosol</text>
<text x="28" y="134" font-family="Arial, sans-serif" font-size="10" fill="#374151">Outer envelope</text>
<text x="30" y="180" font-family="Arial, sans-serif" font-size="11" fill="#374151">Intermembrane space</text>
<text x="28" y="229" font-family="Arial, sans-serif" font-size="10" fill="#374151">Inner envelope</text>
<text x="30" y="290" font-family="Arial, sans-serif" font-size="12" fill="#374151">Stroma</text>
<text x="800" y="362" font-family="Arial, sans-serif" font-size="10" fill="#374151">Thylakoid</text>
<text x="800" y="374" font-family="Arial, sans-serif" font-size="10" fill="#374151">membrane</text>
<text x="30" y="410" font-family="Arial, sans-serif" font-size="12" fill="#374151">Lumen</text>
<rect x="255" y="30" width="190" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="350" y="47" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Precursor with transit peptide</text>
<text x="350" y="61" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">(phosphorylated; 14-3-3, Hsp70)</text>
<rect x="275" y="104" width="150" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="350" y="122" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">TOC complex</text>
<text x="350" y="138" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Toc159, Toc33/34, Toc75</text>
<text x="432" y="126" font-family="Arial, sans-serif" font-size="10" fill="#111827">GTP (Toc159, Toc33/34)</text>
<text x="358" y="185" font-family="Arial, sans-serif" font-size="10" fill="#111827">ATP (IMS Hsp70)</text>
<rect x="275" y="203" width="150" height="44" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="350" y="221" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">TIC complex</text>
<text x="350" y="236" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Tic20, Tic110, Tic40</text>
<rect x="275" y="268" width="150" height="44" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="350" y="286" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">Stromal motor</text>
<text x="350" y="301" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Hsp93 (ClpC); ATP</text>
<rect x="455" y="268" width="140" height="44" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="525" y="286" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">SPP</text>
<text x="525" y="301" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">cleaves transit peptide</text>
<line x1="350" y1="70" x2="350" y2="102" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="350" y1="156" x2="350" y2="201" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="350" y1="247" x2="350" y2="266" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="425" y1="290" x2="453" y2="290" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="525" y1="312" x2="525" y2="326" stroke="#374151" stroke-width="2" />
<line x1="115" y1="326" x2="715" y2="326" stroke="#374151" stroke-width="2" />
<line x1="115" y1="326" x2="115" y2="340" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="315" y1="326" x2="315" y2="340" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="515" y1="326" x2="515" y2="340" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<line x1="715" y1="326" x2="715" y2="340" stroke="#374151" stroke-width="2" marker-end="url(#arrC)" />
<text x="722" y="320" font-family="Arial, sans-serif" font-size="9" fill="#111827">to thylakoid</text>
<rect x="40" y="342" width="150" height="44" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="115" y="356" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">cpSec1</text>
<text x="115" y="368" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">SecA, SecY, SecE; ATP</text>
<text x="115" y="380" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">unfolded: PetE, PsbO</text>
<rect x="240" y="342" width="150" height="44" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="315" y="356" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">cpTat</text>
<text x="315" y="368" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">TatC, Hcf106, Tha4; ΔpH</text>
<text x="315" y="380" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">folded: PsbP, PsbQ</text>
<rect x="440" y="342" width="150" height="44" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="515" y="356" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">cpSRP/Alb3</text>
<text x="515" y="368" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">cpSRP43/54, cpFtsY; GTP</text>
<text x="515" y="380" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">membrane: LHCPs</text>
<rect x="640" y="342" width="150" height="44" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="715" y="356" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Spontaneous</text>
<text x="715" y="368" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">no protein machinery</text>
<text x="715" y="380" font-family="Arial, sans-serif" font-size="9.5" text-anchor="middle" fill="#111827">some small TM proteins</text>
<text x="450" y="412" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">TPP removes signal peptides on the lumenal side; mature proteins assemble into complexes</text>
<text x="20" y="434" font-family="Arial, sans-serif" font-size="10" fill="#374151">TOC/TIC = translocon at the outer/inner envelope membrane of chloroplasts; SPP = stromal processing peptidase; TPP = thylakoid processing peptidase;</text>
<text x="20" y="448" font-family="Arial, sans-serif" font-size="10" fill="#374151">cTP = chloroplast transit peptide; cpSRP = chloroplast signal recognition particle; Tat = twin-arginine translocation;</text>
<text x="20" y="462" font-family="Arial, sans-serif" font-size="10" fill="#374151">LHCP = light-harvesting chlorophyll-binding protein; PetE = plastocyanin; PsbO/PsbP/PsbQ = oxygen-evolving complex subunits.</text>
</svg>

### Comparison of the Two Import Systems

| Feature | Mitochondria | Chloroplasts |
| --- | --- | --- |
| Targeting signal | Presequence: amphipathic α-helix, basic, Arg-rich, no acidic residues | Transit peptide: Ser/Thr/Pro-rich, unstructured, few acidic residues, fewer Arg |
| Outer membrane receptors | Tom20, Tom22, Tom70 | Toc159 (and paralogs), Toc33/34 |
| Outer membrane channel | Tom40 (β-barrel, 19 strands) | Toc75 (β-barrel; Omp85 family) |
| Inner membrane translocases | TIM23 (presequence), TIM22 (carriers) | TIC (Tic20/Tic110/Tic40 and the ~1 MDa complex) |
| Main energy sources | $\Delta\psi$ plus matrix ATP (mtHsp70 motor) | GTP (TOC), ATP (IMS and stroma, Hsp93/ClpC and others) |
| Requirement for membrane potential | Yes (inner membrane) | Not found to be required |
| Presequence peptidase | MPP (also Icp55, Oct1) | SPP (also Plsp1 for some precursors) |
| Peptide degradation | PreP/Cym1/PITRM1 | PreP1/PreP2 |
| Folding chaperones | mtHsp70, Hsp60/Hsp10 | Hsp70, Cpn60/Cpn20/Cpn10 |
| Additional sub-organelle destinations | IMS (MIA40), outer membrane (SAM, MIM) | Thylakoid membrane and lumen (cpSec1, cpTat, cpSRP/Alb3, spontaneous) |
| Quality control | Msp1/ATAD1, mitoCPR, UPRmt, PINK1/Parkin | CHLORAD (SP1, SP2, CDC48) |
| Bacterial relatives of components | Sam50 (BamA), Oxa1 (YidC), mtHsp70 (DnaK), Hsp60 (GroEL) | Toc75 (BamA/Omp85), cpTat (bacterial Tat), cpSecA/Y (Sec), Alb3 (YidC), cpSRP54/cpFtsY (SRP/FtsY) |

### Dual Targeting

Some proteins are targeted to both mitochondria and chloroplasts, often through a single "ambiguous" N-terminal sequence with features of both signal types. Estimates of the number of such proteins in plants differ widely, ranging from dozens to a few hundred. Examples include the presequence protease PreP1/PreP2, some aminoacyl-tRNA synthetases, and glutathione reductase isoforms. Differences in receptor recognition, phosphorylation state, and competition between organelles influence the distribution. Dual targeting is also used in engineering: heterologous proteins can be directed to organelles with a suitable cTP or presequence.

### Evolutionary Notes

- Several import components descend from bacterial machinery of the endosymbiont: Sam50 and Toc75 (Omp85/BamA family), Oxa1 and Alb3 (YidC family), mtHsp70 (DnaK), Hsp60 (GroEL), and in chloroplasts the Tat, Sec and SRP systems.
- The TOM complex and the cytosolic receptor systems largely arose after endosymbiosis, as eukaryotic innovations that connected host-encoded genes to the organelle. [Inference] The detailed evolutionary scenarios, especially for the TIM and TIC channels, remain under investigation.

### Clinical and Biological Relevance

| Condition | Gene(s) | Defect | Features |
| --- | --- | --- | --- |
| Mohr–Tranebjærg syndrome (deafness–dystonia–optic neuronopathy) | *TIMM8A* | Loss of a small TIM chaperone (Tim8a) | X-linked progressive hearing loss and dystonia |
| Sengers syndrome | *AGK* | Defect of a TIM22 complex subunit (acylglycerol kinase) | Congenital cataracts, cardiomyopathy, lactic acidosis, skeletal myopathy |
| Dilated cardiomyopathy with ataxia (DCMA) | *DNAJC19* | Defect of a TIM23-associated J-protein | Cardiomyopathy, 3-methylglutaconic aciduria |
| *TIMM50* deficiency | *TIMM50* | Reduced TIM23 receptor function | 3-methylglutaconic aciduria, epilepsy, developmental delay (reported) |
| *PMPCB*-related disease | *PMPCB* | Impaired presequence processing by MPP | Neurodevelopmental and ataxia phenotypes (reported) |
| *PITRM1*-related disease | *PITRM1* | Impaired presequence peptide degradation | Neurological disease (reported) |
| Spastic paraplegia 13 | *HSPD1* | Hsp60 variants affecting matrix folding | Hereditary spastic paraplegia |
| Early-onset Parkinson's disease | *PINK1*, *PRKN* | Defective import-linked mitophagy signaling | Autosomal recessive parkinsonism |
| Plant *ppi1* and *ppi2* mutants | *TOC33*, *TOC159* | Impaired TOC function | Pale (*ppi1*) or albino (*ppi2*) seedlings with defective photosynthetic protein import |

**Applications**

- **Allotopic expression:** a gene is moved to the nucleus and its product is directed to mitochondria with an added presequence. The gene therapy lenadogene nolparvovec (for Leber hereditary optic neuropathy caused by *MT-ND4* mutations) uses a mitochondrial targeting sequence for this purpose.
- **Crop engineering:** herbicide-tolerance enzymes such as EPSPS are fused to transit peptides so that they are imported into chloroplasts, where the target pathway resides.

### Experimental Approaches

| Method | Principle | Typical readout |
| --- | --- | --- |
| In vitro import into isolated mitochondria | Radiolabeled precursor from in vitro transcription/translation is incubated with isolated mitochondria | Processed (mature) form protected from protease |
| Protease protection (proteinase K) | Digests surface-exposed protein; imported protein is shielded by intact membranes | Resistant band indicates import; sensitive band indicates surface binding |
| Mitoplasting (hypotonic swelling) | Opens the outer membrane, exposing IMS proteins to protease | Distinguishes IMS from matrix localization |
| Valinomycin or FCCP/CCCP | Dissipates $\Delta\psi$ | Blocks presequence and carrier import |
| ATP depletion (apyrase, oligomycin) | Removes matrix and cytosolic ATP | Blocks mtHsp70-dependent steps |
| DHFR fusion plus methotrexate | Folded DHFR stalls the chain in the translocon | Trapped translocation intermediates |
| Blue native PAGE (BN-PAGE) | Separates native complexes | Assembly of TOM, TIM, SAM and respiratory complexes |
| In vitro import into isolated chloroplasts (Percoll-purified) | Precursor incubated with chloroplasts, ATP, and light | Mature-size protein inside the organelle |
| Thermolysin and trypsin treatment | Thermolysin digests proteins on the outer-envelope surface; trypsin can further digest exposed domains | Distinguishes envelope-bound precursor from imported protein |
| GTPγS, low versus high ATP | Non-hydrolyzable GTP analog and graded ATP | Isolates binding, early intermediate, and translocation stages |
| Nigericin | Collapses $\Delta\mathrm{pH}$ across the thylakoid membrane | Inhibits Tat transport |
| Sodium azide | Inhibits SecA | Inhibits cpSec1 transport |
| GFP fusions and fractionation | Cellular localization and sub-organellar fractionation | Confirms in vivo targeting |

Behavior of these assays varies with the organism, precursor and preparation quality.

### Example: Interpreting a Protease Protection Assay

**Example**

A radiolabeled matrix-targeted precursor (p, full-length) is incubated with isolated yeast mitochondria. Samples are treated with proteinase K (PK) where indicated, and the label is detected by SDS-PAGE and autoradiography. The mature form (m) arises from MPP cleavage after import.

**Output**

Idealized expected pattern:

| Condition | PK | Detected forms | Interpretation |
| --- | --- | --- | --- |
| Normal $\Delta\psi$ and ATP | No | p and m | Binding plus import and processing |
| Normal $\Delta\psi$ and ATP | Yes | m only | m is protected inside the mitochondria; surface-bound p is digested |
| $\Delta\psi$ dissipated (valinomycin) | No | p only | Precursor binds but is not imported or processed |
| $\Delta\psi$ dissipated (valinomycin) | Yes | None | All precursor remained on the surface and was digested |
| Normal conditions, then membranes solubilized with detergent | Yes | None | Protection depended on intact membranes, not on intrinsic protease resistance |

### Example: Screening Candidate Presequence Features

A short Python sketch computes simple composition features that distinguish presequence-like peptides from acidic controls. The thresholds are illustrative rules of thumb; [Inference] they are not a validated predictor and would misclassify many real targeting signals.

**Example**

```python
POSITIVE = set("KR")
NEGATIVE = set("DE")
HYDROPHOBIC = set("AILMFVW")
HYDROXYLATED = set("ST")

def features(seq):
    n = len(seq)
    pos = sum(aa in POSITIVE for aa in seq)
    neg = sum(aa in NEGATIVE for aa in seq)
    return {
        "length": n,
        "positive (K/R)": pos,
        "negative (D/E)": neg,
        "net charge": pos - neg,
        "hydrophobic fraction": round(sum(aa in HYDROPHOBIC for aa in seq) / n, 2),
        "hydroxylated fraction": round(sum(aa in HYDROXYLATED for aa in seq) / n, 2),
    }

def presequence_like(f):
    return 15 <= f["length"] <= 50 and f["net charge"] >= 3 and f["negative (D/E)"] <= 1

samples = {
    "Illustrative matrix-targeting peptide": "MLSLRQSIRFFKPATRTLCSSRYLL",
    "Acidic control peptide": "MDEEDLNSGAQDEFTGEEDK",
}

for name, seq in samples.items():
    f = features(seq)
    print(name)
    for key, value in f.items():
        print(f"  {key}: {value}")
    print("  presequence-like:", presequence_like(f))
```

**Output**



```
Illustrative matrix-targeting peptide
  length: 25
  positive (K/R): 5
  negative (D/E): 0
  net charge: 5
  hydrophobic fraction: 0.4
  hydroxylated fraction: 0.24
  presequence-like: True
Acidic control peptide
  length: 20
  positive (K/R): 1
  negative (D/E): 9
  net charge: -8
  hydrophobic fraction: 0.2
  hydroxylated fraction: 0.1
  presequence-like: False
```

Composition alone cannot capture amphipathic helix formation, helix-face segregation of charged and hydrophobic residues, or cleavage-site motifs, and it cannot separate presequences from cTPs. Real predictors use position-specific features and trained models, and experimental validation (import assays, localization of mutants) is still required.

**Conclusion**

Mitochondria and chloroplasts solve the same logistical problem, importing thousands of nuclear-encoded proteins, with related but distinct machinery. Both rely on cleavable N-terminal signals, receptor-bearing outer-membrane translocons built around β-barrel channels, inner-membrane translocons coupled to chaperone motors, and specialized peptidases. They differ in energy coupling (membrane potential and matrix ATP for mitochondria; GTP and ATP for chloroplast envelopes; the pH gradient for thylakoid Tat transport) and in the number of downstream sorting routes. Mitochondria add pathways for carriers, cysteine-rich IMS proteins and outer-membrane proteins, while chloroplasts add four thylakoid routes. Failures in these systems cause human mitochondrial and neurodegenerative diseases and plant developmental defects, and the signals and import steps are exploited in gene therapy and crop engineering.

**Related Topics**

- Chaperones and proteostasis in organelles (Hsp70, Hsp60/Cpn60, Hsp90, ClpC/Hsp93)
- Mitochondrial biogenesis, mtDNA expression, and mitoribosome–Oxa1 coupling
- Mitophagy and PINK1/Parkin signaling
- Integrated stress response and UPRmt
- Plastid biogenesis, thylakoid membrane assembly, and photosystem assembly factors
- TAT, Sec and SRP systems in bacteria compared with chloroplasts
- Endosymbiotic origin of organelles and gene transfer to the nucleus
- Omp85/BamA family β-barrel assembly (SAM, TOC75, BAM)
- Targeting prediction tools (TargetP, MitoFates, DeepLoc) and proteomic methods (MitoCarta, plastid proteomes)
- Lysosomal and peroxisomal targeting (comparative import mechanisms)