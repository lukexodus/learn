## Performance Testing and Verification


### Overview

Performance testing and verification is the commissioning phase that confirms a fluid power system meets its specified functional and performance requirements under actual operating conditions, following successful startup and basic function testing. Where startup checklists verify that a system operates correctly and safely, performance testing verifies that it operates to the quantitative targets defined in the design specification — cycle time, force/torque output, positioning accuracy, efficiency, and thermal stability under sustained duty.

### Distinction from Startup Commissioning

**Key Points**

- Startup commissioning confirms the system functions correctly and safely at a basic level (correct motion direction, no leaks, air-free operation).
- Performance testing confirms the system meets its quantitative design specification under realistic or full production loading and duty cycle conditions, which may not be fully exercised during initial low-speed, low-load startup checks.
- Performance testing typically occurs after startup commissioning is complete and the system has demonstrated stable, safe basic operation.

### Key Performance Parameters Verified

**Key Points**

- **Cycle time**: Total time for a complete actuator or machine cycle, compared against the design target; measured under production-representative load and speed settings rather than reduced-speed startup conditions.
- **Force or torque output**: Actual force delivered by a cylinder or torque delivered by a hydraulic motor at rated pressure, verified against the calculated theoretical value and the application's functional requirement.
- **Positioning accuracy and repeatability**: For systems requiring precise actuator positioning (servo or proportional-valve-controlled systems), verification that repeated cycles achieve the specified positional tolerance.
- **Flow rate delivery**: Confirmation that the pump delivers its rated flow at the system's operating pressure, accounting for expected volumetric efficiency losses.
- **Pressure drop across the system**: Verification that pressure drop through piping, valves, and filters falls within design assumptions, since excessive unexpected pressure drop reduces available force/speed at the actuator and indicates a sizing or installation issue.
- **Thermal stability**: Confirmation that the system reaches and maintains a stable operating temperature within acceptable limits during sustained duty-cycle operation, rather than continuing to rise without bound.
- **Noise level**: Sound level measurement compared against design or regulatory targets, since elevated noise often indicates cavitation, aeration, or excessive fluid velocity issues not otherwise apparent.

### Force and Torque Verification

For a hydraulic cylinder, theoretical force output at a given pressure is calculated and compared against measured performance:

$$F_{extend} = P \times A_{cap}$$



$$F_{retract} = P \times A_{annulus}$$

where $P$ is system pressure, $A_{cap}$ is the full bore area, and $A_{annulus}$ is the bore area minus rod cross-sectional area. Measured force (via load cell, or inferred from process performance such as press tonnage achieved) should align with theoretical calculation minus expected friction and seal drag losses, typically within a few percent for a well-installed system with correctly sized components.

For a hydraulic motor, theoretical torque output is:

$$T = \frac{P \times D_m}{2\pi \times \eta_{mech}}$$

where $D_m$ is motor displacement per revolution and $\eta_{mech}$ is mechanical efficiency. Measured output torque (via dynamometer or driven-load calculation) below theoretical prediction by more than the expected efficiency margin indicates excessive internal leakage, mechanical drag, or an undersized/underperforming motor.

**Example**

A cylinder with 80mm bore operating at 180 bar system pressure has a theoretical extend force of:

$$A_{cap} = \pi \times (0.040\text{ m})^2 = 0.005027\text{ m}^2$$



$$F_{extend} = 180 \times 10^5\text{ Pa} \times 0.005027\text{ m}^2 \approx 9{,}049\text{ N} \approx 9.05\text{ kN}$$

If field-measured force output (via load cell or achieved process result) comes in significantly below this value — for example under 8 kN — after accounting for reasonable seal friction losses (typically a few percent of theoretical force), this signals either a pressure delivery problem, incorrect bore size installed, or excessive internal cylinder bypass leakage requiring investigation before the system is released to full production.

### Cycle Time Verification

**Key Points**

- Cycle time is measured under representative production load and at the actual production speed setting, not at the reduced speed commonly used for initial startup safety.
- If measured cycle time exceeds the design target, common root causes include: undersized piping or valves causing excessive pressure drop and reduced achievable flow/speed, incorrect flow control valve setting, insufficient pump flow delivery, or unaccounted-for friction/drag in the mechanical load path.
- Cycle time measurements should be repeated across multiple cycles to confirm consistency, since a single-cycle measurement does not reveal cycle-to-cycle variation that may indicate an intermittent issue (e.g., marginal air entrainment or a sticking valve).

### Thermal Performance Verification

**Key Points**

