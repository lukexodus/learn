## Drive Braking and Regeneration


A variable frequency drive (VFD) controls motor speed and torque by synthesizing variable-frequency, variable-voltage AC from a fixed DC bus. Accelerating a load puts energy into it. Decelerating, stopping, or restraining an overhauling load (a lowering hoist, a downhill conveyor, an unwinder under tension) takes that energy back out, and the drive must decide where it goes. Drive braking and regeneration cover the techniques for removing that energy and the engineering needed to apply them safely and predictably. Parameter names, thresholds, and behavior vary by manufacturer, model, and firmware, so verify details against the drive documentation.

### Energy Fundamentals

#### Motoring and Generating Modes

An induction motor's synchronous speed and slip are:

$$n_s = \frac{120 f}{p}, \qquad s = \frac{n_s - n_r}{n_s}$$

where $f$ is the stator frequency (Hz), $p$ is the number of poles, and $n_r$ is the rotor speed. When $n_r < n_s$, slip is positive and the machine motors. When the rotor turns faster than the synchronous speed of the applied frequency ($n_r > n_s$, so $s < 0$), the machine generates and returns electrical power to the drive. A VFD creates this condition in two ways:

- **Ramping frequency down faster than the load slows.** The rotor momentarily exceeds synchronous speed.
- **Holding a speed while an external force drives the shaft.** An overhauling load such as gravity or web tension does this.

#### Four-Quadrant Operation

A drive's operating point is described by speed $\omega$ and torque $T$. Mechanical power at the shaft is:

$$P = T \cdot \omega$$

Positive power means motoring, and negative power means generating (braking).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="640" height="470" role="img" aria-label="Four-Quadrant Drive Operation (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Four-Quadrant Drive Operation (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<rect x="40" y="50" width="280" height="190" fill-opacity="0.10" />
<rect x="320" y="240" width="280" height="190" fill-opacity="0.10" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<line x1="40" y1="240" x2="602" y2="240" marker-end="url(#ah1)" />
<line x1="320" y1="430" x2="320" y2="44" marker-end="url(#ah1)" />
<rect x="40" y="50" width="560" height="380" stroke-opacity="0.35" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="320" y="26" font-size="16" font-weight="bold">Four-Quadrant Drive Operation (svg_diagram)</text>
<text x="460" y="106" font-weight="bold">Q1: Forward Motoring</text>
<text x="460" y="128">T &gt; 0, ω &gt; 0, P &gt; 0</text>
<text x="460" y="150">Energy: DC bus → motor → load</text>
<text x="180" y="106" font-weight="bold">Q2: Reverse Braking</text>
<text x="180" y="128">T &gt; 0, ω &lt; 0, P &lt; 0</text>
<text x="180" y="150">Energy: load → motor → DC bus</text>
<text x="180" y="326" font-weight="bold">Q3: Reverse Motoring</text>
<text x="180" y="348">T &lt; 0, ω &lt; 0, P &gt; 0</text>
<text x="180" y="370">Energy: DC bus → motor → load</text>
<text x="460" y="326" font-weight="bold">Q4: Forward Braking</text>
<text x="460" y="348">T &lt; 0, ω &gt; 0, P &lt; 0</text>
<text x="460" y="370">Energy: load → motor → DC bus</text>
<text x="320" y="462" font-size="12">Shaded quadrants are generating (P = T·ω &lt; 0): braking energy must be absorbed or returned</text>
</g>
<g fill="currentColor" stroke="none" font-size="12">
<text x="596" y="258" text-anchor="end">Speed ω (+)</text>
<text x="44" y="258" text-anchor="start">ω (−)</text>
<text x="332" y="62" text-anchor="start">Torque T (+)</text>
<text x="332" y="424" text-anchor="start">Torque T (−)</text>
</g>
</svg>

**Key Points**

- A drive that only accelerates and coasts to a stop operates in Q1 (or Q3) only.
- Any controlled deceleration, fast reversal, or overhauling-load control requires Q2 or Q4 operation.
- Standard drives with a diode rectifier front end can enter Q2/Q4 electrically, but the DC bus has no path to send the energy anywhere except into its own capacitors, unless additional hardware is fitted.

#### Sources of Braking Energy

**Rotational kinetic energy** is stored in the motor and load inertia:

$$E_k = \frac{1}{2} J \omega^2, \qquad \omega = \frac{2\pi n}{60}$$

where $J$ is the total inertia referred to the motor shaft (kg·m²), $\omega$ is the angular speed (rad/s), and $n$ is the speed in rpm.

**Gravitational potential energy** is released when a load is lowered:

$$E_p = m g h, \qquad P = m g v$$

A lowering hoist generates continuously for the whole descent, not only during deceleration.

**Process energy** comes from web tension on unwinders, flywheel-driven presses, and downhill conveyors. For a tensioned web the power is approximately $P = F \cdot v$ (tension times line speed).

**Motion equation.** The drive must satisfy:

$$T_e - T_L = J \frac{d\omega}{dt}$$

For a constant-deceleration ramp from $\omega_0$ over time $t_d$, the required braking torque (with friction torque $T_f$ assisting) is:

$$T_{brake} = J\frac{\omega_0}{t_d} - T_f$$

