## Healthcare Digital Maturity Models (HIMSS EMRAM)


### Overview

A **digital maturity model** in healthcare is a staged framework that measures how completely and how effectively a care organisation has adopted digital capabilities. The **HIMSS Electronic Medical Record Adoption Model (EMRAM)** is the most widely cited example. It was developed by HIMSS (Healthcare Information and Management Systems Society) and first published in the mid-2000s for US hospitals. It was later adopted internationally, including in Europe, the Middle East, Asia-Pacific, and Latin America. It scores hospitals on a cumulative scale from **Stage 0 to Stage 7**, where each stage requires every capability of the stages below it.

**Key Points**

- EMRAM is a **cumulative, gated** model: a hospital cannot be credited with Stage 5 if a Stage 3 capability is missing.
- It measures the **adoption and use of clinical technology** (ordering, documentation, medication safety, imaging, decision support, data exchange and analytics), not clinical outcomes.
- Stages 6 and 7 are typically associated with independent validation (for example, an on-site review). [Unverified: validation requirements and scoring thresholds differ by region and model version. Check the current HIMSS criteria.]
- EMRAM sits inside a wider HIMSS family of models, each covering a different scope (outpatient, infrastructure, analytics, interoperability, consumer engagement).
- Because HIMSS revises criteria periodically, stage definitions below reflect the classic structure. Behaviour and exact requirements may vary by version.

### Purpose and Origin

- **Benchmarking:** compares hospitals within a country, health system, or peer group using a common scale.
- **Roadmapping:** gives executives a sequence of investments (for example, closed-loop medication administration before full physician documentation).
- **Procurement and policy signalling:** some health ministries and regional programmes have used target stages as policy goals or funding conditions. [Inference: use varies by jurisdiction.]
- **Assurance:** a validated high stage is used as evidence of safe, consistent digital practice, although it does not by itself guarantee quality.

### The EMRAM Stages

| Stage | Name (classic) | Core capabilities required (cumulative) |
| --- | --- | --- |
| 0 | Some ancillary systems not installed | One or more of the three major ancillary systems (laboratory, radiology, pharmacy) not yet installed |
| 1 | Major ancillary clinical systems installed | Laboratory, radiology, and pharmacy information systems in place |
| 2 | Clinical data repository (CDR) | CDR with controlled medical vocabulary, basic clinical decision support (CDS), and possible health information exchange (HIE) capability |
| 3 | Clinical documentation | Nursing and clinical documentation (for example, flow sheets), CDS with error checking for order entry, PACS available outside radiology |
| 4 | Computerised provider order entry (CPOE) | CPOE with CDS based on clinical protocols |
| 5 | Closed-loop medication administration and full PACS | Electronic medication administration record (eMAR) with barcode or equivalent scanning to match patient, drug, dose, route, and time. Full radiology PACS that replaces film |
| 6 | Physician documentation and full CDS | Structured physician documentation templates, full CDS with variance and compliance support, closed-loop processes extended across orders and specimens |
| 7 | Complete electronic medical record | Paperless chart, structured data exchange (for example, standards-based continuity-of-care documents) with other care settings, data warehouse and analytics used for quality and outcomes improvement |

