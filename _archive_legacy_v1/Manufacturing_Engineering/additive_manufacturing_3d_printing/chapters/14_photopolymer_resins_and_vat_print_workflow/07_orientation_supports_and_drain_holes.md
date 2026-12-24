## Orientation, Supports and Drain Holes


### Prerequisites

Each prerequisite below is a concept the rest of this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time against a transparent film at the bottom of the vat (typically FEP or nFEP). The plate then lifts, peeling the new layer off the film. The model hangs upside down from the plate.
- **Layer height ($h$):** The thickness of each cured slice, commonly 0.025–0.1 mm.
- **Cross-sectional area ($A$):** The area of the cured shape in one layer. It is the area that sticks to the film and must be peeled off.
- **Cure depth ($C_d$):** How deep light cures into resin, described by the Jacobs working curve:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

Here $D_p$ is the resin's penetration depth, $E$ is the exposure dose, and $E_c$ is the critical dose needed to gel the resin.

- **Terms used below:**
  - *Overhang:* a surface with nothing beneath it to attach to as it is built.
  - *Island:* a feature whose first layer appears disconnected from everything already printed.
  - *Peel force:* the force needed to separate a freshly cured layer from the film.
  - *Suction cup:* a concave region that traps resin or air against the film.

We need these first because orientation, supports and drain holes are three answers to one question: how do we get each layer to stick to the model but release from the film, without trapping liquid?

### Why the Three Decisions Belong Together

Consider a hollow cup-shaped part. Printed with its open end facing the film, it traps resin inside. Peeling it creates suction, so the print can tear off the plate or cause a failure. Turning the cup upright, tilting it, or adding a hole changes the outcome entirely. Orientation sets which surfaces need supports and where liquid pools. Supports hold the part to the plate against peel forces. Drain holes release trapped liquid. Changing one changes the requirements of the other two.

### Forces in a Vat Print

Three forces explain almost every rule in this topic.

1. **Peel force.** Each layer adheres to the film and must be separated from it. Peel force grows with the cross-sectional area of the layer, so large flat layers stress the print most. Exact values depend on the film, resin viscosity, lift speed and geometry.
2. **Suction (hydrostatic) force.** A sealed concave region facing the film cannot refill with resin quickly. An upper bound on the extra pulling force is atmospheric pressure acting over the enclosed area:

$$F_{max} \approx P_{atm} \cdot A$$

For a 30 mm diameter cup, $A = \pi \cdot 15^2 \approx 707\ \text{mm}^2$, so $F_{max} \approx 101325 \times 7.07 \times 10^{-4} \approx 72\ \text{N}$. This is a theoretical ceiling for a full vacuum. Real values are lower because resin flows and seals leak, but it shows why trapped volumes are dangerous.

3. **Gravity and inertia.** The model hangs from the plate and the plate moves. Heavy or slender features can sag or sway, especially while resin is still uncured around them.

Supports must carry peel force plus weight. Drain holes remove the suction mechanism. Orientation shrinks the peak area.

### Orientation

#### Goals and Their Conflicts

| Goal | Why it matters | Typically achieved by |
| --- | --- | --- |
| Lower peak layer area | Reduces peel force and failed prints | Tilting the model |
| Fewer supports on visible surfaces | Avoids scarring cosmetic faces | Placing visible faces away from supports |
| Avoid suction cups | Prevents delamination and blowouts | Tilting concave areas and adding holes |
| Dimensional accuracy on critical features | Layer stepping affects fit | Aligning critical axes with Z or XY as needed |
| Short print time | Print time scales with height | Lower height, i.e. flatter orientation |
| Strength along load paths | Z-direction (layer-to-layer) is often weaker | Orienting layers perpendicular to expected tension |

The conflict is that flat orientations minimize height and time but maximize peel area, while tilted or upright orientations reduce peel area but raise print time.

#### Common Orientation Strategies

| Strategy | Benefit | Cost |
| --- | --- | --- |
| Flat on plate (0°) | Few or no supports, minimal height | Largest peel area, elephant foot at the base, high peel force |
| Tilted (roughly 30–45°) | Smaller, more uniform layer areas | More height and time, supports on the underside |
| Upright (near 90°) | Smallest cross-sections, good for round features | Tall and slow, slender parts can wobble |

[Unverified] A tilt of about 30–45° from the build plate is widely cited in community guidance as a starting point for miniatures and similar parts. The best angle depends on the printer, resin and geometry, so treat it as a starting value to test, not a rule.

[Unverified] Even a modest tilt, around 10–20°, is often reported to break up large flat layers, which can reduce peel shock for plate-like parts.

#### Worked Example: Flat Plate

