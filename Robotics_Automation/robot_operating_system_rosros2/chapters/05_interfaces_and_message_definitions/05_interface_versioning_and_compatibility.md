## Interface Versioning and Compatibility


### Overview

Interface versioning addresses what happens when a `.msg`/`.srv`/`.action` definition must change after nodes depending on it are already deployed — a field needs adding, a type needs correcting, semantics need clarifying — without breaking every consumer simultaneously. Unlike a library's function signatures (checked at compile time within one language), ROS2 interfaces are consumed across process boundaries, potentially across different languages, different packages maintained by different teams, and different deployment lifecycles, making interface evolution a distinctly cross-cutting concern. This section covers compatibility categories for interface changes, ROS2's approach (and current limitations) around interface versioning, and practical strategies for evolving interfaces without breaking deployed systems.

### Why Interface Compatibility Matters More in Distributed Systems

**Key Points**

- In a single-process, single-language codebase, changing a function's signature is caught immediately at compile time — every call site either updates or the build fails. In a ROS2 system, a message definition change affects every node across every process (and potentially every language) that publishes, subscribes to, or otherwise depends on that interface — and unlike a compile error, an incompatible change frequently does *not* fail loudly; it can fail silently (a field goes unread) or fail only for specific communication patterns.
- [Inference] This asymmetry — silent failure being at least as likely as loud failure — is why interface change management in ROS2 systems is treated as a deliberate design discipline rather than a routine refactor, particularly once a system has multiple independently-deployed or independently-updated components (different robots in a fleet running slightly different software versions, for instance).

### Categories of Interface Changes

**Additive (generally safer) changes:**

- Adding a new field to a message, request, response, goal, feedback, or result.
- Adding a new constant.

**Breaking (generally unsafe) changes:**

- Removing a field.
- Renaming a field.
- Changing a field's type (even a seemingly compatible-looking change, e.g., `int32` to `int64`).
- Reordering fields (in some serialization contexts — see below).
- Changing array bounds in ways that alter wire-level layout expectations.

**Key Points**

- [Unverified] The precise wire-level compatibility guarantees for additive changes (whether a subscriber built against an *older* message definition can still correctly deserialize a message published by a node using a *newer* definition with an added field, and vice versa) depend on the specific DDS vendor's serialization implementation and the exact ROS2 distribution's `rosidl` typesupport generation, and should be verified against current documentation rather than assumed as a universal guarantee across all configurations — ROS2's official interface evolution guidance has historically been conservative, generally recommending against relying on wire-level forward/backward compatibility across differently-compiled versions of the same interface without careful verification.
- The safest, most broadly portable practice — and the one most consistently recommended across ROS2 ecosystem documentation — is that **all nodes communicating over a given interface should be built against the identical version of that interface's generated code**, sidestepping wire-compatibility questions entirely by ensuring there is only ever one active version of the interface in a given deployment.

### Semantic Versioning for Interface Packages

`package.xml`'s `<version>` field, following Semantic Versioning (`MAJOR.MINOR.PATCH`), is the primary mechanism ROS2 tooling and convention use to signal the nature of an interface change.

| Change Type | Version Bump | Rationale |
| --- | --- | --- |
| Adding a field, adding a constant | `MINOR` | Additive; existing consumers built against the old version continue to compile/function unaffected by the change, though see the wire-compatibility caveat above for a *mixed* deployment |
| Removing/renaming a field, changing a field's type | `MAJOR` | Breaking; any consumer referencing the changed/removed field by its old name/type will fail to compile against the new definition |
| Fixing a typo in a comment, non-functional documentation change | `PATCH` | No functional effect on the interface's structure |

**Key Points**

- This versioning discipline is a convention enforced by developer diligence and code review, not something `rosidl`/`ament_cmake` automatically validates — nothing in the build pipeline prevents a developer from making a breaking field-rename while only bumping the `PATCH` version, so the correctness of this signal depends entirely on the team following the convention consistently.

### Practical Strategies for Evolving Interfaces

**Strategy 1 — Additive-only evolution within a stable major version**

```plaintext
# Detection.msg — v1.0.0
string label
float32 confidence

# Detection.msg — v1.1.0 (additive; existing consumers unaffected if rebuilt)
string label
float32 confidence
geometry_msgs/Point position   # new field
```

