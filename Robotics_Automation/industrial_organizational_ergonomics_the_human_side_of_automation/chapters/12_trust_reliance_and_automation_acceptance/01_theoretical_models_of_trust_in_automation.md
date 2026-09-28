## Theoretical Models of Trust in Automation


### Definition

Theoretical models of trust in automation are conceptual frameworks that attempt to explain how human operators form, calibrate, and revise their confidence in automated systems, and how that trust in turn governs reliance behavior — the operator's actual decisions about whether and how much to depend on the automation. Trust in this literature is generally treated as a psychological attitude or state distinct from reliance, which is the observable behavior trust is theorized to produce; a central concern across models is explaining the well-documented mismatches between the two, namely *miscalibration* (trust that does not match actual automation reliability), which manifests as overtrust (disuse of appropriate caution) or distrust (underuse of a reliable system).

### Key Points

- **Trust and reliance are theoretically distinct but empirically linked.** Trust is generally modeled as an internal attitudinal state; reliance is the behavioral output. Most models treat trust as a primary but not sole determinant of reliance, with factors such as workload, self-confidence in manual performance, and perceived risk also shaping the trust-reliance relationship.
- **Trust calibration is the central applied concern.** The practical goal across nearly all trust-in-automation research is achieving calibrated trust — trust that tracks the automation's actual capabilities and limitations — rather than simply maximizing or minimizing trust. Both overtrust and undertrust produce suboptimal system performance, making calibration, not trust maximization, the design target.
- **Trust models generally distinguish multiple bases or layers of trust.** A recurring theme across major frameworks (see below) is that trust is not a single undifferentiated construct but is built from distinguishable components — e.g., beliefs about the system's underlying design and process, its observed performance history, and its purpose or intent — which can each be independently calibrated or miscalibrated.
- **Trust develops dynamically over time and interaction history.** Models generally treat trust as a time-varying quantity updated through direct experience with the automation (particularly its successes and failures), rather than a fixed trait-like judgment formed once and held constant.
- **Initial trust is shaped by factors other than direct experience.** Before an operator has substantial interaction history with a specific system, trust is influenced by dispositional factors (general propensity to trust automation), system reputation, and initial impressions of design quality and interface — factors distinct from the performance-history-based trust that develops with use.
- **Automation failures affect trust asymmetrically.** A widely replicated finding across the trust literature is that a single automation failure, particularly one occurring early in the interaction history or perceived as severe, tends to reduce trust more sharply than an equivalent number of successes increase it — an asymmetry with direct implications for automation design and failure disclosure.

### Major Theoretical Frameworks

#### Lee and See's Trust-Reliance Model (2004)

Lee and See's widely cited review and integrative model frames trust as developing along three bases:

- **Performance:** trust grounded in the automation's observed competence, reliability, and predictability of outcomes.
- **Process:** trust grounded in understanding of the underlying algorithms, logic, or mechanisms by which the automation operates — closely related to system transparency.
- **Purpose:** trust grounded in beliefs about the underlying intent or design rationale behind the automation — why it was built and for what purpose.

Lee and See explicitly link trust to reliance through a feedback loop: trust shapes reliance behavior, reliance behavior generates outcomes (successes or failures), and those outcomes update trust, closing the loop. Their model also explicitly addresses calibration, resolution (how well trust discriminates between different levels of actual system capability), and specificity (whether trust is appropriately scoped to specific functions rather than generalized across an entire system).

#### Muir's Trust Model (1994)

Building on interpersonal trust research (particularly Barber's and Rempel's models of human trust), Muir proposed that trust in automation develops through stages analogous to human interpersonal trust: initially based on the perceived *predictability* of the automation's behavior, developing toward trust based on *dependability* (consistent reliability over a range of conditions), and eventually toward *faith* (confidence extending to situations not yet directly experienced). [Inference — this staged progression is Muir's proposed theoretical structure; empirical support for the specific staged sequence, as opposed to the general performance-based trust-building process, is less extensively documented than for Lee and See's framework.]

#### Parasuraman and Riley's Framework (1997)

Parasuraman and Riley's influential paper "Humans and Automation: Use, Misuse, Disuse, and Abuse" frames trust primarily through its behavioral consequences, identifying:

- **Misuse:** overreliance on automation, using it inappropriately or beyond its validated capability, generally attributed to excessive or miscalibrated trust.
- **Disuse:** underutilization of a reliable automated system, generally attributed to insufficient trust, often following an early negative experience or excessive perceived risk.
- **Abuse:** a design-level (rather than operator-level) failure, referring to automation being implemented in ways that do not adequately consider the operator's resulting workload, situation awareness, or trust needs — placing responsibility on system designers rather than solely on operator judgment.

This framework is particularly influential for connecting trust theory directly to operational failure modes rather than remaining purely at the level of psychological constructs.

#### Dynamic and Computational Trust Models

More recent research has developed computational and dynamic models that attempt to formally predict trust as a function of interaction history, often using time-series or Bayesian updating approaches: trust at time $t$ is modeled as a function of trust at $t-1$ and the automation's performance (success or failure) in the intervening period, sometimes with different update weights for successes versus failures to capture the asymmetric trust-damage effect of failures. [Inference — this is a general characterization of a family of models in the more recent trust literature; specific model formulations vary considerably across research groups.]

### Empirical Findings

