## Cotranslational Translocation

### Overview

Cotranslational translocation is the process by which a protein is threaded into or across the endoplasmic reticulum membrane simultaneously with its synthesis, rather than being fully translated in the cytosol first. It is the entry mechanism for the entire secretory pathway: essentially all proteins destined for secretion, the plasma membrane, the ER, Golgi, lysosomes, and the extracellular space pass through this route. The defining feature that distinguishes it from every other organelle-targeting pathway (mitochondrial, chloroplast, peroxisomal, nuclear import) is that recognition, targeting, and translocation begin before the polypeptide chain is complete — coupling translation and translocation into a single continuous, mechanically linked process.

### Why Cotranslational Targeting Is Required

**Key Points**

- Secretory and membrane proteins frequently contain hydrophobic transmembrane segments or aggregation-prone domains that would be poorly tolerated in the aqueous cytosolic environment if allowed to fully fold or accumulate before translocation
- Coupling translation directly to translocation minimizes the time such sequences spend exposed in the cytosol, since the hydrophobic signal sequence and subsequent transmembrane domains are threaded into the ER membrane essentially as soon as they emerge from the ribosome exit tunnel
- [Inference] This is generally understood as a key reason the ER pathway specifically evolved an obligate cotranslational mechanism, whereas post-translationally imported organelles (mitochondria, chloroplasts, peroxisomes) rely instead on cytosolic chaperones to keep precursor proteins unfolded/soluble after full synthesis; the ER pathway effectively substitutes "just-in-time" membrane insertion for chaperone-based cytosolic holding

### Step 1: Signal Sequence Emergence and SRP Recognition

**Key Points**

- Translation of an mRNA encoding a secretory or membrane protein begins on a **free cytosolic ribosome**, identical to ribosomes synthesizing cytosolic proteins
- As the nascent chain elongates, its **N-terminal signal sequence** (typically ~5–30 residues, hydrophobic core flanked by a positively charged N-region) emerges from the ribosomal exit tunnel and becomes accessible in the cytosol
- The **signal recognition particle (SRP)**, a ribonucleoprotein complex (in mammals: one 7SL RNA molecule plus six protein subunits), binds the emerging signal sequence directly through a hydrophobic groove in its SRP54 subunit
- SRP binding also engages the ribosome itself, inducing **translational pausing (elongation arrest)** — slowing, though not entirely halting, further translation until the complex successfully docks at the ER membrane; this pause is generally understood to provide a temporal window that prevents the ribosome from completing (and potentially misfolding or aggregating) the nascent chain before a translocon is engaged

### Step 2: Targeting to the ER Membrane

**Key Points**

- The SRP-ribosome-nascent chain complex is targeted to the ER membrane through GTP-dependent binding between SRP and the **SRP receptor (SR)**, a heterodimeric membrane protein anchored in the ER membrane
- Both SRP (via its SRP54 subunit) and the SRP receptor (via its SRα subunit) are GTPases; their reciprocal, GTP-dependent binding forms a transient quaternary complex that couples correct docking to nucleotide state, providing a proofreading checkpoint before commitment to translocation
- Docking positions the ribosome directly over the **Sec61 translocon complex** in the ER membrane, aligning the ribosomal exit tunnel with the entrance of the translocon channel

### Step 3: Handoff and Sec61 Engagement

**Key Points**

- GTP hydrolysis by both SRP and the SRP receptor drives their mutual release from the ribosome-nascent chain complex, freeing SRP to recycle back into the cytosol for another targeting round
- The ribosome directly engages the **Sec61 translocon** (in mammals, a heterotrimeric complex of Sec61α, β, and γ; the α subunit forms the actual protein-conducting channel), docking tightly enough to form a continuous, sealed conduit from the ribosomal exit tunnel into the translocon pore
- Translational pausing is relieved and elongation resumes, now with the growing polypeptide chain threading directly from the ribosome into the Sec61 channel as each new residue is added — the defining mechanical coupling of cotranslational translocation

```mermaid
flowchart TD
    A[Free ribosome begins translation] --> B[Signal sequence emerges<br/>from exit tunnel]
    B --> C[SRP binds signal sequence<br/>+ ribosome; elongation paused]
    C --> D[SRP-ribosome complex diffuses<br/>to ER membrane]
    D --> E[GTP-dependent docking:<br/>SRP - SRP receptor]
    E --> F[Ribosome positioned over<br/>Sec61 translocon]
    F --> G[GTP hydrolysis:<br/>SRP + SR released, recycled]
    G --> H[Ribosome engages Sec61 channel]
    H --> I[Translation resumes:<br/>chain threads directly into Sec61]
```

### Sec61 Translocon: Channel Architecture and Gating

**Key Points**

- The Sec61 channel forms an **hourglass-shaped aqueous pore** through the ER membrane, constricted at its narrowest point by a ring of hydrophobic residues (the "pore ring") that forms a flexible seal around the translocating polypeptide, minimizing ion/small-molecule leakage across the membrane during translocation
- A **lateral gate** in the wall of the Sec61α subunit can open sideways, allowing sufficiently hydrophobic transmembrane segments of the nascent chain to partition directly out of the aqueous channel and into the surrounding lipid bilayer — this lateral gating mechanism is what allows Sec61 to serve as the shared translocon for both fully soluble luminal/secretory proteins (which pass straight through) and integral membrane proteins (which exit laterally at appropriate points)
- A luminal **plug domain** occludes the channel in the resting, non-translating state, preventing free ion leakage across the ER membrane when no ribosome is actively engaged; ribosome docking and initiation of translocation displace this plug

