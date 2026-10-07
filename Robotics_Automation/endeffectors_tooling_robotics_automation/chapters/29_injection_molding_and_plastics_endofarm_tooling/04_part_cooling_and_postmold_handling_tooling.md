## Part Cooling and Post-Mold Handling Tooling


### Overview

**Part cooling and post-mold handling tooling** is end-of-arm tooling (EOAT) and associated fixtures that hold, support, and cool injection-molded parts after they leave the mold, so the parts reach their final dimensions and surface quality without warping, sinking, or being marked. Molded parts leave the mold with a hot core. Skin temperature at ejection is below the resin's ejection (deflection) temperature, but the interior can remain much hotter, and continued cooling and **crystallization** (for semi-crystalline resins such as PET, PP, PE, and PA) occur outside the mold. If the part is dropped onto a conveyor, stacked, or packed while still warm and unsupported, it can deform under its own weight, shrink unevenly, or fuse to neighboring parts.

Moving part of the cooling load out of the mold shortens the in-mold cooling time, which is usually the largest fraction of the injection molding cycle. This is the economic argument for **post-mold cooling (PMC)**: the machine closes and starts the next shot while the robot's tooling continues to cool the previous shot. The best-known example is the **PET preform** process, where a take-out plate with water-cooled tubes holds several sets of preforms across multiple cycles.

The tooling addresses five functions:

- **Support:** hold the part in its designed geometry while it is still compliant.
- **Cooling:** remove heat by air, water-cooled contact surfaces, chilled air, or liquid.
- **Conditioning:** control shrinkage and warpage, sometimes with forced shape (cooling fixtures, jigs).
- **Handling:** transfer, orient, and deposit parts without marking them.
- **Quality gating:** inspect, count, and sort parts after cooling.

**Key Points**

- Cooling time is dominated by wall thickness: it scales roughly with the **square of the thickest wall section**. Reducing in-mold time through post-mold cooling therefore pays off most on thick-walled parts.
- Contact cooling (water-cooled nests, tubes, or plates) removes heat much faster than air, but it must contact the part without marking it or distorting it.
- Post-mold cooling tools are **heavier and bulkier** than basic take-out tools, because they hold many parts and carry cooling circuits. Robot payload, moment loads, and cycle-time overlap become the central design constraints.
- Cooling fixtures can **control warpage** by holding critical geometry while the part cools, but they cannot correct poor mold design or inadequate in-mold cooling balance.
- Behavior and values below are typical. Verify against resin supplier data, robot and cooling-equipment datasheets, and testing on real parts.

---

### Heat Transfer Fundamentals

#### Why Cooling Time Matters

For a flat wall of thickness $h$ cooled from both sides, a widely used approximation for the cooling time to reach a target average (or centerline) temperature is:

$$t_{cool}\approx\frac{h^{2}}{\pi^{2}\alpha}\ln\!\left(\frac{4}{\pi}\cdot\frac{T_{melt}-T_{mold}}{T_{eject}-T_{mold}}\right)$$

where $\alpha$ is the thermal diffusivity of the polymer, $T_{melt}$ is the melt temperature, $T_{mold}$ is the mold wall temperature, and $T_{eject}$ is the target ejection temperature (centerline form). [Inference] This is a one-dimensional approximation for a plate. It ignores corners, ribs, bosses, and variable wall thickness, so it is used for estimating trends, not for final cycle design.

**Key relationship:** $t_{cool}\propto h^{2}$. Doubling wall thickness roughly quadruples the required cooling time.

**Example**

A PP part has $h=3\ \text{mm}$ and an approximate thermal diffusivity $\alpha\approx 0.09\ \text{mm}^2/\text{s}$ (a typical order of magnitude for polyolefins [Inference: varies with grade, temperature, and crystallinity]). Take $T_{melt}=230\ °C$, $T_{mold}=30\ °C$, and $T_{eject}=90\ °C$:

