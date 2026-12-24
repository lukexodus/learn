## Thermal and Phase Change Actuators


### Overview

A **thermal actuator** turns heat into mechanical motion or force. A **phase change actuator** is a thermal actuator whose motion comes from a material changing phase when heated or cooled: solid-to-solid (shape memory alloys), solid-to-liquid (wax), or liquid-to-vapor (boiling fluids). Thermally driven polymers, such as twisted and coiled polymer muscles and liquid crystal elastomers, work on related principles.

In end-effectors and tooling these actuators appear as:

- SMA-driven micro-grippers and finger joints
- Shrink-fit tool holders
- Wax-motor thermal valves and latches
- Thermal release and fail-safe mechanisms
- Variable-stiffness fingers
- Soft grippers driven by heated fluids or polymers

**Key Points**

- Thermal actuators offer very high **energy density and force per unit volume**, silent operation, and mechanical simplicity.
- Their weak points are **low bandwidth** (cooling is slow), **low energy efficiency**, **hysteresis**, and **sensitivity to ambient temperature**.
- The governing question is rarely "how strong?" but "how fast can heat be removed?"
- They suit compact, quiet, low-duty-cycle, or binary (latch/release) functions better than fast, precise, high-duty servo motion.

### Prerequisite Concepts

These ideas come first because every later equation depends on them.

1. **Temperature vs. heat**: temperature $T$ measures thermal state; heat $Q$ (joules) is energy transferred. Heating a mass $m$ with specific heat $c$ by $\Delta T$ needs $Q = mc\,\Delta T$ (sensible heat).
2. **Latent heat**: melting or boiling absorbs energy at nearly constant temperature, $Q = m\,L_f$ (fusion) or $m\,L_v$ (vaporization).
3. **Joule heating**: current $I$ through resistance $R$ dissipates $P = I^2R$. Most thermal actuators are driven this way.
4. **Thermal expansion**: a length $L$ changes by $\Delta L = \alpha L\,\Delta T$, where $\alpha$ is the coefficient of thermal expansion.
5. **Heat loss to surroundings (convection)**: heat leaves at rate $hA_s(T - T_\infty)$, with $h$ the heat transfer coefficient, $A_s$ the surface area, and $T_\infty$ ambient temperature.
6. **Time constant**: a first-order system $\dot{T} = -(T - T_\infty)/\tau$ decays toward ambient exponentially with time constant $\tau$.
7. **Stress, strain, work**: stress $\sigma = F/A$, strain $\varepsilon = \Delta L/L$, mechanical work $W = F\,\Delta x$.
8. **Hysteresis**: the output follows a different path when the input increases than when it decreases.

### Concrete Picture First

- **Thermostat strip**: two bonded metals expand by different amounts when warmed, so the strip curls and flips a switch.
- **Car thermostat**: a small cylinder of wax melts and swells as coolant warms, pushing a pin that opens a valve. It is a wax motor.
- **Bent paperclip made of nitinol**: dip it in hot water and it snaps back to its original shape. This is the shape memory effect.

Each stores a "motion" that heat releases. The engineering work is controlling how much, how fast, and how often.

### Taxonomy of Mechanisms

| Class | Physical mechanism | Representative devices | Common heat source |
| --- | --- | --- | --- |
| Thermal expansion | $\Delta L = \alpha L \Delta T$, or differential expansion | Expansion rods, bimetal strips, shrink-fit holders, electrothermal MEMS beams | Joule, induction, ambient |
| Solid-solid phase change | Martensite ↔ austenite crystal transformation | NiTi shape memory alloy wires, springs, films | Joule, hot fluid |
| Polymer glass transition | Stiffness drop and shape recovery above $T_g$ | Shape memory polymers (SMP) | Joule, hot air |
| Solid-liquid phase change | Melting with volume change | Paraffin wax motors, low-melting-point alloys | Joule heater, Peltier |
| Liquid-vapor phase change | Boiling raises pressure | Thermopneumatic soft actuators | Embedded resistive heater |
| Thermally driven polymer structures | Anisotropic expansion or order-disorder transition | Twisted and coiled polymer (TCP) muscles, liquid crystal elastomers (LCE), thermoresponsive hydrogels | Joule, light, hot water |

