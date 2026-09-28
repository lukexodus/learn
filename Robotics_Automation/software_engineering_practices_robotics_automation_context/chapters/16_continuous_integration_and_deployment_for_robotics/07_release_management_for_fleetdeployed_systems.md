## Release Management for Fleet-Deployed Systems


### Overview

Release management for fleet-deployed systems is the organizational and technical discipline of deciding what gets released, when, to which units, and under what governance — the layer that sits above the mechanics of OTA delivery, simulation gates, and rollback covered elsewhere in this curriculum. Where those topics address *how* an update is technically delivered and validated, release management addresses the coordination problem of *which* version goes to *which* subset of a fleet, how multiple concurrent release trains are tracked, how release decisions are governed and documented, and how a fleet's heterogeneous version state is managed over the operational lifetime of potentially hundreds or thousands of physically distributed units.

### Key Points

- Fleet-deployed systems typically require managing **multiple concurrent release trains** — a fleet is rarely on a single uniform version at any given time, particularly during staged rollouts, making "what version is deployed" a fleet-wide state management problem rather than a single answer.
- **Release cadence and versioning policy** (e.g., semantic versioning, release trains with defined support windows, long-term-support vs. bleeding-edge tracks) must be deliberately chosen and communicated, since fleet operators and downstream integrators depend on predictable, documented release behavior.
- **Release governance** — who has authority to approve a release for full fleet deployment, what documentation and sign-off is required, and how release decisions are audited — becomes organizationally significant at fleet scale, particularly for safety-relevant or regulated systems.
- A release management practice must account for **heterogeneous fleet configurations**: different hardware revisions, regional regulatory variants, or customer-specific configurations within the same fleet may require distinct release trains rather than a single monolithic release applying uniformly to every unit.

### Release Train Model

```mermaid
flowchart TB
    subgraph Trains["Concurrent Release Trains"]
        LTS["LTS Track
v2.2.x — long-term support,
stability-focused, infrequent updates"]
        STABLE["Stable Track
v2.4.x — current default
for new fleet units"]
        BETA["Beta/Early-Access Track
v2.5.x-beta — opt-in units,
faster iteration"]
    end
    Trains --> FLEET["Fleet Units"]
    FLEET --> U1["Units on LTS
(customer-critical deployments
requiring maximum stability)"]
    FLEET --> U2["Units on Stable
(majority of fleet)"]
    FLEET --> U3["Units on Beta
(internal test units,
opted-in customer pilots)"]
```

Maintaining distinct concurrent tracks allows different segments of a fleet to receive different update cadences based on their risk tolerance and operational requirements — a customer running a safety-critical or highly stable deployment may deliberately remain on an LTS track receiving only critical fixes, while internal test units or opted-in pilot customers on a beta track absorb newer features and faster iteration risk first.

### Release Train Characteristics

| Track | Update Frequency | Content | Typical Audience |
| --- | --- | --- | --- |
| LTS (Long-Term Support) | Infrequent; critical/security fixes only | Backported fixes onto an older, stability-proven base version | Customers prioritizing maximum stability; regulated deployments |
| Stable | Regular, moderate cadence | New features and fixes that have passed the full staged deployment pipeline | Majority of fleet; the default track for new deployments |
| Beta/Early-Access | Frequent, faster iteration | Newest features, higher inherent risk | Internal test fleet; opted-in pilot customers explicitly accepting higher risk |

[Inference] The specific number of concurrent tracks and their exact policies (how long an LTS version remains supported, what qualifies as a "critical fix" eligible for backporting) are organization-specific decisions that should be documented and communicated to fleet operators, since operators typically need to plan their own operations around predictable release behavior rather than being surprised by unannounced changes to release policy.

### Versioning Policy

**Example** — a semantic versioning policy adapted for a fleet-deployed robotic system, illustrating how version numbers themselves communicate release intent:

```yaml
# versioning_policy.yaml
scheme: semantic_versioning_adapted
format: "MAJOR.MINOR.PATCH[-track]"
rules:
  MAJOR:
    increment_when: "Breaking interface contract change (see coordinated
                      firmware/software regression testing), or a change
                      requiring fleet-wide coordinated action"
    example: "2.x.x -> 3.0.0"
  MINOR:
    increment_when: "New feature or capability, backward-compatible
                      interface contract"
    example: "2.3.x -> 2.4.0"
  PATCH:
    increment_when: "Bug fix, no interface or behavioral contract change"
    example: "2.4.0 -> 2.4.1"
  track_suffix:
    values: ["", "-beta", "-lts"]
    example: "2.5.0-beta, 2.2.8-lts"
```

Tying MAJOR version increments explicitly to interface contract changes connects release versioning policy directly to the interface contract versioning concept covered under coordinated firmware/software regression testing — a fleet operator or integrator can infer from the version number alone whether a release may require compatibility re-verification, without needing to consult separate documentation for every release.

### Release Governance and Approval

```mermaid
flowchart LR
    CANDIDATE["Release Candidate
(passed all simulation/HIL
gates and canary stage)"] --> REVIEW["Release Review
(engineering + safety +
product stakeholders)"]
    REVIEW --> DOC["Release Documentation:
changelog, known issues,
affected configurations,
rollback plan"]
    DOC --> APPROVAL{"Approval Authority
sign-off"}
    APPROVAL -- "Approved" --> PUBLISH["Publish to release train,
begin fleet rollout"]
    APPROVAL -- "Rejected/Deferred" --> HOLD["Hold for further
validation or revision"]
    PUBLISH --> AUDIT["Release recorded in
auditable release log"]
```

For safety-relevant or regulated fleet-deployed systems, release governance typically requires more than an engineering pass/fail gate: a defined review incorporating safety and product stakeholders, explicit release documentation (changelog, known issues, any configuration-specific caveats), and a formal approval authority whose sign-off is recorded in an auditable log — this is distinct from, and sits above, the automated simulation/HIL gates covered under simulation gates and staged deployment pipelines, which validate technical correctness but do not by themselves constitute organizational release approval.

**Example** — a release documentation record illustrating the information a governed release typically requires:

```yaml
# release_record_v2.4.0.yaml
version: "2.4.0"
release_track: stable
approved_by: "release_review_board_2026_09_20"
changelog:
  - "Improved obstacle avoidance response time in narrow corridors"
  - "Fixed telemetry reporting drift under sustained high CPU load
     (see compatibility_matrix.yaml COORD-2026-052 known issue)"
known_issues:
  - "Minor: battery percentage display may lag by up to 2% under
     rapid charge/discharge cycling — cosmetic only, tracked for 2.4.1"
affected_hardware_revisions: ["compute_module_rev_b", "compute_module_rev_c"]
excluded_configurations:
  - "Units with legacy sensor package (pre-rev-B) remain on LTS track
     pending sensor driver compatibility work"
rollback_plan: "Standard A/B rollback to v2.3.0 per OTA update procedure"
gate_evidence:
  sil_gate: "PASSED — see pipeline run #4821"
  hil_gate: "PASSED — see pipeline run #4823"
  canary_field_stage: "PASSED — 72hr monitoring, 3% fleet, no anomalies"
```

This record explicitly links the release decision back to the gate evidence produced by the staged deployment pipeline, while adding the organizational context (approval authority, known issues, excluded configurations) that the automated pipeline alone does not capture — together forming the complete auditable record of why a specific version was approved for a specific fleet segment.

### Managing Heterogeneous Fleet Configurations

```mermaid
flowchart TB
    RELEASE["Release v2.4.0"]
    RELEASE --> HWA["Hardware Rev A
fleet segment"]
    RELEASE --> HWB["Hardware Rev B
fleet segment"]
    RELEASE --> REGION1["Region 1
regulatory variant"]
    RELEASE --> REGION2["Region 2
regulatory variant
(different sensor
certification requirements)"]

    HWA --> EXCLUDE["Excluded: legacy
sensor incompatibility
(remains on LTS)"]
    REGION2 --> VARIANT["Region-specific build:
different regulatory
configuration flags"]
```

A fleet is rarely fully homogeneous: different hardware revisions may have been deployed over time, and units operating in different regulatory jurisdictions may require distinct configuration (or even distinct compiled variants) to comply with local requirements. Release management must track which release trains and specific builds apply to which configuration segments, rather than assuming a single release artifact is universally applicable — the excluded-configuration pattern shown in the release record example above (legacy sensor package units remaining on LTS) is a direct consequence of this heterogeneity.

