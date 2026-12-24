## Managing Interface Evolution over Module Generations

### Overview

Modular robotic systems are rarely static: over a product's lifetime, individual module types are redesigned, improved, or replaced by newer generations, while the surrounding system and other modules may remain unchanged for years. Managing this evolution — allowing interfaces to improve over time without breaking the stability and interchangeability that made the system modular in the first place — is a distinct discipline from initial interface design, addressed only briefly under interface contracts and specification documents. This topic examines the concrete mechanisms for evolving interfaces safely across module generations.

### The Central Tension

Interface evolution sits at the intersection of two goals established elsewhere that pull in opposite directions:

- **Stability** (see principles of clean interface design): an interface, once published, should change as rarely as possible so dependent modules continue to function without modification
- **Improvement**: real modules genuinely need to evolve — new sensing capabilities, better performance, corrected design flaws, new safety features — and an interface that can never change becomes a permanent constraint on system improvement

Managing interface evolution is the practice of allowing genuine improvement while minimizing the disruption to existing, deployed modules that depend on the older interface.

### Backward Compatibility Strategies

#### Additive-Only Changes

- The safest form of evolution: a new module generation adds new optional fields, commands, or capabilities to its interface without altering or removing anything from the existing contract
- Existing consumers that only understand the old interface simply ignore the new, unrecognized fields; new consumers that understand the extended interface can make use of the additional capability
- This pattern depends on the original interface being designed with extensibility in mind (e.g., a message schema that explicitly reserves space for future fields, or a protocol that tolerates unrecognized fields gracefully rather than failing on them)

#### Version Negotiation

- A module declares which interface version(s) it supports (often as part of its capability declaration, discussed under mechanical, electrical, and informational interface types); the consuming system queries this at startup and adapts its communication accordingly
- This allows a system to simultaneously support a mix of old- and new-generation modules, as long as the negotiation mechanism itself remains stable across all versions
- Negotiation is essential in systems where modules of different generations may need to coexist during a gradual fleet-wide upgrade, rather than requiring a synchronized, all-at-once replacement

#### Adapter/Shim Layers

- When a breaking change is unavoidable, an adapter module or software shim can translate between the old and new interface, allowing legacy modules to continue operating within a system that has otherwise moved to the new interface generation
- This isolates the cost of the breaking change to the adapter itself, rather than requiring every consumer of the interface to be individually updated

### Semantic Versioning for Hardware/Firmware Interfaces

Adapting the semantic versioning convention (MAJOR.MINOR.PATCH) from software to modular robotic interfaces:

- **MAJOR version increment**: a breaking change — existing consumers will not function correctly without modification (e.g., a changed unit, removed field, or altered command semantics)
- **MINOR version increment**: a backward-compatible addition — new optional capability added without altering existing behavior (e.g., new field, new optional command)
- **PATCH version increment**: a backward-compatible correction — a bug fix or clarification that does not change the documented contract's meaning, only its correct implementation

This versioning discipline gives consumers a reliable signal for how cautiously to treat an interface update: a MINOR or PATCH update should be safe to adopt without review, while a MAJOR update requires explicit evaluation of compatibility impact.

### Interface Evolution Decision Flow (svg_diagram)

```mermaid
flowchart TD
    A[New Module Generation Proposed] --> B{Change Alters Existing Contract Behavior?}
    B -- No, Additive Only --> C[Increment MINOR Version]
    B -- Yes, Breaking Change --> D{Can Old Behavior Be Preserved via Adapter?}
    D -- Yes --> E[Introduce Adapter/Shim, Increment MAJOR Version]
    D -- No --> F[Increment MAJOR Version, Define Deprecation Timeline]
    C --> G[Publish Updated Specification Document]
    E --> G
    F --> G
```

### Deprecation Policy

A managed deprecation process gives dependent systems time to migrate rather than breaking unexpectedly:

1. **Announcement**: the new interface version is published alongside an explicit statement that the old version is deprecated, with a defined support end-date or milestone
2. **Overlap period**: both old and new interface versions remain supported simultaneously, typically via version negotiation or adapter layers, allowing gradual migration
3. **Sunset**: after the announced deprecation period, support for the old interface version is formally withdrawn, and new module generations are no longer required to maintain compatibility with it

