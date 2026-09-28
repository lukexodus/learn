## Transplantation Immunology

### Overview

Transplantation immunology addresses the immune mechanisms that recognize and respond to genetically foreign tissue, and the clinical strategies used to prevent or manage that response. The central problem is that the immune system evolved to detect and eliminate non-self material, and a transplanted organ, though therapeutically necessary, is immunologically indistinguishable from other foreign tissue unless the donor and recipient are genetically identical (as in monozygotic twins).

### The Major Histocompatibility Complex (MHC) and Human Leukocyte Antigens (HLA)

**Key Points**

- The Major Histocompatibility Complex (MHC) is a gene cluster encoding cell-surface proteins responsible for presenting peptide fragments to T cells; in humans it is called the Human Leukocyte Antigen (HLA) system.
- MHC Class I molecules (HLA-A, HLA-B, HLA-C) are expressed on nearly all nucleated cells and present endogenous (intracellular) peptides to CD8+ cytotoxic T cells.
- MHC Class II molecules (HLA-DR, HLA-DQ, HLA-DP) are expressed primarily on professional antigen-presenting cells (APCs) — dendritic cells, macrophages, B cells — and present exogenous peptides to CD4+ helper T cells.
- HLA genes are the most polymorphic in the human genome, meaning the probability of two unrelated individuals sharing a full HLA match is low. This polymorphism is the principal barrier to transplantation.

Because each person inherits one HLA haplotype from each parent, full siblings have a 25% chance of being HLA-identical, a 50% chance of sharing one haplotype, and a 25% chance of sharing neither.

### Mechanisms of Allorecognition

Allorecognition is the process by which recipient T cells detect donor MHC as foreign. There are two established pathways, and a third increasingly recognized as clinically relevant:

1. **Direct Pathway**: Recipient T cells directly recognize intact donor MHC molecules displayed on donor APCs (which migrate from the graft into recipient lymphoid tissue). This pathway involves a very high frequency of reactive T cells because it does not depend on rare peptide-specific recognition — it is instead a form of cross-reactivity where the T cell receptor (TCR) binds the donor MHC/peptide complex directly. Direct allorecognition dominates early, acute rejection episodes because donor APCs are numerous immediately post-transplant.
2. **Indirect Pathway**: Recipient APCs process shed donor MHC molecules as conventional exogenous antigens and present donor-derived peptides on self (recipient) MHC Class II to CD4+ T cells. This pathway resembles normal antigen processing and becomes more dominant over time as donor APCs are depleted, contributing to chronic rejection.
3. **Semi-Direct Pathway**: Recipient APCs acquire intact donor MHC-peptide complexes (via mechanisms such as trogocytosis or exosome uptake) and display them alongside self-MHC, allowing a single APC to activate both direct- and indirect-pathway T cells simultaneously. [Inference: the relative clinical contribution of the semi-direct pathway compared to the other two is still an active area of research and not fully quantified.]

```mermaid
flowchart TD
    A[Donor Organ] --> B[Donor APCs migrate to recipient lymphoid tissue]
    B --> C{Allorecognition Pathway}
    C -->|Direct| D[Recipient T cell binds intact donor MHC on donor APC]
    C -->|Indirect| E[Recipient APC processes shed donor MHC, presents peptide on self-MHC II]
    C -->|Semi-Direct| F[Recipient APC displays acquired intact donor MHC plus self-MHC]
    D --> G[Rapid, high-frequency T cell activation]
    E --> H[Chronic, CD4-driven alloimmune response]
    F --> G
    F --> H
    G --> I[Acute Rejection]
    H --> J[Chronic Rejection]
```

### Types of Rejection

**Hyperacute Rejection**

Occurs within minutes to hours of graft revascularization. It is mediated by pre-existing recipient antibodies (from prior transplants, transfusions, or pregnancy) directed against donor ABO blood group antigens or HLA molecules present on graft endothelium. Antibody binding activates the complement cascade, causing endothelial damage, platelet aggregation, and thrombotic occlusion of graft vasculature. Because this process is antibody- and complement-driven rather than cellular, it cannot be reversed by immunosuppression and the graft is typically lost. Modern pre-transplant crossmatching has made hyperacute rejection rare.

**Acute Rejection**

