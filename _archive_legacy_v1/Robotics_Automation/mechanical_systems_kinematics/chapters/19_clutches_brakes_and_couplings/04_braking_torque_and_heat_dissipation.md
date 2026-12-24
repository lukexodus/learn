## Braking torque and heat dissipation

### Overview

Braking torque and heat dissipation are the two coupled design quantities that determine whether a brake can perform its stopping function repeatedly and reliably over its service life. Braking torque governs *how quickly* a system decelerates; heat dissipation capacity governs *how often and how hard* the brake can be applied before performance degrades (brake fade) or the friction material and structural components suffer thermal damage. This section develops the energy and torque relationships common to all brake types — band, block, and disc, as covered under braking mechanism geometry — and focuses specifically on the thermal analysis needed to size a brake for a given duty cycle.

### Braking Torque and Deceleration Relationship

For a rotating system with mass moment of inertia $J$ decelerating from angular velocity $\omega_0$ to rest under constant braking torque $T_b$, the equation of motion is:

$$T_b = J \frac{d\omega}{dt} = J\alpha$$

where $\alpha$ is the (negative) angular deceleration. Integrating for constant $T_b$:

$$t_{\text{stop}} = \frac{J\omega_0}{T_b}$$

**Stopping angle (angular displacement during braking):**

$$\theta_{\text{stop}} = \frac{\omega_0^2 J}{2T_b} = \frac{J\omega_0 t_{\text{stop}}}{2}$$

This relationship directly links the torque capacity equations developed for band, block, and disc brakes to a required stopping performance specification (e.g., "stop this flywheel from 1800 rpm within 3 seconds").

### Kinetic Energy Dissipated as Heat

All kinetic energy removed from the rotating system during braking is converted to heat at the friction interface (neglecting minor losses elsewhere in the system):

$$E_{\text{heat}} = \frac{1}{2}J\omega_0^2$$

For a system also braking a translating mass (e.g., a hoist or elevator), the translational kinetic energy adds directly:

$$E_{\text{heat}} = \frac{1}{2}J\omega_0^2 + \frac{1}{2}mv_0^2$$

If the braked system is also descending under gravity (e.g., lowering a load with a hoist brake) or decelerating against a continuing drive torque, the additional work done by that force/torque during the stopping interval must be added to the total heat generated — the brake is absorbing both stored kinetic energy and any ongoing energy input during the stop.

### Rate of Heat Generation and Temperature Rise

**Instantaneous heat generation rate** during braking is the product of friction torque and instantaneous angular slip velocity:

$$\dot{Q} = T_b \cdot \Delta\omega(t)$$

For repeated or cyclic braking (e.g., an elevator or crane brake engaging many times per hour, or a vehicle brake in stop-and-go traffic), the **average heat generation rate** over a duty cycle is more relevant for continuous thermal capacity sizing:

$$\dot{Q}_{\text{avg}} = \frac{E_{\text{heat, per stop}} \times (\text{stops per unit time})}{1}$$

**Temperature rise** of the friction material/drum/disc mass during a single stop (short-duration, adiabatic approximation — heat has not yet significantly dissipated to the surroundings during the brief stopping event):

$$\Delta T = \frac{E_{\text{heat}}}{m_{\text{absorbing}} \cdot c_p}$$

where $m_{\text{absorbing}}$ is the mass of the brake component (drum, disc, or lining backing) that absorbs the heat and $c_p$ is its specific heat capacity. This adiabatic approximation is standard for single, infrequent stops where the stop duration is short compared to the thermal time constant of the brake mass; for closely repeated cycling, a steady-state heat balance (below) is required instead.

### Steady-State Heat Balance for Repeated Cycling

For continuous or high-frequency cyclic braking, the brake reaches a **thermal equilibrium** where heat generated per unit time equals heat dissipated per unit time via convection and radiation from the brake surfaces:

$$\dot{Q}_{\text{avg}} = h A_s (T_{\text{brake}} - T_{\text{ambient}})$$

