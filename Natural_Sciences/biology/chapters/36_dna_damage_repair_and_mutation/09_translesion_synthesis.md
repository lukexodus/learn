## Translesion Synthesis

### Overview

Translesion synthesis (TLS) is a DNA damage tolerance mechanism that allows replication to proceed past unrepaired lesions that would otherwise block high-fidelity replicative polymerases. Rather than repairing the lesion itself, TLS employs specialized, low-fidelity polymerases capable of inserting nucleotides opposite damaged template bases, permitting replication fork progression at the cost of reduced synthesis accuracy.

### The Problem: Replicative Polymerase Blockage

**Key Points**

- High-fidelity replicative polymerases (e.g., Pol δ, Pol ε in eukaryotes; Pol III in bacteria) possess narrow, tightly fitting active sites optimized for accurate Watson-Crick base pairing, which makes them poorly suited to accommodate bulky or structurally distorted lesions.
- When a replication fork encounters an unrepaired lesion (e.g., a UV-induced pyrimidine dimer, an abasic site, or a bulky chemical adduct) that has not been removed by repair pathways such as nucleotide excision repair, the replicative polymerase typically stalls.
- Persistent fork stalling risks fork collapse and double-strand break formation if not resolved; TLS provides a mechanism to bypass the lesion and allow continued synthesis, deferring lesion repair to be addressed later.

### TLS Polymerases

**Function**

TLS polymerases possess more open, flexible active sites than replicative polymerases, allowing them to accommodate damaged or distorted template bases, though generally at the cost of reduced fidelity and processivity on undamaged DNA.

**Key Points**

- Most eukaryotic TLS polymerases belong to the **Y-family** of DNA polymerases, characterized by low fidelity, low processivity, and lack of intrinsic 3'→5' proofreading exonuclease activity.
- Key Y-family TLS polymerases in humans include:
  - **Pol η (eta)**: notably proficient at accurately bypassing UV-induced cyclobutane pyrimidine dimers by inserting correct adenines opposite the dimer, despite the distorted template; deficiency in Pol η is the underlying cause of xeroderma pigmentosum variant (XP-V).
  - **Pol ι (iota)**: exhibits distinct and unusual fidelity properties depending on the template base and lesion type.
  - **Pol κ (kappa)**: implicated in bypass of certain bulky minor-groove adducts.
  - **Rev1**: possesses both a deoxycytidyl transferase activity (preferentially inserting cytosine opposite abasic sites and certain lesions) and an important scaffolding role in coordinating polymerase switching during TLS.
- **Pol ζ (zeta)**, a B-family polymerase (distinct from the Y-family), is primarily involved in the **extension step** following initial lesion bypass, extending the primer from the often poorly paired or distorted terminus created by the inserting polymerase; Pol ζ is composed of the catalytic subunit REV3L and accessory subunit REV7.

### Mechanism of Translesion Synthesis

**Mechanism (Step-by-Step)**

1. A replicative polymerase (e.g., Pol δ or Pol ε) stalls upon encountering an unrepaired lesion in the template strand.
2. **PCNA monoubiquitination**: the sliding clamp PCNA, normally unmodified, becomes monoubiquitinated at a conserved lysine residue (K164 in humans) by the RAD6-RAD18 ubiquitin ligase complex, a modification that signals the switch to damage tolerance.
3. **Polymerase switching**: monoubiquitinated PCNA has increased affinity for TLS polymerases (via their PCNA-interacting motifs and ubiquitin-binding domains), facilitating a switch from the stalled replicative polymerase to an appropriate TLS polymerase.
4. **Lesion bypass (insertion step)**: the recruited TLS polymerase (e.g., Pol η for pyrimidine dimers) inserts a nucleotide opposite the damaged template base, often but not always correctly, depending on the specific lesion-polymerase pairing.
5. **Extension step**: because the newly formed primer terminus opposite the lesion is often poorly paired or otherwise unfavorable for the high-fidelity replicative polymerase to extend efficiently, an extender polymerase — commonly Pol ζ — extends synthesis for a short distance beyond the lesion.
6. **Switch back to replicative polymerase**: once synthesis has proceeded safely past the lesion, the replicative polymerase resumes normal high-fidelity synthesis.
7. The bypassed lesion itself remains in the template strand and must still be addressed by an appropriate repair pathway (e.g., NER) at a later point; TLS provides tolerance, not repair.

