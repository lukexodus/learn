## Cascade, Ratio, and Feedforward Control


### Overview

Single-loop feedback control is reactive. A disturbance must first move the controlled variable before the controller acts. **Cascade**, **ratio**, and **feedforward** control are multi-variable structures built from ordinary PID loops that use extra measurements to act earlier or to enforce relationships between variables.

| Structure | Extra information used | What it improves | Main requirement |
| --- | --- | --- | --- |
| Cascade | A measured intermediate (secondary) variable between the actuator and the controlled variable | Rejection of disturbances that enter the secondary loop; actuator nonlinearity; speed of response | Secondary loop must be measurable and clearly faster than the primary |
| Ratio | A measured "wild" (uncontrolled) flow or quantity | Keeps two quantities in a fixed or trimmed proportion | Reliable, comparable measurements of both quantities |
| Feedforward | A measured disturbance (or the setpoint/reference trajectory) | Cancels a disturbance before it reaches the output | Reasonably accurate model of the disturbance and process paths |

**Relevance to Cyber-Physical Systems and Industry 4.0:**

- Cascade appears in servo drives (position, velocity, and current loops), temperature control with a jacket or fuel-flow inner loop, and valve positioners.
- Ratio control appears in combustion air-fuel control, blending, dosing, and electronic gearing between motion axes.
- Feedforward appears in boilers, heat exchangers, and trajectory-based motion control.
- In smart-factory architectures, MES or recipe systems commonly supply ratio setpoints, while edge services supply disturbance forecasts or soft-sensor values. Product-specific integration details vary [Unverified].

### Prerequisite Refreshers

**First-Order Plus Dead Time (FOPDT) model.** A process is approximated by a static gain $K$, a time constant $\tau$, and a pure delay $\theta$:

$$G(s)=\frac{K\,e^{-\theta s}}{\tau s+1}$$

**Closed-loop response to a disturbance.** For a process $G_p$ (input $u$ to output $y$), a disturbance path $G_d$, and a feedback controller $G_c$ with unity feedback:

$$y=\frac{G_pG_c}{1+G_pG_c}\,r+\frac{G_d}{1+G_pG_c}\,d$$

The factor $S=\dfrac{1}{1+G_pG_c}$ is the sensitivity function. Disturbance rejection is limited by how large $|G_pG_c|$ can be made without losing stability margin.

**Anti-windup by back-calculation (tracking).** When an actuator saturates, the PID integral state is corrected with a term proportional to $(u_{\text{applied}}-v)$, where $v$ is the unsaturated command and $u_{\text{applied}}$ is the limited command or the measured actuator position. It uses a tracking time constant $T_t$. It matters here because cascade and override structures rely on the same tracking idea.

**Tustin (bilinear) discretization.** Substituting $s\leftarrow\dfrac{2}{T_s}\dfrac{1-z^{-1}}{1+z^{-1}}$ converts a continuous transfer function into a discrete one for a sampling period $T_s$. It is used below for the lead-lag filter.

### Cascade Control

#### Structure

A cascade uses two controllers in nested loops. The **secondary (inner, slave)** controller $C_2$ regulates an intermediate variable $y_2$ that responds quickly to the manipulated variable. The **primary (outer, master)** controller $C_1$ regulates the process output $y_1$ and its output is the setpoint $r_2$ of the secondary controller.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Cascade Control Block Diagram</title>
<text x="410" y="22" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Cascade Control Block Diagram</text>
<text x="8" y="124" font-size="13" fill="currentColor" stroke="none">r</text>
<line x1="24" y1="130" x2="69" y2="130" marker-end="url(#arrC)" />
<circle cx="85" cy="130" r="14" />
<text x="64" y="120" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="91" y="164" font-size="11" fill="currentColor" stroke="none">−</text>
<line x1="99" y1="130" x2="139" y2="130" marker-end="url(#arrC)" />
<rect x="140" y="112" width="80" height="36" />
<text x="180" y="135" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">C1</text>
<text x="180" y="104" text-anchor="middle" font-size="10" fill="currentColor" stroke="none">primary</text>
<line x1="220" y1="130" x2="254" y2="130" marker-end="url(#arrC)" />
<text x="232" y="122" font-size="12" fill="currentColor" stroke="none">r2</text>
<circle cx="270" cy="130" r="14" />
<text x="249" y="120" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="276" y="164" font-size="11" fill="currentColor" stroke="none">−</text>
<line x1="284" y1="130" x2="319" y2="130" marker-end="url(#arrC)" />
<rect x="320" y="112" width="80" height="36" />
<text x="360" y="135" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">C2</text>
<text x="360" y="104" text-anchor="middle" font-size="10" fill="currentColor" stroke="none">secondary</text>
<line x1="400" y1="130" x2="439" y2="130" marker-end="url(#arrC)" />
<text x="414" y="122" font-size="12" fill="currentColor" stroke="none">u</text>
<rect x="440" y="112" width="80" height="36" />
<text x="480" y="135" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">G2</text>
<line x1="520" y1="130" x2="565" y2="130" marker-end="url(#arrC)" />
<circle cx="580" cy="130" r="14" />
<text x="560" y="120" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="586" y="104" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="596" y="66" font-size="13" fill="currentColor" stroke="none">d2</text>
<line x1="580" y1="70" x2="580" y2="115" marker-end="url(#arrC)" />
<line x1="594" y1="130" x2="659" y2="130" />
<circle cx="620" cy="130" r="3" fill="currentColor" />
<text x="626" y="122" font-size="12" fill="currentColor" stroke="none">y2</text>
<line x1="659" y1="130" x2="659" y2="130" />
<rect x="660" y="112" width="80" height="36" />
<text x="700" y="135" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">G1</text>
<line x1="740" y1="130" x2="800" y2="130" marker-end="url(#arrC)" />
<circle cx="770" cy="130" r="3" fill="currentColor" />
<text x="778" y="122" font-size="12" fill="currentColor" stroke="none">y1</text>
<polyline points="620,130 620,200 270,200 270,145" marker-end="url(#arrC)" />
<text x="445" y="192" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">fast inner feedback (y2)</text>
<polyline points="770,130 770,260 85,260 85,145" marker-end="url(#arrC)" />
<text x="430" y="252" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">slow outer feedback (y1)</text>
</svg>

