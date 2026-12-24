## Cyber Insurance Considerations for OT Risk


### Overview

Cyber insurance is a risk transfer mechanism that shifts part of the financial consequence of a cyber event to an insurer in exchange for a premium. For industrial organizations, OT cyber risk differs from conventional IT risk because incidents can cause physical damage, bodily injury, environmental release, extended production loss, and supply chain disruption. Standard cyber policies were originally designed around data breach and IT interruption, so OT exposures often fall into gaps, sublimits, or exclusions that are only discovered at claim time.

**Key Points**

- Insurance transfers financial risk. It does not reduce the likelihood of an incident or replace security controls, and insurers increasingly require minimum controls as a condition of coverage.
- OT-related losses (physical damage, bodily injury, pollution) often sit at the boundary between cyber, property, casualty, and environmental policies. Coverage silos create gaps and disputes.
- Policy wording, definitions, and exclusions decide outcomes. Two policies with the same headline limit can respond very differently to the same OT incident.
- This material is educational and not insurance or legal advice. [Unverified] Market terms, pricing, and exclusions change frequently, so confirm current wording with a qualified broker and counsel.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Limit | Maximum amount the insurer pays for covered losses, per claim or in aggregate |
| Retention (deductible) | Amount the insured bears before the policy responds |
| Sublimit | Lower cap for a specific coverage within the overall limit (for example, ransomware or contingent business interruption) |
| Coinsurance | Share of covered loss the insured bears above the retention, common for ransomware coverage |
| Waiting period | Time an outage must last before business interruption coverage begins |
| Period of restoration | Time window for which interruption losses are compensated |
| First-party coverage | Covers the insured's own losses (response costs, lost income, data restoration) |
| Third-party coverage | Covers liability to others (claims, regulatory proceedings, defense costs) |
| Affirmative coverage | Coverage explicitly stated in the policy |
| Silent cyber (non-affirmative) | Cyber loss that is neither explicitly covered nor excluded in traditional policies such as property or casualty |
| Exclusion | Circumstances or losses the policy does not cover |
| Claims-made basis | Coverage applies to claims first made during the policy period, often with retroactive dates |

### Where OT Exposure Sits in the Insurance Program

| Policy Line | Typical Intent | OT Cyber Relevance |
| --- | --- | --- |
| Cyber (first and third party) | Data breach, extortion, IT interruption, response costs | May cover business interruption and response costs, but often restricts physical damage and bodily injury |
| Property and business interruption | Physical loss to assets and resulting income loss | Frequently contains cyber exclusions or limitations. [Unverified] Wording varies widely |
| General liability and casualty | Third-party bodily injury and property damage | Often excludes cyber-caused loss |
| Pollution and environmental liability | Environmental release and cleanup | May exclude cyber-triggered releases |
| Product liability and recall | Defective products reaching customers | Cyber manipulation of production quality may not be clearly covered |
| Marine, aviation, energy, and specialty lines | Sector-specific risks | Have their own cyber clauses, often with strict exclusions |
| Political violence, terrorism | Certain hostile acts | May interact with war or state-backed attack exclusions |
| Crime and fidelity | Theft and fraud | Limited relevance to OT physical impact |

**Key Points**

- Many organizations discover that a cyber event which damages a turbine or releases a chemical is not clearly covered by any single policy.
- A coverage map that traces representative OT loss scenarios across every policy in the program is a core deliverable of a sound insurance review.

### Key OT Loss Scenarios

| Scenario | Loss Components | Coverage Questions |
| --- | --- | --- |
| Ransomware halts production without OT compromise (precautionary shutdown) | Lost income, extra expense, restoration | Does interruption cover shutdowns not caused by direct damage to OT systems? |
| Malware corrupts controller logic or safety system | Equipment damage, downtime, investigation | Is physical damage from a cyber cause covered under property or cyber? |
| Process manipulation causes fire or explosion | Property loss, bodily injury, third-party claims | Do cyber exclusions in property and casualty defeat coverage? |
| Environmental release triggered by cyber event | Cleanup, fines, third-party claims | Does pollution coverage respond to a cyber-caused release? |
| Attack on a supplier or managed service provider halts operations | Contingent business interruption | Is dependent business coverage affirmed, and does it include non-IT suppliers? |
| Product quality tampering | Recall, contamination, liability | Are recall costs from cyber manipulation covered? |
| Extortion threat against safety or physical process | Extortion payments, response costs | Are payments lawful and covered, and what conditions apply? |
| Regulatory investigation after a critical infrastructure incident | Defense costs, fines where insurable | Are fines and penalties insurable under governing law? |

