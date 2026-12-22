## Transplantation Immunology


### Overview

Transplantation immunology studies how the immune system recognizes, responds to, and can be manipulated to accept or reject tissues and organs transferred from one individual (or species) to another. It integrates population genetics (MHC/HLA polymorphism), cellular immunology (T cell, B cell, NK cell, and innate responses), pharmacology (immunosuppression), and clinical medicine (organ, tissue, and hematopoietic cell transplantation).

**Key Points**

- The principal barrier to transplantation between genetically non-identical individuals is **alloimmunity**: immune responses directed at polymorphic donor proteins, chiefly the **Major Histocompatibility Complex (MHC)**, called **Human Leukocyte Antigen (HLA)** in humans.
- Rejection can be mediated by T cells, antibodies, complement, NK cells, and innate effectors, and it can occur over timescales from minutes to years.
- Modern transplantation depends on lifelong, broad **immunosuppression** for most recipients. This trades rejection risk against infection, malignancy, and metabolic toxicity.
- **Tolerance** (donor-specific unresponsiveness without ongoing global immunosuppression) is the central long-term goal of the field.
- Clinical protocols, thresholds, and drug regimens vary by institution, organ type, and jurisdiction. The values below are representative, not prescriptive.

### Historical Milestones

| Period | Contribution |
| --- | --- |
| 1940s | Medawar and colleagues showed that skin graft rejection is an immunological process, with accelerated "second-set" rejection of repeat grafts demonstrating memory and specificity |
| 1936–1950s | Gorer and Snell identified the murine H-2 (MHC) locus as governing graft rejection |
| 1953 | Billingham, Brent, and Medawar demonstrated acquired immunological tolerance after neonatal exposure to donor cells |
| 1954 | First successful human kidney transplant, between identical twins (Murray) |
| 1958–1960s | Dausset and others described human leukocyte antigens, and HLA typing began to guide matching |
| 1960s | Azathioprine plus corticosteroids became the first effective maintenance regimen |
| 1978–1983 | Cyclosporine introduced, dramatically improving short-term graft survival |
| 1990s–2000s | Tacrolimus, mycophenolate, sirolimus, and anti-IL-2R antibodies entered clinical use |
| 2011 | Belatacept, a costimulation blocker, was approved for kidney transplantation |
| 2020s | Gene-edited pig xenotransplantation reached first-in-human clinical use |

### Classification of Grafts

Grafts are classified by the genetic relationship between donor and recipient:

| Term | Definition | Immunological consequence |
| --- | --- | --- |
| **Autograft** | Tissue moved within the same individual | No rejection |
| **Isograft (syngeneic graft)** | Between genetically identical individuals (identical twins, inbred mouse strains) | No alloimmune rejection |
| **Allograft** | Between genetically different members of the same species | Alloimmune rejection unless suppressed |
| **Xenograft** | Between different species | Strong rejection, including pre-formed natural antibody and complement-mediated injury |

Grafts are also described by anatomical placement. An **orthotopic** graft is placed in the anatomically normal location (heart, liver). A **heterotopic** graft is placed elsewhere (a kidney in the iliac fossa). Donor sources include **deceased donors** (brain-dead or circulatory-death) and **living donors** (related or unrelated).

### Genetic Basis of Histocompatibility

#### The MHC/HLA Region

The human MHC is located on chromosome 6p21.3 and spans roughly 3.6 Mb. It encodes the most polymorphic genes known in humans.

**Class I molecules (HLA-A, -B, -C)**

- Heterodimers of a polymorphic α heavy chain and invariant β2-microglobulin.
- Expressed on essentially all nucleated cells.
- Present peptides of about 8–10 amino acids, typically derived from cytosolic proteins, to CD8+ T cells.

**Class II molecules (HLA-DR, -DQ, -DP)**

- Heterodimers of α and β chains, both transmembrane.
- Constitutively expressed on professional antigen-presenting cells (dendritic cells, macrophages, B cells) and inducible on endothelium and some epithelium by inflammation (e.g., IFN-γ).
- Present peptides of about 13–25 amino acids, typically derived from extracellular proteins, to CD4+ T cells.

**Non-classical and related loci**

- MICA/MICB: stress-induced ligands for NKG2D, a target of alloantibodies in some patients.
- HLA-E, -F, -G: non-classical class I molecules with regulatory roles.
- Complement components (C2, C4, factor B) are encoded in the class III region.

#### Polymorphism, Nomenclature, and Inheritance

