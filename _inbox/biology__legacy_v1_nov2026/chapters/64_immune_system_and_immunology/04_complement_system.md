## Complement System


### Overview

The **complement system** is a network of more than 30 plasma and membrane-bound proteins that forms a major humoral arm of innate immunity. It is activated through proteolytic cascades, in which an inactive zymogen is cleaved to become an active protease that cleaves the next component. The system recognizes microbes, immune complexes, and altered host cells, then tags them for removal, recruits inflammatory cells, and in some cases lyses the target directly. It also links innate and adaptive immunity.

**Key Points**

- Three initiating routes, the **classical**, **lectin**, and **alternative** pathways, converge on cleavage of **C3** and then **C5**.
- Core effector outputs are **opsonization** (C3b, iC3b, C4b), **inflammation and chemotaxis** (the anaphylatoxins C3a, C5a, and C4a), and **cell lysis** (the membrane attack complex, MAC, C5b-9).
- Most complement proteins are synthesized in the liver (hepatocytes), with local production by macrophages, endothelial cells, and other cell types.
- Strong **regulatory proteins** protect host cells from complement attack. Deficiencies or dysregulation cause infection susceptibility, autoimmunity, or tissue injury.
- Complement also contributes to clearance of apoptotic cells and immune complexes, synaptic pruning, tissue regeneration, and shaping of B-cell and T-cell responses.
- Plasma concentrations, half-lives, and clinical reference values vary by assay, laboratory, and population.

---

### Nomenclature and Basic Chemistry

| Convention | Meaning |
| --- | --- |
| Classical pathway components | Designated C1 through C9 (numbered in order of discovery, not order of action) |
| Cleavage fragments | Lowercase suffix: the smaller fragment is usually "a" (C3a, C5a), and the larger fragment is "b" (C3b, C5b). C2 is an exception in common use, where C2a is the larger fragment and C2b is the smaller (nomenclature is inconsistent between sources) |
| Alternative pathway factors | Named by letters: factor B, factor D, factor P (properdin), factor H, factor I |
| Bar over a symbol (historical) | Indicates an enzymatically active complex (for example, C4b2a) |
| Inactivated fragments | Prefix "i" (iC3b) |

**Thioester bond.** C3 and C4 contain a reactive internal **thioester** bond that is buried in the native protein. Cleavage of C3 (to C3b) or C4 (to C4b) exposes the thioester, which can form a covalent amide or ester bond with nucleophilic groups (hydroxyl or amino groups) on nearby surfaces. If no surface is available within a very short time, water hydrolyzes the thioester and the fragment is inactivated in the fluid phase. This explains why complement activation is **localized** to the surface near the activating event.

**Approximate key components**

| Component | Notes |
| --- | --- |
| C3 | Most abundant complement protein in plasma (on the order of 1 mg/mL); central to all pathways |
| C1 complex | C1q (recognition), C1r and C1s (serine proteases) |
| C4, C2 | Substrates of C1s (and of MASP-2 in the lectin pathway) |
| Factor B, factor D | Alternative pathway protease components |
| Properdin (factor P) | Only known positive regulator; stabilizes C3 convertase |
| C5–C9 | Terminal pathway components |

---

### Overview of the Cascade

```mermaid
flowchart TD
    A["Classical: C1q binds IgM/IgG immune complexes, CRP, apoptotic cells"] --> A1["C1r/C1s activation"]
    A1 --> A2["C4 and C2 cleaved: C4b2b (classical C3 convertase)"]
    B["Lectin: MBL, ficolins, collectin-11 bind carbohydrate patterns"] --> B1["MASP-1 and MASP-2 activation"]
    B1 --> A2
    C["Alternative: spontaneous C3 tick-over, C3b on surfaces"] --> C1["Factor B and factor D: C3bBb (alternative C3 convertase)"]
    A2 --> D["C3 cleaved to C3a and C3b"]
    C1 --> D
    D --> E["C3b deposition: opsonization"]
    D --> F["C3a: anaphylatoxin"]
    E --> G["C5 convertase: C4b2b3b or C3bBb3b"]
    G --> H["C5 cleaved to C5a and C5b"]
    H --> I["C5a: anaphylatoxin, chemotaxis"]
    H --> J["C5b + C6, C7, C8, C9: membrane attack complex"]
    J --> K["Target cell lysis"]
```

