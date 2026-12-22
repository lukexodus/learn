## Chemotherapy and Targeted Therapy


Systemic anticancer therapy treats cancer with drugs that travel through the circulation and reach tumor cells wherever they are. It has two broad strategies. **Cytotoxic chemotherapy** uses drugs that damage DNA, block nucleotide synthesis, or disrupt mitosis. These agents preferentially kill rapidly dividing cells but are not selective for cancer. **Targeted therapy** uses drugs, usually small molecules or antibodies, directed at specific molecular alterations or dependencies, such as an activated kinase, an overexpressed surface antigen, or a DNA-repair defect. In practice the two are combined, and both are increasingly combined with immunotherapy and endocrine therapy.

**Scope note:** This is an educational reference on mechanisms and principles. Drug approvals, indications, dosing, and guideline recommendations change frequently, and numerical thresholds given here are commonly cited values. They are not treatment instructions. Verify against current prescribing information and guidelines such as NCCN, ESMO, ASCO, and national regulators.

---

### Historical Milestones

| Year | Milestone | Significance |
| --- | --- | --- |
| 1942 to 1946 | Nitrogen mustard given to patients with lymphoma (Gilman, Goodman, and colleagues at Yale) | First clinical use of a cytotoxic agent, derived from wartime research on mustard gas |
| 1948 | Sidney Farber used aminopterin in childhood acute leukemia | First antimetabolite remissions, founding antifolate therapy |
| 1956 | Min Chiu Li used methotrexate to cure gestational choriocarcinoma | First cure of a solid tumor with chemotherapy |
| 1960s to 1970 | Combination regimens such as MOPP for Hodgkin lymphoma (DeVita and colleagues) | Showed that multi-drug combinations can cure advanced disease |
| 1965 to 1978 | Platinum compounds: cell division inhibition discovered by Rosenberg (1965), cisplatin approved 1978 | Transformed testicular cancer into a largely curable disease when combined with bleomycin and etoposide |
| 1970s | Tamoxifen, the first widely used endocrine targeted therapy | Established receptor-directed therapy |
| 1997 to 1998 | Rituximab (anti-CD20) and trastuzumab (anti-HER2) approved | First antibodies against cancer targets |
| 2001 | Imatinib approved for chronic myeloid leukemia (CML) | First kinase inhibitor designed against a defining oncogenic driver, BCR-ABL1 |
| 2003 to 2004 | Gefitinib approved. *EGFR* sensitizing mutations then identified as predictors of response | Demonstrated that biomarker selection defines who benefits |
| 2011 | Vemurafenib for *BRAF* V600E melanoma | Targeted therapy for a solid tumor driver |
| 2014 | Olaparib, the first PARP inhibitor, approved | Clinical use of synthetic lethality |
| 2015 | Osimertinib (third-generation EGFR inhibitor) | Rational design against a resistance mutation (T790M) |
| 2018 | Larotrectinib, a tumor-agnostic approval for *NTRK* fusions | Treatment defined by molecular alteration rather than tumor site |
| 2019 | Trastuzumab deruxtecan | A new generation of antibody-drug conjugates |
| 2021 | Sotorasib, the first KRAS G12C inhibitor | KRAS drug targeting, long considered "undruggable" |

---

### Principles of Cytotoxic Chemotherapy

#### Therapeutic Index

Most cytotoxic drugs have a narrow **therapeutic index**, the ratio between the dose that harms normal tissue and the dose that kills tumor:

$$TI = \frac{TD_{50}}{ED_{50}}$$

where $TD_{50}$ is the dose producing toxicity in half of subjects and $ED_{50}$ is the dose producing the desired effect in half. Small dose reductions can reduce cure rates, and small overdoses can cause serious harm. Dose-limiting toxicities usually occur in tissues with rapid turnover (bone marrow, gut mucosa, hair follicles, germ cells).

#### Cell Kill Is Fractional

The **fractional cell kill** (log-kill) hypothesis, from Skipper's work in murine leukemia, holds that a given dose of a drug kills a constant fraction of tumor cells rather than a constant number. If a cycle kills 99.9%, it is called a 3-log kill, regardless of whether the tumor contains $10^9$ or $10^6$ cells. Eradicating a tumor requires reducing the number of clonogenic cells to fewer than one.

Cells regrow between cycles. For a cycle with surviving fraction $s$ and regrowth factor $g$ before the next cycle, tumor size after $n$ cycles is:

$$N_n = N_0\,(s\,g)^n$$

Net regression requires $s\,g < 1$. If regrowth cancels the kill, repeated cycles produce no progress.

The probability that no clonogenic cell survives, assuming survivors are Poisson-distributed with mean $\lambda$, is:

$$P(\text{cure}) \approx e^{-\lambda}$$

For example, $\lambda = 0.1$ expected surviving cells gives $P(\text{cure}) = e^{-0.1} \approx 0.905$.

#### Growth Kinetics and the Norton-Simon Hypothesis

Tumors rarely grow exponentially for long. A commonly used description is **Gompertzian growth**, in which the fractional growth rate declines as the tumor enlarges:

$$\frac{dN}{dt} = b\,N\ln\frac{N_\infty}{N} \quad\Rightarrow\quad N(t) = N_\infty \exp\!\left[\ln\!\left(\frac{N_0}{N_\infty}\right)e^{-bt}\right]$$

where $N_\infty$ is the plateau size and $b$ is a rate constant. Small tumors have a high growth fraction, and large tumors have a lower one because of hypoxia, nutrient limitation, and quiescent cell populations.

The **Norton-Simon hypothesis** proposes that the fractional kill from a dose is proportional to the unperturbed growth rate at that tumor size. Two consequences follow:

- Large, slow-growing tumors are less chemosensitive per unit dose.
- Rapid regrowth after therapy of a small residual tumor motivates **dose-dense** scheduling, which shortens the interval between cycles (typically with growth factor support).

These are models, not laws, and empirical support is mixed. Dose-dense schedules improved outcomes in some breast cancer trials but not uniformly.

#### Drug Resistance and Combination Logic

The **Goldie-Coldman hypothesis** proposes that tumors acquire drug-resistant clones through spontaneous mutation at a rate roughly proportional to cell division. For a tumor of $N$ cells and a per-cell resistance rate $a$, the probability that no resistant clone exists is approximately:

$$P_0 \approx e^{-aN}$$

(for large $N$; the fuller form is $P_0 \approx \exp[-a(N-1-\ln N)]$). With $a = 10^{-6}$, $P_0 = e^{-1} \approx 0.37$ at $N=10^6$, and $P_0$ is effectively zero at $N=10^9$. Clinically detectable tumors are therefore very likely to contain resistant cells already. This supports early use of effective therapy and **non-cross-resistant combinations**.

Principles for building combinations:

| Principle | Rationale |
| --- | --- |
| Each drug has single-agent activity | Avoids adding toxicity without benefit |
| Different mechanisms of action | Increases the fraction of tumor killed and addresses heterogeneous populations |
| Non-overlapping dose-limiting toxicities | Allows near-full doses of each agent |
| Different resistance mechanisms | Reduces the chance that one alteration abolishes the whole regimen |
| Optimal schedule | Sequence and timing matter (for example, leucovorin timing with 5-FU) |

#### Treatment Settings and Delivery

| Setting or approach | Definition |
| --- | --- |
| Curative (definitive) | Intent to eradicate disease: lymphomas, germ cell tumors, acute leukemias, some pediatric cancers |
| Neoadjuvant | Given before surgery or radiation to shrink tumor, allow organ preservation, test sensitivity in vivo, and treat micrometastases early. Pathologic complete response (pCR) can guide later therapy. |
| Adjuvant | Given after local therapy to eliminate micrometastatic disease |
| Concurrent chemoradiation | Drug acts as a radiosensitizer (cisplatin, 5-FU, temozolomide) |
| Palliative | Controls symptoms and prolongs survival when cure is unlikely |
| Maintenance | Prolonged therapy after a response to induction (PARP inhibitors in ovarian cancer, rituximab in lymphoma) |
| Dose-dense | Shortened interval between cycles with G-CSF support |
| Metronomic | Frequent low-dose administration, with anti-angiogenic and immune-modulating hypotheses |
| High-dose with stem cell rescue | Myeloablative doses followed by autologous or allogeneic stem cell infusion (myeloma, lymphoma, germ cell tumors) |
| Regional | Intrathecal, intraperitoneal (including HIPEC), intra-arterial (hepatic), or isolated limb perfusion |

**Dose calculation.** Many cytotoxic drugs are dosed per body surface area (BSA) because it correlates loosely with physiologic parameters. The Mosteller formula is common:

$$BSA\ (\text{m}^2) = \sqrt{\frac{\text{height (cm)} \times \text{weight (kg)}}{3600}}$$

Carboplatin is dosed from renal function using the **Calvert formula**:

$$\text{Dose (mg)} = \text{target AUC} \times (GFR + 25)$$

