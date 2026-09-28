## Reachability Analysis

### Overview

Reachability analysis computes the set of all states a dynamical system can reach over time, starting from a given set of initial conditions and subject to bounded inputs/disturbances. In control system safety verification, this provides a formal method for proving that unsafe states are unreachable — a fundamentally different guarantee style than the pointwise, filter-based approach of Control Barrier Functions, since reachability analysis characterizes the system's behavior over an entire horizon (finite or infinite) rather than enforcing a constraint instant-by-instant.

### The Reachability Problem

**Formal Definition**

Given a system $\dot{x} = f(x, u, w)$ (where $u$ is control input and $w$ represents bounded disturbance/uncertainty), and an initial set $\mathcal{X}_0$, the **forward reachable set** at time $t$ is:

$$\mathcal{R}(t) = \{x(t) : x(0) \in \mathcal{X}_0, \, u(\cdot) \in \mathcal{U}, \, w(\cdot) \in \mathcal{W}\}$$

This is the set of all states reachable at time $t$, considering every possible admissible control input trajectory and every possible disturbance realization.

```mermaid
flowchart TD
    A[Initial Set X0] --> B[System Dynamics + Bounded Inputs/Disturbances]
    B --> C[Reachable Set R at time t]
    C --> D{Does R at time t intersect Unsafe Set?}
    D -->|No, for all t| E[System is Formally Verified Safe]
    D -->|Yes, at some t| F[Potential Safety Violation Identified]
```

**Key Points:**

- Safety verification via reachability analysis proceeds by computing (or over-approximating) the reachable set over the relevant time horizon and checking whether it intersects a defined unsafe region — if it never does, the system is formally verified safe for that horizon and initial condition set
- Unlike CBF-based filtering (which constrains control action selection in real time to maintain safety), reachability analysis is more commonly used as an offline verification tool: given a fixed controller (or a bounded class of possible control policies), verify in advance whether the resulting closed-loop system can ever reach an unsafe state
- The disturbance/uncertainty set $\mathcal{W}$ allows reachability analysis to provide guarantees robust to bounded external disturbances or model uncertainty, not just nominal (disturbance-free) behavior

### Forward vs. Backward Reachability

**Forward Reachability**

Computes where the system *can go* from a given initial set — answers "starting from these initial conditions, what states might we end up in?"

**Backward Reachability**

Computes the set of states from which the system *can reach* a given target set (or, conversely, the set from which an unsafe set is unavoidably reached) — answers "from which starting states could we end up in the unsafe/target region?"

```mermaid
flowchart LR
    A[Forward Reachability] --> B["Given: Initial Set<br/>Compute: Where can we go?"]
    C[Backward Reachability] --> D["Given: Target/Unsafe Set<br/>Compute: Where could we have started?"]
```

**Key Points:**

- Backward reachability is particularly useful for safety verification framed as "avoid this unsafe region": the **backward reachable set of the unsafe region** identifies all initial states that would eventually lead to unsafe behavior under worst-case disturbance, regardless of control action (or under the best-available control action, depending on the specific formulation) — states outside this computed set are provably safe
- This backward-reachability-based safety framing directly relates to the concept of a "safe set" as used in Control Barrier Functions, though reachability analysis typically computes this set numerically over a finite/infinite horizon rather than via an analytically-derived barrier function

### Computational Approaches

**Exact Reachability (Limited Applicability)**

For very simple system classes (e.g., certain linear systems with simple constraint sets), exact reachable sets can sometimes be computed in closed form or via exact set-based computation.

**Over-Approximation Methods**

Since exact reachable set computation is generally intractable for nonlinear or high-dimensional systems, most practical reachability analysis computes a guaranteed **over-approximation** — a set proven to contain the true reachable set, even if it is somewhat larger (more conservative) than the true set.

```mermaid
flowchart TD
    A[True Reachable Set - often intractable to compute exactly] --> B[Over-Approximation - guaranteed superset, computationally tractable]
    B --> C[Safety Verified Against Over-Approximation]
    C --> D[If Over-Approximation is Safe, True System is Guaranteed Safe]
```

**Key Points:**

- If the (larger, more conservative) over-approximated reachable set does not intersect the unsafe region, this formally guarantees the true reachable set also does not intersect it — the safety conclusion remains valid even though the exact set was not computed
- Conversely, if the over-approximation does intersect the unsafe region, this does *not* necessarily mean the true system is unsafe — it may be a false positive introduced by the approximation's conservatism, requiring either a tighter approximation method or acceptance of the conservative result
- Common over-approximation representations include **zonotopes**, **polytopes**, **ellipsoids**, and **interval/box representations** — each offering different tradeoffs between representational tightness (how close to the true set) and computational tractability (how efficiently operations like set propagation can be computed)

### Common Reachability Analysis Techniques

**Hamilton-Jacobi (HJ) Reachability**

Formulates the reachability problem as solving a Hamilton-Jacobi partial differential equation (specifically, a Hamilton-Jacobi-Isaacs equation when adversarial disturbances are considered), whose solution's zero sublevel set characterizes the reachable/avoidable set.

**Key Points:**

- Provides a rigorous, general framework applicable to nonlinear systems and capable of handling adversarial (worst-case) disturbances, making it well-suited for safety-critical verification
- [Unverified] Computational cost typically scales poorly with state dimension (a manifestation of the general "curse of dimensionality" affecting grid-based PDE solution methods), which has historically limited direct HJ reachability computation to relatively low-dimensional systems (commonly cited as roughly up to 5-6 states in standard grid-based implementations), though this remains an active area of algorithmic development and the practical dimensional limits may have shifted with newer methods.

**Zonotope/Polytope-Based Reachability**

