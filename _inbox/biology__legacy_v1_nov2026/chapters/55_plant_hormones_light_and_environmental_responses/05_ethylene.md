## Ethylene

Ethylene ($\mathrm{C_2H_4}$) is the simplest plant hormone, a gaseous unsaturated hydrocarbon that acts at nanomolar concentrations. It controls fruit ripening, senescence, abscission, seedling morphogenesis, flooding and stress responses, and defense. Its signaling pathway runs from ER-membrane receptors through the kinase CTR1 and the membrane protein EIN2 to the EIN3/EIL1 transcription factors, and the receptors are inhibited by ethylene binding.

**Key Points**

- Ethylene is made from methionine in a short pathway: S-adenosylmethionine (SAM) $\rightarrow$ 1-aminocyclopropane-1-carboxylic acid (ACC) $\rightarrow$ ethylene. The enzymes are ACC synthase (ACS) and ACC oxidase (ACO). ACS is generally the main rate-limiting step.
- The Yang cycle (methionine cycle) recycles the methylthio group, so ethylene production can be high without depleting methionine.
- Ethylene receptors (ETR1, ERS1, ETR2, ERS2, EIN4 in *Arabidopsis*) are copper-dependent, ER-localized, and function as negative regulators. Ethylene binding inactivates them.
- Without ethylene, active receptors activate the Raf-like kinase CTR1. CTR1 phosphorylates EIN2 and keeps it inactive, and the F-box proteins EBF1/EBF2 degrade EIN3/EIL1.
- With ethylene, CTR1 is inactivated, the EIN2 C-terminal end (CEND) is released and moves to the nucleus, EIN3/EIL1 accumulate, and ethylene-response genes (including ERFs) are transcribed.
- Climacteric fruits (tomato, apple, banana) show autocatalytic ethylene production at ripening. Non-climacteric fruits (grape, strawberry, citrus) do not.
- Because diffusion in water is about four orders of magnitude slower than in air, ethylene accumulates in submerged or waterlogged tissue and becomes a flooding signal.
- Applications include 1-methylcyclopropene (1-MCP) and ethylene scavengers for postharvest storage, ethephon for ripening and defoliation, and ACC deaminase-producing bacteria for stress mitigation.

### Discovery and History

- **1864:** Leaks of illuminating (coal) gas were observed to cause premature leaf drop and growth abnormalities in street trees.
- **1901:** Dimitry Neljubow identified ethylene as the active component of illuminating gas by its effect on etiolated pea seedlings, which showed what is now called the triple response.
- **1910s to 1930s:** Ethylene was shown to be produced by ripening fruit and by plant tissues generally (Gane, 1934, provided chemical evidence), and the "one rotten apple" effect was explained by volatile ethylene.
- **1959:** Gas chromatography enabled sensitive, quantitative ethylene measurement. Burg and Thimann's work in this period established ethylene as a plant hormone.
- **1960s to 1979:** Methionine was identified as the precursor. Adams and Yang (1979) identified ACC as the intermediate and described the methionine cycle.
- **1990s:** Arabidopsis mutant screens based on the triple response identified *etr1*, *ctr1*, *ein2*, *ein3*, and others, and ACS and ACO genes were cloned.
- **2000s to 2010s:** The nuclear signaling steps were resolved: EIN2 cleavage and nuclear translocation, EIN3 stabilization, and the translational control of EBF1/EBF2 mRNAs.

### Chemical and Physical Properties

| Property | Value or description |
| --- | --- |
| Formula | $\mathrm{C_2H_4}$ (molar mass about 28.05 g/mol) |
| State | Colorless gas at physiological temperatures, lighter than air |
| Boiling point | About $-104\,^{\circ}\mathrm{C}$ |
| Solubility | Low in water, but diffuses easily through gas-filled intercellular spaces and across lipid membranes |
| Flammability | Flammable and explosive in air over a wide range, so storage and ripening rooms must manage gas concentration and ventilation |
| Active concentration | Many responses are detectable at about 0.01 to 1 $\mu\mathrm{L\,L^{-1}}$ (ppm), varying by species, tissue, and response |

Unit conversion at $25\,^{\circ}\mathrm{C}$ and 1 atm, taking the molar gas volume as about 24.45 L/mol:

