## Component-Sharing versus Component-Swapping Modularity

### Overview

Component-sharing and component-swapping represent two distinct modularity strategies within Ulrich's product architecture taxonomy, each solving a different design problem. Component-sharing modularity uses one common module across multiple distinct product variants; component-swapping modularity uses one common base platform paired with interchangeable variant modules. Both reduce design and manufacturing cost through reuse, but they achieve this through opposite directions of standardization.

### Component-Sharing Modularity

#### Definition

In component-sharing modularity, a single standardized module is shared across a family of different products or configurations, while the rest of each product's design varies.

#### Mechanism

- One module design is reused, unchanged, across multiple distinct systems
- The surrounding system design (everything other than the shared module) differs between products, but each is built around the same common component
- This is the inverse relationship of component-swapping: here, the module is fixed and the surrounding product varies

#### Robotics Example

A single standardized joint actuator module (fixed torque rating, fixed mechanical/electrical interface) is used identically across a robotic arm, a legged robot's hip joint, and a pan-tilt sensor mount. The actuator module itself does not change between these three products; only the surrounding mechanical structure, kinematic arrangement, and control software differ.

### Component-Swapping Modularity

#### Definition

In component-swapping modularity, a common base platform remains fixed, while different variant modules can be attached to it to create different product configurations.

#### Mechanism

- The base/platform component is standardized and shared across a product family
- Multiple interchangeable modules, each providing a different capability or variant, can be swapped onto the same base to produce different configurations
- This is the inverse relationship of component-sharing: here, the base is fixed and the attached module varies

#### Robotics Example

A single standardized robotic arm base (fixed wrist interface, fixed mechanical/electrical/communication interface) can accept different end-effector modules — a parallel gripper, a soft actuator gripper, a welding tool, or a camera module — depending on the task. The base does not change; the swapped module determines the resulting product's function.

### Structural Comparison (svg_diagram)

```mermaid
flowchart TB
    subgraph Component-Sharing
    S1[Shared Module - Fixed] --> P1[Product A - Varies]
    S1 --> P2[Product B - Varies]
    S1 --> P3[Product C - Varies]
    end

    subgraph Component-Swapping
    B1[Base Platform - Fixed] --> M1[Module X - Variant 1]
    B1 --> M2[Module Y - Variant 2]
    B1 --> M3[Module Z - Variant 3]
    end
```

### Key Distinctions

| Aspect | Component-Sharing | Component-Swapping |
| --- | --- | --- |
| What is fixed | The shared module | The base platform |
| What varies | The surrounding product/system | The attached variant module |
| Primary economic benefit | Amortizes design/manufacturing cost of one module across many products | Enables product variety from one base without redesigning the base |
| Typical use case | A common actuator or sensor reused across a product line | A common robot chassis/arm accepting different end-effectors |
| Reconfiguration direction | Not typically reconfigured post-manufacture; shared at design time | Often reconfigured post-manufacture (field-swappable) |

### When Each Strategy Applies

#### Component-Sharing Is Favored When

- A specific component (actuator, sensor, controller board) has high non-recurring design/validation cost, and reusing it unchanged across products amortizes that cost
- Products in the family have different overall forms but a genuine common need for the identical underlying component (e.g., the same load-bearing joint actuator suits several distinct robot types)
- Manufacturing volume benefits (economies of scale) outweigh the performance cost of using a generalized component rather than one custom-optimized for each product

#### Component-Swapping Is Favored When

- The customer-facing value of the product family lies in task flexibility from a single owned base (e.g., one robotic arm base usable for many different tasks depending on which tool is attached)
- Field reconfigurability is a functional requirement, not just a manufacturing-cost consideration — the end user, not just the manufacturer, needs to change the module
- The base platform represents the majority of the system's cost or complexity, making it economically attractive to standardize the base and vary only the comparatively simpler/cheaper attached modules

**Example**

```plaintext
Modular robot product line using both strategies together:

Component-sharing:
  A validated 12 Nm smart-servo joint module is used,
  unmodified, in three different products: a 6-DOF arm,
  a 4-legged walking robot, and a 2-DOF pan-tilt mount.

Component-swapping:
  The 6-DOF arm's wrist interface is standardized so that
  three different end-effector modules — parallel gripper,
  suction cup array, and soft gripper — can each be
  attached to the same arm base depending on the task at hand.
```

This example illustrates that the two strategies are not mutually exclusive within a single product family — component-sharing typically operates at the level of individual sub-components (joints), while component-swapping typically operates at the level of a larger platform (the arm as a whole accepting different tools).

#### Key Points

- Component-sharing fixes the module and varies the surrounding product; component-swapping fixes the base platform and varies the attached module — the two strategies are structurally inverse
- Component-sharing's main benefit is amortizing a component's design and manufacturing cost across a product family
- Component-swapping's main benefit is enabling functional variety (often field-reconfigurable) from a single owned base
- Both strategies rely on the same underlying enabler: a stable, standardized interface (see defining modularity: coupling, cohesion, and abstraction) that permits substitution on one side of the interface without redesigning the other
- Real product families frequently combine both strategies at different levels of the system hierarchy — shared components at a fine-grained level, swappable modules at a coarser platform level

**Next Steps**

- Ulrich's complete product architecture taxonomy: slot, bus, and sectional modularity
- Platform-based design strategies for robotic product families
- Interface standardization trade-offs across shared versus swapped components
- Economic analysis of component reuse versus product-specific optimization
- Field-reconfigurable end-effector design for modular robotic arms