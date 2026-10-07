## The EU NIS2 Directive


### Overview

The NIS2 Directive (Directive (EU) 2022/2555, "Directive on measures for a high common level of cybersecurity across the Union") is the European Union's revised cybersecurity legal framework, repealing and expanding the original 2016 NIS Directive. It entered into force on 16 January 2023, with a transposition deadline for EU Member States of 17 October 2024. Unlike NIST CSF or IEC 62443, NIS2 is a **legal directive**, not a voluntary framework or technical standard — it establishes binding legal obligations that each Member State must implement through national legislation, meaning actual enforceable requirements vary somewhat by country even though the directive sets a harmonized baseline.

**Transposition status (as of 2026):** the European Commission opened infringement proceedings against 23 member states in April 2025 for missing the October 2024 deadline. By March 2026, five member states (France, Ireland, Luxembourg, Netherlands, and Spain) had still not completed transposition, and in July 2026 the EU referred Ireland, Spain, France, and Netherlands to the Court of Justice of the EU over continued transposition delays. [Unverified] Given the pace of updates, entities should verify the current transposition status in their specific jurisdiction rather than relying on a fixed snapshot, since — Luxembourg's transposition entered into force on 10 May 2026 — the count of compliant states continues to shift. [EU Cybersecurity Regulations › NIS2 › Related EU regulations +3](https://www.risidata.com/regulations/nis2/countries)

### Why NIS2 Exists (vs. NIS1)

**Key Points**

- NIS1 (2016) suffered from inconsistent Member State implementation, narrow sectoral scope, and weak enforcement — leading to fragmented cybersecurity capability across the EU
- NIS2 significantly **broadens sectoral scope**, introduces **direct management liability**, tightens **incident reporting timelines**, and harmonizes **penalty regimes**
- Adopted in response to escalating threats to critical infrastructure, including incidents affecting transport and communications infrastructure across Europe in recent years

### Scope: Entity Classification

NIS2 replaces NIS1's "operator of essential services" model with a broader two-tier classification:

```mermaid
flowchart TD
    ANNEX1["Annex I Sectors (svg_diagram)<br/>High Criticality"]
    ANNEX2["Annex II Sectors<br/>Other Critical"]
    SIZE["Size-Cap Rule:<br/>Medium+ enterprises<br/>(50+ staff or €10M+ turnover)"]

    ANNEX1 --> ESSENTIAL["Essential Entities"]
    ANNEX2 --> IMPORTANT["Important Entities"]
    SIZE --> ANNEX1
    SIZE --> ANNEX2
```

**Annex I (high-criticality) sectors** include: Energy (electricity, oil, gas, hydrogen), Transport, Banking, Financial Market Infrastructure, Health, Drinking Water, Wastewater, Digital Infrastructure (data centers, DNS providers, cloud), ICT Service Management (B2B), Public Administration, and Space.

**Annex II (other critical) sectors** include: Postal/courier services, Waste Management, Chemicals manufacturing/distribution, Food production/distribution, Manufacturing (medical devices, computers/electronics, machinery, motor vehicles), Digital Providers (online marketplaces, search engines, social networking platforms), and Research organizations.

- The **size-cap rule** generally applies: medium and large enterprises (≥50 employees or ≥€10 million annual turnover) in scoped sectors are captured, though Member States may designate specific smaller entities as in-scope where justified by criticality
- Essential Entities face proactive supervision (ex-ante); Important Entities are generally supervised reactively (ex-post, following an incident or evidence of non-compliance)

### Relevance to OT/Industrial Environments

Many Annex I sectors are OT-heavy by nature — Energy, Water, Wastewater, Transport, and Manufacturing all rely extensively on industrial control systems. NIS2 therefore has direct and substantial implications for OT security programs, even though it does not itself prescribe OT-specific technical controls:

| NIS2 Obligation | OT Implication |
| --- | --- |
| Risk-management measures (Art. 21) | Must extend to ICS/SCADA environments, not just corporate IT |
| Incident reporting (Art. 23) | OT-originated incidents affecting service continuity are reportable |
| Supply chain security | Applies to OT vendors, integrators, and remote-access providers |
| Business continuity | Must account for physical process continuity, not just data/IT recovery |

Organizations typically implement NIS2's Article 21 risk-management measures in OT environments using the same technical frameworks already covered — IEC 62443 for architecture and controls, NIST CSF or ISO/IEC 27001 for governance — with NIS2 functioning as the overarching legal compliance driver rather than a new technical methodology.

### Article 21: Cybersecurity Risk-Management Measures

NIS2 mandates a baseline, non-exhaustive list of measures entities must implement, described as an "all-hazards approach":

**Key Points**

- Policies on risk analysis and information system security
- Incident handling
- Business continuity (backup management, disaster recovery, crisis management)
- Supply chain security, including security-related aspects of relationships with direct suppliers/providers
- Security in network and information systems acquisition, development, and maintenance, including vulnerability handling and disclosure
- Policies to assess effectiveness of risk-management measures
- Basic cyber hygiene practices and cybersecurity training
- Policies on cryptography and encryption
- Human resources security, access control policies, and asset management
- Use of multi-factor authentication, secured voice/video/text communications, and secured emergency communications

### Article 23: Incident Reporting Obligations

A significantly stricter reporting regime than NIS1:

```mermaid
flowchart LR
    INCIDENT["Significant Incident (svg_diagram)<br/>Occurs"] --> EARLY["Early Warning<br/>within 24 hours"]
    EARLY --> NOTIFY["Incident Notification<br/>within 72 hours"]
    NOTIFY --> FINAL["Final Report<br/>within 1 month"]
```

- **Early warning** (within 24 hours): indicates whether the incident is suspected to be caused by unlawful/malicious acts or could have cross-border impact
- **Incident notification** (within 72 hours): updates the early warning with an initial assessment, severity, and indicators of compromise
- **Final report** (within one month): detailed description, root cause, mitigation measures, and cross-border impact where relevant
- A "significant incident" is one causing (or capable of causing) severe operational disruption/financial loss, or affecting other persons through considerable material/non-material damage

### Governance and Management Liability

- Article 20 imposes **direct accountability on management bodies** for approving and overseeing cybersecurity risk-management measures — a notable departure from NIS1, where liability was more diffuse
- Management bodies must undergo cybersecurity training and can face liability (including, in some Member State transpositions, temporary bans from management functions) for non-compliance
- [Inference] This provision is widely viewed as intended to elevate cybersecurity from a purely technical/IT concern to a board-level governance responsibility, directly paralleling the "Govern" function's emphasis in NIST CSF 2.0.

### Enforcement and Penalties

NIS2 sets minimum penalty thresholds of €10 million or 2% of global annual turnover (whichever is higher) for Essential Entities, with somewhat lower minimums for Important Entities; Member States may exceed these minimums, and some add requirements beyond the directive's floor ("gold-plating"), particularly around sector-specific rules, reporting timelines, or supply chain obligations. [presencis](https://cdn.presencis.com/regulations/nis2/national/)[presencis](https://cdn.presencis.com/regulations/nis2/national/)

**Example**

Illustrative national divergence organizations must track:

- Austria's implementing law (NISG 2026) entered into force October 2026, while Belgium's NIS2 Law entered into force back in October 2024 — a two-year gap between neighboring Member States' effective compliance dates [risidata](https://www.risidata.com/regulations/nis2/countries)[risidata](https://www.risidata.com/regulations/nis2/countries)
- Germany's implementation (NIS2UmsuCG) took effect December 6, 2025, introducing BSI Act amendments and registration requirements for covered entities [compliancehub](https://compliancehub.wiki/laws/nis2/)
- Each Member State designates its own **competent authority** and **national CSIRT**, meaning a multinational entity operating across several Member States may face parallel reporting obligations to different authorities for the same cross-border incident

### Practical Compliance Approach

**Output**

A typical OT-relevant NIS2 compliance workstream:

| Step | Activity | Framework Reference |
| --- | --- | --- |
| 1 | Determine entity classification (Essential/Important) and applicable national law | National transposition act |
| 2 | Conduct all-hazards risk assessment across IT and OT | ISO/IEC 27005, IEC 62443-3-2 |
| 3 | Implement Article 21 baseline measures, extended to OT scope | IEC 62443, NIST CSF |
| 4 | Establish 24hr/72hr/1-month incident reporting workflow to national CSIRT | Art. 23 |
| 5 | Formalize management body oversight and training | Art. 20 |
| 6 | Address supply chain risk for OT vendors/integrators | IEC 62443-2-4, -4-1 |

### Relationship to Other EU Instruments

- **CER Directive** (Critical Entities Resilience) — the physical-security counterpart to NIS2, covering resilience of critical infrastructure against non-cyber threats, often transposed alongside NIS2 in national "critical infrastructure" packages
- **EU Cybersecurity Act** — governs ENISA's mandate and the EU cybersecurity certification framework; a 2026 revision proposal to the Cybersecurity Act was under discussion as of January 2026 [compliancehub](https://compliancehub.wiki/laws/nis2/)
- **DORA** (Digital Operational Resilience Act) — sector-specific *lex specialis* for financial entities, taking precedence over NIS2 for that sector
- Non-EU jurisdictions are producing parallel legislation: the UK's Cyber Security and Resilience Bill reached the House of Lords Committee Stage from September 2026, with Royal Assent expected late 2026 and substantive effect around 2028 via secondary legislation [compliancehub](https://compliancehub.wiki/laws/nis2/)

### Conclusion

NIS2 represents the EU's shift from a fragmented, narrowly-scoped cybersecurity legal regime to a broad, harmonized-in-principle but nationally-varied-in-practice compliance obligation spanning most critical infrastructure sectors, including OT-heavy industries like energy, water, and manufacturing. Because transposition remains incomplete and inconsistent across Member States — with ongoing infringement proceedings and even CJEU referrals as of mid-2026 — organizations operating across the EU must track jurisdiction-specific implementing legislation rather than assuming a single uniform standard, while using established technical frameworks (IEC 62443, NIST CSF, ISO/IEC 27001) to satisfy the directive's substantive risk-management requirements in OT environments.

**Related Topics**

- CER Directive and Physical Resilience of Critical Infrastructure
- Mapping NIS2 Article 21 Measures to IEC 62443 Controls
- Cross-Border Incident Reporting Challenges for Multinational OT Operators
- Management Liability Provisions Across NIS2 National Transpositions
- DORA vs. NIS2 Scope Boundaries for Financial-Sector OT
- Comparing NIS2 Enforcement to NERC CIP Penalty Structures
- EU Cybersecurity Act and ENISA Certification Schemes