$$\frac{n}{V}=\frac{1\ \mu\mathrm{L\,L^{-1}}}{24.45\ \mathrm{L\,mol^{-1}}}\approx 40.9\ \mathrm{nmol\,L^{-1}}$$

Ethylene production is usually reported in nL per gram fresh weight per hour (nL g$^{-1}$ h$^{-1}$) or nmol per gram per hour.

### Biosynthesis

**Pathway**

1. **Methionine to SAM:** SAM synthetase (SAMS) uses ATP to convert L-methionine to S-adenosyl-L-methionine.
2. **SAM to ACC:** ACC synthase (ACS), a pyridoxal phosphate (PLP)-dependent enzyme, converts SAM to ACC and 5'-methylthioadenosine (MTA). This is the main regulatory step.
3. **ACC to ethylene:** ACC oxidase (ACO), an Fe(II)-dependent oxygenase that uses ascorbate as a co-substrate and is activated by $\mathrm{CO_2}$, oxidizes ACC.

$$\mathrm{ACC + O_2 + ascorbate \rightarrow C_2H_4 + CO_2 + HCN + dehydroascorbate + 2H_2O}$$

Atoms C-3 and C-4 of methionine become ethylene. The cyanide ($\mathrm{HCN}$) produced is detoxified by $\beta$-cyanoalanine synthase, which keeps cyanide from accumulating even at high ethylene rates.

**The Yang cycle (methionine salvage)**

MTA from the ACS reaction is converted by a series of enzymes (MTA nucleosidase to 5-methylthioribose (MTR), then MTR kinase and further steps) to 2-keto-4-methylthiobutyrate (KMB), and then transaminated back to methionine. The sulfur (methylthio group) is recycled, so ethylene synthesis proceeds at a high rate without a matching methionine requirement.

```mermaid
flowchart TD
    MET["L-Methionine"] -->|"SAM synthetase (ATP)"| SAM["S-adenosylmethionine (SAM)"]
    SAM -->|"ACS (PLP-dependent, rate-limiting)"| ACC["ACC"]
    SAM -->|"ACS (by-product)"| MTA["5'-methylthioadenosine (MTA)"]
    ACC -->|"ACO (Fe2+, ascorbate, O2, CO2)"| ETH["Ethylene (C2H4)"]
    ACC -->|"ACO (by-products)"| BYP["CO2 + HCN"]
    ACC -->|"ACC N-malonyltransferase"| MACC["MACC (conjugate, largely inactive)"]
    MTA -->|"Yang cycle"| MTR["5-methylthioribose (MTR)"]
    MTR -->|"several steps"| KMB["KMB"]
    KMB -->|"transamination"| MET
    SAM -.->|"alternative use"| PA["Polyamines"]
```

**ACS gene family and regulation**

- *Arabidopsis* has 12 ACS-like genes, of which eight (ACS2, 4, 5, 6, 7, 8, 9, 11) encode active enzymes. ACS1 is reported to be inactive, ACS3 is a pseudogene, and ACS10 and ACS12 encode aminotransferase-like proteins. The octuple *acs* mutant produces very little ethylene.
- ACS isozymes act as homodimers or heterodimers and are grouped by C-terminal features:

| Type | C-terminal features | Examples (*Arabidopsis*) | Regulation |
| --- | --- | --- | --- |
| Type 1 | Sites for MAPK and CDPK phosphorylation | ACS2, ACS6 | Phosphorylation by MPK3/MPK6 stabilizes the protein, raising ethylene in response to pathogens and stress |
| Type 2 | CDPK site plus a motif recognized by ETO1/EOL1/EOL2 | ACS4, 5, 8, 9, 11 | Targeted for degradation through the CUL3–BTB ubiquitin ligase (ETO1 and EOLs), and stabilized by cytokinin and high brassinosteroid levels |
| Type 3 | No C-terminal regulatory extension | ACS7 | Regulated by XBAT32 (a RING-type E3 ligase) |

- ACS genes are transcriptionally induced by auxin, wounding, pathogen elicitors, ripening cues, flooding, and ethylene itself (positive feedback in climacteric ripening, negative feedback in many vegetative tissues).
- ACO is encoded by a small gene family. ACO activity is often high and ACS limiting in vegetative tissue, but in some tissues and at ripening, ACO transcription and activity can also limit production.

**ACC conjugation and transport**

