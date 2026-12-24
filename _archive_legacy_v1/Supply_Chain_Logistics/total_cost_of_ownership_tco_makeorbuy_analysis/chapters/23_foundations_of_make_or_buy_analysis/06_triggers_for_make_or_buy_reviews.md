## Triggers for Make or Buy Reviews


### Definition and Scope

Triggers for Make or Buy Reviews identifies the specific internal and external conditions that should prompt an organization to formally revisit an existing make-or-buy decision, rather than allowing it to persist indefinitely by default. Because make-or-buy decisions — particularly at the Product, Function, and strategic tiers covered elsewhere in this chapter — carry meaningful switching costs and are not costlessly reversible, organizations do not re-evaluate them continuously. Instead, effective make-or-buy governance depends on identifying a defined set of trigger conditions that signal a prior decision's underlying assumptions may no longer hold, warranting a fresh review rather than passive continuation of the status quo.

This discipline addresses a specific failure mode identified elsewhere in this curriculum under savings sustainment: decisions made once under a specific set of cost, capacity, and strategic assumptions tend to persist unexamined even after those assumptions have materially changed, since no natural forcing function exists to trigger reconsideration absent an explicit governance mechanism.

### Category 1: Cost Structure Triggers

**Significant Change in Internal Cost Structure**

- A material shift in internal labor cost (wage inflation, union contract renegotiation), material cost, or overhead absorption rate can flip a previously cost-favorable "make" decision to cost-unfavorable, or vice versa
- Capacity utilization changes materially: as fixed costs are spread across a larger or smaller production volume, the fully loaded internal unit cost shifts even without any change in the underlying process itself

**Significant Change in Supplier Market Pricing**

- Commodity input price volatility (raw materials, energy) can shift supplier pricing independent of the buyer's own cost structure
- New market entrants, industry consolidation, or supplier capacity changes can alter the competitive pricing environment for the "buy" alternative

**Currency and Exchange Rate Movement**

- For any cross-border sourcing arrangement, material currency fluctuation can significantly alter the relative cost economics of a foreign "buy" or offshore "make" arrangement versus a domestic alternative, independent of any underlying operational change

$$\Delta TCO_{relative} = TCO_{make} - TCO_{buy}$$

A formal review is warranted whenever a reasonable estimate suggests $\Delta TCO_{relative}$ has shifted meaningfully from the assumption underlying the original decision — the specific threshold defining "meaningfully" is an organizational policy choice, but should be defined explicitly rather than left to informal judgment, precisely because a diffuse or undefined threshold tends to permit indefinite postponement of otherwise-warranted reviews.

### Category 2: Demand and Volume Triggers

**Material Volume Change**

Since fixed-cost absorption is central to the make-or-buy cost comparison (as established in breakeven analysis), a significant change in demand volume — whether growth or decline — can shift which option is cost-optimal even with no change in unit-level cost assumptions:

$$Breakeven\ Volume = \frac{Fixed\ Cost_{make}}{Variable\ Cost_{buy} - Variable\ Cost_{make}}$$

A demand forecast revision that moves expected volume across this breakeven threshold — in either direction — is a direct and quantifiable trigger for review, since it changes which side of the breakeven point the organization now sits on.

**Product Lifecycle Stage Transition**

A product's transition between lifecycle stages (introduction, growth, maturity, decline) frequently changes its optimal sourcing arrangement: high uncertainty and low volume during introduction often favor Buy/outsourced flexibility, while sustained high-volume maturity may favor Make/insourced capacity investment, and end-of-life decline may favor a shift back toward Buy to avoid stranded capital in declining-volume internal capacity.

### Category 3: Strategic and Competitive Triggers

**Reclassification of Core Competency**

- An activity previously considered non-core (favoring Buy) may become strategically important as competitive dynamics shift — for example, a capability that becomes a genuine market differentiator, or one where control over quality/IP becomes newly critical to brand reputation
- Conversely, an activity previously treated as core may become commoditized as the broader market matures, removing the strategic rationale for continued internal investment

**Merger, Acquisition, or Divestiture**

- Organizational restructuring frequently changes both the internal cost structure (inherited capacity, overhead reallocation) and the strategic rationale (newly overlapping capabilities, or newly available specialized capability from the acquired entity) underlying prior make-or-buy positions
- Integration of an acquired company's supplier base or internal production capability is a natural and necessary trigger point for systematic make-or-buy re-review across the combined organization's full portfolio

