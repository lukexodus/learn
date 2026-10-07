## Compositional Verification


### Overview

Compositional verification is the strategy of establishing correctness properties for a large system by verifying its individual components separately, against explicit specifications of what each component assumes about its environment and what it guarantees in return, and then formally combining these separately-established results to conclude a system-level property — without ever constructing or exploring the full joint state space of the composed system at once. While the assume-guarantee reasoning pattern was introduced briefly under State Space Explosion and Abstraction Techniques as one mitigation technique among several, this topic develops compositional verification in full structural depth: its formal proof rules, the specific soundness challenges circular reasoning introduces, the alternative compositional styles beyond pure assume-guarantee, and its distinctive practical fit for the modular, message-passing architectures characteristic of robotic systems.

### Why Compositional Verification Is Necessary

As established repeatedly across this chapter — under Principles of Model Checking, State Space Explosion and Abstraction Techniques, and Bounded Model Checking — the state space of a composed system grows multiplicatively with the number of concurrently interacting components, even when abstraction, partial order reduction, or bounded search techniques are applied to the *composed* model. Compositional verification addresses this at a structural level distinct from those techniques: rather than making the joint state space more tractable to explore, it avoids constructing the joint state space at all, verifying each component against a much smaller, individually scoped state space.

```mermaid
graph TD
    A["Monolithic Verification:<br/>construct full joint state space of<br/>Components 1, 2, ..., N together"] --> B["State space size multiplies<br/>across all N components"]
    C["Compositional Verification:<br/>verify each component separately<br/>against interface specifications"] --> D["Each component's verification task<br/>scoped to its own, much smaller state space"]
    D --> E["Combine individually-verified<br/>guarantees via formal composition rule"]
    E --> F["System-level property established<br/>without ever building joint state space"]
```

**Key Points**

- This distinction — reducing the *state space explored* (abstraction, POR) versus avoiding *joint state space construction entirely* (compositional verification) — means compositional verification can, in principle, scale to systems where even a well-abstracted joint model remains intractable, provided the system's architecture is genuinely decomposable into components with well-defined, sufficiently narrow interfaces — a structural precondition that not every system satisfies equally well.

### Assume-Guarantee Reasoning: Formal Structure

The dominant compositional verification paradigm is **assume-guarantee** (also called rely-guarantee) reasoning. Each component $C_i$ is verified not in isolation against an absolute correctness property, but relative to an explicit **assumption** $A_i$ about how its environment (the other components it interacts with) will behave, establishing a **guarantee** $G_i$ conditional on that assumption holding.

$$\langle A_i \rangle \; C_i \; \langle G_i \rangle$$

This notation — deliberately reminiscent of the Hoare triple $\{P\} \, C \, \{Q\}$ introduced under Design by Contract and Hoare Logic — states: if the environment behaves according to assumption $A_i$, then component $C_i$'s behavior satisfies guarantee $G_i$. This is a direct structural generalization of Hoare Logic's precondition/postcondition reasoning from single sequential programs to concurrently interacting components, where the "precondition" is now an assumption about ongoing environment *behavior* over time (naturally expressed via the temporal logic formalisms covered under Temporal Logic), rather than a single-point-in-time predicate.

### The Circularity Problem and Sound Composition Rules

**Key Points**

- The central technical challenge in assume-guarantee reasoning is that, for mutually interacting components, component 1's assumption $A_1$ is often naturally *component 2's guarantee* $G_2$, and vice versa — component 1 assumes component 2 behaves correctly, while component 2's correctness proof assumes component 1 behaves correctly. Naively combining $\langle G_2 \rangle \, C_1 \, \langle G_1 \rangle$ and $\langle G_1 \rangle \, C_2 \, \langle G_2 \rangle$ into a conclusion about the composed system risks **unsound circular reasoning**: each guarantee's proof depends on assuming the very fact the other proof is trying to establish, so composing them naively could "prove" a property that is not actually true of the real composed system.
- Sound assume-guarantee proof rules avoid this circularity through mechanisms such as **inductive reasoning over execution steps** (proving that if both components' guarantees have held for the first $n$ steps of execution, both guarantees continue to hold at step $n+1$ — establishing the composed guarantee by induction rather than by naive mutual substitution) — this step-indexed induction is what makes the circular-looking assumption structure formally sound rather than a logical fallacy, and is a technical subtlety that distinguishes rigorous compositional verification frameworks from informally circular arguments.
- A commonly cited simplified sound circular rule (informally, a variant of what is sometimes called the "asymmetric" or "symmetric" assume-guarantee rule) requires that if $C_1$'s guarantee holds up to time $t$ assuming $C_2$'s guarantee held up to time $t-1$ (one step *earlier*, avoiding same-instant circularity), and symmetrically for $C_2$, then both guarantees can be soundly concluded to hold for the full composed system — the deliberate one-step time-offset is precisely what breaks the circularity that a naive same-instant mutual assumption would introduce.

### Compositional Verification Styles Beyond Pure Assume-Guarantee

**Interface automata and contract-based composition**: Rather than expressing assumptions and guarantees purely as temporal logic formulas, some compositional frameworks represent a component's interface behavior as a specialized automaton (an "interface automaton" or "contract automaton") capturing exactly the input/output behavior the component expects from and offers to its environment — composition then becomes a question of automaton compatibility (do the interfaces "fit together" without violating either side's expectations), providing a more structurally automatable compositional check than general temporal-logic-based assume-guarantee reasoning.