Develops over days to weeks (and can recur later) and has two overlapping components:

- *Acute cellular rejection*: T cell–mediated, driven primarily by the direct allorecognition pathway. CD8+ cytotoxic T cells directly kill graft parenchymal cells; CD4+ T cells orchestrate the response and recruit macrophages.
- *Acute antibody-mediated rejection (AMR)*: Driven by de novo donor-specific antibodies (DSAs) that form post-transplant, targeting donor HLA or endothelial antigens. Diagnosis typically involves biopsy evidence of microvascular injury plus detection of C4d complement split-product deposition in peritubular or graft capillaries, alongside circulating DSA.

**Chronic Rejection**

A slower process occurring over months to years, characterized histologically by fibrosis and vasculopathy — notably transplant arteriosclerosis, marked by concentric intimal thickening of graft vessels. It is thought to result from a combination of repeated indirect-pathway alloimmune injury, low-grade antibody-mediated endothelial damage, and non-immune contributors (ischemia-reperfusion injury, drug toxicity, hypertension). Chronic rejection is the leading cause of long-term graft failure and is largely irreversible with current immunosuppressive regimens.

| Rejection Type | Onset | Primary Mechanism | Key Mediators | Reversibility |
| --- | --- | --- | --- | --- |
| Hyperacute | Minutes–hours | Pre-formed antibody + complement | Anti-ABO/HLA antibodies | Not reversible |
| Acute Cellular | Days–weeks | T cell–mediated cytotoxicity | CD8+/CD4+ T cells | Often reversible with immunosuppression |
| Acute Antibody-Mediated | Days–weeks (can recur) | De novo DSA + complement | DSA, C4d deposition | Sometimes reversible |
| Chronic | Months–years | Fibrosis, vasculopathy | Indirect pathway, low-grade DSA | Generally irreversible |

### Graft-versus-Host Disease (GVHD)

GVHD is the inverse phenomenon: rather than recipient immunity attacking the graft, immunocompetent donor T cells (present in transplanted bone marrow or hematopoietic stem cell products) attack recipient tissue. It requires three conditions, sometimes summarized as the Billingham criteria: the graft must contain immunologically competent cells, the recipient must express tissue antigens the graft does not have, and the recipient must be incapable of mounting an effective response to destroy the transplanted cells (i.e., is immunosuppressed or immunodeficient).

- **Acute GVHD** (classically within 100 days post-transplant) primarily targets the skin, liver, and gastrointestinal tract, producing a maculopapular rash, cholestatic liver injury, and diarrhea.
- **Chronic GVHD** can resemble autoimmune/fibrotic conditions, affecting skin (sclerodermatous changes), eyes (sicca syndrome), mouth, lungs (bronchiolitis obliterans), and other organs.

GVHD is a major complication of allogeneic hematopoietic stem cell transplantation and is managed through T cell depletion of the graft, pharmacologic prophylaxis, and post-transplant immunosuppression.

### Pre-Transplant Immunologic Testing

**ABO Compatibility**

Blood group antigens are expressed on vascular endothelium; ABO incompatibility risks hyperacute rejection through the same mechanism as a hemolytic transfusion reaction. Some centers perform deliberate ABO-incompatible transplantation using desensitization protocols (plasmapheresis, intravenous immunoglobulin) in select cases, but standard practice requires ABO compatibility.

**HLA Typing**

Recipient and potential donors are typed at HLA loci (typically A, B, C, DR, DQ) using molecular methods (sequence-specific oligonucleotide probes, next-generation sequencing). Greater HLA matching, particularly at HLA-DR, correlates with improved long-term graft survival, though modern immunosuppression has reduced the magnitude of this effect for solid organs (less so for hematopoietic stem cell transplants, where matching remains critical for GVHD risk).

**Crossmatching**

A direct test mixing recipient serum with donor lymphocytes to detect pre-formed antibodies against donor HLA.

- *Complement-Dependent Cytotoxicity (CDC) crossmatch*: Donor lymphocytes are incubated with recipient serum and complement; cell death indicates a positive (incompatible) crossmatch.
- *Flow Cytometry Crossmatch*: More sensitive; detects lower levels of anti-donor antibody binding via fluorescently labeled secondary antibodies.

  A positive crossmatch is a strong contraindication to transplantation due to hyperacute rejection risk.

