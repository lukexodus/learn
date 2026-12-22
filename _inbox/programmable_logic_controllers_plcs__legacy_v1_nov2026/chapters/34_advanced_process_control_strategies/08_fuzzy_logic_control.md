## Fuzzy Logic Control


### Overview

Fuzzy logic control (FLC) is a rule-based control strategy that represents process knowledge as linguistic rules ("IF temperature error is large positive AND error rate is small THEN increase the heater output by a medium amount") and evaluates them using fuzzy set theory instead of crisp Boolean logic. A fuzzy controller maps measured inputs to a control output through a nonlinear, interpolating function that is built from the rules rather than from a mathematical process model.

Basic terms used throughout:

- **Crisp value**: an ordinary numerical value, such as a measured temperature of 74.3 °C.
- **Fuzzy set**: a set whose members belong to it to a degree between 0 and 1, described by a membership function $\mu(x)$.
- **Linguistic variable**: a variable whose values are words (for example "Negative Big", "Zero", "Positive Small") each defined by a fuzzy set.
- **Membership function (MF)**: a function $\mu_A(x) \in [0,1]$ giving the degree to which $x$ belongs to fuzzy set $A$.
- **Fuzzification**: conversion of crisp inputs to degrees of membership.
- **Inference**: evaluation of the rule base to produce fuzzy output sets.
- **Defuzzification**: conversion of the aggregated fuzzy output into a crisp control signal.
- **Universe of discourse**: the numeric range over which a variable is defined.
- **PID controller**: a feedback controller combining proportional, integral, and derivative action.
- **Integral windup**: accumulation of the integral term while the output is saturated.
- **Bumpless transfer**: switching modes without a sudden step in controller output.

**Key Points**

- Fuzzy control is a nonlinear controller. It is most useful for processes that are nonlinear, hard to model, or controlled by experienced operators whose knowledge can be written as rules.
- A fuzzy controller does not guarantee better performance than a well-tuned PID. For a linear, well-modeled process, a PID is typically simpler and adequate.
- The standard PLC form is a two-input fuzzy PI or PD-type controller (inputs: error and change of error), with a rule base of 5×5 or 7×7 rules and a weighted-average or centroid defuzzifier.
- In a PLC, the main design issues are scaling of the inputs and outputs, scan time and computational cost, anti-windup, bumpless transfer, handling of failed inputs, and validation across the operating range.
- IEC 61131-7 defines Fuzzy Control Language (FCL) for portable fuzzy controller descriptions. Support varies by vendor.

### Fuzzy Sets and Membership Functions

#### Classical Versus Fuzzy Sets

A classical set gives only two membership values, 0 or 1. A fuzzy set $A$ on a universe $X$ is defined by a membership function:

$$\mu_A : X \to [0, 1]$$

For example, "temperature is HIGH" can be 0 below 60 °C, rise linearly to 1 at 80 °C, and stay at 1 above 80 °C. A reading of 70 °C then has membership 0.5.

#### Common Membership Function Shapes

| Shape | Definition | Typical use |
| --- | --- | --- |
| Triangular | Defined by three points $(a, b, c)$ with peak at $b$ | Most common in PLC controllers, cheap to compute |
| Trapezoidal | Four points $(a, b, c, d)$ with a flat top between $b$ and $c$ | Edge sets (for example "Large Positive" saturating at the limit) |
| Gaussian | $\mu(x) = \exp\left(-\dfrac{(x-c)^2}{2\sigma^2}\right)$ | Smooth surfaces; needs an exponential function |
| Singleton | Value 1 at a single point $x_0$, 0 elsewhere | Output sets in Sugeno-type controllers |
| Sigmoidal / S-shaped | Smooth step | Edge sets in smooth designs |

The triangular function is:

$$\mu(x) = \max\left(0,\; \min\left(\frac{x-a}{b-a},\; \frac{c-x}{c-b}\right)\right)$$

#### Partitioning the Universe

A common design uses 5 or 7 evenly spaced, overlapping triangular sets per variable, with neighboring sets crossing at a membership of 0.5. With this arrangement, the memberships of any input sum to 1 (a "Ruspini partition"), which gives smooth interpolation and simplifies the output calculation.

| Label | Abbreviation | Meaning |
| --- | --- | --- |
| Negative Big | NB | Large negative value |
| Negative Small | NS | Small negative value |
| Zero | ZE | Near zero |
| Positive Small | PS | Small positive value |
| Positive Big | PB | Large positive value |

For 7 sets, add Negative Medium (NM) and Positive Medium (PM).

### Fuzzy Logic Operations

For fuzzy sets $A$ and $B$ with membership degrees $\mu_A$ and $\mu_B$:

| Operation | Common definition (Zadeh) | Alternative |
| --- | --- | --- |
| AND (intersection) | $\min(\mu_A, \mu_B)$ | Product $\mu_A\,\mu_B$ |
| OR (union) | $\max(\mu_A, \mu_B)$ | Probabilistic sum $\mu_A + \mu_B - \mu_A\mu_B$ |
| NOT (complement) | $1 - \mu_A$ |  |

The minimum and maximum operators are most common because they are cheap and robust. The product operator gives smoother output surfaces.

### Fuzzy Controller Architecture

A fuzzy controller consists of four blocks.

