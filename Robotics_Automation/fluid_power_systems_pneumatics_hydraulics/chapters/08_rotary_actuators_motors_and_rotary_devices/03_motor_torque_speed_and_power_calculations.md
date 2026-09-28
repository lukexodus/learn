## Motor Torque, Speed, and Power Calculations


### Overview

Fluid power motor sizing and performance evaluation depend on a consistent set of relationships linking displacement, pressure, flow, torque, speed, and power. These relationships apply to both hydraulic and pneumatic rotary motors, though pneumatic calculations require additional consideration of air compressibility. Understanding these formulas allows engineers to select appropriately sized motors, predict system behavior, and diagnose performance shortfalls.

---

### Core Variables and Units

**Key Points**

- **Displacement ($V_d$)**: volume of fluid required per revolution, typically in cm³/rev (metric) or in³/rev (imperial); a fixed geometric property of the motor (or adjustable in variable-displacement designs).
- **Flow rate ($Q$)**: volume of fluid delivered per unit time, typically L/min or gpm (hydraulic), or often expressed as free air delivery in L/min or cfm (pneumatic, accounting for compression).
- **Pressure ($P$)**: pressure differential across the motor (inlet minus outlet/case pressure), in bar, kPa, MPa, or psi.
- **Torque ($T$)**: rotational force, in N·m or lb·ft (or lb·in for smaller motors).
- **Speed ($n$ or $\omega$)**: rotational speed, typically expressed in RPM (revolutions per minute) for practical work, or angular velocity $\omega$ in rad/s for power calculations.
- **Power ($P_{out}$)**: rate of energy conversion, in kW or hp.

---

### Speed Calculation

Motor rotational speed is determined by the flow rate supplied divided by the motor's displacement per revolution:

$$n = \frac{Q}{V_d}$$

Where $n$ is speed (rev/unit time, consistent with the time unit of $Q$), $Q$ is flow rate, and $V_d$ is displacement per revolution.

**Metric practical form** (Q in L/min, $V_d$ in cm³/rev, n in RPM):

$$n = \frac{Q \times 1000}{V_d}$$

**Key Points**

- This is the **theoretical** speed; actual speed is lower due to volumetric efficiency losses (internal leakage), so actual speed $n_{actual} = n_{theoretical} \times \eta_v$, where $\eta_v$ is volumetric efficiency (expressed as a decimal).
- Volumetric efficiency typically decreases somewhat as pressure increases (more leakage past clearances) and can also be affected by fluid viscosity and temperature.
- For variable-displacement motors, speed can be changed at constant flow by adjusting $V_d$, a key advantage over fixed-displacement types.

**Example**

A hydraulic motor with 80 cm³/rev displacement receives 40 L/min of flow. Theoretical speed:

$$n = \frac{40 \times 1000}{80} = 500 \text{ RPM}$$

If the motor's volumetric efficiency is 92%, actual speed:

$$n_{actual} = 500 \times 0.92 = 460 \text{ RPM}$$



---

### Torque Calculation

Motor torque is determined by pressure differential and displacement:

$$T = \frac{P \times V_d}{2\pi}$$

**Practical metric form** (P in bar, $V_d$ in cm³/rev, T in N·m), using the conversion factor that consolidates unit scaling:

$$T = \frac{P \times V_d}{62.8}$$

**Key Points**

- This is **theoretical torque**; actual output torque is reduced by mechanical efficiency (internal friction), so $T_{actual} = T_{theoretical} \times \eta_m$, where $\eta_m$ is mechanical efficiency.
- Mechanical efficiency accounts for friction in bearings, seals, and sliding/rotating internal components (vanes, pistons, gear teeth).
- Torque is proportional to pressure differential, not absolute pressure — case drain or outlet backpressure must be subtracted from inlet pressure for an accurate torque calculation.
- Starting (breakaway) torque is typically lower than running torque for some motor types due to static friction and the specific position of internal components (e.g., a piston motor stopped at a position with minimal torque arm), an important consideration for applications requiring reliable starts under load.

**Example**

Using the same 80 cm³/rev motor at a pressure differential of 150 bar:

$$T = \frac{150 \times 80}{62.8} \approx 191 \text{ N·m}$$

If mechanical efficiency is 90%:

$$T_{actual} = 191 \times 0.90 \approx 172 \text{ N·m}$$



---

### Power Calculation

Output mechanical power is the product of torque and angular velocity:

$$P_{out} = T \times \omega$$

where $\omega = \dfrac{2\pi \times n}{60}$ (n in RPM, converting to rad/s).

**Practical metric form** (T in N·m, n in RPM, P in kW):

$$P_{out} = \frac{T \times n}{9550}$$

