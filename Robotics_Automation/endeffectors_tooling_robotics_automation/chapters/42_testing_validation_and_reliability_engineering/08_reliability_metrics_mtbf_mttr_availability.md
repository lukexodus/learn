## Reliability Metrics (MTBF, MTTR, Availability)


### Purpose and Scope

Reliability metrics express, in quantitative terms, how often an end-effector, gripper, tool changer, sensor, or process tool fails, how quickly it is restored, and what fraction of scheduled time it is able to do useful work. They support design targets, supplier comparison, maintenance planning, spare parts sizing, warranty exposure estimates, and the justification of redundancy or condition monitoring.

The metrics covered here are:

- **Failure-based metrics:** failure rate $\lambda(t)$, reliability $R(t)$, MTTF, MTBF, MCBF, B-life.
- **Repair-based metrics:** MTTR and related maintainability measures (MTTD, MTTA, MDT, MTTRes).
- **Combined metrics:** inherent, achievable, and operational availability, plus OEE as a production-level view.
- **Statistical treatment:** confidence bounds, test planning, and data collection.

Metric values depend on the definition of failure, the duty cycle, the environment, the maintenance policy, and the data source. Figures in this topic are illustrative. A metric is meaningful only together with its stated conditions and failure definition.

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Reliability $R(t)$** | Probability that an item performs its required function under stated conditions for a stated period (time, cycles, or distance) |
| **Unreliability $F(t)$** | $1-R(t)$, probability of failure by time $t$ |
| **Failure rate $\lambda$ or hazard rate $h(t)$** | Instantaneous conditional failure rate given survival to $t$ |
| **MTTF** | Mean time to failure, expected life of a non-repairable item |
| **MTBF** | Mean time between failures, mean operating time between consecutive failures of a repairable item |
| **MCBF (MCTF)** | Mean cycles between (to) failures, used when wear depends on cycles rather than clock time |
| **MTTR** | Mean time to repair, mean active repair time to restore function after a failure |
| **MDT** | Mean down time, total time the item is unavailable, including detection, logistics, repair, and restart |
| **MTTD / MTTA** | Mean time to detect / acknowledge a failure |
| **MTBM / MTBR** | Mean time between maintenance / between replacements |
| **Maintainability $M(t)$** | Probability that a repair is completed within time $t$ |
| **Availability $A$** | Probability or fraction of time that an item is in a functioning state when required |
| **Failure** | Loss of ability to perform the required function, or degradation beyond a defined limit (hard or parametric) |
| **Censored data** | Observations where failure was not observed (suspensions, units still running) |
| **B10 life** | Cycle count by which 10% of a population is expected to have failed |
| **Useful life** | Period in which the hazard rate is approximately constant |
| **FIT** | Failures in time, failures per $10^9$ device-hours |
| **OEE** | Overall equipment effectiveness: availability times performance times quality |

### Standards and Guidance Landscape

| Standard | Topic | Relevance |
| --- | --- | --- |
| **IEC 60050-192** | International Electrotechnical Vocabulary: dependability | Authoritative definitions of reliability, availability, maintainability terms |
| **IEC 60300-3-1 / -3-2 / -3-4** | Dependability management: application guides | Analysis techniques, data collection, specification of requirements |
| **IEC 61649** | Weibull analysis | Life data analysis for wear-out items |
| **IEC 61710** | Power law model | Repairable systems and reliability growth |
| **IEC 60605-4 / IEC 61124** | Equipment reliability testing: estimation and compliance tests for constant failure rate | Test plans and confidence bounds for MTBF |
| **IEC 61703** | Mathematical expressions for reliability, availability, maintainability and maintenance support terms | Formal definitions and formulas |
| **IEC 60706 series** | Maintainability of equipment | MTTR and maintainability prediction and demonstration |
| **IEC 61078** | Reliability block diagrams | System-level availability modeling |
| **IEC 61165** | Markov techniques | State-based availability analysis |
| **IEC 61025** | Fault tree analysis | Top-down failure combinations |
| **IEC 60812** | FMEA and FMECA | Source of failure modes for reliability prediction |
| **IEC 62506 / IEC 61014** | Accelerated product qualification / reliability growth | Test planning |
| **ISO 13849-1** | Safety of machinery: safety-related parts of control systems | $B_{10D}$, $MTTF_D$, diagnostic coverage for safety functions |
| **IEC 62061 / IEC 61508** | Functional safety | Failure rates, safe failure fraction, PFH |
| **ISO 22400 series** | Automation systems and integration: key performance indicators for manufacturing operations management | MTBF, MTTR, availability, OEE definitions in a manufacturing context |
| **ISO 14224** | Collection and exchange of reliability and maintenance data for equipment | Data taxonomy and failure classification [Unverified: originates from petroleum and process industries, adapted elsewhere] |
| **EN 13306** | Maintenance terminology | Maintenance-related definitions |
| **MIL-HDBK-217F, Telcordia SR-332, IEC TR 62380, FIDES** | Electronic reliability prediction handbooks | Parts-count failure rates; MIL-HDBK-217 is a legacy reference [Unverified: current practice differs by industry] |
| **MIL-HDBK-338B / MIL-HDBK-472** | Reliability design guidance / maintainability prediction | Legacy reference material |
| **ISO 14539 / ISO 11593** | Gripper and tool changer characteristics | Presentation of life and service data |
| **ISO/IEC 17025** | Testing laboratories | Accredited verification |