#### Stage Progression

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>EMRAM Cumulative Stage Ladder (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold">EMRAM Cumulative Stage Ladder (svg_diagram)</text>
<rect x="20" y="280" width="80" height="30" fill="#edf2f7" stroke="#4a5568" />
<text x="60" y="299" text-anchor="middle">0 Partial</text>
<rect x="110" y="250" width="80" height="60" fill="#e2e8f0" stroke="#4a5568" />
<text x="150" y="284" text-anchor="middle">1 Ancillary</text>
<rect x="200" y="220" width="80" height="90" fill="#cbd5e0" stroke="#4a5568" />
<text x="240" y="269" text-anchor="middle">2 CDR</text>
<rect x="290" y="190" width="80" height="120" fill="#bee3f8" stroke="#2b6cb0" />
<text x="330" y="254" text-anchor="middle">3 Nursing</text>
<text x="330" y="270" text-anchor="middle">docs</text>
<rect x="380" y="160" width="80" height="150" fill="#90cdf4" stroke="#2b6cb0" />
<text x="420" y="239" text-anchor="middle">4 CPOE</text>
<text x="420" y="255" text-anchor="middle">+ CDS</text>
<rect x="470" y="130" width="80" height="180" fill="#9ae6b4" stroke="#2f855a" />
<text x="510" y="224" text-anchor="middle">5 Closed-</text>
<text x="510" y="240" text-anchor="middle">loop meds</text>
<rect x="560" y="100" width="80" height="210" fill="#68d391" stroke="#2f855a" />
<text x="600" y="209" text-anchor="middle">6 Physician</text>
<text x="600" y="225" text-anchor="middle">docs, full CDS</text>
<rect x="650" y="70" width="90" height="240" fill="#38a169" stroke="#22543d" />
<text x="695" y="189" text-anchor="middle" fill="#ffffff">7 Complete</text>
<text x="695" y="205" text-anchor="middle" fill="#ffffff">EMR, analytics</text>
<text x="380" y="326" text-anchor="middle" fill="#4a5568">Each stage includes all requirements of the stages below it</text>
</svg>

#### What Each Transition Means in Practice

- **Stage 1 to 2:** moves from siloed departmental systems to a shared clinical data store with standard vocabularies. This is the foundation for any later decision support or exchange.
- **Stage 3 to 4:** moves clinicians from paper orders to electronic order entry, which reduces transcription errors and enables protocol-based alerts.
- **Stage 4 to 5:** the largest patient-safety step for many hospitals. It links the order, the dispensed drug, and the bedside administration in a verified loop.
- **Stage 5 to 6:** extends structure to physician documentation so that data becomes computable and supports richer decision support.
- **Stage 6 to 7:** shifts the goal from internal digitisation to paperless operation, interoperability, and use of data for continuous improvement.

### Closed-Loop Medication Administration

Closed-loop medication administration (CLMA) is the defining capability of Stage 5. It enforces the "rights" of medication administration electronically. Five are traditional (patient, drug, dose, route, time), and some organisations extend the list.

```mermaid
flowchart LR
    A["Prescriber enters order in CPOE"] --> B["Decision support checks: allergy, interaction, dose"]
    B --> C["Pharmacist verifies order"]
    C --> D["Dispensing: labelled, barcoded dose"]
    D --> E["Nurse scans patient wristband"]
    E --> F["Nurse scans medication barcode"]
    F --> G{"Match: patient, drug, dose, route, time?"}
    G -- "Yes" --> H["Administration recorded in eMAR"]
    G -- "No" --> I["Alert and override documentation"]
    I --> F
    H --> J["Data feeds analytics and safety reporting"]
```

**Key Points**

- The loop is only "closed" when the administration event is verified against the original order, not merely recorded afterwards.
- Override rates and alert fatigue are operational indicators that mature organisations monitor alongside the stage itself. [Inference: commonly tracked, but no universal EMRAM threshold exists.]

### Assessment Process

```mermaid
flowchart TD
    A["Organisation registers for assessment"] --> B["Completes capability questionnaire"]
    B --> C["Self-reported stage calculated"]
    C --> D{"Stage 6 or 7 claimed?"}
    D -- "No" --> E["Results reviewed and benchmark report issued"]
    D -- "Yes" --> F["Independent validation: documentation review and on-site or remote check"]
    F --> G["Stage confirmed, adjusted, or not granted"]
    G --> E
    E --> H["Improvement roadmap and reassessment"]
```

- Organisations typically answer a structured questionnaire about installed systems and the extent of use. Scoring considers **both presence and depth of use** (for example, the percentage of orders entered via CPOE). [Unverified: exact percentage thresholds and scoring weights are version-specific.]
- Results are shared with the organisation and, depending on programme rules, may be published in aggregate or recognised publicly.
- Reassessment cycles let organisations demonstrate progress and sustain stages they have already reached.

### Worked Example: Computing a Cumulative Stage

The example below models EMRAM's cumulative logic. The capability names are simplified and illustrative, and they do not reproduce the official scoring instrument.

```python
STAGES = [
    (1, ["lis", "ris", "pharmacy"]),
    (2, ["cdr", "controlled_vocab", "basic_cds"]),
    (3, ["nursing_docs", "cds_error_checking", "pacs_outside_radiology"]),
    (4, ["cpoe", "cds_protocols"]),
    (5, ["closed_loop_medication", "full_rpacs"]),
    (6, ["structured_physician_docs", "full_cds", "closed_loop_orders"]),
    (7, ["complete_emr", "ccd_exchange", "analytics", "continuity_of_care"]),
]

def emram_stage(caps):
    """Highest stage whose requirements, and all lower stages', are met."""
    stage = 0
    for level, reqs in STAGES:
        if all(caps.get(r, False) for r in reqs):
            stage = level
        else:
            break  # cumulative: one gap blocks every higher stage
    return stage

def gaps(caps, stage):
    reqs = dict(STAGES).get(stage + 1, [])
    return [r for r in reqs if not caps.get(r, False)]

hospital = {
    "lis": True, "ris": True, "pharmacy": True,
    "cdr": True, "controlled_vocab": True, "basic_cds": True,
    "nursing_docs": True, "cds_error_checking": True,
    "pacs_outside_radiology": True,
    "cpoe": True, "cds_protocols": False,
    "closed_loop_medication": True, "full_rpacs": False,
}

stage = emram_stage(hospital)
total = sum(len(reqs) for _, reqs in STAGES)
have = sum(1 for v in hospital.values() if v)

print(f"Validated stage: {stage}")
print(f"Next stage: {stage + 1}")
print(f"Missing for next stage: {gaps(hospital, stage)}")
print(f"Raw capability coverage: {have}/{total} ({100 * have / total:.1f}%)")
```

**Output**



```
Validated stage: 3
Next stage: 4
Missing for next stage: ['cds_protocols']
Raw capability coverage: 11/20 (55.0%)
```

**Explanation**

- The hospital already has closed-loop medication administration (a Stage 5 capability), yet its stage is **3**, because protocol-based decision support (Stage 4) is missing. This demonstrates the gating rule.
- Raw coverage is

$$C = \frac{n_{met}}{n_{total}} = \frac{11}{20} = 0.55$$

- Coverage and stage answer different questions. **Stage** reflects the verified foundation. **Coverage** shows how much higher-level work is already in progress, and it helps prioritise the cheapest route to the next stage.

### The Wider HIMSS Model Family

| Model | Scope |
| --- | --- |
| EMRAM | Inpatient (acute hospital) clinical information system adoption |
| O-EMRAM | Outpatient and ambulatory clinical adoption |
| INFRAM | Infrastructure adoption and resilience (networks, security, cloud, integration) |
| CCMM | Continuity of Care Maturity Model: interoperability and care coordination across settings |
| AMAM | Analytics Maturity Adoption Model: use of data and analytics |
| DHI | Digital Health Indicator: a broader, self-assessment-based view of digital maturity across dimensions such as governance, interoperability, and person-enabled health |

[Unverified: model names, scope, and availability have changed over time. Confirm the current portfolio on the HIMSS site before citing.]

**Complementary frameworks outside HIMSS**

- **NHS digital maturity assessments:** national-level self-assessments used to guide digital investment in the English NHS. [Unverified: format and naming have changed between editions.]
- **Generic capability maturity models:** staged models (initial, repeatable, defined, managed, optimising) that can be applied to health IT governance and process discipline.
- **National and regional eHealth strategies:** some countries define their own indicator sets aligned to interoperability and patient-access goals.

### Digital Maturity and Sustainability

Healthcare digital maturity has a sustainability dimension in three senses:

1. **Operational sustainability:** a stage reached but not maintained erodes. Sustaining Stage 5 to 7 practices depends on clinical champions, training, funded support teams, and structured optimisation of alerts, templates, and workflows.
2. **Environmental sustainability:** paperless operation (Stage 7) reduces paper, printing, physical records storage, and courier movements. Digital infrastructure brings its own footprint in energy, cooling, and device lifecycle, so mature organisations track data-centre or cloud energy use and e-waste alongside clinical KPIs. [Inference: EMRAM does not score environmental impact, so organisations usually add their own indicators.]
3. **Financial sustainability:** staged roadmapping avoids stranded investments, for example buying analytics tooling before the data is captured in structured form.

**Sustainability indicators often added to an EMRAM-based roadmap**

- Share of orders and documentation captured in structured form
- Medication-related alert override rate and adverse event trend
- Reduction in paper volume and physical record storage
- Energy use of hosted clinical systems per patient encounter
- Workforce training coverage and system-related turnover or burnout signals
- Downtime hours and recovery-time performance

### Practical Roadmap Using EMRAM

1. **Baseline:** run a capability inventory against the stage requirements and record both stage and coverage.
2. **Identify the gating gap:** find the lowest unmet requirement, since it blocks every stage above it.
3. **Prioritise by patient safety and dependency:** for many hospitals this means CPOE and closed-loop medication administration before advanced analytics.
4. **Build governance:** form a clinical informatics committee, define data standards, and assign owners for each capability.
5. **Invest in adoption, not just installation:** measure actual use (for example, percentage of orders entered electronically, barcode scan compliance).
6. **Validate and reassess:** schedule formal assessment for the target stage and repeat periodically.
7. **Extend beyond the stage:** add outcome, experience, and sustainability indicators that EMRAM itself does not cover.

### Strengths and Limitations

**Strengths**

- Clear, widely recognised scale that executives and boards understand.
- Cumulative design encourages a safe sequence of investment.
- Large international peer group for benchmarking.
- Independent validation at high stages adds credibility.

**Limitations**

- **Adoption is not outcome:** a high stage shows capability and use, not that patients are safer or healthier. Studies linking stage to outcomes have produced mixed or context-dependent results. [Unverified: check specific studies before citing a relationship.]
- **Hospital and technology focus:** community, social care, and patient-facing digital services receive less emphasis in the classic inpatient model.
- **Self-report bias below the validated stages:** results depend on the accuracy of the organisation's own responses.
- **Vendor and cost considerations:** progressing through the stages can be expensive, and smaller or resource-constrained facilities may find the pathway difficult.
- **Version drift:** criteria evolve, so a stage achieved under one version may not map exactly onto a later one.
- **Benchmark gaming risk:** organisations may optimise for the score rather than for clinical value. Pair the stage with outcome and usability metrics.

**Conclusion**

HIMSS EMRAM turns the broad idea of "digital hospital" into a concrete eight-stage ladder with a gating rule: every stage requires all of the stages below it. Used well, it guides a safe sequence of investment, from ancillary systems and a clinical data repository through CPOE, closed-loop medication administration, structured physician documentation, and finally paperless, interoperable, analytics-driven care. Its value grows when it is combined with outcome measures, workforce and usability indicators, and sustainability metrics, because the stage measures what has been adopted rather than what has been achieved.

**Related Topics**

- HIMSS INFRAM, CCMM, AMAM, and the Digital Health Indicator
- Outpatient and ambulatory maturity models (O-EMRAM)
- Clinical decision support design and alert fatigue management
- Health information exchange standards (HL7 FHIR, CDA, IHE profiles)
- Medication safety and barcode medication administration compliance metrics
- Clinical informatics governance and change management
- Health IT infrastructure resilience and cybersecurity maturity
- Green IT and environmental reporting for healthcare providers
- Patient-reported outcome and digital inclusion measures in digital health