- ACC is conjugated to malonyl-ACC (MACC) by ACC N-malonyltransferase, and other conjugates (such as $\gamma$-glutamyl-ACC and jasmonyl-ACC) exist. Malonylation is largely irreversible and lowers the free ACC pool.
- ACC is water-soluble and moves between cells and over long distances in the xylem. This allows ethylene to be produced in a tissue distinct from where ACC was made, for example in shoots in response to ACC from flooded roots. Amino acid transporters such as LHT1 contribute to ACC uptake.
- ACC can also have signaling roles that are independent of conversion to ethylene [Inference, based on emerging studies in *Arabidopsis*].

**Non-plant sources**

- Many bacteria and fungi make ethylene. Some, such as *Pseudomonas syringae* pv. *phaseolicola*, use an ethylene-forming enzyme (EFE) that acts on 2-oxoglutarate and arginine, and others use a methionine-derived route through 2-keto-4-methylthiobutyrate (KMBA).
- Abiotic sources include combustion, vehicle exhaust, and industrial emissions.

### Transport and Diffusion

Because ethylene is a gas, its movement is governed by Fick's law, in which the flux $J$ depends on the diffusion coefficient $D$ and the concentration gradient:

$$J=-D\frac{dC}{dx}$$

Diffusion in air is several orders of magnitude faster than in water. The practical consequences are:

- In well-aerated tissue, ethylene leaves quickly, and internal concentrations stay near the external level.
- In submerged organs, waterlogged soil, or tissues sealed by wax or compact cell layers, ethylene accumulates. This accumulation is itself a flooding signal.
- In dense storage environments, ethylene from ripe fruit accumulates and triggers ripening in neighboring produce.

### Perception and Signal Transduction

**Receptors**

*Arabidopsis* has five ethylene receptors that resemble bacterial two-component histidine kinases:

| Subfamily | Members | Features |
| --- | --- | --- |
| Subfamily I | ETR1, ERS1 | Three transmembrane helices, a functional histidine kinase domain (not essential for signaling) |
| Subfamily II | ETR2, ERS2, EIN4 | Four transmembrane helices, degenerate kinase domains with serine/threonine kinase activity, and a larger contribution to signaling than subfamily I |

- Receptors are located mainly in the ER membrane and form dimers that can cluster with each other and with CTR1.
- Each receptor binds ethylene through a copper(I) cofactor in its transmembrane domain (for ETR1, coordinated by Cys65 and His69). The copper is delivered by the P-type ATPase RAN1 (RESPONSIVE-TO-ANTAGONIST1). Silver ions can replace copper and block ethylene responses.
- Affinity is high. A dissociation constant near 2 nM (about 0.06 $\mu\mathrm{L\,L^{-1}}$ equivalent) was reported for ETR1, though values vary with the assay.
- RTE1 (REVERSION-TO-ETHYLENE SENSITIVITY1) is a membrane protein that promotes ETR1 signaling, and the ER-localized GR/RTE1 homologs have species-specific roles.
- Receptors are negative regulators. Loss of several receptors gives a constitutive ethylene response, and dominant mutations such as *etr1-1* (which abolish ethylene binding) give ethylene insensitivity.

**Signaling sequence**

*Without ethylene (pathway off)*

1. Receptors are active and associate with and activate CTR1 (CONSTITUTIVE TRIPLE RESPONSE1), a Raf-like Ser/Thr kinase at the ER membrane.
2. CTR1 phosphorylates the cytosolic C-terminal end of EIN2 (ETHYLENE INSENSITIVE2), an ER membrane protein with an N-terminal Nramp-like domain of unknown transport function. Phosphorylated EIN2 is inactive, and it is also turned over by the F-box proteins ETP1 and ETP2.
3. The SCF$^{\mathrm{EBF1/EBF2}}$ ubiquitin ligase continuously ubiquitinates the transcription factors EIN3 and EIL1, which the 26S proteasome degrades.

*With ethylene (pathway on)*

