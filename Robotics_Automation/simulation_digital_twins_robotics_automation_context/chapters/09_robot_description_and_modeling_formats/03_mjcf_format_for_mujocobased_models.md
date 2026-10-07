## MJCF Format for MuJoCo-Based Models


### Overview

MJCF (MuJoCo XML Configuration Format) is MuJoCo's native model description format. MuJoCo can load XML model files in its native MJCF format, as well as in the more limited URDF format, and it was designed as a scalable format so users can start with small models and progressively add detail, aided by an extensive default-setting mechanism inspired by CSS. MJCF's structural philosophy differs fundamentally from URDF's, which has direct consequences for how models are authored, composed, and extended.

### Key Points

- MJCF's kinematic tree is built from **literally nested `<body>` XML elements**, in contrast to URDF where links exist as a flat collection connected by separately-specified parent/child joints — in MJCF, the child body is literally a child of the parent body in the XML sense, not connected via a separate joint element referencing both.
- A joint defined inside a `<body>` does not connect that body to its parent in the URDF sense; instead, its function is to create motion degrees of freedom between the body and its parent, and if no joints are defined within a body, that body is welded (rigidly fixed) to its parent by default.
- A single `<body>` **can contain multiple joints**, meaning composite/multi-DOF joints (e.g., a ball-and-socket approximated by three orthogonal hinges) don't require dummy intermediate bodies as URDF's one-joint-per-connection structure often does — the primitive joints forming a desired composite joint are simply defined together within the same body.
- MJCF's **default class (`<default>`) mechanism**, explicitly compared by MuJoCo's own documentation to CSS cascading, lets shared attribute sets be defined once and applied across many elements, substantially reducing repetition relative to hand-written URDF/XML and serving a role loosely analogous to Xacro's macros/properties but built natively into the format itself.

### Kinematic Tree Structure

#### Worldbody and Nested Bodies

The main part of an MJCF file is an XML tree created by nested `<body>` elements, where the top-level body is special and called `worldbody`. Every other body is nested inside its parent body element directly:

```xml
<mujoco model="simple_arm">
  <worldbody>
    <body name="base_link" pos="0 0 0.1">
      <geom type="cylinder" size="0.1 0.1" mass="2.0"/>
      <body name="upper_arm" pos="0 0 0.2">
        <joint name="shoulder" type="hinge" axis="0 1 0" range="-90 90"/>
        <geom type="capsule" fromto="0 0 0  0 0 0.3" size="0.03" mass="1.2"/>
        <body name="forearm" pos="0 0 0.3">
          <joint name="elbow" type="hinge" axis="0 1 0" range="0 150"/>
          <geom type="capsule" fromto="0 0 0  0 0 0.25" size="0.025" mass="0.8"/>
        </body>
      </body>
    </body>
  </worldbody>
</mujoco>
```

```mermaid
flowchart TD
    A["worldbody (top-level, implicit)"] --> B["body: base_link"]
    B --> C["body: upper_arm (joint 'shoulder' defined inside)"]
    C --> D["body: forearm (joint 'elbow' defined inside)"]
    note1["Contrast with URDF: joints do NOT connect parent/child.
Nesting itself defines parent-child.
Joints inside a body create DOF relative to its actual XML parent."]
```

This is the single most important structural distinction from URDF: in URDF, a `<joint>` element explicitly names a `<parent>` and `<child>` link, and links themselves have no inherent nesting relationship. In MJCF, parent-child structure is the XML nesting itself, and a `<joint>` element found inside a body only specifies *what kind of relative motion* is permitted between that body and its (already XML-determined) parent — not *which bodies* are connected.

#### Joints as Degree-of-Freedom Specifiers

Because a joint's role is purely to add degrees of freedom rather than to establish connectivity, MJCF allows:

- **Zero joints in a body**: the body is rigidly welded to its parent (equivalent to a URDF `fixed` joint, but expressed by omission rather than an explicit joint type).
- **Multiple joints in one body**: e.g., three `hinge` joints with orthogonal axes defined within the same body compose into a 3-DOF ball-joint-like motion, without needing the zero-mass dummy intermediate bodies a URDF author would typically insert between three sequential single-DOF joints — MuJoCo's own documentation notes there is no need to create such dummy bodies, contrasting explicitly with the common URDF workaround pattern.
- **`<freejoint>`**: a special element granting a body full unconstrained 6-DOF motion relative to its parent (typically the world) — the standard way to represent a free-floating base link (a mobile robot chassis, a legged robot's torso, a thrown/dropped object) without manually specifying six stacked primitive joints.

#### Geoms, Sites, and Bodies vs. URDF's Link Structure

Within each `<body>`, geometry and other attached entities are declared as siblings of any joints:

- **`<geom>`**: serves both visual and collision roles depending on its `group` and `contype`/`conaffinity` attributes — unlike URDF's strict separation into distinct `<visual>` and `<collision>` elements, a single MJCF geom can be used for both purposes, or separate geoms can be authored for visual-only vs. collision-only roles by convention (commonly done for performance, mirroring the same simplified-collision-geometry principle discussed under URDF best practices, just expressed through geom grouping/attributes rather than distinct XML tags).
- **`<inertial>`**: explicit mass/inertia specification per body, structurally similar in purpose to URDF's `<inertial>` block; if omitted, MuJoCo can infer inertial properties from the body's geoms' geometry and density, a convenience with no direct URDF equivalent (URDF requires explicit inertial values or external tooling to compute them).
- **`<site>`**: a lightweight, non-colliding reference frame attached to a body — used for sensor attachment points, end-effector reference frames for control, or visualization markers, without the overhead of a full additional body/geom. This has no direct URDF equivalent and is commonly used where a URDF author might otherwise create a zero-mass dummy link purely to mark a frame of interest.

### The Default Class Mechanism

MJCF's `<default>` element hierarchy lets shared attributes be defined once and referenced by many elements via a `class` attribute, explicitly analogized in MuJoCo's documentation to CSS cascading in HTML:

```xml
<mujoco>
  <default>
    <default class="arm_link">
      <geom type="capsule" rgba="0.7 0.7 0.7 1" density="1000"/>
      <joint type="hinge" damping="0.1" frictionloss="0.05"/>
    </default>
  </default>
  <worldbody>
    <body name="upper_arm">
      <joint class="arm_link" name="shoulder" axis="0 1 0"/>
      <geom class="arm_link" fromto="0 0 0  0 0 0.3" size="0.03"/>
    </body>
  </worldbody>
</mujoco>
```

Any body/geom/joint referencing `class="arm_link"` inherits the specified defaults, only needing to override attributes that differ per-instance (position, specific dimensions). This directly addresses the same repetition problem Xacro solves for URDF, but as a native part of the format rather than a separate preprocessing/macro layer — there is no equivalent "expansion" step comparable to Xacro's macro processing, since MJCF's parser and compiler resolve defaults directly.

### Meta-Elements: Include, Frame, and Composite/Flexcomp

MJCF designates several elements as **meta-elements** — not strictly part of the low-level format itself, but instructions to the compiler that disappear from the model upon saving, distinct from the simulation-relevant elements themselves:

- **`<include>`**: specifies the name of another XML file to be included, with its location relative to the main MJCF file's directory — directly analogous to SDF's `<include>` tag for reusable model files, letting a robot description or a scene asset be authored once and referenced from multiple top-level models.
- **`<frame>`**: a pure coordinate transformation that can wrap any group of elements in the kinematic tree; after compilation, frame elements disappear and their transformation is folded directly into their children — a convenience for grouping and repositioning a subtree without introducing an actual dynamic body.
- **`<composite>` and `<flexcomp>`**: procedural-generation meta-elements that expand into other MJCF elements (bodies, joints, geoms) at compile time — used to generate structured repeated patterns (e.g., a chain, a cloth grid, a rope) without hand-authoring every constituent body/joint, an authoring convenience whose generated output is genuinely new elements added to the model, contrasted with `frame`/`include` which primarily reorganize or reuse rather than generate new structure.

```mermaid
flowchart TD
    A["MJCF source file"] --> B["include: pull in external XML file content"]
    A --> C["frame: wrap subtree with a coordinate transform"]
    A --> D["composite/flexcomp: procedurally generate bodies/joints/geoms"]
    B --> E["Compiler resolves all meta-elements"]
    C --> E
    D --> E
    E --> F["Final compiled model: meta-elements no longer present"]
```

### Handling of Massless/Dummy Bodies

MuJoCo's compiler includes a `boundmass` option, described as a quick fix for poorly designed models that contain massless moving bodies, such as the dummy bodies often used in URDF models to attach sensors — explicitly noting that in MuJoCo there is no need to create dummy bodies for this purpose, since `<site>` elements (as discussed above) or MJCF's flexible multi-joint-per-body structure typically eliminate the need for the zero-mass placeholder links common in URDF authoring practice. This directly parallels, but resolves via different mechanism, the zero/near-zero inertia instability concern raised under URDF best practices — MJCF's design reduces the situations in which an author would be tempted to introduce a massless body in the first place.

### MJCF vs. URDF: Structural Comparison

| Aspect | URDF | MJCF |
| --- | --- | --- |
| Kinematic connectivity | Explicit `<joint>` naming `<parent>`/`<child>` link names | Implicit via XML nesting of `<body>` elements |
| Joint role | Defines both connectivity and DOF simultaneously | Defines only DOF; connectivity is separate (nesting) |
| Multi-DOF composite joints | Requires dummy intermediate links, one joint each | Multiple joints directly within one body, no dummy bodies needed |
| Repetition/templating | External Xacro macro layer | Native `<default>` class mechanism |
| Reference frames without dynamics | Typically a zero-mass dummy link | Native `<site>` element |
| Reusable file composition | No native equivalent (Xacro `<xacro:include>` for macros) | Native `<include>` meta-element |
| Kinematic loops | Not supported (strict tree) | Supported via `<equality>` constraints (not part of the core body tree itself) |
| Inertial property inference | Must be explicit or externally computed | Can be inferred from geom geometry and density if omitted |

### Kinematic Loops via Equality Constraints

Like URDF, MJCF's core body-nesting tree is itself a strict tree (a body has exactly one XML parent). Closed kinematic loops (parallel mechanisms, four-bar linkages) are represented not by the tree structure itself but via a separate `<equality>` constraint element that constrains two otherwise-tree-connected points/bodies to coincide, effectively imposing the loop-closure condition on top of an underlying open-chain tree — conceptually similar to how SDF and simulator-specific loop-closure handling was described for URDF-based workflows, but expressed as a first-class MJCF element rather than requiring an external mechanism.

### Practical Workflow Notes

- **Starting simple, adding detail incrementally**: MJCF's design philosophy explicitly favors starting with minimal models (default joint/geom types, inferred inertial properties) and progressively adding detail (explicit inertial tensors, contact parameters, actuator definitions) as needed — a stated design goal distinct from URDF/SDF's more uniformly-explicit-from-the-start convention.
- **URDF import**: MuJoCo can load URDF files directly (with MuJoCo-specific URDF extensions available for aspects URDF doesn't natively express), making URDF-authored robots importable into MuJoCo without a full MJCF rewrite, though gaining full access to MJCF-specific features (composite/flexcomp generation, native site elements, the default-class mechanism) typically requires migrating to native MJCF authoring.

[Unverified] Exact attribute names, default values, and the current set of supported joint/geom/sensor types evolve across MuJoCo versions; authoritative current details should be confirmed against MuJoCo's own XML reference documentation for the specific version in use rather than assumed stable across releases.

### Related Topics

- URDF structure and best practices (structural comparison and import source)
- SDF world and model description files (comparison of include/reuse mechanisms)
- Self-collision handling for articulated robots (geom contype/conaffinity as MJCF's ACM-equivalent mechanism)
- Soft contact and compliant contact models (MJCF's solref/solimp contact parameters)
- MuJoCo actuator and sensor model authoring
- Composite and flexcomp procedural generation for cloth, rope, and chain structures