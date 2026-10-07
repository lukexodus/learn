## Vacuum Gripper Arrays and Layer Pickers


### Overview

Vacuum gripper arrays are multi-point suction tools in which many cups, foam pads, or vacuum modules are mounted on a common frame and supplied through a shared or zoned vacuum network. **Layer pickers** are a specialized class of array tool that lift an entire layer of a palletized load (cartons, cases, trays, bags, bottles in trays, crates) in one motion, or lift a full layer of products from a conveyor accumulation table. Both are used where single-point grippers would be too slow, too weak, or unable to cover the footprint of the load.

Typical applications include depalletizing and palletizing of cartons and cases, layer transfer between pallets, slip-sheet handling, tray and crate handling, bottle and can layer handling, large panel handling, and end-of-line packing of multiple items per cycle.

**Key Points**

- The gripper is defined less by a single cup than by **array topology**: cup or module pitch, zoning strategy, frame stiffness, vacuum flow capacity, and the sensing that ties them together.
- Holding force is governed by the sum of effective sealed areas, derated for leakage, partial coverage, and surface condition: $F_{total} = \eta \cdot p_v \cdot \sum A_i$.
- Vacuum **flow capacity** matters as much as vacuum level, because the leakage of uncovered or porous zones drains the shared supply.
- Zoning (independently valved groups) is the primary tool for handling variable footprints, mixed layers, and partial layers.
- Layer pickers often combine vacuum with mechanical elements (side clamps, fork supports, layer-hold plates) for stability and safety.

### Array Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed-pitch cup array | Cups on a rigid grid at a fixed spacing | Simple, light, low cost | Poor adaptability to different footprints |
| Rail-mounted adjustable array | Cups or modules on slotted rails, repositioned manually or by tool changer | Handles several product families | Changeover time; manual setting errors |
| Servo- or pneumatically-adjustable array | Cups move on actuated rails or pantograph mechanisms | Fast automatic format change | Complexity, mass, cost |
| Modular foam-pad array | Large foam-faced modules with individual valves | Excellent for porous, textured, or uneven cartons | High airflow demand; foam wear and dust |
| Zoned plate array | Solid plate with valved zones and sealing foam or gaskets | Uniform load distribution; easy zoning | Heavier; requires flat load tops |
| Ejector-per-module array | Compact ejector at each module, with local check valve | Fast response; robust to individual leaks | Compressed-air consumption; noise |
| Self-sealing (flow-limited) module array | Each module closes automatically when uncovered | Handles partial layers with minimal zoning | Higher cost per module |

### Cup and Module Selection

- **Flat cups**: rigid, stable, suited to smooth, flat carton tops and sheet-like parts.
- **Bellows cups (1.5 to 3.5 folds)**: compensate height variation, uneven or curved surfaces, and unsupported film.
- **Oval or elongated cups**: cover narrow flanges or edges.
- **Foam modules**: conform to porous or corrugated surfaces; the foam acts as both seal and flow restrictor.
- **Self-sealing modules**: contain a spring-loaded valve or ball that closes when the cup is uncovered, preventing vacuum loss.
- **Materials**: nitrile (NBR) for general use, polyurethane for abrasion resistance, silicone for temperature or non-marking needs, and static-dissipative compounds for electronics. [Unverified] Compound selection depends on the product surface, oil or dust conditions, and temperature.

### Force Sizing and Derating

#### Total Holding Force

For $N$ cups of equal effective area $A_{cup}$ at gauge vacuum $p_v$:

$$F_{total} = \eta \cdot N \cdot p_v \cdot A_{cup}$$

where $\eta$ is a derating factor covering leakage, tilt, partial coverage, and wear (commonly 0.5 to 0.8, lower for porous or rough surfaces; [Unverified] use measured values).

#### Required Force

Vertical lift with the load below the gripper:

$$F_{req} = S_f \cdot m \,(g + a_v)$$

Horizontal acceleration resisted by friction at the cups:

$$\mu \, F_{total} \geq S_f \cdot m \cdot a_h$$