with AUC in $\text{mg}\cdot\text{min/mL}$ and GFR in mL/min. Practice commonly caps the GFR used at about 125 mL/min to avoid overdosing from overestimated clearance. Many targeted small molecules are given at fixed doses.

**Key Points**

- Cytotoxic drugs kill a constant fraction of cells per exposure, so cure requires many cycles and attention to regrowth between cycles.
- Detectable tumors almost always contain resistant subclones, which is why combinations are standard.
- The therapeutic index is narrow, so toxicity management is central to dose delivery.

---

### Cell Cycle and Drug Classes

The **cell cycle** has four phases: G1 (growth and preparation), S (DNA synthesis), G2 (preparation for division), and M (mitosis). Quiescent cells sit in G0 outside the cycle. **Phase-specific** drugs act on cells in a particular phase and show plateau dose-response curves. Their schedule matters, and prolonged exposure can kill more cells. **Phase-nonspecific** drugs kill cells in any phase, and the kill rises with dose.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-labelledby="ccpTitle">
<title id="ccpTitle">Cell Cycle Phase Specificity of Chemotherapy (svg_diagram)</title>
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Cell Cycle Phase Specificity of Chemotherapy (svg_diagram)</text>
<rect x="40" y="50" width="150" height="50" rx="10" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">G1</text>
<rect x="230" y="50" width="150" height="50" rx="10" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="305" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">S (DNA synthesis)</text>
<rect x="420" y="50" width="150" height="50" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="495" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">G2</text>
<rect x="610" y="50" width="150" height="50" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="685" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">M (mitosis)</text>
<line x1="190" y1="75" x2="228" y2="75" stroke="#374151" stroke-width="2" marker-end="url(#ccpArrow)" />
<line x1="380" y1="75" x2="418" y2="75" stroke="#374151" stroke-width="2" marker-end="url(#ccpArrow)" />
<line x1="570" y1="75" x2="608" y2="75" stroke="#374151" stroke-width="2" marker-end="url(#ccpArrow)" />
<path d="M685,100 L685,125 L115,125 L115,102" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#ccpArrow)" />
<text x="400" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">cycle repeats (G0 = quiescent cells outside the cycle)</text>
<text x="115" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Asparaginase</text>
<text x="115" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Glucocorticoids (lymphoid)</text>
<text x="115" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">CDK4/6 inhibitors (arrest)</text>
<text x="305" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Antimetabolites: methotrexate,</text>
<text x="305" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">5-FU, gemcitabine, cytarabine</text>
<text x="305" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Topoisomerase I inhibitors</text>
<text x="305" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Hydroxyurea</text>
<text x="495" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Bleomycin</text>
<text x="495" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Topoisomerase II poisons</text>
<text x="495" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">(etoposide; S/G2)</text>
<text x="685" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Vinca alkaloids</text>
<text x="685" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Taxanes, eribulin</text>
<text x="685" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">(mitotic spindle)</text>
<rect x="40" y="245" width="720" height="70" rx="10" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="400" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Largely cell-cycle non-specific</text>
<text x="400" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Alkylating agents, platinum agents, anthracyclines: act across phases, kill rises with dose</text>
<text x="400" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Targeted agents are generally chosen by tumor biomarkers rather than by cell cycle phase.</text>
</svg>

**Key Points**

- Phase-specific agents favor schedules that extend exposure, such as continuous infusion of 5-FU or weekly taxanes.
- Slow-growing tumors with large quiescent fractions respond poorly to phase-specific agents.
- Classification is a simplification, because many drugs have effects in more than one phase.

---

### Classes of Cytotoxic Agents

#### Alkylating and Platinum Agents

These agents covalently modify DNA, forming monoadducts, intrastrand crosslinks, and interstrand crosslinks that block replication and transcription and trigger apoptosis if not repaired. Platinum compounds are not classical alkylators but form platinum-DNA adducts with similar consequences.

| Subclass | Examples | Key features and toxicities |
| --- | --- | --- |
| Nitrogen mustards | Cyclophosphamide, ifosfamide, melphalan, chlorambucil, bendamustine | Cyclophosphamide and ifosfamide are prodrugs activated by hepatic cytochrome P450 (CYP2B6 for cyclophosphamide). Their metabolite acrolein causes hemorrhagic cystitis, prevented by hydration and mesna. Ifosfamide also causes encephalopathy and renal tubular injury. |
| Nitrosoureas | Carmustine, lomustine | Lipophilic, cross the blood-brain barrier (brain tumors). Delayed myelosuppression, pulmonary toxicity. |
| Alkyl sulfonates | Busulfan | Used in transplant conditioning. Seizures, hepatic veno-occlusive disease, pulmonary fibrosis. |
| Triazenes | Dacarbazine, temozolomide | Methylate DNA (O6-guanine). Response in glioblastoma is associated with silencing of the repair enzyme MGMT by promoter methylation. |
| Platinum compounds | Cisplatin, carboplatin, oxaliplatin | Cisplatin: nephrotoxicity, ototoxicity, neuropathy, severe nausea. Carboplatin: myelosuppression (especially thrombocytopenia). Oxaliplatin: acute cold-triggered and cumulative sensory neuropathy. |
| Others | Mitomycin C, trabectedin, lurbinectedin | Specialized DNA-binding mechanisms |

Late effects of alkylating agents include **therapy-related myelodysplastic syndrome and acute myeloid leukemia** (often with chromosome 5 or 7 abnormalities, typically years after exposure), infertility, and pulmonary or bladder toxicity depending on the agent.

#### Antimetabolites

Antimetabolites resemble natural substrates and block nucleotide synthesis or are incorporated into nucleic acids.

| Subclass | Examples | Mechanism and key points |
| --- | --- | --- |
| Antifolates | Methotrexate, pemetrexed, pralatrexate | Methotrexate inhibits dihydrofolate reductase (DHFR), depleting the reduced folates needed for thymidylate and purine synthesis. **Leucovorin (folinic acid) rescue** bypasses DHFR in high-dose regimens, and glucarpidase degrades methotrexate in delayed clearance. Toxicities: mucositis, myelosuppression, hepatic and renal injury. Interactions with NSAIDs, proton pump inhibitors, and trimethoprim-sulfamethoxazole raise toxicity risk. Pemetrexed inhibits several folate enzymes (thymidylate synthase, DHFR, GARFT) and requires folic acid and vitamin B12 supplementation. |
| Fluoropyrimidines | 5-fluorouracil (5-FU), capecitabine, trifluridine/tipiracil | FdUMP forms a ternary complex with thymidylate synthase and 5,10-methylenetetrahydrofolate, blocking dTMP formation. Leucovorin stabilizes the complex. 5-FU is also incorporated into RNA and DNA. Capecitabine is an oral prodrug converted to 5-FU, with the last step by thymidine phosphorylase, which is higher in many tumors. Toxicities: diarrhea, mucositis, hand-foot syndrome, myelosuppression, cardiac vasospasm. **DPD (DPYD gene) deficiency** causes severe toxicity. |
| Cytidine analogs | Cytarabine, gemcitabine, azacitidine, decitabine | Cytarabine (ara-C) triphosphate inhibits DNA polymerase and is S-phase specific, central to acute myeloid leukemia (AML) induction. High doses cause cerebellar toxicity. Gemcitabine is incorporated into DNA (masked chain termination) and its diphosphate inhibits ribonucleotide reductase. Azacitidine and decitabine are hypomethylating agents that trap DNA methyltransferases, used in myelodysplastic syndromes and AML. |
| Purine analogs | 6-mercaptopurine, 6-thioguanine, fludarabine, cladribine, clofarabine | Thiopurines depend on TPMT and NUDT15 for inactivation (genetic variants increase toxicity). Allopurinol raises 6-MP exposure by inhibiting xanthine oxidase. Fludarabine causes profound T-cell lymphopenia (infection prophylaxis) and neurotoxicity. |
| Ribonucleotide reductase inhibitor | Hydroxyurea | Depletes deoxynucleotide pools. Used in myeloproliferative disease, CML, and sickle cell disease. |

#### Topoisomerase Inhibitors

**Topoisomerases** relieve DNA torsional strain. Topoisomerase I (TOP1) makes single-strand breaks, and topoisomerase II (TOP2) makes double-strand breaks. Drugs of this class are "poisons" that stabilize the cleavage complex, converting an enzyme into a DNA-damaging agent.

| Target | Examples | Key points |
| --- | --- | --- |
| TOP1 | Irinotecan, topotecan, and the payloads of several antibody-drug conjugates (SN-38, deruxtecan) | Irinotecan is a prodrug converted by carboxylesterases to SN-38, inactivated by UGT1A1 glucuronidation. Early diarrhea is cholinergic (atropine), and late diarrhea can be severe. Reduced-function *UGT1A1* variants raise toxicity risk. |
| TOP2 | Etoposide, teniposide, doxorubicin and other anthracyclines, mitoxantrone | Associated with therapy-related AML, often with *KMT2A* (11q23) rearrangements and a shorter latency (about 2 to 3 years) than alkylators. |

#### Anthracyclines and Antitumor Antibiotics