```mermaid
flowchart LR
    IN["Crisp inputs: error e, change of error de"] --> SC1["Input scaling Ge, Gde"]
    SC1 --> FZ["Fuzzification"]
    FZ --> INF["Inference engine"]
    RB["Rule base"] --> INF
    DB["Data base: membership functions"] --> FZ
    DB --> INF
    INF --> DF["Defuzzification"]
    DF --> SC2["Output scaling Gu"]
    SC2 --> OUT["Crisp output"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" width="1000" height="300" font-family="sans-serif" font-size="13">
<text x="500" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Fuzzy Controller in a Feedback Loop (svg_diagram)</text>
<line x1="20" y1="130" x2="75" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<text x="22" y="120" fill="currentColor">r (SP)</text>
<circle cx="90" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="150" fill="currentColor">+</text>
<text x="97" y="162" fill="currentColor">-</text>
<line x1="104" y1="130" x2="148" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<text x="118" y="120" fill="currentColor">e</text>
<rect x="150" y="95" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="200" y="125" text-anchor="middle" fill="currentColor">Scaling</text>
<text x="200" y="143" text-anchor="middle" fill="currentColor">Ge, Gde (e, de)</text>
<line x1="250" y1="130" x2="288" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<rect x="290" y="95" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="135" text-anchor="middle" fill="currentColor">Fuzzify</text>
<line x1="390" y1="130" x2="428" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<rect x="430" y="95" width="110" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="485" y="125" text-anchor="middle" fill="currentColor">Rule base +</text>
<text x="485" y="143" text-anchor="middle" fill="currentColor">Inference</text>
<line x1="540" y1="130" x2="578" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<rect x="580" y="95" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="630" y="135" text-anchor="middle" fill="currentColor">Defuzzify</text>
<line x1="680" y1="130" x2="718" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<rect x="720" y="95" width="90" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="765" y="135" text-anchor="middle" fill="currentColor">Gu, limits</text>
<line x1="810" y1="130" x2="858" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<rect x="860" y="95" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="910" y="135" text-anchor="middle" fill="currentColor">Process</text>
<line x1="960" y1="130" x2="985" y2="130" stroke="currentColor" stroke-width="2" />
<circle cx="975" cy="130" r="3" fill="currentColor" />
<path d="M975,133 V250 H90 V147" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrfz)" />
<text x="520" y="243" text-anchor="middle" fill="currentColor">y feedback</text>
</svg>

| Block | Function |
| --- | --- |
| Fuzzification | Converts each crisp input to membership degrees in its sets |
| Rule base | Collection of IF-THEN rules that capture the control strategy |
| Inference engine | Evaluates rule firing strengths and combines rule outputs |
| Defuzzification | Converts the fuzzy result to a single crisp output |

### Fuzzification

Each scaled input is evaluated against all sets of its linguistic variable. For a normalized error $e_n \in [-1, 1]$ with five triangular sets centered at $-1, -0.5, 0, 0.5, 1$, an input of $e_n = 0.3$ gives:

| Set | Membership |
| --- | --- |
| NB | 0 |
| NS | 0 |
| ZE | 0.4 |
| PS | 0.6 |
| PB | 0 |

Only two neighboring sets are active (nonzero) at once, so only a small number of rules fire per scan.

### Rule Base

#### Rule Structure

A rule has an antecedent (condition) and a consequent (action):

```plaintext
IF error is NB AND change_of_error is NB THEN output is NB
IF error is ZE AND change_of_error is ZE THEN output is ZE
IF error is PS AND change_of_error is NS THEN output is ZE
```

#### Typical 5 × 5 Rule Table for a Fuzzy PD-Type Controller

The table below gives the control action (or its change, for incremental form) for combinations of error $e$ (rows) and change of error $\Delta e$ (columns). It follows the usual symmetric "sliding-diagonal" design, where the output depends mainly on $e + \Delta e$.

| $e \backslash \Delta e$ | NB | NS | ZE | PS | PB |
| --- | --- | --- | --- | --- | --- |
| **NB** | NB | NB | NB | NS | ZE |
| **NS** | NB | NB | NS | ZE | PS |
| **ZE** | NB | NS | ZE | PS | PB |
| **PS** | NS | ZE | PS | PB | PB |
| **PB** | ZE | PS | PB | PB | PB |

Design principles behind this table:

1. **Symmetry:** Rule outputs mirror about the zero diagonal, which gives similar behavior for positive and negative errors.
2. **Large error, large action:** If the error is large and not decreasing quickly, apply strong action.
3. **Damping:** If the error is large but already shrinking fast, reduce the action to prevent overshoot.
4. **Near the setpoint:** If both $e$ and $\Delta e$ are near zero, the output stays near zero (or does not change, in incremental form).

The sign convention depends on how the error is defined and whether the process is direct or reverse acting. The table assumes the output increases when the error is positive and large, and when the error is increasing.

#### Rule Base Size

| Sets per input | Rules for two inputs | Rules for three inputs |
| --- | --- | --- |
| 3 | 9 | 27 |
| 5 | 25 | 125 |
| 7 | 49 | 343 |

The rule count grows exponentially with the number of inputs. This is the "curse of dimensionality" and is the main reason fuzzy controllers in PLCs are normally limited to two or three inputs.

### Inference Methods

#### Mamdani Inference

Output sets are fuzzy sets (for example triangles). Each rule's firing strength $w_r$ clips (min) or scales (product) its output set, and the clipped sets are aggregated with the maximum operator. The aggregated set is then defuzzified.

The firing strength of rule $r$ with two antecedents is:

$$w_r = \min\left(\mu_{A_r}(e),\; \mu_{B_r}(\Delta e)\right)$$

#### Takagi-Sugeno (TS or Sugeno) Inference

The consequent of each rule is a crisp function of the inputs. In the zero-order form, it is a constant $c_r$ (a singleton). In the first-order form, it is a linear function:

$$u_r = p_r\,e + q_r\,\Delta e + s_r$$

The crisp output is the weighted average of the rule outputs:

$$u = \frac{\sum_{r} w_r\,u_r}{\sum_{r} w_r}$$

#### Comparison

| Attribute | Mamdani | Sugeno (zero order) | Sugeno (first order) |
| --- | --- | --- | --- |
| Output set | Fuzzy set | Singleton | Linear function |
| Defuzzification | Centroid or similar (costly) | Weighted average (cheap) | Weighted average |
| Computation | Higher | Low | Low to moderate |
| Interpretability | High | High | Moderate |
| Typical PLC use | Offline-designed with a lookup table | Common for online execution | Used for local linear model blending |

Zero-order Sugeno with triangular input sets and singleton outputs is the most common choice for a PLC, because it needs only multiplications, additions, and one division.

### Defuzzification

| Method | Formula | Notes |
| --- | --- | --- |
| Centroid (center of gravity) | $u = \dfrac{\int x\,\mu(x)\,dx}{\int \mu(x)\,dx}$ | Smooth output, expensive; usually evaluated numerically at discrete points |
| Weighted average of singletons (center of sums) | $u = \dfrac{\sum_r w_r\,c_r}{\sum_r w_r}$ | Cheap and smooth; standard for Sugeno and singleton Mamdani |
| Mean of maxima | Average of the points of maximum membership | Fast but gives a discontinuous output |
| Bisector | The value that divides the area in half | Rarely used in PLCs |

If the input partitions satisfy $\sum \mu = 1$ and the rules fire with the product operator, the denominator $\sum w_r$ equals 1 and the division can be skipped. With the minimum operator the denominator is generally not 1, so the division stays.

### Fuzzy Controller Structures

#### Direct Fuzzy PD-Type Controller

Inputs: error $e$ and change of error $\Delta e$. Output: control signal $u$ directly. This is the form that mimics a PD controller. Without integral action, a steady-state offset can remain if the process needs a nonzero steady output.

#### Incremental Fuzzy PI-Type Controller

Inputs: $e$ and $\Delta e$. The fuzzy block produces the change of output $\Delta u$, which is integrated:

$$u(k) = u(k-1) + G_u\,\Delta u_f(k)$$

where $\Delta u_f(k)$ is the defuzzified increment. This structure has integral action built in, so it removes offset. It is the most common structure in practice.

#### Fuzzy PID-Type Controller

A third input (for example the sum or second difference of the error) adds derivative-like behavior. The rule count increases sharply, so common practice is a parallel structure: one fuzzy PI and one fuzzy PD block with outputs summed, or a conventional PID with fuzzy gain scheduling.

#### Fuzzy Gain Scheduling (Fuzzy-Tuned PID)

A conventional PID runs the loop, and a fuzzy supervisor adjusts $K_p$, $T_i$, and $T_d$ (or setpoint weights) based on the error and change of error, or on the operating point. This keeps the proven PID structure, adds adaptivity, and limits the risk, since the PID parameters can be bounded. It is a frequent and practical way to use fuzzy logic in a PLC.

#### Fuzzy Supervisory Control

Fuzzy rules make high-level decisions (for example choosing a mode, a setpoint profile, or a fuzzy weighting between control strategies), while conventional loops perform regulation. This fits batch processes and complex plants with operator-style heuristics.

#### Relationship Between Fuzzy and PID

With 3 or more overlapping sets per input and certain rule choices, the fuzzy controller's input-output map approximates a PI or PD controller in the central region and saturates smoothly at large errors. The fuzzy controller therefore acts as a nonlinear PID with a gain that depends on the size of the error [Inference: this equivalence is approximate and depends on the shapes, overlaps, and rule outputs].

### Scaling and Normalization

Fuzzy controllers are typically designed on a normalized universe, for example $[-1, 1]$. Scaling gains map between engineering units and normalized values:

$$e_n = G_e\,e, \qquad \Delta e_n = G_{\Delta e}\,\Delta e, \qquad \Delta u = G_u\,\Delta u_n$$

| Gain | Role | Effect of increasing |
| --- | --- | --- |
| $G_e$ | Scales the error input | Higher effective proportional gain, steeper response near the setpoint |
| $G_{\Delta e}$ | Scales the change-of-error input | Stronger damping (derivative-like action) |
| $G_u$ | Scales the output | Higher overall gain; faster response, higher oscillation risk |

Selecting the scaling gains is the main tuning task. Typical starting choices:

- $G_e = 1 / e_{max}$, where $e_{max}$ is the largest expected error (for example 10 to 20 % of the PV range).
- $G_{\Delta e} = 1/(\Delta e_{max})$, estimated from the largest expected change of error per sample.
- $G_u$ chosen so that, near the setpoint, the effective gain equals a reasonable PI or PD setting (see the equivalent-gain relations below).

The input values must be clamped to the universe boundaries, otherwise the fuzzification may produce zero memberships for all sets outside the range.

#### Equivalent Gains for a Fuzzy PI Controller

Near the setpoint, the incremental fuzzy PI controller approximates a conventional incremental PI:

$$\Delta u(k) \approx K_c\,\Delta e(k) + \frac{K_c\,T_s}{T_i}\,e(k)$$

For a linear central region of the rule surface, with gain $\kappa_e$ on $e_n$ and $\kappa_{\Delta}$ on $\Delta e_n$ (the local slope of the surface), the fuzzy controller approximates:

$$K_c \approx G_u\,\kappa_{\Delta}\,G_{\Delta e}, \qquad \frac{K_c\,T_s}{T_i} \approx G_u\,\kappa_e\,G_e$$

which allows an initial choice of the three gains from a PI design (for example SIMC or Lambda tuning) and then a refinement by observation [Inference: the slope values $\kappa_e$ and $\kappa_{\Delta}$ depend on the rule table and the shapes of the sets, and the relation is an approximation].

### Worked Example: Fuzzy PI Controller for a Heating Process

**Example**

A fuzzy PI controller regulates the outlet temperature of a heated tank. Assumed (illustrative) design data:

- Error range for normalization: $\pm 10\ ^\circ$C, so $G_e = 0.1$ per °C.
- Change-of-error range: $\pm 2\ ^\circ$C per sample, so $G_{\Delta e} = 0.5$ per °C.
- Output increment range: $\pm 5\ \%$ per sample at full scale, so $G_u = 5$ % per normalized unit.
- Five triangular sets on $[-1, 1]$ for both inputs: NB at $-1$, NS at $-0.5$, ZE at 0, PS at 0.5, PB at 1.
- Output singletons (normalized): NB $= -1$, NS $= -0.5$, ZE $= 0$, PS $= 0.5$, PB $= 1$.
- Rule table as given above, product inference, weighted-average defuzzification.

At some instant, $e = +3\ ^\circ$C and $\Delta e = -0.6\ ^\circ$C per sample.

**Step 1: Scale the inputs.**

$$e_n = 0.1 \times 3 = 0.30, \qquad \Delta e_n = 0.5\times(-0.6) = -0.30$$

**Step 2: Fuzzify.**

For $e_n = 0.30$: ZE $= 0.4$, PS $= 0.6$.

For $\Delta e_n = -0.30$: ZE $= 0.4$, NS $= 0.6$.

**Step 3: Fire the rules** (product operator). Four rules are active. The rule table gives these consequents:

| $e$ set | $\Delta e$ set | Strength $w$ | Output set | Output $c$ |
| --- | --- | --- | --- | --- |
| ZE | ZE | $0.4\times0.4 = 0.16$ | ZE | 0 |
| ZE | NS | $0.4\times0.6 = 0.24$ | NS | $-0.5$ |
| PS | ZE | $0.6\times0.4 = 0.24$ | PS | $+0.5$ |
| PS | NS | $0.6\times0.6 = 0.36$ | ZE | 0 |

**Step 4: Defuzzify.**

$$\Delta u_n = \frac{0.16\times0 + 0.24\times(-0.5) + 0.24\times 0.5 + 0.36\times 0}{0.16+0.24+0.24+0.36} = \frac{0}{1.00} = 0$$

**Step 5: Scale the output.**

$$\Delta u = G_u\,\Delta u_n = 5 \times 0 = 0\ \%$$

**Output**

The temperature is 3 °C below the setpoint (assuming the sign convention in which positive error calls for more heat), but the error is already shrinking at 0.6 °C per sample. The rule base balances the two effects, so the output increment is zero and the heater output is held. This is the damping behavior that prevents overshoot. If the error were not shrinking ($\Delta e = 0$), the active sets would be ZE and PS in $e$ and ZE in $\Delta e$, giving $\Delta u_n = (0.4\times 0 + 0.6\times 0.5)/1.0 = 0.3$ and $\Delta u = +1.5\ \%$ per sample.

### Tuning and Design Procedure

1. **Understand the process and the control objective.** Identify the CV, MV, constraints, disturbances, and typical operating range.
2. **Gather operator or expert knowledge.** Write down how experienced operators respond to large errors, rapid changes, and near-setpoint behavior.
3. **Choose the structure.** For most single loops, use the incremental fuzzy PI with a zero-order Sugeno output, or a fuzzy-tuned PID for conservative applications.
4. **Normalize the variables.** Select the universes and the scaling gains from the expected ranges.
5. **Define the sets and the rule base.** Start from the symmetric 5×5 table. Adjust the density of sets near zero if fine control is needed there.
6. **Simulate or test offline.** Use recorded plant data, a process model, or a software-in-the-loop simulation to check the output surface and the step response.
7. **Tune the scaling gains.** Adjust $G_u$ first for overall speed, then $G_{\Delta e}$ for damping, then $G_e$ for the setpoint response. Change one gain at a time.
8. **Tune the rule consequents if needed.** Shift singleton positions to reshape the surface where the response is poor.
9. **Test on the plant** with setpoint steps in both directions, disturbances, and operating points across the range. Verify saturation and recovery behavior.
10. **Document** the sets, rules, scaling gains, and the tests performed.

#### Interpreting the Response

| Observed behavior | Likely cause | Adjustment |
| --- | --- | --- |
| Sluggish approach to setpoint | $G_u$ or $G_e$ too low | Increase $G_u$ or $G_e$ |
| Overshoot and oscillation | $G_u$ too high or damping too low | Decrease $G_u$; increase $G_{\Delta e}$ |
| Steady-state limit cycle around setpoint | High gain near zero, valve stiction, or coarse output resolution | Reduce the central slope; add a deadband; check the valve |
| Offset (direct fuzzy PD form) | No integral action | Use the incremental PI form or add a fuzzy PI path |
| Asymmetric response up and down | Asymmetric process gain or rule table | Adjust consequents separately for each sign |
| Noisy output | Noise in $\Delta e$ amplified | Filter the PV; reduce $G_{\Delta e}$; compute $\Delta e$ over several samples |

### Output Surface

The input-output map $u = f(e, \Delta e)$ of a two-input fuzzy controller is a surface. It can be inspected offline, plotted, or tabulated. Properties to check:

- **Monotonicity:** The output should increase with $e$ and with $\Delta e$ for a typical reverse-acting process. A non-monotonic region indicates a rule error.
- **Smoothness:** Abrupt changes produce jerky actuator moves.
- **Gain near the origin:** The slope here sets the fine-control behavior, as a conventional PI gain would.
- **Saturation:** The surface should flatten at large error, which provides built-in output limiting but not a replacement for anti-windup.

### Anti-Windup and Bumpless Transfer

An incremental fuzzy PI controller accumulates $\Delta u$ in an integrator, so windup applies in the same way as for a PID.

- **Clamp the integrated output** to the actuator limits. In the incremental form, this limits the stored output automatically ($u(k) = \text{clamp}(u(k-1) + \Delta u)$), and it provides conditional-integration behavior, since the stored $u$ does not exceed the limits.
- **Stop the update when saturated in the direction of the error.** If $u$ is at its upper limit and $\Delta u > 0$, the clamp holds $u$ and no windup occurs. A reverse $\Delta u$ takes effect immediately.
- **Direct-form fuzzy PD outputs** are limited by the output singletons, and an external limiter should still protect the actuator.
- **Bumpless transfer:** In manual, set the stored $u(k-1)$ equal to the manual output (tracking). On the transition to auto, the first increment is added to the current output, so no step occurs. For a direct fuzzy form, use an output offset that tracks the manual value.
- **Initialization:** On the first scan, set the previous error to the current error so that $\Delta e = 0$, which prevents a spurious derivative-like kick.

### PLC Implementation

#### Execution Order and Timing

- Run the controller in a cyclic task with a fixed period. $\Delta e$ depends on the sample time, so a variable scan time distorts the change-of-error input and the fuzzy action.
- Execution order in each scan: read and condition the PV, compute $e$ and $\Delta e$, scale and clamp, fuzzify, infer, defuzzify, scale the increment, integrate and clamp the output, write the output.
- Choose the sample time at roughly one-tenth of the dominant time constant or the dead time, whichever is smaller. The fuzzy computation for a 5×5 table with two active sets per input is very small (four rule evaluations), and it fits within a few tens of microseconds on most modern PLCs [Inference: actual execution time depends on the controller hardware and on floating-point support].
- For larger rule bases, a precomputed lookup table with interpolation is faster than evaluating the rules online.

#### Structured Text: Fuzzy PI Controller (5 × 5, Sugeno Zero-Order)

The following IEC 61131-3 function block implements an incremental fuzzy PI controller with five triangular sets per input on a normalized universe $[-1, 1]$, a 5×5 rule table of singleton outputs, product inference, weighted-average defuzzification, output clamping, tracking for bumpless transfer, and input quality handling. Adjust data types and instruction names (such as `LIMIT`) to your platform.

```iecst
FUNCTION_BLOCK FB_FuzzyPI
VAR_INPUT
    PV             : REAL;              // Process variable (engineering units)
    SP             : REAL;              // Setpoint (engineering units)
    Ge             : REAL := 0.1;       // Error scaling [1/PV unit]
    Gde            : REAL := 0.5;       // Change-of-error scaling [1/(PV unit per sample)]
    Gu             : REAL := 5.0;       // Output increment scaling [% per normalized unit]
    ReverseActing  : BOOL := TRUE;      // TRUE: output rises when PV falls below SP
    OutMin         : REAL := 0.0;
    OutMax         : REAL := 100.0;
    TrackEnable    : BOOL := FALSE;     // TRUE: output follows TrackValue (manual)
    TrackValue     : REAL := 0.0;
    PV_Valid       : BOOL := TRUE;
    Ts             : REAL := 1.0;       // Execution period [s]; must equal the real call period
