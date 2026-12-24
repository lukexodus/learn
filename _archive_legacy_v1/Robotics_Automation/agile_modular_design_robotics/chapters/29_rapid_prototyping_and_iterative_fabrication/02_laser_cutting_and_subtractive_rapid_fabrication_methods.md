## Laser Cutting and Subtractive Rapid Fabrication Methods

### Overview

Where additive manufacturing builds parts layer by layer, subtractive rapid fabrication removes material from stock to reach the desired geometry — laser cutting, CNC routing, CNC milling, and waterjet cutting being the primary methods robotics teams use for fast iteration outside additive processes' scope. Subtractive methods occupy a distinct point on the speed/fidelity/material-capability trade-off space established under 3D printing and additive manufacturing, generally offering better mechanical properties and tighter tolerances at the cost of geometric flexibility.

```mermaid
flowchart TD
    A[2D/2.5D CAD Design] --> B[CAM Toolpath Generation]
    B --> C[Cutting/Milling Job: minutes-hours]
    C --> D[Physical Part in Hand]
    D --> E[Fit Check / Functional Test]
    E -->|Iterate| A
```

### Laser Cutting for Rapid 2D and 2.5D Iteration

Laser cutting uses a focused laser beam to cut or engrave flat stock material (acrylic, plywood, MDF, thin sheet metal, certain plastics) following a 2D vector path, producing parts with high dimensional accuracy and clean edges at speeds typically measured in minutes rather than hours for common robotics-scale parts.

**Key Points**

- Laser cutting's iteration speed for simple flat parts (mounting plates, structural panels, enclosure walls, gears cut from flat stock) frequently exceeds even FDM 3D printing's speed for equivalent-complexity 2D geometry, since there is no layer-by-layer build time — a design change can go from CAD to cut part in minutes for small parts, making it one of the fastest physical iteration loops available in mechanical prototyping.
- The process is inherently limited to flat or near-flat (2.5D, via multi-pass engraving or simple bends applied after cutting) geometry, unlike additive manufacturing's full 3D freedom — this makes laser cutting best suited to structural frames, mounting brackets from flat stock, enclosure panels, and parts that can be assembled from multiple flat pieces (a technique common in robotics chassis construction) rather than complex curved or internally-featured geometry.
- Material properties of laser-cut parts closely match the stock material's actual bulk properties (a laser-cut aluminum bracket has aluminum's real strength and stiffness), avoiding the layer-adhesion anisotropy and infill-dependent property variation inherent to most additive processes discussed under 3D printing's DfAM section — this makes laser-cut parts a closer proxy for final production mechanical behavior than an equivalent FDM part, for the flat-geometry subset of parts laser cutting can address.

### CNC Milling and Routing for 3D Subtractive Iteration

