## Nucleotide Metabolism


### Introduction and Biological Significance

Nucleotide metabolism covers the synthesis, interconversion, salvage, and degradation of purine and pyrimidine nucleotides. These molecules are far more than the monomers of nucleic acids:

- **Genetic information:** DNA and RNA precursors (dNTPs, NTPs).
- **Energy currency:** ATP and GTP; UTP drives sugar-nucleotide activation.
- **Signaling:** cAMP, cGMP, ppGpp (in bacteria), adenosine, and ATP as an extracellular signal.
- **Coenzyme components:** NAD⁺/NADP⁺, FAD, FMN, coenzyme A, S-adenosylmethionine (SAM).
- **Activated intermediates:** UDP-glucose, CDP-choline, GDP-mannose, PAPS.
- **Regulation:** GTP-binding proteins (G proteins, Ras, EF-Tu), allosteric effectors.

Rapidly proliferating cells (lymphocytes, intestinal epithelium, tumor cells, bone marrow progenitors) have large demands for nucleotides. This is why nucleotide pathways are major pharmacological targets in cancer, immunosuppression, antiviral therapy, and gout.

**Key Points**

- Two supply routes exist: **de novo synthesis** from small precursors (energetically expensive) and **salvage** of preformed bases and nucleosides (energetically cheap).
- Purines are built **on** a ribose-phosphate scaffold (PRPP); pyrimidines are built as a free ring (orotate) and then attached to ribose.
- Deoxyribonucleotides arise by reduction of ribonucleoside diphosphates by **ribonucleotide reductase**; dTMP arises by methylation of dUMP by **thymidylate synthase**.
- Catabolism of purines ends in **uric acid** in humans; pyrimidine catabolism yields water-soluble products (β-alanine, β-aminoisobutyrate).
- Pathway regulation relies on feedback inhibition, reciprocal substrate requirements (ATP/GTP), and PRPP availability.

[Behavior described here is for typical mammalian (human) cells unless stated; enzyme organization, regulation, and end products differ across species and tissues.]

---

### Structural Foundations

#### Nitrogenous Bases, Nucleosides, and Nucleotides

| Class | Bases | Parent ring | Found in |
| --- | --- | --- | --- |
| Purines | Adenine (A), Guanine (G) | Fused 6- and 5-membered ring (4 N atoms) | DNA, RNA |
| Pyrimidines | Cytosine (C), Uracil (U), Thymine (T) | Single 6-membered ring (2 N atoms) | C in DNA/RNA; U in RNA; T in DNA |

- **Nucleoside** = base + pentose (β-N-glycosidic bond; N9 of purines, N1 of pyrimidines to C1′ of the sugar).
- **Nucleotide** = nucleoside + one or more phosphate groups (usually esterified at C5′).
- **Deoxyribonucleotides** lack the 2′-OH of ribose.

| Base | Ribonucleoside | Deoxyribonucleoside |
| --- | --- | --- |
| Adenine | Adenosine | Deoxyadenosine |
| Guanine | Guanosine | Deoxyguanosine |
| Cytosine | Cytidine | Deoxycytidine |
| Uracil | Uridine | (Deoxyuridine) |
| Thymine | (Ribothymidine) | Thymidine |
| Hypoxanthine | Inosine | Deoxyinosine |

#### Purine Ring Atom Origins

The purine ring is assembled from several donors, each contributing specific atoms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Purine ring atom origins">
<text x="320" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Purine Ring Atom Origins (svg_diagram)</text>
<polygon points="270,90 322,120 322,180 270,210 218,180 218,120" fill="none" stroke="currentColor" stroke-width="2" />
<polygon points="322,120 378,100 412,150 378,200 322,180" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="270" cy="90" r="4" fill="currentColor" />
<circle cx="218" cy="120" r="4" fill="currentColor" />
<circle cx="218" cy="180" r="4" fill="currentColor" />
<circle cx="270" cy="210" r="4" fill="currentColor" />
<circle cx="322" cy="180" r="4" fill="currentColor" />
<circle cx="322" cy="120" r="4" fill="currentColor" />
<circle cx="378" cy="100" r="4" fill="currentColor" />
<circle cx="412" cy="150" r="4" fill="currentColor" />
<circle cx="378" cy="200" r="4" fill="currentColor" />
<text x="270" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">C6: CO2</text>
<text x="205" y="118" text-anchor="end" font-family="sans-serif" font-size="13" fill="currentColor">N1: Aspartate (amino N)</text>
<text x="205" y="186" text-anchor="end" font-family="sans-serif" font-size="13" fill="currentColor">C2: N10-formyl-THF</text>
<text x="270" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">N3: Glutamine (amide N)</text>
<text x="392" y="90" text-anchor="start" font-family="sans-serif" font-size="13" fill="currentColor">N7: Glycine</text>
<text x="426" y="154" text-anchor="start" font-family="sans-serif" font-size="13" fill="currentColor">C8: N10-formyl-THF</text>
<text x="392" y="222" text-anchor="start" font-family="sans-serif" font-size="13" fill="currentColor">N9: Glutamine (amide N)</text>
<text x="320" y="275" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">C4, C5 (shared bond), with N7: Glycine</text>
</svg>

---

### Pathway Overview and Metabolic Context

Several upstream pathways feed nucleotide synthesis. A brief refresher on each:

- **Pentose phosphate pathway (PPP):** a glucose-6-phosphate branch whose oxidative phase produces NADPH and ribose 5-phosphate, and whose non-oxidative phase interconverts sugar phosphates via transketolase and transaldolase.
- **One-carbon (folate) metabolism:** tetrahydrofolate (THF) carries one-carbon units at several oxidation states (N⁵,N¹⁰-methylene-THF, N¹⁰-formyl-THF); serine is the major one-carbon donor via serine hydroxymethyltransferase (SHMT).
- **Phosphoribosyl pyrophosphate (PRPP):** the activated ribose donor, formed from ribose 5-phosphate and ATP; it is the central hub for de novo purine and pyrimidine synthesis and for salvage.

```mermaid
flowchart TD
    GLC["Glucose"] --> PPP["Pentose phosphate pathway"]
    PPP --> R5P["Ribose 5-phosphate"]
    PPP --> NADPH["NADPH"]
    R5P -->|"PRPP synthetase, ATP to AMP"| PRPP["PRPP"]
    AA1["Glycine, Glutamine, Aspartate"] --> PURDN["De novo purine synthesis"]
    FOL["N10-formyl-THF, CO2"] --> PURDN
    PRPP --> PURDN
    PURDN --> IMP["IMP"]
    IMP --> AMP["AMP"]
    IMP --> GMP["GMP"]
    AA2["Glutamine, Aspartate, HCO3-"] --> PYRDN["De novo pyrimidine synthesis"]
    PRPP --> PYRDN
    PYRDN --> UMP["UMP"]
    UMP --> CTP["CTP"]
    AMP --> NTP["Ribonucleoside triphosphates"]
    GMP --> NTP
    UMP --> NTP
    CTP --> NTP
    NTP --> RNR["Ribonucleotide reductase"]
    NADPH --> RNR
    RNR --> DNTP["dATP, dGTP, dCTP, dUTP precursors"]
    DNTP --> TS["Thymidylate synthase, methylene-THF"]
    TS --> DTTP["dTTP"]
    NTP --> RNA["RNA"]
    DNTP --> DNA["DNA"]
    DTTP --> DNA
    SAL["Salvage: bases and nucleosides"] --> PRPP
    SAL --> NTP
```

---

### Purine De Novo Biosynthesis

#### Step 1: PRPP Formation

$$\text{Ribose 5-phosphate} + \text{ATP} \xrightarrow{\text{PRPP synthetase (PRPS1)}} \text{PRPP} + \text{AMP}$$

PRPP synthetase transfers the pyrophosphoryl group of ATP to C1 of ribose 5-phosphate, so ATP is cleaved to AMP rather than ADP. The enzyme requires inorganic phosphate and Mg²⁺, and is inhibited allosterically by ADP and GDP.

#### Step 2: Committed Step and the Ten-Step Route to IMP

The **committed step** is catalyzed by glutamine-PRPP amidotransferase (PPAT, also called GPAT), which replaces the pyrophosphate on C1 of PRPP with an amino group from glutamine. This reaction inverts the anomeric configuration from α to β, generating 5-phosphoribosylamine (PRA).

| Step | Enzyme (human gene/protein) | Substrates / cosubstrates | Product | Notes |
| --- | --- | --- | --- | --- |
| 1 | Glutamine-PRPP amidotransferase (PPAT) | PRPP, Gln, H₂O | 5-Phosphoribosylamine (PRA) + Glu + PPi | Committed step; PRA unstable (half-life of seconds at physiological pH) |
| 2 | GAR synthetase (GART, trifunctional) | PRA, Gly, ATP | Glycinamide ribonucleotide (GAR) | Adds C4, C5, N7 |
| 3 | GAR transformylase (GART) | GAR, N¹⁰-formyl-THF | Formylglycinamide ribonucleotide (FGAR) | Adds C8 |
| 4 | FGAM synthetase (PFAS) | FGAR, Gln, ATP | Formylglycinamidine ribonucleotide (FGAM) | Adds N3 |
| 5 | AIR synthetase (GART, trifunctional) | FGAM, ATP | 5-Aminoimidazole ribonucleotide (AIR) | Closes the imidazole (5-membered) ring |
| 6 | AIR carboxylase (PAICS) | AIR, CO₂ | Carboxyaminoimidazole ribonucleotide (CAIR) | Adds C6 |
| 7 | SAICAR synthetase (PAICS) | CAIR, Asp, ATP | 5-Aminoimidazole-4-(N-succinylcarboxamide) ribonucleotide (SAICAR) | Adds N1 |
| 8 | Adenylosuccinate lyase (ADSL) | SAICAR | AICAR + fumarate | Releases fumarate (TCA link) |
| 9 | AICAR transformylase (ATIC) | AICAR, N¹⁰-formyl-THF | FAICAR | Adds C2 |
| 10 | IMP cyclohydrolase (ATIC) | FAICAR | Inosine monophosphate (IMP) | Closes the 6-membered ring |

[Organization note: in humans, steps 2, 3, and 5 reside on a single trifunctional polypeptide (GART), steps 6 and 7 on a bifunctional PAICS, and steps 9 and 10 on a bifunctional ATIC. In bacteria, CAIR formation proceeds through an N⁵-CAIR intermediate using two separate enzymes (PurK and PurE) and ATP-dependent carboxylation of the amino group, which differs from the single-enzyme vertebrate route.]

