## Regional Regulatory Frameworks: CE Marking, OSHA, ANSI/RIA R15.06, and CSA Z434


### Overview

While ISO 10218-1/-2:2025 functions as the international technical baseline for industrial and collaborative robot safety, actual legal compliance obligations are determined regionally, through a mix of harmonized standards, national adoptions, and general workplace safety law. This item surveys four major regional frameworks — the EU's CE marking regime, U.S. OSHA regulation, the U.S. national standard ANSI/A3 R15.06 (formerly ANSI/RIA R15.06), and the Canadian standard CSA Z434 — and clarifies how each relates to, and in most cases directly adopts, the underlying ISO 10218 technical content.

### CE Marking and the EU Regulatory Transition

**Key Points**

- CE marking indicates that a machinery product meets the applicable health and safety requirements in the EU and can be traded without restriction in the internal market; for machinery, this has historically been governed by the Machinery Directive 2006/42/EC.
- The EU is currently in a significant regulatory transition: Regulation (EU) 2023/1230, the new Machinery Regulation, was published in June 2023 and will fully replace Directive 2006/42/EC on **20 January 2027**, at which point CE marking and the assessment of partly completed machinery can only be carried out under the new Regulation — there is no dual-application transitional period where both instruments apply simultaneously; a small set of articles applied earlier, from 20 July 2024.
- On 7 September 2026, references to EN ISO 10218-1:2025 and EN ISO 10218-2:2025 were published in the Official Journal of the European Union by Commission Implementing Decision (EU) 2026/2015, making them harmonised standards under the still-current Machinery Directive 2006/42/EC — meaning manufacturers can currently claim presumption of conformity under these standards ahead of the 2027 regulatory switch-over.
- About 90 percent of the new Regulation's provisions are identical to the outgoing Directive, with most changes concentrated in digitalization and connectivity: the revised essential health and safety requirements in Annex III add new provisions on AI, cybersecurity, human-robot collaboration, internet-connected devices, and the safety impact of software updates — provisions that align closely with, and reinforce, the cybersecurity additions already present in ISO 10218-1:2025 itself.
- A "substantial modification" — a physical or digital change to already-placed machinery that introduces a new hazard or increases existing risk — makes whoever performs that modification responsible as the manufacturer of the modified portion, requiring a fresh conformity assessment for that part; this is directly relevant to any integrator retrofitting an existing robot cell with a new arm, tool, or workspace configuration.

### OSHA and the U.S. Legal Framework

**Key Points**

- OSHA (the U.S. Occupational Safety and Health Administration) does not maintain its own robot-specific regulatory standard; industrial and collaborative robot safety obligations in the U.S. instead arise primarily through OSHA's **General Duty Clause**, which requires employers to provide a workplace free from recognized hazards, combined with reliance on **voluntary consensus standards** such as ANSI/A3 R15.06.
- This creates a structurally different compliance picture from the EU: the EU requires CE marking (a pre-market conformity assessment and marking obligation) for machinery including industrial robots, whereas the U.S. has no equivalent pre-market regulatory approval requirement for industrial robots — compliance with voluntary standards like R15.06 is not itself a direct OSHA legal mandate, but demonstrated adherence to such recognized consensus standards is the primary practical evidence used to show General Duty Clause compliance and to establish a reasonable standard of care in litigation or enforcement contexts.
- This asymmetry is functionally significant for any organization operating across both regions: an EU deployment requires affirmative CE marking and a documented conformity assessment before the machinery can be placed on the market, while a U.S. deployment's compliance posture rests on voluntarily adopting and documented adherence to R15.06 (or equivalent) as the practical demonstration of reasonable care, absent a direct federal mandate to do so.

### ANSI/A3 R15.06 (formerly ANSI/RIA R15.06)

**Key Points**

- R15.06 is the U.S. national adoption of ISO 10218 Parts 1 and 2; the standard has gone through several generations — originally combining the international ISO 10218-1 (2006) and ISO 10218-2 (2011) content into ANSI/RIA R15.06-2012, published by the Robotic Industries Association (RIA), which became part of the Association for Advancing Automation (A3) in 2021.
- In September 2025, A3 published **ANSI/A3 R15.06-2025**, the first major revision to this standard in nearly 15 years, updating and replacing ANSI/RIA R15.06-2012 and harmonizing it directly with ISO 10218-1:2025 and ISO 10218-2:2025.
- The scale of the revision mirrors the underlying ISO documents' growth: ISO 10218-1:2025 expanded from 50 to 95 pages and ISO 10218-2:2025 grew from 72 to 223 pages, with ANSI/A3 R15.06-2025 growing correspondingly from 162 to 374 pages; including the separately published Part 3 (Use of Industrial Robot Cells), the complete R15.06 document set now runs to roughly 403 pages.
- Content enhancements in the 2025 revision closely track the ISO 10218:2025 changes already covered in this curriculum: clarified functional safety requirements, integrated guidance for collaborative applications consolidating former ISO/TS 15066 content, updated robot classifications with corresponding safety functions and test methodologies (the Class I/Class II system), and cybersecurity guidance now included as part of safety planning and implementation.
- R15.06-2025 also introduces new content on end-effectors and manual load/unload procedures, derived from the previously separate ISO/TR 20218-1 and ISO/TR 20218-2 technical reports — folding additional guidance into the core standard beyond what was absorbed from ISO/TS 15066 alone.
- One notable terminology refinement specific to the U.S. adoption: R15.06-2025 replaces the term "safety-rated monitored stop" with **"monitored standstill"** for broader technical accuracy — a naming change to be aware of when cross-referencing U.S. and international documentation for what is functionally the same collaborative operation mode covered earlier in this chapter.