---

### The Three Initiation Pathways

#### Classical Pathway

**Trigger.** Antibody-antigen complexes (IgM and IgG, particularly IgG1 and IgG3 in humans), plus antibody-independent triggers such as C-reactive protein bound to phosphocholine, serum amyloid P, apoptotic cells, and some viral and bacterial surface structures.

**Recognition molecule: C1q.** C1q is a hexamer of triple-helical "tulip-like" structures with globular heads (the recognition domains) and collagen-like tails. It circulates in the **C1 complex** with two molecules each of the serine proteases **C1r** and **C1s** (C1qr₂s₂).

**Steps**

1. Multiple globular heads of C1q bind the Fc regions of antigen-bound IgG (typically requiring at least two adjacent IgG molecules) or one pentameric IgM (after its conformational change on antigen binding).
2. Binding induces a conformational change that activates **C1r**, which cleaves and activates **C1s**.
3. Activated C1s cleaves **C4** into C4a (released) and **C4b**. C4b covalently attaches to the target surface through its thioester.
4. C1s cleaves **C2**, bound to C4b, into a larger fragment (C2b in current nomenclature) that remains attached and a smaller fragment.
5. The resulting complex **C4b2b** is the **classical pathway C3 convertase**.
6. C4b2b cleaves many molecules of C3 into C3a and **C3b**. Some C3b associates with C4b2b to form **C4b2b3b**, the **C5 convertase**.

**Control.** **C1 inhibitor (C1-INH, a serpin)** irreversibly binds C1r and C1s, dissociating them from C1q. C1-INH also inhibits MASP-1, MASP-2, kallikrein, and factor XIIa.

#### Lectin Pathway

**Trigger.** Pathogen-associated carbohydrate patterns (mannose, fucose, N-acetylglucosamine) on bacteria, fungi, and viruses, and some altered self surfaces.

**Recognition molecules.** **Mannose-binding lectin (MBL)**, **ficolins** (ficolin-1, -2, -3, which recognize acetylated structures), and **collectin-11** (collectin-kidney 1). These molecules circulate in association with **MBL-associated serine proteases (MASP-1, MASP-2, MASP-3)** and the non-enzymatic MAp19 and MAp44.

**Steps**

1. Binding to repetitively spaced sugars activates MASP-1 and MASP-2.
2. **MASP-2** cleaves C4 and C2 to generate the same **C4b2b** C3 convertase as the classical pathway. MASP-1 assists activation and can cleave C2 directly.
3. The cascade continues as for the classical pathway.

Reduced MBL levels arise from common structural gene variants and are associated with increased susceptibility to infection in some settings, particularly in childhood and in immunocompromised patients. The clinical effect is modest and context-dependent.

#### Alternative Pathway

**Trigger and character.** The alternative pathway provides continuous low-level surveillance and acts as an **amplification loop** for the other pathways. It can also be initiated directly on microbial surfaces lacking regulatory proteins.

**Tick-over.** Native C3 undergoes slow spontaneous hydrolysis of its thioester to form **C3(H₂O)**, which resembles C3b. C3(H₂O) binds **factor B**, and **factor D** cleaves factor B to form the fluid-phase convertase C3(H₂O)Bb, which cleaves more C3 into C3a and C3b.

**Steps**

1. Newly generated C3b attaches to a surface through its thioester.
2. Surface-bound C3b binds factor B, which **factor D** (a serine protease) cleaves into Ba (released) and Bb (remains bound). The complex **C3bBb** is the **alternative pathway C3 convertase**.
3. **Properdin** binds and stabilizes C3bBb, extending its half-life from minutes to longer.
4. C3bBb cleaves further C3, depositing more C3b in a positive feedback **amplification loop**. On a pathogen surface, this can produce large numbers of C3b molecules within minutes.
5. Binding of an additional C3b to C3bBb forms **C3bBb3b**, the **alternative pathway C5 convertase**.

**Why the alternative pathway discriminates self from non-self.** Host cells display sialic acids and other polyanions that recruit **factor H**, and they express membrane regulators (CR1, DAF, MCP). Many microbial surfaces lack these and permit unchecked amplification.

#### Pathway Comparison

