## Heaters and Solid State Relays


### Overview

An **electric heater** converts electrical energy into heat by resistive (Joule) heating, and a **solid state relay (SSR)** is a semiconductor switch that connects or disconnects an electrical load without moving contacts. Together they form one of the most common final control chains in PLC systems: a temperature controller or PLC PID loop decides how much heat is needed, a PLC output (or controller output) commands an SSR, and the SSR switches power to the heating element. Typical applications include plastic extrusion and injection molding barrels, packaging heat sealers, ovens, furnaces, process tanks and pipes, hot plates, and environmental chambers.

This topic covers heater types and sizing, heat balance and power calculations, SSR construction and types, switching modes (on/off, zero-cross burst, phase angle), thermal management and heat sinking, three-phase wiring, PLC interfaces, temperature control strategies, protection (including over-temperature and fault detection), safety, installation, commissioning, and troubleshooting. Ratings, derating curves, and features vary by manufacturer and model, so the datasheets of the selected heater and SSR always govern.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Electrical Power and Resistance

For a resistive heater on a voltage $V$ with resistance $R$:

$$P = \frac{V^2}{R} = V \cdot I \qquad I = \frac{V}{R}$$

with $P$ in watts, $V$ in volts, $I$ in amperes, and $R$ in ohms. Power rises with the square of voltage, so a 10 % voltage drop reduces heater power by about 19 %:

$$\frac{P_2}{P_1} = \left(\frac{V_2}{V_1}\right)^2 = 0.9^2 = 0.81$$

#### Energy and Heat Capacity

Energy needed to raise the temperature of a mass $m$ with specific heat $c$ by $\Delta T$:

$$Q = m \, c \, \Delta T$$

with $Q$ in joules, $m$ in kg, $c$ in J/(kg·K), and $\Delta T$ in K. Heating time at constant power $P$ (ignoring losses) is $t = Q / P$.

#### AC Waveform and Zero Crossing

Mains voltage is a sine wave that crosses zero volts twice per cycle. At 50 Hz this happens every 10 ms, and at 60 Hz about every 8.33 ms. Where in the cycle a switch turns on affects electrical noise and inrush current.

#### Semiconductor Switches: Triac, Thyristor (SCR)

- A **thyristor (SCR)** conducts in one direction once triggered and stays on until its current falls to near zero.
- A **triac** is equivalent to two thyristors in anti-parallel, so it conducts both half-cycles. Triacs are common in small AC SSRs. Larger SSRs often use **back-to-back (anti-parallel) SCRs**.
- Because they turn off only at current zero, AC semiconductor switches naturally switch off at (or near) a zero crossing of resistive load current.

#### Thermal Resistance

Heat flow in a device is analogous to current in a circuit. Thermal resistance $R_{\theta}$ (°C/W or K/W) relates temperature difference to heat flow:

$$\Delta T = P_{loss} \cdot R_{\theta}$$

**Key Points**

- Heater power depends on voltage squared and resistance.
- Heating energy depends on mass, specific heat, and temperature rise.
- AC semiconductor switches turn off at current zero, which makes zero-cross switching natural.
- Thermal resistance links power dissipation to temperature rise, which is central to SSR heat sinking.

### Electric Heater Types

| Heater type | Construction | Typical use | Notes |
| --- | --- | --- | --- |
| **Cartridge heater** | Resistance wire in a metal tube with insulating powder (often MgO), inserted into drilled holes | Platens, dies, molds, blocks | High watt density, needs tight-fit holes for heat transfer |
| **Band heater** | Heating element wrapped in a metal band that clamps around a cylinder | Extruder and injection barrels, nozzles, pipes | Must be tightly clamped, mica, ceramic, or mineral-insulated types |
| **Tubular (sheathed) heater** | Resistance wire in a metal tube, often formed into shapes | Ovens, liquid immersion, platens, air heating | Flexible shape, wide watt density range |
| **Immersion heater** | Tubular elements in a threaded plug or flange | Water, oil, and process tanks | Must remain submerged, requires low-level protection |
| **Strip / finned heater** | Tubular heater with fins | Air and duct heating | Fins increase surface area for air heating |
| **Ceramic heater (flat or infrared)** | Element embedded in ceramic | Radiant heating, thermoforming | High temperature, radiant output |
| **Silicone rubber / flexible heater** | Etched foil or wire in silicone | Drum, tank, and equipment heating | Low watt density, conforms to surfaces |
| **Heating cable / trace heater** | Constant-wattage or self-regulating cable | Pipe freeze protection, process temperature maintenance | Self-regulating types vary output with temperature |
| **Duct (air) heater** | Open coil or finned elements in a frame | Air handling, process air | Requires airflow interlock |
| **Cast-in heater** | Elements cast in aluminum or bronze | Hot plates, platens | Uniform heat distribution |
| **PTC heater** | Positive temperature coefficient ceramic, resistance rises with temperature | Small appliances, defrosting | Self-limiting temperature behavior |

#### Heating Element Materials

Common resistance alloys include nickel-chromium (nichrome) types and iron-chromium-aluminum (FeCrAl) types. Nichrome has good ductility and oxidation resistance, FeCrAl tolerates higher temperatures. Element resistance changes slightly with temperature, which is characterized by a temperature coefficient:

$$R_T = R_{20}\left[1 + \alpha \,(T - 20)\right]$$

where $\alpha$ is the temperature coefficient of the alloy. Some alloys have a very low $\alpha$ so power stays almost constant, while others (and PTC materials) change noticeably.

#### Watt Density

**Watt density** is heater power per unit of heated surface area, such as W/cm² or W/in²:

$$W_d = \frac{P}{A_{surface}}$$

Watt density limits matter because a heater that cannot transfer heat away fast enough overheats its own sheath or the surrounding material. Examples:

- Heating **oil** or other liquids that degrade (burn, carbonize, or coke) at high surface temperature requires **low watt density**.
- Heating **water** tolerates higher watt density, but scale buildup on the sheath raises sheath temperature over time.
- Heating **air** needs low to moderate watt density because air removes heat poorly, which is why finned elements are used.

[Unverified] Commonly quoted guideline ranges for sheath watt density are in the order of a few W/cm² for oils and viscous liquids and much higher for water, but the allowable value depends on the heater design, medium, and flow, so the heater manufacturer's recommendation governs.

#### Electrical Ratings and Voltage Choices

Heaters are rated for a voltage and a power at that voltage. Running a heater at a lower voltage reduces output according to the square law. Heaters are available in single-phase and three-phase configurations, with three-phase groups usually wired in **star (wye)** or **delta** to share load across phases.

**Key Points**

