## The Diamond Model Applied to OT Intrusions

### Overview

The Diamond Model of Intrusion Analysis is an analytical framework, originally developed by Sergio Caltagirone, Andrew Pendergast, and Christopher Betz, for structuring the analysis of a cyber intrusion event around four core, interconnected features: the **Adversary**, the **Infrastructure** they use, the **Capability** they employ, and the **Victim** they target. When applied to Operational Technology (OT) and Industrial Control System (ICS) intrusions, the model provides a structured way to organize threat intelligence about a specific event or campaign, complementing the sequential, stage-based perspective offered by frameworks such as the ICS Cyber Kill Chain and the technique-level granularity offered by MITRE ATT&CK for ICS.

### The Four Core Features

**Key Points**

- **Adversary**: the threat actor or group responsible for the intrusion, along with their assessed motivation, sophistication level, and organizational affiliation (nation-state, criminal group, hacktivist collective, or insider) — in ICS case studies, this corresponds to actors such as Sandworm Team (associated with the 2015 Ukraine attack, Industroyer/CrashOverride, and Industroyer2) or the actor cluster tracked as Dragonfly/Energetic Bear (associated with Havex).
- **Infrastructure**: the physical and logical resources the adversary uses to conduct and manage the intrusion — command-and-control (C2) servers, compromised intermediary systems used to stage or relay traffic, domains, and IP addresses. In the Havex case, this includes the compromised software distribution infrastructure of the targeted ICS vendors used to host trojanized installers, as well as the dynamic DNS-based C2 domains the malware communicated with.
- **Capability**: the tools, techniques, and malware the adversary employs to achieve their objective — this is the feature most directly informed by the technical malware analysis covered in ICS case studies: the OPC-scanning module in Havex, the native IEC 60870-5-101/104, IEC 61850, and OPC DA protocol modules in Industroyer/CrashOverride, or the zero-day-exploiting RAT implant in Triton/Trisis.
- **Victim**: the targeted organization, sector, individual system, or specific piece of equipment — in ICS contexts, this feature often requires granularity beyond "the organization," extending down to the specific facility, the specific vendor equipment model (such as the Triconex Tricon 3008 processor in the Triton/Trisis case), or the specific substation targeted (as reflected in Industroyer2's hardcoded, target-specific configuration values).

### The Diamond Model Diagram

```mermaid
flowchart TD
    A[Adversary<br/>e.g. Sandworm Team,<br/>Dragonfly/Energetic Bear] -->|develops/directs| C[Capability<br/>e.g. malware, exploits,<br/>protocol modules]
    A -->|uses| I[Infrastructure<br/>e.g. C2 servers,<br/>compromised vendor<br/>distribution channels]
    C -->|deployed against| V[Victim<br/>e.g. facility, sector,<br/>specific equipment model]
    I -->|used to reach| V
    A -.->|Social-political axis:<br/>motivation, relationship to victim| V
    C -.->|Technical axis:<br/>capability enables use of infrastructure| I
```

### Meta-Features: Extending the Core Model for OT Context

**Key Points**

Beyond the four core vertices, the Diamond Model incorporates several meta-features that add analytical depth particularly relevant to OT intrusion analysis:

- **Phase**: situates the specific event being analyzed within a broader progression of activity — in OT analysis, this pairs naturally with the ICS Cyber Kill Chain's two-stage structure, allowing an analyst to tag a given diamond (a single event) as belonging to Stage 1 (network intrusion) or Stage 2 (ICS-specific capability development and execution).
- **Result**: documents the actual outcome of the specific event analyzed — critically relevant in OT case studies where the *intended* capability and the *achieved* result frequently diverge, as in the Triton/Trisis case, where the intended result (safety-system disablement enabling a subsequent hazardous condition) differed from the actual result (an unintended safe shutdown caused by implementation flaws), or the Industroyer2 case, where the intended result (a power outage) was never achieved due to successful detection and disruption.
- **Direction**: describes the flow of the interaction between features (e.g., victim-to-infrastructure, infrastructure-to-adversary), useful for OT analysis when tracing how an initial IT-layer compromise's infrastructure connects onward toward eventual OT-layer capability deployment.
- **Methodology**: classifies the general type of intrusion technique used (e.g., spear-phishing, supply chain compromise, watering-hole attack) — directly mapping to the varied initial access methodologies documented across ICS case studies, from BlackEnergy3's macro-laden spear-phishing documents to Havex's supply-chain-distributed trojanized installers.
- **Resources**: captures what the adversary needed to possess or acquire beyond the technical capability itself — in ICS contexts, this often includes highly specific domain knowledge or physical equipment access, such as the identical or similar Triconex test system the Triton/Trisis attackers are assessed to have likely acquired to develop and validate their malware before deployment.

### Applying the Model to a Documented Case: Industroyer2

To illustrate the model's application, the April 2022 Industroyer2 event can be structured across the four core features:

| Feature | Industroyer2 Case Detail |
| --- | --- |
| Adversary | Sandworm Team (Russian military-intelligence-linked) |
| Capability | Industroyer2 malware (IEC 60870-5-104 protocol module, hardcoded to target substation), paired with CaddyWiper and Linux/Solaris wiper tools |
| Infrastructure | Compromised internal network hosts within the victim's IT/OT environment used to stage and schedule the attack (scheduled tasks created April 8, 2022) |
| Victim | A specific Ukrainian regional electricity provider serving approximately two million people, with malware hardcoded to a specific targeted substation's configuration |
| Phase (meta-feature) | Stage 2 of the ICS Cyber Kill Chain — ICS-specific capability had been developed, tested (compiled March 23, 2022), and staged for delivery |
| Result (meta-feature) | Attack detected and disrupted by CERT-UA, ESET, and Microsoft before the scheduled execution; no confirmed power outage achieved |

### Linking Multiple Diamonds: Activity Threads and Campaigns

**Key Points**

- A single Diamond Model "diamond" represents one discrete intrusion event; when an analyst has multiple related events involving overlapping features (the same adversary, shared infrastructure, or reused capability), these individual diamonds can be linked together into an **activity thread**, revealing a broader campaign pattern over time.
- This linking capability is directly illustrated by the documented relationship between the 2015 Ukraine grid attack (BlackEnergy3), the 2016 Kyiv attack (Industroyer/CrashOverride), and the 2022 attempted attack (Industroyer2): each event can be modeled as a separate diamond, but the shared Adversary vertex (Sandworm Team across all three) and evolving-but-related Capability vertex (a demonstrated progression from manual SCADA manipulation, to modular native-protocol malware, to a narrower target-specific variant of that same malware) reveal a single, multi-year activity thread rather than three unrelated incidents.
- Similarly, the shared Capability characteristics between Industroyer (2016) and Industroyer2 (2022) — including documented code similarities in the IEC-104 communication module — provide the analytical basis for linking these as related diamonds within the same broader adversary activity thread, supporting the attribution assessment that connects the two events.
- This activity-thread perspective is particularly valuable in OT threat intelligence because ICS-specific capability development represents a significant adversary investment (as discussed in the ICS Cyber Kill Chain's Stage 2); observing a reused or evolved capability across multiple diamonds provides stronger evidentiary grounding for both attribution and predictive threat modeling than any single incident considered in isolation.

### Activity Thread Diagram: Sandworm-Attributed Grid Attacks

```mermaid
flowchart LR
    subgraph D1["Diamond 1: 2015 Ukraine Attack"]
        A1[Adversary: Sandworm Team] --- C1[Capability: BlackEnergy3,<br/>manual SCADA manipulation]
        C1 --- V1[Victim: Ukrainian<br/>regional oblenergos]
    end
    subgraph D2["Diamond 2: 2016 Kyiv Attack"]
        A2[Adversary: Sandworm Team] --- C2[Capability: Industroyer/<br/>CrashOverride, modular<br/>native protocol]
        C2 --- V2[Victim: Kyiv<br/>transmission substation]
    end
    subgraph D3["Diamond 3: 2022 Attempted Attack"]
        A3[Adversary: Sandworm Team] --- C3[Capability: Industroyer2,<br/>narrowed IEC-104 variant]
        C3 --- V3[Victim: Ukrainian regional<br/>electricity provider]
    end
    D1 -->|Shared adversary,<br/>evolving capability| D2
    D2 -->|Shared adversary,<br/>code-similar capability| D3
```

### Value of the Model for OT-Specific Threat Intelligence

**Key Points**

- **Structuring incomplete information**: OT intrusion investigations frequently have gaps in one or more of the four core features (attribution may be uncertain, full capability details may not be recoverable, infrastructure may be incompletely mapped) — the model's explicit four-part structure helps analysts clearly identify which features are well-supported by evidence and which remain assessed with lower confidence, rather than presenting a uniformly confident narrative.
- **Supporting the social-political and technical analytical axes**: the model is often described as having a technical axis (Infrastructure–Capability, describing how the attack was carried out) and a social-political axis (Adversary–Victim, describing who was involved and why) — this dual-axis view is particularly useful in OT contexts, where the Adversary–Victim relationship often carries clear geopolitical significance (as in the multiple Sandworm-attributed attacks against Ukrainian infrastructure amid ongoing conflict) distinct from the purely technical question of how the intrusion was executed.
- **Complementing rather than replacing other frameworks**: the Diamond Model does not describe the sequential stages of an attack (a role filled by the ICS Cyber Kill Chain) nor catalog specific technique-level behaviors (a role filled by MITRE ATT&CK for ICS); instead, it provides a complementary structural lens for organizing what is known about a specific event or linked set of events, and is frequently used alongside these other frameworks rather than as a substitute for either.
- **Informing predictive and proactive defense**: by establishing activity threads that link an adversary's demonstrated capability evolution across multiple diamonds (as in the Sandworm/Industroyer lineage), defenders and threat intelligence analysts can better anticipate the characteristics of a future capability from the same adversary, informed by the specific pattern of technical evolution observed across the linked events.

### Implications for OT Defense and Threat Intelligence Practice

**Key Points**

- **Structured incident documentation**: applying the four-feature structure consistently when documenting a new OT security incident supports more effective long-term threat intelligence, since it ensures each incident record captures attribution, infrastructure, capability, and victim-specific details in a consistent, comparable format across the organization's incident history.
- **Cross-incident capability tracking**: because the model explicitly supports linking diamonds through shared or evolved Capability features, OT security teams benefit from maintaining a capability-focused view of their threat intelligence (tracking malware family lineage and code reuse patterns) rather than only an incident-by-incident view, particularly given the demonstrated pattern of ICS malware families such as Industroyer being revisited and adapted by the same adversary over multi-year periods.
- **Informing detection engineering priorities**: understanding an adversary's Infrastructure and Capability patterns across a linked activity thread can inform which specific detection signatures and network indicators are likely to remain relevant against that adversary's future activity, versus which are likely to be incident-specific and non-recurring.
- **Attribution confidence communication**: because the model separates Adversary from the other three features, it supports clearer communication about attribution confidence specifically — an analyst can express high confidence in the Capability and Victim features of an event while appropriately caveating lower confidence in the Adversary attribution, a distinction that is often blurred in narrative-only incident reporting.

**Next Steps**

**Related Topics**

- The ICS Cyber Kill Chain and its two-stage model of ICS attack progression
- MITRE ATT&CK for ICS: technique-level cataloging complementary to Diamond Model analysis
- Case study cross-reference: linking BlackEnergy3, Industroyer/CrashOverride, and Industroyer2 as a Sandworm activity thread
- Threat intelligence platform integration and activity-thread tracking for ICS malware families
- Attribution confidence assessment methodology in nation-state ICS attack analysis
- Capability lineage tracking: code reuse and malware family evolution analysis (Industroyer to Industroyer2)