**Panel Reactive Antibody (PRA)**

Measures the percentage of a reference panel of HLA antigens against which a recipient has pre-formed antibodies, reflecting prior sensitization (transfusions, pregnancy, prior transplants). High PRA indicates a broadly sensitized recipient with a smaller pool of compatible donors.

```mermaid
flowchart LR
    A[Candidate Recipient] --> B[ABO Typing]
    A --> C[HLA Typing]
    A --> D[PRA Screening]
    B --> E{ABO Compatible?}
    C --> F[Donor Selection/Matching]
    D --> G[Crossmatch Test]
    F --> G
    G --> H{Crossmatch Negative?}
    E -->|No| I[Exclude or Desensitize]
    H -->|No| I
    E -->|Yes| J[Proceed to Transplant]
    H -->|Yes| J
```

### Immunosuppressive Strategy

Clinical immunosuppression follows a layered approach:

**Induction Therapy** (given at the time of transplant to blunt the initial, strongest alloimmune response)

- Lymphocyte-depleting agents: anti-thymocyte globulin (ATG), alemtuzumab.
- Non-depleting agents: IL-2 receptor (CD25) antagonists such as basiliximab.

**Maintenance Therapy** (long-term, typically combining agents from different classes to allow lower individual doses and fewer overlapping toxicities)

- *Calcineurin inhibitors* (tacrolimus, cyclosporine): block calcineurin-mediated dephosphorylation of NFAT, preventing IL-2 gene transcription and thus T cell activation. Major toxicity: nephrotoxicity.
- *Antiproliferative agents* (mycophenolate mofetil, azathioprine): inhibit lymphocyte proliferation by blocking purine synthesis.
- *mTOR inhibitors* (sirolimus, everolimus): block the mammalian target of rapamycin pathway, halting cell cycle progression from G1 to S phase in activated lymphocytes.
- *Corticosteroids*: broadly suppress inflammatory gene transcription and cytokine production.

**Treatment of Established Rejection**

- Acute cellular rejection: high-dose corticosteroids ("pulse steroids"); refractory cases may require lymphocyte-depleting therapy.
- Antibody-mediated rejection: plasmapheresis to remove circulating DSA, intravenous immunoglobulin (IVIG), and anti-CD20 therapy (rituximab) to deplete antibody-producing B cell precursors; some regimens add complement inhibitors (eculizumab) or proteasome inhibitors (bortezomib) targeting plasma cells directly. [Inference: the optimal combination and sequencing of AMR therapies varies by center and is not fully standardized in prospective trial data.]

### Immunologic Tolerance and Privileged Sites

A long-standing goal in transplantation immunology is inducing operational tolerance — durable graft acceptance without ongoing pharmacologic immunosuppression. Experimental strategies include mixed chimerism protocols (combining bone marrow and solid organ transplantation from the same donor to establish donor-recipient hematopoietic coexistence) and regulatory T cell (Treg) infusion therapies aimed at reinforcing peripheral tolerance mechanisms.

Certain anatomic sites are described as immune-privileged, exhibiting reduced rejection rates even across MHC mismatches: the cornea (avascular, low APC trafficking), the testis, and the central nervous system (protected by the blood-brain barrier). Corneal transplantation, for instance, succeeds at high rates without systemic immunosuppression, though [Speculation] the precise proportional contribution of each privilege mechanism (lack of lymphatic drainage, local immunosuppressive cytokine milieu such as TGF-β, Fas ligand-mediated apoptosis of infiltrating lymphocytes) remains debated in the literature.

