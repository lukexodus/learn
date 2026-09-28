## Protein Digestion and Amino Acid Pools


### Overview

Protein digestion is the enzymatic breakdown of dietary and endogenous proteins into absorbable amino acids and small peptides, occurring sequentially in the stomach, small intestine lumen, and intestinal brush border. Absorbed amino acids join the **amino acid pool** — a dynamic, whole-body reservoir of free amino acids continuously replenished by dietary intake and protein turnover, and continuously drawn down by protein synthesis, energy metabolism, and biosynthesis of nitrogen-containing compounds.

**Key Points**

- Digestion proceeds via gastric (pepsin), pancreatic (trypsin, chymotrypsin, elastase, carboxypeptidases), and brush-border (aminopeptidases, dipeptidases) proteolysis
- Absorption occurs as free amino acids, dipeptides, and tripeptides via distinct transporters
- The body maintains a small, tightly regulated free amino acid pool (~100 g in adults) turned over many times daily
- Amino acid pool is fed by diet, protein degradation, and de novo synthesis (nonessential amino acids); drained by protein synthesis, oxidation, and biosynthetic pathways
- Nitrogen balance reflects the net relationship between pool input and output

---

### Stage 1: Gastric Digestion

**Activation cascade**

- Chief cells secrete **pepsinogen** (zymogen); parietal cells secrete **HCl**, lowering gastric pH to ~1.5–2.5
- Low pH triggers autocatalytic cleavage of pepsinogen to active **pepsin** (an endopeptidase), which then also activates further pepsinogen molecules

**Action**

Pepsin cleaves peptide bonds preferentially adjacent to aromatic/hydrophobic residues (Phe, Trp, Tyr, Leu), producing a heterogeneous mixture of large peptides and some free amino acids. Gastric digestion is not essential for life (patients post-gastrectomy digest protein adequately via pancreatic/intestinal enzymes) but does contribute meaningfully under normal physiology, particularly by denaturing protein structure via acid, improving downstream enzyme access.

---

### Stage 2: Pancreatic (Luminal) Digestion

Pancreatic acinar cells secrete inactive zymogens into the duodenum, activated in a coordinated cascade:

**Activation cascade**

1. Duodenal brush-border enzyme **enteropeptidase (enterokinase)** cleaves **trypsinogen** → **trypsin**
2. Trypsin then autocatalytically activates more trypsinogen, and also activates:
   - Chymotrypsinogen → chymotrypsin
   - Proelastase → elastase
   - Procarboxypeptidase A/B → carboxypeptidase A/B

**Enzyme specificities**

| Enzyme | Class | Cleavage specificity |
| --- | --- | --- |
| Trypsin | Endopeptidase | C-terminal side of Lys, Arg |
| Chymotrypsin | Endopeptidase | C-terminal side of Phe, Trp, Tyr |
| Elastase | Endopeptidase | C-terminal side of small/neutral residues (Ala, Gly, Ser) |
| Carboxypeptidase A | Exopeptidase | Removes C-terminal aromatic/branched residues |
| Carboxypeptidase B | Exopeptidase | Removes C-terminal basic residues (Lys, Arg) |

Combined endopeptidase (internal cleavage) and exopeptidase (terminal cleavage) action reduces dietary protein to a mixture of free amino acids, dipeptides, and tripeptides.

---

### Stage 3: Brush-Border Digestion and Absorption

Intestinal enterocyte brush-border membrane bears additional peptidases:

- **Aminopeptidases**: remove amino acids sequentially from the N-terminus of oligopeptides
- **Dipeptidases**: hydrolyze dipeptides to free amino acids

**Absorption mechanisms**

- **Free amino acids**: absorbed via multiple Na⁺-dependent secondary active transporters, with distinct systems for neutral, acidic, and basic amino acids (analogous in logic to intestinal glucose absorption via SGLT1)
- **Di- and tripeptides**: absorbed intact via the **PepT1 transporter** (H⁺-coupled symport), then hydrolyzed intracellularly by cytoplasmic peptidases to free amino acids before entering portal blood
- Peptide-based absorption is often faster than free amino acid absorption because PepT1 has broader substrate tolerance and avoids competition effects seen among structurally similar free amino acids sharing a transporter

**Clinical correlate**: Hartnup disease (defective neutral amino acid transporter) and cystinuria (defective dibasic amino acid transporter) illustrate the amino-acid-class-specific nature of these transport systems — affected amino acids can often still be absorbed as di/tripeptides via PepT1, partially compensating for the defect.

```mermaid
flowchart TD
    A[Dietary Protein] --> B[Stomach: Pepsin - acid activated]
    B --> C[Large peptides]
    C --> D[Duodenum: Trypsin, Chymotrypsin, Elastase, Carboxypeptidases]
    D --> E[Oligopeptides, dipeptides, tripeptides, free AAs]
    E --> F[Brush border: Aminopeptidases, Dipeptidases]
    F --> G[Free Amino Acids]
    E --> H[PepT1 transporter - di/tripeptides]
    H --> I[Intracellular peptidases]
    I --> G
    G --> J[Portal Vein to Liver]
    J --> K[Systemic Amino Acid Pool]
```

