## Porous Media and Vacuum Plate Grippers


### Overview

Porous media and vacuum plate grippers hold workpieces by applying vacuum across a **distributed surface** rather than through discrete suction cups. The gripping face is either a solid plate with a pattern of grooves and holes (a vacuum plate, chuck, or table) or a porous material (sintered metal, sintered ceramic, porous graphite, porous polymer, or foam) through which vacuum is drawn uniformly over the whole contact area. The pressure differential between ambient air and the vacuum on the plate face pushes the workpiece against the surface.

They are the preferred solution for thin, flat, flexible, fragile, or low-stiffness parts where point suction would cause dimpling, local stress, or sagging: silicon wafers, glass panels, sheet metal, thin films, foils, paper, fabrics, composite prepreg plies, ceramic green sheets, and PCBs.

**Key Points**

- Holding force is the product of the pressure differential and the effective sealed area: $F = \Delta p \cdot A_{eff}$.
- Distributed vacuum spreads the load and reduces local deformation compared with discrete cups.
- Porous media provide near-uniform vacuum with no visible hole marks, at the cost of clogging risk and cleaning demands.
- The gripper works only if the workpiece covers (seals) the active vacuum area; uncovered zones leak and drain vacuum. Zoning is the standard remedy.
- Performance depends on part flatness, surface roughness, and porosity of the part itself.

### Operating Principle

#### Holding Force

For a sealed workpiece covering active area $A_{eff}$ with gauge vacuum level $p_v$ (pressure below atmosphere):

$$F_{hold} = p_v \cdot A_{eff}$$

At 60 kPa vacuum (about 0.6 bar below atmospheric) over 0.02 m², the theoretical normal force is $60{,}000 \times 0.02 = 1200\ \text{N}$. Real values are lower because of leakage, partial coverage, and pressure drop across the plate.

#### Effective Pressure Differential

The effective differential is reduced by leakage flow through the interface between the part and the plate:

$$\Delta p_{eff} = p_{atm} - p_{interface}$$

where $p_{interface}$ is the actual pressure in the gap or pores under the part. Leakage raises $p_{interface}$ toward atmospheric and lowers the holding force.

#### Lateral (Shear) Holding Capacity

Friction resists in-plane loads:

$$F_{lat} = \mu \, F_{hold}$$

where $\mu$ is the friction coefficient between the part and plate face (typically 0.2 to 0.6 for common materials; [Unverified] actual values depend strongly on surface finish, contamination, and humidity). Safety-critical designs use the lower bound and add mechanical edge stops.

#### Required Holding Force

$$F_{hold} \geq S_f \cdot m \, (g + a_v) \quad \text{(vertical lift, part below plate)}$$



$$\mu F_{hold} \geq S_f \cdot m \, a_h \quad \text{(horizontal acceleration)}$$

where $m$ is workpiece mass, $a_v$ and $a_h$ are vertical and horizontal accelerations, and $S_f$ is a safety factor (commonly 1.5 to 2.5, higher for hazardous or high-value parts).

### Vacuum Plate Gripper Architecture

#### Components

- **Base plate or manifold body**: aluminum, stainless steel, or engineered plastic; contains internal vacuum channels.
- **Face or contact layer**: the surface touching the part. It may be the same solid plate with grooves and holes, a porous insert, or a bonded foam or elastomer layer.
- **Vacuum ports and channels**: distribute vacuum from the supply fitting to the surface.
- **Sealing perimeter**: gasket, lip, or foam edge preventing leakage at the boundary of the active area.
- **Zone valves**: separate vacuum circuits so only areas covered by the part are activated.
- **Mounting interface**: flange or tool-changer adapter to the robot wrist.
- **Vacuum generation and sensing**: ejector or pump, filter, valve, and vacuum switch or analog sensor.

#### Surface Patterns for Solid Plates