- Choose the heater type by geometry, medium, and temperature.
- Watt density must be limited for fluids and materials that degrade, and for air.
- Heater power changes with voltage squared.

### Heat Balance and Sizing

#### Steady-State and Warm-Up Power

The heater has to supply power for two things: raising the temperature during warm-up, and replacing losses at steady state.

$$P_{total} = P_{warm\text{-}up} + P_{loss}$$

Warm-up power for a mass $m$, specific heat $c$, temperature rise $\Delta T$, in time $t$:

$$P_{warm\text{-}up} = \frac{m \, c \, \Delta T}{t}$$

**Example:** Heat 50 kg of water from 20 °C to 80 °C in 1 hour. Specific heat of water is about 4186 J/(kg·K).

$$Q = 50 \times 4186 \times 60 \approx 12.56\ \text{MJ}$$



$$P_{warm\text{-}up} = \frac{12.56 \times 10^6}{3600} \approx 3489\ \text{W} \approx 3.5\ \text{kW}$$

Add heat loss (insulation, evaporation, tank surfaces), then include a design margin. [Unverified] Margins around 10 to 25 % above the calculated requirement are commonly used to cover voltage variation, element aging, and estimation error, but the correct margin depends on the application and should be chosen by the designer.

#### Heat Loss Estimates

Conduction through a wall with thermal conductivity $k$, area $A$, thickness $x$, and temperature difference $\Delta T$:

$$Q_{loss} = \frac{k \, A \, \Delta T}{x}$$

Convective and radiative losses from exposed surfaces can be estimated with a combined heat transfer coefficient $h$:

$$Q_{loss} = h \, A \, \Delta T$$

Good insulation reduces steady-state power, which also reduces SSR switching duty and energy cost.

#### Air Heating

Power needed to heat an airflow with volumetric flow $\dot{V}$ (m³/s), density $\rho$ (about 1.2 kg/m³ at room conditions), specific heat $c_p$ (about 1005 J/(kg·K)), and temperature rise $\Delta T$:

$$P = \rho \, \dot{V} \, c_p \, \Delta T$$

**Example:** Heat 0.5 m³/s of air by 30 K.

$$P = 1.2 \times 0.5 \times 1005 \times 30 \approx 18\,090\ \text{W} \approx 18\ \text{kW}$$

#### Heater Current and Cable Sizing

Single-phase current:

$$I = \frac{P}{V}$$

Three-phase balanced load (line current):

$$I_{line} = \frac{P}{\sqrt{3}\, V_{LL}}$$

where $V_{LL}$ is the line-to-line voltage. The wiring, protective devices, and the SSR must all be rated for this current (see SSR selection).

**Example:** A 9 kW three-phase heater bank on 400 V line-to-line:

$$I_{line} = \frac{9000}{\sqrt{3}\times 400} \approx 13.0\ \text{A}$$

**Key Points**

- Total power equals warm-up power plus steady-state loss, plus a design margin.
- Insulation lowers steady-state load.
- Wire, fuses, and SSR ratings are all set by the heater current.

### Solid State Relay Fundamentals

#### What an SSR Is

An SSR has an **input (control) side**, an **isolation barrier**, and an **output (load) side**:

```mermaid
flowchart LR
    CTRL["Control signal: 3-32 V DC or 4-20 mA or 90-280 V AC"] --> IN["Input circuit: LED or driver"]
    IN --> ISO["Isolation: optocoupler or transformer"]
    ISO --> TRIG["Trigger circuit: zero-cross detect or random turn-on"]
    TRIG --> SW["Output switch: triac or anti-parallel SCRs"]
    SW --> LOAD["Heater load"]
    SNUB["Snubber network (RC)"] --- SW
    HS["Heat sink"] -. "removes conduction loss" .- SW
```

#### SSR vs. Electromechanical Relay (EMR) and Contactor

| Feature | SSR | EMR / contactor |
| --- | --- | --- |
| Moving parts | None | Contacts and coil armature |
| Switching life | Very high (not limited by contact wear) | Limited by contact wear and arcing |
| Switching speed | Fast (within one half-cycle for AC) | Slow (milliseconds, with bounce) |
| Acoustic noise | None | Clicking |
| Voltage drop when on | About 1 to 1.6 V for typical AC SSRs, causing heat | Very low |
| Heat generation | Significant at high current, needs heat sinking | Little |
| Leakage when off | Small leakage current through the snubber and semiconductor | None (air gap) |
| Failure mode | Commonly fails shorted (output stuck on), but can fail open | Contacts may weld shut or wear open |
| Isolation | Optical or magnetic, typically 2500 V to 4000 V AC input-to-output | Air gap and coil insulation |
| Cost | Higher for large currents | Lower for large currents |
| Overload tolerance | Low, semiconductor is sensitive to overcurrent | Higher |

The most important design consequence is that SSRs **dissipate heat** and often **fail shorted**, which for a heater means the heater could stay on continuously. This is why independent over-temperature protection is required (see Protection).

#### Output Switch Types

| Output type | Description | Typical use |
| --- | --- | --- |
| **AC output (triac or anti-parallel SCR)** | Switches AC loads | Resistive heaters on mains |
| **DC output (MOSFET or transistor)** | Switches DC loads | DC heaters, low-voltage heating |
| **Bidirectional AC/DC (MOSFET pair)** | Switches either | Low-voltage, low-leakage applications |

An AC SSR will not switch DC loads reliably because a thyristor does not turn off without a current zero. A DC SSR must not be used on AC.

#### Input (Control) Types

| Input type | Typical range | Notes |
| --- | --- | --- |
| **DC control** | 3–32 V DC | Common with PLC transistor outputs and temperature controller SSR drive outputs |
| **AC control** | 90–280 V AC | For switching from AC control circuits |
| **Analog control (4–20 mA, 0–10 V, potentiometer)** | Proportional output | Used with phase-angle or proportional power controllers |
| **Wide-range DC/AC** | Varies | Versatile |

A DC-input SSR LED requires a minimum current (a few mA) to turn on and has a drop-out voltage. A PLC output's leakage current when off could be large enough to keep a sensitive SSR input barely on, so check the datasheet's must-release voltage against PLC output leakage.

#### Switching Modes

**1. Random turn-on (instant-on):** The SSR turns on as soon as the control signal is applied, at any point in the AC cycle. It is suited to inductive loads (transformers, coils) where a controlled turn-on angle is not wanted, but can produce a turn-on current spike on resistive loads with high inrush, and more electrical noise.

