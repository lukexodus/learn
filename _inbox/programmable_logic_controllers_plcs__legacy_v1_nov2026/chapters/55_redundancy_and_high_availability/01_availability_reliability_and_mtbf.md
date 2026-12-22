## Availability, Reliability, and MTBF


Reliability, maintainability, and availability are the quantitative measures used to specify, design, compare, and verify Programmable Logic Controller (PLC) systems that must keep a process running. **Reliability** describes how long a system runs before it fails. **Maintainability** describes how quickly it is restored. **Availability** combines the two into the fraction of time the control function is actually delivered. Mean Time Between Failures (MTBF) is the most quoted and most misunderstood number in this family. It is a statistical parameter of a failure process, not a guaranteed lifetime.

### Core Definitions

| Term | Symbol | Definition |
| --- | --- | --- |
| Reliability | $R(t)$ | Probability that an item performs its required function, under stated conditions, for a stated interval without failure |
| Unreliability | $F(t)$ | $F(t) = 1 - R(t)$, the probability of having failed by time $t$ |
| Failure rate (hazard rate) | $\lambda(t)$ | Instantaneous rate of failure given survival to time $t$; constant ($\lambda$) during the useful-life period |
| FIT | FIT | Failures In Time, the number of failures per $10^9$ device-hours |
| MTTF | MTTF | Mean Time To Failure, the expected operating time to failure for a non-repairable item (or to the first failure) |
| MTBF | MTBF | Mean operating Time Between Failures of a repairable item; for a constant failure rate, $\text{MTBF} = 1/\lambda$ |
| MTTR | MTTR | Mean Time To Repair (restore); definitions differ on whether logistics and administrative delays are included |
| MDT | MDT | Mean Down Time, the total mean outage per failure, including detection, response, logistics, repair, and restart |
| Availability | $A$ | Probability that an item is in a state to perform its required function at a given instant (instantaneous) or over a long period (steady-state) |
| Unavailability | $U$ | $U = 1 - A$ |
| Single Point of Failure | SPOF | A component whose failure alone causes loss of the system function |
| Coverage factor | $c$ | Probability that a failure is detected and handled correctly (for example, automatic failover succeeds) |
| Common-cause fraction | $\beta$ | Fraction of a unit's failure rate that simultaneously affects all redundant units |

**Dependability** (often abbreviated RAMS: Reliability, Availability, Maintainability, Safety) is the umbrella term used in the IEC 60050-192 vocabulary. Availability is a function of reliability and maintainability together. Doubling MTBF and halving MTTR improve availability by a comparable amount, which is why both levers matter.

### Failure Behavior Over Time