**Key Points**

- Precautionary shutdowns are a frequent real-world pattern. Policy wording on "system failure" and "security failure" and on whether a shutdown by the insured is covered strongly affects the outcome.
- Fines and penalties are insurable only where law permits, and jurisdictions differ.

### Common Exclusions and Restrictions

| Exclusion or Restriction | Effect on OT Risk |
| --- | --- |
| War, hostile or warlike action, state-backed attack | May remove coverage for attacks attributed to nation-states. Attribution standards and scope differ by policy. Insurance market guidance has pushed insurers to clarify these clauses, and wording varies |
| Infrastructure exclusion | Excludes loss from failure of utilities, telecommunications, or other external infrastructure |
| Bodily injury and property damage exclusion | Removes physical consequences from cyber policy, expecting other lines to respond |
| Failure to maintain minimum security | Allows the insurer to deny or reduce claims if declared controls were not in place |
| Unpatched or unsupported systems | Some policies impose coinsurance or sublimits for known unpatched vulnerabilities or end-of-life systems |
| Prior knowledge and retroactive date | Excludes events known or begun before inception or a defined date |
| Betterment | Insurer pays to restore, not to upgrade, so improved security after restoration may be unfunded |
| Widespread event or systemic event exclusions or sublimits | Limits payout when many insureds are affected by one event |
| Contractual liability | Excludes liability assumed by contract beyond legal liability |
| Voluntary shutdown | May exclude interruption resulting from the insured's own decision unless triggered by an actual security event |

**Key Points**

- War and state-backed exclusions are contested. Because OT-targeting attacks are often attributed to state-linked actors, this clause deserves special legal attention. [Unverified] Court decisions and market wording continue to evolve.
- A misrepresentation in the application (for example, overstating the extent of segmentation or MFA) can support rescission or claim denial.

### What Insurers Assess in OT Environments

Underwriters increasingly request evidence of specific controls. Typical areas of inquiry:

| Domain | Typical Questions |
| --- | --- |
| Asset visibility | Is there a current OT asset inventory and network diagram? |
| Segmentation | Is the OT network separated from IT by a firewalled DMZ, with restricted conduits? |
| Remote access | Is all remote access (including vendors) through a controlled gateway with MFA and session logging? |
| Backups and recovery | Are offline or immutable backups of controller logic, HMI images, and configurations kept and tested? |
| Patch and vulnerability management | How are known vulnerabilities tracked, and what compensating controls exist for unpatchable systems? |
| Monitoring and detection | Is there passive OT monitoring, and who reviews alerts? |
| Incident response | Is there an OT-specific plan, tested through exercises? |
| Endpoint protection | Are supported protections used on OT servers and workstations, within vendor guidance? |
| Privileged access | Are shared and default credentials controlled? |
| Governance | Are roles, policies, and board oversight defined? |
| Vendor risk | Are integrators and service providers assessed and contractually bound? |
| Safety systems | Are safety instrumented systems isolated and protected? |

**Key Points**

- Answers on the application become representations. Ensure they are verified by OT engineering, not only IT or procurement.
- Improvements in the areas above can support better terms, though [Inference] the premium effect varies by market conditions, industry, and loss history rather than following a fixed rate.

### Coverage Evaluation Process

```mermaid
flowchart TD
    A[Identify critical OT processes and dependencies] --> B[Build loss scenarios and estimate impact ranges]
    B --> C[Map scenarios to existing policy lines]
    C --> D{Gaps or exclusions found?}
    D -- Yes --> E[Negotiate affirmative wording, sublimits, or additional cover]
    D -- No --> F[Confirm limits are adequate]
    E --> F
    F --> G[Complete application with engineering-verified answers]
    G --> H[Bind coverage and record conditions]
    H --> I[Maintain controls and notice obligations]
    I --> J[Review annually and after major changes]
    J --> B
```

#### Phase Details