### Heat Transfer Governs Performance

**Lumped thermal model.** If temperature is uniform through the actuator, with thermal capacitance $C_{th} = mc$:

$$C_{th}\,\dot{T} = P(t) - hA_s\,(T - T_\infty)$$

For a constant heating power $P$ starting at $T_\infty$:

$$T(t) = T_\infty + \frac{P}{hA_s}\left(1 - e^{-t/\tau}\right), \qquad \tau = \frac{C_{th}}{hA_s}$$

Passive cooling from $T_0$ follows:

$$T(t) = T_\infty + (T_0 - T_\infty)\,e^{-t/\tau}$$

The model is valid when the Biot number $Bi = hL_c/k \ll 1$ (below about 0.1 is the usual rule of thumb), where $L_c$ is a characteristic length and $k$ the thermal conductivity. Thin wires satisfy this easily.

**Round wire result.** For a wire of diameter $d$, density $\rho$, and specific heat $c$, the volume-to-surface ratio gives:

$$\tau = \frac{\rho\,c\,d}{4h}$$

**Key Points**

- $\tau \propto d$: **thinner wires respond faster**.
- $\tau \propto 1/h$: **better cooling responds faster** (forced air, liquid immersion, heat sinks, conduction to a frame).
- **Heating is easy to speed up** by raising power, but **cooling is not**, so the cycle time is dominated by cooling.
- Holding a heated state costs continuous power $hA_s\Delta T$, so thermal actuators are inefficient at holding force or position.

**Efficiency bound.** A thermal actuator is a heat-to-work converter, so the Carnot limit $\eta_C = 1 - T_c/T_h$ applies. For $T_c = 298$ K and $T_h = 348$ K, $\eta_C = 1 - 298/348 \approx 14.4\%$. Real devices operating over such small temperature spans are far below this bound.

**Checkpoint**

*Q: Why does halving a wire's diameter speed up its cooling, when convection area per unit length shrinks too?*

*A:* Mass per unit length falls with $d^2$ but surface area per unit length falls only with $d$, so thermal capacitance drops faster than heat loss capacity and $\tau = \rho c d/(4h)$ falls linearly with $d$.

### Thermal Expansion Actuators

**Free stroke and blocked force.** The two endpoints of any actuator's load line are:

$$\Delta x_{free} = \alpha L\,\Delta T, \qquad F_{block} = E A\,\alpha\,\Delta T$$

where $E$ is Young's modulus and $A$ the cross-section. For a linear load line, the maximum work is about $\tfrac{1}{2}F_{block}\,\Delta x_{free}$.

**Example**

A steel rod with $L = 0.1$ m, $A = 1\ \text{cm}^2 = 10^{-4}\ \text{m}^2$, $E = 200$ GPa, $\alpha = 12\times10^{-6}\ \text{K}^{-1}$, heated by $\Delta T = 100$ K:

- Free stroke: $0.1 \times 12\times10^{-6} \times 100 = 1.2\times10^{-4}$ m, or **0.12 mm**
- Blocked force: $200\times10^{9} \times 10^{-4} \times 12\times10^{-6} \times 100 = 24{,}000$ N, or **24 kN**
- Maximum work (linear load line): $\tfrac{1}{2} \times 24000 \times 1.2\times10^{-4} \approx 1.44$ J
- Heat input with $c \approx 490$ J/(kg·K), $m = 0.0785$ kg: $mc\Delta T \approx 3850$ J, so efficiency is about **0.04%**

[Inference] These figures idealize uniform heating and ignore buckling, yielding, and compliance of the surrounding structure. They show the pattern: **huge force, tiny stroke, very low efficiency**.

**Shrink-fit tool holders.** A holder bore slightly smaller than the tool shank is heated (commonly by induction) so it expands, the tool is inserted, and cooling clamps it with high concentricity and no moving parts.

