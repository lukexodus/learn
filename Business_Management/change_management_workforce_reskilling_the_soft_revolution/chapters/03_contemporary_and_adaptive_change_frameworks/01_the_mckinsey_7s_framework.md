## The McKinsey 7-S Framework

### Overview

The McKinsey 7-S Framework is an organizational alignment model developed in the late 1970s by consultants Robert Waterman, Tom Peters, and Julien Phillips while working at McKinsey & Company, with conceptual input from Richard Pascale and Anthony Athos. It was later popularized in Peters and Waterman's 1982 book *In Search of Excellence*. Unlike the individual- or emotion-focused models covered under classical change theory (ADKAR, Bridges', Kübler-Ross, Satir), the 7-S Framework operates at the **organizational design level**, diagnosing whether seven internal elements of a company are mutually reinforcing or working against each other. Its core premise is that organizational effectiveness — and the success of any change initiative — depends not on optimizing any single element in isolation, but on the alignment among all seven.

### The Seven Elements

The framework divides its seven elements into two categories: **Hard S's**, which are more tangible, formally documented, and directly controllable by management; and **Soft S's**, which are less tangible, harder to define precisely, and more culturally embedded.

**Hard S's**

- **Strategy** — The plan for building and sustaining competitive advantage; the organization's response to changes in its external environment (market, competitors, regulation).
- **Structure** — The organizational chart and reporting relationships; how the company is divided (by function, geography, product line) and how authority and information flow.
- **Systems** — The formal and informal procedures, processes, and workflows that govern daily operations — budgeting systems, IT systems, performance management processes, communication channels.

**Soft S's**

- **Shared Values** (originally called "Superordinate Goals") — The core beliefs and organizational culture that guide member behavior; positioned at the center of the model because it is treated as the element that most influences and is influenced by all the others.
- **Skills** — The actual capabilities and competencies that exist within the organization and its employees, as distinct from stated competencies on paper.
- **Style** — The leadership approach and cultural norms of behavior, particularly how senior management actually behaves (as opposed to what is officially stated), including decision-making style and management culture.
- **Staff** — The people dimension: headcount, demographics, recruitment, development, and how employees are trained, motivated, and retained.

```mermaid
flowchart TD
    SV["Shared Values (svg_diagram)<br/>(center)"]
    ST["Strategy"]
    STR["Structure"]
    SY["Systems"]
    SK["Skills"]
    STY["Style"]
    SF["Staff"]

    SV --- ST
    SV --- STR
    SV --- SY
    SV --- SK
    SV --- STY
    SV --- SF
    ST --- STR
    STR --- SY
    SY --- SK
    SK --- STY
    STY --- SF
    SF --- ST

    style SV fill:#fef9c3,stroke:#713f12,stroke-width:3px
    style ST fill:#dbeafe,stroke:#1e3a8a
    style STR fill:#dbeafe,stroke:#1e3a8a
    style SY fill:#dbeafe,stroke:#1e3a8a
    style SK fill:#dcfce7,stroke:#14532d
    style STY fill:#dcfce7,stroke:#14532d
    style SF fill:#dcfce7,stroke:#14532d
```

*(Note: the standard 7-S diagram is typically rendered as a hexagonal web with Shared Values at the center connecting to all six other elements, and the six outer elements also interconnected — the graph above approximates this fully-connected structure in linear diagram form.)*

### Key Points

