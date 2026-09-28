## Accumulator Sizing Calculations

### Overview

Accumulator sizing calculations determine the physical accumulator volume (shell/gas volume) required to deliver a specified usable fluid volume across a defined pressure range, for a given application (flow assistance, pressure maintenance, shock absorption, or emergency backup). The calculations center on the polytropic gas law relationship for gas charged accumulators, since these represent the dominant accumulator type in modern industrial and mobile hydraulics.

### Fundamental Gas Law Relationship

#### The Polytropic Process Equation

Gas charged accumulator sizing is based on the general polytropic gas law:

$$P_1V_1^n = P_2V_2^n = P_3V_3^n$$

Where:

- $P_1$, $V_1$: gas pre-charge pressure and volume (accumulator fully discharged of hydraulic fluid, gas occupies full accumulator volume)
- $P_2$, $V_2$: gas state at minimum system operating pressure (maximum fluid volume delivered)
- $P_3$, $V_3$: gas state at maximum system operating pressure (minimum fluid volume delivered, accumulator "full")
- $n$: polytropic exponent, approximately 1.4 for rapid (adiabatic) processes, approaching 1.0 for slow (isothermal) processes

**Key Points**

- All pressures in gas law calculations must be absolute pressure (gauge pressure plus atmospheric pressure), not gauge pressure, since the gas law relationship is based on absolute thermodynamic quantities.
- The choice of polytropic exponent $n$ significantly affects sizing results and must match the actual application's discharge speed: fast discharge (shock absorption, rapid demand spikes) uses $n≈1.4$; slow discharge (pressure maintenance over minutes) uses $n≈1.0$; intermediate discharge speeds may use an intermediate exponent value based on manufacturer guidance or empirical testing.

### Step 1: Determine Required Usable Fluid Volume

**Key Points**

- Usable fluid volume ($\Delta V$) is the volume of hydraulic fluid the accumulator must deliver between the system's maximum and minimum acceptable operating pressures for the intended function (e.g., the flow needed for a fast cylinder advance, or the leakage compensation volume needed over a defined dwell period).
- This value comes directly from the application requirement: for flow assistance, it is derived from the peak flow deficit multiplied by the duration of peak demand; for pressure maintenance, it is derived from estimated system leakage rate multiplied by the required hold time.

$$\Delta V = V_2 - V_3$$

### Step 2: Establish Pressure Parameters

**Key Points**

- $P_2$ (minimum system operating pressure, absolute): the lowest pressure at which the circuit can still function correctly; below this, performance is compromised.
- $P_3$ (maximum system operating pressure, absolute): typically the pump's normal working pressure or relief valve setting, representing the accumulator's "full charge" state.
- $P_1$ (gas pre-charge pressure, absolute): conventionally set to approximately 90% of $P_2$ to prevent the bladder/piston/diaphragm from bottoming out at minimum system pressure while maximizing usable volume; some manufacturers recommend different percentages (commonly cited range 90-95%) depending on accumulator type and application. [Unverified] — the exact recommended pre-charge ratio varies by manufacturer and accumulator type, and manufacturer-specific guidance should be followed for final sizing.

### Step 3: Solve for Required Accumulator Gas Volume

Using the polytropic relationship between states 1, 2, and 3:

$$V_1 = V_2\left(\frac{P_2}{P_1}\right)^{1/n}$$



$$V_1 = V_3\left(\frac{P_3}{P_1}\right)^{1/n}$$

Combining with the usable volume requirement ($\Delta V = V_2 - V_3$), the required total accumulator gas volume $V_1$ can be solved algebraically or iteratively, since $V_2$ and $V_3$ are both expressed in terms of $V_1$, $P_1$, and the respective system pressures.

**Example**

Given: required usable volume $\Delta V=4\text{ L}$, minimum system pressure $P_2=100\text{ bar (abs)}$, maximum system pressure $P_3=150\text{ bar (abs)}$, pre-charge $P_1=90\text{ bar (abs)}$, adiabatic process ($n=1.4$) for a fast-discharge shock-absorption application.

1. Express $V_2$ and $V_3$ in terms of $V_1$:



   $$V_2 = V_1\left(\frac{P_1}{P_2}\right)^{1/n} = V_1\left(\frac{90}{100}\right)^{1/1.4} = 0.9285\,V_1$$



   $$V_3 = V_1\left(\frac{P_1}{P_3}\right)^{1/n} = V_1\left(\frac{90}{150}\right)^{1/1.4} = 0.6739\,V_1$$