The IPD-IMGT/HLA database catalogs tens of thousands of HLA alleles. Allele names use colon-separated fields:

`HLA-A*02:01:01:01`

- Field 1 (`02`): allele group, roughly corresponding to the serological antigen.
- Field 2 (`01`): specific HLA protein.
- Field 3 (`01`): synonymous (silent) DNA substitutions.
- Field 4 (`01`): non-coding region variants.

HLA genes are tightly linked and inherited as a **haplotype** (one set from each parent). Each person has two haplotypes. For any two full siblings, the haplotype-sharing probabilities (ignoring recombination) are:

- 25% HLA-identical (share both haplotypes)
- 50% haploidentical (share one haplotype)
- 25% HLA-non-identical (share none)

$$P(\text{HLA-identical sibling}) = \left(\tfrac{1}{2}\right)^2 = 0.25$$

For a recipient with $n$ full siblings, the probability that at least one is HLA-identical is:

$$P(\ge 1\text{ identical}) = 1 - \left(\tfrac{3}{4}\right)^n$$

For $n = 3$ this is $1 - 0.4219 = 0.578$. Parents are always haploidentical to their children, barring recombination, which is rare within the region.

**Linkage disequilibrium** means that certain allele combinations occur together more often than chance predicts (e.g., the extended haplotype HLA-A1, B8, DR3 in people of European ancestry). This shapes donor-pool matching probabilities across populations.

#### Other Histocompatibility Systems

- **ABO blood group antigens** are expressed on red cells and also on vascular endothelium. ABO-incompatible transplantation traditionally causes hyperacute rejection through pre-formed isohemagglutinins (anti-A, anti-B IgM), although protocols using desensitization or A2 donors can permit ABO-incompatible transplants.
- **Minor histocompatibility antigens (miHAs)** are peptides from polymorphic non-MHC proteins presented on MHC. They drive slower rejection in HLA-identical transplants and are important in graft-versus-host disease (GVHD) and graft-versus-leukemia effects. Examples include H-Y (male-specific, Y-chromosome encoded) and HA-1/HA-2.
- **KIR/HLA interactions** between NK cell killer-cell immunoglobulin-like receptors and HLA class I influence NK-mediated alloreactivity, especially in haploidentical hematopoietic stem cell transplantation.

### Allorecognition: How Recipient T Cells See the Graft

Three pathways operate in transplantation.

**Direct pathway**

- Recipient T cell receptors (TCRs) recognize **intact donor MHC–peptide complexes** on donor cells, especially donor dendritic cells ("passenger leukocytes") that migrate to recipient lymphoid tissue.
- A large fraction of the T cell repertoire (commonly cited as roughly 1–10%) can respond to allogeneic MHC. This happens because TCRs selected to recognize self-MHC with foreign peptide can cross-react with allo-MHC, and because allo-MHC presents a diverse peptide set.
- It dominates **early acute cellular rejection**, and its importance is thought to decline as passenger leukocytes are depleted.

**Indirect pathway**

- Recipient antigen-presenting cells (APCs) take up donor proteins (including shed donor MHC), process them, and present donor-derived peptides on **self MHC class II**, activating CD4+ T cells.
- Resembles conventional antigen presentation, with a much lower precursor frequency than the direct pathway.
- Provides help to B cells for **alloantibody production** and is considered central to **chronic rejection**.

**Semi-direct pathway**