1. Ethylene binds the receptors, which then inactivate CTR1 (the exact mechanism of this step is still debated).
2. EIN2 is no longer phosphorylated. The C-terminal end (EIN2-CEND) is released by cleavage, though the protease is unidentified, and moves to the nucleus. ETP1/ETP2 levels fall, so EIN2 is also stabilized.
3. In the cytosol, EIN2-CEND also associates with the 3' untranslated regions of *EBF1* and *EBF2* mRNAs in processing bodies, which inhibits their translation. EIN5/XRN4, a 5' to 3' exoribonuclease, also contributes to EBF mRNA turnover in other contexts.
4. In the nucleus, EIN2-CEND promotes EIN3/EIL1 stabilization and, through interaction with the histone-binding protein ENAP1, supports histone acetylation that opens chromatin at target genes.
5. Stabilized EIN3/EIL1 bind target promoters and activate transcription, including the AP2/ERF transcription factor *ERF1* and many other ERFs. ERFs bind the GCC-box (core AGCCGCC) of target genes, producing a transcriptional cascade.

**Feedback**

- Ethylene induces transcription of *EBF2* and of several receptor genes (*ETR2*, *ERS1*, *ERS2*), which restores the repressed state when ethylene falls and resets sensitivity.
- Ethylene's effect on ACS and ACO genes varies by tissue, so feedback on production can be negative or positive.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" role="img" aria-labelledby="eth-svg-title">
<title id="eth-svg-title">Ethylene Signaling Switch (svg_diagram)</title>
<rect width="800" height="500" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Ethylene Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="370" height="430" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">No ethylene: pathway OFF</text>
<rect x="105" y="98" width="200" height="40" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="205" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Receptors (active)</text>
<line x1="205" y1="140" x2="205" y2="176" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="220" y="163" font-family="Arial, sans-serif" font-size="12" fill="#222222">activate</text>
<rect x="105" y="180" width="200" height="38" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="205" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">CTR1 (active)</text>
<line x1="205" y1="220" x2="205" y2="246" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="220" y="238" font-family="Arial, sans-serif" font-size="12" fill="#222222">phosphorylates</text>
<rect x="85" y="250" width="240" height="38" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="205" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">EIN2 (phosphorylated, inactive)</text>
<text x="205" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">EIN2 C-end remains at the ER</text>
<rect x="85" y="318" width="240" height="38" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="205" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCF(EBF1/EBF2) active</text>
<line x1="205" y1="358" x2="205" y2="382" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="220" y="374" font-family="Arial, sans-serif" font-size="12" fill="#222222">ubiquitinates</text>
<rect x="85" y="386" width="240" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="205" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">EIN3/EIL1 degraded</text>
<text x="205" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">Ethylene-response genes OFF</text>
<rect x="410" y="50" width="370" height="430" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="595" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Ethylene present: pathway ON</text>
<circle cx="458" cy="118" r="22" fill="#8ad18a" stroke="#2d7a2d" />
<text x="458" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">C2H4</text>
<text x="496" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="515" y="98" width="140" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="585" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Receptors (Cu)</text>
<line x1="585" y1="140" x2="585" y2="172" stroke="#c0392b" stroke-width="3" />
<line x1="565" y1="176" x2="605" y2="176" stroke="#c0392b" stroke-width="3" />
<text x="610" y="162" font-family="Arial, sans-serif" font-size="12" fill="#222222">inactivate</text>
<rect x="490" y="180" width="190" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="585" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">CTR1 (inactive)</text>
<line x1="585" y1="220" x2="585" y2="246" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="600" y="238" font-family="Arial, sans-serif" font-size="12" fill="#222222">EIN2 not phosphorylated</text>
<rect x="475" y="250" width="220" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="585" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">EIN2-CEND released</text>
<line x1="585" y1="290" x2="585" y2="314" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="600" y="306" font-family="Arial, sans-serif" font-size="12" fill="#222222">to nucleus</text>
<rect x="475" y="318" width="220" height="38" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="585" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">EIN3/EIL1 stabilized</text>
<line x1="585" y1="358" x2="585" y2="382" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="600" y="374" font-family="Arial, sans-serif" font-size="12" fill="#222222">activate genes</text>
<rect x="475" y="386" width="220" height="38" rx="8" fill="#8ad18a" stroke="#2d7a2d" />
<text x="585" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">ERF1 and target genes ON</text>
<text x="595" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Ripening, triple response, senescence</text>
</svg>

### The Triple Response

Etiolated (dark-grown) dicot seedlings exposed to ethylene show three coordinated changes:

1. **Inhibition of hypocotyl and root elongation:** Cortical microtubules reorient from transverse to longitudinal, and cell elongation slows.
2. **Radial swelling of the hypocotyl:** Cells expand laterally.
3. **Exaggerated apical hook:** Differential growth across the hook is enhanced. Ethylene induces genes such as *HOOKLESS1* (*HLS1*), and the effect is integrated with an auxin gradient.

