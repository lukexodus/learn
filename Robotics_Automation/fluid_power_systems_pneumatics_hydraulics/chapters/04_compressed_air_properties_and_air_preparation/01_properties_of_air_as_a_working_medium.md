## Properties of Air as a Working Medium


### Overview

Compressed air functions as the energy transmission medium in pneumatic systems, converting electrical or mechanical energy (via a compressor) into stored potential energy in the form of pressurized gas, which is then converted back into mechanical work at the actuator. Unlike hydraulic fluid, air is compressible, freely available, non-flammable in normal use, and does not require a return line, but these same properties introduce unique behaviors that govern system design.

### Composition of Atmospheric Air

Standard dry atmospheric air, the source for compressed air systems, is composed approximately of:

| Component | Approximate Volume % |
| --- | --- |
| Nitrogen (N₂) | 78.09% |
| Oxygen (O₂) | 20.95% |
| Argon (Ar) | 0.93% |
| Carbon Dioxide (CO₂) | 0.04% |
| Water vapor | Variable (0-4%, humidity dependent) |
| Trace gases | <0.01% |

Ambient air also carries particulate contaminants (dust, pollen) and, near industrial or urban sites, oil vapor and chemical pollutants — all of which must be addressed by air preparation equipment (filters, dryers) prior to use in a pneumatic circuit.

### Fundamental Physical Properties

#### Compressibility

Air's defining working characteristic is that its volume changes significantly with pressure, unlike the near-incompressible behavior of hydraulic fluid. This compressibility:

- Allows compressed air to be stored as an energy reservoir (receiver tanks).
- Introduces "springiness" in actuators, causing less precise position control under variable load compared to hydraulics.
- Requires the system to do work compressing the gas itself, not just moving it, which is a primary source of energy inefficiency in pneumatic systems.

#### Ideal Gas Law

Air behavior under typical industrial pressure and temperature ranges is well approximated by the ideal gas law:

$$PV = nRT$$

Where $P$ is absolute pressure, $V$ is volume, $n$ is the number of moles, $R$ is the universal gas constant, and $T$ is absolute temperature. For a fixed mass of gas undergoing a state change, the combined gas law is more commonly applied in pneumatic calculations:

$$\frac{P_1 V_1}{T_1} = \frac{P_2 V_2}{T_2}$$

This relationship explains why compressing air raises its temperature (compression heating) and why expanding air (e.g., through an orifice or during rapid cylinder extension) causes cooling.

**Key Points**

- Absolute pressure and temperature (not gauge pressure or Celsius/Fahrenheit) must be used in gas law calculations.
- Compression is generally treated as adiabatic (no heat exchange) or polytropic in real compressor analysis, rather than purely isothermal, since real compression happens too quickly for full heat dissipation.

#### Density

Air density at standard reference conditions (commonly defined as 20°C, 1 atm, 65% relative humidity per ISO 8778, though other standards like 0°C/1 atm "normal" conditions also exist) is approximately $1.2 \text{ kg/m}^3$. Density increases proportionally with absolute pressure and decreases with rising temperature, per the ideal gas relationship above. Because delivered flow (free air delivery, FAD) is referenced to these standard conditions, compressor and system sizing calculations must consistently apply the same reference standard to avoid errors.

#### Viscosity

Air has a very low dynamic viscosity (approximately $1.8 \times 10^{-5} \text{ Pa·s}$ at 20°C), several orders of magnitude lower than hydraulic oils. This means:

- Air offers minimal lubrication to moving components (cylinders, valves), necessitating either pre-lubricated seals or supplementary lubrication (oil mist lubricators) in non-lubricated-component designs.
- Flow resistance in pneumatic lines is dominated more by turbulence and fitting geometry than by viscous drag, unlike hydraulic circuits.

### Thermodynamic Behavior in System Operation

#### Compression Heating

During compression, work is converted partly into heat, raising discharge air temperature significantly (single-stage reciprocating compressors can produce discharge temperatures of 150-200°C at typical industrial pressure ratios). This necessitates aftercooling before air preparation and distribution.