Electronic and electromechanical items rarely have a constant failure rate for their whole life. The classic model is the bathtub curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-label="Bathtub curve of failure rate over time">
<title>Bathtub Curve of Failure Rate (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Bathtub Curve of Failure Rate (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="310" stroke="#111827" stroke-width="2" />
<line x1="70" y1="310" x2="730" y2="310" stroke="#111827" stroke-width="2" />
<text transform="rotate(-90 28 180)" x="28" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Failure rate λ(t)</text>
<text x="400" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Operating time</text>
<line x1="210" y1="50" x2="210" y2="310" stroke="#6b7280" stroke-width="1.2" stroke-dasharray="5,4" />
<line x1="520" y1="50" x2="520" y2="310" stroke="#6b7280" stroke-width="1.2" stroke-dasharray="5,4" />
<path d="M70,90 C110,240 150,260 210,262 L520,262 C580,262 670,200 715,80" fill="none" stroke="#1e40af" stroke-width="3" />
<text x="140" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Infant mortality</text>
<text x="140" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">decreasing λ</text>
<text x="365" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Useful life</text>
<text x="365" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">approximately constant λ</text>
<text x="625" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Wear-out</text>
<text x="625" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">increasing λ</text>
<text x="140" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Early defects, burn-in</text>
<text x="365" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Random failures; MTBF = 1/λ valid</text>
<text x="625" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Capacitors, relays, batteries</text>
</svg>

| Region | Weibull shape $\beta_w$ | Typical PLC-Related Causes |
| --- | --- | --- |
| Infant mortality | $\beta_w < 1$ | Solder defects, marginal components, early configuration or firmware faults, installation damage |
| Useful life | $\beta_w \approx 1$ | Random electronic failures, transient overstress, random bit upsets |
| Wear-out | $\beta_w > 1$ | Electrolytic capacitor aging in power supplies, relay contact wear, fan bearings, backup battery depletion, flash memory write endurance, connector fretting |

The Weibull distribution generalizes the exponential model:

$$R(t) = \exp\left[-\left(\frac{t}{\eta}\right)^{\beta_w}\right], \qquad h(t) = \frac{\beta_w}{\eta}\left(\frac{t}{\eta}\right)^{\beta_w - 1}$$

where $\eta$ is the characteristic life (the time by which about 63.2% of units have failed) and $\beta_w$ is the shape parameter. When $\beta_w = 1$ the model reduces to the exponential distribution. The mean is $\text{MTTF} = \eta\,\Gamma(1 + 1/\beta_w)$.

**Key Points**

- MTBF figures apply to the useful-life region only. They say nothing about when wear-out begins.
- Wear-out items (batteries, fans, electrolytic capacitors, relay contacts) require preventive replacement on a schedule, independent of the MTBF of the module that contains them.
- Burn-in and factory acceptance testing exist to push infant-mortality failures out of the field.

### Reliability Mathematics

For a constant failure rate $\lambda$:

$$R(t) = e^{-\lambda t}, \qquad \text{MTBF} = \frac{1}{\lambda} = \int_0^{\infty} R(t)\,dt$$

Conversion between FIT and MTBF:

$$\lambda = \text{FIT} \times 10^{-9}\ \text{h}^{-1}, \qquad \text{MTBF} = \frac{10^{9}}{\text{FIT}}\ \text{h}$$

A module rated at 2,500 FIT has $\lambda = 2.5 \times 10^{-6}$ per hour and an MTBF of 400,000 h.

The Annual Failure Rate (AFR) of a single unit is:

$$\text{AFR} = 1 - e^{-8760/\text{MTBF}} \approx \frac{8760}{\text{MTBF}}$$

For an MTBF of 400,000 h, $\text{AFR} = 1 - e^{-0.0219} \approx 2.17\%$.

**Reliability over time for an MTBF of 100,000 h** (assumes a constant failure rate for the entire period):

| Mission Time | $t/\text{MTBF}$ | $R(t)$ |
| --- | --- | --- |
| 1 year (8,760 h) | 0.0876 | 0.916 |
| 5 years | 0.438 | 0.645 |
| 10 years | 0.876 | 0.416 |
| 11.4 years (= MTBF) | 1.000 | 0.368 |

**Common misconceptions**

- **MTBF is not a service life.** An item with a 100,000 h MTBF has only a 36.8% chance of surviving to 100,000 h, because $e^{-1} \approx 0.368$. The median life is $0.693 \times \text{MTBF}$.
- **MTBF is a fleet statistic.** It is meaningful for populations. For $N$ units over time $t$, the expected number of failures is $E[N_f] = N \cdot t / \text{MTBF}$. For 500 modules with an MTBF of 400,000 h, that is $500 \times 8760 / 400000 = 10.95$ failures per year.
- **MTBF and MTTF are often used interchangeably.** For a repairable item, MTBF is strictly $\text{MTTF} + \text{MTTR}$ when measured from one failure to the next. Because MTTR is usually far smaller than MTTF, the difference is negligible in practice.
- **A high MTBF does not imply high availability.** A long repair time can still produce poor availability.

**Series system failure rate.** When every component must work, the failure rates add:

$$\lambda_{sys} = \sum_{i=1}^{n} \lambda_i, \qquad R_{sys}(t) = \prod_{i=1}^{n} R_i(t)$$

### Maintainability and MTTR

MTTR is rarely just the wrench time. The following breakdown for a failed CPU module in a non-redundant PLC is illustrative:

| Phase | Time (min) |
| --- | --- |
| Detection and alarm | 5 |
| Dispatch and travel | 30 |
| Diagnosis | 15 |
| Retrieve spare from stores | 20 |
| Physical replacement | 10 |
| Download program, configure, verify | 30 |
| Restart process | 20 |
| **Total downtime (MDT)** | **130 (2.17 h)** |

Only a fraction of this is "repair". The rest is detection, logistics, and recovery. Each phase can be shortened by design:

- **Detection:** diagnostics, watchdogs, and alarms routed to the operator.
- **Logistics:** on-site critical spares and service contracts with defined response times.
- **Replacement:** removal and insertion under power ("hot swap") where the product supports it, and keyed or pluggable terminal blocks.
- **Recovery:** automatic restoration of configuration and program from a memory card or controller backup, and tested restore procedures.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" role="img" aria-label="Failure and repair cycle of a repairable item">
<title>Failure and Repair Cycle of a Repairable Item (svg_diagram)</title>
<rect width="800" height="260" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Failure and Repair Cycle of a Repairable Item (svg_diagram)</text>
<rect x="40" y="80" width="220" height="40" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<rect x="260" y="80" width="60" height="40" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<rect x="320" y="80" width="240" height="40" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<rect x="560" y="80" width="60" height="40" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<rect x="620" y="80" width="140" height="40" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="150" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Up (operating)</text>
<text x="290" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Down</text>
<text x="440" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Up (operating)</text>
<text x="590" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Down</text>
<text x="690" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Up</text>
<text x="260" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#991b1b">Failure</text>
<text x="320" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#166534">Restored</text>
<text x="560" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#991b1b">Failure</text>
<text x="620" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#166534">Restored</text>
<line x1="40" y1="145" x2="260" y2="145" stroke="#334155" stroke-width="1.5" />
<line x1="40" y1="139" x2="40" y2="151" stroke="#334155" stroke-width="1.5" />
<line x1="260" y1="139" x2="260" y2="151" stroke="#334155" stroke-width="1.5" />
<text x="150" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">TTF</text>
<line x1="260" y1="145" x2="320" y2="145" stroke="#334155" stroke-width="1.5" />
<line x1="320" y1="139" x2="320" y2="151" stroke="#334155" stroke-width="1.5" />
<text x="290" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">TTR</text>
<line x1="320" y1="145" x2="560" y2="145" stroke="#334155" stroke-width="1.5" />
<line x1="560" y1="139" x2="560" y2="151" stroke="#334155" stroke-width="1.5" />
<text x="440" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">TTF</text>
<line x1="260" y1="195" x2="560" y2="195" stroke="#1e40af" stroke-width="1.5" />
<line x1="260" y1="189" x2="260" y2="201" stroke="#1e40af" stroke-width="1.5" />
<line x1="560" y1="189" x2="560" y2="201" stroke="#1e40af" stroke-width="1.5" />
<text x="410" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">TBF = TTR + following TTF (failure to next failure)</text>
<text x="400" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">MTTF, MTTR, and MTBF are the averages of TTF, TTR, and TBF over many cycles</text>
</svg>

**Sensitivity of unavailability to MTBF and MTTR.** When $\text{MTTR} \ll \text{MTBF}$, unavailability is approximately:

$$U \approx \frac{\text{MTTR}}{\text{MTBF}}$$

| MTBF (h) | MTTR (h) | $U$ | Availability | Downtime per Year |
| --- | --- | --- | --- | --- |
| 100,000 | 8 | $8.0 \times 10^{-5}$ | 99.9920% | 42.04 min |
| 100,000 | 1 | $1.0 \times 10^{-5}$ | 99.9990% | 5.26 min |
| 800,000 | 8 | $1.0 \times 10^{-5}$ | 99.9990% | 5.26 min |
| 100,000 | 0.25 | $2.5 \times 10^{-6}$ | 99.99975% | 1.31 min |

Cutting MTTR by a factor of eight has the same availability benefit as raising MTBF eightfold. It is usually far cheaper.

### Availability Mathematics

**Steady-state (inherent) availability** considers only random failures and active corrective repair, assuming ideal support:

$$A_i = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}} = \frac{\text{MTTF}}{\text{MTTF} + \text{MTTR}}$$