Take a rectangular plate of 60 mm × 40 mm × 2 mm printed at a 0.05 mm layer height. Assume (for illustration only) 8 s per layer including lift and retract.

**Flat (0°):**

- Layer area: $60 \times 40 = 2400\ \text{mm}^2$ per layer.
- Layers: $2 / 0.05 = 40$.
- Time: $40 \times 8 = 320\ \text{s} \approx 5.3\ \text{min}$.

**Tilted 45° about the long axis:**

- A horizontal slice cuts the slab in a strip of width $t / \sin\alpha$, where $t = 2\ \text{mm}$ and $\alpha = 45°$. That is $2 / 0.707 \approx 2.83\ \text{mm}$.
- Strip area: $60 \times 2.83 \approx 170\ \text{mm}^2$. This ignores the partial layers at the two ends and is about 14 times smaller than the flat case.
- Height: $40\sin 45° + 2\cos 45° \approx 29.7\ \text{mm}$.
- Layers: $29.7 / 0.05 \approx 594$.
- Time: $594 \times 8 = 4752\ \text{s} \approx 79\ \text{min}$.

The tilted print is gentler on every layer but takes about 15 times longer, and it needs supports. The general time relationship is:

$$t_{total} \approx N \cdot (t_{exp} + t_{lift}) + t_{bottom}, \qquad N = \frac{H}{h}$$

where $H$ is the model height in Z, $h$ is layer height, $t_{exp}$ is exposure per layer, $t_{lift}$ is lift and retract time per layer, and $t_{bottom}$ is the extra time for the longer-exposed bottom layers.

#### Avoiding Sudden Area Jumps

Peel force tracks area, so a sudden jump in cross-section between consecutive layers produces a force spike. Examples are a thin neck flaring into a wide plate, or a large flat face appearing in a single layer. Tilting spreads such a transition over many layers.

#### Anisotropy and Accuracy

- **Strength:** Cured resin parts are typically weaker across layer boundaries than within a layer, though the degree varies by resin. Orient parts so expected tensile loads act within layers where possible.
- **Round holes and cylinders:** Axes aligned with Z come out circular because pixel resolution in XY is generally finer than layer-stepping effects. Horizontal holes tend to print slightly oval or stepped.
- **Stair-stepping:** Surfaces at shallow angles to the layer plane show visible layer stepping. Orient visible curved surfaces so their steepest slopes are not shallow.
- **Critical faces:** Keep mating or sealing faces away from support contact points.

### Supports

#### When Supports Are Needed

- **Islands:** local high points that start with no connection to the printed body (in a hanging print, features that begin without material above them).
- **Overhangs:** downward-facing surfaces in the final part orientation that, in the printer, face the plate. Slicers flag these using an angle threshold, which varies by slicer and can be configured.
- **Bridges and long cantilevers:** unsupported spans that sag or detach.
- **Thin tall features:** fine spires, antennae, or posts that need lateral stability.
- **Heavy sections:** large masses need a stronger connection to the plate to resist peel force and weight.

#### Support Anatomy

```mermaid
flowchart TD
    A[Build plate] --> B[Raft]
    B --> C[Trunk / pillar]
    C --> D[Branch]
    D --> E[Tip / contact point]
    E --> F[Model surface]
    B --> G[Model base on raft]
```

- **Raft:** a thin base layer that spreads adhesion across the plate and compensates for slight plate flatness errors.
- **Pillar or trunk:** the main load-bearing column.
- **Branch:** a thinner arm splitting from a trunk to reach multiple contact points.
- **Tip or contact point:** the small cone end touching the model. Its diameter trades holding strength against scarring.

#### Typical Parameters

[Unverified] The ranges below are common starting values reported in community and slicer guidance. Actual values depend on the printer, resin, layer height and part, so test before committing to them.

| Parameter | Role | Typical starting range |
| --- | --- | --- |
| Tip diameter | Holding force vs. scar size | ~0.2–0.5 mm for miniatures; ~0.4–0.8 mm for functional parts |
| Pillar diameter | Strength against peel and weight | ~0.8–2 mm depending on load |
| Tip penetration depth | Contact reliability | A fraction of a millimetre into the model |
| Raft thickness | Plate adhesion | ~1–2 mm |
| Density / spacing | Number of contact points | Higher near heavy or fine features |

#### Placement Strategy

1. **Start with islands.** An island with no support will almost certainly fail, so verify each local high point has support.
2. **Support along load paths.** Ensure supports connect the heaviest regions to the plate.
3. **Keep contacts off cosmetic and critical faces.** Prefer edges, hidden faces, and areas that will be sanded or painted.
4. **Prefer more small tips over a few large ones.** Evenly distributed light contacts leave smaller scars and fail more gracefully.
5. **Add stability for thin vertical features.** Tall spires may need a bracing branch.
6. **Inspect in the layer preview.** Scrub through the slices to confirm every island has support and cavities have holes.

