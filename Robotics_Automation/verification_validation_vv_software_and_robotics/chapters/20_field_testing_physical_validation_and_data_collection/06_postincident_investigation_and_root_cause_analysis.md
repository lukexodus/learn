## Post-Incident Investigation and Root Cause Analysis


### Definition and Purpose

Post-incident investigation and root cause analysis is the structured process of reconstructing, diagnosing, and determining the underlying causal factors of an unexpected or undesired event — a collision, near-miss, unsafe behavior, unplanned disengagement, or functional failure — encountered during field trials, controlled test campaigns, or production operation of a vehicle, robot, or embedded control system. Its purpose is to move beyond a surface-level description of *what happened* to a defensible determination of *why it happened*, so that corrective action can be targeted at the actual causal mechanism rather than its symptoms, and so that the finding can be systematically fed back into the appropriate Model-in-the-Loop/Software-in-the-Loop/Processor-in-the-Loop/Hardware-in-the-Loop (MIL/SIL/PIL/HIL) regression stage and Edge Case and Long-Tail Scenario identification process to prevent recurrence.

Unlike routine test-result triage (comparing a logged signal against a numerical tolerance), post-incident investigation typically addresses higher-stakes, often safety-relevant events where the causal chain may span multiple system layers — perception, planning, control, hardware, human factors, and environmental conditions — and where the investigation's findings may carry legal, regulatory, or certification consequences.

### Position in the V&V Feedback Loop

$$\text{Incident (Field/Track)} \rightarrow \text{Investigation} \rightarrow \text{Root Cause} \rightarrow \text{Corrective Action} \rightarrow \text{Regression at Appropriate Stage}$$

```mermaid
flowchart LR
    INCIDENT["Incident / Anomaly Detected<br/>(field trial, track, production)"] --> PRESERVE["Data & Evidence Preservation"]
    PRESERVE --> RECON["Timeline Reconstruction"]
    RECON --> RCA["Root Cause Analysis<br/>(5 Whys, Fishbone, Fault Tree)"]
    RCA --> CLASSIFY["Causal Factor Classification<br/>(design, process, human, environmental)"]
    CLASSIFY --> CORRECT["Corrective & Preventive Action (CAPA)"]
    CORRECT --> REPLAY["Replay/Regression at<br/>MIL/SIL/PIL/HIL Stage"]
    REPLAY --> SCENLIB["Scenario Library / Edge Case Update"]
    SCENLIB -.->|"prevents recurrence"| INCIDENT
```

### Investigation Process

#### Immediate Response and Evidence Preservation

The first priority following any safety-relevant incident is securing personnel safety and preserving evidence in its original state: freezing onboard data logs before overwrite (particularly relevant for ring-buffer logging architectures, where continued operation risks overwriting the pre-event data needed for reconstruction), photographing the physical scene/configuration, securing witness statements promptly while memory is fresh, and preventing premature system reset or firmware update that could alter diagnostic state.

#### Timeline and Event Reconstruction

