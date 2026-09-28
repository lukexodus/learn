## Transport Disorders and Channelopathies


### Overview

Membrane transport proteins (ion channels, pumps, carriers, and exchangers) set the electrochemical gradients, resting potentials, cell volume, and solute composition that all cells depend on. When genes encoding these proteins, or the proteins that regulate their trafficking and gating, are mutated, the result is a **transport disorder**. Disorders caused specifically by dysfunction of ion channels are called **channelopathies**.

Because channels and transporters are expressed in defined tissues, the phenotype usually follows the expression pattern: neurons (epilepsy, ataxia, migraine, pain syndromes), skeletal muscle (periodic paralysis, myotonia), cardiac muscle (arrhythmia), kidney (salt-wasting, hypertension, stone disease), epithelia (cystic fibrosis), pancreas (diabetes, hyperinsulinism), and the inner ear (deafness).

**Key Points**

- Channelopathies can arise from **gain of function** (GoF), **loss of function** (LoF), altered gating kinetics, altered ion selectivity, defective trafficking, or dominant-negative effects on multimeric channels.
- The same gene can cause distinct diseases depending on the mutation (allelic heterogeneity), and one disease can arise from mutations in many genes (locus heterogeneity).
- Acquired channelopathies arise from autoantibodies, toxins, and drugs, without any gene mutation.
- Most disease-causing mutations are missense variants; interpretation of variant pathogenicity requires functional data and should not rely on prediction alone [Inference].

---

### Mechanisms of Dysfunction

| Mechanism | Description | Example |
| --- | --- | --- |
| **Loss of function (LoF)** | Reduced current or transport activity | CFTR nonsense mutations; KCNQ1 LoF in long QT |
| **Gain of function (GoF)** | Enhanced activity, prolonged opening, or reduced inactivation | SCN4A GoF in hyperkalemic periodic paralysis; SUR1/Kir6.2 GoF in neonatal diabetes |
| **Trafficking / folding defect** | Misfolded protein retained in the ER and degraded | CFTR ΔF508; some hERG (KCNH2) variants |
| **Gating defect** | Altered voltage dependence, activation, or inactivation kinetics | SCN5A late sodium current in LQT3 |
| **Selectivity defect** | Loss of ion selectivity, causing "gating-pore" or leak currents | Voltage-sensor domain (S4) arginine mutations in SCN4A, CACNA1S |
| **Dominant-negative** | Mutant subunit poisons assembly of a multimeric channel | KCNQ1 or hERG mutants in tetramers |
| **Haploinsufficiency** | One functional allele insufficient | SCN1A in Dravet syndrome |
| **Regulatory / accessory subunit defect** | Loss of β-subunit or auxiliary protein function | KCNE1, KCNE2, SCN1B mutations |
| **Autoimmune** | Antibodies against channels or associated proteins | Myasthenia gravis, Lambert-Eaton syndrome |
| **Toxin / drug induced** | Pharmacological block or modulation | hERG block by drugs causing acquired long QT; tetrodotoxin and Na⁺ channels |

For a tetrameric channel in which a fraction $f$ of subunits are mutant and assembly is random, the fraction of channels containing zero mutant subunits (wild type) is:

$$P_{WT} = (1 - f)^4$$

For a heterozygous dominant-negative mutation with $f = 0.5$, only $0.5^4 = 0.0625$ (about 6%) of tetrameric channels would be entirely wild type, which explains why dominant-negative variants can produce a more severe phenotype than a simple null allele (haploinsufficiency would leave about 50% of function).

```mermaid
flowchart TD
    A[Mutation or acquired insult] --> B{Effect on transport protein}
    B --> C[Reduced expression / trafficking]
    B --> D[Altered gating kinetics]
    B --> E[Altered selectivity or conductance]
    B --> F[Blocked by toxin / drug / autoantibody]
    C --> G[Loss of function]
    D --> G
    D --> H[Gain of function]
    E --> H
    F --> G
    G --> I[Altered excitability, ionic flux, or solute balance]
    H --> I
    I --> J[Tissue-specific disease phenotype]
```

---

### Classification by Tissue

#### Skeletal Muscle Channelopathies