**Key Points**

- With constant braking torque, power falls linearly with speed. Peak braking power is $P_{peak} = 2E_k / t_d$ and average braking power is $P_{avg} = E_k / t_d$.
- Friction, windage, and motor and drive losses absorb part of $E_k$. Calculations that ignore them are conservative.

### DC Bus Behavior During Braking

A standard VFD rectifies the AC line with a diode bridge, stores energy in DC bus capacitors, and uses an IGBT inverter to build the motor waveform. Diodes conduct in one direction only, so regenerated energy cannot flow back to the line. The only place it can go is into the bus capacitors, so the bus voltage rises.

The nominal DC bus voltage is approximately:

$$V_{DC} \approx \sqrt{2}\, V_{LL}$$

The capacitors can absorb only a small amount of energy:

$$\Delta E = \frac{1}{2} C \left(V_2^2 - V_1^2\right)$$

**Example**

Assume an illustrative equivalent bus capacitance of $C = 2000\,\mu F$, rising from $V_1 = 680$ V to $V_2 = 820$ V:

$$\Delta E = \frac{1}{2}(0.002)(820^2 - 680^2) = 0.001 \times 210{,}000 = 210\ \text{J}$$

**Output**

The capacitors absorb about 210 J, which is under 1% of the 33.6 kJ of kinetic energy in the sizing example later in this document. Without a dedicated braking path, the bus would exceed its trip level within a fraction of a second, and the drive faults on DC bus overvoltage.

| Line Class | Nominal DC Bus ($\sqrt{2}V_{LL}$) | Typical Chopper Turn-On Range | Typical Overvoltage Trip Range |
| --- | --- | --- | --- |
| 230 V | ≈ 325 V | ≈ 360–390 V | ≈ 400–420 V |
| 400 V | ≈ 566 V | ≈ 700–780 V | ≈ 800–850 V |
| 480 V | ≈ 679 V | ≈ 750–810 V | ≈ 810–880 V |

[Inference] The chopper and trip ranges are representative approximations. Actual thresholds depend on manufacturer, model, voltage rating, and parameter settings, and high line voltage (+10%) raises the idle bus voltage proportionally. Always read the thresholds from the drive manual.

### Braking Methods

| Method | Principle | Where Energy Goes | Added Hardware | Best For | Key Limitations |
| --- | --- | --- | --- | --- | --- |
| Coast to stop | Output removed; load decelerates naturally | Friction, windage, load | None | Light or low-inertia loads | Unpredictable stop time; unsafe for overhauling loads |
| Ramp to stop with bus regulation | Controlled frequency ramp; drive limits bus voltage | Bus capacitors, motor and drive losses | None | Moderate inertia, relaxed stop time | Decel time may extend unpredictably |
| DC injection braking | DC applied to stator creates a stationary field | Heat in the rotor and motor | None | Final stop at low speed, soft starter stops | Heating; no holding torque at zero speed |
| Flux braking | Motor flux increased during decel to raise losses | Motor losses | None | Modest decel improvement | Motor heating; limited effect |
| Dynamic (resistive) braking | Brake chopper switches a resistor across the DC bus | Resistor heat | Chopper and resistor | Intermittent or short-duty braking | Wasted energy, heat, space; duty limits |
| Regenerative (AFE or regen unit) | Bidirectional front end returns power to the AC line | Line and other plant loads | Active front end or regen unit | Frequent or continuous braking, overhauling loads | Cost; grid dependent; harmonics and filter design |
| Common DC bus sharing | Drives exchange energy over a shared bus | Other motoring drives, or a shared chopper or regen unit | DC bus bars, fusing, supply unit | Multi-axis and multi-drive machines | System design complexity; DC fusing |
| Mechanical brake | Friction brake on the shaft or drum | Brake heat | Brake and control circuit | Holding, emergency stop, parking | Wear; not for continuous speed control |
| Plugging (starters) | Reverse phase sequence applied while rotating | Rotor heat | Reversing contactors, zero-speed sensing | Legacy across-the-line systems | Very high current and mechanical stress |

```mermaid
flowchart TD
    A["Need to stop or slow the load"] --> B{"Does the load overhaul or need a fast stop?"}
    B -- "No: friction stops it acceptably" --> C["Coast to stop"]
    B -- "Moderate inertia, longer ramp acceptable" --> D["Ramp stop with DC bus voltage regulation"]
    B -- "Yes" --> E{"Braking frequency and energy level"}
    E -- "Occasional or short duty" --> F["Dynamic braking: chopper plus resistor"]
    E -- "Frequent or continuous, high energy" --> G{"Multiple drives on a shared DC bus?"}
    G -- "Yes" --> H["Common DC bus with shared chopper or regen unit"]
    G -- "No" --> I["Regenerative drive or active front end"]
    B -- "Holding at standstill or loss of power" --> J["Mechanical brake with PLC sequencing"]
```

### Coast-to-Stop and Ramp-to-Stop

**Coast to stop** removes drive output and the load decelerates under its own friction. No energy returns to the drive. Stop time depends on load inertia and friction, so it can vary widely. Coasting is unacceptable for overhauling loads because the load accelerates instead of stopping.

