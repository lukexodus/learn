## Child Labor and Young Worker Protections


### Conceptual Foundations

Child labor and young worker protections is the domain within human rights due diligence addressing work performed by individuals below legally or internationally recognized minimum ages, and the distinct — but related — set of protections required for young workers who are legally permitted to work but remain below the age of full adult labor protection. The discipline requires precise definitional separation, since not all work performed by children constitutes "child labor" in the technical sense, and conflating the two categories undermines both accurate risk assessment and appropriate remediation.

The authoritative legal framework rests on two core ILO conventions:

- **ILO Minimum Age Convention, 1973 (No. 138)**: establishes the general principle that the minimum age for admission to employment shall not be less than the age of completion of compulsory schooling, and in any case not less than 15 years (14 years permitted for developing countries under specified conditions), with a higher minimum age of 18 for hazardous work.
- **ILO Worst Forms of Child Labour Convention, 1999 (No. 182)**: defines and requires immediate action to eliminate the "worst forms" of child labor regardless of the general minimum age framework — treating these as a distinct, higher-severity category requiring urgent elimination rather than gradual regulation.

**Key Points**

- Not all work by children is child labor: light work performed by children above a specified minimum age (typically 12–13 under ILO guidance), that does not interfere with schooling and is not hazardous, is generally permitted and distinguished from child labor requiring elimination.
- "Worst forms of child labor" under Convention 182 is a legally distinct, higher-severity category — encompassing slavery-like practices, trafficking, forced recruitment for armed conflict, use in prostitution or pornography, use in illicit activities, and hazardous work likely to harm health, safety, or morals — and is treated as requiring immediate elimination regardless of local minimum-age exceptions.
- Age verification itself is a significant practical challenge in many production regions where birth registration is incomplete, making document-based verification alone insufficient without complementary methods.

### Definitional Structure

```mermaid
flowchart TD
    A["Work Performed by a Minor (svg_diagram)"] --> B{Below Minimum<br/>Employment Age?}
    B -->|No, but below 18| C[Young Worker:<br/>Legal but Requires<br/>Enhanced Protections]
    B -->|Yes| D{Light Work Exception<br/>Applies?}
    D -->|Yes: age-appropriate,<br/>non-hazardous, schooling<br/>unaffected| E[Permitted Light Work]
    D -->|No| F[Child Labor]
    F --> G{Worst Form per<br/>Convention 182?}
    G -->|Yes: slavery-like,<br/>trafficking, hazardous,<br/>illicit, armed conflict| H[Worst Form of<br/>Child Labor:<br/>Immediate Elimination Required]
    G -->|No| I[Child Labor:<br/>Requires Remediation<br/>per National Timeline]
```

**Young Worker**: an individual who has reached the legal minimum working age but is below 18, permitted to work but subject to enhanced protections — restrictions on hazardous tasks, night work, and maximum hours — reflecting continued physical and developmental vulnerability even after minimum-age thresholds are met.

**Light Work Exception**: a bounded exception under Convention 138 permitting children as young as 12–13 (in the standard framework; 12 in some developing-country provisions) to perform work that is not likely to be harmful to health or development and does not prejudice school attendance or participation in vocational guidance — a deliberately narrow carve-out, not a general permission for underage work.

**Worst Forms**: per Convention 182, comprising (a) slavery-like practices including trafficking and debt bondage, (b) use in prostitution or pornography, (c) use in illicit activities such as drug production/trafficking, and (d) hazardous work likely to harm health, safety, or morals — this last category requiring national-level determination of which specific occupations qualify as hazardous.

### Supply Chain Risk Mapping for Child Labor

Consistent with the general tiered-visibility challenge in human rights due diligence, child labor risk is disproportionately concentrated at supply chain tiers with weaker buyer visibility — smallholder agricultural production, artisanal extraction, and home-based or informal subcontracted manufacturing.

**Sector Risk Signatures**

- Certain agricultural commodities relying on smallholder or family-farm production structures, where seasonal or family labor including children is culturally normalized in some regions, complicating the distinction between problematic child labor and family-farm participation that may fall within light-work exceptions.
- Certain artisanal and small-scale mining operations, frequently informal and outside standard labor inspection reach.
- Informal, home-based, or deep-subcontracted manufacturing tiers (e.g., unauthorized subcontracting beyond an audited Tier 1 facility), where work may occur entirely outside the visibility of standard facility-based social audits.

The same reference sources noted for forced labor risk screening — the U.S. Department of Labor's *List of Goods Produced by Child Labor or Forced Labor* and ILO sectoral risk guidance — apply directly to child labor risk mapping, since the two categories frequently share overlapping commodity and geographic risk signatures, though they remain legally distinct violations requiring separately tracked findings.

```mermaid
flowchart LR
    subgraph HighRisk["Elevated Risk Tiers (svg_diagram)"]
        A[Smallholder Agriculture]
        B[Artisanal/Small-Scale Mining]
        C[Unauthorized Subcontracting<br/>/ Home-Based Work]
    end
    subgraph Visibility["Buyer Visibility"]
        D[Lowest at deep/informal tiers]
    end
    HighRisk -.->|Inverse relationship| Visibility
    D --> E[Standard Facility Audits<br/>Frequently Insufficient]
```

