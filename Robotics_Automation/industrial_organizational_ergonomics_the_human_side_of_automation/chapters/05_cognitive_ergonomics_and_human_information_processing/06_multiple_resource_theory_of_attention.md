## Multiple Resource Theory of Attention

### Definition and Scope

Multiple Resource Theory (MRT), developed by Christopher Wickens, is a model of divided attention that explains and predicts when two or more concurrently performed tasks will interfere with each other. It extends and refines earlier single-resource capacity theories of attention by proposing that cognitive processing draws on several distinct, dissociable resource pools rather than one shared undifferentiated pool, and that interference between tasks depends on whether they draw on the same or different pools rather than on total task demand alone.

### Limitations of Single-Resource Capacity Theory

Earlier capacity theories of attention treated attentional resources as a single undifferentiated pool shared across all tasks, predicting that interference between concurrent tasks should scale simply with their combined total demand regardless of task content. This prediction is empirically incomplete: experimental evidence consistently shows that two tasks of similar total difficulty can interfere very differently depending on their specific content — two tasks sharing the same modality or code interfere substantially more than two tasks of equivalent difficulty drawing on different modalities or codes. This dissociation is the core empirical motivation for a multiple-resource, rather than single-resource, account of attention.

### The Four Dimensions of Wickens' Multiple Resource Model

**Key Points**

- **Stages of processing** — perceptual/cognitive processing draws on different resources than response selection and execution; a task's early perceptual-cognitive demands and its later response-related demands are treated as dissociable
- **Perceptual modalities** — visual and auditory perception draw on separate resource pools, meaning a concurrent visual task and auditory task interfere less than two concurrent visual tasks of equivalent individual difficulty
- **Processing codes** — spatial and verbal/linguistic processing draw on separate resource pools, applying to both perceptual and central cognitive processing as well as response execution (e.g., manual/spatial responses versus vocal/verbal responses)
- **Visual channels** — a further distinction within the visual modality between focal vision (detailed pattern/object processing) and ambient vision (peripheral, motion- and orientation-sensitive processing), relevant to explaining why some concurrent visual tasks interfere less than the single "visual modality" dimension alone would predict

### The Resource Interference Principle

The model's central practical prediction is stated as a general principle: two tasks performed concurrently will interfere with each other to the degree that they compete for the same resources along these dimensions, and interfere less to the degree that they draw on separate resources. This produces a specific, testable, and design-relevant prediction: given two tasks of equal individual difficulty, restructuring one task to shift it onto a different resource dimension than the other (e.g., converting a visual alert to an auditory alert when the primary task is visually demanding) reduces dual-task interference without necessarily reducing either task's absolute difficulty.

### Illustrative Resource Conflict Examples

| Task Combination | Resource Overlap | Predicted Interference |
| --- | --- | --- |
| Reading a visual display + monitoring a visual gauge | Same modality (visual), same code (spatial/visual) | High |
| Reading a visual display + listening to a verbal radio call | Different modality (visual vs. auditory) | Lower |
| Manually steering (spatial response) + verbally reporting status | Different processing code (spatial vs. verbal) | Lower |
| Mental arithmetic (verbal/cognitive) + verbally reporting status | Same code (verbal), same stage (cognitive/response) | High |

This table illustrates the qualitative predictions of the model rather than precise quantitative interference magnitudes, which are task- and context-dependent.

### Relationship to Workload and Task Design

**Example**

Multiple Resource Theory provides the direct theoretical foundation for a widely applied workload-management design principle: when a primary task is already heavily loading one resource dimension (e.g., a visually and spatially demanding manual control task), secondary information should be delivered through a different, currently unloaded dimension (e.g., an auditory or verbal channel) rather than added to the already-loaded dimension. This principle underlies common design guidance such as:

1. Presenting auditory alerts and voice-based status updates during visually-intensive manual control tasks
2. Using spatial/tactile cues (e.g., directional vibration) for navigational guidance when the visual channel is occupied by a separate primary task
3. Avoiding stacking multiple simultaneously-demanding visual-spatial subtasks onto a single operator when task restructuring or automation could offload one subtask to a different resource dimension or to another team member

### Limitations and Boundary Conditions of the Model

Multiple Resource Theory is a qualitative, dimensional framework rather than a precisely quantitative predictive model: it correctly predicts the *direction* and general *magnitude ranking* of interference effects across many documented experimental conditions, but does not provide exact numerical interference values for arbitrary task pairs. [Inference: the model's predictive precision is best characterized as strong for qualitative/relative comparisons between task combinations, and considerably weaker for generating exact quantitative workload interference estimates in novel task combinations not directly tested in the underlying experimental literature.] Task difficulty and individual differences in resource allocation strategy also modulate observed interference beyond what the four structural dimensions alone predict.

### Multiple Resource Theory in Automated and Human-Machine Systems

MRT has substantial direct application to the design of human-automation interfaces, particularly regarding how automated systems should communicate status and alerts to a human operator engaged in a concurrent primary task:

- Automated systems generating alerts or status updates should route that information through a resource dimension not already heavily loaded by the operator's current primary task; this is a direct, common application of the resource interference principle to alarm and notification design in supervisory control environments
- Poorly designed automation interfaces that stack automation status, alerts, and primary task information all within the visual-spatial channel create avoidable resource competition, increasing the likelihood of missed or delayed automation state changes — a contributing factor to the automation mode confusion and out-of-the-loop SA challenges covered elsewhere
- In highly automated environments where the operator's primary task has shifted from active manual control (spatial/response-heavy) to supervisory monitoring (perceptual/cognitive-heavy), the resource demand profile of the human task itself changes, meaning automation interface designers must reassess which resource dimensions are actually under load rather than assuming the same channel allocation appropriate for manual control tasks remains optimal for supervisory tasks
- MRT's stages-of-processing dimension is directly relevant to automation handback/takeover design: a response-stage resource conflict (e.g., requiring a manual control input while the operator is still engaged in cognitive-stage diagnosis of an automation failure) can slow safety-critical manual takeover during automation failure events

### Diagram: Wickens' Multiple Resource Theory Structure

```mermaid
flowchart TD
    A[Multiple Resource Theory] --> B[Stages of Processing]
    A --> C[Perceptual Modalities]
    A --> D[Processing Codes]
    A --> E[Visual Channels]
    B --> B1[Perceptual/Cognitive]
    B --> B2[Response Selection/Execution]
    C --> C1[Visual]
    C --> C2[Auditory]
    D --> D1[Spatial]
    D --> D2[Verbal/Linguistic]
    E --> E1[Focal Vision]
    E --> E2[Ambient Vision]
    F[Task A Resource Demand] --> G{Shares Dimension with Task B?}
    H[Task B Resource Demand] --> G
    G -- Yes, Same Resource --> I[High Interference Predicted]
    G -- No, Separate Resources --> J[Lower Interference Predicted]
```

### Related Topics

- Sensation, perception, and attention
- Mental workload theory and measurement
- Situation awareness and Endsley's three-level model
- Human decision-making under uncertainty
- Display and alarm design principles
- Automation trust, reliance, and complacency