```mermaid
flowchart TD
    R5P["Ribose 5-phosphate"] -->|"PRPS1, ATP to AMP"| PRPP["PRPP"]
    PRPP -->|"PPAT, Gln to Glu, PPi released"| PRA["PRA"]
    PRA -->|"GART: GAR synthetase, Gly, ATP"| GAR["GAR"]
    GAR -->|"GART: transformylase, N10-formyl-THF"| FGAR["FGAR"]
    FGAR -->|"PFAS, Gln, ATP"| FGAM["FGAM"]
    FGAM -->|"GART: AIR synthetase, ATP"| AIR["AIR"]
    AIR -->|"PAICS: carboxylase, CO2"| CAIR["CAIR"]
    CAIR -->|"PAICS: SAICAR synthetase, Asp, ATP"| SAICAR["SAICAR"]
    SAICAR -->|"ADSL, fumarate released"| AICAR["AICAR"]
    AICAR -->|"ATIC: transformylase, N10-formyl-THF"| FAICAR["FAICAR"]
    FAICAR -->|"ATIC: cyclohydrolase, H2O released"| IMP["IMP"]
    IMP -->|"Adenylosuccinate synthetase, Asp, GTP"| SAMP["Adenylosuccinate"]
    SAMP -->|"ADSL, fumarate released"| AMP["AMP"]
    IMP -->|"IMPDH, NAD+ to NADH"| XMP["XMP"]
    XMP -->|"GMP synthetase, Gln, ATP"| GMP["GMP"]
```

#### Energetics

| Component | ATP consumed |
| --- | --- |
| PRPP synthetase (ATP → AMP) | 1 ATP (2 high-energy bonds) |
| GAR synthetase | 1 ATP |
| FGAM synthetase | 1 ATP |
| AIR synthetase | 1 ATP |
| SAICAR synthetase | 1 ATP |
| **Total to IMP** | **5 ATP directly consumed; ~6 ATP-equivalents counting the AMP-forming step** |

The pyrophosphate released by PPAT is hydrolyzed by pyrophosphatases, which makes the committed step effectively irreversible and adds roughly one more high-energy bond equivalent depending on the counting convention. Simplified stoichiometry (not balanced for protons and water):

$$\text{Ribose 5-P} + \text{Gly} + 2\,\text{Gln} + \text{Asp} + \text{CO}_2 + 2\,\text{N}^{10}\text{-formyl-THF} + 5\,\text{ATP} \rightarrow \text{IMP} + 2\,\text{Glu} + \text{fumarate} + 2\,\text{THF} + \text{AMP/ADP products}$$

#### Branching from IMP to AMP and GMP

| Branch | Enzyme | Cosubstrates | Notes |
| --- | --- | --- | --- |
| IMP → adenylosuccinate | Adenylosuccinate synthetase | Asp, **GTP** | Energy from GTP |
| Adenylosuccinate → AMP | Adenylosuccinate lyase (ADSL) | none | Releases fumarate; same enzyme as step 8 |
| IMP → XMP | IMP dehydrogenase (IMPDH) | NAD⁺, H₂O | Rate-limiting for guanine nucleotides |
| XMP → GMP | GMP synthetase (GMPS) | Gln, **ATP** | ATP-dependent amination |

The reciprocal use of GTP (for AMP synthesis) and ATP (for GMP synthesis) helps balance adenine and guanine nucleotide pools.

#### Conversion to Di- and Triphosphates

- **Nucleoside monophosphate kinases** (adenylate kinase, guanylate kinase, UMP/CMP kinase) catalyze NMP + ATP ⇌ NDP + ADP.
- **Nucleoside diphosphate kinase (NDPK)** has broad specificity: NDP + ATP ⇌ NTP + ADP (a ping-pong mechanism through a phosphohistidine intermediate).
- Oxidative phosphorylation and glycolysis regenerate ATP, which drives these near-equilibrium reactions.

#### Regulation of Purine Synthesis

| Level | Mechanism |
| --- | --- |
| PRPP availability | PRPS1 inhibited by ADP and GDP; activity depends on ribose 5-phosphate supply and Pi |
| Committed step (PPAT) | Inhibited synergistically by AMP, GMP, and IMP; activated by PRPP |
| Branch point | AMP inhibits adenylosuccinate synthetase; GMP inhibits IMPDH |
| Reciprocal substrate | GTP stimulates AMP synthesis; ATP stimulates GMP synthesis |
| Spatial organization | Purine biosynthetic enzymes can cluster into a dynamic multienzyme assembly termed the **purinosome**, reported to form under purine-depleted conditions and to associate with mitochondria [the physiological extent of this model remains an active research question] |
| Transcriptional / signaling | Growth signaling (e.g., mTORC1, MYC) increases flux through nucleotide pathways in proliferating cells [reported in multiple cell systems] |

---

### Pyrimidine De Novo Biosynthesis

#### Pathway Overview

In animals, the first three steps are carried out by one large cytosolic multifunctional protein called **CAD** (carbamoyl-phosphate synthetase II, aspartate transcarbamoylase, dihydroorotase).

