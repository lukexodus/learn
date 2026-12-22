## ER Quality Control


### Overview

**ER quality control (ERQC)** is the set of chaperone, enzymatic, sorting, degradative, and signaling systems that monitor the folding and assembly of newly synthesized secretory and membrane proteins in the endoplasmic reticulum (ER). Roughly one third of the eukaryotic proteome enters the ER. These proteins are translocated through the **Sec61 translocon** (the heterotrimeric channel that moves nascent chains across the ER membrane) and are modified cotranslationally by the **oligosaccharyltransferase (OST)**, which transfers a preassembled 14-sugar N-glycan, $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$, onto asparagine residues within N-X-S/T sequons (X is any residue except proline).

ERQC follows a **retain, retry, retire** logic:

- **Retain:** Non-native or unassembled proteins are held in the ER and prevented from reaching the Golgi.
- **Retry:** Chaperones, folding enzymes, and the glycan-based calnexin/calreticulin cycle give each protein repeated opportunities to fold.
- **Retire:** Proteins that fail to fold within a kinetic window are removed by **ER-associated degradation (ERAD)** or by **ER-phagy**.
- **Adapt:** When the folding load exceeds capacity, the **unfolded protein response (UPR)** expands folding capacity, reduces influx, and, under irreversible stress, can trigger cell death.

Mechanistic details differ between organisms, cell types, and substrates, so the descriptions below represent consensus models rather than universal rules.

### Why the ER Needs Quality Control

- **Folding is error-prone.** Multidomain, disulfide-bonded, and glycosylated proteins have many possible kinetic traps.
- **Misfolded proteins are toxic.** They aggregate, titrate chaperones, and can gain harmful functions.
- **Premature export is dangerous.** Non-native proteins that reach the cell surface or extracellular space can be dysfunctional or immunogenic.
- **Secretory cells have heavy loads.** Pancreatic β-cells, plasma cells, hepatocytes, and chondrocytes synthesize very large quantities of secretory protein.
- **Inherited mutations are common.** Many missense mutations destabilize the native state and are detected by ERQC even when the protein would retain partial function.

**Key Points**

- ERQC discriminates native from non-native conformations using chemical features that are exposed only in unfolded states: hydrophobic patches, free cysteines, and exposed or trimmed glycans.
- Quality control operates at several levels: folding assistance, retention, export selection, retrieval, degradation, and global adaptation.
- ERQC is a kinetic system. Fate depends on competition between folding, retention, and disposal rates.

### Components of the ER Quality Control Machinery

| Component | Gene or family | Function |
| --- | --- | --- |
| BiP (GRP78) | *HSPA5* (Kar2 in yeast) | Hsp70 chaperone; binds exposed hydrophobic segments; regulates translocon gating and UPR sensors |
| J-proteins (ERdj family) | *DNAJB11* (ERdj3), *DNAJB9* (ERdj4), *DNAJC10* (ERdj5), others | Stimulate BiP ATP hydrolysis and deliver substrates |
| Nucleotide exchange factors | SIL1, GRP170 (*HYOU1*) | Release ADP from BiP to complete the cycle |
| GRP94 | *HSP90B1* | ER Hsp90 paralog; folds selected clients (e.g., integrins, Toll-like receptors) |
| Calnexin (CNX) | *CANX* | Membrane-bound lectin chaperone for monoglucosylated N-glycans |
| Calreticulin (CRT) | *CALR* | Soluble lectin chaperone with a KDEL retrieval signal |
| ERp57 | *PDIA3* | Thiol oxidoreductase that partners with CNX and CRT |
| PDI family | PDI (*P4HB*), ERp72, ERp44, ERdj5, others | Disulfide formation, isomerization, and reduction |
| ERO1α/β, PRDX4 | *ERO1A*, *ERO1B*, *PRDX4* | Reoxidize PDI using oxygen or hydrogen peroxide |
| Glucosidase I and II | *MOGS*; *GANAB* and *PRKCSH* | Trim glucose residues from the N-glycan |
| UGGT1/2 | *UGGT1*, *UGGT2* | UDP-glucose:glycoprotein glucosyltransferase; folding sensor that reglucosylates non-native glycoproteins |
| ER mannosidase I, EDEM1–3 | *MAN1B1*, *EDEM1–3* | Mannose trimming that marks terminally misfolded glycoproteins |
| OS-9, XTP3-B | *OS9*, *ERLEC1* | Mannose-recognition lectins that deliver substrates to the HRD1 complex |
| SEL1L–HRD1 | *SEL1L*, *SYVN1* | Core ERAD ubiquitin ligase complex and retrotranslocation channel component |
| Other ERAD E3s | gp78 (*AMFR*), MARCH6, TRC8, RNF5 | Substrate-specific ligases |
| Derlins, HERP | *DERL1–3*, *HERPUD1* | Retrotranslocation partners |
| p97/VCP, UFD1–NPL4 | *VCP*, *UFD1*, *NPLOC4* | AAA+ ATPase that extracts ubiquitinated substrates from the membrane |
| NGLY1 | *NGLY1* | Cytosolic peptide:N-glycanase |
| UPR sensors | IRE1α (*ERN1*), PERK (*EIF2AK3*), ATF6 | Detect folding stress and initiate signaling |
| ER-phagy receptors | FAM134B, SEC62, RTN3L, CCPG1, ATL3, TEX264 | Link ER fragments to autophagosomes |

