## Abscisic Acid

Abscisic acid (ABA) is a 15-carbon sesquiterpenoid plant hormone. It coordinates responses to water deficit, salinity, and cold, and it controls seed dormancy and maturation, stomatal aperture, and the balance between growth and stress tolerance. It acts mainly through a core signaling pathway of PYR/PYL/RCAR receptors, type 2C protein phosphatases (PP2Cs), and SnRK2 kinases.

**Key Points**

- ABA is a sesquiterpenoid ($\mathrm{C_{15}H_{20}O_4}$) with one chiral center at C-1'. The natural, biologically active form is (+)-S-ABA.
- In plants, ABA is made through the indirect pathway: carotenoid cleavage in the plastid yields xanthoxin, which is converted to ABA in the cytosol. The rate-limiting step is catalyzed by 9-*cis*-epoxycarotenoid dioxygenase (NCED).
- Catabolism is mainly by CYP707A (ABA 8'-hydroxylase) to phaseic acid (PA), and by conjugation to ABA glucosyl ester (ABA-GE).
- The core signaling module is a double-negative regulatory pathway. ABA binds PYR/PYL/RCAR receptors, which inhibit clade A PP2Cs, which releases SnRK2 kinases from repression so they can phosphorylate targets.
- Targets include the ion channel SLAC1 in guard cells and ABF/AREB transcription factors that regulate stress-responsive genes.
- ABA antagonizes gibberellins in seed dormancy and germination, and its action is integrated with ethylene, auxin, cytokinin, and jasmonate signaling.

### Discovery and History

- **1960s:** Several groups studied growth inhibitors that accumulate in dormant buds, abscising cotton fruits, and sycamore leaves. They were called dormin and abscisin II.
- **1965 to 1967:** The compounds were shown to be identical and the structure was determined. The name abscisic acid was adopted, although later work showed that ABA does not directly cause leaf abscission in most species. Ethylene is the dominant abscission signal.
- **1980s to 1990s:** ABA-deficient and ABA-insensitive mutants (*aba*, *abi*) were isolated in *Arabidopsis* and maize, and the biosynthetic genes were cloned. The maize *viviparous14* gene was found to encode NCED.
- **2009:** The PYR/PYL/RCAR receptor family was identified, completing the core signaling pathway (PYR1 was found in a chemical genetics screen with the synthetic agonist pyrabactin).

### Chemical Structure

| Feature | Description |
| --- | --- |
| Skeleton | Cyclohexenone ring with a side chain bearing a conjugated diene and a terminal carboxyl group |
| Chirality | One asymmetric carbon (C-1'). (+)-S-ABA is the natural form. (-)-R-ABA occurs rarely and is largely inactive at most receptors, though it has some activity in specific responses. |
| Double bond geometry | The natural active form has a 2-*cis*, 4-*trans* side chain. The 2-*trans* isomer is inactive and can form by light-driven isomerization. |
| Acidity | The carboxylic acid has a pKa of about 4.7, so ABA exists mostly as the anion (ABA$^-$) at cytosolic pH and the protonated form (ABAH) in acidic compartments such as the apoplast |

The pH distribution of ABA matters physiologically. The neutral ABAH form diffuses across membranes, and the charged ABA$^-$ form is trapped in alkaline compartments. This is called the anion-trap mechanism. A stress-induced rise in apoplastic pH shifts ABA out of the apoplast and into cells, which concentrates it near guard cells.

### Biosynthesis

The indirect pathway begins with C40 carotenoids and takes place in plastids and the cytosol.

**Stage 1: Plastid (carotenoid precursors and cleavage)**

1. Zeaxanthin is converted to antheraxanthin and then to all-*trans*-violaxanthin by zeaxanthin epoxidase (ZEP, encoded by *ABA1* in *Arabidopsis*).
2. Neoxanthin synthase (NSY/ABA4) converts all-*trans*-violaxanthin to all-*trans*-neoxanthin. Isomerization yields 9-*cis*-violaxanthin and 9-*cis*-neoxanthin.
3. NCED (a nonheme iron dioxygenase) cleaves 9-*cis*-violaxanthin or 9-*cis*-neoxanthin to produce the C15 compound xanthoxin and a C25 byproduct. This is the main regulated, rate-limiting step.

**Stage 2: Cytosol (conversion to ABA)**

4. Xanthoxin is exported to the cytosol and oxidized by a short-chain dehydrogenase/reductase (SDR1, encoded by *ABA2*) to abscisic aldehyde.
5. Abscisic aldehyde oxidase (AAO3) oxidizes it to ABA. AAO3 requires a molybdenum cofactor (MoCo) that is sulfurated by the MoCo sulfurase (ABA3). Mutants in MoCo biosynthesis are therefore ABA-deficient.

```mermaid
flowchart TD
    subgraph Plastid
        ZEA["Zeaxanthin"] -->|"ZEP (ABA1)"| VIO["all-trans-violaxanthin"]
        VIO -->|"NSY (ABA4) + isomerization"| CIS["9-cis-violaxanthin / 9-cis-neoxanthin"]
        CIS -->|"NCED (rate-limiting)"| XAN["Xanthoxin (C15)"]
    end
    subgraph Cytosol
        XAN -->|"SDR1 (ABA2)"| ALD["Abscisic aldehyde"]
        ALD -->|"AAO3 + MoCo (ABA3)"| ABA["ABA"]
        ABA -->|"CYP707A (8'-hydroxylase)"| PA["Phaseic acid (PA) → DPA"]
        ABA -->|"UGT71B6, UGT71C5"| GE["ABA-glucosyl ester (ABA-GE)"]
        GE -->|"BG1 / BG2 (β-glucosidases)"| ABA
    end
```

**Gene families and regulation**

- *Arabidopsis* has five *NCED* genes involved in ABA synthesis (*NCED2*, *NCED3*, *NCED5*, *NCED6*, *NCED9*). *NCED3* is strongly induced by drought and is the main stress-responsive member.
- *NCED* transcription rises rapidly with dehydration, and mRNA and protein levels are both regulated. ABA also stimulates its own synthesis through positive feedback.
- ABA synthesis occurs in vascular tissue (phloem companion cells and xylem parenchyma cells) as well as in guard cells. Roots sense soil drying, but much of the stress-induced ABA is made in leaves.

### Catabolism and Conjugation

| Pathway | Enzyme | Product | Outcome |
| --- | --- | --- | --- |
| 8'-Hydroxylation | CYP707A (four genes in *Arabidopsis*) | 8'-hydroxy-ABA, which cyclizes spontaneously to phaseic acid (PA) | Main inactivation route. PA has weak activity in some assays. |
| Further reduction | PA reductase | Dihydrophaseic acid (DPA) | Inactive |
| 7'- and 9'-hydroxylation | Minor P450 pathways | 7'-OH-ABA, 9'-OH-ABA | Minor routes |
| Glucosylation | UDP-glucosyltransferases (UGT71B6, UGT71C5) | ABA-glucosyl ester (ABA-GE) | Inactive storage and transport form. Hydrolysis by β-glucosidases (BG1 in the ER, BG2 in vacuoles) can release free ABA. |

*CYP707A* genes are induced by ABA itself (negative feedback) and by rehydration, which helps return ABA to baseline after stress. Cellular ABA concentration at any time reflects the balance between synthesis, catabolism, conjugation and release from conjugates, and transport.

### Transport

ABA moves between cells and between organs, which allows it to act as a long-distance signal.

- **Passive diffusion:** ABAH diffuses across membranes in acidic compartments.
- **Carrier-mediated:**
  - ABCG25 (ATP-binding cassette) exports ABA from cells that make it.
  - ABCG40 imports ABA into guard cells.
  - ABCG30 and ABCG31 import ABA into seeds and the endosperm and embryo.
  - DTX50 is a MATE-family exporter.
  - NPF4.6 (NRT1/PTR FAMILY, also AIT1) is an importer.
- **Long-distance:** ABA travels in the xylem and phloem. Xylem sap pH rises under drought, which promotes ABA retention in the xylem stream and delivery to leaves. In seeds, ABA is partly maternal in origin and moves into the embryo.

Which transporters dominate varies by tissue and species, and the full network is still being worked out.

### Perception and Core Signal Transduction

**Core components**

| Component | Family | Examples (*Arabidopsis*) | Role |
| --- | --- | --- | --- |
| Receptors | PYR/PYL/RCAR (START-domain proteins) | PYR1, PYL1 to PYL13 (14 members) | Bind ABA and inhibit PP2Cs |
| Negative regulators | Clade A PP2Cs | ABI1, ABI2, HAB1, HAB2, AHG1, AHG3 (PP2CA) | Dephosphorylate SnRK2s and targets |
| Positive regulators | Subclass III SnRK2s | SnRK2.2, SnRK2.3, SnRK2.6 (OST1) | Phosphorylate targets |
| Targets | Channels, transcription factors, enzymes | SLAC1, KAT1, ABF/AREB (bZIP), RBOHF | Execute the response |

**Mechanism**

1. At low ABA, PP2Cs are active. They bind to and dephosphorylate SnRK2 kinases, which keeps them off. PP2Cs also dephosphorylate SnRK2 targets.
2. ABA binds a pocket in a PYR/PYL/RCAR receptor. A gate loop and a latch loop then close over the ligand, creating a surface that binds the PP2C active site.
3. The receptor–ABA complex inhibits PP2C activity. The PP2C's tryptophan inserts into the ABA pocket, forming a water-mediated hydrogen bond with the ligand.
4. Free SnRK2s autophosphorylate on their activation loop and become active.
5. Active SnRK2s phosphorylate downstream targets: ion channels in guard cells, bZIP transcription factors (ABF/AREB/ABI5) that drive gene expression, and other enzymes.

(This arrangement is a double-negative regulatory switch. ABA inhibits an inhibitor, so the net effect of ABA is to activate SnRK2 signaling.)

Receptors vary in how they interact. Monomeric receptors (e.g., PYL4, PYL5, PYL6) bind PP2Cs even at low ABA levels, while dimeric receptors (e.g., PYR1, PYL1, PYL2) must dissociate into monomers first. Different receptor classes therefore have different sensitivity ranges, which broadens the dynamic range of ABA perception.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" role="img" aria-labelledby="aba-svg-title">
<title id="aba-svg-title">ABA Core Signaling Switch (svg_diagram)</title>
<rect width="780" height="460" fill="#ffffff" />
<text x="390" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">ABA Core Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="355" height="390" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="197" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low ABA: pathway OFF</text>
<rect x="105" y="105" width="185" height="42" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="197" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PP2C (active)</text>
<line x1="197" y1="149" x2="197" y2="186" stroke="#c0392b" stroke-width="3" />
<line x1="177" y1="190" x2="217" y2="190" stroke="#c0392b" stroke-width="3" />
<text x="245" y="173" font-family="Arial, sans-serif" font-size="12" fill="#222222">inhibits</text>
<rect x="105" y="200" width="185" height="42" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="197" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SnRK2 (inactive)</text>
<text x="197" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">targets not phosphorylated</text>
<text x="197" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">(SLAC1, ABF/AREB unphosphorylated)</text>
<text x="197" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">Stomata open; no ABA gene response</text>
<rect x="395" y="50" width="365" height="390" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="577" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">High ABA: pathway ON</text>
<circle cx="440" cy="118" r="20" fill="#8ad18a" stroke="#2d7a2d" />
<text x="440" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">ABA</text>
<text x="475" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="490" y="98" width="125" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="552" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">PYR/PYL/RCAR</text>
<line x1="552" y1="140" x2="552" y2="178" stroke="#c0392b" stroke-width="3" />
<line x1="532" y1="182" x2="572" y2="182" stroke="#c0392b" stroke-width="3" />
<text x="600" y="165" font-family="Arial, sans-serif" font-size="12" fill="#222222">inhibits</text>
<rect x="465" y="190" width="175" height="40" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="552" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PP2C (inhibited)</text>
<line x1="552" y1="232" x2="552" y2="256" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<text x="610" y="248" font-family="Arial, sans-serif" font-size="12" fill="#222222">released</text>
<rect x="465" y="258" width="175" height="40" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="552" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SnRK2 (active)</text>
<line x1="552" y1="300" x2="552" y2="324" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<text x="552" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">phosphorylates SLAC1, ABF/AREB, RBOHF</text>
<text x="577" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Stomata close; stress genes ON</text>
</svg>

**Other signaling components**

- **Calcium-dependent kinases (CPKs) and calcineurin B-like interacting kinases (CIPKs):** Phosphorylate SLAC1 and ABA-responsive transcription factors in parallel to SnRK2s.
- **Second messengers:** ABA elevates cytosolic $\mathrm{Ca^{2+}}$, reactive oxygen species (ROS) from NADPH oxidases (RBOHD and RBOHF), nitric oxide, phosphatidic acid, and cytosolic pH changes.
- **Transcriptional control:** ABF/AREB bZIP factors bind ABA-responsive elements (ABREs, with core sequence PyACGTGG/TC) in target promoters. Other regulators include ABI3 (B3 domain) and ABI4 (AP2 domain) in seeds, and MYB/MYC and NAC factors in stress responses.
- **Receptor-independent PP2C regulation:** Additional levels of control include PP2C degradation through the ubiquitin–proteasome system and the RING-type E3 ligases that act on receptors and PP2Cs.
- **Other ABA binding proteins:** GTG1/GTG2 (G-protein coupled receptor-type) and a chloroplast protein (CHLH/ABAR) have been proposed as ABA receptors. Their roles are debated, and the PYR/PYL/RCAR system is the best established.

### Physiological Roles

**Stomatal regulation**

Guard cell closure is the best-characterized ABA response.

1. ABA, from both root-derived and local synthesis and release from conjugates, reaches guard cells.
2. SnRK2.6/OST1 (and CPKs) phosphorylate and activate the anion channel SLAC1 and related channels (ALMT12/QUAC1).
3. Anion efflux depolarizes the plasma membrane. $\mathrm{K^+}$ outward channels (GORK) open, and inward $\mathrm{K^+}$ channels (KAT1) are inhibited by SnRK2 phosphorylation.
4. Solute loss lowers guard cell turgor, which closes the stomatal pore.
5. Long-term, ABA also inhibits stomatal opening and reduces stomatal development under some conditions.

**Water balance and osmotic adjustment**

- ABA induces accumulation of compatible solutes (proline, sugars), late embryogenesis abundant (LEA) proteins, dehydrins, and aquaporin regulators.
- In roots, ABA modulates hydraulic conductivity, root architecture (it inhibits lateral root emergence but supports primary root growth at low water potential), and hydrotropism.

**Seed development, dormancy, and germination**

- ABA accumulates during mid to late seed maturation. It induces storage protein and lipid accumulation, desiccation tolerance, and dormancy.
- ABA-deficient or -insensitive mutants can show precocious germination within the fruit (vivipary, e.g., maize *vp14*).
- Dormancy release depends on the shift in the ABA:GA balance. Germination requires a decline in ABA, through *CYP707A* induction, and an increase in GA activity.
- ABI3, ABI4, and ABI5 regulate seed-specific genes and maintain the post-germination arrest checkpoint.

**Growth inhibition and development**

- At high concentrations, ABA inhibits shoot growth, though low endogenous ABA can maintain root growth under water stress.
- ABA contributes to bud dormancy in woody perennials, along with temperature and photoperiod signals.
- ABA influences leaf senescence, flowering time, and fruit ripening in some species. In non-climacteric fruits such as strawberry and grape, ABA is a key ripening regulator.

**Abiotic stress tolerance**

- **Drought:** Stomatal closure and gene expression changes reduce water loss.
- **Salinity:** ABA signaling interacts with ion homeostasis pathways such as SOS signaling.
- **Cold and freezing:** ABA contributes to cold acclimation through both CBF-dependent and independent routes.
- **Heat and osmotic stress:** ABA signaling interacts with heat shock responses.

**Biotic stress**

ABA has complex and context-dependent roles. It can promote susceptibility to some pathogens by antagonizing salicylic acid and jasmonate/ethylene defense pathways. It can also promote defense, for example by regulating stomatal closure to limit bacterial entry and callose deposition.

### Hormone Crosstalk

| Hormone | Interaction with ABA |
| --- | --- |
| Gibberellins | Antagonistic in seed dormancy, germination, and growth. ABA promotes dormancy and GA promotes germination. ABA signaling can stabilize DELLA proteins and GA signaling can lower ABA levels. |
| Ethylene | Mutually inhibitory in many seed and root responses. ABA-insensitive and ethylene-response mutants overlap genetically (e.g., *abi1* and *ein2* interactions). Ethylene is the main trigger of abscission. |
| Auxin | Both interact in root growth. ABI3 is needed for auxin-driven lateral root effects, and ABA modulates auxin transport in some contexts. |
| Cytokinin | Often antagonistic in stomatal behavior and stress responses. |
| Jasmonate | Cooperative in some stress responses. PYL and JAZ proteins interact with MYC2 transcription factors, giving a shared node. |
| Brassinosteroids | BR signaling kinase BIN2 phosphorylates and activates SnRK2s, and BR signaling can inhibit ABA responses at the level of ABI1/ABI2. |
| Strigolactones | Strigolactones can enhance ABA sensitivity and drought tolerance, and interactions are species-dependent. |

### Evolution

- ABA is found in land plants, algae, fungi, bacteria, and animals. Some pathogenic fungi (e.g., *Botrytis cinerea*) make ABA by a direct pathway from farnesyl diphosphate, bypassing the carotenoid route.
- Core signaling components (PYL receptors, PP2Cs, and SnRK2s) are present in bryophytes such as *Physcomitrium patens*. They regulate desiccation tolerance in these plants.
- The stomatal closure response to ABA was either acquired along the lineage leading to seed plants or earlier, depending on which species are examined. In ferns and lycophytes, ABA-induced stomatal closure is debated and reported as variable among species.
- The evolution of the full receptor family from a smaller set of ancestors, and the recruitment of ABA signaling to seed dormancy, are active research areas.

### Genetic and Mutant Analysis

| Mutant | Gene / lesion | Class | Typical phenotype |
| --- | --- | --- | --- |
| *aba1* | ZEP | ABA-deficient | Wilty, reduced seed dormancy |
| *aba2* | SDR1 | ABA-deficient | Wilty, reduced dormancy, rescued by ABA |
| *aba3* | MoCo sulfurase | ABA-deficient | Wilty, additional MoCo-dependent enzyme defects |
| *nced3* (*Arabidopsis*), *vp14* (maize) | NCED | ABA-deficient | Reduced stress ABA, vivipary in maize |
| *abi1-1*, *abi2-1* | PP2C, dominant gain-of-function mutations that prevent receptor-mediated inhibition | ABA-insensitive | Wilty, reduced dormancy, not rescued by ABA |
| *pyr1 pyl1 pyl2 pyl4* (quadruple) | Receptor loss | ABA-insensitive | Strong insensitivity in seeds and seedlings |
| *snrk2.2/2.3/2.6* (triple) | Kinases | ABA-insensitive | Strongly insensitive |
| *abi3*, *abi4*, *abi5* | Transcription factors | Seed-specific insensitivity | Reduced dormancy and altered seed gene expression |
| *era1* (enhanced response to ABA) | Farnesyltransferase β-subunit | ABA-hypersensitive | Enhanced stomatal closure, increased drought tolerance |
| *cyp707a1/a2* | ABA catabolism | ABA over-accumulating | Hyperdormant seeds, enhanced drought tolerance |

ABA-deficient mutants are rescued by exogenous ABA, whereas ABA-insensitive mutants are not. Phenotype severity varies by allele, background, and conditions.

### Experimental Methods

**Quantification**

- LC-MS/MS with isotope-labeled internal standards (such as $\mathrm{d_6}$-ABA) is the current standard.
- Immunoassays (ELISA) were widely used earlier and can be affected by cross-reactivity with conjugates or other compounds.
- Genetically encoded FRET sensors (e.g., ABACUS and ABAleon) allow ABA to be measured in living cells and tissues in real time.

**Functional assays**

- Seed germination and post-germination growth on ABA-containing medium.
- Stomatal aperture bioassays (epidermal peels, thermal imaging, and gas exchange with an infrared gas analyzer).
- Detached leaf water loss assays.
- Electrophysiology (patch-clamp) on guard cell protoplasts or *Xenopus* oocyte expression of SLAC1 with OST1 kinases.
- Yeast two-hybrid and in vitro phosphatase assays for receptor–PP2C interaction.
- Protoplast transient expression using ABRE promoter–reporter constructs.

**Chemical tools**

| Tool | Type | Use |
| --- | --- | --- |
| Pyrabactin | Selective agonist (activates PYR1 and PYL1) | Receptor identification |
| Quinabactin | Agonist (preferentially acts on dimeric receptors) | Drought tolerance research |
| Fluridone | Biosynthesis inhibitor (inhibits phytoene desaturase and so carotenoid synthesis) | Induces ABA deficiency |
| Tungstate | Inhibits MoCo-dependent AAO3 | Reduces ABA production |
| Abscinazole-E3M and other CYP707A inhibitors | Catabolism inhibitors | Raises endogenous ABA |

Other agonists and antagonists continue to be developed.

### Dose–Response and Modeling

Cellular response to ABA can be described conceptually by a Hill-type function:

$$R = R_{max}\frac{[\mathrm{ABA}]^{n}}{K_{0.5}^{n}+[\mathrm{ABA}]^{n}}$$

Here $R$ is a response such as stomatal closure, $K_{0.5}$ is the half-maximal concentration, and $n$ is a cooperativity coefficient. Different tissues and responses have different sensitivities.

Steady-state ABA concentration can be approximated by balancing production against first-order loss:

$$\frac{d[\mathrm{ABA}]}{dt} = v_{syn} + v_{release} - (k_{cat} + k_{conj})[\mathrm{ABA}]$$



$$[\mathrm{ABA}]_{ss} = \frac{v_{syn}+v_{release}}{k_{cat}+k_{conj}}$$

The anion trap can be estimated using the Henderson–Hasselbalch relationship. For a weak acid:

$$\frac{[\mathrm{ABA^-}]}{[\mathrm{ABAH}]} = 10^{\,pH - pK_a}$$

**Example: Anion Trap Calculation**

The code uses illustrative pH values (not measured data) and a pKa of 4.7.

```python
pKa = 4.7
compartments = {
    "acidic apoplast (pH 5.5)":   5.5,
    "drought-stressed apoplast (pH 7.0)": 7.0,
    "cytosol (pH 7.5)":           7.5,
}

for name, pH in compartments.items():
    ratio = 10 ** (pH - pKa)               # [ABA-]/[ABAH]
    frac_neutral = 1 / (1 + ratio)          # fraction as membrane-permeant ABAH
    print(f"{name:<38} neutral fraction = {frac_neutral:6.3%}")
```

**Output**



```
acidic apoplast (pH 5.5)               neutral fraction = 13.64%
drought-stressed apoplast (pH 7.0)     neutral fraction =  0.50%
cytosol (pH 7.5)                       neutral fraction =  0.16%
```

Because the neutral form moves across membranes freely, ABA is retained in compartments where little is in that form. This explains why a stress-induced increase in apoplastic pH lowers diffusion out of cells and raises ABA delivery to guard cells. Real compartment pH values and transporter activities vary between tissues and conditions.

### Agricultural and Biotechnological Applications

- **Drought tolerance:** Engineering ABA perception (for example, overexpressing receptors or using receptor variants with altered sensitivity), reducing PP2C activity, or enhancing ABA synthesis can reduce water loss. A trade-off is reduced growth and yield under non-stress conditions, so conditional or stress-inducible promoters are often used.
- **Synthetic agonists:** Compounds such as quinabactin are being tested as sprays that induce drought responses. Engineered receptors responding to agrochemicals (for example, mandipropamid) have been used as proof of concept for chemically controlled stress responses.
- **Seed technology:** Control of dormancy and pre-harvest sprouting in cereals, where low dormancy causes sprouting in the ear (e.g., wheat varieties with reduced ABA sensitivity are prone to this).
- **Fruit and horticulture:** Exogenous ABA is applied to promote color development in grapes and to regulate ripening, and it can be used to improve transplant stress tolerance.
- **Fermentation and synthesis:** Commercial ABA is produced by fermentation of *Botrytis cinerea* and related fungi, or by chemical synthesis.
- **Partial rootzone drying and regulated deficit irrigation:** Irrigation strategies that exploit root-to-shoot ABA signaling to reduce stomatal conductance and save water, with agronomic results that vary among crops.

### Common Misconceptions

- **"ABA causes leaf abscission."** The name derives from early observations, but ethylene is the main abscission trigger. ABA mainly influences it indirectly.
- **"ABA is only a stress hormone."** ABA also regulates seed development, dormancy, and basal growth and water-use processes.
- **"ABA is only a growth inhibitor."** Depending on tissue and concentration, ABA can maintain root growth under water deficit, and ABA-deficient plants are often smaller.
- **"ABA is made only in roots."** Leaves and vascular tissue are major synthesis sites in drought. Roots contribute but do not exclusively produce the signal.
- **"The receptor activates the kinase directly."** The receptor binds and inhibits PP2C, which releases SnRK2. The control is double-negative.
- **"ABA-insensitive means ABA-deficient."** Deficient mutants are rescued by ABA, and insensitive mutants are not.

**Conclusion**

Abscisic acid is a sesquiterpenoid hormone whose concentration is set by NCED-controlled synthesis, CYP707A-dependent catabolism, conjugation and release, and transport. Perception through PYR/PYL/RCAR receptors, PP2Cs, and SnRK2 kinases translates ABA level into guard cell closure, transcriptional reprogramming, seed dormancy, and growth adjustments. Crosstalk with gibberellin, ethylene, auxin, brassinosteroid, jasmonate, and cytokinin signaling lets plants weigh growth against survival.

**Related Topics**

- Stomatal guard cell signaling and ion channels (SLAC1, KAT1, GORK)
- Seed dormancy and the ABA:GA balance
- PP2C and SnRK2 phosphorylation networks
- Carotenoid biosynthesis and apocarotenoid signaling
- Drought, salinity, and cold stress responses in plants
- Hormone crosstalk: ethylene, jasmonate, and salicylic acid
- Late embryogenesis abundant proteins and desiccation tolerance
- Chemical genetics and agrochemical control of ABA receptors
- Evolution of land-plant stress signaling
- Fruit ripening: climacteric vs. non-climacteric regulation