END_VAR
VAR_OUTPUT
    Out            : REAL;              // Controller output [%]
    DuNorm         : REAL;              // Normalized output increment
    AtLimit        : BOOL;
END_VAR
VAR
    // Rule table: row index = error set (NB..PB), column = change-of-error set (NB..PB)
    // Values are the normalized singleton outputs
    RuleOut        : ARRAY[0..4, 0..4] OF REAL :=
        [-1.0, -1.0, -1.0, -0.5,  0.0,
         -1.0, -1.0, -0.5,  0.0,  0.5,
         -1.0, -0.5,  0.0,  0.5,  1.0,
         -0.5,  0.0,  0.5,  1.0,  1.0,
          0.0,  0.5,  1.0,  1.0,  1.0];
    Err, ErrPrev   : REAL;
    En, DEn        : REAL;
    MuE            : ARRAY[0..4] OF REAL;
    MuD            : ARRAY[0..4] OF REAL;
    I, J           : INT;
    W, SumW, SumWC : REAL;
    Pos            : REAL;
    Idx            : INT;
    Frac           : REAL;
    DuPct          : REAL;
    FirstCall      : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

// Error with control direction
IF ReverseActing THEN
    Err := SP - PV;
ELSE
    Err := PV - SP;
END_IF;

IF FirstCall THEN
    ErrPrev   := Err;
    Out       := LIMIT(OutMin, TrackValue, OutMax);
    FirstCall := FALSE;
