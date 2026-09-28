## Build vs Buy vs Configure for Software

### Overview

Build vs Buy vs Configure is a decision framework used in software and IT strategy to determine how an organization should acquire a capability: writing custom code (**Build**), purchasing an off-the-shelf or SaaS product (**Buy**), or adapting an existing platform through parameterization, low-code tooling, and workflow settings without touching source code (**Configure**). The framework extends the traditional binary make-or-buy decision by recognizing that most modern enterprise platforms (ERPs, CRMs, low-code platforms) occupy a middle ground where extensive configuration can approximate custom functionality without the cost profile of a full build.

### The Three Options Defined

**Build**

Developing the software capability in-house (or via contracted developers) using source code that the organization owns or controls. This includes custom applications, proprietary algorithms, or bespoke integrations.

- Full control over functionality, roadmap, and architecture
- Requires in-house or contracted engineering capacity
- Carries the full lifecycle cost: design, development, testing, deployment, and long-term maintenance
- Intellectual property typically resides with the organization

**Buy**

Acquiring a pre-built commercial product — packaged software, SaaS subscription, or COTS (Commercial Off-The-Shelf) — that meets the requirement with little to no source-level modification.

- Vendor owns the codebase and the product roadmap
- Lower upfront engineering effort; faster time-to-value
- Introduces vendor dependency, licensing costs, and possible feature gaps
- Total Cost of Ownership (TCO) shifts toward licensing, subscription, and integration costs rather than development labor

**Configure**

Using a platform's built-in extensibility — settings, business rules engines, workflow designers, low-code/no-code modules, or scripting layers exposed by the vendor — to tailor a bought or licensed product to specific needs.

- Sits between Build and Buy on the customization-versus-cost spectrum
- Often reversible and upgrade-safe if done within vendor-supported extension points
- Risk of "configuration debt" if pushed beyond the platform's intended flexibility, leading to fragile, hard-to-maintain setups that behave like unsupported custom code

```mermaid
flowchart LR
    A["Requirement Identified"] --> B{"Does a market
product exist?"}
    B -- No --> C["Build custom software"]
    B -- Yes --> D{"Can vendor
configuration meet
80%+ of requirements?"}
    D -- Yes --> E["Configure the platform"]
    D -- No --> F{"Is the gap strategic
or differentiating?"}
    F -- Yes --> G["Build extension
or hybrid solution"]
    F -- No --> H["Buy as-is /
accept feature gap"]
```

### Decision Criteria

| Criterion | Favors Build | Favors Buy | Favors Configure |
| --- | --- | --- | --- |
| Strategic differentiation | High — core competitive advantage | Low — commodity function | Medium |
| Time to deploy | Long (months–years) | Short (weeks–months) | Short–medium |
| Internal engineering capacity | Available and skilled | Limited | Limited to moderate |
| Total Cost of Ownership horizon | Amortized over long life | Predictable recurring cost | Moderate, platform-dependent |
| Regulatory/compliance uniqueness | High | Low (unless certified vendor exists) | Medium |
| Integration complexity | Fully controllable | Constrained by vendor APIs | Constrained by platform extension model |
| Upgrade/maintenance risk | Borne entirely internally | Borne by vendor | Shared — depends on configuration depth |

### TCO Implications by Option

Total Cost of Ownership (TCO) is the sum of direct and indirect costs of acquiring, deploying, operating, and retiring a solution over its useful life. Each path redistributes this cost differently:

- **Build TCO** is dominated by capitalized development labor, ongoing maintenance engineering, infrastructure hosting, security patching, and the cost of institutional knowledge retention (key-person risk). [Inference] Organizations frequently underestimate build TCO by omitting long-term maintenance, which studies commonly place at 60–80% of total lifecycle cost, though this ratio varies by domain and codebase quality.
- **Buy TCO** shifts spend to recurring license/subscription fees, implementation/consulting fees, data migration, integration middleware, and vendor lock-in switching costs. Buy TCO is generally more predictable but escalates with per-seat or per-transaction pricing models at scale.
- **Configure TCO** blends both: lower initial licensing than heavy customization, but "configuration debt" accumulates as business rules, workflows, and custom fields multiply, raising the cost of platform upgrades and requiring platform-specific expertise (e.g., certified administrators) that itself carries a labor market cost.

