## Usability Heuristics and Design Guidelines


### Overview

Usability heuristics are broad, empirically informed rules of thumb used to evaluate and guide interface design without requiring extensive user testing for every design decision. They provide a fast, low-cost method for identifying usability problems (**heuristic evaluation**) and a shared vocabulary for interface critique. Within Industrial and Organizational Ergonomics, usability heuristics complement the more mechanistic display/control design principles by addressing higher-level interaction quality: how understandable, forgiving, and efficient an interface is for a human operator across a full range of use, error, and recovery scenarios.

### Usability Defined

The ISO 9241-11 standard defines usability as the extent to which a product can be used by specified users to achieve specified goals with **effectiveness**, **efficiency**, and **satisfaction** in a specified context of use.

- **Effectiveness**: accuracy and completeness with which users achieve goals.
- **Efficiency**: resources (time, effort) expended relative to effectiveness achieved.
- **Satisfaction**: freedom from discomfort and positive attitudes toward use.

**Key Points**

- Usability is context-dependent — a design usable for expert operators in a control room may be unusable for occasional users, and vice versa.
- Usability is distinct from, but related to, **user experience (UX)**, which additionally encompasses emotional and hedonic responses beyond task performance.

### Nielsen's Ten Usability Heuristics

Jakob Nielsen's ten heuristics (1994), developed and refined from a broader set of usability principles through empirical factor analysis of real usability problems, remain the most widely taught and applied heuristic set in interface design.

1. **Visibility of system status**: The system should always keep users informed about what is happening through appropriate, timely feedback.
2. **Match between system and the real world**: The system should speak the users' language, using familiar words, phrases, and concepts rather than system-oriented terms, and follow real-world conventions.
3. **User control and freedom**: Users need a clearly marked "emergency exit" to leave an unwanted state without having to go through an extended process; support undo and redo.
4. **Consistency and standards**: Users should not have to wonder whether different words, situations, or actions mean the same thing; follow platform and industry conventions.
5. **Error prevention**: Design to prevent problems from occurring in the first place, either through careful design that eliminates error-prone conditions or by presenting a confirmation option before committing to a consequential action.
6. **Recognition rather than recall**: Minimize memory load by making objects, actions, and options visible; the user should not have to remember information from one part of the interface to another.
7. **Flexibility and efficiency of use**: Accelerators (unseen by novice users) may speed up interaction for expert users, so the system can cater to both inexperienced and experienced users.
8. **Aesthetic and minimalist design**: Interfaces should not contain irrelevant or rarely needed information, since every extra unit of information competes with relevant units and diminishes their relative visibility.
9. **Help users recognize, diagnose, and recover from errors**: Error messages should be expressed in plain language, precisely indicate the problem, and constructively suggest a solution.
10. **Help and documentation**: Even though it is better if the system can be used without documentation, it may be necessary to provide help and documentation, which should be easy to search, focused on the user's task, and not too large.

```mermaid
flowchart TD
    A[Nielsen's 10 Heuristics] --> B[Visibility of system status]
    A --> C[Match with real world]
    A --> D[User control and freedom]
    A --> E[Consistency and standards]
    A --> F[Error prevention]
    A --> G[Recognition over recall]
    A --> H[Flexibility and efficiency]
    A --> I[Aesthetic minimalist design]
    A --> J[Recognize/diagnose/recover from errors]
    A --> K[Help and documentation]
```

### Heuristic Evaluation as a Method

Heuristic evaluation is a discount usability inspection method in which multiple independent evaluators examine an interface against a heuristic set, individually list violations, and then aggregate findings.

**Procedure:**