**2. Zero-cross (zero-voltage turn-on):** After the control signal is applied, the SSR waits until the AC voltage next crosses near zero, then turns on. This minimizes inrush and electromagnetic interference for resistive loads. Zero-cross SSRs are the standard choice for heaters. The turn-on delay is up to half a cycle (up to about 8.3 ms at 60 Hz or 10 ms at 50 Hz). Turn-off occurs at the next current zero after the control signal is removed.

**3. Phase-angle control:** The thyristor is triggered at an adjustable delay angle $\alpha$ within each half-cycle, so only part of the half-cycle waveform is delivered to the load. This gives smooth, continuous power control (such as for fast-responding lamps or tight temperature loops) but generates more harmonics and electrical noise, lowers power factor, and requires a dedicated power controller or phase-angle SSR module.

For a resistive load under phase-angle control with delay angle $\alpha$ (in radians), the load RMS voltage is

$$V_{rms} = V_{in,rms}\sqrt{\frac{1}{\pi}\left(\pi - \alpha + \frac{\sin 2\alpha}{2}\right)}$$

and the power relative to full power is

$$\frac{P}{P_{full}} = \frac{1}{\pi}\left(\pi - \alpha + \frac{\sin 2\alpha}{2}\right)$$

At $\alpha = 0$ the output is full power, at $\alpha = \pi/2$ (90°) it is 50 %, and at $\alpha = \pi$ it is zero.

**4. Burst firing (zero-cross proportional / time proportioning):** Full cycles of AC are either passed or blocked in a repeating pattern, giving an average power set by the ratio of on-cycles to total cycles. Zero-cross SSRs are used to implement it, with the on/off pattern decided by the controller (see Time-Proportional Control).

| Mode | Smoothness of power | Electrical noise (EMI) | Typical heater use |
| --- | --- | --- | --- |
| Random turn-on | Depends on controller | Higher | Inductive loads |
| Zero-cross (on/off, burst) | Stepped by cycle | Low | Most resistive heaters |
| Phase-angle | Continuous | Higher, harmonics and flicker concerns | Fast, precise control, low-mass heaters |

#### Flicker and Harmonics

Rapid, large load changes on a shared supply cause voltage fluctuations that the eye sees as flicker in lights. Burst firing with long cycle times on large heaters can produce noticeable flicker, while shorter cycles or distributing heaters across phases and staggering their switching reduces it. Phase-angle control adds harmonic distortion. Utilities set emission limits (for example, standards such as IEC 61000-3-2, -3-3, -3-11, and -3-12 apply depending on equipment type and current), so large installations may require analysis or filtering.

**Key Points**

- SSRs have no moving parts but dissipate heat and typically fail shorted.
- Zero-cross SSRs are standard for resistive heaters, phase-angle control is used where smooth proportional power is needed.
- Use an AC-output SSR for AC loads and a DC-output SSR for DC loads, never the reverse.
- Check PLC output leakage against the SSR input's release voltage.

### SSR Selection and Derating

#### Selection Steps

```mermaid
flowchart TD
    A["Define the load: voltage, current, resistive or inductive, single or three-phase"] --> B["Choose output type: AC or DC"]
    B --> C["Choose switching mode: zero-cross, random, or phase-angle"]
    C --> D["Choose input control: DC, AC, or analog, check PLC compatibility"]
    D --> E["Calculate load current including inrush and margin"]
    E --> F["Pick rated current with derating for ambient and heat sink"]
    F --> G["Check voltage rating with margin over supply plus transients"]
    G --> H["Specify heat sink and mounting"]
    H --> I["Specify protection: fuse, over-temperature cutout, snubber or MOV"]
    I --> J["Verify isolation, approvals, and environment"]
```

#### Load Current and Voltage Margin

- **Current rating:** Choose an SSR whose rated load current, after thermal derating at the actual heat sink and ambient temperature, exceeds the heater current with margin. [Unverified] A common practice for resistive heaters is to select an SSR rated at least about 1.5 to 2 times the steady load current, and a higher factor for loads with high inrush. The actual factor must be justified using the derating curve and thermal calculation, not only a rule of thumb.
- **Voltage rating:** The SSR's rated operating voltage range must cover the supply, and the **peak repetitive blocking voltage** must exceed the peak of the supply plus expected transients. For a 400 V AC supply the peak is $400\sqrt{2} \approx 566$ V, so SSRs with 600 V or higher blocking (often 1200 V for 400–480 V systems) are used.

#### Inrush and Cold Resistance

Some heating element materials (such as certain tungsten, molybdenum, or PTC elements, and quartz IR lamps) have **low cold resistance**, producing high inrush current when switched on from cold. SSR surge ratings (the non-repetitive peak current, often stated as $I_{TSM}$ for a single cycle) must cover the inrush. Heaters with standard nichrome or FeCrAl wire have modest inrush.

For a resistance that rises from $R_{cold}$ to $R_{hot}$, the inrush current relative to steady current is approximately

$$\frac{I_{inrush}}{I_{steady}} \approx \frac{R_{hot}}{R_{cold}}$$

#### Surge Current Rating and $I^2t$

The SSR datasheet lists a one-cycle surge current and an $I^2t$ value for fuse coordination. To protect the SSR from short circuits, a **semiconductor (ultra-fast) fuse** with a clearing $I^2t$ lower than the SSR's rated $I^2t$ is used. Ordinary fuses or circuit breakers are too slow to protect semiconductors from a short circuit.

#### Power Dissipation in the SSR

An SSR dissipates heat because of the on-state voltage drop. A simplified estimate for an AC SSR is:

$$P_{loss} \approx V_{on} \cdot I_{load}$$

where $V_{on}$ is typically about 1 to 1.6 V for AC SSRs. A more accurate model for SCR-based output stages is $P_{loss} = V_{T0} \cdot I_{avg} + r_T \cdot I_{rms}^2$, using threshold voltage and slope resistance from the datasheet.

**Example:** A 25 A load with an SSR with $V_{on} \approx 1.2$ V:

$$P_{loss} \approx 1.2 \times 25 = 30\ \text{W}$$

That is 30 W of continuous heat from a small device, which is why a heat sink is essential at higher currents. A rule of thumb sometimes quoted is about 1 to 1.5 W per ampere for AC SSRs, consistent with this estimate.

#### Heat Sink Sizing

The junction (semiconductor) temperature must remain below the maximum allowed temperature (commonly in the range of 100 to 125 °C, per datasheet). Temperature rise path:

$$T_j = T_{amb} + P_{loss}\,(R_{\theta,jc} + R_{\theta,cs} + R_{\theta,sa})$$

where:

- $R_{\theta,jc}$ is junction-to-case thermal resistance (device),
- $R_{\theta,cs}$ is case-to-sink resistance (thermal compound and mounting),
- $R_{\theta,sa}$ is sink-to-ambient resistance (heat sink).