### The ER Folding Environment

#### Oxidizing Redox Poise

The ER lumen is more oxidizing than the cytosol, with a lower glutathione:glutathione disulfide (GSH:GSSG) ratio, which favors disulfide bond formation. Published estimates place the ER glutathione redox potential at approximately −170 to −185 mV, compared with approximately −320 to −300 mV in the cytosol. Values depend on the measurement method, so treat them as approximate.

- **Oxidation:** ERO1α and ERO1β oxidize PDI using molecular oxygen and produce hydrogen peroxide. PRDX4 uses hydrogen peroxide to oxidize PDI, which limits oxidative damage.
- **Isomerization:** PDI and its relatives reshuffle incorrect disulfides.
- **Reduction:** ERdj5 and other reductases can break disulfides to unfold substrates before retrotranslocation.

#### Calcium and Nucleotides

- ER lumenal free Ca²⁺ is in the hundreds of micromolar, about three orders of magnitude above cytosolic Ca²⁺. Calnexin, calreticulin, and BiP depend on or are modulated by this Ca²⁺ pool.
- Depleting ER Ca²⁺, for example with the SERCA inhibitor thapsigargin, impairs chaperone function and induces the UPR.
- ATP is imported into the lumen and fuels BiP, GRP94, and other ATPases.

#### The BiP Chaperone Cycle

BiP is an Hsp70 with an N-terminal nucleotide-binding domain (NBD) and a C-terminal substrate-binding domain (SBD).

1. **Substrate delivery:** A J-protein binds an exposed hydrophobic stretch and recruits BiP-ATP. BiP-ATP has a low affinity and fast exchange rate for substrates.
2. **Hydrolysis:** The J-domain stimulates ATP hydrolysis, which converts BiP to the ADP-bound state with high substrate affinity and slow exchange.
3. **Nucleotide exchange:** SIL1 or GRP170 releases ADP, ATP rebinds, and the substrate is released to attempt folding.
4. **Outcome:** Substrates that fold escape BiP binding. Those that remain exposed rebind, which provides a retention mechanism.

BiP also seals the Sec61 channel on the lumenal side at rest and binds the lumenal domains of the UPR sensors. These roles link chaperone availability to signaling.

### Glycan-Based Quality Control: The Calnexin/Calreticulin Cycle

Newly transferred $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$ glycans act as a **time-resolved folding code**. Glucose and mannose residues are trimmed and re-added in a way that tracks the folding state of the attached protein.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="820" height="520" font-family="Arial, Helvetica, sans-serif">
<rect width="820" height="520" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Calnexin/Calreticulin Glycoprotein Folding Cycle (svg_diagram)</text>
<rect x="30" y="60" width="180" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="120" y="79" text-anchor="middle" font-size="12" fill="#111111">1. OST transfers</text>
<text x="120" y="95" text-anchor="middle" font-size="12" fill="#111111">Glc3Man9GlcNAc2</text>
<text x="120" y="111" text-anchor="middle" font-size="12" fill="#111111">to Asn in N-X-S/T</text>
<rect x="250" y="60" width="180" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="340" y="79" text-anchor="middle" font-size="12" fill="#111111">2. Glucosidase I and II</text>
<text x="340" y="95" text-anchor="middle" font-size="12" fill="#111111">remove two glucoses,</text>
<text x="340" y="111" text-anchor="middle" font-size="12" fill="#111111">giving Glc1Man9GlcNAc2</text>
<rect x="470" y="60" width="180" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="560" y="79" text-anchor="middle" font-size="12" fill="#111111">3. CNX or CRT binds</text>
<text x="560" y="95" text-anchor="middle" font-size="12" fill="#111111">Glc1 glycan; ERp57 aids</text>
<text x="560" y="111" text-anchor="middle" font-size="12" fill="#111111">disulfide formation</text>
<rect x="470" y="190" width="180" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="560" y="209" text-anchor="middle" font-size="12" fill="#111111">4. Glucosidase II removes</text>
<text x="560" y="225" text-anchor="middle" font-size="12" fill="#111111">last glucose; substrate</text>
<text x="560" y="241" text-anchor="middle" font-size="12" fill="#111111">released from CNX/CRT</text>
<polygon points="290,170 370,220 290,270 210,220" fill="#fff3b0" stroke="#8a7400" stroke-width="2" />
<text x="290" y="224" text-anchor="middle" font-size="13" fill="#111111">Native?</text>
<rect x="20" y="190" width="160" height="60" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="100" y="209" text-anchor="middle" font-size="12" fill="#111111">UGGT senses non-native</text>
<text x="100" y="225" text-anchor="middle" font-size="12" fill="#111111">state and re-adds</text>
<text x="100" y="241" text-anchor="middle" font-size="12" fill="#111111">one glucose</text>
<rect x="230" y="330" width="180" height="50" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="320" y="351" text-anchor="middle" font-size="12" fill="#111111">Native: packaged into</text>
<text x="320" y="367" text-anchor="middle" font-size="12" fill="#111111">COPII vesicles for exit</text>
<rect x="20" y="330" width="170" height="60" fill="#f8c9c9" stroke="#b71c1c" stroke-width="2" />
<text x="105" y="349" text-anchor="middle" font-size="12" fill="#111111">ER ManI and EDEM trim</text>
<text x="105" y="365" text-anchor="middle" font-size="12" fill="#111111">mannose (Man8 to Man5)</text>
<text x="105" y="381" text-anchor="middle" font-size="12" fill="#111111">after repeated cycles</text>
<rect x="20" y="430" width="390" height="55" fill="#f8c9c9" stroke="#b71c1c" stroke-width="2" />
<text x="215" y="453" text-anchor="middle" font-size="12" fill="#111111">OS-9 and XTP3-B bind trimmed glycans; SEL1L-HRD1</text>
<text x="215" y="470" text-anchor="middle" font-size="12" fill="#111111">retrotranslocation and ERAD</text>
<line x1="210" y1="90" x2="248" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="90" x2="468" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="610" y1="120" x2="610" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="220" x2="372" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="270" x2="290" y2="328" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="300" y="302" font-size="11" fill="#111111">Yes</text>
<line x1="210" y1="220" x2="182" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="186" y="210" font-size="11" fill="#111111">No</text>
<path d="M100,190 L100,150 L520,150 L520,122" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="300" y="143" text-anchor="middle" font-size="11" fill="#111111">re-enter cycle</text>
<line x1="100" y1="250" x2="100" y2="328" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="108" y="294" font-size="11" fill="#111111">persistent failure</text>
<line x1="105" y1="390" x2="105" y2="428" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />

<text x="470" y="310" font-size="13" font-weight="bold" fill="`#111111`">Key enzymes and lectins</text>

<text x="470" y="332" font-size="12" fill="`#111111`">OST: oligosaccharyltransferase</text>

<text x="470" y="350" font-size="12" fill="`#111111`">GlcI and GlcII: glucosidases I and II</text>

<text x="470" y="368" font-size="12" fill="`#111111`">UGGT: UDP-glucose:glycoprotein glucosyltransferase</text>

<text x="470" y="386" font-size="12" fill="`#111111`">ER ManI and EDEM: mannose trimming</text>

<text x="470" y="404" font-size="12" fill="`#111111`">CNX and CRT: lectin chaperones</text>

</svg>

#### Step-by-Step Description

1. **Glycan transfer.** The OST attaches $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$ to the nascent chain as the sequon emerges into the lumen.
2. **Glucose trimming.** Glucosidase I removes the outermost α1,2-linked glucose, and glucosidase II removes the second α1,3-linked glucose. This yields the monoglucosylated glycan $\text{Glc}_1\text{Man}_9\text{GlcNAc}_2$.
3. **Lectin binding.** Calnexin (membrane-bound) and calreticulin (soluble) bind the monoglucosylated glycan through their lectin domains. Each has an extended **P-domain** arm that recruits **ERp57**, which catalyzes disulfide formation and isomerization on the bound glycoprotein.
4. **Release.** Glucosidase II removes the final glucose, which lowers affinity for the lectins and releases the substrate.
5. **Folding sensor.** If the protein is native, it proceeds to export. If it has exposed hydrophobic patches or a molten-globule-like state near a glycan, **UGGT** adds a glucose back to the high-mannose glycan, and the substrate rebinds calnexin or calreticulin.
6. **Mannose timer.** Each round also exposes the glycan to slow mannose trimming by ER mannosidase I and EDEM proteins. Glycans trimmed to roughly $\text{Man}_7$ through $\text{Man}_5$ are poor UGGT substrates and display an exposed α1,6-linked mannose that is recognized by the MRH-domain lectins **OS-9** and **XTP3-B**. These lectins pass the substrate to the SEL1L–HRD1 ERAD complex.

**Key Points**

- UGGT is the single "decision-making" enzyme. It selectively recognizes non-native conformations, whereas calnexin and calreticulin recognize glycans, not protein folding states.
- Cycle duration is bounded by mannose trimming, so the system acts as a molecular timer that eventually commits a persistent folding failure to degradation.
- The glycan code requires N-glycosylation. Non-glycosylated proteins rely on BiP, PDI, and other lectin-independent mechanisms.

#### Quantitative Model of the Folding Timer

A simplified model treats each cycle round as a trial. In each round a substrate folds with probability $p$. If it does not fold, it is committed to degradation by mannose trimming with probability $q$, and otherwise it is reglucosylated and tries again. A round therefore ends the cycle with probability $r = p + (1-p)q$, and:

$$P_{\text{native}} = \frac{p}{r}, \qquad P_{\text{ERAD}} = \frac{(1-p)q}{r}, \qquad \langle n \rangle = \frac{1}{r}$$

**Example**