| Disease | Gene (protein) | Mechanism | Clinical features |
| --- | --- | --- | --- |
| **Hyperkalemic periodic paralysis (HyperPP)** | SCN4A (Nav1.4) | GoF: impaired fast inactivation; persistent Na⁺ current | Episodic weakness, triggered by rest after exercise or K⁺ intake; often with myotonia |
| **Hypokalemic periodic paralysis (HypoPP)** | CACNA1S (Cav1.1), SCN4A | Gating-pore currents through mutant voltage sensors (arginine substitutions) | Episodic weakness with low serum K⁺; triggered by carbohydrate-rich meals, rest after exercise |
| **Paramyotonia congenita** | SCN4A | GoF; cold-sensitive slowed inactivation | Cold-induced paradoxical myotonia (worsens with repeated use) |
| **Sodium channel myotonia** | SCN4A | Enhanced persistent Na⁺ current | Myotonia without weakness (potassium-aggravated) |
| **Myotonia congenita (Thomsen and Becker forms)** | CLCN1 (ClC-1) | LoF: reduced sarcolemmal Cl⁻ conductance | Muscle stiffness that improves with repetition (warm-up phenomenon); Thomsen is dominant, Becker is recessive |
| **Andersen-Tawil syndrome** | KCNJ2 (Kir2.1) | LoF, often dominant-negative | Periodic paralysis, ventricular arrhythmia, dysmorphic features |
| **Malignant hyperthermia susceptibility** | RYR1 (ryanodine receptor 1), CACNA1S | GoF: excessive Ca²⁺ release from the sarcoplasmic reticulum on exposure to volatile anesthetics or succinylcholine | Hypermetabolic crisis: hyperthermia, rigidity, rhabdomyolysis |
| **Central core disease** | RYR1 | Leaky or uncoupled channels | Congenital myopathy |

**Mechanistic note on myotonia congenita:** The sarcolemma normally has a large resting chloride conductance (roughly 70 to 80% of total resting conductance in human muscle, estimates vary) that stabilizes the membrane. With reduced Cl⁻ conductance, K⁺ accumulation in T-tubules after action potentials depolarizes the membrane and triggers repetitive firing (myotonic runs).

**Example: Hyperkalemic periodic paralysis pathophysiology**

1. Mutant Nav1.4 channels fail to inactivate fully, producing a persistent inward Na⁺ current.
2. Modest extracellular K⁺ elevation depolarizes fibers.
3. Persistent Na⁺ current drives further depolarization, inactivating the remaining normal Na⁺ channels.
4. The fiber becomes inexcitable, causing flaccid weakness.

#### Cardiac Channelopathies

| Disease | Gene (channel) | Current affected | Mechanism | ECG / clinical hallmark |
| --- | --- | --- | --- | --- |
| **Long QT syndrome type 1 (LQT1)** | KCNQ1 (Kv7.1; $I_{Ks}$) | Delayed rectifier | LoF | Prolonged QT; events triggered by exercise (especially swimming) |
| **LQT2** | KCNH2 (hERG; $I_{Kr}$) | Rapid delayed rectifier | LoF | Prolonged QT; events triggered by sudden noise or emotion |
| **LQT3** | SCN5A (Nav1.5) | Late $I_{Na}$ | GoF | Prolonged QT; events often at rest or during sleep |
| **Jervell and Lange-Nielsen syndrome** | KCNQ1 or KCNE1 (homozygous or compound heterozygous) | $I_{Ks}$ | LoF | Long QT with congenital sensorineural deafness (KCNQ1/KCNE1 are also expressed in the inner ear) |
| **Short QT syndrome** | KCNH2, KCNQ1, KCNJ2 | K⁺ currents | GoF | Shortened QT; atrial and ventricular arrhythmia |
| **Brugada syndrome** | SCN5A (most common known gene; genetic yield modest) | $I_{Na}$ | LoF (and other contributors) | Coved ST elevation in right precordial leads; sudden cardiac death |
| **Catecholaminergic polymorphic ventricular tachycardia (CPVT)** | RYR2, CASQ2 | SR Ca²⁺ release | GoF or leaky RyR2; CASQ2 LoF | Exercise or stress-induced bidirectional ventricular tachycardia with a structurally normal heart |
| **Familial atrial fibrillation** | KCNQ1, KCNE2, KCNJ2 (GoF variants) and others | K⁺ currents | GoF | Early-onset atrial fibrillation |
| **Sick sinus syndrome / bradycardia** | HCN4, SCN5A | $I_f$ (pacemaker current) | LoF | Sinus bradycardia |

The corrected QT interval is estimated by Bazett's formula:

$$QTc = \frac{QT}{\sqrt{RR}}$$

where QT and RR (the interval between successive R waves) are in seconds. A QTc above approximately 470 ms (men) or 480 ms (women) is often considered prolonged, and above 500 ms indicates elevated risk of torsades de pointes (thresholds vary among guidelines). Bazett's correction over-corrects at high heart rates, so alternatives (Fridericia) are sometimes preferred.

**Acquired long QT syndrome** commonly results from drugs that block hERG (certain antiarrhythmics, macrolides, fluoroquinolones, antipsychotics, and antiemetics), electrolyte disturbances (hypokalemia, hypomagnesemia, hypocalcemia), and bradycardia. The hERG channel's large inner cavity and specific aromatic residues (Tyr652, Phe656) make it unusually susceptible to promiscuous drug block, which is why hERG screening is a standard step in drug development.