#### Support Removal

- Remove supports from cured parts with flush cutters and clean contact scars by light sanding.
- [Unverified] Many users remove supports after washing but before or after final post-cure, depending on the resin. Some resins are more brittle after full cure. Follow the resin manufacturer's guidance.
- Wear eye protection when cutting, since fragments can fly.

#### Common Support Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Part detaches mid-print | Too few or too thin supports, high peel force | More supports, thicker tips, tilt more |
| Missing features | Unsupported island | Add supports at local high points |
| Heavy scarring | Oversized tips or contacts on visible faces | Smaller tips, reorient, move contacts |
| Raft delaminates from plate | Poor plate adhesion or insufficient bottom exposure | Check plate level, bottom layer settings |
| Warping or drooping | Long unsupported spans | Add supports or reorient |

### Drain Holes and Hollowing

#### Why Drain Holes Are Needed

- **Prevent suction:** a cavity open only toward the film becomes a suction cup.
- **Release uncured resin:** liquid trapped inside a closed shell cannot be washed out.
- **Reduce resin use and weight:** hollowing saves resin and lowers peel area.
- **Avoid trapped-liquid failures:** sealed uncured resin or solvent can expand during post-cure heating, which may crack or burst the part.

#### The Two-Opening Principle

Pouring liquid from a sealed bottle with one small hole makes it glug, because air cannot enter while liquid leaves. A cavity behaves the same way. A cavity needs **at least two openings**: one for resin to exit and one for air to enter.

#### Sizing

[Unverified] Common guidance suggests a hole diameter of roughly 2–5 mm for standard resins, and larger for viscous resins. Flow depends strongly on resin viscosity, hole geometry and wall thickness. Check your resin datasheet for viscosity.

For laminar flow through a long narrow channel, the Hagen–Poiseuille relation shows strong sensitivity to radius:

$$Q = \frac{\pi r^4 \Delta P}{8 \mu L}$$

where $r$ is the channel radius, $\Delta P$ is the pressure difference, $\mu$ is viscosity and $L$ is channel length. [Inference] Short holes through thin walls behave more like orifices, where flow scales closer to the hole area, so this relation is only a guide to the trend that larger holes and lower viscosity both increase drain rate.

#### Placement

- **Lowest point (as the model hangs from the plate):** put a drain hole at the point furthest from the plate in the printed orientation so resin runs out by gravity.
- **Highest point (nearest the plate) or opposite side:** put the vent hole where air can enter as liquid leaves.
- **Hidden surfaces:** choose back faces, undersides, or locations that will be sanded or capped.
- **Away from fine detail:** avoid placing holes across fine features.

#### Hole Shape

A circular hole drilled horizontally has a top edge that becomes a mini overhang. Teardrop or diamond-shaped holes and angled holes can print more cleanly, and you can also orient the hole's axis to be steeper than the layer plane.

#### Hollowing

Slicers can hollow a solid model into a shell and add holes. For example, Chitubox and Lychee provide hollowing and hole-punching tools, and PrusaSlicer's SLA mode supports hollowing and drain hole placement. [Unverified] Interface names and options change between versions.

- [Unverified] A wall thickness around 1.5–3 mm is often used for miniatures, but required thickness depends on size and strength needs.
- Always add holes to a hollowed model. A sealed hollow shell is a hazard.

#### Plugging, Cleaning and Post-Cure

- **Flush through the holes:** use a syringe or squeeze bottle with isopropyl alcohol (IPA), then drain thoroughly.
- **Dry before plugging:** trapped IPA or water can expand during post-cure.
- **Plugging:** if sealing is desired, plug holes with a small amount of resin and spot-cure it, only after the interior is clean and dry.
- **Avoid long solvent soaks:** extended immersion can swell or soften some resins, so follow resin guidance.

### Integrated Workflow

```mermaid
flowchart TD
    A[Import model] --> B[Choose orientation]
    B --> C{Concave or hollow regions?}
    C -- Yes --> D[Tilt and add drain + vent holes]
    C -- No --> E[Generate supports]
    D --> E
    E --> F[Inspect layer preview]
    F --> G{Islands supported and cavities vented?}
    G -- No --> B
    G -- Yes --> H[Slice and print]
    H --> I[Drain, wash and remove supports]
    I --> J[Dry, plug if needed, post-cure]
```

