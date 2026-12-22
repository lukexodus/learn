## Plant Immunity


Plants have no circulating immune cells and no somatic antibody diversification. Each cell carries its own innate immune system, which is layered, inducible, and able to broadcast warning signals to distant tissues. This reference covers the architecture of that system: pre-formed barriers, surface and intracellular receptors, effector biology, hormone networks, systemic signaling, antiviral RNA silencing, and the way light, temperature, and humidity reshape immune output.

**Key Points**

- Plant immunity is organized in layers: pre-formed barriers, pattern-triggered immunity (PTI), and effector-triggered immunity (ETI).
- PTI is initiated by cell-surface pattern recognition receptors (PRRs). ETI is initiated by intracellular nucleotide-binding leucine-rich repeat receptors (NLRs).
- Pathogens secrete effectors to suppress PTI. Plants evolve NLRs to detect those effectors, and pathogens evolve new effectors in turn. This arms race is summarized by the zigzag model.
- PTI and ETI are not independent. Experimental work shows they mutually potentiate each other.
- Salicylic acid (SA) and N-hydroxypipecolic acid (NHP) dominate defense against biotrophs. Jasmonate (JA) and ethylene (ET) dominate defense against necrotrophs and herbivores.
- Systemic acquired resistance (SAR) and induced systemic resistance (ISR) extend protection beyond the infection site.
- Antiviral defense relies heavily on RNA silencing, supplemented by NLR-mediated recognition.
- Environmental factors (temperature, light quality, circadian phase, humidity) modulate immunity strongly. Disease outcome depends on host, pathogen, and environment together (the disease triangle).

---

### Pathogen Lifestyles and Defense Axes

| Lifestyle | Strategy | Examples | Dominant defense axis |
| --- | --- | --- | --- |
| Biotroph | Feeds on living tissue, suppresses host death | *Hyaloperonospora arabidopsidis*, powdery mildews, rusts | SA/NHP, localized cell death (HR) |
| Necrotroph | Kills tissue, feeds on dead cells | *Botrytis cinerea*, *Alternaria brassicicola* | JA/ET, phytoalexins, cell wall reinforcement |
| Hemibiotroph | Biotrophic phase, then necrotrophic phase | *Pseudomonas syringae*, *Phytophthora infestans*, *Magnaporthe oryzae* | SA early, JA/ET late |
| Chewing herbivore | Tissue removal | Lepidopteran larvae | JA, protease inhibitors, glucosinolates, volatiles |
| Virus | Intracellular replication | TMV, PVX, CMV | RNA silencing, NLRs |

---

### Pre-Formed Defenses

These barriers act before any recognition event.

**Physical barriers**

- The cuticle (cutin plus waxes) limits pathogen entry and water film formation.
- The cell wall (cellulose, hemicellulose, pectin, lignin, callose) resists mechanical penetration.
- Trichomes and thorns deter herbivores and slow microbial colonization.
- Stomata, hydathodes, and wounds are natural entry points that plants can regulate (stomatal immunity).

**Chemical barriers (phytoanticipins)**

- Saponins (e.g., avenacin in oat roots) disrupt fungal membranes.
- Glucosinolates are stored separately from the myrosinase enzymes that hydrolyze them. Tissue damage mixes them, releasing isothiocyanates (the "mustard oil bomb").
- Phenolics, tannins, and latex components deter pathogens and herbivores.
- Constitutively expressed antimicrobial proteins include defensins and thionins.

**Post-invasion, pre-recognition defense in Arabidopsis against non-adapted powdery mildew:** penetration resistance depends on PEN1 (a syntaxin involved in secretion), PEN2 (a myrosinase that hydrolyzes indole glucosinolates), and PEN3 (an ABC transporter that exports the products).

---

### Pattern-Triggered Immunity

PTI is triggered when PRRs at the plasma membrane detect conserved microbial molecules (microbe- or pathogen-associated molecular patterns, MAMPs/PAMPs) or host-derived damage signals (damage-associated molecular patterns, DAMPs).

#### Receptor Classes

- **Receptor-like kinases (RLKs):** an extracellular ligand-binding domain (LRR, LysM, lectin, or other), a transmembrane helix, and a cytoplasmic kinase.
- **Receptor-like proteins (RLPs):** lack a kinase domain and partner with adaptor kinases such as SOBIR1.

#### Representative PRR–Ligand Pairs

