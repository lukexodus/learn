## Open standards for 3D and scene description


### Definition and Purpose

A Digital Twin is not only a data model of an asset's properties (as covered by AAS or OPC UA information modeling) — many Digital Twin applications (factory simulation, robotics training, AR/VR visualization, physics-based digital twins) also require a **geometric and spatial representation**: 3D meshes, materials, hierarchical scene composition, animation, and physical properties for simulation. Open standards for 3D and scene description solve the same interoperability problem as AAS/OPC UA, but for the *visual and spatial* layer rather than the *property/telemetry* layer — allowing a 3D asset authored in one tool to be composed, simulated, and rendered correctly across an entire multi-vendor pipeline without lossy or manual conversion at every tool boundary.

Two standards dominate this space with distinct, complementary roles: **OpenUSD (Universal Scene Description)** for authoring-time composition and simulation, and **glTF** for runtime delivery and lightweight interchange.

### OpenUSD (Universal Scene Description)

OpenUSD is a high-performance, open-source 3D scene description framework originally developed by Pixar, used to non-destructively compose, describe, and exchange complex scene data across diverse software applications and rendering pipelines. It was created initially to solve film-production pipeline problems (many artists, many tools, one evolving scene) and has since been adopted as the foundational data model for industrial digital twin platforms.

**Core architectural concepts:**