```python
def cnx_cycle(p_fold, q_trim):
    """First-step analysis of a calnexin/calreticulin cycle with a mannose-trimming timer."""
    r = p_fold + (1 - p_fold) * q_trim   # probability that a round ends the cycle
    p_native = p_fold / r
    p_erad = (1 - p_fold) * q_trim / r
    mean_rounds = 1 / r
    return p_native, p_erad, mean_rounds

cases = [(0.20, 0.00), (0.20, 0.10), (0.05, 0.10), (0.50, 0.10), (0.05, 0.30)]
print(" p_fold  q_trim | P(native)  P(ERAD)  mean rounds")
for p, q in cases:
    n, e, m = cnx_cycle(p, q)
    print(f"{p:7.2f} {q:7.2f} | {n:9.4f} {e:8.4f} {m:12.3f}")
```

**Output**



```
 p_fold  q_trim | P(native)  P(ERAD)  mean rounds
   0.20    0.00 |    1.0000   0.0000        5.000
   0.20    0.10 |    0.7143   0.2857        3.571
   0.05    0.10 |    0.3448   0.6552        6.897
   0.50    0.10 |    0.9091   0.0909        1.818
   0.05    0.30 |    0.1493   0.8507        2.985
```

The results follow from the formulas, and they illustrate three points. Without a timer ($q=0$), every substrate eventually folds, so the system never retires a defective protein. A slow-folding substrate ($p=0.05$) is mostly degraded even with a modest timer. A faster timer ($q=0.30$) increases degradation but shortens the time available for folding. The model is a conceptual toy with illustrative parameters. Real rates vary by substrate, and rounds are not identical in duration.

### Glycan-Independent Retention and Folding Control

- **Hydrophobic exposure:** BiP, GRP94, and J-proteins bind exposed hydrophobic segments, so a protein that has not buried its hydrophobic core is retained.
- **Thiol-mediated retention:** Proteins with unpaired cysteines can be retained by thiol-disulfide exchange with PDI-family members. ERp44 retains unassembled immunoglobulin M subunits and adiponectin, and retrieves Ero1α, through mixed disulfides.
- **Assembly control of multisubunit complexes:** Unassembled subunits display retention features until partners bind.
  - Immunoglobulin heavy chains are retained by BiP binding to the CH1 domain until a light chain displaces it.
  - T-cell receptor subunits with charged transmembrane residues are retained until the complex assembles.
  - The MHC class I peptide-loading complex (tapasin, TAP, ERp57, calreticulin) retains class I heavy chains until they bind peptide.
- **Retention motifs:** Arginine-based (RXR) motifs and dilysine (KKXX) motifs in cytosolic tails can retain or retrieve unassembled membrane proteins. Their masking in assembled complexes permits export.

### Export Selection and Post-ER Retrieval

Quality control continues at the ER exit.

- **COPII selection:** Folded cargo is packaged into **COPII** vesicles (coated with the Sar1–Sec23/24–Sec13/31 complex), either through direct binding to Sec24 or through cargo receptors.
- **Cargo receptors:** ERGIC-53 (LMAN1) and its partner MCFD2 are mannose-binding lectins that export selected glycoproteins such as coagulation factors V and VIII. Mutations in either cause combined deficiency of factors V and VIII.
- **Retrieval:** Soluble ER residents that escape to the Golgi carry a C-terminal **KDEL** motif and are recognized by the KDEL receptor in the more acidic Golgi. They return to the ER in **COPI** vesicles. Membrane proteins with KKXX motifs are retrieved through direct COPI binding.

### ER-Associated Degradation (ERAD)

**ERAD** is the pathway that identifies terminally misfolded proteins, moves them across or out of the ER membrane (**retrotranslocation**, also called dislocation), ubiquitinates them, extracts them with the p97 ATPase, and delivers them to the cytosolic proteasome.

```mermaid
flowchart TD
    A["Misfolded or unassembled substrate in ER"] --> B{"Recognition"}
    B -->|"Glycan signal"| C["ER ManI and EDEM trim glycan to Man7-5; OS-9 or XTP3-B binds"]
    B -->|"Exposed hydrophobic region"| D["BiP and J-proteins keep substrate soluble and deliver it"]
    B -->|"Lesion in transmembrane domain"| E["Membrane E3 ligase recognizes substrate within bilayer"]
    C --> F["SEL1L adaptor delivers substrate to HRD1 complex"]
    D --> F
    E --> G["Retrotranslocation through ligase-associated channel"]
    F --> G
    G --> H["Disulfides reduced by ERdj5 if needed"]
    H --> I["Polyubiquitination by E2 UBE2J1 or UBE2G2 with E3; K48-linked chains"]
    I --> J["p97 with UFD1-NPL4 extracts substrate using ATP"]
    J --> K["NGLY1 removes N-glycans; deubiquitinases trim chains"]
    K --> L["26S proteasome degrades substrate"]
```

#### ERAD Classes by Lesion Location

| Class | Lesion location | Representative yeast ligase | Representative mammalian ligases |
| --- | --- | --- | --- |
| ERAD-L | Lumenal domain | Hrd1–Hrd3 | SEL1L–HRD1 |
| ERAD-M | Within the transmembrane domain | Hrd1 | HRD1, gp78, others |
| ERAD-C | Cytosolic domain | Doa10 | MARCH6 (TEB4), RNF5, others |

