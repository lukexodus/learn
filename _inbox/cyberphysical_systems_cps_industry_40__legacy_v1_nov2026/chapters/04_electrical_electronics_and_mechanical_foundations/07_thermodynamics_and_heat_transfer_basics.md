## Thermodynamics and Heat Transfer Basics


### Overview

Thermodynamics describes how energy is stored, converted, and dissipated; heat transfer describes how thermal energy moves between bodies and fluids. In Cyber-Physical Systems (CPS) and Industry 4.0, these disciplines govern motor and drive heating, electronics cooling, process plants (boilers, heat exchangers, reactors, HVAC), injection molding and furnaces, battery thermal management, thermal drift in precision machines, and the temperature sensors and thermal models used in digital twins and predictive maintenance. A thermal model turns measured temperatures into estimates of load, wear, and remaining life, and also determines the limits within which actuators and electronics can operate continuously.

**Key Points**

- **Thermodynamics** provides the accounting rules: energy is conserved (first law) and conversion is directional and lossy (second law).
- **Heat transfer** occurs through **conduction**, **convection**, and **radiation**, each with its own governing law and typical parameters.
- **Thermal circuits** map onto electrical circuits (temperature difference as voltage, heat flow as current), enabling lumped-parameter models that suit real-time digital twins.
- **Transient behavior** is dominated by thermal capacitance and resistance; the resulting time constants are long compared with electrical and mechanical dynamics.
- Correlations and property values below are representative; real systems vary with geometry, fluid properties, surface conditions, and operating point, so validate against measurement and datasheets.

---

### Fundamental Concepts and Units

| Quantity | Symbol | SI unit | Note |
| --- | --- | --- | --- |
| Temperature | $T$ | K (or °C) | Absolute scale required for gas laws and radiation |
| Heat | $Q$ | J | Energy transferred due to temperature difference |
| Heat rate | $\dot Q$ | W | $1\ \text{W}=1\ \text{J/s}$ |
| Heat flux | $q''$ | W/m² | Heat rate per unit area |
| Specific heat | $c$ | J/(kg·K) | $c_p$ at constant pressure, $c_v$ at constant volume |
| Thermal conductivity | $k$ | W/(m·K) | Material property |
| Density | $\rho$ | kg/m³ |  |
| Internal energy | $U$ | J | Microscopic energy of a system |
| Enthalpy | $H=U+pV$ | J | Useful for open (flow) systems |
| Entropy | $S$ | J/K | Measure of irreversibility |
| Pressure | $p$ | Pa |  |

**Conversions:** $T[\text{K}]=T[^\circ\text{C}]+273.15$. Temperature differences in K and °C are numerically equal.

#### System Types and State Properties

| System | Mass crossing boundary | Energy crossing boundary | Example |
| --- | --- | --- | --- |
| Closed | No | Yes (heat, work) | Sealed piston-cylinder |
| Open (control volume) | Yes | Yes | Pump, turbine, heat exchanger |
| Isolated | No | No | Idealization |

**State properties** depend only on the current state (T, p, V, U, H, S); **path functions** (heat, work) depend on the process. Thermodynamic **equilibrium** requires thermal, mechanical, and chemical balance; the **zeroth law** states that two bodies in thermal equilibrium with a third are in equilibrium with each other, which is the basis of temperature measurement.

---

### First Law of Thermodynamics

#### Closed Systems

$$\Delta U=Q-W$$

with sign convention: heat added to the system positive, work done by the system positive. In rate form:

$$\frac{dE}{dt}=\dot Q-\dot W$$

#### Open Systems (Control Volume, Steady Flow)

$$\dot Q-\dot W_s=\dot m\left[\left(h_2-h_1\right)+\frac{v_2^2-v_1^2}{2}+g\left(z_2-z_1\right)\right]$$

For most industrial heat exchangers, pumps, and pipes, kinetic and potential terms are negligible, so $\dot Q\approx\dot m\,\Delta h$; for a fluid without phase change, $\Delta h\approx c_p\Delta T$.

**Sensible heat:**

$$Q=m\,c\,\Delta T$$

**Latent heat** (phase change at constant temperature): $Q=m\,h_{fg}$ (vaporization) or $m\,h_{sf}$ (melting). For water at atmospheric pressure, $h_{fg}\approx2257$ kJ/kg, far larger than sensible heat for a 100 K rise ($c_p\approx4.18$ kJ/(kg·K)), which is why steam is an effective heat carrier.

**Example: heating a process tank.** Heating 500 kg of water from 20 °C to 80 °C:

$$Q=500\times4180\times60\approx125.4\ \text{MJ}$$

With a 30 kW heater at 90% efficiency, the ideal heating time is $t=Q/(0.9\times30{,}000)\approx4644$ s ≈ 77 min (ignoring losses to the surroundings, which lengthen it).

```python
m, cp = 500.0, 4180.0            # kg, J/(kg K)
T1, T2 = 20.0, 80.0              # C
P, eta = 30e3, 0.90              # W
Q = m * cp * (T2 - T1)
t = Q / (eta * P)
print(f"Energy = {Q/1e6:.1f} MJ")
print(f"Ideal heating time = {t/60:.0f} min")
```

**Output**

```plaintext
Energy = 125.4 MJ
Ideal heating time = 77 min
```

#### Ideal Gas and Common Processes

$$pV=nRT=mR_sT,\qquad R_s=\frac{R_u}{M},\quad R_u=8.314\ \text{J/(mol·K)}$$



$$c_p-c_v=R_s,\qquad \gamma=\frac{c_p}{c_v}$$

| Process | Condition | Relation | Work $W_{by}$ |
| --- | --- | --- | --- |
| Isobaric | $p$ constant | $V/T$ constant | $p\,\Delta V$ |
| Isochoric | $V$ constant | $p/T$ constant | 0 |
| Isothermal | $T$ constant | $pV$ constant | $nRT\ln(V_2/V_1)$ |
| Adiabatic (reversible) | $Q=0$ | $pV^\gamma$ constant; $TV^{\gamma-1}$ constant | $\dfrac{p_1V_1-p_2V_2}{\gamma-1}$ |
| Polytropic | $pV^n$ constant |  | $\dfrac{p_1V_1-p_2V_2}{n-1}$ |

**Example: compressed-air temperature rise.** Air ($\gamma=1.4$) compressed adiabatically from 1 bar and 293 K to 7 bar:

$$T_2=T_1\left(\frac{p_2}{p_1}\right)^{(\gamma-1)/\gamma}=293\times7^{0.2857}\approx510\ \text{K}\ (\approx237\ ^\circ\text{C})$$

This is why compressors need intercoolers and aftercoolers, and why compressed-air systems reject significant heat.

---

### Second Law of Thermodynamics

#### Statements and Consequences

- **Clausius:** heat does not flow spontaneously from cold to hot.
- **Kelvin–Planck:** no cyclic device can convert heat entirely into work while exchanging heat with a single reservoir.
- Real processes generate entropy; reversible processes are idealized limits.

**Entropy** for a reversible process: $dS=\dfrac{\delta Q_{rev}}{T}$. The **Clausius inequality** and entropy balance:

$$\Delta S_{sys}+\Delta S_{surr}=S_{gen}\ge0$$

**Entropy change of an ideal gas:**

$$\Delta s=c_p\ln\frac{T_2}{T_1}-R_s\ln\frac{p_2}{p_1}$$

**Incompressible liquid or solid:** $\Delta s=c\ln(T_2/T_1)$.

**Example: irreversibility of heat conduction.** Heat $Q=1000$ J flows from a 400 K reservoir to a 300 K reservoir:

$$S_{gen}=\frac{Q}{300}-\frac{Q}{400}=3.33-2.50=0.83\ \text{J/K}>0$$

The positive result confirms the process is irreversible and matches the physical direction of heat flow.

#### Heat Engines, Refrigerators, and Heat Pumps

| Device | Performance measure | Carnot limit |
| --- | --- | --- |
| Heat engine | $\eta=\dfrac{W}{Q_H}$ | $\eta_C=1-\dfrac{T_C}{T_H}$ |
| Refrigerator | $COP_R=\dfrac{Q_C}{W}$ | $\dfrac{T_C}{T_H-T_C}$ |
| Heat pump | $COP_{HP}=\dfrac{Q_H}{W}$ | $\dfrac{T_H}{T_H-T_C}$ |

Temperatures are absolute. Real machines reach a fraction of the Carnot limit; the actual value depends on the working fluid, components, and operating conditions.

```python
def carnot_eff(Th, Tc): return 1 - Tc/Th
def cop_hp(Th, Tc):     return Th/(Th - Tc)
def cop_ref(Th, Tc):    return Tc/(Th - Tc)

Th, Tc = 573.15, 303.15   # 300 C source, 30 C sink
print(f"Carnot efficiency = {carnot_eff(Th, Tc)*100:.1f} %")
print(f"Carnot COP heat pump (35C sink from 5C source) = {cop_hp(308.15, 278.15):.1f}")
print(f"Carnot COP refrigerator (-10C evap, 35C cond) = {cop_ref(308.15, 263.15):.1f}")
```

**Output**

```plaintext
Carnot efficiency = 47.1 %
Carnot COP heat pump (35C sink from 5C source) = 10.3
Carnot COP refrigerator (-10C evap, 35C cond) = 5.8
```

#### Exergy

**Exergy** is the maximum useful work obtainable as a system comes into equilibrium with the environment (temperature $T_0$). For heat $Q$ available at temperature $T$:

$$X_Q=Q\left(1-\frac{T_0}{T}\right)$$

Exergy destruction equals $T_0S_{gen}$. Exergy analysis identifies where energy quality is lost (for example, throttling and heat transfer across large temperature differences), which supports energy-efficiency programs in plants.

---

### Thermodynamic Cycles and Refrigeration

#### Power Cycles

| Cycle | Working fluid | Processes | Application |
| --- | --- | --- | --- |
| Rankine | Water/steam (or organic fluids in ORC) | Pump, boiler, turbine, condenser | Power plants, waste-heat recovery |
| Brayton | Gas (air) | Compressor, combustor/heater, turbine | Gas turbines |
| Otto / Diesel | Air-fuel mixture | Compression, combustion, expansion | Engines, generators |
| Stirling | Gas | Isothermal and isochoric steps with regeneration | Niche and cryocoolers |

**Ideal Rankine efficiency** rises with boiler pressure and temperature and falls with condenser pressure; reheating and regeneration improve it. **Ideal Brayton efficiency:**

$$\eta=1-\frac{1}{r_p^{(\gamma-1)/\gamma}}$$

with pressure ratio $r_p$.

#### Vapor-Compression Refrigeration and Heat Pumps

Four components form the cycle: **compressor**, **condenser**, **expansion valve**, **evaporator**.

```mermaid
flowchart LR
    EV[Evaporator: absorbs Q_C at low T] --> CP[Compressor: work input W]
    CP --> CD[Condenser: rejects Q_H at high T]
    CD --> XV[Expansion valve: throttling, h constant]
    XV --> EV
```

Energy balance for the cycle: $Q_H=Q_C+W$. Real coefficient of performance $COP=Q_C/W$ is computed from refrigerant enthalpies (from property tables or software such as CoolProp):

$$COP_R=\frac{h_1-h_4}{h_2-h_1}$$

with state 1 at the evaporator outlet, 2 at the compressor outlet, and 4 at the evaporator inlet (equal to the condenser-outlet enthalpy $h_3$ because throttling is isenthalpic).

**Psychrometrics (HVAC):** humid-air processes (heating, cooling, dehumidification, evaporative cooling) are analyzed using humidity ratio, relative humidity, dew point, and enthalpy; cooling coils must cool below the dew point to remove moisture. Data-center and cleanroom CPS depend on these calculations for setpoint control.

---

### Heat Transfer Modes

```mermaid
flowchart TD
    HT[Heat transfer] --> CD[Conduction: molecular / lattice transfer in solids and stationary fluids]
    HT --> CV[Convection: fluid motion plus conduction]
    HT --> RD[Radiation: electromagnetic waves, no medium needed]
    CV --> FC[Forced: fans, pumps]
    CV --> NC[Natural: buoyancy driven]
    CV --> PC[Phase change: boiling, condensation]
```

#### Conduction

**Fourier's law:**

$$q''=-k\frac{dT}{dx},\qquad \dot Q=-kA\frac{dT}{dx}$$

**Plane wall** (thickness $L$, area $A$, steady, constant $k$):

$$\dot Q=\frac{kA}{L}(T_1-T_2)=\frac{T_1-T_2}{R_{cond}},\qquad R_{cond}=\frac{L}{kA}$$