- Required bore growth: $\Delta D = \alpha D\,\Delta T$.
- For a 12 mm bore in steel with 18 µm total growth (10 µm insertion clearance plus 8 µm interference): $\Delta T = 0.018/(12\times10^{-6} \times 12) = 125$ K.
- [Inference] Real systems heat the holder nose locally and use manufacturer-specified temperatures and times, so treat the uniform-heating number as a sizing estimate only.

**Bimetal bending.** Two bonded layers with expansion coefficients differing by $\Delta\alpha$ curve when heated. For equal thickness and equal modulus (an idealization), total thickness $h$:

$$\kappa = \frac{3\,\Delta\alpha\,\Delta T}{2h}, \qquad \delta_{tip} = \frac{\kappa L^2}{2} = \frac{3\,\Delta\alpha\,\Delta T\,L^2}{4h}$$

For $\Delta\alpha = 15\times10^{-6}\ \text{K}^{-1}$, $\Delta T = 100$ K, $h = 1$ mm, $L = 50$ mm: $\kappa = 2.25\ \text{m}^{-1}$ and $\delta_{tip} \approx 2.8$ mm.

**Electrothermal MEMS grippers.** Hot-arm/cold-arm and chevron (V-beam) beams, in which Joule heating of one beam produces lateral or amplified motion, are used in micro-grippers for micromanipulation. [Unverified] They typically give micrometer-scale displacements at millinewton-scale forces with low drive voltages; confirm against device-specific literature.

### Shape Memory Alloy Actuators

#### Prerequisite: Two Crystal Phases

NiTi alloys have two crystal structures:

- **Austenite**: high-temperature, stiff, symmetric phase.
- **Martensite**: low-temperature, softer phase that can be deformed by "detwinning."

Heating martensite above a threshold forces it back to austenite, recovering the original shape and doing work if loaded. Four characteristic temperatures bound the transformation:

| Symbol | Meaning |
| --- | --- |
| $M_f$, $M_s$ | Martensite finish / start (on cooling) |
| $A_s$, $A_f$ | Austenite start / finish (on heating) |

