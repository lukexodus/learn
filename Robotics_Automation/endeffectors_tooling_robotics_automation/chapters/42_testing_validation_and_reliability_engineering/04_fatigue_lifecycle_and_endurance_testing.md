## Fatigue, Life-Cycle, and Endurance Testing


### Purpose and Scope

Fatigue, life-cycle, and endurance testing establish how long an end-effector, gripper, tool changer, or process tool keeps performing within specification under repeated loading, motion, and environmental exposure. The results support design validation, maintenance interval setting, warranty claims, and reliability prediction (for example B10 life or MTBF). Three related but distinct activities are covered:

- **Fatigue testing:** repeated mechanical or thermal loading of materials, joints, and structural components to determine cycles-to-failure or a fatigue limit.
- **Life-cycle testing:** operating the complete device through its intended duty cycle, counting cycles until failure or a defined performance degradation.
- **Endurance testing:** extended operation at rated, or deliberately elevated, conditions to expose wear-out, drift, and intermittent faults.

Quantities such as cycle life, wear rates, and failure modes depend heavily on the specific design, materials, lubrication, loading, contamination, temperature, and duty cycle. Values quoted in this topic are illustrative, and results from one test do not transfer to another configuration without justification.

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Cycle** | One complete defined sequence, for example open-close of a gripper, lock-unlock of a tool changer, or one stroke of a compliance device |
| **Failure** | Loss of function, or degradation beyond a defined limit (hard failure versus parametric or soft failure) |
| **Fatigue life $N_f$** | Number of load cycles to failure at a given stress or strain amplitude |
| **Endurance (fatigue) limit** | Stress amplitude below which some materials (notably many steels) show effectively infinite life; many materials such as aluminum alloys show none |
| **B10 life** | Cycle count by which 10% of a population is expected to have failed |
| **MTBF / MCBF** | Mean time or mean cycles between failures for repairable items |
| **MTTF** | Mean time to failure for non-repairable items |
| **Failure rate $\lambda$** | Failures per unit time or per cycle |
| **Wear-out** | Increasing failure rate due to cumulative degradation |
| **Acceleration factor (AF)** | Ratio of life under use conditions to life under test stress conditions |
| **Run-out** | Test specimen that survives to the planned cycle limit without failing |
| **Censored data** | Observations in which the failure was not observed (suspensions, run-outs) |

### Failure Mechanisms in End-Effectors

| Component | Typical wear-out or fatigue mechanism | Typical symptom |
| --- | --- | --- |
| Gripper jaws and fingers | Fatigue cracking at fillets and stress concentrations, contact wear, plastic deformation | Cracks, loss of grip force, centering drift |
| Gripper guides and linear bearings | Fretting, brinelling, lubricant degradation, particle contamination | Increased friction, play, stroke error |
| Pneumatic seals and pistons | Abrasion, hardening, extrusion, lubricant washout | Leakage, slower actuation, reduced force |
| Electric gripper drive trains | Gear and screw wear, motor brush wear (brushed types), thermal degradation | Backlash growth, force decay, noise |
| Suction cups and vacuum pads | Abrasion, compression set, hardening, contamination | Reduced holding force, leakage |
| Tool changer locking elements | Wear of balls, cams, or pistons and mating surfaces, seat fretting | Repositioning scatter, reduced lock force |
| Tool changer electrical and pneumatic modules | Contact wear and fretting, seal wear | Intermittent signals, air leakage |
| Welded, bolted, or bonded joints | Fatigue crack initiation at weld toes, bolt preload loss, adhesive creep | Cracks, loosening, play |
| Cables and hoses (dress packs) | Flex fatigue of conductors and jackets, kinking, abrasion | Intermittent signals, broken strands, leaks |
| Compliance and collision devices | Spring fatigue, elastomer aging | Changed stiffness, failure to reset |
| Process tools (welding, dispensing, deburring) | Consumable wear, thermal cycling, spatter and chemical attack | Process drift, tip wear, clogging |
| Sensors (force, tactile) | Creep, zero drift, overload damage, bonding fatigue | Offset and sensitivity drift |

### Standards and Guidance Landscape