$$t_{cool}\approx\frac{3^{2}}{\pi^{2}(0.09)}\ln\!\left(\frac{4}{\pi}\cdot\frac{230-30}{90-30}\right)\approx 10.1\ \text{s}\times\ln(4.24)\approx 14.6\ \text{s}$$

**Output:** About 15 s of in-mold cooling under these assumptions. If post-mold cooling removes part of the remaining heat load outside the mold, in-mold time can be reduced, with the benefit limited by the minimum solidification needed to eject without distortion.

#### Post-Mold Heat Removal

For the part after ejection, a lumped estimate for convective or contact cooling is:

$$m\,c_{p}\,\frac{dT}{dt}=-h_{c}\,A_{s}\,(T-T_{\infty})$$

which gives the exponential decay:

$$T(t)=T_{\infty}+(T_{0}-T_{\infty})\,e^{-t/\tau},\qquad \tau=\frac{m\,c_{p}}{h_{c}\,A_{s}}$$

where $m$ is part mass, $c_{p}$ is specific heat, $h_{c}$ is the heat-transfer coefficient, $A_{s}$ is the cooled surface area, $T_{\infty}$ is the coolant or ambient temperature, and $\tau$ is the time constant. [Inference] The lumped model assumes uniform part temperature, which holds only when the Biot number $Bi=h_{c}L/k$ is small (commonly below about 0.1). Thick polymer walls have low conductivity, so $Bi$ is often not small, and the model underpredicts the time needed to cool the core.

**Example**

A part has $m=0.040\ \text{kg}$, $c_{p}=2000\ \text{J/(kg·K)}$, cooled area $A_{s}=0.01\ \text{m}^2$, with forced air $h_{c}=40\ \text{W/(m}^2\text{·K)}$:

$$\tau=\frac{0.040\times 2000}{40\times 0.01}=200\ \text{s}$$

With chilled contact cooling at an effective $h_{c}=400\ \text{W/(m}^2\text{·K)}$ the time constant drops to 20 s.

**Output:** Contact cooling shortens the time constant by about 10 times in this illustration, which is why water-cooled nests are used for production-speed post-mold cooling. Actual performance depends on the contact quality, which is typically the weak link.

**Cooling method comparison**

| Method | Typical Effect | Strengths | Limitations |
| --- | --- | --- | --- |
| Ambient air | Slow (low $h_{c}$) | No hardware cost | Slow; parts may deform while cooling |
| Forced air / blowers | Moderate | Simple, non-contact, no marking | Limited rate; uneven on complex shapes |
| Chilled air / air knives / vortex tubes | Moderate to good | Targeted, cleaner than ambient | Energy cost; moisture condensation risk |
| Water-cooled contact tube/nest | High | Fast, uniform if contact is good | Needs precise fit; can mark; dew point risk |
| Water spray / immersion bath | High | Very fast (some products) | Contamination, drying, hygiene requirements |
| Cooling fixtures with forced shape | High and geometry-controlled | Controls warpage | Part-specific, added cost and cycle time |

---

### Post-Mold Cooling Tooling Architectures

#### 1. Multi-Position Cooling Take-Out Plates (PET Preform Style)

The classic example: a take-out plate carries multiple sets of **cooling tubes** (also called cooling sleeves), each of which receives one preform. The robot holds the plate in front of the mold, the preforms are transferred into the tubes, and the plate then moves out. The tubes are cooled by chilled water, and preforms stay in them for several machine cycles while a new set is taken out into other tubes on the same plate (for example, a plate with three or four times as many tubes as there are cavities).

- **Strengths:** large reduction in in-mold cooling time; excellent control of dimensional accuracy and crystallinity (amorphous PET must be cooled quickly to avoid hazy, crystallized regions).
- **Limitations:** heavy tools, precision machining, water circuits, and tight positioning with the mold.

**Typical features**

