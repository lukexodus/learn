## Converting Between Robot Description Formats

<syllabot_broad_topic/>

### Overview

A robot's description frequently needs to exist in more than one format across its lifecycle — authored in URDF/Xacro for ROS-ecosystem tooling (MoveIt, ros2_control, RViz), converted to SDF for Gazebo simulation, imported into MJCF for MuJoCo-based reinforcement learning, and aggregated into USD for large-scale Omniverse/Isaac Sim digital-twin pipelines. Each of these formats, as covered in their respective items, has a distinct structural model (tree-based vs. nested-body vs. layered-composition), distinct native capabilities (kinematic loops, contact parameters, multi-DOF joints), and distinct ecosystem assumptions. Converting between them is rarely a lossless, purely mechanical operation — it requires understanding which capabilities each format supports natively, which require workarounds, and which simply don't survive the round trip.

### Key Points

- Conversion fidelity is fundamentally bounded by the **least expressive format's capability set** in any given direction — converting from a more expressive format (e.g., SDF's native kinematic loops) into a less expressive one (URDF's strict tree) necessarily either loses information or requires an approximating workaround, while the reverse direction (URDF into SDF) is comparatively safe since SDF is structurally a superset for the tree case.
- The **most common recurring loss categories** across nearly every format pair are: kinematic loops (only SDF, MJCF via equality constraints, and USD represent natively), native contact/friction parameters (URDF has none, requiring extension tags), and multi-DOF composite joints (URDF requires dummy links; MJCF and USD do not).
- Round-trip conversion (format A → format B → format A) is **not guaranteed to reproduce the original file**, even when no semantic information is lost, because most target formats don't preserve authoring-time constructs (Xacro macros, MJCF's default classes, USD's layer structure) — these are typically fully expanded/flattened during conversion and cannot be automatically reconstructed.
- **Validation after conversion is not optional** — the same validation checklist introduced under CAD-to-simulation conversion (joint limits, mass/inertia plausibility, collision geometry alignment, self-collision matrix regeneration) applies equally to any format-to-format conversion, since the same categories of silent, non-obviously-wrong error (unit mismatches, reference-frame mismatches, dropped constraints) can occur in either direction.

### Why Conversion Is Lossy: Capability Mismatches

```mermaid
flowchart TD
    A["URDF: strict tree, no native contact params, one joint per connection"] -->|"convert to"| B["SDF: supports loops, native surface/contact params, still tree-friendly"]
    B -->|"convert to"| A
    A -->|"convert to"| C["MJCF: nested-body tree, multi-joint-per-body, default classes"]
    C -->|"convert to"| A
    A -->|"convert to"| D["USD: layered composition, joint connectivity decoupled from hierarchy"]
    D -->|"convert to"| A
    B -.->|"loop info lost"| A
    C -.->|"multi-joint composite loses simplification"| A
    D -.->|"layer/composition structure lost"| A
```

Each arrow above corresponds to a real, commonly-used conversion path, and the dashed "lossy" arrows highlight that **the reverse direction of any conversion into URDF is where capability loss concentrates**, precisely because URDF is the most structurally constrained of the four formats discussed across this chapter.

### URDF ↔ SDF

**URDF → SDF** is generally the safest and most common direction, since SDF's model structure can represent everything a URDF tree expresses, plus additional native capabilities:

- Link/joint tree structure translates directly.
- Visual/collision geometry, inertial properties carry over with straightforward structural remapping (URDF's `<inertial>` block maps to SDF's equivalent element).
- **Gazebo-specific extension tags** (contact stiffness, friction, sensor plugins) authored as `<gazebo>` blocks in the URDF source (as discussed under URDF best practices) are typically the actual source of the resulting SDF's native `<surface>` and sensor elements — the extension-tag mechanism exists specifically to carry this Gazebo-relevant information through the conversion, since raw URDF alone has nowhere to express it.
- **What doesn't carry over automatically**: if the URDF source has no `<gazebo>` extension tags at all, the resulting SDF model will have only default/unspecified contact and friction behavior, since there was never any explicit information present for the converter to translate — a URDF author intending simulation-quality contact behavior needs to have authored the Gazebo extension tags in the first place, not merely rely on the conversion step to infer them.

**SDF → URDF** is the lossier direction:

- Kinematic loops (natively representable in SDF via joints not constrained to a strict tree) have no direct URDF equivalent and must either be dropped, approximated as an open chain, or handled by a workaround outside URDF proper.
- Native `<surface>` contact/friction parameters have no native URDF element and must be re-expressed as Gazebo (or another simulator's) extension tags if the target tooling supports them, or are simply lost if the target consumer is a pure-URDF tool with no such extension mechanism.
- Multiple models within one SDF `<world>` file have no URDF equivalent, since URDF describes a single robot — a multi-model SDF world converted "to URDF" only meaningfully applies to extracting one model at a time, not the world composition itself.

### URDF ↔ MJCF

**URDF → MJCF**: MuJoCo can load URDF files directly (as noted under the MJCF format item), making this the most common and best-supported conversion path in practice, since it's built into MuJoCo's own model-loading pipeline rather than requiring an external tool:

- The link/joint tree maps onto MJCF's nested-body structure, with URDF's explicit parent/child joint relationships translated into MJCF's implicit nesting-equals-connectivity model.
- URDF's dummy-link workaround for composite/multi-DOF joints (three stacked revolute joints via intermediate zero-mass links, as discussed under URDF best practices and the CAD-conversion joint-mapping table) converts mechanically correctly into MJCF, but doesn't automatically collapse into MJCF's more natural multiple-joints-per-body representation — the imported model will typically still contain the URDF-style dummy bodies rather than being restructured to exploit MJCF's more compact native representation, meaning some of MJCF's authoring advantages aren't automatically realized purely by importing a URDF file as-is.
- Inertial properties, if present and valid in the URDF source, generally carry through directly; if a URDF link omits `<inertial>` (a validity problem in URDF itself, as flagged under URDF best practices), MuJoCo's inertia-inference-from-geometry behavior (noted under the MJCF format item) may mask what would otherwise be a fatal instability in a stricter URDF-only physics engine — a case where a target format's more forgiving defaults can actually hide a source-format authoring defect rather than surfacing it.

**MJCF → URDF** is comparatively uncommon in practice (MJCF is more often a downstream target than a source needing export back to URDF), and is lossy for largely the same structural reasons as SDF → URDF: MJCF's native multi-joint-per-body composite joints, `<site>` elements (no direct URDF equivalent), and `<default>` class-based attribute inheritance (which would need to be fully resolved/flattened, since URDF has no equivalent mechanism) all represent one-way capability loss.

### URDF/SDF/MJCF ↔ USD

Conversion into USD is typically framed, as discussed under the OpenUSD item, as **data ingestion** — URDF-described kinematics are one of several source formats aggregated into a USD stage, generally via `UsdPhysics` schema application to newly-created USD prims representing the source robot's links and joints:

- The link/joint tree becomes USD prims with `PhysicsRigidBodyAPI`, `PhysicsCollisionAPI`, and joint-type prims (`FixedJoint`, `RevoluteJoint`, etc.) connected via `body0`/`body1` relationships, as described under the USD physics schema discussion — a structurally different representation (applied APIs plus explicit joint relationships, decoupled from prim hierarchy) rather than a direct tree-to-tree mapping.
- Because USD's joint connectivity is explicitly decoupled from scene-graph nesting (unlike URDF's tree-is-the-structure model or MJCF's nesting-is-connectivity model), a URDF-to-USD converter has latitude in how it organizes the resulting prim hierarchy for authoring/organizational clarity, independent of how the underlying `ArticulationRootAPI`-marked joint graph is actually structured — this is a genuine flexibility advantage of the target format, not merely an implementation detail.
- **What's typically not automatically gained**: converting a URDF or SDF source into USD doesn't retroactively add USD's composition/layering benefits (non-destructive overrides, multi-author referencing) unless the conversion process or subsequent authoring deliberately organizes the result to take advantage of them — a straightforward flat conversion produces a valid but non-layered USD file that doesn't yet exploit USD's distinguishing architectural strength.

**USD → URDF/SDF/MJCF** (extracting a single robot's kinematic description back out of a larger composed USD scene) requires first resolving USD's full composition (flattening all referenced/layered content into the final, as-simulated joint/body graph) before the extraction can even begin, then mapping that flattened articulation structure onto the target format's more constrained tree/hierarchy model — generally the least common conversion direction in practice, since USD's role in most current pipelines (as discussed under the OpenUSD item) is as a downstream aggregation target rather than a source robot-authoring format meant to be re-exported.

### General Conversion Pitfalls (Format-Agnostic)

These recur across essentially every conversion pair discussed above, and mirror concerns already raised under the CAD-import pipeline and inertial-property estimation items, since format-to-format conversion shares the same fundamental risk profile as CAD-to-simulation conversion — both are "translate a physical/kinematic description from one representation to another" problems:

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unit convention mismatches | Silently wrong dynamics (model "looks right," behaves wrong) | Explicit unit verification at each conversion step, not just visual inspection |
| Reference frame mismatches (inertia, joint origins) | Physically implausible or unstable dynamics | Verify inertia tensors and joint origins are expressed in the target format's expected frame convention |
| Dropped simulator-specific extension data | Default/generic contact, friction, or sensor behavior silently substituted | Confirm which extension mechanism (if any) the target format/tool supports and re-author if needed |
| Collision geometry re-simplification not re-applied | A previously-simplified collision proxy may not survive a conversion round-trip intact, or a converter may substitute the full visual mesh as a naive fallback | Re-verify collision geometry simplicity in the converted output, don't assume it was preserved |
| Self-collision/ACM configuration not regenerated | Stale or entirely absent self-collision exclusion in the new format/tool | Regenerate the target ecosystem's self-collision configuration (e.g., SRDF's ACM) against the converted model, as emphasized under self-collision handling |
| Authoring-time constructs (Xacro macros, MJCF defaults, USD layers) flattened irreversibly | Loss of maintainability/parameterization in the converted file, even with no semantic simulation difference | Treat the pre-conversion source as the authoritative, maintained file; treat the converted output as a build artifact, not a new source of truth to hand-edit |

```mermaid
flowchart TD
    A["Source format file"] --> B["Run conversion tool/pipeline"]
    B --> C["Converted target-format file"]
    C --> D["Validate: joint limits, mass/inertia plausibility"]
    D --> E["Validate: collision geometry simplicity preserved"]
    E --> F["Regenerate target ecosystem's self-collision configuration"]
    F --> G{"All checks pass?"}
    G -- No --> H["Diagnose against known pitfall categories, correct source or conversion config"]
    H --> B
    G -- Yes --> I["Converted model trusted for simulation use"]
```

### Treating Source Format as Authoritative

A practical convention that follows directly from the lossiness and non-reversibility discussed above: maintain and hand-edit only the original authoring-time source (Xacro source, not its expanded URDF; MJCF authored with `<default>` classes, not a flattened export; a USD stage's editable layers, not a fully-flattened composed output), and treat every converted output as a **regenerable build artifact** — analogous to compiled code versus source code. This avoids the common failure mode of a team's canonical robot description silently drifting out of sync because someone hand-edited a converted file directly rather than the true source, an error that becomes very difficult to detect later since the hand-edited converted file will look entirely valid in its own format.

### Comparison: Conversion Direction Fidelity Summary

| From \ To | URDF | SDF | MJCF | USD |
| --- | --- | --- | --- | --- |
| URDF | — | High fidelity (safe direction) | High fidelity (native MuJoCo URDF import) | Moderate (ingestion-oriented, generally reliable for tree-structured robots) |
| SDF | Lossy (loops, native contact params dropped) | — | Uncommon path; similar loss profile to SDF→URDF for MJCF-incompatible features | Moderate (both support richer-than-URDF structure, but differing native models) |
| MJCF | Lossy (multi-joint-per-body, defaults, sites dropped) | Uncommon path | — | Moderate; both support flexible connectivity but via different mechanisms |
| USD | Lossy (requires full composition flattening first) | Lossy (same flattening requirement) | Lossy (same flattening requirement) | — |

### Related Topics

- URDF structure and best practices, SDF world and model description files, MJCF format for MuJoCo-based models, OpenUSD and Universal Scene Description for robotics (individual format capabilities referenced throughout)
- Importing CAD assemblies into simulation-ready models (shares the same general lossy-translation pitfall profile)
- Mass, inertia, and center-of-mass estimation from geometry (reference-frame and unit-consistency concerns during conversion)
- Self-collision handling for articulated robots (post-conversion Allowed Collision Matrix regeneration)
- Xacro macros for parameterized robot models (authoring-time source vs. expanded-output distinction)