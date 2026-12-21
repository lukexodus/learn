## Organizational and Operational Boundaries

### Overview

Setting boundaries is the first design decision in a greenhouse gas (GHG) inventory. It determines which emissions belong to the reporting organization and how they are classified. The two steps are:

1. **Organizational boundary:** decides which businesses, facilities, and assets are part of the reporting entity, and how much of each one's emissions to count.
2. **Operational boundary:** decides which emission sources, within and around that entity, are in scope, and how they are categorized as direct or indirect (Scopes 1, 2, and 3).

The terminology comes from the **GHG Protocol Corporate Accounting and Reporting Standard** (Corporate Standard). **ISO 14064-1:2018** uses the same terms with a different categorization scheme. Both boundaries must be fixed before data collection, target setting, or disclosure, because every later number depends on them.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Reporting organization | The legal or management entity that prepares the inventory |
| Organizational boundary | The set of operations (subsidiaries, joint ventures, assets, investments) whose emissions are consolidated, and the share counted for each |
| Consolidation approach | The rule that assigns emissions to the reporting organization: equity share, financial control, or operational control |
| Operational boundary | The set of emission sources inside the organizational boundary, classified as direct or indirect |
| Scope 1 | Direct emissions from sources owned or controlled by the organization |
| Scope 2 | Indirect emissions from generation of purchased or acquired electricity, steam, heating, or cooling |
| Scope 3 | All other indirect emissions in the value chain (15 categories) |
| Base year | The reference year against which emissions performance is tracked |

Gases are converted to a common unit, carbon dioxide equivalent (CO2e), using Global Warming Potentials (GWPs):

$$E_{CO_2e} = \sum_{g} m_g \times GWP_g$$

Here $m_g$ is the mass of gas $g$ emitted and $GWP_g$ is its 100-year GWP. The GHG Protocol covers the seven Kyoto gases: CO2, CH4, N2O, HFCs, PFCs, SF6, and NF3. GWP values depend on the IPCC Assessment Report chosen. For example, AR5 uses 28 for CH4 and 265 for N2O, while AR6 uses 29.8 for fossil CH4 and 273 for N2O. The organization must disclose which set it uses.

### Organizational Boundaries

#### Consolidation Approaches

The Corporate Standard allows three approaches. An organization selects one and applies it consistently to all operations.

**Equity share approach**

- Emissions are counted in proportion to the organization's economic interest (ownership percentage) in each operation.
- It reflects economic substance and risk-and-reward.
- Operations with no equity interest (such as operating-lease tenants) are not included in Scopes 1 and 2.

**Financial control approach**

- The organization counts 100% of emissions from operations it controls financially, meaning it can direct their financial and operating policies to gain economic benefits.
- It counts 0% from operations it owns an interest in but does not control financially.
- It aligns with financial consolidation under accounting standards.

**Operational control approach**

- The organization counts 100% of emissions from operations over which it (or a subsidiary) has full authority to introduce and implement its operating policies.
- It counts 0% from operations it does not operate, even if it owns them.
- Because operational control is usually where reduction measures can actually be implemented, many corporate reporters adopt it. [Unverified: the proportion of reporters using each approach varies by year, sector, and dataset.]

#### Mathematical Formulation

Let operation $j$ have total emissions $E_j$ (Scope 1 + Scope 2) and equity share $s_j \in [0,1]$.

Equity share:

$$E_{\text{org}}^{\text{equity}} = \sum_{j=1}^{n} s_j \, E_j$$

Control approaches (financial or operational), where $c_j$ is a control indicator:

$$E_{\text{org}}^{\text{control}} = \sum_{j=1}^{n} c_j \, E_j, \qquad c_j \in \{0,1\}$$

Operations with equity but without control fall outside Scopes 1 and 2 under a control approach. Their share is reported in Scope 3 Category 15 (Investments):

$$E^{(15)} = \sum_{j:\, c_j = 0} s_j \, E_j$$

The GHG Protocol treats jointly controlled operations according to the applicable accounting rules and the guidance for each approach, which commonly results in proportional (equity-based) treatment.

#### Approach Comparison