| Step | Enzyme | Substrates | Product | Location |
| --- | --- | --- | --- | --- |
| 1 | Carbamoyl phosphate synthetase II (CPS II; CAD) | Gln, HCO₃⁻, 2 ATP | Carbamoyl phosphate + Glu | Cytosol |
| 2 | Aspartate transcarbamoylase (ATCase; CAD) | Carbamoyl phosphate, Asp | N-Carbamoylaspartate | Cytosol |
| 3 | Dihydroorotase (CAD) | N-Carbamoylaspartate | Dihydroorotate | Cytosol |
| 4 | Dihydroorotate dehydrogenase (DHODH) | Dihydroorotate, ubiquinone (CoQ) | Orotate | Inner mitochondrial membrane |
| 5 | Orotate phosphoribosyltransferase (OPRT; UMPS) | Orotate, PRPP | Orotidine 5′-monophosphate (OMP) + PPi | Cytosol |
| 6 | OMP decarboxylase (ODC; UMPS) | OMP | UMP + CO₂ | Cytosol |

- **CPS II vs CPS I:** CPS II (cytosolic, glutamine-dependent, pyrimidine pathway) is distinct from CPS I (mitochondrial, ammonia-dependent, urea cycle, requires N-acetylglutamate).
- **DHODH** is the only pyrimidine pathway enzyme located in mitochondria, and it links pyrimidine synthesis to the electron transport chain through ubiquinone.
- **UMP synthase (UMPS)** is a bifunctional protein carrying steps 5 and 6.

```mermaid
flowchart TD
    A["Gln + HCO3- + 2 ATP"] -->|"CPS II (CAD)"| B["Carbamoyl phosphate"]
    B -->|"ATCase (CAD), Asp"| C["N-Carbamoylaspartate"]
    C -->|"Dihydroorotase (CAD)"| D["Dihydroorotate"]
    D -->|"DHODH, CoQ, inner mitochondrial membrane"| E["Orotate"]
    E -->|"UMPS: OPRT, PRPP"| F["OMP"]
    F -->|"UMPS: ODC, CO2 released"| G["UMP"]
    G -->|"UMP/CMP kinase, ATP"| H["UDP"]
    H -->|"NDP kinase, ATP"| I["UTP"]
    I -->|"CTP synthetase, Gln, ATP"| J["CTP"]
    I -.->|"feedback inhibition"| A
```

#### Conversion of UMP to UTP and CTP

- UMP → UDP (UMP/CMP kinase) → UTP (NDPK).
- **CTP synthetase (CTPS):** UTP + Gln + ATP → CTP + Glu + ADP + Pi. In animals, glutamine is the nitrogen source. CTP synthetase can polymerize into filaments (the cytoophidium) in many cell types; the functional significance of this is still being investigated.

#### Regulation of Pyrimidine Synthesis

| Enzyme | Regulators |
| --- | --- |
| CPS II (animals) | Inhibited by UTP; activated by ATP and PRPP; also regulated by phosphorylation (reported to include S6K1 downstream of mTORC1, supporting proliferative demand) |
| ATCase (bacteria, e.g., *E. coli*) | Inhibited by CTP; activated by ATP; a classic allosteric (T/R state) enzyme |
| OMP decarboxylase | Inhibited by UMP and, in some contexts, other pyrimidine nucleotides |
| CTP synthetase | Inhibited by CTP; activated by GTP |

**Example: Orotic Aciduria**

- *Hereditary orotic aciduria (type I):* deficiency of UMPS (both activities). Features include megaloblastic anemia unresponsive to folate or vitamin B12, growth impairment, and excess urinary orotic acid. Treatment is oral **uridine**, which supplies pyrimidines via salvage and also feedback-inhibits CPS II, reducing orotate production.
- *Differential diagnosis:* ornithine transcarbamylase (OTC) deficiency also raises urinary orotate (excess mitochondrial carbamoyl phosphate spills into the pyrimidine pathway) but is accompanied by hyperammonemia, whereas UMPS deficiency is not.

---

### Deoxyribonucleotide Synthesis

#### Ribonucleotide Reductase (RNR)

RNR converts ribonucleoside **diphosphates** (ADP, GDP, CDP, UDP) to deoxyribonucleoside diphosphates by replacing the 2′-OH with H. It is the rate-limiting enzyme in dNTP synthesis.

$$\text{NDP} + 2[\text{H}] \xrightarrow{\text{RNR}} \text{dNDP} + \text{H}_2\text{O}$$

| Feature | Description |
| --- | --- |
| Human class | Class Ia (iron-dependent, tyrosyl radical) |
| Subunits | **RRM1** (large subunit, catalytic site and allosteric sites) + **RRM2** or **RRM2B (p53R2)** (small subunit, diiron center and tyrosyl radical) |
| Chemistry | Radical mechanism: a cysteine thiyl radical abstracts the 3′ hydrogen, followed by loss of water and reduction by active-site cysteines |
| Reductants | **Thioredoxin / thioredoxin reductase / NADPH**, or **glutaredoxin / glutathione / glutathione reductase / NADPH** |
| Cell cycle | RRM2 is expressed mainly in S phase and degraded afterward; RRM2B supports dNTP supply for DNA repair and mitochondrial DNA in non-dividing cells |

