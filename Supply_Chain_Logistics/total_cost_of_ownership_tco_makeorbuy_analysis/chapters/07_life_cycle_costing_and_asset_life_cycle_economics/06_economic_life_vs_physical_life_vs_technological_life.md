## Economic Life vs Physical Life vs Technological Life

### Overview

Economic life, physical life, and technological life are three distinct measures of an asset's usable duration, each answering a different question about when an asset should be retired or replaced. Life cycle costing and TCO analysis depend on selecting an appropriate analysis horizon (the "useful life" or "study period"), and conflating these three life measures is a common source of error — an asset can remain physically functional well past the point where it is economically or technologically sensible to keep using it. Distinguishing them explicitly allows a life cycle cost model to use the correct time horizon for the decision actually being made.

### The Three Life Measures Defined

- **Physical life**: the length of time an asset can continue to function or operate before it physically fails, wears out, or becomes structurally/mechanically unusable. This is largely a function of materials, engineering design, and maintenance quality.
- **Economic life**: the length of time over which it remains cost-effective to continue owning and operating the asset, relative to the cost of replacing it. Economic life ends at the point where the cost of continued ownership (rising maintenance, declining efficiency, increasing downtime) exceeds the cost of acquiring and operating a replacement.
- **Technological life**: the length of time before the asset becomes obsolete relative to newer alternatives, even if it remains physically functional and economically serviceable in isolation — driven by external factors such as the availability of superior alternatives, discontinued vendor support, or incompatibility with newer standards and integrations.

**Key Points**

- Physical life is typically the longest of the three, since physical failure is the most conservative (latest-occurring) end point.
- Economic life is usually shorter than physical life, because rising maintenance costs and declining efficiency make continued use progressively more expensive well before outright failure occurs.
- Technological life can be shorter than either physical or economic life, particularly for software and IT systems, where obsolescence is driven by external ecosystem changes (vendor end-of-support, security patching cessation, integration incompatibility) rather than by the asset's own condition.
- The relevant life measure for a TCO/LCC study depends on the decision being supported: physical life bounds "how long could we possibly keep this," economic life bounds "how long should we keep this on cost grounds alone," and technological life bounds "how long will this remain viable given the external environment."

```mermaid
flowchart LR
    subgraph Timeline["Asset Life Measures Over Time (svg_diagram)"]
    direction LR
    A[Acquisition] --> B[Technological Life Ends]
    A --> C[Economic Life Ends]
    A --> D[Physical Life Ends]
    end
    B -.typically shortest.-> B
    C -.typically intermediate.-> C
    D -.typically longest.-> D
```

### Physical Life in Detail

Physical life is bounded by the point at which an asset can no longer perform its basic function due to wear, degradation, or component failure. Key characteristics:

- **Determinants**: material quality, engineering tolerances, operating conditions (load, environment), and the intensity and quality of maintenance performed.
- **Extendability**: physical life can often be extended through maintenance, refurbishment, or component replacement — this is why life cycle models sometimes include a "Renewal/Upgrade" stage that resets or extends the physical life clock.
- **Failure modeling**: physical life is often characterized statistically using reliability engineering concepts such as mean time between failures (MTBF) or a bathtub-curve failure rate model, rather than as a single fixed number, since individual units of the same asset type fail at different times.
- **Relevance to LCC**: physical life sets the outer bound on the analysis period — a life cycle cost study should not assume an asset remains in service beyond a horizon where physical failure becomes highly probable, unless planned replacement/refurbishment is explicitly modeled.

### Economic Life in Detail

Economic life is determined by comparing the marginal cost of continuing to operate an existing asset against the cost of replacing it, typically formalized through an **equivalent annual cost (EAC)** or **minimum-cost-life** analysis.

$$EAC(t) = \frac{PV(\text{acquisition cost} + \text{cumulative O\&M cost to year } t)}{\text{annuity factor for } t \text{ years at discount rate } r}$$

Economic life is the value of $t$ that minimizes $EAC(t)$. As an asset ages:

- Annual operating and maintenance costs typically rise (more frequent repairs, declining efficiency, higher failure rates).
- The acquisition cost is fixed and already sunk, so its per-year contribution to EAC declines as it is spread over more years — up to the point where rising O&M costs outweigh this declining per-year acquisition cost.
- The minimum point of the resulting EAC curve marks the economic life: continuing to operate the asset past this point costs more, on an annualized basis, than replacing it would.

**Key Points**

