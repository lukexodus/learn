## RNA Therapeutics


### Overview

RNA therapeutics comprise a class of drugs that act by modulating gene expression through base-pair complementarity with target RNA, rather than through direct protein binding as with conventional small-molecule or antibody-based drugs. This item surveys the major RNA therapeutic modalities — siRNA drugs, antisense oligonucleotides (ASOs), mRNA vaccines/therapeutics, and emerging approaches — synthesizing the mechanistic biology already covered (siRNA/RISC pathway, RNase H-dependent silencing) into their applied pharmaceutical context, including delivery chemistry, regulatory history, and current clinical landscape.

### Core Therapeutic Modalities

**1. siRNA Therapeutics**

Exploit the endogenous RNAi/RISC pathway (Dicer-independent when delivered as pre-formed duplexes, loading directly into AGO2) to achieve catalytic, sequence-specific mRNA cleavage, as covered mechanistically under siRNA biogenesis. Therapeutic siRNAs are chemically stabilized duplexes designed for near-perfect target complementarity, driving direct AGO2-mediated endonucleolytic cleavage of the target transcript.

**2. Antisense Oligonucleotides (ASOs)**

Single-stranded synthetic DNA or RNA analogues, generally 15–30 nucleotides, that hybridize to target RNA via Watson-Crick pairing. ASOs comprise synthetic single-stranded DNA or RNA analogues, generally 15–30 nucleotides in length, that hybridise to target RNA via Watson-Crick base pairing. ASOs act through mechanistically distinct routes depending on chemical design: [pharmafocusasia](https://www.pharmafocusasia.com/articles/decoding-antisense-oligonucleotides-mechanisms)

- **RNase H-mediated degradation**: predominates in gapmer designs, featuring a central DNA-like region flanked by modified nucleotides, where the hybrid recruits RNase H1, cleaving the target RNA strand — a protein-mediated cleavage mechanism distinct from Argonaute slicer activity [pharmafocusasia](https://www.pharmafocusasia.com/articles/decoding-antisense-oligonucleotides-mechanisms)
- **Steric hindrance**: blocks ribosomal translation or splicing factors without degradation, common in fully modified ASOs like morpholinos [pharmafocusasia](https://www.pharmafocusasia.com/articles/decoding-antisense-oligonucleotides-mechanisms)
- **Splice modulation**: alters pre-mRNA processing, promoting exon inclusion or skipping, exemplified by nusinersen (exon inclusion for spinal muscular atrophy) and eteplirsen (exon skipping for Duchenne muscular dystrophy) [pharmafocusasia](https://www.pharmafocusasia.com/articles/decoding-antisense-oligonucleotides-mechanisms)

**3. mRNA Therapeutics**

Deliver synthetic, translatable mRNA (rather than silencing an endogenous transcript) to direct transient production of a therapeutic protein or antigen in the recipient's own cells — mechanistically the inverse of silencing-based modalities, though sharing overlapping delivery chemistry (particularly lipid nanoparticle formulation) with siRNA therapeutics.

### Mermaid Diagram: RNA Therapeutic Modality Comparison

```mermaid
flowchart TD
    A[RNA Therapeutics] --> B[siRNA]
    A --> C[Antisense Oligonucleotide]
    A --> D[mRNA therapeutics]

    B --> B1[Loads into AGO2/RISC]
    B1 --> B2[Near-perfect complementarity]
    B2 --> B3[Endonucleolytic cleavage<br/>of target mRNA]

    C --> C1{ASO chemistry/design}
    C1 -->|Gapmer| C2[RNase H1 recruitment<br/>target strand cleavage]
    C1 -->|Fully modified,<br/>e.g. morpholino| C3[Steric block:<br/>translation or splicing]
    C1 -->|Splice-site targeted| C4[Exon inclusion<br/>or exon skipping]

    D --> D1[Delivered as translatable mRNA]
    D1 --> D2[Ribosome translates<br/>therapeutic protein/antigen]
```

### Delivery Platforms and Chemistry

- **Key Points**
  - **Lipid nanoparticles (LNPs)**: encapsulate the nucleic acid cargo, facilitating cellular uptake and endosomal escape; used for both siRNA (e.g., patisiran) and mRNA vaccine platforms, with hepatic tissue as the predominant target for systemic LNP-delivered siRNA due to natural liver accumulation
  - **GalNAc conjugation**: covalently links the siRNA or ASO to N-acetylgalactosamine, which binds the asialoglycoprotein receptor highly expressed on hepatocytes, enabling subcutaneous administration and hepatocyte-specific uptake without LNP encapsulation
  - **Chemical backbone/sugar modifications**: phosphorothioate linkages (nuclease resistance), 2′-O-methyl and 2′-fluoro sugar modifications (stability, reduced immunogenicity, enhanced target binding affinity), and locked nucleic acid (LNA) modifications collectively improve pharmacokinetic properties and reduce innate immune activation relative to unmodified oligonucleotides
  - siRNA delivery platforms compared across route, target tissue, and regulatory status show LNP (intravenous, hepatic) and GalNAc conjugate (subcutaneous, hepatocyte) as FDA-approved platforms, while viral vector shRNA (CNS-targeted) and aptamer-siRNA chimera approaches remain in earlier preclinical to investigational stages [patsnap](https://www.patsnap.com/resources/blog/rd-blog/sirna-therapeutic-technology-landscape-2026-patsnap-eureka/)

### Regulatory History and Approved Drug Classes

The first oligonucleotide therapeutic, fomivirsen (Vitravene), was approved by the FDA in 1998, with the field requiring roughly two decades to reach broader clinical consolidation. Inclisiran (Leqvio), approved in 2020, became the first siRNA therapy targeting a common metabolic disease by lowering LDL cholesterol, marking a shift from siRNA drugs for rare genetic diseases toward chronic, prevalent conditions. Vutrisiran (Amvuttra), approved in 2022, offered quarterly dosing, further demonstrating the long-acting treatment advantages achievable with chemically optimized siRNA design. In 2024, olezarsen (Tryngolza), an ASO targeting APOC3, and plozasiran (Redemplo), an siRNA targeting the same pathway, further expanded RNA-based therapeutics into lipid metabolism disorders, illustrating how siRNA and ASO modalities can be developed in parallel against the same therapeutic target. [encyclopedia.pub +3](https://encyclopedia.pub/20852)

As of 2026, siRNA therapeutics have matured into an approved drug category with at least four FDA-approved medicines and a robust pipeline spanning liver disease, cardiovascular disorders, oncology, and infectious disease, with Alnylam Pharmaceuticals' approved portfolio including patisiran, givosiran, and lumasiran for rare genetic, cardiovascular, and liver-targeted disorders. On the ASO side, by 2026 approvals span metabolic, neuromuscular, and hepatic disorders, with recent additions including donidalorsen (2025) for hereditary angioedema. [Book a demo +2](https://www.patsnap.com/resources/blog/rd-blog/sirna-therapeutic-technology-landscape-2026-patsnap-eureka/)

[Unverified: drug approval status, indications, and specific dates continue to change; the details above reflect search results current as of this response and should be verified against current FDA/EMA sources for any decision-relevant use.]

### Current Landscape and Pipeline Direction

- **Key Points**
  - 2026 has been described in industry analysis as bringing regulatory and pivotal data catalysts for RNAi and exon-skipping therapies, with antisense and siRNA programs transitioning from new to established modalities [biocentury](https://www.biocentury.com/article/658166)
  - Industry activity remains substantial: licensing deals such as GSK's exclusive rights acquisition for an siRNA asset targeting cardiometabolic disease and expanded siRNA partnerships targeting metabolic dysfunction-associated steatohepatitis (MASH) reflect continued pharmaceutical investment in the modality [bioworld](https://www.bioworld.com/articles/topic/289-rnai)[bioworld](https://www.bioworld.com/articles/topic/289-rnai)
  - Pipeline expansion is extending RNA therapeutics from rare genetic disorders into broader chronic diseases, enabled by advances in GalNAc conjugation and improved chemical modification chemistry [biochempeg](https://www.biochempeg.com/article/1476.html)
  - Emerging delivery platforms in earlier development stages include viral vector-delivered shRNA (particularly for CNS targeting, where systemic LNP/GalNAc delivery is less effective) and aptamer-siRNA chimeras for tumor-targeted delivery [Inference: the maturity and eventual clinical success of these earlier-stage platforms relative to established LNP/GalNAc approaches remains to be determined]

### Mechanistic Distinction: siRNA vs. ASO in Practice

| Feature | siRNA Therapeutics | Gapmer ASO | Steric-block ASO (e.g., morpholino) |
| --- | --- | --- | --- |
| Strand structure | Double-stranded duplex | Single-stranded | Single-stranded |
| Effector protein | AGO2 (RISC) | RNase H1 | None (steric mechanism only) |
| Mechanism | Catalytic endonucleolytic cleavage | Enzymatic cleavage (RNase H1) | Physical blockade, no cleavage |
| Typical outcome | mRNA knockdown | mRNA knockdown | Altered splicing or blocked translation |
| Representative approved drug | Patisiran, inclisiran, givosiran | Mipomersen (early gapmer) | Eteplirsen (exon-skipping) |

### Example

**Inclisiran mechanism and clinical rationale**: Inclisiran is a GalNAc-conjugated siRNA targeting PCSK9 mRNA in hepatocytes. Subcutaneous administration delivers the conjugate to the liver via asialoglycoprotein receptor-mediated uptake; the siRNA is processed into RISC, loading AGO2 with the guide strand, which directs near-perfect-complementarity cleavage of PCSK9 mRNA. Reduced PCSK9 protein production leads to increased LDL receptor recycling on the hepatocyte surface and consequently lower circulating LDL cholesterol. Because GalNAc-conjugated siRNAs are highly stable and hepatocyte uptake is efficient, inclisiran achieves durable target knockdown allowing twice-yearly dosing after an initial loading regimen — illustrating how chemical and delivery optimization translates the underlying catalytic RNAi mechanism into a clinically practical, infrequent-dosing therapeutic.

### Challenges and Limitations

- **Key Points**
  - **Tissue-restricted delivery**: current approved platforms (LNP, GalNAc) are effective primarily for liver-targeted delivery; extending RNA therapeutics to other tissues (muscle, CNS, lung) remains a major ongoing technical challenge, driving development of alternative delivery chemistries and vectors
  - **Off-target and immune effects**: as with RNAi research applications, therapeutic siRNA/ASO sequences must be screened for seed-based off-target silencing potential and immunostimulatory motifs, with chemical modification serving as the primary mitigation strategy
  - **Manufacturing and cost**: synthetic oligonucleotide manufacturing at pharmaceutical scale, combined with the specialized conjugation/formulation chemistry required, contributes to the relatively high cost of currently approved RNA therapeutics [Inference: specific cost figures and their trajectory are commercially and temporally variable and are not detailed here]

### Conclusion

RNA therapeutics have progressed from a single 1998 FDA approval to an established and rapidly expanding drug class spanning siRNA, antisense, and mRNA modalities, unified by their shared reliance on base-pair complementarity for target specificity but differentiated by distinct effector mechanisms — RISC/AGO2-mediated catalytic cleavage for siRNA, RNase H1-mediated or steric-blocking mechanisms for ASOs depending on chemical design, and direct translation for mRNA therapeutics. Continued advances in chemical modification and delivery platforms, particularly GalNAc conjugation and lipid nanoparticle formulation, have enabled expansion from rare monogenic diseases into prevalent chronic conditions, with tissue delivery beyond the liver remaining the primary frontier for the field's continued growth.

**Related Topics**

- PCSK9 and lipid metabolism as an siRNA/ASO therapeutic target class
- Lipid nanoparticle formulation chemistry and endosomal escape mechanisms
- mRNA vaccine platform design and codon optimization
- RNase H1 structure and gapmer ASO design principles
- CNS-targeted RNA therapeutic delivery challenges and emerging vectors
- Regulatory pathway considerations for oligonucleotide-based drugs