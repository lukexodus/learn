## Iterative Prototyping and Human-in-the-Loop Evaluation


### Definition and Conceptual Foundation

Iterative prototyping is a development strategy in which successive versions of a system — ranging from low-fidelity mockups to fully functional builds — are produced, tested, and refined in repeated cycles, rather than attempting to specify and build a complete final design in a single pass. Human-in-the-loop (HITL) evaluation refers to the practice of testing each prototype iteration with representative human users actively performing representative tasks, generating empirical performance and experience data to drive the next design cycle.

Within human-centered design methodology (ISO 9241-210), iterative prototyping with HITL evaluation is the operational mechanism through which the "produce design solutions" and "evaluate designs against requirements" activities are executed and cycled. This item elaborates the mechanics of that cycle in the specific context of automated and adaptive systems, where prototype fidelity requirements are unusually demanding because the phenomena of interest — trust calibration, workload transition, out-of-the-loop risk — often only manifest under realistic automation behavior and mission duration.

### Fidelity Dimensions in Prototyping

Prototype fidelity is not a single scalar quantity; for automated systems it is useful to separate at least three dimensions, each of which can be varied independently depending on what a given evaluation cycle needs to test:

1. **Interface fidelity** — visual/physical resemblance of controls, displays, and layout to the final system
2. **Functional/behavioral fidelity** — how closely the automation's actual decision logic, timing, and failure modes match the intended final system (a scripted "Wizard of Oz" automation is low on this dimension even if interface fidelity is high)
3. **Interaction/environmental fidelity** — how closely the task scenario, time pressure, and physical/organizational context match real operational conditions

A common and often necessary technique early in the cycle is the **Wizard of Oz** method, in which a human experimenter covertly simulates automated system behavior (including its errors and failures) behind a functional-looking interface, allowing evaluation of operator response to automation behaviors that are not yet actually implemented.

**Key Points**

- Low interface fidelity does not necessarily invalidate a prototype test; the fidelity dimension that matters is the one relevant to the design question currently being asked (e.g., testing a control layout question requires interface fidelity but not necessarily high automation-behavior realism).
- Full behavioral fidelity is disproportionately important for evaluating trust calibration, automation reliability perception, and out-of-the-loop risk, since these phenomena depend on operators experiencing plausible automation successes and failures, not idealized behavior.
- Evaluating only nominal (correctly functioning) automation behavior systematically understates human-factors risks that appear primarily during automation degradation, failure, or mode transitions — a common and well-documented pitfall in prototype evaluation planning.

### Iterative Cycle Structure

```mermaid
flowchart TD
    A[Define evaluation question and required fidelity] --> B[Build or revise prototype]
    B --> C[Recruit representative users]
    C --> D[Conduct HITL evaluation session]
    D --> E[Collect performance, workload, and subjective data]
    E --> F{Design requirements met}
    F -->|No| G[Diagnose root cause of gap]
    G --> H[Revise design or requirements]
    H --> B
    F -->|Yes at current fidelity| I{Higher fidelity needed}
    I -->|Yes| J[Increase fidelity of next prototype]
    J --> B
    I -->|No| K[Proceed to next development phase]
```

### Measures Collected During HITL Evaluation

| Category | Example Measures | Relevance |
| --- | --- | --- |
| Task performance | Error rate, completion time, accuracy | Direct effectiveness of the design |
| Workload | NASA-TLX, physiological measures (HRV, EDA) | Validates dynamic function allocation trigger assumptions |
| Situation awareness | SAGAT (Situation Awareness Global Assessment Technique) freeze-probe method | Detects out-of-the-loop risk during on-the-loop conditions |
| Trust and reliance | Trust scales, compliance/reliance behavior during induced automation errors | Detects over-trust (misuse) or under-trust (disuse) |
| Usability | System Usability Scale (SUS), think-aloud protocol data | Interface-level design issues |
| Failure/edge-case response | Manual takeover latency and accuracy after induced automation fault | Validates recovery from out-of-the-loop states |

### Example

In developing an adaptive alerting system for a process control room, an early low-fidelity paper prototype is used with operators to evaluate alert layout and priority coding via think-aloud walkthroughs (interface fidelity only). A subsequent Wizard-of-Oz prototype then tests operator response to a scripted sequence of true and false alarms delivered by a hidden experimenter, evaluating trust and compliance behavior (functional fidelity added) before any real detection algorithm is built. A later high-fidelity, full-mission simulator prototype — with the actual detection algorithm running and a multi-hour simulated shift — is then used to evaluate out-of-the-loop risk and manual takeover performance after an induced automation fault (full fidelity across all three dimensions), since this phenomenon requires realistic mission duration and genuine automation behavior to manifest.

### Relationship to Other Chapter Concepts

- **Dynamic function allocation triggers**: HITL evaluation is the primary empirical method for validating that a proposed trigger (workload threshold, dwell time, etc.) actually produces the intended timing of reallocation under realistic task conditions, rather than relying solely on theoretical modeling.
- **Human-centered design methodology**: Iterative prototyping with HITL evaluation is the concrete execution mechanism for the "produce design solutions" and "evaluate" activities in the ISO 9241-210 cycle.
- **Out-of-the-loop performance problem**: Longer-duration, higher-fidelity prototype evaluation sessions are specifically necessary to detect vigilance decrement and skill decay effects, which do not reliably appear in brief, low-fidelity test sessions.

### Design Considerations

- **Session duration and realism**: Because several key human-automation phenomena (vigilance decrement, skill decay, sustained trust drift) are time-dependent, brief evaluation sessions can produce false-negative conclusions about automation safety, even when interface and functional fidelity are otherwise high.
- **Representative user recruitment**: Domain-expert users (not general population proxies) are necessary for automation-heavy evaluations, since expert mental models of automation behavior differ substantially from novice assumptions.
- **Induced-failure ethics and realism**: Evaluating operator response to automation failure requires deliberately inducing faults in the prototype; this must be balanced against participant safety/stress in high-stakes domain simulations and disclosed appropriately in informed consent procedures.
- **Convergence criteria**: Teams should define in advance what evidence constitutes "requirements met" for a given cycle, to avoid open-ended iteration without clear stopping criteria — a common practical failure mode in iterative HCD programs.

**Related Topics**

- Human-centered design methodology for automated systems
- Triggers and methods for dynamic function allocation
- Human-in-the-loop, on-the-loop, and out-of-the-loop control
- Wizard of Oz prototyping methodology
- Situation Awareness Global Assessment Technique (SAGAT)
- Trust calibration in human-automation interaction