**Operational availability** accounts for real-world delays and preventive maintenance:

$$A_o = \frac{\text{MTBM}}{\text{MTBM} + \text{MDT}}$$

where MTBM is the mean time between maintenance actions (corrective and preventive) and MDT is the mean down time per action, including logistics and administrative delay. Operational availability is always less than or equal to inherent availability.

**Measured availability** from plant data over a window:

$$A = \frac{T_{up}}{T_{up} + T_{down}}$$

**Instantaneous availability.** For a single repairable unit with constant $\lambda$ and repair rate $\mu = 1/\text{MTTR}$:

$$A(t) = \frac{\mu}{\lambda + \mu} + \frac{\lambda}{\lambda + \mu}\,e^{-(\lambda + \mu)t}$$

The second term decays rapidly, so $A(t)$ approaches the steady-state value $\mu/(\lambda + \mu)$ within a short time compared with typical MTBF values.

**The "nines" table** (8,760 h per year, 30-day month):

| Availability | Unavailability | Downtime per Year | Downtime per 30-Day Month |
| --- | --- | --- | --- |
| 99% | $10^{-2}$ | 87.6 h (3.65 days) | 7.2 h |
| 99.9% | $10^{-3}$ | 8.76 h | 43.2 min |
| 99.99% | $10^{-4}$ | 52.56 min | 4.32 min |
| 99.999% | $10^{-5}$ | 5.26 min | 25.9 s |
| 99.9999% | $10^{-6}$ | 31.5 s | 2.59 s |

**Availability versus reliability.** A system that fails often but is repaired in seconds can have high availability and low reliability. A system that almost never fails but takes days to restore can have high reliability and poor availability. Specifications should state which property is required, and the sections below show why both matter.