The following diagram shows the same cup in two orientations.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" role="img">
<title>Cup Orientation and Drain Hole (svg_diagram)</title>
<text x="40" y="14" font-size="12" fill="currentColor">Build plate</text>
<rect x="40" y="20" width="260" height="14" fill="#888888" />
<path d="M110 34 H230 V194 H210 V64 H130 V194 H110 Z" fill="#4a90d9" stroke="#2a5c99" stroke-width="2" />
<rect x="40" y="196" width="260" height="6" fill="#9ad0f5" />
<rect x="40" y="202" width="260" height="34" fill="#cfe8fa" opacity="0.6" />
<text x="46" y="224" font-size="12" fill="#1b3a57">Liquid resin and FEP film</text>
<text x="40" y="262" font-size="13" fill="currentColor">A. Cavity faces film, no hole:</text>
<text x="40" y="280" font-size="13" fill="currentColor">trapped resin, suction on peel</text>
<text x="400" y="14" font-size="12" fill="currentColor">Build plate</text>
<rect x="400" y="20" width="280" height="14" fill="#888888" />
<g transform="translate(540 118) rotate(35)">
<path d="M-60 -53 H60 V53 H40 V-33 H-40 V53 H-60 Z" fill="#4a90d9" stroke="#2a5c99" stroke-width="2" />
<rect x="-8" y="-53" width="16" height="20" fill="#e8892b" />
</g>
<line x1="535" y1="34" x2="535" y2="50" stroke="#e8892b" stroke-width="2" />
<line x1="605" y1="34" x2="605" y2="99" stroke="#e8892b" stroke-width="2" />
<rect x="400" y="196" width="280" height="6" fill="#9ad0f5" />
<rect x="400" y="202" width="280" height="34" fill="#cfe8fa" opacity="0.6" />
<text x="406" y="224" font-size="12" fill="#1b3a57">Liquid resin and FEP film</text>
<text x="400" y="262" font-size="13" fill="currentColor">B. Tilted, supported, hole breaks suction</text>
<text x="400" y="280" font-size="13" fill="currentColor">(orange: supports and drain/vent hole)</text>
<text x="360" y="296" font-size="11" text-anchor="middle" fill="currentColor">Cup Orientation and Drain Hole (svg_diagram)</text>
</svg>

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Print pulled off plate or film damaged | High peel force or suction cup | Tilt model, add holes, increase supports |
| Resin leaks from finished part later | Sealed or poorly cleaned cavity | Reopen holes, flush cavity, dry thoroughly |
| Hollow part cracks during post-cure | Trapped liquid expanding | Ensure two holes and complete drying |
| Hole is clogged | Hole too small for resin viscosity | Enlarge holes; clear with a needle or wire before curing |
| Holes visible on a cosmetic face | Poor hole placement | Re-place on hidden surfaces, fill and sand |
| Dimensions off on round holes | Horizontal axis, layer stepping | Reorient so hole axis follows Z |

### Safety

- Uncured resin can cause skin sensitization. Wear nitrile gloves and avoid skin contact.
- Wear eye protection when removing supports.
- IPA is flammable. Keep it away from ignition sources and ensure ventilation.
- Dispose of uncured resin and contaminated materials according to the resin's safety data sheet (SDS) and local regulations.
- Do not UV-cure resin sealed inside a closed cavity.

**Key Points**

- Orientation, supports and drain holes are interdependent decisions about peel force, suction and liquid trapping.
- Peel force rises with layer cross-section area, so tilting lowers peak area at the cost of print time.
- Any concave or hollow region needs at least two openings, one to drain and one to vent.
- Supports must cover every island and carry heavy sections while keeping contact marks off cosmetic faces.
- Always verify supports and holes in the layer preview before printing.
- Numeric ranges for tilt, tip size, wall thickness and hole size are starting points that vary by printer and resin.

**Example**

For a hollow bust about 60 mm tall:

1. Tilt it back around 35° so the face points away from supports.
2. Hollow to a wall thickness of about 2 mm.
3. Add one drain hole at the rear base and one vent hole near the top rear, both on hidden surfaces.
4. Generate light supports under the chin, ears and nose, with tips placed on the back or hidden faces.
5. Inspect the layer preview for unsupported islands and cavities.
6. After printing, flush the cavity with IPA through the holes, dry, remove supports and post-cure.

**Conclusion**

Good vat prints come from deciding orientation, supports and drain holes together. Orientation sets the peel load, supports resist it, and drain holes remove the trapped liquid that would otherwise cause suction and post-cure failures.

**Related Topics**

- Exposure settings and bottom layer parameters
- FEP/nFEP film condition and tensioning
- Resin viscosity, temperature and flow
- Washing and IPA handling
- Post-curing and dimensional shrinkage
- Support removal and surface finishing
- Slicer layer preview and island detection
- Print failure analysis for MSLA/DLP/SLA