### Translocation of Soluble (Secretory/Luminal) Proteins

**Key Points**

- For proteins with a cleavable, N-terminal signal peptide and no subsequent stop-transfer sequence, the entire polypeptide chain passes straight through the Sec61 channel into the ER lumen as translation proceeds
- Once the signal peptide has crossed to the luminal side, it is cleaved by **signal peptidase**, an ER membrane-associated enzyme complex positioned at the luminal face near the translocon, releasing the mature N-terminus of the protein into the lumen
- The chain continues to be synthesized and threaded through until the ribosome reaches the stop codon, terminates translation, and dissociates, releasing the completed protein entirely within the ER lumen

### Translocation of Membrane Proteins: Signal-Anchor and Stop-Transfer Sequences

**Key Points**

- Membrane proteins are generated by the coordinated action of **signal-anchor sequences** (uncleaved, internal hydrophobic segments that both initiate translocation and remain embedded in the membrane as a transmembrane helix) and **stop-transfer sequences** (hydrophobic segments encountered mid-translocation that halt further passage into the lumen and laterally exit into the bilayer)
- **Type I membrane proteins** (N-terminus in lumen, C-terminus in cytosol): begin with a cleavable N-terminal signal peptide (initiating translocation as in soluble proteins), then encounter a single internal stop-transfer sequence that halts translocation and anchors the protein, leaving the remaining C-terminal portion in the cytosol
- **Type II membrane proteins** (N-terminus in cytosol, C-terminus in lumen): use an internal, uncleaved signal-anchor sequence (rather than a cleavable N-terminal signal) to both initiate translocation and anchor the protein, with the chain synthesized before the signal-anchor remaining in the cytosol and the chain synthesized after it threaded into the lumen
- **Multi-pass (polytopic) membrane proteins**: generated by alternating series of signal-anchor and stop-transfer sequences, each new hydrophobic segment either resuming or halting luminal translocation in turn, sequentially building up the protein's final transmembrane topology one helix at a time
- The final topology (which segments end up cytosolic versus luminal) is established at this cotranslational insertion step and preserved through all subsequent vesicular trafficking steps, since vesicle budding and fusion never invert membrane orientation

```mermaid
flowchart LR
    subgraph TypeI["Type I: cleavable N-term signal + 1 stop-transfer"]
        A1[N-term signal initiates<br/>translocation, then cleaved] --> A2[Chain threads to lumen] --> A3[Stop-transfer halts,<br/>anchors in membrane] --> A4[C-terminus stays cytosolic]
    end
    subgraph TypeII["Type II: internal signal-anchor, uncleaved"]
        B1[N-terminal segment<br/>stays cytosolic] --> B2[Internal signal-anchor<br/>initiates translocation] --> B3[C-terminal segment<br/>threads to lumen]
    end
```

### Post-Translocation Modifications Coupled to the Process

**Key Points**

- **N-linked glycosylation** occurs cotranslationally as the chain passes through the Sec61 channel: the **oligosaccharyltransferase (OST)** complex, positioned adjacent to the translocon, transfers a preassembled 14-sugar oligosaccharide from a dolichol-phosphate lipid carrier onto asparagine residues within Asn-X-Ser/Thr sequons as they become available in the lumen
- **Disulfide bond formation**, catalyzed by protein disulfide isomerase (PDI), and initial chaperone engagement (BiP, calnexin/calreticulin) also begin cotranslationally on the luminal portions of the chain as they emerge, meaning folding is not a strictly post-translocation event but begins progressively as the N-terminal portions of the protein are completed while the C-terminal portions are still being synthesized
- This tight spatial and temporal coupling of translocation, glycosylation, and initial folding is considered a defining efficiency feature of the cotranslational pathway compared to strictly sequential (translate-then-modify) alternatives

### Contrast With Post-Translational Translocation

**Key Points**

- Some proteins — notably tail-anchored membrane proteins, whose single C-terminal transmembrane domain is synthesized last and cannot engage SRP before translation terminates — instead use dedicated **post-translational ER insertion pathways**, most notably the **GET/TRC40 pathway** (Get3/TRC40 chaperone-mediated insertion), which is mechanistically distinct from Sec61-based cotranslational insertion despite both ultimately delivering proteins to the same ER membrane
- Yeast and some other organisms also retain a Sec61-independent, fully post-translational translocation route (the SEC62/63 complex-dependent pathway) for certain small, short, or weakly hydrophobic-signal-bearing secretory proteins, in which the complete polypeptide is released from the ribosome before being threaded through Sec61 with the assistance of luminal BiP acting as a ratcheting motor — demonstrating that Sec61 itself can support both cotranslational and (less commonly) post-translational modes of translocation depending on the substrate and accessory factors involved
- [Inference] The existence of these alternative post-translational ER-targeting routes is generally cited as evidence that "cotranslational translocation" describes the dominant and best-characterized mechanism for ER entry rather than the only mechanism, with substrate-specific features (signal sequence strength, presence/position of the sole transmembrane domain) determining which pathway a given protein uses

### Related Topics

- Rough and smooth ER structure and ribosome docking
- Signal sequences and protein targeting (comparative organelle overview)
- N-linked glycosylation and the calnexin/calreticulin quality control cycle
- ER-associated degradation (ERAD) and the unfolded protein response
- Tail-anchored protein insertion and the GET/TRC40 pathway
- Membrane protein topology and multi-pass insertion mechanisms
- Sec61 translocon structural biology (cryo-EM studies)
- Ribosome structure and the polypeptide exit tunnel