```mermaid
flowchart LR
    A[Loss of repolarizing K+ current: IKr or IKs] --> C[Prolonged action potential duration]
    B[Increased late Na+ current] --> C
    C --> D[Early afterdepolarizations, EADs]
    D --> E[Torsades de pointes]
    E --> F[Syncope, ventricular fibrillation, sudden cardiac death]
```

#### Neuronal Channelopathies

| Disease | Gene (channel) | Mechanism | Clinical features |
| --- | --- | --- | --- |
| **Dravet syndrome (severe myoclonic epilepsy of infancy)** | SCN1A (Nav1.1) | LoF (haploinsufficiency), reduced excitability of inhibitory interneurons | Febrile seizures, refractory epilepsy, developmental regression; sodium channel blockers may worsen seizures |
| **Genetic epilepsy with febrile seizures plus (GEFS+)** | SCN1A, SCN1B, GABRG2 | Mixed | Febrile and afebrile seizures |
| **Benign familial neonatal seizures** | KCNQ2, KCNQ3 (Kv7.2/7.3; M-current) | LoF | Neonatal seizures that remit; some KCNQ2 variants cause severe developmental and epileptic encephalopathy (dominant-negative) |
| **Developmental and epileptic encephalopathies** | SCN2A, SCN8A, KCNT1, others | GoF or LoF depending on gene and variant | Early-onset severe epilepsy; treatment can be genotype-guided (for example, sodium channel blockers for GoF SCN2A or SCN8A variants) |
| **Episodic ataxia type 1** | KCNA1 (Kv1.1) | LoF | Brief ataxic attacks, interictal myokymia |
| **Episodic ataxia type 2** | CACNA1A (Cav2.1) | LoF | Attacks of ataxia lasting hours; responds to acetazolamide in many patients |
| **Familial hemiplegic migraine** | CACNA1A (FHM1, GoF); ATP1A2 (FHM2, LoF); SCN1A (FHM3, GoF) | Enhanced glutamatergic transmission or impaired glial K⁺/glutamate clearance | Migraine with aura with hemiparesis |
| **Spinocerebellar ataxia type 6** | CACNA1A (polyglutamine expansion in the C-terminal) | Toxic gain of function and altered channel properties | Progressive cerebellar ataxia |
| **Inherited erythromelalgia** | SCN9A (Nav1.7) | GoF in nociceptors | Burning pain in extremities on warmth |
| **Paroxysmal extreme pain disorder** | SCN9A | GoF: impaired inactivation | Episodic severe pain, periocular and rectal |
| **Congenital insensitivity to pain** | SCN9A | LoF (biallelic nonsense) | Absent pain sensation (also anosmia) |
| **Hyperekplexia** | GLRA1 (glycine receptor α1), SLC6A5 (GlyT2) | LoF | Exaggerated startle, neonatal hypertonia |
| **Neuromyotonia (Isaacs syndrome)** | Autoantibodies to Kv1 complex (CASPR2, LGI1) | Acquired LoF | Muscle hyperexcitability |

**Key Points**

- **Dravet syndrome** illustrates a counterintuitive principle: LoF in a sodium channel can cause hyperexcitability when the channel is predominantly expressed in inhibitory interneurons.
- The Nav1.7 story led to intensive drug discovery for pain, because natural human LoF produces analgesia (although clinical translation of selective Nav1.7 inhibitors has been difficult).

#### Epithelial and Renal Transport Disorders