- Recipient APCs acquire intact donor MHC–peptide complexes (e.g., by trogocytosis or extracellular vesicle uptake, often called "cross-dressing") and present them to recipient T cells.
- It may allow one APC to stimulate both CD4+ and CD8+ cells in a linked fashion.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="800" height="400" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Allorecognition Pathways (svg_diagram)</text>
<text x="40" y="60" font-weight="bold" fill="#111111">1. Direct pathway</text>
<rect x="40" y="68" width="300" height="64" rx="8" fill="#fde8e8" stroke="#b33" />
<text x="190" y="94" text-anchor="middle" fill="#111111">Donor APC (passenger leukocyte)</text>
<text x="190" y="114" text-anchor="middle" fill="#111111">Intact donor MHC + peptide</text>
<line x1="340" y1="100" x2="458" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="92" text-anchor="middle" font-size="11" fill="#111111">TCR binding</text>
<rect x="460" y="68" width="300" height="64" rx="8" fill="#e8f0fd" stroke="#36a" />
<text x="610" y="94" text-anchor="middle" fill="#111111">Recipient CD4+ / CD8+ T cell</text>
<text x="610" y="114" text-anchor="middle" fill="#111111">Early acute cellular rejection</text>
<text x="40" y="160" font-weight="bold" fill="#111111">2. Indirect pathway</text>
<rect x="40" y="168" width="300" height="64" rx="8" fill="#e8fdf0" stroke="#3a6" />
<text x="190" y="194" text-anchor="middle" fill="#111111">Recipient APC</text>
<text x="190" y="214" text-anchor="middle" fill="#111111">Self MHC II + processed donor peptide</text>
<line x1="340" y1="200" x2="458" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="192" text-anchor="middle" font-size="11" fill="#111111">TCR binding</text>
<rect x="460" y="168" width="300" height="64" rx="8" fill="#e8f0fd" stroke="#36a" />
<text x="610" y="194" text-anchor="middle" fill="#111111">Recipient CD4+ T cell</text>
<text x="610" y="214" text-anchor="middle" fill="#111111">B cell help, chronic rejection</text>
<text x="40" y="260" font-weight="bold" fill="#111111">3. Semi-direct pathway</text>
<rect x="40" y="268" width="300" height="64" rx="8" fill="#fdf6e8" stroke="#b80" />
<text x="190" y="294" text-anchor="middle" fill="#111111">Recipient APC</text>
<text x="190" y="314" text-anchor="middle" fill="#111111">Acquired intact donor MHC (cross-dressing)</text>
<line x1="340" y1="300" x2="458" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="292" text-anchor="middle" font-size="11" fill="#111111">TCR binding</text>
<rect x="460" y="268" width="300" height="64" rx="8" fill="#e8f0fd" stroke="#36a" />
<text x="610" y="294" text-anchor="middle" fill="#111111">Recipient CD4+ / CD8+ T cell</text>
<text x="610" y="314" text-anchor="middle" fill="#111111">Linked help and cytotoxicity</text>
<text x="400" y="372" text-anchor="middle" font-size="12" fill="#111111">T cell activation also needs costimulation (CD28 with CD80/CD86) and cytokines (IL-2)</text>
</svg>

#### The Three-Signal Model of T Cell Activation

T cell activation, and therefore the targets of immunosuppressive drugs, is conventionally described in three signals:

1. **Signal 1:** TCR engagement of MHC–peptide, transduced via CD3 and the calcium–calcineurin–NFAT pathway.
2. **Signal 2:** Costimulation, principally CD28 on T cells binding CD80/CD86 on APCs. Without it, T cells may become anergic.
3. **Signal 3:** Cytokine signaling (e.g., IL-2 through the IL-2 receptor), driving proliferation via mTOR and nucleotide synthesis.

### Innate Immunity and Ischemia–Reperfusion Injury

Transplanted organs experience ischemia during procurement and storage, followed by reperfusion. This induces:

- Release of damage-associated molecular patterns (DAMPs, e.g., HMGB1) that activate Toll-like receptors on graft and recipient cells.
- Complement activation, endothelial activation, neutrophil and macrophage infiltration, and upregulation of MHC and adhesion molecules.
- Increased immunogenicity of the graft, which raises the risk of **delayed graft function** and later rejection.

Long cold ischemia times and donation after circulatory death are associated with more ischemia–reperfusion injury. Hypothermic and normothermic **machine perfusion** are used to reduce injury and expand usable organs.

### Types of Rejection

#### Timeline and Pathophysiology

```mermaid
flowchart TD
    A["Graft reperfusion"] --> B{"Pre-formed DSA or ABO incompatibility?"}
    B -- "Yes" --> C["Hyperacute rejection (minutes to hours)"]
    B -- "No" --> D{"Memory T cells or low-level DSA?"}
    D -- "Yes" --> E["Accelerated rejection (days 2-5)"]
    D -- "No" --> F["Naive T cell priming in lymphoid tissue"]
    F --> G["Acute T cell-mediated and/or antibody-mediated rejection (days to months)"]
    E --> G
    G --> H["Chronic rejection and chronic allograft injury (months to years)"]
```