- **No hierarchy of importance in principle**: unlike models that sequence elements (e.g., ADKAR's gated order), the 7-S Framework treats all seven elements as interdependent — a change in one is expected to require adjustment in the others to maintain alignment.
- **Hard S's are easier to change; Soft S's are harder but often decisive**: Strategy, Structure, and Systems can often be redesigned relatively quickly through formal decisions, whereas Shared Values, Skills, Style, and Staff typically require sustained effort and are frequently the actual point of failure in change initiatives that focus only on the Hard S's.
- **Diagnostic, not prescriptive**: the framework does not tell an organization what its strategy or structure *should* be; it is used to assess whether the current or proposed configuration of all seven elements is internally consistent.
- **Originally developed to critique overreliance on strategy and structure alone**: the framework's core contribution at the time was arguing that many organizational effectiveness problems stemmed from ignoring the Soft S's, not from strategic or structural flaws alone.

### Using 7-S for Change Management

In a change management context, the 7-S Framework is most commonly used as a **gap analysis tool**: mapping the current-state configuration of all seven elements, defining the desired future-state configuration implied by the change, and identifying where misalignments exist that could undermine the change.

| Step | Activity |
| --- | --- |
| 1. Map current state | Document the existing configuration of all seven elements as they actually function (not as officially documented) |
| 2. Define future state | Describe the target configuration implied by the change initiative (e.g., a new Strategy implies what Structure, Systems, Skills, etc.) |
| 3. Identify gaps | Compare current vs. future state per element; flag elements that are inconsistent with the target Strategy |
| 4. Sequence interventions | Prioritize closing gaps in elements most likely to block the change, often starting with Skills and Systems since they are common bottlenecks |
| 5. Re-assess alignment | Periodically re-map all seven elements, since changing one (e.g., Structure) often creates new misalignments elsewhere (e.g., Systems, Staff) |

### Example

A retail company decides to shift its **Strategy** from primarily in-store sales to an omnichannel (in-store + e-commerce + mobile) model.

- **Structure**: The current structure has separate, siloed reporting lines for "Retail Operations" and "Digital," which conflicts with an omnichannel strategy requiring unified customer experience decisions — a **misalignment** requiring structural redesign (e.g., merging into a single "Customer Experience" division).
- **Systems**: Inventory management systems currently do not support real-time stock visibility across online and in-store channels — a **misalignment** requiring a systems/IT investment before the strategy can function operationally.
- **Skills**: Store staff have deep product knowledge but limited digital fulfillment experience (e.g., handling buy-online-pickup-in-store) — a **gap** requiring retraining.
- **Staff**: The organization currently has minimal e-commerce operations headcount relative to the scale the new strategy requires — a **gap** requiring hiring or reallocation.
- **Style**: Store managers are accustomed to autonomous, location-specific decision-making, while an omnichannel model requires more centralized, data-driven coordination — a potential **cultural friction point**.
- **Shared Values**: If the organization's stated values emphasize "personal, in-store customer relationships" without evolving to also value digital convenience, messaging around the new strategy may conflict with deeply held cultural identity — a **Soft S risk** that, left unaddressed, can quietly undermine adoption even if Structure and Systems are fixed.

This example illustrates the framework's central claim: fixing Structure and Systems alone (the Hard S's) would likely be insufficient if Skills, Staff, Style, and Shared Values remain misaligned with the new Strategy.

### Comparison with Classical Individual-Focused Models

| Dimension | McKinsey 7-S | ADKAR | Kotter's 8-Step Model |
| --- | --- | --- | --- |
| Level of analysis | Whole-organization design and alignment | Individual adoption | Organization-wide leadership sequencing |
| Primary use | Diagnosing structural/cultural misalignment | Diagnosing individual adoption barriers | Sequencing leadership actions and momentum |
| Time orientation | Point-in-time snapshot comparison (current vs. future state) | Progressive individual milestones over the change timeline | Sequential phases over the initiative's lifecycle |
| Output | Alignment gap analysis across 7 elements | Barrier score per individual/group per element | Named leadership actions per step |

[Inference] Because the 7-S Framework identifies *what* is misaligned at the organizational-design level but does not itself prescribe *how* to bring individuals through the adoption process, it is commonly used as an upstream diagnostic — informing what the change program needs to address — before applying individual- or team-level models such as ADKAR or Bridges' Transition Model to manage the human adoption process for the specific gaps identified.

### Common Pitfalls

- **Focusing only on Hard S's**: Redesigning Strategy, Structure, and Systems while neglecting Shared Values, Style, Skills, and Staff is one of the framework's most cited failure patterns, since misalignment in the Soft S's frequently causes change initiatives to stall even when the Hard S's are well executed.
- **Treating the current-state map as aspirational rather than honest**: Since Style and Shared Values in particular describe how the organization *actually* behaves rather than official policy, an inaccurate or overly favorable current-state assessment undermines the entire gap analysis.
- **One-time use rather than iterative reassessment**: Because changing one element frequently creates ripple effects in others, treating the 7-S analysis as a single upfront exercise rather than revisiting it periodically can leave later-emerging misalignments undetected.
- **Applying it at too granular a level**: The framework is designed for organizational or business-unit-level diagnosis; applying it to assess a single individual's readiness conflates its intended scope with tools like ADKAR that are purpose-built for that level.

**Related Topics**

- Comparing and Selecting Change Models by Context
- Kotter's 8-Step Change Model
- Organizational culture assessment and diagnostics
- Organizational design and structural realignment
- The ADKAR Model and the Prosci Methodology
- Change readiness assessments