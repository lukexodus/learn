## Identifying Alternatives and the Baseline Option

### Overview

Identifying alternatives and the baseline option is the process of enumerating the full set of feasible options a TCO analysis will compare, with particular attention to establishing a legitimate baseline — the reference point against which every other alternative's costs and benefits are measured. This step follows directly from Defining Decision Context and Objectives (which identifies what decision is being made) and interacts closely with Scoping and Boundary Setting (which determines what counts as in-scope for each alternative once identified). Getting the alternative set right is foundational: a TCO analysis that omits a viable alternative, or that defines its baseline incorrectly, will produce a comparison that is internally consistent but answers the wrong question.

### Why the Baseline Matters

**Key Points**

- The baseline (also called the "do nothing," "status quo," or "counterfactual" option) represents what would happen if no new decision were made — continuing current operations, maintaining an existing asset, or persisting with the current process.
- Every other alternative's value is properly measured as its *incremental* difference from the baseline, not its cost in isolation — a new system that costs less in absolute terms than continuing the old one is a different finding than a new system that costs more but delivers proportionally greater benefit; both require the baseline as the point of comparison to be interpreted correctly.
- Omitting the baseline from a formal analysis (a common shortcut, particularly when the baseline seems obviously inferior) risks two failure modes: falsely assuming that some change is necessary at all when continuing as-is might still be defensible, and losing the ability to quantify how much better a proposed alternative actually is, rather than merely comparing candidate alternatives against each other in isolation.

```mermaid
flowchart TD
    A["Establish Baseline / Status Quo Option (svg_diagram)"] --> B[Identify Candidate Alternatives]
    B --> C[Screen for Feasibility]
    C --> D[Confirm Comparable Scope Across All Options]
    D --> E[Proceed to Cost Modeling]
```

### Defining the Baseline Correctly

**Key Points**

- A correctly defined baseline is not simply "the cost of doing nothing," but the realistic, forward-projected cost of continuing current operations, including any costs that would naturally increase over time even without a deliberate decision to change anything — rising maintenance cost as an aging asset approaches its wear-out phase (per Failure Rates and the Bathtub Curve), increasing risk of a forced, unplanned replacement due to approaching obsolescence (per Obsolescence Management), and any anticipated compliance or functional gaps that will emerge if no action is taken.
- A common analytical error is defining the baseline as a static extrapolation of current costs, when in fact the baseline option itself likely has cost dynamics of its own — the "status quo" is rarely truly static, particularly for an aging asset moving through the later stages of its life cycle.
- Where the baseline itself would eventually require replacement or intervention regardless of the current decision (e.g., the current system will hit end-of-support in three years regardless of what is decided today), that eventual, forced cost should be included in the baseline's projected cost stream rather than treated as though the baseline extends cost-free indefinitely.

### Identifying the Full Set of Candidate Alternatives

**Key Points**

- Alternatives should be identified broadly before being narrowed, since a TCO analysis can only compare the alternatives it is given — a well-executed cost model applied to an incomplete alternative set will still produce a comparison that omits the actual best option if that option was never identified for consideration.
- Common categories of alternatives worth explicitly considering, beyond the most obvious candidate options: build vs. buy variants (an in-house solution vs. one or more commercial options), partial solutions (upgrading or extending the current asset rather than full replacement, connecting to Refurbish, Remanufacture, and Life Extension Decisions), phased or incremental approaches (implementing a subset of functionality first), and hybrid approaches (combining elements of multiple options).
- Feasibility screening — eliminating alternatives that fail a hard constraint (budget ceiling, required timeline, mandatory regulatory compliance, organizational capability) — should happen before detailed cost modeling begins, to avoid spending analytical effort building comparable cost models for options that were never truly viable.

### Ensuring Comparability Across Alternatives

**Key Points**

- Once the alternative set is identified, each alternative must be evaluated using consistent scope, cost categories, discount rate, and study period — this is the direct application of the scoping consistency principle discussed under Scoping and Boundary Setting, and the granularity consistency principle discussed under Choosing Cost Categories and Model Granularity, to the newly identified set of options.
- Alternatives that differ substantially in the functionality, quality, or risk they deliver (not just in cost) should be flagged for the value-inclusive analysis discussed under Whole Life Value and Total Value of Ownership, since a pure cost comparison across functionally unequal alternatives can be misleading without an explicit accounting of what each option actually delivers.
- Where an alternative's cost or benefit estimate carries substantially more uncertainty than others (e.g., a custom in-house build with more schedule and cost risk than an established commercial product), this asymmetric uncertainty should be noted explicitly rather than presented as if all alternatives carry equivalent estimation confidence.