| Ligand | Source | Receptor | Class | Notes |
| --- | --- | --- | --- | --- |
| flg22 (22-aa flagellin epitope) | Bacterial flagellin | FLS2 | LRR-RLK | Recruits co-receptor BAK1 (SERK3) |
| elf18 (EF-Tu epitope) | Bacterial elongation factor Tu | EFR | LRR-RLK | Brassicaceae-specific |
| csp22 | Bacterial cold-shock protein | CORE | LRR-RLK | Solanaceae |
| Chitin | Fungal cell wall | CERK1 with LYK5 (Arabidopsis); CEBiP with OsCERK1 (rice) | LysM-RLK/RLP |  |
| nlp20 | NLP cytolysin-like proteins | RLP23 | LRR-RLP | Partners with SOBIR1, BAK1 |
| RaxX (sulfated peptide) | *Xanthomonas oryzae* | XA21 | LRR-RLK | Rice |
| AtPep1 | Endogenous peptide (DAMP) | PEPR1/PEPR2 | LRR-RLK | Amplifies immunity |
| Oligogalacturonides | Degraded pectin (DAMP) | WAK1 | Wall-associated kinase |  |
| Extracellular ATP | Leaked from damaged cells (DAMP) | P2K1 (DORN1) | Lectin-RLK |  |

#### Core PTI Signaling Sequence

1. **Ligand perception.** Flg22 binds the FLS2 ectodomain and bridges it to BAK1, forming a heteromeric complex.
2. **Receptor-complex phosphorylation.** Trans-phosphorylation occurs between the kinase domains. Receptor-like cytoplasmic kinases (RLCKs) such as BIK1 are phosphorylated and released from the complex.
3. **Ion fluxes.** Ca²⁺ influx occurs through channels (e.g., CNGCs and OSCA-family channels, with BIK1-dependent regulation). Anion efflux and membrane depolarization follow.
4. **ROS burst.** Respiratory burst oxidase homolog D (RBOHD) is phosphorylated by BIK1 and by Ca²⁺-dependent protein kinases (CDPKs). It generates apoplastic superoxide, which is converted to H₂O₂.
5. **MAPK cascades.** MAPKKK–MKK–MPK modules activate MPK3/MPK6 (via MKK4/5) and MPK4 (via MEKK1–MKK1/2). They phosphorylate transcription factors (WRKYs, ERFs) and biosynthetic enzymes.
6. **Transcriptional reprogramming.** Hundreds of genes change expression within minutes to hours, including WRKY transcription factors, PR genes, and phytoalexin biosynthesis genes.
7. **Physiological outputs.** These include stomatal closure, callose deposition at wall appositions (via callose synthase PMR4/GSL5), cell wall reinforcement, phytoalexin production (e.g., camalexin through PAD3 in Arabidopsis), growth inhibition, and hormone synthesis.

[Inference] Typical time courses: the ROS burst peaks within roughly 10–20 minutes, MAPK activation within roughly 5–15 minutes, callose deposition within hours, and PR gene induction within hours to days. Exact timing varies with species, tissue, ligand dose, and growth conditions.

#### Negative Regulation of PTI

Uncontrolled immunity is costly, so PTI is held in check:

- PUB12/PUB13 E3 ubiquitin ligases polyubiquitinate activated FLS2 and target it for degradation.
- BAK1-interacting receptor-like kinases (BIRs) keep BAK1 from engaging prematurely.
- Protein phosphatases (e.g., PP2C family members) dephosphorylate receptor complexes and MAPKs.
- RALF peptides signaling through FERONIA can modulate FLS2–BAK1 complex assembly.

---

### Effectors and Effector-Triggered Susceptibility

Adapted pathogens deliver effectors into host cells (via the bacterial type III secretion system, haustoria, or other routes) to dampen PTI and reprogram host physiology. The resulting condition is effector-triggered susceptibility (ETS).

