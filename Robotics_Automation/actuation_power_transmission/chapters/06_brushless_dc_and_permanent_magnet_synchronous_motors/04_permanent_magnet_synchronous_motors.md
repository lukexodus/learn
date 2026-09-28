## Permanent Magnet Synchronous Motors

<syllabot_broad_topic/>

### Overview

The Permanent Magnet Synchronous Motor (PMSM) is a synchronous AC machine in which rotor excitation is provided entirely by permanent magnets rather than a DC-fed field winding, combined with sinusoidally distributed stator windings driven by continuous sinusoidal (typically field-oriented) current control. PMSMs occupy the high-performance end of the permanent-magnet machine spectrum introduced under BLDC Motor Construction and Principles and Trapezoidal and Sinusoidal Commutation, and this document develops their mathematical model, magnet material considerations, torque production mechanisms, and control-relevant operating limits in greater depth.

### Magnet Materials and Rotor Topology

**Key Points**

- **Neodymium-iron-boron (NdFeB)** magnets provide the highest energy product (remanent flux density and coercivity) of common commercial magnet materials, enabling the highest torque and power density; they exhibit demagnetization risk that worsens at elevated temperature, requiring careful thermal and drive-current design margins.
- **Samarium-cobalt (SmCo)** magnets offer lower energy product than NdFeB but superior temperature stability and corrosion resistance, favored in aerospace and high-temperature industrial applications where NdFeB's thermal limits are a concern.
- **Ferrite** magnets are lower cost and immune to rare-earth supply constraints, but offer substantially lower energy product, resulting in lower torque density for a given machine volume — used where cost dominates over power density.
- **Surface-mounted PM (SPM)** rotors present an effectively uniform air-gap reluctance to the stator (magnetically non-salient, since magnet permeability is close to air), simplifying the electrical model to a single synchronous reactance.
- **Interior PM (IPM)** rotors embed magnets within the rotor core, creating a magnetic saliency where the reluctance path along the rotor's $d$-axis (through the magnet) differs from the $q$-axis (through the steel bridge between magnet pockets) — this saliency enables a reluctance torque component, discussed below, and better mechanical containment of magnets at high rotational speed.

### The $dq$ Reference Frame Model

As introduced under Rotating Magnetic Field Fundamentals and Variable Frequency Drives, PMSM analysis and control is performed in a synchronously rotating reference frame aligned with the rotor's magnet flux axis ($d$-axis), with the $q$-axis in electrical quadrature. The steady-state voltage equations in this frame are:

$$v_d = R_s i_d - \omega_e L_q i_q$$



$$v_q = R_s i_q + \omega_e L_d i_d + \omega_e \lambda_{pm}$$

where $R_s$ is stator resistance, $L_d$ and $L_q$ are $d$- and $q$-axis inductances, $\omega_e$ is electrical angular speed, and $\lambda_{pm}$ is the permanent-magnet flux linkage.

**Key Points**

- For an SPM machine, $L_d \approx L_q$ (negligible saliency); for an IPM machine, $L_q > L_d$ typically, since the $q$-axis flux path avoids the low-permeability magnet material while the $d$-axis path passes through it.
- The term $\omega_e \lambda_{pm}$ in the $q$-axis voltage equation represents the back-EMF induced by the rotating permanent-magnet flux, directly analogous to $E_f$ in the wound-field synchronous motor model discussed under Synchronous Motor Construction and Operation, but fixed by magnet strength rather than adjustable field current.

### Torque Equation and Reluctance Torque

Developed electromagnetic torque in the $dq$ frame is:

$$T_e = \frac{3P}{4}\left[\lambda_{pm} i_q + (L_d - L_q) i_d i_q\right]$$

**Key Points**

- The first term, $\lambda_{pm} i_q$, is the **magnet (alignment) torque**, proportional to $q$-axis current alone — the sole torque-producing mechanism in a non-salient SPM machine, where $L_d = L_q$ makes the second term vanish.
- The second term, $(L_d-L_q) i_d i_q$, is the **reluctance torque**, arising purely from magnetic saliency; in an IPM machine ($L_q > L_d$), this term is maximized by injecting a negative $d$-axis current ($i_d < 0$), simultaneously contributing additional torque beyond what magnet flux alone provides.
- Synchronous reluctance machines (mentioned under Synchronous Motor Construction and Operation) represent the limiting case with $\lambda_{pm}=0$, deriving torque entirely from the reluctance term; IPM PMSMs occupy an intermediate design space exploiting both mechanisms simultaneously.

### Maximum Torque Per Ampere (MTPA)

**Key Points**

- For a given torque requirement, an infinite combination of $(i_d, i_q)$ pairs can theoretically produce that torque via the combined magnet and reluctance terms; MTPA control selects the specific combination minimizing total stator current magnitude $\sqrt{i_d^2+i_q^2}$, thereby minimizing $I^2R$ copper losses for that torque level.
- For SPM machines (no saliency), MTPA reduces to the simple condition $i_d = 0$, since any negative $i_d$ only adds current magnitude without contributing reluctance torque.
- For IPM machines, MTPA requires a nonzero negative $i_d$ whose optimal value depends on the specific $L_d$, $L_q$, and $\lambda_{pm}$ parameters, typically implemented via a precomputed lookup table or online optimization algorithm in the drive's control firmware.