| Type | Typical timing | Principal mechanism | Hallmark features |
| --- | --- | --- | --- |
| **Hyperacute** | Minutes to hours | Pre-formed antibodies (anti-ABO, anti-HLA), complement activation | Endothelial injury, intravascular thrombosis, graft necrosis; irreversible |
| **Accelerated** | Days 2–5 | Memory T cells and/or low-titer pre-existing antibodies | Rapid cellular and humoral injury; often steroid-resistant |
| **Acute cellular (TCMR)** | Days to months (most often first 3–6 months) | CD4+ and CD8+ T cell infiltration, cytotoxicity, DTH | Tubulitis, interstitial inflammation, endothelialitis; responds to steroids or ATG |
| **Acute antibody-mediated (AMR)** | Any time, often early | De novo or pre-existing donor-specific antibody (DSA), complement and NK cell activation | Microvascular inflammation, C4d deposition, endothelial swelling |
| **Chronic** | Months to years | Cumulative immune injury, chronic AMR, indirect-pathway CD4+ help, plus non-immune factors | Fibrosis, vasculopathy, graft atrophy; poorly responsive to therapy |

#### Effector Mechanisms

- **CD8+ cytotoxic T lymphocytes** kill graft cells via perforin/granzyme and Fas–FasL.
- **CD4+ Th1 cells** release IFN-γ and TNF, driving delayed-type hypersensitivity, macrophage activation, and MHC upregulation.
- **Th17 cells** and neutrophil recruitment contribute in some settings (notably lung transplants).
- **Alloantibodies** bind graft endothelium and activate the classical complement pathway (C1q → C4d, C3, membrane attack complex). They also recruit NK cells and macrophages via Fc receptors (antibody-dependent cellular cytotoxicity), and they can signal directly to activate endothelial cells.
- **NK cells** may attack cells with "missing self" (reduced donor/recipient HLA class I recognition) and participate in AMR.
- **Regulatory T cells (Tregs)** and regulatory B cells counterbalance these effectors.

#### Heterologous Immunity

Memory T cells generated by prior exposure to viruses (e.g., CMV, EBV) can cross-react with allo-MHC. This may explain why some patients have pre-existing alloreactive memory without prior transplants, pregnancies, or transfusions, and why memory-driven rejection is more resistant to standard induction.

#### Banff Classification (Kidney Allograft Pathology)

The Banff schema is the international standard for histological grading of kidney transplant biopsies, updated periodically.

- **Antibody-mediated rejection (AMR)** typically requires: (1) histological evidence of acute or chronic tissue injury, (2) evidence of current or recent antibody interaction with endothelium (e.g., C4d staining or moderate microvascular inflammation), and (3) serological evidence of DSA (or equivalent molecular evidence).
- **T cell-mediated rejection (TCMR)** is graded by the lesion scores for tubulitis (**t**), interstitial inflammation (**i**), and intimal arteritis (**v**). Grades include borderline, IA, IB, IIA, IIB, and III (transmural arteritis or arterial fibrinoid necrosis).
- Chronic active TCMR and chronic active AMR are recognized categories, alongside interstitial fibrosis and tubular atrophy (IFTA).

### Pre-Transplant Immunological Assessment

#### Compatibility Testing

1. **ABO typing** of donor and recipient. ABO compatibility follows blood-transfusion rules (with exceptions for desensitization or A2-to-O/B transplants).
2. **HLA typing** of donor and recipient. Methods include serological typing (historical), sequence-specific oligonucleotide probes (SSO), sequence-specific primer PCR (SSP), and **next-generation sequencing (NGS)**, which provides high-resolution allele-level data.
3. **Screening for anti-HLA antibodies** using solid-phase assays (e.g., Luminex single-antigen beads, SAB). Results are reported as mean fluorescence intensity (MFI), with positivity thresholds that differ among laboratories.
4. **Crossmatching** (detecting recipient antibodies reactive to donor cells):
   - **Complement-dependent cytotoxicity (CDC) crossmatch:** recipient serum plus donor lymphocytes plus complement. A positive result indicates complement-fixing antibody and generally contraindicates transplant.
   - **Flow cytometric crossmatch (FCXM):** more sensitive; can detect non-complement-fixing antibody.
   - **Virtual crossmatch:** compares recipient DSA profile (unacceptable antigens) with donor HLA type computationally, without live cells.

#### Sensitization Metrics

Sensitization arises from previous transplants, pregnancy, or transfusion. The **panel reactive antibody (PRA)** and its refined version, the **calculated PRA (cPRA)**, estimate the fraction of potential donors that a candidate would be incompatible with:

$$\text{cPRA} = \frac{N_{\text{donors carrying} \ge 1 \text{ unacceptable antigen}}}{N_{\text{donor pool}}} \times 100\%$$

