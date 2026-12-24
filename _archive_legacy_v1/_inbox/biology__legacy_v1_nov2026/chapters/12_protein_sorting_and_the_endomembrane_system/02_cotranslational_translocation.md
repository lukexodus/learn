## Cotranslational Translocation

### Overview

**Cotranslational translocation** is the process in which a polypeptide crosses, or inserts into, the endoplasmic reticulum (ER) membrane while it is still being synthesized by a ribosome. Translation and membrane transport are mechanically coupled. The ribosome docks directly onto a protein-conducting channel, and the elongating nascent chain is threaded into the channel as it emerges from the ribosome exit tunnel.

Three formal concepts underpin the process. Each is restated here so the topic is self-contained:

- **Signal sequence:** A short, usually hydrophobic peptide element (a cleavable N-terminal signal peptide or an uncleaved transmembrane signal anchor) that encodes ER targeting.
- **Signal recognition particle (SRP):** A ribonucleoprotein (7SL RNA plus six proteins in mammals) that binds the signal sequence as it emerges from the ribosome and delivers the ribosome–nascent chain complex (RNC) to the ER.
- **Sec61 translocon:** A heterotrimeric membrane channel (Sec61α, Sec61β, Sec61γ) that forms the aqueous pore for polypeptide translocation and a lateral gate for release of transmembrane segments into the lipid bilayer.

Cotranslational translocation is the dominant route for secretory proteins, lysosomal hydrolases, and most integral membrane proteins of the secretory pathway in eukaryotes. Its bacterial and archaeal counterpart delivers many inner-membrane proteins through the SecYEG channel. Behavior varies with organism, substrate, and cell type.

### Biological Rationale

- **Avoiding cytosolic misfolding:** Hydrophobic signal peptides and transmembrane helices are aggregation-prone in the cytosol. Handing them to the translocon while still on the ribosome minimizes their exposure.
- **Vectorial folding:** Domains fold in the oxidizing, chaperone-rich ER lumen as they emerge, aided by BiP, protein disulfide isomerase (PDI), calnexin, and calreticulin.
- **Membrane protein topology:** Transmembrane segments are integrated one after another in the order of synthesis, which lets the translocon read the segments sequentially.
- **Spatial organization of translation:** Membrane-bound polysomes concentrate secretory protein synthesis at the rough ER.

**Comparison of ER targeting routes**

| Feature | Cotranslational (SRP-dependent) | Post-translational (Sec62/Sec63) | Tail-anchored (GET/EMC) |
| --- | --- | --- | --- |
| Timing of targeting | During translation | After release from ribosome | After release from ribosome |
| Targeting factor | SRP and SRP receptor | Cytosolic chaperones, Sec62/Sec63 | TRC40/Get3 (GET pathway) or EMC |
| Typical substrates | Hydrophobic signals, multipass membrane proteins, most secretory proteins | Short or weakly hydrophobic signal peptides | Single C-terminal transmembrane segment |
| Translocation motor | Ribosome (translation pushes the chain) | Lumenal BiP ratchet | Not applicable (insertion) |
| Channel | Sec61 with ribosome | Sec61 with Sec62/Sec63 | Membrane insertase (WRB/CAML or EMC) |

### Molecular Components

| Component | Composition or nature | Role |
| --- | --- | --- |
| Ribosome | 80S (40S + 60S) | Synthesizes chain; docks on Sec61; provides driving force |
| SRP | 7SL RNA, SRP9/14, SRP19, SRP54, SRP68/72 | Signal recognition, translation slowing, targeting |
| SRP54 | N domain, G domain (GTPase), M domain | M domain binds the signal sequence in a methionine-rich hydrophobic groove |
| SRP receptor (SR) | SRα (peripheral GTPase) and SRβ (membrane GTPase) | Receives SRP–RNC; GTPase partner of SRP54 |
| Sec61 complex | Sec61α (10 transmembrane helices), Sec61β, Sec61γ | Protein-conducting channel with plug and lateral gate |
| TRAP | α, β, γ, δ subunits | Substrate-selective stimulation of translocation, especially for weak signal peptides |
| TRAM | Multipass membrane protein | Assists signal peptide and transmembrane segment insertion for some substrates |
| Signal peptidase complex (SPC) | Catalytic SEC11A or SEC11C plus SPCS1–3 | Cleaves the signal peptide on the lumenal side |
| Signal peptide peptidase (SPP) | Intramembrane aspartyl protease | Further processes the cleaved signal peptide |
| Oligosaccharyltransferase (OST) | STT3A isoform complex | Cotranslational N-glycosylation |
| Multipass translocon (MPT) | Sec61 plus PAT, GEL, and BOS complexes | Biogenesis of multipass membrane proteins |
| BiP, PDI, ERp57, calnexin | Lumenal chaperones and folding enzymes | Folding, disulfide formation, quality control, channel sealing |

