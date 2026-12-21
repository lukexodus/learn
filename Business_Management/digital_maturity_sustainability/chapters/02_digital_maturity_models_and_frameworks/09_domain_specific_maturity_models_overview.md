## Domain Specific Maturity Models Overview


### Overview

A **domain-specific maturity model** assesses progress within one sector or capability area, such as healthcare IT, cybersecurity, e-government, data management, or manufacturing. It uses vocabulary, levels, and evidence requirements fitted to that field. Generic digital maturity models (strategy, culture, technology) can be applied anywhere but cannot tell a hospital whether its clinical systems are integrated, or a factory whether its shop floor is connected.

In the design literature, maturity models are commonly described by purpose. A model can describe current maturity, prescribe improvement steps, or compare units against each other. One BIM maturity study that draws on the widely cited de Bruin et al. framework uses exactly these three purposes.

**Key Points**

- Domain models differ on **unit of analysis** (hospital, facility, organization, country, project), **scale semantics** (staged, tiers, bands, composite index, criteria count), and **publisher type** (trade association, standards body, government agency, analyst firm, academic).
- The label "maturity model" is applied loosely. Some widely used frameworks are described by their own communities as something else.
- A level number in one model has no published equivalence in another, even when the level counts match.

> **Source note:** This overview draws on trade press, academic literature, government and standards-body documents, and practitioner articles. The table below shows which claims are well supported and which are not. Verify against the primary publication before formal citation.

### Verification Status

| Claim | Status |
| --- | --- |
| HIMSS EMRAM has eight stages (0–7), created in 2005, with Stage 7 validated by a site visit | Verified (trade press, HIMSS announcements) |
| Stage-by-stage EMRAM capability criteria, and whether they have been revised | [Unverified] |
| NIST CSF has four Tiers, and NIST positions them as decision support, not maturity levels | Verified via secondary summaries of NIST wording; confirm in CSF 2.0 text |
| Layne & Lee four-stage, Deloitte six-stage, World Bank three-stage, UN five-stage e-government models | Verified (academic and secondary literature) |
| UN EGDI composition (three component indices) | Verified (UN DESA documents); weighting is described differently across editions |
| DCAM has six levels per component and originally targeted financial institutions | Secondary source only (practitioner analysis) |
| Level counts for DAMA-DMBOK, CMMI DMM, and Gartner EIM | [Unverified] (sources conflict) |
| TM Forum DMM 4.0.0: 6 dimensions, 25 sub-dimensions, 139 criteria | Verified (TM Forum abstract) |
| UK BIM levels 0–3 (Bew–Richards), developed in 2008 | Verified (secondary BIM sources) |
| Gartner DDVN (supply chain) and AI maturity five-level models | Secondary source only |
| Current status of each model as of October 2026 | [Unverified] |

---

