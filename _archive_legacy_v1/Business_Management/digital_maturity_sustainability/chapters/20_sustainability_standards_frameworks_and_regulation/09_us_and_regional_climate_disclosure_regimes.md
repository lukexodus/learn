## US and Regional Climate Disclosure Regimes


**Key Points**

- The US has no operative federal climate disclosure rule as of this writing. The SEC's 2024 climate rules never took effect, and the SEC proposed rescinding them in their entirety on 29 May 2026. [debevoise](https://www.debevoise.com/insights/publications/2026/06/sec-proposes-to-rescind-climate-disclosure-rules)
- California is the only US state with enacted entity-level climate disclosure statutes: SB 253 (emissions) and SB 261 (climate-related financial risk). SB 253 is the only such mandate moving toward implementation, with its first report targeted for 10 November 2026 pending completion of the implementing regulation. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)
- SB 261 enforcement is paused by a Ninth Circuit injunction pending appeal, which applies to SB 261 only and not SB 253. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Outside the US, most regional regimes converge on the ISSB standards (IFRS S1 and IFRS S2), with jurisdiction-specific scope, timing and assurance rules.
- For digital maturity, the practical response is a single, entity-level, auditable emissions and climate-risk data foundation built on the GHG Protocol and the TCFD/IFRS S2 structure. Regime-specific reports can then be generated from it.
- Status information below reflects sources dated through early September 2026. Several items depend on pending agency or court actions, so verify against primary sources before relying on any date. This material is educational and not legal advice.

### Landscape Overview

```mermaid
flowchart TD
    A[Company] --> B{US-listed or SEC registrant?}
    B -->|Yes| C[Existing SEC materiality-based disclosure and 2010 climate guidance]
    B -->|No or also| D{Doing business in California and revenue above threshold?}
    C --> D
    D -->|Revenue above USD 1bn| E[SB 253: Scope 1 and 2 reporting, Scope 3 later]
    D -->|Revenue above USD 500m| F[SB 261: climate-related financial risk report, enforcement paused]
    D -->|Below thresholds| G[No California statutory duty, but may be a data-requesting business partner]
    A --> H{Listed or operating outside the US?}
    H --> I[ISSB-aligned regimes: Australia, UK, Japan, Singapore, Hong Kong, others]
    H --> J[EU CSRD and ESRS]
    E --> K[Single entity-level emissions data foundation]
    F --> K
    I --> K
    J --> K
```

### US Regime Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="100%" role="img" aria-labelledby="us-tl-title">
<title id="us-tl-title">US Climate Disclosure Timeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="270" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">US Climate Disclosure Timeline (svg_diagram)</text>
<line x1="30" y1="135" x2="880" y2="135" stroke="#6b7280" stroke-width="3" />
<g fill="#2563eb" stroke="#ffffff" stroke-width="2">
<circle cx="60" cy="135" r="8" />
<circle cx="170" cy="135" r="8" />
<circle cx="280" cy="135" r="8" />
<circle cx="390" cy="135" r="8" />
<circle cx="500" cy="135" r="8" />
<circle cx="610" cy="135" r="8" />
<circle cx="720" cy="135" r="8" fill="#dc2626" />
<circle cx="830" cy="135" r="8" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111827">
<text x="60" y="97" font-weight="bold">6 Mar 2024</text>
<text x="60" y="113">SEC rules adopted</text>
<text x="170" y="167" font-weight="bold">4 Apr 2024</text>
<text x="170" y="183">SEC stays its rules</text>
<text x="280" y="97" font-weight="bold">27 Mar 2025</text>
<text x="280" y="113">SEC ends defense</text>
<text x="390" y="167" font-weight="bold">18 Nov 2025</text>
<text x="390" y="183">9th Cir. enjoins SB 261</text>
<text x="500" y="97" font-weight="bold">26 Feb 2026</text>
<text x="500" y="113">CARB approves regs</text>
<text x="610" y="167" font-weight="bold">29 May 2026</text>
<text x="610" y="183">SEC proposes rescission</text>
<text x="720" y="97" font-weight="bold">10 Nov 2026</text>
<text x="720" y="113">SB 253 first report (target)</text>
<text x="830" y="167" font-weight="bold">2027</text>
<text x="830" y="183">Scope 3 (proposed)</text>
</g>
<text x="450" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b7280">The 10 Nov 2026 date depends on OAL approval of CARB's regulation. Verify against primary sources.</text>
</svg>

