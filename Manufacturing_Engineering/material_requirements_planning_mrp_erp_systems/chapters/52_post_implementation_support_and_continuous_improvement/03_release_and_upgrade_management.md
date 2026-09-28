## Release and Upgrade Management

### Overview

Release and upgrade management governs the planned introduction of vendor patches, new feature releases, and major version upgrades into the production ERP/MRP environment. Unlike the individual change management process covering discrete configuration changes, release management addresses the coordinated, often larger-scale delivery of bundled changes — and upgrade management specifically addresses major version transitions that can materially alter system behavior, data structures, or user experience.

### Relationship to Change Management

**Key Points**

- Release management operates as a specialized extension of the change management discipline (see Incident, Problem, and Change Management Using ITIL), applying the same risk assessment and CAB governance principles but at the scale of a bundled, multi-component release rather than a single discrete change
- A release typically packages multiple individual changes, patches, or enhancements that are tested, approved, and deployed together to reduce deployment frequency and coordination overhead compared to deploying each change independently
- Major upgrades warrant governance beyond standard release management due to their scope — often requiring dedicated project structure, extended testing, and executive sponsorship comparable to elements of the original implementation

### Release Types

#### Patch Releases

**Key Points**

- Vendor-delivered fixes for defects, security vulnerabilities, or minor issues, typically applied on a regular cadence (monthly or quarterly, depending on vendor release schedule and organizational risk tolerance)
- Lower individual risk per patch but cumulative risk if patches are deferred for extended periods, since accumulated technical debt increases the complexity and risk of eventual application
- Security patches often warrant expedited handling outside the standard release cadence, paralleling the emergency change process for critical vulnerabilities

#### Minor Feature Releases

- Vendor or internally developed incremental functionality additions, typically backward-compatible with existing configuration and data structures
- Requires functional review to determine adoption timing — not every available feature needs immediate deployment, and a deliberate evaluation process (weighing business value against testing and training effort) is appropriate
- May introduce optional new capabilities without disrupting existing processes, distinguishing them from changes that alter existing behavior

#### Major Version Upgrades

**Key Points**

- Substantial platform version changes that may involve underlying architecture changes, significant UI changes, deprecated feature removal, or data structure modifications
- Often vendor-mandated on a defined timeline (particularly for cloud/SaaS ERP platforms where the vendor controls the upgrade schedule) versus organization-elected on an internally determined timeline (more common for on-premises deployments)
- Carries implementation-project-scale risk and effort, frequently requiring re-validation of customizations, integrations, and even re-training for significantly changed user interfaces

### Release Management Process

1. **Release Planning and Scoping**: Vendor release notes and internal enhancement backlog reviewed to determine release content and target timeline
2. **Impact Assessment**: Evaluation of how release content affects existing configuration, customizations, integrations, and — critically for MRP — planning logic behavior
3. **Test Environment Deployment**: Release applied to a non-production test/staging environment mirroring production configuration
4. **Regression Testing**: Verification that existing functionality, particularly MRP calculation logic and critical business processes, continues to perform as expected post-release
5. **User Acceptance Testing (UAT)**: Business process owners and key users validate that release content behaves as intended against real business scenarios
6. **CAB Approval and Scheduling**: Formal change governance approval, with deployment scheduled to minimize business disruption (commonly avoiding period-end close windows, per first period end close support considerations extended to ongoing operations)
7. **Production Deployment**: Executed per a documented deployment runbook, structurally similar in discipline to the original cutover runbook though typically smaller in scope
8. **Post-Deployment Validation**: Confirmation that critical processes, particularly MRP regeneration, execute correctly in production following deployment
9. **Hypercare-Lite Monitoring**: A short, defined period of elevated monitoring post-release, scaled to release risk level rather than the full original hypercare intensity

```mermaid
flowchart TD
    A[Vendor Release Notes / Enhancement Backlog Review] --> B[Release Scoping]
    B --> C[Impact Assessment on Config, Customizations, Integrations]
    C --> D[Deploy to Test/Staging Environment]
    D --> E[Regression Testing incl. MRP Logic Validation]
    E --> F[User Acceptance Testing]
    F --> G{UAT Passed?}
    G -->|No| H[Remediate Issues]
    H --> D
    G -->|Yes| I[CAB Approval & Scheduling]
    I --> J[Production Deployment per Runbook]
    J --> K[Post-Deployment Validation]
    K --> L[Hypercare-Lite Monitoring Period]
    L --> M{Stable?}
    M -->|No| N[Invoke Rollback or Hotfix]
    M -->|Yes| O[Release Closed — Standard Operations Resume]
```

### MRP-Specific Regression Testing Priorities

**Key Points**