### Architecture of the Sec61 Translocon

- **Sec61α** forms the channel. Its ten transmembrane helices are organized into an N-terminal half (helices 1–5) and a C-terminal half (helices 6–10), joined by a hinge. The two halves open like a clamshell.
- **Hourglass pore:** The channel narrows at a central constriction, the **pore ring**, formed by hydrophobic residues (mostly isoleucines). The ring acts as a seal around the translocating chain.
- **Plug helix:** A short helix (TM2a) occupies the lumenal funnel of the closed channel and is displaced during translocation.
- **Lateral gate:** The interface between helices TM2 and TM7 opens toward the lipid bilayer. A signal sequence or transmembrane helix intercalates here.
- **Ribosome binding:** Cytosolic loops of Sec61α (notably between helices 6/7 and 8/9) contact ribosomal RNA and ribosomal proteins uL23 and uL24 near the exit tunnel, aligning the tunnel with the channel entrance.
- **Closed state and sealing:** Without a translocating chain, lumenal BiP, assisted by the Sec63 J-domain, binds a lumenal loop of Sec61α and keeps the channel closed. This limits Ca²⁺ leak from the ER.

### Mechanism, Step by Step

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 500" width="860" height="500" font-family="Arial, Helvetica, sans-serif">
<rect width="860" height="500" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Cotranslational Translocation at the ER Membrane (svg_diagram)</text>
<text x="20" y="60" font-size="13" font-weight="bold" fill="#444444">Cytosol</text>
<text x="20" y="450" font-size="13" font-weight="bold" fill="#444444">ER lumen</text>
<rect x="40" y="225" width="350" height="40" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<rect x="490" y="225" width="330" height="40" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<text x="60" y="250" font-size="12" fill="#6b5412">ER membrane (lipid bilayer)</text>
<rect x="390" y="215" width="40" height="60" fill="#c9b6e8" stroke="#5b3a99" stroke-width="2" />
<rect x="450" y="215" width="40" height="60" fill="#c9b6e8" stroke="#5b3a99" stroke-width="2" />
<text x="410" y="245" font-size="10" text-anchor="middle" fill="#2b1a55" transform="rotate(-90 410 245)">Sec61</text>
<text x="470" y="245" font-size="10" text-anchor="middle" fill="#2b1a55" transform="rotate(-90 470 245)">(α/β/γ)</text>
<ellipse cx="440" cy="165" rx="95" ry="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<ellipse cx="440" cy="95" rx="70" ry="38" fill="#ffe9c7" stroke="#a65a00" stroke-width="2" />
<text x="440" y="122" text-anchor="middle" font-size="12" fill="#111111">40S</text>
<text x="400" y="190" text-anchor="middle" font-size="12" fill="#111111">60S</text>
<line x1="300" y1="95" x2="580" y2="95" stroke="#1f4e99" stroke-width="3" />
<text x="590" y="99" font-size="12" fill="#1f4e99">mRNA</text>
<path d="M 470 128 Q 440 140 440 160 L 440 210" fill="none" stroke="#1b5e20" stroke-width="3" />
<line x1="440" y1="210" x2="440" y2="268" stroke="#c62828" stroke-width="4" />
<line x1="440" y1="268" x2="440" y2="340" stroke="#1b5e20" stroke-width="3" />
<ellipse cx="440" cy="370" rx="55" ry="30" fill="#e0e0e0" stroke="#555555" stroke-width="2" />
<text x="440" y="374" text-anchor="middle" font-size="12" fill="#111111">Folding domain</text>
<rect x="290" y="275" width="70" height="40" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="325" y="299" text-anchor="middle" font-size="13" fill="#111111">SPC</text>
<line x1="360" y1="290" x2="438" y2="268" stroke="#2e7d32" stroke-width="2" stroke-dasharray="5,4" />
<rect x="520" y="215" width="70" height="60" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="555" y="250" text-anchor="middle" font-size="13" fill="#111111">OST</text>
<line x1="440" y1="312" x2="475" y2="312" stroke="#b71c1c" stroke-width="2" />
<circle cx="480" cy="312" r="5" fill="#b71c1c" />
<text x="492" y="316" font-size="12" fill="#111111">N-linked glycan</text>
<circle cx="640" cy="380" r="16" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="640" y="384" text-anchor="middle" font-size="11" fill="#111111">BiP</text>
<text x="664" y="384" font-size="12" fill="#111111">BiP and PDI (folding)</text>
<rect x="60" y="110" width="130" height="36" rx="10" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="125" y="133" text-anchor="middle" font-size="12" fill="#111111">SRP (recycled)</text>
<rect x="250" y="203" width="90" height="22" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="295" y="219" text-anchor="middle" font-size="11" fill="#111111">SRα/SRβ</text>
<line x1="250" y1="212" x2="170" y2="148" stroke="#1f4e99" stroke-width="2" stroke-dasharray="5,4" />
<text x="60" y="180" font-size="11" fill="#444444">released after handoff to Sec61</text>
<line x1="40" y1="475" x2="70" y2="475" stroke="#c62828" stroke-width="4" />
<text x="76" y="479" font-size="12" fill="#111111">Signal peptide</text>
<line x1="200" y1="475" x2="230" y2="475" stroke="#1b5e20" stroke-width="3" />
<text x="236" y="479" font-size="12" fill="#111111">Nascent chain</text>
<line x1="370" y1="475" x2="400" y2="475" stroke="#1f4e99" stroke-width="3" />
<text x="406" y="479" font-size="12" fill="#111111">mRNA</text>
</svg>