#### Recognition

- **Glycans:** OS-9 and XTP3-B (Yos9 in yeast) bind trimmed N-glycans and connect to SEL1L (Hrd3 in yeast).
- **Protein features:** BiP and cochaperones bind exposed hydrophobic regions and deliver them to the SEL1L–HRD1 machinery. Substrates that lack glycans are therefore also degraded.
- **Kinetic proofreading effect:** Because trimming is slow, substrates with transient folding delays are usually given time to fold before degradation. This tradeoff is not absolute, and the degree of delay differs by substrate.

#### Retrotranslocation

- Cryo-EM structures of the yeast Hrd1–Hrd3 complex, and of larger complexes that include Der1, Usa1, and Yos9, reveal an aqueous path across the membrane. Local membrane thinning and a lateral gate formed by Hrd1 and Der1 have been described. Evidence for the exact translocation path in mammalian cells is less complete, and other channel candidates and mechanisms have been proposed for some substrates.
- Disulfide-bonded substrates may need reduction before passing through the channel, which ERdj5 can perform.
- Membrane-spanning substrates are extracted from the bilayer directly, with the ligase complex and p97 acting at the membrane.

#### Ubiquitination, Extraction, and Degradation

1. **Ubiquitination:** The E2 enzymes UBE2J1 and UBE2G2 (Ubc6 and Ubc7 in yeast) work with ER membrane E3 ligases. UBE2G2 builds K48-linked polyubiquitin chains that target substrates to the proteasome.
2. **Extraction:** **p97/VCP** (Cdc48 in yeast) is a hexameric AAA+ ATPase. With its cofactors UFD1 and NPL4 it binds ubiquitin chains and uses ATP hydrolysis to pull the substrate out.
3. **Deglycosylation:** The cytosolic enzyme NGLY1 removes N-glycans from many substrates. Loss of NGLY1 causes a congenital disorder of deglycosylation.
4. **Proteasomal degradation:** The 26S proteasome unfolds and degrades the substrate. Blocking the proteasome causes substrates to accumulate as ubiquitinated, often glycosylated species.

#### Viral and Toxin Exploitation

- Human cytomegalovirus proteins US2 and US11 redirect newly made MHC class I heavy chains into ERAD, which reduces antigen presentation.
- Toxins such as cholera toxin and ricin exploit retrotranslocation components to reach the cytosol.

#### Regulation of ERAD Capacity

ERAD components such as EDEM1, HERP, SEL1L, and HRD1 are transcriptional targets of the UPR, so degradative capacity scales with folding load.

### ER-Phagy and ER-to-Lysosome-Associated Degradation

Some substrates cannot be extracted through ERAD, for example large polymers or aggregates. These are handled by autophagic routes.

- **ER-phagy:** Receptors such as **FAM134B (RETREG1)**, **SEC62**, **RTN3L**, **CCPG1**, **ATL3**, and **TEX264** bind LC3/GABARAP proteins through LC3-interacting regions (LIRs) and recruit autophagic membranes to ER fragments. Different receptors are used under different conditions, including nutrient deprivation and recovery from ER stress.
- **ER-to-lysosome-associated degradation (ERLAD):** Lysosomal degradation of ER cargo has been described for specific misfolded substrates. For example, polymers of the α1-antitrypsin Z variant and procollagen assemblies are delivered to lysosomes with the involvement of calnexin and FAM134B.
- **Division of labor:** [Inference] Soluble monomeric misfolded proteins are generally handled by ERAD, whereas large aggregates are more often handled by ER-phagy or ERLAD, although the boundary is not sharp and varies by substrate and cell type.

### The Unfolded Protein Response (UPR)

The UPR is a signaling network that detects an imbalance between folding demand and capacity and responds by:

1. Reducing the protein folding load, through translational attenuation and mRNA decay.
2. Increasing folding capacity, through chaperone, folding-enzyme, and ERAD gene induction.
3. Expanding the ER membrane and secretory capacity.
4. Initiating apoptosis if homeostasis cannot be restored.

```mermaid
flowchart TD
    S["Unfolded protein load exceeds folding capacity"] --> T["BiP engaged by substrates; sensors released or directly bound by unfolded proteins"]
    T --> I1["IRE1alpha oligomerizes; trans-autophosphorylation; RNase activated"]
    T --> P1["PERK dimerizes; autophosphorylation"]
    T --> A1["ATF6 exits ER via COPII to Golgi"]
    I1 --> I2["XBP1 mRNA spliced, 26-nt intron removed, frameshift"]
    I2 --> I3["XBP1s activates chaperone, ERAD, and lipid synthesis genes"]
    I1 --> I4["RIDD and JNK signaling under chronic activation"]
    P1 --> P2["eIF2alpha phosphorylated at Ser51"]
    P2 --> P3["Global translation reduced; ATF4 translation increased"]
    P3 --> P4["ATF4 induces amino acid metabolism, CHOP, and GADD34"]
    A1 --> A2["S1P and S2P cleave ATF6; cytosolic bZIP fragment released"]
    A2 --> A3["ATF6f activates BiP, GRP94, XBP1, and ERAD genes"]
    I3 --> R{"Homeostasis restored?"}
    P4 --> R
    A3 --> R
    R -->|"Yes"| X["Adaptation: sensors deactivate"]
    R -->|"No, sustained stress"| Y["Terminal UPR: CHOP, BIM, inflammatory signaling, apoptosis"]
```