Propagates a set representation (zonotopes or polytopes) forward through the system dynamics using set-based arithmetic operations (e.g., Minkowski sums, linear map propagation), commonly used for linear or linearized systems.

**Key Points:**

- Generally scales to higher-dimensional systems than grid-based HJ methods, since the set representation's complexity (rather than a full state-space grid) drives computational cost
- Often applied to piecewise-linear approximations of nonlinear systems, or combined with linearization techniques, since exact zonotope/polytope propagation is most naturally suited to linear dynamics

**Sampling-Based / Statistical Reachability**

Rather than computing a guaranteed set, this approach samples many trajectories (from randomized initial conditions, control inputs, and disturbances) to statistically estimate the reachable set or the probability of reaching an unsafe region.

**Key Points:**

- Does not provide the same formal, guaranteed-correct verification as exact or over-approximation methods; instead provides a statistical estimate that can miss rare but possible unsafe trajectories if sampling is insufficient
- Can scale to much higher-dimensional systems than formal methods, at the cost of the weaker (probabilistic rather than certain) guarantee

### Reachability Analysis vs. Other Safety Verification Methods

| Aspect | Reachability Analysis | Control Barrier Functions | Lyapunov Stability Analysis |
| --- | --- | --- | --- |
| Guarantee scope | Entire trajectory/horizon | Instant-by-instant (forward invariance) | Asymptotic convergence behavior |
| Typical usage pattern | Offline verification of a fixed controller/policy | Online, real-time safety filtering | Offline stability certification |
| Computational cost | Can be high, especially for nonlinear/high-dimensional systems | Low (real-time QP) | Moderate (finding a valid Lyapunov function can be hard) |
| Handles worst-case disturbance | Yes, directly (HJ reachability with adversarial disturbance) | Via robust CBF extensions | Via robust/ISS Lyapunov variants |
| Scalability to high dimensions | Limited for exact/HJ methods; better for set-propagation methods | Generally scales well (QP-based) | Depends on the specific Lyapunov function search method |

### Application to Learning-Based Control Verification

**Key Points:**

- Reachability analysis is increasingly applied to verify neural network-based controllers and policies, given the growing use of such controllers in safety-relevant applications (see neural network control approaches and safety-aware learning-based control)
- Verifying reachability for a closed-loop system containing a neural network controller is particularly challenging because standard reachability propagation methods must additionally handle propagating sets through the neural network's nonlinear activation functions — an active and specialized area of research (sometimes termed "neural network verification" or "neural network reachability analysis")
- [Unverified] The scalability and tightness of current neural network reachability verification methods for realistically-sized networks and control tasks is an actively evolving area; specific tool capabilities and performance benchmarks should be verified against current, specific sources rather than assumed from general reachability analysis principles alone.

### Practical Example: Simplified Interval-Based Reachability Propagation

**Example:**

```python
# Simplified interval-based (box) over-approximate reachability for one time step
# Illustrates the core over-approximation concept only, not a production method

def interval_reachability_step(state_interval_min, state_interval_max, 
                                  input_interval_min, input_interval_max,
                                  dynamics_function, dt):
    """
    Highly simplified illustrative interval propagation.
    A real implementation requires interval arithmetic through the actual
    (possibly nonlinear) dynamics function, which is substantially more
    involved than illustrated here.
    """
    # Conceptual placeholder: propagate corner points and take bounding box
    # (this simplistic approach is NOT generally valid for nonlinear dynamics,
    # where it can underestimate the true reachable set)
    corners = generate_interval_corners(state_interval_min, state_interval_max,
                                          input_interval_min, input_interval_max)
    propagated_corners = [dynamics_function(c, dt) for c in corners]
    
    new_min = elementwise_min(propagated_corners)
    new_max = elementwise_max(propagated_corners)
    return new_min, new_max
```

[Unverified] This pseudocode is a highly simplified illustration of the general over-approximation concept only, and explicitly does NOT represent a valid or sound reachability computation method for nonlinear systems — corner-point propagation can underestimate the true reachable set for nonlinear dynamics, which would invalidate the safety guarantee reachability analysis is meant to provide. Real reachability tools use mathematically rigorous set-propagation techniques (e.g., validated interval arithmetic, zonotope propagation with proper nonlinearity handling, or HJ PDE solving) specifically designed to maintain guaranteed over-approximation, which is substantially more involved than this illustrative sketch.

### Common Pitfalls

- **Using non-rigorous set propagation methods**: As illustrated by the caveat above, naive approaches (e.g., simple corner-point propagation for nonlinear systems) can produce under-approximations that invalidate the safety guarantee reachability analysis is intended to provide — rigorous, purpose-built reachability tools/methods are necessary for valid formal verification
- **Ignoring the curse of dimensionality**: Applying grid-based methods (e.g., standard HJ reachability) to high-dimensional systems without accounting for the well-known poor computational scaling can result in intractable computation times or the need for problem-specific dimensionality reduction
- **Treating over-approximation intersection as definitive unsafety**: An over-approximated reachable set intersecting the unsafe region does not necessarily mean the true system is unsafe; it may reflect approximation conservatism, requiring tighter methods or acceptance of the conservative (safe-by-default) conclusion
- **Assuming sampling-based reachability provides formal guarantees**: Statistical/sampling-based reachability estimates are useful for practical insight but do not provide the same certain, formal safety guarantee as rigorous over-approximation or exact methods, and should not be represented as such in safety-critical contexts

### Related Topics

- Hamilton-Jacobi-Isaacs reachability and its PDE-based formulation
- Zonotope and polytope set representations for scalable reachability computation
- Control Barrier Functions as a complementary, real-time safety enforcement approach
- Neural network verification and reachability analysis for learned controllers
- Robust control theory and worst-case disturbance handling
- Formal methods and model checking for cyber-physical system verification