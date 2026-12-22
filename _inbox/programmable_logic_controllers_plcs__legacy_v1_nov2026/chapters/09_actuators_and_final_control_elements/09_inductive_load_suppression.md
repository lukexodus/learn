## Inductive Load Suppression

### Overview

**Inductive load suppression** is the practice of adding a protective component across, or in the current path of, a coil-type load so the stored magnetic energy has a safe place to go when the PLC output switches off. Relay and contactor coils, solenoid valves, brakes, clutches, small motors, and horn coils are all inductive loads. When current through an inductor is interrupted, the inductor generates a voltage transient. Without a controlled discharge path, that transient stresses the PLC output, erodes relay contacts, and radiates electrical noise that disturbs inputs, analog signals, and communications.

Suppression sits between the PLC output and the load as a passive protection layer. It is cheap, but it directly determines output module life, contact life, EMC behavior, and the drop-out time of the actuator.

**Key Points**

- An inductor resists sudden current change, so opening the circuit forces the voltage across the coil to whatever value is needed to keep current flowing.
- The energy to be absorbed is $\frac{1}{2}LI^2$. It must be dissipated in a suppressor, in the load, or in the output device.
- DC coils are normally suppressed with a flyback diode (optionally with a zener or resistor to speed drop-out).
- AC coils are suppressed with an RC snubber, a varistor (MOV), or a bidirectional TVS. A simple diode cannot be used on AC.
- Every suppression method trades protection against drop-out delay, leakage current, or component stress.
- Place the suppressor physically at the coil terminals, with short leads.

### Fundamentals of Inductive Switching

#### Governing Equations

The voltage across an ideal inductor is:

$$v_L=L\frac{di}{dt}$$

When a switch interrupts current in a very short time, $di/dt$ is large and negative, so $v_L$ becomes large in the polarity that tries to keep current flowing.

The magnetic energy stored in the coil at the moment of switch-off is:

$$E=\frac{1}{2}LI^2$$

The coil's electrical time constant, which governs how quickly current rises or falls through a resistive path, is:

$$\tau=\frac{L}{R}$$

where $L$ is inductance (H) and $R$ is the total series resistance of the discharge loop (Ω).

**Example (assumed values for illustration):** A 24 VDC solenoid valve rated 8 W has a coil resistance and current of:

$$I_0=\frac{P}{V}=\frac{8}{24}\approx0.333\ \text{A}$$



$$R=\frac{V}{I_0}=\frac{24}{0.333}=72\ \Omega$$

Assume the coil inductance is $L=0.15$ H. Actual inductance varies widely by coil design and plunger position, so measure it with an LCR meter or take it from the manufacturer's data when available. The stored energy is:

$$E=\frac{1}{2}(0.15)(0.333)^2\approx8.3\ \text{mJ}$$

and the natural time constant is:

$$\tau=\frac{0.15}{72}\approx2.08\ \text{ms}$$

An energy of 8.3 mJ looks tiny, but it is released in microseconds to a few milliseconds. The result is a very high instantaneous power and a voltage that can reach hundreds of volts at the switching element.

#### What Happens at Switch-Off Without Suppression

| Switching Element | Unsuppressed Behavior |
| --- | --- |
| Transistor output (sinking or sourcing) | The voltage across the transistor rises until it hits the device's internal clamp or avalanche breakdown. Repeated avalanche events degrade or destroy the output [outcome depends on the module's internal protection and energy rating]. |
| Relay contact (DC load) | An arc forms as contacts separate. DC arcs do not extinguish at a zero crossing, so contact erosion, welding, and transfer of material are more severe than for AC. |
| Relay contact (AC load) | Arcing occurs on opening and can re-strike. The arc extinguishes more easily than DC but still erodes contacts and creates broadband noise. |
| Triac output | The voltage transient and its rate of rise (dv/dt) can exceed the triac's repetitive peak or commutating dv/dt rating, causing false turn-on or damage. |