| Feature | Classical | Lectin | Alternative |
| --- | --- | --- | --- |
| Typical activators | Antibody-antigen complexes, CRP, apoptotic cells | Microbial carbohydrates | Microbial surfaces, spontaneous tick-over, amplification of other pathways |
| Recognition molecule | C1q | MBL, ficolins, collectin-11 | C3b (and C3(H₂O)) |
| Initiating proteases | C1r, C1s | MASP-1, MASP-2 | Factor D |
| C3 convertase | C4b2b | C4b2b | C3bBb |
| C5 convertase | C4b2b3b | C4b2b3b | C3bBb3b |
| Requires antibody | Usually (with exceptions) | No | No |
| Role | Adaptive-innate link, immune complex clearance | Early innate defense | Amplification, constant surveillance |

---

### Terminal Pathway and the Membrane Attack Complex (MAC)

1. The C5 convertase cleaves **C5** into **C5a** (soluble anaphylatoxin) and **C5b**.
2. C5b binds **C6**, and the C5b6 complex binds **C7**, which exposes a hydrophobic region that inserts into the target membrane.
3. **C8** binds C5b-7, inserting further into the lipid bilayer.
4. **C9** molecules (about 10–18) polymerize around C5b-8, forming a transmembrane pore of approximately 10 nm inner diameter, the **MAC (C5b-9)**.
5. The pore disrupts ion and water balance and leads to osmotic lysis in susceptible cells. Sublytic MAC deposition on nucleated cells can also trigger signaling, calcium influx, and inflammatory responses.

**Relative importance.** Lysis by the MAC is critical for killing **Gram-negative bacteria with thin peptidoglycan layers**, particularly *Neisseria* species. Gram-positive bacteria with thick cell walls are resistant to MAC lysis and rely on opsonization.

**Clinical correlate.** Deficiencies of terminal components (C5–C9) cause recurrent, often severe, *Neisseria meningitidis* (and sometimes *N. gonorrhoeae*) infections.

---

### Effector Functions

| Function | Mediators | Mechanism and outcome |
| --- | --- | --- |
| **Opsonization** | C3b, iC3b, C4b | Phagocytes express complement receptors (CR1/CD35 binds C3b and C4b; CR3 [CD11b/CD18] and CR4 [CD11c/CD18] bind iC3b), enhancing phagocytosis |
| **Inflammation** | C3a, C5a (and C4a, weaker or debated) | Bind G-protein-coupled receptors C3aR and C5aR1 (CD88), causing mast cell degranulation, vasodilation, increased vascular permeability, smooth muscle contraction, and leukocyte activation |
| **Chemotaxis** | C5a (potent), C3a (weaker) | Recruits neutrophils and monocytes to the site of complement activation |
| **Lysis** | MAC (C5b-9) | Pore formation in susceptible membranes |
| **Immune complex clearance** | C3b/C4b attachment to immune complexes | Solubilizes complexes and promotes transport on red blood cell CR1 to the liver and spleen |
| **Apoptotic cell and debris clearance** | C1q, C3b, iC3b | Promotes non-inflammatory removal by phagocytes |
| **Adaptive immunity enhancement** | C3d, CR2 (CD21) | Antigen-bound C3d binds CR2 on B cells (part of the CD19-CD21-CD81 co-receptor), lowering the threshold for B-cell activation |
| **Neutrophil and endothelial activation** | C5a | Upregulation of adhesion molecules and the respiratory burst, also procoagulant effects |

The **anaphylatoxin** nature of C3a and C5a explains why massive complement activation can mimic allergic reactions. Anaphylatoxins are rapidly inactivated by plasma **carboxypeptidase N**, which removes the C-terminal arginine to form the less active C3a-desArg and C5a-desArg.

**Complement receptor 2 and C3d.** C3b is progressively cleaved by factor I to iC3b and then to C3dg and C3d. C3d remains covalently attached to antigen and acts as a natural molecular adjuvant by linking innate recognition to B-cell responses.

---

### Regulation of Complement

Complement is potent and potentially self-damaging, so regulation is essential. Regulators act at multiple stages.

