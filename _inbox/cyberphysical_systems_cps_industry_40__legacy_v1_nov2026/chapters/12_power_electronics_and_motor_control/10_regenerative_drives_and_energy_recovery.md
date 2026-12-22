## Regenerative Drives and Energy Recovery

### Scope and Definitions

A **regenerative drive** is a power-electronic drive that supports bidirectional power flow. Mechanical power from the load (a decelerating inertia or an overhauling load) is converted back to electrical power and delivered to a sink instead of being dissipated as heat. The sink can be the utility grid, a shared DC bus, or a local energy store.

A conventional variable-frequency drive (VFD) is a rectifier, a DC link capacitor, and a voltage-source inverter. A diode-bridge rectifier only conducts from AC to DC, so returned energy has nowhere to go and the DC-link voltage rises. Regeneration therefore requires one of the following:

- an energy-dissipation path (brake chopper and resistor)
- a power-sharing path (common DC bus)
- a bidirectional front end (thyristor bridge, active front end, matrix converter)
- an energy buffer (supercapacitor, battery, flywheel)

**Key Points**

- Regeneration occurs whenever the electromagnetic torque and rotor speed have opposite signs, so that $T_e\,\omega_m < 0$.
- The DC-link capacitor stores only a tiny fraction of the returned energy. The energy must be routed elsewhere within milliseconds.
- Recoverable energy scales with inertia, speed squared, and braking frequency. Drives with low inertia or rare stops seldom justify regeneration hardware.
- Behavior, thresholds, and parameter names vary by vendor, firmware version, and motor type. Verify against the drive manual before commissioning.

### Energy Flow Fundamentals

#### Four-Quadrant Operation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" font-family="sans-serif" font-size="13">
<title>Four-Quadrant Torque-Speed Plane (svg_diagram)</title>
<rect width="640" height="430" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Four-Quadrant Torque-Speed Plane (svg_diagram)</text>
<rect x="320" y="50" width="260" height="170" fill="#dbeafe" stroke="#6b7280" />
<rect x="60" y="50" width="260" height="170" fill="#dcfce7" stroke="#6b7280" />
<rect x="60" y="220" width="260" height="170" fill="#dbeafe" stroke="#6b7280" />
<rect x="320" y="220" width="260" height="170" fill="#dcfce7" stroke="#6b7280" />
<line x1="60" y1="220" x2="590" y2="220" stroke="#111827" stroke-width="2" />
<line x1="320" y1="390" x2="320" y2="44" stroke="#111827" stroke-width="2" />
<text x="596" y="225" fill="#111827">ω</text>
<text x="326" y="46" fill="#111827">T</text>
<text x="450" y="110" text-anchor="middle" fill="#111827" font-weight="bold">Q I: Forward motoring</text>
<text x="450" y="130" text-anchor="middle" fill="#111827">T &gt; 0, ω &gt; 0, P &gt; 0</text>
<text x="450" y="150" text-anchor="middle" fill="#111827">Source → load</text>
<text x="190" y="110" text-anchor="middle" fill="#111827" font-weight="bold">Q II: Reverse braking</text>
<text x="190" y="130" text-anchor="middle" fill="#111827">T &gt; 0, ω &lt; 0, P &lt; 0</text>
<text x="190" y="150" text-anchor="middle" fill="#111827">Load → DC bus (regen)</text>
<text x="190" y="300" text-anchor="middle" fill="#111827" font-weight="bold">Q III: Reverse motoring</text>
<text x="190" y="320" text-anchor="middle" fill="#111827">T &lt; 0, ω &lt; 0, P &gt; 0</text>
<text x="190" y="340" text-anchor="middle" fill="#111827">Source → load</text>
<text x="450" y="300" text-anchor="middle" fill="#111827" font-weight="bold">Q IV: Forward braking</text>
<text x="450" y="320" text-anchor="middle" fill="#111827">T &lt; 0, ω &gt; 0, P &lt; 0</text>
<text x="450" y="340" text-anchor="middle" fill="#111827">Load → DC bus (regen)</text>
<text x="320" y="412" text-anchor="middle" fill="#374151">Blue = motoring, green = regenerating</text>
</svg>

#### Power and Energy Relations

Mechanical power at the shaft and the kinetic energy stored in the rotating inertia $J$ are:

$$P_m = T_e\,\omega_m, \qquad E_k = \tfrac{1}{2} J \omega_m^2$$

Regeneration corresponds to $P_m < 0$ as seen from the electrical side. The DC-bus regeneration power, after motor and inverter losses, is approximately:

$$P_{regen} \approx \eta_m\,\eta_{inv}\,\left|T_e\,\omega_m\right|$$