This response is the basis of the classic genetic screen. Seedlings are grown in the dark with ethylene or ACC, and mutants are sorted by response:

| Mutant class | Seedling phenotype with ethylene or ACC | Examples |
| --- | --- | --- |
| Ethylene-insensitive | Fail to show the triple response | *etr1-1*, *ein2*, *ein3 eil1* |
| Constitutive response | Show the triple response without ethylene | *ctr1* |
| Ethylene overproducers | Show the triple response without added ACC, but this is lost with inhibitors of synthesis or perception | *eto1*, *eto2*, *eto3* (stabilized ACS5 or ACS9) |

The distinction matters. An overproducer's phenotype is suppressed by blocking ethylene synthesis or perception, whereas a constitutive signaling mutant's phenotype is not suppressed by blocking synthesis.

### Physiological Roles

**Fruit ripening**

- **Climacteric fruits** (tomato, apple, banana, avocado, mango, melon) show a rise in respiration and a burst of ethylene at ripening. Two systems are distinguished:
  - System 1 is basal, autoinhibitory ethylene production in unripe fruit and vegetative tissue.
  - System 2 is autocatalytic production during ripening, where ethylene induces further ACS and ACO expression. In tomato, SlACS2 and SlACS4 are associated with system 2.
- **Non-climacteric fruits** (grape, strawberry, citrus) ripen without a respiratory climacteric and low or non-autocatalytic ethylene. Abscisic acid is a major ripening regulator in some of them.
- Ripening changes driven by ethylene include chlorophyll loss, carotenoid (for example lycopene) accumulation, cell wall softening (polygalacturonase, pectate lyase, pectin methylesterase, expansins), starch-to-sugar conversion, and volatile aroma formation.
- Classical tomato mutants include *Never-ripe* (*Nr*, a dominant mutation in the ethylene receptor SlETR3), *ripening-inhibitor* (*rin*, MADS-box), *non-ripening* (*nor*, NAC), and *Colorless non-ripening* (*Cnr*, epigenetic regulation of an SPL gene). Interpretation of RIN's role has been revised, because the classical *rin* allele is a gain-of-function fusion and null alleles made by genome editing can still ripen in some conditions.

**Senescence and abscission**

- Ethylene accelerates leaf and petal senescence. EIN3 promotes expression of senescence-associated and chlorophyll catabolic genes. Cut flowers such as carnation and some orchids are highly ethylene-sensitive.
- In abscission zones, ethylene induces cell wall hydrolases (cellulases, polygalacturonases) that dissolve the separation layer. An auxin gradient from the organ normally delays this, and loss of auxin sensitivity or an increase in ethylene triggers shedding. Peptide signaling (IDA with the receptors HAESA and HAESA-LIKE2) also acts in *Arabidopsis* floral organ abscission.

**Seed germination and seedling growth**

- Ethylene promotes germination or breaks dormancy in many species (lettuce, peanut, several weeds), and it counteracts ABA-mediated inhibition in *Arabidopsis*. The *era3* (enhanced response to ABA) mutation is allelic to *ein2*.
- Ethylene affects root hair formation, lateral root development, and root growth, and its effect on root growth is dose-dependent. Part of the root response is mediated through auxin biosynthesis (for example the anthranilate synthase genes *WEI2* and *WEI7*) and auxin transport.

**Flooding and submergence**

- Ethylene accumulates in flooded organs and triggers adaptive responses: aerenchyma (gas-space tissue) formation by programmed cell death, adventitious root formation, hyponastic or epinastic leaf movements, and shoot elongation in some species.
- In deepwater rice, the ERF genes *SNORKEL1* and *SNORKEL2* promote internode elongation (a gibberellin-dependent response, an "escape" strategy). In other rice varieties, *SUB1A*, an ERF-VII gene, promotes a "quiescence" strategy that restrains elongation and conserves energy.
- ERF-VII transcription factors are central to low-oxygen signaling. Their stability depends on the N-degron pathway and oxygen, and ethylene pre-exposure can raise their levels and improve tolerance to later hypoxia.

**Sex determination and flowering**