- **Scene Graph / Stage**: A USD **Stage** is the composed, in-memory representation of a scene — a hierarchical tree of **Prims** (primitives), each identified by a path (e.g., `/World/Factory/Robot_Arm_01/Joint_02`).
- **Prims and Schemas**: A Prim is a node in the scene graph; its type is defined by a **Schema** (e.g., `UsdGeomMesh`, `UsdGeomXform`, `UsdPhysicsRigidBodyAPI`). Schemas are extensible — domain-specific schema families can be layered on top of the core (e.g., robotics joint schemas, physics schemas).
- **Layered Composition**: OpenUSD's core strength lies in its ability to represent a 3D scene as structured, layered data rather than a single monolithic file, enabling non-destructive editing across teams — multiple **Layers** (each potentially authored by a different team or tool) are composed together at runtime via well-defined **composition arcs** (references, sublayers, variants, payloads), so a lighting artist's layer and a mechanical engineer's geometry layer can coexist and be recomposed without either overwriting the other.
- **Variants**: A mechanism for representing configuration alternatives of the same asset (e.g., a machine with interchangeable tooling heads) within a single USD asset, selectable at composition time.
- **File formats**: OpenUSD supports `.usda` (human-readable ASCII), `.usdc` (efficient binary), and `.usdz` (a zipped, self-contained package format), with `.usdz` optimized for distribution (notably as Apple's primary AR container format for iOS and visionOS).

**Governance**: OpenUSD is governed by the **Alliance for OpenUSD (AOUSD)**, an organization focused on the standardization, development, evolution, and growth of OpenUSD, an extensible framework for describing, composing, simulating, and collaboratively navigating and constructing 3D scenes, established in 2023 by founding members including Pixar, NVIDIA, Autodesk, Adobe, and Apple. In March 2026, AOUSD announced completion of the Core Specification 1.0 deliverable, a critical milestone in establishing OpenUSD as an international standard for 3D content creation and interchange, providing the first normative definition of OpenUSD's foundational data models, composition algorithm, and value resolution system — ensuring developers can rely on consistent, predictable behavior when working with OpenUSD across any compliant implementation.

**Recent developments (as of early 2026):** With Core Specification 1.0 now ratified, the Alliance is shifting focus toward scalability and performance, and has formed a Characters, Motion, and Interactivity (CMI) Interest Group to extend the standard's scope. OpenUSD v26.03 introduced a native Particle Field schema for 3D Gaussian splats, defined as the `UsdVolParticleField` schema family — allowing Gaussian splats (a photoreal volumetric capture technique) to exist natively alongside traditional USD primitives in the same scene graph, bringing photoreal volumetric reconstructions and lifelike 3D captures into standard layering, referencing, instancing, and override workflows for Physical AI and digital twin applications. [Unverified] The precise adoption timeline of Gaussian-splat schemas across mainstream DCC (Digital Content Creation) and simulation tools should be checked against current tool release notes, since native support rolls out incrementally per vendor.

### glTF (GL Transmission Format)

glTF, developed and governed by the **Khronos Group**, is a widely adopted 3D asset open standard for efficient delivery and loading of 3D scenes on diverse platforms, including the web. Where OpenUSD is optimized for complex, non-destructive authoring-time composition across large production pipelines, glTF is optimized as a compact, runtime-efficient **delivery** format — the "JPEG of 3D," designed for fast parsing and GPU-friendly loading rather than deep editorial composition.

**Core characteristics:**

- JSON-based scene structure (`.gltf`) or a binary-packed single-file variant (`.glb`) with embedded or referenced binary buffers for geometry/animation data
- PBR (Physically Based Rendering) material model built into the core specification for consistent cross-engine visual fidelity
- Extension mechanism (`KHR_*` and vendor extensions) allowing incremental capability growth (compression, variants, physics hints, lighting) without breaking base compatibility
- Broad native support across web (WebGL/WebGPU, `<model-viewer>`), game engines (Unity, Unreal), and AR frameworks

### OpenUSD ↔ glTF: Complementary Roles, Not Competitors

In relation to glTF, OpenUSD is typically used earlier in production for complex data composition and exchange, while glTF serves as the optimized, runtime-ready delivery format, and the USD layer structure enables 3D streaming by allowing a base scene to stream quickly, followed by progressive enhancement layers. Recognizing this complementary relationship, the Khronos Group and AOUSD announced formal collaboration to maximize alignment and interoperability between OpenUSD for advanced 3D scene composition and authoring, and glTF for efficient delivery and loading of 3D scenes on diverse platforms — coordinating their roadmaps to avoid needless incompatibilities and better enable interoperation between the two technologies, facilitating tooling pipelines that generate sophisticated 3D content deliverable pervasively across platforms and engines.

$$\text{Pipeline pattern: } \text{Author/Compose (OpenUSD)} \longrightarrow \text{Bake/Export} \longrightarrow \text{Deliver/Render (glTF)}$$

### Industrial Digital Twin Adoption

OpenUSD has become the de facto foundational data model for major industrial digital twin and simulation platforms:

- **NVIDIA Omniverse** uses USD as its foundational data model for collaborative, physically accurate industrial digital twin simulation and Physical AI training environments
- **Siemens Xcelerator** and **Siemens Teamcenter X / Process Simulate** support USD as a standardized building-block format, enabling data interoperability described as a key factor in Industry 4.0
- Standardized USD models can act as building blocks implemented across Siemens Teamcenter X, Siemens Process Simulate, or NVIDIA Isaac Sim without time-consuming conversion, using the USD format as a single source of truth to enable seamless data exchange between DCC tools and industrial planning applications
- USD-native robotics and simulation workflows (e.g., NVIDIA Isaac Sim) leverage USD's precision geometry and layered variance for generating synthetic training data for AI and autonomous robotics systems, providing the geometric precision and variance needed to perform valid simulations in virtual environments
- DCC (Digital Content Creation) tools have deepened native USD integration: for example, a Component Creator feature enables converting selected objects into structured USD stages with a single action, reducing technical overhead typically required for asset setup, alongside centralized Variant Manager tooling for managing variant sets across USD-based asset pipelines

### Relationship to Non-Geometric Digital Twin Standards

3D scene-description standards and asset-property standards (AAS, OPC UA) address orthogonal concerns and are frequently used together in a full Digital Twin stack: OpenUSD/glTF describe *what an asset looks like and how it's spatially composed*, while AAS submodels and OPC UA information models describe *what an asset's properties, telemetry, and semantic identity are*. A mature industrial Digital Twin platform typically links a USD Prim (geometric representation) to an AAS instance or OPC UA Object (property/telemetry representation) via a shared asset identifier, so that a 3D visualization can be data-bound to live or structured asset data rather than existing as a static, disconnected model.

### Architecture Comparison Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">3D Scene Description Pipeline: OpenUSD and glTF Roles (svg_diagram)</text>

<rect x="40" y="60" width="380" height="180" rx="8" fill="#fdf6e3" stroke="#b58900" stroke-width="2" />
<text x="230" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#7a5c00">AUTHORING / COMPOSITION</text>
<text x="230" y="103" text-anchor="middle" font-size="11" fill="#7a5c00">OpenUSD (AOUSD-governed)</text>
<rect x="60" y="115" width="160" height="100" rx="5" fill="#fff3cd" stroke="#8a6d00" />
<text x="140" y="135" text-anchor="middle" font-size="9" font-weight="bold" fill="#4d3a00">Layer: Geometry</text>
<text x="140" y="150" text-anchor="middle" font-size="8" fill="#4d3a00">(CAD-derived mesh)</text>
<text x="140" y="170" text-anchor="middle" font-size="9" font-weight="bold" fill="#4d3a00">Layer: Materials</text>
<text x="140" y="185" text-anchor="middle" font-size="9" font-weight="bold" fill="#4d3a00">Layer: Physics</text>
<text x="140" y="200" text-anchor="middle" font-size="8" fill="#4d3a00">(UsdPhysics schema)</text>
<rect x="240" y="115" width="160" height="100" rx="5" fill="#fff3cd" stroke="#8a6d00" />
<text x="320" y="135" text-anchor="middle" font-size="9" font-weight="bold" fill="#4d3a00">Composed Stage</text>
<text x="320" y="152" text-anchor="middle" font-size="8" fill="#4d3a00">/World/Factory/</text>
<text x="320" y="166" text-anchor="middle" font-size="8" fill="#4d3a00"> Robot_Arm_01/</text>
<text x="320" y="180" text-anchor="middle" font-size="8" fill="#4d3a00"> Joint_02</text>
<text x="320" y="198" text-anchor="middle" font-size="8" fill="#4d3a00">Variants: tooling config</text>

<rect x="480" y="60" width="380" height="180" rx="8" fill="#e0e8f7" stroke="#2a4d8a" stroke-width="2" />
<text x="670" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#12264d">RUNTIME DELIVERY</text>
<text x="670" y="103" text-anchor="middle" font-size="11" fill="#12264d">glTF (Khronos-governed)</text>
<rect x="500" y="115" width="160" height="100" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="580" y="135" text-anchor="middle" font-size="9" font-weight="bold" fill="#12264d">.glb binary</text>
<text x="580" y="152" text-anchor="middle" font-size="8" fill="#12264d">Compact scene graph</text>
<text x="580" y="167" text-anchor="middle" font-size="8" fill="#12264d">PBR materials</text>
<text x="580" y="182" text-anchor="middle" font-size="8" fill="#12264d">KHR_* extensions</text>
<rect x="680" y="115" width="160" height="100" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="760" y="135" text-anchor="middle" font-size="9" font-weight="bold" fill="#12264d">Targets</text>
<text x="760" y="153" text-anchor="middle" font-size="8" fill="#12264d">WebGL / WebGPU</text>
<text x="760" y="168" text-anchor="middle" font-size="8" fill="#12264d">Game engines</text>
<text x="760" y="183" text-anchor="middle" font-size="8" fill="#12264d">AR viewers</text>
<line x1="420" y1="150" x2="480" y2="150" stroke="#333" stroke-width="2" marker-end="url(#g1)" />
<text x="450" y="140" text-anchor="middle" font-size="9" fill="#333">export/bake</text>

<rect x="40" y="270" width="820" height="150" rx="8" fill="#e0f2e9" stroke="#2a7a52" stroke-width="2" />
<text x="450" y="295" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a4d33">SEMANTIC / PROPERTY BINDING (linked, not merged)</text>
<rect x="70" y="310" width="360" height="90" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="250" y="332" text-anchor="middle" font-size="10" font-weight="bold" fill="#0d2618">USD Prim: /World/Factory/Robot_Arm_01</text>
<text x="250" y="350" text-anchor="middle" font-size="9" fill="#0d2618">customData: assetId = "AAS-2f8b..."</text>
<text x="250" y="365" text-anchor="middle" font-size="9" fill="#0d2618">↕ bound to</text>
<text x="250" y="382" text-anchor="middle" font-size="9" fill="#0d2618">geometry, animation, physics collision mesh</text>
<rect x="470" y="310" width="360" height="90" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="650" y="332" text-anchor="middle" font-size="10" font-weight="bold" fill="#0d2618">AAS / OPC UA Instance</text>
<text x="650" y="350" text-anchor="middle" font-size="9" fill="#0d2618">Submodel: TechnicalData, Maintenance</text>
<text x="650" y="365" text-anchor="middle" font-size="9" fill="#0d2618">OPC UA Variables: JointAngle, Torque</text>
<text x="650" y="382" text-anchor="middle" font-size="9" fill="#0d2618">Live telemetry drives USD transform/state</text>
</svg>

### Example: Minimal USD (.usda) Scene Fragment

```usda
#usda 1.0
(
    defaultPrim = "Factory"
)

def Xform "Factory"
{
    def Xform "Robot_Arm_01" (
        prepend apiSchemas = ["PhysicsRigidBodyAPI"]
    )
    {
        custom string assetId = "AAS-2f8b7c1e-91a4"

        def Mesh "Base_Geometry"
        {
            point3f[] points = [(0,0,0), (1,0,0), (1,1,0), (0,1,0)]
            int[] faceVertexIndices = [0,1,2,3]
            int[] faceVertexCounts = [4]
        }

        def Xform "Joint_02" (
            variants = {
                string toolingConfig = "welding_head"
            }
            prepend variantSets = ["toolingConfig"]
        )
        {
            variantSet "toolingConfig" = {
                "welding_head" {
                    def Mesh "Tool_Geometry" { }
                }
                "gripper_head" {
                    def Mesh "Tool_Geometry" { }
                }
            }
        }
    }
}
```

### Pipeline Flow: Multi-Tool USD Composition to Runtime Digital Twin

```mermaid
flowchart LR
    A["CAD Tool
    (mechanical geometry layer)"] -->|"USD sublayer"| D["Composed USD Stage"]
    B["Materials/Lighting Tool
    (Maya/Houdini/Substance)"] -->|"USD sublayer"| D
    C["Simulation Tool
    (physics, collision schemas)"] -->|"USD sublayer"| D
    D -->|"authoring-time
    collaboration"| E["NVIDIA Omniverse /
    Siemens Xcelerator"]
    D -->|"bake for delivery"| F["glTF (.glb) export"]
    F --> G["Web viewer / AR app /
    Game engine runtime"]
    E -->|"asset identifier binding"| H["AAS Submodel /
    OPC UA Object
    (live telemetry)"]
```

### Practical Implementation Considerations

- **Tool support maturity**: [Inference] Given the breadth of DCC and industrial-platform vendors actively shipping native USD import/export and pipeline tooling (Maya, Houdini, Omniverse, Siemens Xcelerator, Isaac Sim) as of early 2026, OpenUSD adoption for industrial digital twin geometry appears to be past the early-adopter phase in major automation ecosystems, though smaller or specialized tool vendors may still require plugin-based or partial support.
- **File size and streaming**: The layered composition model natively supports progressive/streaming delivery patterns (base scene loads first, followed by higher-fidelity layers), which is architecturally advantageous for large factory-scale digital twin scenes compared to monolithic single-file formats.
- **Licensing and governance**: Both OpenUSD (via AOUSD, hosted under Linux Foundation umbrella) and glTF (via Khronos Group) are governed as vendor-neutral open standards with royalty-free specifications, which is a material factor in their adoption across competing industrial platform vendors that would otherwise resist a single vendor's proprietary format becoming a de facto lock-in standard.
- **Gap with property/semantic standards**: Neither OpenUSD nor glTF natively addresses the `semanticId`-style property semantics that AAS and OPC UA provide — geometric and property/telemetry standards remain separate stacks, joined only via application-level identifier binding (e.g., a `customData` field on a USD Prim referencing an AAS or OPC UA instance identifier), which is a design pattern rather than a formally standardized cross-reference mechanism as of this writing. [Unverified] Whether a formal, standardized cross-reference mechanism between OpenUSD Prims and AAS/OPC UA identifiers emerges as a published companion specification should be checked against current AOUSD and IDTA/OPC Foundation roadmaps, as this is an area of active industry interest but not yet a ratified standard.

**Key Points**

- OpenUSD (governed by AOUSD, Core Specification 1.0 ratified March 2026) is the dominant standard for complex, non-destructive, multi-tool 3D scene authoring and composition, and is the foundational data model for major industrial digital twin platforms (NVIDIA Omniverse, Siemens Xcelerator).
- glTF (governed by Khronos Group) is the complementary, lightweight runtime delivery format optimized for fast loading across web, game-engine, and AR targets — not a competitor to OpenUSD but a downstream delivery target, with active roadmap coordination between the two governing bodies.
- OpenUSD's layered composition model (Layers, Prims, Schemas, Variants) is what enables large, multi-contributor industrial scenes to be collaboratively authored without destructive overwrites.
- 3D scene-description standards and property/semantic standards (AAS, OPC UA) are orthogonal layers of the Digital Twin stack, joined at the application level via asset-identifier binding rather than by a single unified standard.
- Recent extensions (native Gaussian splat schemas, robotics/physics schema growth) reflect OpenUSD's expansion beyond traditional CG/VFX into Physical AI, robotics simulation, and photoreal capture use cases directly relevant to industrial digital twins.

**Related Topics**

- Asset Administration Shell (AAS) concepts — identifier binding between AAS instances and 3D representations
- OPC UA information modeling for digital twins — live telemetry driving 3D scene state
- NVIDIA Omniverse and industrial metaverse platform architecture
- Physics-based simulation schemas within USD (UsdPhysics) for digital twin dynamics
- Synthetic data generation and Physical AI training pipelines using USD-based simulation
- glTF extension ecosystem (KHR_materials_*, KHR_physics) for runtime-delivered digital twin visualization
- Gaussian splatting and photoreal volumetric capture integration into industrial scene graphs