- Cross-study reviews of trust in automation (notably Hoff and Bashir's 2015 three-layer model synthesis) categorize trust influences into dispositional trust (stable individual differences, such as general propensity to trust technology), situational trust (context-dependent factors such as perceived risk or workload in a specific instance), and learned trust (built from direct experience with the specific system), providing an integrative structure across earlier models. [Inference — Hoff and Bashir's specific three-layer terminology and structure should be verified against the primary source if precise attribution is required.]
- Experimental studies manipulating automation reliability have consistently found that trust tracks manipulated reliability levels, with trust and corresponding reliance generally decreasing as false alarm or miss rates increase, supporting the performance-based trust component central to nearly all major models.
- Studies on the trust asymmetry effect have found that operators who experience an automation failure early in an interaction sequence show more persistent trust reduction than operators experiencing an equivalent failure later, after a period of established reliable performance — consistent with a recency- and history-weighted trust-updating process. [Unverified — specific study findings and effect sizes vary; general direction is well supported across multiple studies.]

### Example

**Scenario:** An operator begins working with a new automated fault-detection system in a manufacturing quality control line.

1. **Initial trust** is shaped by the system's reputation, the operator's general disposition toward automation, and first impressions of its interface — before any direct performance history exists.
2. Over the following weeks, the system correctly identifies defective units with high reliability. Consistent with performance-based trust building (Lee and See) and the predictability-to-dependability progression (Muir), the operator's trust increases, and reliance behavior shifts toward accepting the system's classifications with less independent verification.
3. The system then produces a false negative, missing a defective unit that reaches the next production stage. Consistent with the asymmetric trust-damage effect, this single failure produces a disproportionate drop in trust relative to the many prior correct classifications, and the operator begins independently re-verifying a larger proportion of the system's outputs than the system's overall (still high) reliability would strictly warrant — an instance of trust miscalibration in the direction of undertrust following a salient failure.

This progression illustrates several core theoretical elements — performance-based trust building, the predictability-dependability progression, and asymmetric failure impact — operating together in a single practical scenario. [Inference — illustrative composite scenario synthesizing multiple theoretical elements, not a specific documented case.]

### Design and Mitigation Implications

- **Transparency and explainability design:** supporting process-based trust (per Lee and See) by making the automation's underlying logic and confidence more observable, rather than relying solely on accumulated performance history to build trust.
- **Calibrated confidence communication:** designing automation to communicate its own uncertainty or confidence level on a per-decision basis, helping operators calibrate trust at the level of specific situations rather than generalizing trust uniformly across the whole system (addressing the "specificity" dimension in Lee and See's framework).
- **Graceful and well-explained failure disclosure:** given the asymmetric trust-damage effect of failures, providing clear explanation when automation fails or behaves unexpectedly, to prevent a single failure from producing miscalibrated distrust disproportionate to the system's actual overall reliability.
- **Training on system capabilities and limitations:** directly addressing initial trust formation by providing accurate information about validated capability boundaries before extensive direct-experience-based trust has had the chance to develop, reducing the risk of both premature overtrust and unwarranted initial distrust.
- **Avoiding the "abuse" failure mode:** designers explicitly considering trust, workload, and situation awareness implications during automation implementation, per Parasuraman and Riley's framework, rather than treating trust calibration as solely an operator-training problem.

### Related Concepts

| Concept | Relationship to Trust Models |
| --- | --- |
| Automation reliability and reliance calibration | The behavioral outcome that trust models are ultimately built to explain and predict |
| Out-of-the-loop performance problem | Overtrust-driven overreliance is a documented contributing factor to reduced active monitoring and subsequent OOTL effects |
| The ironies of automation | Miscalibrated trust (in either direction) is one mechanism through which automation's intended benefits can be undermined |
| Automation transparency and explainable AI | A primary design lever for supporting process-based trust per Lee and See's framework |
| Human-automation team performance | Trust calibration is generally treated as a necessary (though not sufficient) condition for effective joint human-automation performance |

### Diagram: Trust-Reliance Feedback Loop (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Helvetica, Arial, sans-serif">
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Trust-Reliance Feedback Loop (svg_diagram)</text>

<rect x="300" y="70" width="200" height="70" rx="10" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="400" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#1e3a8a">Trust</text>
<text x="400" y="120" text-anchor="middle" font-size="11" fill="#1e3a8a">(performance, process, purpose)</text>

<rect x="300" y="200" width="200" height="60" rx="10" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="400" y="235" text-anchor="middle" font-size="14" font-weight="bold" fill="#78350f">Reliance Behavior</text>

<rect x="300" y="320" width="200" height="60" rx="10" fill="#fee2e2" stroke="#dc2626" stroke-width="2" />
<text x="400" y="345" text-anchor="middle" font-size="13" font-weight="bold" fill="#7f1d1d">Outcome</text>
<text x="400" y="362" text-anchor="middle" font-size="11" fill="#7f1d1d">(success / failure)</text>

<line x1="400" y1="140" x2="400" y2="195" stroke="#374151" stroke-width="2" marker-end="url(#arrow3)" />
<text x="440" y="172" font-size="11" fill="#374151">shapes</text>
<line x1="400" y1="260" x2="400" y2="315" stroke="#374151" stroke-width="2" marker-end="url(#arrow3)" />
<text x="440" y="292" font-size="11" fill="#374151">generates</text>

<path d="M300,350 C120,350 120,105 295,100" fill="none" stroke="#7f1d1d" stroke-width="2" stroke-dasharray="6,3" marker-end="url(#arrow3)" />
<text x="130" y="225" font-size="11" fill="#7f1d1d" font-weight="bold">updates trust</text>
<text x="130" y="241" font-size="10" fill="#7f1d1d">(asymmetric: failures &gt; successes)</text>
</svg>

### Related Topics

- Automation reliability and reliance calibration (overtrust/undertrust)
- Out-of-the-loop performance problem
- The ironies of automation
- Automation transparency and explainable AI design
- Human-automation team performance and joint cognitive systems
- Dispositional, situational, and learned trust (Hoff and Bashir framework)
- Parasuraman and Riley's misuse/disuse/abuse framework