## Self Regulating and Integrating Processes

### Overview

A process is classified by what its **process variable (PV)** does after a sustained change in the **manipulated variable (MV)**. The PV is the measured quantity being controlled (level, temperature, pressure, flow). The MV is the quantity the controller adjusts (valve position, heater power, pump speed). Two classes cover most industrial loops:

- **Self-regulating process:** the PV moves to a new, constant steady-state value and stays there. The process itself supplies negative feedback that stops the movement.
- **Integrating process:** the PV keeps changing at a constant rate for as long as the MV differs from one specific value (the **balance point**). The process has no internal mechanism that stops the movement.

Both are commonly modeled with a dead time $\theta$ (the delay between an MV change and the first PV response). The self-regulating model is the **First-Order Plus Dead Time (FOPDT)** model, with gain $K$ and time constant $\tau$. The integrating model is the **Integrator Plus Dead Time (IPDT)** model, with integrating gain $K_i$.

The distinction determines how the loop is tested, which tuning formulas apply, whether proportional-only control leaves an offset, and how dangerous it is to leave the loop unattended.

**Key Points**

- A self-regulating process has a finite steady-state gain $K$. An integrating process has no steady state unless the MV sits at the balance point.
- The integrating gain $K_i$ is a *rate* (PV units per unit time per MV unit), and it is identified from the slope of the PV, not from a final value.
- A self-regulating process with a very large time constant behaves like an integrating process over a short observation window ("near-integrating"), and $K_i \approx K/\tau$.
- Proportional-only control leaves an offset after a setpoint change on a self-regulating process. On an integrating process it leaves no offset after a setpoint change but does leave an offset after a constant load change.
- Integrating processes can overflow, run empty, or run to a limit if the MV is wrong or the controller stops, so independent protection is required.

### Self-Regulation: The Underlying Concept

Self-regulation means the process contains an **internal negative feedback path**. As the PV moves away from its starting value, the process itself increases the opposing effect until the opposing effect cancels the original disturbance, so the PV settles.

Examples of internal feedback:

- **Gravity-drained tank:** a higher level raises the outlet head and the outflow, which pushes the level back down.
- **Heated vessel with heat loss:** a higher temperature increases the heat lost to the surroundings.
- **Gas vessel with a fixed downstream restriction:** a higher pressure increases the outflow through the restriction.
- **Motor with friction:** a higher speed increases the friction torque.

An integrating process lacks this feedback. Its PV depends on the accumulated difference between what flows in and what flows out, and no PV-dependent term closes the balance.

### Self-Regulating Processes

#### Model

For a step change $\Delta MV$ applied at $t=0$, a self-regulating process settles at a new value. The FOPDT model is:

$$\tau\frac{dPV(t)}{dt}+PV(t)=K\,MV(t-\theta)$$

with transfer function:

$$G(s)=\frac{K\,e^{-\theta s}}{\tau s+1}$$

and step response (after the dead time):

$$PV(t)=PV_0+K\,\Delta MV\left(1-e^{-(t-\theta)/\tau}\right),\qquad t\ge\theta$$

| Parameter | Meaning | Units |
| --- | --- | --- |
| $K$ | Steady-state change in PV per unit change in MV | PV unit per MV unit |
| $\tau$ | Time for the PV to cover 63.2 % of its total change after the dead time | seconds |
| $\theta$ | Delay before any response | seconds |

The initial slope of the response (immediately after the dead time) is $K\,\Delta MV/\tau$.

#### Physical Example: Gravity-Drained Tank

A tank of cross-sectional area $A$ obeys the mass balance:

$$A\frac{dh}{dt}=q_{in}-q_{out}$$

where $h$ is level, $q_{in}$ is inflow, and $q_{out}$ is outflow. If the outflow depends on level, $q_{out}=h/R$ (a linearized outlet resistance with $R$ in m per m³/s), the equation becomes:

$$AR\frac{dh}{dt}+h=R\,q_{in}$$

This is a first-order lag with $\tau=AR$ and $K=R$ (level change per unit inflow change).

For a turbulent orifice outlet, $q_{out}=C\sqrt{h}$, linearizing at the operating point $(h_0,q_0)$ gives:

$$R=\frac{dh}{dq}=\frac{2h_0}{q_0}\quad\Rightarrow\quad\tau=AR=\frac{2A h_0}{q_0}=\frac{2V_0}{q_0}$$

where $V_0=Ah_0$ is the stored volume. The time constant is therefore twice the residence time at the operating point. Both $K$ and $\tau$ grow with level, so the process is nonlinear.

#### Characteristic Behavior

- After a step in MV, the PV settles to a new value. After about $4\tau$ to $5\tau$ past the dead time, the response is more than 98 % complete.
- A constant load disturbance moves the PV to a new steady value even with no controller action.
- Open-loop, the process is stable, so a loop can run in manual without the PV running away (as long as the MV stays within safe limits).

#### Typical Examples