| Pattern | Description | Characteristics |
| --- | --- | --- |
| Hole array | Grid of small holes connected to internal channels | Simple, flexible; vacuum concentrated at holes; risk of local marking |
| Concentric grooves | Circular grooves with radial feed channels | Standard for round wafers; efficient sealing per ring |
| Grid/cross-hatch grooves | Orthogonal milled grooves | Good distribution for rectangular parts; may need zoning |
| Pin/dot pattern (pin chuck) | Array of small contact pins with vacuum between them | Minimizes contact area; reduces particle transfer; used for wafers |
| Zoned segments | Independent grooved regions with separate valves | Handles multiple part sizes; reduces leakage |

#### Diagram: Vacuum Plate Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>Vacuum Plate Gripper Cross-Section (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Vacuum Plate Gripper Cross-Section (svg_diagram)</text>

<rect x="100" y="50" width="440" height="80" fill="#d0d7de" stroke="#333" />
<text x="320" y="75" text-anchor="middle">Plate Body</text>

<rect x="120" y="90" width="400" height="14" fill="#9ec5fe" stroke="#333" />
<text x="320" y="101" text-anchor="middle" font-size="10">Internal vacuum channel</text>

<rect x="300" y="30" width="40" height="20" fill="#9ec5fe" stroke="#333" />
<text x="320" y="44" text-anchor="middle" font-size="10">To Vacuum</text>

<rect x="150" y="104" width="8" height="26" fill="#9ec5fe" stroke="#333" />
<rect x="230" y="104" width="8" height="26" fill="#9ec5fe" stroke="#333" />
<rect x="310" y="104" width="8" height="26" fill="#9ec5fe" stroke="#333" />
<rect x="390" y="104" width="8" height="26" fill="#9ec5fe" stroke="#333" />
<rect x="470" y="104" width="8" height="26" fill="#9ec5fe" stroke="#333" />

<rect x="130" y="130" width="380" height="10" fill="#f4b183" stroke="#333" />
<text x="320" y="165" text-anchor="middle">Workpiece (flat sheet)</text>

<rect x="100" y="126" width="20" height="4" fill="#666" />
<rect x="520" y="126" width="20" height="4" fill="#666" />
<text x="70" y="145" text-anchor="middle" font-size="10">Seal</text>
<text x="575" y="145" text-anchor="middle" font-size="10">Seal</text>

<line x1="200" y1="210" x2="200" y2="145" stroke="#c00" marker-end="url(#a)" />
<line x1="320" y1="210" x2="320" y2="145" stroke="#c00" marker-end="url(#a)" />
<line x1="440" y1="210" x2="440" y2="145" stroke="#c00" marker-end="url(#a)" />
<text x="320" y="235" text-anchor="middle" fill="#c00">Atmospheric pressure pushes part against plate</text>
<text x="320" y="260" text-anchor="middle" font-size="11">Vacuum below atmosphere at surface holes creates the holding force</text>
</svg>

### Porous Media

#### Porous Material Types

| Material | Typical Pore Size | Strengths | Limitations |
| --- | --- | --- | --- |
| Sintered stainless steel or bronze | 5 to 100 µm (grade dependent) | Rugged, machinable, thermally stable | Clogs; metal contact can scratch soft parts |
| Sintered alumina or other porous ceramic | 5 to 50 µm | Flat, hard, wear resistant, chemically inert; standard for wafer chucks | Brittle; costly to machine |
| Porous silicon carbide | Similar range | Stiff, high thermal conductivity | Cost, brittleness |
| Porous graphite | Various | Low weight, good machinability | Particle shedding; not for cleanrooms without treatment |
| Porous PE, PTFE, or other polymers | 10 to 100+ µm | Soft, low-marring, chemically resistant | Lower stiffness, limited temperature range |
| Open-cell foam (EPDM, silicone, polyurethane) | Macroscopic cells | Conforms to uneven or curved surfaces; tolerates leakage | Compression set; less precise positioning |
| Perforated or microporous laminate | Engineered holes | Controlled flow; repeatable | Application-specific |

#### Porosity and Permeability

Two properties characterize porous media:

- **Porosity** $\varphi$: fraction of total volume that is void space.
- **Permeability** $k$: measure of how easily fluid flows through the medium under a pressure gradient, in m² (or darcy).