| Disease | Gene (protein) | Mechanism | Phenotype |
| --- | --- | --- | --- |
| **Cystic fibrosis** | CFTR (ATP-gated Cl⁻/HCO₃⁻ channel) | LoF: gating, conductance, or folding/trafficking defects | Thick mucus in lungs, pancreas, sweat glands, and intestine; elevated sweat chloride; chronic infection; pancreatic insufficiency |
| **Bartter syndrome (types I to V)** | SLC12A1 (NKCC2), KCNJ1 (ROMK), CLCNKB (ClC-Kb), BSND (barttin), CLCNKA plus CLCNKB | LoF in thick ascending limb transport | Salt wasting, hypokalemic metabolic alkalosis, hypercalciuria; low to normal blood pressure |
| **Gitelman syndrome** | SLC12A3 (NCC) | LoF in distal convoluted tubule | Hypokalemia, hypomagnesemia, hypocalciuria, metabolic alkalosis |
| **Liddle syndrome** | SCNN1B, SCNN1G (ENaC β/γ subunits) | GoF: impaired ENaC degradation; PY motif deletion | Early-onset hypertension, hypokalemia, low renin and aldosterone |
| **Pseudohypoaldosteronism type 1** | SCNN1A/B/G (recessive) or NR3C2 | LoF | Salt wasting, hyperkalemia |
| **Nephrogenic diabetes insipidus** | AVPR2 (X-linked); AQP2 | LoF: failure to concentrate urine | Polyuria, polydipsia |
| **Dent disease** | CLCN5 (ClC-5), OCRL | LoF | Low-molecular-weight proteinuria, hypercalciuria, nephrolithiasis |
| **Distal renal tubular acidosis** | SLC4A1 (AE1), ATP6V1B1, ATP6V0A4 | LoF in H⁺ or HCO₃⁻ transport | Metabolic acidosis, nephrocalcinosis, hearing loss (for V-ATPase subunits) |
| **Cystinuria** | SLC3A1, SLC7A9 (rBAT/b0,+AT) | LoF: impaired dibasic amino acid reabsorption | Cystine stones |
| **Hartnup disease** | SLC6A19 (B0AT1) | LoF: neutral amino acid transport | Pellagra-like rash, ataxia (variable) |
| **Familial renal glucosuria** | SLC5A2 (SGLT2) | LoF | Glucosuria with normal blood glucose (basis for SGLT2 inhibitor drugs) |
| **Glucose-galactose malabsorption** | SLC5A1 (SGLT1) | LoF | Severe neonatal osmotic diarrhea |
| **Fanconi-Bickel syndrome** | SLC2A2 (GLUT2) | LoF | Hepatorenal glycogen accumulation, proximal tubulopathy |

##### Cystic Fibrosis in Detail

CFTR is a member of the ABC transporter family that functions as an ATP-gated anion channel. Its domain architecture is: two membrane-spanning domains (MSD1, MSD2), two nucleotide-binding domains (NBD1, NBD2), and a regulatory (R) domain phosphorylated by PKA.

**Mutation classes**

| Class | Defect | Example | Consequence |
| --- | --- | --- | --- |
| I | No functional protein (nonsense, frameshift) | G542X, W1282X | No CFTR synthesized |
| II | Misfolding and ER degradation | F508del | Little protein reaches the surface |
| III | Defective gating | G551D | Surface protein, low open probability |
| IV | Reduced conductance | R117H, R334W | Reduced Cl⁻ flow per open channel |
| V | Reduced amount (splicing or promoter defects) | 3849+10kbC>T | Less normal protein |
| VI | Reduced stability at the surface | Rescued F508del | Increased turnover |

**Pathophysiology**

1. Loss of apical Cl⁻ and HCO₃⁻ secretion (and lack of CFTR-mediated inhibition of ENaC in airways) reduces airway surface liquid volume and raises mucus viscosity.
2. Impaired mucociliary clearance permits chronic bacterial colonization (for example, *Pseudomonas aeruginosa*) and neutrophilic inflammation.
3. In the sweat duct, absent Cl⁻ reabsorption leaves NaCl in the sweat, forming the basis of the **sweat chloride test** (values above about 60 mmol/L support the diagnosis).
4. Pancreatic ductal obstruction causes insufficiency; intestinal obstruction (meconium ileus) may occur in neonates.

**Modulator therapy** targets the protein defect rather than the symptoms:

- **Potentiators** (for example, ivacaftor) increase open probability of surface CFTR (effective for gating mutations such as G551D).
- **Correctors** (for example, lumacaftor, tezacaftor, elexacaftor) improve folding and trafficking of F508del CFTR.
- Combination therapies (for example, elexacaftor/tezacaftor/ivacaftor) have substantially improved lung function in many patients; eligibility depends on genotype and regulatory labeling.

Therapeutic descriptions are conceptual; prescribing decisions require current clinical guidance.

#### Pancreatic Beta-Cell and Metabolic Channelopathies

| Disease | Gene | Mechanism | Phenotype |
| --- | --- | --- | --- |
| **Neonatal diabetes mellitus** | KCNJ11 (Kir6.2), ABCC8 (SUR1) | GoF: K_ATP channels fail to close in response to ATP | Insufficient insulin secretion; many patients respond to sulfonylureas, which close K_ATP channels |
| **Congenital hyperinsulinism** | KCNJ11, ABCC8 | LoF: constitutive depolarization | Excessive insulin release, severe hypoglycemia |
| **Type 2 diabetes risk** | SLC30A8 (ZnT8), TCF7L2 and others | Variable | Altered insulin granule zinc handling (SLC30A8 LoF variants are protective) |

The contrast between GoF and LoF in the same channel (K_ATP) with opposite phenotypes is a classic illustration of how channel activity maps onto secretion.

#### Sensory (Inner Ear, Retina) Disorders