The required sink-to-ambient thermal resistance for a target $T_{j,max}$:

$$R_{\theta,sa} \le \frac{T_{j,max} - T_{amb}}{P_{loss}} - R_{\theta,jc} - R_{\theta,cs}$$

**Example:** $P_{loss} = 30$ W, $T_{amb} = 40$ °C, $T_{j,max}$ target of 100 °C (using margin below an absolute maximum), $R_{\theta,jc} = 0.5$ K/W, $R_{\theta,cs} = 0.2$ K/W:

$$R_{\theta,sa} \le \frac{100 - 40}{30} - 0.5 - 0.2 = 2.0 - 0.7 = 1.3\ \text{K/W}$$

A heat sink with a thermal resistance of 1.3 K/W or lower at the available airflow is needed. Many SSR datasheets give a **derating curve** (maximum load current versus ambient temperature for given heat sink conditions), which is often more convenient than recalculating.

**Practical heat sink rules:**

- Apply a thin, even layer of **thermal compound** or use a thermal pad, then fasten with the specified torque so the base is flat against the sink.
- Mount SSRs **vertically** with fins oriented for natural convection, and leave space for airflow.
- **Do not stack SSRs** tightly without accounting for mutual heating. Close spacing derates each unit.
- Use forced air (fan) or larger sinks in hot cabinets. Panel temperature near the SSR is often much higher than room temperature.
- Cabinet heat adds up: total SSR dissipation (watts) must be removed by the enclosure's ventilation or cooling.

#### Leakage Current and Snubber

When off, an AC SSR passes a small **off-state leakage current** (often a few mA) through its internal RC snubber and semiconductor. This is harmless to heaters in most cases but can:

- Keep a small neon lamp or high-impedance load energized.
- Give a false "voltage present" reading.
- Be dangerous to maintenance personnel who assume the heater is de-energized. **An SSR is not an isolating device**, so a mechanical disconnect must be used for isolation and lockout.

**Key Points**

- Select SSR current by thermal derating, not just nominal rating, and use margin.
- Use a semiconductor fuse for short-circuit protection.
- Size the heat sink from power dissipation, thermal resistances, and ambient temperature.
- An SSR does not provide electrical isolation when off, because it leaks and can fail shorted.

### Three-Phase Heater Wiring and SSR Arrangements

#### Common Configurations

| Configuration | Description | Notes |
| --- | --- | --- |
| **Single-phase** | One SSR in series with a single-phase heater | Simplest, load connected line-to-neutral or line-to-line |
| **Three-phase, three SSRs (full control)** | One SSR per phase conductor, heater in delta or star | Full control of all three phases |
| **Two SSRs (economy) on a three-phase delta/star load** | SSRs in two phases, third phase directly connected | Cheaper, but the heater is not fully isolated when "off" because one phase is always connected |
| **Three-phase SSR module** | Single package with multiple output stages and a single control input | Compact, common for heater banks |
| **Phase-angle controller** | Three-phase power controller with firing circuit | Fast, smooth control |

For a star (wye) load without neutral, switching only two phases may still work for balanced loads, but the unswitched phase still has voltage on the heater terminals. For safety and fault clarity, switching all conductors that carry current is preferred wherever possible.

#### Balanced Loading

Distribute heater zones evenly across the three phases so line currents are balanced, which reduces neutral current and cable sizing and avoids phase imbalance on the supply. When many single-phase zones are used, assign them to phases A, B, and C in rotation.

#### Delta vs. Star and SSR Rating

- In a **delta** heater, the SSR carries line current but the element carries phase current ($I_{phase} = I_{line}/\sqrt{3}$ for balanced loads).
- For **star**, line current equals phase current.

Always base the SSR current rating on the **current flowing through the SSR**, which is the line current in a standard three-SSR arrangement. Voltage across the SSR in the off state for a delta load is line-to-line voltage.

#### Example: Three-Phase Heater

**Requirement:** A 12 kW heater bank on 400 V line-to-line, star-connected, controlled by three SSRs.

$$I_{line} = \frac{12\,000}{\sqrt{3}\times 400} \approx 17.3\ \text{A}$$

**SSR selection:** A 17.3 A load with a margin suggests an SSR rated for 40 A to 50 A (depending on the derating curve and heat sink), with blocking voltage at least 1200 V, an ultra-fast semiconductor fuse per phase, and a heat sink sized for about $17.3 \times 1.2 \approx 21$ W per SSR.

### Control Strategies

#### On/Off (Thermostat) Control

The heater is on below a setpoint and off above it, with a **hysteresis (differential)** band to prevent rapid cycling:

```plaintext
|--[ Temp < (SP - Hyst/2) ]--[ /Over_Temp ]--[ Enable ]---( Heater_On )--|
|--[ Temp > (SP + Hyst/2) ]------------------------------( Heater_Off )--|
```

On/off control is simple and acceptable for large thermal masses, but produces temperature swings and, with an SSR, avoids the SSR's advantage of fast switching. With an EMR, hysteresis is needed to limit contact wear.

#### Time-Proportional (Slow PWM) Control

A PID loop produces an output of 0–100 %, converted into an on/off duty over a fixed **cycle time**:

$$t_{on} = \frac{OUT\%}{100}\, T_{cycle} \qquad t_{off} = T_{cycle} - t_{on}$$

**Example:** With $T_{cycle} = 2$ s and a PID output of 35 %: $t_{on} = 0.7$ s, $t_{off} = 1.3$ s.

Cycle time selection:

- It must be **short compared to the thermal time constant** of the process, so the temperature does not ripple visibly.
- It must be **long enough** for the SSR/zero-cross behavior to be clean. With a zero-cross SSR, the effective resolution is one half-cycle (or one full cycle), and with a 50 Hz supply a 1 s cycle time gives 50 full cycles, so 2 % resolution.
- With an EMR or contactor, use a longer cycle time (often 10 to 30 s or more) to limit wear. An SSR allows cycle times of 1 s or less.

[Inference] Shorter cycle times generally improve control smoothness but increase the number of switching events and flicker risk, so the right choice trades off process dynamics against supply disturbance and the PLC's output update rate.

#### Burst-Fire Resolution

With a zero-cross SSR and mains frequency $f$, the minimum power step per cycle for a burst window of $N$ cycles:

$$\Delta P = \frac{100}{N}\ \%$$

**Example:** A 50-cycle window at 50 Hz (1 s) gives 2 % steps, a 100-cycle window gives 1 % steps.

#### Phase-Angle Control