```mermaid
flowchart TD
    A["Ribosome translates secretory or membrane protein mRNA in cytosol"] --> B["Signal sequence or first transmembrane helix emerges from exit tunnel"]
    B --> C["SRP54 M domain binds hydrophobic signal; SRP contacts ribosome"]
    C --> D["Elongation slowed by SRP Alu domain"]
    D --> E["SRP-RNC complex binds SRP receptor (SRalpha/SRbeta); both GTP-bound"]
    E --> F["Ribosome transferred to Sec61 translocon; signal inserts at lateral gate; plug displaced"]
    F --> G["SRP54 and SRalpha hydrolyze GTP; SRP and SR dissociate and recycle"]
    G --> H["Translation resumes; chain threads through Sec61 pore"]
    H --> I{"Signal type?"}
    I -->|"Cleavable signal peptide"| J["SPC cleaves in lumen; SPP degrades peptide"]
    I -->|"Signal anchor or transmembrane segment"| K["Helix exits through lateral gate into lipid bilayer"]
    J --> L["OST glycosylates sequons; BiP and PDI assist folding"]
    K --> L
    L --> M["Termination; ribosome released; Sec61 closes (BiP seals lumenal side)"]
```

#### 1. Signal Recognition and SRP Binding

As the N-terminal region of the nascent chain leaves the ribosome exit tunnel, SRP binds the ribosome near the exit site. The tunnel holds roughly 30–40 residues of extended chain, so the signal sequence becomes accessible after approximately 50–60 residues have been synthesized (an approximate figure that varies with signal position and tunnel conformation). The **M domain of SRP54** contains a hydrophobic groove lined with flexible methionine side chains. This groove can adapt to the very diverse signal sequences that share a hydrophobic helical character without sharing exact residues. SRP prefers sufficiently hydrophobic helices, which is why weakly hydrophobic signals tend to escape SRP and use other pathways.

#### 2. Slowing of Elongation

The **Alu domain** (SRP9/14 bound to the 5′ and 3′ ends of 7SL RNA) reaches the ribosomal subunit interface and delays elongation. This widens the time window for SRP to find its receptor before the chain becomes too long to remain translocation-competent. The delay is mainly characterized in mammalian systems, and its magnitude depends on the substrate.

#### 3. Targeting and the SRP–SR GTPase Cycle

SRP54 and SRα are related GTPases of the SIMIBI class. In their GTP-bound states they dimerize through their G domains into a composite active site and stimulate each other's GTP hydrolysis. The interaction proceeds through discrete conformational stages: an early encounter complex, a closed complex, and an activated complex.

- Both GTPases hydrolyze GTP only after the RNC has been delivered to Sec61.
- Cargo-bound SRP is a better partner for the receptor than empty SRP, and delayed hydrolysis helps discriminate true substrates from non-substrates. This is a kinetic-proofreading-like effect.
- The SRP receptor is tethered to the ER membrane through SRβ, which couples the GTPase cycle to the membrane surface.