- **Tube geometry** matches the outer preform shape, with a slight clearance so the preform is not scratched on entry.
- **Vacuum assist** inside or behind each tube pulls the preform against the cooling wall, improving contact and heat transfer.
- **Ejection/transfer step:** compressed air or a mechanical push releases cooled preforms onto a conveyor.
- **Water channels** with controlled supply and return temperature and flow rate.

#### 2. Rotating or Indexing Cooling Stations

A rotary table or carousel takes parts from the robot, cools them over multiple stations, and presents them for removal. Used in cells where the take-out robot only does the first transfer, and the cooling stations operate independently.

#### 3. Cooling Fixtures and Forming Jigs

For parts prone to warpage (long thin parts, flat panels, large lids, automotive trim), a **cooling fixture** (also called a cooling jig, shrink fixture, or checking fixture) holds the part to its intended shape while it cools. The robot places the part in the fixture, and a second step removes it after a set time.

- **Contact surfaces** replicate the nominal part shape; clamps or vacuum hold the part in place.
- **Compensation:** fixtures may hold the part slightly *past* nominal to offset predictable spring-back. [Inference] Compensation values come from trials on real parts and vary with resin, wall thickness, and gate design.
- **Air or water cooling** channels in the fixture accelerate the process.

#### 4. In-Line Conveyor Cooling

Parts released onto a cooling conveyor travel through chilled-air tunnels, or over water-cooled belts, before packing. Simpler than robotic fixtures but with less control over shape and no support for deformable parts.

#### 5. Water Bath or Spray Quench Stations

Certain products (some thick-walled parts, specific polymers) are quenched in water. Requires drying, rust prevention on metallic tool parts, and contamination control. Not suitable for hygroscopic resins unless the process is specifically designed for it.

```mermaid
flowchart TD
    A["Mold opens, parts ejected"] --> B["Take-out EOAT enters, grips parts"]
    B --> C["EOAT exits, mold closes, next shot starts"]
    C --> D{"Post-mold cooling method?"}
    D -- "Cooling tubes on EOAT" --> E["Parts held in chilled tubes, multiple cycles"]
    D -- "Cooling fixture" --> F["Parts placed in shape-holding jig"]
    D -- "Air / conveyor" --> G["Parts released to cooling conveyor"]
    E --> H["Release cooled parts to conveyor or packing"]
    F --> H
    G --> H
    H --> I{"Inspection / quality gate"}
    I -- "Pass" --> J["Stack, pack, or next process"]
    I -- "Fail" --> K["Reject bin / regrind"]
```

---

### Multi-Cycle Cooling Plate Logic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Multi-Cycle Post-Mold Cooling Plate (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Multi-Cycle Post-Mold Cooling Plate (svg_diagram)</text>
<rect x="60" y="40" width="520" height="28" fill="#90a4ae" stroke="#37474f" />
<text x="320" y="59" text-anchor="middle">Cooling plate with 3 sets of tubes (3 x cavity count)</text>
<rect x="80" y="68" width="140" height="90" fill="#e3f2fd" stroke="#1565c0" />
<text x="150" y="92" text-anchor="middle" fill="#0d47a1">Set A</text>
<text x="150" y="110" text-anchor="middle">Loaded this cycle</text>
<text x="150" y="128" text-anchor="middle">(hottest parts)</text>
<rect x="250" y="68" width="140" height="90" fill="#e8f5e9" stroke="#2e7d32" />
<text x="320" y="92" text-anchor="middle" fill="#1b5e20">Set B</text>
<text x="320" y="110" text-anchor="middle">Loaded last cycle</text>
<text x="320" y="128" text-anchor="middle">(cooling)</text>
<rect x="420" y="68" width="140" height="90" fill="#fff3e0" stroke="#e65100" />
<text x="490" y="92" text-anchor="middle" fill="#bf360c">Set C</text>
<text x="490" y="110" text-anchor="middle">Loaded 2 cycles ago</text>
<text x="490" y="128" text-anchor="middle">(ready to release)</text>
<line x1="150" y1="158" x2="150" y2="200" stroke="#1565c0" stroke-dasharray="4 3" />
<line x1="320" y1="158" x2="320" y2="200" stroke="#2e7d32" stroke-dasharray="4 3" />
<line x1="490" y1="158" x2="490" y2="200" stroke="#e65100" stroke-dasharray="4 3" />
<rect x="60" y="200" width="520" height="30" fill="#b0bec5" stroke="#37474f" />
<text x="320" y="220" text-anchor="middle">Chilled water supply and return manifold + vacuum assist</text>
<text x="320" y="260" text-anchor="middle" fill="#37474f">Each cycle: load the freshest set from the mold, release the oldest set to the conveyor</text>
<text x="320" y="280" text-anchor="middle" fill="#37474f">Cooling time outside the mold per part is about (number of sets - 1) x cycle time</text>
</svg>