1. **Scenario definition**: Work with operations, engineering, finance, and risk management to identify credible OT loss scenarios and their financial ranges.
2. **Coverage mapping**: Trace each scenario through cyber, property, casualty, pollution, and other policies to reveal gaps.
3. **Wording review**: Examine definitions (for example, "computer system," "security failure," "physical damage"), exclusions, and conditions with a broker and counsel.
4. **Limit setting**: Choose limits and retentions based on scenario analysis and risk appetite, not only on peer benchmarks.
5. **Application accuracy**: Confirm every representation with technical owners and keep supporting evidence.
6. **Binding and conditions**: Record any warranties, minimum control requirements, and notice duties.
7. **Ongoing compliance**: Maintain controls declared at inception and notify insurers of material changes where required.

### Estimating Limits and Retention

A simple expected annual loss model for a scenario set is:

$$EAL = \sum_{i=1}^{n} f_i \cdot L_i$$

where $f_i$ is the estimated annual frequency of scenario $i$ and $L_i$ is its estimated loss. For a single scenario, the interruption component of loss can be approximated as:

$$L_{BI} = (R_{d} - C_{s}) \cdot T_{outage} + X_{extra}$$

where $R_{d}$ is the daily revenue (or gross profit) at risk, $C_{s}$ is the daily cost saved during shutdown, $T_{outage}$ is the outage duration beyond the waiting period, and $X_{extra}$ is additional expense to restore or work around the outage.

**Example**

A plant produces goods with daily gross profit at risk of $400,000 and saves $50,000 per day in variable costs during shutdown. A ransomware event causes an eight-day outage, with a 24-hour waiting period on the policy and $600,000 in extra expense (contractors, expedited parts).

$$L_{BI} = (400{,}000 - 50{,}000) \times 7 + 600{,}000 = 3{,}050{,}000$$

Under this simplified illustration, interruption loss is about $3.05 million, before applying retention, coinsurance, and any sublimit. If the policy carries a $2 million ransomware sublimit with 20 percent coinsurance, recoverable amounts would be materially lower than the modeled loss. Figures are illustrative, and real calculations follow the policy's specific definitions of covered loss.

**Key Points**

- Frequency estimates for OT cyber events are uncertain, and [Speculation] point estimates give false precision. Use ranges and sensitivity analysis.
- Model tail scenarios (long outages, physical damage, third-party liability), since these drive the need for limits.
- Compare retention and limits against risk appetite and balance sheet capacity.

### Claims and Incident Response Considerations

- **Notice requirements**: Policies typically require prompt notice, and late notice can jeopardize coverage. Confirm the procedure and contacts before an incident.
- **Panel vendors and consent**: Many policies require use of approved forensic, legal, and restoration providers, and consent before incurring certain costs or making extortion payments.
- **Evidence and documentation**: Keep records of timeline, decisions, costs, and lost income. Business interruption claims often require forensic accounting substantiation.
- **Privilege and cooperation**: Coordinate with counsel on how investigation reports are shared with insurers, since cooperation duties and privilege interact.
- **OT-specific restoration**: Ensure panel vendors have industrial competence. Restoring controllers, safety systems, and process historians requires OT engineering knowledge, and generic IT recovery approaches can create safety hazards.
- **Regulatory reporting**: Insurance notice runs in parallel with regulatory and contractual reporting obligations, each with its own clock.
- **Subrogation**: Insurers may pursue vendors or integrators after paying a claim, so contract terms with suppliers matter.

### Contractual and Supply Chain Factors

| Factor | Consideration |
| --- | --- |
| Integrator and vendor contracts | Include cyber requirements, liability allocation, and indemnities consistent with insurance |
| Limitation of liability clauses | Low caps in vendor contracts can leave the operator carrying the loss |
| Vendor insurance requirements | Require adequate cyber and professional liability coverage from service providers with privileged access |
| Waiver of subrogation | May be requested by vendors and affects insurer recovery rights. Check policy consent conditions |
| Dependent business coverage | Confirm coverage for outages at suppliers, including OT-dependent and non-IT suppliers |
| Customer contracts | Penalty and service credit exposure may exceed what the policy covers |

**Key Points**

- Insurance, contracts, and security controls form an interconnected risk transfer structure and should be reviewed together.
- Ask whether vendor coverage responds to a cyber event affecting your OT through their access.

### Alternative Risk Transfer and Market Considerations