#### 4. Handoff to Sec61

SRP and Sec61 bind overlapping regions of the ribosome near the exit tunnel, so they cannot occupy the site at the same time. As the ribosome docks onto Sec61, the signal sequence transfers from the SRP54 M domain to the Sec61 lateral gate. GTP hydrolysis then releases SRP and SR, which return to the cytosolic and membrane pools for reuse.

#### 5. Signal Insertion and Opening of the Channel

- The hydrophobic core of the signal intercalates between TM2 and TM7 at the lateral gate. This breaks the closed conformation and displaces the plug.
- A cleavable signal peptide typically inserts as a hairpin loop, with its N-terminus on the cytosolic side and its C-terminal region exposed to the lumenal funnel.
- Orientation is influenced by flanking charge (the positive-inside tendency), signal hydrophobicity, and the folding of the preceding domain. Orientation is not an all-or-none outcome for every substrate, and some proteins populate more than one topology.

#### 6. Chain Elongation and Translocation

As translation resumes, the growing chain enters the pore as an unfolded segment. No ATP hydrolysis is needed at the channel itself in the cotranslational mode. The energy of peptide bond formation and of ribosomal GTP-dependent translocation steps pushes the chain forward. Lumenal BiP can additionally bind emerging segments and bias them against retrograde movement, although this ratchet contribution is considered more central to post-translational translocation.

#### 7. Cleavage and Cotranslational Modification

- **Signal peptide cleavage:** The SPC cleaves once the cleavage site, which obeys the small-residue pattern at positions −1 and −3, is accessible in the lumen. This often occurs before the protein is fully synthesized.
- **N-glycosylation:** OST (STT3A isoform) transfers the preassembled oligosaccharide Glc₃Man₉GlcNAc₂ to the asparagine of an N-X-S/T sequon (X is any residue except proline). Efficient glycosylation requires the Asn to be roughly 12–14 residues beyond the lumenal membrane surface (an approximate distance), reflecting the geometry between the translocon and the OST active site.
- **Folding and disulfide formation:** BiP, PDI, and ERp57 act on the emerging chain, and calnexin and calreticulin engage monoglucosylated glycans.

#### 8. Termination and Release

After the stop codon is reached, the polypeptide is released into the lumen (for a soluble protein). The ribosome dissociates from Sec61, the plug and BiP-mediated sealing restore the closed state, and the signal peptide is processed in the membrane by SPP.

### Membrane Protein Biogenesis

Membrane proteins use the same entry route but some segments are laterally released into the bilayer rather than fully translocated.

| Topology | Topogenic elements | Orientation outcome |
| --- | --- | --- |
| Soluble secretory protein | Cleavable signal peptide | Fully translocated into the lumen |
| Type I single-pass | Cleavable signal peptide plus stop-transfer segment | N-terminus lumenal, C-terminus cytosolic |
| Type II single-pass | Signal anchor | N-terminus cytosolic, C-terminus lumenal |
| Type III single-pass | Reverse signal anchor | N-terminus lumenal, C-terminus cytosolic |
| Multipass | Alternating signal-anchor and stop-transfer segments | Variable, determined sequentially |

**Partitioning of transmembrane segments.** A transmembrane helix leaves the pore through the lateral gate when its hydrophobicity is sufficient for partitioning into the lipid. The apparent free energy of insertion measured in a biological translocon assay is:

$$\Delta G_{app} = -RT\ln K_{app}, \qquad K_{app} = \frac{f_{ins}}{1 - f_{ins}}$$

where $f_{ins}$ is the fraction of the construct inserted as a transmembrane segment.

**Example:** At 37 °C, $RT \approx 0.616\ \text{kcal/mol}$. A segment with $f_{ins} = 0.8$ has $K_{app} = 4$, so $\Delta G_{app} = -0.616 \times \ln 4 \approx -0.85\ \text{kcal/mol}$, favoring insertion. A segment with $f_{ins} = 0.2$ has $K_{app} = 0.25$ and $\Delta G_{app} \approx +0.85\ \text{kcal/mol}$, favoring translocation across the membrane instead.