A phase-angle controller or SSR module accepts a 4–20 mA, 0–10 V, or potentiometer command and adjusts firing angle. It provides smooth power, suited to low-mass heaters and fast processes, but introduces harmonics, requires attention to power factor and EMC, and often requires a **current limit** or soft-start feature. It is best matched to resistive loads, and transformer-coupled loads need specific controller types.

#### PID Temperature Control

A PID loop adjusts heater power to reach and hold a setpoint:

$$u(t) = K_p\,e(t) + K_i\int e(t)\,dt + K_d\,\frac{de(t)}{dt}$$

where $e(t) = SP - PV$. Heating processes commonly have significant **dead time** and **thermal lag**, and are often asymmetric (heating is powered, cooling is passive and slow). Practical considerations:

- Limit the PID output to 0–100 % and use **anti-windup**, so that the integral term does not accumulate during warm-up when the heater is at full power.
- Use **autotuning** (relay feedback or step test) from the controller or PLC, then verify performance.
- Set a **sample time** appropriate to the thermal time constant, as slow processes do not need fast sampling.
- Use **derivative filtering** or reduce derivative action when the temperature signal is noisy.
- For some systems, **heat/cool control** uses separate outputs (heater plus fan, valve, or chiller) with a split-range strategy.
- **Cascade control** (for example, an outer loop on product temperature and an inner loop on heater or jacket temperature) improves rejection of disturbances in large systems.

#### Soft Start and Ramp/Soak

- **Soft start** limits power during warm-up of heaters that must be dried out first (for example, MgO insulation absorbs moisture in storage, and applying full power to a wet heater can cause insulation failure).
- **Ramp/soak profiles** raise temperature at a controlled rate, hold for a time, then ramp again, which is used in curing, annealing, and sintering.

Maximum heating rate for a process of heat capacity $C$ (J/K) and heater power $P$:

$$\frac{dT}{dt} \approx \frac{P - P_{loss}}{C}$$

#### Multi-Zone Control

Extruder barrels and molds use several zones with independent loops. Considerations:

- Stagger heater switching in time (avoid all zones switching at the same instant) to reduce supply disturbance.
- Allow **thermal coupling** between neighboring zones, which can cause interaction and affect tuning.
- Provide per-zone alarms (high, low, deviation, heater current).

### PLC Interfaces

#### Signals Between PLC and SSR/Heater

| Signal | Direction | Typical form |
| --- | --- | --- |
| Heater command (on/off or PWM) | PLC to SSR | Transistor digital output (24 V DC) driving a DC-input SSR |
| Proportional command | PLC to power controller | 4–20 mA or 0–10 V analog output |
| Temperature measurement | Sensor to PLC | Thermocouple, RTD (Pt100), or thermistor input module, or transmitter |
| Heater current | Current transformer or monitor to PLC | Analog input or discrete alarm |
| Over-temperature alarm | Independent limit controller to PLC | Discrete input |
| Contactor feedback | Aux contact to PLC | Discrete input |
| Fuse or breaker status | Auxiliary contact to PLC | Discrete input |
| SSR fault status (smart SSR) | SSR to PLC | Discrete input or digital communication |

#### Driving an SSR from a PLC Output

- A DC-input SSR is commonly wired to a **transistor (sourcing or sinking) PLC output**. Verify the output's voltage and current against the SSR input requirements, including the **must-turn-on voltage** and **must-release voltage**.
- Relay PLC outputs have contact life limits and slow response, so they are poorly suited to fast PWM driving of SSRs.
- A PLC output used for **PWM time-proportioning** needs adequate output update speed and, often, a dedicated PWM or pulse-train function for accurate timing at short cycle times. Software timing based on the scan cycle yields coarse resolution if the scan is slow.

Check resolution of software PWM: if the scan time is $t_{scan}$ and the cycle time is $T_{cycle}$, the smallest on-time step is about $t_{scan}$, so the duty resolution is

$$\Delta D \approx \frac{t_{scan}}{T_{cycle}} \times 100\ \%$$

**Example:** A 20 ms scan with a 2 s cycle gives about 1 % duty resolution.

#### Temperature Input Considerations

- **Thermocouples** need the right type (J, K, T, etc.), correct extension wire, and **cold junction compensation**. They are prone to noise near SSR-switched heaters, so use shielded twisted pair and keep sensor wiring separate from power wiring.
- **RTDs (Pt100)** are more accurate and stable, with 3-wire or 4-wire connections to compensate for lead resistance.
- Sensor placement matters greatly: put the sensor near the heated surface or in the process where it represents what must be controlled, and avoid placing it directly on a heater sheath (which reads far hotter than the product).
- A **broken sensor** (open thermocouple) must drive the output to a safe state, normally heater off (upscale or downscale burnout behavior configured accordingly).

#### Structured Text Example: Time-Proportional Output

```plaintext
// PID_Out in 0.0 to 100.0 %, Cycle_Time_ms is the PWM period
Cycle_Timer(IN := TRUE, PT := Cycle_Time);        // free-running timer
Duty_ms := REAL_TO_TIME(PID_Out / 100.0 * TIME_TO_REAL(Cycle_Time));

IF Heater_Enable AND NOT Over_Temp_Trip AND NOT Sensor_Fault THEN
    SSR_Out := (Cycle_Timer.ET < Duty_ms);
ELSE
    SSR_Out := FALSE;
END_IF;

IF Cycle_Timer.Q THEN
    Cycle_Timer(IN := FALSE);   // restart the cycle
END_IF;
```

This is a concept sketch. Time-conversion functions and timer behavior differ between PLC platforms, so a vendor-supplied PWM or time-proportional block is preferable where available.

#### Alarms Commonly Programmed

| Alarm | Condition | Typical action |
| --- | --- | --- |
| High temperature | PV above a limit | Alarm, then trip heater |
| Low temperature | PV below a limit after warm-up time | Alarm (possible heater failure) |
| Deviation | $|SP - PV|$ above a band for a delay time | Alarm |
| Sensor break | Open or out-of-range input | Heater off, alarm |
| Heater current low | Current below expected while commanded on | Alarm: burned-out element, blown fuse, failed SSR |
| Heater current high or current with command off | Current flowing when output is off | Alarm: SSR shorted |
| Warm-up timeout | Setpoint not reached within expected time | Alarm |

### Protection and Fault Detection

#### Independent Over-Temperature Protection

Because an SSR typically fails shorted, **the PLC program alone must not be the only protection** against runaway heating. Add independent, hardwired protection:

- A separate **over-temperature (high-limit) controller** or thermostat with its own sensor, which opens a **contactor in series** with the heater supply when the limit is exceeded.
- A **manual-reset** limit device where required, so the heater does not restart automatically after a trip.
- **Thermal cutouts** or **fusible links** on the equipment where applicable.