Confirm the edition and the status of each standard. Handbook failure rates for electronics are known to be inaccurate predictors of field behavior, so treat them as relative comparison tools.

### Reliability Fundamentals

#### Reliability, Unreliability, and Hazard Rate

With probability density $f(t)$ of time to failure:

$$F(t)=\int_0^t f(u)\,du,\qquad R(t)=1-F(t)$$



$$h(t)=\frac{f(t)}{R(t)},\qquad R(t)=\exp\left[-\int_0^t h(u)\,du\right]$$

The cumulative hazard is $H(t)=\int_0^t h(u)\,du$, so $R(t)=e^{-H(t)}$.

#### MTTF as an Integral

$$\text{MTTF}=\int_0^{\infty}R(t)\,dt$$

This is the expected life of a non-repairable item, or the expected time to first failure of a repairable one.

#### Bathtub Curve

The hazard rate of a population often passes through three regimes.

| Region | Hazard behavior | Typical causes | Appropriate model |
| --- | --- | --- | --- |
| Infant mortality | Decreasing | Assembly errors, defective parts, handling damage | Weibull with $\beta<1$ |
| Useful life | Approximately constant | Random overload, random external events, electronics | Exponential |
| Wear-out | Increasing | Fatigue, wear, ageing, corrosion | Weibull with $\beta>1$, lognormal |