- Economic life is a comparative, decision-oriented measure — it requires an assumed replacement cost and O&M cost trajectory for the *next* asset, not just data about the current one.
- Economic life is sensitive to the discount rate: a higher discount rate front-loads the effective weight of near-term costs and tends to shorten the calculated economic life, while a lower rate has the opposite effect.
- Because O&M cost trajectories are estimated (often extrapolated from limited historical data or manufacturer figures), calculated economic life carries meaningful estimation uncertainty [Inference: the degree of uncertainty scales with how far the extrapolation extends beyond observed data].

### Technological Life in Detail

Technological life is the most context-dependent and least mechanically calculable of the three measures, since it depends on external factors outside the asset itself.

- **Drivers of technological obsolescence**: vendor end-of-life/end-of-support announcements, discontinuation of security patching, incompatibility with newer regulatory or interoperability standards, and the emergence of substantially more capable or cost-effective alternatives.
- **Software/IT-specific relevance**: technological life is often the binding constraint for software systems, since a system can remain physically "functional" (the code still runs) and even economically serviceable in isolation, while becoming a security liability or an integration bottleneck relative to the broader technology ecosystem it must interoperate with.
- **Asymmetric risk**: unlike physical life, where failure is often gradual and somewhat predictable, technological obsolescence can arrive abruptly (e.g., a vendor announcing end-of-support on a fixed date), making it harder to plan around using smooth cost curves alone.

### Interaction Effects and the Binding Constraint

**Key Points**

- The *binding* constraint — the life measure that actually determines when replacement occurs — is whichever of the three is shortest for the asset and context in question.
- For heavy physical infrastructure (buildings, roads, bridges), physical life is often the longest-acting constraint, and economic life is the more commonly binding factor in replacement decisions.
- For software and IT systems, technological life is frequently the binding constraint, since code does not "wear out" in the physical sense, but the surrounding ecosystem (operating systems, dependencies, security standards, vendor support) evolves independently and can force replacement well before either physical or economic life would otherwise dictate.
- A life cycle cost model that uses only physical life as its assumed useful life risks systematically understating the frequency (and therefore the annualized cost) of replacement for technology-driven assets.

### Example: LGU Document Management System

Applying the three life measures to a government document management system (DMS):

- **Physical life**: the underlying server hardware has a physical life of roughly 5-7 years before component failure rates rise substantially, assuming standard operating conditions and maintenance.
- **Economic life**: annual maintenance, patching labor, and declining performance relative to newer hardware might make replacement cost-effective around year 4-5, even though the hardware has not physically failed — an economic life shorter than the physical life.
- **Technological life**: if the DMS's underlying software framework or database engine loses vendor security support at year 3, or a new national interoperability standard for government records (e.g., a data-exchange requirement) cannot be met by the existing architecture, technological life may force replacement before either the physical or economic life horizon is reached.
- **Binding constraint**: in this scenario, technological life (3 years) is shorter than both economic life (4-5 years) and physical life (5-7 years), making it the effective determinant of the system's actual useful life — and therefore the correct horizon to use as the study period in the TCO/LCC analysis, rather than the longer physical or economic life figures.

### Practical Guidance for TCO/LCC Modeling

1. Estimate all three life measures separately where data permits, rather than assuming a single "useful life" figure drawn from only one perspective (e.g., manufacturer-stated physical life).
2. Use the shortest of the three — the binding constraint — as the assumed study period/useful life in the TCO model, unless a specific decision context calls for a different horizon.
3. For software and IT assets, weight technological life considerations heavily (vendor support timelines, standards evolution, ecosystem dependency risk) even when physical and economic life appear favorable.
4. Revisit the assumed useful life periodically (echoing stage-gate re-estimation practice), since technological life in particular can shift abruptly with external announcements (e.g., a vendor's end-of-support notice).
5. Where technological life is highly uncertain, consider sensitivity analysis on the assumed useful life parameter rather than relying on a single point estimate, since the useful life assumption strongly affects annualized cost figures.

**Next Steps**

- Equivalent Annual Cost and Minimum-Cost-Life Analysis
- Reliability Engineering Concepts: MTBF and Failure Rate Curves
- Vendor End-of-Life and End-of-Support Risk in Technology TCO
- Sensitivity Analysis on Useful Life Assumptions
- Discount Rate Selection and Its Effect on Economic Life Calculations
- Renewal and Refurbishment as a Physical Life Extension Strategy