1. Select a heuristic set appropriate to the domain (Nielsen's general-purpose set, or a domain-specific set — see below).
2. Recruit **3-5 evaluators** — Nielsen's research found that this number identifies a large majority of usability problems at a reasonable cost, since any single evaluator misses a substantial fraction of problems and returns diminish sharply beyond about five evaluators.
3. Each evaluator independently inspects the interface at least twice (first pass for overall flow, second pass focused on detail) and records violations with a heuristic reference and severity rating.
4. Findings are aggregated and deduplicated; the evaluation team or a rating panel assigns severity (commonly on a 0-4 scale from "not a problem" to "usability catastrophe").
5. Violations are prioritized for remediation based on severity, frequency, and cost of fix.

**Key Points**

- Heuristic evaluation is faster and cheaper than formal usability testing but does not substitute for testing with representative users, since evaluators may miss problems that only manifest for a specific user population or specific real-world context of use.
- Evaluators without domain expertise in the specific application area tend to find fewer and less severe usability problems than evaluators with relevant domain knowledge — a particularly important caveat in specialized industrial or safety-critical interfaces.

### Severity Rating Scale (Common Convention)

| Rating | Meaning |
| --- | --- |
| 0 | Not a usability problem |
| 1 | Cosmetic problem only — fix if extra time available |
| 2 | Minor usability problem — low priority |
| 3 | Major usability problem — high priority to fix |
| 4 | Usability catastrophe — imperative to fix before release |

### Other Foundational Heuristic and Guideline Sets

#### Shneiderman's Eight Golden Rules of Interface Design

A closely related set emphasizing consistency, shortcuts for frequent users, informative feedback, designing dialogs to yield closure, error prevention with simple error handling, easy reversal of actions, support for internal locus of control (users should feel in charge of the interface, not the reverse), and reduction of short-term memory load.

#### Gerhardt-Powals' Cognitive Engineering Principles

A heuristic set derived explicitly from cognitive engineering research (rather than general usability practice), tailored toward complex, high-workload, safety-critical systems such as process control and command-and-control displays. Principles include: automate unwanted workload while retaining meaningful human control; reduce uncertainty in displayed data; fuse and present data at the level of abstraction relevant to the operator's goal rather than raw low-level values; and present new information within the operator's existing structure of knowledge and expectations. [Inference] This heuristic set is applied less broadly outside specialized human factors practice than Nielsen's general-purpose set, but it is directly relevant wherever the display/control principles of ecological interface design and abstraction hierarchies (covered separately) are being evaluated.

#### ISO 9241-110 Dialogue Principles

An international standard defining seven principles for the design of interactive systems: suitability for the task, self-descriptiveness, conformity with user expectations, learnability, controllability, error tolerance, and suitability for individualization. This standard is frequently referenced in regulated or safety-critical industries where formal standards conformance (rather than a general heuristic set) is required for certification or audit purposes.

### Domain-Specific and Extended Heuristic Sets

Beyond general-purpose interface heuristics, specialized heuristic sets have been developed for contexts where Nielsen's general set under-specifies domain-critical concerns:

- **Heuristics for safety-critical/industrial control systems**: emphasize alarm management, mode awareness, and graceful degradation under partial system failure — directly overlapping with display/control design principles and ecological interface design.
- **Heuristics for mobile and touch interfaces**: address gesture discoverability, thumb-reachability zones, and interruption tolerance.
- **Heuristics for automation and AI-assisted interfaces**: increasingly emphasize appropriate trust calibration, explainability of automated recommendations, and clear indication of automation confidence/uncertainty — an active extension area as human-AI teaming becomes more prevalent (see History of Human-Machine Systems Design).

### Applying Heuristics to Automation and Control-Room Interfaces

Usability heuristics translate directly into the automation design concerns central to this course's broader theme:

- **Visibility of system status** directly addresses the **out-of-the-loop performance problem**: an automated system's current mode, confidence, and recent actions must be visible, or the operator's situation model will drift from actual system state — a primary contributor to mode confusion incidents.
- **User control and freedom** maps onto the requirement that automated systems preserve meaningful **override authority** and an accessible path back to manual control, consistent with the Levels of Automation framework's concern for maintaining appropriate human authority.
- **Error prevention and recovery heuristics** apply directly to automation-assisted decision support: interfaces should make it easy to detect when an automated recommendation is based on stale, low-confidence, or out-of-distribution data, and provide clear recovery paths rather than presenting recommendations with unwarranted apparent certainty.
- **Match between system and the real world** underlies the principle (shared with ecological interface design) that automated system displays should be framed in terms familiar to the operator's mental model of the task, not merely in terms of the underlying algorithm's internal representation.

### Limitations of Heuristic Methods

- Heuristic evaluation identifies **potential** usability problems based on expert judgment; it does not measure actual user performance, error rates, or time-on-task, and findings should be validated with representative-user testing wherever feasible, especially for safety-critical systems.
- General-purpose heuristic sets (Nielsen, Shneiderman) were developed primarily from general-purpose software and web interface usability problems; applying them without domain adaptation to specialized industrial, medical, or command-and-control interfaces can miss context-specific failure modes that a domain-tailored heuristic set (e.g., Gerhardt-Powals) would catch.
- Evaluator disagreement and inconsistent severity ratings are a documented limitation of the method, reinforcing the recommendation to aggregate across multiple independent evaluators rather than relying on a single reviewer's judgment.

### Related Topics / Next Steps

- ISO 9241 standards series and formal usability conformance testing
- Ecological Interface Design and abstraction-hierarchy-based displays
- Mode confusion and automation transparency
- Trust calibration and explainability in human-AI interfaces
- User testing methodologies (think-aloud usability testing, A/B testing) as a complement to heuristic evaluation
- Cognitive walkthrough as an alternative inspection method