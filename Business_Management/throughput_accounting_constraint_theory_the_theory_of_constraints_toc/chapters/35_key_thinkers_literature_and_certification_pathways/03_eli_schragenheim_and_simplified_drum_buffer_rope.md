## Eli Schragenheim and Simplified Drum Buffer Rope


### Overview and Background

Eli Schragenheim is an international management educator, author, and consultant who has worked with organizations across the public sector, industrial, high-tech, and start-up fields worldwide. He joined Dr. Eliyahu M. Goldratt in 1985 and subsequently taught, spoke at conferences, and consulted globally on the Theory of Constraints. His body of published work traces a progression closely tied to the evolution of TOC's production-scheduling methodology, from his first book, *Management Dilemmas* (1998), which examined problematic management situations through rigorous analysis, through his collaboration with H. William Dettmer on *Manufacturing at Warp Speed*, to his most recent book, *Throughput Economics – Making Good Management Decisions*, co-authored with Henry Camp and Rocco Surace and published in July 2019.

**Key Points**

- Schragenheim is credited as a primary developer of Simplified Drum-Buffer-Rope (S-DBR), a variation on the original Drum-Buffer-Rope (DBR) production-planning methodology.
- His authorship spans both academic/handbook contributions — such as Chapter 9, "From DBR to Simplified-DBR for Make-to-Order," in the *Theory of Constraints Handbook* (McGraw-Hill Professional, 2010) — and book-length treatments co-authored with other TOC practitioners.
- He co-authored *Supply Chain Fulfillment at Warp Speed* (2009, Auerbach Publications) with H. William Dettmer and J. Wayne Patterson, whose contents move sequentially through traditional DBR, an overview of S-DBR, enhancements to S-DBR, and applications to make-to-availability and make-to-stock environments.

### Why Simplified DBR Was Developed

```mermaid
flowchart TD
    A[Traditional DBR: detailed schedule built at the constraint - the Drum] --> B[Requires ongoing, detailed scheduling of the capacity-constrained resource]
    B --> C[Scheduling complexity and maintenance burden increase, especially in make-to-order environments with high product-mix variability]
    A --> D[S-DBR alternative developed by Schragenheim and collaborators]
    D --> E[Challenges the need to schedule the constraint in detail and to maintain a dedicated constraint buffer]
    E --> F[Monitors planned load instead - the total load on the weakest link relative to available capacity]
    F --> G[Order due dates set using a single, simpler buffer relative to the full production lead time]
    G --> H[Buffer management still used to monitor flow and trigger expediting via green/yellow/red status]
```

**Key Points**

- S-DBR challenges the requirement, present in traditional DBR, to schedule the constraint (or capacity-constrained resource, CCR) in detail and to maintain a dedicated constraint buffer protecting that specific resource.
- Instead, S-DBR monitors the planned load — the total load placed on the weakest link in the system — to ensure the CCR has adequate capacity to handle all demand within required due dates, without requiring a fully detailed constraint schedule.
- Both traditional DBR and S-DBR rely on buffer management to continuously monitor and maintain flow through the production process.

### Core Components of Simplified DBR

| Traditional DBR Element | Simplified DBR Treatment |
| --- | --- |
| Detailed schedule at the constraint (Drum) | Detailed constraint scheduling not required; the constraint's due-date commitments are managed via planned load instead |
| Constraint (CCR) time buffer | Replaced conceptually by monitoring planned load and, in later refinements, by managing overall order lead time via a single buffer |
| Rope (material release paced to constraint consumption) | Retained in modified form, tied to the simplified due-date-setting logic rather than a detailed constraint schedule |
| Make-to-stock environments | A later refinement uses a single stock buffer rather than time buffers, according to more recent S-DBR development |

**Key Points**

- The planned load concept — tracking total load on the weakest link — allows S-DBR to manage production even when a capacity-constrained resource is genuinely and heavily active, without the overhead of detailed CCR scheduling.
- According to more recent presentations of the methodology, a distinct approach to managing make-to-stock environments has been developed that dispenses with time buffers in favor of a single stock buffer.
- [Unverified] Presentations describing S-DBR's evolution note that "some new concepts have been added in the last 6-7 years" relative to the original approach, but the precise dates of each individual refinement are not consistently specified across available sources, so this reference cannot confirm an exact chronology of every incremental change.

### Institutional Adoption

**Key Points**

- According to Goldratt Consulting materials, Simplified DBR is described as the official choice of Goldratt Consulting for managing production, in preference to the original, more detailed DBR methodology.
- S-DBR is taught as part of introductory TOC supply-chain curricula alongside the Five Focusing Steps, buffer management, planned-load concepts, make-to-availability, replenishment, and virtual buffers.

### Relationship to the Broader Development of TOC Methodology

| TOC Development Stage | Corresponding Methodology |
| --- | --- |
| Original Thinking Processes | Current Reality Tree, Evaporating Cloud, Future Reality Tree (Goldratt's foundational tools) |
| Project management extension | Critical Chain Project Management (CCPM) |
| Production scheduling refinement | Simplified Drum-Buffer-Rope (S-DBR), succeeding traditional DBR |
| Replenishment/distribution extension | Refinement of replenishment solutions, connecting to retail and distribution applications |
| Holistic integration | Concepts described in some TOC educational materials as moving toward a "viable-vision" framework, informed partly by *Necessary But Not Sufficient*'s treatment of software's role |

**Key Points**

- One TOC-focused educational presentation frames S-DBR's development as occurring alongside CCPM as a parallel operational refinement stemming from the original Thinking Processes, subsequently feeding into replenishment-solution development and broader integration efforts.
- Schragenheim's collaboration with Dettmer connects S-DBR's development directly to Dettmer's own systematization work on the Logical Thinking Process and the Prerequisite Tree/CCPM integration described elsewhere in this curriculum.

### Illustrative Comparison: DBR vs. S-DBR in a Make-to-Order Context

| Aspect | Traditional DBR | Simplified DBR |
| --- | --- | --- |
| Constraint scheduling | Detailed, resource-by-resource schedule built at the CCR | Constraint not scheduled in detail; managed via planned load monitoring |
| Buffer type protecting the constraint | Dedicated constraint (time) buffer | Managed through overall lead-time buffer and planned-load tracking rather than a discrete constraint buffer |
| Complexity of implementation | Higher — requires maintaining and updating a detailed constraint schedule as orders change | Lower — reduces the scheduling maintenance burden, particularly suited to make-to-order environments with variable product mix |
| Applicability | Environments where a stable, well-defined CCR benefits from explicit sequencing | Chapter 9 of the *Theory of Constraints Handbook* specifically addresses adapting S-DBR for make-to-order production |

### Conclusion

Eli Schragenheim's central methodological contribution, developed in collaboration with H. William Dettmer and others, is Simplified Drum-Buffer-Rope — a refinement of Goldratt's original DBR that removes the requirement for detailed constraint scheduling and a dedicated constraint buffer in favor of planned-load monitoring and simplified buffer management, reducing implementation complexity particularly in make-to-order environments, while remaining structurally continuous with DBR's core drum-buffer-rope logic and buffer-management discipline.

**Related Topics**

- Drum-Buffer-Rope scheduling mechanics and buffer types
- Common scheduling and buffer sizing mistakes
- H. William Dettmer and the Logical Thinking Process
- Necessary But Not Sufficient and technology adoption
- Isn't It Obvious and retail replenishment logic