```mermaid
flowchart LR
    R["Primary setpoint r"] --> C1["Primary controller C1 (outer)"]
    C1 -->|"secondary setpoint r2"| C2["Secondary controller C2 (inner)"]
    C2 --> G2["Actuator and secondary process G2"]
    D2["Disturbance d2"] --> Y2
    G2 --> Y2["Secondary variable y2"]
    Y2 --> G1["Primary process G1"]
    G1 --> Y1["Primary variable y1"]
    Y2 -.->|"fast feedback"| C2
    Y1 -.->|"slow feedback"| C1
```

#### Mathematical Analysis

Let the secondary process be $y_2=G_2u+d_2$ (the disturbance $d_2$ adds directly to the secondary variable) and the primary process be $y_1=G_1y_2$. The inner loop gives

$$y_2=T_2\,r_2+S_2\,d_2,\qquad T_2=\frac{C_2G_2}{1+C_2G_2},\quad S_2=\frac{1}{1+C_2G_2}$$

With $r_2=C_1(r-y_1)$ and $y_1=G_1y_2$, the overall responses are

$$y_1=\frac{C_1G_1T_2}{1+C_1G_1T_2}\,r+\frac{G_1S_2}{1+C_1G_1T_2}\,d_2$$

Two consequences follow.

1. **Disturbance attenuation in the inner loop.** A disturbance entering at the secondary variable is first attenuated by $S_2$ before it reaches the primary process. Without the inner loop, the primary controller alone would be fighting the whole disturbance path.
2. **Faster effective plant for the outer loop.** From the outer controller's viewpoint the plant is $G_1T_2$, and the inner closed loop $T_2$ is faster than the open-loop $G_2$ if $C_2$ is designed with a higher bandwidth. This allows a higher outer-loop gain and a better disturbance response for the same stability margins [Inference: the achievable improvement depends on actuator limits, noise, and unmodeled dynamics].

The inner loop also **linearizes** the actuator. A valve positioner, for example, reduces the effects of stiction, hysteresis, and supply-pressure changes on the primary loop, since they appear inside the inner loop.

#### Conditions for Effective Cascade

- The secondary variable $y_2$ must be measurable, affected by the manipulated variable $u$, and influenced by the main disturbances.
- The secondary loop must be **significantly faster** than the primary. A commonly cited guideline is a time-scale ratio of at least 3 to 5, and sometimes 10 [Unverified: rule of thumb, sources differ].
- Disturbances that enter only the primary process and never affect $y_2$ are not helped by the inner loop.
- Dead time in the secondary loop should be small relative to the primary loop's dead time. Otherwise the inner loop gains little.
- The secondary measurement must have acceptable noise, since a high-gain inner loop amplifies it.

#### Typical Cascade Pairs

| Application | Primary variable | Secondary variable | Manipulated element |
| --- | --- | --- | --- |
| Jacketed reactor | Reactor temperature | Jacket temperature | Coolant valve |
| Fired heater | Outlet temperature | Fuel flow (or fuel pressure) | Fuel valve |
| Drum level | Drum level | Feedwater flow | Feedwater valve |
| Heat exchanger | Outlet temperature | Steam flow | Steam valve |
| Servo axis | Position | Velocity (and inside it, motor current) | Power stage / torque command |
| Valve | Flow, pressure, or level | Valve stem position | Actuator / positioner |

#### Tuning Procedure

1. **Tune the inner loop first.** Put the outer controller in manual and give the secondary controller a local setpoint. Run a step test on $y_2$ and tune $C_2$ using any standard method. P-only or PI control is common, and derivative action is rarely used in the inner loop because of noise [Unverified: common practice].
2. **Close the cascade.** Switch the secondary to remote (cascade) setpoint. The outer loop now sees $G_1T_2$.
3. **Tune the outer loop second.** Run a step test on $r_2$ (or $u$-equivalent) and fit a model of $G_1T_2$ for use with the chosen PI or PID tuning method.
4. **Re-tune the outer loop whenever the inner loop is re-tuned.** Changing $C_2$ changes $T_2$.

A P-only inner controller leaves a static offset in $y_2$, but the outer integral action removes the resulting error in $y_1$. A PI inner controller gives exact tracking of $r_2$ but adds its own integral phase lag, which narrows the achievable bandwidth ratio.

#### Cascade Mode Management and Anti-Windup