- The system is run through its full intended duty cycle for an extended period (sufficient to reach thermal steady state, often 1-4 hours depending on reservoir thermal mass and heat load) while monitoring reservoir and return-line temperature.
- Measured steady-state temperature is compared against the thermal balance calculation performed during design, and against the maximum safe operating temperature for the specified hydraulic fluid.
- If steady-state temperature exceeds design prediction or the fluid's safe operating range, this indicates either higher-than-designed heat generation (excessive relief valve dumping, unexpected throttling losses) or lower-than-designed heat dissipation capacity (undersized cooler, restricted airflow, fouled heat exchanger) requiring correction before sustained production use.

### Efficiency Verification

**Key Points**

- Overall system efficiency can be estimated by comparing input power (electrical power to the prime mover, measured via power meter) against useful output power delivered at the actuator (calculated from measured force/torque and speed).
- Efficiency significantly below design expectation, combined with elevated operating temperature, typically points to excessive throttling losses (an oversized fixed-displacement pump dumping excess flow across relief, for a load-sensing or variable-displacement circuit design intent) or elevated internal leakage in a worn or incorrectly assembled component.

### Instrumentation for Performance Testing

**Key Points**

- **Pressure gauges/transducers**: Placed at key circuit points (pump outlet, actuator ports, return line) to verify pressure drop distribution matches design assumptions.
- **Flow meters**: Verify actual delivered flow rate against pump rating and design flow requirement, particularly valuable for diagnosing volumetric efficiency shortfalls.
- **Temperature sensors**: Reservoir and return-line temperature monitoring for thermal performance verification.
- **Load cells or dynamometers**: Direct force or torque measurement for actuator performance verification, where the application justifies the additional test instrumentation investment.
- **Stopwatch/timing sensors or PLC cycle timers**: Cycle time measurement, often already available from the machine's own control system logging.
- **Sound level meters**: Noise verification against design or regulatory targets.

### Performance Testing Workflow

```mermaid
flowchart TD
    A[Confirm Startup Commissioning Complete] --> B[Install Test Instrumentation: Pressure, Flow, Temp, Load]
    B --> C[Run System at Production Load and Speed]
    C --> D[Measure Cycle Time Across Multiple Cycles]
    C --> E[Measure Force/Torque Output vs Theoretical]
    C --> F[Run Extended Duty Cycle for Thermal Steady State]
    D --> G[Compare All Results Against Design Specification]
    E --> G
    F --> G
    G --> H{All Parameters Within Acceptable Tolerance?}
    H -->|No| I[Root-Cause Deviation and Apply Correction]
    I --> C
    H -->|Yes| J[Document Verified Performance Baseline]
    J --> K[Release System for Full Production Operation]
```

### Documenting the Performance Baseline

**Key Points**

- Verified performance results (cycle time, force/torque, thermal steady-state temperature, efficiency, noise level) should be formally documented as the commissioned performance baseline, distinct from the design calculation that preceded installation.
- This baseline becomes the reference point for future condition monitoring — a measurable drift from this documented baseline during ongoing operation (e.g., cycle time gradually increasing, or steady-state temperature climbing over months) is often an early indicator of developing component wear or contamination-related degradation, detectable well before outright failure.

### Common Performance Testing Findings

**Key Points**

- Measured cycle time exceeding target due to underestimated pressure drop in the as-installed piping compared to design calculation assumptions.
- Force output below theoretical prediction due to a cylinder seal or valve internal leakage path not apparent during basic startup function testing at low pressure.
- Thermal steady-state temperature exceeding prediction due to more frequent relief valve dumping than anticipated from the actual production duty cycle, versus the duty cycle assumed during design.
- [Inference] Discrepancies between design prediction and measured performance are a normal and expected part of commissioning for complex systems, since design calculations necessarily rely on assumptions (friction factors, efficiency figures, duty cycle patterns) that real installed conditions do not always exactly match; performance testing exists specifically to identify and reconcile these gaps before full production reliance.

### Conclusion

Performance testing and verification closes the loop between design calculation and actual installed system behavior, confirming under realistic production conditions that cycle time, force/torque output, thermal stability, and efficiency meet specification. Beyond initial acceptance, the documented performance baseline established during this phase becomes an essential reference for future condition-based maintenance, enabling early detection of performance drift long before it manifests as an operational failure.

**Related Topics**

- Startup and commissioning checklists
- Thermal balance calculations
- Force and torque calculations for cylinders and motors
- Condition-based maintenance and performance trending
- System flushing and cleanliness verification
- Efficiency losses: volumetric, mechanical, and hydraulic