**Practical imperial form** (T in lb·ft, n in RPM, P in hp):

$$P_{out} = \frac{T \times n}{5252}$$

**Key Points**

- This calculates **mechanical output power**; hydraulic input power (fluid power supplied) is calculated separately as $P_{in} = P \times Q$ (with appropriate unit conversion), and overall efficiency $\eta_{overall} = P_{out}/P_{in} = \eta_v \times \eta_m$.
- For pneumatic systems, power calculations following this same torque-speed relationship apply to mechanical output, but input power calculations are more complex due to air compressibility and are often expressed via compressor power consumption rather than a simple $P \times Q$ relationship.

**Example**

Continuing the 172 N·m actual torque at 460 RPM actual speed:

$$P_{out} = \frac{172 \times 460}{9550} \approx 8.3 \text{ kW}$$



---

### Overall Efficiency Relationship

$$\eta_{overall} = \eta_v \times \eta_m$$

**Key Points**

- Overall efficiency represents the ratio of hydraulic input power to mechanical output power.
- Typical overall efficiencies vary substantially by motor type: gear motors generally [Inference] 70–85%, vane motors [Inference] 75–88%, and axial piston motors [Inference] 85–95%, though exact figures depend heavily on specific manufacturer design, operating pressure, speed, and fluid conditions, and should be confirmed against manufacturer performance curves rather than assumed from type alone.
- Manufacturer datasheets typically present efficiency as pressure- and speed-dependent curves rather than single fixed values, since both volumetric and mechanical efficiency vary across the operating envelope.

---

### Worked Example: Complete Motor Sizing

**Problem**: Size a hydraulic motor to drive a conveyor requiring 300 N·m of continuous torque at 200 RPM, with an available supply pressure of 180 bar and assumed overall efficiency of 88% (volumetric 93%, mechanical 94.6%, approximately combining to 88%).

**Step 1 — Required theoretical torque** (accounting for mechanical efficiency):

$$T_{theoretical} = \frac{T_{actual}}{\eta_m} = \frac{300}{0.946} \approx 317 \text{ N·m}$$

**Step 2 — Required displacement**:

$$V_d = \frac{T_{theoretical} \times 62.8}{P} = \frac{317 \times 62.8}{180} \approx 110.6 \text{ cm}^3/\text{rev}$$

**Step 3 — Required theoretical flow** (accounting for volumetric efficiency):

$$Q_{theoretical} = \frac{n \times V_d}{1000} = \frac{200 \times 110.6}{1000} \approx 22.1 \text{ L/min}$$



$$Q_{actual\,required} = \frac{Q_{theoretical}}{\eta_v} = \frac{22.1}{0.93} \approx 23.8 \text{ L/min}$$

**Result**: A motor of approximately 110 cm³/rev displacement, supplied with roughly 24 L/min at 180 bar, would meet the torque and speed requirement, assuming the stated efficiencies hold at this operating point. [Inference] Actual selection should be verified against a specific manufacturer's performance curves at the target pressure and speed, since efficiency assumptions are operating-point dependent.

```mermaid
flowchart TD
    Req[Required Torque and Speed] --> T1[Calculate Theoretical Torque via Mechanical Efficiency]
    T1 --> Vd[Calculate Required Displacement from Pressure]
    Vd --> Q1[Calculate Theoretical Flow from Speed and Displacement]
    Q1 --> Q2[Adjust for Volumetric Efficiency to Get Actual Required Flow]
    Q2 --> Select[Select Motor and Pump/Compressor Meeting Requirements]
```

---

### Common Calculation Pitfalls

**Key Points**

- Using absolute inlet pressure instead of differential pressure (inlet minus outlet/case pressure) overstates torque.
- Neglecting to distinguish theoretical vs. actual (efficiency-adjusted) values in either direction — designers must be clear whether a calculation is solving for the motor's theoretical capability or the actual delivered performance.
- Mixing unit systems (e.g., combining bar and psi, or L/min and gpm) without proper conversion factors.
- Assuming constant efficiency across all operating points; efficiency curves are typically non-linear, especially near minimum and maximum rated speed/pressure.
- For pneumatic systems, using hydraulic-style $P \times Q$ input power calculations without accounting for air compressibility, which leads to significant error; pneumatic input power is more accurately assessed via compressor shaft power and system pressure drop analysis.

---

**Related Topics**

- Hydraulic pump sizing and matching pump output to motor requirements
- Volumetric and mechanical efficiency curves and manufacturer datasheet interpretation
- Hydrostatic transmission design (variable pump/motor combinations)
- Pneumatic compressor power consumption and air consumption calculations
- Gear reducer selection for matching motor speed/torque to load requirements
- Fluid viscosity effects on volumetric efficiency