Other RNR classes exist in other organisms: class Ib (Mn-dependent), class II (adenosylcobalamin-dependent, oxygen-independent), and class III (glycyl radical, strictly anaerobic).

#### Allosteric Regulation of RNR

RNR has two regulatory sites on RRM1:

- **Activity site (overall activity):** ATP activates; **dATP inhibits** (the cell shuts down all dNTP synthesis when dATP is high).
- **Specificity site (substrate choice):** the bound effector determines which NDP is reduced.

| Effector at specificity site | Substrate preferentially reduced |
| --- | --- |
| ATP or dATP | CDP, UDP |
| dTTP | GDP |
| dGTP | ADP |

This scheme keeps the four dNTP pools balanced for accurate DNA replication.

**Key Points**

- Imbalanced dNTP pools raise mutation rates; excess dATP in ADA deficiency inhibits RNR and impairs lymphocyte proliferation.
- **Hydroxyurea** inhibits RNR by quenching the tyrosyl radical; it is used in sickle cell disease and some myeloproliferative disorders. Nucleoside analogs such as gemcitabine also inhibit RNR after intracellular phosphorylation.

---

### Thymidylate (dTMP) Synthesis

#### Generating the dUMP Substrate

- dUDP (from RNR acting on UDP) is dephosphorylated; or
- dCMP is deaminated by **dCMP deaminase** to dUMP; and
- **dUTPase** hydrolyzes dUTP to dUMP + PPi, which both supplies dUMP and prevents uracil incorporation into DNA.

#### Thymidylate Synthase (TYMS)

$$\text{dUMP} + \text{N}^5,\text{N}^{10}\text{-methylene-THF} \xrightarrow{\text{thymidylate synthase}} \text{dTMP} + \text{dihydrofolate (DHF)}$$

The methylene-THF serves as both the one-carbon donor and the reductant (the methylene group is reduced to a methyl group while THF is oxidized to DHF). The mechanism involves covalent catalysis through an active-site cysteine.

#### Folate Regeneration Cycle

```mermaid
flowchart LR
    SER["Serine"] -->|"SHMT"| GLY["Glycine"]
    THF["THF"] -->|"SHMT"| MTHF["N5,N10-methylene-THF"]
    MTHF -->|"Thymidylate synthase"| DHF["DHF"]
    DUMP["dUMP"] -->|"Thymidylate synthase"| DTMP["dTMP"]
    DHF -->|"DHFR, NADPH"| THF
    DTMP --> DTDP["dTDP"]
    DTDP --> DTTP["dTTP"]
```

- **DHFR (dihydrofolate reductase)** uses NADPH to regenerate THF; **SHMT** recharges THF with one-carbon units from serine.
- Thymidylate synthesis therefore depends on adequate folate, serine, and NADPH.

**Example: Pharmacological Targeting of Thymidylate Synthesis**

| Drug | Target | Mechanism |
| --- | --- | --- |
| 5-Fluorouracil (5-FU) → FdUMP | Thymidylate synthase | FdUMP forms a stable ternary complex with the enzyme and methylene-THF, blocking dTMP formation (leucovorin enhances complex stability) |
| Methotrexate | DHFR | Competitive inhibitor; depletes THF pools, impairing both purine and thymidylate synthesis |
| Pemetrexed, raltitrexed | Thymidylate synthase (and other folate enzymes for pemetrexed) | Antifolate inhibitors |
| Trimethoprim | Bacterial DHFR | Selective for bacterial over human enzyme |
| Sulfonamides | Bacterial dihydropteroate synthase | Block folate synthesis (humans obtain folate from the diet) |

**Clinical link:** folate or vitamin B12 deficiency impairs thymidylate synthesis (B12 deficiency traps folate as N⁵-methyl-THF in the "methyl trap" hypothesis), causing megaloblastic anemia because DNA synthesis in hematopoietic progenitors lags behind RNA and protein synthesis.

---

### Salvage Pathways

Salvage recycles free bases and nucleosides from nucleic acid turnover and diet, using far less energy than de novo synthesis. Tissues with limited de novo capacity (e.g., bone marrow, erythrocytes, parts of the brain) rely heavily on salvage [relative dependence varies by tissue and condition].

#### Purine Salvage

| Reaction | Enzyme |
| --- | --- |
| Hypoxanthine + PRPP → IMP + PPi | **HGPRT** (hypoxanthine-guanine phosphoribosyltransferase, HPRT1) |
| Guanine + PRPP → GMP + PPi | HGPRT |
| Adenine + PRPP → AMP + PPi | **APRT** (adenine phosphoribosyltransferase) |
| Adenosine + ATP → AMP + ADP | Adenosine kinase |
| Deoxycytidine, deoxyadenosine, deoxyguanosine + ATP → dNMP | Deoxycytidine kinase (dCK) |

**Example: Lesch-Nyhan Syndrome (HGPRT deficiency)**

- X-linked recessive; absent or near-absent HGPRT activity.
- Consequences: purine bases cannot be salvaged, PRPP accumulates (stimulating de novo synthesis), and purines are catabolized to excess **uric acid**.
- Features: hyperuricemia and gout, kidney stones, severe neurological dysfunction (dystonia, cognitive impairment), and self-injurious behavior. Allopurinol reduces urate but does not correct the neurological features.
- *Partial HGPRT deficiency (Kelley-Seegmiller)* causes hyperuricemia and gout with milder or no neurological signs.
- **APRT deficiency** leads to accumulation of 2,8-dihydroxyadenine, which can form kidney stones.

