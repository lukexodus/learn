## Coactivators and Corepressors

### Overview

Coactivators and corepressors are protein complexes recruited by DNA-bound, sequence-specific transcription factors that do not themselves bind DNA directly, but instead execute the downstream biochemical consequences of TF binding — modifying chromatin structure and/or bridging activators to the basal RNA polymerase II machinery. They represent the functional effector layer that converts combinatorial transcription factor occupancy into an actual change in transcriptional output, connecting the topics of TF binding, enhancer function, chromatin remodeling, and histone modification into a single operational framework.

**Key Points**

- Coactivators and corepressors are recruited indirectly, through protein-protein interaction with DNA-bound TFs, rather than through direct sequence-specific DNA binding themselves
- Functionally, they fall into two broad mechanistic categories: chromatin-modifying complexes (histone acetyltransferases/deacetylases, methyltransferases, ATP-dependent remodelers) and machinery-bridging complexes (most notably the Mediator complex)
- The same coactivator or corepressor complex is frequently shared across many different genes and TFs, functioning as a convergence point that integrates diverse upstream regulatory signals into a common downstream transcriptional effect
- Coactivator/corepressor recruitment is the direct mechanistic link between transcription factor combinatorial logic (which TFs bind where) and the chromatin/histone modification and remodeling layers discussed previously

---

### Two Broad Mechanistic Categories

#### 1. Chromatin-Modifying Coactivators/Corepressors

These complexes alter local chromatin structure to favor or disfavor transcription, most commonly by catalyzing histone modifications or by remodeling nucleosome position (mechanisms detailed in the histone modification and chromatin remodeling topics).

| Complex Type | Example | Activity |
| --- | --- | --- |
| Histone acetyltransferase coactivators | p300/CBP | Acetylate histone tails (and, notably, some non-histone TFs themselves), loosening chromatin and creating bromodomain reader docking sites |
| Histone deacetylase corepressors | NCoR/SMRT-associated HDAC complexes, Sin3-HDAC | Remove acetyl marks, promoting chromatin compaction and reduced accessibility |
| ATP-dependent remodeling coactivators | SWI/SNF (BAF) | Evict or reposition nucleosomes to increase promoter/enhancer accessibility |
| Repressive remodeling/deacetylase complexes | NuRD | Couples ATP-dependent remodeling with HDAC activity in a single complex, reinforcing repression |

#### 2. Machinery-Bridging Coactivators: The Mediator Complex

The **Mediator complex** is a large, multi-subunit assembly that does not modify chromatin directly, but instead physically bridges DNA-bound activators (often at distant enhancers, following DNA looping) to RNA polymerase II and the general transcription factors assembled at the core promoter.

- Mediator is structurally organized into modules (Head, Middle, Tail, and a dissociable Kinase/CDK8 module), with different modules contacting different partners
- The Tail module frequently serves as the primary docking site for activator TAD interactions, while the Head and Middle modules contact RNA Pol II and general transcription factors directly
- By integrating contacts from multiple activators simultaneously, Mediator functions as a literal signal-integration hub — converting the combined input of several TFs bound at potentially widely separated sites into a single, unified activating contact with the polymerase machinery

```mermaid
flowchart TD
    A[Coactivator/corepressor recruitment] --> B{Mechanistic category}
    B --> C[Chromatin-modifying]
    B --> D[Machinery-bridging - Mediator]
    C --> E[HAT/HDAC - covalent histone marks]
    C --> F[ATP-dependent remodeling - nucleosome position]
    D --> G[Direct bridging of activator to RNA Pol II/GTFs]
    E & F & G --> H[Altered transcriptional output]
```

---

### Coactivator Recruitment and Integration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Coactivator-Mediated Transcriptional Activation (svg_diagram)</text>

<line x1="60" y1="90" x2="260" y2="90" stroke="#333" stroke-width="2" />
<text x="160" y="75" text-anchor="middle" font-size="10">Enhancer</text>
<ellipse cx="120" cy="60" rx="22" ry="13" fill="#cde3f7" stroke="#2b6ca3" />
<text x="120" y="64" text-anchor="middle" font-size="8">TF1</text>
<line x1="120" y1="73" x2="120" y2="90" stroke="#2b6ca3" stroke-width="1.2" />
<ellipse cx="200" cy="60" rx="22" ry="13" fill="#f7d9a8" stroke="#b5731a" />
<text x="200" y="64" text-anchor="middle" font-size="8">TF2</text>
<line x1="200" y1="73" x2="200" y2="90" stroke="#b5731a" stroke-width="1.2" />

<rect x="130" y="130" width="120" height="30" rx="6" fill="#e5d5f5" stroke="#6c3fa3" stroke-width="1.5" />
<text x="190" y="150" text-anchor="middle" font-size="10">p300/CBP (HAT)</text>
<line x1="120" y1="90" x2="170" y2="130" stroke="#666" stroke-width="1" stroke-dasharray="2,2" />
<line x1="200" y1="90" x2="210" y2="130" stroke="#666" stroke-width="1" stroke-dasharray="2,2" />

<text x="190" y="180" text-anchor="middle" font-size="9">Acetylates histones - chromatin opens</text>


<path d="M 160 95 Q 350 250 550 95" fill="none" stroke="#888" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="350" y="240" text-anchor="middle" font-size="9">DNA looping</text>

