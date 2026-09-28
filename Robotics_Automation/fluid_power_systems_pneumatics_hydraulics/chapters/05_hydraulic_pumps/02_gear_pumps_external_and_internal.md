## Gear Pumps, External and Internal

### Overview

Gear pumps are positive displacement hydraulic pumps that use meshing gear elements to create expanding and contracting volumetric chambers, drawing fluid in on the expanding (suction) side and forcing it out on the contracting (discharge) side. They are among the simplest, most robust, and most cost-effective pump designs used in fluid power, broadly divided into external gear pumps (two gears meshing outside one another) and internal gear pumps (one gear rotating inside another, larger internally-toothed gear).

### External Gear Pumps

#### Construction and Operating Principle

An external gear pump consists of two identical meshing gears — a driving gear connected to the input shaft and a driven (idler) gear — enclosed closely within a housing. As the gears rotate, fluid is trapped in the cavities between adjacent gear teeth and the housing wall on the suction side, carried around the periphery of each gear, and displaced into the discharge port as the teeth mesh back together, forcing fluid out since the meshing action reduces the available volume at that point.

```mermaid
flowchart LR
    A[Suction Port] --> B[Fluid Trapped Between Gear Teeth and Housing]
    B --> C[Fluid Carried Around Gear Periphery]
    C --> D[Gears Mesh Together at Discharge Side]
    D --> E[Fluid Displaced Out Discharge Port]
```

#### Gear Types Used

- **Spur gears**: Straight-cut teeth parallel to the shaft axis; simplest and most common, but produce higher flow pulsation and noise due to teeth engaging and disengaging abruptly across the full tooth width simultaneously.
- **Helical gears**: Teeth cut at an angle to the shaft axis; teeth engage progressively rather than all at once, reducing flow pulsation and noise compared to spur gears, at somewhat higher manufacturing cost and introducing axial thrust loads that must be accommodated by thrust bearings.
- **Herringbone (double helical) gears**: Two opposing helical tooth sets that cancel the net axial thrust of a single helical gear while retaining the smoother engagement benefit; used in premium, low-noise applications.

#### Sealing and Volumetric Efficiency

External gear pumps rely on close running clearances between the gear teeth tips and the housing bore, and between the gear faces and the side plates (wear plates), to minimize internal leakage (slip) from the high-pressure discharge side back to the low-pressure suction side. Many designs incorporate pressure-loaded (floating) side plates or bushings, where discharge pressure is ported behind the side plate to press it against the gear faces, automatically compensating for wear and maintaining sealing efficiency as the pump ages and as pressure increases.

**Key Points**

- External gear pumps are simple, robust, tolerant of contamination, and among the lowest-cost hydraulic pump designs, making them common in mobile equipment, general industrial machinery, and lower-pressure applications.
- Because sealing relies on close mechanical clearances rather than dynamic compensating elements (as in vane or piston pumps), external gear pumps typically exhibit lower volumetric efficiency, especially as clearances increase with wear.
- Fixed displacement only: standard external gear pump geometry cannot be adjusted during operation, so flow output is directly proportional to shaft speed at a given displacement.
- Flow pulsation and audible noise are generally higher than vane or piston pump designs, particularly with spur gear tooth profiles; helical or herringbone gears mitigate this at added cost.

### Internal Gear Pumps

Internal gear pumps use a small internally-mounted gear (rotor) meshing with a larger internally-toothed ring gear, both rotating within the pump housing but around slightly offset centers, creating expanding and contracting chambers as the tooth spaces open and close through the rotation cycle. Two principal sub-types exist: gerotor pumps and crescent (spacer) pumps.

#### Gerotor Pumps

An inner rotor with $n$ lobes meshes continuously with an outer ring gear having $n+1$ internal lobes. The offset between the two rotational centers causes the volume between corresponding lobes to continuously expand and contract as the rotor turns, without requiring a separating crescent piece, since the specific lobe-count relationship maintains continuous sealing contact between the rotor and ring gear at all rotational positions.

```mermaid
flowchart TD
    A[Inner Rotor: n Lobes] --> B[Meshes with Outer Ring Gear: n+1 Lobes]
    B --> C[Offset Centers Create Expanding/Contracting Chambers]
    C --> D[Suction Side: Chambers Expand, Fluid Drawn In]
    C --> E[Discharge Side: Chambers Contract, Fluid Forced Out]
```

#### Crescent (Spacer) Pumps