#### Pyrimidine Salvage

| Reaction | Enzyme |
| --- | --- |
| Uridine + ATP → UMP; cytidine + ATP → CMP | Uridine-cytidine kinase |
| Thymidine + ATP → dTMP | Thymidine kinase (TK1, cytosolic and S-phase regulated; TK2, mitochondrial) |
| Uracil + ribose 1-phosphate ⇌ uridine + Pi | Uridine phosphorylase |
| Thymine + deoxyribose 1-phosphate ⇌ thymidine + Pi | Thymidine phosphorylase |
| Deoxycytidine + ATP → dCMP | Deoxycytidine kinase (dCK) |

#### Purine Nucleoside Salvage and Immune Disorders

- **Adenosine deaminase (ADA) deficiency:** adenosine and deoxyadenosine accumulate; deoxyadenosine is phosphorylated to **dATP**, which inhibits RNR and is toxic to lymphocytes, causing severe combined immunodeficiency (SCID).
- **Purine nucleoside phosphorylase (PNP) deficiency:** accumulating deoxyguanosine is converted to dGTP in T cells, causing a predominantly T-cell immunodeficiency.

#### The Purine Nucleotide Cycle

In skeletal muscle (and to some extent brain), AMP is deaminated to IMP by AMP deaminase, then IMP is re-aminated to AMP via adenylosuccinate (using Asp and GTP), releasing **fumarate**. Functions include buffering the adenylate pool during intense exercise and supplying TCA cycle intermediates (anaplerosis). Myoadenylate deaminase deficiency is often mild or asymptomatic but may cause exercise intolerance in some individuals.

---

### Nucleotide Catabolism

#### Purine Degradation to Uric Acid

```mermaid
flowchart TD
    AMP["AMP"] -->|"AMP deaminase"| IMP["IMP"]
    AMP -->|"5'-nucleotidase"| ADO["Adenosine"]
    ADO -->|"Adenosine deaminase"| INO["Inosine"]
    IMP -->|"5'-nucleotidase"| INO
    INO -->|"PNP, Pi"| HX["Hypoxanthine"]
    HX -->|"Xanthine oxidase, O2"| XAN["Xanthine"]
    GMP["GMP"] -->|"5'-nucleotidase"| GUO["Guanosine"]
    GUO -->|"PNP, Pi"| GUA["Guanine"]
    GUA -->|"Guanine deaminase"| XAN
    XAN -->|"Xanthine oxidase, O2"| UA["Uric acid"]
    UA -->|"Uricase, absent in humans"| ALL["Allantoin, other mammals"]
```

- **Xanthine oxidase (xanthine oxidoreductase)** contains FAD, iron-sulfur centers, and a molybdenum cofactor; it catalyzes both hypoxanthine → xanthine and xanthine → uric acid, generating hydrogen peroxide or superoxide when O₂ is the electron acceptor.
- **Species differences:** humans and other apes lack functional uricase and excrete uric acid; most other mammals oxidize urate to the more soluble allantoin; some fish convert further to allantoic acid, urea, or ammonia.
- **Renal handling:** urate is filtered, reabsorbed (e.g., via URAT1/SLC22A12 and GLUT9/SLC2A9), and secreted (e.g., via ABCG2). Probenecid is a uricosuric acting on renal transporters.

#### Gout and Hyperuricemia

Uric acid (pKa ≈ 5.8) exists largely as urate at physiological pH. Monosodium urate solubility in plasma is approximately 6.8 mg/dL at 37 °C, and supersaturation can lead to crystal deposition in joints and tissues, triggering inflammatory arthritis.

| Cause | Mechanism |
| --- | --- |
| Overproduction | PRPS1 superactivity; partial or complete HGPRT deficiency; high cell turnover (tumor lysis, hemolysis); purine-rich diet |
| Glycogen storage disease type I (von Gierke) | Glucose-6-phosphatase deficiency increases flux of G6P to ribose 5-phosphate/PRPP and lactate competes with urate for renal excretion |
| Underexcretion | Reduced renal clearance (chronic kidney disease, diuretics, transporter variants) |

| Therapy | Mechanism |
| --- | --- |
| **Allopurinol** | Hypoxanthine analog; substrate and inhibitor of xanthine oxidase, converted to **oxypurinol (alloxanthine)**, which binds tightly to the reduced molybdenum center; also may deplete PRPP and inhibit PPAT via its ribonucleotide [relative contributions are debated] |
| **Febuxostat** | Non-purine selective xanthine oxidase inhibitor |
| **Probenecid** | Uricosuric (inhibits renal urate reabsorption) |
| **Pegloticase** | Recombinant uricase; converts urate to allantoin |
| Colchicine, NSAIDs | Anti-inflammatory therapy for acute attacks (not urate-lowering) |

For competitive inhibition of xanthine oxidase by a substrate analog, the Michaelis-Menten equation takes the form:

$$v = \frac{V_{max}[S]}{K_m\left(1 + \frac{[I]}{K_i}\right) + [S]}$$

Allopurinol's tight-binding, mechanism-based component means this simple model is an approximation.