where $h$ is the convective heat transfer coefficient (dependent on airflow, drum/disc rotation speed, and cooling design — finned or ventilated discs increase effective $h$ substantially), and $A_s$ is the exposed cooling surface area.

Solving for the equilibrium temperature rise:

$$\Delta T_{\text{equilibrium}} = \frac{\dot{Q}_{\text{avg}}}{h A_s}$$

This equilibrium temperature must remain below the friction material's maximum continuous-use temperature rating (beyond which glazing, fade, or thermal decomposition of organic linings occurs, or in extreme cases warping/cracking of cast iron or steel drums/discs).

### Brake Fade Mechanism

**Brake fade** is the reduction in effective friction coefficient $\mu$ as friction material temperature rises beyond its design range, caused by:

- Resin/binder decomposition in organic linings, producing a gas film that reduces effective contact (a well-documented phenomenon in organic friction material literature).
- Glazing — a hardened, low-friction surface layer forming under sustained high-temperature sliding.
- Thermal expansion distortion of the drum or disc, altering contact geometry and pressure distribution.

[Inference] Because $\mu$ decreases as temperature exceeds the lining's rated range, the torque equations developed for band, block, and disc brakes (all directly proportional to $\mu$) predict a corresponding drop in braking torque for the same actuation force once fade sets in — this is the physical basis for why sustained heavy braking (e.g., prolonged downhill vehicle braking) produces a perceptible, and potentially dangerous, loss of stopping power even though actuation force/pressure remains unchanged, though the exact onset temperature and severity of fade is highly material- and design-specific and should be evaluated against the friction material manufacturer's thermal rating.

### Worked Example — Single-Stop Temperature Rise

A drum brake must stop a flywheel with $J = 8\text{ kg·m}^2$ rotating at $\omega_0 = 150\text{ rad/s}$ (≈1,433 rpm). The brake drum has mass $m = 12\text{ kg}$ and is cast iron with $c_p = 460\text{ J/(kg·K)}$. Assume all heat is absorbed by the drum (adiabatic, single stop).

**Step 1 — Kinetic energy to dissipate:**

$$E_{\text{heat}} = \frac{1}{2}(8)(150)^2 = \frac{1}{2}(8)(22{,}500) = 90{,}000\text{ J}$$

**Step 2 — Temperature rise:**

$$\Delta T = \frac{90{,}000}{12 \times 460} = \frac{90{,}000}{5{,}520} = 16.3\text{ K}$$

A single stop of this magnitude produces a modest 16.3 K rise — acceptable for infrequent operation, but repeated stops without adequate cooling time between cycles will accumulate, progressively raising the baseline drum temperature toward the fade-onset threshold.

### Worked Example — Cyclic Duty Steady-State Check

The same brake is now used in a duty cycle with one full stop every 20 seconds (180 stops/hour), and the drum has exposed convective surface area $A_s = 0.15\text{ m}^2$ with an effective heat transfer coefficient $h = 40\text{ W/(m}^2\text{·K)}$ (moderate airflow, unventilated drum).

**Step 1 — Average heat generation rate:**

$$\dot{Q}_{\text{avg}} = \frac{90{,}000\text{ J}}{20\text{ s}} = 4{,}500\text{ W}$$

**Step 2 — Equilibrium temperature rise above ambient:**

$$\Delta T_{\text{equilibrium}} = \frac{4{,}500}{40 \times 0.15} = \frac{4{,}500}{6} = 750\text{ K}$$

[Unverified] This result — a 750 K rise — is physically unrealistic for typical friction materials and drum construction, and is intentionally presented here to illustrate that this duty cycle **exceeds the brake's thermal capacity** at the assumed cooling coefficient; in a real design, this outcome would require redesign (ventilated/finned drum to raise $h$ and $A_s$, larger drum mass, forced-air cooling, reduced cycle frequency, or a fundamentally different brake type such as a liquid-cooled or larger multi-disc brake) rather than being accepted as a viable operating point. This illustrates why average heat generation rate, not just single-stop energy, is the governing constraint for frequently cycled brakes.