END_IF;

// Bumpless tracking or frozen output on a bad PV
IF TrackEnable THEN
    Out     := LIMIT(OutMin, TrackValue, OutMax);
    ErrPrev := Err;
    DuNorm  := 0.0;
    AtLimit := FALSE;
    RETURN;
END_IF;

IF NOT PV_Valid THEN
    DuNorm  := 0.0;               // hold the last output; define the fail-safe per the control narrative
    AtLimit := FALSE;
    RETURN;
END_IF;

// Normalize and clamp the inputs to the universe [-1, 1]
En  := LIMIT(-1.0, Ge * Err, 1.0);
DEn := LIMIT(-1.0, Gde * (Err - ErrPrev), 1.0);
ErrPrev := Err;

// Fuzzification: five triangular sets centered at -1, -0.5, 0, 0.5, 1
// Only two adjacent sets are nonzero; the memberships sum to 1 (Ruspini partition)
FOR I := 0 TO 4 DO
    MuE[I] := 0.0;
    MuD[I] := 0.0;
END_FOR;

Pos  := (En + 1.0) * 2.0;                 // 0..4
Idx  := LIMIT(0, REAL_TO_INT(FLOOR(Pos)), 3);
Frac := Pos - INT_TO_REAL(Idx);
MuE[Idx]     := 1.0 - Frac;
MuE[Idx + 1] := Frac;

