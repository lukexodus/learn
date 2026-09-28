## General Transcription Factors and Preinitiation Complex


### Overview

**Key Points**

- The **general transcription factors (GTFs)** — TFIIA, TFIIB, TFIID, TFIIE, TFIIF, and TFIIH — are a conserved set of multi-subunit protein complexes that assemble with RNA Polymerase II at core promoters to form the **pre-initiation complex (PIC)**, the minimal machinery sufficient for accurately positioned, basal transcription initiation in vitro.
- Each GTF performs a distinct structural or enzymatic role: promoter recognition (TFIID), bridging and start-site selection (TFIIB), Pol II recruitment/stabilization (TFIIF), promoter melting and CTD phosphorylation (TFIIH), and regulatory/stabilizing contributions (TFIIA, TFIIE).
- PIC assembly can proceed either via **stepwise, ordered recruitment** of individual GTFs (historically well characterized in vitro) or via recruitment of a large, pre-assembled **RNA Pol II holoenzyme** (Pol II plus Mediator and a subset of GTFs) in a single step — both models are now understood to operate in cells depending on gene context and regulatory state.

### The General Transcription Factors: Individual Roles

- **TFIID**: composed of the **TATA-binding protein (TBP)** plus 13–14 **TBP-associated factors (TAFs)**; TBP binds and sharply bends the minor groove of the TATA box (or, at TATA-less promoters, TAFs contact Inr/DPE/MTE elements); TFIID is the primary core-promoter-recognition factor and generally nucleates PIC assembly.
- **TFIIA**: a two- or three-subunit factor that binds and stabilizes the TBP-DNA complex, counteracting negative regulators of TBP binding and enhancing PIC stability; not strictly required for basal transcription in all reconstituted systems but generally enhances efficiency and can be important for activator-dependent transcription.
- **TFIIB**: a single-subunit factor that binds both TBP and DNA directly (including BRE elements when present), forming a bridge between the TFIID-DNA complex and Pol II-TFIIF; TFIIB's finger domain inserts into the Pol II active site cleft, helping select and stabilize the transcription start site position and templating early RNA synthesis.
- **TFIIF**: a heterodimeric (RAP74/RAP30 in humans) factor that binds Pol II tightly and travels with it to the promoter, stabilizing Pol II–TFIIB–DNA interactions, suppressing nonspecific Pol II-DNA binding prior to promoter engagement, and later assisting elongation and promoter escape.
- **TFIIE**: recruits and regulates **TFIIH** activity, functions partly as a "molecular clamp" stabilizing the open complex, and modulates the balance of TFIIH's helicase versus kinase activities during the initiation-to-elongation transition.
- **TFIIH**: a ten-subunit factor with two enzymatically distinct modules: the **core module** (including the **XPB** ATP-dependent DNA translocase/helicase, essential for promoter DNA unwinding) and the **CAK (CDK-activating kinase) module** (**CDK7**-cyclin H-MAT1, which phosphorylates the Pol II CTD, principally at **Ser5**, marking transition to early elongation and capping enzyme recruitment); TFIIH is also independently essential for **nucleotide excision repair (NER)**, linking transcription initiation machinery directly to a major DNA repair pathway.

```mermaid
graph TD
    TFIID["TFIID: TBP + TAFs — core promoter recognition"]
    TFIIA["TFIIA — stabilizes TBP-DNA"]
    TFIIB["TFIIB — bridges TFIID to Pol II, sets start site"]
    TFIIF["TFIIF — stabilizes Pol II recruitment"]
    TFIIE["TFIIE — recruits/regulates TFIIH"]
    TFIIH["TFIIH — DNA unwinding (XPB) + CTD kinase (CDK7)"]
    TFIID --> TFIIA
    TFIID --> TFIIB
    TFIIB --> TFIIF
    TFIIF --> TFIIE
    TFIIE --> TFIIH
```

### Stepwise Assembly Model

1. **TFIID binding** to the core promoter (TATA/Inr/DPE), bending DNA and establishing the initial scaffold (often the rate-limiting, regulatable commitment step).
2. **TFIIA and TFIIB recruitment**, stabilizing TFIID-DNA and creating the platform for Pol II docking; TFIIB's contacts with both TBP and DNA help establish transcription directionality and precise TSS positioning.
3. **RNA Pol II–TFIIF recruitment** to the TFIID-TFIIA-TFIIB-DNA complex, forming the **core PIC**.
4. **TFIIE recruitment**, which in turn recruits **TFIIH**, completing PIC assembly.
5. **ATP-dependent promoter melting**: TFIIH's XPB translocase activity unwinds promoter DNA around the TSS, forming the open complex and positioning the template strand in the Pol II active site — mechanistically analogous in outcome, though enzymatically distinct, from bacterial sigma-driven isomerization.
6. **CTD phosphorylation and promoter escape**: CDK7 (within TFIIH) phosphorylates the Pol II CTD at Ser5; combined with ATP-driven DNA scrunching/translocation, Pol II breaks core-promoter contacts, escapes the promoter, and TFIID, TFIIA, TFIIB, TFIIE, and TFIIH are generally left behind (a "scaffold complex" retaining TFIID/TFIIA/TFIIB at the promoter can facilitate rapid **PIC re-initiation** for subsequent rounds of transcription without full reassembly).