**Cylindrical shell** (length $\ell$, inner radius $r_1$, outer radius $r_2$):

$$\dot Q=\frac{2\pi k\ell\,(T_1-T_2)}{\ln(r_2/r_1)},\qquad R_{cyl}=\frac{\ln(r_2/r_1)}{2\pi k\ell}$$

**Spherical shell:** $R_{sph}=\dfrac{1}{4\pi k}\left(\dfrac{1}{r_1}-\dfrac{1}{r_2}\right)$.

**Representative thermal conductivities** (room temperature, approximate; check datasheets):

| Material | $k$ (W/(m·K)) | Use |
| --- | --- | --- |
| Copper | ~400 | Heat spreaders, windings, busbars |
| Aluminum | ~200 (alloys vary, ~120–235) | Heat sinks, housings |
| Carbon steel | ~45–55 | Structures, shafts |
| Stainless steel | ~15 | Process piping |
| Silicon | ~150 | Semiconductor dies |
| Thermal interface material (grease/pad) | ~1–10 | Die-to-heatsink contact |
| Mineral wool / polymer foam insulation | ~0.03–0.05 | Piping and tank insulation |
| Air (still) | ~0.026 | Gaps, insulation cavities |
| Water | ~0.6 | Coolants |

**Contact resistance** between surfaces adds a thermal resistance per unit area that depends on roughness, pressure, and interface materials; it is often significant in electronics and motor assemblies.

**Heat generation and the heat conduction equation.** For a solid with volumetric generation $\dot q_v$ (W/m³):

$$\rho c\frac{\partial T}{\partial t}=\nabla\cdot(k\nabla T)+\dot q_v$$

For a long cylindrical conductor (radius $r_0$, current-carrying, uniform generation), the centerline-to-surface temperature difference is

$$T_0-T_s=\frac{\dot q_v r_0^2}{4k}$$

**Fins (extended surfaces):** fins enlarge convective area. For a straight fin of uniform cross-section with an adiabatic tip:

$$\dot Q_{fin}=\sqrt{hPkA_c}\,\theta_b\tanh(mL),\qquad m=\sqrt{\frac{hP}{kA_c}},\quad \theta_b=T_b-T_\infty$$

**Fin efficiency** $\eta_f=\dfrac{\tanh(mL)}{mL}$ decreases as fins get longer; there is a diminishing return on fin length.

#### Convection

**Newton's law of cooling:**

$$\dot Q=hA\,(T_s-T_\infty),\qquad R_{conv}=\frac{1}{hA}$$

The heat-transfer coefficient $h$ depends on fluid properties, velocity, geometry, and surface conditions, and is found from dimensionless correlations.

**Dimensionless numbers**

| Number | Definition | Meaning |
| --- | --- | --- |
| Reynolds | $Re=\dfrac{\rho vL}{\mu}$ | Inertial to viscous forces; laminar or turbulent |
| Prandtl | $Pr=\dfrac{\mu c_p}{k}$ | Momentum to thermal diffusivity |
| Nusselt | $Nu=\dfrac{hL}{k}$ | Convective to conductive heat transfer |
| Grashof | $Gr=\dfrac{g\beta\Delta T L^3}{\nu^2}$ | Buoyancy to viscous forces |
| Rayleigh | $Ra=Gr\cdot Pr$ | Natural-convection regime |
| Biot | $Bi=\dfrac{hL_c}{k}$ | Internal conduction resistance vs. surface convection |
| Fourier | $Fo=\dfrac{\alpha t}{L_c^2}$ | Dimensionless time for conduction |

**Representative correlations** (valid only in the stated ranges; several variants exist in the literature):

- **Turbulent flow in a smooth pipe (Dittus–Boelter):** $Nu=0.023\,Re^{0.8}Pr^{n}$ with $n=0.4$ for heating and $0.3$ for cooling, valid for $Re\gtrsim10{,}000$ and $0.6\le Pr\le160$.
- **Fully developed laminar pipe flow:** $Nu\approx3.66$ (constant wall temperature) or $4.36$ (constant heat flux).
- **Flat plate, laminar (average):** $Nu_L=0.664\,Re_L^{1/2}Pr^{1/3}$ for $Re_L<5\times10^5$.
- **Natural convection from a vertical plate (Churchill–Chu):** $Nu=\left\{0.825+\dfrac{0.387\,Ra^{1/6}}{\left[1+(0.492/Pr)^{9/16}\right]^{8/27}}\right\}^2$.

**Typical ranges of $h$ (order of magnitude):**

| Situation | $h$ (W/(m²·K)) |
| --- | --- |
| Natural convection, gases | 2–25 |
| Forced convection, gases | 25–250 |
| Forced convection, liquids | 100–20,000 |
| Boiling and condensation | 2,500–100,000 |

**Example: cooling a motor housing with forced air.** A fan-cooled surface of $0.15\ \text{m}^2$ at 70 °C with $h=40$ W/(m²·K) and 25 °C air:

$$\dot Q=hA\Delta T=40\times0.15\times45=270\ \text{W}$$

```python
import numpy as np

# Internal turbulent flow of water in a tube (Dittus-Boelter, heating)
rho, mu, cp, k = 995.0, 0.8e-3, 4180.0, 0.62   # approx. water at ~30 C
D, v = 0.02, 1.5                               # m, m/s
Re = rho*v*D/mu
Pr = mu*cp/k
Nu = 0.023 * Re**0.8 * Pr**0.4
h = Nu*k/D
print(f"Re = {Re:,.0f}, Pr = {Pr:.2f}, Nu = {Nu:.0f}")
print(f"h = {h:,.0f} W/(m^2 K)")
```

**Output**

```plaintext
Re = 37,313, Pr = 5.39, Nu = 214
h = 6,637 W/(m^2 K)
```

**Pressure drop and pumping power** accompany convection design: $\Delta p=f\dfrac{\ell}{D}\dfrac{\rho v^2}{2}$ (Darcy–Weisbach) and $P_{pump}=\dfrac{\dot V\,\Delta p}{\eta_{pump}}$. Higher velocity raises $h$ but raises pumping power much faster, so cooling design optimizes the trade-off.

**Boiling and condensation:** boiling regimes (natural convection, nucleate, transition, film) are described by the boiling curve; the **critical heat flux** marks the peak of nucleate boiling, beyond which a vapor film forms and surface temperature can rise sharply (burnout). Heat pipes and vapor chambers exploit evaporation and condensation to move heat with small temperature differences.

