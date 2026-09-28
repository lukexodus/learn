## Break Even Volume and Indifference Point Analysis


### Overview

Break Even Volume and Indifference Point Analysis formalizes and extends the volume-based reasoning first introduced under Capacity Utilization and Scale Considerations into a dedicated quantitative technique for this chapter, providing the precise algebraic method for identifying the exact demand volume at which the make and buy alternatives produce identical total relevant cost. Below this indifference point, one alternative dominates on cost grounds; above it, the other dominates — making this technique especially valuable for activities where expected volume is uncertain, growing, or close to the crossover threshold, since it converts the make-or-buy question from a single-point cost comparison into a volume-conditional decision rule.

This topic sits naturally alongside the Incremental Cost Comparison and unified TCO techniques covered earlier in this chapter, providing the specific algebraic tool for locating the crossover point that a period-by-period cost schedule can only reveal empirically, point by point.

### Key Points

- **The indifference point (or break-even volume) is the specific volume at which total relevant make cost exactly equals total relevant buy cost** — at this volume, the organization is financially indifferent between the two alternatives on cost grounds alone.
- **Fixed cost differences and variable cost differences between the alternatives jointly determine the indifference point** — the make alternative's typically higher fixed cost and lower variable cost per unit trades off against the buy alternative's typically lower (often zero) fixed cost and higher variable cost per unit.
- **Volume relative to the indifference point, not volume in isolation, determines the cost-optimal choice** — an activity with high absolute volume can still favor buy if the indifference point itself is even higher, while an activity with modest absolute volume can favor make if its indifference point is lower still.
- **Sensitivity of the indifference point to underlying cost assumptions** should be examined, since the indifference point itself shifts if fixed cost, variable cost, or vendor pricing assumptions change — a topic developed further in the dedicated Sensitivity Analysis treatment elsewhere in this chapter.
- **The indifference point calculation assumes linear cost behavior** within the relevant volume range — step-fixed costs (introduced in the Avoidable Fixed Costs topic) can create multiple indifference points or discontinuities that a simple linear model does not capture, requiring a piecewise approach in such cases.

### The Indifference Point Formula

Building directly on the fixed-cost and variable-cost structure established across this chapter's make and buy cost build-up methodologies:

$$TC_{\text{make}}(V) = FC_{\text{make}} + VC_{\text{make}} \times V$$



$$TC_{\text{buy}}(V) = FC_{\text{buy}} + VC_{\text{buy}} \times V$$

Setting the two total cost functions equal to find the indifference volume $V^*$:

$$FC_{\text{make}} + VC_{\text{make}} \times V^* = FC_{\text{buy}} + VC_{\text{buy}} \times V^*$$

Solving for $V^*$:

$$V^* = \frac{FC_{\text{make}} - FC_{\text{buy}}}{VC_{\text{buy}} - VC_{\text{make}}}$$

This formula requires $VC_{\text{buy}} > VC_{\text{make}}$ (the buy alternative's variable cost per unit exceeds the make alternative's) for a meaningful positive indifference point to exist, consistent with the typical pattern where insourcing carries higher fixed cost but lower marginal cost per unit, while outsourcing carries lower (or zero) fixed cost but a higher effective per-unit price reflecting the vendor's own margin and overhead recovery.