#### Sensor Comparison

| Feature | IRE1α | PERK | ATF6 |
| --- | --- | --- | --- |
| Type | Type I transmembrane kinase/endoribonuclease | Type I transmembrane kinase | Type II transmembrane transcription factor precursor |
| Activation | Oligomerization and trans-autophosphorylation | Dimerization and trans-autophosphorylation | Trafficking to Golgi, proteolysis |
| Immediate output | Unconventional splicing of *XBP1* mRNA (26-nt intron in mammals; *HAC1* in yeast) | Phosphorylation of eIF2α at Ser51 | Cleavage by S1P and S2P releases ~50 kDa bZIP fragment |
| Transcription factor | XBP1s | ATF4, then CHOP | ATF6 cytosolic fragment (ATF6f) |
| Typical targets | ERAD genes (e.g., *EDEM1*, *HERPUD1*), chaperones (ERdj4), lipid synthesis | Amino acid transport and synthesis, *DDIT3* (CHOP), *PPP1R15A* (GADD34) | *HSPA5* (BiP), *HSP90B1* (GRP94), *CALR*, *XBP1* |
| Other outputs | RIDD (regulated IRE1-dependent decay); JNK signaling | Global translation attenuation | ERSE-driven chaperone induction |
| Present in yeast | Yes (the only arm) | No | No |

#### Sensing Models

- **Chaperone titration model:** BiP binds the lumenal domains of IRE1, PERK, and ATF6 under non-stress conditions. Competition from unfolded substrates reduces sensor occupancy and permits activation. In a simplified binding model, the fraction of sensor bound by BiP is:

$$\theta = \frac{[\text{BiP}]_{free}}{K_d + [\text{BiP}]_{free}}$$

**Example (illustrative values):** with $K_d = 1\ \mu M$ and free BiP of $4\ \mu M$, $\theta = 4/5 = 0.8$. If stress lowers free BiP to $0.25\ \mu M$, $\theta = 0.25/1.25 = 0.2$, so most sensors are released.

- **Direct binding model:** The lumenal domain of yeast Ire1 has a groove that can bind unfolded peptides directly, which promotes oligomerization. The relative importance of direct binding versus BiP release for mammalian sensors has been debated.
- **Lipid bilayer stress:** IRE1 and PERK can also respond to membrane lipid saturation through their transmembrane regions, independently of unfolded protein accumulation.

#### The IRE1 Arm in Detail

- Activated IRE1 cleaves *XBP1* mRNA at two sites. In mammalian cells the exons are joined by the ligase RtcB, which shifts the reading frame and produces the transcription factor **XBP1s**. In yeast the equivalent substrate is *HAC1* mRNA, joined by Trl1.
- XBP1s upregulates ERAD components, chaperones, and phospholipid synthesis, which expands the ER.
- IRE1 can also cleave many ER-localized mRNAs and microRNAs (**RIDD**), which reduces the incoming load. Under chronic activation, IRE1 signals through TRAF2 and ASK1 to JNK.
- XBP1 is required for plasma cell differentiation, which links the UPR to physiological antibody secretion.

#### The PERK Arm in Detail

- Phosphorylated eIF2α reduces formation of the ternary complex (eIF2·GTP·Met-tRNAi) by inhibiting the guanine nucleotide exchange factor eIF2B. This lowers global translation and thereby reduces the load on the ER.
- Selected mRNAs with upstream open reading frames, notably *ATF4*, are translated more efficiently. ATF4 induces amino acid metabolism genes, *DDIT3* (CHOP), and *PPP1R15A* (GADD34).
- GADD34 recruits protein phosphatase 1 to dephosphorylate eIF2α, forming a negative feedback loop that restores translation. The constitutive phosphatase subunit CReP (*PPP1R15B*) maintains basal levels.
- Because eIF2α is a convergence point for several stress kinases, this output is part of the broader integrated stress response, and not specific to ER stress.

#### The ATF6 Arm in Detail

- Under stress, BiP release exposes Golgi localization signals on ATF6. The protein exits the ER in COPII vesicles.
- In the Golgi, **site-1 protease (S1P)** and **site-2 protease (S2P)** sequentially cleave ATF6. The released cytosolic fragment enters the nucleus and binds ER stress response elements (ERSE) in target promoters.
- ATF6α is the major isoform in most cells, and its targets include BiP, GRP94, calreticulin, and XBP1 itself.

#### Adaptive versus Terminal Outputs

- **Adaptive phase:** Acute stress favors transient signaling that resolves as folding capacity rises.
- **Terminal phase:** Sustained, unresolved stress is associated with continued PERK–ATF4–CHOP signaling, prolonged IRE1 activity (RIDD and JNK), induction of pro-apoptotic BCL-2 family members such as BIM, and altered translation recovery that can increase proteotoxic stress. The balance between adaptive and terminal signals varies by cell type, and the exact thresholds are not well defined.