- In cucurbits, ethylene promotes female flowers. In cucumber, genes such as *CsACS2* (M locus) and *CsACS1G* (F locus) influence sex expression, and in melon, ethylene-related genes repress stamen development.
- In pineapple and other bromeliads, ethylene (or ethephon) induces flowering. In many other species, effects on flowering are small or inhibitory.

**Defense and stress**

- Ethylene works with jasmonate in defense against necrotrophic pathogens through EIN3/EIL1, ERF1, and ORA59, which activate genes such as *PDF1.2*. It interacts with salicylic acid signaling in complex, often antagonistic ways.
- Pathogen-associated molecular patterns (for example flg22) trigger MAPK cascades (MPK3/MPK6) that phosphorylate ACS isoforms, raising ethylene.
- Ethylene participates in responses to wounding, ozone, salinity, heat, cold, and nutrient deficiency, often with ABA and ROS signaling. Whether it promotes or reduces tolerance depends on the species, tissue, and stress [Inference, as published results are mixed].

**Other responses**

- Epinasty (downward bending of leaves) in tomato and other species under flooding or high auxin.
- Thigmomorphogenesis (reduced elongation and thickened stems after mechanical stress).
- Inhibition of nodulation in many legumes and regulation of mycorrhizal colonization.
- Stimulation of germination of some parasitic plant seeds (for example *Striga*), which was historically exploited using ethylene injected into soil.

### Hormone Crosstalk

| Hormone | Interaction with ethylene |
| --- | --- |
| Auxin | Auxin induces ACS genes, so many auxin effects partly act through ethylene. Ethylene in turn regulates auxin biosynthesis, transport (PIN proteins), and response, especially in roots and the apical hook. |
| Cytokinin | Cytokinin stabilizes type 2 ACS proteins (ACS5, ACS9) by acting on the C-terminus and raises ethylene production. |
| Abscisic acid | Antagonistic in seed germination and some growth responses, but ethylene and ABA can act together in stress and stomatal behavior. |
| Gibberellin | Ethylene can reduce GA responses by stabilizing DELLA proteins and interacts with GA in the apical hook and in flooding-induced elongation. |
| Jasmonate | Synergistic in defense (EIN3/EIL1 with the JA-regulated MYC2 module) and in the apical hook. EIN3 and JAZ-controlled transcription factors interact. |
| Salicylic acid | Context-dependent, often antagonistic in defense signaling. |
| Brassinosteroids | High brassinosteroid levels increase ethylene production by stabilizing ACS proteins. Brassinosteroid and ethylene interactions in the hypocotyl depend on the light and developmental context. |
| Light (phytochromes) | Light and ethylene interact in the hook and hypocotyl through light signaling regulators such as PIFs and EIN3. |

### Evolution

- Ethylene signaling components are present in streptophyte algae and early land plants. Charophyte algae respond to ethylene, and their genomes encode ETR1-like receptors.
- Ethylene-binding proteins in cyanobacteria (for example *Synechocystis* Slr1212) are related to plant ethylene receptors, which suggests a bacterial origin for receptor domains, possibly through the plastid endosymbiont [Inference].
- Bryophytes such as *Physcomitrium patens* and the liverwort *Marchantia polymorpha* have receptors and CTR1 and EIN3-like proteins. Their ethylene responses and whether they use ACC as a precursor or as a signal are still being worked out, and results differ between species [Inference].
- Seed plants expanded the ACS and ACO gene families, enabling tissue-specific control of production.
- Microbial ethylene production (EFE and KMBA routes) evolved independently of the plant ACS/ACO pathway.

### Genetic and Mutant Analysis

| Mutant | Gene / lesion | Class | Phenotype |
| --- | --- | --- | --- |
| *etr1-1* | Dominant ETR1 mutation that prevents ethylene binding | Insensitive | No triple response, delayed senescence and ripening-related changes |
| *etr1 etr2 ein4* (loss-of-function combinations) | Receptors | Constitutive response | Severe dwarfing, constitutive ethylene response |
| *ctr1* | CTR1 loss of function | Constitutive response | Triple response in air, dwarf rosette |
| *ein2* | EIN2 loss of function | Insensitive | Strong ethylene insensitivity, ABA hypersensitive (*era3*) |
| *ein3 eil1* | Transcription factors | Insensitive | Strong insensitivity (single mutants are weaker due to redundancy) |
| *ebf1 ebf2* | F-box proteins | Constitutive response | Enhanced ethylene response, EIN3 accumulation |
| *eto1*, *eto2*, *eto3* | ACS regulation or ACS5/ACS9 C-terminus | Overproducer | Triple response in air that is suppressed by inhibitors of synthesis or perception |
| *Nr* (tomato) | SlETR3 | Insensitive | Fruit ripening is inhibited |
| *ran1* | Copper transporter (hypomorphic alleles) | Receptor function altered | Ethylene response alters in a manner consistent with copper-limited receptors |

