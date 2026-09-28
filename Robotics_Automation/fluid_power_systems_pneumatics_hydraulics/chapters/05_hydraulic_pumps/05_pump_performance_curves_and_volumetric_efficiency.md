## Pump Performance Curves and Volumetric Efficiency

### Overview

Pump performance curves and efficiency metrics quantify how a hydraulic pump's actual output flow, power consumption, and overall performance deviate from its theoretical ideal as operating pressure and speed change. Understanding these relationships is essential for correctly sizing a pump for an application, diagnosing performance problems, comparing competing pump designs, and calculating the actual energy cost of hydraulic power generation.

### Theoretical vs. Actual Flow

#### Theoretical Displacement Flow

Every positive displacement pump has a theoretical flow output determined purely by its geometric displacement and shaft speed:

$$Q_{theoretical} = D \times N$$

Where $D$ is displacement per revolution (commonly expressed in $\text{cm}^3/\text{rev}$ or $\text{in}^3/\text{rev}$) and $N$ is shaft speed (rpm). This represents the flow the pump would deliver if it had perfect sealing and zero internal leakage.

#### Actual Flow and Volumetric Efficiency

In practice, a portion of the fluid displaced internally leaks back from the high-pressure discharge side to the low-pressure suction side through the pump's internal clearances (between gear teeth and housing, vane tips and cam ring, or piston and cylinder bore), a phenomenon called **slip**. This internal leakage increases with discharge pressure (since higher pressure differential drives more leakage across the same clearance) and with decreasing fluid viscosity (thinner fluid leaks more readily through a given clearance). Actual delivered flow is therefore always somewhat less than theoretical flow:

$$Q_{actual} = Q_{theoretical} \times \eta_v$$

Where $\eta_v$ is volumetric efficiency, expressed as a percentage or decimal fraction less than 1 (100%).

$$\eta_v = \frac{Q_{actual}}{Q_{theoretical}} \times 100\%$$

**Key Points**

- Volumetric efficiency is always less than 100% in a real pump due to unavoidable internal leakage (slip) across mechanical clearances.
- Volumetric efficiency decreases as operating pressure increases, since higher pressure differential drives more internal leakage across the same physical clearance.
- Volumetric efficiency also decreases as fluid viscosity decreases (e.g., at high operating temperature), since thinner fluid passes more readily through internal clearances.

### Mechanical (Torque) Efficiency

#### Theoretical vs. Actual Torque Requirement

The theoretical torque required to drive a pump at a given pressure, assuming no internal friction losses, is:

$$T_{theoretical} = \frac{D \times P}{2\pi}$$

Where $D$ is displacement per revolution and $P$ is discharge pressure. In practice, actual input torque required is higher than this theoretical value due to friction losses in bearings, seals, and sliding contact surfaces (gear mesh, vane-to-cam-ring contact, piston-to-bore friction). Mechanical efficiency captures this relationship:

$$\eta_m = \frac{T_{theoretical}}{T_{actual}} \times 100\%$$

Mechanical efficiency is always less than 100%, and — unlike volumetric efficiency — mechanical friction losses tend to increase somewhat with pressure due to greater contact forces at sealing surfaces, but the dominant relationship is that mechanical efficiency is relatively stable across a moderate pressure range for a well-designed pump, with more significant degradation appearing at very low pressure (where friction losses represent a larger proportion of the smaller total torque) and at very high pressure (where component loading increases friction).

### Overall Efficiency

Overall pump efficiency combines both volumetric and mechanical losses, representing the ratio of actual hydraulic power output to actual mechanical power input:

$$\eta_{overall} = \eta_v \times \eta_m$$

This can also be expressed directly as the ratio of hydraulic output power to shaft input power:

$$\eta_{overall} = \frac{P_{hydraulic \, output}}{P_{shaft \, input}} = \frac{Q_{actual} \times P}{T_{actual} \times \omega}$$

Where $\omega$ is angular shaft speed (in consistent units).

**Key Points**

- Overall efficiency is the product of volumetric and mechanical efficiency, not their sum or average.
- Typical overall efficiency ranges (illustrative, varying significantly by pump type, size, and operating condition): gear pumps often in the 80-90% range, vane pumps often in the 80-90% range, and well-designed piston pumps often in the 90-95%+ range at optimal operating conditions. [Inference — these figures represent general industry patterns rather than guaranteed values for any specific pump; actual efficiency for a given model at specific operating conditions should be obtained from manufacturer performance curves.]

### Pump Performance Curves

Manufacturers publish performance curves that plot key output and efficiency parameters against operating pressure (and sometimes speed), providing the essential data for correctly sizing a pump to an application's requirements.