### Landscape Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-label="Domain-specific maturity model landscape">
<title>Domain Maturity Model Landscape (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Domain Maturity Model Landscape (svg_diagram)</text>

<rect x="20" y="50" width="240" height="120" fill="#fde9d9" stroke="#555" />
<text x="32" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Manufacturing</text>
<text x="32" y="94" font-family="Arial, sans-serif" font-size="11" fill="#333">acatech Index: 6 stages</text>
<text x="32" y="112" font-family="Arial, sans-serif" font-size="11" fill="#333">SIRI: 16 dimensions × 6 bands</text>
<text x="32" y="130" font-family="Arial, sans-serif" font-size="11" fill="#333">IMPULS: 6 dimensions, levels 0–5</text>
<rect x="270" y="50" width="240" height="120" fill="#fdeccb" stroke="#555" />
<text x="282" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Healthcare</text>
<text x="282" y="94" font-family="Arial, sans-serif" font-size="11" fill="#333">HIMSS EMRAM: 8 stages (0–7)</text>
<text x="282" y="112" font-family="Arial, sans-serif" font-size="11" fill="#333">Ambulatory / outpatient variants</text>
<text x="282" y="130" font-family="Arial, sans-serif" font-size="11" fill="#333">Top stage needs a validation visit</text>
<rect x="520" y="50" width="240" height="120" fill="#f4f1c8" stroke="#555" />
<text x="532" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cybersecurity</text>
<text x="532" y="94" font-family="Arial, sans-serif" font-size="11" fill="#333">NIST CSF: Tiers 1–4</text>
<text x="532" y="112" font-family="Arial, sans-serif" font-size="11" fill="#333">Org-wide or per function</text>
<text x="532" y="130" font-family="Arial, sans-serif" font-size="11" fill="#333">Framed as risk rigor, not maturity</text>

<rect x="20" y="185" width="240" height="120" fill="#e4f1d2" stroke="#555" />
<text x="32" y="207" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Public sector</text>
<text x="32" y="229" font-family="Arial, sans-serif" font-size="11" fill="#333">Layne &amp; Lee: 4 stages</text>
<text x="32" y="247" font-family="Arial, sans-serif" font-size="11" fill="#333">Deloitte: 6 stages</text>
<text x="32" y="265" font-family="Arial, sans-serif" font-size="11" fill="#333">UN EGDI: composite index, 0 to 1</text>
<text x="32" y="283" font-family="Arial, sans-serif" font-size="11" fill="#333">UN LOSI for local governments</text>
<rect x="270" y="185" width="240" height="120" fill="#d6edd9" stroke="#555" />
<text x="282" y="207" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Data management</text>
<text x="282" y="229" font-family="Arial, sans-serif" font-size="11" fill="#333">DAMA-DMBOK, DCAM, CMMI DMM</text>
<text x="282" y="247" font-family="Arial, sans-serif" font-size="11" fill="#333">IBM, Stanford, Gartner EIM</text>
<text x="282" y="265" font-family="Arial, sans-serif" font-size="11" fill="#333">DCAM: 6 levels per component</text>
<rect x="520" y="185" width="240" height="120" fill="#dce8f7" stroke="#555" />
<text x="532" y="207" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Telecommunications</text>
<text x="532" y="229" font-family="Arial, sans-serif" font-size="11" fill="#333">TM Forum DMM 4.0.0</text>
<text x="532" y="247" font-family="Arial, sans-serif" font-size="11" fill="#333">6 dimensions, 25 sub-dimensions</text>
<text x="532" y="265" font-family="Arial, sans-serif" font-size="11" fill="#333">139 criteria</text>

<rect x="20" y="320" width="240" height="120" fill="#ebe3f5" stroke="#555" />
<text x="32" y="342" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Construction (BIM)</text>
<text x="32" y="364" font-family="Arial, sans-serif" font-size="11" fill="#333">UK levels 0–3 (Bew–Richards)</text>
<text x="32" y="382" font-family="Arial, sans-serif" font-size="11" fill="#333">22 BIM models in one review</text>
<text x="32" y="400" font-family="Arial, sans-serif" font-size="11" fill="#333">Criticized as a competence model</text>
<rect x="270" y="320" width="240" height="120" fill="#f5e3ea" stroke="#555" />
<text x="282" y="342" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Supply chain</text>
<text x="282" y="364" font-family="Arial, sans-serif" font-size="11" fill="#333">Gartner DDVN: 5 levels</text>
<text x="282" y="382" font-family="Arial, sans-serif" font-size="11" fill="#333">React → Anticipate → Integrate</text>
<text x="282" y="400" font-family="Arial, sans-serif" font-size="11" fill="#333">→ Collaborate → Orchestrate</text>
<rect x="520" y="320" width="240" height="120" fill="#e9e9e9" stroke="#555" />
<text x="532" y="342" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Artificial intelligence</text>
<text x="532" y="364" font-family="Arial, sans-serif" font-size="11" fill="#333">Gartner AI maturity: 5 levels</text>
<text x="532" y="382" font-family="Arial, sans-serif" font-size="11" fill="#333">Awareness to Transformational</text>
<text x="532" y="400" font-family="Arial, sans-serif" font-size="11" fill="#333">(secondary source)</text>
<text x="390" y="460" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Illustrative and not exhaustive. Level counts are not equivalent across models.</text>
</svg>

---

### Anatomy of a Domain-Specific Model

Most domain models share the same components, which is useful when comparing or designing them:

| Component | Question it answers |
| --- | --- |
| **Domain scope** | Which capability area is covered? |
| **Unit of analysis** | What is scored: a hospital, a facility, an organization, a country? |
| **Dimensions or components** | Which aspects are assessed? |
| **Scale** | Stages, tiers, bands, levels, a composite index, or a criteria count? |
| **Evidence method** | Self-assessment, assessor-led, data submission, or site validation? |
| **Benchmark** | Who else has been scored on the same instrument? |
| **Owner and versioning** | Who maintains it and how often does it change? |

A systematic text-mining review of digital maturity literature (191 units analyzed) found recurring building-block clusters across models, including digital strategy, digital governance, and digital technology and data. Domain models tend to specialize these common blocks, not replace them.

---

### Healthcare: HIMSS EMRAM

HIMSS Analytics developed the EMR Adoption Model in 2005 to track electronic medical record implementation and use at hospitals. It scores hospitals on eight stages, numbered 0 to 7, toward a paperless patient record environment. Stages 0 to 6 are derived from data that hospitals supply, while Stage 7 is granted only after a site visit that includes outside chief information officers. HIMSS describes the model as assessing clinical outcomes, patient engagement, and clinician use of the EHR. An ambulatory variant, developed in 2011, applies the same eight-stage logic to hospital-owned clinics and outpatient facilities.

**Key Points**

- Strong points: an external validation step for the top stage and a long-running benchmark database.
- The unit is the hospital or health system, and the model is centered on records and clinical IT.
- Stage-by-stage criteria, and whether they have changed since 2005, are [Unverified] here.

---

### Cybersecurity: NIST CSF Tiers

NIST CSF 1.0 introduced Implementation Tiers, and CSF 2.0 shortened the term to Tier. The four tiers are Partial, Risk Informed, Repeatable, and Adaptive. They can be applied organization-wide or at the level of individual functions, and the function list in CSF 2.0 begins with Govern. NIST intends Tiers to characterize the rigor of cybersecurity risk governance and management practice, not to rank how "advanced" an organization is. Commentators note that NIST itself states tiers support decisions about which areas deserve more resources, and that they are not maturity levels. The desired tier should be chosen against goals, legal requirements, and acceptable risk, not simply maximized.

**Key Points**

- Reading Tier 4 as "best" is a common misuse [Inference].
- This is a case where the popular label ("maturity model") differs from the publisher's own framing.

---

### Public Sector: E-Government Stage Models and Indices

#### Stage Models

| Model | Stages |
| --- | --- |
| **Layne & Lee (2001)** | Cataloguing, transaction, vertical integration, horizontal integration |
| **Deloitte** | Information publishing, official two-way transaction, multipurpose portal, portal personalization, clustering of common services, full interaction and enterprise transformation |
| **World Bank** | Publish, interact, transact |
| **UN five-stage web presence model** | Emerging, enhanced, interactive, transactional, seamless |

In Layne and Lee's model, vertical integration links local, state, and national government for the same function, and is posited to precede horizontal integration across different functions. A review of municipality-focused and general e-government maturity models found that these stage models overlap heavily and vary mainly in stage count. The PPR model by Andersen and Henriksen argues that earlier stage models are technology-capability-driven, and shifts emphasis toward activity- and customer-centric transformation. A security-focused review argues that security is a critical factor at every stage and should be explicit in the models.

A multidimensional model built for public-sector organizations uses six dimensions: digitalization-focused management, openness to stakeholders' needs, employee digital competencies, process digitalization, digital technologies, and e-innovativeness.

#### UN E-Government Development Index (EGDI)

The EGDI is a composite index built from three component indices: the Online Services Index (OSI), the Telecommunications Infrastructure Index (TII), and the Human Capital Index (HCI). In the 2024 survey the OSI assesses government portals on five subindices (institutional framework, services provision, content provision, technology, and e-participation). The UN also publishes a Local Online Services Index (LOSI) for local governments and an E-Participation Index. Scores run from 0 to 1 and are relative, not anchored to a fixed scale. The index has been compiled every two years since 2001.

$$\text{EGDI} = \frac{\text{OSI}_n + \text{TII}_n + \text{HCI}_n}{3}$$

Here the subscript $n$ denotes normalized component scores. The 2024 survey describes the EGDI as an average of three independent component indices, while the 2022 annex describes a weighted average of normalized scores after z-score standardization. The exact weights are therefore [Unverified] here.

**Key Points**

- The EGDI ranks countries. It is not a staged maturity model, so it says nothing about a single agency's stage.
- Stage models and indices answer different questions, and both can apply to the same government.

---

### Data Management: DCAM, DMM, DAMA-DMBOK and Others

Well-known data management maturity models include DAMA-DMBOK, DCAM, the CMMI data management model, the IBM Data Governance Council model, the Stanford model, and Gartner's Enterprise Information Management model. Practitioners have noted that these are not obviously compatible, so results from one cannot be assumed to compare with results from another.

- **DCAM** (EDM Council) was initially aimed at financial institutions, and each component has six maturity levels, according to a practitioner analysis.
- The EDM Council commissioned a mapping between the older CMMI DMM and DCAM, and the author discussed how organizations might transition from DMM to DCAM.
- Level counts quoted for DAMA-DMBOK, CMMI, and Gartner's model differ between secondary sources, so they are [Unverified].

---

### Telecommunications: TM Forum Digital Maturity Model

TM Forum's Digital Maturity Model 4.0.0 (TMF433) spans 6 dimensions, 25 sub-dimensions, and 139 criteria. It gives communications service providers an assessment approach across customer, strategy, technology, operations, culture, and data. Note the **naming collision**: Forrester also published a "Digital Maturity Model 4.0" (2016). Always cite the publisher with the model name.

---

### Construction: BIM Maturity Models

The best-known level model is the UK Bew–Richards "Wedge", developed in 2008 by the UK BIM Task Group. It has four levels numbered 0 to 3, and its levels also served as government targets. Bilal Succar's criticism is that it is a competence model and industry guide, not a true maturity model, and that it is country-specific. A bibliometric review of 23 articles evaluated 22 BIM maturity models on their design principles and on descriptive versus prescriptive purpose. One PhD-derived model argues that BIM maturity covers technology, process, and protocol, and that earlier models overlooked different units of analysis (project, company, industry).

---

### Supply Chain and AI (Analyst Models)

- **Gartner Demand Driven Value Network (DDVN):** five levels: React, Anticipate, Integrate, Collaborate, Orchestrate. A trade publication reported that a Gartner survey found very few respondents at the top level. [Secondary source.]
- **Gartner AI maturity:** five levels from awareness through active, operational, and systemic to transformational. [Secondary source.]
- Gartner's detailed rubrics are mainly distributed through subscription research, so public summaries may differ from the licensed originals.

---

### Cross-Domain Comparison

| Model | Scale structure | Unit |
| --- | --- | --- |
| HIMSS EMRAM | 8 stages (0–7) | Hospital or health system |
| NIST CSF | 4 tiers | Organization or function |
| Layne & Lee | 4 stages | Government |
| Deloitte e-government | 6 stages | Government |
| UN EGDI | Composite index, 0 to 1 | Country |
| DCAM | 6 levels per component | Organization |
| TM Forum DMM | 25 sub-dimensions, 139 criteria | Service provider |
| UK BIM Wedge | 4 levels (0–3) | Project or industry |
| Gartner DDVN | 5 levels | Supply chain |
| acatech / SIRI / IMPULS | 6 stages / 16 dimensions × 6 bands / 6 dimensions with levels 0–5 | Organization / facility / organization |

The same level count does not mean the same meaning. Level 3 of a 6-stage model and Level 3 of a 4-level model are not comparable [Inference].

---

### Example: Model Catalog and Comparability Guard

**Example**

A TypeScript sketch of a small catalog that shortlists models by domain and unit, and explains why two models cannot be compared directly. The attribute values are illustrative annotations based on the sections above, and they are not official metadata.

```typescript
type Unit = "organization" | "facility" | "country";
type ScaleKind = "staged" | "tiers" | "bands" | "index" | "criteria";

interface ModelDescriptor {
  id: string;
  domain: string;
  unit: Unit;
  scaleKind: ScaleKind;
  levels: number | null; // null for index or criteria-based models
}

const CATALOG: ModelDescriptor[] = [
  { id: "HIMSS EMRAM", domain: "healthcare", unit: "facility", scaleKind: "staged", levels: 8 },
  { id: "NIST CSF Tiers", domain: "cybersecurity", unit: "organization", scaleKind: "tiers", levels: 4 },
  { id: "Layne & Lee", domain: "public sector", unit: "organization", scaleKind: "staged", levels: 4 },
  { id: "UN EGDI", domain: "public sector", unit: "country", scaleKind: "index", levels: null },
  { id: "DCAM", domain: "data management", unit: "organization", scaleKind: "staged", levels: 6 },
  { id: "TM Forum DMM", domain: "telecommunications", unit: "organization", scaleKind: "criteria", levels: null },
  { id: "SIRI", domain: "manufacturing", unit: "facility", scaleKind: "bands", levels: 6 },
  { id: "acatech Maturity Index", domain: "manufacturing", unit: "organization", scaleKind: "staged", levels: 6 },
  { id: "IMPULS", domain: "manufacturing", unit: "organization", scaleKind: "staged", levels: 6 },
];

export function shortlist(domain: string, unit?: Unit): string[] {
  return CATALOG
    .filter((m) => m.domain === domain && (unit === undefined || m.unit === unit))
    .map((m) => m.id);
}

export function comparabilityReport(aId: string, bId: string): string[] {
  const a = CATALOG.find((m) => m.id === aId);
  const b = CATALOG.find((m) => m.id === bId);
  if (!a || !b) throw new Error("Unknown model id");

  const reasons: string[] = [];
  if (a.domain !== b.domain) reasons.push(`domain differs (${a.domain} vs ${b.domain})`);
  if (a.unit !== b.unit) reasons.push(`unit differs (${a.unit} vs ${b.unit})`);
  if (a.scaleKind !== b.scaleKind) reasons.push(`scale kind differs (${a.scaleKind} vs ${b.scaleKind})`);
  if (a.levels !== b.levels) reasons.push(`level count differs (${a.levels ?? "n/a"} vs ${b.levels ?? "n/a"})`);
  if (a.id !== b.id) reasons.push("level semantics not published as equivalent");
  return reasons;
}

// Usage
console.log(JSON.stringify(shortlist("manufacturing")));
console.log(JSON.stringify(shortlist("public sector", "country")));
console.log(JSON.stringify(comparabilityReport("SIRI", "IMPULS")));
console.log(JSON.stringify(comparabilityReport("acatech Maturity Index", "IMPULS")));
console.log(JSON.stringify(comparabilityReport("HIMSS EMRAM", "NIST CSF Tiers")));
```

**Output**

```text
["SIRI","acatech Maturity Index","IMPULS"]
["UN EGDI"]
["unit differs (facility vs organization)","scale kind differs (bands vs staged)","level semantics not published as equivalent"]
["level semantics not published as equivalent"]
["domain differs (healthcare vs cybersecurity)","unit differs (facility vs organization)","scale kind differs (staged vs tiers)","level count differs (8 vs 4)","level semantics not published as equivalent"]
```

**Interpretation:** acatech and IMPULS match on every structural attribute in the catalog, yet the last check still fires, which shows that matching shape is necessary but not sufficient for comparison.

> **Behavior note:** This is a teaching model. Catalog contents are illustrative, and any real implementation should store model versions and source references.

---

### Selecting and Applying a Domain Model

```mermaid
flowchart TD
    A["Name the domain, unit of analysis, and purpose"] --> B{"Recognized domain model exists?"}
    B -->|Yes| C["Check publisher, openness of method, and currency"]
    B -->|No| D["Start from a dimension-based generic model and validate locally"]
    C --> E{"Unit and scale semantics fit?"}
    E -->|Yes| F["Adopt and record the version"]
    E -->|Partly| G["Adapt dimensions and document deviations"]
    E -->|No| D
    F --> H["Assess with evidence"]
    G --> H
    D --> H
    H --> I["Report per-dimension profile plus overall level if defined"]
    I --> J["Reassess on a fixed cadence"]
    J --> A
```

**Selection guidance [Inference]**

- Match the **unit of analysis** first: a country index cannot score a single agency, and a hospital model cannot score a national health system.
- Check **provenance and openness**: standards bodies and governments tend to publish methods, while analyst models often keep rubrics behind subscriptions.
- Check the **publisher's own framing** of the scale before presenting results as "maturity" (see NIST Tiers and the BIM Wedge).
- Keep a **per-dimension profile**, since single headline levels hide imbalance.
- Record the **model name, publisher, and version**, because names collide (two "Digital Maturity Model 4.0" models exist).

### Sustainability Connections

- A recent open-access study extended an IMPULS-informed readiness framework to sustainable manufacturing outcomes. It found that some readiness dimensions contributed significantly and others did not, in its specific Pakistani manufacturing sample.
- The acatech 2020 update's foreword frames companies' need to adapt partly through climate change, resource scarcity, and circular-economy requirements.
- No reviewed domain model is primarily an environmental sustainability assessment [Inference]. Sustainability indicators generally need to be added as custom measures.
- Durability of maturity depends on reassessment cadence. The UN index, for example, is recompiled every two years.

### Limitations [Inference]

- Domain models can drift from current practice, and versions change.
- Self-reported scoring tends toward overestimation unless an external validation step exists.
- Public descriptions often lag behind licensed or updated versions.
- Different scale semantics make cross-domain scoring invalid, so any roll-up across domains should be treated as indicative only.

---

**Conclusion**

Domain-specific maturity models trade generality for precision. They embed field-specific capabilities and evidence requirements, but they also differ widely in unit of analysis, scale meaning, openness, and publisher framing. Sound practice is to choose the model by domain, unit, and purpose, record the exact version, present per-dimension profiles next to any overall level, and avoid comparing level numbers across models. Verify scoring rules and stage definitions against the primary publication before formal use.

**References (verify before formal citation)**

- HIMSS EMRAM coverage: https://healthcareitnews.com/node/434591 ; https://www.techtarget.com/searchhealthit/news/366578516/12-WVU-Medicines-Hospitals-Achieved-HIMSS-EMRAM-Stage-7 ; https://www.healthcareittoday.com/2014/08/04/himss-analytics-honors-trihealth-hospitals-with-stage-7-award-and-associated-ambulatory-clinics-with-stage-7-ambulatory-awards/
- NIST CSF Tiers (secondary summaries; confirm in NIST CSF 2.0): https://securecontrolsframework.com/blog/why-are-nist-csf-tiers-not-a-maturity-model ; https://www.cybersierra.co/blog/nist-implementation-tiers ; https://cycode.com/overview-of-the-nist-cybersecurity-framework/
- E-government stage models: https://arxiv.org/pdf/2406.15375 ; https://arxiv.org/pdf/1205.3986 ; https://www.csi-sigegov.org.in/emerging_pdf/17_152-157.pdf ; https://arielsheen.com/wp-content/uploads/2018/11/shahkooh2008.pdf ; https://ejournals.epublishing.ekt.gr/index.php/jpentai/article/download/30872/23747 ; https://digifors.cs.up.ac.za/issa/2009/Proceedings/Full/30_Paper.pdf ; https://ideas.repec.org/a/rom/rampas/v2020y2021i37p27-40.html
- UN E-Government Survey: https://desapublications.un.org/sites/default/files/publications/2024-09/%28Chapter%202%29%20E-Government%20Survey%202024%201392024.pdf ; https://desapublications.un.org/sites/default/files/publications/2022-11/Annexes%2BCover.pdf ; https://desapublications.un.org/sites/default/files/publications/2024-09/Technical%20Appendix%20%28Web%20version%29%201292024.pdf ; https://en.bidt.digital/zahlenmonitor/e-government-development-index/
- Data management maturity models: https://datacrossroads.nl/?p=12405 ; https://datacrossroads.nl/2021/04/04/dama-dmbok2-vs-dcam-2-2-differences-and-commonalities/ ; https://datacrossroads.nl/2021/04/19/dama-dmbok2-vs-dcam-2-2-maturity-assessment/ ; https://tdan.com/?p=30607 ; https://fanruan.com/en/glossary/big-data/data-maturity (low reliability, conflicting level counts)
- TM Forum DMM poster: https://www.tmforum.org/resources/standard/digital-maturity-model-poster/
- BIM maturity: https://www.allplan.com/blog/bim-development-levels/ ; https://easychair.org/publications/preprint/cfHw ; https://ascelibrary.com/doi/10.1061/%28ASCE%29CO.1943-7862.0001186 ; https://repository.hku.hk/handle/10722/249208 ; https://www.witpress.com/Secure/elibrary/papers/BIM19/BIM19012FU1.pdf
- Gartner models (secondary): https://www.scdigest.com/assets/news/15-06-11.htm ; https://luhui.substack.com/p/inside-ai-maturity-model ; https://umbrex.com/resources/frameworks/digital-frameworks/gartner-digital-business-maturity-model/
- Industry 4.0 models and sustainability: https://en.acatech.de/publication/industrie-4-0-maturity-index-update-2020/download-pdf?lang=en ; https://www.edb.gov.sg/SIRI ; https://www.open-access.bcu.ac.uk/17159/1/jmmp-10-00273.pdf ; https://ieomsociety.org/proceedings/2022australia/213.pdf
- Digital maturity building-block review: https://jbmp.sbu.ac.ir/article_103740.html?lang=en

**Related Topics**

- Maturity Model Design Methods (descriptive, prescriptive, comparative; Delphi and focus-group validation)
- Capability Maturity Model Integration (CMMI)
- NIST CSF 2.0 Profiles and Tiers, and CMMC or C2M2 cyber maturity models
- HIMSS Digital Health Indicator and Related Healthcare Digital Maturity Assessments
- UN E-Government Survey Methodology and Local Online Services Index
- Data Governance Maturity (DCAM, DAMA-DMBOK, Stanford)
- Smart City and Urban Digital Maturity Models
- Education and Learning-Organization Digital Maturity Frameworks
- Industry 4.0 Maturity Models (acatech, SIRI, IMPULS)
- Benchmarking and Normalizing Scores Across Maturity Models