### Common Pitfalls in Alternative Identification

- **False binary framing**: presenting only two options (typically the status quo and one proposed alternative) when other feasible alternatives exist, artificially narrowing the decision before analysis even begins.
- **Straw-man baseline**: defining the status-quo baseline unrealistically unfavorably (e.g., assuming no further maintenance investment would ever be made in the current system) to make a proposed alternative look better by comparison, rather than projecting a realistic continuation of current practice.
- **Ignoring hybrid or phased options**: treating "replace everything now" and "change nothing" as the only two options, when a phased approach or partial upgrade might offer a more cost-effective middle path.
- **Premature elimination**: dismissing an alternative before it has been fairly cost-modeled, based on an initial impression rather than the completed analysis.

**Key Points**

- The straw-man baseline pitfall is particularly consequential because it can make almost any proposed alternative appear favorable by comparison — a rigorous analysis should apply the same standard of realistic cost projection to the baseline that it applies to every other alternative, including realistic future maintenance investment, obsolescence-driven forced costs, and any efficiency improvements the organization would reasonably make even under continued operation of the current system.

### Example: LGU Document Management System

Applying alternative identification and baseline definition to a document management system (DMS) decision for a local government unit:

- **Baseline definition**: rather than assuming the current DMS could continue indefinitely at today's cost level, the baseline is defined to include projected rising maintenance cost as the system's hardware approaches its wear-out phase, the anticipated cost of an eventual forced database engine upgrade due to approaching vendor end-of-support (per Obsolescence Management), and the ongoing cost of any workarounds staff currently use to compensate for the system's existing functional gaps.
- **Candidate alternatives**: beyond the two most obvious options (continue current system vs. procure a new commercial system), the LGU also identifies a custom in-house development option, a phased approach (upgrading only the database engine and core infrastructure while retaining the existing application layer), and a shared regional system option (if a neighboring LGU or a national government program offers a shareable platform) — broadening the alternative set before narrowing it through feasibility screening.
- **Feasibility screening**: the custom in-house option is screened against the LGU's available technical staffing capacity, and the shared regional system option is screened against data governance and integration requirements, before either is carried forward into detailed cost modeling.
- **Comparability check**: each surviving alternative (continue current system, procure new commercial system, phased upgrade) is scoped using the same system boundary, cost categories, discount rate, and five-year study period established under Scoping and Boundary Setting, ensuring the resulting comparison is not distorted by inconsistent treatment across options.
- **Uncertainty flagging**: the custom in-house option's cost estimate is flagged as carrying meaningfully higher schedule and cost uncertainty than the commercial procurement option, given the LGU's more limited experience with large custom software development, and this asymmetry is documented rather than presented as if all three alternatives carry equal estimation confidence.

### Practical Guidance

1. Always explicitly define and include a realistic, dynamically projected baseline/status-quo option, rather than omitting it or defining it as an unrealistically unfavorable straw man.
2. Identify the full range of feasible alternatives — including build vs. buy variants, phased approaches, and hybrid options — before narrowing through feasibility screening, to avoid missing a viable option that was never considered.
3. Apply feasibility screening (hard constraints: budget, timeline, regulatory, capability) before investing in detailed cost modeling, to focus analytical effort on genuinely viable alternatives.
4. Ensure every surviving alternative is modeled using consistent scope, cost categories, discount rate, and study period, consistent with the comparability principles established under Scoping and Boundary Setting.
5. Document any material asymmetry in estimation confidence across alternatives, rather than presenting cost figures with differing underlying uncertainty as if they were equally reliable.

**Next Steps**

- Defining Decision Context and Objectives
- Scoping and Boundary Setting
- Choosing Cost Categories and Model Granularity
- Obsolescence Management
- Whole Life Value and Total Value of Ownership
- Refurbish, Remanufacture, and Life Extension Decisions