Using the preserved data — onboard telemetry, environmental sensor data, external ground-truth positioning (where available from a test track's instrumentation), and witness/operator accounts — investigators reconstruct a precise sequence of events on a common time reference, correlating the DUT's internal state (controller decisions, mode transitions, sensor readings) against external ground truth to establish exactly what the system perceived, decided, and executed at each point leading to the incident.

$$t_{event} = t_{trigger} + \Delta t_{perception} + \Delta t_{decision} + \Delta t_{actuation}$$

Decomposing the incident timeline into perception, decision, and actuation latency segments helps localize which subsystem's behavior (or delay) was causally significant, distinguishing, for example, a perception failure to detect a hazard from a correct detection followed by an inadequate or delayed response.

#### Root Cause Analysis Techniques

- **5 Whys:** Iteratively asking "why" a symptom occurred, each answer becoming the subject of the next "why," until a root cause rather than a proximate symptom is reached. Effective for straightforward, single-path causal chains but less suited to complex, multi-factor incidents.
- **Fishbone (Ishikawa) diagram:** Organizes candidate causal factors into structured categories (e.g., people, process, equipment, environment, materials/design) to ensure a broad, systematic search across causal domains rather than premature fixation on the first plausible explanation.
- **Fault Tree Analysis (FTA):** A top-down deductive technique starting from the undesired event and systematically decomposing it into combinations of contributing conditions using logical AND/OR gates, well suited to incidents where the outcome depended on the conjunction of several independent failure conditions.
- **System-Theoretic Process Analysis (STPA)-informed investigation:** Frames the incident in terms of inadequate control actions and control-structure deficiencies rather than solely component failures, valuable for incidents rooted in software/system interaction rather than a single hardware fault.
- **Timeline/sequence-of-events analysis:** Particularly for incidents involving human-machine interaction (a safety driver/operator's response, or a human collaborator near a robot), a detailed sequence-of-events reconstruction often reveals contributing factors in the human-system interface rather than a pure technical malfunction.

#### Causal Factor Classification

Distinguishing between multiple, often co-occurring causal categories is essential to targeting effective corrective action:

| Causal Category | Example | Typical Corrective Direction |
| --- | --- | --- |
| Design/requirements defect | Perception algorithm fails on an unanticipated visual pattern | Algorithm/requirement update, scenario library addition |
| Implementation defect | Coding error not caught in SIL/PIL regression | Code fix, expanded unit/regression test coverage |
| Hardware/component failure | Sensor degradation beyond specified tolerance | Component/design change, expanded HIL fault injection coverage |
| Process/procedural gap | Inadequate pre-trial safety briefing | Procedure/training update |
| Human factors | Delayed safety driver response due to inadequate handover cues | Human-machine interface redesign, training update |
| Environmental/unanticipated ODD element | Weather combination outside characterized operational design domain | ODD boundary revision, scenario library expansion |

Most non-trivial incidents involve more than one contributing factor; a rigorous investigation resists closing on a single "root cause" label prematurely when a genuine multi-factor causal chain is present, since addressing only one contributing factor may leave the system vulnerable to recurrence via the unaddressed remaining factors.

#### Data Replay Through Earlier V&V Stages

Where feasible, the exact logged input conditions from the incident are replayed through the corresponding SIL, PIL, or HIL environment to (a) confirm reproducibility of the observed behavior in a controlled setting, and (b) isolate precisely which fidelity layer (algorithm logic, target-specific numerics, real-time timing, or physical hardware interaction) is responsible — directly leveraging the Transitioning from Simulation to Physical Testing discrepancy-triage process in reverse, starting from a real-world observation and working back toward the lowest-fidelity stage that reproduces it.

### Example: Incident Investigation Summary (Conceptual)

| Field | Example Content |
| --- | --- |
| Incident ID | INC-2026-014 |
| Event description | Robot arm decelerated abnormally slowly on detecting a simulated human intrusion during RIL testing |
| Immediate cause | Speed-and-separation-monitoring function used a stale distance estimate |
| Root cause (via 5 Whys / FTA) | Sensor fusion module's timestamp alignment logic failed to reject an out-of-sequence LIDAR frame under a specific frame-jitter condition |
| Contributing factors | HIL fault injection campaign had not previously exercised out-of-sequence frame delivery; requirement did not explicitly specify frame-sequence validation |
| Corrective action | Add frame-sequence validation logic; add corresponding HIL fault injection scenario; update requirement specification |
| Verification of fix | Re-run original incident conditions through HIL replay; confirm correct behavior; add to permanent regression scenario library |

### Corrective and Preventive Action (CAPA) and Closure

A complete investigation concludes not merely with a causal finding but with:

1. **Corrective action:** A specific design, code, process, or procedural change addressing the identified root cause(s).
2. **Preventive action:** Broader measures addressing whether the same class of causal mechanism could manifest elsewhere in the system (e.g., checking whether other sensor fusion modules share the same timestamp-alignment weakness).
3. **Verification of effectiveness:** Re-running the original incident conditions (via data replay at the appropriate V&V stage) to confirm the corrective action actually resolves the observed behavior.
4. **Regression scenario library update:** Adding the incident's underlying scenario, appropriately generalized, to the permanent regression suite at MIL/SIL/PIL/HIL and, where relevant, the VIL/RIL scenario library, per Edge Case and Long-Tail Scenario Identification practice.
5. **Documentation and traceability closure:** Formal linkage of the incident record, root cause finding, corrective action, and verification evidence into the program's safety case and requirements traceability records.

### Advantages

- Converts individual, often costly or safety-relevant incidents into durable, systematic improvements to the verification regime, rather than one-off fixes.
- Distinguishing genuine root causes from superficial symptoms directs engineering effort toward corrective actions that actually prevent recurrence.
- Structured causal classification (design, implementation, hardware, process, human, environmental) supports comprehensive corrective action rather than narrowly technical fixes that leave process or human-factors contributors unaddressed.
- Provides the traceable evidentiary record often required for regulatory reporting, certification maintenance, and organizational safety learning.

### Limitations

- Root cause analysis quality depends heavily on the completeness of preserved evidence and instrumentation; inadequate logging or evidence preservation at the time of the incident can permanently limit what can be conclusively determined.
- Complex, multi-factor incidents can resist a single definitive causal narrative, and premature closure on an oversimplified single cause risks leaving genuine contributing factors unaddressed.
- Data replay through earlier V&V stages can only confirm reproducibility for causal factors representable within that stage's fidelity (e.g., a genuine mechanical wear-related cause cannot be reproduced in a purely software-based SIL replay).
- The time and resource cost of a thorough investigation must be balanced against program schedule pressure; [Inference] this tension is a recognized general risk in incident investigation practice across safety-critical industries, where schedule pressure to close an investigation quickly can work against the more time-consuming work of ruling out alternative or contributing causal factors.

### Related Standards and Practices

- **ISO 26262 Part 8 (Supporting Processes) and general functional safety practice:** Requires structured problem resolution and change management processes that post-incident investigation feeds into.
- **System-Theoretic Process Analysis (STPA) and traditional FTA/FMEA:** Widely used root cause analysis frameworks applicable to post-incident investigation of complex software/system interactions.
- **ISO 10218 / ISO/TS 15066:** Inform post-incident investigation practice for collaborative robot safety events, particularly regarding human-robot interaction causal factors.
- **Regulatory incident reporting frameworks (jurisdiction-specific):** Many jurisdictions impose specific incident investigation and disclosure requirements for automated vehicles and robots operating in public or shared environments; these vary substantially by region. [Unverified] Specific regulatory reporting obligations should be confirmed against the applicable jurisdiction for any given program.

**Next Steps**

- Field Trial Planning and Execution
- Edge Case and Long-Tail Scenario Identification
- Telemetry, Data Logging, and Instrumentation
- System-Theoretic Process Analysis (STPA) and Hazard Analysis Techniques
- Transitioning from Simulation to Physical Testing
- Requirements Traceability Across MIL/SIL/PIL/HIL/Field Test Stages
- Safety Case Development for Automated Systems