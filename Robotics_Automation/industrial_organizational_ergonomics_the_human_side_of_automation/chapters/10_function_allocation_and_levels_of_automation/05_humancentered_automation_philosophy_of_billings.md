## Human-Centered Automation Philosophy of Billings

### Origin and Context

**Key Points**

- The human-centered automation philosophy was developed by Charles E. Billings, a NASA Ames Research Center scientist, most comprehensively articulated in his 1997 book *Aviation Automation: The Search for a Human-Centered Approach*.
- Billings's work emerged directly from decades of empirical observation of flight-deck automation problems documented through NASA's Aviation Safety Reporting System (ASRS) and related aviation human factors research, including recurring findings on **mode confusion**, **automation surprise**, and **skill degradation** among pilots operating highly automated aircraft.
- The philosophy was formulated as an explicit corrective to what Billings characterized as **technology-centered automation** — a design approach that automates whatever functions are technically feasible and economically justified, without systematically evaluating the consequences for the human operator who must supervise, intervene in, and remain accountable for the resulting system.

### Core Principle: The Human Must Remain in Command

**Key Points**

- Billings's foundational tenet is that the human operator must remain the final source of authority over the system: automation should support the human's ability to accomplish the task, not displace the human's command role, even when the automation is technically capable of full autonomous operation.
- This principle directly informed a widely cited set of guidelines, commonly summarized as:
  - The human operator must be **in command**.
  - To command effectively, the human must be **actively involved**.
  - To remain actively involved, the human must be **adequately informed**.
  - The human must be able to **monitor the automation** that is assisting them.
  - Automated systems must therefore be **predictable**.
  - Automated systems must also be able to **monitor the human operator**.
  - Every intelligent system element in the operation must be aware of the **intent of other elements**.

### Predictability and Transparency

**Key Points**

- A central and frequently cited element of Billings's philosophy is that automation must be **predictable** to the human operator: the human should be able to anticipate what the automation will do next, under what conditions it will act, and what it will not do, based on a correct and complete mental model of its behavior.
- Unpredictability — automation behaving in ways the human did not anticipate, given the same available information — was identified by Billings as a principal contributor to **automation surprise**, a documented phenomenon in aviation in which pilots are startled by an automated system executing an action (or failing to execute an expected action) that they did not foresee.
- Predictability requires that the automation's internal logic and current operating mode be adequately conveyed to the human through the interface — connecting Billings's philosophy directly to the practical problem of **mode confusion** on multi-mode flight-deck automation, where pilots misidentify which automated mode is currently controlling the aircraft.

### Reciprocal Monitoring and Shared Intent

**Key Points**

- Billings's framework is notable for proposing **bidirectional monitoring**: not only must the human be able to monitor the automation's behavior, but well-designed automation should also monitor the human operator's state and actions, to detect errors, distraction, or degraded performance and to support timely intervention.
- The requirement that all elements of a human-automation system be aware of each other's **intent** anticipated later research directions in **team-based and collaborative automation design**, in which automation is conceived less as a passive tool and more as a participant in a shared task requiring mutual understanding of goals and plans — a perspective that connects Billings's aviation-focused philosophy to the broader **joint cognitive systems** tradition (Hollnagel and Woods).

```mermaid
flowchart TD
    A[Human-Centered Automation] --> B[Human remains in command]
    A --> C[Human actively involved and informed]
    A --> D[Automation is predictable]
    A --> E[Human can monitor automation]
    A --> F[Automation can monitor human]
    A --> G[Shared awareness of intent across all elements]
    D --> H[Reduces automation surprise]
    G --> I[Reduces mode confusion]
```

### Distinction from Technology-Centered Automation

| Dimension | Technology-Centered Automation | Human-Centered Automation (Billings) |
| --- | --- | --- |
| Design starting point | What is technically feasible to automate | What supports the human's command authority and task performance |
| Human role | Determined as a residual of automation decisions ("leftover principle") | Deliberately engineered and preserved |
| Design priority | Maximizing automation level/capability | Maximizing joint human-automation system performance |
| Transparency requirement | Not a primary design constraint | Central design constraint (predictability) |
| Monitoring | Human monitors automation only | Bidirectional: automation also monitors human state |
| Failure mode addressed | — | Automation surprise, mode confusion, complacency, skill fade |

**Key Points**

- Billings's critique of technology-centered automation closely parallels the **"leftover principle"** critique of static function allocation more broadly: both identify the same underlying failure — automating whatever is feasible first and leaving the human with an unplanned, poorly designed residual role — but Billings's contribution is to translate this critique into an explicit, positive set of design guidelines rather than a purely diagnostic critique.

### Relationship to Other Frameworks

**Key Points**

- Billings's philosophy is grounded in and largely consistent with the same body of empirical findings that produced Bainbridge's **"ironies of automation"** (1983): both identify automation-induced skill fade, vigilance decrement in monitoring roles, and the tendency for automation to leave humans with the rarest and hardest residual tasks as core problems requiring deliberate design mitigation.
- The philosophy provides normative design guidance that complements the more descriptive/analytical **Parasuraman-Sheridan-Wickens** four-stage model: where the PSW model asks "how much automation, at which stage, evaluated against which performance criteria," Billings's philosophy adds the normative constraint that whatever automation is chosen, the human must remain informed, in command, and able to form an accurate predictive model of system behavior.
- Billings's emphasis on predictability and mutual intent-awareness is frequently cited as an early conceptual precursor to modern **explainable automation** and **explainable AI (XAI)** design principles, which similarly hold that automated or AI-driven decision systems should provide human operators with sufficient insight into their reasoning to support informed oversight and appropriate trust calibration.

### Worked Example: Applying Billings's Principles to Flight-Deck Automation Design

Consider redesigning an autopilot mode-annunciation display using Billings's guidelines:

- **In command**: The interface must make clear that the pilot retains override authority at all times, with a readily accessible and unambiguous disengagement control.
- **Actively involved / adequately informed**: The current automation mode (e.g., altitude hold, vertical speed, approach mode) must be displayed prominently and unambiguously, avoiding a design in which the automation silently transitions between modes without a distinct alert.
- **Predictable**: Mode transitions should occur only under conditions the pilot has been trained to anticipate, and any automatic mode change should be accompanied by a clear, salient annunciation of the new mode and the reason for the transition.
- **Automation monitors the human**: The system might incorporate attention or workload monitoring (e.g., detecting extended non-response to an alert) to escalate alerting or adjust automation behavior if the pilot appears disengaged.

**[Inference]** This kind of design pattern — salient, unambiguous mode annunciation paired with monitoring for pilot responsiveness — reflects the general direction of Billings's guidelines, though the specific implementation details (e.g., what disengagement thresholds trigger escalation) are aircraft- and manufacturer-specific engineering decisions rather than prescriptions found directly in Billings's original work.

### Conclusion

Billings's human-centered automation philosophy reframed automation design around the preservation of human command authority, active involvement, and accurate mental models of automated system behavior, in direct response to documented flight-deck automation failures involving automation surprise and mode confusion. By insisting on predictability, bidirectional human-automation monitoring, and shared awareness of intent, the philosophy provided both a normative complement to descriptive function-allocation frameworks and an early conceptual foundation for later explainable-automation and joint-cognitive-systems design approaches across aviation and beyond.

**Related Topics**

- Bainbridge's "Ironies of Automation"
- Mode confusion and automation surprise in flight-deck design
- Parasuraman-Sheridan-Wickens model of types and stages
- Joint cognitive systems theory (Hollnagel and Woods)
- Explainable automation and explainable AI (XAI) design principles
- Industry 5.0 human-centricity principle