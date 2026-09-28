## Weight Loaded Accumulators

### Overview

Weight loaded accumulators (also called dead-weight or gravity-loaded accumulators) are hydraulic energy storage devices that use a mechanically weighted piston, rather than compressed gas, to apply force against stored hydraulic fluid. As fluid enters the accumulator's cylinder, it raises the weighted piston/plunger; the piston's weight, acting under gravity, continuously exerts pressure on the stored fluid, ready to discharge it back into the circuit on demand.

### Construction and Operating Principle

#### Basic Design

A weight loaded accumulator consists of a large-bore vertical cylinder, a piston or plunger fitted with seals, and a substantial weight (or weight stack) mounted on top of the piston rod. Hydraulic fluid enters/exits through a port at the base of the cylinder. As fluid is pumped in, the piston rises, lifting the weight; as fluid is drawn out by the circuit, the descending weight forces fluid back out under pressure.

$$P = \frac{W}{A}$$

Where $P$ is the output pressure, $W$ is the total weight (piston plus added weight stack) acting on the piston, and $A$ is the piston's cross-sectional area.

**Key Points**

- Because pressure is determined purely by weight and piston area — both fixed, unchanging quantities — output pressure remains constant throughout the entire stroke, regardless of how much fluid volume has been discharged.
- This constant-pressure characteristic is the primary distinguishing feature of weight loaded accumulators compared to gas-charged types, whose pressure decays as gas expands during discharge per the gas laws.
- The large physical size and mass required to achieve typical industrial hydraulic pressures make weight loaded accumulators substantially larger and heavier than gas-charged accumulators of equivalent capacity.

### Pressure and Capacity Characteristics

#### Constant Pressure Output

**Key Points**

- Unlike bladder or piston (gas-charged) accumulators, which exhibit a pressure-volume relationship governed by $PV^n = constant$, a weight loaded accumulator's pressure is entirely independent of the fluid volume remaining — it holds essentially flat output pressure from a nearly full to a nearly empty state.
- This flat pressure-volume characteristic is valuable in applications requiring highly consistent pressure throughout a long discharge stroke, such as maintaining constant clamping or forming pressure in a press application over an extended cycle.
- Available stored volume corresponds directly to the piston's stroke length multiplied by its cross-sectional area, similar to any cylinder's volumetric displacement calculation.

#### Sizing Considerations

**Key Points**

- Achieving higher pressures requires proportionally more weight for a given piston area, or a smaller piston area for a given available weight — both approaches have practical limits: excessive weight increases structural and foundation requirements, while excessively small piston area limits achievable flow rate and increases stroke length needed for a given volume.
- Typical industrial weight loaded accumulators are limited to lower pressure ranges compared to gas-charged types, since achieving high pressure with practical piston sizes requires impractically large weight masses. [Inference] Specific pressure limits vary significantly by installation and are constrained more by practical structural/foundation considerations than by a fixed technical ceiling.

### Applications

**Key Points**

- Historically significant in large stationary hydraulic power installations (19th and early 20th century hydraulic power networks, dockyard and industrial hydraulic mains) where constant pressure over long distribution networks was valued and physical size was less constrained.
- Modern applications are comparatively rare due to the size and weight disadvantage relative to gas-charged accumulators, but remain relevant in specific large stationary industrial presses or systems where the constant-pressure characteristic is specifically required and space/foundation capacity is available.
- Occasionally used in large-scale testing or calibration equipment requiring an extremely stable, drift-free reference pressure source unaffected by temperature (since gas-charged accumulator pressure varies somewhat with ambient temperature due to gas behavior, whereas weight loaded pressure does not).

### Comparison with Gas-Charged Accumulators

| Characteristic | Weight Loaded | Gas-Charged (Bladder/Piston) |
| --- | --- | --- |
| Pressure vs. volume discharged | Constant (flat) | Decreasing (per gas law) |
| Physical size for given capacity | Very large | Compact |
| Temperature sensitivity | None (gravity-based) | Sensitive (gas pressure varies with temperature) |
| Response speed | Slow (large mass has inertia) | Fast (bladder/piston type) |
| Installation | Requires substantial foundation, typically vertical orientation only | Flexible mounting orientation, smaller footprint |
| Modern prevalence | Rare, niche/legacy applications | Standard, dominant accumulator type in industry |

### Response Characteristics

**Key Points**

- The substantial mass of the weight stack gives weight loaded accumulators significant inertia, resulting in slower dynamic response to sudden flow demand changes compared to lightweight bladder-type gas-charged accumulators.
- This slower response makes weight loaded accumulators poorly suited to shock/pulsation absorption applications, where the rapid response of a gas-charged accumulator (especially bladder type) is required to counteract fast pressure transients.
- Best suited to applications with gradual, sustained discharge requirements (long-duration pressure holding) rather than rapid-response peak-shaving or shock absorption duties.

### Common Design Pitfalls

**Key Points**

- Assuming a weight loaded accumulator can substitute directly for a gas-charged accumulator in a shock-absorption or fast-response application overlooks the fundamental response-speed limitation imposed by the weight stack's mass and inertia.
- Underestimating the structural/foundation requirements for the substantial dead weight and vertical cylinder assembly can lead to installation or safety issues if the supporting structure is not adequately engineered for the static and dynamic loads involved.
- Overlooking seal wear considerations on the large-bore piston, which, given the constant dead-weight loading, continuously bears full rated pressure against the seals whenever fluid remains in the accumulator, differing from gas-charged types where the compressive load varies with charge state.

### Conclusion

Weight loaded accumulators provide a fundamentally different energy storage mechanism from gas-charged types, using mechanical dead weight to produce constant, volume-independent output pressure. While largely superseded by compact, fast-responding gas-charged accumulators in modern hydraulic system design, weight loaded accumulators remain relevant in niche applications requiring perfectly flat pressure output over long discharge strokes and temperature-independent pressure stability, at the cost of substantial size, weight, and slower dynamic response.

**Related Topics**

- Gas-charged (bladder, piston, diaphragm) accumulator types
- Accumulator assisted circuits
- Spring-loaded accumulator construction
- Gas law behavior in pressure vessel sizing
- Historical hydraulic power distribution networks
- Pressure vessel safety codes and accumulator certification requirements