<svg viewBox="0 0 600 400" xmlns="http://www.w3.org/2000/svg" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Indifference Point: Make vs Buy Total Cost (svg_diagram)</text>
<line x1="80" y1="350" x2="80" y2="60" stroke="#333" stroke-width="2"/>
<line x1="80" y1="350" x2="540" y2="350" stroke="#333" stroke-width="2"/>
<text x="25" y="210" font-size="13" transform="rotate(-90 25,210)" text-anchor="middle">Total Cost</text>
<text x="310" y="380" font-size="13" text-anchor="middle">Volume (V)</text>
<!-- Buy line: lower start, steeper slope -->
<line x1="80" y1="330" x2="540" y2="100" stroke="#c0392b" stroke-width="2.5"/>
<text x="500" y="90" font-size="11" fill="#c0392b">Buy: TC = FC(buy) + VC(buy) x V</text>
<!-- Make line: higher start, shallower slope -->
<line x1="80" y1="230" x2="540" y2="150" stroke="#1a7f37" stroke-width="2.5"/>
<text x="500" y="140" font-size="11" fill="#1a7f37">Make: TC = FC(make) + VC(make) x V</text>
<!-- FC markers -->
<line x1="80" y1="350" x2="80" y2="230" stroke="#1a7f37" stroke-dasharray="3,3"/>
<text x="30" y="290" font-size="9" fill="#1a7f37">FC(make)</text>
<line x1="82" y1="350" x2="82" y2="330" stroke="#c0392b" stroke-dasharray="3,3"/>
<text x="45" y="345" font-size="9" fill="#c0392b">FC(buy)</text>
<!-- Indifference point -->
<circle cx="290" cy="177" r="6" fill="#000"/>
<line x1="290" y1="177" x2="290" y2="350" stroke="#000" stroke-dasharray="4,3"/>
<text x="290" y="368" font-size="11" font-weight="bold" text-anchor="middle">V*</text>
<text x="290" y="160" font-size="10" text-anchor="middle">Indifference Point</text>

<text x="160" y="290" font-size="10" fill="`#c0392b`" text-anchor="middle">Buy favored (V < V*)</text>

<text x="440" y="130" font-size="10" fill="`#1a7f37`" text-anchor="middle">Make favored (V > V*)</text>

</svg>

### Worked Numerical Example

An organization is evaluating whether to build internal capacity for a document scanning and digitization function versus outsourcing to a per-page vendor service.

**Make (internal) cost structure:**

- Fixed cost: $85,000/year (dedicated scanning equipment lease, avoidable if discontinued, plus one FTE operator salary)
- Variable cost: $0.08/page (consumables, incremental processing)

**Buy (vendor) cost structure:**

