## Rana Plaza Collapse and Subcontracting Opacity


### Overview

The Rana Plaza collapse is a landmark case in supply chain governance illustrating the structural risks of subcontracting opacity within multi-tier apparel manufacturing networks. On April 24, 2013, an eight-story garment factory complex in Savar, near Dhaka, Bangladesh, collapsed, killing more than 1,100 garment workers and injuring thousands more, making it the deadliest disaster in the history of the modern garment industry. Death toll figures cited across sources range narrowly (1,129 to 1,138), reflecting differences in reporting timing and methodology rather than genuine factual disagreement; this material draws on documented sourcing rather than a single fixed number, and any single figure cited elsewhere should be treated as approximate.

### Structural Root Cause: Subcontracting Opacity

**Key Points**

- The building housed multiple independent garment factories that had no direct financial or contractual relationship with the international brands whose garments they were producing
- Brands sourced through intermediary layers (agents, trading companies, or primary contractors who then subcontracted to the actual production floor) that obscured the true origin of specific orders
- This meant that a brand's own supplier-audit programs, even where "robust" on paper, could fail to reach the actual physical facility performing final production
- Structural failures documented alongside the immediate building-safety cause included Bangladesh's underdeveloped regulatory enforcement capacity and severe infrastructure limitations, which contributed to unsafe operating conditions independent of any single brand's sourcing choices