(svg_diagram) shows the bathtub curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Bathtub Curve of Hazard Rate (svg_diagram)</title>
<rect width="680" height="320" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Bathtub Curve of Hazard Rate (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="260" stroke="#444444" stroke-width="2" />
<line x1="70" y1="260" x2="640" y2="260" stroke="#444444" stroke-width="2" />
<path d="M 80 70 Q 130 220 220 225 L 460 225 Q 560 225 630 70" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="200" y1="50" x2="200" y2="260" stroke="#999999" stroke-dasharray="5 4" />
<line x1="470" y1="50" x2="470" y2="260" stroke="#999999" stroke-dasharray="5 4" />
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="135" y="285">Infant mortality</text>
<text x="335" y="285">Useful life (constant hazard)</text>
<text x="555" y="285">Wear-out</text>
<text x="335" y="210">Exponential region: MTBF = 1 / lambda</text>
<text x="340" y="308">Time or cycles</text>
<text x="30" y="160" transform="rotate(-90 30,160)">Hazard rate h(t)</text>
</g>
</svg>

**Key Points**

- MTBF as $1/\lambda$ is only valid in the constant-hazard region, so applying it to wear-out components such as seals, guides, and suction cups is misleading.
- Mechanical end-effector parts mostly show wear-out behavior, so cycle-based life (B10, Weibull) is usually more informative than MTBF.
- Electronic subassemblies (controllers, sensors) are more often modeled with constant failure rates.

### Failure Rate Models

#### Exponential Distribution

For a constant failure rate $\lambda$:

$$R(t)=e^{-\lambda t},\qquad \text{MTBF}=\text{MTTF}=\frac{1}{\lambda}$$

A key consequence is that $R(\text{MTBF})=e^{-1}\approx0.368$, so only about 36.8% of items survive to the MTBF. The B10 life is $-\ln(0.9)/\lambda\approx0.105/\lambda$, about one tenth of MTBF. The exponential model is memoryless: the remaining life of a survivor does not depend on its age.

#### Weibull Distribution

With shape $\beta$ and characteristic life $\eta$:

$$R(t)=\exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right],\qquad h(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$



$$\text{MTTF}=\eta\,\Gamma\left(1+\frac{1}{\beta}\right)$$

where $\Gamma$ is the gamma function. For $\beta=1$ this reduces to the exponential with $\eta=1/\lambda$. B-life values follow from:

$$B_p=\eta\,\left[-\ln(1-p)\right]^{1/\beta}$$

#### Lognormal Distribution

If $\ln T$ is normal with mean $\mu$ and standard deviation $\sigma$:

$$\text{MTTF}=\exp\left(\mu+\frac{\sigma^2}{2}\right)$$

The lognormal is common for fatigue-driven and repair-time data.

#### Conditional Reliability

For an item that has already survived to age $t_0$, the probability of surviving a further mission time $t$ is:

$$R(t\mid t_0)=\frac{R(t_0+t)}{R(t_0)}$$

For wear-out items this decreases with age, which supports age-based replacement decisions.

#### Mission Reliability for a Cycle Count

When life is driven by cycles $N$ rather than hours, replace $t$ by $N$. Convert between them using the mean cycle rate $r_c$ (cycles per hour):

$$\text{MTBF}_{hours}=\frac{\text{MCBF}}{r_c}$$

A gripper with an MCBF of 5 million cycles at 1200 cycles per hour has an equivalent MTBF of about 4167 operating hours.

### MTBF in Detail

#### Definition and Estimation

For a repairable item observed over total accumulated operating time $T$ with $r$ failures:

$$\widehat{\text{MTBF}}=\frac{T}{r}$$

$T$ is the sum of operating time over all units, and downtime during repairs is excluded from operating time. If zero failures occurred, the point estimate is undefined, and only a lower confidence bound is available.

#### Confidence Bounds (Exponential Model)

For a time-terminated test with total time $T$ and $r$ failures, the one-sided lower bound at confidence $C$ is:

$$\text{MTBF}_L=\frac{2T}{\chi^2_{C,\,2r+2}}$$

For a failure-terminated test (stopped at the $r$-th failure):

$$\text{MTBF}_L=\frac{2T}{\chi^2_{C,\,2r}}$$

A two-sided interval at confidence $1-\alpha$ for a failure-terminated test is:

$$\frac{2T}{\chi^2_{1-\alpha/2,\,2r}}\ \ge\ \text{MTBF}\ \ge\ \frac{2T}{\chi^2_{\alpha/2,\,2r}}$$

where $\chi^2_{p,\nu}$ denotes the upper-tail quantile with $p$ the upper-tail probability convention used in the standard being applied. Confirm the quantile convention in the software used.

**Example**

Five grippers run a total of 25,000 operating hours with 2 failures (time-terminated). The point estimate is:

$$\widehat{\text{MTBF}}=\frac{25000}{2}=12500\text{ h}$$

The 90% one-sided lower bound uses $\chi^2_{0.90,\,6}\approx10.64$ (upper-tail convention with 10% in the upper tail):

$$\text{MTBF}_L=\frac{2\times25000}{10.64}\approx4700\text{ h}$$

The lower bound is far below the point estimate, which illustrates how little a small number of failures reveals.

#### Zero-Failure Demonstration

If a test must show a required MTBF of $M_{req}$ at confidence $C$ with no failures, the total test time needed is:

$$T=\frac{M_{req}\,\chi^2_{C,\,2}}{2}=-M_{req}\ln(1-C)$$

For $C=0.90$ this is $T\approx2.30\,M_{req}$, and for $C=0.95$, $T\approx3.00\,M_{req}$. Test time is the sum across units, so many units for a shorter time are equivalent to one unit for a long time only if the exponential (constant hazard) assumption holds.

#### MTBF Versus Life

MTBF is a population average rate, not a guaranteed life for each unit. An MTBF of 100,000 hours does not mean a unit lasts 100,000 hours, because with constant hazard about 63% of units fail before that time. For wear-out items the MTBF figure alone conceals the point at which failures begin to accumulate.

#### Common Sources of MTBF Claims

| Source | Character | Caution |
| --- | --- | --- |
| Parts-count prediction (handbook) | Calculated from component failure rates | Often optimistic or pessimistic versus field, assumes constant hazard |
| Laboratory life test | Measured under defined stress | May not represent field loads and contamination |
| Field data | Measured in service | Depends on failure reporting quality and exposure estimates |
| Vendor datasheet | Declared | May assume ideal conditions, limited failure definition, or exclude consumables [Unverified for any specific vendor] |

### MTTR and Maintainability

#### Repair Time Components

Down time after a failure has several parts, and MTTR as commonly defined includes only the active repair portion.

| Component | Description |
| --- | --- |
| Detection | Time until the failure is recognized |
| Notification and response | Time until a technician starts work |
| Diagnosis (fault finding) | Time to locate the faulty element |
| Logistics | Waiting for spares, tools, or access |
| Active repair | Disassembly, replacement or repair, reassembly |
| Verification and calibration | Testing, TCP recalibration, validation of position and grip force |
| Restart | Cell re-initialization, trial cycles, return to production |

The mean down time is:

$$\text{MDT}=\text{MTTD}+\text{MTTA}+\text{MLDT}+\text{MTTR}+\text{MTTRes}$$

where MLDT is mean logistic delay time and MTTRes the mean restart or restoration time. Using MTTR instead of MDT in availability calculations overstates availability, so the definition must be stated explicitly.

#### MTTR Estimation

For $n$ repair events with durations $t_i$:

$$\widehat{\text{MTTR}}=\frac{1}{n}\sum_{i=1}^{n}t_i$$

Repair times are usually right-skewed, so the lognormal model is common, and the median and a high percentile (for example the 90th) are often more useful than the mean. The maintainability function is:

$$M(t)=P(\text{repair completed within }t)=1-e^{-\mu t}\quad(\text{exponential repair model})$$

with repair rate $\mu=1/\text{MTTR}$. For the lognormal model, the percentile $t_p=\exp(\mu_L+z_p\sigma_L)$ gives the time within which a proportion $p$ of repairs are completed.

#### Design for Maintainability in Tooling

| Feature | Effect on MTTR |
| --- | --- |
| Quick-change tool plates and fingers | Short replacement time without recalibration |
| Repeatable locating features (dowels, kinematic mounts) | No TCP recalibration after replacement |
| Modular, replaceable wear parts (seals, jaws, cups) | Lower active repair time, lower spare cost |
| Tool-free access, captive fasteners | Reduced time and loss of parts |
| Built-in diagnostics and status indicators | Shorter fault finding |
| Poka-yoke assembly (cannot be fitted wrongly) | Fewer rework events |
| Standardized parts across tools | Reduced spares and training |
| Stored TCP and payload data per tool | Faster restart |
| Remote diagnostics and condition data | Shorter detection and diagnosis |

#### Repair-Time Distribution Fitting

For a lognormal repair-time model with parameters estimated from $\ln t_i$:

$$\hat{\mu}_L=\frac{1}{n}\sum\ln t_i,\qquad \hat{\sigma}_L=\sqrt{\frac{1}{n-1}\sum(\ln t_i-\hat{\mu}_L)^2}$$



$$\text{MTTR}=\exp\left(\hat{\mu}_L+\frac{\hat{\sigma}_L^2}{2}\right)$$

**Key Points**

- State what MTTR includes (active repair only, or all down time) whenever quoting it.
- Fault finding and logistics often dominate down time, and a design that cuts repair work but not diagnosis gives little availability gain.
- Report percentiles of repair time alongside the mean.

### Availability

#### Definitions

Availability is the probability that an item is operational when needed. Several definitions apply, and they must not be mixed.

| Type | Formula | Includes | Typical use |
| --- | --- | --- | --- |
| **Inherent availability $A_i$** | $\dfrac{\text{MTBF}}{\text{MTBF}+\text{MTTR}}$ | Corrective repair time only, ideal support | Design-level target |
| **Achieved availability $A_a$** | $\dfrac{\text{MTBM}}{\text{MTBM}+\overline{M}}$ | Corrective and preventive maintenance active time | Test or early field |
| **Operational availability $A_o$** | $\dfrac{\text{MTBM}}{\text{MTBM}+\text{MDT}}$ | All down time, including logistics and administrative delay | Fielded performance |
| **Instantaneous availability $A(t)$** | $P(\text{up at time }t)$ | Time-dependent | Transient analysis |
| **Steady-state availability** | $\lim_{t\to\infty}A(t)$ | Long-run average | Most common single-number metric |
| **Mission availability** | Probability that the item is up at the start of a mission |  | Intermittent use |

For $A_o$ in practice, a simple time-based estimate from observed hours is:

$$A_o=\frac{\text{Uptime}}{\text{Uptime}+\text{Downtime}}=\frac{\text{Total scheduled time}-\text{Downtime}}{\text{Total scheduled time}}$$

and the scheduled time basis (24/7 calendar, or planned production time) must be defined.

#### Steady-State Availability from Markov Model

For a two-state repairable item with constant failure rate $\lambda$ and constant repair rate $\mu$:

$$A(t)=\frac{\mu}{\lambda+\mu}+\frac{\lambda}{\lambda+\mu}\,e^{-(\lambda+\mu)t}$$



$$A_{ss}=\frac{\mu}{\lambda+\mu}=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}}$$

