## Software Modularity Mapped to Hardware Modularity

### Overview

In modular robotics specifically, software architecture is not an independent design choice layered arbitrarily atop the hardware—it can, and typically should, be structured to directly mirror the physical modularity of the hardware it controls. Each physical hardware module in the configuration graph corresponds to a software component instance running on that module's onboard computer; the software composition graph (which components communicate with which) tracks the physical configuration graph (which modules are physically docked to which) closely enough that changes in one are reflected in the other. This entry examines that specific correspondence: where the mapping is direct and beneficial, where it necessarily diverges, and the concrete architectural patterns used to maintain the correspondence as the physical configuration changes at runtime.

**Key Points**

- Each hardware module typically runs one instance of an identical software component stack (homogeneous deployment)
- The software composition graph should track the physical configuration graph, especially as reconfiguration changes physical connectivity at runtime
- The mapping is not one-to-one in all respects: some software components correspond to physical modules, others to logical roles that migrate across modules (elected leader, coordinate origin)
- Maintaining the mapping under dynamic reconfiguration requires the software architecture to react to configuration-graph edit events, not just be statically composed once at startup

### The Direct Correspondence

**One Module, One Component Stack Instance**

The most direct form of the mapping: each physical module runs its own instance of the full onboard software stack (using the same component decomposition referenced under general CBSD principles—`NeighborSensing`, `GradientPropagation`, `LocalMoveDecision`, `ActuatorExecution`, or an equivalent set), with the instance's configuration (module ID, namespace) distinguishing it from every other module's otherwise-identical instance, exactly as described for per-module configuration management. This gives a natural 1:1 vertex correspondence: for every vertex $v$ in the physical configuration graph $G = (V, E)$, there is exactly one running software component-stack instance $S(v)$.

```mermaid
graph TD
    subgraph Physical["Physical Configuration Graph (svg_diagram)"]
    M1["Module 1"] --- M2["Module 2"]
    M2 --- M3["Module 3"]
    end
    subgraph Software["Software Composition Graph"]
    S1["Stack Instance 1"] -.mirrors.- S2["Stack Instance 2"]
    S2 -.mirrors.- S3["Stack Instance 3"]
    end
    M1 -.runs.-> S1
    M2 -.runs.-> S2
    M3 -.runs.-> S3
```

**Communication Topology Correspondence**

Just as physical connectivity in the configuration graph restricts which modules can communicate directly (only graph-adjacent modules, per the communication topology constraint described for distributed control architectures), the software's communication channels (whether implemented as local publish-subscribe topics or direct point-to-point links) should be scoped to match: a component instance on module $v$ should only directly communicate with component instances on modules graph-adjacent to $v$, not with arbitrary other instances system-wide. This is not merely a stylistic choice—it reflects the genuine hardware constraint that most modular robot connectors carry the only available data channel between two modules, so software attempting to communicate "directly" between non-adjacent modules must, in reality, be routed hop-by-hop through the same physical path the configuration graph's edges represent.

**Interface Correspondence to Connector Types**

Where hardware modules have heterogeneous connector types or module classes (referenced in the vertex-typing $\phi(v)$ of the general graph-based state representation), the corresponding software interfaces should reflect that same typing: a battery-module's software component exposes a different provided interface (`PowerSourceInterface`) than an actuator-module's component (`JointActuatorInterface`), and the software composition's edge-binding logic should enforce the same type-compatibility constraints that the physical connector hardware enforces (a battery module's power-bus face only physically mates with a compatible face), keeping the software-level interface contract consistent with the physical-level connector contract.

### Where the Mapping Diverges

**Logical Roles Are Not Bound to Specific Modules**

Certain software-level responsibilities—elected leader, coordinate-frame origin, aggregation point for consensus—are *roles*, not fixed properties of a specific hardware module, and roles can migrate across modules over the system's operation (via the re-election mechanisms discussed under consensus and synchronization across modules and fault tolerance through distributed redundancy). The software architecture must therefore support a role being dynamically bound to *whichever* module currently holds it, rather than hard-wiring role-specific logic to a particular module's component instance. This is typically handled by having every module run the *same* component code capable of assuming the role, with an internal state flag (elected/not-elected) determining whether that instance is currently active in the role—preserving the 1:1 module-to-stack-instance correspondence at the deployment level, while decoupling *logical role assignment* from *physical module identity* at the runtime behavioral level.

**Aggregate/System-Level Components Have No Single Physical Home**

Some software concerns are inherently system-wide rather than per-module: a supervisory monitoring dashboard, an external mission-planning interface, or a logging aggregator that collects data from every module's component instance. These components do not correspond to any single vertex in the physical configuration graph; they typically run off-module (on an external computer) or on a designated module without that designation reflecting a fundamental physical distinction, and the mapping principle simply does not apply to them—they exist alongside, not as part of, the per-module correspondence.

**Physical Module Count Need Not Equal Software Instance Count**