A small internal gear meshes with a larger internally-toothed ring gear, with a fixed crescent-shaped spacer piece filling the space between the two gears where they are not in direct mesh, physically separating the suction and discharge sides. Fluid is carried in the spaces between the gear teeth and the crescent piece from the suction side around to the discharge side, where the teeth re-mesh and displace the fluid out.

**Key Points**

- Internal gear pumps generally run more quietly and with smoother flow output (less pulsation) than external spur gear pumps, due to more gradual, continuous tooth engagement geometry.
- Gerotor designs are common in lower-pressure applications such as lubrication systems, automotive oil pumps, and charge pumps within larger hydraulic pump assemblies (supplying makeup flow to a main piston pump's case or servo circuit).
- Crescent-type internal gear pumps can achieve relatively higher pressure ratings than gerotor designs and are used in some industrial hydraulic power unit applications, though both internal gear types are generally positioned at lower pressure and flow ranges relative to external gear or piston pump alternatives.

### Comparative Summary: External vs. Internal Gear Pumps

| Characteristic | External Gear Pump | Internal Gear Pump |
| --- | --- | --- |
| Construction | Two same-size gears meshing externally | Small rotor within larger internally-toothed ring gear |
| Noise/flow pulsation | Higher, especially with spur gears | Generally lower, smoother flow |
| Typical pressure range | Moderate to moderately high | Generally lower to moderate |
| Typical applications | Mobile hydraulics, general industrial, cost-sensitive systems | Lubrication systems, charge pumps, low-noise applications |
| Relative cost | Lowest among common pump types | Moderate |
| Contamination tolerance | Relatively high | Moderate |
| Displacement adjustability | Fixed only | Fixed only (standard designs) |

[Inference — specific pressure and flow ratings vary considerably by manufacturer, materials, and model line; the ranges above reflect general industry positioning rather than fixed universal limits, and specific application sizing should reference manufacturer datasheets.]

### Common Failure Modes and Maintenance Considerations

- **Cavitation**: Insufficient inlet (suction) conditions — excessive suction lift, restricted inlet line, or high fluid viscosity at cold startup — cause the expanding suction chambers to fill incompletely, leading to vapor bubble formation and subsequent violent collapse on the discharge side, producing characteristic noise, vibration, and accelerated pitting/erosion damage to gear faces and housing.
- **Abrasive wear from contamination**: Because gear pumps rely on close mechanical clearances for sealing, particulate contamination in the fluid causes progressive wear of the gear faces, tooth tips, and bushings/bearings, gradually reducing volumetric efficiency (increasing internal slip) over the pump's service life.
- **Cross-shaft/bushing wear**: Radial loads from gear mesh forces are carried by shaft bushings or bearings; wear here increases clearances and can eventually allow gear-to-housing contact.
- **Side plate/wear plate erosion**: In pressure-compensated (floating) side plate designs, erosion or scoring of the wear plate surface reduces sealing effectiveness and volumetric efficiency.

**Example**

A mobile hydraulic system using an external gear pump exhibits gradually declining cylinder speed over several years of operation, despite the pump running at rated speed and the relief valve setting unchanged. Fluid analysis confirms elevated particle counts and iron content consistent with the wear-metal patterns discussed in fluid condition monitoring practices. The most likely explanation is progressive internal wear (increased clearances between gear teeth, side plates, and housing) causing rising internal leakage (slip) at operating pressure — meaning a smaller proportion of the pump's theoretical displacement is reaching the actuator as useful output flow, consistent with declining volumetric efficiency rather than a change in relief valve setting or system demand.

**Key Points**

- Adequate inlet conditions (correctly sized suction line, appropriate fluid viscosity at startup, minimal suction lift) are critical to preventing cavitation damage in gear pumps.
- Contamination control directly determines gear pump service life, since sealing performance depends on maintained close mechanical clearances rather than dynamic compensating elements as sophisticated as those in piston pump designs.
- Declining volumetric efficiency (reduced actuator speed at constant relief pressure and pump speed) is a characteristic symptom of gear pump wear and a common driver for scheduled pump replacement or rebuild.

### Related Topics

- Fixed versus variable displacement pumps
- Vane pumps: balanced and unbalanced designs
- Piston pumps: axial and radial configurations
- Pump cavitation causes and prevention
- Fluid sampling, testing, and condition monitoring
- Pump volumetric, mechanical, and overall efficiency calculations