The length of the overlap period should be driven by the realistic replacement cycle of deployed modules — a system with modules expected to remain in service for many years requires a longer overlap period than one with frequent hardware refresh cycles.

### Managing Physical (Mechanical/Electrical) Interface Evolution

Evolving mechanical and electrical interfaces is generally harder than evolving informational interfaces, since physical connectors and mounting geometry cannot be "patched" the way a message schema can:

- **Mechanical/electrical interfaces should be changed far more conservatively** than informational interfaces, since a mechanical/electrical breaking change requires physically replacing the connector or mounting hardware on every affected module, not merely updating software
- Where possible, new capability should be added within the electrical envelope of an existing connector (e.g., using previously reserved/unused pins) rather than requiring a new connector design, preserving mechanical/electrical backward compatibility even as the informational layer evolves
- When a physical interface change is truly unavoidable, a mechanical adapter (a physical shim connecting old and new connector types) can serve the same bridging role as a software adapter layer, at the cost of added mass, complexity, and potential reliability impact per interface (see costs and risks of over-modularization)

**Example**

```plaintext
Evolution of a joint actuator module interface across
three generations:

Gen 1 (v1.0): CAN message with position_rad, velocity_rad_s,
  torque_nm fields. 6-pin connector: power + CAN-H/CAN-L +
  GND + shield (2 pins reserved, unused)

Gen 2 (v1.1, MINOR): Adds optional temperature_c field to
  the same CAN message. Old Gen 1 consumers ignore the new
  field; systems supporting v1.1 read it.
  -> Same 6-pin connector, no mechanical/electrical change.

Gen 3 (v2.0, MAJOR): Changes position_rad from a relative-
  to-home convention to an absolute encoder convention --
  a breaking semantic change. Uses the 2 previously
  reserved connector pins to add a dedicated safety-stop
  signal line.
  -> Mechanical/electrical: backward compatible (existing
     connector geometry unchanged, new pins were reserved
     for this purpose)
  -> Informational: breaking change, requires MAJOR version
     bump and an announced deprecation timeline for v1.x
     consumers, or a firmware adapter translating position
     conventions for legacy consumers during the overlap
     period.
```

#### Key Points

- Interface evolution must balance stability (existing modules keep working) against the genuine need for improvement over module generations, and cannot resolve this tension by simply refusing to change
- Additive-only changes, version negotiation, and adapter/shim layers are the primary mechanisms for evolving an interface while preserving backward compatibility for deployed modules
- Semantic versioning (MAJOR.MINOR.PATCH) gives dependent systems a reliable signal for how much compatibility risk a given interface update carries
- A formal deprecation policy — announcement, overlap period, sunset — manages the transition away from an old interface version without abruptly breaking systems that have not yet migrated
- Mechanical and electrical interfaces should be evolved far more conservatively than informational interfaces, since physical interface changes cannot be patched in software and require physical hardware replacement or adapters; reserving unused connector pins in early interface generations is a common practice specifically to enable future informational evolution without a physical interface change

### Evolution Mechanism Summary

| Mechanism | Applies To | Preserves Compatibility By |
| --- | --- | --- |
| Additive-only change | Informational interfaces | New fields ignored by old consumers |
| Version negotiation | Informational interfaces | Runtime capability declaration and adaptation |
| Software adapter/shim | Informational interfaces | Translating between old and new schema |
| Reserved connector pins | Electrical interfaces | Allowing new signals without new connector |
| Mechanical adapter | Mechanical interfaces | Physical bridge between old and new geometry |
| Deprecation policy | All interface types | Managed transition period before sunset |

**Next Steps**

- Semantic versioning implementation details for embedded/firmware interfaces
- Protocol design patterns supporting graceful field extensibility (e.g., TLV encoding)
- Fleet management strategies for mixed-generation modular robotic deployments
- Mechanical adapter design principles for legacy interface support
- Organizational governance processes for approving and tracking interface version changes