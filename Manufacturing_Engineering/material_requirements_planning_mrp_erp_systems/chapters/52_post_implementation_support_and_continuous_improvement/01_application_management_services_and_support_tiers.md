## Application Management Services and Support Tiers


### Overview

Application Management Services (AMS) is the ongoing operational function responsible for maintaining, supporting, and incrementally improving a production ERP/MRP system after implementation and business-as-usual transition are complete. Support tiers structure how incoming issues and requests are triaged and routed within this function, ensuring that specialist effort is reserved for genuinely specialist problems while routine issues are resolved quickly and cost-effectively.

### AMS Positioning in the System Lifecycle

**Key Points**

- AMS represents the long-term, steady-state successor to the project team and hypercare structures — where hypercare (see hypercare support model) is temporary and elevated, AMS is permanent, budgeted, and calibrated to sustainable operating cost
- Encompasses not only reactive issue resolution but proactive system health monitoring, minor enhancement delivery, periodic patching/upgrades, and ongoing configuration governance
- May be delivered through an internal team, an outsourced AMS provider, a hybrid model, or the original implementation partner under an ongoing support contract — the tiering model applies regardless of delivery model
- Directly inherits the knowledge base, documentation, and issue patterns established during the transition to business as usual support, rather than starting support operations from a blank slate

### Support Tier Structure

#### Tier 0: Self-Service

**Key Points**

- User-accessible resources requiring no support staff interaction: job aids (see role mapping and job aids), knowledge base articles, FAQs, and in-application contextual help
- Resolves the highest-frequency, lowest-complexity issues (navigation questions, "how do I" procedural questions) at near-zero marginal cost
- Effectiveness depends heavily on the discoverability and currency of self-service content — stale or hard-to-find job aids push volume unnecessarily into Tier 1

#### Tier 1: Help Desk / Service Desk

- First point of live contact for reported issues; handles ticket intake, basic troubleshooting against documented known issues, and password/access-type requests
- Resolves issues with clear, documented resolution steps (often sourced from the AMS knowledge base) without requiring system configuration knowledge
- Primary responsibility includes accurate initial triage — correctly classifying severity and routing issues beyond Tier 1 capability to the appropriate Tier 2 specialist, mirroring the issue-type classification discipline established during hypercare (data, configuration, training, process, technical)

#### Tier 2: Functional/Technical Specialists

**Key Points**

- Functional specialists with deep knowledge of specific modules (e.g., an MRP/planning specialist, a procurement specialist, a finance specialist) who diagnose and resolve issues requiring configuration knowledge or cross-module understanding
- Technical specialists handle interface issues, batch job failures, performance problems, and other issues requiring system administration or development skill
- Distinguishes genuine defects requiring a fix from user error or training gaps requiring redirection to training/job aid resources rather than a system change
- Typically the tier responsible for executing approved minor configuration changes within defined change control boundaries

#### Tier 3: Vendor/Development Escalation

- Reserved for issues requiring core software defect resolution (vendor patches), complex custom development, or architectural-level changes beyond the internal team's configuration authority
- Engages the ERP vendor's support organization (via formal support contract/ticketing) or an internal/contracted development team for custom code issues
- Typically the smallest issue volume by tier but often the longest resolution time and highest cost per issue, making accurate lower-tier triage (avoiding unnecessary Tier 3 escalation) a key efficiency driver

### Tiering Structure Diagram

```mermaid
flowchart TD
    A[User Issue or Request] --> B{Resolvable via Self-Service?}
    B -->|Yes| C[Tier 0: Job Aid / Knowledge Base]
    B -->|No| D[Tier 1: Help Desk Intake & Triage]
    D --> E{Resolvable with Documented Steps?}
    E -->|Yes| F[Tier 1 Resolution]
    E -->|No| G{Issue Type}
    G -->|Functional/Config| H[Tier 2: Functional Specialist]
    G -->|Technical/Interface| I[Tier 2: Technical Specialist]
    H --> J{Requires Vendor Fix or<br/>Complex Development?}
    I --> J
    J -->|Yes| K[Tier 3: Vendor/Development Escalation]
    J -->|No| L[Tier 2 Resolution]
    K --> M[Vendor Patch or Custom Fix Delivered]
    M --> N[Validated and Closed]
    L --> N
    F --> N
```