For a constant decel from $\omega_0$ to zero over $t_d$ with negligible friction, the braking power falls linearly from its peak to zero:

$$P_{peak} = J\,\alpha\,\omega_0 = \frac{J\omega_0^2}{t_d} = 2\,P_{avg}, \qquad \alpha = \frac{\omega_0}{t_d}$$

#### Induction Motor Regeneration

With synchronous electrical frequency $\omega_s$ and rotor electrical frequency $\omega_r$, the slip is:

$$s = \frac{\omega_s - \omega_r}{\omega_s}$$

For forward rotation, $s < 0$ means the rotor turns faster than the stator field, so torque reverses and the machine acts as a generator. Torque follows the per-phase equivalent circuit, with $p$ pole pairs:

$$T_e = \frac{3p}{\omega_s}\,\frac{R_r'}{s}\,I_r'^{\,2}$$

Under vector control, the drive commands a negative torque-producing current component. It does not rely on natural slip.

#### PMSM Regeneration

For a surface or interior permanent-magnet synchronous machine in the rotor $dq$ frame (amplitude-invariant transform):

$$T_e = \tfrac{3}{2}\,p\left[\psi_m i_q + (L_d - L_q)\,i_d i_q\right], \qquad P_e = \tfrac{3}{2}\left(v_d i_d + v_q i_q\right)$$

Regeneration corresponds to $i_q$ opposite in sign to the speed. The electrical power $P_e$ is then negative, meaning it flows out of the machine terminals.

**Key Points**

- Below roughly a few percent of base speed, copper losses consume most of the mechanical input. Little energy is recoverable in that range.
- Regeneration capability is bounded by inverter current rating, motor torque limit, DC-link voltage limit, and the receiving sink's absorption capacity.

### DC-Link Behavior During Regeneration

The DC-link energy balance is:

$$\frac{d}{dt}\left(\tfrac{1}{2} C V_{dc}^2\right) = P_{in} - P_{inv} - P_{chop}$$

Here $P_{inv} < 0$ during regeneration and $P_{in}$ is the front-end input power. With a diode front end, $P_{in} \to 0$. If nothing else absorbs power, the bus voltage rises as:

$$V_{dc}(t) = \sqrt{V_0^2 + \frac{2}{C}\int |P_{inv}|\,dt}$$

Typical thresholds for a 400 V class drive are listed below. Exact values are vendor-specific.

| Quantity | Typical value |
| --- | --- |
| Nominal bus (unloaded) | $\sqrt{2}\,V_{LL} \approx 565\ \text{V}$ |
| Brake chopper ON | ~ 750–800 V |
| Brake chopper OFF (hysteresis) | ON minus 10–30 V |
| Overvoltage trip | ~ 800–850 V |
| IGBT blocking rating (device) | 1200 V |

**Key Points**

- The bus capacitor is an energy buffer for microseconds to milliseconds, not a sink. The worked example below shows it absorbs under 2% of one braking event.
- An unmanaged rise leads to an overvoltage trip, which cuts torque and can leave an overhauling load uncontrolled.

### Braking and Energy-Recovery Methods

| Method | Energy fate | Front end | Cost/complexity | Grid impact | Typical use |
| --- | --- | --- | --- | --- | --- |
| Coast to stop | Lost in friction and load | Any | None | None | Fans, low inertia |
| DC injection / flux braking | Heat in motor | Any | Low | None | Small drives, rare stops |
| Dynamic braking (chopper and resistor) | Heat in resistor | Diode | Low–medium | None | Intermittent, low-duty braking |
| Common DC bus | Transferred to other drives | Diode or AFE | Medium | Lower peak demand | Multi-axis machines, servo lines |
| Line-commutated regenerative converter | Returned to grid | Thyristor | Medium | Harmonics, needs stiff mains | Legacy heavy drives |
| Active front end (AFE) | Returned to grid | IGBT | High | Low THD, controllable power factor | Cranes, test benches, elevators, wind |
| Matrix converter | Returned to grid | Direct AC–AC | High | Low THD | Compact regenerative drives |
| Energy storage (DC/DC coupled) | Stored and reused | Bidirectional DC/DC | High | Peak shaving | AGVs, cranes, weak or isolated grids |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="sans-serif" font-size="13">
<title>Regenerative Drive Power Path (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Regenerative Drive Power Path (svg_diagram)</text>
<rect x="20" y="100" width="80" height="60" fill="#e5e7eb" stroke="#6b7280" />
<text x="60" y="135" text-anchor="middle" fill="#111827">Grid</text>
<rect x="140" y="100" width="110" height="60" fill="#dbeafe" stroke="#6b7280" />
<text x="195" y="126" text-anchor="middle" fill="#111827">Active Front</text>
<text x="195" y="144" text-anchor="middle" fill="#111827">End (AFE)</text>
<rect x="290" y="90" width="100" height="80" fill="#fef3c7" stroke="#6b7280" />
<text x="340" y="126" text-anchor="middle" fill="#111827">DC Link</text>
<text x="340" y="144" text-anchor="middle" fill="#111827">C, Vdc</text>
<rect x="430" y="100" width="100" height="60" fill="#dbeafe" stroke="#6b7280" />
<text x="480" y="135" text-anchor="middle" fill="#111827">Inverter</text>
<rect x="570" y="100" width="80" height="60" fill="#e5e7eb" stroke="#6b7280" />
<text x="610" y="135" text-anchor="middle" fill="#111827">Motor</text>
<rect x="690" y="100" width="70" height="60" fill="#e5e7eb" stroke="#6b7280" />
<text x="725" y="135" text-anchor="middle" fill="#111827">Load</text>
<line x1="102" y1="130" x2="138" y2="130" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="252" y1="130" x2="288" y2="130" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="392" y1="130" x2="428" y2="130" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="532" y1="130" x2="568" y2="130" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="652" y1="130" x2="688" y2="130" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="180" y="230" width="150" height="50" fill="#fee2e2" stroke="#6b7280" />
<text x="255" y="252" text-anchor="middle" fill="#111827">Brake chopper</text>
<text x="255" y="268" text-anchor="middle" fill="#111827">+ resistor</text>
<rect x="360" y="230" width="160" height="50" fill="#dcfce7" stroke="#6b7280" />
<text x="440" y="252" text-anchor="middle" fill="#111827">Bidirectional DC/DC</text>
<text x="440" y="268" text-anchor="middle" fill="#111827">+ energy storage</text>
<line x1="305" y1="172" x2="305" y2="228" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="375" y1="172" x2="375" y2="228" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="390" y="312" text-anchor="middle" fill="#374151">Motoring: grid → load. Regeneration: load → grid, chopper resistor, or storage.</text>
</svg>

### Brake Chopper Design

A brake chopper is an IGBT in series with a resistor across the DC link. It uses hysteresis control on $V_{dc}$:

- Switch ON when $V_{dc} \ge V_{on}$.
- Switch OFF when $V_{dc} \le V_{off} = V_{on} - \Delta V$.

**Resistor sizing**

1. Peak DC-bus regen power: $P_{peak,dc} = \eta_m \eta_{inv} \cdot J\alpha\omega_0$.
2. Maximum resistance so the resistor can absorb the peak at the ON threshold:

$$R_{max} = \frac{V_{on}^2}{P_{peak,dc}}$$

3. Minimum resistance from the chopper IGBT current limit (take $R_{min}$ from the drive datasheet):

$$R \ge R_{min} \ge \frac{V_{on}}{I_{chop,max}}$$

4. Choose $R_{min} \le R \le R_{max}$. Then verify pulse energy $E_{cycle}$ and average power $P_{avg} = E_{cycle}/T_{cycle}$ against the resistor manufacturer's overload curves.

**Hardware safeguards**

- Fit a thermal switch or thermistor on the resistor and wire it into the drive trip or main contactor circuit. A shorted chopper IGBT puts the full bus voltage across the resistor continuously, which is a fire risk.
- Use a fuse rated for DC and the resistor's pulse profile.
- When several drives share a DC bus with individual choppers, stagger their ON thresholds by roughly 10–20 V so one chopper acts first and the others stay idle. Otherwise the choppers share load unevenly, or one resistor overheats.

### Motor-Side Control During Regeneration

#### Field-Oriented Control

Under field-oriented control (FOC), the torque-producing current $i_q$ is commanded negative for forward-direction braking. Torque limits should be enforced with regard to available DC-bus absorption. If the sink cannot absorb, the drive should reduce the regenerative torque limit. Otherwise it will trip on overvoltage.

#### Scalar (V/f) Drives and the DC-Bus Voltage Controller

Most V/f drives provide an **overvoltage controller**. If $V_{dc}$ exceeds a control threshold, the decel ramp is extended or the output frequency is held until the bus falls.

$$\dot{\omega}_{ref} \leftarrow \dot{\omega}_{ref}\cdot\max\!\left(0,\ \frac{V_{trip} - V_{dc}}{V_{trip} - V_{ctrl}}\right)$$

The formula above is illustrative, and vendor implementations differ. The trade-off is a longer stop time, so it is unsuitable where a stop must complete in a fixed time or distance.

#### Flux Braking

Raising motor flux increases iron and copper losses so that more braking energy is dissipated inside the motor. It gives moderate extra braking torque without hardware. It heats the motor and is inappropriate for frequent braking.

#### Uncontrolled Generation in PMSMs

A permanent-magnet machine's back-EMF grows with speed. If the inverter's gate drive is disabled (fault, safe torque off, or trip) while the line-to-line peak back-EMF exceeds the bus voltage, the inverter's freewheel diodes rectify it:

$$\sqrt{3}\;\omega_e\,\psi_m > V_{dc}$$

The result is an uncontrolled braking torque and a bus overvoltage that can damage the capacitors and semiconductors. Mitigations include:

- an **active short circuit** (all low-side switches on)
- a dynamic-brake contactor and resistor
- limiting maximum speed relative to the bus voltage
- a regenerative or stored-energy path that clamps the bus

#### Safe Torque Off and Overhauling Loads

Safe Torque Off (STO, IEC 61800-5-2) removes drive torque. It cannot stop or hold an overhauling load such as a hoist or a downhill conveyor, so such loads need a mechanical brake or a controlled stop such as Safe Stop 1 (SS1) with a regenerative or dissipative path available.

### Common DC Bus Architectures

In a common DC bus system, multiple inverters (and optionally one supply and one or more regenerative or braking units) share a DC bus. Energy from a decelerating axis powers accelerating axes directly with only inverter and motor losses.

**Sizing the supply**

$$\sum_k P_{mot,k}(t) - \sum_j P_{regen,j}(t) = P_{supply}(t)$$

The supply needs to be rated for the net peak $\max_t P_{supply}(t)$, not the sum of motor ratings.

**Design checklist**

- Low-inductance bus bars and capacitor sharing calculations.
- Pre-charge the whole bus through a resistor or a controlled soft-start before closing the main contactor.
- Use DC-rated ultrafast semiconductor fuses per branch, with protection coordinated for shared-bus faults.
- Staggered brake chopper thresholds (see above).
- Common-bus drives should have compatible voltage classes and firmware bus-voltage settings. Mismatched under- and overvoltage trip thresholds cause nuisance trips.
- Discharge time. Bus capacitors stay hazardous after disconnection, so follow the drive manual's discharge interval and verify with a meter (IEC 61800-5-1).

### Regenerative Front Ends

#### Line-Commutated Thyristor Regenerative Converter

A six-pulse thyristor bridge is connected anti-parallel to the diode rectifier and fires in inverter mode during regeneration. With firing angle $\alpha > 90^\circ$, the ideal average DC voltage is:

$$V_d = \frac{3\sqrt{2}}{\pi}\,V_{LL}\cos\alpha \approx 1.35\,V_{LL}\cos\alpha$$

Limitations:

- The AC-side voltage must be high enough that the required regen bus voltage is reachable at the maximum permitted firing angle. Some designs use a step-up autotransformer for this purpose.
- **Commutation failure**: the thyristors depend on line voltage to turn off. A mains sag or loss during regeneration can cause shoot-through and blown fuses. Fast semiconductor fuses and mains-monitoring trips are required.
- Poor displacement power factor at deep firing angles, plus low-order current harmonics, so a line reactor is required.

#### Active Front End (AFE)

An AFE is a three-phase IGBT converter with a line filter. It draws sinusoidal current at controllable power factor and can reverse power flow. The bus voltage must exceed the diode-rectified peak so the converter can boost:

$$V_{dc,min} \ge \sqrt{2}\,V_{LL}\ \ (\text{linear SVPWM}), \quad \text{plus margin for inductor drop and mains overvoltage}$$

For a 400 V system, this gives 566 V as an absolute floor. Typical set-points are 650–750 V, depending on vendor and device rating.

##### Model in the dq Frame

With a grid-voltage-oriented frame (PLL locks so $e_q = 0$), filter inductance $L$, resistance $R$, converter voltage $u$, and grid angular frequency $\omega$:

$$L\frac{di_d}{dt} = e_d - R\,i_d + \omega L\,i_q - u_d$$



$$L\frac{di_q}{dt} = e_q - R\,i_q - \omega L\,i_d - u_q$$

Active and reactive power (amplitude-invariant):

$$P = \tfrac{3}{2}\,e_d\,i_d, \qquad Q = -\tfrac{3}{2}\,e_d\,i_q$$

The sign convention here is $i_d > 0$ for power drawn from the grid, so $i_d < 0$ means regeneration.

##### Control Structure

1. **PLL** (synchronous reference frame) tracks grid angle and frequency.
2. **Outer DC-voltage loop** (PI) generates $i_d^*$, with optional load-power feedforward $i_{d,ff} = \frac{2}{3}\frac{V_{dc}\,i_{dc,load}}{e_d}$.
3. **Inner current loops** (PI with decoupling and grid-voltage feedforward) generate $u_d, u_q$.
4. **SVPWM** synthesizes the switching pattern.

Current-loop tuning by internal-model control, for desired bandwidth $\omega_{c}$ (typically well below $f_{sw}/10$):

$$K_p = \omega_c L, \qquad K_i = \omega_c R$$

The DC-voltage loop is usually designed at least ten times slower than the current loop, for example with the symmetrical-optimum method.

##### LCL Filter Design Constraints

$$f_{res} = \frac{1}{2\pi}\sqrt{\frac{L_1 + L_2}{L_1 L_2 C_f}}, \qquad 10\,f_g < f_{res} < 0.5\,f_{sw}$$

Common design rules are total inductance at or below about 10% per-unit and filter capacitor reactive power at or below about 5% of rated power. Resonance must be damped, passively with a series resistor or actively in the control.

**Example**

```c
#include <math.h>

typedef struct { float kp, ki, i; } pi_t;

/* PI with clamping and conditional-integration anti-windup */
static float pi_run(pi_t *c, float err, float ts, float lo, float hi)
{
    float u = c->kp * err + c->i;
    float u_sat = fminf(fmaxf(u, lo), hi);
    if (u == u_sat || (u > hi && err < 0.0f) || (u < lo && err > 0.0f))
        c->i += c->ki * err * ts;
    return u_sat;
}

typedef struct {
    float ts, L, w_nom;      /* sample time, filter inductance, grid rad/s */
    float vdc_ref, i_max;    /* bus set-point, current limit (amplitude)   */
    float theta, w;          /* PLL state                                  */
    pi_t  pll, vdc, id, iq;
    float id_ref, iq_ref;
} afe_t;

/* Sign convention: id > 0 draws power from grid; id < 0 regenerates.
   idc_load: measured DC current into the inverters (negative in regen). */
void afe_step(afe_t *s,
              float ia, float ib, float ic,
              float ea, float eb, float ec,
              float vdc, float idc_load,
              float *v_alpha, float *v_beta)
{
    const float K = 0.57735027f;               /* 1/sqrt(3) */
    float e_al = (2.0f/3.0f) * (ea - 0.5f*eb - 0.5f*ec);
    float e_be = K * (eb - ec);
    float i_al = (2.0f/3.0f) * (ia - 0.5f*ib - 0.5f*ic);
    float i_be = K * (ib - ic);

    float c = cosf(s->theta), sn = sinf(s->theta);
    float ed =  e_al*c + e_be*sn,  eq = -e_al*sn + e_be*c;
    float id =  i_al*c + i_be*sn,  iq = -i_al*sn + i_be*c;

    /* SRF-PLL: eq > 0 means grid leads theta, so increase frequency */
    float eq_n = eq / fmaxf(ed, 1.0f);
    s->w = s->w_nom + pi_run(&s->pll, eq_n, s->ts, -100.0f, 100.0f);
    s->theta += s->w * s->ts;
    if (s->theta > 6.28318531f) s->theta -= 6.28318531f;

    /* Outer DC-voltage loop with load-power feedforward */
    float id_ff = (ed > 10.0f) ? (2.0f/3.0f) * (vdc * idc_load) / ed : 0.0f;
    float id_pi = pi_run(&s->vdc, s->vdc_ref - vdc, s->ts, -s->i_max, s->i_max);
    s->id_ref = fminf(fmaxf(id_ff + id_pi, -s->i_max), s->i_max);
    s->iq_ref = 0.0f;                          /* unity displacement factor */

    /* Inner current loops with decoupling and grid feedforward */
    float v_lim = vdc * K;                     /* linear SVPWM limit */
    float vd = pi_run(&s->id, s->id_ref - id, s->ts, -v_lim, v_lim);
    float vq = pi_run(&s->iq, s->iq_ref - iq, s->ts, -v_lim, v_lim);
    float ud = ed + s->w * s->L * iq - vd;
    float uq = eq - s->w * s->L * id - vq;

    float mag = sqrtf(ud*ud + uq*uq);
    if (mag > v_lim) { float k = v_lim / mag; ud *= k; uq *= k; }

    *v_alpha = ud*c - uq*sn;                   /* inverse Park */
    *v_beta  = ud*sn + uq*c;
}
```

Notes on the example:

- It assumes a simple L filter, or an LCL filter whose damping is handled elsewhere.
- Call it once per PWM period from an ADC-synchronized interrupt. The outer loop can be decimated.
- Add pre-charge, start-up sequencing, dead-time compensation, sag ride-through, and protection logic before deployment.

#### Matrix Converters and Medium-Voltage Topologies

- **Matrix converter**: nine bidirectional switches connect input phases directly to output phases with no DC link, so regeneration is inherent. The maximum voltage transfer ratio is about 0.866, which limits output voltage relative to input.
- **Medium-voltage drives**: cascaded H-bridge drives with per-cell AFE, or multilevel (NPC, T-type) AFE topologies, supply regeneration at MV. Cell count and transformer design dominate cost.

### Energy Storage Coupling

A bidirectional DC/DC converter connects a storage element to the DC link, buffering regenerative peaks and supplying motoring peaks.

| Storage | Strengths | Limitations |
| --- | --- | --- |
| Supercapacitor | High power, high cycle life | Low energy density, wide voltage swing |
| Battery | High energy density | Charge-rate limits, cycle-life wear, needs BMS |
| Flywheel | High power, high cycle life | Mechanical complexity, standby losses |

**Supercapacitor energy window**

$$E_{use} = \tfrac{1}{2}\,C\left(V_{max}^2 - V_{min}^2\right) \quad\Rightarrow\quad C = \frac{2E_{use}}{V_{max}^2 - V_{min}^2}$$

Operating at $V_{min} = V_{max}/2$ gives access to 75% of the stored energy.

**Control**

- The DC/DC converter uses a cascade: an outer $V_{dc}$ loop (or droop) and an inner inductor-current loop.
- A simple droop law: $i_{ref} = k_d\,(V_{dc} - V_{nom})$, clamped to $\pm I_{max}$ and to the storage's state-of-charge limits.
- Regenerative charge is inhibited when the storage reaches its voltage or SoC ceiling. The chopper must remain as a fallback.

**Mobile platforms (AGVs, EVs)**: regen power is limited by battery charge capability, roughly $P_{regen} \le V_{batt}\,I_{chg,max}$, and by temperature and state of charge. Friction brakes blend in when the regen limit is reached.

### Method Selection

```mermaid
flowchart TD
    A["Decelerating or overhauling load"] --> B{"Recoverable energy per year justifies added cost?"}
    B -- No --> C["Brake chopper plus resistor"]
    B -- Yes --> D{"Other motoring loads on a shared DC bus?"}
    D -- Yes --> E["Common DC bus plus chopper for surplus"]
    D -- No --> F{"Grid export permitted and mains stable?"}
    F -- No --> G["Local storage: supercapacitor or battery via DC/DC"]
    F -- Yes --> H{"Low THD, unity PF, or weak grid required?"}
    H -- Yes --> I["Active front end"]
    H -- No --> J["Line-commutated thyristor regenerative unit"]
```

### Worked Example: Energy Budget

**Example**

Given a load with total inertia $J = 2.5\ \text{kg·m}^2$ decelerating from 1500 rpm to zero in 3 s once per minute. Efficiencies: motor 0.93, inverter 0.97, regenerative converter 0.96. Brake chopper ON threshold is 780 V, bus capacitance 3.3 mF, nominal bus 565 V, and 144,000 cycles per year (8 h/day, 300 days). Friction and load torque are neglected.

```python
import math

J = 2.5              # kg*m^2
n_rpm = 1500.0
t_decel = 3.0        # s
eta_m, eta_inv, eta_regen = 0.93, 0.97, 0.96
V_on, V0, C_bus = 780.0, 565.0, 3.3e-3
cycles_per_year = 144_000

w0 = 2 * math.pi * n_rpm / 60
E_k = 0.5 * J * w0**2
P_mech_peak = J * (w0 / t_decel) * w0
P_mech_avg = E_k / t_decel
eta_chain = eta_m * eta_inv
E_bus = E_k * eta_chain
P_bus_peak = P_mech_peak * eta_chain
R_max = V_on**2 / P_bus_peak
E_cap = 0.5 * C_bus * (V_on**2 - V0**2)
V_no_brake = math.sqrt(V0**2 + 2 * E_bus / C_bus)
E_grid = E_bus * eta_regen
E_year_kwh = E_grid * cycles_per_year / 3.6e6

print(f"E_kinetic        = {E_k:.1f} J")
print(f"P_mech_peak      = {P_mech_peak:.1f} W")
print(f"P_mech_avg       = {P_mech_avg:.1f} W")
print(f"E_bus            = {E_bus:.1f} J")
print(f"P_bus_peak       = {P_bus_peak:.1f} W")
print(f"R_brake_max      = {R_max:.2f} ohm")
print(f"E_bus_cap_window = {E_cap:.1f} J ({100*E_cap/E_bus:.1f} % of E_bus)")
print(f"V_bus_no_brake   = {V_no_brake:.0f} V")
print(f"E_grid_per_cycle = {E_grid:.1f} J")
print(f"E_grid_per_year  = {E_year_kwh:.1f} kWh")
```

**Output**

```text
E_kinetic        = 30842.5 J
P_mech_peak      = 20561.7 W
P_mech_avg       = 10280.8 W
E_bus            = 27823.0 J
P_bus_peak       = 18548.7 W
R_brake_max      = 32.80 ohm
E_bus_cap_window = 477.1 J (1.7 % of E_bus)
V_bus_no_brake   = 4145 V
E_grid_per_cycle = 26710.1 J
E_grid_per_year  = 1068.4 kWh
```

**Interpretation**

- Peak regenerative power is about 18.5 kW at the DC bus, at the start of the ramp, and falls linearly to zero.
- A resistor of 32.8 Ω or less absorbs that peak at 780 V. For example, 30 Ω absorbs about 20.3 kW at 780 V and needs a chopper current of about 26 A, which must be within the drive's $R_{min}$ limit.
- Without a sink, the bus would theoretically rise to about 4.1 kV. The 3.3 mF capacitor absorbs under 2% of the event, so the drive would trip on overvoltage.
- Average braking power is only about 0.45 kW over the minute, so the resistor mainly needs a pulse-energy rating (about 27.8 kJ in 3 s), not a large continuous rating.
- Annual recoverable energy is about 1,068 kWh. That is modest for a 20 kW peak drive, which illustrates why regeneration hardware is justified by duty cycle and inertia, not by rated power alone.

### Efficiency and Economics

The recoverable-energy chain multiplies stage efficiencies:

$$\eta_{total} = \eta_{m}\,\eta_{inv}\,\eta_{AFE}\,\eta_{grid\ path}$$

For example, $0.93 \times 0.97 \times 0.97 \approx 0.875$. Partial-load efficiency is lower, and it drops sharply at low speed.

$$E_{year} = N_{cycles}\,E_{cycle}\,\eta_{path}, \qquad t_{payback} = \frac{\Delta C_{capex}}{E_{year}\,c_e + \Delta C_{opex}}$$

Here $c_e$ is the electricity tariff per kWh and $\Delta C_{opex}$ includes avoided cooling or resistor maintenance. Include harmonic-filter and transformer costs in $\Delta C_{capex}$, and check whether the utility credits exported energy.

**Key Points**

- Regeneration tends to pay off for high-inertia loads with frequent braking or continuous overhauling loads. As a rough rule, a generating duty above roughly 10–20% of operating time is often cited [Inference].
- Vendor-reported net savings for traction elevators are often quoted in the range of 20–40% [Unverified]. Actual savings depend on load balance, travel, and standby consumption.
- Heat that is not dissipated in resistors also reduces cabinet and room cooling load.

### Standards, Grid Interaction, and Safety

| Topic | Reference |
| --- | --- |
| Drive EMC | IEC 61800-3 |
| Drive electrical, thermal, and energy safety | IEC 61800-5-1 |
| Drive functional safety (STO, SS1) | IEC 61800-5-2 |
| Energy efficiency of drive systems | IEC 61800-9-2 |
| Harmonic limits at the point of common coupling | IEEE 519, IEC 61000-3-12 |
| Energy management systems | ISO 50001 |

Considerations:

- **Grid loss during regeneration**: an AFE cannot export when the grid is absent. Configure the drive to trip safely, or keep a brake chopper or storage as backup so the bus voltage stays controlled.
- **Interconnection rules**: some utilities classify grid-exporting equipment as generation. Verify local requirements before commissioning.
- **Weak grids**: high grid impedance interacts with the AFE current controller and LCL filter, and it can cause resonance or instability. Check the short-circuit ratio against the vendor's limits.
- **Bus discharge**: DC-link capacitors retain hazardous voltage after isolation. Wait the specified discharge time and verify with a meter.

### Integration with CPS and Industry 4.0

Regenerative drives are cyber-physical assets. Their electrical states are observable, and control actions such as decel profiles, torque limits, and storage dispatch can be coordinated with plant-level scheduling.

**Telemetry tags**

| Tag | Unit | Purpose |
| --- | --- | --- |
| $V_{dc}$ | V | Bus health, overvoltage margin |
| Grid active power (signed) | kW | Import/export accounting |
| Chopper duty and dissipated power | % / kW | Wasted regenerative energy |
| Brake resistor temperature | °C | Thermal protection, predictive maintenance |
| Regenerated energy counter | kWh | KPI and reporting |
| Grid current THD | % | Power-quality compliance |
| AFE state and faults | enum | Diagnostics |

**Example**

```json
{
  "asset": "drive-07",
  "ts": "2026-09-30T08:15:02Z",
  "vdc_v": 712.4,
  "p_grid_kw": -14.8,
  "p_chopper_kw": 0.0,
  "chopper_duty_pct": 0.0,
  "brake_res_temp_c": 61.5,
  "e_regen_kwh_total": 1843.62,
  "e_chopper_kwh_total": 12.07,
  "afe_state": "RUN",
  "grid_thd_i_pct": 3.4
}
```

The payload is published to an MQTT topic (for example `plant/line3/drive07/energy`) or exposed as OPC UA nodes. Negative `p_grid_kw` indicates export.

**KPIs**

$$\rho_{regen} = \frac{E_{regen}}{E_{motoring}}, \qquad \phi_{waste} = \frac{E_{chop}}{E_{regen} + E_{chop}}$$

A rising $\phi_{waste}$ indicates that the sink is saturated, the AFE is derated or offline, or the storage is full.

**Analytics and coordination**

- Trend the resistor temperature and chopper duty to detect resistor degradation or increased braking duty before failures.
- Monitor filter capacitor value and bus ripple to estimate capacitor aging.
- **Energy-aware scheduling**: a supervisory controller staggers decel events on a shared bus so they coincide with motoring demand on other axes. This reduces peak grid draw and chopper losses.
- A **digital twin** of the drive, bus, and load cycle can predict peak bus voltage and resistor duty for new production schedules before they are deployed.

### Troubleshooting Matrix

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Overvoltage trip on decel | Brake resistor absent, too large, or chopper disabled; ramp too short | Verify resistor value and wiring, enable the chopper, extend the ramp, or enable the overvoltage controller |
| Brake resistor overheating | Duty exceeds rating; chopper fault | Increase resistor rating, reduce braking duty, check the thermal interlock |
| Shared-bus nuisance trips | Mismatched thresholds; simultaneous chopper action | Align voltage settings; stagger chopper thresholds |
| Thyristor regen fuse blows during a mains dip | Commutation failure | Add mains-monitoring trip; verify fuse class; check the firing-angle limit |
| AFE current oscillation | Weak grid or filter resonance | Check short-circuit ratio; retune the current loops; enable active damping |
| PLL loses lock during sag | PLL bandwidth or voltage-normalization issue | Retune the PLL; add sag ride-through logic |
| Supercapacitor cells drift apart | Cell imbalance | Verify balancing circuits; check the cell temperature spread |

### Design Checklist

1. Quantify braking events: inertia, speed, decel time, cycle rate, and overhauling torque.
2. Compute peak and average regenerative power at the DC bus, including efficiencies.
3. Select the method (see the decision flow) and confirm the sink's absorption limits.
4. Size the brake resistor (if used) between $R_{min}$ and $R_{max}$ and verify pulse and average power.
5. Check bus voltage headroom against semiconductor ratings and trip thresholds.
6. For AFEs, design the line filter, the resonance frequency, and the damping, and check the short-circuit ratio.
7. Define behavior on grid loss, STO, and overhauling loads, including the mechanical brake.
8. Verify harmonic compliance at the point of common coupling.
9. Instrument the KPIs and thermal signals and connect them to plant monitoring.
10. Commission with a power analyzer and confirm signed power flow and bus voltage during the worst-case decel.

**Conclusion**

Regenerative drives address the fate of braking energy. The engineering work is to quantify that energy, choose an appropriate sink (resistor, shared bus, grid, or storage), and keep the DC-link voltage controlled during every operating and fault condition. Dynamic braking is simple and robust for occasional stops. Common DC bus sharing and AFEs recover energy for high-duty or overhauling applications, at the cost of added control, filter design, and grid-interaction requirements. Storage helps where grid export is limited or peaks are short. Telemetry and analytics on bus voltage, chopper losses, and regenerated energy let Industry 4.0 systems verify the benefit and detect degradation.

**Related Topics**

- Voltage-oriented and direct power control of PWM rectifiers
- LCL filter design and active damping
- Field-oriented control and flux-weakening of PMSMs
- Supercapacitor and battery management for DC-bus buffering
- DC microgrid design and droop control
- Power-quality standards (IEEE 519, IEC 61000-3-12) and harmonic mitigation
- Functional safety of drives (IEC 61800-5-2)
- Energy management and monitoring (ISO 50001, IEC 61800-9-2)
- Predictive maintenance of power electronics
- Digital twins for drive and DC-bus simulation