**Key Points**

- Consumers that don't need the new field can continue operating correctly by simply ignoring it — this is the least disruptive evolution path and is why additive changes are strongly preferred whenever the required change can be expressed that way.

**Strategy 2 — New message version alongside the old (parallel versions)**

```plaintext
my_msgs/
├── msg/
│   ├── Detection.msg      # original, kept for existing consumers
│   └── DetectionV2.msg    # new version with breaking changes
```

**Key Points**

- This avoids forcing every consumer to migrate simultaneously, at the cost of maintaining two parallel interface definitions (and likely two parallel code paths in any node that must support both) until the old version's consumers are fully migrated and it can be deprecated and removed.
- [Inference] This pattern is more commonly seen in widely-used, ecosystem-level interface packages (where many independent consumers exist and cannot be coordinated to migrate simultaneously) than in interfaces private to a single team's own tightly-coupled packages, where coordinating a synchronized breaking change across all consumers is often more practical.

**Strategy 3 — Coordinated breaking change with synchronized deployment**

**Key Points**

- Within a single team or organization controlling all consumers of an interface (a common situation for internal, non-ecosystem-facing interfaces), a breaking change can be made directly, with the `MAJOR` version bump communicating the change, provided all consuming packages are updated and redeployed together — this requires deployment coordination (all nodes using the changed interface must be rebuilt and redeployed as a coordinated unit) but avoids the long-term maintenance burden of parallel versions.

### Version Compatibility in Multi-Robot / Fleet Contexts

**Key Points**

- [Inference] Fleets where individual robots may run different software versions at different times (a rolling update across many physical robots, for instance) face the sharpest version of this problem, since two robots — or a robot and a fleet-management server — might simultaneously be running different versions of the same interface during a rolling deployment window; teams managing such fleets typically adopt either strict lock-step deployment (all units updated together, avoiding mixed-version operation entirely) or design interfaces defensively with only additive changes permitted for the lifetime of a major version, precisely to avoid the mixed-version compatibility question altogether.

### Interface Evolution Decision Flow

```mermaid
flowchart TD
    A[Interface change needed] --> B{Can it be expressed<br/>as additive only?}
    B -->|Yes| C[Add field/constant; bump MINOR version]
    B -->|No, breaking change required| D{Can all consumers be<br/>updated/redeployed together?}
    D -->|Yes| E[Make breaking change directly;<br/>bump MAJOR version; coordinate deployment]
    D -->|No| F[Introduce a parallel versioned<br/>interface; deprecate old one over time]
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Node crashes or misbehaves after a "minor" interface update elsewhere in the system | A field was renamed/removed/retyped but treated informally as a minor change | Apply Semantic Versioning discipline rigorously; treat any field removal/rename/retype as `MAJOR` |
| Mixed-version nodes on the same topic produce garbled or unreadable data | Nodes built against genuinely different (especially breaking-changed) versions of the same interface communicating without a synchronized rebuild | Ensure all communicating nodes are rebuilt against the identical interface version; avoid relying on assumed wire compatibility across versions |
| Fleet rolling-update window causes intermittent errors | Some robots running an old interface version, others a new (breaking-changed) one, during the transition | Adopt lock-step deployment for breaking changes, or restrict fleet-facing interfaces to additive-only evolution |
| Long-lived parallel interface versions (`Detection`, `DetectionV2`, `DetectionV3`...) accumulate indefinitely | Old versions never formally deprecated/removed once migration is "mostly" complete | Establish and enforce a deprecation timeline; track remaining consumers of the old version explicitly |
| Reviewers don't catch a breaking change disguised as minor | No process step specifically checking interface changes against the additive/breaking categorization | Add explicit interface-change review criteria (the categorization table above) to code review checklists for any PR touching `.msg`/`.srv`/`.action` files |

**Related Topics**

- **Defining Custom Messages, Services, and Actions**
- **`bloom` Release Process and Package Versioning in the ROS Package Index**
- **Git and Version Control Practices for Interface Packages**
- **Multi-Robot Fleet Deployment and Rolling Update Strategies**
- **QoS Policies and Their Interaction with Interface Compatibility**