Pos  := (DEn + 1.0) * 2.0;
Idx  := LIMIT(0, REAL_TO_INT(FLOOR(Pos)), 3);
Frac := Pos - INT_TO_REAL(Idx);
MuD[Idx]     := 1.0 - Frac;
MuD[Idx + 1] := Frac;

// Inference (product) and weighted-average defuzzification
SumW  := 0.0;
SumWC := 0.0;
FOR I := 0 TO 4 DO
    IF MuE[I] > 0.0 THEN
        FOR J := 0 TO 4 DO
            IF MuD[J] > 0.0 THEN
                W     := MuE[I] * MuD[J];
                SumW  := SumW  + W;
                SumWC := SumWC + W * RuleOut[I, J];
            END_IF;
        END_FOR;
    END_IF;
END_FOR;

IF SumW > 1.0E-9 THEN
    DuNorm := SumWC / SumW;
ELSE
    DuNorm := 0.0;
END_IF;

// Scale the increment, integrate, and clamp (the clamp also prevents windup)
DuPct   := Gu * DuNorm;
Out     := LIMIT(OutMin, Out + DuPct, OutMax);
AtLimit := (Out <= OutMin) OR (Out >= OutMax);
END_FUNCTION_BLOCK
```

Notes on the block:

- The memberships are computed directly from the input position on the normalized axis, which exploits the evenly spaced Ruspini partition. This avoids a loop over all sets, and it guarantees that the two active memberships sum to 1.
- The `FOR` loops check for nonzero memberships, so only four rule evaluations execute. `SumW` is 1 within rounding error for this partition with product inference, and the division is kept as a safeguard.
- The rule table array initialization syntax differs between platforms. Some platforms require a flat array or element-by-element initialization. Adapt it as needed.
- When the PV is invalid, the block holds the last output. The correct fail-safe behavior (hold, safe value, or manual) depends on the hazard analysis.
- The increment is applied once per scan, so the effective gain depends on $T_s$. The scaling gains $G_{\Delta e}$ and $G_u$ were chosen for a specific sample time, and changing $T_s$ requires retuning.

#### Structured Text: Program Using the Fuzzy PI Block

```iecst
PROGRAM PRG_FuzzyTempControl             // Called from a 1 s cyclic task
VAR
    TT_PV          : REAL;               // Tank outlet temperature [degC]
    TT_OK          : BOOL := TRUE;
    Temp_SP        : REAL := 75.0;
    CmdAuto        : BOOL;               // TRUE: Auto, FALSE: Manual
    Heater_Manual  : REAL := 30.0;       // Manual output [%]
    Heater_Cmd     : REAL;               // Heater command [%]

    FLC            : FB_FuzzyPI;
    ModeAuto       : BOOL;