```mermaid
sequenceDiagram
    participant D as TFIID
    participant AB as TFIIA/TFIIB
    participant PF as Pol II/TFIIF
    participant EH as TFIIE/TFIIH
    D->>D: Binds core promoter, bends DNA
    AB->>D: Stabilize, bridge platform
    PF->>AB: Recruited, forms core PIC
    EH->>PF: TFIIE recruits TFIIH
    EH->>EH: TFIIH (XPB) unwinds DNA - open complex
    EH->>PF: CDK7 phosphorylates CTD Ser5
    PF->>PF: Promoter escape; scaffold (TFIID/A/B) retained for re-initiation
```

### The RNA Pol II Holoenzyme Model

- An alternative (and, in many cellular contexts, biologically predominant) route to PIC assembly involves recruitment of a large, pre-formed **Pol II holoenzyme**, comprising Pol II already associated with a subset of GTFs (commonly TFIIF, TFIIB, TFIIH) plus the **Mediator complex**, recruited to the promoter in a single step, often in response to activator-Mediator interactions at enhancers.
- **Mediator** is a large (~25-30 subunit), modular co-activator complex that physically bridges sequence-specific activator proteins bound at enhancers/promoter-proximal elements to the Pol II holoenzyme and GTFs, stimulating PIC assembly and stabilizing TFIIH's kinase activity toward the CTD; Mediator is functionally (though not structurally or evolutionarily) analogous to prokaryotic activator-RNAP bridging mechanisms (e.g., CAP-α-CTD contacts) in providing a physical link between regulatory DNA-binding proteins and the general transcription machinery.
- `[Inference]` The relative usage of stepwise-assembly versus holoenzyme-mediated PIC formation likely differs across genes, cell types, and regulatory states (e.g., first activation versus rapid re-initiation of an already-active gene), and should not be treated as a strict either/or dichotomy uniformly applicable to all Pol II promoters.

### Coordination with Core Promoter Elements

- The specific combination of core promoter elements present (TATA, Inr, DPE, BRE, MTE — see Eukaryotic Promoters and Core Elements) determines which GTF-DNA contacts are engaged and can influence PIC assembly kinetics, TSS precision, and even transcription directionality (e.g., a strong BREu element favors a specific TFIIB orientation, biasing directional initiation).
- At **TATA-less, CpG-island promoters**, TFIID engagement relies more heavily on TAF-Inr/DPE contacts and general chromatin context (e.g., nucleosome positioning, histone modifications) rather than strong TBP-TATA binding, consistent with the broader, more dispersed transcription start site usage characteristic of such promoters.

### Link to Nucleotide Excision Repair

**Example**

- **TFIIH's dual role** exemplifies direct mechanistic overlap between transcription and DNA repair: the same core TFIIH complex (including XPB and XPD helicases) that unwinds promoter DNA during PIC assembly is also a central component of the **nucleotide excision repair (NER)** pathway, where it unwinds DNA around a detected lesion to permit excision of damaged nucleotides.
- Mutations in TFIIH subunits (e.g., *XPB*, *XPD*) cause human genetic disorders including **xeroderma pigmentosum** and **trichothiodystrophy**, whose complex, sometimes overlapping clinical phenotypes (UV sensitivity, developmental abnormalities) reflect TFIIH's dual essential functions in both basal transcription and genome repair — a clear illustration of why disrupting a single multifunctional GTF subunit can produce a complex, pleiotropic disease phenotype.

### Comparative Summary of GTF Functions

| GTF | Primary Role | Key Enzymatic Activity |
| --- | --- | --- |
| TFIID | Core promoter recognition | None (TBP DNA-bending, TAF-DNA contacts) |
| TFIIA | Stabilizes TBP-DNA | None |
| TFIIB | Bridges TFIID to Pol II, sets TSS | None (DNA/protein binding only) |
| TFIIF | Stabilizes Pol II recruitment | None (assists later elongation) |
| TFIIE | Recruits/regulates TFIIH | None |
| TFIIH | Promoter melting, CTD phosphorylation, NER | XPB/XPD helicase; CDK7 kinase |

### Related Topics

- Eukaryotic core promoter elements (TATA box, Inr, DPE, BRE) and TSS selection
- RNA Pol II CTD phosphorylation code and co-transcriptional RNA processing
- Mediator complex structure and enhancer-promoter communication
- Nucleotide excision repair (NER) and TFIIH-linked genetic disorders
- Promoter-proximal pausing and P-TEFb-mediated release into elongation
- Chromatin remodeling and nucleosome positioning at promoters
- Transcriptional activators, coactivators, and enhancer looping mechanisms