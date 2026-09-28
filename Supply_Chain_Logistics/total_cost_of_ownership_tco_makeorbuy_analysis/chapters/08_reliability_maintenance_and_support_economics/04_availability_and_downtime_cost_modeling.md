## Availability and Downtime Cost Modeling

### Overview

Availability and downtime cost modeling translates the reliability and maintainability metrics introduced under Mean Time Between Failures and Mean Time to Repair — and the broader RAM fundamentals framework — into a monetary figure: the expected cost of a system being unavailable. Where MTBF and MTTR quantify *how often* and *how long* failures occur, downtime cost modeling answers the economically decisive question of *what that unavailability is worth in lost value*, which is the input needed to justify investment in improved reliability or maintainability, to set defensible service-level agreement (SLA) targets, and to complete the downtime/opportunity cost category in a life cycle cost or TCO model.

### From Availability to Expected Downtime

Starting from the inherent availability formula introduced under MTBF and MTTR:

$$A_i = \frac{MTBF}{MTBF + MTTR}$$

Expected annual downtime hours follow directly:

$$\text{Expected Annual Downtime} = (1 - A_i) \times \text{Total Annual Hours}$$

Or, using the frequency/duration decomposition:

$$\text{Expected Annual Downtime} = \left(\frac{\text{Annual Operating Hours}}{MTBF}\right) \times MTTR$$

**Key Points**

- Which availability figure to use matters: inherent availability (corrective maintenance only) will understate real-world downtime relative to operational availability (which includes preventive maintenance and logistics delays), so the choice of availability definition should match the purpose of the cost estimate — a conservative downtime cost estimate should use operational availability.
- Common availability targets translate to specific downtime allowances: 99.9% ("three nines") availability permits roughly 8.76 hours of downtime per year; 99.99% ("four nines") permits roughly 52.6 minutes per year; 99% permits roughly 3.65 days per year — small differences in the availability percentage correspond to very large differences in absolute downtime at high availability levels, a nonlinearity that should be kept in mind when setting or negotiating SLA targets.

### The Downtime Cost Model

Once expected downtime is estimated, it must be monetized. The general structure:

$$\text{Downtime Cost} = \text{Expected Downtime Hours} \times \text{Cost per Hour of Downtime}$$

The cost-per-hour figure is typically the more analytically demanding component to estimate, and is usually built up from several sub-components rather than a single number:

```mermaid
flowchart TD
    A["Cost per Hour of Downtime (svg_diagram)"] --> B[Lost Productivity: Idle Staff Time]
    A --> C[Lost Revenue or Service Value]
    A --> D[Recovery/Remediation Cost]
    A --> E[Reputational/Compliance Cost]
    A --> F[SLA Penalty or Credit Obligation]
```

- **Lost productivity**: the cost of staff unable to perform their normal duties during the outage, typically estimated as the number of affected staff multiplied by their fully loaded labor cost per hour.
- **Lost revenue or service value**: for revenue-generating systems, the direct value of transactions or services not completed during the outage; for public-sector or non-revenue systems, this is better framed as lost service value or delayed service delivery.
- **Recovery/remediation cost**: the labor and resource cost of the recovery effort itself (technician time, emergency vendor support, data recovery), which is a cost of the outage separate from the value lost during it.
- **Reputational or compliance cost**: harder to quantify precisely, but real — repeated or prolonged outages can carry longer-term reputational costs or, in regulated contexts, compliance penalties.
- **SLA penalty or credit obligation**: where a contractual SLA specifies financial penalties or service credits for downtime beyond an agreed threshold, this is a direct, calculable cost component.

**Key Points**

- Not every downtime cost model needs every sub-component — the appropriate components depend on the system's context (public-facing revenue system vs. internal back-office tool vs. public-sector citizen service), and including sub-components that don't meaningfully apply adds false precision without adding accuracy.
- Lost productivity and lost revenue/service value are usually the dominant components for most systems and should be estimated first; reputational cost is the hardest to quantify and is often treated qualitatively rather than forced into the monetary total.
- Downtime cost is rarely linear with duration in practice — a very short outage (seconds to minutes) may have negligible cost if it is unnoticed or easily absorbed, while a prolonged outage can have costs that escalate faster than linearly (e.g., cascading effects, compounding backlogs, reputational thresholds crossed) — a linear cost-per-hour model is a simplifying approximation that should be flagged as such when outage durations vary widely.

### Downtime Cost by System Criticality Tier

Organizations commonly classify systems into criticality tiers, each with a different appropriate downtime cost model and corresponding availability investment level:

| Tier | Example | Downtime Cost Emphasis | Typical Availability Target |
| --- | --- | --- | --- |
| Mission-critical | Public safety dispatch, financial transaction processing | Direct harm, severe service failure, high SLA penalties | 99.99%+ |
| Business-critical | Core service delivery systems, primary databases | Significant productivity loss, service delay | 99.9% |
| Business-important | Internal tools, secondary systems | Moderate productivity loss | 99% - 99.5% |
| Non-critical | Archival systems, low-use internal tools | Minimal, easily absorbed | Best-effort |

**Key Points**

- Higher availability targets require disproportionately greater investment (in redundancy, faster MTTR capability, or higher-reliability components) as the target approaches 100%, since each additional "nine" of availability typically requires eliminating an increasingly narrow and difficult-to-address category of remaining failure modes.
- Matching the criticality tier to an appropriate (not excessive) availability target and downtime cost model avoids both under-investment in genuinely critical systems and over-investment in systems where the cost of near-perfect availability exceeds the value of the downtime it prevents.

### Using Downtime Cost to Justify Reliability/Maintainability Investment

**Key Points**

- The value of an availability-improving investment (better hardware, faster repair capability, redundant components) can be evaluated by comparing its cost against the reduction in expected downtime cost it produces — an application of the same cost-per-year-of-remaining-benefit logic used in optimal replacement timing and repair vs. replace analysis.
- Because the relationship between MTBF/MTTR improvements and downtime cost reduction is often nonlinear (particularly near high availability targets), this comparison should be calculated explicitly for the specific investment under consideration, rather than assumed to scale linearly with the size of the MTBF or MTTR improvement.
- SLA penalty structures, where they exist, provide one of the more direct and defensible inputs to this comparison, since they represent an explicit, contractually defined cost of downtime beyond a threshold — but they should be treated as a floor on downtime cost, not the full cost, since actual service or productivity losses can exceed contractual penalty amounts.

### Example: LGU Document Management System

Applying availability and downtime cost modeling to a document management system (DMS) serving a local government unit:

- **Availability estimate**: using MTBF and MTTR figures for the underlying server infrastructure (as estimated under Mean Time Between Failures and Mean Time to Repair), the LGU's IT office calculates expected annual downtime hours.
- **Downtime cost components**: lost productivity is estimated from the number of records officers and front-desk staff unable to process citizen requests during an outage, multiplied by their loaded labor cost; lost service value is estimated qualitatively as delayed citizen service (harder to monetize precisely in a public-sector context, and often noted rather than forced into a dollar figure); recovery cost is estimated from expected technician and vendor support time per incident.
- **Criticality tier assignment**: the DMS might be classified as business-critical (not mission-critical, since a delay in document processing, while costly, does not constitute the kind of direct public-safety harm associated with mission-critical systems) — assigning it a corresponding availability target of roughly 99.9% rather than the more costly 99.99%+ target appropriate to mission-critical systems.
- **Investment justification**: if achieving the 99.9% target requires an investment in redundant hardware or a faster-response support contract, the expected reduction in downtime cost (calculated from the improved MTBF/MTTR feeding into the availability and downtime cost formulas above) provides the basis for comparing that investment's cost against its benefit, informing whether the LGU should approve the expenditure.

### Practical Guidance

1. Choose the availability definition (inherent, achieved, or operational) that matches the purpose of the downtime cost estimate, using operational availability for conservative, real-world-representative figures.
2. Build the cost-per-hour-of-downtime figure from explicit sub-components (productivity loss, service/revenue value, recovery cost, SLA penalties) rather than a single estimated number, and include only the sub-components genuinely relevant to the system's context.
3. Assign systems to a criticality tier with a correspondingly appropriate availability target, avoiding both under-investment in critical systems and over-investment in non-critical ones.
4. Recognize that downtime cost is often nonlinear with outage duration and that near-100% availability targets require disproportionate investment — model these nonlinearities explicitly rather than assuming linear scaling.
5. Use the resulting downtime cost figures to evaluate specific reliability or maintainability investments on a cost-benefit basis, consistent with the broader life cycle cost and replacement-timing frameworks used elsewhere in TCO analysis.

**Next Steps**

- Mean Time Between Failures and Mean Time to Repair
- Reliability, Availability, and Maintainability Fundamentals
- Service-Level Agreements and Availability-Based Penalty Structures
- Preventive vs. Corrective Maintenance Cost Modeling
- Redundancy and High-Availability Architecture Cost Trade-offs
- Optimal Replacement Timing