### MRP-Specific Support Considerations

**Key Points**

- Planning/MRP issues are disproportionately prone to Tier 1 misrouting because symptoms (unexpected exception messages, planned order anomalies) can originate from data, configuration, or genuine supply/demand conditions that are not actually system issues at all — Tier 1 staff without planning domain training frequently misclassify these
- A dedicated MRP/planning functional specialist at Tier 2, distinct from general "ERP functional support," is a common and often necessary structural choice given the diagnostic complexity of planning logic (lot sizing rules, lead time interactions, pegging logic)
- Master data quality issues (see the ongoing data governance function established during BAU transition) often present as planning symptoms but require routing to data stewardship rather than technical support, another common source of Tier 1 misclassification

### Service Level Agreements (SLAs) by Tier and Severity

| Severity | Tier 1 Response Target | Tier 2 Resolution Target | Tier 3 Resolution Target |
| --- | --- | --- | --- |
| Critical (production down) | 15–30 minutes | 4 hours | Vendor-contract-dependent, often 24 hours |
| High | 2 hours | 1 business day | 3–5 business days |
| Medium | 4 hours | 3 business days | 2 weeks |
| Low | 1 business day | Next release/enhancement cycle | Roadmap-dependent |

**Key Points**

- SLA targets should be calibrated against actual organizational risk tolerance and business criticality, not adopted as generic industry defaults without validation
- MRP-critical severity classification requires the same domain-aware judgment established during hypercare — an issue affecting a single low-volume item differs materially in urgency from one affecting a critical-path, high-volume component

### AMS Governance and Continuous Improvement Loop

**Key Points**

- Recurring issue pattern analysis (extending the pattern review discipline from issue triage and stabilization into steady-state operations) identifies candidates for permanent fixes, configuration improvements, or additional job aids
- Minor enhancement requests are batched and prioritized through a defined governance cadence rather than implemented ad hoc, preserving system stability and change control discipline
- Periodic health metrics review (ticket volume trends, SLA compliance, recurring issue categories) feeds into the same steering/governance structure established during BAU transition, sustaining the metrics-driven discipline built during implementation

### Common AMS and Tiering Pitfalls

**Key Points**

- **Understaffed Tier 2 Specialist Roles**: Generic Tier 1-to-Tier 3 escalation without adequate Tier 2 functional depth causes either excessive vendor escalation cost or extended unresolved issue duration
- **Stale Tier 0 Content**: Self-service resources not maintained in sync with configuration or process changes, silently increasing Tier 1 volume for issues that should be self-resolvable
- **SLA Targets Set Without Business Validation**: Generic SLA templates adopted without confirming they match actual operational risk tolerance, resulting in either excessive support cost or insufficient responsiveness for genuinely critical processes
- **No Feedback Loop from AMS to Governance**: Recurring issues identified at the support tier level never reaching the governance body responsible for systemic fixes, perpetuating avoidable ticket volume indefinitely

**Example**

An organization's Tier 1 help desk initially routes all "unexpected MRP exception message" tickets to general technical support (Tier 2), most of which are ultimately redirected to a specific planning specialist once technical support determines no system defect exists. After analyzing three months of misrouted tickets, AMS governance establishes a dedicated MRP/planning intake category at Tier 1 with a short diagnostic checklist co-developed with the planning specialist, reducing average resolution time for these tickets from 3.2 days to 0.8 days by eliminating the unnecessary intermediate routing step.

**Conclusion**

Application Management Services and its support tier structure provide the sustainable, cost-calibrated operating model that succeeds hypercare and project-based support. Effective tiering depends on accurate issue classification at first contact, adequate specialist depth at Tier 2 (particularly for MRP/planning domain issues prone to misclassification), and a governance feedback loop that converts recurring support patterns into systemic, permanent improvements.

**Next Steps**

- Transition to Business as Usual Support
- Issue Triage and Stabilization
- Change Control and Configuration Governance Post-Go-Live
- Continuous Improvement and Post-Implementation Audit Cycles
- Vendor Support Contract Management and SLA Negotiation