### Field Weakening (Flux-Weakening) Operation

**Key Points**

- Above a motor's base speed, available inverter voltage becomes insufficient to overcome the combined back-EMF and reactive voltage drop terms at the required current, exactly as in the induction motor field-weakening region discussed under Variable Frequency Drives.
- PMSM field weakening is achieved by injecting a negative $i_d$ specifically to reduce net air-gap flux (opposing the fixed permanent-magnet flux with a demagnetizing stator MMF component), lowering the back-EMF term $\omega_e\lambda_{pm} + \omega_e L_d i_d$ and permitting continued speed increase within the available voltage limit.
- **Key risk unique to PMSM**: excessive negative $i_d$, especially combined with elevated magnet temperature (which reduces coercivity), risks **irreversible demagnetization** of the permanent magnets — a failure mode with no equivalent in wound-field synchronous or induction machines, making field-weakening current limits a critical protective parameter in PMSM drive design.
- The voltage and current limit circles bounding achievable $(i_d, i_q)$ operating points, combined with the MTPA trajectory, define the full torque-speed capability envelope of the drive across the constant-torque and field-weakening (constant-power-like) regions.

### Diagram: PMSM Torque-Speed Operating Regions

```mermaid
flowchart LR
    A["Zero to Base Speed<br/>MTPA Control<br/>Constant Torque Available"] --> B["Base Speed<br/>Voltage Limit Reached"]
    B --> C["Above Base Speed<br/>Field Weakening (negative id)<br/>Reduced Torque, Extended Speed"]
    C --> D["Demagnetization Current Limit<br/>(Design Constraint)"]
```

### Cogging Torque and Torque Ripple

**Key Points**

- **Cogging torque**: a parasitic torque ripple arising from the interaction between permanent-magnet flux and stator slot geometry (variation in magnetic reluctance as magnets pass slot openings), present even with zero stator current — a purely magnetic/mechanical effect distinct from the current-dependent torque ripple discussed under Trapezoidal and Sinusoidal Commutation.
- Mitigation techniques include rotor or stator skewing (analogous in purpose to the rotor bar skewing discussed under Induction Motor Construction and Operation), fractional-slot winding designs, magnet pole-arc optimization, and auxiliary/dummy slots — all aimed at smoothing the reluctance variation seen by the rotating magnet field.
- Combined with well-controlled sinusoidal current excitation (per Trapezoidal and Sinusoidal Commutation), low-cogging rotor design allows PMSMs to achieve the smoothest overall torque output among common motor types, a key reason for their dominance in precision servo and robotics applications.

### Losses and Efficiency Characteristics

**Key Points**

- **Elimination of rotor copper loss**: unlike induction motors, where rotor copper loss scales with slip (per Slip and Torque-Speed Curves) and wound-field synchronous motors, where field current dissipates power continuously, PMSMs have no rotor electrical loss at all, contributing to generally higher efficiency, particularly at partial load.
- **Magnet eddy current losses**: time-varying flux harmonics (from stator slotting and PWM switching harmonics) induce eddy currents within the conductive magnet material itself, a loss mechanism absent in wound-field or induction rotors; segmented or laminated magnets are sometimes used to mitigate this at high switching frequency or high speed.
- **Core losses**: hysteresis and eddy current losses in stator (and, to a lesser extent, rotor) laminations, scaling with frequency and flux density similarly to the induction motor case described under Induction Motor Construction and Operation.

### Comparison Summary: PMSM vs. Induction Motor vs. Wound-Field Synchronous

| Characteristic | PMSM | Induction Motor | Wound-Field Synchronous |
| --- | --- | --- | --- |
| Rotor excitation source | Permanent magnets | Induced (slip-dependent) | DC field winding |
| Rotor electrical loss | None | Proportional to slip | Continuous field I²R loss |
| Efficiency | Highest, especially partial load | Moderate | Moderate-high |
| Power/torque density | Highest | Moderate | Moderate-high |
| Control complexity | High (requires FOC, position feedback) | Low (V/f) to high (FOC) | Moderate (excitation control) |
| Reactive power control | Limited (fixed magnet flux) | None (always lagging) | Excellent (adjustable excitation) |
| Demagnetization risk | Yes (unique failure mode) | No | No |
| Typical cost driver | Rare-earth magnet material | Low (simple squirrel cage) | Field winding, slip rings/brushless exciter |

### Applications in Actuation Systems

PMSMs are the dominant choice in applications demanding high power density, high efficiency, smooth torque, and precise dynamic control: electric vehicle traction drives, industrial servo actuators and robotics joints, precision CNC spindles, and premium HVAC compressor drives. Their combination of zero rotor loss and compatibility with advanced FOC/MTPA/field-weakening control strategies (as detailed above and under Variable Frequency Drives) makes them the reference point against which BLDC, induction, and reluctance alternatives are typically evaluated in modern high-performance actuation system design.

**Related Topics**

- Synchronous Motor Construction and Operation
- BLDC Motor Construction and Principles
- Trapezoidal and Sinusoidal Commutation
- Variable Frequency Drives
- Maximum Torque Per Ampere (MTPA) Trajectory Computation
- Field Weakening and Demagnetization Risk Management
- Cogging Torque Reduction Techniques