### Reliability Block Diagrams and Structure Functions

A Reliability Block Diagram (RBD, see IEC 61078) models which combinations of working components keep the system working. Series blocks must all work. Parallel blocks need at least one to work.

| Structure | Reliability or Availability | Result for Units of 0.99 |
| --- | --- | --- |
| Single unit | $R$ | 0.99 |
| Two in series | $R_1 R_2$ | 0.9801 |
| Two in parallel (1-out-of-2 must work) | $1 - (1-R_1)(1-R_2)$ | 0.9999 |
| 2-out-of-3 must work | $3R^2 - 2R^3$ | 0.999702 |

For a general $k$-out-of-$n$:G system of identical independent units (G means the count is of good units):

$$R_{k/n} = \sum_{i=k}^{n} \binom{n}{i} R^{i}(1-R)^{n-i}$$

The same formulas apply to steady-state availability by substituting $A$ for $R$, provided units fail and are repaired independently.

**Notation caution.** In reliability engineering, "$k$-out-of-$n$:G" counts how many units must work. In functional safety, "KooN" (for example 1oo2, 2oo3) typically counts how many channels must demand the safety action. The structures coincide for 1oo2 and 2oo3 dangerous-failure analysis, but they have opposite effects on spurious trips. Always check which convention a document uses.

**Illustrative RBD for a redundant PLC control loop:**

```mermaid
flowchart LR
    S([Source]) --> P
    subgraph P[Power 1-of-2]
        direction TB
        P1[Supply A]
        P2[Supply B]
    end
    P --> C
    subgraph C[Controller 1-of-2]
        direction TB
        C1[CPU A]
        C2[CPU B]
    end
    C --> N
    subgraph N[Network 1-of-2]
        direction TB
        N1[Ring path 1]
        N2[Ring path 2]
    end
    N --> IO["Remote I/O station (single)"]
    IO --> F(["Sensors and actuators (single)"])
```

The diagram shows a common outcome. Redundancy in the central elements leaves single points of failure at the edges (I/O stations, field devices, wiring), and those then dominate the system's unavailability.

### Redundancy Architectures and Their Limits

| Architecture | Description | Failover | Notes |
| --- | --- | --- | --- |
| Cold standby | Spare is unpowered or unconfigured; manual swap | Minutes to hours | Lowest cost; effectively an MTTR reduction |
| Warm standby | Spare is powered with program loaded, but state is not synchronized | Seconds to minutes | Outputs may disturb the process on switch; internal state is lost |
| Hot standby | Primary and secondary run the program with state synchronized; automatic switchover | Often milliseconds to a few hundred milliseconds | Failover time and bumpless behavior are vendor-, model-, and firmware-specific; verify with documentation and testing |
| Majority voting (for example, 2-out-of-3) | Three units run in parallel; a voter masks one failed unit | No failover; failure is masked | Higher cost; voter and shared elements become critical |

For identical, non-repairable units with perfect switching, the mean time to failure of a two-unit active parallel pair is $1.5/\lambda$, and of a cold-standby pair is $2/\lambda$. These idealized figures drop sharply once imperfect switching, common causes, and latent faults are included.

**Limits that erode the benefit of redundancy**

1. **Imperfect coverage.** If the failover mechanism fails to detect or handle a failure with probability $1-c$, the redundant pair behaves like a single unit for that fraction of failures.
2. **Common-cause failures.** A shared power feed, environmental stress, an electrical surge, or a shared design defect can take out both units. The beta-factor model assigns a fraction $\beta$ of each unit's failure rate to a common cause that fails the whole group.
3. **Latent (undetected) failures.** A failed standby that nobody knows about provides no redundancy. The unavailability contribution from an undetected standby fault tested every $T$ hours is approximately $\lambda T/2$ per unit, which is why diagnostics and periodic switchover tests matter.
4. **Identical software.** Both controllers typically run the same firmware and the same logic. A systematic defect (a logic error, a firmware bug, a bad configuration) hits both simultaneously. Hardware redundancy does not protect against it.
5. **Shared elements.** The synchronization link, the voter, shared I/O, shared networks, and shared power remain series elements.
6. **Human factors.** Pulling the healthy unit during maintenance is a recognized failure mode in redundant systems.
7. **Repair window exposure.** After one unit fails, the system is non-redundant until the repair finishes, so MTTR directly sets the exposure to a second failure.

**Markov model of a redundant pair.** With failure rate $\lambda$ per unit and repair rate $\mu$, a two-unit group has three states: both up, one up, and both down.