**Sizing the number of tube sets**

Each preform needs a target total time in cooling tubes $t_{PMC}$ to reach handling temperature. With machine cycle time $t_{cycle}$, the number of tube sets (plate positions) needed is approximately:

$$N_{sets}\approx\left\lceil\frac{t_{PMC}}{t_{cycle}}\right\rceil+1$$

where the extra set accounts for the set being loaded while others cool.

**Example**

With $t_{cycle}=14\ \text{s}$ and $t_{PMC}=24\ \text{s}$ needed in tubes:

$$N_{sets}\approx\left\lceil\frac{24}{14}\right\rceil+1=2+1=3\ \text{sets}$$

**Output:** Three sets of tubes, so a 4-cavity mold needs 12 tubes. [Inference] Actual set counts depend on release timing, robot sequencing, and whether the in-mold time is also being shortened, which changes the achievable $t_{cycle}$.

---

### Part Support and Contact Design

Warm polymer is compliant. Even small contact forces can leave marks or distort thin walls.

- **Distribute contact area:** Larger, softer pads reduce stress. Contact pressure is $p=F/A$, and keeping it well below the part's yield stress at its current temperature prevents permanent marking.
- **Avoid cosmetic and critical surfaces.** Contact on internal or non-visible areas whenever possible.
- **Contact material:** Silicone, PU, or coated metal surfaces. Polished metals can leave witness lines on very warm parts; soft materials can pick up resin residue. [Inference] Best choice depends on resin and part temperature, so trial testing is required.
- **Maintain shape:** Support thin walls from the inside (mandrels or inserts) or outside (nests) so the walls do not collapse as vacuum or clamping force is applied.
- **Vacuum level:** Use the minimum vacuum that holds reliably. High vacuum on warm, thin parts can cause dimpling or sink marks.
- **Mold-release residue and condensation:** Chilled surfaces below the dew point collect moisture, which can spot parts and reduce grip.

**Dew point check**

Surface temperature must stay above the local dew point to avoid condensation:

$$T_{surface}>T_{dew}(T_{air},RH)$$

[Inference] In humid plants, chilled tooling at 5 to 10 °C can fall below the dew point, so either raise coolant temperature or control humidity around the tooling. Confirm with a psychrometric calculation for the actual conditions.

---

### Warpage and Shrinkage Control

**Origins of warpage:** differential shrinkage caused by uneven cooling, non-uniform wall thickness, orientation of fibers or polymer chains, and crystallization gradients. Post-mold tooling can reduce but not eliminate warpage.

**Control strategies**

- **Hold geometry during cooling** with fixtures or jigs.
- **Cool symmetrically** so both sides of the part lose heat at similar rates.
- **Avoid early release** into unsupported conveyance.
- **Compensate in the mold** for known shrinkage, because a fixture should refine geometry rather than correct a large error.
- **Use trial-based tuning:** measure parts (CMM, optical, or gauge fixtures) after full stabilization. Many semi-crystalline polymers continue to shrink for hours or days after molding, so inspection timing must be defined. [Inference] Post-molding shrinkage duration depends on resin and conditions, with some products specified at 24 hours after molding.

