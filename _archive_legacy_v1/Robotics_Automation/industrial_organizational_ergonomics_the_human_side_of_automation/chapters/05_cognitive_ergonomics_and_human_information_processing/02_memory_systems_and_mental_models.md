## Memory Systems and Mental Models


### Definition and Scope

This topic covers the human memory architecture — sensory memory, working memory, and long-term memory — and how these systems combine with experience to form mental models: internal cognitive representations of how a system works that guide expectation, interpretation, and action. Memory and mental models sit downstream of the sensation/perception/attention stages within the Human Information Processing pipeline, and directly determine an operator's capacity to interpret system states and predict system behavior.

### Multi-Store Memory Architecture

**Key Points**

- **Sensory memory** — very brief (hundreds of milliseconds), high-capacity, modality-specific buffer (iconic for vision, echoic for audition) that holds raw sensory input just long enough for attentional selection to occur
- **Working memory (short-term memory)** — limited-capacity, limited-duration active workspace where information is consciously held and manipulated during ongoing tasks
- **Long-term memory** — effectively unlimited-capacity, durable storage for facts (semantic memory), personal experiences (episodic memory), and skills/procedures (procedural memory)

This three-store framework, formalized in the Atkinson-Shiffrin multi-store model, remains the foundational structure referenced in applied ergonomics even as cognitive psychology has since elaborated more nuanced sub-component models (discussed below).

### Working Memory Capacity and Structure

Working memory capacity is classically characterized as limited to approximately $7 \pm 2$ discrete items (Miller's "magic number"), though contemporary research more often cites a lower functional capacity closer to 3–4 chunks when rehearsal strategies are controlled for. [Inference: the precise numeric capacity figure remains debated in the literature and is sensitive to measurement methodology and chunking strategy, so both figures are commonly cited depending on source.]

**Chunking** — the strategy of grouping individual information units into larger meaningful units — effectively increases functional working memory capacity by reducing the number of discrete items that must be held, and is a key mechanism underlying expert performance differences in domains requiring rapid information retention (e.g., experienced operators recalling complex system states more effectively than novices, not through larger raw capacity but through more efficient chunking based on domain expertise).

Baddeley's multi-component working memory model decomposes working memory into distinct subsystems:

1. **Phonological loop** — temporary storage and rehearsal of verbal/acoustic information
2. **Visuospatial sketchpad** — temporary storage and manipulation of visual and spatial information
3. **Central executive** — supervisory attentional control system coordinating the subsystems and managing task-switching
4. **Episodic buffer** (later addition) — integrates information across subsystems and links to long-term memory into a unified multimodal representation

The separation between the phonological loop and visuospatial sketchpad provides the theoretical basis for Multiple Resource Theory's prediction that concurrent verbal and spatial tasks interfere less than two concurrent tasks drawing on the same subsystem.

### Long-Term Memory Structure

| Memory Type | Content | Example in Work Context |
| --- | --- | --- |
| Semantic memory | General facts and conceptual knowledge | Knowing a control panel's standard layout convention |
| Episodic memory | Personally experienced events tied to specific time/context | Recalling a specific past equipment failure incident |
| Procedural memory | Skills and action sequences, often not fully verbalizable | Trained motor sequences for operating machinery |

Procedural memory formation underlies the transition from effortful, attention-demanding novice performance to fast, low-effort automatic expert performance (see: skill-based, rule-based, and knowledge-based behavior, Rasmussen's SRK framework), a distinction with direct implications for training design and error analysis.

### Mental Models

**Key Points**

- **Mental model** — an internal cognitive representation of how a system's components relate and behave, used to explain past system behavior, predict future system behavior, and guide interaction/troubleshooting
- Mental models are inherently incomplete, simplified, and sometimes technically incorrect approximations of the actual system, yet remain functionally useful as long as they support successful prediction within the operator's typical range of interaction
- **Mental model mismatch** — occurs when an operator's internal model diverges from actual system behavior, commonly arising when automated or complex systems behave in ways inconsistent with the operator's simplified expectations, and is a well-documented contributor to operator confusion and error during unexpected system states

### Mental Model Development and Training Implications

**Example**

Effective mental model formation is a designed training and interface outcome, not merely a passive byproduct of experience:

1. **Conceptual/system training** — providing an accurate, appropriately-abstracted explanation of underlying system logic (rather than only surface-level procedural steps) supports more robust mental model formation that generalizes to novel or unexpected situations
2. **Consistent system behavior** — automated systems that behave predictably and consistently with their documented logic support accurate mental model calibration; systems with inconsistent or context-dependent automated behavior (mode-dependent logic) are a well-documented source of mental model breakdown
3. **Feedback and observability** — interfaces that make internal system state and reasoning visible (rather than opaque) allow operators to continuously verify and correct their mental model against actual system behavior
4. **Simulator and scenario-based training** — exposing operators to edge cases and failure modes during training builds a more complete mental model than exposure limited to normal operating conditions alone

### Memory, Mental Models, and Automated Systems

Automation introduces specific memory and mental-model challenges distinct from manual system operation:

- **Automation mode confusion** — a well-documented failure mode in which an operator's mental model of which automated mode is currently active diverges from the system's actual active mode, particularly in systems with multiple interacting automation levels or context-dependent mode transitions; this is a mental model mismatch problem rather than a raw memory capacity problem
- Reduced active manual engagement in supervisory control roles provides fewer opportunities for the repeated hands-on rehearsal that traditionally consolidates procedural memory, a factor implicated in **skill decay** for infrequently-exercised manual override procedures
- Long-term memory retrieval of rarely-used emergency or manual override procedures can be degraded by infrequent practice despite adequate initial training, motivating recurrent simulator-based refresher training specifically for automation failure scenarios
- Complex automated systems place elevated demands on accurate mental model formation precisely because their internal logic is less directly observable than manually-operated equipment, making the feedback/observability design principle above particularly consequential in automation interface design

### Diagram: Memory Systems Architecture

```mermaid
flowchart LR
    A[Sensory Input] --> B[Sensory Memory]
    B -->|Attended Information| C[Working Memory]
    C -->|Phonological Loop| C
    C -->|Visuospatial Sketchpad| C
    C -->|Central Executive Control| C
    C <-->|Encoding and Retrieval| D[Long-Term Memory]
    D --> E[Semantic Memory]
    D --> F[Episodic Memory]
    D --> G[Procedural Memory]
    D --> H[Mental Models]
    H -.guides interpretation of.-> A
```

### Related Topics

- Sensation, perception, and attention
- Decision-making and judgment under uncertainty
- Situation awareness in complex systems
- Skill-based, rule-based, and knowledge-based behavior (Rasmussen's SRK framework)
- Automation mode confusion and mode awareness
- Training design and simulator-based skill retention