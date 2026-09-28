## Automation Surprises and Mode Confusion

### Definition

An automation surprise occurs when an automated system behaves in a way the human operator does not expect, typically because the operator's mental model of the automation's current mode, goals, or logic has diverged from the automation's actual state. Mode confusion is the specific and most extensively studied class of automation surprise, arising when a system with multiple operating modes — each governing different automated behavior in response to the same inputs — transitions between modes without the operator's awareness, or when the operator misidentifies which mode is currently active. The canonical formulation, popularized by Nadine Sarter and David Woods in aviation human factors research of the 1990s, frames the operator's typical reaction as asking: "What is it doing now? Why did it do that? What will it do next?" — a set of questions signaling a fundamental breakdown in the operator's ability to track and predict automation behavior.

### Key Points

- **Mode confusion is a specific failure of mental model tracking.** Modern automated systems (especially aircraft flight management systems and autopilots) can have dozens of interacting modes and sub-modes, each altering how the system responds to the same control input or environmental condition. Operators must maintain an accurate model of which mode is active to correctly predict and interpret system behavior; when this model diverges from reality, the system's subsequent actions appear unpredictable or erroneous even though the automation is behaving exactly as designed.
- **Silent mode transitions are the primary trigger.** Automation surprises are most likely when mode changes occur without an explicit, salient indication to the operator — either because the automation transitions autonomously based on internal logic (e.g., an autopilot reverting to a different vertical mode near an altitude constraint) or because a previous operator input had a delayed or indirect effect on mode state.
- **Increasing automation complexity increases surprise potential.** As automated systems accumulate more modes, more interacting logic, and more autonomous mode-transition rules to handle a wider range of situations, the cognitive burden of maintaining an accurate mental model of "what mode is it in and why" grows, often outpacing the operator's capacity to track it reliably. This is sometimes described as automation becoming a "strong, silent, and difficult to direct" partner rather than a transparent tool. [Inference — the "strong, silent" framing is closely associated with Woods and Sarter's writing on the topic.]
- **Gaps in feedback design, not operator carelessness, are the primary root cause.** The dominant view in the human factors literature attributes automation surprises primarily to inadequate feedback design — automation that does not make its internal state, mode, and reasoning sufficiently observable — rather than to operator inattention or lack of skill. [Inference — this is the well-established interpretive consensus in the Sarter/Woods tradition of research, though individual incidents may involve contributing operator factors as well.]
- **Automation surprises interact with, but are distinct from, out-of-the-loop performance loss.** OOTL concerns general degradation of situation awareness and skill from reduced active engagement over time; automation surprise and mode confusion are more specific, often acute failures of mode-tracking that can occur even in an attentive, engaged, and well-practiced operator if the interface fails to communicate a mode transition clearly.
- **The problem scales with automation autonomy and indirect control.** Systems that allow the operator to set high-level goals (e.g., a target altitude or speed) while the automation autonomously determines the specific control actions to achieve that goal are more prone to mode confusion than systems with direct, continuously visible control mappings, because the operator's action and the automation's resulting behavior are separated by more autonomous decision-making the operator cannot directly observe.

### Contributing Mechanisms

#### 1. Indirect Mode Interactions

Many automated systems allow a single operator action to have different effects depending on the currently active mode, or allow one mode to automatically transition into another based on internal logic or environmental triggers not directly visible to the operator. This many-to-many mapping between inputs, modes, and resulting behavior creates substantial potential for the operator's mental model to diverge from the system's actual state.

#### 2. Inadequate Mode Annunciation

Interface design that fails to make mode changes sufficiently salient — for example, small, easily overlooked text changes on a display, rather than a clear auditory or strongly salient visual alert — increases the likelihood that a mode transition goes unnoticed by the operator, particularly under high workload or divided attention.

#### 3. Gaps in Operator Mental Models ("Automation Surprises" proper)

Even with adequate momentary annunciation, operators may hold an incomplete or inaccurate overall model of how the automation's mode logic works — for instance, not fully understanding under what conditions a given mode will automatically transition to another. This produces surprise even when the specific transition was technically indicated at the time it occurred, because the operator did not anticipate the transition's possibility at all.

#### 4. High Workload and Divided Attention

Mode changes are more likely to be missed or misinterpreted during periods of high operator workload, when attentional resources are directed elsewhere (e.g., during a critical flight phase requiring communication with air traffic control), compounding the basic feedback-salience problem.

### Empirical Findings

- Sarter and Woods' research on flight management system mode awareness found that pilots, even experienced ones, held systematically incomplete mental models of certain autopilot mode transition logic, producing predictable classes of mode confusion errors across different aircraft types and airline operators. [Unverified — specific findings and aircraft types cited should be checked against the primary published research if exact details are required.]
- Aviation accident and incident investigations (including several high-profile automation-related accidents in the 1990s) identified mode confusion as a contributing factor, where pilots did not recognize that the autopilot had transitioned into a mode with different target parameters than the pilots believed were active, leading to unintended flight path deviations.
- Subsequent redesign of flight deck automation interfaces, informed directly by this research, incorporated more salient mode annunciation and mode-transition logic, associated with a reduction in mode-confusion-attributed incidents in later-generation aircraft designs. [Inference — general trend widely discussed in aviation human factors literature, though attributing causation to specific design changes versus broader safety improvements is complex.]

### Example

**Scenario:** A pilot sets an autopilot to climb to a target altitude using a "vertical speed" mode, specifying a fixed rate of climb. As the aircraft approaches a lower intermediate altitude constraint (e.g., an air traffic control restriction), the autopilot automatically transitions from vertical speed mode to altitude capture mode to level off at the constraint — a transition governed by internal logic the pilot may not have been actively tracking.