- Fixed cost: $5,000/year (minimum account/platform fee)
- Variable cost: $0.35/page (vendor's per-page processing rate)

$$V^* = \frac{\$85,000 - \$5,000}{\$0.35 - \$0.08} = \frac{\$80,000}{\$0.27} \approx 296,296 \text{ pages/year}$$

This result indicates that at an annual volume below approximately 296,296 pages, the buy alternative has lower total cost, while above this volume, the make alternative becomes cost-favorable. If the organization's actual or projected annual scanning volume is, for example, 150,000 pages, buy is clearly favored on cost grounds; if projected volume is expected to grow toward or beyond 400,000 pages within the planning horizon, this indifference point calculation signals that a transition toward make should be planned as volume approaches and crosses the threshold, consistent with the Life Cycle-driven re-evaluation governance model established earlier in the curriculum.

**Sanity check via total cost at the indifference volume:**

$$TC_{\text{make}}(296{,}296) = \$85,000 + (\$0.08 \times 296{,}296) = \$85,000 + \$23{,}704 = \$108{,}704$$



$$TC_{\text{buy}}(296{,}296) = \$5,000 + (\$0.35 \times 296{,}296) = \$5,000 + \$103{,}704 = \$108{,}704$$

Both total costs converge to approximately $108,704 at the calculated indifference volume, confirming the algebraic result.

### Worked Example: Government Document Management System

Applying indifference point analysis to volume-sensitive components of a records/workflow platform serving a local government unit:

- **Historical archive digitization (bulk scanning of legacy paper records)**: Given the earlier Capacity and Scale analysis noting this activity's likely volatile, batch-driven demand pattern, an indifference point calculation specifically for this bulk digitization effort — distinct from steady-state ongoing document intake — would help the LGU determine whether committing to internal scanning equipment and staff for a defined archive digitization project makes sense given the specific, likely one-time volume of historical records to be digitized, versus a per-page outsourced digitization vendor for this bounded effort. If the total historical archive volume falls well below the calculated indifference point, buy is clearly favored for this specific one-time undertaking, even if steady-state ongoing document intake volume might eventually favor make.
- **OCR/text extraction processing**: Given this activity's firm Commodity classification and the earlier conclusion that managed API pricing likely dominates across virtually any realistic volume (per the Incremental Cost Comparison worked example), an indifference point calculation would likely show a very high $V^*$ — potentially beyond any volume the LGU could plausibly reach — reinforcing that buy remains favored regardless of volume growth within any realistic planning horizon, distinguishing this activity from ones where the indifference point sits within a plausible and relevant volume range.
- **Citizen-facing search infrastructure**: As citizen adoption of the platform grows over the product life cycle (per the earlier Life Cycle topic), tracking actual query volume against a calculated indifference point between a managed search service and a custom-built search infrastructure would provide an objective, quantitative trigger for the scheduled or triggered re-evaluation reviews established in the Life Cycle governance model, converting a qualitative "reassess as the product matures" guideline into a specific, measurable volume threshold.

### Common Pitfalls

- **Assuming linear cost behavior across the full relevant volume range** when step-fixed costs actually apply — a facility or equipment fixed cost that itself increases at certain volume thresholds requires a piecewise indifference point calculation rather than the single linear formula, since a single $V^*$ calculated from initial fixed and variable cost assumptions may not hold once a step-fixed threshold is crossed.
- **Treating the indifference point as a static, one-time calculation** rather than revisiting it as underlying fixed and variable cost assumptions change over time, consistent with the periodic re-evaluation governance model established in the Life Cycle topic.
- **Confusing the indifference point volume with actual or currently observed volume** without explicitly comparing the two and stating the directional conclusion — the calculation itself is only useful once paired with a genuine volume estimate or projection.
- **Ignoring demand volatility around the indifference point** — if actual volume fluctuates close to or across $V^*$ period to period, a single-point comparison at an average volume can mask the practical difficulty of committing to either alternative when the "correct" choice varies from period to period, a consideration connecting back to the demand volatility treatment in the Capacity Utilization topic.

### Mermaid Diagram: Indifference Point Analysis Process

```mermaid
flowchart TD
    A[Establish Fixed Cost for Make and Buy Alternatives] --> B[Establish Variable Cost per Unit for Make and Buy Alternatives]
    B --> C{Buy Variable Cost Exceeds Make Variable Cost?}
    C -- No --> D[No Meaningful Positive Indifference Point Exists: Compare Directly]
    C -- Yes --> E[Calculate Indifference Volume V-star]
    E --> F[Compare Actual/Projected Volume Against V-star]
    F --> G{Volume Below V-star?}
    G -- Yes --> H[Favor Buy]
    G -- No --> I[Favor Make]
    H --> J[Monitor Volume Trend and Reassess as Approaching V-star]
    I --> J
```

### Conclusion

Break Even Volume and Indifference Point Analysis provides the precise algebraic technique for locating the exact demand volume at which make and buy alternatives produce identical total relevant cost, converting the volume-based reasoning introduced earlier in this curriculum into a specific, calculable threshold. This indifference point, derived directly from the fixed and variable cost components established through the Make and Buy Cost Build-Up methodologies, offers a clear decision rule once compared against actual or projected volume, while remaining sensitive to the linear-cost-behavior assumption that step-fixed costs can violate. Tracking actual volume against a calculated indifference point over time also provides a concrete, quantitative trigger for the periodic sourcing re-evaluation governance process established under the product and technology life cycle framework earlier in this curriculum.

**Related Topics**

- Capacity Utilization and Scale Considerations (Foundational Volume Concept)
- Make Cost Build Up and Buy Cost Build Up (Source of Fixed/Variable Cost Inputs)
- Incremental Cost Comparison and Applying Total Cost of Ownership
- Sensitivity Analysis for Make-or-Buy Cost Assumptions
- Step-Fixed Cost Modeling and Piecewise Break-Even Analysis
- Make or Buy Across Product and Technology Life Cycles