In heterogeneous designs where some physical modules are "dumb" (passive structural elements with no onboard computer, exposing only physical connector faces and mechanical properties), there may be no corresponding software component instance for that vertex at all, only a static attribute-graph entry ($\phi(v)$ = "passive") consumed by the software running on adjacent *active* modules' component instances. The correspondence in this case is not 1:1 but rather "every active module has a stack instance; every passive module is represented only as data within its active neighbors' local graph view."

### Maintaining the Mapping Under Dynamic Reconfiguration

Because the physical configuration graph changes at runtime (via the graph edit operations described for sequential reconfiguration locomotion and general reconfiguration planning), the software composition must react to these changes rather than being fixed at startup. This is the most architecturally demanding aspect of the mapping, requiring the software layer to treat configuration-graph edits as first-class runtime events:

- **On edge insertion (module attach)**: The newly-connected module's component instance must establish the appropriate communication bindings (subscribe to the new neighbor's relevant topics, register for its heartbeat monitoring) with the component instance on the other side of the new edge — this is a dynamic dependency-injection/binding event happening at runtime, not just at launch, extending the dependency injection concept beyond its typical static-composition-time application
- **On edge deletion (module detach, planned or fault-triggered)**: Both sides of the removed edge must tear down the corresponding communication bindings and update their local view of the configuration graph (removing the neighbor from `NeighborStateInterface` data), matching the graph-edge-removal isolation mechanism described for fault tolerance
- **On vertex removal (module fully disconnected/failed)**: Any logical role that vertex held must trigger the corresponding re-election or reassignment protocol; any system-wide propagated state the component instance was resonsible for must be confirmed as still-recoverable from remaining replicated copies elsewhere in the system

```mermaid
graph TD
    E["Physical Graph Edit Event (svg_diagram)"] --> T{"Edge insert or delete?"}
    T -->|insert| B["Establish new comm binding between adjacent stack instances"]
    T -->|delete| U["Tear down comm binding, update local neighbor view"]
    U --> R{"Removed vertex held a role?"}
    R -->|yes| RE["Trigger re-election"]
    R -->|no| Done["No further action"]
```

### Worked Example: Software Response to a Locomotion Reconfiguration Step

Consider the single-module tumbling locomotion gait example (a 4-step cycle: detach, transit, reattach, isomorphic-shift), examined here from the software-mapping perspective rather than the physical-graph perspective:



```
Step 0 (G0): Physical edge (M2,M3) exists.
  Software: M2's stack instance and M3's stack instance hold live
  NeighborStateInterface bindings to each other; both subscribe to
  each other's /neighbor_state and /gradient_field topics.

Step 1 (G1): Physical edge (M2,M3) is removed (M3 detaches).
  Software: M2's ActuatorExecution component issues the physical
  detach command; upon confirmation (via HardwareConnectorInterface
  feedback), M2's NeighborSensing component removes M3 from its local
  neighbor list and unsubscribes from M3's topics. M3 does the same
  in reverse. Both stack instances continue running independently;
  neither is destroyed — only the software-level binding between them
  is torn down, mirroring the graph-level edge deletion exactly.

Step 2 (G2): M3 physically relocates; no graph edge exists during transit.
  Software: M3's stack instance operates with no active neighbor
  bindings to M2 (though it may retain a binding to whatever module
  it maintains contact with during transit, per the sliding-cube
  contact-maintenance constraint).

Step 3 (G3): Physical edge (M2,M3) is re-inserted at the new relative position.
  Software: Upon HardwareConnectorInterface confirming the new physical
  dock, both M2's and M3's NeighborSensing components re-establish
  NeighborStateInterface bindings and re-subscribe to each other's
  topics — the software composition graph is now isomorphic to its
  Step 0 state, exactly mirroring G3 ≅ G0 at the physical graph level.
```

This example demonstrates the mapping principle concretely: every physical graph edit operation in the locomotion cycle has a direct, corresponding software binding-management action, and the software composition graph's structure at each step is isomorphic to the physical configuration graph at that same step.

### Design Implications and Trade-offs

| Design Choice | Benefit | Cost |
| --- | --- | --- |
| Strict 1:1 module-to-stack-instance mapping | Conceptual clarity; software topology directly reflects hardware topology, easing debugging | Requires every module to have sufficient onboard compute for a full stack instance, even passive/simple modules |
| Dynamic binding management on graph edit events | Software composition stays correct under runtime reconfiguration | Adds architectural complexity beyond a one-time static composition step; requires careful handling of transient/partial-binding states during multi-step reconfiguration |
| Role-based decoupling from physical identity | Supports the fault-tolerance and re-election mechanisms without redesigning per-module software | Requires every module's stack to include role-capable logic even when not currently active in that role, increasing per-module software footprint |
| Allowing passive (non-computing) modules | Reduces per-module hardware/power cost for simple structural elements | Breaks the clean 1:1 correspondence; adjacent active modules must carry additional logic to represent passive neighbors in their local graph view |

### Related Topics

- Principles of component-based software design
- Graph-based representations of modular robot states
- Distributed control architectures for modular robots
- Dependency injection and configuration management
- Fault tolerance through distributed redundancy
- Locomotion strategies via sequential reconfiguration
- Consensus and synchronization across modules