1. If the mode annunciation for this automatic transition is not sufficiently salient, the pilot may not notice the mode change at the moment it occurs.
2. The pilot, still believing vertical speed mode is active, may make a subsequent input (e.g., adjusting the target altitude) expecting the previous mode's behavior, but the automation responds according to the new, unrecognized mode.
3. The resulting aircraft behavior appears unexpected and "surprising" to the pilot — prompting exactly the "what is it doing now?" reaction characteristic of automation surprise — even though the automation followed its programmed logic correctly throughout.

This scenario is a stylized composite representative of a well-documented class of flight management system mode confusion identified in aviation human factors research; it is not a specific documented flight. [Inference — illustrative composite scenario.]

### Mitigation Strategies

- **Salient mode annunciation:** ensuring mode transitions are communicated through highly noticeable visual and/or auditory alerts, not subtle display text changes alone, particularly for autonomous (non-operator-initiated) transitions.
- **Consistent and simplified mode logic:** reducing the number of interacting modes and the complexity of automatic transition rules where possible, to reduce the cognitive burden of maintaining an accurate mental model.
- **Predictive displays:** providing displays that show not just current mode but anticipated future automation behavior (e.g., a predicted flight path), helping operators verify that their expectations match the automation's actual trajectory before a discrepancy becomes consequential.
- **Training focused explicitly on mode logic:** structured training that specifically addresses automation mode transition rules and known confusion-prone scenarios, rather than assuming operators will infer this logic from general system familiarity.
- **Direct manipulation and consistent mappings:** designing control interfaces so operator actions map as directly and consistently as possible to system behavior, minimizing the layers of autonomous mode-dependent interpretation between input and outcome.
- **Automation transparency and explainability:** more broadly, designing automation to make its reasoning and state observable on an ongoing basis (not only at the moment of a transition), reducing reliance on the operator's memory of prior transitions to maintain an accurate model.

### Related Concepts

| Concept | Relationship to Automation Surprises/Mode Confusion |
| --- | --- |
| Out-of-the-loop performance problem | Mode confusion can be both a cause and a symptom of degraded situation awareness in automated systems |
| The ironies of automation | Mode confusion is a specific manifestation of the broader structural problem Bainbridge identified: increased automation complexity increasing the difficulty of the human's residual monitoring role |
| Vigilance decrement and sustained monitoring | Reduced attentional engagement during long monitoring periods increases the likelihood that a mode transition goes unnoticed |
| Situation awareness (Endsley's model) | Mode confusion represents a specific, acute failure at Endsley's Level 1 (perception) and Level 2 (comprehension) regarding automation state specifically |
| Human-automation trust calibration | Repeated automation surprises can degrade operator trust in automation, or conversely, unwarranted trust can reduce vigilance for mode transitions |

### Diagram: Mode Confusion Sequence (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 380" font-family="Helvetica, Arial, sans-serif">
<text x="425" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Automation Surprise: Mode Confusion Sequence (svg_diagram)</text>


<text x="20" y="75" font-size="12" font-weight="bold" fill="`#374151`">Automation state:</text>

<rect x="150" y="55" width="180" height="45" rx="6" fill="`#dbeafe`" stroke="`#2563eb`" stroke-width="2" />

<text x="240" y="82" text-anchor="middle" font-size="12" fill="`#1e3a8a`">Mode A (Vertical Speed)</text>

<rect x="450" y="55" width="180" height="45" rx="6" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="540" y="82" text-anchor="middle" font-size="12" fill="#78350f">Mode B (Altitude Capture)</text>
<line x1="330" y1="77" x2="445" y2="77" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<text x="388" y="65" text-anchor="middle" font-size="10" fill="#374151">auto transition</text>


<text x="20" y="175" font-size="12" font-weight="bold" fill="`#374151`">Operator's model:</text>

<rect x="150" y="155" width="480" height="45" rx="6" fill="`#dbeafe`" stroke="`#2563eb`" stroke-width="2" stroke-dasharray="6,3" />

<text x="390" y="182" text-anchor="middle" font-size="12" fill="`#1e3a8a`">Still believes Mode A (Vertical Speed) is active</text>


<line x1="390" y1="100" x2="390" y2="150" stroke="#dc2626" stroke-width="2" stroke-dasharray="4,3" />
<text x="405" y="130" font-size="11" fill="#7f1d1d" font-weight="bold">Divergence begins</text>

<rect x="150" y="240" width="220" height="50" rx="6" fill="#fee2e2" stroke="#dc2626" stroke-width="2" />
<text x="260" y="262" text-anchor="middle" font-size="12" fill="#7f1d1d">Operator inputs action</text>
<text x="260" y="278" text-anchor="middle" font-size="11" fill="#7f1d1d">expecting Mode A behavior</text>
<line x1="390" y1="200" x2="260" y2="235" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />

<rect x="450" y="240" width="220" height="50" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="560" y="262" text-anchor="middle" font-size="12" fill="#450a0a">System responds per Mode B</text>
<text x="560" y="278" text-anchor="middle" font-size="11" fill="#450a0a">— unexpected to operator</text>
<line x1="370" y1="265" x2="445" y2="265" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />

<rect x="300" y="320" width="260" height="45" rx="6" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="430" y="347" text-anchor="middle" font-size="12" fill="#581c87">"What is it doing now?" — automation surprise</text>
<line x1="560" y1="290" x2="460" y2="315" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

### Related Topics

- Out-of-the-loop performance problem
- The ironies of automation
- Situation awareness (Endsley's three-level model)
- Alarm and mode annunciation design in flight decks and control rooms
- Trust calibration in human-automation interaction
- Predictive and explainable automation interface design
- Levels of automation taxonomy (Sheridan & Verplanck; Parasuraman, Sheridan & Wickens)