Severity depends on the allele, genetic background, and growth conditions.

### Experimental Methods

**Measuring ethylene**

- **Gas chromatography with flame ionization detection (GC-FID)** of headspace gas from sealed vials or containers is the standard method. Tissues are incubated for a defined time, and results are expressed per gram fresh weight per hour.
- **Laser photoacoustic detection** reaches parts-per-trillion sensitivity and allows real-time and continuous measurement.
- **Electrochemical and chemiresistive sensors** are used for field and postharvest monitoring, with lower sensitivity and selectivity than laser-based methods.
- **ACC quantification:** ACC can be converted to ethylene chemically (the hypochlorite and bromine-based assay of Lizada and Yang) and measured by GC, or measured by LC-MS.

**Functional assays and reporters**

- The triple response assay on etiolated seedlings, often with ACC (commonly about 1 to 10 $\mu$M) or ethylene in sealed jars.
- Promoter reporters containing multiple EIN3 binding sites (such as EBS::GUS) report signaling output.
- EIN3-GFP and EIN2-CEND fusions track protein stability and nuclear localization.
- Yeast heterologous expression has been used for receptor binding assays, and ChIP-seq maps EIN3 targets.

**Pharmacological tools**

| Tool | Target | Use |
| --- | --- | --- |
| Aminoethoxyvinylglycine (AVG), aminooxyacetic acid (AOA) | ACS (PLP-dependent) | Inhibit ACC synthesis |
| Cobalt ions, $\alpha$-aminoisobutyric acid | ACO | Inhibit conversion of ACC to ethylene |
| Silver ions (silver nitrate, silver thiosulfate) | Replace copper in receptors | Block perception |
| 1-Methylcyclopropene (1-MCP) | Binds receptors (strongly and persistently) | Block perception, used in postharvest storage |
| Norbornadiene | Competitive receptor antagonist | Reversible perception block (experimental) |
| Ethephon (2-chloroethylphosphonic acid) | Releases ethylene as it decomposes at pH above about 4 | Applied ethylene source |
| ACC | Precursor converted by ACO | Induces ethylene responses |

### Quantitative Modeling

Internal ethylene concentration in an organ can be approximated by a mass balance between production $P$ (volume of gas per unit time) and diffusive loss through a conductance $g$ (volume of air-equivalent per unit time):

$$C_{int}=C_{ext}+\frac{P}{g}$$

With $P$ in nL h$^{-1}$ and $g$ in mL h$^{-1}$, concentration comes out in nL mL$^{-1}$, which equals $\mu\mathrm{L\,L^{-1}}$. When conductance falls (for example in water), internal concentration rises in proportion.

**Example: Ethylene Accumulation Under Reduced Gas Exchange**

The values below are illustrative and arbitrary (not measured data).

```python
P = 2.0           # production rate, nL/h
C_ext = 0.0       # ambient ethylene, ppm (uL/L)

scenarios = {
    "well-aerated tissue": 200.0,   # conductance g, mL/h
    "waterlogged soil":     20.0,
    "fully submerged":       0.2,
}

for name, g in scenarios.items():
    C_int = C_ext + P / g           # nL/mL = uL/L = ppm
    print(f"{name:<22} internal ethylene = {C_int:7.3f} ppm")
```

**Output**



```
well-aerated tissue    internal ethylene =   0.010 ppm
waterlogged soil       internal ethylene =   0.100 ppm
fully submerged        internal ethylene =  10.000 ppm
```

The pattern, in which restricted gas exchange raises internal ethylene by orders of magnitude, matches why submergence acts as an ethylene-mediated signal. Real tissues have gradients, changing production rates, and feedback, so this single-compartment model is a conceptual simplification.

### Agricultural and Commercial Applications