**Fixture holding methods**

| Method | Use | Notes |
| --- | --- | --- |
| Vacuum draw-down | Panels and flat parts | Uniform holding, no clamp marks; needs sealed surface or ports |
| Mechanical clamps | Edges and defined datum points | Marks possible; use on non-visible areas |
| Locating pins in holes | Datum control | Needs part features; allow for shrinkage |
| Forming shells (two-sided) | Tight geometry control | More complex; cycle time includes closing |

---

### Handling After Cooling

Once parts are cool enough, tooling may handle them for:

- **Orientation and stacking** (nested parts stacked by robot, with separation to avoid sticking or scratching).
- **Packing** into boxes, trays, or bags.
- **Counting** and **sampling** for quality checks.
- **Secondary operations** such as degating, trimming, deflashing, and inspection.
- **Feeding downstream processes** (assembly, decoration, welding, blow molding stations).

**Stacking considerations**

- Parts that are still warm may bond or deform when stacked. Ensure the surface is below the **blocking temperature** (the temperature above which surfaces stick) and the part is rigid enough to bear weight.
- Provide **interleaf** or slot-style separation for scratch-sensitive parts.
- **Static** causes thin parts to cling and misalign; ionizers help.

**Quality gating**

Part-present, vision, and gauging systems can be integrated at the cooling or deposit station:

- **Part-present sensors** confirm that every position holds a part.
- **Vision inspection** detects short shots, flash, burn marks, and dimensional issues.
- **Weight checks** (in-line scales) detect short shots and missing material.
- **Reject routing:** the robot places suspect parts in a reject bin and logs the cycle.

---

### Pneumatic, Vacuum, and Coolant Circuits

**Vacuum circuits**

- Keep internal volume small for fast evacuation.
- Use **check valves** or isolation valves per group so one failed seal does not collapse vacuum.
- Provide **blow-off** to release parts rapidly.
- Add **filters** to protect generators from resin dust and condensate.

**Coolant circuits**

- **Flow rate and temperature control:** a chiller supplies water at a stable setpoint. Flow should be turbulent in cooling channels for efficient heat transfer (Reynolds number above about 4,000 [Inference: general guideline for tube flow]).
- **Parallel vs. series circuits:** parallel circuits give uniform temperature across tubes but need balanced flow; series circuits are simpler but produce a temperature rise along the path.
- **Flexible lines and rotary joints:** the robot moves, so hoses must be rated for the flex cycles and routed away from pinch points. Rotary unions are needed for rotating heads.
- **Quick-disconnect couplings** with shut-off valves limit spills during tool changes.
- **Leak management:** coolant near molds, electrics, and sensors is a hazard. Use drip trays, leak detection, and keep electrical connections sealed.
- **Water quality:** filtration and treatment prevent scale and corrosion in narrow channels.
- **Freeze and condensation protection:** consider glycol mixtures for low-temperature chillers, and control humidity.

---

### Mass, Moment, and Structural Considerations

A multi-set cooling plate is often among the heaviest EOAT in a molding cell.

$$m_{EOAT}+m_{parts}+m_{coolant}\le m_{rated}$$

Include the **mass of water in the circuits and hoses**, not just the metal. Evaluate:

- **Moment loads** at the robot wrist, since a large plate extends far from the flange.
- **Deflection** under load (cantilever model):

$$\delta=\frac{F L^{3}}{3 E I}$$

- **Natural frequency**, because a heavy, flexible plate oscillates after stops and delays insertion:

$$f_{n}=\frac{1}{2\pi}\sqrt{\frac{3EI}{L^{3}\,m_{eff}}}$$

**Example**