| Process | Why It Self-Regulates |
| --- | --- |
| Flow through a control valve | Flow reaches a value determined by valve position and pressure drop |
| Temperature of a heated or jacketed vessel with heat loss | Heat loss rises with temperature until it balances the heat input |
| Pressure of a vessel with a throttled outlet | Outflow rises with pressure |
| Level in a tank with gravity or orifice outflow | Outflow rises with level |
| Speed of a motor with load torque that rises with speed | Load torque eventually balances the motor torque |
| Concentration in a continuously stirred tank | Outlet concentration approaches the inlet concentration |

### Integrating Processes

#### Model

An integrating process responds to the *imbalance* between the MV and its balance value $MV_{bal}$ (the MV at which the PV holds still):

$$\frac{dPV(t)}{dt}=K_i\bigl(MV(t-\theta)-MV_{bal}\bigr)$$

with transfer function (for deviations from balance):

$$G(s)=\frac{K_i\,e^{-\theta s}}{s}$$

After a step $\Delta MV$ from the balance point, the PV ramps indefinitely:

$$PV(t)=PV_0+K_i\,\Delta MV\,(t-\theta),\qquad t\ge\theta$$

| Parameter | Meaning | Units |
| --- | --- | --- |
| $K_i$ | Rate of change of PV per unit MV imbalance | PV unit per second per MV unit |
| $\theta$ | Delay before the slope changes | seconds |
| $MV_{bal}$ | MV value at which the PV rate is zero | MV unit |

The balance point is not fixed. It shifts whenever an uncontrolled load changes (for example, when the outflow of a pumped tank changes).

#### Normalized Integrating Gain

When both PV and MV are expressed in percent of their spans, the integrating gain has units of inverse time:

$$K_{i,norm}=K_i\cdot\frac{MV_{span}}{PV_{span}}\quad\left[\text{s}^{-1}\right]$$

The reciprocal $1/K_{i,norm}$ is the time that a full-span MV imbalance (100 %) takes to sweep the PV across its full span. This is a useful sizing and sanity-check number, and many PLC PID blocks assume percent-of-span signals.

#### Physical Example: Tank with a Fixed-Rate Outflow

If the outflow $q_{out}$ is set independently of level (a fixed-speed positive-displacement pump, or a flow controller on the outlet), the mass balance $A\,dh/dt=q_{in}-q_{out}$ has no level-dependent term, so:

$$\frac{dh}{dt}=\frac{q_{in}-q_{out}}{A}$$

The level integrates the flow imbalance, and $K_i$ equals the flow gain of the inlet divided by the tank area.

**Example**

A tank has $A=1\ \text{m}^2$ and a level span of 2 m. The inlet valve is linear and delivers 0–0.02 m³/s over 0–100 % opening, so 1 % opening gives 0.0002 m³/s. The outlet is a fixed pump drawing 0.01 m³/s, which is balanced at 50 % valve opening, so $MV_{bal}=50$ %.

- Level rate per % valve: $0.0002/1=0.0002$ m/s, which is $0.0002/2\times100=0.01$ %span/s.
- Therefore $K_i=0.01\ \text{\%LV}/(\text{s}\cdot\text{\%MV})$, or $0.6\ \text{\%LV/min per \%MV}$.
- A +10 % valve step produces a ramp of $0.1$ %LV/s (6 %/min).
- At 50 % level, the tank takes about 500 s after the dead time to fill the remaining 50 % span.
- In normalized form $K_{i,norm}=0.01\ \text{s}^{-1}$, so $1/K_{i,norm}=100$ s to sweep the full span with a 100 % imbalance.

#### Variants

| Variant | Model | Typical Cause |
| --- | --- | --- |
| Pure integrator with dead time (IPDT) | $\dfrac{K_i e^{-\theta s}}{s}$ | Level with a fixed outflow |
| Integrator with a lag | $\dfrac{K_i e^{-\theta s}}{s(\tau_1 s+1)}$ | Level with a valve or sensor lag, speed-to-position |
| Leaky integrator | Very large $\tau$ self-regulating | Insulated vessel with small heat loss |
| Integrator with inverse response | Right-half-plane zero in the numerator | Boiler drum level (shrink and swell) |

#### Typical Examples

| Process | Why It Integrates |
| --- | --- |
| Level with pumped or flow-controlled outflow | Level accumulates the flow imbalance |
| Gas pressure in a closed vessel with fixed inflow and outflow | Mass accumulates in a fixed volume |
| Weight or inventory in a hopper, silo, or stockpile | Material accumulates |
| Position of a motorized valve or actuator commanded by speed | Position is the integral of velocity |
| Position of an axis commanded by velocity | Position is the integral of velocity |
| Temperature of a well-insulated batch vessel under constant heating | Energy accumulates |
| Speed of a rotating load with negligible friction, commanded by torque | Speed is the integral of acceleration |

### Side-by-Side Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 430" width="880" height="430" role="img" aria-label="Self-regulating versus integrating step response (svg_diagram)">
<rect width="880" height="430" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Self-Regulating versus Integrating Step Response (svg_diagram)</text>