CNC (Computer Numerical Control) milling removes material from a solid block using rotating cutting tools following a computer-generated toolpath, capable of producing full 3D geometry (unlike laser cutting's 2D/2.5D limitation) in metals, plastics, and composites with high dimensional accuracy.

**Key Points**

- CNC milling's iteration speed sits between laser cutting's near-instant simple-part turnaround and additive manufacturing's build-time-dependent speed — a simple 3D part might machine in under an hour, while a complex, multi-setup part can take considerably longer, with total time driven by toolpath complexity, number of required fixture setups, and material removal rate rather than a straightforward function of part size.
- Unlike additive manufacturing, CNC-milled parts are produced directly from bulk stock material, giving them the material's true, isotropic mechanical properties without the anisotropic layer-adhesion weakness that constrains additively-manufactured functional parts — this makes CNC milling the preferred rapid-iteration method specifically when a prototype must closely validate production-representative mechanical behavior (load-bearing brackets, precision-fit shafts, structural components under real operating stress) rather than only geometric fit.
- CNC access is frequently a shared, scheduled resource within an organization (one or a few machines serving multiple teams), directly instantiating the physical-resource-scarcity constraint identified as the primary empirical challenge to scaling agile in mechatronics organizations under case patterns of hybrid model adoption — CNC scheduling contention functions analogously to the hardware-in-the-loop test rig scheduling constraint discussed under decoupling software iteration speed, warranting similar tiered-access and prioritization treatment.

### Waterjet Cutting for Thick or Heat-Sensitive Materials

Waterjet cutting uses a high-pressure stream of water, often mixed with an abrasive, to cut material without introducing heat — making it suitable for materials that laser cutting would damage through thermal effects (certain metals prone to heat distortion, thick stock, heat-sensitive composites) or thicknesses beyond typical laser cutting's practical range.

**Key Points**

- Waterjet's cold-cutting property avoids the heat-affected zone and potential material property changes that can occur at a laser-cut edge in metal, making it preferable when a part's edge integrity or precise metallurgical properties near the cut line matter for the prototype's functional validity.
- Waterjet cutting is generally slower than laser cutting for equivalent 2D geometry and typically carries higher per-part operating cost, positioning it as a specialized choice for materials or thicknesses outside laser cutting's practical envelope rather than laser cutting's default replacement.

### Comparing Subtractive Methods to Additive Manufacturing on the Iteration Cost Curve

| Method | Geometric Freedom | Typical Speed (small part) | Material Fidelity | Best Fit |
| --- | --- | --- | --- | --- |
| Laser cutting | 2D/2.5D only | Minutes | High (true stock material properties) | Flat structural/mounting parts, enclosures, panel-based chassis |
| CNC milling | Full 3D | Under an hour to several hours | High (true stock material properties) | Load-bearing functional parts, precision-fit components |
| Waterjet | 2D/2.5D, thick/heat-sensitive stock | Minutes to an hour | High (no heat-affected zone) | Thick metal, heat-sensitive materials |
| FDM/SLA (per 3D printing) | Full 3D, high geometric freedom | Hours | Moderate (anisotropic, infill-dependent) | Complex geometry, fit-checks, rapid concept iteration |

**Key Points**

- Subtractive methods generally trade geometric freedom (additive manufacturing's key advantage, particularly for internal features, complex curves, and part-consolidated designs discussed under DfAM) for superior and more predictable material fidelity — this makes the choice between additive and subtractive rapid fabrication a direct instance of the speed-versus-fidelity trade-off pattern already established for simulation tiers under decoupling software iteration speed, applied here to physical fabrication method selection rather than digital-versus-physical validation tiers.
- A practical rule following from this trade-off: use additive manufacturing when geometric complexity is the primary uncertainty being resolved (does this shape fit, does this internal routing work), and use subtractive methods when mechanical performance under real material properties is the primary uncertainty being resolved (does this bracket survive real load, does this shaft hold tolerance under stress) — matching fabrication method choice to the specific uncertainty a given prototyping iteration is meant to reduce, rather than defaulting to one method uniformly across all prototyping needs.
- [Inference: many robotics programs use both methods in combination within a single Sprint or fabrication cycle — laser-cut or CNC-milled structural chassis elements alongside 3D-printed brackets and housings — since a typical robotic system's mechanical bill of materials spans both flat structural parts (well-suited to laser cutting) and complex 3D geometry (well-suited to additive manufacturing), making method selection a per-part rather than a program-wide decision.]

### Integrating Subtractive Rapid Fabrication Into the Sprint/Stage Structure

**Key Points**

- Laser cutting's near-instant turnaround for simple flat parts makes it directly compatible with software/firmware-equivalent Sprint cadences without requiring the nested sub-cadence structures discussed under synchronizing sprint cadences across disciplines — a laser-cut part revision can often complete within a single working session, similar in practical effect to a software Sprint's daily iteration capability for that specific part category.
- CNC milling's more variable and sometimes longer cycle time, combined with its shared-resource scheduling constraint, more closely resembles the fabrication-cycle nesting pattern (Pattern 1) established under synchronizing sprint cadences — a CNC-milled functional prototype is more likely to span multiple days within a Sprint, and may require the milestone-driven checkpoint pattern (Pattern 2) when machine scheduling contention introduces genuine unpredictability.
- As with additive manufacturing, subtractive rapid-fabrication prototypes function as an intermediate fidelity tier in the tiered validation strategy — closer to production-representative fidelity than a simulation or HAL fake, but not a full substitute for final production tooling and process validation, particularly where the ultimate production method (injection molding, casting, stamping) differs materially from the rapid subtractive process used for prototyping.

### Design for Manufacturability Considerations Specific to Subtractive Methods

**Key Points**

- CNC milling introduces tool-accessibility constraints not present in additive manufacturing — internal features, deep pockets, and undercuts may be difficult or impossible to machine without multiple setups or specialized tooling, meaning a design that iterates freely via 3D printing may require redesign specifically to become CNC-manufacturable, a distinct consideration from the DfAM practices discussed under additive manufacturing.
- Laser-cut parts assembled from multiple flat pieces (a common robotics chassis technique, sometimes called "flat-pack" or panel construction) require explicit joint and fastening design (tabs, slots, adhesive, or fasteners) as part of the interface contract between parts — extending the interface-contract discipline established under coordinating multiple agile teams down to the level of individual part-to-part joints within a single mechanical subsystem, not only across disciplines.
- [Inference: the decision to design a mechanical subsystem primarily around laser-cut flat-panel construction versus CNC-milled or additively-manufactured 3D parts is often made early in a program, since it shapes the overall mechanical architecture — a flat-panel chassis design and a fully 3D-machined chassis design are not easily interchangeable late in development, making this a design decision that itself benefits from the risk-based gating and early-interface-lock treatment discussed earlier in this chapter for architecturally significant, hard-to-reverse choices.]

**Next Steps**

- Design for Manufacturability (DFM) practices specific to CNC tool accessibility
- Flat-panel/panel-construction chassis design techniques for laser-cut robotics frames
- Shared CNC and laser-cutting resource scheduling across multiple teams
- Combining additive and subtractive methods within a single mechanical subsystem's bill of materials
- Transitioning from subtractive rapid-prototyping methods to production tooling (stamping, injection molding, casting)