**Example: Tumor Lysis Syndrome.** Rapid cell death after chemotherapy releases large nucleotide loads that are converted to uric acid, potentially causing acute kidney injury from urate crystal precipitation. Prevention includes hydration, xanthine oxidase inhibitors, or recombinant uricase (rasburicase).

#### Pyrimidine Degradation

| Substrate | Pathway | End products |
| --- | --- | --- |
| Cytosine → uracil (deamination), uracil | Uracil → dihydrouracil (**dihydropyrimidine dehydrogenase, DPD/DPYD**, NADPH) → β-ureidopropionate (dihydropyrimidinase) → **β-alanine** + NH₃ + CO₂ (β-ureidopropionase) | β-Alanine |
| Thymine | Thymine → dihydrothymine (DPD) → β-ureidoisobutyrate → **β-aminoisobutyrate** + NH₃ + CO₂ | β-Aminoisobutyrate |

- End products are water-soluble, so pyrimidine catabolism does not cause crystal disease.
- β-alanine can be converted to malonate semialdehyde and then acetyl-CoA, and is also used for carnosine synthesis; β-aminoisobutyrate can be converted via methylmalonate semialdehyde to propionyl-CoA and succinyl-CoA.
- **DPD deficiency** (e.g., *DPYD* variants such as *DPYD**2A) reduces fluoropyrimidine clearance, causing severe, sometimes fatal toxicity from 5-FU or capecitabine. Pre-treatment genotyping or phenotyping is used in many clinical settings.

---

### Metabolic Integration

#### Nodes of Integration

| Connection | Description |
| --- | --- |
| **PPP → PRPP** | Glucose flux through the oxidative PPP provides ribose 5-phosphate and NADPH (for RNR and DHFR) |
| **Amino acids** | Glycine, glutamine, and aspartate provide ring atoms; glutamine is the major nitrogen donor in both purine and pyrimidine synthesis |
| **One-carbon metabolism** | Serine → glycine + methylene-THF links nucleotide synthesis to folate cycling and the methionine cycle |
| **TCA cycle and urea cycle** | Fumarate released by ADSL (twice in AMP synthesis from ribose 5-phosphate) feeds the TCA cycle; aspartate links to oxaloacetate and the urea cycle |
| **Electron transport chain** | DHODH uses ubiquinone, so impaired respiration can limit pyrimidine synthesis |
| **Energy status** | ATP and GTP concentrations regulate pathway flux; AMP and ADP act as signals through AMPK and enzyme allostery |
| **Phospholipid and glycan synthesis** | CTP (CDP-choline, CDP-ethanolamine) and UTP (UDP-glucose, UDP-galactose, UDP-GlcNAc) activate precursors |
| **Cofactor biosynthesis** | ATP/ribose moieties in NAD⁺, FAD, CoA; adenosine in SAM |

The adenylate energy charge summarizes the energy status of the adenine nucleotide pool:

$$\text{EC} = \frac{[\text{ATP}] + 0.5[\text{ADP}]}{[\text{ATP}] + [\text{ADP}] + [\text{AMP}]}$$

Healthy cells typically maintain a value of about 0.8 to 0.95 (approximate range).

#### Pool Sizes and Proliferation

- Cellular ribonucleoside triphosphate pools are in the millimolar range (ATP is highest), whereas dNTP pools are much smaller (roughly micromolar) and fluctuate with the cell cycle, peaking in S phase [exact values vary by cell type].
- Proliferating cells upregulate multiple nucleotide enzymes (PPAT, GART, RRM2, TYMS, CAD, DHODH, IMPDH), a feature exploited by antiproliferative drugs.
- Activated T and B lymphocytes depend heavily on de novo synthesis, which underlies the immunosuppressive action of IMPDH and DHODH inhibitors.

#### Nutrient and Tissue Context

- Dietary nucleotides are largely degraded by the intestinal mucosa and pancreatic/intestinal nucleases and phosphatases; absorbed nucleosides and bases are partly catabolized by enterocytes.
- The liver is a major site of de novo synthesis and exports purine bases and nucleosides to other tissues.
- Nucleoside transporters (equilibrative ENTs and concentrative CNTs) mediate cellular uptake, which also governs uptake of nucleoside analog drugs.

---

### Pharmacological Targeting Summary

| Drug / class | Target enzyme or process | Clinical use |
| --- | --- | --- |
| Azaserine, 6-diazo-5-oxo-L-norleucine (DON) | Glutamine-utilizing enzymes (e.g., PPAT, FGAM synthetase) | Experimental; limited by toxicity |
| 6-Mercaptopurine, azathioprine, thioguanine | Converted by HGPRT to thio-nucleotides that inhibit PPAT and are incorporated into nucleic acids | Leukemia, immunosuppression |
| Mycophenolic acid | IMPDH | Transplant immunosuppression |
| Ribavirin | IMPDH (and other mechanisms) | Antiviral |
| Hadacidin | Adenylosuccinate synthetase | Research tool |
| Methotrexate | DHFR | Cancer, autoimmune disease |
| 5-Fluorouracil, capecitabine | Thymidylate synthase (FdUMP) and RNA/DNA incorporation | Solid tumors |
| Leflunomide / teriflunomide, brequinar | DHODH | Autoimmune disease; brequinar investigational |
| PALA (N-phosphonacetyl-L-aspartate) | ATCase transition-state analog | Experimental |
| Hydroxyurea, gemcitabine | Ribonucleotide reductase | Cancer, sickle cell disease |
| Cytarabine, fludarabine, cladribine | Incorporated into DNA / inhibit DNA polymerase and RNR | Leukemias |
| Allopurinol, febuxostat | Xanthine oxidase | Gout, hyperuricemia |
| Pegloticase, rasburicase | Recombinant uricase | Refractory gout, tumor lysis |
| Acyclovir, zidovudine, other antiviral nucleoside analogs | Viral polymerases (after phosphorylation) | Antiviral therapy |

