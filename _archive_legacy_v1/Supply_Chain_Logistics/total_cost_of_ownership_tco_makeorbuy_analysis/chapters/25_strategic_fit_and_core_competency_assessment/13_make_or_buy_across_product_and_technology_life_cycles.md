## Make or Buy Across Product and Technology Life Cycles


### Overview

Make or Buy Across Product and Technology Life Cycles examines how the optimal sourcing decision for a given activity shifts as the product it supports, and the underlying technology itself, move through distinct maturity stages. Unlike the preceding dimensions in this chapter — which each evaluate a relatively static snapshot of an activity's strategic fit — this consideration explicitly treats the Make-or-Buy decision as time-variant: an activity correctly sourced one way at product launch may require re-evaluation as the product scales, matures, or declines, and as the surrounding technology market itself commoditizes or gets disrupted.

This dimension effectively synthesizes several earlier considerations (Differentiating vs Commodity classification, Supply Market Analysis, Capacity and Scale, and Speed to Market) into a single longitudinal framework, since the correct sourcing answer for each of those dimensions is itself a function of life cycle stage.

### Key Points

- **Product life cycle stage** (introduction, growth, maturity, decline) changes the relative importance of speed, differentiation, cost efficiency, and flexibility — and therefore changes the sourcing calculus for supporting activities.
- **Technology life cycle stage**, independent of the product built on top of it, determines whether a given technical capability is still an emerging differentiator or has become a commoditized utility available cheaply from many vendors.
- **Sourcing decisions are not permanent commitments** — a deliberate, periodic re-evaluation cadence should be built into governance processes rather than treating the initial Make-or-Buy decision as fixed for the life of the product.
- **Technology commoditization follows a predictable arc** in many domains — capabilities that begin as proprietary, differentiating innovations (favoring build or exclusive partnership) tend to become standardized, interchangeable utilities over time (favoring buy from commodity vendors) as the broader market matures around them.
- **Reversing an early sourcing decision carries switching costs** that must be weighed against the benefit of realigning with the current life cycle stage — the existence of a "better" theoretical sourcing choice at a later stage does not automatically justify the transition cost of getting there.

### Product Life Cycle Stages and Sourcing Implications

| Life Cycle Stage | Primary Strategic Need | Sourcing Implication |
| --- | --- | --- |
| Introduction | Speed to market, requirements discovery, flexibility | Favor buy or buy-then-build for supporting activities; avoid heavy upfront build commitment before product-market fit is validated |
| Growth | Scaling capacity, beginning differentiation on core value proposition | Reassess capacity/scale economics; begin insourcing activities identified as core differentiators once volume and requirements stabilize |
| Maturity | Cost efficiency, reliability, incremental optimization | Shift commodity-classified supporting activities toward outsourcing if not already done; focus internal investment narrowly on activities still differentiating |
| Decline | Cost minimization, wind-down flexibility, minimal new investment | Favor outsourcing broadly, including previously-insourced activities, to avoid carrying fixed internal capacity for a shrinking or sunsetting product |

### Technology Life Cycle and the Commoditization Curve

Independent of the specific product, underlying technologies follow their own maturity arc, often modeled via a technology S-curve or the well-known "hype cycle" pattern of emergence, peak expectation, disillusionment, and eventual productive maturity. As a technology moves along this curve:

$$\text{Commoditization Level}(t) = \frac{1}{1 + e^{-k(t - t_0)}}$$

This logistic-style relationship captures the general pattern by which technologies that begin as scarce, specialized, and differentiating (low commoditization) tend to progress — as adoption spreads, standards emerge, and competing vendors enter the market — toward broad, interchangeable availability (high commoditization), with $t_0$ representing the inflection point at which the technology transitions from being a competitive differentiator to a widely available utility. [Inference — the specific shape and timing parameters of this curve vary substantially by technology domain and are illustrative of a general pattern rather than a precisely predictive model for any specific technology]

As commoditization increases, the Differentiating vs Commodity classification of activities built on that technology should be periodically re-examined, since an activity built on a technology that was differentiating at initial classification may no longer be differentiating once the underlying technology matures into a widely available commodity capability.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Technology Commoditization Over Time (svg_diagram)</text>
<line x1="80" y1="350" x2="80" y2="60" stroke="#333" stroke-width="2" />
<line x1="80" y1="350" x2="540" y2="350" stroke="#333" stroke-width="2" />
<text x="25" y="210" font-size="13" transform="rotate(-90 25,210)" text-anchor="middle">Commoditization Level</text>
<text x="310" y="380" font-size="13" text-anchor="middle">Time</text>


<path d="M 90 335 C 200 335, 220 335, 260 280 C 300 200, 330 130, 380 100 C 440 75, 490 68, 530 65" stroke="`#2c5f9e`" stroke-width="2.5" fill="none" />



<text x="140" y="320" font-size="10" text-anchor="middle">Emerging</text>

<text x="140" y="335" font-size="9" text-anchor="middle">(Differentiating: favor build)</text>

<line x1="315" y1="60" x2="315" y2="350" stroke="#999" stroke-dasharray="3,3" />
<text x="315" y="55" font-size="10" text-anchor="middle">Inflection (t0)</text>

<text x="450" y="90" font-size="10" text-anchor="middle">Mature</text>

<text x="450" y="105" font-size="9" text-anchor="middle">(Commodity: favor buy)</text>

</svg>

### Re-Evaluation Governance Model

To operationalize this life-cycle awareness, organizations typically establish a recurring review cadence rather than relying on ad hoc reassessment:

1. **Triggered reviews** — a Make-or-Buy re-evaluation is triggered by specific events: a major product life cycle transition (e.g., moving from growth to maturity), a significant shift in the underlying technology's supplier landscape (new entrants, standardization, price collapse), or a material change in volume that crosses a previously calculated break-even threshold.
2. **Scheduled reviews** — a fixed periodic cadence (e.g., annually) for revisiting sourcing classifications on all activities previously flagged as differentiating, since these carry the highest cost of misclassification if the underlying technology has since commoditized.
3. **Lightweight commodity-status checks** — a simpler, more frequent check (e.g., quarterly) specifically for the Differentiating vs Commodity classification of technologies underlying already-outsourced or already-insourced activities, since this classification is the most likely to shift due to external market forces outside the organization's control.
4. **Transition cost pre-assessment** — before formally revisiting a sourcing decision, a rough estimate of switching cost should be produced, ensuring the re-evaluation process itself does not trigger unnecessary churn when the theoretical benefit of change is smaller than the cost of transitioning.

### Worked Example: Government Document Management System

Applying life cycle analysis to a records/workflow platform serving a local government unit:

- **OCR and document text extraction technology**: At the time this platform was likely first designed, OCR quality varied significantly between vendors and building a differentiated, tuned internal pipeline could have been a meaningful investment. As OCR technology has matured into a widely available, highly accurate commodity capability (offered by numerous cloud providers and open-source libraries at comparable quality), this activity has likely crossed the commoditization inflection point, reinforcing its Commodity classification and favoring a buy decision now even if internal capability existed from an earlier build. Recommendation: if any legacy internal OCR pipeline exists, reassess whether it still offers meaningful advantage over current commodity offerings, and migrate to buy if not.
- **Workflow/approval routing engine**: As the platform itself moves from introduction (initial rollout to one department) through growth (expansion to additional LGU departments) toward maturity (steady-state use across the full LGU), the engine's role shifts from validating core assumptions quickly (favoring flexibility and possibly an interim configurable tool) toward being a stable, deeply differentiated core system worth continued internal investment (favoring sustained build, per its earlier Differentiating classification) — provided actual regulatory and procedural change volume continues to justify dedicated internal maintenance capacity, per the Capacity and Scale considerations covered earlier.
- **Citizen-facing search infrastructure**: In the platform's introduction stage, a buy or low-code search solution may have been appropriate given uncertain citizen usage patterns (per Speed to Market considerations). As the product matures and usage patterns stabilize, and if search quality is confirmed as perception-sensitive and differentiating (per Brand and Perception considerations), a scheduled review at the growth-to-maturity transition should explicitly reassess whether continued reliance on the interim buy solution remains appropriate or whether sufficient requirements certainty now exists to justify a more tailored internal build.
- **Authentication/identity infrastructure**: Identity and authentication technology has long since crossed the commoditization inflection point industry-wide, with mature standards (OAuth2/OIDC) and numerous certified providers. This activity is unlikely to require life-cycle-driven reassessment in either direction, since it entered the platform's design already deep into the mature/commodity phase of its own technology life cycle.

### Common Pitfalls

- **Treating the initial Make-or-Buy decision as permanent** — failing to build in a review cadence, resulting in sourcing decisions that were correct at product launch but have become misaligned with current product maturity or technology commoditization without anyone noticing.
- **Confusing product life cycle stage with technology life cycle stage** — a mature, stable product can still rely on an underlying technology that is itself rapidly commoditizing (or, less commonly, still emerging), and the two life cycles should be assessed somewhat independently.
- **Reassessing too frequently relative to switching cost** — triggering full sourcing re-evaluations more often than the pace of actual market or product change justifies, incurring analysis overhead and potential decision churn without corresponding benefit.
- **Ignoring transition cost when identifying a "better" theoretical sourcing option** — recognizing that a technology has commoditized does not automatically mean switching from an existing internal build to a vendor is worthwhile once migration effort, contract termination costs, and retraining are included.

### Mermaid Diagram: Life Cycle-Driven Re-Evaluation Flow

```mermaid
flowchart TD
    A[Establish Initial Make-or-Buy Decision] --> B[Monitor for Trigger Events]
    B --> C{Product Life Cycle Stage Transition?}
    B --> D{Technology Commoditization Shift Detected?}
    B --> E{Volume Crosses Break-Even Threshold?}
    C -- Yes --> F[Initiate Re-Evaluation]
    D -- Yes --> F
    E -- Yes --> F
    F --> G[Estimate Switching/Transition Cost]
    G --> H{Benefit of Realignment Exceeds Transition Cost?}
    H -- Yes --> I[Update Sourcing Decision]
    H -- No --> J[Retain Current Sourcing Decision, Log Rationale]
    I --> K[Reset Review Clock]
    J --> K
```

### Conclusion

Make or Buy Across Product and Technology Life Cycles reframes the entire Strategic Fit and Core Competency Assessment as an ongoing governance discipline rather than a one-time analytical exercise. As products move through introduction, growth, maturity, and decline, and as underlying technologies progress along their own commoditization curves, the correct sourcing answer for any given activity can shift substantially from its original determination. Embedding triggered and scheduled re-evaluation processes into the Make-or-Buy governance model — while explicitly weighing transition costs against the benefit of realignment — ensures that sourcing decisions remain aligned with current strategic reality throughout the full life of a product, rather than calcifying around assumptions that were valid only at the moment of initial launch.

**Related Topics**

- Differentiating vs Commodity Activities (Prerequisite Classification)
- Speed to Market and Flexibility Needs
- Capacity Utilization and Scale Considerations
- Technology Adoption Life Cycle and the Hype Cycle Model
- Sourcing Governance and Periodic Review Cadence Design
- Switching Cost and Migration Planning for Sourcing Transitions