<text x="225" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#111111`">(a) Self-regulating: PV settles</text>

<line x1="40" y1="70" x2="40" y2="340" stroke="`#333333`" stroke-width="2" />

<line x1="40" y1="340" x2="410" y2="340" stroke="`#333333`" stroke-width="2" marker-end="url(#arrSI)" />

<text x="8" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">PV</text>

<text x="414" y="344" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">time</text>

<line x1="60" y1="70" x2="60" y2="340" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="64" y="84" font-family="Arial, sans-serif" font-size="12" fill="`#1a56b3`">MV step (t0)</text>

<line x1="40" y1="320" x2="410" y2="320" stroke="`#bbbbbb`" stroke-width="1" stroke-dasharray="5,4" />

<text x="6" y="324" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">PV0</text>

<line x1="40" y1="140" x2="410" y2="140" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="210" y="132" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">PV0 + K·ΔMV (new steady state)</text>

<line x1="100" y1="320" x2="175" y2="140" stroke="`#b36b00`" stroke-width="1.5" stroke-dasharray="6,4" />

<polyline points="40,320 100,320 137.5,249.2 175,206.2 212.5,180.2 250,164.4 287.5,154.8 325,149 362.5,145.4 400,143.3" fill="none" stroke="`#c0392b`" stroke-width="3" />

<circle cx="175" cy="206.2" r="4" fill="`#c0392b`" />

<line x1="175" y1="206.2" x2="175" y2="340" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="182" y="228" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">63.2 % of ΔPV</text>

<text x="185" y="275" font-family="Arial, sans-serif" font-size="12" fill="`#b36b00`">dashed: initial slope K·ΔMV/τ</text>

<text x="60" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">t0</text>

<text x="104" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">t0+θ</text>

<text x="178" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">t0+θ+τ</text>

<line x1="60" y1="376" x2="100" y2="376" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arrSI)" marker-end="url(#arrSI)" />

<text x="80" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">θ</text>

<line x1="100" y1="376" x2="175" y2="376" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arrSI)" marker-end="url(#arrSI)" />

<text x="137" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">τ</text>

<text x="655" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#111111`">(b) Integrating: PV ramps</text>

<line x1="470" y1="70" x2="470" y2="340" stroke="`#333333`" stroke-width="2" />

<line x1="470" y1="340" x2="840" y2="340" stroke="`#333333`" stroke-width="2" marker-end="url(#arrSI)" />

<text x="438" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">PV</text>

<text x="844" y="344" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">time</text>

<line x1="490" y1="70" x2="490" y2="340" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="494" y="84" font-family="Arial, sans-serif" font-size="12" fill="`#1a56b3`">MV step (t0)</text>

<line x1="470" y1="320" x2="840" y2="320" stroke="`#bbbbbb`" stroke-width="1" stroke-dasharray="5,4" />

<text x="436" y="324" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">PV0</text>

<polyline points="470,320 530,320 830,80" fill="none" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrSI)" />

<text x="540" y="190" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">slope = Ki·ΔMV</text>

<text x="540" y="206" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">(no new steady state)</text>

<text x="640" y="300" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">continues until a limit is reached</text>

<text x="490" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">t0</text>

<text x="534" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">t0+θ</text>