**Competitive Benchmark Signal**

- Evidence that competitors have achieved a materially different cost position through an alternative sourcing arrangement (e.g., a competitor successfully insourcing a function the organization outsources, achieving apparent cost or quality advantage) can prompt a defensive re-evaluation

### Category 4: Risk and Continuity Triggers

**Supplier Performance Degradation**

- Sustained quality issues, missed delivery commitments, or deteriorating service levels from an existing supplier are a direct trigger to re-evaluate whether continued Buy is appropriate, or whether alternative suppliers or an insourcing option should be considered
- Supplier financial distress or signs of impending insolvency represent an urgent risk-driven trigger, since supply continuity failure can impose costs far exceeding any steady-state price comparison

**Geopolitical and Trade Policy Change**

- New tariffs, export controls, sanctions, or trade agreement changes can materially alter the cost or feasibility of an existing offshore sourcing arrangement, directly connecting to the location-dimension considerations covered under offshoring/reshoring terminology
- Regional political instability or conflict affecting a supplier's operating location constitutes an urgent continuity-risk trigger

**Single-Source Concentration Risk Identified**

- A periodic supply risk audit (independent of any specific triggering event) revealing that a critical component or process has become concentrated in a single supplier or single geographic region, where that concentration was not present or not recognized at the time of the original decision

**Force Majeure and Disruption Events**

- Natural disasters, pandemics, or other large-scale disruptions affecting a supplier's operating region are acute triggers, often prompting not only a review of the specific affected relationship but a broader portfolio-wide supply risk reassessment

### Category 5: Technology and Capability Triggers

**Technology or Process Innovation**

- A new manufacturing technology (e.g., additive manufacturing, new automation capability) may fundamentally change the economics of internal production, potentially reversing a long-standing Buy decision if the new technology substantially reduces the capital or skill barrier to internal production
- Conversely, a supplier's adoption of superior proprietary technology or process capability may create a quality or cost advantage that a Make decision cannot match without comparable technology investment

**Automation Investment Availability**

- As covered under process automation, new automation capability can change the internal cost structure for a given activity substantially, warranting review of activities previously assumed unautomatable or uneconomical to automate

**Intellectual Property or Regulatory Change**

- Expiration of a patent or licensing arrangement that previously constrained sourcing options, or new regulatory requirements (safety, environmental, data privacy) that change the compliance burden differently for internal versus external production

### Trigger Identification and Review Process Flow

```mermaid
flowchart TD
    A[Ongoing monitoring across<br/>cost, demand, strategic,<br/>risk, and technology dimensions] --> B{Cost structure trigger:<br/>material internal or<br/>supplier cost shift?}
    A --> C{Demand trigger:<br/>volume crossing<br/>breakeven threshold?}
    A --> D{Strategic trigger:<br/>core competency<br/>reclassification, M&A?}
    A --> E{Risk trigger:<br/>supplier performance,<br/>geopolitical, single-source<br/>concentration?}
    A --> F{Technology trigger:<br/>new process/automation<br/>capability available?}
    B -- Yes --> G[Initiate formal<br/>make-or-buy review]
    C -- Yes --> G
    D -- Yes --> G
    E -- Yes --> G
    F -- Yes --> G
    B -- No --> H[Continue current<br/>arrangement; next<br/>scheduled review cycle]
    C -- No --> H
    D -- No --> H
    E -- No --> H
    F -- No --> H
    G --> I[Apply appropriate<br/>decision-unit and<br/>tier-specific analysis]
    I --> J[Document review outcome<br/>and rationale, whether<br/>decision changes or is<br/>reaffirmed]
```

### Scheduled vs. Event-Driven Review Cadence

Effective make-or-buy governance typically combines two complementary review triggers rather than relying on either alone:

| Review Type | Cadence | Purpose |
| --- | --- | --- |
| Scheduled periodic review | Fixed interval (e.g., annual for tactical-tier categories, every 3-5 years for strategic-tier decisions) | Catches gradual drift in cost structure, demand, or risk profile that no single sharp trigger event signals |
| Event-driven review | Triggered immediately upon a defined event (contract renewal, supplier distress signal, M&A event, material cost shift) | Catches acute changes requiring prompt reassessment, where waiting for the next scheduled review would be too slow |