#### Radiation

**Stefan–Boltzmann law** for a surface with emissivity $\varepsilon$ at absolute temperature $T$:

$$q''=\varepsilon\sigma T^4,\qquad \sigma=5.670\times10^{-8}\ \text{W/(m}^2\text{K}^4)$$

**Net exchange** between a small gray surface (area $A$, temperature $T_s$, emissivity $\varepsilon$) and large surroundings at $T_{sur}$:

$$\dot Q=\varepsilon\sigma A\left(T_s^4-T_{sur}^4\right)$$

A **linearized radiation coefficient** $h_r=\varepsilon\sigma(T_s+T_{sur})(T_s^2+T_{sur}^2)$ lets radiation be combined with convection. **View factors** $F_{ij}$ describe the geometric fraction of radiation leaving surface $i$ that reaches surface $j$; reciprocity $A_iF_{ij}=A_jF_{ji}$ and summation $\sum_jF_{ij}=1$ apply.

| Surface | Typical emissivity |
| --- | --- |
| Polished metal | 0.03–0.10 |
| Oxidized metal | 0.6–0.9 |
| Painted surfaces, most non-metals | 0.85–0.95 |
| Black anodized aluminum | ~0.8–0.9 |

**Example:** a 0.5 m² surface at 400 K, $\varepsilon=0.9$, in 300 K surroundings:

```python
sigma, eps, A = 5.670e-8, 0.9, 0.5
Ts, Tsur = 400.0, 300.0
Q = eps*sigma*A*(Ts**4 - Tsur**4)
print(f"Radiative loss = {Q:.0f} W")
```

**Output**

```plaintext
Radiative loss = 446 W
```

Radiation dominates at high temperature (furnaces, kilns, heat treatment, hot process surfaces) and matters even near ambient temperature for surfaces with low convection. **Non-contact temperature measurement** (pyrometers, infrared cameras) relies on this emission and requires emissivity correction; a wrong emissivity setting is a common source of measurement error. **Radiation shields** (low-emissivity layers) reduce net radiative exchange.

#### Combined Modes and Overall Heat Transfer Coefficient

For series layers, thermal resistances add:

$$R_{tot}=\sum R_i,\qquad \dot Q=\frac{\Delta T}{R_{tot}},\qquad U=\frac{1}{R_{tot}A}$$

**Example: insulated pipe.** A steel pipe carrying hot fluid, insulated, losing heat to ambient air by convection; the series resistance combines inner convection, pipe-wall conduction, insulation conduction, and outer convection (plus radiation via $h_r$).

```python
import numpy as np

# Heat loss per metre of an insulated steel pipe (assumed data)
L = 1.0
r1, r2, r3 = 0.025, 0.030, 0.080      # inner, steel outer, insulation outer (m)
k_steel, k_ins = 45.0, 0.04
h_in, h_out = 1500.0, 12.0            # W/m2K (h_out includes radiation)
T_fluid, T_amb = 120.0, 20.0

R_in   = 1/(h_in*2*np.pi*r1*L)
R_wall = np.log(r2/r1)/(2*np.pi*k_steel*L)
R_ins  = np.log(r3/r2)/(2*np.pi*k_ins*L)
R_out  = 1/(h_out*2*np.pi*r3*L)
R_tot  = R_in + R_wall + R_ins + R_out
Q = (T_fluid - T_amb)/R_tot
print(f"R_ins = {R_ins:.3f} K/W (dominant), R_total = {R_tot:.3f} K/W")
print(f"Heat loss = {Q:.0f} W per metre")
```

**Output**

```plaintext
R_ins = 3.903 K/W (dominant), R_total = 4.185 K/W
Heat loss = 24 W per metre
```

Insulation dominates the resistance. A **critical radius of insulation** $r_{cr}=k_{ins}/h_{out}$ exists for small pipes and wires: adding insulation below this radius can increase heat loss because outer surface area grows faster than conductive resistance; for the pipe above, $r_{cr}\approx0.04/12=3.3$ mm, well below the pipe radius, so insulation always reduces heat loss.

---

### Transient Heat Transfer and Lumped Models

#### Lumped Capacitance Method

If internal conduction resistance is small compared with surface convection, the body is approximately isothermal. The criterion is

$$Bi=\frac{hL_c}{k}<0.1,\qquad L_c=\frac{V}{A_s}$$

Energy balance:

$$\rho V c\frac{dT}{dt}=-hA_s\,(T-T_\infty)\;\Rightarrow\;\frac{T(t)-T_\infty}{T_0-T_\infty}=e^{-t/\tau},\qquad \tau=\frac{\rho Vc}{hA_s}=R_{th}C_{th}$$

The response reaches about 63.2% of its total change after $\tau$ and settles after roughly $4$–$5\tau$.

**Example: sensor response time.** A thermocouple bead ($\rho=8900$ kg/m³, $c=390$ J/(kg·K), diameter 1 mm) in air with $h=50$ W/(m²·K):

```python
import numpy as np

rho, c, D, h = 8900.0, 390.0, 1e-3, 50.0
V = np.pi*D**3/6
A = np.pi*D**2
tau = rho*V*c/(h*A)
print(f"Time constant tau = {tau:.2f} s")
print(f"~99% settling = {4.6*tau:.1f} s")
```

**Output**

```plaintext
Time constant tau = 11.57 s
~99% settling = 53.2 s
```

A sensor in still air responds slowly; response time improves with smaller mass, higher $h$ (airflow), or thermowell design tradeoffs (a protective well adds mass and resistance, slowing response).

#### Semi-Infinite Solid and Fourier Number

For $Bi>0.1$ or short times, temperature gradients inside the body matter. The characteristic penetration depth after time $t$ is $\delta\approx\sqrt{\alpha t}$ (thermal diffusivity $\alpha=k/(\rho c)$). For a semi-infinite solid with a suddenly imposed surface temperature $T_s$:

$$\frac{T(x,t)-T_s}{T_i-T_s}=\operatorname{erf}\!\left(\frac{x}{2\sqrt{\alpha t}}\right)$$

For plates, cylinders, and spheres, one-term series solutions (Heisler charts) apply when $Fo>0.2$.

#### Numerical Solution: 1D Transient Conduction

**Explicit finite-difference scheme (FTCS):**