A typical transmembrane α-helix has about 20 residues, and with a rise of about 1.5 Å per residue the length is $L \approx 20 \times 1.5\ \text{Å} = 30\ \text{Å}$, matching the hydrophobic thickness of a lipid bilayer. The **positive-inside rule** adds that Arg and Lys residues are enriched on the cytosolic flank of transmembrane segments and strongly influence orientation.

**Multipass translocon (MPT).** For multipass proteins, Sec61 cooperates with accessory complexes that act as a membrane-embedded chaperone and insertase environment. The **PAT** complex (CCDC47 and Asterix), the **GEL** complex (TMCO1 and OPTI), and the **BOS** complex (NOMO, TMEM147, and nicalin) associate with Sec61 and help shield and fold the first transmembrane helices. The ER membrane protein complex (EMC) also assists insertion of some transmembrane segments.

### Translocon-Associated Factors in Detail

- **TRAP:** Promotes translocation of substrates with weakly hydrophobic or glycine/proline-rich signal peptides, and is substrate-selective rather than universally required.
- **TRAM:** Interacts with signal sequences and transmembrane segments near the lateral gate. Some substrates depend on it and others do not.
- **OST (STT3A):** Positioned adjacent to the translocon so that glycosylation can occur as sequons emerge. The alternative STT3B isoform can glycosylate sequons skipped cotranslationally.
- **SPC:** Located next to the channel and cleaves signal peptides with a Ser–His–Asp catalytic arrangement in its SEC11 subunit.
- **Sec63 and BiP:** Primarily involved in post-translational translocation and in sealing the channel at rest. They also contribute to cotranslational gating regulation.

### Energetics and Kinetics

**Driving force.** Each peptide bond costs roughly four high-energy phosphate bonds: two from aminoacyl-tRNA formation (ATP to AMP plus PPᵢ) and two from elongation factor GTP hydrolysis (eEF1A and eEF2 in eukaryotes). The SRP targeting cycle adds only two GTP molecules per targeting event, so targeting is a small fraction of the total cost.

**Time scale.** The synthesis time for a protein with $L$ residues at an elongation rate $v$ is:

$$t = \frac{L}{v}$$

Mammalian cells elongate at approximately 3–6 residues per second, so $v \approx 5$ residues/s is a reasonable working value.

**Example: Translation budget for cotranslational targeting**

```python
def budget(length_aa, rate=5.0, signal_len=24, tunnel=35):
    """Simplified model of the targeting window and energy cost.

    Assumptions: constant elongation rate, signal sequence fully exposed
    once (signal_len + tunnel) residues are synthesized, and 4 high-energy
    phosphate bonds per residue (initiation and termination excluded).
    """
    emerge = signal_len + tunnel
    total_time = length_aa / rate
    residues_after = max(length_aa - emerge, 0)
    window = residues_after / rate
    bonds = 4 * length_aa
    return total_time, window, residues_after, bonds

for L in (80, 300, 1000):
    t, w, r, b = budget(L)
    print(f"{L:>5} aa | total {t:6.1f} s | window {w:6.1f} s | residues {r:4d} | bonds {b:5d}")

print(f"SRP cycle share (300 aa): {2 / (4 * 300 + 2):.2%}")
```

**Output**



```
   80 aa | total   16.0 s | window    4.2 s | residues   21 | bonds   320
  300 aa | total   60.0 s | window   48.2 s | residues  241 | bonds  1200
 1000 aa | total  200.0 s | window  188.2 s | residues  941 | bonds  4000
SRP cycle share (300 aa): 0.17%
```

The output follows directly from the code. Values depend on the assumed rate and emergence length, and real cells vary. The model also shows why very short proteins (about 80 residues here) leave little time for cotranslational targeting after the signal emerges. Such substrates are more likely to be targeted post-translationally.

### Quality Control, Regulation, and Pharmacology

- **Substrate selectivity at the channel:** Signal peptide features determine how readily the lateral gate opens, so the signal sequence can act as a determinant of both efficiency and drug sensitivity.
- **Pre-emptive quality control under stress:** Under ER stress, translocation of some substrates can be reduced, and some signal-sequence-defective proteins are degraded in the cytosol (a pathway often described as regulation of aberrant protein production, RAPP). [Inference] The relative contribution of this mechanism across cell types is not firmly established.
- **Calcium homeostasis:** An unsealed Sec61 channel leaks Ca²⁺ from the ER lumen, and BiP-mediated closure limits this.
- **Inhibitors:** Cotransins, mycolactone, and several other natural products bind the Sec61 channel and block translocation in a substrate-selective manner that depends on the signal sequence. Some of these compounds are explored as research tools or therapeutic leads.
- **Disease associations:** Variants in *SEC61A1* have been linked to tubulointerstitial kidney disease and immune-related phenotypes, and variants in *SEC63* and *SEC61B* have been linked to polycystic liver disease. Mutations in signal peptides, such as those in preproinsulin, can impair targeting or cleavage and cause disease. Mechanisms differ among variants.