**Ramp to stop** commands the drive to reduce frequency along a programmed decel time. The motor operates in generating mode during deceleration, so the DC bus rises. If the bus stays below the trip level, no extra hardware is needed. If not, one of the methods below is required.

### DC Bus Voltage Regulation

Most drives include a function that monitors the DC bus during deceleration or generating operation (commonly called bus regulation, overvoltage control, or a Vdc max controller; names vary by vendor). When the bus approaches its limit, the drive extends the decel ramp or holds or raises the output frequency to reduce the regenerated power. This prevents nuisance trips without extra hardware.

**Key Points**

- It trades stop time for protection, so the actual stop time becomes load and line dependent.
- It cannot control an overhauling load. If gravity keeps feeding energy, the drive cannot slow the load by reducing regeneration.
- It can conflict with a dynamic brake or regen unit. If the regulator activates below the chopper turn-on voltage, the resistor may never conduct and stop times will be longer than expected. Many drives require the bus regulator to be disabled when a brake chopper is used, so check the manual.
- A PLC that applies stop timeouts or stopping-distance assumptions must account for this behavior.

### DC Injection Braking

DC injection braking applies a DC (or low-frequency) voltage to the stator. This produces a stationary magnetic field, and the moving rotor conductors cut that field, inducing rotor currents that produce braking torque. The kinetic energy is dissipated as heat in the rotor.

**Typical parameters** (generic names):

| Parameter | Purpose |
| --- | --- |
| DC brake current/level | Injected current as a percentage of motor rated current; sets braking torque and heating |
| DC brake time | Duration of injection |
| DC brake start frequency/speed | Speed at which injection begins, usually after a ramp has reduced speed |

**Key Points**

- Braking torque is highest at low speeds. Use it as the final stage of a stop, not as the primary braking method from full speed.
- At zero speed there is no relative motion between rotor and field, so there is no holding torque. DC injection cannot hold a load. Use a mechanical brake, or a drive mode with closed-loop zero-speed torque, for holding.
- Motor heating is concentrated in the stator and rotor and is not helped by cooling fans at low speed. Limit current, time, and stop frequency, and use motor thermal protection (for example, PTC thermistors).
- Soft starters often offer DC injection braking as an optional stop mode for loads that must stop faster than they would coast.

### Flux Braking

Flux braking (also called overflux or increased-flux braking) raises the motor's magnetic flux during deceleration. Higher flux increases core and stator losses, so more of the kinetic energy is dissipated in the motor and less returns to the bus.

**Key Points**

- It needs no additional hardware and can shorten decel time modestly.
- It increases motor current and heating. Use it for infrequent stops and verify the motor's thermal limits.
- It is generally less effective than a brake chopper or regen unit for high-inertia loads.

### Dynamic (Resistive) Braking

#### Components and Operation