END_VAR

ModeAuto := CmdAuto AND TT_OK;

FLC(
    PV            := TT_PV,
    SP            := Temp_SP,
    Ge            := 0.1,                // +/-10 degC full scale
    Gde           := 0.5,                // +/-2 degC per sample full scale
    Gu            := 5.0,                // +/-5 % per sample full scale
    ReverseActing := TRUE,
    OutMin        := 0.0,
    OutMax        := 100.0,
    TrackEnable   := NOT ModeAuto,
    TrackValue    := Heater_Manual,
    PV_Valid      := TT_OK,
    Ts            := 1.0);

Heater_Cmd := FLC.Out;
END_PROGRAM
```

Design notes on this program:

- On a bad PV, `ModeAuto` becomes FALSE, so the block tracks the manual output and the heater follows the manual value. The correct state on instrument failure must follow the process hazard analysis.
- Place the program in a fixed-period cyclic task. A variable scan time changes the $\Delta e$ values and the integration rate.
- Independent high-temperature protection must be implemented outside this control function, for example with a temperature switch and a safety function.

#### Structured Text: Fuzzy-Tuned PID (Supervisory Gain Adjustment)

A lower-risk way to apply fuzzy logic is to let a fuzzy block adjust the gain of an existing PID within bounds. The following block computes a gain multiplier from the error magnitude and the error trend.

```iecst
FUNCTION_BLOCK FB_FuzzyGainSchedule
VAR_INPUT
    Err        : REAL;                 // Control error (engineering units)
    DErr       : REAL;                 // Change of error per sample
    ErrScale   : REAL := 10.0;         // |Err| mapped to 1.0
    DErrScale  : REAL := 2.0;          // |DErr| mapped to 1.0
    MultMin    : REAL := 0.6;          // Lower bound for the gain multiplier
    MultMax    : REAL := 1.6;          // Upper bound for the gain multiplier
END_VAR
VAR_OUTPUT
    Mult       : REAL;                 // Multiplier applied to the base Kp
END_VAR
VAR
    A, D       : REAL;                 // Normalized magnitudes, 0..1
    MuAS, MuAL : REAL;                 // |Err| Small, Large
    MuDS, MuDL : REAL;                 // |DErr| Small, Large
    W1, W2, W3, W4, SumW : REAL;
    Sign       : REAL;
END_VAR

A := LIMIT(0.0, ABS(Err)  / ErrScale,  1.0);
D := LIMIT(0.0, ABS(DErr) / DErrScale, 1.0);

MuAS := 1.0 - A;   MuAL := A;
MuDS := 1.0 - D;   MuDL := D;