- **Planning Calculation Logic**: Lot sizing, lead time offsetting, safety stock calculation, and pegging logic verified against known-good test scenarios with predictable expected output, since subtle logic changes in vendor updates can silently alter planning behavior without an obvious functional symptom
- **Exception Message Generation**: Confirmation that exception message types, thresholds, and triggering conditions remain consistent, since a release-introduced change here can generate a false spike or suppression of legitimate exceptions
- **Integration and Interface Compatibility**: Particular attention to any interface (EDI, warehouse system, supplier portal) that depends on specific data formats or API versions that a release might alter
- **Customization and Extension Compatibility**: Any organization-specific customizations, user exits, or extensions re-validated against the new release, since vendor updates can break custom code that depended on prior internal structures or APIs

### Major Upgrade-Specific Considerations

#### Scope and Governance

**Key Points**

- Major upgrades typically warrant a dedicated governance structure paralleling the original implementation's steering committee, given the scale of testing, potential retraining, and business disruption risk involved
- Business case and timeline for elective (non-vendor-mandated) upgrades should weigh new capability value against upgrade effort and risk, similar to any major project investment decision
- Vendor-mandated upgrade timelines (common in SaaS/cloud ERP models) require proactive planning well in advance of the mandatory deadline, since compressed timelines increase risk and reduce testing thoroughness

#### Data and Customization Migration

- Data structure changes in major upgrades may require migration scripts or transformation logic, echoing the rigor applied to opening balances and inventory counts during original implementation, though typically at a smaller relative scale
- Custom reports, workflows, and integrations require systematic inventory and re-validation, since major upgrades are a common point at which unmaintained or undocumented customizations are discovered to have broken
- A customization audit prior to major upgrade planning — identifying what customizations exist, why, and whether they remain necessary — often reveals opportunities to retire obsolete customizations rather than migrate them forward unnecessarily

#### Training and Change Management for Major Upgrades

**Key Points**

- Significant UI or workflow changes introduced by a major upgrade may require targeted retraining, following the same delivery method principles established in training delivery methods and sandbox practice, scaled to the magnitude of change rather than defaulting to full retraining
- Job aids (see role mapping and job aids) require systematic review and update following any release that changes screen navigation, field labels, or process steps, since outdated job aids actively mislead users rather than merely failing to help
- Leadership communication regarding upgrade timing and expected impact, paralleling the leadership alignment and culture principles from original implementation, helps manage expectations for any temporary disruption during the upgrade window

### Release Cadence and Governance Calendar

| Release Type | Typical Cadence | Testing Rigor | Governance Level |
| --- | --- | --- | --- |
| Security patch | As released (expedited) | Focused regression on affected area | Expedited CAB / emergency change |
| Regular patch | Monthly/quarterly | Standard regression suite | Standard CAB review |
| Minor feature release | Vendor-dependent, often quarterly-semiannual | Functional + regression testing | Standard CAB review |
| Major version upgrade | Multi-year or vendor-mandated | Full regression + UAT + potential retraining | Dedicated governance structure |

### Common Release and Upgrade Pitfalls

**Key Points**

- **Deferred Patching Creating Compounding Risk**: Skipping or significantly delaying routine patches accumulates technical debt and increases the complexity and risk of eventual, unavoidable upgrade
- **Insufficient MRP Logic Regression Testing**: Focusing regression testing on UI and transactional functionality while under-testing planning calculation logic, allowing subtle MRP behavior changes to reach production undetected
- **Customization Inventory Gaps**: Undocumented or "forgotten" customizations discovered only when they break during a major upgrade, causing unplanned remediation effort late in the upgrade timeline
- **Underestimating Retraining Need**: Treating a major upgrade purely as a technical deployment while underestimating the organizational change management effort required for significant UI or workflow changes

**Example**

Ahead of a mandated major cloud ERP platform upgrade, a manufacturer's customization audit identifies fourteen custom reports and three workflow extensions, of which four reports are determined obsolete (superseded by new native reporting capability in the upgraded version) and retired rather than migrated. Regression testing on the remaining ten reports and three workflows, combined with dedicated MRP calculation logic validation against twenty benchmark planning scenarios, identifies one workflow extension incompatible with a deprecated API — remediated during the test phase rather than discovered in production, avoiding a post-upgrade incident of the kind problem management would otherwise need to investigate reactively.

**Conclusion**

Release and upgrade management extends change management discipline to the coordinated, larger-scale delivery of vendor patches, feature releases, and major version transitions. Its effectiveness depends on release-appropriate testing rigor — particularly MRP-specific planning logic regression testing, which is easily under-prioritized relative to more visible UI or transactional testing — and, for major upgrades, governance and change management effort scaled appropriately to their implementation-project-like scope.

**Next Steps**

- Incident, Problem, and Change Management Using ITIL
- Application Management Services and Support Tiers
- Continuous Improvement and Post-Implementation Audit Cycles
- Vendor Support Contract Management and SLA Negotiation
- Training Delivery Methods and Sandbox Practice