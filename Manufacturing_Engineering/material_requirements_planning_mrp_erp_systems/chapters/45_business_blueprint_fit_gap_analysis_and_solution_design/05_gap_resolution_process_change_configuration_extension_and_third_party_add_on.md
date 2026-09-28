## Gap Resolution: Process Change, Configuration, Extension, and Third Party Add On


### Definition and Purpose

Gap Resolution is the decision-making discipline applied once Fit-Gap Analysis has classified a requirement as unmet by standard ERP functionality. Rather than defaulting every gap to custom development, gap resolution formally evaluates a hierarchy of resolution options — process change, configuration, extension/custom development, and third-party add-on — selecting the option that satisfies the business requirement at the lowest total cost of ownership and implementation risk.

This discipline sits directly downstream of Fit-Gap Analysis and directly upstream of Solution Architecture Design and WRICEF scoping, and its outcomes populate the Solution/Design Reference column of the Requirements Traceability Matrix.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Fit-Gap Analysis] --> B{Gap Identified}
    B --> C[Gap Resolution Decision]
    C --> D[Requirements Traceability Matrix Update]
    D --> E[Solution Architecture Design]
    E --> F[WRICEF Build / Configuration / Add-On Procurement]
```

### The Resolution Hierarchy

Standard ERP implementation methodology applies resolution options in a preferred order, favoring options with lower long-term cost and upgrade risk before escalating to higher-cost, higher-risk options.

```mermaid
flowchart TD
    A[Gap Confirmed] --> B{Can business process change to fit standard?}
    B -->|Yes, acceptable to business| C[Process Change]
    B -->|No| D{Can standard configuration resolve it?}
    D -->|Yes| E[Configuration]
    D -->|No| F{Does a proven third-party add-on exist?}
    F -->|Yes| G[Third-Party Add-On]
    F -->|No| H[Custom Extension/Development]
