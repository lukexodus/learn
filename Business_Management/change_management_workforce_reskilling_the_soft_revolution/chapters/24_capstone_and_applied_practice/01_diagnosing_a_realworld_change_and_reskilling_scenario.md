## Diagnosing a Real-World Change and Reskilling Scenario


### Purpose of the Capstone Diagnostic Exercise

This capstone item synthesizes the frameworks, sector adaptations, and professional-practice content covered throughout the curriculum into a single applied diagnostic methodology. Where earlier chapter items treated individual frameworks (ADKAR, Appreciative Inquiry, Positive Deviance) and sector contexts (public sector, retail, technology, nonprofit) largely in isolation, real-world change and reskilling scenarios rarely present as a clean match to a single framework or sector pattern. The capstone skill being built here is **diagnostic triage**: correctly reading an ambiguous, multi-factor real-world situation to select which frameworks apply, in what sequence, and with what adaptations.

**Key Points**

- Diagnostic triage is a distinct skill from framework knowledge — a practitioner can know ADKAR, Positive Deviance, and sector-specific adaptation patterns individually and still misapply them if the initial diagnostic read of the situation is wrong.
- Real-world scenarios typically present multiple simultaneous signals (a stalled ADKAR stage, a sector-specific structural constraint, an unaddressed stakeholder class) rather than a single clean symptom, requiring a structured multi-pass diagnostic process rather than pattern-matching to the first recognized symptom.
- This item works through a complete worked scenario end-to-end, using the diagnostic framework as the organizing structure, to demonstrate integration of prior curriculum content rather than introducing new frameworks.

### A Structured Diagnostic Sequence

```mermaid
flowchart TD
    A[Observed Symptom] --> B[Pass 1: Stakeholder and Sector Mapping]
    B --> C[Pass 2: ADKAR Barrier-Point Diagnosis]
    C --> D[Pass 3: Structural vs. Behavioral Root Cause]
    D --> E{Root Cause Type?}
    E -->|Behavioral/Adoption| F[Select Framework: ADKAR remediation, Positive Deviance discovery]
    E -->|Structural/Resource| G[Select Intervention: Resourcing, process redesign, sponsorship escalation]
    E -->|Cultural/Identity| H[Select Framework: Appreciative Inquiry reframe]
    F --> I[Design Intervention]
    G --> I
    H --> I
    I --> J[Define Measurement Plan]
    J --> K[Pilot and Iterate]
```

**Pass 1 — Stakeholder and sector mapping**: before diagnosing *why* a change is stalled, map who the relevant stakeholder classes are and what sector-specific structural constraints apply. This pass draws directly on the sector-specific stakeholder frameworks covered under Public Sector and Government Change Management, Nonprofit and Mission-Driven Organization Change, Retail and Frontline Workforce Reskilling, and Technology Sector Talent Transformation — since the same surface symptom (e.g., "low adoption") implies different diagnostic priorities depending on whether the workforce is unionized civil servants, mission-driven case workers, hourly frontline staff, or highly mobile technical specialists.

**Pass 2 — ADKAR barrier-point diagnosis**: for the population experiencing stalled adoption, determine which specific ADKAR element (Awareness, Desire, Knowledge, Ability, Reinforcement) is the actual barrier point, using the diagnostic principle detailed under Prosci Certification and the ADKAR Practitioner Path — since a population that is Aware and Desirous but lacking Ability requires a fundamentally different intervention than one that is fully capable but under-Reinforced.

**Pass 3 — Structural versus behavioral versus cultural root-cause classification**: determine whether the identified barrier point is caused by an individual/behavioral factor (addressable via training or coaching), a structural/resourcing factor (addressable via process redesign, budget, or sponsorship escalation — not further training), or a cultural/identity factor (addressable via reframing approaches like Appreciative Inquiry rather than procedural fixes). This classification pass is the step most often skipped in practice, and its omission is the most common source of misapplied intervention — for example, applying additional Knowledge-stage training to a population whose actual barrier is structural (e.g., the system itself does not support a required workflow step, as in the permitting-clerk example under Public Sector and Government Change Management).

### Worked Scenario: Integrated Diagnostic Walkthrough

**Presenting situation**: A mid-size organization has rolled out a new case-management and outcome-reporting system across its service-delivery staff, driven by a major funder's grant condition (directly matching the funder-driven change pattern documented under Nonprofit and Mission-Driven Organization Change). Three months post-launch, data shows staff are completing minimum-required data entry but the underlying case-management practice appears unchanged, and a senior, long-tenured case worker has just resigned citing frustration with "box-checking that doesn't help clients."

**Pass 1 (Stakeholder/sector mapping)**: This is a nonprofit/mission-driven context with a funder-imposed change origin. The relevant stakeholder classes are: the funder (external, compliance-focused), the board (adopted the requirement as a funding condition), program leadership (sponsors of internal rollout), case workers (front-line implementers, values-motivated per the mission-identity dynamic), and clients (ultimate beneficiaries, indirect stakeholders). The resigning senior case worker signals a mission-fidelity concern specifically — a documented sensitive leading indicator in this sector, per the measurement guidance under Nonprofit and Mission-Driven Organization Change.

**Pass 2 (ADKAR barrier-point diagnosis)**: The observed pattern — completing required data entry (Knowledge and Ability are present; staff can operate the system) but not changing underlying practice — indicates the barrier is not Knowledge or Ability. It is most consistent with a **Desire** barrier: staff are capable of using the system but not motivated to let it actually change their practice, because they do not yet see it as serving the mission rather than serving external compliance.