| Regulator | Location | Target | Mechanism |
| --- | --- | --- | --- |
| **C1 inhibitor (C1-INH)** | Plasma | C1r, C1s, MASP-1, MASP-2 | Serpin; irreversibly inhibits and dissociates proteases |
| **C4-binding protein (C4BP)** | Plasma | C4b | Cofactor for factor I; accelerates decay of C4b2b |
| **Factor H** | Plasma (and bound to host surfaces) | C3b | Cofactor for factor I; accelerates decay of C3bBb; binds sialic acids and glycosaminoglycans |
| **Factor I** | Plasma | C3b, C4b | Serine protease that cleaves C3b and C4b (with cofactors) to inactive forms (iC3b, C4c, C4d) |
| **Decay-accelerating factor (DAF, CD55)** | Cell membrane (GPI-anchored) | C3 and C5 convertases | Dissociates convertases |
| **Membrane cofactor protein (MCP, CD46)** | Cell membrane | C3b, C4b | Cofactor for factor I |
| **Complement receptor 1 (CR1, CD35)** | Cell membrane (erythrocytes, leukocytes) | C3b, C4b | Decay acceleration and cofactor activity |
| **CD59 (protectin)** | Cell membrane (GPI-anchored) | C8, C9 | Prevents C9 polymerization, blocking MAC formation |
| **Vitronectin (S protein) and clusterin** | Plasma | C5b-7 and soluble MAC | Prevent insertion and lysis by soluble C5b-9 |
| **Carboxypeptidase N** | Plasma | C3a, C5a | Removes C-terminal arginine to reduce anaphylatoxin activity |
| **Properdin (positive regulator)** | Plasma | C3bBb | Stabilizes the alternative convertase |

**Principles**

- **Decay acceleration:** dissociating the catalytic subunit from the convertase (DAF, C4BP, factor H, CR1).
- **Cofactor activity:** helping factor I cleave C3b or C4b (factor H, MCP, C4BP, CR1).
- **Inhibition of proteases:** C1-INH.
- **Inhibition of the terminal pathway:** CD59, vitronectin, clusterin.

**Intrinsic half-lives.** C3 and C5 convertases are intrinsically unstable (the half-life of the alternative C3 convertase is on the order of minutes without properdin stabilization), which adds a natural time-limited safeguard.

**Distinguishing self from non-self** therefore depends on the balance of activating and regulating factors on a surface. Host cells present multiple regulators and sialic acid-rich glycocalyx, while microbes lack them or have different surface charge and structure.

---

### Complement Receptors

| Receptor | Ligand | Cells | Function |
| --- | --- | --- | --- |
| CR1 (CD35) | C3b, C4b, iC3b (weaker) | Erythrocytes, neutrophils, monocytes, B cells, follicular dendritic cells | Immune complex transport, phagocytosis assistance, regulation |
| CR2 (CD21) | C3d, iC3b, C3dg | B cells, follicular dendritic cells | B-cell co-receptor; also the Epstein-Barr virus receptor |
| CR3 (Mac-1, CD11b/CD18) | iC3b | Neutrophils, monocytes, macrophages, NK cells | Phagocytosis, adhesion |
| CR4 (CD11c/CD18) | iC3b | Dendritic cells, macrophages | Phagocytosis, adhesion |
| CRIg | C3b, iC3b | Kupffer cells, some macrophages | Clearance of C3-opsonized pathogens in the circulation |
| C3aR | C3a | Mast cells, neutrophils, eosinophils, macrophages, others | Inflammatory signaling |
| C5aR1 (CD88) | C5a | Neutrophils, monocytes, macrophages, endothelium, others | Chemotaxis, activation |
| C5aR2 (C5L2) | C5a, C5a-desArg | Various | Regulatory and signaling roles remain debated [Unverified: precise function is context-dependent] |

---

### Complement and Other Systems

- **Coagulation and kinin systems:** C1-INH inhibits factor XIIa and kallikrein. Thrombin and other coagulation proteases can cleave C3 and C5 under some conditions, and C5a promotes tissue factor expression. This interplay contributes to thrombo-inflammation.
- **Toll-like receptors:** complement and TLR signaling cooperate and cross-regulate, and C5aR1 signaling can amplify TLR responses.
- **Inflammasome and NETs:** intracellular complement ("complosome") signaling has been proposed in T cells and other cells. C3 and C5 can influence inflammasome activation and NET formation [Inference: intracellular complement biology is an active research area and not all findings are established].
- **Neural development:** C1q and C3 tag synapses for microglial elimination during development, and dysregulation has been implicated in neurodegenerative disease models [Inference: human relevance is under investigation].

---

### Complement in Host Defense