Flow through a porous layer at low Reynolds number follows **Darcy's law**:

$$Q = \frac{k \, A \, \Delta p}{\mu \, t}$$

where $Q$ is volumetric flow rate, $A$ is flow area, $\Delta p$ is the pressure difference across the layer, $\mu$ is dynamic viscosity of air, and $t$ is layer thickness. At higher flow velocities, inertial losses require the **Darcy-Forchheimer** correction:

$$\frac{\Delta p}{t} = \frac{\mu}{k} v + \beta \rho v^2$$

where $v$ is superficial velocity and $\beta$ is the inertial (Forchheimer) coefficient.

#### Design Trade-Off: Permeability Versus Pressure Drop

- **High permeability** (large pores, thin layer) gives low flow resistance, so vacuum reaches the surface with little loss, but it tolerates leakage poorly and may mark soft parts.
- **Low permeability** (fine pores, thick layer) gives smooth, uniform vacuum with little marking but restricts flow, slows pick-up, and needs a stronger or larger vacuum source.

[Inference] For thin wafers and glass, fine-pore ceramic is generally preferred to avoid local deflection of the part into large pores; for porous or leaky parts, a plate with high vacuum flow capacity is preferred.

#### Uniformity

A porous face spreads vacuum evenly across its area, but local variation in pore density and clogging causes non-uniform holding force. Often a **plenum or backing groove structure** behind the porous layer equalizes pressure. Thick, low-permeability layers give better uniformity than thin, high-permeability ones.

### Leakage, Flow, and Vacuum Source Sizing

#### Leakage Sources

- Uncovered plate area (part smaller than plate)
- Part edge gaps and warpage
- Surface roughness at the part-plate interface
- Porosity or perforations in the workpiece itself (paper, fabrics, cardboard, cut sheet with holes)
- Gasket and fitting leaks

#### Flow Requirement

The vacuum source must evacuate the system volume within the required cycle time and also sustain leakage flow at the target vacuum level:

$$Q_{req} = \frac{V_{sys}}{t_{evac}} \ln\!\left(\frac{p_0}{p_{target}}\right) + Q_{leak}$$

where $V_{sys}$ is the internal volume (channels, plenum, hoses), $t_{evac}$ is the allowable evacuation time, $p_0$ is the starting absolute pressure, $p_{target}$ is the target absolute pressure, and $Q_{leak}$ is steady leakage flow (at vacuum conditions).

**Example**

Size the flow for a plate with 0.4 L total system volume, evacuating from 101 kPa to 40 kPa absolute in 0.3 s with leakage of 20 L/min.

1. Evacuation term: $\frac{0.4}{0.3}\ln\!\left(\frac{101}{40}\right) = 1.333 \times 0.926 \approx 1.23\ \text{L/s} \approx 74\ \text{L/min}$
2. Add leakage: $74 + 20 = 94\ \text{L/min}$

**Conclusion**

The vacuum source should deliver at least roughly 95 L/min at operating vacuum. In practice, a margin of 1.5 to 2 times is common. [Unverified] Real ejector and pump ratings are given at specific vacuum levels, so consult the flow-versus-vacuum curve of the specific device.

#### Vacuum Generation Options

| Source | Pros | Cons | Typical Use |
| --- | --- | --- | --- |
| Multi-stage ejector (venturi) | Compact, no moving parts, fast, mountable at gripper | Uses compressed air; noisy | Robot-mounted grippers |
| Vacuum pump (rotary vane, claw, scroll) | High flow, energy-efficient at scale | Remote from tool; longer hoses; maintenance | Large plates, many stations |
| Vacuum blower / regenerative blower | High flow at moderate vacuum | Limited maximum vacuum depth | Porous parts, foam grippers, boxes |
| Central vacuum system | Shared infrastructure | Pressure drops across long lines | Factory-wide distribution |

### Zoning and Adaptive Coverage

Zoning divides the plate into independently valved regions. Only zones fully covered by the workpiece are activated. This:

- Prevents leakage through uncovered areas
- Allows one plate to handle multiple part sizes and shapes
- Reduces vacuum consumption and energy use
- Enables sequential release for peeling thin films or wafers

**Example**

A 600 mm × 400 mm plate with a 3 × 2 grid of zones handling parts sized 200 × 200 mm, 400 × 200 mm, and 600 × 400 mm. The controller opens 1, 2, or 6 zones according to part size from a recipe or vision measurement.

#### Diagram: Zone Control Logic

```mermaid
flowchart TD
    A[Part type or vision data] --> B[Select zone map]
    B --> C[Open valves for covered zones]
    C --> D[Vacuum generation]
    D --> E{Vacuum >= threshold?}
    E -- Yes --> F[Lift and transfer]
    E -- No --> G[Retry or alarm]
    F --> H[Place part]
    H --> I[Release: close vacuum, optional blow-off]
    I --> J[Verify release with sensor]
```

### Handling Specific Workpiece Types

| Workpiece | Recommended Approach | Notes |
| --- | --- | --- |
| Silicon wafers | Fine-pore ceramic or pin-chuck with fine vacuum grooves | Very flat face; low particle generation; edge seal |
| Glass sheets | Foam or elastomer-faced vacuum plate; zoned | Protect coatings; avoid trapped debris |
| Sheet metal | Plate with rugged seals or large-cup arrays; oiled surfaces need higher flow | Oil reduces friction; add edge stops |
| Thin films, foils | Fine porous face or fine-groove plate | Low vacuum to avoid dimpling; gentle release |
| Paper, fabric, porous textiles | High-flow vacuum, porous or foam face, blower source | Leakage dominates; lower vacuum but high flow |
| Composite prepreg plies | Zoned plate with tack-aware release | Tack and resin contamination; use non-stick face |
| PCBs and flex circuits | Zoned plate with cutouts matching components | Avoid drawing components or solder mask damage |
| Ceramic green sheets | Fine-pore soft porous face | Very fragile; low vacuum |

### Release Strategies

Releasing a part from distributed vacuum requires eliminating the pressure differential quickly and cleanly.

- **Vent to atmosphere**: simplest; slow for large volumes.
- **Blow-off pulse**: short burst of low-pressure air through the vacuum lines breaks the seal. Pressure must be limited so the part is not blown away or damaged.
- **Sequential zone release**: releasing zones one after another peels thin, flexible parts and prevents sudden slip.
- **Ionized air**: for parts prone to static cling (films, wafers).
- **Mechanical ejectors or lift pins**: assist release of sticky or large parts.

**Key Points**

- Blow-off through a porous face also purges and cleans pores, helping prevent clogging.
- Allow a short settle time between valve command and robot motion; verify with a vacuum sensor (pressure rising toward atmospheric).

### Materials and Surface Considerations

- **Face flatness and roughness**: for thin wafers, plate flatness is typically specified in micrometers; [Unverified] exact requirements depend on process and vendor. Poor flatness causes leakage and part distortion.
- **Chemical compatibility**: verify resistance to process chemicals, cleaning agents, and solvents.
- **Temperature**: elastomers and polymer porous media have limited ranges; ceramics and metals suit elevated temperatures.
- **Static and ESD**: use dissipative materials for electronics; conductive or static-dissipative foams and plates are available.
- **Marring and contamination**: soft-faced, non-marking materials suit finished surfaces; avoid materials that transfer plasticizer or residue.
- **Particle generation**: sintered and graphite media may shed; validate in cleanroom classes.

### Sensing, Monitoring, and Control

- **Vacuum switch or analog vacuum sensor** at the manifold verifies grip (vacuum above threshold) and detects failure.
- **Flow sensor** identifies leakage or a missing part: unusually high flow at low vacuum suggests an uncovered zone or torn part.
- **Part-presence sensors** (proximity, optical, capacitive) confirm the workpiece before vacuum is applied.
- **Per-zone monitoring** allows partial-coverage detection and diagnostics.
- **Predictive maintenance**: track time-to-vacuum trend. A rising time indicates filter loading or porous media clogging. [Inference] Trend thresholds should be calibrated per installation.