```mermaid
stateDiagram-v2
    S2: State 2 both CPUs up
    S1: State 1 one CPU up
    S0: State 0 both CPUs down
    S2 --> S1: rate 2 lambda
    S1 --> S2: rate mu
    S1 --> S0: rate lambda
    S0 --> S1: rate mu
```

With a single repair crew and $\rho = \lambda/\mu$, the steady-state probabilities are:

$$P_2 = \frac{1}{1 + 2\rho + 2\rho^2}, \qquad P_1 = 2\rho P_2, \qquad P_0 = 2\rho^2 P_2$$

State 0 is the system-down state, so $U = P_0$. With two independent repair crews, $U = \left(\frac{\rho}{1+\rho}\right)^2$, which equals the square of a single unit's unavailability.

### Worked Example: PLC System Availability

Consider a non-redundant PLC rack whose function depends on four series elements. All values are illustrative and are not vendor data. The MTTR for each element is 4 h.

| Element | MTBF (h) | $\lambda$ (per hour) |
| --- | --- | --- |
| Power supply | 500,000 | $2.000 \times 10^{-6}$ |
| CPU | 300,000 | $3.333 \times 10^{-6}$ |
| I/O module | 400,000 | $2.500 \times 10^{-6}$ |
| Network module | 250,000 | $4.000 \times 10^{-6}$ |
| **Series total** | **84,507** | **$11.833 \times 10^{-6}$** |

The series MTBF is $1/(11.833 \times 10^{-6}) \approx 84{,}507$ h, or about 9.65 years.

```python
HOURS_PER_YEAR = 8760.0
MTTR_H = 4.0

components = {
    "Power supply": 500_000,
    "CPU": 300_000,
    "I/O module": 400_000,
    "Network module": 250_000,
}

def availability(mtbf_h, mttr_h):
    return mtbf_h / (mtbf_h + mttr_h)

def downtime_min_per_year(a):
    return (1.0 - a) * HOURS_PER_YEAR * 60.0

lam_total = 0.0
for name, mtbf in components.items():
    a = availability(mtbf, MTTR_H)
    lam_total += 1.0 / mtbf
    print(f"{name}: MTBF={mtbf:,} h, A={a:.8f}, "
          f"downtime={downtime_min_per_year(a):.2f} min/yr")

mtbf_sys = 1.0 / lam_total
a_sys = availability(mtbf_sys, MTTR_H)
print(f"Series system: MTBF={mtbf_sys:,.0f} h ({mtbf_sys / HOURS_PER_YEAR:.2f} years), "
      f"A={a_sys:.8f}, downtime={downtime_min_per_year(a_sys):.2f} min/yr")
```

**Output**

```text
Power supply: MTBF=500,000 h, A=0.99999200, downtime=4.20 min/yr
CPU: MTBF=300,000 h, A=0.99998667, downtime=7.01 min/yr
I/O module: MTBF=400,000 h, A=0.99999000, downtime=5.26 min/yr
Network module: MTBF=250,000 h, A=0.99998400, downtime=8.41 min/yr
Series system: MTBF=84,507 h (9.65 years), A=0.99995267, downtime=24.88 min/yr
```

**Adding a redundant CPU.** The next script models a hot-standby CPU pair with imperfect failover coverage and a common-cause fraction, and compares the result with the two Markov formulas. The coverage (0.99) and $\beta$ (0.05) are illustrative [Inference] and must be replaced with values justified for the actual product and installation. The model is a simplified approximation, not a substitute for a full analysis.

```python
SECONDS_PER_YEAR = 8760 * 3600

mtbf_cpu = 300_000.0
mttr = 4.0
beta = 0.05        # common-cause fraction (illustrative)
coverage = 0.99    # probability automatic failover handles an active-CPU failure

lam = 1.0 / mtbf_cpu
u1 = mttr / (mtbf_cpu + mttr)               # single-CPU unavailability

u_double = u1 ** 2                          # both CPUs independently down
u_uncovered = (1 - coverage) * lam * mttr   # failover fails; outage lasts about one repair
u_ccf = beta * lam * mttr                   # common cause takes out both CPUs
u_pair = u_double + u_uncovered + u_ccf

# Remaining series elements: power supply, I/O module, network module
u_rest = sum(mttr / (m + mttr) for m in (500_000, 400_000, 250_000))
u_system = u_rest + u_pair

# Markov cross-check of the redundant pair
rho = lam / (1.0 / mttr)
u_markov_one_crew = 2 * rho**2 / (1 + 2 * rho + 2 * rho**2)
u_markov_two_crews = rho**2 / (1 + rho) ** 2

print(f"Single CPU downtime:        {u1 * SECONDS_PER_YEAR:8.2f} s/yr")
print(f"  independent double fault: {u_double * SECONDS_PER_YEAR:8.4f} s/yr")
print(f"  uncovered failover:       {u_uncovered * SECONDS_PER_YEAR:8.2f} s/yr")
print(f"  common-cause failure:     {u_ccf * SECONDS_PER_YEAR:8.2f} s/yr")
print(f"Redundant pair total:       {u_pair * SECONDS_PER_YEAR:8.2f} s/yr")
print(f"System with redundant CPU:  {u_system * SECONDS_PER_YEAR / 60:8.2f} min/yr "
      f"(A = {1 - u_system:.8f})")
print(f"Markov, one repair crew:    {u_markov_one_crew * SECONDS_PER_YEAR:8.4f} s/yr")
print(f"Markov, two repair crews:   {u_markov_two_crews * SECONDS_PER_YEAR:8.4f} s/yr")
```

