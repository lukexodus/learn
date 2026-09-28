## Tendon and Cable-Driven Transmission Routing


### Overview

This item shifts from the mechanism-level tendon-pulley concepts introduced earlier (as one option within the underactuation design space) to the transmission engineering discipline in its own right: how tendons and cables are physically routed from remotely-located actuators, through a hand's internal structure, to their joint-level termination points, and the specific engineering considerations — path geometry, friction, material selection, and failure modes — that determine whether a given routing design delivers force efficiently and reliably or introduces unacceptable losses and wear. Where the earlier underactuated-mechanism item addressed *why and how* tendon coupling produces adaptive grasping behavior, this item addresses the *physical transmission path* itself as an engineering system independent of which specific joint-coupling behavior it is being used to realize.

### Key Points — Core Routing Design Variables

- **Actuator relocation and routing distance**: as noted when discussing anthropomorphic hand packaging constraints, many designs relocate actuators to the forearm (or a remote housing) rather than within the hand itself, to reduce hand mass and volume — this is a routing decision above all else, since it directly sets the tendon path length and the number of redirection points (through the wrist and into the hand) the transmission must traverse, with every additional redirection point introducing its own friction and wear considerations.
- **Pulley versus conduit (sheath) routing**: tendons can be redirected either over discrete pulleys (rotating elements providing a well-defined, low-friction redirection radius) or through flexible conduits/sheaths (a fixed guide tube the tendon slides within, commonly used for routing through non-rigid or space-constrained paths such as a flexible wrist region) — pulleys generally offer lower friction and less wear for a given redirection but require more precise, rigid mounting; conduits offer more routing flexibility through complex or moving paths but introduce sliding friction along the tendon-sheath interface rather than at discrete points.
- **Bend radius as the primary friction and fatigue driver**: at both pulleys and conduit bends, a smaller radius of curvature increases both the friction loss at that redirection (more contact wrap angle concentrated over a shorter path) and the cyclic bending stress on the tendon material itself, directly trading routing compactness (fitting a redirection into limited available space) against transmission efficiency and tendon fatigue life — a specific, quantifiable instance of the general friction/compliance cost of tendon routing noted when introducing underactuated mechanisms.
- **Antagonistic versus single-tendon-with-return-spring routing**: joints can be actuated by a single tendon pulling in one direction with a return spring (or the finger's own elastic structure) restoring the opposite motion, or by a pair of antagonistic tendons each actively pulling in opposite directions — antagonistic routing roughly doubles the tendon/actuator count per joint but enables active control of joint stiffness (by co-contracting both tendons) in addition to position, a capability single-tendon-with-spring routing cannot provide.

### Friction and Force Transmission Modeling

The classical capstan equation governs tension loss along a tendon wrapped around a pulley or through a conduit bend under friction:

$$T_{out} = T_{in} \cdot e^{-\mu \theta}$$

where $T_{out}$ is the tension delivered past the redirection, $T_{in}$ is the tension entering it, $\mu$ is the friction coefficient between tendon and pulley/conduit surface, and $\theta$ is the wrap angle (in radians) of the tendon around the redirection. This relation makes explicit why routing path design is a first-order transmission-efficiency concern: because the loss is exponential in cumulative wrap angle, a routing path with several moderate-angle redirections can lose substantially more transmitted force than a path with fewer, larger-radius redirections achieving the same net direction change, even where the total angular change summed across the path is similar. [Inference: the capstan equation is an idealized model assuming a uniform friction coefficient and a flexible, inextensible tendon; real tendon-pulley and tendon-conduit systems exhibit some deviation from this ideal due to tendon stiffness (particularly at small bend radii), surface wear changing $\mu$ over the component's service life, and conduit routing that is not a simple single-radius bend — so it is generally used for first-order routing design guidance and comparative path evaluation rather than as a precise quantitative predictor for a specific fabricated system.]

### Comparison of Routing Approaches

| Routing approach | Friction characteristic | Routing flexibility | Stiffness control | Typical use case |
| --- | --- | --- | --- | --- |
| Discrete pulley redirection | Lower per-redirection loss (capstan, low μ achievable with rolling contact) | Requires rigid, precisely-located mounting | No (unless antagonistic) | Fixed-geometry finger joint routing |
| Flexible conduit/sheath | Higher distributed sliding friction | High (accommodates flexible/moving paths) | No (unless antagonistic) | Wrist-crossing or space-constrained routing |
| Single tendon + return spring | N/A (routing choice independent of this) | N/A | No — passive spring return only | Lower actuator/tendon count designs |
| Antagonistic tendon pair | N/A (routing choice independent of this) | N/A | Yes — active co-contraction stiffness control | Applications needing variable joint stiffness/compliance |

### Material and Component Selection

- **Tendon cord material**: high-strength synthetic fiber cords (e.g., ultra-high-molecular-weight polyethylene types) are commonly used for their high tensile strength-to-diameter ratio (allowing thin, low-volume tendons through space-constrained routing) and comparatively low elastic stretch under load relative to their strength, though exact material choice trades off cost, abrasion resistance, and creep (long-term stretch under sustained load) characteristics.
- **Pulley surface finish and material**: pulley surface friction coefficient and wear resistance directly set the achievable $\mu$ in the capstan relation above and the pulley's service life under repeated tendon wrap cycling; hardened or coated pulley surfaces are commonly used specifically to manage wear at high-cycle-count redirection points.
- **Conduit liner material**: where flexible conduit routing is used, the conduit's internal liner material and surface finish similarly set the sliding friction coefficient at that interface, with low-friction liner coatings or materials commonly selected specifically to offset the generally higher inherent friction loss of conduit routing relative to discrete pulleys.

### Design and Application Constraints

- **Routing path must be finalized early, consistent with the general fixed-hardware-coupling caution**: because tendon path geometry (pulley locations, conduit routing channels) is realized in the hand's physical structure, changing the routing after fabrication generally requires mechanical redesign rather than a software adjustment — reinforcing, at the transmission-engineering level, the same early-validation caution raised for coupling decisions generally in the joint-coupling item.
- **Tendon replacement and maintenance access**: because tendons are a wear component (subject to fatigue, fraying, and eventual failure under repeated cycling, particularly at small-radius redirections), routing design should account for practical field-serviceability — accessible tendon termination points and a routing path that allows tendon replacement without full mechanism disassembly, directly relevant to the maintainability considerations raised in the DOF/cost/reliability trade-off item.
- **Antagonistic routing's stiffness-control benefit trades against actuator/routing count**: because antagonistic routing effectively doubles the tendon and actuator count needed per controllable joint relative to single-tendon-with-spring routing, its adoption should be driven by a specific application need for active stiffness modulation (e.g., safe human-collaborative contact, or fine force control in manipulation) rather than adopted by default, following the same task-driven allocation logic established for DOA budgeting generally.
- **Thermal and environmental exposure affects tendon and conduit material choice**: applications operating outside typical indoor laboratory conditions (extreme temperature, humidity, or contamination exposure) require tendon and conduit material selection validated for that environment, since synthetic fiber cord creep and conduit liner friction characteristics can vary with temperature and environmental exposure. [Unverified: the specific magnitude of such environmental effects is material-formulation-specific and best confirmed against manufacturer material data for the intended operating environment rather than assumed generically.]

### Example

A dexterous prosthetic hand design (extending the hybrid-actuation example introduced in the joint-coupling item, with independently-actuated thumb/index and underactuated remaining fingers) relocates all actuators to a forearm housing to keep the hand itself light and compact, requiring tendons to route from the forearm, across the wrist, and into each finger — a routing challenge combining a long transmission path with a joint (the wrist) that itself moves during normal use.

The design uses flexible conduit routing specifically across the wrist-crossing segment, where the routing path's geometry changes as the wrist moves and a fixed-pulley approach could not accommodate the changing path without binding or excessive slack; within the hand itself, where joint geometry is fixed and precisely known, discrete pulleys are used at each finger joint to minimize friction loss for the remainder of the path, following the general principle that fixed-geometry segments favor lower-friction discrete pulleys while moving or flexible-path segments favor conduit routing's greater path adaptability. The thumb and index finger, requiring independent stiffness-modulation capability for precision-grasp force control (as established in the thumb-placement item), use antagonistic tendon pairs, while the remaining underactuated fingers use single-tendon-with-spring-return routing, consistent with their passive-adaptive rather than actively force-controlled role.

### Diagram: Tendon Routing Path Segmentation (svg_diagram)

```mermaid
flowchart TD
    A[Actuator - relocated to forearm] --> B[Tendon exits actuator housing]
    B --> C{Path segment type?}
    C -->|Fixed-geometry segment within hand| D[Discrete pulley routing - lower friction]
    C -->|Moving/flexible segment - e.g. wrist crossing| E[Flexible conduit/sheath routing]
    D --> F[Apply capstan equation per redirection to estimate tension loss]
    E --> F
    F --> G{Joint requires active stiffness control?}
    G -->|Yes| H[Antagonistic tendon pair terminated at joint]
    G -->|No| I[Single tendon + return spring terminated at joint]
    H --> J[Joint actuation delivered]
    I --> J
```

### Related Topics

- Capstan equation derivation and application to multi-redirection tendon path design
- High-strength synthetic fiber cord material selection and creep characterization
- Antagonistic actuation for active joint stiffness and compliance control
- Wrist-crossing transmission design for forearm-relocated actuator architectures
- Tendon fatigue life testing and field-replacement design for maintainability
- Conduit liner material selection for friction and wear reduction in sheath-routed systems