### Age Verification Methodology

**Key Points**

- Document-based age verification (birth certificates, national ID) is the standard first-line method but is unreliable in regions with incomplete birth registration systems, and documents themselves can be fraudulent or altered, particularly where families or intermediaries have incentive to misstate a child's age to secure employment.
- Bone age or dental assessment methods exist as a supplementary physiological verification technique but carry significant margins of error and raise their own ethical and practical concerns regarding invasive testing of workers; they are generally treated as a last-resort supplementary method rather than a primary verification tool.
- Cross-referencing multiple independent sources — school enrollment records, community/village leader attestation, and household registration data alongside official documents — improves verification confidence in settings where any single source is individually unreliable.

**Standard Verification Workflow**

```mermaid
flowchart TD
    A["Worker Age Verification (svg_diagram)"] --> B[Primary: Official<br/>Document Review]
    B --> C{Document Available<br/>and Credible?}
    C -->|Yes, no red flags| D[Age Confirmed]
    C -->|No or Uncertain| E[Secondary: Cross-Reference<br/>School/Community Records]
    E --> F{Consistent Age<br/>Estimate?}
    F -->|Yes| D
    F -->|No, Concern Remains| G[Escalate: Specialized<br/>Assessment / Withdraw<br/>from Hazardous Tasks<br/>Pending Resolution]
```

A recurring operational principle: where a worker's age is genuinely uncertain and evidence suggests possible under-age status, the precautionary response is to remove the individual from hazardous or full-adult-duty tasks pending resolution, rather than continuing full deployment while verification is pursued — reflecting the same precautionary logic applied broadly in child protection practice.

### Remediation Approach Specific to Child Labor

**Key Points**

- Remediation for confirmed child labor cases differs meaningfully from adult forced labor remediation in one critical respect: abrupt removal of a child from work without a corresponding support plan can worsen the child's situation if the income was supporting family subsistence or the child's own education costs — leading remediation guidance (including from organizations such as UNICEF and the ILO) to favor structured transition plans over immediate, unconditioned dismissal.
- A standard remediation transition plan addresses the underlying economic driver (family income support, often through the family's continued employment or alternative income support), ensures the child's enrollment in and attendance at school, and includes monitoring to confirm the child does not simply shift to an equally or more hazardous informal alternative (a documented risk sometimes termed "remediation displacement").
- Where child labor is identified in the worst-forms category (hazardous work, trafficking, or illicit-activity involvement), the urgency and severity of required response is materially higher than for a light-work-boundary case, mirroring the severity-differentiated response principle applied to forced labor.

```mermaid
flowchart TD
    A["Confirmed Child Labor Case (svg_diagram)"] --> B{Worst Form per<br/>Convention 182?}
    B -->|Yes| C[Immediate Removal<br/>from Hazardous/Illicit Work]
    B -->|No, general child labor| D[Structured Transition Plan]
    C --> E[Coordinate Specialized<br/>Child Protection Response]
    D --> F[Address Family<br/>Income Driver]
    D --> G[Ensure School<br/>Enrollment/Attendance]
    D --> H[Monitor for<br/>Remediation Displacement]
```

### Young Worker Protections

Distinct from child labor remediation, young worker protections apply to legally employed workers aged 15/16–18 (per applicable national minimum age) and typically require:

- **Hazardous work restrictions**: prohibition from tasks classified as hazardous under national hazardous work lists developed pursuant to Convention 138/182, even where the worker is legally old enough for general employment.
- **Working hours and night work limits**: stricter maximum daily/weekly hour limits and prohibition or restriction of night shift work relative to adult workers, reflecting continued developmental vulnerability.
- **Enhanced health and safety supervision**: closer supervisory oversight and, in some frameworks, mandatory health assessments prior to and during hazardous-adjacent work assignments.

### Legal and Regulatory Context

Child labor findings are addressed both through general mandatory HRDD legislation (the EU CSDDD, national due diligence laws, and disclosure regimes covered under the broader human rights due diligence process) and through commodity-specific import restrictions analogous to forced labor enforcement mechanisms, since child labor and forced labor findings frequently trigger overlapping legal exposure under frameworks such as U.S. Section 307 Tariff Act enforcement.

[Inference]: Specific national minimum-age thresholds, hazardous work list contents, and light-work exception parameters vary by jurisdiction and are periodically revised; the figures cited above reflect the general ILO Convention 138/182 framework and should be verified against the specific national legislation applicable to any given sourcing geography.

### Related Topics

- ILO Convention 138 (Minimum Age) and Convention 182 (Worst Forms) Full Ratification Status by Country
- Light Work Exception Boundaries and National Implementation Variance
- Age Verification Methodology Limitations in Incomplete Civil Registration Settings
- Remediation Displacement Risk in Child Labor Transition Programs
- Hazardous Work Lists and Young Worker Task Restriction Frameworks
- Smallholder Agricultural Supply Chains and Family Labor Risk Assessment
- UNICEF Children's Rights and Business Principles Integration with UNGP HRDD