2. Apply the usable volume equation:



   $$\Delta V = V_2 - V_3 = V_1(0.9285-0.6739) = 0.2546\,V_1$$
3. Solve for $V_1$:



   $$V_1 = \frac{4\text{ L}}{0.2546} \approx 15.7\text{ L}$$

A nominal accumulator size of approximately 16-20 L (rounding up to a standard commercially available size) would typically be selected to provide margin above the calculated minimum.

```mermaid
flowchart TD
    Start[Define Application Requirement] --> Step1[Step 1: Determine required usable volume delta-V]
    Step1 --> Step2[Step 2: Establish P1 pre-charge, P2 min, P3 max pressures]
    Step2 --> Step3[Step 3: Solve polytropic equations for V1]
    Step3 --> Step4[Step 4: Round up to standard commercial size, add margin]
    Step4 --> Verify[Verify against manufacturer sizing charts/software]
```

### Step 4: Apply Sizing Margin and Select Standard Size

**Key Points**

- Calculated minimum accumulator volume should be rounded up to the next standard commercially available size, since custom-sized accumulators are costly and rarely necessary given the wide range of standard sizes offered by manufacturers.
- An additional sizing margin (commonly an added percentage above the calculated minimum) is often applied to account for real-world deviations from ideal gas behavior, manufacturing tolerances, and to extend service intervals between pre-charge top-ups. [Inference] Specific margin percentages are a matter of engineering judgment and manufacturer recommendation rather than a universally fixed value.
- Many accumulator manufacturers provide sizing software or nomographs that incorporate real-gas correction factors beyond the ideal gas law approximation, and these tools are recommended for final production sizing rather than relying solely on the ideal polytropic equation for critical applications.

### Sizing Considerations by Application Type

#### Flow Assistance (Peak Demand Shaving)

**Key Points**

- Sizing is driven by the flow deficit (peak demand flow minus available pump flow) multiplied by the duration of the peak demand event, plus consideration of the required recharge time between cycles to ensure the accumulator is adequately replenished before the next peak demand event.
- Adiabatic exponent ($n≈1.4$) is typically appropriate given the relatively rapid discharge characteristic of peak-demand flow assistance events.

#### Pressure Maintenance (Dwell/Leakage Compensation)

**Key Points**

- Sizing is driven by estimated system leakage rate (from cylinder seals, valve spool clearances, etc.) multiplied by the required hold/dwell duration, plus margin for leakage rate uncertainty and seal wear over the component's service life.
- Isothermal exponent ($n≈1.0$) is generally more appropriate given the slow, gradual discharge characteristic of long-duration pressure maintenance, since heat has time to exchange with the surrounding environment during slow gas expansion.

#### Shock/Pulsation Absorption

**Key Points**

- Sizing is driven by the expected transient volume/pressure spike magnitude and frequency, often determined empirically or through manufacturer-specific shock/pulsation sizing guidance rather than a straightforward flow-times-duration calculation.
- Adiabatic exponent ($n≈1.4$) is appropriate given the very rapid nature of shock and pulsation events.

### Common Sizing Pitfalls

**Key Points**

- Using gauge pressure instead of absolute pressure in the gas law calculations introduces significant sizing errors, since the gas law relationship is fundamentally based on absolute pressure and volume relationships.
- Selecting an inappropriate polytropic exponent for the application's actual discharge speed (e.g., using isothermal $n=1.0$ for a fast shock-absorption event) results in an undersized accumulator that cannot deliver the calculated usable volume under actual operating conditions.
- Neglecting to verify that the selected pre-charge pressure keeps the separating element from bottoming out at minimum system pressure, particularly if $P_1$ is set too close to $P_2$ without adequate margin.
- Relying solely on the ideal gas law for critical or high-value applications without cross-checking against manufacturer sizing software, which typically incorporates real-gas correction factors not captured by the ideal gas law approximation.

### Conclusion

Accumulator sizing calculations rest on the polytropic gas law relationship between pre-charge, minimum operating, and maximum operating pressure-volume states, combined with an application-specific determination of required usable fluid volume. Correct selection of the polytropic exponent (matching actual discharge speed), consistent use of absolute pressure, and appropriate sizing margin are essential to ensuring the selected accumulator delivers its intended function reliably across the application's full operating range.

**Related Topics**

- Gas charged accumulators: bladder, piston, diaphragm
- Accumulator assisted circuits
- Gas pre-charging procedures and nitrogen charging equipment
- Weight loaded and spring loaded accumulators
- Pressure vessel safety codes and accumulator certification requirements
- Real-gas correction factors in accumulator sizing software