**Bacterial infection.** Opsonization with C3b and iC3b is the dominant mechanism for encapsulated bacteria (*Streptococcus pneumoniae*, *Haemophilus influenzae*, *Neisseria meningitidis*). The MAC is essential against *Neisseria*.

**Viral infection.** Complement contributes to neutralization and opsonization of virions and lysis of infected cells (enveloped viruses can be lysed by the MAC in some contexts).

**Fungal and parasitic infections.** Complement opsonizes fungal cell walls and some parasites, but many parasites have evolved evasion mechanisms.

**Immune evasion strategies**

| Mechanism | Example |
| --- | --- |
| Recruiting host regulators | *Neisseria meningitidis* factor H-binding protein; *Streptococcus pyogenes* M protein binds factor H and C4BP |
| Capsules and sialic acid mimicry | *N. meningitidis* group B polysialic acid capsule; group B *Streptococcus* sialylated capsule |
| Degrading complement components | *Pseudomonas aeruginosa* elastase; *Staphylococcus aureus* aureolysin |
| Blocking convertases | *S. aureus* proteins such as SCIN (inhibits C3 convertases) and Efb |
| Inhibiting C5a function | *S. aureus* CHIPS (chemotaxis inhibitory protein) |
| Blocking C3 deposition | *Borrelia* CRASP proteins bind factor H |
| Viral mimicry | Vaccinia virus complement control protein (VCP); herpesvirus gC binds C3b |
| Cleaving IgG or complement | *S. pyogenes* IdeS cleaves IgG; *S. pneumoniae* PspC binds factor H |

---

### Clinical Aspects: Deficiencies

| Deficient component | Typical clinical picture |
| --- | --- |
| C1q, C1r/C1s, C4, C2 (classical pathway) | Strong association with systemic lupus erythematosus (SLE) and immune complex disease (C1q deficiency has the strongest association); also infection by encapsulated bacteria. C2 deficiency is the most common homozygous complement deficiency in many populations of European ancestry, with variable clinical presentation |
| MBL, MASPs, ficolins | Variable and often mild; possible increased infections in childhood or immunocompromise |
| C3 | Severe recurrent pyogenic infections, immune complex glomerulonephritis |
| Factor D, properdin | Neisserial infections (properdin deficiency is X-linked) |
| Factor H or factor I | Uncontrolled C3 consumption, recurrent infections, atypical hemolytic uremic syndrome (aHUS), C3 glomerulopathy |
| C5–C9 (terminal pathway) | Recurrent *Neisseria* infections (C9 deficiency, relatively common in Japan, is often mild) |
| C1-INH | **Hereditary angioedema (HAE)** |
| DAF (CD55) and CD59 | Complement-mediated hemolysis in **paroxysmal nocturnal hemoglobinuria (PNH)** |

**Hereditary angioedema (HAE).** Deficiency or dysfunction of C1-INH (types I and II) causes recurrent episodes of non-pruritic swelling without urticaria. The swelling is driven mainly by **bradykinin** (because C1-INH also inhibits kallikrein and factor XIIa), not histamine, so antihistamines, corticosteroids, and epinephrine are generally ineffective. Complement testing shows low C4 (and low C1-INH level or function). Treatments include C1-INH concentrates, bradykinin B2 receptor antagonists (icatibant), kallikrein inhibitors (ecallantide, lanadelumab, berotralstat), and other agents.

**Paroxysmal nocturnal hemoglobinuria (PNH).** An acquired clonal disorder of hematopoietic stem cells caused by somatic mutations in the *PIGA* gene, leading to loss of GPI-anchored proteins including **DAF and CD59**. Red cells are susceptible to complement-mediated intravascular hemolysis, causing hemoglobinuria, anemia, thrombosis, and smooth muscle dystonia. Therapy targets complement (below).

**Atypical hemolytic uremic syndrome (aHUS).** Dysregulated alternative pathway activation (variants in *CFH*, *CFI*, *MCP*, *CFB*, *C3*, or anti-factor H autoantibodies) leads to endothelial injury, thrombotic microangiopathy, hemolytic anemia, thrombocytopenia, and kidney injury.

**C3 glomerulopathy.** Alternative pathway dysregulation (including C3 nephritic factors, autoantibodies that stabilize C3 convertase) with C3 deposition in glomeruli.

---

### Complement in Disease Pathogenesis