### Federal Level: The SEC

**Baseline that still applies:** Climate-related matters are disclosable today under the SEC's general, materiality-based requirements (for example, risk factors and management's discussion and analysis) and the SEC's 2010 interpretive guidance. Until a final rescission rule is adopted, the 2024 climate rules remain stayed and the 2010 guidance continues to apply. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)

**The 2024 rules and their fate:**

1. The SEC adopted its climate-related disclosure rules in March 2024. As adopted, they would have required climate risk disclosure, governance and targets information, and, for certain filers, material Scope 1 and 2 emissions with attestation.
2. The SEC entered a stay on 4 April 2024 pending the Eighth Circuit's review, and voted on 27 March 2025 to end its defense. [arnoldporter](https://www.arnoldporter.com/en/perspectives/advisories/2026/06/sec-proposes-to-rescind-climate-related-disclosure-rules)
3. On 12 September 2025, the Eighth Circuit held the consolidated petitions in abeyance until the SEC either reconsidered the rules through notice-and-comment rulemaking or renewed its defense. [dechert](https://www.dechert.com/knowledge/onpoint/2026/6/sec-proposes-to-rescind-climate-related-disclosure-rules.html)
4. On 7 May 2026, the SEC told the court it did not intend to renew its defense and had started formal rescission. [jdsupra](https://www.jdsupra.com/legalnews/formal-rescission-of-the-u-s-sec-6791091/)
5. The rescission was formally proposed on 29 May 2026, published in the Federal Register on 3 June, with comments due by 3 August 2026. [onestopesg](https://onestopesg.com/esg-resources/sec-climate-rule-status-2026)
6. The proposal drew more than 19,000 comments, and in an 31 August 2026 status report the SEC told the Eighth Circuit that the rulemaking remains underway while it reviews them. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)

**Stated basis for rescission:** The SEC's primary argument is that the rules exceed its statutory authority, supplemented by independent policy reasons such as capital formation and public-company status. [dechert](https://www.dechert.com/knowledge/onpoint/2026/6/sec-proposes-to-rescind-climate-related-disclosure-rules.html)

**Important nuance:** Rescission would not remove disclosure duties that arise under general disclosure standards. Voluntary disclosures remain subject to antifraud rules, so inaccurate climate statements carry legal risk regardless of the rule's fate. [Inference] A final rule is more likely in late 2026 or 2027 than earlier, and any challenge to the rescission could follow. [arnoldporter](https://www.arnoldporter.com/en/perspectives/advisories/2026/06/sec-proposes-to-rescind-climate-related-disclosure-rules)

### California Regime

**Statutes:** SB 253 (Climate Corporate Data Accountability Act) and SB 261 (Climate-Related Financial Risk Act), as amended by SB 219 (2024). Both apply to US companies, public or private, doing business in California, measured by total global annual revenue. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)

| Item | SB 253 | SB 261 |
| --- | --- | --- |
| Revenue threshold | More than USD 1 billion | More than USD 500 million |
| Content | Scope 1 and Scope 2 from 2026, Scope 3 from 2027 | Climate-related financial risk and mitigation measures |
| Frequency | Annual | Biennial |
| Insurers | Exempt in the first-cycle regulation. CARB previewed ending the exemption from 2027 | Regulated insurance companies expressly exempt |
| Status | In effect, unaffected by the injunction | Enforcement paused by the Ninth Circuit |

**Rulemaking sequence (CARB = California Air Resources Board, OAL = Office of Administrative Law):**

- CARB approved initial regulations on 26 February 2026 and submitted them to OAL, then withdrew them to make limited clarifying changes. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Modified regulations were released on 27 July 2026 with a 15-day comment period, formalizing a deferral of the first Scope 1 and 2 deadline from 10 August to 10 November 2026. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- As of 31 August 2026, CARB had not yet resubmitted the package to OAL, so the 10 November date is a working target. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)
- On 1 September 2026, CARB issued first-cycle reporting guidance and opened a voluntary online intake platform for Scope 1 and 2 submissions. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)
- [Unverified] Whether OAL has approved the package since early September 2026 was not confirmed in the sources reviewed.