---

### The Amino Acid Pool

**Definition and size**

The free amino acid pool refers to the total unbound amino acids distributed across intracellular (predominantly muscle) and extracellular (plasma) compartments. In a typical adult, this pool is estimated at roughly 100 g, a small fraction compared to the ~10–12 kg of amino acids present in total body protein — reflecting that the pool is a rapidly-cycling transit reservoir, not a large storage depot (unlike glycogen or triglyceride stores).

**Sources (Inputs)**

1. **Dietary protein digestion** — exogenous input, variable by intake
2. **Endogenous protein degradation** — continuous intracellular proteolysis (via ubiquitin-proteasome system and lysosomal/autophagic pathways) releases amino acids from turnover of cellular proteins
3. **De novo synthesis of nonessential amino acids** — via transamination and other biosynthetic routes (e.g., alanine from pyruvate, glutamate from α-ketoglutarate)

**Fates (Outputs)**

1. **Protein synthesis** — the largest single consumer of pool amino acids in most tissues
2. **Oxidative catabolism** — transamination/deamination followed by carbon skeleton entry into central metabolism (TCA cycle intermediates or acetyl-CoA/acetoacetyl-CoA) for energy or gluconeogenesis
3. **Biosynthesis of specialized nitrogen-containing compounds** — heme, purines/pyrimidines, neurotransmitters (e.g., dopamine, serotonin, GABA), creatine, glutathione
4. **Ammonia disposal via urea cycle** — nitrogen from catabolized amino acids is converted to urea for excretion

$$\text{Dietary protein} + \text{Endogenous degradation} + \text{De novo synthesis} \rightleftharpoons \text{Amino Acid Pool} \rightleftharpoons \text{Synthesis} + \text{Catabolism} + \text{Biosynthesis}$$

**Example**

Skeletal muscle is the largest reservoir of body protein and, during fasting, undergoes net proteolysis to release amino acids (particularly alanine and glutamine) into the pool; alanine travels to the liver for gluconeogenesis (glucose-alanine cycle), while glutamine serves as a major inter-organ nitrogen and fuel carrier to the intestine, kidney, and immune cells.

---

### Essential vs. Nonessential Amino Acids

| Category | Amino Acids | Notes |
| --- | --- | --- |
| Essential (must be dietary) | His, Ile, Leu, Lys, Met, Phe, Thr, Trp, Val | Cannot be synthesized de novo in humans (or synthesized at insufficient rates) |
| Conditionally essential | Arg, Cys, Gln, Gly, Pro, Tyr | Required exogenously during growth, illness, or metabolic stress |
| Nonessential | Ala, Asp, Asn, Glu, Ser (+ synthesis pathways for conditionally essential ones under normal states) | Synthesized endogenously from central metabolic intermediates |

Mnemonic: "PVT TIM HALL" (Phe, Val, Thr, Trp, Ile, Met, His, Arg — often included as conditionally essential — Leu, Lys) is commonly used, though mnemonic sets vary by textbook.

---

### Nitrogen Balance

Nitrogen balance reflects net amino acid pool dynamics at the whole-body level:

$$\text{Nitrogen Balance} = \text{Nitrogen Intake} - \text{Nitrogen Excretion (urine, feces, skin)}$$

- **Positive balance**: intake exceeds excretion (growth, pregnancy, recovery from illness — net protein synthesis exceeds degradation)
- **Negative balance**: excretion exceeds intake (starvation, severe illness, burns, uncontrolled diabetes — net protein degradation exceeds synthesis)
- **Zero balance (equilibrium)**: typical healthy, weight-stable adult

[Inference] Precise dietary protein requirements for maintaining zero nitrogen balance vary with age, physiological state, and activity level, and standard reference intake values (e.g., RDA figures) represent population-level estimates rather than fixed individual requirements.

---

### Common Errors and Clarifications

- Zymogens (pepsinogen, trypsinogen, etc.) are secreted in inactive form specifically to prevent autodigestion of the secretory cells and pancreatic tissue itself — activation is compartmentalized to the gut lumen
- Absorption of intact dipeptides/tripeptides via PepT1 is a **major**, not minor, absorption route — a substantial fraction of dietary amino acid nitrogen enters enterocytes as small peptides rather than free amino acids
- The amino acid pool is not a static "storage" pool analogous to fat or glycogen; there is no dedicated long-term storage form of amino acids in the body, which is why sustained inadequate protein intake results in net loss of functional (structural/enzymatic) body protein

**Next Steps**

- Amino Acid Catabolism: Transamination and Oxidative Deamination
- Urea Cycle and Nitrogen Disposal
- Glucose-Alanine Cycle and Inter-Organ Nitrogen Transport
- Glutamine Metabolism and Inter-Organ Ammonia Transport
- Protein Turnover: Ubiquitin-Proteasome System and Autophagy
- Essential Amino Acid Requirements and Protein Quality (PDCAAS)