A central governance lesson drawn from this case is that a formally documented Tier 1 relationship (a brand's direct supplier contract) does not guarantee that the brand has visibility into, or control over, the actual physical site where garments are cut and sewn, if subcontracting is permitted to occur beneath that formal relationship without disclosure.

### Tiered Structure Breakdown

```mermaid
flowchart TD
    A[International Brands] --> B[Declared Tier 1 Contract Factory]
    B -.undisclosed subcontracting.-> C[Rana Plaza Factories - Actual Production Site]
    D[Building Owner - Unauthorized Additional Floors] --> C
    E[Brand Audit Programs] -.limited visibility.-> B
    E -.no visibility.-> C
    F[Bangladesh Regulatory Enforcement - Limited Capacity] --> C
```

The dotted lines in this structure represent the core failure mode: audit and compliance mechanisms (E) were designed to reach the declared Tier 1 factory (B), but production had, in practice, moved to or been subcontracted through the undisclosed facility (C) without a corresponding extension of oversight. This is distinct from Nike's transparency gradient (where Tier 2/3 visibility is knowingly limited by design) — here, the opacity existed at what brands believed was the Tier 1 level itself.

### Building-Level Facts

Before its collapse, the Rana Plaza building had housed five garment factories, producing clothing linked by labor groups and subsequent reporting to a number of Western brands. The building was originally constructed with a permit for five floors; the owner ordered additional floors built beyond that approved height, and heavy use of diesel generators (necessitated by Bangladesh's unreliable power supply) contributed to structural stress that has been identified as a major contributing cause of the collapse, alongside visible cracking observed and reported the day before the building gave way.

### Brand Linkages and Disputed Attribution

Reporting and labor-rights investigations subsequently linked garments recovered from the site to a number of international brands, variously reported across sources as including Walmart, Mango, Primark, Benetton, Monsoon, JCPenney, The Children's Place, Loblaw, and Inditex (Zara's parent company), among others; Inditex stated it had stopped sourcing from the building in 2011 after issues identified by its own audit programme were not addressed. The precise and complete list of brands actually sourcing active production from the building at the time of collapse has been reported somewhat differently across sources, and any brand-specific attribution beyond what is documented above should be treated with appropriate caution rather than presented as a definitive, exhaustive list, since supply chain attribution in subcontracted networks is precisely the kind of fact that opacity makes difficult to establish with certainty after the fact.

### Governance Response: The Bangladesh Accord

**The Accord on Fire and Building Safety**

In May 2013, weeks after the collapse, the legally binding Accord on Fire and Building Safety in Bangladesh launched with 43 corporate signatories from 13 countries and 10 labor signatories, including two global union federations and eight Bangladesh federations, later expanding to approximately 200 brands. Unlike prior voluntary corporate-monitoring schemes, the Accord introduced structural features specifically designed to close the subcontracting-opacity gap:

- **Independent inspections** rather than brand- or factory-backed monitoring programs
- **Legally binding commitments** enforceable against signatory brands, rather than voluntary codes of conduct
- **Transparent, published inspection results** on a quarterly basis, rather than confidential brand-controlled audit data
- **Equal-partner union involvement**, with a representative of the International Labour Organization chairing the board as a tiebreaker

**The Rival Alliance**

A separate, parallel initiative, the Alliance for Bangladesh Worker Safety, was formed by primarily U.S.-based brands including Walmart and Gap; this Alliance was structured as an entirely voluntary arrangement without the legally enforceable commitments that characterized the Accord, illustrating that industry response to the same governance failure was not uniform across brands, with divergent structural choices about enforceability persisting even after a shared triggering event.

### Comparative Governance Structures

| Dimension | The Accord | The Alliance |
| --- | --- | --- |
| Legal enforceability | Legally binding | Voluntary |
| Inspection model | Independent, third-party | Primarily brand/industry-organized |
| Union role | Equal partner on governing board | Limited/advisory |
| Transparency | Quarterly published results | Less standardized public disclosure |

### National and Regulatory Response

Following the collapse, the government of Bangladesh amended labor law, began hiring additional factory inspectors, and increased the minimum wage — reported as rising from approximately 3,000 taka (about $38) per month to approximately 5,300 taka (about $68) per month, though this increase was still characterized in contemporaneous reporting as short of a living wage. The building owner was arrested and has faced prosecution; case-specific legal proceedings and outcomes have evolved over the years since and should be checked against current reporting for present status rather than assumed static.

### Illustrative Comparison of Oversight Reach Before and After

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 280">
<text x="380" y="24" font-size="16" text-anchor="middle" font-weight="bold">Oversight Reach: Before vs. After the Accord (svg_diagram)</text>

<text x="10" y="60" font-size="12" font-weight="bold">Before (Brand-Controlled Audit)</text>

<rect x="10" y="70" width="150" height="24" fill="`#4C86A8`" />

<text x="85" y="87" font-size="10" text-anchor="middle" fill="white">Brand</text>

<line x1="160" y1="82" x2="260" y2="82" stroke="#333" stroke-width="2" marker-end="url(#arrowRP)" />

<rect x="260" y="70" width="150" height="24" fill="`#6CBB8E`" />

<text x="335" y="87" font-size="10" text-anchor="middle" fill="white">Declared Tier 1</text>

<line x1="410" y1="82" x2="470" y2="82" stroke="`#A84C6C`" stroke-width="2" stroke-dasharray="4,3" />

<rect x="470" y="70" width="180" height="24" fill="`#E0A0A0`" />

<text x="560" y="87" font-size="10" text-anchor="middle" fill="black">Undisclosed Actual Site</text>

<text x="470" y="60" font-size="9" fill="`#A84C6C`">No oversight reach</text>

<text x="10" y="150" font-size="12" font-weight="bold">After (Independent Accord Inspection)</text>

<rect x="10" y="160" width="150" height="24" fill="`#4C86A8`" />

<text x="85" y="177" font-size="10" text-anchor="middle" fill="white">Brand</text>

<line x1="160" y1="172" x2="220" y2="172" stroke="#333" stroke-width="2" marker-end="url(#arrowRP)" />

<rect x="220" y="160" width="170" height="24" fill="`#8FCB6C`" />

<text x="305" y="177" font-size="10" text-anchor="middle" fill="black">Independent Inspectorate</text>

<line x1="390" y1="172" x2="450" y2="172" stroke="#333" stroke-width="2" marker-end="url(#arrowRP)" />

<rect x="450" y="160" width="200" height="24" fill="`#8FCB6C`" />

<text x="550" y="177" font-size="10" text-anchor="middle" fill="black">Actual Production Site</text>

<text x="10" y="240" font-size="11" fill="#555">Independent inspection is designed to reach the actual production site regardless of a brand's own declared supplier list.</text>

</svg>

### Trade-offs and Limitations of the Post-Rana Plaza Governance Model

- Legally binding multi-brand accords require broad industry participation to be effective; brands outside the agreement are not bound by its inspection or remediation requirements, meaning coverage is only as complete as signatory participation
- The parallel existence of a binding Accord and a voluntary Alliance illustrates that even after a shared catastrophic event, industry consensus on enforceability was not achieved, limiting the uniformity of the governance response across the full brand landscape sourcing from the same country
- Independent inspection addresses building and fire safety specifically; it does not by itself resolve deeper structural issues such as wage adequacy or the underlying economic pressures (cost and speed demands from brands) that contributed to unsafe operating practices
- The core opacity problem — the possibility of subcontracting occurring beneath a brand's declared supplier relationship without disclosure — is a structural feature of any multi-tier network with weak upstream visibility requirements, and is not fully eliminated by any single accord specific to one country or time period

### Conclusion

The Rana Plaza collapse demonstrates that subcontracting opacity is a structural vulnerability distinct from, and potentially more severe than, the differentiated transparency gradients seen in cases like Nike's Tier 1/2/3 disclosure model. Where Nike's structure exhibits known and disclosed limits to upstream visibility, Rana Plaza illustrates the risk when even declared Tier 1 relationships fail to correspond to the actual physical production site, due to undisclosed subcontracting beneath the formal contractual layer. The resulting governance response — independent, legally binding, transparent inspection under the Bangladesh Accord — represents one of the most significant structural interventions in tiered supply chain oversight to emerge from a single catastrophic event, though its long-term completeness and consistency across the full industry remain shaped by the divergent, non-uniform response (Accord versus Alliance) that followed.

**Related Topics**

- Comparative Case: Nike Contract Manufacturing and Labor Practices (Disclosed vs. Undisclosed Tier Opacity)
- Legally Binding vs. Voluntary Supplier Governance Frameworks
- Building and Fire Safety Auditing Methodologies in Garment Manufacturing
- Subcontracting Disclosure Requirements in Multi-Tier Sourcing Contracts
- Living Wage Standards and Minimum Wage Policy in Garment-Exporting Economies
- International Labour Organization's Role in Multi-Stakeholder Supply Chain Governance
- Supply Chain Traceability Technologies for Subcontracting Detection