Arcs between common contact metals can sustain above roughly 10–15 V and a few hundred milliamps [approximate, material dependent]. A 24 V coil switching a few hundred milliamps is therefore in the range where arcing is possible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Flyback Diode Current Path on a Sinking Output (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Flyback Diode Current Path on a Sinking Output (svg_diagram)</text>
<line x1="70" y1="70" x2="400" y2="70" stroke="#222222" stroke-width="2" />
<text x="20" y="75" font-size="13" fill="#222222">+24 V</text>
<line x1="70" y1="330" x2="400" y2="330" stroke="#222222" stroke-width="2" />
<text x="28" y="335" font-size="13" fill="#222222">0 V</text>
<line x1="140" y1="70" x2="140" y2="120" stroke="#222222" stroke-width="2" />
<rect x="120" y="120" width="40" height="80" fill="#fff8e1" stroke="#222222" stroke-width="2" />
<text x="140" y="165" text-anchor="middle" font-size="13" fill="#222222">Coil</text>
<line x1="140" y1="200" x2="140" y2="240" stroke="#222222" stroke-width="2" />
<circle cx="140" cy="240" r="4" fill="#222222" />
<text x="95" y="244" font-size="12" fill="#222222">Node</text>
<line x1="140" y1="240" x2="320" y2="240" stroke="#222222" stroke-width="2" />
<line x1="320" y1="70" x2="320" y2="120" stroke="#222222" stroke-width="2" />
<line x1="304" y1="120" x2="336" y2="120" stroke="#222222" stroke-width="3" />
<polygon points="320,120 304,155 336,155" fill="#e0e0e0" stroke="#222222" stroke-width="2" />
<line x1="320" y1="155" x2="320" y2="240" stroke="#222222" stroke-width="2" />
<text x="345" y="143" font-size="13" fill="#222222">Flyback diode</text>
<text x="345" y="159" font-size="11" fill="#555555">(cathode to +24 V)</text>
<line x1="140" y1="240" x2="140" y2="262" stroke="#222222" stroke-width="2" />
<rect x="115" y="262" width="50" height="36" fill="#e3f2fd" stroke="#222222" stroke-width="2" />
<text x="140" y="285" text-anchor="middle" font-size="12" fill="#222222">Q</text>
<line x1="140" y1="298" x2="140" y2="330" stroke="#222222" stroke-width="2" />
<text x="175" y="285" font-size="11" fill="#555555">PLC sinking output</text>
<line x1="110" y1="90" x2="110" y2="222" stroke="#1976d2" stroke-width="3" marker-end="url(#arrBlue)" />
<text x="20" y="150" font-size="12" fill="#1976d2">Q on:</text>
<text x="20" y="165" font-size="12" fill="#1976d2">coil current</text>
<path d="M 188 225 L 290 225 L 290 100 L 200 100 L 200 105" fill="none" stroke="#d32f2f" stroke-width="3" stroke-dasharray="7,4" marker-end="url(#arrRed)" />
<text x="205" y="210" font-size="12" fill="#d32f2f">Q off: current</text>
<text x="205" y="225" font-size="12" fill="#d32f2f">circulates via diode</text>
<text x="350" y="300" font-size="12" fill="#222222">Node is clamped near +24 V + Vf (about 24.7 V).</text>
<text x="350" y="318" font-size="12" fill="#222222">Coil current decays with tau = L / (R + Rd).</text>
</svg>

### Consequences of Unsuppressed Switching

| Effect | Mechanism | Typical Symptom |
| --- | --- | --- |
| Output module damage | Over-voltage and avalanche energy exceed the output device's rating | Output stuck on or off, module failure after weeks or months |
| Contact erosion and welding | Arc energy at opening, and inrush at closing | Contacts stick, high contact resistance, shortened relay life |
| Conducted EMI | Transient current spikes on shared supply and ground | Random input flicker, CPU faults or resets, analog reading spikes |
| Radiated EMI | Fast edges from arcs and ringing loops | Communication errors on serial or fieldbus cables, drive faults |
| Supply disturbance | Large dv/dt and ground bounce on a shared 24 V rail | Nuisance trips of other devices on the same supply |
| Intermittent, hard-to-trace faults | Noise couples capacitively or inductively into adjacent wiring | Faults that occur only when a particular valve or contactor operates |

### Inductive Loads in PLC Systems

| Load | Supply | Typical Characteristics |
| --- | --- | --- |
| Interposing relay coil | 24 VDC | Small (tens of mA), high inductance per amp, common source of noise |
| Solenoid valve | 24 VDC, 24 VAC, 120/230 VAC | Hundreds of mA, plunger position changes inductance |
| Contactor coil | 24 VDC or 120/230 VAC | AC types draw high inrush current when closing and a lower sealed current once closed |
| Electromechanical brake or clutch | 24 VDC or rectified AC | Higher energy, often needs a fast release |
| Horn or siren with coil | 12/24 VDC | Coil-driven diaphragm or interrupter |
| Small DC motor | 12/24 VDC | Brush noise plus armature inductance |
| AC motor starter coil | 120/230 VAC | Contactor coil, suppressed at the coil |

### Suppression Techniques

#### Flyback (Freewheeling) Diode for DC Loads

A diode connected in reverse across the coil conducts only when the coil voltage reverses at switch-off. It provides a loop for coil current to circulate until the energy is dissipated in the coil's own resistance.

**Polarity rule:** Connect the diode's **cathode to the coil terminal that is more positive during normal energization**. This holds for both sinking (low-side) and sourcing (high-side) outputs.

```plaintext
Sinking output (low-side switch):

   +24 V ────┬───────────────┐
             │               │
           [Coil]          ─►|─  Diode: cathode toward +24 V
             │               │
   Node ─────┴───────────────┘
             │
          [ PLC output transistor ]
             │
           0 V

Sourcing output (high-side switch):

   PLC +24 V ─[ Output transistor ]──┬───────────────┐
                                     │               │
                                   [Coil]          ─►|─  Diode: cathode toward the output pin
                                     │               │
   0 V ──────────────────────────────┴───────────────┘
```

With a diode only, the loop resistance is the coil resistance plus the diode's small dynamic resistance, so current decays exponentially:

$$i(t)=I_0\,e^{-t/\tau'}\qquad\tau'=\frac{L}{R+R_d}\approx\frac{L}{R}$$

The time for current to fall from $I_0$ to a drop-out current $I_{drop}$ is approximately:

$$t_{off}\approx\tau'\ln\left(\frac{I_0}{I_{drop}}\right)$$

**Voltage stress:** The node (sinking) rises to about $V_{supply}+V_f$, or the output pin (sourcing) falls to about $-V_f$. The stress on the output is therefore small.

**Diode selection**

| Parameter | Guideline |
| --- | --- |
| Reverse voltage rating | Greater than the maximum supply voltage with margin. A 1N4007-class (1000 V) part is common and simple for 24 V systems. |
| Forward current rating | At least the coil's steady-state current, since it carries $I_0$ at the instant of switch-off. |
| Surge capability | Must tolerate the initial peak of $I_0$ and repeated switching. |
| Speed | General-purpose rectifier diodes are adequate for coil discharge. Schottky diodes also work if their reverse voltage and leakage suit the supply. |

**Trade-off:** The diode keeps the coil energized in effect for several time constants, so the actuator drops out later. For a relay or valve that must release quickly, this delay can matter.

#### Diode with Series Zener (or TVS) for Fast Drop-Out

Placing a zener diode (or unidirectional TVS) in series with the flyback diode, **cathode to cathode**, allows the coil voltage to rise to the zener voltage before the diode path conducts. A higher reverse voltage across the coil makes current fall faster.

```plaintext
Sinking output, fast drop-out clamp across the coil:

   +24 V ────┬─────────────────────┐
             │                     │
           [Coil]                 Z  (zener anode to +24 V)
             │                     │
             │                    ─►|─  Diode (anode at the node)
             │                     │
   Node ─────┴─────────────────────┘
```

When a constant clamp voltage $V_c=V_z+V_f$ is imposed on the coil and the coil's resistance is retained, the loop equation is $L\,di/dt=-(V_c+iR)$. The solution gives the time to fall to drop-out current:

$$t_{off}=\frac{L}{R}\ln\left(\frac{I_0+V_c/R}{I_{drop}+V_c/R}\right)$$

The stress on the output transistor (sinking) is:

$$V_{peak}\approx V_{supply}+V_c$$

For a sourcing output, the output pin is driven to about $-V_c$. In both cases, $V_c$ must be chosen so the output stays inside its rated voltage with margin.

#### Diode with Series Resistor

Adding a resistor $R_s$ in series with the flyback diode raises the clamp voltage to approximately:

$$V_c\approx V_f+I_0R_s$$

This speeds drop-out less precisely than a zener, but it is simple. Keep $I_0R_s$ low enough that $V_{supply}+V_c$ stays within the output's rating.

#### Unidirectional TVS Across the Output Transistor

A unidirectional TVS with its cathode on the switching node and its anode on the opposite rail clamps the transistor voltage directly. The TVS's standoff voltage must exceed the highest normal supply voltage (including tolerance), and its clamp voltage at the expected pulse current must be below the transistor's maximum voltage rating. The coil sees the difference between the clamp voltage and the supply as its reverse voltage, so drop-out is fast. The TVS must absorb the full coil energy plus any repetitive duty.

> A single unidirectional TVS placed directly across a DC coil, with its cathode on the positive side, acts as a plain diode in the kickback direction, because it is forward-biased there. To get an elevated clamp across the coil, use a diode in series with a zener or TVS, or a bidirectional TVS.

#### RC Snubber

An RC snubber is a series resistor and capacitor connected across the coil (or across the switching contact). The capacitor absorbs the transient energy, and the resistor limits capacitor discharge current and damps resonance.

```plaintext
AC coil, snubber across the coil:

   L ─────[ Switching contact or triac ]─────┬───────────┐
                                             │           │
                                           [Coil]     [R]──||──  (C)
                                             │           │
   N ────────────────────────────────────────┴───────────┘
```

**Leakage current:** The snubber conducts AC continuously. Its impedance is:

$$Z=\sqrt{R^2+\left(\frac{1}{2\pi fC}\right)^2}$$

**Example:** A 0.1 µF snubber across a 120 VAC, 60 Hz coil has capacitive reactance:

$$X_C=\frac{1}{2\pi(60)(0.1\times10^{-6})}\approx26.5\ \text{k}\Omega$$

and a leakage current of about:

$$I_{leak}\approx\frac{120}{26500}\approx4.5\ \text{mA}$$

On a 230 VAC, 50 Hz supply, $X_C\approx31.8$ kΩ and $I_{leak}\approx7.2$ mA. This current flows even when the output is off. For a triac output (which already has its own off-state leakage), or a small coil with a low holding current, the combined leakage can cause chatter or prevent release.

**Starting values:** A common starting point for small AC contactor coils is roughly 0.1 µF with 47–220 Ω [rule of thumb; verify with an oscilloscope]. Use X2-rated (line-rated) capacitors and a resistor rated for the pulse energy, since the capacitor connects across the mains.

The RC snubber also works on DC loads. It draws no steady current, but it does not clamp as hard as a diode.

#### Metal-Oxide Varistor (MOV)

A varistor's resistance drops sharply above a threshold voltage, which clamps the transient and absorbs energy. It is bidirectional and works on both AC and DC coils.

**Selection factors**

| Parameter | Guideline |
| --- | --- |
| Continuous voltage rating | Above the maximum line voltage, including tolerance. For 230 VAC +10% (253 V rms), a 275 V rms part is typical. |
| Clamp voltage | Must be below the voltage rating of whatever it protects (contacts, triac, transistor). |
| Energy rating (joules) | Well above the coil energy $\frac{1}{2}LI^2$ per event, with margin for repetition. |
| Failure mode | MOVs degrade with repeated surges and can fail short-circuit. Use a series fuse or a thermally protected type where required. |
| Leakage | Very small at normal voltage, but increases as the device ages. |

#### Bidirectional TVS

A bidirectional TVS clamps at a fixed voltage in both polarities, with faster response and a tighter clamp than a MOV. It suits low-voltage AC and DC coils, and its standoff voltage must exceed the peak of the normal operating voltage.

#### Integrated and Pre-Built Suppression

- **Relay modules and coil-top suppressors:** Plug-in DIN-rail relay sockets and contactor surge suppressor modules include a diode, diode-zener, RC, or varistor in a standard footprint.
- **Coils with built-in suppression:** Many DC interposing relays and solenoid connectors include an LED and a diode, so polarity matters when wiring them.
- **Rectified AC coils:** Coils with an internal rectifier appear as DC to the winding, but the AC supply side still needs suppression (typically a varistor).
- **PLC output modules:** Many include internal clamps (often a zener or TVS to a limited energy), but the module's datasheet limits the allowed inductance, current, and switching frequency. An internal clamp does not remove the need for external suppression on large, frequent, or long-cable loads.

#### Brushed DC Motors

Small brushed motors generate noise from brush commutation as well as armature inductance. Typical measures are a diode across the armature (for the switch-off transient), a small ceramic capacitor across the motor terminals, and sometimes capacitors from each terminal to the case [implementation depends on motor and drive]. Larger drives and VFD-fed motors need drive-specific filtering rather than the simple methods covered here.

### Comparison of Suppression Methods

| Method | Supply | Clamp Voltage | Drop-Out Delay | Off-State Leakage | Relative Cost | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Flyback diode | DC only | About 0.7 V above supply | Longest | None | Very low | Must observe polarity |
| Diode + zener / TVS | DC only | Supply + $V_z$ | Short | None | Low | Choose $V_z$ within output rating |
| Diode + resistor | DC only | Supply + $I_0R_s$ | Moderate | None | Very low | Clamp depends on coil current |
| Unidirectional TVS across switch | DC | Fixed clamp | Short | None | Low | Must absorb full coil energy |
| RC snubber | AC or DC | Soft, depends on RC | Small | Yes, on AC | Low | Check leakage on triac outputs |
| MOV | AC or DC | Fixed, higher than TVS | Small | Very small | Low | Ages with surges; check clamp vs module rating |
| Bidirectional TVS | AC or DC | Fixed, tight | Small | Negligible | Moderate | Good for low-voltage AC and DC |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Switch-Off Voltage Across a Sinking Output, Illustrative (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Switch-Off Voltage Across a Sinking Output, Illustrative (svg_diagram)</text>
<line x1="70" y1="40" x2="70" y2="330" stroke="#222222" stroke-width="2" />
<line x1="70" y1="330" x2="660" y2="330" stroke="#222222" stroke-width="2" />
<text x="12" y="190" font-size="12" fill="#222222" transform="rotate(-90 12,190)">Node voltage (V)</text>
<text x="665" y="345" text-anchor="end" font-size="12" fill="#222222">Time</text>
<line x1="70" y1="258" x2="660" y2="258" stroke="#888888" stroke-dasharray="4,4" />
<text x="76" y="252" font-size="11" fill="#555555">Supply 24 V</text>
<line x1="150" y1="40" x2="150" y2="330" stroke="#888888" stroke-dasharray="2,4" />
<text x="154" y="355" font-size="11" fill="#555555">Switch opens</text>
<polyline fill="none" stroke="#d32f2f" stroke-width="2" points="70,258 150,258 154,50 160,210 168,70 176,240 190,258 660,258" />
<text x="182" y="62" font-size="12" fill="#d32f2f">No suppression: spike limited only by device breakdown or arc</text>
<text x="182" y="77" font-size="11" fill="#d32f2f">(several hundred V, device dependent)</text>
<polyline fill="none" stroke="#f57c00" stroke-width="3" points="70,258 150,258 150,115 260,115 262,258 660,258" />
<text x="272" y="112" font-size="12" fill="#f57c00">Diode + zener: plateau at 24 V + Vz + Vf, short duration</text>
<polyline fill="none" stroke="#388e3c" stroke-width="3" points="70,258 150,258 150,255 400,256 402,258 660,258" />
<text x="410" y="246" font-size="12" fill="#388e3c">Diode only: about 24.7 V, longest duration</text>
<text x="350" y="385" text-anchor="middle" font-size="11" fill="#555555">Illustrative only, not to scale. Y axis is broken for the unsuppressed spike.</text>
</svg>

### Worked Design Examples

#### Example 1: 24 VDC Solenoid Valve on a Sinking Output

**Given (assumed):** $V=24$ V, $P=8$ W, $R=72$ Ω, $L=0.15$ H, $I_0=0.333$ A, and the valve drops out at $I_{drop}=0.2I_0=0.0667$ A. The PLC output is rated for a maximum of 36 V at the transistor, so a diode-plus-zener clamp must keep $V_{supply}+V_c$ below that limit with margin.

**Stored energy:**

$$E=\frac{1}{2}LI_0^2\approx8.3\ \text{mJ}$$

**Diode only ($V_c\approx0.7$ V):**

$$t_{off}=\frac{0.15}{72}\ln\left(\frac{0.333+0.0097}{0.0667+0.0097}\right)\approx2.08\ \text{ms}\times1.50\approx3.1\ \text{ms}$$

**Diode + 47 V zener ($V_c\approx47.7$ V):**

$$t_{off}=\frac{0.15}{72}\ln\left(\frac{0.333+0.6625}{0.0667+0.6625}\right)\approx2.08\ \text{ms}\times0.31\approx0.65\ \text{ms}$$

The zener cuts drop-out delay by roughly a factor of five, but the stress on a sinking output becomes:

$$V_{peak}\approx24+47.7\approx71.7\ \text{V}$$

This exceeds the 36 V limit in the stated scenario, so a 47 V zener is not acceptable on that output. A lower zener (for example, around 10 V) would give a peak near 34.7 V while still shortening drop-out relative to a diode alone. Recompute $t_{off}$ with the chosen $V_c$ using the formula above, and verify with an oscilloscope.

**Average clamp power:** If the valve switches at a rate $f$, the average power dissipated in the suppressor is approximately:

$$P_{avg}\approx\frac{1}{2}LI_0^2\,f$$

At 10 Hz this is $8.3\ \text{mJ}\times10\approx83$ mW, which is modest, but it is shared with the coil resistance. The peak pulse rating of the zener or TVS must still cover the individual event.

#### Example 2: 120 VAC Contactor Coil Snubber

**Given:** A 60 Hz contactor with 7 VA sealed power, switched by a triac output with an off-state leakage of 1.5 mA.

**Sealed current:**

$$I_{sealed}=\frac{7}{120}\approx58\ \text{mA}$$

**Snubber leakage:** From the RC example above, a 0.1 µF snubber adds roughly 4.5 mA at 120 VAC. The combined off-state current through the coil is up to about 6 mA. Whether this is acceptable depends on the contactor's drop-out (release) current, which is typically a fraction of its sealed current [verify in the manufacturer's data]. If the coil does not release reliably, reduce the capacitor value (for example, to 0.047 µF), use a relay output instead of a triac, or use a MOV.

#### Example 3: 230 VAC Coil with a MOV

**Given (assumed):** A 230 VAC, 50 Hz coil with 8 VA sealed power and $L=10$ H.

$$I_{rms}=\frac{8}{230}\approx34.8\ \text{mA}\qquad I_{pk}=\sqrt{2}\,I_{rms}\approx49.2\ \text{mA}$$

The worst-case energy (opening at the current peak) is:

$$E=\frac{1}{2}(10)(0.0492)^2\approx12.1\ \text{mJ}$$

The supply peak at +10% tolerance is:

$$V_{pk}=253\sqrt{2}\approx358\ \text{V}$$

A 275 V rms-class MOV has a continuous rating above this peak and an energy rating of several joules, which is far above 12 mJ. However, such a MOV typically begins clamping in the 400–450 V range, and its clamp voltage rises at higher pulse currents [datasheet dependent]. If the switching element is a triac output with a repetitive peak off-state voltage rating near 600 V, the MOV clamp plus the line voltage may leave little margin, and an RC snubber (or a relay output) may be a better choice.

### Placement and Wiring Practice

- **Mount the suppressor at the coil terminals,** not at the PLC terminal block. Long leads between the coil and the suppressor form a loop that radiates noise and adds inductance that reduces effectiveness.
- **Suppress each coil individually.** One shared suppressor for a group of coils does not protect each switching path.
- **Keep leads short and tight.** Twist or bundle the two leads to reduce loop area.
- **Separate noisy wiring.** Route coil wiring away from analog, encoder, and communication cables, and cross them at right angles where they must meet.
- **Use shielded cable** for long runs between the PLC output and a remote coil, with the shield terminated per the system's grounding scheme.
- **Where a PLC output drives an interposing relay,** put suppression across the interposing relay's coil, and let the interposing relay's contacts switch the large load. The large load needs its own suppression at its own coil.
- **Observe polarity.** A reversed diode across a DC coil short-circuits the supply through the output when it is energized, which can destroy the output or blow a fuse.
- **For contacts switching DC inductive loads,** prefer suppression across the load. A relay rated for 250 VAC at 10 A may carry only a small fraction of that for DC inductive duty, so check the DC rating of the contact.

### Output Module Considerations

| Output Type | Inductive Load Behavior | Suppression Guidance |
| --- | --- | --- |
| Relay | Contact arcing wears contacts. Ratings are given for utilization categories such as AC-15 (AC electromagnets) and DC-13 (DC electromagnets) under IEC 60947-5-1 and as pilot-duty ratings under NEMA/UL practice. | Suppress at the load. RC for AC, diode for DC. Confirm the contact's rated life for the actual load. |
| Sourcing/sinking transistor | May include an internal clamp with a limited energy and frequency rating. | Add an external flyback diode or diode-zener for coils, particularly for larger loads or long cables. |
| Triac | Sensitive to dv/dt, leakage, and peak voltage. | RC snubber across the load; check leakage; consider MOV only with a clamp voltage compatible with the module. |
| Solid-state relay (DC) | Similar to a transistor output. | External flyback diode or TVS as specified by the manufacturer. |

IEC 61131-2 sets requirements for PLC output behavior with inductive loads, but individual modules differ in their maximum inductance, current, and switching frequency. Always take the allowed load data from the specific module's datasheet.

<br>

```mermaid
flowchart TD
    A[Inductive load identified] --> B{Supply type?}
    B -- DC --> C{Fast drop-out required?}
    C -- No --> D[Flyback diode across coil, cathode to positive side]
    C -- Yes --> E{Output voltage margin available?}
    E -- Yes --> F[Diode plus zener or TVS in series, cathode to cathode]
    E -- Limited --> G[Diode plus series resistor or low-voltage zener]
    B -- AC --> H{Output is triac or leakage sensitive?}
    H -- Yes --> I[Small RC snubber or bidirectional TVS; check leakage]
    H -- No --> J{Clamp voltage within contact or module rating?}
    J -- Yes --> K[MOV across coil, fused or thermally protected as needed]
    J -- No --> L[RC snubber across coil]
    D --> M[Mount at coil terminals with short leads]
    F --> M
    G --> M
    I --> M
    K --> M
    L --> M
    M --> N[Verify with oscilloscope under real operating conditions]
```

### PLC Programming Support

Suppression is a hardware measure, but program logic can reduce stress on outputs and track wear. The examples use IEC 61131-3 Structured Text. Timer behavior, retentive memory syntax, and array-of-function-block support vary by PLC platform, so adapt them to the target controller.

#### Example 1: Output Guard with Minimum Off-Time and Wear Counter

This function block prevents rapid re-energizing of a coil load, counts switching operations (retained across power cycles), and warns when the count approaches the rated electrical life of a relay output.

```pascal
FUNCTION_BLOCK FB_InductiveOutputGuard
VAR_INPUT
    iCmd       : BOOL;            // Requested state of the coil load
    iMinOff    : TIME := T#200ms; // Minimum off-time before re-energizing
    iRatedOps  : UDINT := 100000; // Electrical life (operations) for this load, from the datasheet
    iWarnPct   : REAL := 80.0;    // Wear warning threshold in percent
    iResetCnt  : BOOL;            // Reset counter after replacing the output device
END_VAR
VAR_OUTPUT
    qOut       : BOOL;            // Output to the physical coil load
    qWearWarn  : BOOL;            // TRUE when the operation count passes the threshold
    qOpCount   : UDINT;           // Copy of the retained operation count
END_VAR
VAR
    tOffTime   : TON;
END_VAR
VAR RETAIN
    opCount    : UDINT;
END_VAR

// Time the output has been continuously off
tOffTime(IN := NOT qOut, PT := iMinOff);

IF iCmd AND NOT qOut AND tOffTime.Q THEN
    qOut    := TRUE;
    opCount := opCount + 1;       // Count each energize event
ELSIF NOT iCmd THEN
    qOut := FALSE;
END_IF;

IF iResetCnt THEN
    opCount := 0;
END_IF;

qOpCount := opCount;

IF iRatedOps > 0 THEN
    qWearWarn := (100.0 * UDINT_TO_REAL(opCount) / UDINT_TO_REAL(iRatedOps)) >= iWarnPct;
ELSE
    qWearWarn := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | qOut | qWearWarn |
| --- | --- | --- |
| iCmd rises and the output has been off for at least iMinOff | TRUE | Depends on count |
| iCmd rises before iMinOff elapses | FALSE until the timer finishes | Depends on count |
| iCmd falls | FALSE immediately | Depends on count |
| Count reaches the warning percentage of the rated operations | Unchanged | TRUE |

The minimum off-time is a convenience for limiting rapid cycling. It delays energizing and must not be used where the process requires an immediate response.

#### Example 2: Staggered Energizing of a Valve Bank

Energizing several solenoids at the same instant produces a combined inrush and a simultaneous set of switching transients on the supply. Spacing the turn-on events reduces the peak load on the supply and the output module group.

```pascal
PROGRAM ValveBankSequencer
VAR_INPUT
    iEnable : BOOL;                         // Master enable for the bank
END_VAR
VAR_OUTPUT
    qValve  : ARRAY[1..4] OF BOOL;          // Physical outputs
END_VAR
VAR
    tStep   : ARRAY[1..4] OF TON;           // One on-delay timer per valve
    cDelay  : ARRAY[1..4] OF TIME :=
              [T#0ms, T#50ms, T#100ms, T#150ms];
    i       : INT;
END_VAR

FOR i := 1 TO 4 DO
    tStep[i](IN := iEnable, PT := cDelay[i]);
    qValve[i] := iEnable AND tStep[i].Q;    // Off immediately when iEnable drops
END_FOR;
```

Staggering reduces simultaneous inrush and supply sag. It does not remove the need for suppression on each coil, because every individual switch-off still produces its own transient.

### Measurement and Verification

1. **Identify the worst case.** Use the highest supply voltage, the highest coil current (cold coil, plunger fully open for AC solenoids), and the actual cable length.
2. **Probe safely.** Use a differential probe or a properly rated 10× probe, with the equipment in a safe, isolated state. Never connect a grounded scope probe to a floating or mains-referenced node without an isolation method.
3. **Capture a single-shot event.** Trigger on the falling edge at the output node. Observe the peak voltage, ringing, and duration.
4. **Compare against ratings.** The measured peak must be below the output module's maximum voltage, the contact's rated voltage, and the suppressor's own ratings, each with margin.
5. **Measure drop-out time.** Compare the time from the output turn-off to the actuator's mechanical release (for example, valve position or contactor auxiliary contact change) against the process requirement.
6. **Check off-state leakage** for AC snubbers. Measure the current through the coil with the output off.
7. **Repeat after changes.** Re-measure after changing cable length, supply, or load.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| PLC output fails repeatedly | No suppression, or clamp voltage too high for the output | Add a flyback diode or lower-voltage clamp; use an interposing relay |
| PLC input flickers when a valve or contactor operates | Conducted or radiated noise from the unsuppressed coil | Add suppression at the coil; separate cabling; add input filtering |
| Supply fuse blows when the coil is energized | Diode installed with reversed polarity | Correct the polarity (cathode to the positive side) |
| Valve or relay drops out too slowly | Diode-only suppression creates a long decay | Add a zener or series resistor, within the output's voltage rating |
| Contactor or small relay will not release (AC) | RC snubber or triac leakage keeps the coil energized | Reduce snubber capacitance; use a relay output; add a bleeder where appropriate |
| MOV becomes hot, discolored, or blows a fuse | MOV is aged or undersized, or the rating is below the line voltage | Replace with the correct voltage and energy rating; add a thermal fuse |
| Relay contacts weld or pit | Unsuppressed inductive DC load, or contact rated only for resistive loads | Add suppression across the load; use contacts rated for the DC inductive duty |
| Suppression works on the bench but not in the machine | Suppressor mounted far from the coil, or leads too long | Move it to the coil terminals; shorten and twist the leads |
| Communication errors when a coil switches | Noise coupling into data cables | Suppress at the coil; separate or shield cables; check grounding |

### Safety-Related Considerations

- A flyback diode lengthens the release time of a contactor or brake. For stopping, braking, or any function where release time affects safety distances, take the drop-out time into account in the risk assessment and follow the device manufacturer's guidance on suppressor type [behavior varies by device].
- Do not add or change suppressors on safety-rated relays or safety contactors without checking the manufacturer's documentation, as the drop-out characteristics and contact ratings are part of the certified safety function.
- Suppression components can fail. A shorted diode, a MOV failing short, or a reversed polarity installation can create a fault condition. Protect with fuses where appropriate.
- Hazardous-area installations have extra requirements for components and wiring; follow the applicable certification documents.

### Best Practices

**Key Points**

- Suppress every coil, including small interposing relays.
- Choose the suppressor by supply type: diode, diode-zener, or TVS for DC; RC, MOV, or TVS for AC.
- Verify that the clamp voltage plus the supply voltage stays within the output module's rating.
- Check drop-out delay against the process, especially for valves, brakes, and contactors.
- Check off-state leakage when using AC snubbers with triac outputs or low-holding-current coils.
- Mount the suppressor at the coil, with short leads, and observe polarity.
- Use interposing relays for large or frequent inductive loads, and suppress the interposing coil as well.
- Verify with an oscilloscope, and document the suppressor type and values in the drawings and the bill of materials.

**Common pitfalls**

- Installing a diode backwards across a DC coil.
- Using a diode on an AC coil.
- Using an unidirectional TVS across a DC coil and expecting an elevated clamp.
- Assuming the module's internal clamp is sufficient for any load.
- Choosing a zener voltage that pushes the output above its voltage rating.
- Selecting a MOV by voltage rating alone and ignoring its energy rating and clamp voltage.
- Mounting suppressors at the PLC terminals instead of at the load.
- Forgetting that DC contact ratings are much lower than AC ratings for inductive loads.

**Conclusion**

Inductive load suppression gives the energy stored in a coil a controlled path at switch-off, protecting output modules, preserving relay contacts, and reducing electrical noise. The right method depends on the supply type, the required release time, the output device, and the leakage the circuit can tolerate. A suppressor chosen from calculated energy and clamp voltage, mounted at the coil, and verified with measurement turns a frequent source of intermittent faults into a non-event. Component behavior, module limits, and actuator response vary by product, so confirm them against datasheets and commissioning measurements.

**Related Topics**

- Discrete output module types: relay, sourcing/sinking transistor, and triac
- Interposing relays and relay modules
- Solenoid valves: coil types, inrush, and holding current
- Contactors and motor starters: AC and DC coil characteristics
- Electromagnetic compatibility (EMC) and surge immunity: IEC 61000-4-4 and IEC 61000-4-5
- Grounding, shielding, and cable segregation in control panels
- Solid-state relays and their protection requirements
- Relay contact materials, utilization categories (AC-15, DC-13), and electrical life
- VFD output filtering: dv/dt and sine filters
- Output fault states and fail-safe design in PLC programs