### CSA Z434 (Canada)

**Key Points**

- CSA Z434 is the Canadian Standards Association's national standard for industrial robots and robot systems, serving the equivalent national-adoption role in Canada that R15.06 serves in the United States.
- Following the same customary practice of first approving content at the international (ISO) committee level before national adoption, the Canadian Standards Association is publishing both ISO 10218-1:2025 and ISO 10218-2:2025 content as the updated Z434, paralleling the ANSI/A3 R15.06-2025 harmonization process undertaken in the U.S.
- Because both R15.06 and Z434 derive from the same underlying ISO 10218:2025 technical content, an organization operating robot cells across the U.S.-Canada border can expect substantially aligned technical requirements between the two jurisdictions, though each retains its own national legal status and specific adoption/enforcement mechanisms.

### Comparative Summary

| Framework | Jurisdiction | Legal Status | Relationship to ISO 10218:2025 |
| --- | --- | --- | --- |
| CE Marking (2006/42/EC → 2023/1230) | European Union | Mandatory pre-market requirement | EN ISO 10218-1/-2:2025 harmonized under current Directive; full Regulation 2023/1230 applies from 20 Jan 2027 |
| OSHA (General Duty Clause) | United States (federal) | Mandatory general workplace safety law; no robot-specific standard | Indirect — R15.06 compliance serves as practical evidence of reasonable care |
| ANSI/A3 R15.06-2025 | United States (national) | Voluntary consensus standard | Direct national adoption of ISO 10218-1:2025 and ISO 10218-2:2025 |
| CSA Z434 | Canada (national) | National standard | Direct national adoption of ISO 10218-1:2025 and ISO 10218-2:2025 |

### Illustration: Regulatory Framework Relationships (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Regulatory Framework Relationships (svg_diagram)</text>
<rect x="250" y="60" width="200" height="50" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="350" y="90" text-anchor="middle" font-size="11" fill="white">ISO 10218-1/-2:2025</text>
<path d="M 300 110 L 150 160" stroke="#1f2937" stroke-width="2" marker-end="url(#a15)" />
<path d="M 400 110 L 550 160" stroke="#1f2937" stroke-width="2" marker-end="url(#a15)" />
<path d="M 350 110 L 350 160" stroke="#1f2937" stroke-width="2" marker-end="url(#a15)" />
<rect x="60" y="160" width="180" height="60" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="150" y="185" text-anchor="middle" font-size="10" fill="white">EN ISO 10218:2025</text>
<text x="150" y="200" text-anchor="middle" font-size="10" fill="white">→ CE Marking (EU)</text>
<rect x="260" y="160" width="180" height="60" fill="#f59e0b" stroke="#1f2937" stroke-width="2" />
<text x="350" y="185" text-anchor="middle" font-size="10" fill="black">ANSI/A3 R15.06-2025</text>
<text x="350" y="200" text-anchor="middle" font-size="10" fill="black">(United States)</text>
<rect x="460" y="160" width="180" height="60" fill="#f472b6" stroke="#1f2937" stroke-width="2" />
<text x="550" y="185" text-anchor="middle" font-size="10" fill="black">CSA Z434</text>
<text x="550" y="200" text-anchor="middle" font-size="10" fill="black">(Canada)</text>
<path d="M 150 220 L 150 250" stroke="#1f2937" stroke-width="2" marker-end="url(#a15)" />
<path d="M 350 220 L 350 250" stroke="#1f2937" stroke-width="2" marker-end="url(#a15)" />

<text x="150" y="270" text-anchor="middle" font-size="9" fill="`#374151`">Mandatory pre-market</text>

<text x="150" y="282" text-anchor="middle" font-size="9" fill="`#374151`">requirement</text>

<text x="350" y="270" text-anchor="middle" font-size="9" fill="`#374151`">Voluntary standard;</text>

<text x="350" y="282" text-anchor="middle" font-size="9" fill="`#374151`">evidences OSHA General</text>

<text x="350" y="294" text-anchor="middle" font-size="9" fill="`#374151`">Duty Clause compliance</text>