```mermaid
flowchart TD
    A[Pump Performance Curve Data] --> B[Flow vs. Pressure]
    A --> C[Volumetric Efficiency vs. Pressure]
    A --> D[Overall Efficiency vs. Pressure]
    A --> E[Input Power vs. Pressure]
    A --> F[Input Torque vs. Pressure]
    B --> G[Flow Decreases Gradually as Pressure Rises Due to Increasing Slip]
    C --> H[Volumetric Efficiency Decreases as Pressure Rises]
    D --> I[Overall Efficiency Typically Peaks at a Moderate Pressure, Declining at Extremes]
    E --> J[Input Power Rises with Pressure Despite Falling Flow, Since Pressure Increase Dominates]
```

#### Reading a Typical Flow-vs-Pressure Curve

At zero (or very low) discharge pressure, actual flow closely approaches theoretical flow, since minimal pressure differential exists to drive internal leakage. As discharge pressure increases toward the pump's rated maximum, actual flow output gradually declines due to increasing slip, producing a curve that slopes downward from near-theoretical flow at low pressure toward a somewhat reduced flow at rated maximum pressure. The steepness of this decline is a direct visual indicator of the pump's volumetric efficiency characteristic — a flatter curve indicates better sealing/lower slip across the pressure range, while a steeply declining curve indicates a pump more prone to internal leakage at higher pressure.

**Example**

A variable displacement piston pump is rated for a theoretical flow of 100 L/min at 1500 rpm and full stroke. Its manufacturer performance curve shows actual delivered flow of 98 L/min at 50 bar, declining to 93 L/min at 250 bar (the pump's rated maximum pressure). Volumetric efficiency at these two points:

$$\eta_v(50 \text{ bar}) = \frac{98}{100} \times 100\% = 98\%$$



$$\eta_v(250 \text{ bar}) = \frac{93}{100} \times 100\% = 93\%$$

This illustrates the characteristic pattern of volumetric efficiency declining as operating pressure rises, and demonstrates why a system designer sizing a pump to deliver a specific required actuator flow at the system's actual operating pressure must reference the pump's performance curve at that pressure, not simply its nameplate theoretical displacement, to avoid undersizing the pump relative to actual application flow requirements.

### Factors Influencing Volumetric Efficiency

- **Operating pressure**: Higher pressure increases the pressure differential driving internal leakage, reducing volumetric efficiency.
- **Fluid viscosity**: Lower viscosity (from high operating temperature or an incorrectly selected fluid viscosity grade) allows fluid to pass more readily through internal clearances, reducing volumetric efficiency; conversely, excessively high viscosity (e.g., cold startup) can impair suction-side filling and introduce a different form of flow shortfall unrelated to internal leakage.
- **Internal wear**: As a pump ages, internal clearances (gear tooth/housing, vane tip/cam ring, piston/bore) increase due to normal wear or contamination-driven abrasion, progressively reducing volumetric efficiency over the pump's service life — this is the underlying mechanism behind the gradually declining actuator speed symptom commonly used as a diagnostic indicator of pump wear.
- **Manufacturing tolerance and pump type**: Piston pumps generally achieve the tightest tolerances and highest volumetric efficiency; gear pumps generally exhibit comparatively lower volumetric efficiency due to less precise sealing mechanisms, as covered under gear pump and vane pump construction.
- **Shaft speed**: At very low shaft speeds, the proportion of flow lost to a relatively constant leakage rate becomes larger relative to the (now smaller) theoretical flow, so volumetric efficiency can decline somewhat at very low speeds in addition to its pressure dependence.

**Key Points**

- Volumetric efficiency is not a single fixed number for a given pump — it varies with operating pressure, fluid viscosity/temperature, and the pump's wear condition, and should always be referenced against the manufacturer's performance curve at the actual intended operating condition.
- Tracking volumetric efficiency over time (via periodic flow testing or inferred from declining actuator performance) is a standard predictive maintenance indicator of internal pump wear.
- Selecting fluid viscosity within the pump manufacturer's specified range is important not only for lubrication adequacy but directly for maintaining rated volumetric efficiency.

### Using Performance Curves for Pump Sizing

```mermaid
flowchart LR
    A[Determine Required Actuator Flow at System Operating Pressure] --> B[Consult Manufacturer Performance Curve]
    B --> C[Read Actual Flow at That Pressure, Not Theoretical Displacement]
    C --> D{Actual Flow Meets Requirement?}
    D -->|Yes| E[Pump Selection Adequate]
    D -->|No| F[Select Larger Displacement Pump or Reconsider System Pressure]
```

**Key Points**

- Correct pump sizing requires reading actual (not theoretical) flow from the manufacturer's performance curve at the system's actual intended operating pressure, since theoretical displacement alone overstates real-world delivered flow.
- A margin should typically be built into sizing calculations to account for volumetric efficiency degradation over the pump's service life, ensuring the system continues to meet performance requirements as the pump gradually wears, rather than only meeting requirements when the pump is brand new. [Inference — the specific margin applied is an engineering judgment call dependent on application criticality and expected maintenance intervals, not a fixed universal value.]

### Related Topics

- Fixed versus variable displacement pumps
- Gear pumps, external and internal
- Vane pumps
- Piston pumps, axial and radial
- Fluid sampling, testing, and condition monitoring
- Pump cavitation causes and prevention