**Output**

```text
Single CPU downtime:          420.48 s/yr
  independent double fault:   0.0056 s/yr
  uncovered failover:           4.20 s/yr
  common-cause failure:        21.02 s/yr
Redundant pair total:          25.23 s/yr
System with redundant CPU:   18.29 min/yr (A = 0.99996520)
Markov, one repair crew:       0.0112 s/yr
Markov, two repair crews:      0.0056 s/yr
```

**Conclusions from the example**

- The CPU pair's downtime falls from about 420 s to about 25 s per year, a roughly seventeenfold improvement, far short of the "squared" improvement that ideal independence would predict ($\approx 0.006$ s). Common-cause failures and imperfect coverage dominate.
- Whole-system downtime improves only from 24.88 to 18.29 min per year, because the power supply, I/O module, and network module remain single points of failure. The network module is now the largest single contributor (8.41 of 18.29 min).
- Effective availability design applies redundancy to the largest contributors first, and works to reduce common-cause exposure (independent power feeds, physical separation, diverse components) before adding more units.

### Estimating MTBF: Prediction and Field Data

| Source | Description | Cautions |
| --- | --- | --- |
| Parts-count or parts-stress prediction | Sum of component failure rates from handbooks, for example MIL-HDBK-217F (no longer updated), Telcordia SR-332, FIDES, IEC 61709 for stress models | Depends on assumed environment, temperature, and quality level; may be optimistic compared with field results [Inference] |
| Vendor datasheet MTBF | Usually a prediction, sometimes a field-derived figure | Ask for the method, reference temperature, environment class, and what is excluded |
| Field return data | Failures divided by accumulated unit-hours | Underreports if failures are not returned to the vendor; includes installation and application effects |
| Accelerated life testing | Stress testing to infer life under normal use | Requires valid acceleration models |
| FMEDA | Failure Modes, Effects, and Diagnostic Analysis; classifies failure rates by mode and diagnostic coverage | Common in functional-safety certification (IEC 61508) |
| Plant maintenance data | Work orders and event logs from the actual installation | Most relevant but often incomplete or inconsistently coded |

**What an MTBF figure normally excludes**

- Software and firmware defects and systematic faults
- Misconfiguration and human error
- External causes such as loss of plant power, network infrastructure faults, or environmental excursions beyond rated conditions
- Wear-out of consumables unless explicitly stated

[Inference] In many operating plants, a large share of control-system downtime comes from these causes rather than from random hardware failure of the PLC modules, so hardware MTBF alone often overstates achievable system availability. The proportions vary by site.

**Temperature acceleration.** The Arrhenius model estimates how much the failure rate rises with temperature:

$$\frac{\lambda(T_2)}{\lambda(T_1)} = \exp\left[\frac{E_a}{k}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)\right]$$

where $T$ is absolute temperature in kelvin, $E_a$ is the activation energy in eV, and $k = 8.617 \times 10^{-5}$ eV/K. With an assumed $E_a = 0.7$ eV [Inference] and $T_1 = 313.15$ K (40 °C), raising the temperature to 328.15 K (55 °C) multiplies the failure rate by about 3.3. A 10 °C rise gives a factor of about 2.2, consistent with the common "failure rate roughly doubles per 10 °C" rule of thumb. Real activation energies depend on the failure mechanism.

**Confidence bounds from field data.** A point estimate from few failures is uncertain. For a time-terminated observation with total accumulated operating time $T$ and $r$ failures, a one-sided lower confidence bound on MTBF is:

$$\text{MTBF}_L = \frac{2T}{\chi^2_{\alpha;\,2r+2}}$$