| Criterion | Equity share | Financial control | Operational control |
| --- | --- | --- | --- |
| Basis | Economic interest | Ability to direct financial and operating policies for economic benefit | Full authority over operating policies |
| Share counted for a controlled operation | Ownership % | 100% | 100% |
| Share counted for an operation with equity but no control | Ownership % | 0% (Scope 3, Cat. 15) | 0% (Scope 3, Cat. 15) |
| Alignment with financial reporting | High | Highest | Moderate |
| Alignment with reduction levers | Low to moderate | Moderate | High |
| Typical use | Investment holdings, consortia, financial reporting | Groups consolidating by IFRS or GAAP control | Industrial operators, supply-chain-heavy firms |

#### Treatment of Common Structures

| Structure | Equity share | Financial control | Operational control |
| --- | --- | --- | --- |
| Wholly owned operation | 100% | 100% | 100% |
| Partially owned subsidiary, controlled | Ownership % | 100% | 100% if the organization has operating authority |
| Incorporated joint venture with joint control | Ownership % | Proportional to equity (jointly controlled) | 100% only for the party with full operating authority; otherwise 0% |
| Associate (significant influence, no control) | Ownership % | 0% (Cat. 15) | 0% (Cat. 15) |
| Franchise | Typically 0% | Typically 0% (franchisor reports Cat. 14) | Typically 0% (franchisor reports Cat. 14) |
| Operating lease (as lessee) | Typically 0% (lessor owns) | Typically 0% (Cat. 8) | 100% if the lessee has operational authority |
| Operating lease (as lessor) | Ownership-based | Included | Typically Scope 3, Cat. 13 |
| Finance (capital) lease (as lessee) | Ownership-based | Included | 100% if the lessee has operational authority |

Lease classification can depend on the accounting standard applied (for example, IFRS 16 changed lessee accounting). Always verify against the current guidance and document the interpretation.

#### Decision Logic

```mermaid
flowchart TD
    A["Identify subsidiaries, JVs, associates, leases, franchises, investments"] --> B{"Which consolidation approach was selected?"}
    B -->|Equity share| C["Scope 1 and 2 = ownership % x operation emissions"]
    B -->|Financial control| D{"Does the organization have financial control?"}
    B -->|Operational control| E{"Does the organization have full operating authority?"}
    D -->|Yes| F["Account 100% in Scope 1 and 2"]
    D -->|No| G["Exclude from Scope 1 and 2"]
    E -->|Yes| F
    E -->|No| G
    G --> H{"Does the organization hold an equity investment?"}
    H -->|Yes| I["Report share in Scope 3 Category 15"]
    H -->|No| J["Assess under other Scope 3 categories, such as Cat. 1, 8, or 14"]
```

#### Selecting an Approach

Factors that commonly drive the choice:

- **Reporting regime:** a regulator or framework may prescribe or constrain the approach.
- **Financial consolidation:** aligning with the financial reporting perimeter simplifies assurance and integrated reporting.
- **Management influence:** operational control matches the boundary where the organization can implement decarbonization measures.
- **Data availability:** control approaches usually require emissions data only from operations the organization runs, while equity share requires data from every investee.
- **Target setting:** the target boundary should match the inventory boundary.
- **Sector practice:** peers, investors, and rating bodies may expect a particular approach.

Two rules apply once an approach is chosen:

1. The same approach applies across all operations.
2. The Scope 3 Standard requires the same consolidation approach for Scope 3 as for Scopes 1 and 2, because Scope 3 is defined as value-chain emissions of the entities within the organizational boundary.

### Operational Boundaries

#### Scope Classification

Once the organizational boundary is set, each emission source is classified.

**Scope 1: direct emissions**

- **Stationary combustion:** boilers, furnaces, turbines, and generators.
- **Mobile combustion:** company-owned or controlled vehicles, vessels, and aircraft.
- **Process emissions:** chemical or physical processes such as cement calcination.
- **Fugitive emissions:** leaks from refrigerants, SF6 switchgear, and methane from equipment.

**Scope 2: purchased energy**

- Electricity, steam, heating, and cooling purchased or acquired.
- The Scope 2 Guidance requires dual reporting: **location-based** (grid-average factors) and **market-based** (contractual instruments such as PPAs, Energy Attribute Certificates, and supplier-specific factors).
- The Scope 2 guidance is under revision. Proposals under consultation have included stricter temporal and geographic matching of contractual instruments. [Unverified: the final form and effective dates may differ.]