(svg_diagram) Hysteresis of the transformation:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 380" width="660" height="380" role="img" font-family="sans-serif" font-size="13">
<title>SMA Transformation Hysteresis Loop (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">SMA Transformation Hysteresis Loop (svg_diagram)</text>
<line x1="60" y1="320" x2="620" y2="320" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="60" y1="320" x2="60" y2="45" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="340" y="368" text-anchor="middle" fill="currentColor">Temperature T</text>
<text transform="rotate(-90 20 185)" x="20" y="185" text-anchor="middle" fill="currentColor">Contraction (strain recovery)</text>
<line x1="220" y1="320" x2="220" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.5" />
<line x1="280" y1="320" x2="280" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.5" />
<line x1="320" y1="320" x2="320" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.5" />
<line x1="380" y1="320" x2="380" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.5" />
<text x="220" y="338" text-anchor="middle" fill="currentColor">Mf</text>
<text x="280" y="338" text-anchor="middle" fill="currentColor">As</text>
<text x="320" y="338" text-anchor="middle" fill="currentColor">Ms</text>
<text x="380" y="338" text-anchor="middle" fill="currentColor">Af</text>
<path d="M60 300 L280 300 C320 300 340 80 380 80 L600 80" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M600 86 L320 86 C290 86 250 306 220 306 L60 306" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="7 4" />
<line x1="130" y1="300" x2="165" y2="300" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="510" y1="86" x2="475" y2="86" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="272" y1="193" x2="328" y2="193" stroke="currentColor" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="345" y="197" fill="currentColor">hysteresis width</text>
<text x="70" y="285" fill="currentColor">Martensite (cold)</text>
<text x="440" y="68" fill="currentColor">Austenite (hot)</text>
<text x="400" y="240" fill="currentColor">Heating: solid curve</text>
<text x="400" y="258" fill="currentColor">Cooling: dashed curve</text>
</svg>

The heating and cooling paths differ, so a given temperature does not determine the state. Position control must account for this.

#### Behaviors

- **One-way shape memory effect**: deform cold, heat to recover. Needs an external bias force to re-deform on cooling.
- **Two-way effect**: shape changes on both heating and cooling after "training." [Unverified] It typically gives smaller, less stable strains than one-way actuation with a bias.
- **Superelasticity**: above $A_f$, large reversible strain under load, with no heating needed. Used for compliant gripper fingers, clips, and flexure-like end-effector parts rather than as a thermal actuator.

#### Quantitative Behavior

- **Stress-dependent transformation temperature**: applied stress raises the transformation temperatures (Clausius-Clapeyron-type behavior). [Unverified] Commonly cited slopes for NiTi are on the order of several MPa per K and vary with composition.
- **Stiffness change**: modulus rises on transformation to austenite. [Unverified] Austenite is often cited as roughly two to three times stiffer than martensite, so SMA springs act as variable-stiffness elements.
- **Spring rate of a helical SMA spring**:

$$k = \frac{G\,d^4}{8\,D^3 N_a}$$

with wire diameter $d$, mean coil diameter $D$, active coils $N_a$, and shear modulus $G$ depending on phase.

- **Strain and stress limits**: [Unverified] Recoverable strains up to roughly 4-8% are often cited for single use, with about 2-4% commonly recommended for long fatigue life and working stresses on the order of 100-200 MPa. Cycle life can drop from millions to thousands of cycles as strain and stress rise. Always check alloy and manufacturer data.
- **Latent heat**: [Unverified] On the order of 20 kJ/kg for NiTi.

#### Constitutive Model (Cosine Form)

A widely used simplified phenomenological model for the martensite volume fraction $\xi$ on heating (martensite → austenite), with initial martensite fraction $\xi_0$:

$$\xi = \frac{\xi_0}{2}\left\{\cos\!\left[a_A\,(T - A_s) + b_A\,\sigma\right] + 1\right\}, \qquad a_A = \frac{\pi}{A_f - A_s},\quad b_A = -\frac{a_A}{C_A}$$

where $C_A$ is a stress-influence coefficient. A corresponding expression describes cooling. [Unverified] Parameters ($A_s$, $A_f$, $C_A$, modulus values) must be identified for your specific wire, for instance by differential scanning calorimetry or by resistance-temperature testing.

#### Worked Example: Thermal Response and Efficiency of an SMA Wire

Wire: NiTi, $d = 0.25$ mm, $L = 100$ mm. Assumed properties: $\rho = 6450\ \text{kg/m}^3$, $c = 450$ J/(kg·K), electrical resistivity $0.85\ \mu\Omega\cdot$m, transformation window requiring a 50 K rise above 25 °C ambient, cooling target 40 °C.

```python
import numpy as np

rho, c  = 6450.0, 450.0        # density (kg/m^3), specific heat (J/kg/K)  [assumed]
rho_e   = 0.85e-6              # electrical resistivity (ohm*m)             [assumed]
d, L    = 0.25e-3, 0.100       # wire diameter, length (m)
dT_hold = 50.0                 # temperature rise to hold (K): 25 C -> 75 C
frac    = (40 - 25) / (75 - 25)  # cool from 75 C to 40 C -> fraction 0.3 of initial rise

Ax = np.pi * d**2 / 4          # cross-section (m^2)
As = np.pi * d * L             # surface area (m^2)
m  = rho * Ax * L              # mass (kg)
R  = rho_e * L / Ax            # resistance (ohm)
C  = m * c                     # thermal capacitance (J/K)

print(f"mass = {m*1e6:.1f} mg, R = {R:.2f} ohm, C = {C*1e3:.2f} mJ/K")
print("    h   tau_s  P_hold_W  I_hold_A  t_heat_s  t_cool_s     f_Hz")
for h in (50, 100, 1000):      # W/m^2/K: still air, moderate air, forced flow/liquid [assumed]
    hA  = h * As
    tau = C / hA
    P   = hA * dT_hold                 # steady power to hold +50 K
    I   = np.sqrt(P / R)               # hold current
    t_h = tau * np.log(2)              # heat to +50 K using 2x hold power
    t_c = tau * np.log(1 / frac)       # passive cool to 40 C
    print(f"{h:5d} {tau:7.3f} {P:9.3f} {I:9.3f} {t_h:9.3f} {t_c:9.3f} {1/(t_h+t_c):7.3f}")

sigma, strain = 150e6, 0.04            # design stress (Pa), cyclic strain  [assumed]
F    = sigma * Ax
W    = F * strain * L
E_in = C * dT_hold + m * 20e3          # sensible + latent heat (20 kJ/kg assumed)
print(f"F = {F:.2f} N, stroke = {strain*L*1e3:.1f} mm, W = {W*1e3:.1f} mJ, "
      f"density = {W/(Ax*L)/1e6:.1f} MJ/m^3")
print(f"E_in >= {E_in:.2f} J, efficiency <= {100*W/E_in:.1f} %")
```

**Output** (computed by hand from the formulas; whitespace may differ on execution)

```text
mass = 31.7 mg, R = 1.73 ohm, C = 14.25 mJ/K
    h   tau_s  P_hold_W  I_hold_A  t_heat_s  t_cool_s     f_Hz
   50   3.628     0.196     0.337     2.515     4.368   0.145
  100   1.814     0.393     0.476     1.257     2.184   0.291
 1000   0.181     3.927     1.506     0.126     0.218   2.906
F = 7.36 N, stroke = 4.0 mm, W = 29.5 mJ, density = 6.0 MJ/m^3
E_in >= 1.35 J, efficiency <= 2.2 %
```

**Reading the result**

- Still-air cycling is about 3 s per cycle. Moving air or liquid (higher $h$) increases speed roughly in proportion, but it also multiplies the hold power. Speed is bought with heat, not for free.
- Efficiency is about 2% even in this idealized, loss-free energy count, in line with commonly cited low single-digit percentages for SMAs. [Unverified] Real values depend on drive strategy, heat loss during heating, and cycling.
- The wire needs low voltage (about 0.2 V per 0.1 m here) and high current, which fits a PWM-driven MOSFET stage or constant-current source.

#### Design Procedure: SMA Two-Finger Gripper

Requirement: **2 N pinch force at the fingertip, 6 mm tip stroke**.

1. **Lever amplification**: attach the wire at one third of the pivot-to-tip distance (3:1 lever). Required wire force at the grip is $3 \times 2 = 6$ N. Wire stroke is $6/3 = 2$ mm.
2. **Bias spring**: it must reopen the gripper and re-stretch the cold wire, and it works against the wire. [Inference] Start with about 20% of the working force, here 1.2 N at the closed position, and validate experimentally. Total wire force required is $6 + 1.2 = 7.2$ N.
3. **Wire size**: $A \ge 7.2/150\ \text{MPa} = 4.8\times10^{-8}\ \text{m}^2$, so $d \ge 0.247$ mm. Choose 0.25 mm, giving $\sigma \approx 147$ MPa.
4. **Wire length**: for 4% strain, $L = 2\ \text{mm}/0.04 = 50$ mm.
5. **Electrical**: $R \approx 0.87\ \Omega$, hold current about 0.48 A (still air, $h = 100$), about 0.41 V, about 0.2 W.
6. **Timing**: $\tau \approx 1.8$ s regardless of length. Expect about 3.4 s per cycle in still air. Improve it with a thinner parallel wire pair, forced airflow, a heat-sinking frame, or overdrive pulses.
7. **Protection**: current limit, over-temperature or duty-cycle cutoff, strain relief at crimps, and mechanical hard stops so the wire is never overstrained.
8. **Validate**: measure resistance versus temperature or position to find actual $A_s$, $A_f$, $M_s$, $M_f$, and run endurance tests at the intended stress.

#### Drive and Control Practices

- **Bias or antagonist**: a spring or a second SMA element resets the wire. An antagonistic pair gives bidirectional motion.
- **PWM drive**: duty cycle sets average heating power, and the switching frequency is chosen well above the thermal time constant response.
- **Overdrive pulse**: a brief high-current pulse crosses the transformation quickly, then power drops to a holding level. This reduces response time but risks overheating if unlimited.
- **Self-sensing**: wire electrical resistance changes during transformation and correlates with strain, giving sensorless feedback with calibration. [Inference] Hysteresis and temperature drift make this less repeatable than an encoder.
- **Hysteresis compensation**: Preisach or Prandtl-Ishlinskii-type inverse models are common choices for position control.
- **Mounting**: crimp or mechanically clamp the ends. Soldering NiTi is generally poor practice because the alloy is hard to wet.

### Wax and Low-Melting-Point Phase Change Actuators

#### Paraffin (Wax) Motors

A sealed chamber of wax is bounded by an elastomer diaphragm or plug. Heating melts the wax, which expands in volume, and the pressure drives a piston.

$$Q = m\,\left[c\,\Delta T + L_f\right], \qquad \Delta x = \frac{\beta\,V_0}{A_p}, \qquad F = p\,A_p$$

where $\beta$ is the fractional volume expansion on melting, $V_0$ the wax volume, $A_p$ the piston area, and $p$ the working pressure.

**Example**

Assumed values: wax volume 1 cm³, density 0.8 g/cm³, $\beta = 15\%$, $L_f = 200$ kJ/kg, $c = 2.1$ kJ/(kg·K), warm-up of 30 K, piston area 0.5 cm², working pressure 2 MPa.

- Stroke: $\Delta x = (0.15\ \text{cm}^3)/(0.5\ \text{cm}^2) = 0.3$ cm, **3 mm**
- Force: $F = 2\times10^6 \times 5\times10^{-5} = 100$ N
- Upper-bound work: $0.3$ J (assumes full pressure over the full stroke)
- Heat needed: latent $160$ J plus sensible $50$ J $\approx$ **210 J**
- Efficiency: about **0.14%**; a 5 W heater needs at least about **42 s**

[Inference] These property values are planning assumptions. Real wax compositions, melting ranges, and expansion ratios vary by product.

**Key Points**

- Wax motors give **high force, mm-scale stroke, and very slow response**, so they suit thermal valves, latches, and fail-safe triggers rather than servo motion.
- Failure modes include diaphragm fatigue, leakage, trapped air, and supercooling or incomplete resolidification.
- Melting temperature is selectable through composition, which sets a built-in trigger temperature.

#### Low-Melting-Point Alloys (LMPA)

Alloys such as Field's metal (melting point near 62 °C) switch between a rigid solid and a liquid. In end-effectors they appear as:

- **Variable-stiffness fingers and joints**: heat to soften for compliance and shaping, cool to lock a grasp posture.
- **Thermal locks and fuses**: a solid link releases a spring-loaded mechanism when it melts.

Limitations include slow cycling, leakage in the liquid state, volume change on solidification, and repeated-cycle wear.

#### Shape Memory Polymers (SMP) in Grasping

An SMP is deformed above its glass transition temperature $T_g$ and cooled to fix the shape, then recovers when reheated. SMP pads and layers are researched for **switchable adhesion** and **variable-stiffness gripping** (heat, conform, cool to lock). [Unverified] Reported stiffness changes of orders of magnitude across $T_g$ depend heavily on formulation, so verify for a specific material.

### Thermopneumatic (Liquid-Vapor) Actuators

A sealed elastomer chamber contains a liquid with a low boiling point and a small resistive heater. Heating produces vapor pressure that inflates the chamber, bending or extending a soft finger. This works like a pneumatic actuator but is **self-contained and tetherless**, with no compressor or valves.

**Saturation pressure** follows the integrated Clausius-Clapeyron relation:

$$\ln\frac{P_2}{P_1} = -\frac{L_v M}{R_g}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

with $L_v$ the latent heat per unit mass, $M$ the molar mass, and $R_g$ the gas constant.

**Example**: ethanol with $L_v \approx 840$ kJ/kg and $M = 0.04607$ kg/mol gives $L_vM/R_g \approx 4650$ K. Heating from 351 K (78 °C, about 1 atm) to 373 K (100 °C) gives $\ln(P_2/P_1) \approx 0.78$, or $P_2/P_1 \approx 2.2$, so the saturation pressure rises from about 0.10 MPa to about 0.22 MPa absolute. [Inference] The constants are approximate and the calculation ignores the elastomer's compliance and gas permeation.

**Key Points**

- A small temperature change produces a steep pressure change, which is a strong lever for soft grippers.
- Latent heat makes the energy cost high, so the actuators are inefficient and slow to deflate (cooling controls it).
- Elastomer permeation and seal quality limit service life.
- [Unverified] Some engineered fluorinated fluids with low boiling points have regulatory and availability constraints, so check fluid selection against current regulations.

### Thermally Responsive Polymer Actuators

| Type | Mechanism | Notes |
| --- | --- | --- |
| **Twisted and coiled polymer (TCP) muscles** | A polymer fiber (for example nylon) is twisted and coiled; heating makes it expand anisotropically and the coil contracts | Cheap, light, Joule-heated by conductive coatings or wrapped wire; slow cooling; creep |
| **Liquid crystal elastomers (LCE)** | Heating through the nematic-to-isotropic transition contracts the network along its alignment direction | Programmable shape change, can be printed or patterned; usually soft, low force |
| **Thermoresponsive hydrogels (for example PNIPAM)** | Swell or collapse around a transition near 32 °C in water | Diffusion-limited, time scales roughly with the square of size; mainly micro-scale |

[Unverified] TCP muscles have been reported to deliver contractions of tens of percent and high specific power, and LCEs to deliver strains in the tens of percent. Both claims vary widely by material and test conditions, so verify against original publications. [Unverified] Efficiencies reported for these polymer actuators are generally low (single-digit percent or below).

These approaches suit lightweight soft grippers and wearable devices, but need robust cooling, creep management, and tight temperature control.

### Comparison

[Unverified] The ranges below are generalized, order-of-magnitude values from commonly cited literature; confirm against datasheets and current papers.

| Type | Strain or stroke | Force or stress | Speed | Efficiency | Typical end-effector use |
| --- | --- | --- | --- | --- | --- |
| Expansion rod | ~0.1% | Very high (kN-scale) | Slow | Very low | Clamping, shrink fit |
| Bimetal | mm-scale bend | Low | Slow | Very low | Thermal switches, passive limiters |
| SMA wire | few % | Tens to hundreds of MPa | ~0.1-few Hz | Low single digit % | Micro-grippers, latches |
| SMA spring | tens of % | Lower | Similar | Low | Compact long-stroke pullers |
| Wax motor | mm-scale | High (tens to hundreds of N) | Very slow | Very low | Thermal valves, release |
| Thermopneumatic | Large (soft) | Low to medium | Slow | Very low | Soft gripper fingers |
| TCP muscle | Tens of % | Low to medium | Slow | Low | Light soft actuators |
| LCE | Tens of % | Low | Slow | Low | Programmable soft actuators |

### Control Architecture

```mermaid
flowchart LR
    REF["Setpoint: position, force, or temperature"] --> CTRL["Controller: feedforward, feedback, hysteresis compensation"]
    CTRL --> PWM["Power stage: PWM or current source with limits"]
    PWM --> HEAT["Heating: Joule, Peltier, or fluid"]
    HEAT --> ACT["Thermal actuator: SMA, wax, TCP, LCE, bimetal"]
    ACT --> LOAD["End-effector load"]
    AMB["Cooling path: convection, conduction, heat sink"] --> ACT
    ACT -- "resistance or temperature" --> SENS["Self-sensing or thermistor"]
    LOAD -- "position or force" --> SENS2["Encoder, strain gauge, or load cell"]
    SENS --> CTRL
    SENS2 --> CTRL
    CTRL --> SAFE["Over-temperature and duty-cycle protection"]
    SAFE --> PWM
```

**Key Points**

- **Asymmetric dynamics**: heating can be fast and cooling is slow, so controllers often use fast action on heating and conservative action on cooling.
- **Hysteresis and ambient dependence**: ambient temperature changes both transformation margins and cooling rate. [Inference] Gain scheduling on a measured ambient or frame temperature can help.
- **Anti-windup and saturation**: power is bounded, so integrators need protection.
- **Binary use**: for latches and releases, a simple on/off command with thermal cutoff and a limit switch is often enough.

### Applications in End-Effectors and Tooling

- **SMA micro-grippers and fingers** for small parts, with lever or flexure amplification.
- **Shrink-fit tool holders** for high-concentricity, rigid tool clamping.
- **Thermal release and latching**: wax, SMA, or fusible links for fail-safe tool release or hold-down. [Unverified] Aerospace SMA release devices such as Frangibolt-type products exist; verify specifics from the manufacturer.
- **Passive thermal compensation**: bimetal elements for temperature-dependent compensation of tool geometry or preload.
- **Variable-stiffness fingers** using LMPA, SMP, or SMA stiffness change.
- **Soft grippers** using thermopneumatic, TCP, or LCE actuation.
- **Self-contained valves and thermostats** in cooling or lubrication lines for tools.

### Failure Modes and Safety

- **Overheating**: exceeding design temperature can degrade SMAs, soften polymers, or boil wax and fluid. Add current limits, thermal cutoffs, and duty-cycle limits.
- **Functional fatigue (SMA)**: repeated cycling causes residual strain and shifting transformation temperatures. [Unverified] Cycle life varies from thousands to millions depending on stress and strain, so test at the intended load.
- **Creep and ratcheting** in polymers, and elastomer fatigue in wax and thermopneumatic actuators.
- **Ambient sensitivity**: a hot enclosure can slow cooling or cause unintended actuation.
- **Hysteresis and drift**, which degrade repeatability.
- **Leakage and permeation** in fluid-filled devices.
- **Hot-surface hazard**: robot-mounted or wearable devices need surface temperatures kept within contact-burn thresholds (for example, ISO 13732-1 addresses hot-surface contact thresholds), with insulation or covers.
- **Electrical**: high-current, low-voltage drives need appropriate wiring, connectors, and EMI consideration from PWM switching.

### Selection Guide

```mermaid
flowchart TD
    A["Define need: stroke, force, speed, duty cycle, power budget"] --> B{"Needs high bandwidth or rapid cycling?"}
    B -- "Yes" --> C["Prefer electric, hydraulic, or piezo; thermal only with very small thermal mass"]
    B -- "No" --> D{"Binary trigger or slow thermostatic action?"}
    D -- "Yes" --> E["Wax motor, bimetal, SMA latch, or thermal fuse link"]
    D -- "No" --> F{"Compact, silent, mm-to-cm stroke at moderate force?"}
    F -- "Yes" --> G["SMA wire or spring with bias and lever amplification"]
    F -- "No" --> H{"Soft, large strain, low force, lightweight?"}
    H -- "Yes" --> I["TCP, LCE, or thermopneumatic soft actuator"]
    H -- "No" --> J["Re-evaluate: hydraulic, pneumatic, or electric options"]
```

### Conclusion

Thermal and phase change actuators convert heat into motion through thermal expansion, crystal transformation, melting, boiling, or polymer network changes. They offer compact size, silent operation, and high force density, at the price of low efficiency, slow cooling, hysteresis, and ambient sensitivity. The first-order model $\tau = \rho c d/(4h)$ shows that speed is set mainly by geometry and cooling, so thin elements and strong heat removal improve bandwidth. In end-effectors they work best for compact grippers, latches, thermal releases, clamping, and soft or variable-stiffness elements, not for high-bandwidth servo duty.

[Unverified] I cannot verify the numeric material properties and reported performance ranges against current datasheets or publications; treat them as planning estimates and confirm them for the specific alloy, wax, fluid, or polymer you select.

### Related Topics

- Shape memory alloy training, characterization, and fatigue testing
- Hysteresis models (Preisach, Prandtl-Ishlinskii) and compensation
- Peltier-assisted heating and active cooling of actuators
- Twisted string actuators and other tendon-based transmissions
- Soft robotic grippers and variable-stiffness structures
- Piezoelectric and electroactive polymer actuators
- Thermal management and safety design for collaborative robot end-effectors
- Shrink-fit and thermal clamping systems in tool holding