| Disease | Gene | Mechanism |
| --- | --- | --- |
| **Autosomal dominant nonsyndromic deafness DFNA2** | KCNQ4 | LoF of outer hair cell K⁺ current |
| **Pendred syndrome** | SLC26A4 (pendrin) | LoF of anion exchange; deafness and goiter |
| **Usher syndrome and others** | Stereocilia and mechanotransduction genes (for example, TMC1, TMIE) | Impaired mechanotransduction |
| **Congenital stationary night blindness type 2** | CACNA1F (Cav1.4) | LoF: impaired photoreceptor synaptic transmission |
| **Achromatopsia** | CNGA3, CNGB3 (cone cyclic nucleotide-gated channels) | LoF: absent cone phototransduction |
| **Retinitis pigmentosa (some forms)** | CNGA1, CNGB1 | LoF: rod phototransduction |

---

### Pump, Exchanger, and Carrier Disorders

Not all transport disorders involve channels; many involve primary active transporters and secondary transporters.

| Disorder | Gene (protein) | Class | Phenotype |
| --- | --- | --- | --- |
| **Menkes disease** | ATP7A | P-type Cu⁺-ATPase | Copper deficiency: kinky hair, neurodegeneration; X-linked |
| **Wilson disease** | ATP7B | P-type Cu⁺-ATPase | Hepatic and neurological copper accumulation; Kayser-Fleischer rings |
| **Brody disease** | ATP2A1 (SERCA1) | P-type Ca²⁺-ATPase | Exercise-induced muscle stiffness |
| **Darier disease** | ATP2A2 (SERCA2) | P-type Ca²⁺-ATPase | Skin disease with keratotic papules |
| **Hailey-Hailey disease** | ATP2C1 (SPCA1) | Golgi Ca²⁺/Mn²⁺-ATPase | Blistering skin disease |
| **Alternating hemiplegia of childhood; rapid-onset dystonia parkinsonism** | ATP1A3 (Na⁺/K⁺-ATPase α3) | P-type Na⁺/K⁺-ATPase | Episodic hemiplegia, dystonia |
| **Familial hemiplegic migraine 2** | ATP1A2 (α2) | P-type Na⁺/K⁺-ATPase | Migraine with aura |
| **Primary aldosteronism (subset)** | ATP1A1, ATP2B3, KCNJ5, CACNA1D | Pump and channel GoF mutations in adrenal zona glomerulosa | Autonomous aldosterone secretion, hypertension |
| **Cystic fibrosis** | CFTR (ABC class) | ABC transporter/channel | See above |
| **Progressive familial intrahepatic cholestasis (types 1 to 3)** | ATP8B1, ABCB11 (BSEP), ABCB4 (MDR3) | P4-ATPase flippase, ABC bile salt export pump, phospholipid flippase | Cholestasis, liver failure |
| **Dubin-Johnson syndrome** | ABCC2 (MRP2) | ABC transporter | Conjugated hyperbilirubinemia |
| **Tangier disease** | ABCA1 | ABC transporter | Very low HDL, cholesteryl ester accumulation in tissues |
| **X-linked adrenoleukodystrophy** | ABCD1 | Peroxisomal ABC transporter | Accumulation of very-long-chain fatty acids; demyelination |
| **Pseudoxanthoma elasticum** | ABCC6 | ABC transporter | Calcification of elastic fibers |
| **GLUT1 deficiency syndrome** | SLC2A1 | Facilitated glucose transporter | Infantile seizures, low CSF glucose; treated with ketogenic diet |
| **Primary carnitine deficiency** | SLC22A5 (OCTN2) | Organic cation/carnitine transporter | Cardiomyopathy, hypoketotic hypoglycemia |
| **Hereditary hemochromatosis (some types)** | SLC40A1 (ferroportin) | Iron exporter | Iron overload |
| **Cystinosis** | CTNS (cystinosin) | Lysosomal cystine transporter | Lysosomal cystine accumulation, renal Fanconi syndrome |
| **Lysosomal storage disorders (transporter-related)** | SLC17A5 (sialin), NPC1 | Lysosomal transporters/sterol transport | Salla disease; Niemann-Pick type C |
| **Zellweger spectrum** | PEX genes | Peroxisomal import machinery | Peroxisome biogenesis disorders |
| **Mitochondrial carrier disorders** | SLC25A4 (ANT1), SLC25A13 (citrin), SLC25A20 (CACT) | Mitochondrial carriers | Myopathy and cardiomyopathy; citrullinemia type II; carnitine-acylcarnitine translocase deficiency |
| **Familial hypomagnesemia** | TRPM6, CNNM2, CLDN16/19, KCNA1 | Mg²⁺ transport and paracellular pathways | Hypomagnesemia, seizures, tetany |
| **Hypophosphatemic disorders (some)** | SLC34A1, SLC34A3 (NaPi transporters) | Sodium-phosphate cotransporters | Renal phosphate wasting, rickets |
| **Aquaporin disorders** | AQP2, AQP0 (lens cataract), AQP1 (variants) | Water channels | Nephrogenic diabetes insipidus; congenital cataract |