### TLS Pathway Diagram

```mermaid
flowchart TD
    A[Replicative polymerase stalls at unrepaired lesion] --> B[RAD6-RAD18 monoubiquitinates PCNA]
    B --> C[Polymerase switch: TLS polymerase recruited]
    C --> D[TLS polymerase inserts nucleotide opposite lesion]
    D --> E{Extension needed?}
    E -->|Yes| F[Pol zeta extends past lesion]
    F --> G[Switch back to replicative polymerase]
    E -->|Direct extension possible| G
    G --> H[High-fidelity synthesis resumes]
    H --> I[Lesion remains in template - repaired later by appropriate pathway]
```

### Fidelity Considerations

**Key Points**

- TLS fidelity is highly lesion- and polymerase-specific: some pairings are relatively accurate (e.g., Pol η opposite CPDs, correctly inserting adenines), while others are considerably more error-prone.
- Because most TLS polymerases lack proofreading exonuclease activity, errors introduced during the insertion step are not corrected in real time, making TLS an inherently more mutagenic process than normal replication, even when a "correct" polymerase-lesion pairing is used.
- Mismatched or incorrect insertions during TLS, if not otherwise corrected by mismatch repair, can become fixed mutations after the next round of replication — representing a direct mechanistic link between TLS activity and mutagenesis.

### Biological Significance and Trade-Offs

**Key Points**

- TLS represents a deliberate trade-off: tolerating the risk of introducing mutations in exchange for avoiding potentially more catastrophic outcomes, such as prolonged fork stalling, fork collapse, and double-strand break formation.
- [Inference] This trade-off is generally considered advantageous for cell survival under conditions of significant unrepaired DNA damage, even though it comes at the cost of an elevated mutation rate at the specific lesion sites bypassed.
- TLS activity is upregulated as part of the broader DNA damage response and damage tolerance network, coordinated in part through PCNA ubiquitination status.

### Clinical and Research Relevance

**Key Points**

- **Xeroderma pigmentosum variant (XP-V)** results specifically from Pol η deficiency; affected individuals retain normal nucleotide excision repair function but lack accurate TLS bypass of UV lesions, leading instead to more error-prone bypass by alternative polymerases, contributing to increased UV-induced mutagenesis and skin cancer risk.
- TLS polymerases have been implicated in resistance to certain chemotherapeutic agents that work by inducing DNA damage, as TLS may allow cancer cells to bypass and tolerate therapy-induced lesions, an active area of ongoing cancer research.
- [Inference] The relative contribution of TLS-mediated damage tolerance to chemoresistance likely varies by cancer type and specific chemotherapeutic mechanism, and remains under active investigation.

### Example

Consider a replication fork encountering an unrepaired cyclobutane pyrimidine dimer (formed between two adjacent thymines) that has escaped nucleotide excision repair:

1. The replicative polymerase (Pol ε) stalls at the dimer.
2. RAD6-RAD18 monoubiquitinates PCNA at the stalled fork.
3. Pol η is recruited via its affinity for monoubiquitinated PCNA, displacing Pol ε at this position.
4. Pol η, due to its specialized active site geometry, accurately inserts two adenines opposite the dimerized thymines — a lesion-bypass pairing it is particularly well-suited for.
5. Because this insertion is relatively well-paired, extension can often proceed directly, though Pol ζ may still assist depending on the local context.
6. The replicative polymerase resumes synthesis downstream of the lesion, while the pyrimidine dimer itself remains in the template and requires subsequent repair via nucleotide excision repair.

### Conclusion

Translesion synthesis provides a critical damage tolerance mechanism, allowing replication forks to bypass otherwise blocking DNA lesions through specialized, low-fidelity Y-family and related polymerases recruited via PCNA monoubiquitination. While TLS prevents catastrophic fork collapse, its reduced fidelity relative to replicative polymerases makes it an inherently mutagenic process, with direct clinical relevance to UV-associated skin cancer (via Pol η deficiency in XP-V) and potential roles in chemoresistance.

**Related Topics**

- Nucleotide Excision Repair and UV Lesion Correction
- PCNA Ubiquitination and the DNA Damage Tolerance Pathway
- Xeroderma Pigmentosum Variant and Pol η Deficiency
- Y-Family DNA Polymerase Structure and Function
- Replication Stress and Fork Protection
- Chemoresistance Mechanisms in Cancer Therapy