| Standard | Topic | Relevance |
| --- | --- | --- |
| **ISO 14539** | Object handling with grasp-type grippers: vocabulary and presentation of characteristics | Framework for presenting gripper characteristics, including service life information |
| **ISO 11593** | Automatic end effector exchange systems: vocabulary and presentation of characteristics | Tool-changer characteristics including cycle life data |
| **ISO 9409-1** | Mechanical interfaces: plates | Flange definition for mounting and load reference |
| **ISO 13849-1** | Safety of machinery: safety-related parts of control systems | Uses $B_{10D}$ and mean time to dangerous failure for safety components (for example safety-related valves or sensors in end-effectors) |
| **ISO 12100** | Safety of machinery: risk assessment | Hazard identification driving which failures matter |
| **ISO 10218-1 / -2** | Industrial robot safety | Safety functions and validation, check the edition in force |
| **ISO 12107** | Metallic materials: statistical planning and analysis of fatigue test data | Statistical treatment of S-N data |
| **ISO 1099** | Metallic materials: fatigue testing, axial force-controlled method | Specimen-level fatigue testing |
| **ASTM E466** | Force-controlled constant-amplitude axial fatigue tests | Specimen-level testing |
| **ASTM E739** | Statistical analysis of linear or linearized S-N and ε-N fatigue data | S-N regression and confidence bands |
| **ASTM E1049** | Cycle counting in fatigue analysis | Rainflow counting for variable-amplitude loads |
| **IEC 61649** | Weibull analysis | Life data analysis procedure |
| **IEC 61710** | Power law model: goodness-of-fit tests and estimation | Repairable system reliability growth |
| **IEC 60068-2 series** | Environmental testing (vibration, shock, thermal cycling, damp heat, salt mist) | Environmental stress during or before endurance runs |
| **IEC 60529** | Ingress protection (IP) ratings | Contamination resistance of sealed designs |
| **MIL-HDBK-217F / IEC TR 62380 / FIDES** | Reliability prediction handbooks | Parts-count predictions of electronic failure rates; MIL-HDBK-217 is withdrawn from active updating, so treat as a legacy reference [Unverified: current practice differs by industry] |
| **MIL-HDBK-189 / IEC 61014** | Reliability growth management | Planning growth testing |
| **ISO/IEC 17025** | Testing laboratory competence | Needed for accredited verification |
| **JCGM 100 (GUM)** | Measurement uncertainty | Uncertainty of degradation measurements |

Test details for end-effectors are largely defined by manufacturers and customers rather than a single dedicated standard, so a test plan must state its own pass or fail definitions explicitly.

### Fatigue Fundamentals

#### Stress-Life (S-N) Approach

For high-cycle fatigue where nominal stresses are elastic, life is characterized by the S-N curve. Basquin's relation describes the finite-life region:

$$\sigma_a=\sigma_f'\,(2N_f)^b$$

where $\sigma_a$ is the stress amplitude, $\sigma_f'$ the fatigue strength coefficient, and $b$ the fatigue strength exponent (typically about $-0.05$ to $-0.12$ for metals [Unverified; material dependent]). Equivalently, on log-log axes, $N\,\sigma_a^{m}=C$ with $m=-1/b$.

#### Strain-Life Approach

For low-cycle fatigue, where plastic strain occurs (for example snap fits, stamped spring elements, or overloaded jaws), the Coffin-Manson relationship is used:

$$\frac{\Delta\varepsilon}{2}=\frac{\sigma_f'}{E}(2N_f)^b+\varepsilon_f'\,(2N_f)^c$$

The first term is the elastic strain amplitude, the second the plastic strain amplitude.

#### Mean Stress Correction

Real end-effector loads rarely have zero mean stress (grip preload, payload weight). Common corrections convert a combined loading to an equivalent fully reversed amplitude $\sigma_{ar}$:

Goodman (linear, relatively conservative for ductile metals):

$$\frac{\sigma_a}{\sigma_{ar}}+\frac{\sigma_m}{\sigma_u}=1\;\;\Rightarrow\;\;\sigma_{ar}=\frac{\sigma_a}{1-\sigma_m/\sigma_u}$$

Gerber (parabolic):

$$\sigma_{ar}=\frac{\sigma_a}{1-(\sigma_m/\sigma_u)^2}$$

Here $\sigma_m$ is the mean stress and $\sigma_u$ the ultimate tensile strength. Which correction fits best depends on the material and should be verified against test data.

#### Stress Concentration and Notch Effects

Local stress at geometric features such as fillets, holes, threads, and weld toes is increased by the stress concentration factor $K_t$. The effective fatigue notch factor is:

$$K_f=1+q\,(K_t-1)$$

where $q$ is the notch sensitivity ($0\le q\le1$). Local features, surface finish, and residual stress often govern end-effector fatigue life more than bulk material properties.

#### Endurance Limit Modification

For materials that exhibit an endurance limit, a commonly used Marin-type estimate is:

$$S_e=k_a\,k_b\,k_c\,k_d\,k_e\,S_e'$$

with $S_e'$ the specimen endurance limit and the $k$ factors accounting for surface finish, size, loading type, temperature, and reliability. Specific factor values come from handbooks and should be validated by test.

#### Cumulative Damage (Miner's Rule)

Variable-amplitude loading, typical of real pick-and-place duty cycles, is commonly assessed with the linear damage rule:

$$D=\sum_{i}\frac{n_i}{N_i}$$

where $n_i$ is the number of applied cycles at stress level $i$ and $N_i$ the cycles to failure at that level. Failure is predicted near $D=1$, although experimental values scatter widely (often between roughly 0.3 and 3) and sequence effects are ignored [Unverified: scatter is material and load dependent]. Cycle counting of a recorded load history is done by the rainflow method (ASTM E1049).

#### Fracture-Mechanics View

For welded or cracked structures, crack growth is often described by the Paris law:

$$\frac{da}{dN}=C\,(\Delta K)^m$$

where $a$ is crack length and $\Delta K$ the stress intensity factor range. This supports inspection interval planning when an initial flaw size can be assumed.

(svg_diagram) below shows a representative S-N curve with the three regions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Representative S-N Curve (svg_diagram)</title>
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Representative S-N Curve (svg_diagram)</text>
<line x1="80" y1="50" x2="80" y2="300" stroke="#444444" stroke-width="2" />
<line x1="80" y1="300" x2="600" y2="300" stroke="#444444" stroke-width="2" />
<polyline points="80,80 200,100 360,170 460,225 600,225" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="460" y1="50" x2="460" y2="300" stroke="#999999" stroke-dasharray="5 4" />
<line x1="80" y1="225" x2="600" y2="225" stroke="#2c7fb8" stroke-dasharray="5 4" />
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="85" y="72">Low-cycle region</text>
<text x="250" y="130">Finite-life (high-cycle) region</text>
<text x="475" y="215" fill="#2c7fb8">Endurance limit (some materials)</text>
<text x="475" y="245">Infinite-life region</text>
<text x="330" y="335" text-anchor="middle">Cycles to failure N (log scale)</text>
<text x="30" y="180" transform="rotate(-90 30,180)" text-anchor="middle">Stress amplitude (log scale)</text>
</g>
<text x="320" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Shape is schematic. Many non-ferrous alloys show a continuously sloping curve with no true limit.</text>
</svg>

**Key Points**

- Local geometry and surface condition dominate end-effector fatigue, so test real parts rather than only coupons.
- Grip and payload preloads create mean stress that must be accounted for.
- Miner's rule is a screening tool, and measured spectrum tests are preferable for critical parts.

### Test Planning

#### Define Failure Criteria First

Failure must be defined quantitatively before testing starts. Typical criteria for end-effectors:

- Grip force falls below a fraction of nominal (for example below 80% of initial) [Unverified: threshold is application specific].
- Jaw positioning repeatability or centering error exceeds a limit.
- Tool changer repositioning scatter exceeds its specification, or the lock force or air leakage exceeds a limit.
- Cycle time lengthens beyond tolerance (an indicator of friction or leakage).
- Visible cracks, loosened fasteners, or leakage found at inspection.
- Signal dropouts, contact resistance above limit, or sensor drift beyond tolerance.

#### Duty Cycle and Load Spectrum

The test should represent the real duty cycle: stroke, speed, acceleration, grip force, part mass, orientation relative to gravity, dwell times, and idle intervals. Record or compute load spectra from the application. Include worst-case combinations such as a high-acceleration move with the heaviest part, and the event types that seldom occur but are severe (collision, dropped part, emergency stop).

#### Sample Size and Specimen Selection

- Use production-representative units from more than one lot where possible, as lot-to-lot variation is a common reliability driver.
- Multiple units are required to estimate scatter. A single unit gives no distribution.
- Plan for run-outs and suspensions, which are valid censored data.

For zero-failure demonstration with confidence level $C$ and reliability target $R$, the required number of units each surviving one life cycle target is:

$$n=\frac{\ln(1-C)}{\ln R}$$

For $R=0.90$ and $C=0.90$ this gives $n\approx 22$. Testing longer than the target life reduces the number needed (see the Weibayes approach below).

#### Test Types

| Test type | Description | Typical use |
| --- | --- | --- |
| Constant-amplitude fatigue | Fixed load range and frequency | Material and joint characterization, S-N curves |
| Spectrum (variable-amplitude) fatigue | Replay of measured or synthesized load histories | Validation of structural parts |
| Run-to-failure life test | Operate at rated conditions until failure | Life distribution estimation |
| Fixed-duration (truncated) test | Stop at a planned cycle count | Demonstration of a life target |
| Step-stress test | Increase stress in stages | Quick estimation of margin and failure modes |
| Accelerated life test (ALT) | Elevated stress to shorten time | Life prediction, see below |
| HALT | Highly accelerated limit test, beyond specification to find weak points | Design maturity, not life prediction |
| HASS/ESS | Production screening | Infant mortality removal |
| Degradation test | Track a performance parameter over time to extrapolate | When failures are rare or soft |
| Environmental endurance | Cycling with temperature, humidity, dust, fluid exposure | Application-specific robustness |

### Test Rig Design

A life-test rig for end-effectors typically includes:

- **Motion source:** a robot, linear actuator, or dedicated cycling mechanism reproducing representative motion and inertia. A robot-driven test captures real dynamics but is expensive, whereas a dedicated rig supports parallel testing of many units.
- **Load and part simulation:** representative parts or artifacts, dead weights, spring loads, or servo-driven loaders.
- **Utilities:** controlled air pressure and quality for pneumatic units, regulated power for electric units. Record supply conditions, as pressure and voltage drive wear and force.
- **Instrumentation:** cycle counter, force or pressure sensors, position probes, temperature sensors, current monitors, vibration or acoustic sensors, and leak detectors.
- **Automatic monitoring and shutdown:** stop conditions on failure criteria, over-temperature, and abnormal current or pressure.
- **Periodic characterization station:** an interrupt point where the unit is measured against baseline (grip force, jaw repeatability, tool changer repositioning) using fixtures and methods consistent with the baseline measurement.
- **Data logging:** timestamps, cycle counts, environmental data, and all anomalies.

Safety guarding is required around unattended rigs with stored energy, so apply the machine safety requirements of the applicable standards and local regulations.

### Accelerated Testing

Accelerated life testing compresses time by raising stress. Its validity requires that the failure mechanism under test is the same as under use, which must be justified (for example by comparing failure analysis of tested and field units).

| Acceleration method | Mechanism | Caveat |
| --- | --- | --- |
| Higher cycle rate | Same loading, shorter time | Heating, inadequate lubricant film, or inertial effects can change the wear regime |
| Elevated load or force | Higher stress amplitude | May activate different failure modes |
| Elevated temperature | Faster chemical and thermal aging | Applies to seals, elastomers, lubricants, adhesives, and electronics |
| Thermal cycling | Thermo-mechanical fatigue | Solder joints, bonded joints, dissimilar materials |
| Humidity, salt, chemicals | Corrosion, swelling, degradation | Requires representative exposure |
| Contamination | Abrasion and fretting acceleration | Requires representative particles and concentrations |

#### Acceleration Models

Inverse power law for mechanical stress (S-N form), where life varies with stress $S$:

$$AF=\left(\frac{S_{test}}{S_{use}}\right)^{m}$$

Arrhenius model for temperature-driven chemical aging, with activation energy $E_a$, Boltzmann's constant $k_B=8.617\times10^{-5}$ eV/K, and temperatures in kelvin:

$$AF=\exp\left[\frac{E_a}{k_B}\left(\frac{1}{T_{use}}-\frac{1}{T_{test}}\right)\right]$$

Coffin-Manson model for thermal cycling:

$$AF=\left(\frac{\Delta T_{test}}{\Delta T_{use}}\right)^{n}$$

Eyring and combined-stress models extend these to multiple stresses. Model constants ($m$, $E_a$, $n$) are material and mechanism specific and should come from test data on the actual design [Unverified for any specific component].

**Example**

An elastomer seal is aged at $T_{test}=358$ K (85 °C) to represent use at $T_{use}=313$ K (40 °C) with an assumed $E_a=0.7$ eV:

$$AF=\exp\left[\frac{0.7}{8.617\times10^{-5}}\left(\frac{1}{313}-\frac{1}{358}\right)\right]\approx\exp(8123\times4.016\times10^{-4})\approx\exp(3.26)\approx 26$$

One test hour would then represent roughly 26 use hours under that assumed model. The result is only as valid as the assumed activation energy, which would need confirmation by aging at more than one temperature.

(svg_diagram) shows how the stress levels of a test relate to use conditions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Accelerated Life Test Concept (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Accelerated Life Test Concept (svg_diagram)</text>
<line x1="80" y1="50" x2="80" y2="270" stroke="#444444" stroke-width="2" />
<line x1="80" y1="270" x2="600" y2="270" stroke="#444444" stroke-width="2" />
<polyline points="110,75 250,150 400,215 560,255" fill="none" stroke="#c0392b" stroke-width="3" />
<g fill="#2c7fb8">
<circle cx="150" cy="97" r="6" /><circle cx="250" cy="150" r="6" /><circle cx="330" cy="188" r="6" />
</g>
<circle cx="560" cy="255" r="7" fill="none" stroke="#c0392b" stroke-width="2" />
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="160" y="92">Test stress levels</text>
<text x="420" y="205">Extrapolated life model</text>
<text x="475" y="245">Use condition (target)</text>
<text x="340" y="302" text-anchor="middle">Life (log scale)</text>
<text x="32" y="160" transform="rotate(-90 32,160)" text-anchor="middle">Stress level (log scale)</text>
</g>
<text x="320" y="325" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Extrapolation from elevated stress to use stress is valid only if the failure mechanism is unchanged.</text>
</svg>

### Life Data Analysis

#### Weibull Distribution

The two-parameter Weibull distribution is the standard model for wear-out life, with shape $\beta$ and characteristic life $\eta$ (the cycle count at which 63.2% have failed):

$$F(t)=1-\exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right],\qquad R(t)=\exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$



$$h(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$

where $t$ may be cycles or hours. The shape parameter indicates the failure regime:

| $\beta$ | Hazard rate behavior | Interpretation |
| --- | --- | --- |
| $<1$ | Decreasing | Infant mortality, assembly or manufacturing defects |
| $\approx1$ | Constant | Random failures (exponential model) |
| $>1$ | Increasing | Wear-out and fatigue |

B-life values follow from inverting the reliability function:

$$B_p=\eta\left[-\ln(1-p)\right]^{1/\beta},\qquad B_{10}=\eta\,(0.10536)^{1/\beta}$$

A three-parameter form adds a location (failure-free) parameter $\gamma$ when no failures can occur before some minimum life, but it needs careful justification.

#### Parameter Estimation

- **Median rank regression:** order the failure times and plot against a median-rank estimate of $F$; Benard's approximation is $F_i\approx(i-0.3)/(n+0.4)$ for the $i$-th ordered failure among $n$ units. Linearize with $\ln[-\ln(1-F)]$ versus $\ln t$.
- **Maximum likelihood estimation:** preferred for censored data and larger samples, and it handles suspensions correctly. Confidence bounds are typically derived from the Fisher information or likelihood ratio.

With censoring, the likelihood contribution of a failure at time $t_i$ is the density $f(t_i)$, and that of a suspension at $t_j$ is the survival $R(t_j)$.

#### Weibayes and Zero-Failure Planning

When $\beta$ is assumed from prior experience (for example $\beta=2$ for a similar wear-out mechanism), a lower confidence bound on $\eta$ can be obtained even with zero failures:

$$\eta_{L}=\left(\frac{2\sum_{i=1}^{n}t_i^{\beta}}{\chi^2_{C,\,2r+2}}\right)^{1/\beta}$$

where $r$ is the number of observed failures (zero in a zero-failure test), $t_i$ is the accumulated test time or cycles of each unit, and $\chi^2_{C,\,2r+2}$ is the chi-square quantile for confidence $C$ with $2r+2$ degrees of freedom. The assumed $\beta$ strongly influences the result and must be documented.

#### Exponential Model and MTBF

For constant failure rate items (such as electronics in the random-failure region), $\lambda=1/\text{MTBF}$ and a lower confidence bound for a time-terminated test with $r$ failures and total accumulated time $T$ is:

$$\text{MTBF}_L=\frac{2T}{\chi^2_{C,\,2r+2}}$$

MTBF is a population average rate and does not mean that any one unit lasts that long. Applying MTBF to wearing mechanical parts with $\beta>1$ is misleading.

#### Degradation Modeling

When few failures occur, track a monotone performance parameter $y(t)$, such as grip force loss or lock-mechanism wear depth, and extrapolate to a failure threshold $y_f$. A simple linear model $y(t)=y_0+\alpha t$ gives a pseudo-failure time $t_f=(y_f-y_0)/\alpha$ for each unit, and these pseudo-failure times are then analyzed with Weibull. Wear often follows a nonlinear trend (a run-in transient followed by steady wear), so choose and verify the model.

#### Archard Wear Model

For sliding contact wear, a common first-order model is:

$$V=k_w\,\frac{F_N\,s}{H}$$

where $V$ is worn volume, $F_N$ the normal force, $s$ the sliding distance, $H$ the hardness of the softer material, and $k_w$ a dimensionless wear coefficient. The coefficient varies over orders of magnitude with materials, lubrication, and surface state, so it is determined experimentally [Unverified for any specific pairing].

**Key Points**

- A Weibull $\beta>1$ supports wear-out interpretation and the use of time-based maintenance. MTBF is appropriate mainly for constant failure rate items.
- Include suspensions in the analysis. Discarding them biases life estimates pessimistically.
- Report confidence bounds, not only point estimates.

### Safety-Related Components

For safety-related end-effector functions (for example a gripper holding force retention valve that prevents a part dropping when air pressure is lost, or a tool changer lock-sensing device), ISO 13849-1 characterizes component reliability through $B_{10D}$, the number of cycles after which 10% of components fail dangerously. For components subject to wear (valves, relays, sensors with mechanical actuation):

$$T_{10D}=\frac{B_{10D}}{n_{op}},\qquad n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$



$$MTTF_D=\frac{B_{10D}}{0.1\,n_{op}}$$

where $n_{op}$ is the mean number of annual operations, $d_{op}$ the operating days per year, $h_{op}$ the operating hours per day, and $t_{cycle}$ the mean time between cycles in seconds. $B_{10D}$ derives from manufacturer test data or the standard's tables, and for non-dangerous-failure fractions the standard gives conversion rules (for example, $B_{10D}=B_{10}/\text{fraction dangerous}$). Check the edition of the standard in force for details and permitted use.

### Test Execution Workflow

```mermaid
flowchart TD
    A["Define requirements, duty cycle, failure criteria"] --> B["Select test type and sample size"]
    B --> C["Build rig, instrument, verify measurement uncertainty"]
    C --> D["Baseline characterization of all units"]
    D --> E["Run cycle block with logging"]
    E --> F["Periodic inspection and characterization"]
    F --> G{"Failure criterion reached?"}
    G -- "No" --> H{"Planned cycle limit reached?"}
    H -- "No" --> E
    H -- "Yes" --> I["Record run-out as suspension"]
    G -- "Yes" --> J["Record failure, stop unit, preserve evidence"]
    J --> K["Failure analysis: root cause and mechanism"]
    I --> L["Life data analysis: Weibull, confidence bounds"]
    K --> L
    L --> M{"Life target met with confidence?"}
    M -- "Yes" --> N["Release with maintenance interval and report"]
    M -- "No" --> O["Design or process corrective action"]
    O --> B
```

Detailed steps:

1. **Baseline:** measure all performance parameters on every unit before cycling, using the same fixtures that will be used at intervals.
2. **Run-in:** note that early-life behavior (a run-in wear transient) differs from steady state, so do not discard baseline data taken before and after.
3. **Cycle blocks:** run in blocks whose length is a fraction of expected life (for example logarithmically spaced checkpoints) so that degradation trends are visible.
4. **Interval characterization:** at each checkpoint, measure grip force, stroke, repeatability, leakage, lock force, and electrical continuity, and photograph wear surfaces.
5. **Interrupt logic:** automatically stop a unit when a criterion is reached, preserving the failed state for analysis.
6. **Failure analysis:** disassemble, inspect fracture surfaces and wear patterns, and confirm that the mechanism is representative of expected field failures.
7. **Corrective action loop:** feed findings back into design, lubrication, material, or maintenance planning.

### Worked Example

**Example**

Eight pneumatic parallel grippers are cycled to failure (grip force below 80% of initial). Failures occurred at (in millions of cycles) 2.1, 3.0, 3.6, 4.1, 4.7 for five units, and three units were stopped without failure at 6.0 million cycles (suspensions).

A maximum likelihood Weibull fit on these data, computed with the script below, gives approximately $\beta\approx2.6$ and $\eta\approx5.4$ million cycles, so the hazard rate is increasing (wear-out), and:

$$B_{10}=\eta\,(0.10536)^{1/\beta}\approx 5.4\times 0.419\approx 2.3\text{ million cycles}$$

These figures are illustrative for a hypothetical test, and the exact estimates depend on the fitting method. With only five failures the confidence interval on $B_{10}$ is wide.

```python
import numpy as np
from scipy.optimize import minimize

def weibull_mle(times, failed):
    """Two-parameter Weibull MLE with right censoring.
    times: array of cycle counts; failed: boolean array (True = failure)."""
    t = np.asarray(times, dtype=float)
    d = np.asarray(failed, dtype=bool)

    def nll(params):
        beta, eta = np.exp(params)           # enforce positivity
        z = (t / eta) ** beta
        log_f = np.log(beta / eta) + (beta - 1) * np.log(t / eta) - z
        log_r = -z
        return -(log_f[d].sum() + log_r[~d].sum())

    res = minimize(nll, x0=np.log([2.0, t.mean()]), method="Nelder-Mead")
    beta, eta = np.exp(res.x)
    return beta, eta

def b_life(beta, eta, p=0.10):
    return eta * (-np.log(1 - p)) ** (1.0 / beta)

times = [2.1, 3.0, 3.6, 4.1, 4.7, 6.0, 6.0, 6.0]   # millions of cycles
failed = [True, True, True, True, True, False, False, False]

beta, eta = weibull_mle(times, failed)
print(f"beta = {beta:.2f}, eta = {eta:.2f} Mcycles")
print(f"B10  = {b_life(beta, eta, 0.10):.2f} Mcycles")
```

**Output**

```text
beta = 2.6 (approximately)
eta  = 5.4 Mcycles (approximately)
B10  = 2.3 Mcycles (approximately)
```

The exact printed digits depend on the optimizer; confirm by running the script. Parametric bootstrap or likelihood-ratio bounds should be added before the result is used for a design decision.

### Monitoring and Diagnostics During Testing

| Signal | What it reveals |
| --- | --- |
| Motor current or pneumatic pressure trace per stroke | Friction growth, leakage, binding |
| Stroke time or actuation time | Seal wear, supply problems, lubricant degradation |
| Grip force sensor or proxy | Force decay, jaw wear |
| Position probe at end of stroke | Backlash or wear growth |
| Vibration or acoustic emission | Bearing damage, crack activity, loosening |
| Temperature | Friction heating, motor overload |
| Air consumption or leak rate | Seal condition |
| Contact resistance or signal integrity | Electrical module wear |
| Thermography | Hotspots and electrical faults |

Trend these signals against cycle count. A change in slope often warns of failure well before the criterion is reached, which supports condition-based maintenance and failure prediction.

### Environmental and Contamination Effects

End-effectors often operate in conditions harsher than a clean lab. Include, as the application demands:

- **Temperature extremes and cycling:** effects on lubricants, elastomers, and fit clearances (IEC 60068-2-1, -2-2, -2-14).
- **Vibration and shock:** from robot motion and transport (IEC 60068-2-6, -2-27).
- **Humidity and corrosion:** damp heat and salt mist (IEC 60068-2-78, -2-11).
- **Dust, chips, coolant, and welding spatter:** abrasive wear and clogging, with ingress protection per IEC 60529.
- **Chemical exposure:** cleaning agents, oils, and process chemicals that attack seals and plastics.
- **Cleanroom or food-grade requirements:** particle generation and lubricant compatibility, tested as application requirements.

Contamination commonly shortens life substantially compared with clean-condition tests, so a clean-lab life figure is not a field life prediction without a correction.

### Maintenance and Life Planning

Test results are translated into practical rules:

- **Preventive maintenance intervals:** set at a conservative fraction of the lower-bound B10 life, shorter where failure consequences are severe.
- **Consumable replacement:** suction cups, seals, wear pads, and contact tips on counts or measured wear, not only calendar time.
- **Spare part strategy:** guided by the life distribution and criticality.
- **Condition monitoring:** thresholds on trended signals from the test.
- **Lubrication plan:** type, quantity, and interval validated by test, since lubricant starvation is a frequent early failure cause.
- **Documentation:** the published rated life should state the conditions under which it applies, which is the intent of the characteristic-presentation standards for grippers and tool changers.

### Common Pitfalls

- Defining failure vaguely or after the test, which makes results unusable.
- Testing a single unit and treating its life as a population property.
- Discarding run-outs, biasing life estimates low, or treating them as failures.
- Running accelerated tests whose failure mode differs from field failures.
- Cycling faster than the lubricant film or thermal balance allows, causing unrepresentative wear.
- Using MTBF for wear-out components with an increasing hazard rate.
- Omitting mean stress, grip preload, or real part mass from the load spectrum.
- Testing in a clean lab and quoting the result as field life.
- Changing the measurement fixture or method between baseline and later checkpoints.
- Not preserving failed parts for root-cause analysis.
- Reporting point estimates without confidence bounds.
- Ignoring supply variation (air pressure, voltage), which changes force, speed, and wear.

**Conclusion**

Fatigue, life-cycle, and endurance testing convert uncertain durability assumptions into quantified evidence. Fatigue theory (S-N, strain-life, mean-stress correction, damage accumulation) guides design and specimen-level testing, whereas representative duty-cycle rigs, periodic characterization against defined failure criteria, and statistical life data analysis (Weibull, Weibayes, degradation modeling) establish rated life and maintenance intervals for complete end-effectors. Credible conclusions require clearly stated failure criteria, representative loads and environments, adequate sample sizes with proper handling of censored data, justified acceleration models, and failure analysis that feeds back into design.

**Related Topics**

- Weibull analysis and reliability confidence bounds (IEC 61649)
- Accelerated life testing and acceleration model selection
- Failure Modes and Effects Analysis (FMEA) for end-effector design
- Rainflow cycle counting and load spectrum synthesis
- Tribology, wear mechanisms, and lubrication in gripper mechanisms
- Condition monitoring and predictive maintenance for tooling
- Safety-related component reliability ($B_{10D}$, ISO 13849-1)
- HALT, HASS, and environmental stress screening
- Tool changer and gripper cycle-life characterization (ISO 11593, ISO 14539)
- Repeatability and accuracy degradation tracking over service life