**Modular refinement**: Compositional reasoning also connects directly to the refinement techniques covered under Refinement and Stepwise Formal Development — verifying that each component individually refines its own abstract specification, combined with a proof that composing the *abstract* specifications yields the desired system-level property, allows the system-level correctness argument to be conducted entirely at the more tractable abstract level, with each component's own refinement proof handling the abstract-to-concrete correctness gap separately and independently.

**Rely-guarantee for shared-variable concurrency**: A closely related but historically distinct formulation (originating with Jones' rely-guarantee method) is specifically tailored to concurrent programs communicating via shared mutable state rather than message-passing — each component's proof includes an explicit **rely condition** (what state changes the environment may make) and **guarantee condition** (what state changes the component itself promises not to violate), directly extending Hoare Logic's proof system (covered under Design by Contract and Hoare Logic) to handle shared-state interference from concurrently executing threads.

### Compositional Verification and Model Checking Tool Integration

**Key Points**

- Several formal verification toolchains provide direct support for assume-guarantee-style compositional model checking — rather than requiring an engineer to manually construct and discharge assume-guarantee proof obligations by hand, tools can automate significant parts of this process, including automatically *learning* a sufficiently strong assumption for one component (via algorithmic learning techniques) such that the resulting guarantee is strong enough to establish the desired system-level property, reducing but not eliminating the manual specification effort compositional verification otherwise requires.
- Compositional verification integrates naturally with the bounded model checking techniques covered under Bounded Model Checking: rather than applying BMC to the full joint system (subject to the same state-space multiplication concerns), BMC can be applied separately to each component's assume-guarantee obligation, with each individual BMC query scoped to that component's much smaller local state space — combining compositional decomposition with depth-bounded search as complementary, stackable scalability techniques rather than mutually exclusive alternatives.

### Compositional Verification in Robotics: A Natural Architectural Fit

**Key Points**

- As noted under State Space Explosion and Abstraction Techniques, ROS's inherently modular, message-passing node-graph architecture (covered under ROS and ROS2 Testing Frameworks) provides a naturally well-suited structural target for compositional verification: each node already has an explicit, well-defined interface (the topics it publishes/subscribes to, the services/actions it exposes) that maps directly onto the assumption/guarantee interface concept, rather than requiring an artificial decomposition to be imposed on a more tightly coupled monolithic system.
- **Layered supervisory architecture verification**: Robotic control software's common layered structure (high-level mission planning, mid-level behavior arbitration, low-level motor control — as discussed under Refinement and Stepwise Formal Development) is a natural fit for the modular-refinement compositional style specifically: each layer can be verified to refine its own abstract behavioral specification, with the composed system's correctness following from composing these layer-level refinement results, avoiding the need to construct a single joint model spanning all layers simultaneously.
- **Multi-robot fleet coordination verification**: For fleets of interacting robots (connecting to the symmetry-reduction discussion under State Space Explosion and Abstraction Techniques), compositional verification offers an alternative or complementary scalability strategy to symmetry reduction — verifying each robot's coordination behavior against an assumption about other fleet members' behavior (e.g., "each other robot maintains at least minimum separation distance"), then composing these per-robot guarantees to establish fleet-wide collision-avoidance properties, without constructing the full joint multi-robot state space.
- [Inference] Given the substantial engineering effort required to correctly formulate sound, sufficiently strong assume-guarantee interface specifications for each component, compositional verification's practical robotics adoption is likely concentrated, consistent with the scoped-application pattern established throughout this chapter, on the highest-value verification targets — safety-critical inter-node communication contracts and layered supervisory architecture boundaries — rather than applied uniformly across every node interface in a robotic system, though the specific scope of adoption varies by organizational formal-methods maturity and the criticality of the coordination properties involved.

### Common Pitfalls

- Constructing assume-guarantee proofs with naive same-instant circular reasoning (component 1's guarantee justified by component 2's guarantee at the very same time step, and vice versa) rather than using a sound, step-indexed or otherwise properly justified composition rule, risking an unsound "proof" of a property that does not actually hold
- Formulating assumptions that are too weak to actually establish the needed guarantee (the compositional proof fails to go through) or unrealistically strong relative to what the actual environment component can guarantee (the assumption cannot be discharged by the other component's real behavior), either of which breaks the compositional argument's soundness or practical applicability
- Attempting to decompose a system compositionally along boundaries that do not correspond to genuinely narrow, well-defined interfaces (e.g., components with extensive undocumented shared state or implicit coupling), producing assume-guarantee specifications so complex they lose the scalability benefit compositional verification is meant to provide
- Treating compositional verification as eliminating the need for any joint-system-level testing — as with other formal techniques covered throughout this chapter, compositional verification strengthens but does not replace system-level integration and end-to-end testing (covered under ROS and ROS2 Testing Frameworks and Test Automation Frameworks and Strategy), particularly for properties genuinely emergent from component interaction that individual interface contracts may not fully capture

### Related Topics

- State Space Explosion and Abstraction Techniques
- Principles of Model Checking
- Design by Contract and Hoare Logic
- Refinement and Stepwise Formal Development
- ROS and ROS2 Testing Frameworks
- Bounded Model Checking