```plaintext
Supply --> [Fuse/Breaker] --> [Isolating contactor K1 (opened by high-limit)] --> [Semiconductor fuse] --> [SSR] --> Heater
                                                 ^
                                  Independent high-limit controller + separate sensor
```

Using both an SSR for fast regulation and a contactor for safety isolation is a common arrangement. The contactor is opened by the high-limit device and by the emergency stop, and is not used for regular switching, so it is not worn by cycling.

[Inference] Hardwired high-limit protection with its own sensor reduces the chance that a single failed component (for example, a shorted SSR together with a faulty control sensor) leads to an uncontrolled heat-up, because the two protective paths do not share a common failure.

#### Other Protections

| Hazard | Typical protection |
| --- | --- |
| **Short circuit** | Semiconductor (ultra-fast) fuses, properly rated breakers |
| **Overcurrent** | Fuses, current monitoring |
| **Overvoltage and surges** | MOV across SSR output, transient suppressor |
| **dV/dt false turn-on** | RC snubber (often built in), check datasheet for dV/dt rating |
| **SSR overheating** | Heat sink, thermal switch on heat sink, fan monitoring |
| **Low liquid level (immersion heaters)** | Level switch interlock that disables the heater and opens the contactor |
| **No airflow (duct heaters)** | Airflow switch and pressure switch interlock, plus a fan run-on after heater shutoff to remove residual heat |
| **Dry-fire of heater** | Level, flow, or temperature interlocks |
| **Ground fault** | Residual-current device (RCD/GFCI) or ground-fault protection suited to heater leakage (heaters with absorbed moisture have higher leakage) |
| **Loss of phase** | Phase monitoring relay |
| **Element failure** | Current monitoring per zone |

#### Heater Current Monitoring

A **current transformer (CT)** or smart current monitor detects:

- **Low current** when the heater is commanded on: broken element, blown fuse, open SSR, or loose connection.
- **Current when commanded off**: shorted SSR (stuck on).

```plaintext
|--[ SSR_Cmd ]--[ Current_A < Min_Expected_A ]--[ TON T_Low PT=2s ]--|
|--[ T_Low.DN ]---------------------------------------------( Alarm_Heater_Open )--|

|--[ /SSR_Cmd ]--[ Current_A > Leak_Thresh_A ]--[ TON T_Stuck PT=2s ]--|
|--[ T_Stuck.DN ]--------------------------------------------( Alarm_SSR_Shorted )--|
```

The thresholds and delays must allow for burst-fire pulsing, where current is legitimately present for only part of the time, so the monitoring logic should account for the commanded duty or use a monitor designed for burst-fire waveforms.

#### Fault Behavior of SSRs

- **Shorted failure** (continuous conduction) is the typical failure under overcurrent, over-temperature, or surge, and is the dominant hazard.
- **Open failure** is possible under some conditions, such as input circuit damage.
- A **smart SSR** may add on-board temperature sensing, current sensing, and diagnostic output, which helps early warning. Available features differ by manufacturer.

### Safety Considerations

- **Isolation and lockout:** an SSR is never an isolating device. Use a mechanical disconnect or contactor with lockout/tagout, and verify de-energization with a meter before work. Residual voltage from leakage current and heater thermal energy remain hazards.
- **Hot surfaces:** heaters and enclosures can cause burns long after power is removed. Provide guards, warning labels, and cooldown procedures.
- **Fire hazard:** overheated heaters, damaged insulation, or flammable materials near heaters can start a fire. Use high-limit protection, keep combustibles clear, and follow applicable codes.
- **Electric shock:** heater terminals carry full line voltage. Provide covers, correct earthing (grounding), and ground-fault protection suited to the installation. Moisture can be absorbed into MgO insulation of idle heaters, so they may leak current, which is why drying procedures with reduced power may be needed.
- **Arc and short-circuit energy:** semiconductor fuses and correctly rated breakers limit fault energy. SSR enclosures should be rated for the available fault current.
- **Pressure vessels and liquids:** heated liquids can boil, build pressure, or flash. Use relief devices, level, temperature, and pressure interlocks as the design requires.
- **Safety functions:** a standard PLC and standard SSR are not a certified safety function. Where heating is part of a safety function, use certified components, safety-rated temperature limiters, and architectures meeting the required performance level (ISO 13849-1) or SIL (IEC 62061, IEC 61508). Industrial heating equipment is also covered by specific standards (for example, IEC 60519 and EN 746 for industrial thermoprocessing equipment and NFPA 86 for ovens and furnaces in the United States, depending on application), so applicable standards should be identified.
- **Hazardous areas:** use heaters, SSR enclosures, and wiring certified for the classified area.
- **Heater element aging:** elements lose resistance stability over time, so periodic checks matter.

**Key Points**

- Provide independent, hardwired high-limit protection with its own sensor, since SSRs usually fail shorted.
- An SSR does not isolate, so use a mechanical disconnect and lockout before maintenance.
- Monitor heater current to detect open elements and shorted SSRs.
- Identify applicable heating equipment standards for the specific installation.

### Installation and Wiring

#### Panel Layout

- Mount SSRs on a **heat sink** or metal panel, with spacing and vertical orientation according to the datasheet.
- Keep **heat-producing** devices (SSRs, power resistors) away from temperature-sensitive components such as controllers and PLC modules, or separate them with ventilation.
- Provide **enclosure ventilation or cooling** sized for total power dissipation:

$$P_{dissipated,total} = \sum P_{loss,SSR} + \sum P_{loss,other}$$

- Keep **power wiring** (heater circuits) separated from thermocouple, RTD, and signal wiring, crossing at right angles where unavoidable.
- Use **shielded cable** for thermocouples and RTDs, grounded at one end according to practice, and **thermocouple extension wire** of the matching type through to the input terminals.
- Use **ferrules** and correct torque on SSR and fuse terminals. Loose power terminals overheat and are a frequent cause of failures.

#### Wire Sizing

Select conductors by current, ambient temperature, grouping, and insulation rating, following the local electrical code. Heater terminals can run hot, so use high-temperature insulated wire (such as silicone, fiberglass, or mica-insulated leads) near the heater, and keep PVC insulation away from hot parts.

#### Voltage Drop and Supply Quality

For heaters, a drop of supply voltage reduces power with the square law, so the supply should be stable. Check cable voltage drop on long runs and consider supply variations when sizing for the worst-case low line.

#### Grounding and EMC

- Bond heater sheaths, frames, and metallic enclosures to protective earth.
- Zero-cross SSRs generate little EMI. Phase-angle control needs mains filters and attention to cable routing and shielding.
- Noise on thermocouple inputs can come from SSR switching, so verify the measured temperature remains stable while the heater cycles.