A plate arm of length $L=400\ \text{mm}$ with $E=69{,}000\ \text{N/mm}^2$ (aluminum), $I=40{,}000\ \text{mm}^4$, carrying an effective tip load of 150 N:

$$\delta=\frac{150\cdot 400^{3}}{3\cdot 69{,}000\cdot 40{,}000}\approx 1.16\ \text{mm}$$

**Output:** About 1.2 mm of static deflection, which is too large for precision tube-to-preform alignment. Increase the section depth, add ribs or a support frame, or shorten the span to reduce it.

**Materials**

- **Aluminum:** common for plates, with channels machined or drilled and sealed.
- **Stainless steel or coated aluminum** for wet or hygienic environments.
- **Copper or beryllium-copper inserts** for high conductivity contact surfaces. [Inference] Material availability and safe handling requirements (notably beryllium alloys) must be reviewed.
- **Composites and additive manufacturing:** conformal cooling channels can be 3D printed in metal for nests and sleeves. [Inference] Performance gains depend on design and validation.

---

### Cycle-Time and Sequencing

In-mold robot time must fit within the mold-open window:

$$t_{entry}+t_{grip}+t_{transfer}+t_{exit}\le t_{window}$$

Post-mold cooling tools add **transfer into tubes or nests** while the part is still hot, so alignment accuracy and part-release timing matter. Outside the mold:

$$t_{cool\text{-}release}+t_{deposit}+t_{return}\le t_{cycle}-t_{in\text{-}mold}$$

**Typical overlap actions**

- Start **vacuum assist** in the tubes as the preforms enter.
- Release the oldest set to the conveyor **while** the mold closes.
- Rotate or traverse to the cooling position during the mold close and injection time.

**Sequence safety**

```mermaid
flowchart TD
    A["Mold open end position"] --> B{"Interlocks OK? Ejector back, auto mode, plate clear"}
    B -- "No" --> Z["Hold outside mold, alarm"]
    B -- "Yes" --> C["EOAT enters mold"]
    C --> D["Vacuum assist ON, parts transferred into tubes"]
    D --> E{"All parts present? Sensors confirm"}
    E -- "No" --> Z
    E -- "Yes" --> F["EOAT exits, mold area free"]
    F --> G["Mold closes, next shot"]
    F --> H["Move to release position"]
    H --> I["Release oldest set: vacuum OFF + blow-off"]
    I --> J["Release confirmed, return to standby"]
```

Machine-robot interfaces commonly follow **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, or **SPI AN-102**. [Inference] Signal assignments vary by standard version and machine builder, so confirm against the machine interface manual.

---

### Safety Considerations

- **Mold protection:** A part left in the mold or dropped between the halves can crush the mold. Part-present verification is a critical function, not a convenience.
- **Hot surfaces:** Parts, runners, and nearby mold areas can be hot enough to burn. Guard and label.
- **Water and electricity:** Coolant leaks near electrical cabinets, sensors, and connectors create shock and equipment-damage hazards. Use sealed connectors and drip protection.
- **Stored energy and fail-safe states:** Define behavior on loss of air, vacuum, power, or coolant. Consider check valves and reservoirs, and avoid dropping hot parts into unsafe areas.
- **Pinch and crush points:** Between the plate, mold, ejector, and platens, and at rotating heads.
- **Applicable standards (verify current editions):** ISO 10218-1/-2, ISO 13849-1, ISO 20430, and ANSI/PMMI B151.1. For food or medical products, applicable hygiene and material regulations also apply.

---

### Design Workflow