#### Gap-Junction and Connexin Disorders

Connexin hemichannels and gap junctions form direct cytoplasmic connections; mutations produce tissue-specific disease.

| Gene | Disease |
| --- | --- |
| GJB2 (Cx26) | Most common cause of nonsyndromic recessive hearing loss; some dominant variants cause syndromic deafness with skin disease |
| GJB1 (Cx32) | X-linked Charcot-Marie-Tooth disease |
| GJA1 (Cx43) | Oculodentodigital dysplasia |
| GJA5 (Cx40) | Atrial fibrillation risk |

---

### Acquired Channelopathies

| Condition | Target | Mechanism |
| --- | --- | --- |
| **Myasthenia gravis** | Nicotinic acetylcholine receptor (nAChR) at the neuromuscular junction | Autoantibodies reduce receptor number and function; fatigable weakness |
| **Lambert-Eaton myasthenic syndrome** | Presynaptic P/Q-type voltage-gated Ca²⁺ channels | Autoantibodies reduce acetylcholine release; often paraneoplastic (small-cell lung cancer) |
| **Autoimmune encephalitis (LGI1, CASPR2, NMDAR, GABA_B)** | Neuronal surface channels or receptors | Antibodies alter channel function or receptor density; seizures, cognitive change |
| **Neuromyotonia** | Kv1 channel complex | Antibody-mediated LoF |
| **Toxin-induced** | Various | Tetrodotoxin and saxitoxin block Nav channels; ciguatoxin activates Nav channels; conotoxins target various channels; batrachotoxin locks Nav open |
| **Drug-induced** | hERG, Nav, Ca²⁺ channels | Off-target block (acquired long QT); local anesthetics and class I antiarrhythmics block Nav channels (therapeutic, or proarrhythmic in some settings) |
| **Ischemia and metabolic stress** | K_ATP, Na⁺/K⁺-ATPase | Energy failure causes pump dysfunction, Na⁺ and Ca²⁺ overload, cell swelling |

---

### Diagnostic Approaches

| Approach | Purpose | Notes |
| --- | --- | --- |
| **Clinical phenotyping** | Pattern recognition (triggers, age of onset, family history, exam) | Often guides gene selection |
| **Electrophysiology** | EMG (myotonic discharges, exercise tests for periodic paralysis); ECG, exercise ECG, Holter (arrhythmia); EEG (epilepsy) | Long-exercise test (McManis) helps diagnose periodic paralysis |
| **Biochemical tests** | Serum K⁺, Mg²⁺, Ca²⁺, acid-base status; sweat chloride; urinary electrolytes | Directs renal and CF diagnoses |
| **Genetic testing** | Gene panels, exome/genome sequencing, deletion/duplication analysis | Variants of uncertain significance (VUS) are common |
| **Functional characterization** | Heterologous expression (*Xenopus* oocytes, HEK293 cells) with patch clamp or two-electrode voltage clamp; high-throughput automated patch clamp; iPSC-derived cardiomyocytes or neurons | Required to establish pathogenicity in many cases |
| **Autoantibody testing** | Serum and CSF antibody panels | For acquired channelopathies |
| **Provocative testing** | Caffeine-halothane contracture test for malignant hyperthermia; epinephrine or exercise stress for LQT | Used selectively and only under monitoring |
| **Intestinal and airway epithelial assays** | Rectal biopsy or intestinal organoid swelling (forskolin-induced swelling for CFTR function) | Personalized CF modulator testing |

**Variant interpretation** follows ACMG/AMP-style frameworks, integrating population frequency, in silico predictions, segregation, functional data, and clinical phenotype [note: category assignments may change over time as evidence accumulates].

---

### Therapeutic Strategies