### Quantitative Model of Misfolded Protein Fate

Treat unfolded or misfolded protein $U$ as being generated at rate $k_{mis}F$ (where $F$ is the folding flux) and removed by three first-order routes: refolding ($k_{ref}$), ERAD ($k_{erad}$), and aggregation ($k_{agg}$):

$$\frac{dU}{dt} = k_{mis}F - (k_{ref} + k_{erad} + k_{agg})U$$

At steady state:

$$U_{ss} = \frac{k_{mis}F}{k_{ref}+k_{erad}+k_{agg}}, \qquad f_i = \frac{k_i}{k_{ref}+k_{erad}+k_{agg}}$$

**Example (illustrative values):** Let $k_{ref}=0.02\ \text{min}^{-1}$, $k_{erad}=0.03\ \text{min}^{-1}$, and $k_{agg}=0.005\ \text{min}^{-1}$. The sum is $0.055\ \text{min}^{-1}$. The fate fractions are $f_{erad}=0.545$, $f_{ref}=0.364$, and $f_{agg}=0.091$. The half-life of the misfolded pool is $\ln 2/0.055 \approx 12.6$ min.

If the folding flux $F$ rises with no change in rate constants, $U_{ss}$ rises proportionally, which is the quantitative basis for UPR induction under high secretory load. The UPR raises $k_{ref}$ and $k_{erad}$ by inducing chaperones and ERAD components, and lowers $F$ by reducing translation. Together these effects reduce $U_{ss}$.

### Experimental Methods

| Method | What it tests | Typical readout |
| --- | --- | --- |
| Cycloheximide chase | Substrate half-life after translation is blocked | Western blot time course of protein decay |
| Pulse-chase with radiolabeled amino acids | Folding, maturation, and degradation kinetics | Immunoprecipitation and autoradiography |
| Endo H and PNGase F digestion | ER versus post-ER localization | Endo H cleaves high-mannose and hybrid glycans. Golgi-processed complex glycans resist Endo H, whereas PNGase F removes nearly all N-glycans |
| Proteasome inhibition (MG132, bortezomib) | Proteasome dependence of degradation | Stabilization of ubiquitinated species |
| Lysosome inhibition (bafilomycin A1) | Autophagic or lysosomal contribution | Substrate accumulation |
| p97 inhibition (CB-5083) | Dependence on extraction | Accumulation of ubiquitinated substrates |
| Co-immunoprecipitation | Interaction with CNX, CRT, BiP, OS-9, SEL1L | Complex composition |
| Glycan-trimming inhibitors | Role of glucose or mannose trimming | Altered substrate stability and lectin binding |
| *XBP1* splicing RT-PCR | IRE1 activity | Spliced and unspliced products differ by 26 nucleotides |
| Phospho-eIF2α immunoblot | PERK pathway activity | Phospho-specific antibody signal |
| ATF6 cleavage assay | ATF6 pathway activity | Appearance of ~50 kDa fragment |
| Target gene qPCR | UPR output | *HSPA5*, *DDIT3*, *HERPUD1*, *EDEM1* transcripts |
| Reporter assays | Pathway activation in cells | ERSE or UPRE luciferase, XBP1-fluorescent reporters |
| ER-phagy reporters | ER turnover by autophagy | Tandem mCherry-GFP-tagged ER proteins, lysosomal delivery |

### Chemical Modulators

| Compound | Primary target | Effect |
| --- | --- | --- |
| Tunicamycin | DPAGT1 (first step of N-glycan precursor synthesis) | Blocks N-glycosylation; induces UPR |
| Thapsigargin | SERCA pump | Depletes ER Ca²⁺; induces UPR |
| Dithiothreitol (DTT) | Reduces disulfides | Impairs oxidative folding; induces UPR |
| Brefeldin A | Arf GEFs | Collapses Golgi into ER; induces UPR |
| Castanospermine, deoxynojirimycin | Glucosidases I and II | Blocks glucose trimming; prevents calnexin binding |
| Kifunensine | Class I α-mannosidases | Blocks mannose trimming; stabilizes many ERAD-L substrates |
| 4μ8C | IRE1 RNase | Blocks XBP1 splicing and RIDD |
| GSK2606414, GSK2656157 | PERK kinase | Blocks eIF2α phosphorylation by PERK |
| ISRIB | eIF2B | Reverses effects of eIF2α phosphorylation |
| Salubrinal | eIF2α phosphatase complexes | Prolongs eIF2α phosphorylation |
| Ceapin-A7 | ATF6 trafficking | Blocks ATF6 activation |
| PF-429242, AEBSF | S1P | Blocks ATF6 cleavage |
| 4-phenylbutyrate, TUDCA | Chemical chaperones (mechanism not fully defined) | Reduce UPR in some models |
| CFTR correctors (lumacaftor, tezacaftor, elexacaftor) | Pharmacological chaperones for CFTR | Stabilize folding intermediates and increase export |