1. **Collect inputs:** part geometry and wall thickness, resin data sheet (ejection temperature, shrinkage, crystallinity behavior), mold layout and open stroke, machine and robot data, cycle target.
2. **Estimate cooling load:** use the cooling-time and lumped models to size the post-mold cooling requirement.
3. **Choose the cooling architecture:** tubes, fixtures, conveyor, or a combination.
4. **Define the number of sets and cooling time** from the cycle and desired in-mold reduction.
5. **Design contact geometry and support** to avoid marks and distortion.
6. **Design the coolant, vacuum, and pneumatic circuits,** with flow balancing, fail-safe states, and dew-point checks.
7. **Check mass, moment, and stiffness** against robot limits.
8. **Plan sensing and interlocks:** part-present, vacuum level, coolant flow and temperature, and mold-area-free.
9. **Prototype and tune:** trial runs with real parts, measure dimensions and surfaces, adjust timing and temperatures.
10. **Validate:** extended cycles, deliberate fault tests (missing part, low coolant flow, vacuum loss), and dimensional stability checks after stabilization.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Parts warped after cooling | Uneven cooling, early release, no support | Add fixture support, symmetric cooling, longer hold, review mold cooling |
| Cooling marks or witness lines | Hot part contact, hard surface, high pressure | Softer contact, lower vacuum, larger area, longer in-mold cooling |
| Hazy or crystallized regions (PET preforms) | Insufficient cooling rate, poor tube contact | Improve contact (vacuum assist), lower coolant temperature, check flow |
| Parts stick in tubes or nests | Shrinkage onto geometry, static, wet surface | Add draft, blow-off, check dimensions, control moisture |
| Condensation spots or slippery surfaces | Surface below dew point | Raise coolant temperature, control humidity, dry air purge |
| Uneven cooling between tubes | Unbalanced flow, blocked channels | Rebalance circuits, flush and filter, verify flow per branch |
| Tool bounce, misalignment into tubes | Low stiffness, excess mass | Stiffen and lighten tool, tune acceleration, add settling dwell |
| Parts dropped during transfer | Weak vacuum, worn seals, air loss | Check vacuum level and seals, add check valves and reservoir |
| Coolant leaks | Fatigued hoses, loose fittings, damaged seals | Replace flexible lines on schedule, torque fittings, add leak detection |
| Cycle longer than planned | Too few tube sets, slow release, no motion overlap | Add sets, overlap actions, optimize release timing |
| Dimensional drift over time | Chiller fluctuation, fouled channels | Monitor coolant temperature and flow, schedule flushing |

---

### Maintenance and Best Practices

- **Flush and filter coolant circuits** on a schedule; scale and debris reduce heat transfer and block narrow channels.
- **Monitor supply and return temperature and flow** per circuit, and set alarms for limits.
- **Inspect seals, hoses, and rotary joints** for leaks and wear, and replace as sets.
- **Clean contact surfaces** to remove resin residue and mold release.
- **Verify alignment** between the cooling plate and the mold after every mold or tool change.
- **Document each setup:** coolant temperature, flow, vacuum levels, hold times, and measured dimensions per mold.
- **Use quick-change couplings** with locating features and keyed fluid connections to avoid cross-connection errors.
- **Test safety functions** regularly, including part-present detection and coolant failure responses.
- **Standardize components** such as fittings, seals, and sensors to cut spares and training time.

**Conclusion**

Part cooling and post-mold handling tooling extends the cooling process beyond the mold, reducing cycle time and improving dimensional control, but it adds weight, complexity, and fluid-handling requirements to the EOAT. Success depends on matching the cooling method to the resin and wall thickness, achieving good thermal contact without marking, supporting parts against warpage, keeping the tool light and stiff enough for precise placement, and treating part-present sensing, coolant monitoring, and mold-protection interlocks as core functions of the design.

**Related Topics**

- Take-out robot tooling for molded parts
- PET preform handling and crystallinity control
- Vacuum generation and vacuum-assist circuits
- Conformal cooling and additive manufacturing for tooling
- Chiller sizing, coolant circuit design, and dew-point control
- Warpage analysis and cooling fixture design
- Vision-guided inspection and quality gating in molding cells
- Stacking, packing, and secondary operations tooling
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Safety design for molding automation under ISO 10218 and ISO 13849