A brake chopper is an IGBT switch connected in series with a braking resistor across the DC bus. When the bus voltage rises above a turn-on threshold, the chopper conducts and the resistor dissipates the excess energy as heat. When the bus falls below a turn-off threshold, the chopper stops conducting. Many drives modulate the chopper with PWM so the resistor receives the needed average power.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 410" width="800" height="410" role="img" aria-label="VFD Power Stage with Brake Chopper (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>VFD Power Stage with Brake Chopper (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="20" y="110" width="100" height="60" rx="6" />
<rect x="160" y="110" width="120" height="60" rx="6" />
<rect x="320" y="110" width="100" height="60" rx="6" />
<rect x="460" y="110" width="120" height="60" rx="6" />
<rect x="620" y="110" width="160" height="60" rx="6" />
<line x1="120" y1="140" x2="158" y2="140" marker-end="url(#ah2)" />
<line x1="280" y1="140" x2="318" y2="140" marker-end="url(#ah2)" />
<line x1="420" y1="140" x2="458" y2="140" marker-end="url(#ah2)" />
<line x1="580" y1="140" x2="618" y2="140" marker-end="url(#ah2)" />
<line x1="60" y1="80" x2="740" y2="80" marker-end="url(#ah2)" />
<path d="M700,172 L700,205 L395,205 L395,174" stroke-dasharray="6 4" marker-end="url(#ah2)" />
<line x1="370" y1="172" x2="370" y2="230" />
<rect x="300" y="230" width="140" height="48" rx="6" />
<line x1="370" y1="278" x2="370" y2="310" />
<rect x="300" y="310" width="140" height="48" rx="6" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="400" y="26" font-size="16" font-weight="bold">VFD Power Stage with Brake Chopper (svg_diagram)</text>
<text x="400" y="68">Motoring: power flows left to right (line to load)</text>
<text x="70" y="136">3-Phase AC</text>
<text x="70" y="154">Supply</text>
<text x="220" y="136">Diode Rectifier</text>
<text x="220" y="154">(front end)</text>
<text x="370" y="136">DC Bus</text>
<text x="370" y="154">Capacitors</text>
<text x="520" y="136">IGBT Inverter</text>
<text x="520" y="154">(PWM output)</text>
<text x="700" y="136">Motor + Load</text>
<text x="700" y="154">(inertia or gravity)</text>
<text x="220" y="190" font-size="11">One-way: cannot return energy to line</text>
<text x="548" y="198" font-size="12">Generating: energy flows back to DC bus</text>
<text x="370" y="250">Brake Chopper</text>
<text x="370" y="267" font-size="12">(IGBT switch)</text>
<text x="370" y="330">Braking Resistor</text>
<text x="370" y="347" font-size="12">R (ohms), P (watts)</text>
</g>
<g fill="currentColor" stroke="none" font-size="12">
<text x="455" y="252">ON when Vdc exceeds threshold</text>
<text x="455" y="268">(hysteresis or PWM control)</text>
<text x="455" y="332">Dissipates braking energy as heat</text>
<text x="455" y="348">Thermal switch to PLC or drive</text>
</g>
<g fill="currentColor" stroke="none" text-anchor="middle" font-size="11">
<text x="400" y="392">Simplified single-line representation; resistor return path to DC bus negative omitted</text>
</g>
</svg>

The average power dissipated by the resistor over time is:

$$P_{avg,res} = \frac{E_{brake,cycle}}{t_{cycle}}$$

During a chopper-on interval with duty ratio $D$:

$$P_{res} = D \cdot \frac{V_{DC}^2}{R}$$

#### Sizing Procedure

1. Determine the energy to be removed per braking event, $E_{brake}$ (kinetic, potential, or both), and the required braking time, $t_d$.
2. Compute the peak braking power. For constant-torque deceleration, $P_{peak} = 2E_k / t_d$. For a continuous overhauling load, $P = mgv$ divided by drivetrain efficiency.
3. Compute the maximum resistance that can absorb the peak power at the chopper turn-on voltage $V_{on}$:

$$R_{max} = \frac{V_{on}^2}{P_{peak}}$$

4. Check the minimum resistance allowed by the chopper: $R_{min} = V_{DC,max} / I_{chopper,max}$ (use the manufacturer's stated minimum). Choose a standard value between $R_{min}$ and $R_{max}$.
5. Compute the average resistor power over the full duty cycle and select a resistor whose continuous rating, pulse or overload rating, and thermal time constant accommodate both the average power and the peak energy per event.
6. Verify that the braking torque does not exceed the drive's current limit, and that the motor can supply it.

**Example**

A 15 kW, 4-pole motor runs at 1750 rpm with total inertia $J = 2.0\ \text{kg·m}^2$. The load must stop in $t_d = 4$ s, once every 60 s, on a 480 V drive with an assumed chopper turn-on of 750 V.

- $\omega_0 = 2\pi(1750)/60 = 183.26$ rad/s
- $E_k = \tfrac{1}{2}(2.0)(183.26)^2 \approx 33{,}584$ J ≈ 33.6 kJ
- $\alpha = 183.26/4 = 45.8$ rad/s², so $T_{brake} = J\alpha = 91.6$ N·m
- Rated torque ≈ $15{,}000/183.26 = 81.9$ N·m, so braking torque is about 112% of rated
- $P_{peak} = 2E_k/t_d = 16.8$ kW and $P_{avg} = 8.4$ kW during the stop
- $R_{max} = 750^2/16{,}792 = 33.5\ \Omega$, so choose 33 Ω (standard value, at or below the limit)
- Peak resistor power at 750 V: $750^2/33 = 17.0$ kW, and peak current: $750/33 = 22.7$ A
- Average power over the cycle: $33.6\ \text{kJ}/60\ \text{s} = 560$ W

**Output**

| Quantity | Result |
| --- | --- |
| Energy per stop | ≈ 33.6 kJ |
| Peak braking power | ≈ 16.8 kW |
| Resistor value | 33 Ω |
| Peak chopper current | ≈ 22.7 A |
| Average resistor power | ≈ 560 W |
| Drive current check | Braking torque ≈ 112% of rated; confirm within drive current limit |

The resistor must withstand 33.6 kJ in 4 s, so select it from the manufacturer's pulse or overload curve rather than from continuous wattage alone. [Inference] A resistor in the 1.5–2 kW continuous class is plausible for this duty, but verify against the datasheet. Motor and drive losses absorb some of the energy, so these numbers are conservative.

#### Installation and Protection

- **Thermal protection.** Fit a thermal switch or thermal overload on the resistor and wire it so overtemperature stops the drive and opens the line contactor. If the chopper IGBT fails shorted, the full DC bus is continuously across the resistor, which can cause overheating or fire.
- **Fusing and cabling.** Follow the drive manual for short-circuit protection and cable sizing, and keep resistor leads as short as practical (long leads add inductance and voltage spikes at chopper turn-off).
- **Enclosure and ventilation.** Resistors reach high surface temperatures. Mount them where heat can dissipate and away from wiring and combustible materials.
- **Resistance check.** Measure resistance only with power off and the DC bus verified discharged.

**Key Points**

- Dynamic braking converts braking energy to heat, so frequent or continuous braking wastes energy and adds heating load.
- Built-in choppers have defined peak current and duty cycle limits. For larger duty, use an external chopper or a regen unit.

#### Terminology

"Dynamic braking" has different meanings by context. In VFDs it means a chopper and resistor on the DC bus. In DC drives and many servo systems it refers to connecting the motor's armature or windings across a resistor (or short circuit) through contactors or relays, with no bus chopper involved. Confirm which usage a document or drive manual intends.

### Regenerative Braking

Regenerative drives return braking energy to the AC supply instead of dissipating it. The returned energy offsets the consumption of other loads on the same electrical system.

#### Architectures

- **Active front end (AFE) or active infeed.** An IGBT bridge replaces the diode rectifier, typically with a line reactor or LCL filter and pre-charge circuit. It is bidirectional, regulates the DC bus, and produces low-harmonic line current with controllable power factor.
- **Separate line-regenerative unit.** A regen converter connects to the DC bus in parallel with an existing diode rectifier and starts returning power when the bus rises above a threshold. This is common for retrofits.
- **Regenerative supply on a common DC bus.** A single regenerative supply feeds several inverters, returning surplus energy to the line.
- **Energy storage on the DC bus.** Supercapacitors or batteries store braking energy and release it during the next acceleration, which can suit cranes, elevators, and cyclic machines.

#### Grid and Application Considerations

- The line must be able to accept the returned power. Regen onto a weak grid, a generator set, or an isolated microgrid may be unsuitable, because the supply may not absorb or regulate the returned power.
- Returned energy is consumed first by other loads on the same electrical system. Net export to the utility depends on local rules and metering.
- Regen units and AFEs need line-quality monitoring and ride-through behavior. Voltage dips or loss of line can cause trips, and older line-commutated designs are sensitive to line loss.
- Harmonics at the point of common coupling are typically assessed against standards such as IEEE 519 or IEC 61000-3-12, and an AFE usually performs better than a diode rectifier here.
- Regen cost is higher than a chopper and resistor, so justification usually rests on duty cycle, thermal load, and energy value together.

**Example**

A hoist lowers 5,000 kg through 10 m, 200 times per day, 250 days per year, with 80% net recovery efficiency and electricity at $0.12/kWh.

- $E_p = mgh = 5000 \times 9.81 \times 10 = 490{,}500$ J ≈ 0.136 kWh per lowering
- Daily: $200 \times 0.136 = 27.3$ kWh, of which $0.8 \times 27.3 \approx 21.8$ kWh is recovered
- Annual: $21.8 \times 250 \approx 5{,}450$ kWh, worth about $650/year

**Output**

At this duty, energy savings alone are modest (about $650/year). [Inference] Regen is often justified by continuous braking capability, avoiding resistor heat in the space, and reduced cooling load, not only by kWh savings. Evaluate each application with its own duty cycle and costs.

#### Common DC Bus Systems

In multi-drive systems, the inverters share a DC bus. One axis generating can supply another that is motoring, so the net exchange with the line (or a resistor) is small. A single rectifier or regenerative supply feeds the bus, and a shared chopper or regen unit handles surplus energy.

**Key Points**

- DC bus fusing and short-circuit protection are specific to the manufacturer's system design. Follow the vendor's application rules.
- Capacitor pre-charge, drive start sequencing, and fault response (what happens to the other drives when one faults) require coordinated design.

### Braking with Starters and Legacy Methods

- **Plugging.** On an across-the-line reversing starter, the phase sequence is reversed while the motor is still turning. Slip is near 2 at the start, so current is very high and torque pulsates. In the idealized no-load model, rotor heating during plugging to zero speed is about three times the stored kinetic energy; actual behavior varies. A zero-speed switch or timer must disconnect the motor at standstill, or the motor will reverse.
- **Soft starter braking.** Many soft starters offer DC injection braking, or smooth braking schemes, as an optional stop mode. A soft stop (voltage ramp down) is not braking: it only extends the stopping time of a pump or similar load to avoid hydraulic shock.
- **DC drives.** A non-regenerative DC drive commonly uses a contactor and resistor across the armature for dynamic braking. A four-quadrant (regenerative) DC drive uses two anti-parallel thyristor bridges and returns energy to the line.
- **Servo drives.** Servo systems often include an internal or external regen resistor on the DC bus, plus optional dynamic brake relays that short the motor windings on fault or power loss.

### Mechanical Braking and Holding Brakes

Electrical braking cannot reliably hold a load at zero speed, particularly in open-loop V/Hz operation, and it disappears if power or the drive is lost. A mechanical brake (typically spring-applied, electrically released) provides holding and emergency stopping.

**Key Points**

- The brake should be applied only after the drive has slowed the load to a very low speed in normal stops, to limit brake wear.
- Releasing the brake before the drive is producing torque lets a suspended load fall. A hoist or lifting application must prove torque (or flux and current) before releasing the brake.
- Brake feedback (a proximity sensor or auxiliary contact) is necessary to verify state.
- Mechanical brakes are not a substitute for continuous speed control of overhauling loads.

### PLC Integration

#### Typical Drive Data Exchanged with the PLC

| Signal | Direction | Purpose |
| --- | --- | --- |
| Control word (run, stop, fast stop, fault reset) | PLC → Drive | Start, stop mode, and fault handling |
| Speed reference | PLC → Drive | Commanded speed |
| Decel ramp select or time | PLC → Drive | Normal vs fast-stop decel profile |
| Stop mode selection | PLC → Drive | Coast, ramp, ramp plus DC brake (where available) |
| Brake release command | PLC → Brake circuit | Energize or release the mechanical brake |
| DC bus voltage | Drive → PLC | Diagnostics and alarms |
| Output current and torque feedback | Drive → PLC | Load and torque-proving checks |
| Actual speed | Drive → PLC | Brake-set threshold and decel monitoring |
| Chopper active or braking status | Drive → PLC | Confirms braking path is in use |
| Braking resistor thermal estimate (%) | Drive → PLC | Early warning before thermal trip |
| Regenerating or power flow status | Drive → PLC | Confirms regen operation |
| Fault and warning codes | Drive → PLC | Overvoltage, chopper, resistor overtemp |
| Energy counters (motoring and regenerated kWh) | Drive → PLC | Energy reporting |
| Resistor thermal switch | Hardwired input | Independent overtemperature signal |
| Brake released/set feedback | Hardwired input | Brake state verification |

Signal names, availability, and scaling vary by drive and fieldbus profile (EtherNet/IP, PROFINET, Modbus, and others).

#### Generic Parameter Reference

| Generic Parameter | Purpose | Notes |
| --- | --- | --- |
| Decel time | Normal stop ramp | Must be achievable with available braking capacity |
| Fast-stop decel time | Emergency or SS1 ramp | Verify braking capacity supports it |
| Stop mode | Coast, ramp, or ramp plus DC brake | Selectable from the PLC in some drives |
| Bus regulation/overvoltage control enable | Extends decel to hold bus voltage | May need to be disabled with a chopper |
| Brake chopper enable | Enables internal chopper | Often disabled by default |
| Brake resistor value and power | Thermal model of resistor | Used by drive to estimate resistor loading |
| DC brake level, time, start frequency | DC injection settings | Motor heating limits apply |
| Flux braking enable | Increased-flux braking | Motor heating limits apply |
| Regen/line converter enable | Enables regen unit or AFE | Vendor and architecture specific |
| Brake release thresholds | Torque or current level and speed for brake logic | Application specific |

#### Stop Categories and Drive Behavior

| Stop Category (IEC 60204-1) | Description | Typical Drive Implementation |
| --- | --- | --- |
| 0 | Immediate removal of power to the actuator (uncontrolled stop) | Safe torque off (STO) or coast; mechanical brake sets |
| 1 | Controlled stop with power available to achieve the stop, then power removed | Ramp to zero using dynamic braking or regen, then STO (safe stop 1, SS1) |
| 2 | Controlled stop with power left available at standstill | Ramp to zero and hold with torque |

**Key Points**

- STO removes drive torque, so the load coasts and no electrical braking is available. An overhauling load will accelerate unless a mechanical brake holds it.
- SS1 and fast-stop ramps depend on braking capacity. If the chopper, resistor, or regen path cannot absorb the energy, bus regulation will extend the stop and the validated stop time or distance may be exceeded.
- Configure the loss-of-communication response deliberately. Coasting on comms loss is hazardous for overhauling loads.
- Prefer the drive's internal ramp over PLC-generated analog ramps, so the drive can manage bus limits and current limits consistently.

#### Brake Sequencing State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> ProveTorque: Run request and permissives OK
    ProveTorque --> ReleaseBrake: Drive reports torque proven
    ReleaseBrake --> Running: Brake feedback released
    Running --> Decelerating: Stop request
    Decelerating --> SetBrake: Speed below brake-set threshold
    SetBrake --> Idle: Brake feedback set, drive output removed
    ProveTorque --> SetBrake: Prove timeout
    ReleaseBrake --> SetBrake: Release timeout
    Running --> SetBrake: Drive fault or resistor overtemp
    SetBrake --> Fault: Fault latched
    Fault --> Idle: Reset with conditions clear
```

#### Structured Text Example

**Example**

The following illustrative function block sequences a drive and a fail-safe spring-set brake. It is not a safety function as written. Brake control for suspended loads and other hazardous applications must be designed, validated, and certified per applicable standards, using safety-rated devices where the risk assessment requires them.

```iecst
FUNCTION_BLOCK FB_BrakeSequencer
VAR_INPUT
    RunReq            : BOOL;   (* process run request *)
    Permissives_OK    : BOOL;   (* safety circuit and interlocks healthy *)
    ResetPB           : BOOL;   (* fault reset *)
    SpeedSetpoint     : REAL;   (* % of rated speed *)
    Drv_Ready         : BOOL;   (* drive ready, no fault *)
    Drv_Fault         : BOOL;
    Drv_TorqueProven  : BOOL;   (* drive status: flux/torque established, OK to release brake *)
    Drv_ActualSpeed   : REAL;   (* % of rated speed, signed *)
    Brk_Released_FB   : BOOL;   (* TRUE when brake confirmed released *)
    BrkRes_OverTemp   : BOOL;   (* hardwired resistor thermal switch, TRUE = overtemperature *)
END_VAR
VAR_OUTPUT
    Drv_Enable        : BOOL;
    Drv_RunCmd        : BOOL;
    Drv_SpeedRef      : REAL;
    Brk_Release_Cmd   : BOOL;   (* TRUE = energize coil to release spring-set brake *)
    Alarm_Code        : INT;
END_VAR
VAR
    State             : INT := 0;   (* 0 Idle, 10 Prove, 20 Release, 30 Run, 40 Decel, 50 SetBrake, 90 Fault *)
    FaultLatched      : BOOL;
    BrakeSetSpeed     : REAL := 2.0;   (* % rated speed, application specific *)
    tProve            : TON;
    tRelease          : TON;
    tSet              : TON;
END_VAR

tProve(IN := (State = 10), PT := T#2s);
tRelease(IN := (State = 20), PT := T#1s);
tSet(IN := (State = 50), PT := T#1500ms);   (* brake set time plus margin *)

(* Supervision: any trip while the drive is active forces the brake-set sequence *)
IF (State >= 10) AND (State <= 40) THEN
    IF (NOT Permissives_OK) OR Drv_Fault OR BrkRes_OverTemp THEN
        FaultLatched := TRUE;
        Alarm_Code := 100;
        State := 50;
    END_IF;
END_IF;

CASE State OF
    0:  (* Idle *)
        IF RunReq AND Permissives_OK AND Drv_Ready AND NOT FaultLatched THEN
            State := 10;
        END_IF;

    10: (* Drive enabled at zero speed; wait for torque-proven status *)
        IF Drv_TorqueProven THEN
            State := 20;
        ELSIF tProve.Q THEN
            FaultLatched := TRUE; Alarm_Code := 101; State := 50;
        END_IF;

    20: (* Release brake and wait for feedback *)
        IF Brk_Released_FB THEN
            State := 30;
        ELSIF tRelease.Q THEN
            FaultLatched := TRUE; Alarm_Code := 102; State := 50;
        END_IF;

    30: (* Run *)
        IF NOT RunReq THEN
            State := 40;
        END_IF;

    40: (* Controlled decel using drive ramp, dynamic braking or regeneration *)
        IF ABS(Drv_ActualSpeed) <= BrakeSetSpeed THEN
            State := 50;
        END_IF;

    50: (* Set brake; keep drive holding until brake is confirmed set *)
        IF NOT Brk_Released_FB THEN
            IF tSet.Q THEN
                IF FaultLatched THEN State := 90; ELSE State := 0; END_IF;
            END_IF;
        ELSIF tSet.Q THEN
            Alarm_Code := 103;   (* brake did not set: drive keeps holding; escalate per risk assessment *)
            FaultLatched := TRUE;
        END_IF;

    90: (* Latched fault: drive disabled, brake set *)
        IF ResetPB AND Permissives_OK AND (NOT Drv_Fault) AND (NOT BrkRes_OverTemp) THEN
            FaultLatched := FALSE; Alarm_Code := 0; State := 0;
        END_IF;

    ELSE
        State := 90;
END_CASE;

Brk_Release_Cmd := (State >= 20) AND (State <= 40);
Drv_Enable      := (State >= 10) AND (State <= 50);
Drv_RunCmd      := Drv_Enable;
IF State = 30 THEN
    Drv_SpeedRef := SpeedSetpoint;
ELSE
    Drv_SpeedRef := 0.0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Step | Event | Result |
| --- | --- | --- |
| 1 | Run request with permissives OK | State 10: drive enabled at zero speed |
| 2 | Drive reports torque proven | State 20: brake release command energized |
| 3 | Brake feedback confirms released | State 30: speed reference follows setpoint |
| 4 | Run request removed | State 40: drive ramps down using its braking path |
| 5 | Speed at or below threshold | State 50: brake command removed, drive holds load |
| 6 | Brake confirmed set and timer elapsed | Drive disabled, return to idle (or latched fault if tripped) |

The following diagnostic logic supplements the sequencer.

```iecst
(* Braking diagnostics, illustrative *)
DcBus_Nominal   := 1.414 * Line_Volts_LL;                      (* 480 V gives about 679 V *)
DcBus_WarnHigh  := Drv_DcBusVolts >= (DcBus_Nominal * 1.15);   (* threshold is application specific *)
BrkRes_Warn     := Drv_BrkResThermalPct >= 80.0;
BrkRes_Trip     := (Drv_BrkResThermalPct >= 95.0) OR BrkRes_OverTemp;
Regen_Active    := Drv_Power_kW < 0.0;                          (* sign convention varies by drive *)

(* Decel overrun watchdog: detects stops lengthened by bus regulation or undersized braking *)
tDecelWatch(IN := (State = 40), PT := Decel_Expected_T + T#1s);
Alarm_DecelOverrun := tDecelWatch.Q;
```

**Key Points**

- Combine the drive's thermal estimate with an independent hardwired thermal switch. The estimate can drift, and the switch covers hardware failure.
- A decel overrun alarm is an early indicator of undersized braking capacity or a bus regulator extending the ramp.

### Application Selection Guide

| Application | Typical Braking Need | Common Approach |
| --- | --- | --- |
| Fans (high inertia) | Rare stops; no overhaul | Coast or ramp with bus regulation; add resistor if stop time matters |
| Pumps | Avoid hydraulic shock | Soft stop or ramp; braking usually unnecessary |
| Horizontal conveyors | Moderate stop times | Ramp with bus regulation, or chopper for short stops |
| Downhill/inclined conveyors | Continuous overhauling energy | Regen, or heavy-duty chopper sized for continuous power |
| Hoists and cranes | Overhauling load plus holding | Dynamic or regen braking with a mechanical brake and torque proving |
| Elevators | Frequent cycling plus holding | Regen preferred; mechanical brake required |
| Centrifuges | Very high inertia, frequent stops | Regen, or large chopper and resistor system |
| Unwinders | Continuous generation under tension | Regen, or dynamic braking sized for continuous power |
| Presses and flywheel machines | Cyclic energy exchange | Common DC bus or regen |
| Test stands and dynamometers | Continuous generating | Regenerative |
| Machine tool spindles | Fast, repeated stops | Chopper and resistor, or regen on larger units |

### Safety and Standards Considerations

- **Stored energy.** The DC bus capacitors can remain charged after power removal. Follow the manufacturer's discharge times, measure bus voltage before touching terminals, and apply lockout/tagout.
- **Hot surfaces and fire risk.** Braking resistors can become very hot. Provide ventilation, clearances, thermal protection, and a line-contactor trip on resistor overtemperature.
- **Loss of control.** STO and drive faults remove electrical braking. Applications with overhauling loads need a mechanical brake or another independent means of restraint.
- **Relevant standards** (verify the current editions applicable to your region and application):
  - IEC 61800-5-1: electrical, thermal, and energy safety of adjustable speed drives
  - IEC 61800-5-2: functional safety of drives (STO, SS1, SS2, SLS)
  - IEC 60204-1: electrical equipment of machines, including stop categories
  - IEC 61800-3: EMC requirements for drives
  - IEEE 519 and IEC 61000-3-12: harmonic limits (relevant to regen and AFE)
  - Application standards for lifting equipment and elevators, which add specific braking and brake-monitoring requirements

### Commissioning and Verification Checklist

- Confirm the drive voltage class, the brake chopper's presence and enable status, and resistor resistance and power rating against the sizing calculation.
- Verify the bus regulation setting is compatible with the chopper (disable if the manual requires it).
- Check resistor wiring, thermal switch wiring, and that the thermal switch trips the drive and line contactor.
- Test normal stop, fast stop, and loss-of-communication responses at realistic load and inertia, and record stop times.
- Monitor DC bus voltage, chopper activity, current, and resistor thermal percentage during worst-case stops.
- For regen units, verify line voltage, phase sequence, ride-through behavior, and the response to a supply interruption.
- For hoists and similar loads, verify torque proving, brake feedback, and behavior on every fault path before applying a real load.
- Document settings, measured stop times, and alarm thresholds.

### Troubleshooting

| Symptom | Likely Causes | Corrective Actions |
| --- | --- | --- |
| DC bus overvoltage fault during decel | Decel too short; no chopper or regen; chopper disabled; bus regulation off; resistor value too high | Lengthen decel; enable bus regulation; install or enable chopper; verify resistor value |
| Overvoltage while running at steady speed | Continuous overhauling load; braking path undersized | Add or upsize chopper and resistor, or use regen |
| Resistor overheats or trips on thermal | Duty exceeds rating; resistor undersized; chopper turn-on set too low so it conducts at normal bus voltage | Recalculate duty; resize resistor; verify chopper threshold against line voltage |
| Chopper fault or short-circuit trip | Resistor value below drive minimum; shorted cable or resistor | Measure resistance (power off, bus discharged); correct value and wiring |
| Stop takes longer than expected | Bus regulation extending ramp; braking path not active | Check bus regulation and chopper settings; add braking capacity |
| Motor overheats after frequent stops | Excessive DC injection or flux braking | Reduce current or time; use chopper or regen instead; add thermal protection |
| Regen unit trips on line disturbance | Weak grid, dips, phase loss | Check line quality and ride-through settings; consider a chopper for such sites |
| Load moves or drops after stop | No holding torque; brake not set or worn | Add or repair mechanical brake; verify brake sequencing |
| Brake drags or wears quickly | Release and set timing wrong | Adjust thresholds and timers; confirm feedback |
| Intermittent overvoltage at high line voltage | Idle bus near trip level | Check supply voltage and tap settings; adjust chopper threshold within drive limits |

**Conclusion**

Braking strategy is an energy decision: the energy that accelerated a load, or that gravity or tension supplies, must be absorbed or returned. Ramp stops with bus regulation suit modest duty. Chopper and resistor systems handle intermittent braking, and regenerative front ends suit frequent or continuous energy return. Mechanical brakes provide holding and independent restraint where electrical braking cannot. The PLC's job is to sequence these elements safely (torque proving, brake release and set, stop modes), monitor bus voltage and resistor thermal state, and detect stops that run long.

**Related Topics**

- Active front end design, LCL filters, and harmonic compliance
- Safe torque off, safe stop 1, and drive-based safety functions
- Common DC bus system design and DC fusing
- Motor thermal protection (PTC, thermistors, thermal models)
- Vector control and zero-speed holding torque
- Soft starter stop modes and pump control
- Servo drive regen resistors and dynamic brake relays
- Hoist and crane control, including torque proving and brake logic
- Energy monitoring and reporting from drive data
- Power quality and weak-grid considerations for regenerative drives