### Design Process for Torque and Thermal Sizing

1. Determine required stopping torque $T_b$ from the system inertia, initial speed, and required stopping time/angle.
2. Select brake type (band, block, or disc) and compute required actuation force from the appropriate torque equation.
3. Calculate single-stop heat energy $E_{\text{heat}}$ and adiabatic temperature rise for the heaviest single-stop scenario.
4. For repeated/cyclic duty, calculate average heat generation rate $\dot{Q}_{\text{avg}}$ and compare against the achievable steady-state cooling capacity ($hA_s$) of the brake geometry.
5. If thermal capacity is insufficient, increase cooling surface area/airflow (ventilated discs, fins), increase absorbing mass, add auxiliary cooling, or reduce duty cycle frequency/severity.
6. Verify peak and equilibrium temperatures remain within the friction material's rated continuous-use temperature to avoid fade.

### Comparison — Single-Stop vs. Cyclic Duty Thermal Analysis

| Aspect | Single/Infrequent Stop | Frequent Cyclic Duty |
| --- | --- | --- |
| Governing model | Adiabatic temperature rise | Steady-state heat balance |
| Key equation | $\Delta T = E_{\text{heat}} / (mc_p)$ | $\Delta T_{eq} = \dot{Q}_{avg} / (hA_s)$ |
| Dominant design lever | Absorbing mass, specific heat | Cooling surface area, airflow/coefficient $h$ |
| Typical failure mode | Localized surface overheating on a single hard stop | Progressive fade from sustained elevated temperature |

### Illustration — Heat Balance in Cyclic Braking

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Braking Heat Generation vs. Dissipation (svg_diagram)</text>
<line x1="80" y1="290" x2="580" y2="290" stroke="#333" stroke-width="2" />
<line x1="80" y1="290" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="330" y="315" text-anchor="middle" font-size="12">Time →</text>
<text x="40" y="175" text-anchor="middle" font-size="12" transform="rotate(-90 40 175)">Brake Temperature →</text>


<polyline points="90,270 130,120 170,260 210,110 250,250 290,100 330,240 370,90 410,230 450,80 490,220 530,70 560,215" fill="none" stroke="`#c0392b`" stroke-width="2" />

<text x="150" y="90" font-size="11" fill="`#c0392b`">Per-stop spikes (adiabatic ΔT)</text>


<path d="M 90 270 Q 300 180 560 150" fill="none" stroke="#2b5d8a" stroke-width="2" stroke-dasharray="5,3" />
<text x="480" y="140" font-size="11" fill="#2b5d8a">Rising baseline toward ΔT_equilibrium</text>

<line x1="80" y1="95" x2="580" y2="95" stroke="#a84300" stroke-width="2" stroke-dasharray="6,3" />
<text x="500" y="88" font-size="11" fill="#a84300">Fade-onset temperature limit</text>
</svg>

### Thermal Sizing Decision Flow

```mermaid
flowchart TD
    A[Compute required braking torque from J, omega0, stopping time] --> B[Select brake geometry, compute actuation force]
    B --> C[Compute single-stop heat energy E_heat = 0.5 J omega0^2]
    C --> D[Compute adiabatic single-stop temperature rise]
    D --> E{Duty cycle involves frequent repeated stops?}
    E -->|No| F[Verify single-stop ΔT below fade threshold; design acceptable]
    E -->|Yes| G[Compute average heat generation rate Q_avg]
    G --> H[Compute steady-state equilibrium ΔT using h and A_s]
    H --> I{Equilibrium ΔT below continuous-use rating?}
    I -->|Yes| F
    I -->|No| J[Increase cooling area/airflow, absorbing mass, or reduce duty cycle]
    J --> H
```

**Related Topics**

- Band, block, and disc brake torque capacity equations
- Friction material thermal ratings and fade mechanisms
- Convective heat transfer coefficient estimation for rotating drums/discs
- Duty cycle classification (S1–S9 style ratings) applied to braking systems
- Flywheel energy storage and inertia calculations
- Ventilated and finned disc design for enhanced cooling