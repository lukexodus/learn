## Technical Debt Management in Long-Lived Systems


### Overview

Technical debt is the accumulated cost of design or implementation shortcuts taken to meet near-term goals, which increases the future cost of change if left unaddressed. In long-lived robotics and automation systems — platforms fielded for a decade or more, with hardware revisions, software updates, and personnel turnover spanning that period — technical debt management is a governance discipline, not merely an engineering hygiene practice, since unmanaged debt directly threatens maintainability, safety re-certification cost, and the system's ability to absorb future requirements.

### The Technical Debt Metaphor and Its Limits

The metaphor, originally articulated by Ward Cunningham, frames shortcuts as a loan: it can be productive if deliberately taken and repaid on a plan, but destructive if accumulated unconsciously with compounding "interest" (the extra effort required to work around it). **[Inference]** In safety-critical robotics specifically, the interest on debt is not purely economic — undocumented shortcuts in safety-relevant code paths can silently invalidate assumptions in the safety case, making the debt's true cost partly unmeasurable until an incident or audit surfaces it.

### Debt Quadrant (Fowler's Taxonomy)

```mermaid
flowchart TD
    A[Technical Debt] --> B[Deliberate]
    A --> C[Inadvertent]
    B --> D[Prudent: known shortcut, planned repayment]
    B --> E[Reckless: known shortcut, no plan]
    C --> F[Prudent: hindsight reveals a better design existed]
    C --> G[Reckless: lack of design discipline caused it]
```

**Key Points:**

- **Deliberate/Prudent** debt — e.g., "we ship with a hardcoded sensor calibration for the pilot deployment; the config-driven version is planned for release 2.0" — is the most manageable category, since it is explicitly tracked and scheduled.
- **Deliberate/Reckless** debt — knowingly cutting corners under schedule pressure without a repayment plan — is a governance failure as much as an engineering one.
- **Inadvertent** debt often emerges from evolving requirements outpacing the original architecture's assumptions (e.g., an architecture designed for a single robot arm strained by a later multi-arm coordination requirement).

### Sources of Technical Debt in Robotics Systems

| Source Category | Example |
| --- | --- |
| Architectural | Tightly coupled perception/planning modules preventing independent sensor upgrades |
| Code-level | Duplicated control logic across firmware variants instead of a shared, parameterized implementation |
| Test debt | Missing regression tests for edge-case sensor failure modes |
| Documentation debt | Interface Control Documents not updated after an interface change |
| Toolchain/dependency debt | Pinned to an end-of-life ROS distribution or unsupported compiler version |
| Hardware-software coupling debt | Firmware assumptions tied to a specific, now-obsolete sensor part number |
| Safety case debt | Hazard analysis not updated to reflect design changes made since the last safety review |

### Measuring and Tracking Debt

**Key Points:**

- **Static analysis metrics**: cyclomatic complexity, code duplication percentage, dependency coupling metrics can serve as leading indicators, though they are proxies rather than direct debt measures.
- **Debt registers**: an explicit, tracked list of known debt items, each with an estimated remediation cost, risk rating, and — critically for long-lived systems — a **staleness/decay indicator** showing how much the debt's risk has grown since it was logged.
- **Traceability-based debt**: debt items that break requirement-to-design-to-test traceability are particularly important to track in certified systems, since they directly threaten audit readiness.

```json
{
  "debt_id": "TD-0091",
  "category": "architectural",
  "description": "Perception and planning modules share a global mutable state object, preventing independent unit testing",
  "quadrant": "deliberate_prudent",
  "introduced_release": "v1.2.0",
  "estimated_remediation_effort_days": 12,
  "risk_rating": "medium",
  "safety_relevant": false,
  "last_reviewed": "2026-07-01",
  "decision": "Scheduled for v2.5.0 architecture refactor"
}
```

### Debt Management Lifecycle

```mermaid
flowchart TD
    A[Debt Identified] --> B[Logged in Debt Register]
    B --> C[Risk & Cost Assessed]
    C --> D{Safety-Relevant?}
    D -->|Yes| E[Escalate to Safety Review]
    D -->|No| F[Prioritize in Backlog]
    E --> G{Immediate Mitigation Required?}
    G -->|Yes| H[Expedited Remediation]
    G -->|No| F
    F --> I[Scheduled Remediation Sprint]
    I --> J[Verify Remediation]
    J --> K[Close Debt Item]
```

### Repayment Strategies