For layer pickers, $m$ is the **full layer mass**, not a single item, and the shear check must include the tendency of the layer to shift as a unit or for individual items to separate.

#### Cup Count

$$N \geq \frac{S_f \cdot m \,(g + a_v)}{\eta \cdot p_v \cdot A_{cup}}$$

**Example**

Size a vacuum array for a layer of 6 cartons, each 8 kg, lifted vertically with $a_v = 3\ \text{m/s}^2$, safety factor 2.5, using 60 mm bellows cups at 50 kPa gauge with $\eta = 0.6$.

1. Layer mass: $m = 6 \times 8 = 48\ \text{kg}$
2. Required force: $F_{req} = 2.5 \times 48 \times (9.81 + 3) \approx 1537\ \text{N}$
3. Cup area: $A_{cup} = \pi (0.06)^2 / 4 \approx 2.83 \times 10^{-3}\ \text{m}^2$
4. Force per cup: $0.6 \times 50{,}000 \times 2.83 \times 10^{-3} \approx 84.8\ \text{N}$
5. Cup count: $N \geq 1537 / 84.8 \approx 18.1$, so at least 19 cups

**Conclusion**

At least 19 cups of 60 mm diameter are needed, so a practical design would use about 24 cups, four per carton, distributed to balance the center of gravity and resist tilting. Alternatively, larger foam modules can replace many small cups. Vacuum flow and the zoning plan should be checked next, because uncovered cups on a partial layer would otherwise reduce available vacuum.

### Vacuum Flow, Zoning, and Generation

#### Flow Requirement

$$Q_{req} = Q_{evac} + Q_{leak}, \qquad Q_{evac} = \frac{V_{sys}}{t_{evac}} \ln\!\left(\frac{p_0}{p_{target}}\right)$$

where $V_{sys}$ is the total internal volume (cups, hoses, manifolds), $t_{evac}$ is the allowed pick time, $p_0$ and $p_{target}$ are start and target absolute pressures, and $Q_{leak}$ is the steady leakage of the array (dominated by porous or uncovered areas).

#### Zoning Strategies

- **Footprint zoning**: valved groups match common product sizes; only zones fully covered by the load are activated.
- **Row or column zoning**: supports partial layers where a row of cartons is missing.
- **Per-item zoning**: each carton has its own valve and vacuum sensor, enabling item-level confirmation.
- **Priority zoning**: critical zones (near the center of gravity) receive dedicated flow.

#### Vacuum Sources

| Source | Suitability |
| --- | --- |
| Blower (side-channel / regenerative) | High-flow, low-vacuum arrays on porous or leaky loads; remote mounted |
| Rotary vane or claw pump | Higher vacuum, remote mounted, requires dust protection |
| Multi-stage ejectors on the tool | Compact, fast, modular; compressed-air cost |
| Ejector per module | Isolates leaks; scalable |
| Vacuum reservoir | Ride-through of supply interruption; supports safe set-down |

**Key Points**

- Use **check valves or self-sealing modules** so that a single uncovered or torn cup does not collapse the system.
- Size manifolds and hoses for flow; undersized lines create pressure drop and slow pick-up.
- Filter upstream of valves and generators; carton dust and fibers clog quickly.
- Mount valves and sensors close to the cups to reduce dead volume and response time.

### Layer Picker Designs

#### Vacuum-Only Layer Pickers

A large plate or multi-zone array lifts a layer using vacuum on the top of the products. Suitable for closed, flat-topped cartons and trays with adequate surface for sealing.

#### Vacuum with Side Clamps

Vertical clamping plates or pads squeeze the layer edges while vacuum holds the top. The clamps provide lateral restraint and load-sharing; suitable for products with weak top surfaces or for high-acceleration transfer.

#### Fork or Sweep-Plate Layer Pickers

Tines or a sweep plate slide beneath the layer, sometimes assisted by a sliding layer-hold or top-clamp plate, to carry the weight mechanically. Common for heavy or unstable layers, bags, and mixed-shape products.

#### Bottle, Can, and Tray Layer Pickers