**Pass 3 (Root-cause classification)**: This is a **cultural/identity factor**, not a behavioral skill gap and not a pure structural/resourcing gap. Applying additional system training (a Knowledge/Ability intervention) would misdiagnose the situation and fail to address the actual barrier, since the resigning case worker's stated objection ("box-checking that doesn't help clients") is explicitly a mission-alignment objection, not a competency complaint.

**Intervention selection**: This root-cause profile calls for the **compliance-only-adoption remediation and Positive-Deviance-informed approach** documented under Nonprofit and Mission-Driven Organization Change — specifically, identifying case workers (if any exist) who have found genuine programmatic value in the new system's data fields, and using peer-led demonstration of that value rather than repeating compliance-framed messaging or additional procedural training. This is paired with **transparent acknowledgment** where the system's design genuinely does not serve mission value in some respects, rather than overstating mission relevance to manufacture buy-in — directly following the ethical-communication guidance in that same section, since the resignation suggests prior messaging may have overstated mission alignment in a way staff found incredible.

### Distinguishing Correct from Incorrect Diagnostic Reads

| Diagnostic Signal | Incorrect Read | Correct Read (via 3-pass method) |
| --- | --- | --- |
| Staff complete required data entry but practice unchanged | "They need more training on the system" (Knowledge/Ability assumption) | Desire-stage barrier; likely cultural/identity root cause given sector context |
| Senior staff resignation citing "box-checking" | Isolated HR/retention issue, unrelated to the system rollout | Leading indicator of mission-fidelity breach; directly tied to the change initiative |
| Funder-imposed change origin | Treated identically to an internally-generated strategic change | Requires explicit bridging between external requirement and internal mission-legible rationale, or honest acknowledgment where no such bridge genuinely exists |

This table illustrates the central capstone lesson: **the same surface data (completed-but-shallow system adoption) supports multiple plausible interventions, and only the structured multi-pass diagnostic process reliably distinguishes which one is correct** — a single-framework practitioner reaching immediately for their most familiar tool (additional training, generic change communication, a resistance-management script) risks selecting a plausible-sounding but incorrect intervention.

### Applying the Diagnostic Method Across Sector Contexts

The same three-pass structure generalizes across the sector variations covered in this curriculum, with Pass 1's sector-mapping step determining which specific structural constraints and stakeholder dynamics feed into Pass 2 and Pass 3:

- In a **public sector** scenario, Pass 1 would surface political-cycle and civil-service-tenure constraints; a Desire-stage barrier diagnosed in Pass 2 might trace to a structural root cause in Pass 3 (e.g., civil-service protections removing the adapt-or-exit pressure that implicitly reinforces desire elsewhere), pointing toward participatory design and labor-consultation-based intervention rather than standard change communication.
- In a **retail/frontline** scenario, Pass 1 would surface the store-manager translation-layer dependency and shift-based delivery constraints; an Ability-stage barrier diagnosed in Pass 2 would point toward on-shift peer coaching and microlearning redesign rather than assuming a Knowledge-stage classroom-training fix would resolve it.
- In a **technology-sector** scenario, Pass 1 would surface the skeptical-experienced-practitioner segment and high-mobility retention risk; a Desire-stage barrier traced to identity-linked skill investment in Pass 3 would point toward reframing the change as skill elevation (per the ADKAR adaptation guidance under Technology Sector Talent Transformation) rather than a generic mandate-and-train approach.

### Building Diagnostic Judgment: Practice Recommendations

1. **Resist first-symptom pattern-matching**: the most common capstone-level error is selecting an intervention based on surface symptom resemblance to a previously-studied example, rather than running the full three-pass diagnostic sequence for the specific situation at hand.
2. **Treat stakeholder resignation, complaint, or informal resistance language as diagnostic data, not just an HR event**: as illustrated in the worked scenario, the specific language used in resistance or departure ("box-checking that doesn't help clients") often directly indicates which ADKAR stage and root-cause category is actually in play, and should be weighted as primary diagnostic evidence rather than dismissed as an isolated incident.
3. **Explicitly separate structural fixes from behavioral fixes before designing an intervention**: given how frequently additional training is defaulted to as a response regardless of root cause, deliberately ask "would more training actually change this, or does the underlying system/process/incentive need to change instead?" as a discrete checkpoint before finalizing intervention design.
4. **Pressure-test the intervention against the sector-specific adaptation guidance** relevant to the scenario, rather than applying a generic framework version, since (as demonstrated in the worked scenario) the correct intervention design depends materially on sector-specific dynamics identified in Pass 1.

**Related Topics**

- Prosci Certification and the ADKAR Practitioner Path (barrier-point diagnostic methodology)
- Strength-Based and Positive Deviance Approaches to Change (intervention design for cultural/identity root causes)
- Nonprofit and Mission-Driven Organization Change (funder-driven change pattern and compliance-only adoption)
- Public Sector and Government Change Management, Retail and Frontline Workforce Reskilling, Technology Sector Talent Transformation (sector-specific Pass 1 mapping references)
- Designing a Comprehensive Reskilling Roadmap (capstone follow-on: moving from diagnosis to full program design)
- Measurement and evaluation framework design across sector contexts