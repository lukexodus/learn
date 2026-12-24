## Design for Manufacturing and Assembly of Tooling


End-effector tooling (gripper fingers, vacuum manifolds, tool plates, adapter brackets, fixtures, and compliance mounts) is usually produced in low volumes, redesigned frequently, and needed on a short schedule. Design for Manufacturing and Assembly (DFMA) applies structured rules so that tooling parts are cheap to make, quick to assemble, hard to assemble incorrectly, and easy to service or reconfigure. Unlike high-volume product design, tooling DFMA emphasizes **lead time, changeover speed, modularity, and repeatability across batches of one to a few dozen units**.

This topic covers process selection (machining, sheet metal, additive manufacturing, casting, and others), geometric and tolerance design rules, part-count reduction, fastening and locating strategy, error-proofing, modular tooling architectures, cost estimation, and documentation.

### Objectives and Guiding Principles

**Key Points**

- **Minimize part count.** Every part adds cost in design, procurement, machining, inspection, and assembly time, and adds a potential failure or tolerance source.
- **Use standard components** (fasteners, dowels, bushings, bearings, seals, fittings, extrusions) in place of custom parts wherever the function allows.
- **Design for the intended process.** Geometry that suits 3-axis milling differs from geometry suited to additive manufacturing or sheet metal bending.
- **Loosen tolerances** wherever function allows. Tolerance drives cost more than most other single parameters.
- **Provide unambiguous datum and location features** so parts assemble only one way and repeat after disassembly.
- **Separate the invariant from the variable.** Keep the robot-facing interface standard and make only the part-facing geometry custom.
- **Design for service.** Wear items such as jaw pads, suction cups, and seals should be replaceable without disassembling the whole tool.

| Design Driver | Typical Tooling Consequence |
| --- | --- |
| Low volume | Favor machining, sheet metal, additive, and off-the-shelf profiles over dedicated tooling such as molds or dies |
| Short lead time | Favor processes that need no fixtures or custom tooling; use stock material sizes |
| Frequent revision | Modular, parametric CAD and reconfigurable mounting patterns |
| Mass sensitivity | Lightweighting by pocketing, lattice or topology-optimized geometry, and lower-density materials |
| Repeatable changeover | Dowel-and-bolt or kinematic location plus quick-release fasteners |

### Process Selection for Tooling Parts

#### CNC Machining (Milling and Turning)

The default process for gripper bodies, finger blanks, tool plates, and adapters.

**Design rules for milled parts**

| Feature | Guideline |
| --- | --- |
| Internal corner radii | Use a radius slightly larger than the cutter radius, and make it consistent across the part so one tool can cut it; sharp internal corners require a secondary process (EDM) or a dog-bone relief |
| Pocket depth | Keep depth-to-width ratio modest (a common guideline is depth of roughly 4 times or less the tool diameter for standard tooling) to limit tool deflection and chatter [Inference: exact limits depend on tool, material, and machine] |
| Wall thickness | Thin walls chatter and deflect; keep walls thicker than about 1 mm in metals and thicker still for tall walls [Inference: depends on material and height] |
| Hole depth | Drilled hole depth of up to about 4 to 6 times the diameter is easily achievable; deeper holes need peck cycles or gun drilling |
| Threaded holes | Use standard thread sizes; thread depth beyond about 1.5 to 2 times the diameter adds little strength in most metals, since the first several threads carry most of the load |
| Setups | Design so that all features can be machined from as few setups (workholding orientations) as possible; each additional setup adds cost and tolerance stack-up |
| Access | Keep features reachable by the tool, including clearance for the holder and spindle |
| Deburring | Specify edge breaks (chamfer or small radius) on all edges, since sharp edges cut hands and damage seals |

**Feature-to-feature tolerance** is best achieved when features are machined in the **same setup**, so datum-critical features (bore and locating face, or dowel holes and mounting face) should be grouped in one setup.

#### Sheet Metal (Laser or Waterjet Cutting and Bending)

Economical for brackets, covers, guards, and flat plates.

- Minimum bend radius is typically on the order of the material thickness for ductile aluminum and steel alloys, and larger for hard tempers [Inference: verify per alloy and temper].
- Keep holes and slots away from bend lines (a common guideline is at least 2 to 3 times the material thickness plus the bend radius).
- Include **bend reliefs** at the ends of bend lines.
- Use consistent bend radii and orientations to minimize press-brake changes.
- Cut features with the same kerf considerations in mind, since laser and waterjet kerf and edge taper affect fit of tabs and slots.
- **Tab-and-slot self-fixturing** designs locate parts before welding or fastening.