---

### Experimental Approaches

| Technique | Application |
| --- | --- |
| Ion-pair reversed-phase or anion-exchange HPLC with UV detection (254-260 nm) | Quantifying nucleotide and nucleoside pools |
| LC-MS/MS (multiple reaction monitoring) | Sensitive, specific measurement of NTPs, dNTPs, and intermediates (e.g., SAICAR, orotate) |
| Stable isotope tracing (¹⁵N-glutamine, ¹³C-glucose, ¹³C/¹⁵N-glycine, ¹³C-serine) | Measuring de novo vs salvage flux and one-carbon contributions |
| Spectrophotometric xanthine oxidase assay (urate formation at about 290-295 nm) | Enzyme activity and inhibitor screening |
| Urinary organic acid / purine analysis | Diagnosis of inborn errors (orotic aciduria, ADSL deficiency, Lesch-Nyhan, xanthinuria) |
| CRISPR/RNAi screens and metabolic rescue (uridine, hypoxanthine, thymidine) | Mapping nucleotide pathway dependencies in cells |
| Fluorescence microscopy of tagged enzymes | Studying purinosome and CTP synthetase filament formation |

---

### Worked Problems

**Problem 1: ATP cost of IMP synthesis.** *How many ATP molecules are directly consumed in the synthesis of IMP from ribose 5-phosphate?*

Five. PRPP synthetase (1), GAR synthetase (1), FGAM synthetase (1), AIR synthetase (1), and SAICAR synthetase (1). The PRPP step converts ATP to AMP, so energetically it is often counted as two high-energy bonds, giving about 6 ATP-equivalents overall.

**Problem 2: Why does Lesch-Nyhan syndrome cause hyperuricemia?**

Without HGPRT, hypoxanthine and guanine cannot be recycled to IMP and GMP. PRPP, no longer consumed in salvage, accumulates and drives PPAT activity, while loss of IMP/GMP removes feedback inhibition on PPAT. De novo synthesis rises, and the excess purines are catabolized through hypoxanthine and xanthine to uric acid.

**Problem 3: Predict the effect of methotrexate on nucleotide synthesis.**

Methotrexate inhibits DHFR, so DHF accumulates and THF is depleted. This (a) blocks N¹⁰-formyl-THF-dependent steps of purine synthesis (GART and ATIC), (b) blocks thymidylate synthesis by depleting methylene-THF and by DHF-mediated inhibition of other folate enzymes, and (c) therefore impairs DNA synthesis in rapidly dividing cells. Rescue with leucovorin (folinic acid) bypasses DHFR.

**Problem 4: Why can uridine treat hereditary orotic aciduria?**

Uridine is salvaged by uridine-cytidine kinase to UMP, bypassing the defective UMPS. The resulting pyrimidine nucleotides (especially UTP) also feedback-inhibit CPS II, lowering production of orotate.

**Problem 5: An RNR specificity-site question.** *If dTTP is abundant, which substrate does RNR preferentially reduce?*

GDP. dTTP at the specificity site favors GDP reduction, leading to more dGTP and, via dGTP, increased ADP reduction, which restores balance among dNTPs.

---

### Conclusion

Nucleotide metabolism combines high-cost de novo assembly, economical salvage, and tightly regulated catabolism. De novo purine synthesis builds the ring stepwise on PRPP to give IMP, which branches into AMP and GMP; pyrimidine synthesis builds the orotate ring first and then attaches ribose. Ribonucleotide reductase and thymidylate synthase supply DNA precursors, while feedback inhibition, reciprocal ATP/GTP requirements, and allosteric control of RNR keep pools balanced. These pathways connect directly to glucose metabolism (PPP), amino acid and one-carbon metabolism, the TCA cycle, and respiration, which explains both their central role in cell growth and their vulnerability to metabolic disorders (gout, Lesch-Nyhan syndrome, SCID, orotic aciduria) and to a broad range of therapeutic drugs.

---

### Related Topics

- Pentose phosphate pathway and NADPH production
- One-carbon metabolism and the folate-methionine cycles
- DNA replication, repair, and dNTP pool fidelity
- Amino acid biosynthesis and nitrogen metabolism (glutamine, aspartate, glycine)
- Urea cycle and aspartate-argininosuccinate shunt
- Cancer metabolism and metabolic reprogramming in proliferating cells
- Inborn errors of purine and pyrimidine metabolism
- Nucleoside analog antivirals and antimetabolite chemotherapy
- Purinergic signaling (adenosine, ATP receptors, P1/P2)
- Cyclic nucleotide second messengers (cAMP, cGMP) and G-protein signaling
- Coenzyme biosynthesis (NAD⁺, FAD, CoA, SAM)