- **Postharvest management:**
  - Controlled atmosphere storage (low $\mathrm{O_2}$, elevated $\mathrm{CO_2}$) and low temperature reduce ethylene production and action. Elevated $\mathrm{CO_2}$ inhibits ACO.
  - Ethylene scavengers (potassium permanganate on inert carriers, activated carbon, palladium-doped zeolites, and photocatalytic oxidation) remove ethylene from storage rooms and packaging.
  - 1-MCP is applied to extend the storage and shelf life of apples, pears, avocados, bananas, and cut flowers, and the effect depends on species, cultivar, and treatment timing.
  - Silver thiosulfate protects cut flowers such as carnation.
- **Controlled ripening:** Bananas, avocados, mangoes, and tomatoes are ripened in rooms with controlled ethylene exposure, temperature, and humidity. Ethylene (or ethephon) is used to degreen citrus.
- **Ethephon applications:** Ripening and coloring of fruit, boll opening and defoliation in cotton, flowering induction in pineapple, latex stimulation in rubber trees (*Hevea brasiliensis*), fruit loosening for mechanical harvest (cherries, walnuts, olives), and lodging control in some cereals (usually with growth retardants).
- **Genetic strategies:** Suppressing *ACO* or *ACS* expression (for example antisense or genome editing) extended shelf life in tomato and melon. Receptor mutations such as *Nr* slow ripening.
- **Microbial ACC deaminase:** Plant growth-promoting bacteria with ACC deaminase hydrolyze ACC to $\alpha$-ketobutyrate and ammonia, lowering stress-induced ethylene in roots and improving growth under salt, flooding, or drought in many experiments. Field results vary.
- **Undesirable effects:** Ethylene in storage causes yellowing of green vegetables, russet spotting in lettuce, bitter compounds in carrots, and premature senescence of cut flowers. It is also used deliberately to suppress sprouting in stored potatoes.

### Common Misconceptions

- **"Ethylene is only a ripening hormone."** It also regulates germination, seedling growth, flooding responses, sex expression, senescence, and defense.
- **"The receptors activate the response when ethylene binds."** They are negative regulators. Ethylene binding switches them off, which releases the pathway from repression.
- **"CTR1 is positive in the pathway."** CTR1 is a negative regulator. Loss of CTR1 gives a constitutive response.
- **"Ethylene-insensitive and ethylene-deficient mutants are the same."** Insensitive mutants (*etr1-1*, *ein2*) do not respond to ethylene or ACC. Deficient plants (for example treated with AVG) respond when ethylene or ACC is supplied.
- **"All fruit ripening depends on ethylene."** Non-climacteric fruits ripen with little or no autocatalytic ethylene, and many ripening features in climacteric fruits also involve ethylene-independent regulation.
- **"1-MCP and ethephon do the same thing."** 1-MCP blocks perception, and ethephon releases ethylene.
- **"ACC is only a biosynthetic intermediate."** ACC is transported and may have signaling roles beyond serving as an ethylene precursor.

**Conclusion**

Ethylene is a gaseous hormone whose production is controlled mainly at ACS (by transcription and protein stability) and ACO, with methionine supplied by the Yang cycle. Its perception relies on copper-dependent ER receptors that repress the pathway until ethylene binds. This frees EIN2 from CTR1 phosphorylation, stabilizes EIN3/EIL1, and drives an ERF-based transcriptional program. The result is coordinated control of the triple response, ripening, senescence, abscission, flooding adaptation, and defense, integrated with auxin, cytokinin, ABA, gibberellin, jasmonate, and brassinosteroid signaling. Its gaseous nature, with fast diffusion in air and slow diffusion in water, gives it a role as an environmental sensor. Agricultural uses center on blocking its synthesis or perception to extend storage life and applying ethylene-releasing compounds to time ripening and harvest.

**Related Topics**

- ACC synthase regulation by phosphorylation and ubiquitin-mediated degradation
- Ethylene receptor structure and copper homeostasis
- EIN3/EIL1 transcriptional networks and chromatin regulation
- Climacteric versus non-climacteric ripening regulation
- Flooding tolerance, ERF-VII proteins, and the N-degron pathway
- Leaf senescence and organ abscission signaling
- Auxin–ethylene crosstalk in root and hypocotyl growth
- Jasmonate–ethylene signaling in plant defense
- Postharvest physiology and ethylene management
- Microbial ethylene production and ACC deaminase in plant–microbe interactions