[Inference] Relying exclusively on scheduled periodic review risks missing acute risk events that warrant immediate attention (a supplier's sudden financial distress cannot wait for next year's scheduled category review), while relying exclusively on event-driven triggers risks missing gradual, cumulative drift that no single event makes obviously visible — a defensible governance structure typically requires both mechanisms operating in parallel.

### Worked Example: Trigger-Driven Review of an Offshore Component Sourcing Arrangement

A company has sourced a metal stamping component from a single supplier in a specific foreign region for six years under a Buy arrangement established during the original strategic decision.

**Trigger events accumulating over an 18-month period**:

1. A new tariff of 15% is imposed on imports from the supplier's region (Cost structure trigger + Geopolitical trigger)
2. Domestic demand for the end product grows 40% above the original forecast used in the initial breakeven analysis (Demand trigger)
3. A competitor is reported to have successfully reshored a similar component category, citing quality improvements (Competitive benchmark trigger)
4. The supplier experiences a labor dispute causing a two-month delivery disruption (Risk/continuity trigger)

**Review outcome**: The accumulation of four independent triggers — any one of which might individually have been monitored but not acted upon — collectively prompts a formal make-or-buy review. The review applies updated TCO modeling incorporating the new tariff cost, revised (higher) volume assumptions that improve internal capacity utilization economics, and an updated risk assessment reflecting the recent disruption, ultimately informing a decision on whether to reshore, dual-source, or renegotiate the existing arrangement.

[Inference] The accumulation of multiple independent trigger signals, as in this example, is commonly cited in supply chain risk literature as a stronger and more reliable basis for triggering formal review than any single trigger considered in isolation, since any one signal alone might reasonably be dismissed as noise, while a genuine convergence of independent signals across cost, demand, competitive, and risk dimensions substantially reduces the likelihood that the pattern is coincidental — though the appropriate threshold for "sufficient convergence" to warrant review remains a matter of organizational judgment rather than a fixed universal rule.

### Relationship to Broader Make-or-Buy Framework

- **Strategic, Tactical, and Operational Sourcing Decisions** determines which tier's governance process handles a given trigger: a cost-structure trigger affecting a single component typically routes to tactical-tier category review, while a core-competency reclassification trigger routes to strategic-tier executive review
- **Tracking and Sustaining Savings** and its emphasis on periodic re-validation is the mirror-image discipline applied to cost-reduction initiatives specifically; trigger-based make-or-buy review is the broader governance pattern of which savings sustainment is one specific application
- **Supply Risk Management** considerations, referenced throughout the make-or-buy foundation, are the primary source of the Category 4 risk-based triggers covered here
- **Insourcing, Outsourcing, Offshoring, and Reshoring Terminology** provides the vocabulary for precisely describing the directional outcome of a trigger-prompted review, once a new decision is reached

### Common Pitfalls in Trigger Identification and Response

- Relying solely on scheduled periodic review without event-driven triggers, missing acute risk events that require faster response
- Defining trigger thresholds vaguely ("significant cost change") without a specific, pre-agreed quantitative or qualitative definition, allowing indefinite postponement of warranted reviews through subjective judgment calls
- Treating a single ambiguous signal as sufficient grounds for a costly full strategic-tier review, expending disproportionate analytical effort relative to the actual strength of the trigger evidence
- Failing to monitor for triggers systematically across all five categories (cost, demand, strategic, risk, technology), instead relying on ad hoc awareness that may miss slower-moving or less visible trigger types
- Allowing organizational inertia or sunk-cost attachment to an existing arrangement to suppress action even after a legitimate trigger has been identified and a review has been conducted
- Failing to document the rationale when a review concludes the existing arrangement should be reaffirmed rather than changed, losing the institutional knowledge needed to evaluate whether that reaffirmation remains valid at the next trigger event

### **Related Topics**

- Strategic, Tactical, and Operational Sourcing Decisions
- Quantitative Make-or-Buy Breakeven Analysis
- Supply Risk Management and Single-Source Dependency
- Tracking and Sustaining Savings
- Insourcing, Outsourcing, Offshoring, and Reshoring Terminology
- Mergers and Acquisitions Impact on Sourcing Strategy
- Geopolitical and Trade Policy Risk in Global Supply Chains
- Contract Lifecycle Management and Renewal Governance