### Disease Relevance

| Disease or condition | Defect | ERQC link |
| --- | --- | --- |
| Cystic fibrosis (ΔF508) | Deletion of Phe508 in CFTR | NBD1 misfolds and domain assembly is impaired; the majority of mutant protein is retained and degraded. Correctors partially restore export |
| α1-antitrypsin deficiency (Z variant) | Glu342Lys | Polymerization in the ER causes liver toxicity through accumulation and loss of function in the lung |
| Retinitis pigmentosa (P23H rhodopsin) | Misfolded rhodopsin | ER retention and ERAD, with UPR activation in photoreceptors |
| Mutant INS-gene-induced diabetes of youth (e.g., Akita C96Y) | Proinsulin misfolding | β-cell ER stress and dysfunction |
| Wolcott–Rallison syndrome | *EIF2AK3* (PERK) mutations | Neonatal diabetes and skeletal dysplasia from impaired UPR signaling |
| Congenital disorders of glycosylation | Mutations in *MOGS*, *MAN1B1*, *NGLY1* and related genes | Disrupted glycan processing or deglycosylation |
| Polycystic liver disease | Mutations in *PRKCSH* (glucosidase II β subunit) and *SEC63* | Defects in glycoprotein processing and ER function |
| Marinesco–Sjögren syndrome | *SIL1* mutations | Loss of BiP nucleotide exchange |
| Combined deficiency of factors V and VIII | *LMAN1* or *MCFD2* mutations | Impaired export of selected glycoproteins |
| Multiple myeloma | High immunoglobulin load | Sensitivity to proteasome inhibitors (e.g., bortezomib) because ERAD is saturated |
| Neurodegeneration (e.g., prion disease models) | Chronic UPR activation | PERK–eIF2α pathway activation contributes to toxicity in model systems; modulators such as ISRIB are under investigation |

Therapeutic strategies include pharmacological chaperones, UPR pathway modulators, p97 inhibitors, and proteasome inhibitors. Clinical applicability and safety vary, and many approaches remain experimental.

### Yeast versus Mammalian ERQC

| Feature | *Saccharomyces cerevisiae* | Mammals |
| --- | --- | --- |
| UPR arms | Ire1 only (Hac1 mRNA splicing) | IRE1, PERK, ATF6 |
| UGGT-based reglucosylation | Absent | Present (UGGT1/2) |
| Mannose trimming | Htm1/Mnl1 | ER ManI, EDEM1–3 |
| Mannose-recognition lectin | Yos9 | OS-9, XTP3-B |
| Main ERAD ligases | Hrd1, Doa10 | HRD1, gp78, MARCH6, RNF5, others |
| E2 enzymes | Ubc7, Ubc6 | UBE2G2, UBE2J1 |
| Extraction ATPase | Cdc48 | p97/VCP |

Because budding yeast lacks UGGT, the full calnexin/calreticulin cycle with reglucosylation is a feature of other eukaryotes.

**Key Points**

- ERQC is a multilayer system. Chaperones and folding enzymes assist folding, the glycan code and UGGT sense folding state, retention and export control restrict exit, and ERAD, ER-phagy, and ERLAD dispose of failed proteins.
- The calnexin/calreticulin cycle couples glucose trimming and reglucosylation to folding state and uses mannose trimming as a timer that triggers disposal.
- ERAD proceeds through recognition, retrotranslocation, ubiquitination, p97-mediated extraction, deglycosylation, and proteasomal degradation, and is classified as ERAD-L, ERAD-M, or ERAD-C by lesion location.
- The UPR has three sensors (IRE1α, PERK, ATF6) that increase folding capacity, reduce load, and, if stress is unresolved, signal toward apoptosis.
- Defects in ERQC contribute to protein-misfolding diseases, including cystic fibrosis and α1-antitrypsin deficiency, and conditions caused by impaired UPR signaling.
- Fate depends on competing rates, so quantitative models of folding, retention, and degradation help explain substrate-specific behavior.

**Conclusion**

ER quality control protects the secretory pathway by ensuring that only properly folded and assembled proteins are exported and that failures are retired. Its components, including lectin chaperones, folding sensors, ubiquitin ligases, autophagy receptors, and UPR sensors, work as an integrated network that balances folding capacity with demand. Understanding this network explains how cells sustain high secretory output, why many missense mutations cause loss of function, and how modulating ERQC can have therapeutic potential.

**Related Topics**

- BiP structure, Hsp70 cycle, and J-protein cochaperones
- N-linked glycosylation and the OST complex
- UGGT structure and folding-sensor mechanism
- SEL1L–HRD1 structure and retrotranslocation channel models
- p97/VCP structure and cofactors
- Ubiquitin chain types and the proteasome
- IRE1 RNase mechanism, XBP1 splicing, and RIDD
- Integrated stress response and eIF2B regulation
- ER-phagy receptors and selective autophagy
- ER calcium homeostasis and SERCA
- Cystic fibrosis therapeutics and pharmacological chaperones
- Cargo receptors and COPII export selection
- Ribosome-associated and pre-emptive quality control at the translocon