A cPRA of 98–100% indicates very limited donor availability. Many allocation systems give priority points to highly sensitized candidates. Real cPRA calculations use population haplotype frequencies from national donor registries rather than simple counts.

#### HLA Mismatch Scoring

Kidney matching has traditionally counted mismatches at HLA-A, -B, and -DR (0–6 total), because matching at HLA-DR has been associated with the strongest benefit. For example, a "0-ABDR mismatch" kidney has no mismatches at those loci. For other organs (heart, lung, liver), prospective HLA matching is limited by short ischemic tolerance and urgency.

Beyond antigen-level matching, **eplet** (functional epitope) matching and **predicted indirectly recognizable HLA epitopes (PIRCHE)** are being evaluated as finer-grained predictors of de novo DSA formation. Evidence for routine clinical superiority is still evolving.

**Example**

A toy mismatch and cPRA calculation:

```python
RECIPIENT = {"A": {"2", "24"}, "B": {"7", "44"}, "DR": {"4", "15"}}
DONOR     = {"A": {"2", "3"},  "B": {"7", "8"},  "DR": {"4", "17"}}

def mismatches(donor, recipient):
    """Count donor antigens absent from the recipient, per locus."""
    return {locus: len(donor[locus] - recipient[locus]) for locus in donor}

mm = mismatches(DONOR, RECIPIENT)
print(mm, sum(mm.values()))

def cpra(donor_pool, unacceptable):
    """Percent of donors carrying at least one unacceptable antigen."""
    hits = sum(1 for d in donor_pool if d & unacceptable)
    return 100 * hits / len(donor_pool)

pool = [
    {"A2", "B7", "DR4"},
    {"A3", "B8", "DR17"},
    {"A24", "B44", "DR15"},
    {"A1", "B57", "DR7"},
    {"A2", "B35", "DR11"},
]
print(cpra(pool, {"A24", "DR17"}))
```

**Output**



```
{'A': 1, 'B': 1, 'DR': 1} 3
40.0
```

This is a simplified teaching model. Real software handles homozygosity, allele-level resolution, antibody strength (MFI), and haplotype-frequency-based donor pool simulation.

#### Desensitization

For highly sensitized or ABO-incompatible candidates, strategies include plasmapheresis or immunoadsorption to remove antibodies, IVIG, anti-CD20 therapy (rituximab), proteasome inhibitors (bortezomib), complement inhibitors (eculizumab), and IgG-cleaving enzymes (imlifidase; regulatory status varies by region). Paired kidney exchange and national allocation priority are alternatives that avoid desensitization.

### Immunosuppression

#### Phases of Therapy

- **Induction:** intense immunosuppression around the time of transplant, to blunt initial T cell activation.
- **Maintenance:** long-term regimen to prevent rejection, usually combining 2–3 agents with different mechanisms.
- **Anti-rejection treatment:** high-dose steroids, T cell depletion, or antibody-targeted therapy when rejection occurs.

#### Drug Classes

| Class | Examples | Mechanism | Principal adverse effects |
| --- | --- | --- | --- |
| **Corticosteroids** | Prednisone, methylprednisolone | Bind glucocorticoid receptor; suppress NF-κB and cytokine gene transcription; lymphocyte apoptosis | Hyperglycemia, bone loss, hypertension, weight gain, infection |
| **Calcineurin inhibitors (CNIs)** | Tacrolimus (via FKBP12), cyclosporine (via cyclophilin) | Inhibit calcineurin, preventing NFAT dephosphorylation and reducing IL-2 gene transcription (Signal 1) | Nephrotoxicity, neurotoxicity, hypertension, new-onset diabetes (tacrolimus), hirsutism and gingival hyperplasia (cyclosporine) |
| **Antiproliferatives** | Mycophenolate mofetil/mycophenolic acid; azathioprine | Mycophenolate inhibits IMPDH, depleting guanosine nucleotides needed by lymphocytes (which rely on de novo purine synthesis); azathioprine is a purine analog | GI intolerance, leukopenia; teratogenic risk (mycophenolate) |
| **mTOR inhibitors** | Sirolimus, everolimus | FKBP12 complexes inhibit mTOR, blocking IL-2-driven proliferation (Signal 3) | Hyperlipidemia, impaired wound healing, proteinuria, mouth ulcers, cytopenias |
| **Costimulation blockade** | Belatacept (CTLA-4–Ig) | Binds CD80/CD86, blocking CD28 costimulation (Signal 2) | Post-transplant lymphoproliferative disorder (PTLD), particularly in EBV-seronegative recipients, where use is contraindicated |
| **Anti-IL-2 receptor** | Basiliximab | Blocks CD25 on activated T cells | Generally well tolerated |
| **T cell-depleting antibodies** | Rabbit anti-thymocyte globulin (ATG); alemtuzumab (anti-CD52) | Deplete lymphocytes | Cytokine release, leukopenia, infection, malignancy |
| **B cell/antibody-directed** | Rituximab (anti-CD20), IVIG, plasmapheresis, eculizumab (anti-C5) | Reduce B cells, antibody levels, or complement activity | Infection, infusion reactions, meningococcal risk with complement inhibition |