| Condition | Role of complement |
| --- | --- |
| Systemic lupus erythematosus | Immune complexes activate the classical pathway, causing tissue damage. Low C3 and C4 correlate with disease activity in many patients, and early classical component deficiency paradoxically predisposes to SLE (impaired clearance of apoptotic material and immune complexes) |
| Immune complex glomerulonephritis | Complement activation and C3 deposition in glomeruli |
| Age-related macular degeneration (AMD) | A common variant in *CFH* (Y402H) is associated with increased risk. Dysregulated alternative pathway activity in the retina is implicated |
| Autoimmune hemolytic anemia (cold agglutinin disease) | IgM autoantibodies activate the classical pathway on red cells, leading to extravascular hemolysis through C3b opsonization (and intravascular hemolysis in some cases) |
| Myasthenia gravis | Autoantibodies to the acetylcholine receptor activate complement, damaging the neuromuscular junction |
| Neuromyelitis optica spectrum disorder | Anti-aquaporin-4 IgG activates complement against astrocytes |
| Ischemia-reperfusion injury | Complement activation by damaged tissue contributes to injury (myocardial infarction, stroke, transplantation) |
| Transplant rejection | Antibody-mediated rejection involves complement activation, and C4d deposition in biopsy is a marker |
| Sepsis | Excessive C5a is associated with neutrophil dysfunction and organ damage |
| COVID-19 | Complement activation has been associated with severe disease and thrombo-inflammation [Inference: causal contribution and optimal therapeutic targeting remain areas of ongoing study] |
| Alzheimer's disease and other neurodegeneration | Complement-mediated synapse loss has been implicated in preclinical models [Speculation: therapeutic relevance in humans remains unclear] |

---

### Laboratory Assessment

| Test | Principle | Interpretation |
| --- | --- | --- |
| **CH50 (total hemolytic complement)** | Measures the serum dilution that lyses 50% of antibody-sensitized sheep erythrocytes (tests the classical and terminal pathways) | Low in classical or terminal pathway deficiency or consumption; sample handling matters because complement is labile |
| **AH50 (alternative pathway hemolytic assay)** | Uses rabbit or guinea pig erythrocytes in conditions that favor the alternative pathway | Low in alternative pathway or terminal pathway deficiency |
| **C3 and C4 levels (immunoassays)** | Quantify antigenic protein | Low C3 and C4 suggest classical pathway consumption (for example, active lupus nephritis); low C3 with normal C4 suggests alternative pathway activation (C3 glomerulopathy, post-infectious glomerulonephritis); low C4 with normal C3 suggests C1-INH deficiency (HAE) or early classical pathway deficiency |
| **C1-INH level and function** | Antigenic and functional assays | Diagnose HAE types I and II |
| **C1q assays, anti-C1q antibodies** | Antigenic or autoantibody detection | Evaluate C1q deficiency, hypocomplementemic urticarial vasculitis, lupus nephritis |
| **Complement split products (C3d, C4d, sC5b-9)** | Detect activation | Indicate in vivo activation; C4d staining of renal allograft biopsies |
| **Flow cytometry for CD55 and CD59** | Detects GPI-anchored protein deficiency on blood cells | Diagnosis of PNH (with FLAER) |
| **Factor H, factor I, MCP, autoantibody testing; genetic testing** | Evaluate aHUS and C3 glomerulopathy | Identify regulatory defects |

**Pre-analytical caution.** Complement activity degrades quickly at room temperature, so samples for hemolytic assays usually require prompt processing or freezing, and assay results should be interpreted with the reference ranges of the performing laboratory.

**Example: interpreting a pattern**

A patient with fatigue, facial swelling, and tea-colored urine has low C3, low C4, elevated anti-dsDNA antibodies, and proteinuria. The combined low C3 and C4 pattern is consistent with classical pathway consumption from immune complexes, and the picture suggests lupus nephritis (confirmation requires clinical evaluation and often kidney biopsy). In contrast, a child with low C3, normal C4, and a recent streptococcal infection fits post-infectious glomerulonephritis, which activates the alternative pathway.

---

### Therapeutic Targeting of Complement