$$T_i^{n+1}=T_i^n+Fo\,\left(T_{i+1}^n-2T_i^n+T_{i-1}^n\right),\qquad Fo=\frac{\alpha\Delta t}{\Delta x^2}\le\frac12\ \text{(stability)}$$

```python
import numpy as np

# Steel plate 20 mm thick, both faces suddenly held at 100 C, initial 20 C
alpha = 45.0/(7800*490)             # m2/s
Lx, N = 0.02, 41
dx = Lx/(N-1)
dt = 0.4*dx**2/alpha                # Fo = 0.4 < 0.5
T = np.full(N, 20.0)
T[0] = T[-1] = 100.0

t = 0.0
while T[N//2] < 99.0 and t < 60:
    Tn = T.copy()
    T[1:-1] = Tn[1:-1] + alpha*dt/dx**2*(Tn[2:] - 2*Tn[1:-1] + Tn[:-2])
    t += dt
print(f"Centerline reaches 99 C after ~{t:.1f} s (Fo = {alpha*t/(Lx/2)**2:.2f})")
```

Implicit methods (backward Euler, Crank–Nicolson) remove the stability restriction and are used in production thermal simulation; results depend on mesh and time-step choices, so check convergence.

---

### Thermal Circuit Models for Electronics, Motors, and Drives

Steady state: heat flow $\dot Q$ (W) is the "current", temperature difference $\Delta T$ (K) the "voltage", and thermal resistance $R_{th}$ (K/W) the "resistance". Transient: thermal capacitance $C_{th}=mc$ (J/K) stores energy.

| Thermal | Electrical analog |
| --- | --- |
| Temperature $T$ | Voltage |
| Heat flow $\dot Q$ | Current |
| Thermal resistance $R_{th}$ | Resistance |
| Thermal capacitance $C_{th}$ | Capacitance |
| Ambient (fixed temperature) | Ground/voltage source |

**Junction temperature of a power semiconductor:**

$$T_j=T_a+P_d\left(R_{\theta jc}+R_{\theta cs}+R_{\theta sa}\right)$$

with junction-to-case, case-to-sink (interface), and sink-to-ambient resistances. The maximum junction temperature (commonly 125–175 °C for silicon devices, higher for SiC/GaN by datasheet) sets the allowable dissipation.

**Transient thermal impedance** $Z_{th}(t)$ (from datasheet curves, often modeled as a Foster or Cauer RC network) is used for pulsed loads: for short pulses the effective resistance is lower because the thermal mass absorbs heat.

```python
import numpy as np

# Heatsink selection for a power stage
Pd = 35.0                   # W dissipated
Ta = 45.0                   # C ambient inside cabinet
Tj_max, margin = 150.0, 0.8
R_jc, R_cs = 0.8, 0.3       # K/W (datasheet + interface, assumed)
Tj_allow = Ta + margin*(Tj_max - Ta)
R_sa_max = (Tj_allow - Ta)/Pd - R_jc - R_cs
print(f"Allowed junction temperature = {Tj_allow:.0f} C")
print(f"Required heat sink R_sa <= {R_sa_max:.2f} K/W")

# Transient: heatsink warm-up, tau = R*C
C_th = 400.0                # J/K (assumed heatsink + case mass)
R_sa = 1.5
tau = R_sa*C_th
t = np.array([0.5, 1, 2, 3, 5])*tau
Tsink = Ta + Pd*R_sa*(1 - np.exp(-t/tau))
for ti, Ti in zip(t, Tsink):
    print(f"t = {ti/60:5.1f} min -> heatsink = {Ti:5.1f} C")
```

**Motor thermal model:** a two-node model (winding and housing) with copper-loss input $I^2R(T)$ is common in servo drives, where resistance rises with temperature ($R=R_0[1+\alpha_{cu}(T-T_0)]$, $\alpha_{cu}\approx0.0039$/K); drives estimate winding temperature from this model and current (I²t protection), supplemented by embedded PTC/NTC/PT1000 sensors.

$$C_w\dot T_w=I^2R(T_w)-\frac{T_w-T_h}{R_{wh}},\qquad C_h\dot T_h=\frac{T_w-T_h}{R_{wh}}-\frac{T_h-T_a}{R_{ha}}$$

**Duty cycles:** continuous rating is set by steady-state temperature; short overloads are allowed because the thermal time constant (minutes for small motors, longer for large machines) exceeds the overload duration. The RMS current over a cycle indicates thermal loading, since heating is proportional to $I^2$.

**Battery thermal management:** cell heat generation $\dot Q\approx I^2R_{int}+I\,T\frac{dU_{oc}}{dT}$ (irreversible plus reversible parts); performance, aging, and safety (thermal runaway) depend on keeping cells within a narrow temperature window and limiting gradients across the pack, using air, liquid cold plates, or phase-change materials. Safety limits come from cell datasheets and applicable standards.

---

### Heat Exchangers

| Type | Flow arrangement | Notes |
| --- | --- | --- |
| Double pipe | Parallel or counterflow | Simple, small duties |
| Shell-and-tube | Baffled shell with tube bundle | Most common in process industry |
| Plate (gasketed, brazed) | Thin corrugated plates | High $U$, compact, fouling-sensitive |
| Finned-tube / compact | Gas on finned side | Air coolers, radiators, coils |
| Regenerator | Alternating hot/cold flow through a matrix | Heat recovery |

**Log-mean temperature difference (LMTD) method:**