**Key features of the modified regulations (proposed):**

- Scope 3 is not required for the 2026 reporting year. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- "Doing business" is tied to a California tax-code definition and analyzed at the individual-entity level, and intercompany transactions within a combined reporting group are excluded from revenue. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Reports and fees may be consolidated at the parent level for qualifying subsidiaries. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Entities whose only California activity is interstate wholesale electricity transactions are carved out. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- The fee-determination notice moves to 10 December 2026, with payment due within 60 calendar days. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- First-year enforcement follows a good-faith, best-available-data posture consistent with CARB's December 2024 enforcement notice. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- [Unverified in the sources reviewed] Statutory penalty caps are commonly cited as up to USD 500,000 per reporting year for SB 253 and up to USD 50,000 for SB 261. Confirm in the statutes.

**Subsequent rulemaking (2027 and beyond, staff concepts only, not adopted):**

- Mandatory Scope 3 limited to five GHG Protocol categories: purchased goods and services, fuel- and energy-related activities, waste generated in operations, business travel, and employee commuting. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- No assurance for 2026, limited assurance over Scope 1 and 2 from 2027, escalating to reasonable assurance by 2030. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- A fiscal-year-based reference date so that at least six months separate year-end from the deadline. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Alignment with the GHG Protocol and interoperability with IFRS S2 and the EU CSRD. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)

**Litigation:**

