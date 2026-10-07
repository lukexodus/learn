## Thermal Effects on Actuator Performance


### Overview

Actuator performance is not thermally invariant: winding resistance, magnet strength, lubricant viscosity, and material properties all change with temperature, and heat generated during operation accumulates according to the actuator's thermal mass and dissipation pathways. Where torque/force saturation modeling treats actuator limits as fixed values, thermal modeling recognizes that those limits — and the actuator's underlying electrical and mechanical parameters — are themselves temperature-dependent and time-varying under sustained load. This is a frequently underweighted dimension of digital twin fidelity, since short-duration simulations can appear accurate while missing degradation that only manifests over sustained operation.

---

### Sources of Heat Generation in Electric Actuators

#### Resistive (Copper) Losses

The dominant heat source in most electric motors under normal operating conditions is $I^2R$ resistive dissipation in the windings:

$$P_{\text{copper}} = I^2 R(T)$$

Critically, $R$ itself increases with winding temperature (for copper, roughly linearly over typical operating ranges):

$$R(T) = R_0 \left[1 + \alpha_{Cu}(T - T_0)\right]$$

where $\alpha_{Cu} \approx 0.00393\ /^\circ\text{C}$ for copper and $R_0$ is resistance at reference temperature $T_0$ (commonly 20°C or 25°C on datasheets). This creates a **positive feedback loop**: higher temperature increases resistance, which increases resistive losses at a given current, which further raises temperature — a dynamic entirely absent from a fixed-resistance motor model, and one that can matter significantly during sustained high-current operation.

#### Core (Iron) Losses

Additional losses occur in the motor's magnetic core from hysteresis and eddy currents, generally increasing with electrical frequency (and thus motor speed) rather than current:

$$P_{\text{core}} \approx k_h f B^n + k_e f^2 B^2$$

where $f$ is electrical frequency, $B$ is peak flux density, and $k_h, k_e, n$ are empirical material-dependent coefficients. Core losses are typically smaller than copper losses in the low-to-moderate speed ranges common in robotic joints but become proportionally more significant at high motor speeds. [Unverified: relative magnitude of core vs. copper losses is motor-design-specific and depends on winding topology, magnetic material choice, and operating speed range.]

#### Mechanical and Friction Losses

Bearing friction, brush friction (in brushed motors), and windage losses also generate heat, generally smaller contributors than copper losses for typical robotic actuators but potentially significant at high speeds or under heavy mechanical preload.

---

### Thermal Network Modeling

The standard approach to simulating actuator temperature dynamics represents heat flow using an electrical-circuit analogy — a **thermal network** (or "thermal RC model"), where temperature plays the role of voltage, heat flow plays the role of current, thermal resistance impedes heat flow, and thermal capacitance represents heat-storing mass.

#### Single-Node (Lumped) Thermal Model

The simplest useful model lumps the entire motor into a single thermal mass exchanging heat with ambient:

$$C_{th}\frac{dT}{dt} = P_{\text{loss}}(I, \omega, T) - \frac{T - T_{\text{ambient}}}{R_{th}}$$