- **Captives**: A parent company's own insurance subsidiary can retain or fronts cyber risk, offering flexibility on wording and cost at the price of capital commitment and regulatory requirements.
- **Parametric cover**: Pays on a defined trigger (for example, outage duration) rather than assessed loss. [Unverified] Availability for OT scenarios is limited and varies by market.
- **Difference-in-conditions and excess layers**: Can fill gaps or add limit above primary policies.
- **Government-backed schemes**: Some jurisdictions have terrorism or catastrophe backstops whose treatment of cyber events differs. [Unverified] Confirm current scheme scope.
- **Market capacity**: Capacity and pricing shift with loss trends. Insurers may restrict limits for sectors with high exposure or weak controls.

### Interaction with Security Programs and Governance

| Governance Area | Link to Insurance |
| --- | --- |
| Risk assessment | Scenarios and consequence estimates feed limit selection |
| Maturity models and metrics | Evidence supports underwriting and renewal discussions |
| Compliance auditing | Audit results validate application representations |
| Incident response plans | Must align with policy notice, consent, and panel vendor requirements |
| Board reporting | Directors should understand residual risk not covered by insurance |
| Vendor management | Supports subrogation position and supplier insurance requirements |

**Key Points**

- Insurance is one option in a risk treatment strategy alongside mitigation, avoidance, and acceptance.
- A strong control environment can make coverage available and affordable, while insurance should not be used as an excuse to defer necessary controls.
- Board-level reporting should state clearly what is insured, what is excluded, and the size of the retained exposure.

### Coverage Gap Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" role="img" aria-label="OT loss coverage map">
<title>OT Loss Coverage Map (svg_diagram)</title>
<rect width="700" height="270" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">OT Loss Coverage Map (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="middle">
<text x="240" y="55">Cyber</text>
<text x="340" y="55">Property</text>
<text x="440" y="55">Casualty</text>
<text x="540" y="55">Pollution</text>
<text x="640" y="55">Gap Risk</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="end">
<text x="185" y="90">Data restoration</text>
<text x="185" y="130">Interruption (IT)</text>
<text x="185" y="170">Physical damage</text>
<text x="185" y="210">Bodily injury</text>
<text x="185" y="250">Environmental release</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#1a1a1a" text-anchor="middle">
<rect x="200" y="68" width="80" height="30" fill="#86efac" /><text x="240" y="88">Usually</text>
<rect x="300" y="68" width="80" height="30" fill="#e5e7eb" /><text x="340" y="88">n/a</text>
<rect x="400" y="68" width="80" height="30" fill="#e5e7eb" /><text x="440" y="88">n/a</text>
<rect x="500" y="68" width="80" height="30" fill="#e5e7eb" /><text x="540" y="88">n/a</text>
<rect x="600" y="68" width="80" height="30" fill="#86efac" /><text x="640" y="88">Low</text>



```
<rect x="200" y="108" width="80" height="30" fill="#86efac" /><text x="240" y="128">Often</text>
<rect x="300" y="108" width="80" height="30" fill="#fde68a" /><text x="340" y="128">Varies</text>
<rect x="400" y="108" width="80" height="30" fill="#e5e7eb" /><text x="440" y="128">n/a</text>
<rect x="500" y="108" width="80" height="30" fill="#e5e7eb" /><text x="540" y="128">n/a</text>
<rect x="600" y="108" width="80" height="30" fill="#fde68a" /><text x="640" y="128">Medium</text>

<rect x="200" y="148" width="80" height="30" fill="#fca5a5" /><text x="240" y="168">Often ex.</text>
<rect x="300" y="148" width="80" height="30" fill="#fde68a" /><text x="340" y="168">Varies</text>
<rect x="400" y="148" width="80" height="30" fill="#e5e7eb" /><text x="440" y="168">n/a</text>
<rect x="500" y="148" width="80" height="30" fill="#e5e7eb" /><text x="540" y="168">n/a</text>
<rect x="600" y="148" width="80" height="30" fill="#fca5a5" /><text x="640" y="168">High</text>

<rect x="200" y="188" width="80" height="30" fill="#fca5a5" /><text x="240" y="208">Often ex.</text>
<rect x="300" y="188" width="80" height="30" fill="#e5e7eb" /><text x="340" y="208">n/a</text>
<rect x="400" y="188" width="80" height="30" fill="#fde68a" /><text x="440" y="208">Varies</text>
<rect x="500" y="188" width="80" height="30" fill="#e5e7eb" /><text x="540" y="208">n/a</text>
<rect x="600" y="188" width="80" height="30" fill="#fca5a5" /><text x="640" y="208">High</text>

<rect x="200" y="228" width="80" height="30" fill="#fca5a5" /><text x="240" y="248">Often ex.</text>
<rect x="300" y="228" width="80" height="30" fill="#e5e7eb" /><text x="340" y="248">n/a</text>
<rect x="400" y="228" width="80" height="30" fill="#e5e7eb" /><text x="440" y="248">n/a</text>
<rect x="500" y="228" width="80" height="30" fill="#fde68a" /><text x="540" y="248">Varies</text>
<rect x="600" y="228" width="80" height="30" fill="#fca5a5" /><text x="640" y="248">High</text>
```