### Commissioning

1. **Visual and mechanical checks:** heater mounting and clamping (band heaters tight, cartridges seated in tight-fit holes), insulation present, sensor installed in the correct position, SSR mounted on heat sink with thermal compound.
2. **Electrical checks:** insulation resistance (megger) test of each heater to earth according to the manufacturer's guidance, heater resistance versus nameplate ($R = V^2/P$), correct wiring and phasing, fuse ratings.
3. **Dry-out:** for heaters stored in humid conditions, apply reduced power (or a ramp) before full power if the manufacturer advises.
4. **Verify sensor operation:** simulate or check input type, cold junction compensation, and burnout direction. Confirm that a disconnected sensor turns the heater off.
5. **Test protective devices:** verify the high-limit controller trips at its setpoint, opens the contactor, and requires reset as designed. Test level, flow, and airflow interlocks.
6. **SSR function test:** with a meter or CT, confirm the SSR switches the heater on and off, and that there is no current with the command off.
7. **Thermal check of SSRs:** after running at load, measure heat sink temperature and compare to design values.
8. **Autotune and verify PID:** run autotune if appropriate, then check overshoot, settling time, and steady-state stability.
9. **Alarm tests:** test high, low, deviation, sensor break, and heater current alarms.
10. **Record baselines:** heater current for each zone, time to reach setpoint, heat sink temperatures, and steady-state duty cycle.

### Worked Examples

#### Example 1: Heater Resistance and Power Check

**Requirement:** A 230 V heater is rated 2 kW. Find its resistance and the power if the supply is 207 V (−10 %).

$$R = \frac{V^2}{P} = \frac{230^2}{2000} = 26.45\ \Omega$$



$$P_{207} = \frac{207^2}{26.45} \approx 1620\ \text{W}$$

**Output:** The heater delivers about 1.62 kW at 207 V, which is 81 % of rated power, confirming the square-law effect.

#### Example 2: SSR Current Selection and Heat Sink

**Requirement:** A single-phase 230 V, 6 kW resistive heater is switched by a zero-cross SSR in a cabinet at 45 °C ambient.

$$I = \frac{6000}{230} \approx 26.1\ \text{A}$$

With a selection factor of 1.5 on the load current, a rated current of about 40 A is a starting point:

$$I_{rated} \ge 1.5 \times 26.1 \approx 39\ \text{A}$$

Select a 40 A or 50 A SSR (blocking voltage at least 600 V for 230 V supply) and check the derating curve at 45 °C with the intended heat sink.

SSR dissipation:

$$P_{loss} \approx 1.2 \times 26.1 \approx 31\ \text{W}$$

Required heat sink with $T_{j,max}$ target of 100 °C, $R_{\theta,jc} = 0.4$ K/W and $R_{\theta,cs} = 0.2$ K/W:

$$R_{\theta,sa} \le \frac{100 - 45}{31} - 0.4 - 0.2 \approx 1.77 - 0.6 = 1.17\ \text{K/W}$$

**Output:** A heat sink of about 1.1 K/W or lower is needed at the available airflow, or a fan-cooled sink. Add an ultra-fast fuse sized to the SSR's $I^2t$ rating and an independent high-limit contactor.

#### Example 3: Three-Phase Bank with Staggered Zones

**Requirement:** Nine band heaters of 1 kW each (230 V) on a 400 V three-phase supply with neutral, distributed three per phase.

Load per phase:

$$P_{phase} = 3 \times 1000 = 3000\ \text{W}$$



$$I_{phase} = \frac{3000}{230} \approx 13.0\ \text{A (all three on)}$$

**Output:** Balanced loading of 13 A per phase, with an SSR per heater (each carrying $1000/230 \approx 4.3$ A) or one SSR per group of three on the same phase. Stagger the cycle start times of zones within each phase so that inrush and switching events do not coincide, and monitor each zone's current for open elements.

#### Example 4: Burst-Fire Resolution and Cycle Time

**Requirement:** A 50 Hz supply, zero-cross SSR, and PID output of 37.5 %. The designer chooses a 1 s time-proportioning window.

$$N = 50\ \text{cycles per window}$$



$$\text{On cycles} = 0.375 \times 50 = 18.75 \approx 19\ \text{cycles}$$



$$\text{Actual duty} = \frac{19}{50} = 38\ \%$$

**Output:** The achieved power is 38 % (error 0.5 %), which is acceptable. A 2 s window would give 1 % steps if finer resolution is needed, at the cost of slower power updates, which matters only for fast processes.

#### Example 5: Warm-Up Time and Sizing

**Requirement:** A 40 kg aluminum block ($c \approx 900$ J/(kg·K)) must be heated from 20 °C to 200 °C. Available heater power is 3 kW. Estimate warm-up time ignoring losses.

$$Q = 40 \times 900 \times 180 = 6.48\ \text{MJ}$$



$$t = \frac{6.48 \times 10^6}{3000} = 2160\ \text{s} = 36\ \text{min}$$

**Output:** About 36 minutes without losses. With losses averaging, say, 0.5 kW, the net heating power is 2.5 kW and the time is $6.48\times10^6/2500 = 2592$ s, or about 43 minutes. Use this value to set the warm-up timeout alarm with margin.

#### Example 6: Detecting a Shorted SSR

**Observation:** The PLC output for a heater is off, but the CT reads 12 A and the temperature keeps rising.

**Reasoning:** Current flowing with the command off indicates the SSR output has failed shorted. The control program cannot turn the heater off through the SSR.

**Actions:**

1. The independent high-limit controller should open the isolating contactor. Verify that it did.
2. If it did not, trip the supply with the main disconnect, then lock out and tag out.
3. Replace the SSR and check the heat sink, thermal compound, and torque, and measure the heater current for overload.
4. Review fuse sizing and the derating cause (undersized SSR, poor heat sinking, surge, or overcurrent).