// Rule outputs (normalized multiplier position 0..1, mapped to MultMin..MultMax)
// IF |e| Large AND error is not shrinking THEN gain High  (1.0)
// IF |e| Large AND error is shrinking fast THEN gain Medium (0.5)
// IF |e| Small AND |de| Small THEN gain Medium-Low (0.3)
// IF |e| Small AND |de| Large THEN gain Low (0.0)
Sign := Err * DErr;                    // positive: error growing; negative: shrinking

W1 := MuAL * MuDS;     // large error, little movement
W2 := MuAL * MuDL;     // large error, fast movement
W3 := MuAS * MuDS;     // small error, little movement
W4 := MuAS * MuDL;     // small error, fast movement
SumW := W1 + W2 + W3 + W4;

IF SumW > 1.0E-9 THEN
    // For the large error / fast movement case, the output depends on the trend
    IF Sign < 0.0 THEN
        Mult := (W1 * 1.0 + W2 * 0.5 + W3 * 0.3 + W4 * 0.0) / SumW;
    ELSE
        Mult := (W1 * 1.0 + W2 * 1.0 + W3 * 0.3 + W4 * 0.0) / SumW;
    END_IF;
ELSE
    Mult := 0.5;
END_IF;

Mult := MultMin + Mult * (MultMax - MultMin);
Mult := LIMIT(MultMin, Mult, MultMax);
END_FUNCTION_BLOCK
```

The multiplier scales the PID's proportional gain (and optionally the integral gain) in a bounded range. If the supervisory logic fails, the PID still works with the base gain. Changing the gain online requires care: apply the multiplier in a way that avoids steps in the output (for example by using the PID's incremental or setpoint-weighted form, or by changing the gain only when the error is small or the output is tracking).

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **IEC 61131-7 (Fuzzy Control Language):** The standard defines a text language (FCL) with `FUZZIFY`, `DEFUZZIFY`, and `RULEBLOCK` sections. Some PLC development environments and add-on libraries can import or generate FCL. Support depends on the vendor, so check the current documentation. Open-source libraries such as jFuzzyLogic read FCL files for offline design.
- **Siemens (S7-1200/1500, TIA Portal):** There is no standard built-in fuzzy controller in the core instruction set for the S7-1200/1500. Implement the block in SCL as above, or use a library or add-on if available. Older S7-300/400 environments had optional Fuzzy Control packages. Check availability for your platform.
- **Rockwell Automation (Studio 5000 Logix):** The standard instruction set has no dedicated fuzzy instruction. Implement the algorithm in Structured Text, or use an add-on instruction. Verify current offerings.
- **CODESYS-based controllers:** Implement the function blocks above in a cyclic task. Some CODESYS-based systems and add-on packages include fuzzy libraries. Verify availability.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Some provide a fuzzy function block or a lookup-table instruction. If not, a precomputed two-dimensional lookup table with interpolation is a good alternative, and the table can be generated offline from a fuzzy design tool.

#### Lookup-Table Implementation

For platforms with limited computation, or for large rule bases, precompute the output surface:

1. Sample the fuzzy controller over a grid of $(e_n, \Delta e_n)$ values (for example 21 × 21 points).
2. Store the surface values in a two-dimensional array.
3. At run time, use bilinear interpolation between the four nearest grid points.

This approach trades memory for computation and makes the execution time constant. It is, however, harder to modify online, since a rule change requires regenerating the table.

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Captures operator experience without a precise mathematical model | No general stability guarantees comparable to linear control theory |
| Handles nonlinearity and varying gain through the rule surface | Design and tuning are heuristic, with many parameters (sets, rules, scaling gains) |
| Smooth interpolation between rules | Rule count grows exponentially with the number of inputs |
| Can mix qualitative and quantitative information | Performance depends on the quality of the rule base and the expert knowledge |
| Robust in some cases to moderate parameter changes [Inference: robustness is not guaranteed and must be tested] | Harder to explain and certify than a PID, particularly for safety applications |
| Easy to add supervisory logic | May deliver little improvement over a well-tuned PID for linear, well-modeled processes |

### When Fuzzy Control Is Appropriate

Good candidates:

- Processes with strong nonlinearity, variable gain or dead time, where a single PID setting is a compromise.
- Processes where human operators perform well manually, and their strategy is known and describable.
- Systems with multiple operating regimes where qualitative rules (for example in batch phases or startup) are natural.
- Control problems with soft constraints and tradeoffs that are hard to express as equations.

Poor candidates:

- Fast, simple, linear loops (flow, pressure) where a PI controller is adequate.
- Safety-critical functions that require provable behavior and certification.
- Large multivariable problems with constraints, where MPC provides a more systematic framework.

### Typical Applications

| Application | Fuzzy inputs | Output | Reason for fuzzy control |
| --- | --- | --- | --- |
| Furnace or kiln temperature | Error, change of error | Fuel valve increment | Nonlinear heat transfer, long and variable lags |
| pH neutralization | pH error, change of error | Reagent flow | Highly nonlinear titration curve |
| Wastewater aeration | Dissolved oxygen error, ammonia level | Blower speed or air valve | Variable load, nonlinear biology |
| HVAC | Temperature error, rate of change, occupancy | Valve, damper, or fan speed | Comfort-based, qualitative rules |
| Crane and hoist control | Position error, swing angle | Motor speed | Nonlinear dynamics, operator-style rules |
| Cement and lime kilns | Temperatures, oxygen, torque | Fuel feed, speed | Operator expertise is central |
| Batch cooking or fermentation | Temperature, time, state indicators | Heating, cooling | Phase-dependent strategies |
| Water level in a tank with variable demand | Level error, inflow trend | Pump speed | Smooth control, with limited surges |

### Validation and Commissioning

1. **Verify the instrumentation.** Check the sensor range, filtering, and resolution. Noisy or quantized signals strongly affect $\Delta e$.
2. **Check the scaling.** Confirm that the normalized inputs span the expected range and that clamping works.
3. **Inspect the rule table.** Verify the symmetry, the sign convention, and the monotonicity of the surface, using offline plots or tabulated outputs.
4. **Simulate** with a process model or recorded data. Include setpoint steps, load disturbances, and instrument noise.
5. **Commission in manual with the block tracking.** Confirm that the output follows the manual value and that the transfer to auto is bumpless.
6. **Start with a conservative $G_u$** (for example 30 to 50 % of the target). Increase gradually while observing the response. [Inference: the starting fraction depends on process risk.]
7. **Test across the operating range.** Include both increasing and decreasing setpoints, low and high loads, and actuator saturation.
8. **Test the fallbacks.** Check a switch to manual, a failed input, and a return to a plain PID if one is provided as a backup.
9. **Document** the set definitions, rule table, scaling gains, tests, and the process conditions under which the controller was validated.

### Alarms, Interlocks, and Failure Handling

- **Deviation alarms:** Alarm on $|SP - PV|$ exceeding a limit for a set time, separately from the fuzzy block.
- **Signal quality checks:** Range, rate-of-change, and fault checks on the PV. Define the fallback (hold, manual, or backup PID).
- **Output limits and rate limits:** Enforce them outside the fuzzy block as well, so that a faulty rule table or a parameter error cannot drive the actuator beyond safe limits.
- **Parameter protection:** Restrict write access to scaling gains, sets, and rule tables. Log changes. An unintended change in a singleton value can change the control behavior substantially.
- **Saturation alarms:** An output at its limit for an extended time indicates that the loop cannot meet its setpoint.
- **Backup controller:** A conventional PID on standby, with tracking, provides a proven fallback.
- **Independent protection:** Hazardous temperatures, pressures, or levels require independent protection layers, such as a safety instrumented system designed to IEC 61511 and mechanical relief devices where required. A fuzzy controller is basic process control and must not be used for hazard protection.
- **HMI display:** Show the inputs, the normalized values, the active rules or the surface position, the output, and the mode, so operators can understand the controller's behavior.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output stuck at a constant value | Inputs clamped at the universe boundary, or all rules map to ZE | Check the scaling; verify the rule table and the input range |
| Persistent oscillation near setpoint | Central gain too high, valve stiction, or sensor noise | Reduce $G_u$ or the central slope; add deadband; filter the PV |
| Jump at transfer to auto | Output not initialized from the manual value | Track the manual output; initialize the previous output and error |
| Asymmetric or wrong-direction response | Sign convention or control direction error | Check `ReverseActing` and the rule table signs |
| Controller behaves differently after a scan time change | $\Delta e$ and increment depend on $T_s$ | Use a fixed cyclic task; retune after any $T_s$ change |
| No response to small errors | Dead zone from coarse sets, or output resolution | Add finer sets near zero; increase the central slope |
| Rapid output chatter | Noisy $\Delta e$ | Filter the PV; compute $\Delta e$ over several samples |
| Windup-like slow recovery | Output not clamped, or the downstream limiter is separate | Clamp the stored output; track the applied output |
| Good performance at one operating point only | Process gain varies with the operating point | Use fuzzy gain scheduling or adjust the scaling by the operating point |
| Division by zero or erratic output | Memberships all zero because inputs were not clamped | Clamp the inputs; check for a zero denominator |

### Common Pitfalls

1. Applying fuzzy control to a simple linear loop where a PI controller would perform as well.
2. Using too many inputs or sets, giving an unmanageable rule base that is hard to validate.
3. Choosing scaling gains arbitrarily instead of from expected ranges and a PI-equivalent design.
4. Failing to clamp the inputs to the universe, producing zero memberships.
5. Omitting integral action (direct fuzzy PD form) on a process that needs a nonzero steady-state output.
6. Running the controller in a task with a variable period while $\Delta e$ and the increment assume a fixed $T_s$.
7. Ignoring noise on the PV, which is amplified in the change-of-error input.
8. Not tracking the manual output, so the transfer to auto produces a jump.
9. Changing the rule base or scaling gains online without a controlled procedure.
10. Treating the absence of a stability proof as acceptable for a safety-relevant loop.
11. Using the fuzzy controller as a safety function instead of providing independent protection.
12. Not retaining a tested fallback controller.

**Conclusion**

Fuzzy logic control turns linguistic rules into a nonlinear controller by combining fuzzification, rule-based inference, and defuzzification. In PLC applications, the practical forms are the incremental fuzzy PI controller with zero-order Sugeno outputs, the fuzzy-tuned PID, and fuzzy supervisory logic. Good results depend on well-chosen scaling gains, a symmetric and monotonic rule surface, anti-windup through output clamping, bumpless tracking, a fixed task period, and a fallback controller. Fuzzy control has no general stability guarantee, so it is best used where nonlinearity or operator expertise justifies it, and where independent protection layers exist. Behavior varies with the process, instrumentation, and controller platform, so verify the design in simulation or in a controlled commissioning environment before applying it to a live process.

**Related Topics**

- PID tuning methods (SIMC, Lambda, Ziegler-Nichols, relay autotuning)
- Gain scheduling and adaptive control
- Neural network and neuro-fuzzy control (ANFIS)
- Model predictive control
- Multivariable and decoupling control
- IEC 61131-7 Fuzzy Control Language (FCL)
- Anti-windup methods and bumpless transfer
- Signal filtering and noise handling for derivative-type inputs
- Lookup tables and interpolation in PLCs
- Process safety and safety instrumented functions (IEC 61511)