#### Additive Manufacturing (3D Printing)

Excellent for low-volume, complex, or lightweight tooling parts, particularly gripper fingers, suction-cup adapters, and manifolds.

| Process | Typical Tooling Use | Notes |
| --- | --- | --- |
| FDM / FFF (thermoplastic filament) | Prototypes, soft fingers, jigs, low-load fingers | Anisotropic strength (weaker between layers); orient layers to keep loads in-plane |
| SLA / DLP (photopolymer) | Detailed prototypes, sealing surfaces with post-processing | UV aging and brittleness in some resins |
| SLS / MJF (polymer powder bed) | Functional nylon fingers, complex manifolds | No supports needed; good isotropy relative to FDM; powder removal from internal channels must be planned |
| Metal powder bed (SLM/DMLS) | Lightweight, topology-optimized, or conformal-channel tooling | Supports, stress relief, and post-machining of critical features are needed |
| Metal binder jetting / bound metal | Small-batch metal parts | Sintering shrinkage must be accounted for |

**Design-for-AM rules**

- **Orient for strength and surface finish.** Layer interfaces are the weak plane in most processes.
- **Minimize supports** with self-supporting angles (a common guideline is angles at or above about 45° from the horizontal in many polymer and metal processes) [Inference: varies by process and material].
- **Design internal channels** (vacuum and air passages) with teardrop or diamond cross-sections in place of horizontal circles so they print without supports, and provide **powder-escape and cleaning access**.
- **Consolidate parts.** AM can merge a multi-part assembly (finger, pad seat, vacuum channel) into one part.
- **Machine or ream critical features** after printing. Printed holes and datum faces are usually not accurate enough for bearings, dowels, or sealing faces.
- **Embed threaded inserts** (heat-set, press-in, or molded) in plastic for repeated fastener use in place of printed threads.
- **Account for anisotropic and process-dependent properties.** Published material data may not represent the as-printed part, so test critical parts.

#### Other Processes

| Process | Tooling Application | Notes |
| --- | --- | --- |
| Wire EDM | Hardened parts, sharp internal corners, precise profiles | Slow and costly per part; excellent accuracy |
| Casting (urethane, vacuum casting, sand, investment) | Soft finger pads, larger complex bodies at moderate volume | Requires patterns or masters |
| Extruded profile (aluminum T-slot) | Frames, structural supports, adjustable booms | Standard, modular, and quick to assemble; lower precision |
| Welded fabrication | Large frames and fixtures | Distortion control and post-weld machining needed |
| Waterjet | Thick plates and non-metals | No heat-affected zone; taper on thick material |
| Injection molding | High-volume standard components (rarely custom tooling) | Uneconomical unless volumes are large |
| Laminated or bonded assembly | Vacuum manifold plates, layered plates | Gasket or adhesive sealing between layers |

**Process selection matrix**

| Need | Suggested Process |
| --- | --- |
| Precise, robust, metal, few units | CNC machining |
| Flat brackets or covers | Laser or waterjet cutting, with bending as needed |
| Complex, lightweight, or internal channels | Additive (polymer or metal) |
| Frames and adjustable structures | Aluminum extrusion |
| Soft or conforming contact surfaces | Cast urethane or printed TPU |
| Very hard or wear-critical features | Machined and hardened steel, or inserts |