| Effector or molecule | Pathogen | Host target | Effect | Recognition |
| --- | --- | --- | --- | --- |
| AvrPto | *P. syringae* | Kinase domains of FLS2, EFR | Inhibits PRR kinase activity | Pto kinase with Prf NLR (tomato) |
| AvrPtoB | *P. syringae* | BAK1, FLS2, CERK1 | E3 ligase activity promotes degradation | Pto/Prf |
| HopAI1 | *P. syringae* | MPK3, MPK6, MPK4 | Phosphothreonine lyase irreversibly inactivates MAPKs | None well-established in Arabidopsis |
| AvrRpt2 | *P. syringae* | RIN4 | Protease cleaves RIN4 | RPS2 (CNL) |
| AvrB / AvrRpm1 | *P. syringae* | RIN4 | Induces RIN4 phosphorylation (via RIPK kinase) | RPM1 (CNL) |
| AvrPphB | *P. syringae* pv. *phaseolicola* | PBS1 | Protease cleaves PBS1 kinase | RPS5 (CNL) |
| HopM1 | *P. syringae* | MIN7 (trafficking regulator) | Promotes MIN7 degradation; with AvrE contributes to water-soaking | — |
| Coronatine (phytotoxin) | *P. syringae* | COI1 co-receptor | Mimics JA-Ile; opens stomata, antagonizes SA | — |
| TAL effectors (e.g., PthXo1) | *Xanthomonas* spp. | Effector-binding elements in host promoters | Induces host susceptibility genes (e.g., *SWEET11*) | Executor R genes (e.g., *Bs3*) carry matching promoter elements |
| Avr2 | *Cladosporium fulvum* | Rcr3 protease | Inhibits protease | Cf-2 (RLP) via guard mechanism |
| Avr4 | *C. fulvum* | Fungal chitin (shields it from chitinases) | Protects the pathogen | Cf-4 (RLP) |
| AVR-Pik | *Magnaporthe oryzae* | HMA domain proteins | Promotes virulence | Pik-1/Pik-2 NLR pair (integrated HMA domain) |
| AVR3a (RxLR) | *Phytophthora infestans* | CMPG1 E3 ligase | Suppresses INF1-triggered cell death | R3a |

Fungal and oomycete effectors are frequently small secreted proteins. Many oomycete effectors carry an RxLR motif that is associated with host translocation.

---

### Effector-Triggered Immunity

#### NLR Architecture

NLRs are modular intracellular receptors with a nucleotide-binding oligomerization domain (NB-ARC), a C-terminal leucine-rich repeat (LRR), and a variable N-terminal domain that defines the class.

| Class | N-terminal domain | Examples | Signaling logic |
| --- | --- | --- | --- |
| CNL | Coiled-coil (CC) | ZAR1, RPM1, RPS2, MLA, Sr35, Rx | Oligomerize into resistosomes; ZAR1 and Sr35 resistosomes function as Ca²⁺-permeable channels |
| TNL | Toll/interleukin-1 receptor (TIR) | RPP1, ROQ1, N, RPS4/RRS1, SNC1 | Oligomerization activates TIR NADase/ADPR-synthase activity, producing small signaling molecules |
| RNL (helper) | RPW8-like CC | ADR1 family, NRG1 | Act downstream of TNLs (and some CNLs); form Ca²⁺-permeable channel-like assemblies |

#### Recognition Models

- **Direct recognition.** The NLR (or its integrated domain) binds the effector physically. Example: AVR-Pik binding the integrated HMA domain of Pik-1.
- **Guard model.** The NLR monitors a host protein targeted by effectors. Example: RIN4 is modified by AvrB, AvrRpm1, and AvrRpt2, and the modification is detected by RPM1 or RPS2.
- **Decoy model.** A host protein evolved mainly to bait effectors. PBS1 is cleaved by AvrPphB, triggering RPS5.
- **Integrated decoy (integrated domain) model.** An effector-target domain is fused into an NLR. RRS1 carries a WRKY domain that is targeted by effectors and pairs with RPS4.
- **NLR pairs and networks.** Sensor NLRs rely on helper NLRs. In Solanaceae, a network of NRC helper NLRs serves many sensors. In Arabidopsis and *Nicotiana benthamiana*, EDS1–PAD4–ADR1 and EDS1–SAG101–NRG1 modules act downstream of TIR signaling.

#### Activation Mechanisms

- **ZAR1 resistosome.** Perception of modified PBL2 (PBL2^UMP) bound to RKS1 drives ZAR1 into a pentameric wheel-like complex whose N-terminal helix inserts into the plasma membrane as a Ca²⁺-permeable channel.
- **TIR-NLR signaling.** Effector recognition drives TNL tetramerization. The assembled TIR domains hydrolyze NAD⁺ and produce nucleotide-derived molecules such as pRib-AMP/ADP and ADP-ribosylated ATP or di-ADPR variants. These bind EDS1–PAD4 or EDS1–SAG101 heterodimers, which in turn activate ADR1 or NRG1 helper NLRs.
- **Downstream outputs.** Sustained Ca²⁺ influx, a stronger ROS burst, MAPK activation, transcriptional reprogramming, SA and NHP accumulation, and the hypersensitive response (HR), a localized programmed cell death that limits biotroph spread.

#### The Gene-for-Gene Relationship