<text x="550" y="270" text-anchor="middle" font-size="9" fill="`#374151`">National standard</text>

</svg>

### Regional Compliance Decision Flow

```mermaid
flowchart TD
    A[Determine Target Market for Robot Deployment] --> B{EU Market?}
    B -- Yes --> C{Placing on Market Before 20 Jan 2027?}
    C -- Yes --> D[CE Mark per Directive 2006/42/EC, using EN ISO 10218:2025 as harmonized standard]
    C -- No --> E[CE Mark per Regulation 2023/1230, including new AI/cybersecurity Annex III requirements]
    B -- No --> F{US Market?}
    F -- Yes --> G[No pre-market mandate; adopt ANSI/A3 R15.06-2025 as consensus standard evidence]
    G --> H[Document compliance to support OSHA General Duty Clause defense]
    F -- No --> I{Canadian Market?}
    I -- Yes --> J[Adopt CSA Z434, ISO 10218:2025-aligned]
    I -- No --> K[Identify applicable local/regional adoption of ISO 10218 series]
```

### Practical Example: Multi-Region Deployment Compliance Planning

Consider a manufacturer producing a Class II collaborative robot arm (per ISO 10218-1:2025 classification) intended for sale into the EU, U.S., and Canadian markets simultaneously in 2026.

For the **EU market**, the manufacturer would pursue CE marking against Directive 2006/42/EC, using the now-harmonized EN ISO 10218-1:2025 and EN ISO 10218-2:2025 as the technical basis for presumption of conformity — while simultaneously beginning preparation for the transition to Regulation 2023/1230's expanded Annex III requirements (cybersecurity, AI/autonomous behavior safety review, digital documentation) ahead of the mandatory 20 January 2027 switch-over, since any units still being placed on the EU market after that date will require full conformity to the new Regulation rather than the outgoing Directive.

For the **U.S. market**, the manufacturer has no equivalent pre-market CE-style obligation, but would voluntarily design and document conformity to ANSI/A3 R15.06-2025 (itself a direct adoption of the same ISO 10218-1:2025 and ISO 10218-2:2025 content), since this is the standard practical evidentiary basis for demonstrating OSHA General Duty Clause compliance to customers, insurers, and in the event of any incident investigation.

For the **Canadian market**, the manufacturer would similarly document conformity to CSA Z434, which — like R15.06 — derives from the same underlying ISO 10218:2025 international technical content, meaning much of the engineering and documentation work performed for the EU and U.S. markets is directly reusable, with jurisdiction-specific adaptation primarily needed for the formal marking/certification and legal-compliance-demonstration mechanisms rather than for the underlying technical safety architecture itself. [Inference: this practical reusability across jurisdictions follows reasonably from all three frameworks' shared ISO 10218:2025 technical basis, though each retains distinct formal certification and documentation procedures not detailed here.]

### Trade-offs and Constraints

**Key Points**

- **Regulatory certainty vs. transition complexity:** The EU's mandatory CE marking regime provides clear pre-market certainty once achieved, but the current 2006/42/EC-to-2023/1230 transition period requires manufacturers to track which regime applies to a given placement date and to plan for the more extensive Annex III requirements arriving in 2027.
- **Flexibility vs. absence of formal pre-market assurance (U.S.):** The U.S. voluntary-consensus-standard model gives manufacturers and integrators more flexibility in how they demonstrate compliance, but provides no equivalent formal pre-market certification comparable to CE marking, shifting more of the compliance burden onto documented internal risk assessment and adherence practices rather than external certification.
- **Harmonization benefit vs. jurisdiction-specific legal mechanisms:** Because R15.06, CSA Z434, and the EU's harmonized EN ISO 10218:2025 standards all derive from the same international ISO content, the underlying technical safety engineering work is highly reusable across regions — but this technical harmonization does not eliminate the need to separately navigate each jurisdiction's distinct legal adoption mechanism, enforcement approach, and documentation requirements.
- **Terminology drift across adoptions:** The R15.06-2025 renaming of "safety-rated monitored stop" to "monitored standstill" illustrates that even closely harmonized national adoptions can introduce their own terminology variations, meaning documentation and training materials intended for multi-region use should account for jurisdiction-specific terminology differences even where the underlying technical function is identical.

### Related Topics / Next Steps

- ISO 10218-1:2025 and ISO 10218-2:2025 Overview (shared international technical basis)
- EU Machinery Regulation 2023/1230: Annex III Cybersecurity and AI Provisions
- OSHA General Duty Clause and Voluntary Consensus Standard Practice in the U.S.
- Robot Class I and Class II Functional Safety Classification (adopted across all regional frameworks)
- Substantial Modification and Re-Certification Obligations for System Integrators
- ANSI/A3 R15.06-2025 Part 3: Use of Industrial Robot Cells
- Multi-Jurisdiction Compliance Documentation Strategies for Global Robot Manufacturers