where $\chi^2_{\alpha;\nu}$ is the chi-square value with upper-tail probability $\alpha$ and $\nu$ degrees of freedom. As an example, 200 modules observed for two years each give $T = 200 \times 17{,}520 = 3{,}504{,}000$ unit-hours. With $r = 5$ failures, the point estimate is $3{,}504{,}000/5 = 700{,}800$ h. For a 90% one-sided confidence level, $\alpha = 0.10$ and $\nu = 12$, so $\chi^2 = 18.549$, and:

$$\text{MTBF}_L = \frac{2 \times 3{,}504{,}000}{18.549} \approx 377{,}800\ \text{h}$$

The data support, with 90% confidence, an MTBF of at least about 377,800 h, roughly half of the point estimate.

### Measuring Availability from Plant Data

Availability should be measured against an explicit definition of "down" (see the specification section below). The following script computes MTBF, MTTR, and availability from a list of outage records for one year of observation:

```python
from datetime import datetime

FMT = "%Y-%m-%d %H:%M"
window_hours = 365 * 24

outages = [
    ("2025-02-10 03:15", "2025-02-10 05:45"),
    ("2025-05-22 14:00", "2025-05-22 15:30"),
    ("2025-09-03 21:10", "2025-09-04 01:10"),
]

durations = [
    (datetime.strptime(end, FMT) - datetime.strptime(start, FMT)).total_seconds() / 3600
    for start, end in outages
]

downtime = sum(durations)
uptime = window_hours - downtime
n = len(durations)

mtbf = uptime / n
mttr = downtime / n
availability = uptime / window_hours

print(f"Failures: {n}")
print(f"Total downtime: {downtime:.2f} h")
print(f"MTBF: {mtbf:.2f} h")
print(f"MTTR: {mttr:.2f} h")
print(f"Availability: {availability * 100:.4f}%")
```

**Output**

```text
Failures: 3
Total downtime: 8.00 h
MTBF: 2917.33 h
MTTR: 2.67 h
Availability: 99.9087%
```

Sources of outage data include PLC diagnostic buffers and mode-change events, SCADA or historian alarm records, and the maintenance management system. Because only three failures were recorded, the MTBF estimate carries wide statistical uncertainty, as the confidence-bound method above shows.

### Spares and Fleet Planning

For a fleet of $N$ identical modules, expected demand for replacements over a period $t$ is $N t/\text{MTBF}$. If failures are independent and each failed unit is replaced from stock, demand over a replenishment lead time $L$ is approximately Poisson with mean $m = N L/\text{MTBF}$.

**Example:** 500 modules, MTBF of 400,000 h, replenishment lead time of 12 weeks (2,016 h). The mean demand is $m = 500 \times 2016/400000 = 2.52$.

| Spares on Hand $s$ | $P(\text{demand} \le s)$ |
| --- | --- |
| 3 | 0.753 |
| 4 | 0.888 |
| 5 | 0.957 |
| 6 | 0.985 |

To keep at least a 95% chance of not running out during the lead time, hold five spares. This model ignores batch failures, shipping damage, and the fact that critical modules may justify a higher service level. Spares for single points of failure deserve special attention, since stock-outs convert MTTR from hours into days.

### Availability Versus Functional Safety

Availability and safety are related but distinct goals, and design choices can trade one against the other.

- **Safe failures** that cause a spurious trip degrade availability but are not hazardous. **Dangerous undetected failures** degrade safety.
- In low-demand safety functions (IEC 61508), the average probability of failure on demand for a simple single-channel function is approximated by:

$$\text{PFD}_{avg} \approx \lambda_{DU}\,\frac{T_i}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_i$ is the proof-test interval. This is a simplified form that neglects repair time and diagnostics, and it applies to a single channel in low-demand mode.

- Architectures that improve safety (for example, any channel can trip) typically increase spurious trips and reduce availability. Architectures that improve availability (for example, requiring agreement before tripping) can reduce safety. Majority voting is often selected to balance both.
- A standard control PLC and a safety-rated PLC are assessed against different requirements. Availability numbers do not substitute for a safety integrity level determination.

### Design and Operational Practices to Improve Availability

**Design**

- Perform a single-point-of-failure analysis across power, controllers, networks, I/O, field wiring, and software, and eliminate or justify each.
- Supply redundant controllers and power supplies from independent feeds, with an uninterruptible power supply where required.
- Use redundant network topologies. Ring protocols such as Media Redundancy Protocol (MRP, IEC 62439-2) and Rapid Spanning Tree Protocol (RSTP, IEEE 802.1w) recover in a finite time, while Parallel Redundancy Protocol and High-availability Seamless Redundancy (PRP and HSR, IEC 62439-3) provide zero recovery time by sending frames over two paths. Recovery times depend on topology and implementation, so verify them by test.
- Make sure network recovery time is shorter than the I/O connection watchdog (timeout) so a network reconfiguration does not become a process interruption.
- Select modules that support removal and insertion under power, where the manufacturer documents it.
- Derate components, control cabinet temperature, and protect against dust, vibration, and corrosive atmospheres.
- Add diagnostics and alarming for degraded redundancy, so a lost redundant element is repaired during the exposure window rather than discovered at the next failure.