| Heterogeneity Source | Release Management Implication |
| --- | --- |
| Hardware revisions | A release may need hardware-revision-specific builds or may need to explicitly exclude incompatible revisions from a given release train |
| Regional/regulatory variants | Distinct compiled variants or configuration flags per region; release approval may need per-region regulatory sign-off in addition to engineering approval |
| Customer-specific configurations | Enterprise/contractual customers may negotiate specific release cadences (e.g., contractually mandated LTS-only) distinct from the default fleet policy |
| Deployment environment | Units in more demanding or safety-critical environments may be deliberately held back from newer releases pending extended field validation elsewhere in the fleet |

### Release Notes and Communication

- **Changelog clarity and audience**: release notes intended for fleet operators (who need to know what changed operationally) differ from internal engineering changelogs (which may reference internal ticket numbers or implementation detail); mature release management typically maintains both.
- **Advance notice for breaking changes**: a MAJOR version release involving an interface contract change (per the versioning policy above) typically warrants advance communication to fleet operators or integrators, particularly where a coordinated update across multiple interdependent components is required.
- **Known issues transparency**: documenting known issues in the release record (as shown above) rather than only tracking them internally allows fleet operators to make informed decisions about whether a specific release is suitable for their specific operating context, particularly for known issues affecting specific configurations.

### Common Pitfalls

- **Treating the fleet as a single monolithic version state**: assuming "the fleet is on v2.4.0" when in reality different segments are on different tracks, versions, or hardware-specific variants leads to incorrect assumptions during incident response, support, and further release planning — accurate, granular fleet version tracking (as covered under OTA update strategies) is a prerequisite for sound release management decisions.
- **No defined approval authority or auditable record**: without a clearly designated approval authority and a documented, auditable release record, release decisions become difficult to trace after the fact — particularly problematic if a released version is later implicated in a field incident and the organization must reconstruct who approved it and on what basis.
- **Release cadence misaligned with fleet risk tolerance**: pushing frequent, feature-heavy releases to a fleet segment that has explicitly opted for LTS-level stability (or vice versa, being overly conservative with a fleet segment that has opted into faster iteration) undermines the purpose of maintaining distinct release trains in the first place.
- **Ignoring configuration heterogeneity until a release causes an incompatibility**: assuming a release artifact applies uniformly across all hardware revisions or regional variants without explicit compatibility tracking risks deploying an incompatible release to a segment it was never validated against — a failure mode the excluded-configuration practice above is specifically meant to prevent.
- **Governance overhead disproportionate to actual risk**: [Inference] applying the same heavyweight, multi-stakeholder release review process uniformly to every patch-level fix (including low-risk, narrowly-scoped bug fixes) as to a major feature release can create organizational friction that incentivizes bypassing the process under time pressure — tiering governance rigor to release risk level (similar in spirit to the SIL/ASIL-based coverage tiering covered under test coverage strategies for safety-relevant code) is a common mitigation, though the appropriate tiering scheme depends on the specific system's risk profile and regulatory context.

### Conclusion

Release management for fleet-deployed systems is the organizational discipline that determines what a fleet actually receives, when, and under whose authority — building on top of, but distinct from, the technical mechanisms of simulation gating, HIL validation, and OTA delivery covered elsewhere in this curriculum. Effective release management requires deliberately structured release trains suited to different fleet segments' risk tolerance, a versioning policy that communicates release intent (particularly around breaking interface changes), documented and auditable governance proportionate to release risk, and explicit tracking of fleet configuration heterogeneity — together ensuring that a fleet's evolving version landscape remains a managed, traceable state rather than an emergent and poorly understood one.

**Related Topics**

- Semantic versioning policy design for interface-contract-sensitive systems
- Release governance models and audit trail requirements for regulated fleets
- Fleet configuration management across hardware revisions and regional variants
- LTS/stable/beta release train design and support window policy
- Release note and changelog practices for operator versus engineering audiences
- Integration with staged deployment pipelines and OTA update mechanisms