Flor's gene-for-gene concept states that resistance requires a matching pair: a plant R gene and a pathogen Avr gene.

|  | Pathogen *Avr* (effector present) | Pathogen *avr* (effector absent/mutated) |
| --- | --- | --- |
| Host *R* (receptor present) | Incompatible (resistance) | Compatible (disease) |
| Host *r* (receptor absent) | Compatible (disease) | Compatible (disease) |

**Example: Pto/Prf and the AvrPto/AvrPtoB guard**

Tomato Pto, a kinase, binds AvrPto or AvrPtoB. The NLR Prf monitors this interaction. In plants lacking functional Pto/Prf, AvrPto suppresses PRR signaling and promotes bacterial speck disease. In plants carrying both, effector binding triggers Prf-dependent ETI and HR, restricting bacterial growth.

**Example: RIN4 guarded by two CNLs**

RIN4 is a plasma membrane–associated negative regulator of PTI. AvrRpt2 cleaves RIN4, which activates RPS2. AvrB and AvrRpm1 induce RIN4 phosphorylation, which activates RPM1. The same host protein is thus monitored by two separate NLRs, each detecting a different modification.

---

### Integration of PTI and ETI

#### The Zigzag Model

The zigzag model (Jones and Dangl, 2006) is a conceptual framework describing co-evolution. The y-axis represents the amplitude of defense and the x-axis represents evolutionary or infection progression. [Inference] The model is a heuristic, not a quantitative description, and real interactions overlap across phases.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Zigzag model of plant immunity (svg_diagram)" font-family="sans-serif" font-size="12">
<title>Zigzag Model of Plant Immunity (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Zigzag Model of Plant Immunity (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="340" x2="700" y2="340" stroke="currentColor" stroke-width="1.5" />
<text x="22" y="195" transform="rotate(-90 22 195)" text-anchor="middle" fill="currentColor">Amplitude of defense</text>
<text x="380" y="362" text-anchor="middle" fill="currentColor">Infection progression / co-evolution</text>
<line x1="60" y1="115" x2="700" y2="115" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="66" y="109" fill="#c0392b" font-size="11">ETI threshold (HR)</text>
<line x1="60" y1="215" x2="700" y2="215" stroke="#2874a6" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="66" y="209" fill="#2874a6" font-size="11">PTI threshold</text>
<path d="M80 310 C130 310 160 185 215 185 C255 185 265 275 305 275 C345 275 355 85 405 85 C445 85 455 225 495 225 C535 225 545 90 595 90 C630 90 650 100 690 105" fill="none" stroke="currentColor" stroke-width="3" />
<text x="215" y="172" text-anchor="middle" fill="currentColor" font-weight="bold">PTI</text>
<text x="305" y="298" text-anchor="middle" fill="currentColor" font-weight="bold">ETS</text>
<text x="405" y="70" text-anchor="middle" fill="currentColor" font-weight="bold">ETI</text>
<text x="495" y="248" text-anchor="middle" fill="currentColor" font-weight="bold">new ETS</text>
<text x="595" y="75" text-anchor="middle" fill="currentColor" font-weight="bold">new ETI</text>
<text x="360" y="395" text-anchor="middle" fill="currentColor" font-size="11">Phase 1: PAMPs trigger PTI | Phase 2: effectors cause ETS | Phase 3: NLRs recognize effectors, ETI | Phase 4: new effectors and NLRs evolve</text>
</svg>

#### Mutual Potentiation

Experimental work in Arabidopsis (reported in 2021) showed that:

- ETI alone, activated in the absence of PTI signaling, produces weak and short-lived responses.
- PTI components (PRRs, BAK1, BIK1, RBOHD) are required for full ETI output.
- ETI, in turn, increases the abundance of PTI components and sustains their signaling.

The practical consequence is that PTI and ETI behave as a continuum of reinforcing signals, even though the PRR/NLR distinction remains useful for classification.

#### Signaling Map

```mermaid
flowchart TD
    A["PAMPs, MAMPs, DAMPs"] --> B["Cell-surface PRRs: RLKs and RLPs"]
    B --> C["Co-receptors and RLCKs: BAK1, BIK1"]
    C --> D["Ca2+ influx and RBOHD ROS burst"]
    C --> E["MAPK cascades: MPK3, MPK6, MPK4"]
    D --> F["Stomatal closure, callose deposition"]
    E --> G["WRKY and other transcription factors"]
    G --> H["Defense genes: PR genes, camalexin, SA synthesis"]
    I["Pathogen effectors"] --> J["Suppression of PTI components"]
    J -.-> C
    I --> K["Intracellular NLR sensors"]
    K --> L["Resistosome Ca2+ channel or TIR NADase signaling"]
    L --> M["Helper NLRs: ADR1, NRG1, NRCs"]
    M --> N["Hypersensitive response and amplified defense"]
    N --> O["Systemic signals: SA, NHP, MeSA, G3P"]
    O --> P["Systemic acquired resistance in distal tissue"]
    N -.->|"potentiates"| C
```

---

### The Hypersensitive Response

HR is rapid, localized cell death at infection sites.

- **Triggers:** sustained Ca²⁺ influx, ROS, nitric oxide, lipid-derived signals, and NLR-activated channel activity.
- **Executors:** vacuolar processing enzymes (caspase-1-like), metacaspases, proteases, and ion leakage leading to loss of membrane integrity.
- **Benefits:** limits biotroph feeding, releases antimicrobial compounds, and primes neighbors.
- **Limits:** HR does not always accompany resistance. Some resistance responses occur without visible cell death, and cell death can occur without resistance (e.g., in lesion-mimic mutants).

---

### Hormonal Control of Immunity

#### Salicylic Acid and N-Hydroxypipecolic Acid

**Salicylic acid biosynthesis in Arabidopsis**

- The main pathway runs through isochorismate synthase 1 (ICS1/SID2) in the chloroplast. EDS5 exports isochorismate to the cytosol, where PBS3 conjugates it to glutamate. The conjugate decomposes (spontaneously or with EPS1 assistance) to SA.
- A secondary phenylalanine ammonia-lyase (PAL) route contributes to SA in many species.
- Transcriptional induction of *ICS1* depends on factors including SARD1 and CBP60g.

**SA perception and signaling**

- NPR1, NPR3, and NPR4 bind SA and regulate immunity, though their relative roles are debated.
- NPR1 acts as a transcriptional co-activator with TGA transcription factors, driving *PR1*, *PR2*, and *PR5* and other defense genes.
- NPR1 is redox-sensitive. Oligomer-to-monomer shifts, thioredoxin activity, and ubiquitin-dependent turnover regulate its activity.
- [Inference] Recent reports of NPR1 forming condensates suggest additional regulatory layers, but the functional details remain under investigation.

**N-hydroxypipecolic acid**

- Lysine is converted to pipecolic acid by ALD1 and SARD4. Pipecolic acid is then hydroxylated by FMO1 to NHP.
- NHP is a major inducer of SAR and primes defense; it works with SA, and UGT76B1 glycosylates it for inactivation.

#### Jasmonate and Ethylene

- JA is synthesized from α-linolenic acid (chloroplast, then peroxisome) and conjugated to isoleucine by JAR1 to form JA-Ile.
- JA-Ile promotes the interaction between the SCF^COI1 E3 ubiquitin ligase and JAZ repressors, which are degraded, releasing transcription factors such as MYC2.
- The **MYC branch** governs wound and herbivore responses (e.g., *VSP2*).
- The **ERF branch**, activated by JA with ET through ERF1 and ORA59, drives necrotroph defense (e.g., *PDF1.2*).

#### Hormone Roles and Cross-Talk

| Hormone | Primary immune role | Notes |
| --- | --- | --- |
| SA | Biotroph and hemibiotroph resistance, SAR | Antagonizes JA signaling in many contexts |
| NHP | SAR, priming | Acts with SA |
| JA | Necrotrophs, herbivores, wounding | Coronatine hijacks this pathway |
| ET | Necrotroph defense with JA | Also modulates PTI sensitivity |
| ABA | Stomatal closure, callose; can suppress SA/JA later | Context- and timing-dependent |
| Auxin | Often promotes susceptibility to biotrophs | flg22 induces miR393 to dampen auxin signaling |
| Gibberellin (via DELLA) | DELLA stability shifts balance between SA and JA | Growth-defense link |
| Brassinosteroid | Shares BAK1 with PTI; effects vary | Competition for the co-receptor is one proposed mechanism |
| Peptide hormones (PEPs, RALFs) | Amplify or restrain immune signaling | PEPs amplify; some RALFs restrain |

#### Growth-Defense Trade-Offs

Mounting immunity redirects resources and signaling capacity. Constitutive immune activation (e.g., in many autoimmune mutants) causes dwarfism and reduced fitness. Plants therefore integrate growth hormones, environmental cues, and pathogen signals to allocate resources.

---

### Systemic Immunity

#### Systemic Acquired Resistance

After a localized infection that triggers ETI or strong PTI, distal uninfected tissues gain broad-spectrum, long-lasting resistance.

- **Mobile signal candidates:** methyl salicylate (MeSA), azelaic acid, glycerol-3-phosphate (with the lipid transfer protein DIR1), pipecolic acid/NHP, and others. [Unverified] The relative contribution of each signal and the precise transport routes remain debated.
- **Distal response:** SA and NHP accumulation, NPR1-dependent *PR* gene induction, and priming.
- **Duration:** typically days to weeks in experimental systems; it varies by species and conditions.

#### Priming

Primed plants respond faster and more strongly to subsequent challenge. Priming involves accumulation of inactive signaling components (e.g., MAPKs), chromatin changes such as histone modifications at defense genes, and altered metabolite pools. Evidence for transgenerational transmission exists, but its stability and generality are context-dependent.

#### Induced Systemic Resistance

Beneficial rhizobacteria or fungi (e.g., certain *Pseudomonas* and *Bacillus* strains) can trigger ISR. Classical ISR depends on JA/ET signaling and NPR1 (not SA accumulation), involves root transcription factors such as MYB72, and primes rather than directly activates defenses.

#### Wound and Herbivore Signaling

- Herbivore-associated molecular patterns (e.g., fatty acid–amino acid conjugates in oral secretions, inceptin) are recognized alongside wound-derived DAMPs.
- Systemin (tomato) and PEPs amplify local responses.
- Long-distance wound signals include electrical signals, Ca²⁺ waves involving glutamate receptor-like channels (GLRs), and ROS waves.
- Outputs include JA accumulation, protease inhibitors, glucosinolate induction, and herbivore-induced plant volatiles (HIPVs) that attract natural enemies of herbivores and may prime neighbors.

---

### Antiviral Immunity

#### RNA Silencing

1. Double-stranded RNA (replication intermediates or structured viral RNA) is cut by Dicer-like proteins: DCL4 (21 nt), DCL2 (22 nt), and DCL3 (24 nt).
2. Small interfering RNAs (siRNAs) are loaded into Argonaute proteins (AGO1, AGO2, and others) to form RNA-induced silencing complexes that cleave or repress complementary viral RNA.
3. RNA-dependent RNA polymerases (RDR1, RDR6) amplify silencing by producing secondary siRNAs.
4. Silencing signals can spread cell-to-cell via plasmodesmata and systemically via the phloem.

**Viral counter-defense:** viral suppressors of RNA silencing (VSRs) include P19 (sequesters siRNAs), HC-Pro (potyviruses), 2b (cucumoviruses, targets AGO1), and P0 (poleroviruses, promotes AGO1 degradation).

#### NLR-Mediated Antiviral Resistance

- N (TIR-NLR) recognizes the TMV p50 helicase fragment.
- Rx (CC-NLR) recognizes the PVX coat protein.
- Outputs resemble ETI: HR, SA accumulation, and restriction of viral movement.

#### Small RNAs in Broader Immunity

- miRNAs (e.g., miR482/miR2118 families) target NLR transcripts and trigger phased siRNAs. This dampens NLR expression in the absence of infection.
- Cross-kingdom RNA interference has been reported: *Botrytis cinerea* small RNAs can hijack host AGO1, and plants export small RNAs to pathogens. [Unverified] Details of the transport mechanisms are under active investigation.
- Host-induced and spray-induced gene silencing exploit these principles for crop protection.

---

### Environmental Modulation of Immunity

| Factor | Typical effect | Mechanistic notes |
| --- | --- | --- |
| Elevated temperature (≈28–30 °C in Arabidopsis) | Reduces SA accumulation and function of some NLRs; increases susceptibility | Involves PIF4-dependent repression of SA biosynthesis genes and temperature sensitivity of specific NLRs. [Inference] Several mechanisms contribute and vary by pathosystem |
| Cooler temperature (≈16–22 °C) | Can enhance immunity; some autoimmune alleles (e.g., *snc1*) are stronger | Some NLRs are temperature-sensitive; others (e.g., RPM1) remain functional at higher temperatures |
| Light quality | Low red:far-red ratio (shade) suppresses JA and SA responses | Phytochrome B (phyB), a red/far-red photoreceptor, becomes inactive; PIF transcription factors accumulate; JAZ repressors are stabilized via DELLA depletion |
| Light availability and photoperiod | Light is needed for full HR and SA accumulation in several systems | Chloroplast-derived ROS, retrograde signaling, and SA synthesis in chloroplasts all depend on light |
| Circadian clock | Gates immune responses, with stronger resistance at certain times of day | Clock components such as CCA1 regulate defense genes and resistance to oomycetes |
| High humidity | Promotes bacterial water-soaking and often weakens defense | Effectors such as HopM1 and AvrE contribute to apoplastic hydration |
| Drought and ABA | Stomatal closure can restrict bacterial entry; ABA can suppress SA/JA later | Timing and context determine net effect |
| Nutrient status | Nitrogen and other nutrients can change susceptibility | Direction varies with pathogen lifestyle and host species |

**Stomatal immunity:** flg22 and other PAMPs trigger stomatal closure to restrict bacterial entry. *P. syringae* counters with coronatine, which reopens stomata. This illustrates how a pathogen exploits hormone signaling to defeat a physical defense.

---

### Autoimmunity and Fitness Costs

- **Constitutive activation:** gain-of-function NLR alleles (e.g., *snc1*) or loss of negative regulators lead to dwarfism, lesions, and constitutive defense gene expression.
- **Hybrid necrosis:** incompatible NLR alleles in hybrids cause autoimmunity (Dangerous Mix, or DM, loci in Arabidopsis).
- **NLR homeostasis:** NLR abundance is regulated transcriptionally (miRNA/phasiRNA), post-translationally (ubiquitin-mediated turnover), and by chaperones (HSP90–SGT1–RAR1 complexes).
- **Evolutionary consequence:** large NLR repertoires vary extensively between accessions and species. Selection balances pathogen resistance against fitness cost.

---

### Experimental Methods

[Inference] Concentrations, timings, and thresholds below are typical starting points. Results vary with species, growth conditions, reagent lots, and instrument settings, so optimize for your system.

| Assay | Readout | Typical details |
| --- | --- | --- |
| ROS burst | Luminescence | Leaf discs floated overnight, then luminol (or L-012) with horseradish peroxidase and ~100 nM flg22; monitor for 40–60 min |
| MAPK activation | Immunoblot with anti-phospho-p44/42 antibody | Seedlings or leaf tissue sampled 0, 5, 10, 15 min after elicitor |
| Seedling growth inhibition | Fresh weight | Seedlings grown in liquid medium with flg22 for ~7–10 days |
| Callose deposition | Aniline blue staining, fluorescence microscopy | Count deposits per field after 12–24 h elicitor treatment |
| HR/cell death | Ion leakage, trypan blue, visual scoring | Infiltrate leaves with avirulent bacteria at high dose (~10⁷ CFU/mL) |
| Bacterial growth | Colony counting | Infiltrate at ~10⁵ CFU/mL; sample discs at day 0 and day 2–3 |
| Gene expression | qRT-PCR | *PR1* (SA), *PDF1.2* or *VSP2* (JA/ET branches) |
| Transient expression | Agroinfiltration in *N. benthamiana* | Co-express effector and NLR to test cell death |
| Protein interactions | Co-IP, yeast two-hybrid, split-luciferase | Test effector–target or receptor–co-receptor associations |

#### Core Formulas

Bacterial growth is usually analyzed on a log scale. A simple logistic model describes in-planta population dynamics:

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right)$$

where $N$ is bacterial population size, $r$ is the growth rate, and $K$ is the carrying capacity. Defenses effectively lower $r$ or $K$. Resistance is commonly reported as a log reduction:

$$R = \log_{10}(N_{\text{susceptible}}) - \log_{10}(N_{\text{resistant}})$$

Ion leakage (percentage of total electrolytes released):

$$\text{Leakage}\,(\%) = \frac{C_t}{C_{\text{total}}} \times 100$$

where $C_t$ is conductivity at time $t$ and $C_{\text{total}}$ is conductivity after boiling the sample to release all electrolytes.

Relative gene expression by the comparative Ct method (assuming near-100% primer efficiency):

$$\text{Fold change} = 2^{-\Delta\Delta C_t}, \quad \Delta\Delta C_t = (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{treated}} - (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{control}}$$

**Example: Computing bacterial load and relative expression**

```python
import math

def cfu_per_cm2(colonies, plated_ul, dilution, homogenate_ul, n_discs, disc_diameter_cm):
    """Convert a plate count to CFU per cm2 of leaf area."""
    area = n_discs * math.pi * (disc_diameter_cm / 2) ** 2
    cfu_total = colonies / plated_ul * homogenate_ul / dilution
    return cfu_total / area

def fold_change(ct_target_treated, ct_ref_treated, ct_target_control, ct_ref_control):
    """Comparative Ct (2^-ddCt) fold change."""
    ddct = (ct_target_treated - ct_ref_treated) - (ct_target_control - ct_ref_control)
    return 2 ** (-ddct)

# 45 colonies from 10 uL of a 10^-2 dilution; 3 discs of 0.5 cm diameter in 500 uL homogenate
cfu = cfu_per_cm2(45, 10, 1e-2, 500, 3, 0.5)
print(f"CFU/cm2: {cfu:.3e}")
print(f"log10 CFU/cm2: {math.log10(cfu):.2f}")

# PR1 (target) vs reference gene, treated vs control
print(f"PR1 fold change: {fold_change(22.0, 18.0, 28.0, 18.0):.1f}")
```

**Output**



```
CFU/cm2: 3.820e+05
log10 CFU/cm2: 5.58
PR1 fold change: 64.0
```

For comparing genotypes, calculate $\log_{10}$ CFU/cm² for each biological replicate and compare groups with an appropriate statistical test (for example, a Welch's t-test or ANOVA with post hoc correction). Use independent experiments as replicates rather than pooling technical samples.

---

### Applications in Crop Protection

- **R gene deployment and pyramiding:** stacking multiple NLR genes (e.g., several *Rpi* genes against potato late blight) improves durability by requiring pathogens to overcome several recognition events at once.
- **Gene discovery:** RenSeq, MutRenSeq, and AgRenSeq enrich and sequence NLR repertoires to accelerate R gene cloning.
- **PRR transfer:** expressing a PRR in a species lacking it (e.g., EFR in Solanaceae) can confer broad-spectrum bacterial resistance.
- **NLR engineering:** modification of integrated domains (e.g., Pik-1 HMA) or guarded decoys can expand effector recognition.
- **Susceptibility gene editing:** disrupting effector-binding elements (e.g., *SWEET* promoters) or susceptibility genes (e.g., *mlo* alleles for powdery mildew resistance in barley) yields recessive resistance.
- **Quantitative and adult-plant resistance:** genes such as *Lr34* in wheat provide partial but durable resistance.
- **Chemical inducers:** acibenzolar-S-methyl (BTH), probenazole, and β-aminobutyric acid (BABA) activate SAR-like responses. Efficacy varies by crop and pathogen, and growth penalties can occur.
- **RNA-based protection:** host-induced and spray-induced gene silencing targets essential pathogen genes.
- **Durability considerations:** resistance based on a single effector recognition event can be overcome by effector loss or mutation (boom-and-bust cycles). Breeding strategies aim to target conserved, functionally essential effectors or combine layers of resistance.

---

### Common Misconceptions

- **"PTI is weak and ETI is strong."** The two differ in amplitude and kinetics, but they share signaling components and reinforce each other.
- **"HR always equals resistance."** Cell death and resistance can be uncoupled.
- **"SA works against all pathogens."** SA primarily protects against biotrophs and hemibiotrophs. Its antagonism of JA can increase susceptibility to some necrotrophs.
- **"All NLRs work the same way."** CNLs, TNLs, and RNLs use distinct activation and signaling mechanisms, and some function as sensor–helper pairs.
- **"Immunity is always beneficial."** Immune activation carries fitness costs and is tightly regulated.
- **"Lab temperature is neutral."** Growth temperature, humidity, and light quality can reverse resistance phenotypes.

**Conclusion**

Plant immunity is an integrated system. Physical and chemical barriers filter most threats. PRRs detect conserved patterns and damage signals at the cell surface. NLRs detect pathogen effectors inside the cell. Hormone networks (SA, NHP, JA, ET, and others) shape the response to the invader's lifestyle. Mobile signals extend protection to distant tissues, and RNA silencing handles viruses. Light, temperature, humidity, and circadian timing continuously tune immune output. Understanding these layers lets researchers dissect resistance mechanisms and breeders build more durable crop protection.

**Related Topics**

- Pattern recognition receptor structure and co-receptor biology
- NLR resistosome structure and helper NLR networks
- Jasmonate signaling and herbivore defense
- Salicylic acid signaling and NPR1 regulation
- Systemic acquired resistance and priming mechanisms
- Stomatal immunity and ABA signaling
- Phytochrome, light signaling, and shade-avoidance trade-offs with defense
- Circadian regulation of plant defense
- Temperature effects on plant disease resistance
- Antiviral RNA silencing and viral suppressors
- Plant–microbiome interactions and induced systemic resistance
- Effector biology of fungal and oomycete pathogens
- Genome editing and R gene engineering for disease resistance