- In *Chamber of Commerce v. Sanchez*, the Ninth Circuit granted an injunction pending appeal on 18 November 2025 as to SB 261 only, and heard oral argument on 9 January 2026. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- As of 19 August 2026, no decision had issued. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)
- The remaining live issue is a First Amendment compelled-speech claim. A separate suit, *Exxon Mobil Corp. v. Sanchez*, adds a federal preemption theory for SB 261 and is effectively on hold. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- The injunction pauses SB 261 but does not invalidate it, so obligations could resume quickly if it is lifted. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- CARB has said it will provide an alternate reporting date once the appeal resolves. [esgdive](https://www.esgdive.com/news/carb-issues-enforcement-advisory-on-sb-261-following-appeals-court-decision/806802/)
- [Speculation] A merits ruling could change either law's timing, and a ruling for the challengers on SB 253 would be a significant shift.

### Other US States

| State | Bill | Reported status |
| --- | --- | --- |
| New York | S9072A (fourth iteration since 2022) | Passed the Senate and awaits the Assembly. A mid-2026 legal summary characterizes New York as dormant, so verify the current position |
| New Jersey | S4117 | Referred to Senate Budget and Appropriations, where it has sat since early 2025 |
| Illinois | HB 3673 | Pending or dormant. Proposed earlier timing than California |
| Colorado | HB25-1119 | Indefinitely postponed on 27 February 2025 |
| Washington | SB 6092 | Substituted to direct the Department of Ecology to develop policy recommendations rather than mandate reporting [Live· ·Issue N° +3](https://onestopesg.com/esg-resources/us-state-climate-disclosure-tracker) |

Outside California, no such state bill has passed more than one chamber in five years of attempts. [Inference] Companies building for SB 253 would be substantially prepared if comparable state laws pass, because the proposals broadly mirror California's design. [jonesday](https://www.jonesday.com/de/insights/2026/09/rescinded-required-pending-mapping-us-climate-disclosure-rules-in-2026)

### Regional and International Regimes

Many jurisdictions have built on the ISSB's IFRS S2 (climate-related disclosures), which incorporates the TCFD recommendations (governance, strategy, risk management, metrics and targets). TCFD recommendations were absorbed into the ISSB's monitoring work after the TCFD disbanded.

| Jurisdiction | Instrument | Reported status (verify) |
| --- | --- | --- |
| Australia | AASB S2 | Mandatory and phased by entity size, with Group 1 reporting from 2024-25 and later groups in 2026-27 and 2027-28 |
| United Kingdom | UK SRS S1 and S2 | Final standards published 25 February 2026 for voluntary use, with proposed mandatory application to UK-listed companies from 1 January 2027 pending the FCA's final Policy Statement expected in autumn 2026 |
| Japan | SSBJ Standards | Published 5 March 2025, with mandatory application finalized in February 2026 and phase-in by market capitalization for Tokyo Prime Market companies starting with fiscal years ending 31 March 2027. Another source gives a different start framing, so check timing |
| Hong Kong | HKEX listing rules | Climate disclosure required for listed companies from 1 January 2025 |
| Singapore | SGX and ACRA ISSB-aligned rules | Phased, starting with large listed issuers [Unverified detail] |
| Canada | CSSB standards (ISSB-based) | Sources conflict. One reports voluntary use and a mandatory timeline still under consultation, another describes a phased approach. Treat as [Unverified] |
| Brazil | ISSB-based adoption | Reported mandatory phase-in from 2026 [Unverified detail] |
| EU | CSRD and ESRS | Separate regime with its own scope and standards. ESRS interoperates with ISSB |
| Others | Various | A tracker lists many additional jurisdictions as adopters, including several in Asia, Africa and Latin America. Verify each [ISSB Adoption Tracker 2026: Is IFRS S1/S2 Mandatory in Your Country? Live Status by Jurisdiction +4](https://socious.io/blog/issb-adoption-tracker/) |

**Interoperability levers:** California regulators have stated that they aim to align with the GHG Protocol and with IFRS S2 and the CSRD. Reporting built on those foundations is portable across regimes, though scope, materiality approach, assurance and consolidation rules differ.

### Comparison of Regime Characteristics

| Dimension | SEC 2024 rules (stayed) | California SB 253 | California SB 261 | ISSB-based regimes |
| --- | --- | --- | --- | --- |
| Trigger | SEC registrants | Revenue above USD 1bn, doing business in California | Revenue above USD 500m, doing business in California | Listing or entity-size rules vary |
| Focus | Material risks and emissions | GHG inventory | Climate-related financial risk | Financial-risk lens (IFRS S2) |
| GHG scopes | Scope 1 and 2 where material | Scope 1 and 2, then Scope 3 | Not primarily an inventory regime | Scope 1, 2 and 3 with relief options |
| Assurance | Phased attestation (as adopted) | None in 2026, limited from 2027 (proposed) | Not specified here | Varies by jurisdiction |
| Status | Rescission proposed | Moving toward first report | Enforcement paused | Mixed, many mandatory |

### Implementation Architecture

**Core data requirements:**

1. **Entity registry:** legal entities, parent-child ownership, "doing business" tests, fiscal year-ends, revenue by entity.
2. **Activity data:** fuel, electricity, refrigerants, travel, purchased goods and services, waste, commuting.
3. **Emission factors:** versioned, with source, year and GWP basis.
4. **Calculation engine:** reproducible runs that can be rerun for any past period.
5. **Evidence and controls:** source documents, sign-offs, change logs for assurance readiness.
6. **Climate-risk register:** physical and transition risks, scenarios, financial exposure, mitigation actions, governance records.
7. **Regime mapping layer:** maps the same data to each report format and deadline.

**Core emissions calculation:**

$$E_{\mathrm{CO_2e}} = \sum_{i} A_i \times EF_i$$

Here $A_i$ is activity data for source $i$ and $EF_i$ is its emission factor in $\mathrm{kgCO_2e}$ per unit, which already includes the global warming potential weighting for each gas. Scope 2 is typically reported using both a location-based and a market-based method, per the GHG Protocol.

**Example:** An entity consumes 5,000,000 kWh of grid electricity, and a location-based factor of 0.38 $\mathrm{kgCO_2e/kWh}$ is used for illustration only.

$$E = 5{,}000{,}000 \times 0.38 = 1{,}900{,}000\ \mathrm{kgCO_2e} = 1{,}900\ \mathrm{tCO_2e}$$

**Output:** A Scope 2 location-based line item of 1,900 tCO2e for the period, stored with the factor version and the meter data source.

**Example:** Reference PostgreSQL schema for an auditable inventory.

```sql
CREATE TABLE legal_entity (
  id               UUID PRIMARY KEY,
  name             TEXT NOT NULL,
  parent_id        UUID REFERENCES legal_entity(id),
  is_us_formed     BOOLEAN NOT NULL,
  does_business_ca BOOLEAN NOT NULL,
  fiscal_year_end  DATE NOT NULL
);

CREATE TABLE entity_revenue (
  entity_id        UUID REFERENCES legal_entity(id),
  fiscal_year      INT  NOT NULL,
  revenue_usd      NUMERIC(18,2) NOT NULL,   -- excluding intercompany within combined group
  PRIMARY KEY (entity_id, fiscal_year)
);

CREATE TABLE emission_factor (
  id         UUID PRIMARY KEY,
  source     TEXT NOT NULL,
  version    TEXT NOT NULL,
  unit       TEXT NOT NULL,
  kg_co2e    NUMERIC(18,8) NOT NULL,
  valid_from DATE NOT NULL
);

CREATE TABLE emission_record (
  id              UUID PRIMARY KEY,
  entity_id       UUID REFERENCES legal_entity(id),
  period_start    DATE NOT NULL,
  period_end      DATE NOT NULL,
  scope           SMALLINT NOT NULL CHECK (scope IN (1,2,3)),
  scope3_category SMALLINT CHECK (scope3_category BETWEEN 1 AND 15),
  method          TEXT,                 -- e.g. 'location' or 'market' for scope 2
  activity_value  NUMERIC(20,6) NOT NULL,
  factor_id       UUID REFERENCES emission_factor(id),
  tco2e           NUMERIC(20,6) NOT NULL,
  evidence_uri    TEXT NOT NULL,
  approved_by     TEXT,
  approved_at     TIMESTAMPTZ
);
```

**Example:** Simplified applicability check, which is illustrative and not a legal determination.

```typescript
type EntityFacts = {
  isUsFormed: boolean;
  doesBusinessInCalifornia: boolean;       // entity-level test
  revenueUsd: number;                       // intercompany within combined group excluded
  isRegulatedInsurer: boolean;
  onlyInterstateWholesaleElectricity: boolean;
};

export function californiaApplicability(e: EntityFacts) {
  const inScopeBase =
    e.isUsFormed && e.doesBusinessInCalifornia && !e.onlyInterstateWholesaleElectricity;
  return {
    sb253: inScopeBase && e.revenueUsd > 1_000_000_000,
    // SB 261 is currently paused: track readiness, do not assume enforcement.
    sb261: inScopeBase && !e.isRegulatedInsurer && e.revenueUsd > 500_000_000,
  };
}
```

[Unverified] Thresholds, definitions and carve-outs are those reported in the sources reviewed for the proposed or modified regulations and may change before they are final.

### Worked Example

**Scenario:** A US-formed manufacturer has two entities. The parent has USD 2.3 billion in annual revenue and does business in California. A subsidiary has USD 300 million in revenue, of which USD 120 million is intercompany sales within the combined reporting group.

1. **Parent:** Revenue exceeds USD 1 billion and USD 500 million, and it does business in California, so it is in scope for both SB 253 and (while enforcement is paused) SB 261.
2. **Subsidiary:** Its revenue after excluding intercompany transactions is USD 180 million, below both thresholds, so it is not independently covered. [Inference] Under the proposed parent-level consolidation, its emissions may still be included in the parent's consolidated report.
3. **2026 filing:** Prepare Scope 1 and Scope 2 only, with documented data sources, assumptions and gaps, targeting the November 2026 date, subject to OAL approval.
4. **2027 preparation:** Begin scoping the five proposed Scope 3 categories and select an assurance provider early.
5. **SB 261 readiness:** Maintain a risk report aligned with TCFD or IFRS S2 so it can be published promptly if the injunction is lifted.
6. **International operations:** If the group also has a UK-listed or Australian entity, map the same inventory to those regimes and note the differences in scope and assurance.

### Maturity Model for Multi-Regime Readiness

| Level | Description |
| --- | --- |
| 1 – Ad hoc | Spreadsheets, no entity-level boundary, factors undocumented. |
| 2 – Defined | Central inventory, GHG Protocol methods, annual manual process. |
| 3 – Controlled | Entity registry, versioned factors, approval workflow, evidence links. |
| 4 – Assurance-ready | Reproducible calculations, internal controls testing, reconciliation to financial boundary. |
| 5 – Integrated | Climate risk and emissions data linked to financial planning, multi-regime report generation, continuous monitoring of regulatory changes. |

### Common Pitfalls

- Treating the SEC's retreat as the end of climate disclosure duties, when state law, foreign regimes, investor and customer requests, and antifraud rules all remain.
- Testing applicability at group level when California's regulation evaluates entities individually. [Unverified] Confirm against the final text.
- Reporting Scope 3 prematurely in a form that will not match later mandatory categories, or ignoring it until required.
- Weak evidence trails that will fail once limited assurance applies.
- Using inconsistent organizational boundaries (equity share, financial control, operational control) across reports.
- Assuming deadlines are fixed. Both the California schedule and SB 261 depend on agency and court actions.

### Uncertainties and Verification Notes

- [Unverified] Whether OAL has approved the modified California regulation, and whether the 10 November 2026 deadline stands.
- [Unverified] The outcome and timing of the Ninth Circuit decision in *Chamber of Commerce v. Sanchez*.
- [Unverified] Statutory penalty amounts for SB 253 and SB 261.
- [Unverified] The SEC's final rescission timing and any challenge to it.
- [Unverified] Current status of non-California state bills. Sources characterize New York differently (passed the Senate versus dormant).
- [Unverified] Canada, Japan, Singapore and Brazil implementation details. Sources conflict or are secondary and vendor-authored.
- [Speculation] The shape and timing of California's 2027 framework, which exists only as staff concepts.

**Conclusion**

US climate disclosure is fragmented. The federal specialized rule is heading toward rescission, California's SB 253 is the one statutory emissions mandate advancing toward its first reports, SB 261 is paused by litigation but not invalidated, and other states have not enacted comparable laws. Outside the US, ISSB-based regimes are spreading with varied timing. Organizations that build an entity-level, GHG Protocol-aligned, evidence-backed data foundation, and treat each regime as a reporting view over that foundation, can adapt as deadlines and legal outcomes change.

**Related Topics**

- GHG Protocol Corporate Standard, Scope 2 Guidance and Scope 3 Standard
- IFRS S1 and IFRS S2 (ISSB standards)
- TCFD recommendations and scenario analysis
- Corporate Sustainability Reporting Directive and ESRS interoperability
- Limited and reasonable assurance for sustainability reporting (ISSA 5000, ISAE 3410, ISO 14064-3)
- Organizational and operational boundary setting
- Climate-related financial risk assessment and scenario modeling
- Greenwashing and antifraud exposure in voluntary climate claims
- Emissions data management systems and audit controls
- UK SRS and FCA listing rule changes