$$TCO_{option} = C_{acquisition} + \sum_{t=1}^{n} \frac{C_{operate,t} + C_{maintain,t} + C_{support,t}}{(1+r)^t} + C_{exit}$$

Where $C_{exit}$ captures data migration, contract termination, or decommissioning costs — a term frequently omitted in Buy comparisons but material when evaluating vendor lock-in.

### Configuration Debt: A Configure-Specific Risk

Configuration debt occurs when a configured platform accumulates so many custom rules, scripts, and workflow branches that it becomes functionally equivalent to unmanaged custom code, but without the engineering discipline (version control, code review, automated testing) typically applied to Build projects.

- Symptoms: undocumented business rules, configuration only one employee understands, failures during vendor platform upgrades
- Mitigation: treat configuration-as-code where possible (source-controlled scripts, sandbox-to-production promotion pipelines, documented rule ownership)

### Worked Example: CRM Capability Decision

A mid-size company needs a customer relationship management capability with a non-standard commission-calculation workflow.

1. **Build option**: Custom CRM. Estimated $450,000 development + $120,000/year maintenance. Full control over the commission engine.
2. **Buy option**: Salesforce or HubSpot subscription at $80/user/month (50 users = $48,000/year), but the commission logic is not natively supported and would require a third-party AppExchange add-on (~$15,000/year) plus custom API integration.
3. **Configure option**: Salesforce base license ($48,000/year) plus configuring the built-in Flow Builder and formula fields to approximate the commission logic, avoiding the third-party add-on. Estimated implementation cost: $25,000 one-time, with $10,000/year in administrator time for rule upkeep.

**Key Points**

- Build offers the most control but the highest and least predictable long-run TCO.
- Buy minimizes engineering effort but may force process compromise to match vendor capability.
- Configure often delivers the best short-to-medium-term TCO for capabilities that are important but not core differentiators, provided configuration stays within vendor-supported extension boundaries.
- [Unverified] The specific cost figures above are illustrative estimates for demonstrating the framework, not benchmarked industry figures.

### Weighted Scoring Model (Practical Tool)

A simple multi-criteria decision matrix can formalize the choice:

$$Score_{option} = \sum_{i=1}^{n} w_i \cdot s_{i,option}$$

Where $w_i$ is the weight assigned to criterion $i$ (e.g., strategic fit, TCO, time-to-market, risk) and $s_{i,option}$ is the option's score (e.g., 1–5) on that criterion. Organizations typically weight strategic differentiation and TCO most heavily, then compare normalized totals across Build, Buy, and Configure.

### Governance and Decision Process

```mermaid
flowchart TD
    A["Define business requirement
and success criteria"] --> B["Market scan: does a
vendor solution exist?"]
    B --> C["Score against weighted
criteria matrix"]
    C --> D["Estimate TCO for each
viable option"]
    D --> E["Assess strategic
differentiation value"]
    E --> F["Recommend option to
architecture/governance board"]
    F --> G["Document decision rationale
and revisit trigger conditions"]
```

A well-governed process documents not just the chosen path but the **revisit trigger conditions** — e.g., "revisit Buy-vs-Build if user count exceeds 500" or "revisit Configure-vs-Build if configuration change requests exceed 10/month" — since the optimal choice can shift as scale or requirements evolve.

**Next Steps**

- Total Cost of Ownership (TCO) Modeling for Software Assets
- Vendor Lock-In Risk Assessment
- Configuration Debt and Technical Debt Management
- SaaS Licensing Models and Cost Structures
- Low-Code/No-Code Platform Evaluation Criteria
- Build-vs-Buy Decision Matrices and Weighted Scoring Techniques
- Exit Cost and Data Portability Planning