Unavailability is $U=1-A=\dfrac{\lambda}{\lambda+\mu}\approx\dfrac{\text{MTTR}}{\text{MTBF}}$ when $\text{MTTR}\ll\text{MTBF}$. This gives a useful rule: for high-availability targets, the ratio $\text{MTTR}/\text{MTBF}$ governs unavailability, so a tenfold reduction of repair time has the same effect as a tenfold increase of MTBF.

(svg_diagram) shows the two-state availability model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Two-State Availability Model (svg_diagram)</title>
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Two-State Availability Model (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">
<circle cx="150" cy="130" r="55" fill="#eafaf1" stroke="#444444" stroke-width="2" /><text x="150" y="126">State 1</text><text x="150" y="144">Up</text>
<circle cx="490" cy="130" r="55" fill="#f9e79f" stroke="#444444" stroke-width="2" /><text x="490" y="126">State 0</text><text x="490" y="144">Down</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#u1)">
<path d="M 200 105 Q 320 60 440 105" />
<path d="M 440 155 Q 320 200 200 155" />
</g>
<g font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">
<text x="320" y="72">Failure rate λ = 1 / MTBF</text>
<text x="320" y="212">Repair rate μ = 1 / MTTR</text>
<text x="320" y="245" font-size="12" fill="#555555">Steady state: A = μ / (λ + μ)</text>
</g>
</svg>

#### Availability in Series and Parallel Systems

For independent elements with availabilities $A_i$:

Series (all elements must be up):

$$A_{sys}=\prod_{i=1}^{k}A_i$$

Parallel (redundant, system is up if at least one element is up):

$$A_{sys}=1-\prod_{i=1}^{k}(1-A_i)$$

For $k$-out-of-$n$ identical elements, each with availability $A$:

$$A_{sys}=\sum_{j=k}^{n}\binom{n}{j}A^{j}(1-A)^{n-j}$$

These formulas assume statistical independence and enough repair capacity for simultaneous repairs. Shared repair crews, common-cause failures, and common utilities (air supply, power) violate the assumptions, and Markov or simulation models are used instead.

A tool-change cell is naturally a series arrangement: robot, end-effector, tool changer, controller, sensor system, and utilities. Even high availability of each part multiplies into a lower system figure. For example, five elements each at 0.995 give $0.995^5\approx0.975$.

#### Downtime Conversion

Annual downtime for an availability $A$ over $8760$ h is approximately $(1-A)\times8760$ h.

| Availability | Downtime per year (24/7) |
| --- | --- |
| 0.90 | about 876 h |
| 0.95 | about 438 h |
| 0.99 | about 87.6 h |
| 0.995 | about 43.8 h |
| 0.999 | about 8.8 h |

For a two-shift plant with 4000 scheduled hours per year, the same availability gives proportionally smaller downtime hours.

#### Required MTBF for a Target Availability

Rearranging the inherent availability expression, with target $A_t$ and given MTTR:

$$\text{MTBF}_{req}=\text{MTTR}\cdot\frac{A_t}{1-A_t}$$

For $A_t=0.99$ and $\text{MTTR}=0.5$ h, $\text{MTBF}_{req}=0.5\times99=49.5$ h. For $A_t=0.999$, the requirement rises to 499.5 h. The result shows how short repairs relax reliability targets.

#### Relation to OEE

OEE is a production metric that multiplies availability, performance, and quality:

$$\text{OEE}=A\times P\times Q$$

where $P$ is the ratio of actual to ideal cycle output while running and $Q$ the ratio of good parts to total parts. End-effector failures reduce $A$ through stoppages, $P$ through slowdowns (for example reduced speed to protect a worn gripper), and $Q$ through dropped or misplaced parts, so a tooling reliability improvement can show up in all three factors. Availability in OEE is typically defined against planned production time, so it is not interchangeable with the inherent or operational availability above. ISO 22400 provides formal KPI definitions.

**Key Points**

- Inherent availability measures design capability, operational availability measures what the plant experiences, and the two can differ greatly.
- At high availability, $U\approx\text{MTTR}/\text{MTBF}$, so reducing repair time is as valuable as improving reliability.
- Series elements multiply, so the cell availability is always below the weakest element.

### Metrics for Wear-Out Components

#### B10 and B10D

For wearing components such as pneumatic valves, relays, cylinders, and mechanical switches, manufacturers often specify $B_{10}$ in cycles. The relationship to MTTF depends on the distribution. For an exponential assumption (as used in ISO 13849-1):

$$\text{MTTF}=\frac{B_{10}}{0.1054}\approx9.49\,B_{10}$$

In ISO 13849-1, the dangerous-failure variant is used:

$$MTTF_D=\frac{B_{10D}}{0.1\,n_{op}},\qquad n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$

where $n_{op}$ is annual operations, $d_{op}$ operating days per year, $h_{op}$ operating hours per day, and $t_{cycle}$ the mean time between cycles in seconds. The standard uses the factor 0.1 as written, and the edition in force should be consulted for permitted use and conversions between $B_{10}$ and $B_{10D}$.

For a Weibull wear-out model, the relation to $B_{10}$ is instead:

$$B_{10}=\eta\,(0.10536)^{1/\beta},\qquad \text{MTTF}=\eta\,\Gamma\left(1+\frac{1}{\beta}\right)$$

For $\beta=2.6$, the ratio $\text{MTTF}/B_{10}\approx2.1$, much lower than the 9.49 of the exponential model. This difference shows that the exponential assumption makes wear-out parts appear to have a far longer mean life relative to their early-failure behavior.

#### Maintenance Interval Planning

For age replacement of a wear-out component with Weibull parameters, a simple conservative approach is to replace at a fraction of the lower-bound $B_{10}$, or at a time where reliability falls to a chosen threshold $R_{min}$:

$$t_{rep}=\eta\left[-\ln R_{min}\right]^{1/\beta}$$

For $R_{min}=0.95$, $\beta=2.6$, $\eta=5.4$ million cycles:

$$t_{rep}=5.4\times(0.05129)^{1/2.6}\approx5.4\times0.3198\approx1.73\text{ million cycles}$$

An optimal age-replacement interval minimizes cost per unit time, using planned replacement cost $c_p$ and unplanned failure cost $c_f$ (with $c_f>c_p$):

$$C(t_r)=\frac{c_p\,R(t_r)+c_f\,F(t_r)}{\int_0^{t_r}R(u)\,du}$$

Optimal replacement exists only for increasing hazard ($\beta>1$). For $\beta\le1$, preventive replacement does not reduce failures.

### Repairable Systems: Renewal and Non-Homogeneous Processes

A repairable end-effector fleet is modeled by the pattern of its failure sequence rather than by single lifetimes.

| Model | Assumption | Use |
| --- | --- | --- |
| **HPP** (homogeneous Poisson process) | Constant rate, repairs return the item to "as good as new" in effect | MTBF applicable |
| **Renewal process** | Times between failures are independent and identically distributed | Replacement or perfect repair |
| **NHPP, power law (Crow-AMSAA)** | Failure intensity changes with time, repair returns item to "as bad as old" | Reliability growth or deterioration |

The power law intensity is:

$$\lambda(t)=\lambda_0\,\beta_p\,t^{\beta_p-1},\qquad E[N(t)]=\lambda_0\,t^{\beta_p}$$

where $\beta_p<1$ indicates reliability growth (improving), $\beta_p=1$ a constant rate, and $\beta_p>1$ deterioration. The instantaneous MTBF is $1/\lambda(t)$, which differs from the cumulative average $t/N(t)$. The maximum likelihood estimates for a time-terminated test to time $T$ with failure times $t_i$ ($i=1\ldots r$) are:

$$\hat{\beta}_p=\frac{r}{\sum_{i=1}^{r}\ln(T/t_i)},\qquad \hat{\lambda}_0=\frac{r}{T^{\hat{\beta}_p}}$$

(Some references apply a small bias correction to $\hat{\beta}_p$, and the standard procedure in IEC 61710 should be followed for formal use.) The Laplace trend test checks whether a trend exists:

$$U=\frac{\sum t_i/r-T/2}{T\sqrt{1/(12r)}}$$

Values of $U$ near 0 are consistent with a constant rate, large positive $U$ indicates deterioration, and large negative $U$ indicates growth. The test should be run before choosing the HPP model, since quoting MTBF for a trending system is misleading.

### Data Collection and Failure Definition

Metric quality depends on data quality. A failure data program for tooling should define:

- **Failure definition:** hard failure (cannot perform), soft or parametric failure (grip force below threshold, repeatability beyond limit), intermittent faults, and whether consumable replacement at planned intervals counts as failure.
- **Relevant versus non-relevant failures:** failures caused by misuse, accidents, or external supply faults are tracked separately and reported as "relevant failures" only when design or process caused them. The classification rule must be fixed beforehand.
- **Exposure measure:** operating hours, cycles, or parts handled, recorded per unit, since using calendar time overstates exposure for idle equipment.
- **Event records:** timestamp, unit serial number, configuration, failure mode, failure cause (using a taxonomy such as ISO 14224), detection method, repair actions, parts replaced, repair time components, and restart time.
- **Censoring:** units still running at observation end are suspensions and are included in exposure.
- **Population tracking:** installation date, firmware or revision, application, and environment, so subgroups can be compared.
- **Automatic data sources:** controller cycle counters, gripper and sensor diagnostics, fault logs, and maintenance management systems reduce manual errors.

Reporting only the failures that reached the maintenance system produces optimistic metrics, because minor stops and quick resets often go unrecorded.

### Reliability Allocation and System Modeling

#### Series System Reliability and Allocation

For a series system of independent elements with constant failure rates:

$$\lambda_{sys}=\sum_{i=1}^{k}\lambda_i,\qquad \text{MTBF}_{sys}=\frac{1}{\sum_i\lambda_i}$$

A system target $\text{MTBF}_{sys}$ is allocated to elements, for example by equal apportionment ($\lambda_i=\lambda_{sys}/k$) or proportional to current rates. Allocation should reflect feasibility and cost, and not just arithmetic.

**Example**

A gripper station has the following approximate failure rates (illustrative): gripper mechanics $\lambda_1=4\times10^{-5}$/h, tool changer $\lambda_2=1.5\times10^{-5}$/h, sensors $\lambda_3=1\times10^{-5}$/h, dress pack $\lambda_4=2\times10^{-5}$/h, valves and pneumatics $\lambda_5=1.5\times10^{-5}$/h. Then:

$$\lambda_{sys}=(4+1.5+1+2+1.5)\times10^{-5}=1.0\times10^{-4}\text{ /h},\qquad \text{MTBF}_{sys}=10{,}000\text{ h}$$

With an average $\text{MTTR}=1.5$ h (active repair) plus 1.0 h logistic and restart delay, the operational down time per failure is 2.5 h, so:

$$A_o=\frac{10000}{10000+2.5}\approx0.99975$$

The dress pack and gripper mechanics together contribute 60% of the failure rate, so they offer the best improvement potential.

#### Reliability Block Diagrams

A reliability block diagram (IEC 61078) represents the success logic: series blocks must all work, parallel blocks provide redundancy. For tooling, redundancy can mean a spare tool on a rack with automatic swap (cold standby), dual sensors, or redundant vacuum generators. For a cold standby arrangement with perfect switching and two identical exponential units, the mean time to system failure is:

$$\text{MTTF}_{sys}=\frac{2}{\lambda}$$

and with imperfect switching (switch success probability $p_s$) the expected value reduces to $\dfrac{1+p_s}{\lambda}$. Switching reliability and common-cause failures limit real benefit.

#### Common Cause Failures

Redundant elements often fail together from shared causes such as the same air supply, same firmware, same contamination, or same wear-out age. The beta-factor model splits the failure rate into an independent part and a common-cause part:

$$\lambda=\lambda_{ind}+\lambda_{ccf},\qquad \lambda_{ccf}=\beta_{cc}\,\lambda$$

For a parallel pair, the common-cause contribution can dominate the system failure rate, so redundancy without diversity or separation yields less improvement than the independence formula suggests.

### Test Planning for Reliability Demonstration

| Approach | Description | Considerations |
| --- | --- | --- |
| Zero-failure (success-run) | Fixed number of units run to a life target without failure | Simple, needs many units or long time, no failure data for improvement |
| Fixed-duration with allowed failures | Accept if failures $\le c$ | Larger sample, better discrimination |
| Sequential probability ratio test | Decision updated as data arrive | Fewer expected samples, variable duration (IEC 61124) |
| Weibayes | Assumed $\beta$ and zero or few failures give a bound on $\eta$ | Depends strongly on the assumed $\beta$ |
| Accelerated life test | Elevated stress, model-based extrapolation | Requires the same failure mechanism |
| Reliability growth testing | Test-analyze-fix cycles tracked by NHPP | Needs corrective actions to be effective |

For a constant failure rate with a failure-terminated test, the number of units for a success-run demonstration of reliability $R$ at confidence $C$ over the required life is:

$$n=\frac{\ln(1-C)}{\ln R}$$

For $R=0.90$ and $C=0.90$, $n\approx22$. If units are run for $L_t$ times the required life, the Weibull-based relation reduces the sample size:

$$n=\frac{\ln(1-C)}{L_t^{\beta}\,\ln R}$$

For $\beta=2$ and $L_t=2$, the sample falls to about 6 units, but the assumed $\beta$ must be defensible, and the same wear-out mechanism must apply [Unverified for any specific design].

### Worked Example and Calculation Script

**Example**

A fleet of 12 grippers accumulates 36,000 operating hours with 3 failures and 4 repair events recorded (one preventive replacement). The 3 failure repair durations were 1.0 h, 2.5 h, and 1.5 h, and the mean logistics and restart delay per failure was 1.0 h.

$$\widehat{\text{MTBF}}=\frac{36000}{3}=12000\text{ h},\qquad \widehat{\text{MTTR}}=\frac{1.0+2.5+1.5}{3}=1.67\text{ h}$$



$$A_i=\frac{12000}{12000+1.67}=0.99986,\qquad A_o=\frac{12000}{12000+(1.67+1.0)}=0.99978$$

The 90% one-sided lower bound on MTBF with $\chi^2_{0.90,\,8}\approx13.36$:

$$\text{MTBF}_L=\frac{2\times36000}{13.36}\approx5390\text{ h}$$

The point estimate and the bound differ by a factor of more than two, because only three failures were observed.

The following Python script computes these quantities, plus Weibull MTTF, series-system results, and the Laplace trend statistic.

```python
import math
from scipy.stats import chi2
from scipy.special import gamma as gamma_fn

def mtbf_point(total_time, failures):
    return total_time / failures

def mtbf_lower_bound(total_time, failures, confidence=0.90, time_terminated=True):
    """One-sided lower bound on MTBF (exponential model).
    chi2.ppf(confidence, dof) is the lower-tail quantile at 'confidence'."""
    dof = 2 * failures + (2 if time_terminated else 0)
    return 2.0 * total_time / chi2.ppf(confidence, dof)

def availability_inherent(mtbf, mttr):
    return mtbf / (mtbf + mttr)

def availability_operational(mtbm, mdt):
    return mtbm / (mtbm + mdt)

def weibull_mttf(beta, eta):
    return eta * gamma_fn(1.0 + 1.0 / beta)

def weibull_b_life(beta, eta, p=0.10):
    return eta * (-math.log(1.0 - p)) ** (1.0 / beta)

def required_mtbf(mttr, target_availability):
    return mttr * target_availability / (1.0 - target_availability)

def series_availability(avails):
    out = 1.0
    for a in avails:
        out *= a
    return out

def parallel_availability(avails):
    out = 1.0
    for a in avails:
        out *= (1.0 - a)
    return 1.0 - out

def zero_failure_test_time(mtbf_req, confidence):
    return -mtbf_req * math.log(1.0 - confidence)

def laplace_u(failure_times, T):
    r = len(failure_times)
    return (sum(failure_times) / r - T / 2.0) / (T * math.sqrt(1.0 / (12.0 * r)))

def power_law_mle(failure_times, T):
    r = len(failure_times)
    beta = r / sum(math.log(T / t) for t in failure_times)
    lam0 = r / T ** beta
    return beta, lam0

T, r = 36000.0, 3
mtbf = mtbf_point(T, r)
mttr = (1.0 + 2.5 + 1.5) / 3.0
print("MTBF point: %.0f h" % mtbf)
print("MTBF 90%% lower bound: %.0f h" % mtbf_lower_bound(T, r, 0.90))
print("Inherent availability: %.5f" % availability_inherent(mtbf, mttr))
print("Operational availability: %.5f" % availability_operational(mtbf, mttr + 1.0))
print("Weibull MTTF (beta=2.6, eta=5.4 M): %.2f M" % weibull_mttf(2.6, 5.4))
print("Weibull B10 (beta=2.6, eta=5.4 M): %.2f M" % weibull_b_life(2.6, 5.4))
print("Required MTBF for A=0.999, MTTR=0.5 h: %.1f h" % required_mtbf(0.5, 0.999))
print("Series A (5 x 0.995): %.4f" % series_availability([0.995] * 5))
print("Parallel A (2 x 0.95): %.4f" % parallel_availability([0.95, 0.95]))
print("Zero-failure test time, MTBF 10000 h, C=0.9: %.0f h" % zero_failure_test_time(10000, 0.9))
times = [2000, 9000, 15000, 22000, 31000]
print("Laplace U: %.2f" % laplace_u(times, 36000.0))
b, l0 = power_law_mle(times, 36000.0)
print("Power-law beta: %.2f" % b)
```

**Output**

```text
MTBF point: 12000 h
MTBF 90% lower bound: 5390 h
Inherent availability: 0.99986
Operational availability: 0.99978
Weibull MTTF (beta=2.6, eta=5.4 M): 4.80 M
Weibull B10 (beta=2.6, eta=5.4 M): 2.26 M
Required MTBF for A=0.999, MTTR=0.5 h: 499.5 h
Series A (5 x 0.995): 0.9752
Parallel A (2 x 0.95): 0.9975
Zero-failure test time, MTBF 10000 h: 23026 h
Laplace U: 0.16
Power-law beta: 1.04
```

Printed digits can differ slightly with library versions and rounding, so confirm by running the script. All inputs are illustrative.

### Process Workflow for a Reliability Metrics Program

```mermaid
flowchart TD
    A["Define failure criteria, exposure units, and requirements"] --> B["Collect test and field data with censoring"]
    B --> C["Classify failures: relevant vs non-relevant"]
    C --> D["Test for trend: Laplace, power-law"]
    D --> E{"Constant hazard?"}
    E -- "Yes" --> F["Exponential model: MTBF, FIT, confidence bounds"]
    E -- "No, wear-out" --> G["Weibull or lognormal model: B10, MTTF"]
    E -- "Trend over time" --> H["NHPP model: intensity, growth or deterioration"]
    F --> I["Collect repair data and fit MTTR, MDT distribution"]
    G --> I
    H --> I
    I --> J["Compute availability: inherent, operational"]
    J --> K["Aggregate to system: series, parallel, Markov"]
    K --> L{"Targets met with confidence?"}
    L -- "Yes" --> M["Report metrics, set maintenance intervals"]
    L -- "No" --> N["Improve reliability, maintainability, or support"]
    N --> B
```

### Improving Metrics for Tooling

| Lever | Affects | Typical measures |
| --- | --- | --- |
| Design for reliability | MTBF, B10 | Derating, stress reduction, robust materials, FMEA-driven fixes, protective covers |
| Reduction of infant mortality | Early hazard rate | Burn-in or run-in, production test, assembly poka-yoke, supplier control |
| Condition monitoring | MTBF (avoided failures), MTTD | Grip force, stroke time, pressure decay, vibration, current trending |
| Preventive maintenance | Wear-out failures | Scheduled seal, cup, and cable replacement based on $B_{10}$ |
| Design for maintainability | MTTR | Quick-change interfaces, modularity, stored tool data |
| Spare parts and logistics | MDT | On-site critical spares, kitted wear parts |
| Diagnostics and remote support | MTTD, diagnosis time | Fault codes, status indicators, remote access |
| Redundancy | Availability | Spare tool with automatic swap, dual sensing, standby |
| Training and procedures | MTTR, human-error failures | Clear instructions, checklists, calibration routines |
| Utilities quality | Wear and failure rate | Filtered, dry compressed air, stable power |

### Common Pitfalls

- Quoting MTBF without the failure definition, duty cycle, environment, or confidence bound.
- Applying a constant-rate MTBF to wear-out parts, which hides the onset of failures and overstates life.
- Interpreting MTBF as a guaranteed life of each unit.
- Mixing inherent availability (repair time only) with operational availability (all down time) when comparing suppliers.
- Using MTTR alone for downtime and omitting detection, diagnosis, logistics, and restart.
- Reporting only the mean repair time for skewed distributions, without percentiles.
- Counting calendar time instead of operating time or cycles as exposure.
- Ignoring suspensions (units without failures), which biases estimates pessimistically.
- Computing a point estimate from very few failures with no confidence interval.
- Averaging data from non-homogeneous populations (different versions, applications, environments).
- Assuming independence in series and parallel models despite common utilities and common-cause failures.
- Crediting redundancy without including switching reliability and common-cause failure.
- Treating handbook parts-count predictions as field truth.
- Using HPP and MTBF for repairable systems with a clear trend, without a trend test.
- Excluding minor stops and quick resets from failure data, giving optimistic results.
- Treating OEE availability as identical to dependability availability.

**Conclusion**

MTBF, MTTR, and availability form the common language for specifying and verifying the dependability of end-effectors and tooling. MTBF and its cycle-based counterpart describe how often failures occur, but they are valid as single numbers only under constant hazard, so wear-out items need Weibull-type analysis and B-life metrics. MTTR and especially mean down time describe how fast function is restored, and at high availability the ratio of repair time to time between failures governs unavailability, which makes maintainability a design lever equal in value to reliability. Availability definitions (inherent, achieved, operational) must be stated precisely, and system results follow from series, parallel, and Markov models tempered by common-cause effects. Credible metrics rest on clear failure definitions, good exposure and repair data with censoring handled correctly, trend testing, confidence bounds, and feedback into design, maintenance intervals, and spares planning.

**Related Topics**

- Weibull analysis and life data confidence bounds (IEC 61649)
- Reliability growth modeling and Crow-AMSAA analysis (IEC 61710)
- Markov models and state-based availability analysis (IEC 61165)
- Reliability block diagrams and fault tree analysis (IEC 61078, IEC 61025)
- Maintainability prediction and demonstration (IEC 60706)
- Safety-related component reliability ($B_{10D}$, $MTTF_D$, ISO 13849-1)
- Preventive and predictive maintenance optimization
- Spare parts inventory modeling
- Overall equipment effectiveness and manufacturing KPIs (ISO 22400)
- Condition monitoring and prognostics for tooling
- Failure data collection and classification (ISO 14224)
- Accelerated life testing and reliability demonstration planning