- **Local/cascade switching:** When the secondary is in local (or manual) mode, the primary controller must track so that its output equals the measured $y_2$ (or the active setpoint). Otherwise the primary winds up and transfers a step when cascade is restored.
- **Saturation propagation:** The secondary's setpoint limits $[r_{2,\min},r_{2,\max}]$ must be applied to the primary's output. When the secondary saturates its actuator, the primary should receive that status and stop integrating (external reset feedback, using the secondary's measured or limited signal as the tracking input).
- **Sampling rates:** In a discrete implementation, the inner loop often runs at a shorter period than the outer. The outer output $r_2$ is held constant between outer updates [Inference: ratios of 5 to 10 between the two periods are typical].

#### Worked Example: Cascade vs. Single-Loop Disturbance Rejection

**Example**

Secondary process: $G_2(s)=\dfrac{1}{s+1}$. Primary process: $G_1(s)=\dfrac{2}{10s+1}$. A step disturbance $d_2=1$ enters at the output of $G_2$. Without control, its steady-state effect on $y_1$ is $G_1(0)\cdot1=2$.

*Single-loop PI (acting on $y_1$ only):* $C=K\left(1+\dfrac{1}{T_is}\right)$ with $T_i=10$ cancelling the primary pole. The loop is $L=\dfrac{0.2K}{s(s+1)}$ and the characteristic equation is $s^2+s+0.2K=0$. A critically damped design ($K=1.25$) places a double pole at $-0.5\ \text{rad/s}$.

The response to the disturbance has the Laplace transform

$$Y_1(s)=\frac{2(s+1)}{(10s+1)(s+0.5)^2}$$

and the partial-fraction expansion gives

$$y_1(t)=1.125\left(e^{-0.1t}-e^{-0.5t}\right)-0.25\,t\,e^{-0.5t}$$

whose integral is $\int_0^\infty y_1\,dt=Y_1(0)=8.0$ and whose peak is about $0.49$ (at roughly $t\approx5.5\ \text{s}$).

*Cascade:* inner P controller $K_2=9$, so $S_2=\dfrac{s+1}{s+10}$ and $T_2=\dfrac{9}{s+10}$. The inner closed loop has a time constant of $0.1\ \text{s}$, ten times faster than $G_2$, and the inner-loop disturbance gain at DC is $S_2(0)=0.1$. The outer PI uses $T_i=10$ and $K_1=2.5$. The outer loop is

$$C_1G_1T_2=\frac{1.8\,K_1}{10s\,(0.1s+1)}$$

so the characteristic polynomial is $s^2+10s+1.8K_1=s^2+10s+4.5$, with roots at $-0.472$ and $-9.53\ \text{rad/s}$. The dominant outer pole is therefore close to the single-loop value of $-0.5$. The disturbance response is

$$Y_1(s)=\frac{2(s+1)}{(10s+1)(s^2+10s+4.5)}$$

with $\int_0^\infty y_1\,dt=\dfrac{2}{4.5}=0.444$ and a peak of about $0.030$.

| Configuration | Dominant pole | $\int y_1\,dt$ | Peak $y_1$ |
| --- | --- | --- | --- |
| Single-loop PI | $-0.5$ (double) | $8.0$ | $\approx0.49$ |
| Cascade (P inner, PI outer) | $-0.47$ | $0.444$ | $\approx0.030$ |

At similar outer-loop speed, cascade reduces the integrated error by about a factor of 18 and the peak by about a factor of 16. These values are hand-computed from the exact linear model and rounded. They assume no actuator saturation and no measurement noise. The initial inner-loop command is $u\approx-9$ for the unit disturbance, so a real actuator with tight limits would saturate and reduce the benefit [Inference]. Verify with the simulation below.

### Ratio Control

#### Principle

Ratio control keeps one quantity $q_2$ (the **controlled stream**) in a specified proportion to another quantity $q_1$ (the **wild stream**, which is measured but not controlled by this structure):

$$R=\frac{q_2}{q_1}$$

#### Configurations

**1. Ratio station (multiplication, preferred).** The measured wild flow is multiplied by the ratio setpoint to form the setpoint of the controlled stream's flow controller:

$$q_{2,\text{sp}}=R_{\text{sp}}\,q_{1,m}+b$$

with an optional bias $b$. The flow controller of stream 2 is an ordinary fast PI loop whose dynamics do not depend on $q_1$.

**2. Ratio controller (division).** The measured ratio $R_m=q_2/q_1$ is the process variable of a ratio PID controller whose output drives the valve of stream 2. The process gain from valve to $R_m$ depends on the wild flow:

$$\frac{\partial R_m}{\partial u}=\frac{1}{q_1}\frac{\partial q_2}{\partial u}$$

If the wild flow falls to one quarter, the loop gain rises by four, which can destabilize a loop tuned at the higher flow. Division also amplifies noise and is undefined as $q_1\to0$, so a low-flow cutoff is needed. This structure is therefore generally less favored [Inference: practice varies by plant and vendor].

**3. Ratio with analyzer trim.** A slow trim controller, based on a downstream analysis (for example flue-gas oxygen or product composition), adjusts the ratio setpoint within a limited authority:

$$R_{\text{sp}}=R_0\,\big(1+\alpha_{\text{trim}}\,u_{\text{trim}}\big)$$

The trim controller corrects for drift in composition, heating value, or measurement bias, while the ratio station handles fast load changes. Limiting the trim authority (a range of ±10% to ±20% is often used [Unverified: rule of thumb]) keeps a faulty analyzer from driving an unsafe ratio.

#### Measurement and Dynamic Considerations

- **Units:** Both flows must be expressed on the same basis (mass, standard volume, or percent of calibrated span). For orifice-type meters in the turbulent regime, flow is proportional to $\sqrt{\Delta p}$. If differential-pressure signals are used without square-root extraction, the ratio of the signals equals the *square* of the flow ratio (times meter constants), and the ratio setpoint must be scaled accordingly.
- **Compensation:** Gas flows may need temperature and pressure compensation to convert to mass or standard volume.
- **Dynamic matching:** If the controlled stream responds more slowly than the wild stream changes, the instantaneous ratio deviates during transients. A lead-lag filter $\dfrac{T_{\text{lead}}s+1}{T_{\text{lag}}s+1}$ on the wild-flow signal aligns the two responses.
- **Totalizer correction:** In batch blending, the accumulated (totalized) quantities can be compared and used to correct the ratio setpoint so that the final blend is on target even if instantaneous ratios fluctuate.
- **Low-flow handling:** Below a minimum wild flow, hold the controlled setpoint at a safe minimum rather than extrapolating the ratio.

#### Combustion Air-Fuel Control with Cross-Limiting

In combustion systems, an air shortage produces unburned fuel, so air must lead fuel on load increases and fuel must lead air (be reduced first) on load decreases. With flows normalized to a common scale and air-to-fuel ratio $R$, a master controller produces a firing-rate demand $D$:

$$q_{\text{air,sp}}=R\cdot\max\!\big(D,\ q_{\text{fuel},m}\big),\qquad q_{\text{fuel,sp}}=\min\!\left(D,\ \frac{q_{\text{air},m}}{R}\right)$$

- On an increase in $D$, the air setpoint rises immediately (since $D>q_{\text{fuel},m}$), while the fuel setpoint is limited by the measured air flow, so fuel follows air.
- On a decrease in $D$, the fuel setpoint drops immediately (since $D<q_{\text{air},m}/R$), while the air setpoint stays high until the measured fuel falls.

```mermaid
flowchart TD
    D["Firing-rate demand D from master controller"] --> HS["High selector: max of D and measured fuel flow"]
    FM["Measured fuel flow"] --> HS
    HS --> RA["Multiply by air-fuel ratio R"]
    TRIM["Optional O2 trim on R"] --> RA
    RA --> AFC["Air flow controller (PI)"]
    D --> LS["Low selector: min of D and measured air flow divided by R"]
    AM["Measured air flow"] --> LS
    LS --> FFC["Fuel flow controller (PI)"]
    AFC --> AV["Air damper or fan"]
    FFC --> FV["Fuel valve"]
```

This is a simplified logic diagram. Real burner systems also need independent safety interlocks (flame supervision, purge, and low and high flow trips) implemented in a certified safety system, with requirements set by the applicable standards (for example the NFPA 85/86 family) [Unverified: confirm applicability and requirements for your jurisdiction and equipment].

#### Other Ratio Applications

| Application | Wild stream | Controlled stream | Trim variable |
| --- | --- | --- | --- |
| Combustion | Fuel flow | Air flow | Flue-gas oxygen |
| Gasoline or paint blending | Main component flow | Additive flows | Blend property analyzer |
| Chemical reactor feed | Reactant A flow | Reactant B flow | Product composition |
| Water treatment dosing | Water flow | Chemical dose rate | Residual concentration |
| Motion control (electronic gearing) | Master axis position or velocity | Slave axis position or velocity | Phase or position correction |

#### Worked Example: Methane Air-Fuel Ratio

**Example**

For methane, $\text{CH}_4+2\,\text{O}_2\rightarrow\text{CO}_2+2\,\text{H}_2\text{O}$. Taking dry air as 21% oxygen by volume and ideal-gas behavior, with both flows at the same reference conditions:

$$R_{\text{stoich}}=\frac{2}{0.21}=9.524\ \frac{\text{vol air}}{\text{vol CH}_4}$$

With 10% excess air:

$$R=9.524\times1.10=10.476$$

For a fuel flow of $100\ \text{Nm}^3/\text{h}$ the air setpoint is $1047.6\ \text{Nm}^3/\text{h}$.

*Flue-gas check (dry basis):* per mole of methane, the excess oxygen is $0.1\times2=0.2$ mol, CO₂ is 1 mol, and N₂ is $10.476\times0.79=8.276$ mol, so the dry flue gas is $1+8.276+0.2=9.476$ mol and the oxygen fraction is $0.2/9.476=2.1\%$. A flue-gas oxygen trim would therefore target roughly 2% O₂ for 10% excess air under these idealized assumptions [Inference: real fuels, humidity, air leakage, and burner design shift the target].

### Feedforward Control

#### Principle

Feedforward computes a corrective action from a measured disturbance $d$ so that its effect on $y$ is cancelled before feedback sees an error. With process $y=G_pu+G_dd$ and a feedforward element $G_{ff}$ added to the feedback controller output:

$$u=u_{fb}+G_{ff}\,d\ \Rightarrow\ y=G_pu_{fb}+\big(G_d+G_pG_{ff}\big)d$$

Perfect cancellation requires

$$G_{ff}=-\frac{G_d}{G_p}$$

With the feedback loop closed, the full response is

$$y=\frac{G_pG_c}{1+G_pG_c}\,r+\frac{G_d+G_pG_{ff}}{1+G_pG_c}\,d$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Feedforward Plus Feedback Block Diagram</title>
<text x="400" y="20" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Feedforward Plus Feedback Block Diagram</text>
<text x="8" y="184" font-size="13" fill="currentColor" stroke="none">r</text>
<line x1="24" y1="190" x2="69" y2="190" marker-end="url(#arrF)" />
<circle cx="85" cy="190" r="14" />
<text x="64" y="180" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="91" y="224" font-size="11" fill="currentColor" stroke="none">−</text>
<line x1="99" y1="190" x2="139" y2="190" marker-end="url(#arrF)" />
<rect x="140" y="172" width="80" height="36" />
<text x="180" y="195" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Gc</text>
<line x1="220" y1="190" x2="284" y2="190" marker-end="url(#arrF)" />
<text x="240" y="182" font-size="11" fill="currentColor" stroke="none">u_fb</text>
<circle cx="300" cy="190" r="14" />
<text x="279" y="180" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="306" y="166" font-size="11" fill="currentColor" stroke="none">+</text>
<line x1="314" y1="190" x2="379" y2="190" marker-end="url(#arrF)" />
<text x="340" y="182" font-size="12" fill="currentColor" stroke="none">u</text>
<rect x="380" y="172" width="80" height="36" />
<text x="420" y="195" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Gp</text>
<line x1="460" y1="190" x2="519" y2="190" marker-end="url(#arrF)" />
<circle cx="535" cy="190" r="14" />
<text x="514" y="180" font-size="11" fill="currentColor" stroke="none">+</text>
<text x="541" y="166" font-size="11" fill="currentColor" stroke="none">+</text>
<line x1="549" y1="190" x2="700" y2="190" marker-end="url(#arrF)" />
<circle cx="610" cy="190" r="3" fill="currentColor" />
<text x="705" y="184" font-size="13" fill="currentColor" stroke="none">y</text>
<polyline points="610,190 610,260 85,260 85,205" marker-end="url(#arrF)" />
<text x="8" y="100" font-size="13" fill="currentColor" stroke="none">d</text>
<line x1="24" y1="105" x2="100" y2="105" />
<circle cx="100" cy="105" r="3" fill="currentColor" />
<line x1="100" y1="105" x2="179" y2="105" marker-end="url(#arrF)" />
<rect x="180" y="87" width="80" height="36" />
<text x="220" y="110" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Gff</text>
<polyline points="260,105 300,105 300,175" marker-end="url(#arrF)" />
<text x="268" y="97" font-size="11" fill="currentColor" stroke="none">u_ff</text>
<polyline points="100,105 100,58 379,58" marker-end="url(#arrF)" />
<rect x="380" y="40" width="80" height="36" />
<text x="420" y="63" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Gd</text>
<polyline points="460,58 535,58 535,175" marker-end="url(#arrF)" />
</svg>

#### Realizable Feedforward for FOPDT Models

With

$$G_p=\frac{K_p\,e^{-\theta_ps}}{\tau_ps+1},\qquad G_d=\frac{K_d\,e^{-\theta_ds}}{\tau_ds+1}$$

the ideal feedforward element is

$$G_{ff}(s)=-\frac{K_d}{K_p}\;\frac{\tau_ps+1}{\tau_ds+1}\;e^{-(\theta_d-\theta_p)s}$$

This is a static gain, a lead-lag, and a delay.

- **Realizability:** The delay $e^{-(\theta_d-\theta_p)s}$ is physically implementable only when $\theta_d\ge\theta_p$. If the disturbance reaches the output *faster* than the manipulated variable does ($\theta_d<\theta_p$), perfect cancellation is impossible, and the delay term is dropped (best-effort compensation that only partially cancels).
- **Lead vs. lag:** If $\tau_p>\tau_d$ the filter is a lead, and if $\tau_p<\tau_d$ it is a lag. A large lead ratio amplifies disturbance measurement noise, so it is usually limited.
- **Static feedforward:** Using only $-K_d/K_p$ (with no dynamics) removes the steady-state effect and often much of the peak, with negligible tuning effort. Dynamic compensation adds value when the dynamics of $G_d$ and $G_p$ differ strongly.

#### When Does Feedforward Help?

Comparing the feedforward-plus-feedback disturbance response with feedback alone, feedforward reduces the effect of $d$ at a given frequency exactly when

$$\left|G_d+G_pG_{ff}\right|<\left|G_d\right|\iff\left|1+\frac{G_pG_{ff}}{G_d}\right|<1$$

Writing $G_{ff}=-(1+\delta)\,G_d/G_p$ for a pure gain error $\delta$:

- The condition becomes $|\delta|<1$, so feedforward helps as long as its gain lies between $0$ and $2\times$ the ideal value.
- For a pure phase error $\varphi$ with correct magnitude, $\left|1-e^{j\varphi}\right|=2\left|\sin\tfrac{\varphi}{2}\right|<1$ requires $|\varphi|<60^\circ$.

Beyond these limits, feedforward makes the response *worse* at those frequencies. This is why feedforward is always combined with feedback, and why aggressive dynamic compensation should be validated against model uncertainty.

#### Feedforward Variants

- **Additive:** $u=u_{fb}+u_{ff}$. This is simple and is the default.
- **Multiplicative:** $u=u_{fb}\cdot\dfrac{d}{d_0}$ (or a related scaling). It compensates for process gain that varies with the disturbance, for example a heat exchanger whose gain falls as process flow increases [Inference: suitability depends on the process].
- **Model-based (steady-state) feedforward:** The control action is computed from a mass or energy balance rather than from fitted transfer functions.
- **Reference (setpoint) feedforward:** The manipulated variable is computed from the reference trajectory. The measured "disturbance" is the planned setpoint, which is fully known in advance.
- **Predictive or scheduled feedforward:** The disturbance is forecast (for example from a production schedule), allowing action before it is measurable. It requires a validated forecast model [Unverified: emerging practice in smart-factory deployments].

#### Application: Heat Exchanger Energy-Balance Feedforward

For a heater with process flow $\dot m$, specific heat $c_p$, inlet temperature $T_{in}$, and outlet setpoint $T_{sp}$, the required heat duty (neglecting losses) is

$$Q_{ff}=\dot m\,c_p\,\big(T_{sp}-T_{in}\big)$$

**Example**

For water with $\dot m=2.0\ \text{kg/s}$, $c_p=4.18\ \text{kJ/(kg·K)}$, $T_{in}=20\ ^\circ\text{C}$ and $T_{sp}=60\ ^\circ\text{C}$:

$$Q_{ff}=2.0\times4.18\times40=334.4\ \text{kW}$$

- A 10% flow increase to $2.2\ \text{kg/s}$ gives $Q_{ff}=367.8\ \text{kW}$, an increase of $33.4\ \text{kW}$ commanded immediately.
- An inlet temperature drop of 5 K (to $15\ ^\circ\text{C}$) at $2.0\ \text{kg/s}$ gives $Q_{ff}=376.2\ \text{kW}$.

These values assume constant $c_p$, no heat loss, and an actuator that delivers the commanded duty quickly [Inference: idealized]. A feedback temperature controller trims the remaining error from losses, fouling, and model inaccuracy.

#### Application: Motion-Control Reference Feedforward

For a motor drive with inertia $J$ and viscous friction $B$, the torque needed to follow a position reference $r(t)$ is

$$\tau_{ff}=J\,\ddot r+B\,\dot r+\tau_c\,\operatorname{sgn}(\dot r)$$

where the last term is optional Coulomb friction compensation. Velocity and acceleration feedforward remove most of the tracking error caused by the reference, leaving feedback to handle load disturbances and model error.

**Example**

For $J=0.002\ \text{kg·m}^2$, $B=0.001\ \text{N·m·s/rad}$, an acceleration of $100\ \text{rad/s}^2$, and a velocity of $20\ \text{rad/s}$ (ignoring Coulomb friction):

$$\tau_{ff}=0.002\times100+0.001\times20=0.22\ \text{N·m}$$

#### Worked Example: Dynamic Feedforward Design

**Example**

Process: $G_p=\dfrac{2\,e^{-1s}}{10s+1}$. Disturbance path: $G_d=\dfrac{0.8\,e^{-3s}}{15s+1}$.

$$G_{ff}(s)=-\frac{0.8}{2}\,\frac{10s+1}{15s+1}\,e^{-(3-1)s}=-0.4\,\frac{10s+1}{15s+1}\,e^{-2s}$$

- Static gain: $-0.4$.
- Lead-lag: lead time $10\ \text{s}$, lag time $15\ \text{s}$ (a lag-dominant element, so it attenuates high-frequency disturbance noise).
- Delay: $2\ \text{s}$, realizable because $\theta_d=3\ge\theta_p=1$.

*Sensitivity to gain error:* if the feedforward gain is 20% too high ($-0.48$ instead of $-0.4$), the DC residual is $G_d(0)+G_p(0)G_{ff}(0)=0.8-2(0.48)=-0.16$. Feedforward alone then removes 80% of the steady-state effect (from $0.8$ to $-0.16$ in magnitude $0.16$). Feedback integral action removes the remainder.

### Combining the Structures

Real loops often combine all three. A fired heater is a typical architecture:

- **Cascade:** outlet temperature (primary) cascades to fuel flow (secondary).
- **Feedforward:** process feed flow and inlet temperature supply energy-balance feedforward to the fuel-flow setpoint.
- **Ratio:** a fuel-air ratio station with oxygen trim drives the combustion air.

```mermaid
flowchart TD
    TT["Outlet temperature controller (primary)"] --> SUM["Sum with energy-balance feedforward"]
    FEED["Feed flow and inlet temperature"] --> EB["Energy-balance feedforward"]
    EB --> SUM
    SUM --> FFC["Fuel flow controller (secondary, inner)"]
    FFC --> FV["Fuel valve"]
    FFC -.->|"measured fuel flow"| RS["Air-fuel ratio station"]
    O2["O2 trim controller"] --> RS
    RS --> AFC["Air flow controller"]
    AFC --> AD["Air damper or fan"]
    FV --> HEATER["Fired heater process"]
    AD --> HEATER
    HEATER --> TT
```

The architecture is only valid if each layer's authority is limited: feedforward and trim terms must be bounded, every cascade layer must have tracking and anti-windup, and the ratio station must have a safe minimum and maximum.

```mermaid
flowchart TD
    A["Disturbance degrades loop performance"] --> B{"Is the disturbance measurable?"}
    B -- "Yes" --> C{"Is a process and disturbance model available?"}
    C -- "Yes" --> FF["Add feedforward plus feedback trim"]
    C -- "No" --> ID["Identify with step tests, or use static feedforward"]
    B -- "No" --> D{"Does it affect a measurable intermediate variable that responds faster?"}
    D -- "Yes" --> CAS["Use cascade control"]
    D -- "No" --> RT["Retune feedback or consider other structures"]
    A --> E{"Must two quantities stay in fixed proportion?"}
    E -- "Yes" --> RC["Use ratio control with optional analyzer trim"]
```

### Reference Implementations

#### Python: Cascade vs. Single-Loop Simulation

This script reproduces the worked cascade example. The plant states are integrated with forward Euler, and the controllers act on deviation variables with $r=0$.

```python
def run(mode, Ts=0.001, t_end=150.0, d2=1.0):
    """mode: "single" (PI on y1) or "cascade" (P inner on y2, PI outer on y1).
    G2 = 1/(s+1), G1 = 2/(10 s + 1), disturbance d2 added at the output of G2."""
    y2 = 0.0            # state of G2
    y1 = 0.0            # state of G1
    I = 0.0             # integral state, stored gain-scaled
    ie = 0.0            # accumulated integral of y1
    peak = 0.0
    for _ in range(int(t_end / Ts)):
        y2m = y2 + d2                       # measured secondary variable
        e1 = -y1                            # r = 0
        if mode == "single":
            K, Ti = 1.25, 10.0
            u = K * e1 + I
            I += (K / Ti) * e1 * Ts
        else:
            K1, Ti1, K2 = 2.5, 10.0, 9.0
            r2 = K1 * e1 + I                # outer PI output = inner setpoint
            I += (K1 / Ti1) * e1 * Ts
            u = K2 * (r2 - y2m)             # inner P controller
        y2 += Ts * (-y2 + u)
        y1 += Ts * (-y1 + 2.0 * y2m) / 10.0
        ie += y1 * Ts
        peak = max(peak, y1)
    return ie, peak

if __name__ == "__main__":
    for m in ("single", "cascade"):
        ie, pk = run(m)
        print(f"{m:8s}  integral of y1 = {ie:.3f}   peak y1 = {pk:.3f}")
```

**Output**

Expected values from the analytic solution (hand-computed): `single` integral about 8.0 and peak about 0.49, `cascade` integral about 0.444 and peak about 0.030. [Unverified: printed values depend on the Euler step and update ordering, so run the script to confirm.]

#### Python: Lead-Lag, Delay, and Feedforward Compensator

```python
from collections import deque

class LeadLag:
    """Discrete (Tustin) element (T_lead s + 1)/(T_lag s + 1), unity DC gain."""
    def __init__(self, T_lead, T_lag, Ts):
        den = Ts + 2.0 * T_lag
        self.b0 = (Ts + 2.0 * T_lead) / den
        self.b1 = (Ts - 2.0 * T_lead) / den
        self.a1 = (2.0 * T_lag - Ts) / den      # y[k] = a1*y[k-1] + b0*x[k] + b1*x[k-1]
        self.x_prev = None
        self.y_prev = None

    def update(self, x):
        if self.x_prev is None:                 # start at steady state (no initial kick)
            self.x_prev, self.y_prev = x, x
        y = self.a1 * self.y_prev + self.b0 * x + self.b1 * self.x_prev
        self.x_prev, self.y_prev = x, y
        return y

class Delay:
    """Pure delay of round(theta/Ts) samples."""
    def __init__(self, theta, Ts, init=0.0):
        n = max(0, int(round(theta / Ts)))
        self.buf = deque([init] * n, maxlen=n) if n > 0 else None

    def update(self, x):
        if self.buf is None:
            return x
        y = self.buf[0]
        self.buf.append(x)
        return y

class Feedforward:
    """G_ff = -(Kd/Kp) (tau_p s + 1)/(tau_d s + 1) exp(-(theta_d - theta_p) s).
    Feed it the disturbance deviation (d - d_nominal); add the result to u_fb."""
    def __init__(self, Kd, Kp, tau_p, tau_d, theta_p, theta_d, Ts):
        self.realizable = theta_d >= theta_p
        self.gain = -Kd / Kp
        self.ll = LeadLag(tau_p, tau_d, Ts)
        self.delay = Delay(max(theta_d - theta_p, 0.0), Ts)

    def update(self, d_dev):
        return self.gain * self.delay.update(self.ll.update(d_dev))

def simulate_ff(use_ff, kd_err=1.0, Ts=0.01, t_end=120.0):
    """FOPDT process and disturbance paths with a PI feedback loop (illustrative tuning)."""
    Kp, tp, thp = 2.0, 10.0, 1.0
    Kd, td, thd = 0.8, 15.0, 3.0
    Kc, Ti = 1.0, 12.0
    ff = Feedforward(Kd * kd_err, Kp, tp, td, thp, thd, Ts)
    dly_u, dly_d = Delay(thp, Ts), Delay(thd, Ts)
    yp = yd = I = peak = 0.0
    for k in range(int(t_end / Ts)):
        d = 1.0 if k * Ts >= 5.0 else 0.0       # step disturbance at t = 5 s
        y = yp + yd
        e = -y                                  # r = 0, deviation variables
        u = Kc * e + I + (ff.update(d) if use_ff else 0.0)
        I += (Kc / Ti) * e * Ts
        yp += Ts * (-yp + Kp * dly_u.update(u)) / tp
        yd += Ts * (-yd + Kd * dly_d.update(d)) / td
        peak = max(peak, abs(y))
    return peak

if __name__ == "__main__":
    print("feedback only        :", round(simulate_ff(False), 3))
    print("FF, exact model      :", round(simulate_ff(True), 3))
    print("FF, Kd 20% too high  :", round(simulate_ff(True, kd_err=1.2), 3))
```

With an exact model, the feedforward path cancels the disturbance except for discretization residuals, so the peak should be near zero. With the 20% gain error, the DC residual is $0.16$ before feedback acts. Exact printed values depend on the Euler step and tuning [Unverified: run the script to confirm].

#### IEC 61131-3 Structured Text: Ratio Station

This is a teaching skeleton: a ratio station with lead-lag dynamic matching, low-flow cutoff, trim, limits, and a setpoint rate limiter. A production block also needs input validity checks, alarms, and mode handling. Rate-limiting the setpoint intentionally relaxes the ratio during fast ramps.

```plaintext
FUNCTION_BLOCK FB_RatioStation
VAR_INPUT
    WildFlow : REAL;            // measured wild-stream flow (engineering units)
    Ratio    : REAL;            // ratio setpoint R (controlled / wild)
    Trim     : REAL := 1.0;     // multiplicative trim from an analyzer controller (limited upstream)
    Bias     : REAL := 0.0;     // additive bias (engineering units)
    MinWild  : REAL;            // below this wild flow, hold SPmin
    SPmin    : REAL;
    SPmax    : REAL;
    RateMax  : REAL;            // maximum setpoint change per second
    Tlead    : REAL := 0.0;     // dynamic matching, seconds
    Tlag     : REAL := 0.0;
    Ts       : REAL;            // fixed task period in seconds, > 0
END_VAR
VAR_OUTPUT
    SP2      : REAL;            // setpoint for the controlled-stream flow controller
END_VAR
VAR
    xPrev, yPrev, q, target, stepMax, den, b0, b1, a1 : REAL;
    first    : BOOL := TRUE;
END_VAR

IF first THEN
    xPrev := WildFlow;
    yPrev := WildFlow;
    SP2   := LIMIT(SPmin, Ratio * Trim * WildFlow + Bias, SPmax);
    first := FALSE;
END_IF;

// Tustin lead-lag on the wild flow
den := Ts + 2.0 * Tlag;
b0  := (Ts + 2.0 * Tlead) / den;
b1  := (Ts - 2.0 * Tlead) / den;
a1  := (2.0 * Tlag - Ts) / den;
q   := a1 * yPrev + b0 * WildFlow + b1 * xPrev;
xPrev := WildFlow;
yPrev := q;

IF q < MinWild THEN
    target := SPmin;
ELSE
    target := LIMIT(SPmin, Ratio * Trim * q + Bias, SPmax);
END_IF;

stepMax := RateMax * Ts;
SP2 := SP2 + LIMIT(-stepMax, target - SP2, stepMax);
END_FUNCTION_BLOCK
```

### Testing and Commissioning

**Cascade**

1. Verify the inner loop alone (local setpoint), including step response and noise on the actuator signal.
2. Close the cascade and test setpoint and disturbance steps. Confirm that switching between local and cascade modes causes no output bump.
3. Saturate the secondary actuator deliberately and verify that the primary controller stops integrating and recovers without overshoot.

**Ratio**

1. Step the wild flow in both directions and record the instantaneous ratio. Adjust the lead-lag until the ratio deviation is acceptable.
2. Test low-flow cutoff and recovery, and the trim authority limits.
3. Test failed-sensor behavior: the ratio station should fall back to a safe state when a measurement is bad.

**Feedforward**

1. Verify the static gain by making a measured disturbance change with feedback in manual and checking that the compensation is near-complete.
2. Tune the lead-lag and delay by comparing the response with feedforward enabled to feedback only, for disturbance steps of different sizes and directions.
3. Check noise on the disturbance signal. Filter it if the lead action amplifies it excessively.
4. Re-check after process changes. Feedforward models age as fouling, wear, and operating conditions change.

### Practical Considerations in CPS and Industry 4.0

- **Place inner loops locally:** Run fast inner loops on the drive, PLC, or controller closest to the actuator. Closing them through a network adds delay and jitter that can erase the bandwidth advantage [Inference].
- **Time alignment:** Ratio and feedforward use signals from different devices. Time-stamp or synchronize the measurements so that the wild flow and the controlled flow refer to the same instant. Specific mechanisms (for example time-sensitive networking or OPC UA time stamps) depend on the platform [Unverified].
- **Measurement quality:** Feedforward and ratio loops are only as good as their sensors. Use validity flags, redundancy, and automatic fallback to feedback-only behavior when the disturbance signal is bad.
- **Authority limits:** Bound the contribution of feedforward, trim, and cascade setpoints so a single faulty signal cannot drive the plant to an unsafe state.
- **Model maintenance:** Digital twins, historians, and periodic step tests can re-estimate $K_d/K_p$ and the dynamics for feedforward. Automated model updates should pass checks before they reach a live loop [Unverified: workflow details vary].
- **Recipe and supervisory layers:** MES or optimizer layers that change ratios or setpoints should respect rate limits and constraints so that inner loops are not kept saturated.
- **Safety separation:** Safety functions (burner management, interlocks, overpressure protection) must be independent of the control layer that implements ratio, cascade, and feedforward.

### Common Pitfalls

- Applying cascade when the secondary loop is not much faster than the primary, which gives no benefit and can create interacting oscillations.
- Choosing a secondary variable that does not respond to the main disturbance.
- Forgetting to retune the outer loop after changing the inner loop.
- Failing to track the secondary setpoint (or the secondary actuator saturation) in the primary controller, causing windup or bumps on mode changes.
- Using a division-based ratio controller on a wide-range wild flow without gain compensation or low-flow cutoff.
- Mixing mass, standard volume, and uncorrected volumetric flows in a ratio, or forgetting square-root extraction on differential-pressure signals.
- Giving the ratio trim controller too much authority or too fast a response.
- Using feedforward with a dynamic mismatch larger than about $60^\circ$ at a frequency where the disturbance is significant, which makes the response worse.
- Ignoring the realizability condition $\theta_d\ge\theta_p$.
- Treating feedforward as a replacement for feedback instead of as a complement.
- Not scaling or filtering the feedforward signal when the disturbance measurement is noisy.
- Feedforward from a disturbance that is also affected by the controller's own action (a feedback path through the measurement), which can create unintended loops [Inference].

**Key Points**

- Cascade control uses a measured secondary variable and a fast inner loop to attenuate disturbances before they reach the primary variable, with the disturbance factor $\dfrac{G_1S_2}{1+C_1G_1T_2}$.
- The inner loop must be much faster than the outer loop, and the outer loop must be tuned after the inner loop is closed, with proper tracking and anti-windup.
- Ratio control keeps flows in proportion. The multiplication (ratio station) form preserves constant loop gain, whereas the division form makes the gain depend on the wild flow.
- Combustion control uses ratio control with cross-limiting selectors so that air leads fuel on increases and fuel leads air on decreases, with safety interlocks implemented independently.
- Feedforward applies $G_{ff}=-G_d/G_p$, which is realizable only when the disturbance path has at least as much delay as the process path. It improves a loop only while $\left|1+G_pG_{ff}/G_d\right|<1$.
- All three structures are added to, not substituted for, feedback control. They rely on accurate measurements and are limited by model error and actuator constraints.

**Conclusion**

Cascade, ratio, and feedforward control extend single-loop PID control by using additional measurements: an intermediate variable for cascade, a related flow for ratio, and the disturbance itself for feedforward. Each handles a specific weakness of single-loop feedback and each has a clear applicability condition and failure mode. In practice they are layered with feedback trim, tracking-based anti-windup, authority limits, and independent safety functions. Numerical values such as bandwidth ratios, trim authority, and filter ratios are starting points to be validated against the actuator limits, noise, delays, and model uncertainty of the specific cyber-physical system.

**References**

- Shinskey, F.G., *Process Control Systems*, McGraw-Hill (multiple editions).
- Seborg, D.E., Edgar, T.F., Mellichamp, D.A. and Doyle, F.J., *Process Dynamics and Control*, Wiley (multiple editions).
- Smith, C.A. and Corripio, A.B., *Principles and Practice of Automatic Process Control*, Wiley (multiple editions).
- Marlin, T.E., *Process Control: Designing Processes and Control Systems for Dynamic Performance*, McGraw-Hill (multiple editions).
- Åström, K.J. and Hägglund, T., *Advanced PID Control*, ISA, 2006.
- Luyben, W.L., *Process Modeling, Simulation and Control for Chemical Engineers*, McGraw-Hill (multiple editions).
- Franklin, G.F., Powell, J.D. and Workman, M.L., *Digital Control of Dynamic Systems*, Addison-Wesley (multiple editions).
- NFPA 85 and NFPA 86, boiler/combustion-systems and furnace safety standards (current editions).

[Unverified] Bibliographic details are given from recall and were not re-checked against the sources. Confirm titles, editions, and standard numbers before citing, and verify any specific tuning guideline or safety requirement against the cited text or the applicable standard.

**Related Topics**

- Smith predictor and dead-time compensation
- Disturbance observers and extended-state observers (ADRC)
- Override, selector, and split-range control
- Two-degree-of-freedom PID and reference prefilters
- Gain scheduling for nonlinear and variable-gain processes
- Valve positioners, stiction, and actuator diagnostics
- Multi-loop interaction, relative gain array (RGA), and decoupling
- Model predictive control with measured-disturbance feedforward
- Burner management systems and functional safety (IEC 61511)
- Servo drive nested-loop tuning (current, velocity, position)
- Electronic gearing and camming in multi-axis motion control
- Time synchronization and deterministic networking for distributed control loops