**Practical considerations**

- CNIs have a narrow therapeutic index and require **therapeutic drug monitoring** (trough concentration). Their levels are altered by CYP3A4 and P-glycoprotein interactions (e.g., azole antifungals raise levels, rifampin lowers them) and by genetic variation (e.g., CYP3A5 polymorphisms affect tacrolimus dosing).
- Regimens are individualized by organ, immunological risk (sensitization, mismatch), infection history, and comorbidities. Practices such as steroid avoidance or CNI minimization vary across centers.

### Complications of Immunosuppression

- **Opportunistic infections:** CMV, EBV, BK polyomavirus (BK nephropathy in kidney recipients), *Pneumocystis jirovecii*, fungal infections, and reactivated latent infections. Prophylaxis (e.g., valganciclovir, trimethoprim–sulfamethoxazole) is common but protocol-dependent.
- **Malignancy:** increased rates of skin cancers (especially squamous cell carcinoma) and virus-associated tumors, including PTLD (usually EBV-driven B cell proliferation).
- **Cardiovascular and metabolic disease:** hypertension, dyslipidemia, and post-transplant diabetes.
- **Drug-specific organ toxicity:** CNI nephrotoxicity contributes to chronic allograft dysfunction in kidney and non-kidney recipients.

### Graft-Versus-Host Disease (GVHD)

GVHD occurs when immunocompetent donor T cells in a graft (most commonly hematopoietic stem cell transplants) recognize the recipient's tissues as foreign.

**Billingham criteria (requirements)**

1. The graft contains immunologically competent cells.
2. The recipient expresses antigens absent in the donor.
3. The recipient cannot mount an effective immune response against the graft cells.

#### Pathophysiology (Three-Phase Model)

```mermaid
flowchart LR
    A["Phase 1: Conditioning injury releases DAMPs and inflammatory cytokines"] --> B["Phase 2: Host APC activation and donor T cell priming and expansion"]
    B --> C["Phase 3: Effector phase - cytotoxicity and cytokine injury to skin, liver, gut"]
    C --> D["Chronic GVHD: fibrosis, autoimmune-like features"]
```

#### Clinical Forms

- **Acute GVHD:** classically within the first 100 days, though definitions are now more flexible. It involves skin (rash), liver (hyperbilirubinemia), and gastrointestinal tract (diarrhea), and is staged and graded by organ involvement.
- **Chronic GVHD:** typically later, with autoimmune-like and sclerotic features affecting skin, mouth, eyes, liver, lungs (bronchiolitis obliterans), joints, and other tissues, assessed by NIH consensus criteria.

#### Prevention and Treatment

- Prophylaxis commonly combines a calcineurin inhibitor with methotrexate or mycophenolate, or uses post-transplant cyclophosphamide (PTCy), particularly in haploidentical transplants. T cell depletion of the graft and ATG are other approaches.
- First-line treatment of established acute GVHD is corticosteroids. Steroid-refractory disease is treated with agents such as JAK inhibitors (e.g., ruxolitinib), among others. Agents approved for chronic GVHD include ibrutinib, ruxolitinib, belumosudil, and axatilimab. Approval status varies by jurisdiction.

#### Graft-Versus-Leukemia (GVL)

Donor T and NK cells can also attack residual malignant cells, an effect that is a major therapeutic benefit of allogeneic hematopoietic stem cell transplantation. A central challenge is separating GVL from GVHD. Because they share mechanisms and some target antigens, both are often reduced together by immunosuppression.

### Immune Privilege

Some sites tolerate allografts with less rejection, either through anatomical barriers or active immunoregulatory mechanisms:

- **Cornea:** avascular, with limited lymphatic drainage, and expresses FasL. Corneal grafts in low-risk recipients do well even without HLA matching, though neovascularization or inflammation raises rejection risk.
- **Anterior chamber of the eye:** anterior chamber–associated immune deviation (ACAID), with immunosuppressive factors including TGF-β.
- **Brain, testis, and the maternal–fetal interface:** barriers plus local FasL, TGF-β, IDO, and non-classical HLA-G expression.

Privilege is relative and can be lost with inflammation or vascularization of the graft bed.

### Transplantation Tolerance

**Tolerance** means a durable, donor-specific absence of destructive immune response while preserving responses to other antigens, ideally after withdrawal of immunosuppression.

**Mechanisms**

- **Central tolerance:** deletion of donor-reactive thymocytes in the thymus (e.g., via donor hematopoietic cell chimerism).
- **Peripheral tolerance:** clonal deletion of alloreactive cells, **anergy** (e.g., from costimulation blockade), exhaustion, and active suppression by **Foxp3+ regulatory T cells (Tregs)** and regulatory B cells.

**Strategies**

- **Mixed hematopoietic chimerism:** donor bone marrow infusion with nonmyeloablative conditioning, alongside an organ from the same donor. Clinical protocols in HLA-mismatched kidney transplantation have allowed immunosuppression withdrawal in a subset of patients, although durability and reproducibility vary by protocol.
- **Costimulation blockade** (CTLA-4–Ig, anti-CD40/CD154 pathway agents).
- **Treg cell therapy**, including polyclonal, donor-antigen-specific, and engineered (e.g., chimeric antigen receptor-modified) Tregs. Early-phase clinical trials are ongoing.
- **Operational tolerance:** some liver transplant recipients and rare kidney recipients maintain graft function after stopping immunosuppression. This is under study to identify biomarkers and mechanisms.

The liver is considered relatively tolerogenic, with lower rates of rejection and DSA-mediated injury than other solid organs. Explanations include high-volume antigen presentation to tolerogenic cells and soluble HLA release, though the mechanisms are not fully resolved.

### Organ- and Tissue-Specific Considerations

| Organ/tissue | Immunological highlights |
| --- | --- |
| **Kidney** | Most common solid organ transplant; HLA matching benefits graft survival; chronic AMR and IFTA are major causes of late loss; BK virus is a key infectious complication |
| **Liver** | Relatively tolerogenic; ABO and HLA matching generally not required prospectively; recurrence of underlying disease (e.g., viral hepatitis, autoimmune disease) matters |
| **Heart** | Cardiac allograft vasculopathy (CAV), a diffuse concentric arteriopathy, is the major cause of late graft loss; surveillance biopsies or non-invasive biomarkers are used |
| **Lung** | Highest rejection and chronic dysfunction rates among major organs; chronic lung allograft dysfunction (CLAD), including bronchiolitis obliterans syndrome, is the main long-term limitation; exposure to the external environment and infection raises alloimmune risk |
| **Pancreas / islets** | Immunosuppression must address both alloimmunity and, in type 1 diabetes, recurrent autoimmunity; islet transplantation faces early loss from instant blood-mediated inflammatory reaction |
| **Intestine** | High immunogenicity due to abundant lymphoid tissue; high rejection and GVHD risk |
| **Vascularized composite allografts (face, hand)** | Skin is highly immunogenic; high rates of acute rejection require intensive immunosuppression |
| **Hematopoietic stem cells** | Requires HLA matching (related, unrelated, haploidentical, or cord blood donors); main risks are GVHD, graft failure, and infection |
| **Cornea** | Immune privilege; HLA matching rarely used; rejection risk increases with vascularization |

### Monitoring for Rejection and Graft Health

- **Clinical and laboratory markers:** serum creatinine, proteinuria (kidney); liver enzymes (liver); echocardiography and biomarkers (heart); spirometry (lung).
- **Biopsy:** the reference standard for diagnosing rejection, with histological scoring (e.g., Banff for kidney, ISHLT for heart and lung).
- **Donor-derived cell-free DNA (dd-cfDNA):** measures the fraction of circulating cell-free DNA that originates from the donor organ; elevated levels suggest graft injury. Interpretation depends on assay, organ, and clinical context.
- **Gene-expression profiling** of blood or biopsy tissue for rejection signatures.
- **DSA surveillance:** periodic screening for de novo DSA, which is strongly associated with AMR and chronic graft injury.
- **Drug level monitoring and adherence:** non-adherence is a major cause of late rejection, particularly in adolescents and young adults.

### Experimental Models and Laboratory Methods