<line x1="490" y1="376" x2="530" y2="376" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arrSI)" marker-end="url(#arrSI)" />

<text x="510" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">θ</text>

<text x="440" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Both panels: the same MV step applied at t0, with the same dead time θ</text>

</svg>

| Characteristic | Self-Regulating | Integrating |
| --- | --- | --- |
| PV after a sustained MV step | Settles at a new constant value | Ramps at a constant rate indefinitely |
| Steady state in open loop | Exists for every MV | Exists only at the balance point $MV_{bal}$ |
| Model | $\dfrac{K e^{-\theta s}}{\tau s+1}$ | $\dfrac{K_i e^{-\theta s}}{s}$ |
| Gain meaning | Final PV change per MV change | PV *rate* per MV imbalance |
| Gain at zero frequency | Finite ($K$) | Infinite (pole at the origin) |
| Phase lag at low frequency | Approaches $0^\circ$ | Approaches $-90^\circ$ |
| Time parameter | $\tau$ (speed of settling) | None, or a small lag if present |
| Constant load disturbance, no controller | PV shifts to a new steady value | PV ramps without limit |
| P-only offset after a setpoint change | Yes, fraction $1/(1+KK_c)$ of the step | None |
| P-only offset after a constant load change | Yes | Yes |
| Difficulty indicator | $\theta/\tau$ | $K_{i,norm}\,\theta$ |
| Open-loop risk | Low | High (overflow, runout, or drift to a limit) |
| Bump test | Wait for settling | Observe slope change and stop before limits |

### Near-Integrating Processes

A self-regulating process with a long time constant looks like an integrator over a short window. For small $t'$ (time after the dead time), the exponential is nearly linear:

$$PV(t)-PV_0=K\,\Delta MV\left(1-e^{-t'/\tau}\right)\approx\frac{K}{\tau}\,\Delta MV\,t'\qquad\Rightarrow\qquad K_i\approx\frac{K}{\tau}$$

**Example**

The gravity-drained tank with $A=1\ \text{m}^2$, $h_0=1$ m, $q_0=0.01\ \text{m}^3/\text{s}$ has $R=2h_0/q_0=200$ and $\tau=AR=200$ s. Per % valve opening, $K=R\times0.0002=0.04$ m, which is 2 %span per %MV, so a +10 % valve step gives $\Delta PV_{ss}=20$ %span. The equivalent integrating gain is $K/\tau=2/200=0.01\ \text{\%LV}/(\text{s}\cdot\text{\%MV})$, identical to the fixed-outflow tank above.

**Output**

PV change after the dead time for a +10 % valve step (self-regulating: $20(1-e^{-t'/200})$; integrating: $0.1\,t'$):

| Time After Dead Time $t'$ | Self-Regulating ΔPV (%LV) | Integrating ΔPV (%LV) | Difference |
| --- | --- | --- | --- |
| 20 s | 1.90 | 2.0 | 5 % |
| 50 s | 4.42 | 5.0 | 12 % |
| 100 s | 7.87 | 10.0 | 21 % |
| 200 s | 12.64 | 20.0 | 37 % |
| 400 s | 17.29 | 40.0 | 57 % |

The two responses match closely for $t'\lesssim0.1\tau$ and diverge as the self-regulating PV flattens toward 20 %. A test that stops after a small fraction of $\tau$ cannot tell the two classes apart. [Inference: the commonly quoted guidance that a loop with $\tau$ much larger than the closed-loop response time may be treated as integrating is application dependent.]

### Identifying Process Type and Parameters

```mermaid
flowchart TD
    A["Controller in manual, PV steady or ramping at a constant rate"] --> B["Apply MV step and log PV at a fixed sample time"]
    B --> C{"PV behavior after the dead time"}
    C -->|"Levels off at a new constant value"| D["Self-regulating"]
    C -->|"Continues at a new constant slope"| E["Integrating"]
    C -->|"Accelerates away from the start value"| F["Open-loop unstable"]
    D --> G{"Test long enough to see settling, about 4 time constants?"}
    G -->|"Yes"| H["Compute K, tau, theta from the settled response"]
    G -->|"No, PV still rising"| I["Near-integrating: extend the test or use Ki approximately K/tau"]
    E --> J["Compute Ki from the slope change and theta from the delay"]
    J --> K2["Compute balance point from the slope before the step"]
```

#### Self-Regulating: Two-Point Method

Read the times $t_{28.3}$ and $t_{63.2}$ (from the MV step) at which the PV has covered 28.3 % and 63.2 % of its total change:

$$K=\frac{PV_{ss}-PV_0}{MV_1-MV_0},\qquad \tau=1.5\,(t_{63.2}-t_{28.3}),\qquad \theta=t_{63.2}-\tau$$

#### Integrating: Slope-Change Method

For an integrating process, the PV need not be at rest before the test. The method needs only the PV slope before and after the MV step:

$$K_i=\frac{s_1-s_0}{MV_1-MV_0},\qquad \theta=t_{break}-t_{step},\qquad MV_{bal}=MV_0-\frac{s_0}{K_i}$$

where $s_0$ and $s_1$ are the PV slopes (PV units per second) before and after the step, $t_{step}$ is the instant of the MV step, and $t_{break}$ is the instant the slope begins to change. The slopes are best estimated by linear regression over a window of logged samples, because a single two-point difference amplifies noise.

**Example**

The level loop is in manual with the MV at 50 % and the level holding still ($s_0=0$). The MV is stepped to 60 % at $t_{step}=0$ s. The level begins to ramp at $t_{break}=5$ s with a measured slope $s_1=0.10$ %LV/s.

$$K_i=\frac{0.10-0}{60-50}=0.01\ \text{\%LV}/(\text{s}\cdot\text{\%MV}),\qquad\theta=5\ \text{s},\qquad MV_{bal}=50-\frac{0}{0.01}=50\ \%$$

If the level had instead been drifting at $s_0=-0.02$ %LV/s with the MV at 45 %, the same step response would give a balance point of $MV_{bal}=45-(-0.02)/0.01=47$ %.

#### Common Identification Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Treating a near-integrating process as a pure integrator after a long test | Gain overestimated because the PV is already flattening |
| Treating an integrating process as self-regulating from a short test | Controller too aggressive because there is no natural settling |
| Step too large on an integrating process | PV reaches an alarm, overflow, or empty limit before the slope is measured |
| Unmeasured load changes during the test | Slope change misattributed to the MV step |
| Slope from only two noisy points | Large error in $K_i$ and $MV_{bal}$ |
| Tank geometry not constant (horizontal cylinder, sphere, cone) | $K_i$ varies with level, so a single test describes only that level region |
| Valve stiction or deadband | Slope change delayed, so $\theta$ is overestimated |

### Effect on Controller Design

#### Offset Behavior

For a self-regulating process, a proportional-only controller (gain $K_c$) driving a process of gain $K$ reaches a steady state in which the fraction of a setpoint step that remains as error is:

$$\frac{e_{ss}}{\Delta SP}=\frac{1}{1+K K_c}$$

For an integrating process under proportional-only control, the setpoint response has no steady-state error, because the process itself integrates. Ignoring dead time:

$$\frac{PV(s)}{SP(s)}=\frac{K_iK_c}{s+K_iK_c},\qquad\tau_{cl}=\frac{1}{K_iK_c}$$

A constant load disturbance $d$ (expressed in MV units) does leave an offset:

$$e_{ss}=\frac{d}{K_c}$$

because the controller output must differ from its bias by $d$ to restore the balance, and a proportional controller only changes its output in response to a nonzero error.

**Example**

Level loop with $K_i=0.01\ \text{s}^{-1}$ (percent-of-span units) and $K_c=2.5$:

- $\tau_{cl}=1/(0.01\times2.5)=40$ s.
- A 5 % load disturbance leaves an offset of $5/2.5=2.0$ %LV.

**Output**

Closed-loop response to a +10 % setpoint step with P-only control (analytic delay-free model, $\Delta PV=10(1-e^{-t/40})$):

| Time | ΔPV (%LV) | Remaining Error (%LV) |
| --- | --- | --- |
| 40 s | 6.32 | 3.68 |
| 80 s | 8.65 | 1.35 |
| 120 s | 9.50 | 0.50 |
| 160 s | 9.82 | 0.18 |
| 200 s | 9.93 | 0.07 |

The actual response with $\theta=5$ s is delayed by roughly the dead time and may deviate slightly from this ideal curve.

#### PI Control of an Integrating Process

With an ideal PI controller $C(s)=K_c\left(1+\dfrac{1}{T_is}\right)$ on a pure integrator (no dead time), the closed-loop characteristic equation is:

$$s^2+K_iK_c\,s+\frac{K_iK_c}{T_i}=0$$

which gives:

$$\omega_n=\sqrt{\frac{K_iK_c}{T_i}},\qquad\zeta=\frac{1}{2}\sqrt{K_iK_cT_i}$$

Choosing $T_i$ too small (strong integral action) makes $\zeta$ small and the level oscillate. Choosing $T_i=4/(K_iK_c)$ gives $\zeta=1$. Two features are specific to integrating processes:

- The loop contains two integrators (one in the process, one in the controller), so the low-frequency phase lag approaches $-180^\circ$. Integral time cannot be made short without eroding the phase margin.
- A setpoint step produces overshoot even with good tuning, because of the zero introduced by the PI controller. Remedies are setpoint ramping, setpoint weighting (reducing the proportional action on setpoint changes), or two-degree-of-freedom algorithms.

#### Dead-Time Limit

With P-only control on an IPDT process, the loop's phase equals $-\pi/2-\omega\theta$. The phase reaches $-\pi$ at $\omega_u=\pi/(2\theta)$, so the ultimate gain and period are:

$$K_u=\frac{\pi}{2K_i\theta},\qquad P_u=4\theta$$

For $K_i=0.01\ \text{s}^{-1}$ and $\theta=5$ s: $K_u=31.4$ and $P_u=20$ s. Controller gains approaching $K_u$ produce sustained oscillation, and the additional phase lag from integral action makes the practical limit lower.

#### Starting-Point Tuning Rules for Integrating Processes

For a PI controller on an IPDT model (ideal PI form; gains in percent-of-span units; $T_i$ in seconds):

| Method | $K_c$ | $T_i$ |
| --- | --- | --- |
| SIMC with closed-loop time constant $\tau_c$ | $\dfrac{1}{K_i(\tau_c+\theta)}$ | $4(\tau_c+\theta)$ |
| Lambda (IMC) with closed-loop time constant $\lambda$ | $\dfrac{2\lambda+\theta}{K_i(\lambda+\theta)^2}$ | $2\lambda+\theta$ |
| Ziegler–Nichols reaction curve | $\dfrac{0.9}{K_i\theta}$ | $3.33\,\theta$ |

For $K_i=0.01$, $\theta=5$ s, and $\tau_c=\lambda=20$ s:

| Method | $K_c$ | $T_i$ (s) | $\zeta$ (delay-free) |
| --- | --- | --- | --- |
| SIMC | $\dfrac{1}{0.01\times25}=4.0$ | $4\times25=100$ | 1.00 |
| Lambda | $\dfrac{45}{0.01\times625}=7.2$ | 45 | 0.90 |
| Ziegler–Nichols | $\dfrac{0.9}{0.01\times5}=18$ | 16.65 | 0.87 |

The Ziegler–Nichols gain is more than half of $K_u$, so a dead-time loop is unlikely to be well damped. [Inference: reaction-curve settings on integrating processes are usually detuned in practice.] The exact formulas, the PID algorithm form (ideal, series, or parallel), and the units (gain versus proportional band, seconds versus minutes) vary between references and vendors, so these are starting points to be verified during commissioning.

#### Control Strategies for Integrating Processes

| Strategy | Description | When Used |
| --- | --- | --- |
| Averaging level control | Low-gain P or PI sized so the PV uses the allowed band, smoothing the outflow | Surge tanks that protect downstream units |
| Tight level control | Higher gain, PI | Tanks that feed processes needing a stable level or inventory |
| Gap (dead-band) control | Low or zero gain within a band around the setpoint, higher gain outside | Absorbing disturbances while limiting output movement |
| Cascade | Level controller sets the setpoint of an inner flow controller | Cancels flow nonlinearity (valve) and fast flow disturbances |
| Feedforward | Measured inflow adjusts the outflow | Large, measurable inflow disturbances |
| Nonlinear gain scheduling | Gain adjusted with level | Non-prismatic vessels |

For averaging control, a P-only gain can be chosen so that the permitted PV band maps onto the permitted output swing:

$$K_c\approx\frac{\Delta CO_{allowed}}{\Delta PV_{band}}$$

For a level band of 30–70 % (40 % wide) mapped onto a 0–100 % output, $K_c\approx100/40=2.5$.

#### Self-Regulating Processes: Control Notes

- PI control is typical. Integral action removes the offset that proportional action leaves.
- The ratio $\theta/\tau$ guides the choice of tuning approach (aggressive for small ratios, cautious for large ratios).
- A manual-mode hold is generally safe, because the PV does not run away.

#### Nonlinear Geometry

For a vessel with variable cross-section $A(h)$, the integrating gain depends on level:

$$K_i(h)=\frac{K_q}{A(h)}$$

where $K_q$ is the flow gain of the actuator. Horizontal cylinders and spheres have the largest surface area near mid-level, so $K_i$ is smallest there and increases near the top and bottom. Typical remedies are a level-to-volume strapping table, gain scheduling by level region, or controlling the *volume* (with level converted through the table) rather than the raw level.

### Implementation in a PLC

#### Sampling and Task Considerations

- Run each loop in a fixed-interval (cyclic) task so that the sample time $T_s$ used in the calculations equals the real execution period.
- Sampling and any I/O latency add effective dead time (about $T_s/2$ plus latency), which matters more for integrating loops because $K_u$ is inversely proportional to $\theta$.
- Select the PID block's direction (direct or reverse acting) from the sign of the gain. For the inlet-valve level example, increasing the valve raises the level, so the controller is reverse acting.
- Behavior of task scheduling, instruction names, and block parameters varies by PLC platform.

#### Process Simulator Supporting Both Types

A simulator that reproduces both behaviors lets the control logic be tested without live equipment. The discrete forms are exact for a piecewise-constant (zero-order-hold) input:

$$\text{Self-regulating: }\ x_k=a\,x_{k-1}+K(1-a)\,u_{eff,k},\quad a=e^{-T_s/\tau}$$



$$\text{Integrating: }\ y_k=y_{k-1}+K_iT_s\,u_{eff,k}$$

where $u_{eff,k}=(u_{k-N}-u_{ref})+d_k$ is the delayed MV deviation plus the load disturbance, and $N=\operatorname{round}(\theta/T_s)$.

```pascal
FUNCTION_BLOCK FB_ProcessSim
VAR_INPUT
    ProcType : INT   := 0;       // 0 = self-regulating (FOPDT), 1 = integrating (IPDT)
    U        : REAL;             // MV (%)
    U_Ref    : REAL  := 50.0;    // MV at equilibrium (type 0) or at the balance point (type 1)
    K        : REAL  := 2.0;     // type 0: PV units per MV unit | type 1: PV units per second per MV unit
    Tau      : REAL  := 200.0;   // time constant (s), used only when ProcType = 0
    Theta    : REAL  := 5.0;     // dead time (s)
    Ts       : REAL  := 0.1;     // execution period (s), must equal the task interval
    Load     : REAL  := 0.0;     // load disturbance in MV units (applied without delay)
    Y_Min    : REAL  := 0.0;     // physical lower limit of the PV (e.g., empty tank)
    Y_Max    : REAL  := 100.0;   // physical upper limit of the PV (e.g., full tank)
    Init     : BOOL;             // TRUE on the first call to initialize at steady state
    Y_Init   : REAL  := 50.0;    // initial PV when Init = TRUE
END_VAR
VAR_OUTPUT
    Y : REAL;                    // simulated PV
END_VAR
VAR
    Buf     : ARRAY[0..199] OF REAL;   // circular delay buffer (maximum delay 199 samples)
    Idx     : INT := 0;
    ReadIdx : INT;
    N       : INT;
    A       : REAL;
    X       : REAL;                    // type 0: PV deviation from Y_Ref
    Y_Ref   : REAL;
    Yi      : REAL;                    // type 1: PV state
    UEff    : REAL;
    i       : INT;
END_VAR

// Delay in samples, limited to the buffer size
IF Ts > 0.0 THEN
    N := LIMIT(0, REAL_TO_INT(Theta / Ts), 199);
ELSE
    N := 0;
END_IF;

IF Init THEN
    Y_Ref := Y_Init;
    X     := 0.0;
    Yi    := Y_Init;
    Idx   := 0;
    FOR i := 0 TO 199 DO
        Buf[i] := U_Ref;               // pre-fill with the equilibrium input
    END_FOR;
END_IF;

// Write the newest MV sample and read the delayed one
Buf[Idx] := U;
ReadIdx  := Idx - N;
IF ReadIdx < 0 THEN
    ReadIdx := ReadIdx + 200;
END_IF;
UEff := (Buf[ReadIdx] - U_Ref) + Load;
Idx  := (Idx + 1) MOD 200;

IF ProcType = 0 THEN
    // Self-regulating: first-order lag with exact discretization
    IF (Tau > 0.0) AND (Ts > 0.0) THEN
        A := EXP(-Ts / Tau);
        X := A * X + K * (1.0 - A) * UEff;
    ELSE
        X := K * UEff;
    END_IF;
    Y := LIMIT(Y_Min, Y_Ref + X, Y_Max);
ELSE
    // Integrating: accumulate the imbalance, clamped at the physical limits
    Yi := LIMIT(Y_Min, Yi + K * Ts * UEff, Y_Max);
    Y  := Yi;
END_IF;
END_FUNCTION_BLOCK
```

Assert `Init` with `U` equal to `U_Ref` on the first call so the simulator starts in balance. The buffer must be enlarged if $\theta/T_s$ exceeds 199. Array syntax, `MOD`, and function-block instance behavior may vary by PLC platform.

#### Identifying Integrating Parameters from Logged Data

```pascal
FUNCTION FC_IntegratingId : BOOL
VAR_INPUT
    Slope0  : REAL;     // PV slope before the step (PV units per second)
    Slope1  : REAL;     // PV slope after the step (PV units per second)
    MV0     : REAL;     // MV before the step
    MV1     : REAL;     // MV after the step
    T_Step  : REAL;     // instant of the MV step (s)
    T_Break : REAL;     // instant the PV slope begins to change (s)
END_VAR
VAR_OUTPUT
    Ki    : REAL;       // integrating gain (PV units per second per MV unit)
    Theta : REAL;       // dead time (s)
    MVBal : REAL;       // balance point MV
END_VAR

FC_IntegratingId := FALSE;
Ki := 0.0; Theta := 0.0; MVBal := MV0;

IF (MV1 <> MV0) THEN
    Ki    := (Slope1 - Slope0) / (MV1 - MV0);
    Theta := T_Break - T_Step;
    IF Ki <> 0.0 THEN
        MVBal := MV0 - Slope0 / Ki;
        FC_IntegratingId := (Theta >= 0.0);   // negative theta indicates an inconsistent test
    END_IF;
END_IF;
END_FUNCTION
```

With the first example's inputs (`Slope0 = 0.0`, `Slope1 = 0.10`, `MV0 = 50.0`, `MV1 = 60.0`, `T_Step = 0.0`, `T_Break = 5.0`), the function returns `Ki = 0.01`, `Theta = 5.0`, `MVBal = 50.0`, and `TRUE`.

#### Closed-Loop Test Program

This program closes a proportional-only reverse-acting level loop around the simulated integrating tank.

```pascal
PROGRAM PRG_LevelLoopDemo
VAR
    Sim       : FB_ProcessSim;
    SP        : REAL := 50.0;      // level setpoint (%)
    PV        : REAL;              // simulated level (%)
    MV        : REAL := 50.0;      // inlet valve command (%)
    Kc        : REAL := 2.5;       // % output per % level error
    Bias      : REAL := 50.0;      // output at zero error (nominal balance point)
    Ts        : REAL := 0.1;       // cyclic task interval (s)
    Load      : REAL := 0.0;       // load disturbance in % valve equivalent
    FirstScan : BOOL := TRUE;
END_VAR

// Process: integrating tank, Ki = 0.01 %LV/(s*%MV), theta = 5 s
Sim(ProcType := 1,
    U        := MV,
    U_Ref    := 50.0,
    K        := 0.01,
    Tau      := 0.0,
    Theta    := 5.0,
    Ts       := Ts,
    Load     := Load,
    Y_Min    := 0.0,
    Y_Max    := 100.0,
    Init     := FirstScan,
    Y_Init   := 50.0);
PV := Sim.Y;

// Proportional controller (reverse acting: level below SP increases the valve opening)
MV := LIMIT(0.0, Bias + Kc * (SP - PV), 100.0);

FirstScan := FALSE;
END_PROGRAM
```

**Output**

Expected behavior of the program (delay-free analytic approximations):

| Scenario | Expected Result |
| --- | --- |
| `SP` stepped from 50 to 60, `Load = 0` | PV approaches 60 %LV with $\tau_{cl}\approx40$ s and no steady-state error |
| `SP = 50`, `Load` set to 5 | PV settles near 52 %LV, an offset of $d/K_c=2.0$ %LV |
| `Kc` raised toward 31 (with $\theta=5$ s) | Sustained oscillation approaching a period of about 20 s |
| `Load` large enough to saturate `MV` at 0 or 100 % | PV ramps to `Y_Min` or `Y_Max` and stays |

The dead time modifies the transient and adds small overshoot as $K_c$ grows. Results depend on the task interval and platform.

### Operational and Safety Considerations

- **Integrating processes need independent protection.** High-high and low-low trips, overflow protection, and interlocks must not depend on the control loop. Control-loop limits and output clamps are operational conveniences, not safety functions.
- **Manual mode is more demanding.** On an integrating process the operator must hold the MV at the (moving) balance point to keep the PV steady. A self-regulating process tolerates an unattended manual output far better.
- **Define fail-safe output behavior.** On a PV sensor fault or communication loss, decide whether the output holds, goes to a safe position, or is replaced by a conservative fixed value, because the effect of "hold" on an integrating process is a slow drift to a limit.
- **Anti-windup is essential.** When the MV saturates (pump at maximum, valve fully closed), the integral term keeps accumulating on both process types, and on an integrating process the resulting overshoot can be large. Use back-calculation, conditional integration, or external reset tracking.
- **Rate-limit setpoint changes** on integrating loops to reduce overshoot caused by PI action.
- **Alarm on saturation time and deviation.** A PV that continues moving while the MV is at a limit indicates insufficient actuator capacity or an unmeasured load.
- **Bump tests on integrating processes** require a small step, pre-agreed PV limits, and a plan to return the MV to the balance point.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Level oscillates slowly with a long period | Integral time too short for an integrating process | Increase $T_i$ toward $4/(K_iK_c)$ or reduce $K_c$ |
| Large overshoot on setpoint changes, no overshoot on load changes | PI zero acting on setpoint | Use setpoint ramping or weighting |
| PV never reaches setpoint with P-only on a self-regulating loop | Offset $1/(1+KK_c)$ | Add integral action |
| Level sits off setpoint by a constant amount under P-only | Constant load, offset $d/K_c$ | Add integral action or accept the offset (averaging control) |
| PV drifts to a limit in manual | Integrating process off its balance point | Adjust MV to the balance point; confirm independent trips |
| Loop well tuned at mid-level but oscillates near top and bottom | Geometry nonlinearity ($K_i$ varies with $A(h)$) | Gain scheduling or volume-based control |
| Identified model seems integrating in a short test but the loop behaves differently | Near-integrating self-regulating process | Extend the test and compare $K/\tau$ with the slope |
| Limit cycle of small amplitude with a stepping output | Valve stiction or deadband | Stroke-test the valve and review the positioner |

**Key Points**

- Classify the process first by a bump test: settling means self-regulating, a persistent slope means integrating.
- Record the test conditions (operating level, load, step size) together with each identified model, because $K$, $\tau$, and $K_i$ shift with operating point.
- Keep units consistent: $K_i$ is a rate, so confusing seconds with minutes produces gains that are off by a factor of 60.
- Use percent-of-span signals for PID blocks and verify the block's time unit and gain convention before entering tuning values.
- Treat tuning formulas as starting points and confirm closed-loop behavior with a small, safe setpoint step.
- Do not rely on the control loop for equipment protection on integrating processes.

**Conclusion**

Self-regulating and integrating processes differ in one fundamental respect: whether the process contains internal negative feedback that arrests the PV. A self-regulating process settles at a finite-gain steady state, is characterized by $K$, $\tau$, and $\theta$, and leaves a proportional-only controller with a setpoint offset. An integrating process accumulates the imbalance between what is applied and what is removed, is characterized by $K_i$ and $\theta$, has no steady state away from the balance point, and demands more careful handling of overshoot, anti-windup, and protective limits. Recognizing that a slow self-regulating process can masquerade as an integrating one over a short test, and that tank geometry makes the integrating gain vary with level, prevents the most common identification and tuning mistakes.

**Related Topics**

- Open-loop step testing and data logging in PLCs
- First-order plus dead time (FOPDT) model identification
- PID tuning methods (Ziegler–Nichols, Lambda, SIMC, IMC)
- Anti-windup and bumpless transfer
- Averaging level control and gap control
- Cascade, ratio, and feedforward level control
- Three-element boiler drum level control and inverse response
- Open-loop unstable and runaway processes
- Setpoint weighting and two-degree-of-freedom PID
- Level measurement, strapping tables, and nonlinear vessel geometry
- Frequency-domain analysis: gain margin and phase margin
- Loop performance monitoring and valve stiction detection