where $C_{th}$ is thermal capacitance (heat capacity of the motor's active mass), $R_{th}$ is thermal resistance to ambient (dependent on cooling method — natural convection, forced air, liquid cooling), and $P_{\text{loss}}$ is total generated heat (dominated by copper losses as above). This first-order model captures the basic exponential approach to a steady-state temperature under constant load, characterized by the thermal time constant $\tau_{th} = R_{th} C_{th}$ — often on the order of minutes for small-to-medium robotic actuators, in contrast to electrical time constants on the order of milliseconds, justifying why thermal and electrical dynamics are almost always simulated on very different, decoupled timescales. [Unverified: specific thermal time constant values are highly actuator-size and cooling-method dependent.]

#### Multi-Node Thermal Model

A more detailed representation splits the motor into multiple thermally distinct nodes — typically windings, stator/core, and housing — connected by thermal resistances representing heat conduction paths between them:

$$C_{winding}\dot{T}_{winding} = P_{\text{copper}} - \frac{T_{winding} - T_{core}}{R_{th,1}}$$



$$C_{core}\dot{T}_{core} = P_{\text{core}} + \frac{T_{winding} - T_{core}}{R_{th,1}} - \frac{T_{core} - T_{housing}}{R_{th,2}}$$



$$C_{housing}\dot{T}_{housing} = \frac{T_{core} - T_{housing}}{R_{th,2}} - \frac{T_{housing} - T_{ambient}}{R_{th,3}}$$

This multi-node structure is important because the winding temperature — the value that actually determines insulation life and the resistive-loss feedback effect — can differ substantially and respond much faster than the externally measurable housing temperature, meaning a single-node model calibrated only against housing temperature measurements can significantly underestimate peak winding temperature during transient high-load events.

```mermaid
flowchart TD
    A[Current I and speed omega] --> B[Compute copper losses: I squared R of T]
    A --> C[Compute core losses: function of speed and flux]
    B --> D[Winding thermal node]
    C --> E[Core thermal node]
    D -- conduction --> E
    E -- conduction --> F[Housing thermal node]
    F -- convection --> G[Ambient]
    D --> H[Update R of T for next timestep: positive feedback]
    H --> B
    D --> I{Winding temp exceeds limit?}
    I -- Yes --> J[Trigger thermal derate or fault]
    I -- No --> A
```

---

### Thermal Derating and Protection

Real motor controllers implement **thermal derating** — reducing available torque/current as estimated or measured temperature approaches a limit — to prevent insulation damage or magnet demagnetization (permanent magnets can suffer irreversible demagnetization above a chemistry- and grade-specific temperature threshold, a failure mode distinct from and more severe than simple performance degradation).

A common simulated derating strategy:

$$I_{\max}(T) =
\begin{cases}
I_{\text{rated}} & T \leq T_{\text{derate start}} \\
I_{\text{rated}}\left(1 - \frac{T - T_{\text{derate start}}}{T_{\text{limit}} - T_{\text{derate start}}}\right) & T_{\text{derate start}} < T < T_{\text{limit}} \\
0 \text{ (or minimal holding current)} & T \geq T_{\text{limit}}
\end{cases}$$

Simulating this derating behavior — rather than a fixed torque limit — is important for any digital twin validating sustained high-duty-cycle operation, since the actual achievable performance envelope shrinks dynamically as temperature rises, and a controller or planner unaware of this in simulation will produce trajectories that appear feasible but would trigger real-world thermal protection.

```python
def thermal_derate_current_limit(T, I_rated, T_derate_start, T_limit):
    """
    Linear thermal derating of maximum current between derate-start
    and hard limit temperatures.
    """
    if T <= T_derate_start:
        return I_rated
    elif T >= T_limit:
        return 0.0
    else:
        fraction = (T - T_derate_start) / (T_limit - T_derate_start)
        return I_rated * (1 - fraction)
```

---

### Thermal Effects on Other Actuator Types

#### Hydraulic Actuators

Temperature affects hydraulic fluid **viscosity**, which in turn affects flow characteristics through valves and orifices — colder fluid is more viscous, reducing achievable flow rate (and thus actuator bandwidth) for a given valve command, while excessively hot fluid can degrade lubrication properties and accelerate seal wear. Fluid temperature also affects the **effective bulk modulus** relevant to the pressure dynamics introduced in hydraulic actuator modeling, with warmer fluid (and any entrained air, which is itself temperature- and pressure-sensitive) generally reducing effective stiffness. [Unverified: quantitative sensitivity of bulk modulus and viscosity to temperature is fluid-formulation-specific and should be taken from the specific hydraulic fluid's datasheet.]

#### Pneumatic Actuators

Temperature enters pneumatic actuator dynamics directly through the ideal-gas-law-based thermodynamic model introduced in pneumatic actuator modeling, since pressure, volume, and temperature are directly coupled ($PV = mR_{gas}T$). Rapid compression or expansion of air within a pneumatic cylinder produces adiabatic-like temperature swings that, at high cycling rates, can measurably affect force output if not accounted for — a subtlety often simplified away by assuming isothermal (constant temperature) behavior in lower-fidelity models, an assumption whose validity depends on cycling frequency relative to the system's thermal time constant.

#### Mechanical/Transmission Effects

Elevated temperature reduces lubricant viscosity in gearboxes and bearings, generally reducing (to a point) viscous friction losses but potentially increasing wear rate; at very low temperatures, increased lubricant viscosity can significantly increase startup friction/breakaway torque — a cold-weather effect particularly relevant for outdoor field robots and one that a room-temperature-calibrated friction model (as introduced in electric motor actuator modeling) will not capture unless temperature-dependence is explicitly added.

---

### Coupling with Battery and Power System Models

Thermal effects in actuators interact directly with the power system: as motor resistance rises with temperature (positive feedback described above), a given commanded torque requires more current and thus draws more power from the battery — meaning thermal state affects not just available torque headroom but also energy consumption and, in demanding scenarios, can interact with the battery's own temperature-dependent internal resistance (introduced in battery and power system modeling) to compound voltage sag under sustained high-load, cold-weather operation. A fully coupled digital twin accounting for both actuator and battery thermal effects will predict measurably different sustained-performance and runtime behavior than one treating either subsystem as thermally ideal.

---

### Simulation Fidelity and Validation Practice

| Fidelity level | What's modeled | Typical use |
| --- | --- | --- |
| No thermal model | Fixed torque/current limits, temperature-independent parameters | Short-duration control-loop and kinematic validation |
| Single-node lumped thermal | Bulk temperature rise, basic derating | Duty-cycle and sustained-operation feasibility studies |
| Multi-node thermal | Winding vs. housing temperature distinction, faster transient accuracy | High-duty-cycle or safety-critical thermal validation |
| Coupled thermal-electrical-power | Full feedback between resistance, current, temperature, and battery state | High-fidelity digital twins for extended-duration or extreme-environment missions |

- **Parameter identification**: thermal resistance and capacitance values are generally obtained from manufacturer thermal datasheets (often specified as thermal time constants at specific mounting/cooling conditions) or from step-response temperature-rise testing on physical hardware; datasheet values typically assume a specific mounting and cooling configuration that may not match the actual robot's installation, making empirical validation advisable when thermal fidelity matters. [Unverified: exact datasheet test conditions and their applicability to a given installation should be checked against the specific manufacturer's documentation.]
- **Duty-cycle validation**: a standard use of thermal simulation is verifying that a planned or typical task duty cycle (sequence of high-torque and rest periods) keeps predicted winding temperature within safe limits over an extended mission, catching thermal-limit violations that a short-duration or steady-state-only simulation would miss entirely.
- **Sim-to-real thermal mismatch**: because thermal time constants are long relative to typical short validation runs, thermal modeling errors often go undetected until a robot is deployed for extended real-world operation, making deliberate long-duration, duty-cycle-realistic simulation runs a valuable (and sometimes skipped) validation step specifically for catching thermal-related sim-to-real gaps.

---

### Actuator Thermal Network Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" font-family="Helvetica, Arial, sans-serif">
<title>Multi-Node Thermal Network for an Electric Motor (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Motor Thermal Network: Winding to Ambient (svg_diagram)</text>

<circle cx="120" cy="150" r="45" fill="#fdecea" stroke="#c0392b" stroke-width="2.5" />
<text x="90" y="145" font-size="11" fill="#1a1a1a">Winding</text>
<text x="85" y="162" font-size="10" fill="#1a1a1a">T_winding</text>
<text x="70" y="205" font-size="9" fill="#c0392b">heat source: I²R(T)</text>

<line x1="165" y1="150" x2="245" y2="150" stroke="#2c3e50" stroke-width="2" />
<rect x="180" y="135" width="50" height="30" fill="#fdf2e9" stroke="#e67e22" stroke-width="2" />
<text x="188" y="155" font-size="9" fill="#1a1a1a">R_th1</text>

<circle cx="330" cy="150" r="40" fill="#fdf2e9" stroke="#e67e22" stroke-width="2.5" />
<text x="305" y="145" font-size="11" fill="#1a1a1a">Core</text>
<text x="300" y="162" font-size="10" fill="#1a1a1a">T_core</text>

<line x1="370" y1="150" x2="450" y2="150" stroke="#2c3e50" stroke-width="2" />
<rect x="385" y="135" width="50" height="30" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="393" y="155" font-size="9" fill="#1a1a1a">R_th2</text>

<circle cx="530" cy="150" r="40" fill="#eaf2f8" stroke="#2980b9" stroke-width="2.5" />
<text x="500" y="145" font-size="11" fill="#1a1a1a">Housing</text>
<text x="500" y="162" font-size="10" fill="#1a1a1a">T_housing</text>

<line x1="570" y1="150" x2="640" y2="150" stroke="#2c3e50" stroke-width="2" />
<rect x="580" y="135" width="50" height="30" fill="#d5f5e3" stroke="#27ae60" stroke-width="2" />
<text x="588" y="155" font-size="9" fill="#1a1a1a">R_th3</text>

<text x="645" y="155" font-size="11" fill="`#27ae60`">Ambient</text>


<path d="M 120 195 C 60 250, 60 90, 100 108" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#loopArrow)" />
<text x="15" y="260" font-size="9" fill="#c0392b">Positive feedback:</text>
<text x="15" y="273" font-size="9" fill="#c0392b">higher T raises R,</text>
<text x="15" y="286" font-size="9" fill="#c0392b">raising I²R losses</text>

<text x="30" y="330" font-size="10" fill="#777">Winding temperature (fastest, highest) often significantly exceeds externally measured housing temperature during transients.</text>

</svg>

---

**Related Topics**

- Torque and force limits and saturation effects (interaction with thermal derating)
- Battery and power system modeling (coupled thermal-electrical feedback)
- Duty-cycle analysis and sustained-operation feasibility validation
- Magnet demagnetization and insulation life as thermal failure modes
- Cooling system design: natural convection, forced air, liquid cooling for actuators
- Friction and lubricant viscosity temperature-dependence in transmissions
- Long-duration and extreme-environment digital twin validation practices