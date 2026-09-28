## The Fitts List and the MABA-MABA Framework

### Historical Origin

**Key Points**

- The framework originates from a 1951 U.S. Air Force-sponsored report authored under the direction of Paul Fitts, titled *Human Engineering for an Effective Air-Navigation and Traffic-Control System*, produced by a panel tasked with recommending function allocation between human operators and automated equipment in air traffic control systems.
- The resulting comparative table of human versus machine capabilities became known informally as the **"Fitts List"** and is widely regarded as the founding document of systematic function allocation methodology in human factors engineering.
- The acronym **MABA-MABA** ("Men Are Better At / Machines Are Better At") was coined later as a colloquial shorthand for the Fitts List approach, capturing its core logic of allocating each task function to whichever agent — human or machine — possesses a comparative performance advantage for that specific function.

### Core Method

The Fitts List method proceeds by:

1. Decomposing a system's overall task into discrete functions.
2. For each function, comparing intrinsic human capabilities against intrinsic machine capabilities of the era.
3. Allocating each function to the agent (human or machine) with the superior capability profile for that function.

This produces a **static, capability-based allocation** — a design decision made once, at system design time, based on stable generalizations about what each type of agent does well.

### The Original Fitts List Content

**Key Points**

- **Humans were judged superior at**: detecting small amounts of visual, auditory, or chemical energy; perceiving patterns and generalizing from them; detecting unexpected or rare events; exercising judgment in novel or ambiguous situations; adapting flexible procedures to changing circumstances; and drawing on accumulated experience to improvise.
- **Machines were judged superior at**: responding quickly to control signals; applying great force smoothly and precisely; performing repetitive tasks reliably without fatigue; storing and recalling large quantities of information with high fidelity; performing rapid and accurate computation; and operating for extended periods without performance decrement.

### Comparative Table (Original Formulation, Paraphrased)

| Function Category | Human Advantage | Machine Advantage |
| --- | --- | --- |
| Sensing | Detects low-intensity or unexpected stimuli; broad sensory range | Detects stimuli outside human sensory range (e.g., radiation, ultrasonic) |
| Perception | Pattern recognition, generalization from sparse data | High-speed, high-volume signal processing |
| Memory | Flexible, associative, contextual recall | Large-capacity, high-fidelity, exact recall |
| Reasoning | Inductive reasoning, judgment under uncertainty | Deductive reasoning, rapid deterministic computation |
| Response | Adaptable, improvisational | Fast, forceful, precise, repeatable |
| Endurance | Subject to fatigue, vigilance decrement | No fatigue; consistent over long duration |

### Critiques of the Framework

**Key Points**

- **Static allocation problem**: The Fitts List treats function allocation as a one-time design decision based on fixed generalizations, whereas actual task demands, operator state (fatigue, workload), and machine capability often vary dynamically during operation — a limitation that motivated the later development of **adaptive** and **dynamic function allocation** approaches.
- **Comparison-based rather than complementarity-based logic**: Critics (notably identified in later human factors literature, including work associated with Kirlik and others) argue the Fitts List implicitly assumes humans and machines perform the *same* function independently and competitively, rather than asking how the two agents might work *together* in a joint cognitive system to achieve a function neither could perform as well alone.
- **Rapid obsolescence of the machine side of the comparison**: Because machine capability has advanced enormously since 1951 (particularly in pattern recognition and statistical inference via machine learning), several tasks originally allocated to humans under the Fitts List (pattern detection, some judgment-adjacent classification tasks) are now credible candidates for machine allocation — the list's *method* remains influential, but its literal content is dated.
- **Neglect of human factors beyond raw capability**: The original framework does not systematically address workload, situational awareness, trust, or the second-order effects of automation on human skill retention (e.g., the "ironies of automation" concern), which later frameworks (Sheridan-Verplank Levels of Automation, Parasuraman-Sheridan-Wickens model) were developed to incorporate.
- [Inference] Despite these critiques, the Fitts List is broadly credited in the human factors literature as the historical starting point from which more nuanced function allocation frameworks were developed, rather than as a currently sufficient stand-alone allocation method.

### Relationship to Later Frameworks

```mermaid
flowchart TD
    A[Fitts List / MABA-MABA, 1951] --> B[Static capability-comparison allocation]
    B --> C[Critiques: static, competitive not complementary, dated machine baseline]
    C --> D[Sheridan-Verplank Levels of Automation, 1978]
    D --> E[Parasuraman-Sheridan-Wickens 4-stage LOA Model, 2000]
    C --> F[Dynamic / Adaptive Function Allocation]
```

**Key Points**

- The **Sheridan-Verplank Levels of Automation** scale (1978) and its extension by **Parasuraman, Sheridan, and Wickens (2000)** can be understood as direct successors to the Fitts List tradition: rather than a binary human-or-machine allocation per function, these frameworks introduce graduated levels of automation *within* each of the four functional stages (information acquisition, information analysis, decision selection, action implementation), allowing partial or shared allocation rather than an all-or-nothing assignment.
- **Dynamic and adaptive function allocation** approaches extend the framework further by allowing the human-machine allocation to shift in real time based on context — operator workload, system confidence, or task criticality — directly addressing the "static allocation" critique of the original Fitts List.

### Worked Example: Air Traffic Control Function Allocation

Applying Fitts List logic to a modern air traffic control (ATC) context illustrates both the framework's continued relevance and its limitations:

| Function | 1951 Fitts List Allocation | Modern Practice |
| --- | --- | --- |
| Detecting aircraft position | Human (radar scope observation) | Machine (automated radar/ADS-B tracking) — capability shift since 1951 |
| Conflict detection (predicting potential collisions) | Human judgment | Hybrid: automated conflict-alert algorithms flag candidates; human controller confirms and resolves — an augmentation-style joint allocation not captured by the original binary framework |
| Issuing control instructions | Human (voice communication, judgment) | Predominantly human, reflecting continued human advantage in flexible judgment and accountability — allocation largely unchanged from 1951 |
| Data recording and retrieval | Human (paper strips, historically) | Machine (digital flight data processing) — capability shift since 1951 |

This example shows that some 1951 allocations remain stable (judgment-heavy control instruction issuance), some have shifted entirely toward machines as technology matured (position tracking, data recording), and some now require a joint/shared allocation pattern (conflict detection) that the original binary Fitts List structure cannot represent.

### Conclusion

The Fitts List and its MABA-MABA shorthand represent the foundational method of systematic function allocation in human factors engineering: comparing intrinsic human and machine capabilities function-by-function to guide design. While its specific 1951 content is dated and its static, binary, competitive framing has been substantially critiqued and extended by later Levels of Automation and adaptive allocation frameworks, it remains the conceptual starting point from which the modern function-allocation literature in Industrial & Organizational Ergonomics developed.

**Related Topics**

- Sheridan-Verplank Levels of Automation scale (1978)
- Parasuraman-Sheridan-Wickens four-stage automation model (2000)
- Dynamic and adaptive function allocation
- Joint cognitive systems theory (Hollnagel and Woods)
- Complementarity-based approaches to human-machine task allocation