#### Expansion Cooling

Rapid pressure drop, such as across a pressure regulator, quick-exhaust valve, or during a cylinder's exhaust stroke, causes adiabatic cooling. In humid air, this can trigger condensation or even icing at the point of expansion, which is a key reason air preparation (drying) is critical upstream of components experiencing large pressure drops.

#### Humidity and Dew Point

Atmospheric air always contains water vapor, quantified by:

- **Relative humidity (RH)**: ratio of actual water vapor present to the maximum the air can hold at that temperature, expressed as a percentage.
- **Dew point**: the temperature at which air becomes saturated and water begins condensing out.

Because compression concentrates the water vapor originally present in a larger volume of atmospheric air into a smaller volume, the pressure dew point after compression is always higher than the atmospheric dew point at intake, meaning condensation risk increases substantially post-compression. This is the fundamental justification for refrigerant or desiccant dryers in compressed air treatment.

**Example**

Air is drawn in at 20°C, 1 atm, with 60% relative humidity, then compressed to 7 bar gauge (approximately 8 bar absolute). Applying the combined gas law to track the volume reduction:

$$\frac{V_2}{V_1} = \frac{P_1}{P_2} = \frac{1}{8} \approx 0.125$$

The intake air volume is reduced to roughly 12.5% of its original volume, but the mass of water vapor present remains the same, now concentrated eightfold. This pushes the air well past saturation at the compressed condition, producing significant condensate that must be removed by the receiver tank, aftercooler, and dryer before reaching downstream components. [Inference — exact condensate volume depends on real intake humidity, actual compression efficiency, and aftercooler performance, and should be calculated using psychrometric data for precise system sizing.]

### Air as a Working Medium: Comparative Behavior

```mermaid
flowchart LR
    A[Atmospheric Air Intake] --> B[Compression: Volume Down, Temp Up, Pressure Up]
    B --> C[Aftercooling: Temp Down, Condensate Forms]
    C --> D[Receiver Tank: Pressure Stabilization, Further Condensate Drop-out]
    D --> E[Air Preparation: Filtration, Drying, Regulation]
    E --> F[Distribution to Pneumatic Actuators]
    F --> G[Expansion at Actuator/Exhaust: Temp Drops Further]
```

### Practical Implications for System Design

- **Non-flammability**: Air itself does not burn, making pneumatic systems inherently safer than hydraulic systems in fire-risk environments, though compressed air can still support combustion of other materials and pressurized air itself is an energy hazard.
- **Energy inefficiency**: Because of compressibility and the thermodynamic losses in compression/expansion cycles, pneumatic systems are typically less energy-efficient (often cited around 10-30% overall efficiency from electrical input to useful work output) compared to hydraulic or electric actuation. [Inference — actual system efficiency varies widely with compressor type, leak rate, and load profile.]
- **No return line required**: Exhaust air is vented directly to atmosphere (often through a muffler/silencer), simplifying piping compared to hydraulic return circuits, but this also means energy in the compressed air is not recovered.
- **Elasticity under load**: The compressibility that makes air a poor choice for precise, high-force positioning also makes pneumatic actuators naturally compliant/shock-absorbing, which is advantageous in applications like gripping or soft-contact handling.

**Key Points**

- Air behaves as a compressible ideal gas across typical industrial operating ranges, governed by $PV = nRT$ and the combined gas law.
- Compression heating and expansion cooling are unavoidable consequences of pressure change and directly drive the need for aftercoolers, dryers, and condensate management.
- Low viscosity means air provides negligible inherent lubrication, a key design consideration distinguishing pneumatic from hydraulic component selection.

### Related Topics

- Psychrometrics and dew point calculation for compressed air systems
- Compressor types and staging (reciprocating, rotary screw, centrifugal)
- Air preparation: filtration, refrigerant and desiccant drying, FRL units
- Free air delivery (FAD) and standard reference conditions (ISO 8778, ISO 1217)
- Pneumatic actuator sizing and force calculations under compressible flow
- Energy efficiency and leak detection in compressed air systems