| Agent (class) | Target | Main clinical uses |
| --- | --- | --- |
| **Eculizumab, ravulizumab** (monoclonal antibodies) | C5 (prevent cleavage to C5a and C5b) | PNH, aHUS, generalized myasthenia gravis, NMOSD (eculizumab and ravulizumab have differing label indications) |
| **Pegcetacoplan** (pegylated peptide) | C3 | PNH; also approved for geographic atrophy in AMD (intravitreal formulation) |
| **Iptacopan** (oral factor B inhibitor) | Factor B | PNH and other alternative-pathway-mediated disease (indications evolve) |
| **Danicopan** (oral factor D inhibitor) | Factor D | Add-on therapy for extravascular hemolysis in PNH |
| **Avacincaptad pegol** (aptamer) | C5 | Geographic atrophy in AMD |
| **Sutimlimab** (monoclonal antibody) | C1s | Cold agglutinin disease |
| **C1-INH concentrates (plasma-derived and recombinant)** | C1-INH replacement | HAE prophylaxis and treatment |
| **Avacopan** (oral small molecule) | C5aR1 | ANCA-associated vasculitis |
| **Crovalimab and others** | C5 | PNH (approval status varies by region) |

Indications, approvals, and availability vary by country and may have changed. Verify with current regulatory labeling.

**Safety consideration.** Blocking the terminal pathway (anti-C5) markedly increases the risk of invasive **meningococcal infection**, so patients require vaccination against *Neisseria meningitidis* (and often antibiotic prophylaxis), and monitoring. Inhibition of C3 or proximal pathways increases the risk of infections by encapsulated bacteria (*S. pneumoniae*, *H. influenzae*, *N. meningitidis*), so vaccination is also required.

---

### Quantitative Perspective

Complement activation can be modeled as a cascade amplifier. If one convertase cleaves $k$ substrate molecules before decay, and each stage multiplies output, total amplification across stages is the product of the stage gains:

$$G_{total} = \prod_{i=1}^{n} g_i$$

where $g_i$ is the gain of stage $i$.

**Example**

Suppose a single C4b2b C3 convertase cleaves about 100 C3 molecules during its lifetime, and each deposited C3b then helps form alternative convertases that each produce 50 more C3b. The illustrative gain is:

```python
c3_per_classical_convertase = 100
c3_per_alt_convertase = 50
initial_convertases = 1

first_round = initial_convertases * c3_per_classical_convertase
second_round = first_round * c3_per_alt_convertase

print(first_round)
print(second_round)
```

**Output**

```plaintext
100
5000
```

These numbers are illustrative only. Real yields depend on convertase half-life, surface properties, regulator density, and diffusion, and they are tightly capped by regulators in vivo.

The balance on a surface can be described conceptually by comparing the rate of convertase formation to the rate of decay and inactivation:

$$\text{Net C3b accumulation} \propto k_{formation}[C3b][B] - (k_{decay} + k_{cofactor}[H, I])[C3bBb]$$

The equation is schematic and not a validated quantitative model.

---

### Illustration: Complement Effector Outputs

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Complement effector outputs">
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Complement Convergence and Effector Outputs (svg_diagram)</text>
<rect x="30" y="60" width="150" height="40" fill="#90caf9" stroke="#555555" />
<text x="105" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Classical (C1q)</text>
<rect x="30" y="115" width="150" height="40" fill="#a5d6a7" stroke="#555555" />
<text x="105" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Lectin (MBL, ficolins)</text>
<rect x="30" y="170" width="150" height="40" fill="#fff59d" stroke="#555555" />
<text x="105" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Alternative (C3b, B, D)</text>
<line x1="180" y1="80" x2="250" y2="130" stroke="#555555" stroke-width="1.5" />
<line x1="180" y1="135" x2="250" y2="135" stroke="#555555" stroke-width="1.5" />
<line x1="180" y1="190" x2="250" y2="140" stroke="#555555" stroke-width="1.5" />
<rect x="250" y="110" width="130" height="50" fill="#ffccbc" stroke="#555555" />
<text x="315" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">C3 cleavage</text>
<text x="315" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">C3 convertases</text>
<line x1="380" y1="125" x2="450" y2="75" stroke="#555555" stroke-width="1.5" />
<line x1="380" y1="135" x2="450" y2="135" stroke="#555555" stroke-width="1.5" />
<line x1="380" y1="145" x2="450" y2="195" stroke="#555555" stroke-width="1.5" />
<rect x="450" y="55" width="160" height="40" fill="#ce93d8" stroke="#555555" />
<text x="530" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Opsonization</text>
<text x="530" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">(C3b, iC3b, C4b)</text>
<rect x="450" y="115" width="160" height="40" fill="#ffab91" stroke="#555555" />
<text x="530" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Inflammation, chemotaxis</text>
<text x="530" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">(C3a, C5a)</text>
<rect x="450" y="175" width="160" height="40" fill="#ef9a9a" stroke="#555555" />
<text x="530" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Lysis: MAC (C5b-9)</text>
<text x="530" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">via C5 convertase</text>
<rect x="30" y="260" width="580" height="90" fill="#eceff1" stroke="#555555" />
<text x="320" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Regulation on host cells</text>
<text x="320" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">C1-INH (proteases) | Factor H, C4BP, CR1, MCP, factor I (C3b/C4b)</text>
<text x="320" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">DAF/CD55 (convertase decay) | CD59, vitronectin, clusterin (MAC)</text>
<text x="320" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Carboxypeptidase N (C3a, C5a)</text>
</svg>