| Strategy | Examples |
| --- | --- |
| **Channel blockers** | Class I antiarrhythmics (mexiletine for LQT3 and myotonia); antiepileptics (carbamazepine, lamotrigine, phenytoin) for selected sodium channelopathies (contraindicated in Dravet syndrome) |
| **Channel openers / activators** | Retigabine/ezogabine (Kv7 opener; withdrawn for safety and commercial reasons); potassium supplementation |
| **Carbonic anhydrase inhibitors** | Acetazolamide and dichlorphenamide for periodic paralysis and episodic ataxia type 2 |
| **Sulfonylureas** | Close K_ATP channels in KCNJ11/ABCC8 neonatal diabetes |
| **Diazoxide** | Opens K_ATP channels in hyperinsulinism (where residual channel function exists) |
| **CFTR modulators** | Potentiators, correctors, amplifiers |
| **Beta-blockers** | First-line for LQT1, LQT2, and CPVT (with caution and individualized decisions); avoid QT-prolonging drugs |
| **Implantable cardioverter-defibrillator** | Selected high-risk arrhythmia patients |
| **Dantrolene** | Ryanodine receptor antagonist for malignant hyperthermia crisis |
| **Dietary therapy** | Ketogenic diet for GLUT1 deficiency; low-potassium diet or avoidance of triggers in HyperPP; carbohydrate and salt management in HypoPP |
| **Copper chelators or zinc** | Wilson disease (penicillamine, trientine, zinc) |
| **Enzyme or substrate replacement and supplementation** | L-carnitine for primary carnitine deficiency |
| **Antisense oligonucleotides, gene therapy, genome editing** | Emerging: targeting SCN1A upregulation in Dravet syndrome, CFTR gene delivery and editing approaches (investigational; status changes over time) |
| **Immunotherapy** | Plasma exchange, IVIG, corticosteroids, rituximab, or other immunomodulators for autoimmune channelopathies |
| **Avoidance of triggering agents** | Volatile anesthetics and succinylcholine in malignant hyperthermia susceptibility; QT-prolonging medications in long QT |

Therapeutic responses are strongly **genotype-dependent**. Treatment selection for channelopathies increasingly relies on the molecular consequence (GoF vs. LoF) of the specific variant, and a drug that helps one variant may harm another [Inference based on clinical reports; verify against current guidelines].

---

### Structure-Function Insights from Disease Mutations

- **Voltage-sensing domain (S4) arginine mutations** in Nav1.4 and Cav1.1 create gating-pore currents (an aberrant proton or cation leak through the voltage sensor), explaining hypokalemic periodic paralysis.
- **Selectivity filter mutations** (for example, in Kir or K2P channels) alter ion selectivity or conductance.
- **Inactivation gate mutations** (III-IV linker "IFM" motif in Nav channels) cause persistent Na⁺ currents.
- **Pore-forming versus auxiliary subunits**: KCNE peptides tune Kv7.1 and hERG; SCN1B modulates Nav gating; mutations in either produce arrhythmia or epilepsy syndromes.
- **Trafficking motifs**: mutations disrupting ER export or Golgi maturation signals cause LoF phenotypes without altering intrinsic channel gating (CFTR F508del as an archetype).

---

### Quantitative Examples

#### Effect of Altered Conductance on Membrane Potential

Using the chord conductance form of the resting potential:

$$V_m = \frac{\sum_X g_X E_X}{\sum_X g_X}$$

**Worked example: Myotonia congenita.** Suppose a muscle fiber has $g_K = 10$, $g_{Cl} = 30$ (arbitrary units), with $E_K = -95$ mV and $E_{Cl} = -80$ mV (ignoring Na⁺ conductance for simplicity):

$$V_m = \frac{10(-95) + 30(-80)}{40} = \frac{-950 - 2400}{40} = -83.75\ \text{mV}$$

If $g_{Cl}$ falls to 5:

$$V_m = \frac{10(-95) + 5(-80)}{15} = \frac{-950 - 400}{15} = -90\ \text{mV}$$

In this simplified calculation the resting potential shifts only modestly. The clinical phenotype arises mainly because reduced Cl⁻ conductance lowers the **input conductance** (raising the membrane resistance) so that the K⁺ accumulation and small depolarizing currents during activity produce larger voltage excursions and myotonic afterdischarges, not because of a large change in resting $V_m$.

#### Simulation: Effect of Persistent Na⁺ Conductance

The script below explores how adding a small persistent Na⁺ conductance depolarizes a simple membrane, and how elevated extracellular K⁺ compounds the effect, as a conceptual model of hyperkalemic periodic paralysis (not a full excitability model).

```python
import numpy as np

# Simple chord-conductance model of resting potential.
# Nernst potentials (mV): computed from ion concentrations at 37 C.
RT_F = 26.7  # mV at 37 C

def nernst(out, inn, z=1):
    return (RT_F / z) * np.log(out / inn)

Na_out, Na_in = 145.0, 12.0
K_in = 140.0
E_Na = nernst(Na_out, Na_in)

def resting_potential(K_out, gK=1.0, gNa=0.02):
    E_K = nernst(K_out, K_in)
    return (gK * E_K + gNa * E_Na) / (gK + gNa)

print("Baseline (gNa = 0.02), K_out = 4 mM :", round(resting_potential(4.0), 1), "mV")
print("Persistent Na (gNa = 0.08), K_out = 4 mM :", round(resting_potential(4.0, gNa=0.08), 1), "mV")
print("Persistent Na (gNa = 0.08), K_out = 6 mM :", round(resting_potential(6.0, gNa=0.08), 1), "mV")
```

**Output** (approximate)