</g>
</svg>

Illustrative and generalized only. Actual responses depend entirely on policy wording, jurisdiction, and facts.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming cyber policy covers physical damage | Uninsured loss after an OT event | Map scenarios across all lines and seek affirmative wording |
| Overlooking war and state-backed exclusions | Claim denial for attributed attacks | Review clause wording with counsel and negotiate clarity |
| Inaccurate application answers | Rescission or denial | Engineering-verified responses with retained evidence |
| Ignoring waiting periods and sublimits | Recovery far below expected loss | Model scenarios against actual policy terms |
| Not testing incident response against policy conditions | Late notice or unapproved costs | Include insurer procedures in tabletop exercises |
| Relying on insurance instead of controls | Higher likelihood of loss and coverage restriction | Treat insurance as complementary to mitigation |
| Ignoring contingent business interruption | Supplier outage losses uncovered | Confirm dependent business coverage, including OT suppliers |
| Unmanaged vendor liability caps | Loss retained by the operator | Align contract terms with insurance strategy |
| Static coverage | Gaps from new systems, sites, or acquisitions | Review coverage after material changes and annually |
| Panel vendors lacking OT skills | Unsafe or slow restoration | Verify industrial competence before an incident |

### Implementation Roadmap

1. **Establish ownership**: Assign joint responsibility across risk management, legal, finance, OT engineering, and security.
2. **Identify critical processes** and quantify downtime cost and physical consequences.
3. **Build loss scenarios** and estimate ranges for frequency and severity.
4. **Map existing coverage** across cyber, property, casualty, pollution, and specialty policies, and identify gaps.
5. **Review wording** for definitions, exclusions, sublimits, waiting periods, and conditions with a broker and counsel.
6. **Prepare underwriting evidence** including asset inventory, architecture, controls, and testing records.
7. **Negotiate terms** to improve affirmative coverage for physical damage, dependent business interruption, and clarified war wording where possible.
8. **Align incident response** with notice, consent, and panel vendor requirements.
9. **Align contracts** with vendors and customers to support risk transfer and subrogation.
10. **Report to leadership** on insured versus retained exposure, and review annually and after major changes.

### Conclusion

Cyber insurance for OT risk is most effective when treated as one component of an integrated risk treatment strategy. Physical consequences, precautionary shutdowns, supplier dependencies, and state-attributed attacks all strain policy wording designed for IT-centric losses, so organizations should map scenarios across every line of cover, negotiate affirmative language where possible, and verify every underwriting representation with OT engineering. Coverage depends on continuing to maintain the controls declared at inception, on following notice and consent procedures during an incident, and on aligning vendor contracts with the insurance program. Because market terms and legal interpretations change frequently, decisions should be made with qualified brokers and counsel, with the insured and retained exposure clearly reported to leadership.

**Related Topics**

- Cyber risk quantification methods for industrial operations
- War and state-backed attack exclusions in cyber policies
- Property and casualty cyber exclusions and silent cyber
- Contingent business interruption for supply chain and OT dependencies
- Underwriting questionnaires and evidence preparation for OT
- Incident response planning aligned with insurer requirements
- Captive insurance and alternative risk transfer for cyber
- Vendor liability allocation and contractual risk transfer
- Board reporting on residual cyber risk and insurance adequacy
- Ransom payment decisions, sanctions screening, and insurer consent