```

[Inference] The strength of this preference ordering — particularly whether third-party add-on is evaluated before or after custom extension — varies by organizational policy, vendor ecosystem maturity, and industry; some methodologies place add-on evaluation earlier when mature marketplace solutions are known to exist for the gap's domain (e.g., tax calculation, EDI).

### Option 1: Process Change

Process change resolves a gap by adapting the business process itself to align with standard ERP functionality, rather than modifying the system.

**When Appropriate:**

- The current process reflects historical habit or legacy system limitation rather than a genuine business or regulatory necessity
- The standard ERP process achieves an equivalent or better business outcome through a different mechanism
- The cost/risk of customization clearly outweighs the cost of retraining and change management

**Evaluation Criteria:**

| Factor | Consideration |
| --- | --- |
| Regulatory constraint | Is the current process a interpretation of internal policy or an actual legal mandate? |
| Stakeholder impact | How many users and roles are affected by the change? |
| Change management cost | Training, communication, and adoption effort required |
| Competitive differentiation | Does the current process provide genuine competitive advantage, or is it undifferentiated back-office activity? |

**Key Points**

- Process change is the lowest-cost, lowest-risk resolution option in terms of system maintenance, but often carries the highest organizational change management cost.
- Requires strong executive sponsorship, since process owners frequently resist changing established practice even when the current process has no genuine business justification.

### Option 2: Configuration

Configuration resolves a gap using the ERP system's built-in customizing/settings framework, without writing new code. This is distinct from custom development in that it uses only vendor-supported, upgrade-safe parameter changes.

**Typical Configuration Mechanisms:**

- Customizing tables (business rules, tolerances, number ranges, approval thresholds)
- Workflow configuration (approval routing, notification triggers)
- Standard field/screen layout adjustments (hide/show/require fields via configuration, not code)
- User exits or Business Add-Ins (BAdIs) that are vendor-delivered and parameter-driven rather than custom-coded

**Key Points**

- Configuration should always be exhausted as an option before extension is considered, since configuration changes are generally upgrade-safe and require no incremental technical maintenance.
- A common failure mode is misclassifying a configuration-solvable gap as requiring development, due to consultant unfamiliarity with the full breadth of the module's configuration options — this is a primary reason experienced functional consultants materially reduce customization scope during Solution Design.

### Option 3: Extension (Custom Development)

Extension resolves a gap through custom-coded modification, typically scoped and tracked using the WRICEF framework (Workflows, Reports, Interfaces, Conversions, Enhancements, Forms).

**Extension Sub-Types:**

| WRICEF Category | Description |
| --- | --- |
| Workflow | Custom approval or notification logic beyond standard workflow configuration |
| Report | Custom output not achievable through standard or ad-hoc reporting tools |
| Interface | Custom code to exchange data with external systems |
| Conversion | Custom programs to migrate/transform legacy data |
| Enhancement | Custom logic inserted into standard program flow via enhancement points/exits |
| Form | Custom output documents (invoices, purchase orders) beyond standard layout tools |

**Extension Design Principles:**

- Use vendor-provided enhancement frameworks (exits, BAdIs, extension points) rather than direct modification of standard code objects, to preserve upgrade compatibility
- Maintain clear separation between standard and custom objects (typically via dedicated namespace/naming convention) to simplify future upgrade impact analysis
- Document technical specifications with explicit reference back to the originating Requirement ID for traceability

**Cost Consideration:**

$$\text{TCO}_{\text{extension}} = C_{\text{build}} + C_{\text{test}} + \sum_{i=1}^{n} C_{\text{regression\_test}_i} + \sum_{i=1}^{n} C_{\text{upgrade\_rework}_i}$$

Extensions carry recurring costs across every future regression test cycle and upgrade project, which is why extension is placed below process change and configuration in the resolution hierarchy despite often appearing to be the most direct path to satisfying a literal requirement statement.

### Option 4: Third-Party Add-On

Third-party add-on resolves a gap by licensing a pre-built, vendor-supported software product that integrates with the ERP core, rather than building custom functionality in-house.

**Common Add-On Domains:**

- Tax calculation and compliance (jurisdiction-specific tax engines)
- Advanced warehouse management or transportation management
- Electronic Data Interchange (EDI) and trading partner networks
- Advanced planning and scheduling (APS)
- Document management and electronic signature
- Industry-specific compliance (e.g., pharmaceutical serialization, financial services regulatory reporting)

**Evaluation Criteria for Add-On vs. Custom Build:**

| Factor | Favors Add-On | Favors Custom Extension |
| --- | --- | --- |
| Requirement is industry-standard/common | Yes | No |
| Vendor actively maintains compliance updates (e.g., tax rate changes) | Yes | N/A |
| Requirement is highly organization-specific | No | Yes |
| Integration complexity with core ERP | Low-Medium (mature connectors exist) | N/A |
| Long-term maintenance ownership preference | External vendor | Internal team |

**Key Points**

- Add-ons shift ongoing maintenance burden (e.g., tax rate updates, regulatory changes) to a specialized vendor, which is particularly valuable for high-change-frequency domains like tax compliance.
- Add-on selection introduces its own integration architecture requirement, typically evaluated as part of Solution Architecture Design's integration layer.
- Vendor viability, long-term support commitment, and upgrade compatibility with the ERP core should be assessed before selection, since add-on abandonment or incompatibility introduces its own project risk. [Inference] The relative weight given to vendor viability risk varies by organizational risk tolerance and the criticality of the process the add-on supports.

### Decision Documentation Template

Each gap resolution decision should be documented with a consistent structure to support later audit and the Architecture Decision Record referenced in Solution Architecture Design:

| Field | Content |
| --- | --- |
| Requirement ID | Cross-reference to Requirements Traceability Matrix |
| Gap Description | Summary of unmet functionality |
| Options Evaluated | Process change / Configuration / Extension / Add-on considered |
| Resolution Selected | Chosen option |
| Rationale | Why this option was selected over alternatives |
| Estimated Effort/Cost | Build, test, and ongoing maintenance estimate |
| Owner | Accountable functional/technical lead |

### Example Resolution Comparison

| Req ID | Gap | Process Change Feasible? | Config Feasible? | Add-On Available? | Resolution |
| --- | --- | --- | --- | --- | --- |
| FIN-0033 | Local statutory compliance report format | No (legal requirement) | No | No | Custom Extension (Report) |
| SD-0018 | Credit hold trigger at 90% of limit | No (risk policy) | Partial | No | Configuration + Enhancement |
| TAX-0007 | Multi-jurisdiction sales tax calculation | No | No | Yes | Third-Party Tax Engine |
| PROC-0012 | Manual paper-based approval routing | Yes | N/A | N/A | Process Change to standard workflow |

### Common Pitfalls

- Defaulting to custom extension without formally evaluating process change or configuration alternatives, inflating both build cost and future upgrade burden
- Selecting a third-party add-on without adequately assessing integration architecture impact, resulting in unplanned interface development cost
- Approving process change decisions without adequate change management investment, leading to poor adoption and shadow-process workarounds post-go-live
- Failing to document rejected alternatives and rationale, leaving the project unable to defend customization decisions during later cost reviews or audits

**Next Steps**

- WRICEF Object Classification and Estimation
- Solution Architecture Design
- Total Cost of Ownership (TCO) Analysis for Customization Decisions
- Change Management and Stakeholder Alignment
- Vendor Evaluation for Third-Party Add-On Selection
- Requirements Traceability Matrix