| Drug | Notes |
| --- | --- |
| Doxorubicin, daunorubicin, epirubicin, idarubicin | Intercalate into DNA, poison TOP2, and generate reactive oxygen species. Cardiotoxicity is cumulative and dose-related. Commonly cited risk rises above about 450 to 550 mg/m² of doxorubicin, with substantial risk at lower doses when combined with other cardiotoxic therapy or risk factors. Dexrazoxane can reduce cardiotoxicity. They are vesicants (tissue injury if they extravasate) and cause red urine. Liposomal doxorubicin is less cardiotoxic but causes hand-foot syndrome. |
| Bleomycin | Generates DNA strand breaks through an iron-dependent mechanism. Minimal myelosuppression. Dose-related pulmonary fibrosis (risk increased by age, renal impairment, prior radiation, and high inspired oxygen). |
| Dactinomycin | Intercalates and inhibits transcription. Used in pediatric tumors such as Wilms tumor and rhabdomyosarcoma. |

Two models of cardiotoxicity are widely taught. **Type I** (anthracyclines) involves structural myocyte injury that is cumulative and often irreversible. **Type II** (trastuzumab) is typically dose-independent and more often reversible, because HER2 signaling supports cardiomyocyte stress responses. The distinction is a simplification, and the combination is more harmful than either alone.

#### Microtubule-Targeting Agents

| Class | Examples | Mechanism | Key toxicities |
| --- | --- | --- | --- |
| Taxanes | Paclitaxel, nab-paclitaxel, docetaxel, cabazitaxel | Bind β-tubulin and stabilize microtubules, blocking mitotic spindle dynamics | Peripheral neuropathy, neutropenia, hypersensitivity (paclitaxel, premedication with corticosteroids and antihistamines). Docetaxel causes fluid retention. |
| Vinca alkaloids | Vincristine, vinblastine, vinorelbine | Inhibit microtubule polymerization | Vincristine: neuropathy including constipation (autonomic). **Fatal if given intrathecally.** Vinblastine and vinorelbine: myelosuppression. |
| Others | Eribulin, ixabepilone | Suppress microtubule growth or stabilize them via distinct binding | Neuropathy, neutropenia |

#### Other Cytotoxic and Differentiating Agents

| Agent | Mechanism and use |
| --- | --- |
| L-asparaginase (including pegylated forms) | Depletes extracellular asparagine. Many lymphoblasts have low asparagine synthetase. Toxicities: hypersensitivity, pancreatitis, thrombosis, hepatotoxicity, hypertriglyceridemia. |
| All-trans retinoic acid (ATRA) and arsenic trioxide | Target the PML-RARA fusion in acute promyelocytic leukemia (APL), inducing differentiation and degradation of the fusion protein. Risk of differentiation syndrome. A model of a targeted, near-curative regimen. |
| Procarbazine | Alkylating-like agent used in some Hodgkin and brain tumor regimens |

---

### Pharmacology and Pharmacogenomics

Cytotoxic drugs differ widely in absorption, activation, distribution, and clearance:

- **Prodrugs** need activation (cyclophosphamide, capecitabine, irinotecan, dacarbazine).
- **Renal clearance** matters for cisplatin, carboplatin, methotrexate, and bleomycin.
- **Hepatic metabolism and biliary excretion** matter for taxanes, vinca alkaloids, anthracyclines, and irinotecan, so liver dysfunction requires dose adjustment.
- **Drug interactions** involve CYP enzymes and transporters. Many oral targeted agents are CYP3A4 substrates, so strong inhibitors or inducers (azole antifungals, rifampin, St John's wort) change exposure.
- **Therapeutic drug monitoring** is established for high-dose methotrexate, with levels guiding leucovorin rescue duration.

| Gene | Drugs | Effect of reduced function | Typical response |
| --- | --- | --- | --- |
| *DPYD* | 5-FU, capecitabine | Reduced fluoropyrimidine catabolism, severe or fatal mucositis, diarrhea, neutropenia, neurotoxicity | Pre-treatment testing where available and dose reduction per CPIC or DPWG guidance. Uridine triacetate is an antidote for overdose or early severe toxicity. |
| *TPMT*, *NUDT15* | 6-MP, thioguanine, azathioprine | Accumulation of active thioguanine nucleotides, myelosuppression | Dose reduction |
| *UGT1A1* (for example *28) | Irinotecan, sacituzumab govitecan | Reduced SN-38 glucuronidation, neutropenia and diarrhea | Consider dose reduction in homozygous carriers |
| *G6PD* | Rasburicase | Hemolysis, methemoglobinemia | Contraindicated in deficiency, so screen first |
| *CYP2D6* | Tamoxifen | Reduced conversion to endoxifen. The clinical value of testing is debated. | Avoid strong CYP2D6 inhibitors (for example paroxetine, fluoxetine) |

---

### Toxicities of Cytotoxic Therapy and Supportive Care

| Toxicity | Typical agents | Features and management |
| --- | --- | --- |
| Myelosuppression | Most cytotoxics, especially carboplatin, anthracyclines, taxanes, alkylators | Nadir typically 7 to 14 days after dosing (delayed 4 to 6 weeks with nitrosoureas and mitomycin). **Febrile neutropenia** is commonly defined as a single temperature of 38.3 °C or higher, or 38.0 °C or higher sustained over 1 hour, with an absolute neutrophil count below 500 per µL or expected to fall below that level. It requires urgent empiric broad-spectrum antibiotics. G-CSF (filgrastim, pegfilgrastim) is used as primary prophylaxis when febrile neutropenia risk is high (commonly around 20% or more). Transfusion and erythropoiesis-stimulating agents follow guidelines. |
| Nausea and vomiting (CINV) | Cisplatin, cyclophosphamide at high dose, anthracycline plus cyclophosphamide combinations, dacarbazine | Acute, delayed, anticipatory, and breakthrough forms. Prevention is stratified by emetogenic risk and combines 5-HT3 antagonists (ondansetron, palonosetron), NK1 antagonists (aprepitant, fosaprepitant), dexamethasone, and olanzapine for highly emetogenic regimens. |
| Mucositis and diarrhea | 5-FU, methotrexate, irinotecan, capecitabine | Oral care, loperamide, hydration. Severe fluoropyrimidine or irinotecan toxicity requires dose holds. |
| Alopecia | Anthracyclines, taxanes, cyclophosphamide | Scalp cooling can reduce hair loss for some regimens |
| Peripheral neuropathy | Platinum, taxanes, vinca alkaloids, bortezomib | Often dose-limiting and may persist. Dose reduction is the most reliable measure, and few preventive agents are proven. |
| Cardiotoxicity | Anthracyclines, 5-FU (vasospasm), trastuzumab | Baseline and serial echocardiography or other cardiac assessment, cardioprotection in selected patients |
| Nephrotoxicity | Cisplatin, ifosfamide, high-dose methotrexate | Hydration, magnesium repletion, alkalinization for methotrexate |
| Pulmonary toxicity | Bleomycin, busulfan, nitrosoureas, gemcitabine (rare) | Monitor symptoms and pulmonary function. Stop drug in suspected toxicity. |
| Hepatotoxicity | Methotrexate, asparaginase, many others | Monitoring, dose adjustment |
| Tumor lysis syndrome (TLS) | Aggressive, bulky, chemosensitive tumors (high-grade lymphoma, acute leukemia) and venetoclax | Hyperkalemia, hyperphosphatemia, hypocalcemia, hyperuricemia, kidney injury. Hydration, allopurinol or rasburicase, and monitoring. |
| Extravasation | Vesicants: anthracyclines, vinca alkaloids, mitomycin, dactinomycin | Stop infusion, aspirate, and follow drug-specific management. Dexrazoxane is used for anthracycline extravasation. |
| Hypersensitivity and infusion reactions | Paclitaxel, platinum (after repeated exposure), asparaginase, antibodies | Premedication, rate adjustment, desensitization protocols |
| Reproductive effects | Alkylators, platinum | Infertility and teratogenicity. Discuss fertility preservation before treatment. |
| Secondary malignancy | Alkylators, TOP2 inhibitors, radiation combined | Long-term follow-up |

Severity is graded using the **Common Terminology Criteria for Adverse Events (CTCAE)**, Grade 1 (mild) through Grade 5 (death). Performance status, commonly ECOG 0 (fully active) through 5 (dead), informs eligibility and dose decisions.

Handling hazardous drugs also requires occupational safeguards (closed-system transfer devices, protective equipment, and standards such as USP <800> in the United States).

---

### Mechanisms of Chemotherapy Resistance

| Mechanism | Examples |
| --- | --- |
| Drug efflux | ABC transporters: ABCB1 (P-glycoprotein) pumps anthracyclines, taxanes, vinca alkaloids, and etoposide. ABCC1 (MRP1) and ABCG2 (BCRP) export other agents, including topotecan. |
| Reduced uptake or activation | Loss of nucleoside transporter hENT1 or deoxycytidine kinase (gemcitabine, cytarabine). Reduced folate carrier or polyglutamylation (methotrexate). |
| Altered target | DHFR amplification (methotrexate), thymidylate synthase overexpression (5-FU, pemetrexed), TOP2A alteration, β-tubulin isotype changes (class III β-tubulin and taxane resistance) |
| Enhanced DNA repair | MGMT (temozolomide), nucleotide excision repair (platinum), restoration of homologous recombination (for example secondary *BRCA1/2* reversion mutations, loss of 53BP1) |
| Detoxification | Glutathione and glutathione S-transferases, metallothioneins (platinum) |
| Apoptosis evasion | *TP53* loss, overexpression of BCL-2 family members (BCL-2, MCL-1) |
| Cell state and niche | Quiescence, cancer stem-like cells, epithelial-mesenchymal transition, hypoxia, poor drug penetration, protective stroma, drug-tolerant persister cells that survive through non-genetic, reversible states |

Resistance may be **intrinsic** (present before therapy) or **acquired** (emerging during therapy through selection of preexisting clones or new alterations). Cross-resistance across structurally unrelated drugs (multidrug resistance) typically involves efflux pumps.

---

### Common Combination Regimens

Regimens are named by abbreviations of their components. The examples below are for understanding, not prescribing, and doses and schedules are omitted.

| Regimen | Components | Typical use |
| --- | --- | --- |
| R-CHOP | Rituximab, cyclophosphamide, doxorubicin (hydroxydaunorubicin), vincristine (Oncovin), prednisone | Diffuse large B-cell lymphoma |
| ABVD | Doxorubicin (Adriamycin), bleomycin, vinblastine, dacarbazine | Hodgkin lymphoma |
| BEP | Bleomycin, etoposide, cisplatin | Germ cell tumors |
| 7+3 | Cytarabine for 7 days with an anthracycline (for example daunorubicin) for 3 days | AML induction |
| FOLFOX | Folinic acid (leucovorin), 5-FU, oxaliplatin | Colorectal and other GI cancers |
| FOLFIRI | Leucovorin, 5-FU, irinotecan | Colorectal cancer |
| FOLFIRINOX | Leucovorin, 5-FU, irinotecan, oxaliplatin | Pancreatic cancer in fit patients |
| CAPOX (XELOX) | Capecitabine, oxaliplatin | Colorectal and gastric cancers |
| FLOT | 5-FU, leucovorin, oxaliplatin, docetaxel | Perioperative gastric and gastroesophageal junction cancer |
| AC-T | Doxorubicin and cyclophosphamide, then a taxane | Breast cancer |
| TCHP | Docetaxel, carboplatin, trastuzumab, pertuzumab | HER2-positive breast cancer |
| Carboplatin and paclitaxel | Platinum plus taxane | Ovarian, lung, endometrial cancers |
| Gemcitabine and nab-paclitaxel | Nucleoside analog plus albumin-bound taxane | Pancreatic cancer |
| Cisplatin and etoposide | Platinum plus TOP2 poison | Small cell lung cancer (often with immunotherapy) |

---

### Targeted Therapy: Concepts

**Targeted therapy** refers to drugs designed against defined molecular features of cancer cells or their microenvironment.

| Feature | Cytotoxic chemotherapy | Targeted therapy |
| --- | --- | --- |
| Basis of selectivity | Proliferation rate, DNA repair capacity | Specific molecular alteration or dependency |
| Patient selection | Mostly by tumor type and stage | Frequently by biomarker (mutation, fusion, amplification, expression) |
| Typical schedule | Intermittent cycles with recovery | Often continuous oral dosing (small molecules) or periodic infusions (antibodies) |
| Toxicity pattern | Myelosuppression, mucosal injury, alopecia | Target-related ("on-target") effects in normal tissue, and off-target effects. Often distinct from chemotherapy. |
| Resistance | Multifactorial, often gradual | Often specific and predictable (target mutations, bypass signaling) |
| Depth of response | Variable | Dramatic in oncogene-addicted tumors, often incomplete or transient in others |

Two concepts underlie much of the field:

- **Oncogene addiction:** Some tumors depend on a single activated oncogene (for example BCR-ABL1 in CML or an activating *EGFR* mutation in lung adenocarcinoma) for survival, so inhibiting it triggers rapid regression despite many other genetic lesions.
- **Synthetic lethality:** Two genes or pathways are synthetically lethal when loss of either alone is tolerated but loss of both kills the cell. A drug that inhibits one partner selectively kills tumor cells that already lack the other (for example PARP inhibition in cells deficient in homologous recombination).

A **companion diagnostic** is a validated test needed for safe and effective use of a corresponding drug. The classes of targeted agents are summarized below.

```mermaid
flowchart TD
    L["Growth factor ligand"] --> RTK["Receptor tyrosine kinase: EGFR, HER2, ALK, MET, RET, FGFR"]
    RTK --> RAS["RAS: KRAS G12C"]
    RAS --> RAF["BRAF"]
    RAF --> MEK["MEK1/2"]
    MEK --> ERK["ERK"]
    ERK --> CYC["Cyclin D with CDK4/6"]
    CYC --> PROL["Proliferation and survival"]
    ERK --> PROL
    RTK --> PI3K["PI3K"]
    PI3K --> AKT["AKT"]
    AKT --> MTOR["mTOR"]
    MTOR --> PROL
    AB["Antibodies: trastuzumab, cetuximab, panitumumab"] -.->|"block receptor"| RTK
    TKI["Kinase inhibitors: osimertinib, alectinib, selpercatinib"] -.->|"inhibit kinase"| RTK
    KRASI["Sotorasib, adagrasib"] -.-> RAS
    BRAFI["Dabrafenib, encorafenib, vemurafenib"] -.-> RAF
    MEKI["Trametinib, binimetinib, cobimetinib"] -.-> MEK
    CDKI["Palbociclib, ribociclib, abemaciclib"] -.-> CYC
    PI3KI["Alpelisib"] -.-> PI3K
    AKTI["Capivasertib"] -.-> AKT
    MTORI["Everolimus"] -.-> MTOR
```

**Key Points**

- Targeted therapy requires a validated target, a drug that engages it in patients, and a biomarker that identifies tumors that depend on it.
- Specificity is relative. Targeted agents have real toxicities, including on-target effects in normal tissues that express the target.
- Resistance usually emerges, so durability and sequencing are central themes.

---

### Small-Molecule Kinase and Pathway Inhibitors

A **kinase inhibitor** typically competes with ATP in the kinase domain. **Covalent** inhibitors form a bond with a cysteine, and **allosteric** inhibitors bind outside the ATP pocket.

| Target and setting | Examples | Notes |
| --- | --- | --- |
| BCR-ABL1 (CML, Ph-positive ALL) | Imatinib, dasatinib, nilotinib, bosutinib, ponatinib, asciminib | Imatinib transformed CML into a chronic condition for most patients. Response is monitored by quantitative PCR of *BCR-ABL1* transcripts on the international scale (major molecular response is 0.1% or lower). The **T315I gatekeeper mutation** blocks several inhibitors. Ponatinib is active against it, and asciminib is an allosteric inhibitor binding the myristoyl pocket. |
| KIT/PDGFRA (GIST) | Imatinib, sunitinib, ripretinib, avapritinib | Mutation type (for example exon 11 versus exon 9 in *KIT*, *PDGFRA* D842V) influences drug choice |
| EGFR (non-small cell lung cancer, NSCLC) | Gefitinib, erlotinib, afatinib, osimertinib | Exon 19 deletions and L858R are sensitizing. T790M is a classic acquired resistance mutation after earlier-generation inhibitors. Osimertinib (third generation, CNS-penetrant) is active against sensitizing mutations and T790M. C797S can arise afterward. Antibody-based and bispecific options (for example amivantamab) address exon 20 insertions and combinations. |
| ALK (NSCLC) | Crizotinib, alectinib, brigatinib, lorlatinib | *EML4-ALK* fusion. Later-generation drugs have better CNS activity. Solvent-front mutations such as G1202R are resistance mechanisms, and lorlatinib retains activity against several. |
| ROS1, NTRK, RET fusions | Entrectinib, repotrectinib, larotrectinib, selpercatinib, pralsetinib | Larotrectinib and some others have tumor-agnostic approval for *NTRK* fusions. Selpercatinib has a tumor-agnostic indication for *RET* fusions. |
| MET (NSCLC with exon 14 skipping or amplification) | Capmatinib, tepotinib | MET amplification is also a bypass resistance mechanism to EGFR inhibitors |
| BRAF V600E/K (melanoma, colorectal, thyroid, lung, others) | Vemurafenib, dabrafenib, encorafenib with MEK inhibitors | BRAF plus MEK combinations improve outcomes over BRAF inhibitor alone and reduce **paradoxical MAPK activation** (BRAF inhibitors can activate signaling in RAS-mutant cells, causing cutaneous squamous carcinomas). In colorectal cancer, EGFR feedback activation makes BRAF inhibition ineffective alone, so encorafenib is combined with an anti-EGFR antibody. |
| KRAS G12C (NSCLC, colorectal) | Sotorasib, adagrasib | Covalently bind mutant cysteine 12 in the GDP-bound state. Colorectal cancer needs combination with EGFR blockade because of feedback reactivation. |
| HER2 kinase | Lapatinib, neratinib, tucatinib | Used in HER2-positive breast cancer, with tucatinib showing CNS activity |
| CDK4/6 (HR-positive, HER2-negative breast cancer) | Palbociclib, ribociclib, abemaciclib | Block RB phosphorylation and G1/S transition. Given with endocrine therapy. Neutropenia (palbociclib, ribociclib) versus diarrhea (abemaciclib) differ by agent. |
| PI3K/AKT/mTOR | Alpelisib (PI3Kα), capivasertib (AKT), everolimus (mTOR) | Alpelisib for *PIK3CA*-mutated breast cancer causes hyperglycemia. Everolimus causes stomatitis and pneumonitis. |
| VEGFR and multi-kinase anti-angiogenics | Sunitinib, pazopanib, axitinib, cabozantinib, lenvatinib, sorafenib, regorafenib | Used in renal, hepatocellular, thyroid, and other cancers |
| BTK (B-cell malignancies) | Ibrutinib, acalabrutinib, zanubrutinib, pirtobrutinib | Covalent inhibitors act at C481. C481S confers resistance, and noncovalent pirtobrutinib retains activity. Atrial fibrillation and bleeding are class concerns, most prominent with ibrutinib. |
| FLT3 (AML) | Midostaurin, gilteritinib, quizartinib | Used with or after chemotherapy in *FLT3*-mutated AML |
| JAK2 (myeloproliferative neoplasms) | Ruxolitinib | Controls splenomegaly and symptoms |
| FGFR | Erdafitinib, pemigatinib | FGFR alterations in urothelial cancer and cholangiocarcinoma |
| IDH1/IDH2 | Ivosidenib, enasidenib, vorasidenib | Block the oncometabolite 2-hydroxyglutarate. Differentiation syndrome can occur in leukemia. |

---

### Monoclonal Antibodies, Antibody-Drug Conjugates, and Bispecifics

#### Therapeutic Antibodies

| Mechanism | Description | Examples |
| --- | --- | --- |
| Receptor or ligand blockade | Block receptor dimerization or signaling, or neutralize a ligand | Trastuzumab (HER2 domain IV), pertuzumab (HER2 domain II, prevents dimerization), cetuximab and panitumumab (EGFR), bevacizumab (VEGF-A), ramucirumab (VEGFR2) |
| Immune effector functions | Antibody-dependent cellular cytotoxicity (ADCC, by NK cells and macrophages), complement-dependent cytotoxicity (CDC), phagocytosis | Rituximab and obinutuzumab (CD20), daratumumab (CD38) |
| Delivery vehicle | Carry a cytotoxic payload or recruit T cells | Antibody-drug conjugates and bispecific antibodies |

Notable points:

- **Cetuximab and panitumumab** are effective in metastatic colorectal cancer only when *RAS* (*KRAS* and *NRAS*) is wild type. Mutation downstream of EGFR makes receptor blockade ineffective. Rash is common, and hypomagnesemia can occur. Cetuximab can cause IgE-mediated reactions in patients sensitized to galactose-α-1,3-galactose.
- **Bevacizumab** class effects include hypertension, proteinuria, bleeding, arterial thromboembolism, gastrointestinal perforation, and impaired wound healing.
- **Rituximab** carries warnings for hepatitis B reactivation, infusion reactions, and rare progressive multifocal leukoencephalopathy.
- **HER2 targeting** (trastuzumab, pertuzumab) can reduce left ventricular ejection fraction, so cardiac monitoring is standard.

#### Antibody-Drug Conjugates (ADCs)

An ADC has three parts: an antibody directed at a tumor-associated surface antigen, a **linker**, and a cytotoxic **payload**.

| Component | Options and notes |
| --- | --- |
| Antibody target | HER2, TROP2, nectin-4, CD30, CD79b, CD19, folate receptor alpha, and others |
| Linker | Cleavable (cleaved by lysosomal proteases or acidic or reducing conditions) or non-cleavable (payload released after antibody degradation) |
| Payload | Microtubule inhibitors (MMAE, MMAF, DM1, DM4), topoisomerase I inhibitors (SN-38, deruxtecan), DNA-damaging agents (calicheamicin, pyrrolobenzodiazepines) |
| Drug-to-antibody ratio (DAR) | Average number of payload molecules per antibody (about 3.5 for trastuzumab emtansine, about 8 for trastuzumab deruxtecan) |
| Bystander effect | A membrane-permeable payload that diffuses out of target-positive cells and kills neighboring antigen-low cells, important in heterogeneous expression |

| ADC | Target and payload | Notable toxicities |
| --- | --- | --- |
| Trastuzumab emtansine (T-DM1) | HER2, DM1 (non-cleavable) | Thrombocytopenia, hepatotoxicity |
| Trastuzumab deruxtecan (T-DXd) | HER2, topoisomerase I inhibitor (cleavable linker) | Interstitial lung disease (needs vigilance), nausea, neutropenia. Active in HER2-low breast cancer (IHC 1+ or IHC 2+ with negative in situ hybridization). |
| Sacituzumab govitecan | TROP2, SN-38 | Neutropenia, diarrhea (*UGT1A1* relevance) |
| Enfortumab vedotin | Nectin-4, MMAE | Severe skin reactions, peripheral neuropathy, hyperglycemia |
| Brentuximab vedotin | CD30, MMAE | Peripheral neuropathy |
| Polatuzumab vedotin | CD79b, MMAE | Neuropathy, myelosuppression |
| Mirvetuximab soravtansine | Folate receptor alpha, DM4 | Ocular toxicity |

#### Bispecific T-Cell Engagers

**Bispecific antibodies** bind two targets. T-cell engagers bind a tumor antigen and CD3 on T cells, bringing them together and activating cytotoxicity independently of the T-cell receptor's native specificity. Examples include blinatumomab (CD19 by CD3, given by continuous infusion because of a short half-life), teclistamab (BCMA by CD3), glofitamab and epcoritamab (CD20 by CD3), and tarlatamab (DLL3 by CD3). Class toxicities are cytokine release syndrome (CRS) and neurotoxicity (including immune effector cell-associated neurotoxicity syndrome, ICANS), managed with supportive care and interleukin-6 pathway blockade. These agents sit at the boundary between targeted therapy and immunotherapy.

---

### Endocrine Therapy

**Endocrine therapy** targets hormone-dependent cancers and is among the oldest targeted treatments.

| Setting | Strategy | Examples |
| --- | --- | --- |
| ER-positive breast cancer | Block estrogen receptor (SERM or SERD) or reduce estrogen synthesis | Tamoxifen (SERM, partial agonist in the endometrium, raising endometrial cancer and thrombosis risk), aromatase inhibitors (anastrozole, letrozole, exemestane, used in postmenopausal women or with ovarian suppression), fulvestrant (SERD), elacestrant (oral SERD, active in *ESR1*-mutated disease) |
| Prostate cancer | Androgen deprivation and androgen receptor pathway inhibition | GnRH agonists and antagonists (leuprolide, degarelix, relugolix), androgen receptor inhibitors (enzalutamide, apalutamide, darolutamide), abiraterone (CYP17A1 inhibitor, given with prednisone) |

Resistance mechanisms include *ESR1* ligand-binding domain mutations (breast) and androgen receptor amplification, mutation, or splice variants such as AR-V7 (prostate). Endocrine therapy is combined with CDK4/6, PI3K/AKT/mTOR inhibitors, or radioligands in advanced disease.

---

### Synthetic Lethality and DNA Damage Response Inhibitors

**PARP inhibitors** (olaparib, niraparib, rucaparib, talazoparib) inhibit poly(ADP-ribose) polymerase enzymes, which help repair single-strand DNA breaks. They also **trap** PARP on DNA, creating replication-blocking lesions. Cells deficient in **homologous recombination repair (HRR)**, such as those with *BRCA1* or *BRCA2* loss, cannot accurately repair the resulting double-strand breaks and die.

| Aspect | Details |
| --- | --- |
| Indications | Ovarian cancer (maintenance after platinum response), breast cancer with germline *BRCA* mutation, prostate cancer with HRR alterations, pancreatic cancer with germline *BRCA* mutation (maintenance) |
| Biomarkers | *BRCA1/2* mutation, genomic scar or homologous recombination deficiency (HRD) assays |
| Toxicities | Anemia, thrombocytopenia, neutropenia, fatigue, nausea. Myelodysplastic syndrome and AML are rare but recognized. |
| Resistance | *BRCA* reversion mutations restoring the open reading frame, loss of 53BP1 or shieldin function, replication fork protection, drug efflux |
| Platinum link | Platinum sensitivity is often a clinical surrogate for HRD, and cross-resistance is common |

Other DNA damage response agents (ATR, WEE1, DNA-PK, and POLQ inhibitors) are in clinical development.

---

### Other Targeted Classes

| Class | Examples | Mechanism and notes |
| --- | --- | --- |
| BCL-2 inhibitors | Venetoclax | BH3 mimetic that frees pro-apoptotic proteins by blocking BCL-2. Used in chronic lymphocytic leukemia and, with azacitidine, AML. **TLS risk requires gradual dose ramp-up and monitoring.** |
| Proteasome inhibitors | Bortezomib, carfilzomib, ixazomib | Block the 20S proteasome, causing accumulation of misfolded proteins and apoptosis in plasma cells. Bortezomib: neuropathy. Carfilzomib: cardiovascular events. |
| Immunomodulatory imide drugs (IMiDs) | Lenalidomide, pomalidomide | Bind cereblon (a component of the CRL4 ubiquitin ligase) and induce degradation of the transcription factors IKZF1 and IKZF3 in myeloma. Teratogenic, so use is restricted by risk programs. |
| Epigenetic agents | Hypomethylating agents (azacitidine, decitabine), HDAC inhibitors (vorinostat, romidepsin), EZH2 inhibitor (tazemetostat), menin inhibitors (revumenib, for *KMT2A*-rearranged leukemia) | Alter chromatin and gene expression. Verify current labels for menin inhibitors. |
| Targeted protein degraders | PROTACs, molecular glues | Recruit ubiquitin ligases to degrade target proteins. Mostly investigational, with IMiDs as the established example. |

**Immunotherapy boundary.** Immune checkpoint inhibitors (antibodies against PD-1, PD-L1, or CTLA-4, which release inhibitory brakes on T cells), CAR-T cells, and tumor vaccines are separate drug classes and are not covered here. Their combination with chemotherapy is addressed below.

---

### Biomarker-Guided Treatment Selection

```mermaid
flowchart TD
    A["Diagnosis: histology and staging"] --> B["Molecular profiling: IHC, ISH, PCR, NGS, ctDNA"]
    B --> C{"Actionable alteration found?"}
    C -->|"Yes"| D["Matched targeted therapy, possibly with chemotherapy or endocrine therapy"]
    C -->|"No"| E["Chemotherapy, immunotherapy, or chemoimmunotherapy by tumor type"]
    D --> F["Response assessment: imaging, molecular response"]
    E --> F
    F --> G{"Progression or intolerance?"}
    G -->|"No"| H["Continue therapy and monitor"]
    G -->|"Yes"| I["Re-profile: repeat biopsy or ctDNA"]
    I --> J["Next-line therapy: next-generation inhibitor, bypass-pathway combination, chemotherapy, trial"]
    J --> F
```

| Biomarker | Typical test | Matched therapy (examples) |
| --- | --- | --- |
| HER2 overexpression or amplification | IHC, in situ hybridization (ISH) | Trastuzumab, pertuzumab, T-DM1, T-DXd, tucatinib |
| *EGFR* sensitizing mutation | PCR or NGS (tissue or plasma) | Osimertinib, afatinib, erlotinib, gefitinib |
| *ALK*, *ROS1*, *RET*, *NTRK* fusions | FISH, IHC, RNA-based or DNA-based NGS | Alectinib, lorlatinib, entrectinib, selpercatinib, larotrectinib |
| *BRAF* V600E | PCR, IHC, NGS | Dabrafenib plus trametinib, encorafenib plus binimetinib, encorafenib plus cetuximab |
| *KRAS* G12C | NGS, PCR | Sotorasib, adagrasib |
| *RAS* wild type (colorectal) | NGS | Cetuximab, panitumumab |
| *BCR-ABL1* | FISH, qPCR | Imatinib and other TKIs |
| *BRCA1/2*, HRD | Germline or tumor sequencing, genomic scar assays | PARP inhibitors, platinum |
| *PIK3CA* mutation | NGS, PCR | Alpelisib (breast) |
| *ESR1* mutation | NGS (often plasma) | Elacestrant |
| *FLT3*, *IDH1/2* | NGS, PCR | Gilteritinib, ivosidenib, enasidenib |
| CD20, CD19, CD38, BCMA expression | Flow cytometry, IHC | Rituximab, blinatumomab, daratumumab, teclistamab |
| Mismatch repair deficiency (dMMR) or microsatellite instability-high | IHC, PCR, NGS | Immune checkpoint inhibitors (tumor-agnostic) |

Several approvals are **tumor-agnostic**: *NTRK* fusions, *RET* fusions, *BRAF* V600E (with a BRAF/MEK combination), dMMR or MSI-H and tumor mutational burden-high (checkpoint inhibitors), and HER2 IHC 3+ (T-DXd). Effects can still differ by tissue because context matters, for example the colorectal feedback activation described for BRAF inhibition.

**Circulating tumor DNA (ctDNA)** in plasma allows genotyping when tissue is limited, tracking of resistance mutations, and assessment of molecular residual disease. A negative plasma result does not exclude a mutation, because tumors differ in DNA shedding, so tissue testing is often needed when plasma is negative.

---

### Resistance to Targeted Therapy

```mermaid
flowchart LR
    T["Targeted therapy"] --> R["Resistance emerges"]
    R --> ON["On-target: gatekeeper or solvent-front mutations, target amplification"]
    R --> BY["Bypass signaling: MET or HER2 amplification, RAS mutation, feedback reactivation"]
    R --> PL["Lineage plasticity: small-cell transformation, EMT"]
    R --> DT["Drug-tolerant persister cells"]
    R --> PK["Pharmacokinetic or sanctuary: efflux, CNS penetration"]
    ON --> S1["Next-generation inhibitor"]
    BY --> S2["Rational combination"]
    PL --> S3["Re-biopsy and histology-directed therapy"]
    DT --> S4["Early combination or intermittent strategies (investigational)"]
    PK --> S5["CNS-penetrant agent or local therapy"]
```

| Mechanism | Examples |
| --- | --- |
| Gatekeeper mutation | BCR-ABL1 T315I, EGFR T790M. A "gatekeeper" residue controls access to a hydrophobic pocket of the kinase, and substitution blocks drug binding while preserving kinase activity. |
| Solvent-front or covalent-site mutation | ALK G1202R, EGFR C797S, BTK C481S |
| Target amplification or splice variants | *BRAF* amplification, AR-V7 in prostate cancer |
| Bypass pathway activation | MET or HER2 amplification in EGFR-mutant lung cancer, *KRAS* mutations in anti-EGFR resistance in colorectal cancer |
| Feedback reactivation | EGFR reactivation after BRAF inhibition in colorectal cancer, MAPK rebound after KRAS G12C inhibition |
| Lineage plasticity | Transformation of EGFR-mutant adenocarcinoma to small cell histology, neuroendocrine transformation in prostate cancer |
| Antigen loss or modulation | Loss of CD19 after blinatumomab, HER2 heterogeneity, target downregulation after ADC exposure |
| Drug-tolerant persisters | Small populations surviving through reversible, non-genetic states from which genetic resistance can arise |
| Pharmacokinetic and sanctuary sites | Low CNS exposure for older kinase inhibitors, efflux, drug interactions |
| Tumor heterogeneity | Preexisting resistant subclones selected by therapy |

Strategies include sequential next-generation inhibitors (EGFR first through third generation), upfront combination therapy, adding chemotherapy to targeted therapy to delay resistance, vertical pathway blockade (BRAF plus MEK), monitoring with ctDNA, and local therapy for oligoprogression (limited progression at a few sites).

**Key Points**

- Targeted therapy resistance is often predictable and mechanism-specific, so repeat molecular profiling at progression guides next steps.
- Resistance involves genetic and non-genetic routes, and the same tumor can contain several mechanisms at once.
- Rational combinations aim to anticipate resistance, but added toxicity limits many pairings.

---

### Toxicities of Targeted Therapy

| Class or drug | Typical toxicities and notes |
| --- | --- |
| EGFR inhibitors (small molecule or antibody) | Acneiform rash, diarrhea, paronychia, mucositis. Rash correlates with exposure and sometimes with benefit. Hypomagnesemia with antibodies. Osimertinib: rare interstitial lung disease and QT effects. |
| VEGF pathway inhibitors | Hypertension, proteinuria, hemorrhage, arterial and venous thrombosis, delayed wound healing, GI perforation (bevacizumab), hand-foot skin reaction (multikinase TKIs), hypothyroidism (sunitinib) |
| HER2-directed agents | Reduced left ventricular ejection fraction (trastuzumab, pertuzumab), diarrhea (lapatinib, neratinib, tucatinib), interstitial lung disease (T-DXd) |
| BCR-ABL inhibitors | Imatinib: edema, nausea, myalgias. Dasatinib: pleural effusion, thrombocytopenia. Nilotinib: QT prolongation, hyperglycemia, vascular events. Ponatinib: arterial occlusive events, hypertension, pancreatitis. |
| BRAF and MEK inhibitors | Fever (pyrexia), rash, photosensitivity (vemurafenib), cutaneous squamous cell carcinoma (BRAF inhibitor alone), serous retinopathy, cardiomyopathy (MEK) |
| KRAS G12C inhibitors | Diarrhea, nausea, hepatotoxicity, with distinct profiles per drug |
| CDK4/6 inhibitors | Neutropenia (palbociclib, ribociclib), QT prolongation (ribociclib), diarrhea (abemaciclib), thromboembolism and interstitial lung disease (rare) |
| PI3K, AKT, mTOR inhibitors | Hyperglycemia (alpelisib, capivasertib), rash, diarrhea, stomatitis and pneumonitis (everolimus) |
| ALK, ROS1, NTRK inhibitors | Visual disturbances, bradycardia (crizotinib), CNS effects, hyperlipidemia, weight gain (lorlatinib), edema, dizziness |
| BTK inhibitors | Atrial fibrillation, bleeding, hypertension, infection, with differences between agents |
| BCL-2 inhibitors | Tumor lysis syndrome, neutropenia |
| PARP inhibitors | Anemia, thrombocytopenia, nausea, fatigue, rare myeloid neoplasms |
| Proteasome inhibitors | Neuropathy (bortezomib), cardiac and renal events (carfilzomib), herpes zoster (reactivation, antiviral prophylaxis) |
| Rituximab and other CD20 antibodies | Infusion reactions, hepatitis B reactivation, prolonged B-cell depletion |
| T-cell engagers | Cytokine release syndrome, neurotoxicity, infections |
| ADCs | Payload-related toxicities such as neuropathy, neutropenia, ocular and skin events |

Most targeted drugs also carry **drug-interaction** issues (CYP3A4, P-glycoprotein, acid-suppressing drugs that reduce absorption of some kinase inhibitors), **QT prolongation** risk for several agents, and **embryo-fetal toxicity**. Dose modification is typically managed by dose holds and reductions according to the label.

---

### Combining Chemotherapy, Targeted Therapy, and Immunotherapy

| Combination | Rationale | Example setting |
| --- | --- | --- |
| Chemotherapy plus antibody | Complementary cytotoxicity and targeted effect | Rituximab with CHOP, trastuzumab with taxane-based chemotherapy |
| Chemotherapy plus kinase inhibitor | Delays resistance in oncogene-driven disease | EGFR inhibitor with platinum-pemetrexed in selected NSCLC |
| Targeted agent plus endocrine therapy | Overcome endocrine resistance | CDK4/6 inhibitors with endocrine therapy in breast cancer |
| Dual pathway blockade | Reduce escape | BRAF plus MEK inhibitors, HER2 dual antibody blockade |
| Chemotherapy plus immune checkpoint inhibitors | Chemotherapy can induce **immunogenic cell death** (exposure of calreticulin, release of ATP and HMGB1), reduce immunosuppressive cells, and release antigens | First-line NSCLC and other cancers |
| Targeted therapy plus immunotherapy | Complementary mechanisms, but toxicity can be higher | Selected combinations, such as VEGF inhibitors with checkpoint inhibitors in renal and hepatocellular carcinoma |

A caution on sequence: some targeted agents given shortly before or after certain immunotherapies have been associated with increased toxicity (for example hepatotoxicity or pneumonitis in some combinations), so timing matters. Check current labels and guidelines.

---

### Response Assessment and Clinical Endpoints

#### RECIST 1.1

Solid tumor imaging response uses the **Response Evaluation Criteria in Solid Tumors (RECIST 1.1)**, based on the sum of longest diameters of up to five target lesions (with a maximum of two per organ).

| Category | Definition (simplified) |
| --- | --- |
| Complete response (CR) | Disappearance of all target and non-target lesions, with lymph nodes below 10 mm in short axis |
| Partial response (PR) | At least a 30% decrease in the sum of diameters from baseline |
| Progressive disease (PD) | At least a 20% increase in the sum of diameters from the smallest sum on study (nadir) **and** at least a 5 mm absolute increase, or unequivocal non-target progression or new lesions |
| Stable disease (SD) | Neither PR nor PD |

Other tools include lymphoma criteria (Lugano, using PET), hematologic response criteria, molecular response in CML, minimal residual disease (MRD) in leukemia and myeloma, and pathologic complete response after neoadjuvant therapy. Immune-related criteria exist because immunotherapies can show atypical response patterns.

**Example**

The following code classifies response over serial scans using simplified RECIST logic (sum of target lesion diameters in mm, no new lesions or non-target progression assumed):

```python
baseline = 75.0
visits = [("week 6", 60.0), ("week 12", 50.0), ("week 18", 45.0), ("week 24", 58.0)]

nadir = baseline
print(f"baseline: sum={baseline:.0f} mm")
for label, s in visits:
    vs_baseline = (s - baseline) / baseline * 100
    vs_nadir = (s - nadir) / nadir * 100
    if s == 0:
        resp = "CR"
    elif vs_nadir >= 20 and (s - nadir) >= 5:
        resp = "PD"
    elif vs_baseline <= -30:
        resp = "PR"
    else:
        resp = "SD"
    print(f"{label}: sum={s:.0f} mm, vs baseline {vs_baseline:+.1f}%, vs nadir {vs_nadir:+.1f}%, {resp}")
    nadir = min(nadir, s)
```

**Output**

```plaintext
baseline: sum=75 mm
week 6: sum=60 mm, vs baseline -20.0%, vs nadir -20.0%, SD
week 12: sum=50 mm, vs baseline -33.3%, vs nadir -16.7%, PR
week 18: sum=45 mm, vs baseline -40.0%, vs nadir -10.0%, PR
week 24: sum=58 mm, vs baseline -22.7%, vs nadir +28.9%, PD
```

The patient reaches a partial response at week 12, and progression is declared at week 24 because the sum rose more than 20% above the nadir (45 mm) with an absolute increase of 13 mm, even though it remains below baseline. Real RECIST assessments also account for lymph node size, non-target lesions, new lesions, and confirmation requirements in some trials.

#### Clinical Trial Endpoints

| Endpoint | Meaning | Notes |
| --- | --- | --- |
| Overall survival (OS) | Time from randomization to death from any cause | Gold standard, but needs long follow-up and is affected by later therapies |
| Progression-free survival (PFS) | Time to progression or death | Common surrogate, with variable correlation with OS across settings |
| Objective response rate (ORR) | Fraction with CR or PR | Used in early-phase and single-arm studies |
| Duration of response (DoR) | Time from response to progression | Important for targeted agents |
| Disease-free survival (DFS) and event-free survival (EFS) | After curative-intent therapy | Used in adjuvant and neoadjuvant trials |
| Pathologic complete response (pCR) | No residual invasive cancer at surgery | Prognostic in some settings (for example breast cancer) |
| Patient-reported outcomes and quality of life | Symptom and function measures | Essential complements |

The **hazard ratio (HR)** compares instantaneous event rates between arms. An HR of 0.70 corresponds to a 30% lower hazard in the experimental arm at any time, assuming proportional hazards. It does not directly state the improvement in median survival time. Survival curves are usually estimated by the Kaplan-Meier method.

---

### Quantitative Models

#### Simulating Fractional Cell Kill with a Resistant Subpopulation

The following sketch combines a sensitive population killed by each cycle with a small drug-resistant population that is unaffected. It illustrates why a tumor can shrink dramatically, reach a nadir, and then regrow as the resistant fraction takes over. The numbers are invented for illustration.

**Example**

```python
S, R = 1e9, 1e3              # sensitive and resistant cell numbers (R0 = 1e-6 of total)
survive_S = 0.01             # sensitive cells: 2-log kill per cycle, net of regrowth
growth_R = 2.0               # resistant cells: unaffected, modest net growth per cycle

print(f"{'cycle':>5} {'sensitive':>10} {'resistant':>10} {'total':>10} {'R fraction':>10}")
for cycle in range(6):
    total = S + R
    print(f"{cycle:>5} {S:>10.2e} {R:>10.2e} {total:>10.2e} {R/total:>10.4%}")
    S *= survive_S
    R *= growth_R
```

**Output**

```plaintext
cycle  sensitive  resistant      total R fraction
    0   1.00e+09   1.00e+03   1.00e+09    0.0001%
    1   1.00e+07   2.00e+03   1.00e+07    0.0200%
    2   1.00e+05   4.00e+03   1.04e+05    3.8462%
    3   1.00e+03   8.00e+03   9.00e+03   88.8889%
    4   1.00e+01   1.60e+04   1.60e+04   99.9375%
    5   1.00e-01   3.20e+04   3.20e+04   99.9997%
```

Total tumor burden falls about five orders of magnitude, reaching a minimum at cycle 3, then rises as resistant cells dominate. If no resistant cells were present, the expected number of surviving sensitive cells at cycle 5 would be 0.1, giving $P(\text{cure}) \approx e^{-0.1} \approx 0.905$. The model ignores heterogeneity within each group, interactions, and spatial effects.

#### Dose-Response and the Hill Equation

Fractional inhibition by a drug at concentration $C$ is often modeled with the Hill equation:

$$E = E_{max}\,\frac{C^{h}}{IC_{50}^{h} + C^{h}}$$

where $IC_{50}$ is the concentration giving half-maximal effect and $h$ is the Hill slope (steepness). For $E_{max}=1$, $IC_{50}=100$ nM, $h=1.5$, and $C=400$ nM:

$$E = \frac{4^{1.5}}{1 + 4^{1.5}} = \frac{8}{9} \approx 0.889$$

This corresponds to about 89% inhibition at four times the $IC_{50}$. In cell culture, $IC_{50}$ depends on assay duration, cell density, medium, and readout, so values from different laboratories are not always comparable.

#### Drug Combination Effects

Two reference models define "no interaction":

- **Bliss independence:** Fractional effects $E_A$ and $E_B$ (expressed as fractions between 0 and 1) combine as independent probabilities, so the expected combined effect is $E_{AB} = E_A + E_B - E_A E_B$. Observed effects above that suggest synergy.
- **Loewe additivity:** Based on dose equivalence, quantified by the combination index $CI = \frac{d_1}{D_1} + \frac{d_2}{D_2}$, where $d_i$ are the doses of each drug in the combination producing a given effect and $D_i$ are the single-agent doses producing that same effect. $CI<1$ indicates synergy, $CI=1$ additivity, and $CI>1$ antagonism.

The two frameworks can disagree for the same data, and synergy in vitro does not guarantee clinical benefit.

**Example**

```python
def bliss_expected(ea, eb):
    """Expected combined fractional effect under Bliss independence."""
    return ea + eb - ea * eb

ea, eb, observed = 0.40, 0.50, 0.85
expected = bliss_expected(ea, eb)
excess = observed - expected
print(f"Expected = {expected:.2f}, Observed = {observed:.2f}, Bliss excess = {excess:+.2f}")
print("Interpretation:", "synergy" if excess > 0 else "no synergy")
```

**Output**

```plaintext
Expected = 0.70, Observed = 0.85, Bliss excess = +0.15
Interpretation: synergy
```

In this synthetic experiment, drug A alone inhibits 40% and drug B alone 50%, so independence predicts 70%. The observed 85% exceeds this by 15 percentage points. Real analyses use dose matrices, replicates, and statistical testing.

#### Dose Calculation Illustration

The following code demonstrates the BSA and Calvert formulas for educational purposes only. It is not a clinical dosing tool.

**Example**

```python
import math

def mosteller_bsa(height_cm, weight_kg):
    return math.sqrt(height_cm * weight_kg / 3600)

def calvert_dose(target_auc, gfr, gfr_cap=125.0):
    """Carboplatin dose in mg using the Calvert formula with a GFR cap."""
    return target_auc * (min(gfr, gfr_cap) + 25)

bsa = mosteller_bsa(170, 70)
print(f"BSA = {bsa:.2f} m2")
print(f"Hypothetical drug at 75 mg/m2 -> {75 * bsa:.1f} mg")
print(f"Calvert AUC 5, GFR 90 -> {calvert_dose(5, 90):.0f} mg")
print(f"Calvert AUC 5, GFR 140 (capped at 125) -> {calvert_dose(5, 140):.0f} mg")
```

**Output**

```plaintext
BSA = 1.82 m2
Hypothetical drug at 75 mg/m2 -> 136.4 mg
Calvert AUC 5, GFR 90 -> 575 mg
Calvert AUC 5, GFR 140 (capped at 125) -> 750 mg
```

The GFR cap prevents very high estimated clearance from producing an excessive dose. Practice varies in how GFR is estimated (for example, creatinine assay standardization and formula choice), and institutional policies also cap total dose.

---

### Preclinical Evaluation and Drug Development

| Stage | Methods and goals |
| --- | --- |
| Target identification | Genomics (recurrent mutations, amplifications, fusions), functional genomics (CRISPR and RNAi screens, large dependency maps such as DepMap), synthetic lethal screens |
| In vitro pharmacology | Cell viability assays (ATP-based, resazurin, tetrazolium), clonogenic survival, apoptosis and cell cycle assays, kinase profiling to define selectivity, biochemical potency (IC50) versus cellular potency |
| Complex models | 3D spheroids, patient-derived organoids, co-cultures with immune and stromal cells |
| In vivo models | Cell line xenografts, **patient-derived xenografts (PDX)**, genetically engineered mouse models, and humanized or syngeneic models for immunotherapy |
| PK/PD | Exposure, target engagement, pharmacodynamic biomarkers (for example phospho-ERK inhibition for MEK inhibitors), and therapeutic window |
| Phase I | Dose escalation (traditional 3+3 or model-based designs such as BOIN). Historically aimed at the maximum tolerated dose (MTD). For targeted agents, the optimal biological dose can be below the MTD, and FDA's Project Optimus encourages randomized dose optimization. |
| Phase II | Activity signals (ORR, PFS), biomarker-defined cohorts, basket trials (one drug, many tumor types sharing a biomarker) |
| Phase III | Randomized comparison against standard therapy, using OS or surrogate endpoints. Accelerated approval can rest on surrogate endpoints with confirmatory trials required. |
| Post-marketing | Real-world safety, combination studies, new indications |

**Key Points**

- Models inform but do not replace clinical testing, because many preclinical successes fail in patients.
- Targeted agents need dose selection based on target inhibition and tolerability as well as MTD.
- Biomarker-defined (basket and umbrella) trial designs fit rare molecular subsets.

---

### Special Populations and Practical Considerations

- **Older adults:** Reduced organ reserve and comorbidity raise toxicity risk. Geriatric assessment can guide dose and regimen choices.
- **Renal and hepatic impairment:** Dose adjustments are drug-specific (carboplatin by GFR, vinca alkaloids and taxanes by bilirubin).
- **Pregnancy and fertility:** Most agents are teratogenic. Effective contraception is advised, and fertility preservation should be discussed before therapy.
- **Pediatric oncology:** Combination chemotherapy achieves high cure rates for many pediatric cancers, with long-term follow-up for late effects such as cardiomyopathy, secondary cancers, neurocognitive effects, and growth issues.
- **Adherence to oral therapy:** Targeted drugs are often taken at home for months or years, so adherence, interactions, and toxicity self-management matter.
- **Financial and access issues:** Cost, access to molecular testing, and supply of drugs vary between health systems.

---

### Common Misconceptions

- **"Chemotherapy only kills cancer cells."** It also harms normal rapidly dividing cells, which explains many toxicities. Its selectivity is partial.
- **"Targeted therapy is chemotherapy without side effects."** Targeted drugs have distinct, sometimes serious toxicities, including on-target effects in normal tissues.
- **"Targeted drugs cure advanced cancer."** Most produce responses that are eventually overcome by resistance, with exceptions in some diseases such as CML where long-term control is common.
- **"Resistance means the drug stopped working because the body got used to it."** Resistance reflects selection of preexisting or newly arising tumor cell variants and adaptive cell states, not tolerance in the patient.
- **"A larger tumor shrinkage always means longer survival."** Response rate and survival are correlated in some settings but not all, which is why trials report multiple endpoints.
- **"Every driver mutation is targetable."** Many drivers (for example, *TP53* loss) lack effective drugs, and targetability depends on structure, biology, and tissue context.
- **"A negative ctDNA result rules out the mutation."** Shedding varies, so false negatives occur, and tissue testing may still be required.
- **"Higher dose is always better."** Beyond a threshold, toxicity increases without proportional benefit, and for targeted agents the lower dose that saturates target inhibition may be optimal.

---

### Conclusion

**Conclusion**

Cytotoxic chemotherapy and targeted therapy represent complementary approaches to systemic cancer treatment. Chemotherapy exploits proliferation and DNA repair vulnerabilities, with quantitative principles such as fractional cell kill, regrowth kinetics, combination logic, and cell-cycle specificity guiding its design, while its efficacy is limited by a narrow therapeutic index and diverse resistance mechanisms. Targeted therapy exploits oncogene addiction and synthetic lethality, using kinase inhibitors, antibodies, antibody-drug conjugates, bispecifics, endocrine agents, and DNA damage response inhibitors selected by biomarkers. Both classes face resistance, which targeted therapy often reveals as specific, trackable genetic and non-genetic changes. Modern practice relies on molecular profiling, rational combinations and sequencing, careful toxicity management, and standardized response assessment, and increasingly integrates immunotherapy. Because indications, doses, and evidence evolve quickly, treatment decisions should be based on current guidelines and prescribing information.

---

**Related Topics**

- Cancer drug resistance and tumor evolution
- Oncogenes, tumor suppressors, and oncogene addiction
- DNA damage response and repair pathways
- PARP inhibitors and synthetic lethality
- Receptor tyrosine kinase and MAPK signaling
- Antibody-drug conjugate design and bispecific antibodies
- Cancer immunotherapy and checkpoint blockade
- Endocrine therapy in breast and prostate cancer
- Pharmacogenomics in oncology
- Biomarkers, companion diagnostics, and liquid biopsy
- Clinical trial design and endpoints in oncology
- Supportive care, toxicity management, and survivorship