<line x1="500" y1="90" x2="740" y2="90" stroke="#333" stroke-width="2" />
<text x="620" y="75" text-anchor="middle" font-size="10">Core promoter</text>
<rect x="540" y="100" width="140" height="35" rx="6" fill="#fbe4e4" stroke="#b53030" stroke-width="1.5" />
<text x="610" y="122" text-anchor="middle" font-size="10">Mediator complex</text>
<rect x="560" y="150" width="100" height="28" fill="#d7f0d7" stroke="#2f8a3e" stroke-width="1.5" />
<text x="610" y="168" text-anchor="middle" font-size="9">RNA Pol II + GTFs</text>
<line x1="610" y1="135" x2="610" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="610" y1="95" x2="610" y2="100" stroke="#333" stroke-width="1.2" />

<text x="400" y="220" text-anchor="middle" font-size="9" fill="#555">Chromatin opening and Mediator bridging act together, not as alternatives</text>

</svg>

---

### Corepressor Mechanisms in Detail

Corepressor recruitment follows analogous logic to coactivators but produces the opposite outcome, generally through one or both of:

1. **Direct HDAC recruitment:** Corepressor complexes such as NCoR/SMRT recruit HDAC3, removing activating acetyl marks and promoting chromatin compaction
2. **Interference with coactivator or Mediator function:** Some repressive mechanisms act by directly blocking coactivator recruitment or by recruiting factors that antagonize productive Mediator-Pol II engagement, rather than solely through chromatin compaction

A well-characterized example of conditional coactivator/corepressor switching occurs at **nuclear hormone receptors**: unliganded nuclear receptors (e.g., thyroid hormone receptor in the absence of hormone) can actively recruit corepressor complexes (NCoR/SMRT-HDAC3), actively repressing target genes; hormone binding induces a conformational change that releases the corepressor and instead recruits coactivator complexes (including p300/CBP and the SRC/p160 family), converting the same DNA-bound receptor from an active repressor to an active activator depending solely on ligand-binding status.

```mermaid
flowchart TD
    A[Nuclear receptor bound to DNA - no ligand] --> B[NCoR/SMRT corepressor recruited]
    B --> C[HDAC3 activity - chromatin compacted]
    C --> D[Gene repressed]
    E[Ligand binds nuclear receptor] --> F[Conformational change]
    F --> G[Corepressor released]
    G --> H[Coactivator complex recruited - p300/CBP, SRC family]
    H --> I[Gene activated]
```

---

### Coactivator/Corepressor Sharing Across Genes

**Example**

A defining feature of these complexes is that the same coactivator or corepressor is used across a very large number of unrelated target genes, serving as a shared downstream effector rather than a gene-specific dedicated machine:

| Complex | Recruited By (examples) | Shared Downstream Function |
| --- | --- | --- |
| p300/CBP | Many unrelated activators (CREB, nuclear receptors, many signal-responsive TFs) | Histone/non-histone acetylation across diverse target genes |
| Mediator | Virtually all RNA Pol II-transcribed genes with activator input | Universal bridging to Pol II pre-initiation complex |
| NCoR/SMRT | Unliganded nuclear receptors, other repressive TFs | HDAC-mediated repression across diverse target genes |
| SWI/SNF (BAF) | Many activators across diverse cell types and gene programs | Chromatin accessibility increase |

This sharing is precisely what allows combinatorial TF input (discussed previously) to be translated into a coherent transcriptional output — diverse, gene-specific upstream signals (different TF combinations at different genes) converge onto a comparatively small, reusable downstream toolkit of coactivator/corepressor machinery.

---

### Common Pitfalls / Clarifications

- Coactivators and corepressors do not bind DNA in a sequence-specific manner themselves — they are recruited exclusively through protein-protein interactions with DNA-bound TFs (or occasionally through histone mark recognition), distinguishing their mode of genomic targeting from the TFs that recruit them
- Mediator is not a chromatin-modifying complex — it does not catalyze histone modification or nucleosome remodeling; its function is purely as a physical bridge/scaffold connecting activators to the Pol II machinery, and it works alongside (not instead of) chromatin-modifying coactivators, which typically act first or in parallel to increase local accessibility
- A given coactivator complex (e.g., p300/CBP) is not exclusively associated with one TF or one gene — its broad reuse across many different regulatory contexts is a defining feature, not an exception, and should not be assumed limited to any single characterized example
- Corepressor recruitment by unliganded nuclear receptors demonstrates that "repressor" and "activator" are not fixed identities of a single protein — the same DNA-bound receptor actively represses in one ligand state and actively activates in another, mechanistically paralleling (though through a distinct molecular basis) the earlier point that TF regulatory role can depend on context rather than being an intrinsic, unchanging property

**Related Topics**

- Histone modifications and the writer-eraser-reader framework
- Chromatin remodeling complexes and ATP-dependent nucleosome repositioning
- Mediator complex structure and RNA Pol II pre-initiation complex assembly
- Nuclear hormone receptor signaling and ligand-dependent coactivator/corepressor switching
- Combinatorial control of transcription and enhanceosome assembly
- Enhancers, silencers, and DNA looping mechanisms
- Transcription factors and transactivation domain function