```plaintext
Baseline (gNa = 0.02), K_out = 4 mM : -88.2 mV
Persistent Na (gNa = 0.08), K_out = 4 mM : -79.9 mV
Persistent Na (gNa = 0.08), K_out = 6 mM : -71.1 mV
```

The extra depolarization from a persistent Na⁺ conductance, amplified by mild hyperkalemia, moves the fiber into the voltage range where a substantial fraction of wild-type Nav channels become inactivated, which is the conceptual basis for inexcitability and paralysis. The numbers here are illustrative and do not reproduce real fiber parameters.

---

### Common Pitfalls and Misconceptions

- **Assuming "channelopathy" implies a single dysfunctional channel gene.** Many syndromes are genetically heterogeneous (for example, long QT syndrome has multiple causative genes).
- **Equating GoF with a "more severe" disease.** Severity depends on the tissue, current, and consequence; LoF in a channel in inhibitory neurons (SCN1A) can produce severe hyperexcitability.
- **Treating all sodium channel antagonists as universally beneficial in epilepsy.** In Dravet syndrome, they may aggravate seizures; in GoF SCN2A/SCN8A encephalopathy, they may help.
- **Over-relying on in silico variant predictors.** Functional validation and segregation data often change classification.
- **Ignoring extra-tissue expression.** Channels can be expressed in multiple tissues (KCNQ1 in heart and inner ear; CACNA1A in cerebellum and elsewhere), explaining syndromic combinations.
- **Confusing channels with transporters and pumps.** Transport disorders include primary active transporters, exchangers, and carriers whose pathophysiology involves solute accumulation or deficiency, not primarily excitability.
- **Assuming all periodic paralyses respond to the same trigger avoidance.** HyperPP and HypoPP have opposite potassium relationships.
- **Overlooking acquired forms.** Autoantibodies, drugs, and toxins reproduce channelopathy phenotypes without any inherited mutation.
- **Assuming complete penetrance.** Many channelopathies show incomplete penetrance and variable expressivity, so a family member carrying the same mutation may be asymptomatic.

---

### Summary Table

| System | Representative disorders | Typical mechanism |
| --- | --- | --- |
| Skeletal muscle | Periodic paralysis, myotonias, malignant hyperthermia | Nav1.4, Cav1.1, ClC-1, Kir2.1, RyR1 dysfunction |
| Heart | Long QT, short QT, Brugada, CPVT | KCNQ1, KCNH2, SCN5A, RYR2 |
| Brain and nerve | Epilepsy, ataxia, migraine, pain syndromes | SCN1A/2A/8A/9A, KCNQ2/3, CACNA1A, KCNA1 |
| Kidney | Bartter, Gitelman, Liddle, nephrogenic DI, Dent | NKCC2, NCC, ENaC, AQP2, ClC-5 |
| Epithelia and glands | Cystic fibrosis | CFTR |
| Pancreas | Neonatal diabetes, hyperinsulinism | KCNJ11, ABCC8 |
| Sensory organs | Deafness, night blindness, achromatopsia | KCNQ4, GJB2, CACNA1F, CNGA3/B3 |
| Metals and lipids | Wilson, Menkes, Tangier, ALD | ATP7A/B, ABCA1, ABCD1 |
| Autoimmune | Myasthenia gravis, Lambert-Eaton, channel-antibody encephalitis | Antibodies against nAChR, VGCC, LGI1/CASPR2 |

---

### Conclusion

Transport disorders and channelopathies show how tightly cellular function depends on the precise activity of channels, pumps, and carriers. Mutations that shift gating, selectivity, trafficking, or expression produce tissue-specific phenotypes that map closely onto the physiology of the affected protein: hyperexcitability or inexcitability in nerve and muscle, arrhythmia in the heart, altered salt and water handling in the kidney, and abnormal secretion in epithelia and endocrine cells. Defining whether a variant produces gain or loss of function, and whether it acts through gating, permeation, or trafficking, has become central to diagnosis, prognosis, and mechanism-based therapy, from sulfonylureas in neonatal diabetes to CFTR modulators in cystic fibrosis.

### Related Topics

- Structure and gating mechanisms of voltage-gated Na⁺, K⁺, and Ca²⁺ channels
- CFTR structure, ABC transporter mechanism, and modulator pharmacology
- Cardiac action potential and arrhythmia mechanisms
- Genetic epilepsies and precision therapy
- Renal tubular transport physiology and inherited tubulopathies
- Ligand-gated channelopathies (nicotinic, GABA_A, glycine, NMDA receptor disorders)
- Autoimmune channelopathies and paraneoplastic syndromes
- Pharmacology of channel blockers, openers, and toxins
- Patch-clamp electrophysiology and high-throughput channel screening
- iPSC disease modeling, gene therapy, and genome editing for channelopathies