### Prokaryotic and Organellar Analogs

| System | Targeting machinery | Channel and insertases | Notes |
| --- | --- | --- | --- |
| Bacteria | Ffh (SRP54 homolog) with 4.5S RNA; receptor FtsY | SecYEG, with YidC for insertion | Mainly delivers inner-membrane proteins cotranslationally; SecA-driven post-translational secretion handles many periplasmic and outer-membrane proteins |
| Archaea | SRP54 and SRP19 with a small SRP RNA | SecYEβ | Similar to the eukaryotic core |
| Chloroplast thylakoid | cpSRP54 | Alb3 and SecY | Used for some thylakoid membrane proteins; the major light-harvesting proteins are targeted post-translationally with cpSRP43 |

### Experimental Approaches

| Method | What it tests | Typical readout |
| --- | --- | --- |
| Cell-free translation with SRP and rough microsomes | SRP and membrane dependence of translocation | Signal peptide cleavage, glycosylation, protease protection |
| Elongation arrest assay | SRP-mediated slowing of translation | Truncated product accumulates without microsomes and resolves with microsomes |
| Protease protection with and without detergent | Lumenal sequestration | Protected band lost only when Triton X-100 is added |
| Sequon-based glycosylation mapping | Lumenal exposure at a defined chain length | Mobility shift on SDS-PAGE |
| Photo-crosslinking of stalled RNCs | Neighbors of the nascent chain (SRP54, Sec61α, TRAM) | Crosslink adducts identified by immunoprecipitation |
| Selective ribosome profiling | Which ribosomes engage SRP and when | Footprint enrichment along transcripts |
| Cryo-electron microscopy | Structures of SRP–RNC, RNC–Sec61, and MPT complexes | Resolved conformational states |
| Single-molecule fluorescence and FRET | SRP–SR dynamics and GTPase stages | Conformational transitions and rates |

**Key Points**

- Cotranslational translocation couples protein synthesis to membrane transport, with the ribosome docked directly on Sec61.
- SRP recognizes hydrophobic signals through the methionine-rich M domain of SRP54 and delivers the RNC to the SRP receptor.
- A GTPase cycle shared by SRP54 and SRα provides directionality and kinetic proofreading, and hydrolysis follows cargo handoff to Sec61.
- Sec61 contains a plug and a lateral gate. The signal sequence opens the gate, and transmembrane helices partition into the lipid through it.
- Translation itself provides the driving force, with BiP and other lumenal factors assisting.
- The SPC, OST, and lumenal chaperones modify and fold the chain as it emerges.
- Multipass membrane proteins depend on accessory complexes (PAT, GEL, BOS, EMC) that cooperate with Sec61.
- Weakly hydrophobic signals, very short proteins, and tail-anchored proteins use other routes.

**Conclusion**

Cotranslational translocation is the main strategy by which eukaryotic cells deliver secretory and membrane proteins into the endomembrane system. Signal recognition, GTP-regulated targeting, ribosome docking, gated translocation, and cotranslational maturation form one coordinated process that protects hydrophobic segments, sets membrane protein topology, and starts folding in the ER lumen. Disruption of its components or signals underlies a range of diseases and offers pharmacological targets.

**Related Topics**

- Signal recognition particle structure and SIMIBI GTPase mechanism
- Sec61 translocon structure, gating, and inhibitors
- Post-translational translocation with Sec62/Sec63 and BiP
- Tail-anchored protein insertion (GET and EMC pathways)
- Membrane protein topology, the positive-inside rule, and hydrophobicity scales
- Multipass translocon (PAT, GEL, BOS complexes)
- N-linked glycosylation and the calnexin/calreticulin cycle
- ER protein folding, PDI family, and the unfolded protein response
- ER-associated degradation (ERAD) and ribosome-associated quality control
- Bacterial SecYEG, YidC, and Tat pathways
- ER calcium homeostasis and Sec61 leak channel function
- Signal peptide mutations and protein mistargeting diseases