- **Mixed lymphocyte reaction (MLR):** co-culture of responder lymphocytes with irradiated or mitomycin-treated stimulator cells from another individual, with proliferation or cytokine release measured. It models T cell alloreactivity in vitro.
- **Murine skin graft model:** for example, BALB/c (H-2$^d$) skin onto C57BL/6 (H-2$^b$) recipients. Fully MHC-mismatched grafts are typically rejected within roughly 10–14 days (**first-set rejection**). A second graft from the same donor strain is rejected faster (**second-set rejection**), demonstrating memory.
- **Heterotopic heart transplantation in mice:** graft survival is scored by palpable heartbeat.
- **GVHD models:** parent-into-F1 hybrid or irradiated recipient models with donor bone marrow plus T cells.
- **Humanized mice:** immunodeficient mice reconstituted with human immune cells or tissue, used to study human alloresponses and tolerance strategies. Fidelity to human immunity is imperfect.
- **Flow cytometry, ELISpot, and TCR repertoire sequencing** to quantify alloreactive T cell frequency and clonality.

### Xenotransplantation

Pig organs are being explored because of the shortage of human donors. Pigs are chosen for organ size, physiology, breeding speed, and the feasibility of genetic modification.

**Immunological barriers**

- **Pre-formed natural antibodies** in humans against pig glycan antigens, including galactose-α1,3-galactose (Gal), Neu5Gc, and Sda. These cause hyperacute rejection via complement activation if unmodified pig organs are used.
- **Complement and coagulation dysregulation:** molecular incompatibilities between pig endothelium and human regulators lead to thrombotic microangiopathy and consumptive coagulopathy.
- **Innate and adaptive cellular responses,** including NK cell and macrophage activity and strong T cell responses.
- **Porcine endogenous retroviruses (PERVs)** and other zoonotic infection risks, including porcine CMV.

**Genetic engineering approaches**

- Knockout of glycan-synthesizing genes (*GGTA1*, *CMAH*, *B4GALNT2*) to eliminate xenoantigens.
- Insertion of human transgenes regulating complement (e.g., CD46, CD55), coagulation (thrombomodulin, EPCR), and inflammation or cell survival (e.g., CD47, HO-1).
- Additional editing, such as growth hormone receptor knockout to limit organ overgrowth, and PERV inactivation.

**Clinical status:** First-in-human xenotransplants of genetically modified pig hearts and kidneys, in decedent models and living recipients, have been reported since 2021, with variable outcomes and durations. [Unverified] The field is moving rapidly. Current trial status, graft survival data, and regulatory decisions should be checked in recent literature and regulatory announcements.

### Emerging Directions

- Tolerance induction through donor hematopoietic chimerism, Treg therapy, and costimulation blockade combinations.
- Biomarkers (dd-cfDNA, transcriptomic signatures, urine chemokines) to individualize immunosuppression and detect subclinical rejection.
- Machine perfusion to improve organ quality and enable pre-transplant organ treatment, including gene therapy delivered to the organ ex vivo.
- Targeted therapies for AMR (e.g., IL-6 pathway blockade, FcRn antagonists, complement inhibitors) under investigation.
- [Speculation] Engineered or stem cell-derived tissues that are hypo-immunogenic (e.g., by knocking out HLA expression while managing NK cell responses) could reduce or eliminate the need for matching and immunosuppression.

**Conclusion**

Transplantation immunology explains why genetically non-identical tissue is rejected and how that response can be controlled. It rests on MHC/HLA polymorphism, direct, indirect, and semi-direct allorecognition, and the cellular and humoral effector mechanisms that cause acute and chronic graft injury. Clinical practice combines donor–recipient matching, sensitization testing, tailored immunosuppression, and graft monitoring, while balancing rejection risk against infection and malignancy. GVHD represents the converse problem, in which the graft attacks the host. Current research aims to achieve tolerance, improve diagnostics, and extend donor supply through xenotransplantation and organ preservation advances.

**Related Topics**

- Major Histocompatibility Complex structure and antigen presentation
- T cell receptor signaling and costimulation
- Regulatory T cells and peripheral tolerance
- Complement system and antibody effector functions
- Hematopoietic stem cell transplantation and donor selection
- Pharmacology of immunosuppressive drugs and therapeutic drug monitoring
- Organ preservation and machine perfusion
- Xenotransplantation and gene editing
- Cell-free DNA and transplant biomarkers
- Immunology of infection in immunocompromised hosts