**Example**

Pseudocode for a zoned vacuum plate pick cycle:

```plaintext
1. Read part type (recipe) or vision-derived footprint
2. Select zone map; open zone valves for covered zones
3. Move to approach height; lower until plate contacts or nears the part
4. Enable vacuum source
5. Wait until vacuum level >= pick threshold OR timeout
6. If timeout: close vacuum, raise alarm, retry per policy
7. Lift with acceleration limits based on F_hold and friction
8. Monitor vacuum continuously; abort transfer if level drops below hold threshold
9. At placement: lower, disable vacuum, apply short blow-off pulse
10. Confirm vacuum near atmospheric; retract
```

### Design Guidelines

1. **Calculate holding force with real coverage**: use $A_{eff}$ of the covered, sealed zones, not the total plate area.
2. **Apply generous safety factors**: use higher values for vertical lifts, high-speed motions, or oily or rough surfaces.
3. **Limit motion profiles**: bound horizontal acceleration by $\mu F_{hold}/(S_f m)$.
4. **Add edge stops or locating pins**: they carry shear load if friction is uncertain.
5. **Select porosity for the part**: fine pores for delicate or thin parts; coarse or foam for leaky or textured parts.
6. **Protect the vacuum source**: use filters and condensate traps upstream of pumps, ejectors, and valves.
7. **Zone whenever part sizes vary**.
8. **Plan for maintenance**: make porous inserts replaceable or cleanable (ultrasonic cleaning, back-purge, or bake-out for ceramics).
9. **Provide vacuum loss protection**: use vacuum reservoirs or check valves to hold vacuum briefly during supply interruption; monitor and interlock the robot on vacuum loss.

### Advantages and Limitations

#### Advantages

- Uniform load distribution, suitable for thin and fragile parts
- Large holding force from large area, even at moderate vacuum
- Minimal marking with fine porous faces
- Flexible via zoning to handle varied sizes
- Single-side access, with no clamps or fixtures

#### Limitations

- Requires reasonably flat workpieces and sealing at the boundary
- Sensitive to porous or perforated parts; needs high flow
- Clogging and contamination of porous media require cleaning
- Slower pick-up and release for large internal volumes
- Energy cost from continuous vacuum generation (especially ejectors)
- Behavior varies with humidity, surface finish, and oil; consult vendor data and validate with tests

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Weak or slow vacuum build-up | Leakage, clogged filter or porous face, undersized source | Inspect seals, clean or replace media, increase flow capacity |
| Part slips during motion | Low friction, oil, excessive acceleration | Reduce acceleration, add edge stops, raise vacuum, change face material |
| Part edges lift or curl | Warped part, uncovered edge zone | Add zones near edges, raise vacuum, use edge seal |
| Marks or dimples on part | Coarse pores or holes, too high vacuum | Use finer porous face, lower vacuum, add compliant layer |
| Part sticks after release | Insufficient blow-off, static, residual vacuum | Add blow-off, use ionizer, improve venting |
| Uneven holding force | Partially clogged pores, non-uniform manifold | Clean or replace insert, add plenum or backing channels |
| Sudden vacuum loss | Torn part, uncovered zone, hose or fitting failure | Add per-zone sensing, inspect components, interlock robot |
| Contamination on part | Particle shedding from media, dirty air | Change media type, improve filtration, purge cycles |

### Related Topics

- Vacuum cup and bellows selection for discrete suction grippers
- Ejector and vacuum pump sizing, including multi-stage ejector performance curves
- Pin chucks and wafer-handling vacuum chuck design
- Foam-based vacuum grippers for packaging and palletizing
- Darcy and Darcy-Forchheimer flow modeling and CFD for porous plates
- Cleanroom compatibility and particle testing of porous media
- Electrostatic chucks and adhesion-based grippers as alternatives
- Vacuum sensing, energy-saving air management, and predictive maintenance
- Peeling and separation strategies for thin films, foils, and stacked sheets