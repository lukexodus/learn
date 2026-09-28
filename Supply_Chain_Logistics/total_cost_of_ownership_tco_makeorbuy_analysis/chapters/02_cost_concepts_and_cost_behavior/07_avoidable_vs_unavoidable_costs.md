## Avoidable vs Unavoidable Costs

### Overview

Avoidable and unavoidable cost classification refines the relevance framework (Item "Relevant vs Irrelevant Costs") specifically for decisions involving the discontinuation, replacement, or downsizing of an existing system, product line, or department. While the general relevance test asks whether a cost differs across options, avoidability asks a more specific question: if this option, system, or activity ceases to exist, does this cost actually disappear?

### Definitions

**Avoidable Cost**: A cost that will be eliminated if a particular course of action — typically discontinuing, replacing, or downsizing an existing activity — is taken. Avoidable costs are relevant to the decision because they represent a genuine reduction in total organizational spend.

**Unavoidable Cost**: A cost that will continue to be incurred regardless of whether the activity, system, or option under review is discontinued, typically because the cost supports other activities or is contractually fixed independent of this specific decision.

### The Avoidability Test

$$\text{Cost is Avoidable} \iff \text{Cost ceases to exist if the activity/option is discontinued}$$

This test must be applied carefully: a cost's *label* or accounting classification (e.g., "departmental overhead") does not determine avoidability — only whether the actual underlying expenditure would stop.

### Distinguishing Avoidable from Unavoidable Costs

| Cost | Avoidable? | Reasoning |
| --- | --- | --- |
| Dedicated software license for the system being discontinued | Yes | Ceases entirely once the system is retired and the license is cancelled |
| Salary of staff dedicated solely to the discontinued system, to be laid off | Yes | Ceases if those specific positions are eliminated |
| Salary of staff dedicated solely to the discontinued system, to be reassigned | Partially/No | Salary continues since employment continues elsewhere in the organization; only the specific task cost is avoided, not the salary itself |
| Shared server cost allocated proportionally, but server also hosts other systems | No | Underlying server cost persists regardless of this system's discontinuation; only allocation changes, not actual spend |
| Facility lease allocated to this department, but shared with others | No | Lease payment continues regardless; discontinuing this activity does not reduce actual facility cost |
| Contractually committed vendor fee with no early termination clause | No | Payment obligation continues even after the activity using it stops |
| Contractually committed vendor fee with a termination clause allowing exit | Yes, net of penalty | Cost is avoided net of any termination penalty, which itself becomes a relevant one-time cost |

### Relationship to Fully-Loaded vs. Incremental Cost

This distinction directly parallels the fully-loaded vs. incremental treatment of indirect costs (Item "Direct vs Indirect Costs"): a fully-loaded allocation of shared costs often appears in accounting reports as if it were avoidable "per unit," when in fact the underlying total cost is unavoidable and unaffected by any single activity's discontinuation. Applying the avoidability test correctly prevents overstating savings from discontinuation decisions.

**Common overstatement pattern**: A department is allocated $50,000/year of shared IT overhead based on headcount. If the department is eliminated, management may assume $50,000/year is saved — but if the underlying IT infrastructure and staff remain in place to serve other departments, the *actual* avoidable amount may be far smaller (e.g., only the marginal reduction in support ticket volume), with the remaining $50,000 simply being reallocated across the remaining departments' cost reports rather than genuinely eliminated.

### Application to Make-or-Buy and System Retirement Decisions

When evaluating whether to retire an in-house system in favor of an external vendor solution, avoidability analysis should be applied systematically to every cost category associated with the system being retired:

1. **List every cost currently attributed to the system** (licenses, dedicated hardware, dedicated staff time, allocated overhead)
2. **Apply the avoidability test to each line item** — would this specific expenditure actually stop, or would it continue in another form?
3. **Net avoidable costs against any costs newly incurred by the replacement option** (e.g., new vendor fees, migration costs, termination penalties)
4. **Exclude unavoidable allocated overhead** from the calculated savings, since it persists regardless of the decision

### Illustrative Diagram: Avoidability Assessment Flow (svg_diagram)

```mermaid
flowchart TD
    A[Cost currently attributed to system under review] --> B{Does the underlying expenditure actually stop if the system is discontinued?}
    B -->|Yes, fully| C[Avoidable Cost: Include as savings]
    B -->|No: shared resource continues regardless| D[Unavoidable Cost: Exclude from savings]
    B -->|Partially: e.g., staff reassigned, salary continues| E[Partially Avoidable: Only task-specific cost is saved]
    C --> F[Net Against New Costs of Replacement Option]
    E --> F
    D --> G[Exclude Entirely from Discontinuation Savings Estimate]
    F --> H[True Net Savings from Discontinuation]
```

**Example**

An organization is deciding whether to retire a legacy in-house records system in favor of a commercial document management platform. The legacy system's annual cost report shows $180,000, broken down as:

- $60,000 — dedicated server hardware lease (system-specific, will be terminated) → **Avoidable**
- $50,000 — two developers dedicated full-time to the legacy system, both to be reassigned to other active projects rather than laid off → **Unavoidable** (salary cost continues; only the specific maintenance task is eliminated)
- $40,000 — allocated share of the shared data center's cooling and power, based on server count → **Unavoidable** (data center continues operating for other systems; discontinuing this one system does not proportionally reduce the data center's actual cost)
- $30,000 — dedicated third-party support contract with no other systems covered → **Avoidable**

The naive assumption that all $180,000 is saved by retiring the system overstates the true benefit. The correctly avoidable amount is $90,000 ($60,000 + $30,000), which is the figure that should be compared against the new commercial platform's costs — not the full $180,000 shown on the legacy system's cost report.

**Key Points**

- A cost is avoidable only if the actual underlying expenditure stops when the activity or system is discontinued — not merely reallocated in accounting reports
- Shared or allocated overhead is typically unavoidable at the level of a single activity's discontinuation, even though it appears as a per-unit cost in departmental reports
- Reassigning staff rather than eliminating positions typically makes salary cost unavoidable, while the specific task cost is what is actually avoided
- Overstating avoidable savings by including unavoidable allocated overhead is a common and material error in system retirement and make-or-buy analysis

**Related Topics**

- Relevant vs Irrelevant Costs
- Direct vs Indirect Costs
- Overhead Allocation Methods in Shared Infrastructure Environments
- Contract Termination and Exit Cost Modeling
- System Retirement and Decommissioning Cost Planning
- Headcount Reallocation Cost Analysis in Restructuring Decisions