```mermaid
flowchart TD
    A[New tooling part] --> B{Functional geometry complex or internal channels?}
    B -- Yes --> C{Metal required?}
    C -- Yes --> D[Metal AM plus finish machining of critical features]
    C -- No --> E[Polymer AM: SLS, MJF, FDM, or SLA]
    B -- No --> F{Flat or bent plate?}
    F -- Yes --> G[Laser or waterjet cut, then bend]
    F -- No --> H{Standard profile suitable?}
    H -- Yes --> I[Aluminum extrusion plus standard connectors]
    H -- No --> J[CNC milling or turning from stock]
    D --> K[Specify tolerances only where functionally needed]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Material Selection for Manufacturability

| Material | Machinability | Typical Tooling Use | Notes |
| --- | --- | --- | --- |
| Aluminum 6061-T6 | Good | General bodies, plates, brackets | Low density, easy to machine, anodize for wear surfaces |
| Aluminum 7075-T6 | Fair to good | High-strength lightweight parts | Higher strength, less corrosion resistance, less weldable |
| Steel (1018, 4140, tool steels) | Fair | Hardened wear parts, high-load fingers | Heavier, harden and grind for wear surfaces |
| Stainless steel (303, 304, 316) | Fair to poor (303 free-machining) | Washdown and food applications | Work hardening; slower machining |
| Titanium | Poor | Lightweight high-strength and corrosion-resistant | Expensive and slow to machine |
| Engineering plastics (POM/Delrin, PA, PEEK, UHMW) | Good | Finger pads, insulators, wear plates | Thermal expansion and creep; sharp tools needed |
| Carbon-fiber composites | Special processes | Ultra-light booms and tubes | Cutting produces abrasive dust; fastening needs inserts or bonded joints |
| Printed polymers | Not applicable | Low-load or complex fingers | Anisotropy and creep |

**Key Points**

- Choose **stock sizes** (plate thickness, bar diameter, tube size) so that machining removes as little material as possible. Ordering a plate near the finished thickness saves time and cost.
- Stress-relieved plate (such as cast or cold-rolled tooling plate) machines with less distortion than as-rolled plate. Asymmetric machining of thin parts can release internal stress and warp them [Inference: severity depends on the material and stock condition].
- **Standardize on a small material set** across the tooling family to simplify procurement and spares.

### Geometric and Tolerance Design

Tolerance is a primary cost driver. Tighter tolerances need slower processes, better tooling, more inspection, and more scrap.

**Guidelines**

- Apply **general tolerances** (for example, a default like ISO 2768-m or a company standard) to most features, and specify tight tolerances only on **functional features** (locating holes, bearing seats, sealing faces, datum surfaces).
- Use **GD&T** (geometric dimensioning and tolerancing, ASME Y14.5 or ISO GPS) to express functional relationships (position, perpendicularity, flatness) rather than stacking coordinate tolerances.
- Identify a small number of **datum features** that mirror how the part locates in the assembly.
- Specify **surface finish** only where it matters (sliding surfaces, sealing faces, bearing fits). Milled finish is adequate in most places.

**Tolerance stack-up.** For a chain of $n$ independent dimensions with tolerances $t_i$, the worst-case and statistical (root-sum-square) accumulations are:

$$T_{\text{worst}} = \sum_{i=1}^{n} t_i \qquad\qquad T_{\text{RSS}} = \sqrt{\sum_{i=1}^{n} t_i^{2}}$$

Worst-case stacking guarantees fit in all cases but demands tight tolerances. RSS is less conservative and assumes independent, roughly centered, normally distributed variation, which [Inference] may not hold for small batches or systematic process bias.

**Example.** Five stacked dimensions each with $\pm 0.05\ \text{mm}$:

$$T_{\text{worst}} = 5 \times 0.05 = 0.25\ \text{mm} \qquad T_{\text{RSS}} = \sqrt{5 \times 0.05^2} \approx 0.112\ \text{mm}$$

**Common fit choices for tooling**

| Fit Type | Application | Example Designation (ISO 286) |
| --- | --- | --- |
| Clearance | Sliding guides, hand-assembled pivot pins | H7/g6 |
| Transition (location) | Dowel-located parts that must reassemble repeatably | H7/k6 |
| Light press | Press-fit bushings and dowels | H7/p6 |
| Slip fit | General locating with easy assembly | H7/h6 |

Dowel holes are commonly reamed (H7) and dowel pins are ground (typically h6 or m6, depending on supplier and use). Provide one **round** dowel and one **diamond (relieved)** dowel for a two-pin location so the tolerance in the second pin's direction does not over-constrain the part.

### Locating, Fastening, and Assembly Strategy

#### Locating

**Exact constraint.** A rigid part has six degrees of freedom. A clean location scheme uses the **3-2-1 principle**: three points fix one plane (3 DOF), two points fix a line in that plane (2 DOF), and one point fixes the remaining rotation (1 DOF). For tooling, this translates to a **datum face plus two dowel pins** (round and diamond), with fasteners providing clamping force, not location.

**Key Points**

- **Separate locating from fastening.** Dowels locate. Screws clamp. Never rely on screw clearance holes for location.
- Locate over the **largest practical spacing** to reduce angular error from pin tolerance.
- Use **hardened, ground dowels** and reamed holes for repeatable relocation after removal.
- For quick changeover or frequent removal, consider **kinematic couplings**, **taper pins**, **ball-lock pins**, or **zero-point clamping**.

#### Fastener Selection

| Fastener | Use |
| --- | --- |
| Socket head cap screws (SHCS) | Primary structural fastening in metal parts; compact, high preload |
| Button and low-head screws | Low-profile locations (clearance considerations) |
| Shoulder screws | Pivots and precision spacing |
| Set screws | Light positioning and retention (not for high loads) |
| Threaded inserts (helical, keyed, heat-set) | Reusable threads in soft materials (aluminum, plastics, printed parts) |
| Captive fasteners | Screws retained in the part to prevent loss in a work cell |
| Quick-release pins and lever clamps | Tool-less adjustment |
| Rivets, blind fasteners | Sheet metal where only one side is accessible |
| Adhesives, threadlockers | Vibration resistance and sealing |

**Standardize fastener sizes.** Using one or two screw sizes (for example, M4 and M6) across a tool family reduces the hex keys required, the inventory carried, and assembly errors.

**Bolted joint preload and torque.** The relationship between tightening torque $T$ and preload $F_i$ is commonly approximated by:

$$T = K\,F_i\,d$$

where $d$ is the nominal diameter and $K$ is the nut factor (a lumped friction coefficient, often about 0.2 for dry steel fasteners, lower with lubrication) [Inference: $K$ varies widely with lubrication, plating, and surface condition, so use manufacturer torque specifications or measured values].

**Thread engagement.** Provide at least about 1 times the diameter of engagement in steel, and 1.5 to 2 times in aluminum, unless threaded inserts are used [Inference: guideline values that depend on material grade and load].

**Design rules for fastened joints**

- Provide **tool access** (hex key swing clearance, socket clearance).
- Put fasteners in **shear-free** loading where possible: shear loads should be taken by dowels, shoulders, or geometry, and clamping screws should carry tension.
- Keep **fastener count low** and use larger, fewer fasteners.
- Avoid **blind, hard-to-reach fasteners**.
- Use **through-holes with nuts, or captive nuts**, when thread strip in soft materials is a concern.
- Provide **counterbores** so screw heads sit below mating surfaces.

### Design for Assembly (DFA)

DFA reduces assembly time and error. The classical framework (Boothroyd-Dewhurst and Lucas methodologies) scores each part for handling and insertion difficulty. A simplified efficiency index is:

$$E_{\text{DFA}} = \frac{N_{\min} \cdot t_a}{t_{\text{total}}}$$

where $N_{\min}$ is the theoretical minimum number of parts, $t_a$ is the ideal assembly time per part (about 3 seconds in the Boothroyd-Dewhurst formulation), and $t_{\text{total}}$ is the estimated total assembly time. Higher values indicate a more efficient design.

**Theoretical minimum part test.** A part is a candidate for elimination or combination with a neighbor unless it must:

1. Move relative to its neighbors,
2. Be made of a different material (for insulation, isolation, or other functional reasons), or
3. Be separate to permit assembly or disassembly of other parts.

**DFA Rules**

| Rule | Rationale |
| --- | --- |
| Reduce part count | Fewer handling and insertion operations |
| Design for top-down (Z-axis) assembly | Gravity assists; simplifies fixturing |
| Make parts **self-locating** (chamfers, lead-ins, pilots) | Reduces alignment effort and jamming |
| Make parts **symmetric**, or clearly asymmetric | Symmetry removes orientation decisions; exaggerated asymmetry prevents misorientation |
| Avoid tangling, nesting, and flexible parts (springs, wires, loose seals) where possible | Eases handling |
| Give parts **generous access and visibility** | Reduces assembly time and error |
| Minimize fastener types and sizes | Fewer tools and changes |
| Avoid adjustments where a fixed, located design works | Adjustments add time and drift |
| Provide **handling features** on heavy or awkward parts | Ergonomics and safety |
| Use **snap-fits, press-fits, or clamp features** where loads permit | Faster than screws [Inference: reduces assembly time but may reduce serviceability] |

### Error-Proofing (Poka-Yoke)

Tooling assembled or reconfigured by different technicians and often in a hurry is prone to errors: swapped components, reversed parts, wrong fasteners, and mispositioned fingers.

**Mechanical poka-yoke techniques**

- **Asymmetric hole patterns** or a single offset pin so a part fits only one way
- **Keyed features** (notches, tabs, D-flats)
- **Different-sized connectors** or color-coded, keyed pneumatic and electrical connections
- **Mirror-imaged left/right parts** designed so they cannot be swapped without visible mismatch
- **Stops and shoulders** that force correct depth
- **Labeling and etching** of part numbers, orientation, and torque values on the part
- **Sensors** (proximity, presence, or pressure) that confirm correct assembly or tool configuration at start-up

**Key Points**

- The best error-proofing makes the wrong assembly **physically impossible**. The second best makes it **immediately obvious**. Instructions alone are the weakest.
- Include **verification points** in the design (a gauge hole, a witness mark, or a sensor confirmation).

### Modular and Reconfigurable Tooling Architectures

Modularity lets one tool platform support many products.

**Common architectures**

| Architecture | Description | Benefit |
| --- | --- | --- |
| **Standard interface plus custom fingers** | A commercial gripper body with custom (often printed or machined) finger tips | Fast, cheap customization |
| **Grid or hole-pattern base plate** | A plate with a regular pattern of tapped holes and dowel holes for mounting adjustable components | Rapid reconfiguration by relocating modules |
| **T-slot extrusion frame with adjustable arms** | Standard profiles with sliding nuts and brackets | Flexible layout and fast prototyping |
| **Quick-change finger systems** | Finger tips attach by a keyed dovetail, dowel-and-clamp, or ball-lock system | Changeover in seconds without tools |
| **Modular vacuum manifolds** | Interchangeable cups on a common manifold with blanking plugs for unused ports | Flexible pick patterns |
| **Tool changer with standardized master and tool plates** | Robot-side master plate coupling to tool-side plates | Multiple tools per robot |
| **Parametric CAD family** | A configured CAD model that regenerates for new part sizes | Faster design cycle |

**Key Points**

- Standardize the **interface**, and vary the **contact geometry**.
- Design the **wear items** (finger pads, cups, inserts) as the easily replaced portions.
- Keep the **center of gravity** near the flange axis in any configuration, and track the mass and moment of the assembled tool for the robot payload check.
- Document the **allowed configurations** and their limits (maximum finger length, maximum payload).

### Lightweighting Within Manufacturing Constraints

Every gram at the flange reduces payload and adds inertia, so lightweight design is a normal DFM objective.

**Techniques**

- **Pocketing and skeletonizing** with generous radii and consistent tool sizes
- **Ribs and gussets** in place of solid thick sections
- **Material substitution** (aluminum, magnesium alloys, engineering polymer, carbon fiber tubes)
- **Topology optimization** combined with AM, or with manufacturability constraints (minimum member size, milling-direction constraints) when the part is to be machined
- **Hollow or lattice structures** through AM, with powder-removal access
- **Locating features only where required**, with lightweight material elsewhere

**Trade-offs.** Lightweighting adds machining time (more pockets), and thin, tall walls raise deflection and vibration concerns. Aim for **specific stiffness** (stiffness per unit mass), not mass alone. The stiffness of a beam scales as $E\,I / L^{3}$ for a tip load, so increasing section depth (increasing $I$) yields far more stiffness per unit mass than adding material to a solid section.

$$k_{\text{tip}} = \frac{3\,E\,I}{L^{3}}$$

### Cost Estimation and Trade-offs

A first-order cost model for a machined tooling part:

$$C_{\text{part}} = C_{\text{material}} + C_{\text{setup}}/N + t_{\text{machine}}\,R_{\text{machine}} + C_{\text{finish}} + C_{\text{inspection}}$$

where $N$ is the batch size, $t_{\text{machine}}$ is machining time, and $R_{\text{machine}}$ is the machine rate. At batch sizes of one to ten, **setup cost dominates**, which is why reducing the number of setups and using standard stock has an outsized effect.

**Cost drivers and countermeasures**

| Cost Driver | Countermeasure |
| --- | --- |
| Number of setups | Design for access from as few sides as possible; group datum features |
| Tight tolerances | Relax non-functional tolerances; use GD&T |
| Fine surface finish | Specify only where needed |
| Deep or narrow pockets | Widen pockets, reduce depth, allow larger cutters |
| Exotic materials | Use standard alloys and stock sizes |
| Special tooling or fixtures | Design so that standard workholding works |
| Secondary operations | Eliminate or combine (for example, avoid unnecessary heat treatment, plating, or grinding) |
| Custom fasteners and hardware | Use catalog parts |

**Make / buy / print decision.** Commercial off-the-shelf (COTS) components (grippers, cups, fittings, extrusion) usually beat custom designs on cost, lead time, and reliability. Custom parts should be reserved for the part-specific contact geometry and interface adapters.

### Worked Example: DFMA Redesign of a Gripper Finger Assembly

**Initial design.** A custom finger for a parallel gripper consists of:

1. A milled aluminum finger body
2. A machined steel wear pad, bolted with two screws
3. A separate vacuum cup adapter, bolted with three screws
4. A bracket holding a presence sensor, with two screws and a clamp
5. Loose tubing routed between the adapter and a fitting
6. Four different screw sizes throughout

Observed issues: 14 fasteners of four sizes, three separate setups for machining the body, the sensor bracket can be installed in either orientation, and replacing the wear pad requires removing the sensor bracket.

**Step 1: Part-count reduction.** Combine the finger body and vacuum cup adapter into a single **additively manufactured** (SLS nylon or metal AM) part with an integrated internal vacuum channel and a pad seat. Combine the sensor bracket into the same part as a molded-in pocket with a set-screw clamp.

**Step 2: Simplify fastening.** Standardize on one screw size (for example, M4 SHCS) throughout. Use a **single dowel plus flat datum face** to mount the finger to the gripper jaw, in place of screw-clearance location.

**Step 3: Modularize the wear surface.** Make the wear pad a **quick-change insert** held by a spring-loaded ball detent or a single accessible screw, mounted from the front so the sensor and body remain in place.

**Step 4: Error-proofing.** Add an offset dowel so the finger cannot be mounted backward. Key the sensor pocket so the sensor fits only one way.

**Step 5: Manufacturing details.** Machine only the **datum face, dowel hole, and pad seat** after printing (one setup), leaving all other surfaces as printed. Add heat-set inserts in the printed body for the mounting screws.

**Step 6: Compare.**

| Metric | Before | After |
| --- | --- | --- |
| Custom parts | 3 | 1 (plus a wear insert) |
| Fasteners | 14 (four sizes) | 4 (one size) |
| Machining setups | 3 | 1 (finish-machining of datums) |
| Wrong-way assembly possible | Yes | No |
| Wear-pad replacement | Requires sensor bracket removal | Direct, tool-light |

**Output**

The redesigned finger reduces part count, fasteners, and setups, adds error-proofing, and isolates the wear item. The exact time and cost savings depend on the supplier, batch size, and material, and should be confirmed with quotes and an assembly trial.

**Conclusion.** The largest gains in tooling DFMA come from **part consolidation, standardized hardware, and separating location from fastening**, not from optimizing individual machining operations.

### Documentation, Inspection, and Change Control

**Manufacturing documentation**

- **Drawings or model-based definition** with datums, critical tolerances, material, finish, and heat treatment clearly specified
- **Assembly drawings** with an exploded view, bill of materials (BOM), torque values, and fastener callouts
- **Assembly instructions** with sequence and verification points
- **Configuration table** for modular tools
- **Spare and wear-parts list**

**Inspection**

- Inspect only **critical characteristics** in detail (locating holes, sealing faces, bearing seats).
- Use **go/no-go gauges** and simple fixtures for repeated checks.
- Verify **fit and function** with a trial assembly before delivery, including a test-fit on the robot flange and a gripping test with a real part.
- Record **first-article** measurements for repeat builds.

**Change control**

- Use revision control on CAD and drawings, since tooling is often modified and in-place fixes can drift from the documented design.
- Mark **as-built** changes back into the model.
- Keep a record of the **payload, center of gravity, and tool-center-point (TCP)** data for each tool configuration, since these are needed by the robot program.

### Common Pitfalls

- Over-tolerancing (default tight tolerances on every feature) and driving cost without functional benefit
- Relying on screws for location instead of dowels or datum faces
- Designing parts that need multiple setups, or features unreachable by standard tooling
- Using sharp internal corners in milled parts
- Printing datum surfaces, sealing faces, or bearing bores and using them as-printed
- Ignoring layer anisotropy when orienting AM parts
- Using many fastener sizes and types in one tool
- Making wear items hard to replace
- Creating parts that can be assembled backward or with the wrong orientation
- Neglecting tool access for wrenches and hex keys
- Optimizing mass at the cost of stiffness, causing vibration and positioning error at the fingertip
- Skipping documentation, so the next build cannot reproduce the design

### Related Topics

- GD&T fundamentals and tolerance analysis for tooling
- Additive manufacturing design rules and post-processing for end-effectors
- Kinematic coupling and repeatable location design
- Quick-change and zero-point clamping systems
- Topology optimization and lightweighting for gripper fingers
- Modular gripper finger libraries and parametric CAD
- Fastener joint design, preload, and thread-locking practice
- Cost modeling and make/buy/print decisions for tooling
- Payload, center-of-gravity, and TCP definition for assembled tooling