$$\dot Q=UA\,\Delta T_{lm},\qquad \Delta T_{lm}=\frac{\Delta T_1-\Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$$

For counterflow: $\Delta T_1=T_{h,in}-T_{c,out}$, $\Delta T_2=T_{h,out}-T_{c,in}$. Counterflow gives the largest $\Delta T_{lm}$ for given terminal temperatures. Multipass and crossflow exchangers use a correction factor $F<1$.

**Energy balance on each stream:**

$$\dot Q=\dot m_hc_{p,h}(T_{h,in}-T_{h,out})=\dot m_cc_{p,c}(T_{c,out}-T_{c,in})$$

**Effectiveness–NTU method** (useful when outlet temperatures are unknown):

$$\varepsilon=\frac{\dot Q}{\dot Q_{max}},\quad \dot Q_{max}=C_{min}(T_{h,in}-T_{c,in}),\quad NTU=\frac{UA}{C_{min}},\quad C_r=\frac{C_{min}}{C_{max}}$$

For counterflow:

$$\varepsilon=\frac{1-e^{-NTU(1-C_r)}}{1-C_re^{-NTU(1-C_r)}}\quad(C_r<1)$$

**Fouling** adds resistance $R_f''$ (deposits, scale, biofilm), which lowers $U$ over time; $\dfrac{1}{U}=\dfrac{1}{h_i}+R_{f,i}''+\dfrac{t_w}{k_w}+R_{f,o}''+\dfrac{1}{h_o}$ (plane-wall approximation). Monitoring $UA$ from measured flows and temperatures is a standard predictive-maintenance indicator for fouling.

```python
import numpy as np

# Counterflow exchanger sizing and fouling monitoring (assumed data)
mh, cph, Thi, Tho = 2.0, 4180.0, 90.0, 60.0    # hot water
mc, cpc, Tci      = 3.0, 4180.0, 20.0          # cold water
Q = mh*cph*(Thi - Tho)
Tco = Tci + Q/(mc*cpc)
dT1, dT2 = Thi - Tco, Tho - Tci
dTlm = (dT1 - dT2)/np.log(dT1/dT2)
U = 1200.0
A = Q/(U*dTlm)
print(f"Q = {Q/1e3:.0f} kW, cold outlet = {Tco:.1f} C")
print(f"LMTD = {dTlm:.1f} K, required area = {A:.2f} m^2")

# Effective UA from later measurement (fouled): lower Q at same temperatures
Q_meas = 220e3
UA_now = Q_meas/dTlm
print(f"UA design = {U*A/1e3:.2f} kW/K, UA measured = {UA_now/1e3:.2f} kW/K "
      f"({UA_now/(U*A)*100:.0f} % of design)")
```

**Output**

```plaintext
Q = 251 kW, cold outlet = 40.0 C
LMTD = 40.0 K, required area = 5.23 m^2
UA design = 6.27 kW/K, UA measured = 5.50 kW/K (88 % of design)
```

A falling $UA$ trend against a clean baseline indicates fouling and can trigger cleaning schedules based on condition rather than fixed intervals.

---

### Fluid Flow Fundamentals for Thermal Systems

**Mass and energy conservation in pipes:** $\dot m=\rho vA$ constant. **Bernoulli** (steady, incompressible, inviscid, along a streamline): $p+\tfrac12\rho v^2+\rho gz=\text{const}$; real systems add friction losses through the **Darcy–Weisbach** equation and minor-loss coefficients ($\Delta p=K\tfrac12\rho v^2$).

**Flow regimes:** laminar for $Re<\sim2300$, turbulent for $Re\gtrsim4000$ in pipes, with a transitional range. Friction factor for laminar flow: $f=64/Re$; for turbulent flow use the Colebrook or Haaland correlation with relative roughness.

**Pump and system curves:** the operating point is where the pump head curve intersects the system curve ($H_{sys}=H_{static}+K_{sys}\dot V^2$). **Affinity laws** for centrifugal pumps and fans with speed $N$:

$$\dot V\propto N,\qquad H\propto N^2,\qquad P\propto N^3$$

which explains large energy savings from variable-speed drives on pumps and fans (a 20% speed reduction gives roughly 49% less shaft power in an ideal case, assuming a system without significant static head).

**Thermal energy transport by fluid:** $\dot Q=\dot m\,c_p\,\Delta T=\rho\dot Vc_p\Delta T$; a coolant flow requirement follows directly from the heat load and permitted temperature rise.

```python
rho, cp = 1000.0, 4180.0       # water
Q_load = 5000.0                # W to be removed
dT = 5.0                       # K allowed coolant rise
mdot = Q_load/(cp*dT)
Vdot_lpm = mdot/rho*1000*60
print(f"Mass flow = {mdot:.3f} kg/s = {Vdot_lpm:.1f} L/min")
```

**Output**

```plaintext
Mass flow = 0.239 kg/s = 14.4 L/min
```

---

### Thermal Effects on Mechanical and Electrical Systems

| Effect | Relation | CPS consequence |
| --- | --- | --- |
| Thermal expansion | $\Delta L=\alpha L\Delta T$ | Machine-axis drift, bearing preload change, thermal error compensation |
| Thermal stress (constrained) | $\sigma=E\alpha\Delta T$ | Cracking, buckling, joint loosening |
| Resistivity change | $R=R_0[1+\alpha(T-T_0)]$ | Copper loss and sensor readings vary with temperature |
| Semiconductor leakage and $V_{th}$ drift | Strongly temperature dependent | Analog offset, reduced switching performance at high temperature |
| Component life (Arrhenius model) | $\text{Life}\propto e^{E_a/(kT)}$ | Roughly a factor of 2 reduction for each 10 K rise as a rule of thumb (varies by mechanism and component) |
| Lubricant viscosity change | Viscosity falls with temperature | Bearing and gearbox film thickness, friction |
| Sensor drift | Sensitivity and offset vary with temperature | Compensation needed in precision measurement |
| Condensation | Surface below dew point | Corrosion and short circuits in cabinets |

**Enclosure and cabinet cooling:** the required cooling power is $\dot Q_{cool}=\dot Q_{internal}-kA_{enc}(T_{int}-T_{amb})$ where $k$ is the enclosure heat-transfer coefficient (roughly a few W/(m²·K) for painted sheet steel); filter-fan units, heat exchangers, or air conditioners are selected against the heat load and ambient extremes, and internal air circulation avoids hot spots.

---

### Temperature Measurement and Thermal Sensing in CPS

| Sensor | Principle | Range (typical) | Accuracy / notes |
| --- | --- | --- | --- |
| RTD (Pt100/Pt1000) | Resistance of platinum, $R=R_0(1+AT+BT^2)$ | −200 to +850 °C | High accuracy and stability; needs excitation and lead-wire compensation (3- or 4-wire) |
| Thermocouple (types K, J, T, N, S) | Seebeck voltage between dissimilar metals | −270 to >1700 °C | Rugged, fast, needs cold-junction compensation, lower accuracy |
| Thermistor (NTC/PTC) | Semiconductor resistance | −50 to ~150 °C | High sensitivity, nonlinear, embedded in motors and batteries |
| IC sensors (digital) | Silicon bandgap | −55 to ~150 °C | Easy interface (I²C, SPI), limited range |
| Infrared thermometer / camera | Radiated power | Wide | Non-contact; needs emissivity setting and clear optical path |
| Fiber-optic (FBG, distributed) | Optical wavelength/scattering shift | Wide | Immune to EMI; distributed sensing along cables and pipelines |

**NTC thermistor Steinhart–Hart / beta model:**

$$\frac{1}{T}=\frac{1}{T_0}+\frac{1}{\beta}\ln\frac{R}{R_0}$$

```python
import numpy as np

def ntc_temp_c(R, R0=10e3, T0=298.15, beta=3950.0):
    T = 1.0/(1.0/T0 + np.log(R/R0)/beta)
    return T - 273.15

def pt100_temp_c(R):
    # Callendar-Van Dusen for T >= 0 C: R = R0 (1 + A T + B T^2)
    R0, A, B = 100.0, 3.9083e-3, -5.775e-7
    return (-A + np.sqrt(A*A - 4*B*(1 - R/R0)))/(2*B)

print(f"NTC 10k beta=3950 at 4.4 kOhm -> {ntc_temp_c(4.4e3):.1f} C")
print(f"Pt100 at 119.40 Ohm -> {pt100_temp_c(119.40):.1f} C")
```

**Output**

```plaintext
NTC 10k beta=3950 at 4.4 kOhm -> 46.6 C
Pt100 at 119.40 Ohm -> 50.0 C
```

**Measurement issues:** self-heating of RTDs and thermistors by excitation current; lead-wire resistance (use 3/4-wire); cold-junction error for thermocouples; conduction error along a probe stem (immersion depth); radiation error in air measurements; sensor response time (time constant of the probe plus thermowell); calibration and drift. Where accuracy matters, follow calibration standards and traceability requirements.

**Thermal management as a control problem:** temperature loops have long time constants and often significant dead time. PID control with anti-windup is standard; on/off control with hysteresis is used for simple heating and cooling; cascade control (fast inner loop on a secondary variable such as jacket temperature, slow outer loop on product temperature) improves disturbance rejection. Feedforward compensation from measured flow or load improves performance.

```mermaid
flowchart LR
    SP[Temperature setpoint] --> PID[Outer PID: process temperature]
    PID --> PID2[Inner PID: jacket / heater temperature]
    PID2 --> ACT[Actuator: heater SSR, valve, VFD fan]
    ACT --> PROC[Thermal process: tank, motor, cabinet]
    PROC --> S1[Sensor: process temperature]
    PROC --> S2[Sensor: jacket temperature]
    S1 --> PID
    S2 --> PID2
    DIST[Disturbances: load, ambient, inflow] -.-> PROC
```

---

### Thermal Modeling and Digital Twins

| Model level | Description | Typical use |
| --- | --- | --- |
| Lumped RC network | Few nodes, ODEs solved in real time | Drive and motor protection, embedded estimation, digital twin core |
| 1D distributed | Pipes, heat exchangers, layered walls | Process simulation, HVAC |
| CFD / finite-element thermal | 2D/3D field solution of conduction, convection, radiation | Detailed design, hot-spot analysis, validation |
| Reduced-order model (ROM) | Compressed from CFD/FEM via POD or state-space fitting | Real-time twins with field-level fidelity |
| Data-driven / hybrid | Identified or learned models combined with physics | Anomaly detection, remaining-life prediction |

**Parameter identification:** thermal resistances and capacitances are fitted by exciting the system with a known heat input (power step) and recording temperature response; the step response of a first-order system yields $R_{th}=\Delta T_{ss}/P$ and $\tau=R_{th}C_{th}$ (time to 63.2% of the final rise).

```python
import numpy as np

# Identify first-order thermal parameters from a step test (synthetic data)
P = 40.0                                   # W step
t = np.linspace(0, 1800, 181)
R_true, tau_true, Ta = 0.9, 420.0, 25.0
T = Ta + P*R_true*(1 - np.exp(-t/tau_true)) + np.random.default_rng(0).normal(0, 0.05, t.size)

dT_ss = T[-20:].mean() - Ta
R_est = dT_ss / P
y = np.log(np.clip(1 - (T - Ta)/dT_ss, 1e-6, None))
mask = (t > 0) & (t < 600)
slope = np.polyfit(t[mask], y[mask], 1)[0]
tau_est = -1/slope
print(f"R_th = {R_est:.2f} K/W (true {R_true}), tau = {tau_est:.0f} s (true {tau_true:.0f})")
print(f"C_th = {tau_est/R_est:.0f} J/K")
```

**Digital-twin uses:** virtual sensing (estimating winding or junction temperature that cannot be measured directly), overload protection with a thermal model, remaining-useful-life estimation from temperature history (accumulated Arrhenius-weighted damage), energy optimization of chillers and pumps, and what-if analysis of layout or ambient changes. Model errors (uncertain $h$, contact resistances, airflow) are typically the largest uncertainty, so combine models with measurements through state estimators (Kalman-type observers) where possible.

---

### Energy Efficiency and Sustainability in Industry 4.0

| Measure | Principle |
| --- | --- |
| Waste-heat recovery | Recover heat from exhaust, compressed-air aftercoolers, chillers; exergy-based prioritization |
| Insulation and leak repair | Reduce conduction and convection losses; steam trap maintenance |
| Variable-speed drives on pumps and fans | Cubic power law of the affinity relations |
| Heat pumps | COP of 3–5 typical (depends on lift); electrify low-temperature heat |
| Combined heat and power (CHP) | Use rejected heat from generation |
| Process integration (pinch analysis) | Match hot and cold streams to minimize external heating and cooling |
| Predictive control | Use forecasts (weather, production plan) to preheat/precool efficiently |
| Energy monitoring | Metering of thermal energy $\dot Q=\dot mc_p\Delta T$ per line or machine for benchmarking |

Efficiency gains reported in practice depend heavily on the plant, so quantify with measured baselines rather than rules of thumb.

---

### Safety and Practical Considerations

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| Burns | Hot surfaces, steam, hot fluid | Insulation, guards, touch-temperature limits, warning labels |
| Overpressure | Heating of closed volumes, boiler faults | Pressure relief valves, rupture discs, pressure-equipment standards |
| Thermal runaway (batteries, exothermic reactions) | Self-accelerating heat generation | Monitoring, limits, cooling, venting, safety interlocks |
| Fire and overheating in electrical cabinets | Loose connections, overloaded components, blocked airflow | Thermography inspections, temperature monitoring, adequate clearances |
| Legionella and biofouling | Warm stagnant water | Temperature control and treatment programs |
| Freezing | Water in pipes at low ambient temperature | Trace heating, drainage, glycol mixtures |
| Thermal shock | Rapid temperature change | Ramp-rate limits |
| Hot restarts and cooldown | Stored thermal energy | Lockout, cooldown interlocks |

Safety instrumented functions (over-temperature trips) should be independent of the basic process control loop and designed to applicable functional-safety standards (for example IEC 61511 for process industries and IEC 61508 generally); pressure equipment and boilers follow jurisdictional codes.

---

### Worked End-to-End Example: Thermal Design of a Servo Drive Cabinet

**Requirement:** a sealed steel enclosure (external area 2.4 m², painted) houses three servo drives dissipating 120 W each and a power supply dissipating 90 W. Ambient reaches 40 °C; internal air must stay below 55 °C.

**Step 1 — Heat load.**

$$\dot Q_{int}=3\times120+90=450\ \text{W}$$

**Step 2 — Passive dissipation through the walls** (assumed effective coefficient $k_{enc}=5.5$ W/(m²·K)):

$$\dot Q_{wall}=k_{enc}A\,(T_{int}-T_{amb})=5.5\times2.4\times15=198\ \text{W}$$

**Step 3 — Required active cooling.**

$$\dot Q_{cool}=450-198=252\ \text{W}$$

Select an enclosure air-to-air heat exchanger or air conditioner with margin (commonly 20–30%) at the worst-case ambient, and check that the unit's rated capacity holds at 40 °C and 55 °C internal (ratings are specified at particular conditions).

**Step 4 — Component-level check (drive junction temperature).** With a drive power stage dissipating 60 W through $R_{\theta jc}=0.8$ K/W, interface 0.3 K/W, heatsink 0.6 K/W, in 55 °C internal air:

$$T_j=55+60(0.8+0.3+0.6)=157\ ^\circ\text{C}$$

This exceeds a typical 150 °C limit, so a lower heatsink resistance, forced airflow, or reduced loss (lower switching frequency, derating) is needed. In practice the drive manufacturer's derating curves define allowable current versus ambient temperature and altitude.

```python
Q_int = 3*120 + 90
k_enc, A = 5.5, 2.4
Tint, Tamb = 55.0, 40.0
Q_wall = k_enc*A*(Tint - Tamb)
Q_cool = Q_int - Q_wall
print(f"Internal load = {Q_int} W, wall dissipation = {Q_wall:.0f} W")
print(f"Required cooling = {Q_cool:.0f} W -> select >= {Q_cool*1.25:.0f} W unit")

Pd, Rjc, Rcs, Rsa = 60.0, 0.8, 0.3, 0.6
Tj = Tint + Pd*(Rjc + Rcs + Rsa)
print(f"Junction temperature = {Tj:.0f} C")
```

**Output**

```plaintext
Internal load = 450 W, wall dissipation = 198 W
Required cooling = 252 W -> select >= 315 W unit
Junction temperature = 157 C
```

**Step 5 — Monitoring and control.** Place a temperature sensor at the top of the cabinet (warmest region), log drive heatsink and motor temperatures over the fieldbus, set warning and trip limits below component limits, and define a derating strategy. Use the thermal RC model of the cabinet (air volume as $C_{th}$, wall conductance as $1/R_{th}$) in the digital twin to detect abnormal heating from blocked filters or failing fans by comparing predicted and measured temperatures.

**Conclusion**

Thermodynamics fixes the energy budget and the limits of conversion, while heat transfer determines how fast heat moves and therefore the temperatures that components reach. Conduction, convection, and radiation combine into thermal resistance networks whose time constants govern transient behavior; these lumped models map directly to real-time digital twins for protection, virtual sensing, and predictive maintenance. Correlations and property values carry uncertainty, so thermal designs are verified by measurement, margins, and derating rather than by calculation alone.

---

### Common Pitfalls

1. **Using °C instead of K** in radiation, gas-law, and Carnot-efficiency calculations.
2. **Mixing sign conventions** for heat and work in the first law.
3. **Applying correlations outside their validity range** ($Re$, $Pr$, geometry, boundary condition), especially laminar versus turbulent regimes.
4. **Ignoring radiation** for hot surfaces or in natural-convection situations, or ignoring convection when using conduction-only models.
5. **Neglecting contact and fouling resistances**, which often dominate real thermal paths and degrade over time.
6. **Applying the lumped-capacitance method when $Bi>0.1$**, missing internal temperature gradients (thick parts, poorly conducting materials).
7. **Confusing thermal capacity and thermal resistance effects:** steady-state temperature depends on resistance, while the time to reach it depends on the product $RC$.
8. **Wrong emissivity settings** on infrared thermometers, giving large errors on shiny metals.
9. **Slow-sensor artifacts:** measuring fast thermal transients with sensors or thermowells that have long time constants.
10. **Sizing cooling for average power** and ignoring peak loads, worst-case ambient, altitude, and dust or filter clogging.
11. **Assuming coolant flow without checking pressure drop and pump operating point**, or over-raising velocity so pumping power outweighs the heat-transfer gain.
12. **Ignoring temperature dependence of resistance and material properties** (copper losses, viscosity, $k$), which creates positive-feedback heating effects.
13. **Explicit-scheme instability** in numerical simulation when $Fo>1/2$, and ignoring mesh and time-step convergence.
14. **Treating thermal protection as a controller function only:** independent hardware-based over-temperature protection is required for safety-critical situations.
15. **Trusting a digital twin without calibration:** uncertain $h$, airflow, and contact resistances require identification and validation against measurements.

---

### Related Topics

- Computational fluid dynamics (CFD) and finite-element thermal analysis
- Heat exchanger design software and pinch analysis for process integration
- Refrigerant properties and cycle analysis (CoolProp, psychrometric charts)
- Thermal management of power electronics: heat sinks, heat pipes, liquid cold plates
- Battery thermal management and thermal-runaway modeling
- Reduced-order modeling and thermal digital twins
- Process control: PID tuning, cascade and feedforward control for thermal loops
- Temperature sensor calibration, uncertainty, and ITS-90
- Reliability physics: Arrhenius acceleration, thermal cycling, and remaining-useful-life estimation
- Functional safety for thermal protection (IEC 61511, IEC 61508)
- Energy management systems and ISO 50001