**Operation and maintenance**

- Keep current backups of programs and configurations and test restores regularly.
- Stock critical spares on site and define service-level agreements for response times.
- Replace wear-out items (batteries, fans, filters) on schedule.
- Test failover periodically in a controlled way to expose latent faults.
- Control changes to logic and firmware through a managed change process, since systematic faults affect both redundant units.
- Train maintenance staff on redundancy-aware procedures, including how to identify the failed unit.

Behavior such as failover timing, synchronization limits, hot-swap support, and diagnostic coverage varies by vendor, model, and firmware version, so confirm each against product documentation and acceptance testing.

### Specifying and Budgeting Availability

A requirement such as "99.99% availability" is ambiguous until the following are defined:

| Item to Define | Example Decision |
| --- | --- |
| What counts as down | Loss of the control function of any loop for more than a stated number of seconds, versus loss of any redundant element (degraded mode) |
| Measurement point | PLC run state, process output availability, or production line uptime |
| Planned maintenance | Included in downtime, or excluded when scheduled in advance |
| Time base | Calendar time (24×7) or scheduled operating hours |
| Cause scope | Hardware only, or hardware plus software, power, network, and human error |
| Measurement window | Rolling 12 months, per calendar year, or per contract period |
| Evidence | Event log source and verification method |

Operational availability in a reliability sense differs from the "availability" factor in Overall Equipment Effectiveness (OEE), which is run time divided by planned production time and includes stops unrelated to failure, such as changeovers. Do not mix the two metrics.

**Illustrative downtime budget** for a 99.99% target (52.56 min per year):

| Subsystem | Allocation (min/yr) |
| --- | --- |
| Power | 10.00 |
| Controllers | 5.00 |
| Network | 8.00 |
| I/O and field devices | 15.00 |
| Software and configuration | 10.00 |
| Maintenance and human error | 4.56 |
| **Total** | **52.56** |

Allocations are verified with RBD, Markov, or simulation models, supported by FMEA (IEC 60812), fault tree analysis (IEC 61025), and Markov techniques (IEC 61165), and then confirmed against measured field data.

### Common Pitfalls

- Reading MTBF as expected service life.
- Comparing vendor MTBF values calculated with different standards, temperatures, or environment classes.
- Ignoring MTTR, logistics, and restart time when calculating availability.
- Assuming redundant units fail independently, and omitting common-cause and coverage effects.
- Redundant CPUs with single points of failure in power, network, I/O, or software.
- Leaving a failed redundant unit unrepaired because the process "keeps running".
- Failing to test failover, so latent faults accumulate unnoticed.
- Counting planned downtime inconsistently between specification and measurement.
- Extrapolating a constant failure rate into the wear-out region.
- Drawing conclusions from very few failure events without confidence bounds.

**Conclusion**

Reliability, availability, and MTBF are linked but distinct. Reliability and its failure rate measure how often a system fails. Maintainability and MTTR measure how quickly it recovers. Availability, approximately $1 - \text{MTTR}/\text{MTBF}$ for repairable items, combines them into the fraction of time the control function is delivered. MTBF is a population statistic valid in the constant-failure-rate region, not a lifespan. Redundancy raises availability, but its benefit is bounded by failover coverage, common-cause failures, latent faults, shared elements, and software that is identical in both units. Effective design therefore eliminates single points of failure in order of their contribution, shortens MTTR through spares and diagnostics, keeps wear-out items on a replacement schedule, and verifies predictions against measured plant data. All numerical values here are illustrative, and real figures depend on the product, firmware, environment, and operating practice.

**Related Topics**

- Redundant PLC Architectures and Hot-Standby Synchronization
- Redundant Industrial Network Topologies (MRP, RSTP, PRP, HSR)
- Reliability Block Diagrams and Fault Tree Analysis
- Markov Modeling and Monte Carlo Simulation of Repairable Systems
- FMEA and FMEDA for Control System Components
- Common-Cause Failure Analysis and the Beta-Factor Model
- Functional Safety, Safety Integrity Levels, and PFD Calculation
- Spare Parts Strategy and Preventive Maintenance Scheduling
- Power Supply Redundancy and Uninterruptible Power Systems
- Diagnostic Coverage and Proof Testing
- Availability Reporting and Maintenance Data Collection
- Software Reliability and Change Management in Control Systems