- **Boy Scout Rule**: incremental cleanup performed opportunistically whenever a developer touches a module, spreading remediation cost across normal feature work.
- **Dedicated remediation sprints**: periodic, explicitly scheduled capacity allocated solely to debt paydown, useful when debt has accumulated to a level that opportunistic cleanup cannot address.
- **Strangler pattern**: incrementally replacing a legacy, debt-laden subsystem behind a stable interface, allowing the old and new implementations to coexist during migration — particularly relevant for long-lived robotics platforms where full-system rewrites are prohibitively risky.
- **Triggered remediation**: tying debt paydown to specific triggers, such as a mandatory refactor whenever a debt item is found to affect a safety-relevant code path, regardless of backlog priority.

```mermaid
flowchart LR
    A[Legacy Module with Debt] -->|wrapped by| B[Stable Interface]
    B --> C[New Implementation]
    B --> D[Legacy Implementation]
    C -->|incrementally replaces| D
    D -->|eventually removed| E[Legacy Fully Retired]
```

### Debt Management in the Context of Long-Lived Certified Systems

**Key Points:**

- **Re-certification cost amplification**: in certified systems, technical debt that touches safety-relevant code multiplies remediation cost, since any change requires a change-impact analysis and potentially a delta-certification submission — this makes proactive debt paydown economically favorable to deferred, forced remediation.
- **Dependency end-of-life risk**: long-lived systems face a distinct debt category where a pinned dependency (OS, middleware, compiler) reaches vendor end-of-life, creating a forced migration debt that grows regardless of the development team's own practices.
- **Institutional knowledge decay**: as original developers leave, undocumented debt (especially "why was it built this way" rationale) becomes progressively more expensive to address, since the context for safe remediation is lost — reinforcing the importance of Architecture Decision Records and debt register documentation as durable artifacts.

### Governance Integration

Debt management should not operate as an informal, engineering-only backlog; in mature programs it is integrated into the same governance structures used for configuration management and design review:

- Debt register reviewed periodically by the same Change Control Board that governs other configuration items
- Debt items affecting safety-relevant interfaces routed through the same independent safety review process used for design changes
- Debt remediation planning included in long-term roadmap and re-certification planning cycles, not treated as discretionary "nice to have" work

### Common Pitfalls

- **Invisible debt**: shortcuts taken without any register entry, meaning the debt exists only in individual memory and disappears (in trackability, not in risk) when that person leaves the team.
- **Debt register as a graveyard**: logging debt items but never revisiting or re-prioritizing them, so the register becomes an unread archive rather than an active governance input.
- **Treating all debt equally**: applying the same remediation urgency to a cosmetic code-style issue and a safety-relevant traceability gap, when the latter warrants materially different governance treatment.
- **Debt introduced by tooling upgrades**: assuming a toolchain or dependency upgrade is debt-neutral, when in fact it can introduce new debt (deprecated API usage, changed default behaviors) that must itself be tracked.
- **No decay modeling**: treating a debt item's risk rating as static from when it was logged, when in a long-lived system the same debt item's risk may grow substantially over years due to changing surrounding context (e.g., a sensor part number becoming obsolete, increasing the risk of the hardware-coupling debt referencing it).

### SVG: Debt Risk Growth Over System Lifetime (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.axis { stroke: #33475b; stroke-width: 1.5; }
.line1 { stroke: #b23b3b; stroke-width: 2; fill: none; }
.line2 { stroke: #33475b; stroke-width: 2; fill: none; stroke-dasharray: 5,3; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Debt Risk Growth Over System Lifetime (svg_diagram)</text>
<line x1="60" y1="220" x2="670" y2="220" class="axis" />
<line x1="60" y1="220" x2="60" y2="40" class="axis" />
<text x="300" y="245" class="lbl">Time (years fielded)</text>
<text x="15" y="130" class="lbl" transform="rotate(-90,15,130)">Risk</text>
<path d="M60,210 C200,200 350,150 500,90 C560,65 620,50 670,45" class="line1" />
<text x="500" y="80" class="lbl">Unmanaged debt (risk compounds)</text>
<path d="M60,210 C200,205 350,195 500,190 C560,188 620,185 670,182" class="line2" />
<text x="480" y="205" class="lbl">Managed debt (scheduled paydown)</text>
</svg>

**Next Steps:**

- Static analysis and code quality metrics as leading debt indicators
- Strangler pattern migrations for legacy robotics subsystems
- Debt register integration with Change Control Board processes
- Dependency end-of-life planning for long-lived embedded/robotics platforms
- Linking debt remediation to delta-certification planning cycles