- **Inflatable-bladder or gripper-tube heads** engage the necks of bottles or the interior of cans.
- **Vacuum tray pickers** lift whole trays or shrink-wrapped multipacks.
- **Layer sheets (slip sheets)** are picked by a dedicated vacuum zone or a separate small head.

#### Comparison

| Type | Payload Stability | Product Compatibility | Air/Energy Demand | Complexity |
| --- | --- | --- | --- | --- |
| Vacuum only | Moderate | Flat, sealable tops | Moderate to high | Low |
| Vacuum plus clamps | High | Cartons, trays, weak tops | Moderate | Medium |
| Fork or sweep plate | Very high | Bags, mixed, heavy layers | Low | Medium to high |
| Neck or interior grip | High | Bottles, cans | Low to moderate | Medium |

### Frame and Structural Design

- **Material**: aluminum extrusion or profile frames; carbon fiber beams for long spans and high acceleration.
- **Stiffness**: limit frame deflection so all cups contact the load evenly; tool bending opens gaps on the outer cups.
- **Compliance**: spring-loaded or floating cup mounts allow height differences across the layer.
- **Weight**: tool mass reduces robot payload margin; optimize with hollow beams, cutouts, and light manifolds.
- **Integrated manifolds**: internal vacuum channels in the frame reduce hose clutter and dead volume.
- **Locating features**: side guides, squaring plates, and edge stops help align the layer during pickup and placement.
- **Tool interface**: quick-change couplings for vacuum, air, and electrical services allow multiple tool formats.