**Output:** Independent protection limits the damage, and the root cause (often thermal) is corrected rather than only swapping the part.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Heater never turns on | No supply, open fuse, SSR input not driven, wrong control polarity, open element, high-limit tripped, interlock open | Check supply, fuse, SSR input voltage, LED, limit device status, heater resistance |
| Heater always on (output stuck on) | Shorted SSR, wrong command logic, control signal leakage holding the SSR on | Measure current with command off, disconnect control signal, check PLC output leakage |
| SSR overheats or thermally trips | Inadequate heat sink, poor thermal contact, high ambient, load current above derated rating, stacked SSRs | Check heat sink size, compound, torque, temperature, load current |
| SSR fails repeatedly | Undersized rating, surges, short circuits, incorrect fuse, inductive load with wrong SSR type, insufficient snubber | Review ratings, fusing, load type, transient protection |
| Heater not reaching temperature | Low supply voltage, partially failed element, wrong sizing, sensor misplaced, excessive loss, SSR limiting | Measure voltage and current, compare to nameplate, review heat balance, check sensor |
| Temperature overshoots | Poor PID tuning, no anti-windup, oversized heater, sensor lag or placement | Retune, check anti-windup, check sensor position |
| Temperature oscillates | PID too aggressive, cycle time too long, deadband too small, sensor lag | Retune, shorten cycle time, filter signal |
| Noisy or erratic temperature reading | Interference from power wiring, unshielded cable, ground loop, poor connections, wrong thermocouple type | Check shielding, routing, grounding, input type configuration |
| Heater current low with command on | Burned-out zone element, loose terminal, blown fuse, SSR partly failed | Measure each element resistance, check terminals and fuse |
| Heater trips ground-fault device | Moisture in heater insulation, damaged insulation, contamination | Megger test, dry out heater, replace if insulation fails |
| Flicker in lighting | Large burst-fire loads with long cycles on the same supply | Shorten cycle time, stagger zones, balance phases, consult utility requirements |
| SSR LED on, heater does not switch | Output side failed open, missing load supply, loose connection | Check load voltage across SSR and wiring |
| Heater turns on with command off slightly (glow, low heat) | Leakage through the SSR snubber affecting a high-impedance load | Add a bleeder load or select an SSR with lower leakage |
| Hot spots or short element life | Loose-fitting cartridge or band, excessive watt density, contamination | Check fit and clamping, verify watt density, clean |
| High-limit trips frequently | Setpoint too close to limit, sensor placement difference, genuine overheating | Review limit setpoint margin, sensor location, root cause of overheating |
| Contactor chatters or welds | Used for regular switching, undersized, wrong coil voltage | Use SSR for regulation, contactor only for isolation, check ratings |

### Maintenance

| Task | Reason |
| --- | --- |
| Check and re-torque power terminals | Loose terminals overheat and cause failures |
| Inspect SSR heat sinks, clean fins, check fan | Dust blocks airflow and raises temperature |
| Reapply thermal compound when replacing SSRs | Maintains thermal contact |
| Measure heater current and resistance periodically | Detects element degradation |
| Megger test heaters, especially after idle periods | Detects insulation moisture or damage |
| Test high-limit devices and interlocks | Confirms protective functions work |
| Check thermocouple and RTD condition and calibration | Prevents control errors |
| Inspect band and cartridge heater fit | Loose heaters overheat and fail |
| Review heater current and duty cycle trends | Early detection of aging and fouling |
| Remove scale or deposits from immersion heaters | Scale raises sheath temperature and shortens life |
| Verify enclosure cooling and filters | Maintains the thermal margin of electronics |

### Checkpoint

Try these before moving on. Answers follow.

1. A 3 kW heater is rated for 230 V. What is its resistance, and what power does it produce at 200 V?
2. Why is a zero-cross SSR preferred for resistive heaters?
3. Why can an SSR not be treated as an isolating device?
4. An SSR carries 20 A and has an on-state drop of about 1.2 V. How much heat does it dissipate?
5. Why is an independent over-temperature device required in addition to the PLC program?
6. With a 50 Hz supply and a 2 s burst-fire window, what is the power resolution?

**Answers**

1. $R = 230^2/3000 \approx 17.6\ \Omega$. At 200 V, $P = 200^2/17.6 \approx 2268\ \text{W}$ (about 76 % of rated).
2. It turns on near the zero crossing of the voltage, which minimizes inrush current and electromagnetic interference.
3. It leaks a small current when off and often fails shorted, so the heater can remain energized or hazardous. A mechanical disconnect is needed for isolation.
4. $P \approx 1.2 \times 20 = 24\ \text{W}$.
5. SSRs commonly fail shorted, so the PLC cannot turn the heater off through that path. A separate limit device with its own sensor and a series contactor protects against runaway heating.
6. The window has 100 cycles (50 Hz × 2 s), so the step is $100/100 = 1\ \%$.

### Practical Selection Checklist

- **Heater:** type, geometry, voltage, power, watt density limit for the medium, sheath material, and heating-up time requirement.
- **Heat balance:** warm-up power, steady-state loss, design margin, and voltage tolerance.
- **SSR type:** AC or DC output, zero-cross or random or phase-angle mode, input control range matching the PLC.
- **SSR rating:** load current after derating, blocking voltage, surge current and $I^2t$, and inrush from cold resistance.
- **Thermal design:** SSR dissipation, heat sink thermal resistance, ambient temperature, airflow, and cabinet cooling.
- **Wiring:** single- or three-phase arrangement, balanced loading, conductor and terminal ratings, and high-temperature wire near the heater.
- **Control:** PID tuning approach, time-proportioning cycle time, anti-windup, soft start, and zone staggering.
- **Sensing:** thermocouple or RTD type, placement, shielding, and burnout behavior.
- **Protection:** semiconductor fuses, independent high-limit with series contactor, level and flow interlocks, ground-fault protection, and current monitoring.
- **EMC and supply quality:** flicker and harmonics limits, filtering for phase-angle control.
- **Safety:** isolation and lockout, hot-surface and fire protection, applicable heating equipment standards, and safety-rated functions where required.
- **Lifecycle:** heater aging, spare parts, diagnostics, and maintenance access.

**Conclusion**

Heaters and solid state relays form a compact, fast, and quiet power control chain, but they demand careful attention to heat, protection, and failure behavior. Reliable PLC heating control starts with sizing the heater from the real heat balance and watt density limits, then selecting an SSR by thermally derated current, voltage, and surge ratings and mounting it on an adequate heat sink. Zero-cross burst or time-proportional control suits most resistive heaters, phase-angle control gives smoother power at the cost of noise and harmonics, and a well-tuned PID loop with anti-windup and sound sensor placement holds temperature steadily. Because SSRs typically fail shorted and do not isolate, independent hardwired high-limit protection with a series contactor, semiconductor fuses, current monitoring, and proper lockout practice are essential. Commissioning baselines and trend monitoring of current, duty cycle, and heat sink temperature support dependable long-term operation.

**Related Topics**

- Temperature sensors: thermocouples and RTDs
- PID control and loop tuning
- Temperature controllers and limit controllers
- Contactors and motor starters
- Fuses and semiconductor protection
- Thermal management and enclosure cooling
- Power factor, harmonics, and flicker
- Analog and PWM output modules
- Safety relays and safety-rated temperature limiters
- Industrial heating standards (such as IEC 60519, EN 746, and NFPA 86)