---

### Worked Example: Complement Response to Encapsulated Bacteria

**Example**

*Streptococcus pneumoniae* enters the bloodstream.

1. Naturally occurring antibodies, CRP, and the alternative pathway begin depositing C3b on the capsule. In an immune host, specific IgG enhances classical pathway activation.
2. C3 convertases amplify deposition, coating the bacterium with C3b and iC3b.
3. Splenic and hepatic macrophages and neutrophils bind C3b and iC3b through CR1, CR3, CR4, and CRIg and phagocytose the bacteria. The spleen is especially important for clearing opsonized encapsulated organisms.
4. C3a and C5a recruit neutrophils and increase vascular permeability.
5. Because the bacterium has a thick Gram-positive cell wall, the MAC contributes little to killing; opsonophagocytosis dominates.

**Conclusion**

This example illustrates why patients with C3 deficiency or asplenia are especially prone to infection by encapsulated bacteria, and why pneumococcal vaccination is recommended in these groups.

---

### Common Misconceptions

- **"Complement just punches holes in bacteria."** MAC-mediated lysis is only one effector arm, and for many pathogens opsonization and inflammation matter more.
- **"Complement requires antibody."** The lectin and alternative pathways are antibody-independent, and the classical pathway can be triggered by CRP and other molecules.
- **"Complement numbering shows the order of the reaction."** C1, C4, C2, C3, C5–C9 is the actual classical sequence, because numbers reflect discovery order.
- **"Low complement always means lupus."** Low C3/C4 occurs in other immune complex diseases, infections, C3 glomerulopathy, genetic deficiencies, and consumptive states (and liver disease reduces synthesis).
- **"Complement is only in the blood."** Cells produce complement locally, and intracellular complement functions have been described.
- **"HAE responds to antihistamines."** HAE is bradykinin-mediated, not histamine-mediated.

---

### Study Summary

| Topic | Key facts |
| --- | --- |
| Pathways | Classical (C1q), lectin (MBL, ficolins), alternative (C3 tick-over) |
| C3 convertases | C4b2b (classical and lectin), C3bBb (alternative) |
| C5 convertases | C4b2b3b, C3bBb3b |
| Effectors | Opsonins (C3b, iC3b), anaphylatoxins (C3a, C5a), MAC (C5b-9) |
| Key regulators | C1-INH, factor H, factor I, C4BP, CR1, MCP, DAF, CD59 |
| Classic deficiency associations | Classical components: lupus and immune complex disease; C3: pyogenic infections; terminal components: *Neisseria*; C1-INH: HAE; DAF/CD59: PNH |
| Therapeutics | C5, C3, factor B and D, C1s, C5aR1 inhibitors; C1-INH replacement |

**Next Steps**

- Pattern recognition receptors and their links to complement activation
- Innate immune cells and complement receptor biology
- Antibody structure and effector functions (Fc-mediated complement activation)
- Hypersensitivity reactions and immune complex disease
- Autoimmune diseases (systemic lupus erythematosus, myasthenia gravis, neuromyelitis optica)
- Coagulation, kallikrein-kinin system, and thrombo-inflammation
- Pathogen immune evasion strategies
- Complement-targeted therapeutics and clinical trial landscape
- Transplant immunology and antibody-mediated rejection
- Vaccination strategies for complement-deficient and asplenic patients