### Diagram: Layer Picker with Zoned Vacuum Array

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Layer Picker with Zoned Vacuum Array (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Layer Picker with Zoned Vacuum Array (svg_diagram)</text>

<rect x="290" y="32" width="60" height="18" fill="#888" stroke="#333" />
<text x="320" y="45" text-anchor="middle" font-size="10" fill="#fff">Robot Flange</text>

<rect x="90" y="50" width="460" height="20" fill="#d0d7de" stroke="#333" />
<text x="320" y="64" text-anchor="middle" font-size="11">Rigid Frame with Manifold</text>

<rect x="120" y="72" width="60" height="16" fill="#ffd966" stroke="#333" />
<text x="150" y="84" text-anchor="middle" font-size="9">Zone 1</text>
<rect x="270" y="72" width="60" height="16" fill="#ffd966" stroke="#333" />
<text x="300" y="84" text-anchor="middle" font-size="9">Zone 2</text>
<rect x="420" y="72" width="60" height="16" fill="#ffd966" stroke="#333" />
<text x="450" y="84" text-anchor="middle" font-size="9">Zone 3</text>

<rect x="120" y="88" width="8" height="18" fill="#999" stroke="#333" />
<rect x="172" y="88" width="8" height="18" fill="#999" stroke="#333" />
<rect x="270" y="88" width="8" height="18" fill="#999" stroke="#333" />
<rect x="322" y="88" width="8" height="18" fill="#999" stroke="#333" />
<rect x="420" y="88" width="8" height="18" fill="#999" stroke="#333" />
<rect x="472" y="88" width="8" height="18" fill="#999" stroke="#333" />
<path d="M108,106 L140,106 L134,116 L114,116 Z" fill="#9ec5fe" stroke="#333" />
<path d="M160,106 L192,106 L186,116 L166,116 Z" fill="#9ec5fe" stroke="#333" />
<path d="M258,106 L290,106 L284,116 L264,116 Z" fill="#9ec5fe" stroke="#333" />
<path d="M310,106 L342,106 L336,116 L316,116 Z" fill="#9ec5fe" stroke="#333" />
<path d="M408,106 L440,106 L434,116 L414,116 Z" fill="#9ec5fe" stroke="#333" />
<path d="M460,106 L492,106 L486,116 L466,116 Z" fill="#9ec5fe" stroke="#333" />

<rect x="100" y="118" width="130" height="60" fill="#f4b183" stroke="#333" />
<rect x="250" y="118" width="130" height="60" fill="#f4b183" stroke="#333" />
<rect x="400" y="118" width="130" height="60" fill="#f4b183" stroke="#333" />
<text x="165" y="153" text-anchor="middle" font-size="11">Carton A</text>
<text x="315" y="153" text-anchor="middle" font-size="11">Carton B</text>
<text x="465" y="153" text-anchor="middle" font-size="11">Carton C</text>

<rect x="80" y="112" width="10" height="70" fill="#666" stroke="#333" />
<rect x="540" y="112" width="10" height="70" fill="#666" stroke="#333" />
<text x="45" y="150" text-anchor="middle" font-size="10">Side clamp</text>
<text x="590" y="150" text-anchor="middle" font-size="10">Side clamp</text>
<text x="320" y="215" text-anchor="middle" font-size="11">Each zone valve opens only when its cartons are present</text>
<text x="320" y="240" text-anchor="middle" font-size="11">Vacuum plus side clamps carry and square the layer</text>
</svg>

### Layer Picking Workflow

```mermaid
flowchart TD
    A[Layer present on pallet or table] --> B[Detect layer footprint: vision or sensors]
    B --> C[Select zone map and clamp width]
    C --> D[Approach and lower tool onto layer]
    D --> E[Open zone valves; start vacuum]
    E --> F{All active zones >= threshold?}
    F -- No --> G[Retry, reduce zones, or alarm]
    F -- Yes --> H[Close side clamps / extend forks]
    H --> I[Lift with jerk-limited profile]
    I --> J[Transfer; monitor vacuum and clamp state]
    J --> K[Lower to placement position]
    K --> L[Open clamps; vent vacuum; blow-off]
    L --> M[Verify release; retract]
    M --> A
```

### Sensing and Control

- **Per-zone vacuum sensors**: analog transducers or switches confirm each zone; the controller compares against a threshold and a trend.
- **Flow monitoring**: unusually high flow at low vacuum indicates uncovered cups or torn packaging.
- **Layer-present sensors**: photoelectric, ultrasonic, or 2D/3D vision detect footprint and skew.
- **Height detection**: laser or contact sensors detect the top of the layer for accurate approach.
- **Clamp position feedback**: proximity switches or actuator encoders confirm clamp closure and width.
- **Weight verification**: robot torque or a wrist force-torque sensor detects missing items or double layers.
- **Slip-sheet detection**: dedicated sensors verify presence and single-sheet pick.
- **Safety interlocks**: motion stops or slows if vacuum drops below a hold threshold.

**Example**

Pseudocode for zoned array pick with per-zone verification:

```plaintext
1. Receive layer recipe (pattern, zones, clamp width) from vision or WMS
2. Move to approach height above layer
3. Open valves for zones covered by the layer; keep others closed
4. Lower until top-contact sensor triggers
5. Start vacuum; wait until each active zone >= pick threshold OR timeout
6. If any zone fails: close vacuum, raise alarm, retry per policy
7. Close side clamps to recipe width; confirm clamp sensors
8. Lift small distance; check weight against expected range
9. Transfer with limited jerk; continuously monitor vacuum and clamps
10. At placement: lower, open clamps, close vacuum valves, apply short blow-off
11. Confirm vacuum rises to near atmospheric; retract
```

### Handling Challenges by Product Type

| Product | Challenge | Approach |
| --- | --- | --- |
| Corrugated cartons | Porous, dusty, uneven tops | Foam modules, high-flow blower, dust filtration, side clamps |
| Shrink-wrapped multipacks | Wrinkles and loose film | Bellows cups, moderate vacuum, clamps or forks for support |
| Plastic crates and totes | Ribbed or perforated surfaces | Clamps or mechanical hooks; vacuum on flat panels only |
| Bags and sacks | Leakage, shifting contents | Fork or hybrid layer pickers with foam plates |
| Trays with overhanging film | Compliance needed | Soft cups, low vacuum, edge clamps |
| Bottles and cans | Round, low friction | Neck grippers, bladder heads, or top vacuum on lids for cans |
| Mixed-height layers | Uneven contact plane | Floating cups, individual compliance, per-zone valves |
| Slip sheets | Thin, prone to double pick | Dedicated vacuum zone, sensors, air knife assist |

### Safety and Reliability Considerations

- **Loss-of-vacuum protection**: vacuum reservoirs, check valves, and mechanical backups (forks, clamps) prevent layer drops when supply is interrupted. [Inference] Vacuum-only tools carry higher drop risk on heavy layers.
- **Dynamic loading**: layer mass and inertia are high; verify tool and robot ratings against peak dynamic loads, not just static weight.
- **Cell guarding**: palletizing and depalletizing cells are guarded per robot and machine-safety standards (for example ISO 10218 and ISO 13849 for safety-related control functions); verify current versions and regional requirements.
- **Pinch and crush hazards**: clamps and forks require guarding, force limits, and controlled speeds.
- **Dust and hygiene**: carton dust affects filters and valves; food and pharmaceutical settings need cleanable, washable materials.
- **Maintenance access**: cups, foam pads, and filters are consumables; design for tool-free replacement and inspection.
- **Noise**: ejector arrays can be loud; use mufflers or reduce air consumption via demand-based control.

### Energy Efficiency

- **Demand-based vacuum control**: valves and ejectors run only during pick and hold, with vacuum-hold via check valves or reservoirs.
- **Zoning** avoids consuming air on uncovered areas.
- **Right-sized generators**: avoid oversized ejectors; use multi-stage units with air-saving control where available.
- **Blower or pump** selection for large, continuous, leaky arrays is often more efficient than compressed-air ejectors. [Inference] The break-even depends on duty cycle and local energy cost.

### Design Guidelines

1. **Characterize the product**: mass, top-surface condition, porosity, stack pattern, height variation, and required throughput.
2. **Choose the array type** by variability: fixed for a single product, adjustable or servo-adjustable for families, foam modules for porous tops.
3. **Size for flow and force**, using derating factors based on tests with real products.
4. **Zone the array** to match layer patterns and partial layers.
5. **Add mechanical support** (clamps or forks) for heavy, unstable, or high-acceleration handling.
6. **Isolate leaks** with check valves or self-sealing modules.
7. **Design the frame for stiffness and low mass** so that all cups make contact reliably.
8. **Instrument** each zone and the tool as a whole for grip verification and diagnostics.
9. **Protect the vacuum system** with filters, condensate traps, and easy maintenance.
10. **Validate** with worst-case products (dusty, damp, damaged, mixed heights) and the full motion profile.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Slow vacuum build-up | Leaks, clogged filter, undersized generator or hose | Inspect cups and fittings, service filters, increase flow capacity |
| Layer slips or shifts | Low friction, high acceleration, weak clamps | Reduce acceleration, raise clamp force within limits, use higher-friction cups |
| Individual cartons drop | Weak zone, torn top, uncovered cup | Add per-zone sensing, use self-sealing modules, add clamps |
| Cups fail to seal on corrugated tops | Porosity, dust, wrinkled surface | Use foam modules, raise flow, clean surface |
| Frame deflection leaves outer cups off the load | Insufficient stiffness | Stiffen beams, add compliance mounts |
| Partial-layer pick fails | Zoning not matched to footprint | Refine zone map, use recipe- or vision-driven zone selection |
| Slip sheet double-pick | Static cling, air trapped between sheets | Add air knife, adjust dedicated vacuum zone, add sensors |
| Excessive air consumption | Uncovered zones active, oversized ejectors | Enable zone valves, add check valves, use demand-based control |
| Dust contamination in valves | Inadequate filtration | Add pre-filters and pulse-clean, schedule maintenance |
| Load drops on air loss | No fail-safe | Add reservoirs, check valves, mechanical support |

### Related Topics

- Vacuum cup and foam module selection, geometry, and material compounds
- Blower, pump, and ejector sizing for high-flow arrays
- Layer pattern generation and pallet stability analysis
- Fork, sweep-plate, and clamp mechanisms for layer pickers
- Slip-sheet handling and separation methods
- Vision-guided depalletizing and mixed-case detection
- Multi-item pick-and-place heads for packaging lines
- Energy-saving vacuum control and air management
- Safety standards for palletizing and depalletizing cells