**Scope 3: other indirect emissions (15 categories)**

| Upstream | Downstream |
| --- | --- |
| 1. Purchased goods and services | 9. Downstream transportation and distribution |
| 2. Capital goods | 10. Processing of sold products |
| 3. Fuel- and energy-related activities not in Scope 1 or 2 | 11. Use of sold products |
| 4. Upstream transportation and distribution | 12. End-of-life treatment of sold products |
| 5. Waste generated in operations | 13. Downstream leased assets |
| 6. Business travel | 14. Franchises |
| 7. Employee commuting | 15. Investments |
| 8. Upstream leased assets |  |

Under the Corporate Standard, Scopes 1 and 2 are mandatory for conformance and Scope 3 is optional. An organization that claims conformance with the Scope 3 Standard must account for all Scope 3 emissions and disclose and justify any exclusions.

#### Illustration of Boundaries

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" font-family="Arial, Helvetica, sans-serif">
<title>Organizational and Operational Boundaries Across Scopes 1, 2 and 3 (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Organizational and Operational Boundaries (svg_diagram)</text>
<rect x="20" y="60" width="240" height="340" rx="10" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="140" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Upstream (Scope 3)</text>
<g font-size="12" fill="#0f172a">
<text x="35" y="115">1 Purchased goods and services</text>
<text x="35" y="140">2 Capital goods</text>
<text x="35" y="165">3 Fuel and energy activities</text>
<text x="35" y="190">4 Upstream transport</text>
<text x="35" y="215">5 Waste from operations</text>
<text x="35" y="240">6 Business travel</text>
<text x="35" y="265">7 Employee commuting</text>
<text x="35" y="290">8 Upstream leased assets</text>
</g>
<rect x="330" y="60" width="240" height="340" rx="10" fill="#f0fdf4" stroke="#15803d" stroke-width="2" stroke-dasharray="8 4" />
<text x="450" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Organizational boundary</text>
<text x="450" y="102" text-anchor="middle" font-size="11" fill="#0f172a">(equity share or control approach)</text>
<rect x="350" y="120" width="200" height="125" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="450" y="142" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Scope 1: direct</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="450" y="165">Stationary combustion</text>
<text x="450" y="185">Mobile combustion</text>
<text x="450" y="205">Process emissions</text>
<text x="450" y="225">Fugitive emissions</text>
</g>
<rect x="350" y="260" width="200" height="125" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="450" y="282" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Scope 2: purchased energy</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="450" y="305">Electricity, steam</text>
<text x="450" y="325">Heating, cooling</text>
<text x="450" y="350">Location-based and</text>
<text x="450" y="368">market-based reporting</text>
</g>
<rect x="640" y="60" width="240" height="340" rx="10" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="760" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Downstream (Scope 3)</text>
<g font-size="12" fill="#0f172a">
<text x="655" y="115">9 Downstream transport</text>
<text x="655" y="145">10 Processing of sold products</text>
<text x="655" y="175">11 Use of sold products</text>
<text x="655" y="205">12 End-of-life treatment</text>
<text x="655" y="235">13 Downstream leased assets</text>
<text x="655" y="265">14 Franchises</text>
<text x="655" y="295">15 Investments</text>
</g>
<line x1="260" y1="230" x2="328" y2="230" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="230" x2="638" y2="230" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />

<text x="450" y="425" text-anchor="middle" font-size="12" fill="`#0f172a`">Operational boundary = classification of sources inside (Scopes 1 and 2) and around (Scope 3) the organizational boundary</text>

</svg>

#### Related Operational Boundary Decisions

- **Gases:** include all seven Kyoto gases or document which are excluded and why.
- **Biogenic CO2:** report outside the scopes, separately from Scope 1, 2, and 3 totals, while still reporting CH4 and N2O from biomass combustion within the scopes.
- **Offsets and removals:** do not net them against inventory totals. Report them separately.
- **Materiality and exclusions:** document any excluded source, the reason, and an estimate of its significance.
- **Double counting:** within one organization, each emission is counted once. Between organizations, one company's Scope 1 may legitimately appear as another company's Scope 2 or Scope 3. Scopes are not meant to be summed across companies.

#### ISO 14064-1:2018 Mapping

ISO 14064-1:2018 allows consolidation by **control** or **equity share** and uses six emission categories instead of three scopes:

| ISO category | Approximate GHG Protocol equivalent |
| --- | --- |
| 1. Direct emissions and removals | Scope 1 |
| 2. Indirect emissions from imported energy | Scope 2 |
| 3. Indirect emissions from transportation | Parts of Scope 3 |
| 4. Indirect emissions from products used by the organization | Parts of Scope 3 (upstream) |
| 5. Indirect emissions associated with the use of the organization's products | Parts of Scope 3 (downstream) |
| 6. Indirect emissions from other sources | Remaining Scope 3 |

The mapping is approximate and depends on how the organization assigns individual sources.

### Interaction Between the Two Boundaries

The organizational boundary determines whether an emission source is inside the entity. The operational boundary then classifies it. The same physical emission can fall into different scopes depending on the approach and the relationship:

| Activity | Operational control | Financial control | Equity share |
| --- | --- | --- | --- |
| Boiler at a wholly owned plant | Scope 1 (100%) | Scope 1 (100%) | Scope 1 (100%) |
| Boiler at a 60%-owned JV operated by the partner | Scope 3, Cat. 15 (60%) | Scope 1 (100% if financially controlled) | Scope 1 (60%) |
| Electricity used in a leased office (operating lease, tenant controls HVAC) | Scope 2 for the tenant | Scope 3, Cat. 8 for the tenant (lessor includes) | Typically excluded from the tenant's Scope 1 and 2; lessor includes |
| Franchisee's store energy | Scope 3, Cat. 14 for the franchisor | Scope 3, Cat. 14 for the franchisor | Typically excluded |

### Worked Example

**Example**

HoldCo has four operations. Emissions are annual and in tCO2e. The structure and assumptions are:

| Operation | Equity | Control status | Scope 1 | Scope 2 |
| --- | --- | --- | --- | --- |
| Plant A | 100% | Wholly owned, operated by HoldCo | 8,000 | 2,000 |
| JV B | 60% | Financially controlled by HoldCo, operated by the partner | 16,000 | 4,000 |
| JV C | 40% | Jointly controlled, operated by HoldCo | 12,000 | 3,000 |
| Associate D | 25% | No control | 6,000 | 2,000 |

Assumptions: JV C is treated as jointly controlled, so under financial control it is accounted proportionally by equity share. Emissions not consolidated in Scopes 1 and 2 but attributable to an equity stake are reported in Scope 3 Category 15.

Python implementation:

```python
from dataclasses import dataclass
from enum import Enum


class Approach(str, Enum):
    EQUITY_SHARE = "equity_share"
    FINANCIAL_CONTROL = "financial_control"
    OPERATIONAL_CONTROL = "operational_control"


@dataclass(frozen=True)
class Operation:
    name: str
    equity_pct: float            # 0.0 - 1.0
    financial_control: str       # "full" | "joint" | "none"
    operational_control: bool    # True if full operating authority
    scope1: float                # tCO2e, 100% basis
    scope2: float                # tCO2e, 100% basis (market-based)


def inclusion_factor(op: Operation, approach: Approach) -> float:
    """Share of the operation's Scope 1 and 2 emissions counted."""
    if approach is Approach.EQUITY_SHARE:
        return op.equity_pct
    if approach is Approach.FINANCIAL_CONTROL:
        if op.financial_control == "full":
            return 1.0
        if op.financial_control == "joint":
            return op.equity_pct
        return 0.0
    return 1.0 if op.operational_control else 0.0


def consolidate(ops, approach):
    s1 = s2 = cat15 = 0.0
    for op in ops:
        f = inclusion_factor(op, approach)
        s1 += f * op.scope1
        s2 += f * op.scope2
        # Equity stakes with no consolidation go to Scope 3 Category 15
        if f == 0.0 and op.equity_pct > 0:
            cat15 += op.equity_pct * (op.scope1 + op.scope2)
    return s1, s2, cat15


operations = [
    Operation("Plant A", 1.00, "full", True, 8000, 2000),
    Operation("JV B", 0.60, "full", False, 16000, 4000),
    Operation("JV C", 0.40, "joint", True, 12000, 3000),
    Operation("Associate D", 0.25, "none", False, 6000, 2000),
]

for approach in Approach:
    s1, s2, c15 = consolidate(operations, approach)
    print(f"{approach.value:<20} S1={s1:,.0f}  S2={s2:,.0f}  "
          f"S1+S2={s1 + s2:,.0f}  Cat15={c15:,.0f}")
```

**Output**



```
equity_share         S1=23,900  S2=6,100  S1+S2=30,000  Cat15=0
financial_control    S1=28,800  S2=7,200  S1+S2=36,000  Cat15=2,000
operational_control  S1=20,000  S2=5,000  S1+S2=25,000  Cat15=14,000
```

Console formatting and floating-point rounding may vary by environment. The consolidated totals follow directly from the rules above.

Interpretation:

- The same corporate group reports 25,000, 30,000, or 36,000 tCO2e of Scope 1 and 2 emissions, depending on the approach.
- Under operational control, JV B (60% owned) contributes nothing to Scopes 1 and 2 because the partner operates it. Its 60% share (12,000) plus Associate D's 25% share (2,000) is reported in Category 15.
- Under financial control, JV B is counted at 100%, while Associate D's 25% share (2,000) is reported in Category 15.
- Under equity share, no Category 15 entry is needed for these operations, because all equity-held emissions are already consolidated pro rata.

The approach must therefore be stated in the report and fixed over time, or the inventory is not comparable between years.

### Boundary Changes and Base Year Recalculation

When the organizational boundary changes, historical comparability must be preserved.

**Events that trigger recalculation** (structural changes):

- Mergers, acquisitions, and divestments.
- Insourcing or outsourcing of emitting activities.
- Changes in the consolidation approach.
- Discovery of significant errors or methodology changes.

**Events that do not trigger recalculation:**

- Organic growth or decline (production changes, plant openings, plant closures with no ownership change).

Practical rules:

- Set a **significance threshold** in the recalculation policy. A common practice is a cumulative change of about 5% of base-year emissions, although the GHG Protocol leaves the threshold to the organization:

$$\frac{\left|E_{\text{base,new}} - E_{\text{base,old}}\right|}{E_{\text{base,old}}} > \tau, \qquad \tau \approx 0.05$$

- For an acquisition during the reporting year, count only emissions from the date of acquisition:

$$E_{\text{in-year}} = E_{\text{annual}} \times \frac{d_{\text{owned}}}{d_{\text{year}}}$$

- If the acquired entity existed in the base year and data are available, restate the base year as if the entity had been included. If it did not exist in the base year, no restatement applies.
- Disclose the recalculation policy, the trigger, and the restated figures.

### Reporting and Framework Alignment

| Framework | Boundary-related expectations (summary) |
| --- | --- |
| GHG Protocol Corporate Standard | Select one consolidation approach, report Scopes 1 and 2, report Scope 3 where applicable, and disclose boundaries, exclusions, and base year policy |
| GHG Protocol Scope 3 Standard | Use the same consolidation approach as Scopes 1 and 2, and screen all 15 categories |
| ISO 14064-1:2018 | Consolidate by control or equity share, with category-based classification and documented boundary decisions |
| IFRS S2 (ISSB) | Requires disclosure of the measurement approach and consolidation approach, and separate disclosure of emissions for the consolidated accounting group and for other investees such as associates and joint ventures |
| ESRS E1 (CSRD) | Requires Scope 1 and 2 reporting for the consolidated accounting group and for investees outside it, using operational control |
| CDP | Asks respondents to state the consolidation approach and boundary explicitly |
| SBTi | Targets must cover the same organizational boundary as the inventory, with minimum coverage thresholds for Scopes 1, 2, and 3 [Unverified: thresholds and standards are under revision] |

Sustainability disclosure requirements are in flux. Amendments and simplification efforts for IFRS S2 and ESRS were under way in 2025 and 2026. [Unverified: confirm the currently applicable text and jurisdictional adoption before reporting.]

### Boundary Governance and Digital Maturity

Boundary definition is a data-governance problem as much as an accounting one. It depends on reliable master data about legal entities, ownership, and control.

#### Boundary Register Data Model

| Field | Purpose |
| --- | --- |
| Entity ID and legal name | Unique key linked to the ERP or legal-entity management system |
| Parent entity and ownership % | Drives equity share and the ownership hierarchy |
| Control assessment (financial, operational) | Drives control-approach inclusion |
| Control basis and evidence | Contract, board charter, or operating agreement reference |
| Effective-from and effective-to dates | Supports time-correct reporting, mid-year M&A, and restatement |
| Facility list | Links entities to sites, assets, and meters |
| Inclusion factor by approach | Computed value used in consolidation |
| Approver and review date | Audit trail for assurance |

#### Illustrative Maturity Progression [Inference: not a formal standard]

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Boundaries decided in spreadsheets with no documented rationale |
| 2. Documented | A written boundary policy and a centralized entity register |
| 3. Integrated | The register is synchronized with the ERP and legal-entity hierarchy, with effective-dated ownership and control attributes |
| 4. Automated | M&A and ownership change events automatically trigger boundary updates, recalculation checks, and audit logging |
| 5. Assured and digitally tagged | Boundary data are version-controlled, linked to the carbon-accounting platform, and tagged for machine-readable disclosure (for example, XBRL-based taxonomies) |

Practices that support audit-ready boundaries:

- Keep control assessments as dated, evidenced records rather than informal judgments.
- Keep a single source of truth for the boundary and have the carbon-accounting system read it.
- Version every boundary decision so any past reported figure can be reproduced.
- Run reconciliation checks, such as comparing the facility list to the entity register and comparing consolidated emissions to the sum of entity-level data.

### Common Pitfalls

- Switching consolidation approaches between years without restating the base year.
- Applying equity share to some entities and control to others.
- Treating "ownership" and "control" as equivalent. A 60% stake does not imply operational control, and operational control does not require ownership.
- Forgetting that excluded equity investments must be reported in Scope 3, Category 15.
- Omitting leased assets, or counting them in both the lessor's and lessee's Scopes 1 and 2.
- Using the legal entity structure but ignoring unincorporated joint ventures and jointly controlled assets.
- Failing to update boundaries after acquisitions and divestments, which distorts trends and targets.
- Setting reduction targets on a different boundary than the inventory.
- Excluding Scope 3 categories without a documented screening and justification.
- Netting offsets or removals against inventory totals.

### Best Practices Checklist

1. Write a boundary policy that names the approach, the rationale, and the control criteria.
2. Build and maintain an entity and facility register with dated ownership and control evidence.
3. Define and document the significance threshold and recalculation policy.
4. Screen all Scope 3 categories and document inclusions and exclusions.
5. Apply the same approach to Scopes 1, 2, and 3.
6. Report dual Scope 2 values (location-based and market-based).
7. Align target boundaries with the inventory boundary.
8. Preserve an audit trail for every boundary decision.
9. Review the boundary annually and after every structural change.

**Key Points**

- The organizational boundary decides which operations belong to the reporting entity and how much of each one's emissions to count. The operational boundary classifies the resulting sources as Scope 1, 2, or 3.
- The three consolidation approaches are equity share, financial control, and operational control. One approach must be chosen and applied consistently, including to Scope 3.
- The same group can report materially different Scope 1 and 2 totals under different approaches, as the worked example shows (25,000, 30,000, or 36,000 tCO2e).
- Equity interests not consolidated in Scopes 1 and 2 are reported in Scope 3 Category 15.
- Leases, joint ventures, and franchises are the most error-prone cases and need explicit, documented treatment.
- Structural changes require base year recalculation against a stated significance threshold. Organic changes do not.
- Reporting frameworks (GHG Protocol, ISO 14064-1, IFRS S2, ESRS E1, CDP, SBTi) all depend on a clearly stated boundary, and their detailed requirements are evolving.
- Treating the boundary as governed master data, with effective-dated records and an audit trail, is a core digital-maturity capability for credible carbon accounting.

**Related Topics**

- Scope 2 market-based and location-based accounting
- Scope 3 category screening and materiality assessment
- Base year selection and recalculation policy
- Emission factor selection and GWP sets (AR5 vs. AR6)
- Financed emissions and Scope 3 Category 15 (PCAF)
- Setting science-based targets
- Carbon-accounting data architecture and entity master data
- Assurance of GHG inventories (ISO 14064-3, ISAE 3410)
- Digital sustainability reporting and taxonomy tagging