### Illustration: Alloimmune Response Overview (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" font-family="Helvetica, Arial, sans-serif">
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Alloimmune Recognition and Rejection Pathways (svg_diagram)</text>
<rect x="30" y="60" width="150" height="60" rx="8" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="105" y="85" text-anchor="middle" font-size="12" fill="#1e3a8a">Donor Organ</text>
<text x="105" y="102" text-anchor="middle" font-size="10" fill="#1e3a8a">(Donor APCs + MHC)</text>
<line x1="180" y1="90" x2="250" y2="90" stroke="#4b5563" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="250" y="55" width="160" height="70" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="1.5" />
<text x="330" y="80" text-anchor="middle" font-size="12" fill="#78350f">Direct Pathway</text>
<text x="330" y="96" text-anchor="middle" font-size="10" fill="#78350f">Recipient T cell binds</text>
<text x="330" y="110" text-anchor="middle" font-size="10" fill="#78350f">intact donor MHC</text>
<rect x="250" y="140" width="160" height="70" rx="8" fill="#fce7f3" stroke="#db2777" stroke-width="1.5" />
<text x="330" y="165" text-anchor="middle" font-size="12" fill="#831843">Indirect Pathway</text>
<text x="330" y="181" text-anchor="middle" font-size="10" fill="#831843">Recipient APC presents</text>
<text x="330" y="195" text-anchor="middle" font-size="10" fill="#831843">processed donor peptide</text>
<line x1="410" y1="90" x2="480" y2="90" stroke="#4b5563" stroke-width="1.5" marker-end="url(#arrow1)" />
<line x1="410" y1="175" x2="480" y2="175" stroke="#4b5563" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="480" y="55" width="180" height="70" rx="8" fill="#fee2e2" stroke="#dc2626" stroke-width="1.5" />
<text x="570" y="80" text-anchor="middle" font-size="12" fill="#7f1d1d">Acute Rejection</text>
<text x="570" y="96" text-anchor="middle" font-size="10" fill="#7f1d1d">CD8+ cytotoxic killing,</text>
<text x="570" y="110" text-anchor="middle" font-size="10" fill="#7f1d1d">CD4+ orchestration</text>
<rect x="480" y="140" width="180" height="70" rx="8" fill="#ede9fe" stroke="#7c3aed" stroke-width="1.5" />
<text x="570" y="165" text-anchor="middle" font-size="12" fill="#4c1d95">Chronic Rejection</text>
<text x="570" y="181" text-anchor="middle" font-size="10" fill="#4c1d95">Fibrosis, transplant</text>
<text x="570" y="195" text-anchor="middle" font-size="10" fill="#4c1d95">arteriosclerosis</text>
<rect x="250" y="250" width="220" height="80" rx="8" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="360" y="273" text-anchor="middle" font-size="12" fill="#14532d">Pre-formed Antibody Route</text>
<text x="360" y="290" text-anchor="middle" font-size="10" fill="#14532d">Anti-ABO / Anti-HLA antibody</text>
<text x="360" y="304" text-anchor="middle" font-size="10" fill="#14532d">binds graft endothelium</text>
<text x="360" y="318" text-anchor="middle" font-size="10" fill="#14532d">+ complement activation</text>
<line x1="105" y1="120" x2="200" y2="255" stroke="#4b5563" stroke-width="1.5" marker-end="url(#arrow1)" />
<line x1="360" y1="330" x2="360" y2="350" stroke="#4b5563" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="230" y="350" width="260" height="0" fill="none" />
<text x="360" y="360" text-anchor="middle" font-size="12" font-weight="bold" fill="#7f1d1d">Hyperacute Rejection (minutes–hours)</text>
</svg>

### Clinical Vignette Example

**Example**

A 45-year-old recipient of a deceased-donor kidney transplant presents on post-operative day 8 with a rise in serum creatinine, mild oliguria, and low-grade fever. Biopsy shows interstitial lymphocytic infiltration with tubulitis, and C4d staining is negative. This presentation is consistent with acute cellular rejection rather than antibody-mediated rejection (which would typically show C4d positivity and microvascular inflammation). Management would involve high-dose pulse corticosteroids, with escalation to lymphocyte-depleting therapy (e.g., ATG) if unresponsive.

### Related Topics

- Autoimmunity and Loss of Self-Tolerance
- Hypersensitivity Reactions (Types I–IV) and Their Relevance to Graft Rejection
- Complement System Activation Pathways
- Hematopoietic Stem Cell Transplantation and Conditioning Regimens
- Xenotransplantation and Cross-Species Immune Barriers
- Immunosuppressive Drug Pharmacology and Therapeutic Drug Monitoring
- Chimerism and Mechanisms of Peripheral Tolerance
- Biomarkers for Non-Invasive Rejection Surveillance (e.g., donor-derived cell-free DNA)