## Electropermanent and switchable magnets


### Introduction and Scope

Magnetic end-effectors hold ferromagnetic workpieces (steel sheet, plate, castings, forgings, fabricated parts) without vacuum seals, jaws, or fingers. A plain permanent magnet is always on, so releasing the part requires stripping it mechanically. A plain electromagnet can release on command, but it draws holding power continuously and releases the part if power fails.

**Switchable magnetic devices** solve both problems. They keep a permanent magnet's zero-holding-power behavior and add a controllable ON/OFF state. Two main families exist:

- **Electropermanent magnets (EPMs):** a short, high-current electrical pulse reverses the magnetization of a low-coercivity magnet element (typically Alnico). Its partner element (typically NdFeB) is fixed. The device holds its state with no power.
- **Mechanically switchable permanent magnets (SPMs):** magnets are rotated, slid, or lifted relative to steel pole pieces. This short-circuits the flux internally (OFF) or routes it to the workpiece (ON). Actuation is by lever, pneumatic cylinder, or motor.

**Key Points**

- Holding force follows the magnetic pressure $B^2/(2\mu_0)$ at the pole faces, so it is limited by flux density and saturation of the workpiece, not just by magnet size.
- EPMs consume energy only while switching (a pulse of a few joules, depending on size). Their holding state is non-volatile.
- Mechanically switchable magnets need no electrical pulse electronics, but they require a mechanical or pneumatic actuator and sealing.
- Both families work only on ferromagnetic parts, and performance depends on material, thickness, surface condition, and air gap.
- Release is never perfectly "zero": residual magnetism in both the device and the workpiece must be considered.
- State sensing (Hall sensor or equivalent), force derating, and a safety factor are mandatory for robot use.

### Technology Comparison

| Property | Electromagnet | Fixed permanent magnet | Electropermanent magnet (EPM) | Mechanically switchable PM |
| --- | --- | --- | --- | --- |
| Holding power draw | Continuous (watts to hundreds of watts) | None | None | None |
| Energy to switch | Supply on/off only | Not applicable | Short pulse (joules scale) | Mechanical work (pneumatic, motor, or manual) |
| Behavior on power loss | Releases unless backed up | Always holds | Holds last state | Holds last state |
| Electrical release | Yes | No (mechanical stripping needed) | Yes (reverse pulse) | Yes (actuator motion) |
| Switching time | Tens to hundreds of ms | Not applicable | Pulse of ms to tens of ms, plus settling [Inference] | Roughly 50 ms to 1 s depending on actuator [Inference] |
| Variable holding force | Yes (current) | No | Possible via partial pulses | Mostly discrete states |
| OFF-state residual field | Small remanence | Not applicable | Small but nonzero | Small but nonzero |
| Heat | Coil heating limits duty cycle | None | Negligible average | None |
| Complexity | Coil and supply | Lowest | Pulse driver and state sensing | Actuator, linkage, seals |

Behavior in a specific product varies with design. Always confirm values against vendor datasheets.

### Magnetic Holding Fundamentals

#### Magnetic pressure and holding force

The normal attractive force across a flux-carrying interface follows from the Maxwell stress:

$$F = \frac{B^2 A}{2\mu_0}$$

where $B$ is the flux density normal to the contact interface, $A$ is the total pole contact area, and $\mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$.

| $B$ at interface | Pressure $B^2/(2\mu_0)$ | Force per cm² |
| --- | --- | --- |
| 0.5 T | 0.0995 MPa | 9.95 N (about 1.0 kgf) |
| 1.0 T | 0.398 MPa | 39.8 N (about 4.1 kgf) |
| 1.5 T | 0.895 MPa | 89.5 N (about 9.1 kgf) |
| 2.0 T | 1.592 MPa | 159.2 N (about 16.2 kgf) |

Iron-based pole pieces and workpieces saturate near 1.5–2.1 T, which caps achievable pressure at roughly 1–1.6 MPa for any iron-circuit device.

#### Magnetic circuit model

The flux through a series circuit is the magnetomotive force (MMF) divided by the total reluctance:

$$\Phi = \frac{\mathcal{F}_m}{\sum \mathcal{R}}, \qquad \mathcal{R} = \frac{l}{\mu_0 \mu_r A}$$

Contact air gaps add reluctance. For a two-pole device with a uniform gap $g$ at each pole, the gap contribution is

$$\mathcal{R}_g = \frac{2g}{\mu_0 A}$$

Because $\mu_r$ of steel is in the hundreds to thousands, even a few tenths of a millimeter of gap (scale, paint, burrs, debris) can dominate the circuit. Force scales with $B^2$, so the penalty is steep.

#### Workpiece thickness and flux saturation

Flux entering a pole face must pass through the workpiece cross-section. For a first-order, two-pole estimate, with pole width $p$ along the flux path and a saturation flux density $B_{sat}$ for the workpiece:

$$t_{min} \approx \frac{B_g\, p}{B_{sat}}$$

**Example**

With $B_g = 1.0\ \text{T}$, $B_{sat} = 1.6\ \text{T}$, and $p = 10\ \text{mm}$, $t_{min} \approx 6.3\ \text{mm}$. Thinner plate saturates and holds less than the rated force.

Fine pole pitch therefore suits thin sheet, and coarse pole pitch suits thick plate. Vendors publish thickness-derating curves, and those curves should take precedence over this estimate.

#### Normal versus shear capacity

Magnetic grippers are rated for normal (pull-off) force. Lateral (shear) capacity depends on friction:

$$F_{shear} \approx \mu F_n$$

with $\mu$ commonly 0.1–0.3 for steel on steel, lower with oil or coolant. A part held on a vertical face is therefore much more vulnerable than one held under a horizontal face.

#### Representative derating factors

| Condition | Typical effect on rated force |
| --- | --- |
| Low-carbon steel, thick enough, ground flat, zero gap | 100% (reference) |
| Medium-carbon or alloy steel | About 80–95% |
| Cast iron | About 40–60% |
| 400-series stainless | About 20–50% |
| Austenitic stainless (300 series), aluminum, copper, brass | Essentially none (cold-worked 300-series may show slight attraction) |
| Plate thinner than saturation thickness | Falls sharply with thickness |
| Air gap from scale, paint, rough surface | Tens of percent per 0.1–0.5 mm |
| Oil film or coolant | Moderate normal-force loss, larger friction loss |

These values are representative and vendor-dependent [Inference]. Use manufacturer data for design.

### Magnet Materials for Switchable Devices

Switchable devices exploit differences in **coercivity**, the field needed to reverse magnetization.

| Material | Remanence $B_r$ (typical) | Intrinsic coercivity $H_{cj}$ (typical) | Max operating temperature (typical) | $B_r$ temp. coefficient (approx.) | Role |
| --- | --- | --- | --- | --- | --- |
| Alnico (grades 5, 8, 9) | about 0.8–1.3 T | about 50–130 kA/m | about 450–520 °C | about −0.02 %/°C | Switchable element in EPMs |
| NdFeB | about 1.0–1.45 T | about 900–2800 kA/m (grade dependent) | about 80–200 °C by grade | about −0.12 %/°C | Fixed element, or the rotated magnet in mechanical SPMs |
| SmCo | about 0.8–1.1 T | about 1500–2500 kA/m | about 250–350 °C | about −0.03 to −0.04 %/°C | High-temperature fixed element |
| Ferrite | about 0.2–0.4 T | about 200–400 kA/m | about 250 °C | about −0.2 %/°C | Low-cost, low-flux elements |

All values are grade-dependent approximations. Semi-hard alloys such as FeCrCo can also serve as switchable elements in some designs.

Alnico has high remanence but low coercivity, so a moderate coil field can magnetize it, and it is also vulnerable to unintended demagnetization. NdFeB has high coercivity (roughly an order of magnitude above Alnico), so the same coil pulse leaves it effectively unchanged.

### Electropermanent Magnets (EPMs)

#### Architecture and operating principle

The classic EPM places two magnet elements side by side between two soft-steel pole pieces. The low-coercivity element (Alnico) carries a coil. The high-coercivity element (NdFeB) is fixed. The pole pieces extend to a contact face against the workpiece.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">

<rect width="760" height="360" fill="`#ffffff`" />

<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="`#222222`">EPM ON and OFF flux paths (svg_diagram)</text>

<g transform="translate(20,30)">

<text x="170" y="14" text-anchor="middle" font-weight="bold" fill="`#222222`">ON state: magnets parallel</text>

<rect x="60" y="30" width="40" height="192" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="240" y="30" width="40" height="192" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="100" y="50" width="140" height="40" fill="`#e0b050`" stroke="`#333333`" />

<rect x="100" y="110" width="140" height="40" fill="`#5b8dd9`" stroke="`#333333`" />

<rect x="125" y="44" width="90" height="52" fill="none" stroke="`#8e44ad`" stroke-width="2" stroke-dasharray="4 3" />

<text x="170" y="66" text-anchor="middle" fill="`#222222`">Alnico (coil)</text>

<text x="170" y="126" text-anchor="middle" fill="`#ffffff`">NdFeB</text>

<rect x="30" y="222" width="310" height="28" fill="`#d5d9de`" stroke="`#333333`" />

<text x="185" y="240" text-anchor="middle" fill="`#222222`">Steel workpiece</text>

<line x1="110" y1="82" x2="230" y2="82" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<line x1="110" y1="142" x2="230" y2="142" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<path d="M 260 70 L 260 236 L 80 236 L 80 70" fill="none" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<text x="185" y="275" text-anchor="middle" fill="`#222222`">Flux closes through the workpiece</text>

<text x="185" y="292" text-anchor="middle" fill="`#222222`">so holding force is present</text>

</g>

<g transform="translate(400,30)">

<text x="170" y="14" text-anchor="middle" font-weight="bold" fill="`#222222`">OFF state: magnets antiparallel</text>

<rect x="60" y="30" width="40" height="192" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="240" y="30" width="40" height="192" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="100" y="50" width="140" height="40" fill="`#e0b050`" stroke="`#333333`" />

<rect x="100" y="110" width="140" height="40" fill="`#5b8dd9`" stroke="`#333333`" />

<rect x="125" y="44" width="90" height="52" fill="none" stroke="`#8e44ad`" stroke-width="2" stroke-dasharray="4 3" />

<text x="170" y="66" text-anchor="middle" fill="`#222222`">Alnico (reversed)</text>

<text x="170" y="126" text-anchor="middle" fill="`#ffffff`">NdFeB</text>

<rect x="30" y="222" width="310" height="28" fill="`#d5d9de`" stroke="`#333333`" />

<text x="185" y="240" text-anchor="middle" fill="`#222222`">Steel workpiece</text>

<line x1="230" y1="82" x2="110" y2="82" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<line x1="110" y1="142" x2="230" y2="142" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<line x1="260" y1="130" x2="260" y2="70" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<line x1="80" y1="70" x2="80" y2="130" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arr)" />

<text x="185" y="275" text-anchor="middle" fill="`#222222`">Flux circulates inside the device</text>

<text x="185" y="292" text-anchor="middle" fill="`#222222`">so external flux is near zero</text>

</g>

<text x="380" y="345" text-anchor="middle" fill="`#444444`">Red arrows: flux direction. Yellow: Alnico (switchable). Blue: NdFeB (fixed). Purple dashed: coil.</text>

</svg>

**ON state.** The Alnico and NdFeB elements are magnetized in the same direction. They act as parallel sources between the pole pieces, and flux exits one pole face, crosses the workpiece, and returns through the other pole face.

**OFF state.** A reverse current pulse flips the Alnico magnetization. The two elements are now antiparallel, so their MMFs add around an internal loop (magnet, pole piece, magnet, pole piece). The internal loop has far lower reluctance than the external path, so little flux reaches the workpiece.

**Rotary and sliding mechanical SPMs** are magnetically equivalent. Two magnet sets sit between pole pieces, and mechanical motion (instead of a coil pulse) changes them between parallel and antiparallel relative orientation. In a mechanical SPM both sets are typically NdFeB.

#### Lumped magnetic model of the two-magnet circuit

Model each magnet as an MMF source $\mathcal{F}_i = H_{c,i} l_i$ in series with an internal reluctance $\mathcal{R}_i$. In the ON state the sources are in parallel and drive a common external reluctance $\mathcal{R}_{ext}$:

$$\Phi_{ext} = \frac{\mathcal{F}_A/\mathcal{R}_A + \mathcal{F}_N/\mathcal{R}_N}{1 + \mathcal{R}_{ext}\left(1/\mathcal{R}_A + 1/\mathcal{R}_N\right)}$$

Here $A$ denotes the Alnico element and $N$ the NdFeB element. The magnetic potential across the external path is $U = \Phi_{ext}\mathcal{R}_{ext}$. The flux in the Alnico element is

$$\Phi_A = \frac{\mathcal{F}_A - U}{\mathcal{R}_A}$$

If $U > \mathcal{F}_A$, the stronger NdFeB element drives flux backwards through the Alnico, which stresses it against demagnetization. This is most pronounced with no workpiece in place (high $\mathcal{R}_{ext}$). A common design heuristic is to size the elements so that $\mathcal{F}_N$ is not much larger than $\mathcal{F}_A$ [Inference]. A margin check on the Alnico's operating point against its knee and coercivity is still required.

In the OFF state, the loop flux is approximately

$$\Phi_{loop} \approx \frac{\mathcal{F}_A + \mathcal{F}_N}{\mathcal{R}_A + \mathcal{R}_N + \mathcal{R}_{pp}}$$

where $\mathcal{R}_{pp}$ is the pole-piece reluctance. Both magnets then operate in a low-demagnetizing-field condition, which is why the OFF state is stable.

#### Permeance coefficient and Alnico geometry

A magnet's operating point on its demagnetization curve is set by the permeance coefficient:

$$P_c = \frac{B_d}{\mu_0 |H_d|} = \frac{l_m}{\mu_0 A_m \mathcal{R}_{ext}}$$

Alnico has low coercivity and needs a high $P_c$ to avoid irreversible loss. It is therefore normally a long, slender element (large $l_m/A_m$). The same geometry is convenient for winding a coil around it.

#### Switching pulse design

The coil must produce a field sufficient to reverse the Alnico. Neglecting other reluctances and eddy-current delay, the required field relates to ampere-turns by

$$H_{pulse} \approx \frac{NI}{l_A}$$

where $l_A$ is the Alnico length. The pulse field should exceed the Alnico coercivity by a comfortable margin to saturate it, commonly a multiple of $H_{cj}$ [Inference]. It must also remain small relative to the NdFeB coercivity so the fixed element is not disturbed.

Pulse energy from a capacitor bank:

$$E = \tfrac{1}{2}CV^2$$

The peak current is bounded by the supply and loop resistance:

$$I_{pk} \le \frac{V}{R_{total}}$$

The coil time constant is $\tau = L/R$. Eddy currents in solid steel yokes slow the internal field rise, so laminated or slit pole pieces can reduce pulse length requirements.

**Example**

An illustrative sizing (not a verified product design):

- Alnico rod length $l_A = 12\ \text{mm}$, target $H_{pulse} = 200\ \text{kA/m}$, giving $NI \approx 2400\ \text{A-turns}$.
- With $N = 160$ turns, the required peak current is about 15 A.
- A 2200 µF capacitor at 48 V and a total loop resistance of 2.4 Ω gives $I_{pk} \le 20\ \text{A}$ and stored energy $E \approx 2.53\ \text{J}$.

The actual pulse shape, inductance, and eddy-current effects must be measured on hardware.

#### Partial magnetization

Applying a pulse smaller than the saturating amplitude can leave the Alnico partially magnetized, giving an intermediate holding force. This has been explored in EPM research as a way to obtain adjustable force. Repeatability depends on temperature, magnetization history, and stray fields, so closed-loop sensing is advisable for any use that relies on intermediate states [Inference].

#### Drive electronics

| Block | Typical implementation | Purpose |
| --- | --- | --- |
| Energy storage | Low-ESR electrolytic or film capacitor bank | Supplies the short high-current pulse |
| Charger | Current-limited boost, flyback, or resistor-limited charger | Recharges between pulses without loading the supply |
| Pulse bridge | H-bridge of MOSFETs with gate drivers | Reverses pulse polarity (ON versus OFF) |
| Protection | Hardware current limit, TVS clamp, fuse, bleed resistor | Limits fault current and removes stored charge safely |
| Controller | MCU with timers and ADC | Sequencing, interlocks, diagnostics |
| State sensing | Hall sensor near the pole face, or flux-dependent inductance | Confirms ON/OFF state |
| Interface | 24 V digital I/O, fieldbus, or IO-Link | Robot or PLC integration |

#### EPM advantages and limitations

**Advantages:**

- No holding power and no heating at rest.
- Holds its last state through power loss.
- Fast, silent electrical switching with no moving parts.
- Cells can be arranged in arrays and switched independently.

**Limitations:**

- The ON-state force is lower than an equal-size NdFeB-only magnet, because part of the available magnet volume is Alnico.
- Alnico can lose magnetization from strong external fields (adjacent EPMs, heavy welding currents, impact fields).
- Release requires power. An unpowered system cannot release a held part unless a backup or manual method exists.
- The pulse driver adds cost and electrical complexity.

### Mechanically Switchable Permanent Magnets

#### Rotary-magnet type

One or more diametrically magnetized cylindrical magnets (commonly NdFeB) rotate inside a steel housing that forms the pole pieces. In the ON orientation the magnet axis lines up with the pole pieces and flux exits to the workpiece. Rotating by 90° or 180° (depending on design) short-circuits flux through the housing. Rotation may be by manual lever, pneumatic rotary actuator, or motor and gearbox.

#### Sliding or shifting array type

Two arrays of alternating-polarity magnets sit face to face. Aligned, the poles reinforce and drive external flux. Shifted by one pole pitch, adjacent fluxes cancel and recirculate internally. One array is moved by a cylinder, cam, or lead screw.

#### Pneumatic piston or lift-off type

A magnet is moved toward the contact face (ON) or retracted away from it (OFF). Retracting only increases the magnet-to-part distance, so the OFF state retains more residual pull than a true flux short-circuit design. These designs are mechanically simple but typically have a higher OFF-state residual force.

#### Actuation considerations

- Switching requires overcoming magnetic coupling between the moving elements, and the required torque or force grows with the rated holding force. Actuators must be sized with margin.
- The actuator must be positively held in each end position so that vibration or magnetic torque cannot back-drive it.
- Sealing against swarf, coolant, and dust is a design concern for the moving parts.
- Position feedback (limit switches or a Hall sensor) confirms state.

#### Advantages and limitations

**Advantages:** no pulse electronics, no stored-energy capacitors, and very high holding force with NdFeB (without the Alnico penalty). The ON force can be higher than an EPM of the same size.

**Limitations:** an actuator, linkage, and seals add mass, wear, and maintenance. Switching is generally slower than a pulse. Pneumatic versions need an air supply. Array-level individual control is harder than with EPM cells.

### Other Variants and Hybrids

- **Flux-cancelling electro-permanent (coil-neutralized permanent magnet):** a permanent magnet holds the part, and a coil carrying continuous current cancels the flux to release. Power is needed to stay OFF, so the device fails to the held (ON) state.
- **Permanent magnet with electromagnetic boost:** a permanent magnet provides base holding force and a coil can add or subtract flux. Common in some lifting magnets.
- **Magnetic latching solenoids and actuators:** these use the same pulse-switched, permanent-magnet-latched idea but produce motion instead of holding a ferromagnetic part.

### Gripper Design for Robots

**Pole layout and pitch.** Choose pole width and pitch from the workpiece thickness range (see the saturation estimate). Fine-pitch, multi-pole faces handle sheet metal and thin plate. Larger pole pitch handles thick plate and castings.

**Contact interface.** Keep pole faces flat and hard-coated or wear-plated. A thin non-magnetic wear plate adds a fixed air gap and costs force. Compliant or floating mounts help reconcile slightly non-flat parts.

**Multi-zone arrays.** An array of independently switchable EPM cells can pick patterned parts, release selectively into a nest, and activate only the cells under the part's footprint to avoid grabbing adjacent sheets.

**Mounting and interface.** Use a standard robot flange (for example ISO 9409-1) or a tool changer, with power, I/O, and any air supply through the changer. Place the center of the magnetic force near the part's center of mass to minimize peeling moments.

**Sensing.**

- Hall sensor at or near the pole face for flux state.
- Proximity or contact sensor for part presence.
- Optional load cell or force/torque sensor (shielded or spaced from the magnetic field) to verify payload.

**Release and peeling.**

- After switching OFF, lift away slowly or at a slight tilt so residual attraction does not drag the part.
- Ejector pins or stripper plates can help when residual force is non-negligible.
- Stacked sheets can cling together magnetically, so use sheet-separation techniques (fanning magnets, air knives) when picking from a stack.

**Field exposure.** Strong stray fields can disturb encoders, magnetic sensors, and force/torque sensors. Provide spacing, non-magnetic standoffs, or shielding. A commonly cited exclusion level for people with pacemakers and other implants is 0.5 mT (5 gauss), so mark and guard zones accordingly.

### Selection and Sizing Procedure

1. Define the payload mass $m$, orientation of the contact face (horizontal or vertical), peak acceleration $a$, and workpiece material, thickness, and surface condition.
2. Select the technology using the flowchart below.
3. Compute the required normal force for the loading case, with a safety factor $SF$ and a material/gap derating factor $k$.
4. Pick the pole pitch and contact area from the thickness range.
5. Verify the electrical or pneumatic supply (pulse energy, voltage, air pressure).
6. Plan sensing, interlocks, and release strategy.
7. Validate by testing on the real part.

Required rated force for two orientations:

$$F_{rated} \ge \frac{SF\, m (g + a)}{k} \quad \text{(contact face horizontal, load in normal direction)}$$



$$F_{rated} \ge \frac{SF\, m (g + a)}{\mu\, k} \quad \text{(contact face vertical, load carried by friction)}$$

```mermaid
flowchart TD
    A["Is the workpiece ferromagnetic?"] -->|No| Z["Use vacuum, mechanical or other noncontact methods"]
    A -->|Yes| B["Must the part stay held if power is lost?"]
    B -->|Yes| C["Need fast or multi-zone electrical switching?"]
    C -->|Yes| E["Electropermanent magnet"]
    C -->|No| F["Mechanically switchable permanent magnet"]
    B -->|No| D["Is continuous power draw and heat acceptable?"]
    D -->|Yes| G["Electromagnet"]
    D -->|No| E
```

**Example**

The following script performs a first-pass sizing check:

```python
import math

MU0 = 4e-7 * math.pi
G = 9.81

def maxwell_force(b_tesla, area_m2):
    """Normal force from magnetic pressure B^2/(2*mu0)."""
    return b_tesla**2 * area_m2 / (2 * MU0)

def required_rated_force(mass_kg, accel, orientation, mu, sf, derate):
    """Rated (catalog) pull-off force needed for the given loading case."""
    load = mass_kg * (G + accel)
    if orientation == "horizontal":      # load carried in the normal direction
        f_req = sf * load
    elif orientation == "vertical":      # load carried by friction
        f_req = sf * load / mu
    else:
        raise ValueError("orientation must be 'horizontal' or 'vertical'")
    return f_req / derate

def capacitor_energy(c_farads, v_volts):
    return 0.5 * c_farads * v_volts**2

# Interface force check: 1.0 T over 10 cm^2
print(f"Maxwell force: {maxwell_force(1.0, 10e-4):.1f} N")

# Payload: 5 kg, 5 m/s^2 peak accel, SF=3, mu=0.25, derate=0.7 (material and gap)
for ori in ("horizontal", "vertical"):
    f = required_rated_force(5.0, 5.0, ori, mu=0.25, sf=3.0, derate=0.7)
    print(f"Required rated force ({ori}): {f:.1f} N")

# EPM pulse energy: 2200 uF at 48 V, two pulses (ON and OFF) per cycle
e_pulse = capacitor_energy(2200e-6, 48.0)
e_cycle = 2 * e_pulse
print(f"Capacitor energy per pulse: {e_pulse:.3f} J")
print(f"Switching energy per cycle (upper bound): {e_cycle:.3f} J")

# Electromagnet comparison: 40 W held for 4 s per cycle
e_em = 40.0 * 4.0
print(f"Electromagnet energy per cycle: {e_em:.1f} J ({e_em / e_cycle:.1f}x EPM)")
```

**Output**

```text
Maxwell force: 397.9 N
Required rated force (horizontal): 317.4 N
Required rated force (vertical): 1269.4 N
Capacitor energy per pulse: 2.534 J
Switching energy per cycle (upper bound): 5.069 J
Electromagnet energy per cycle: 160.0 J (31.6x EPM)
```

The vertical-face case needs roughly four times the rated force of the horizontal case, which is why side-gripping steel parts magnetically is risky.

### Control Architecture and Firmware

A pulse-switched EPM needs a small state machine that ties charging, pulsing, and verification together and refuses unsafe commands.

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Off: init pulse and verify
    Off --> Charging: command ON
    Charging --> PulsingOn: capacitor ready
    PulsingOn --> Verifying: pulse complete
    Verifying --> On: flux above threshold
    Verifying --> Fault: flux below threshold after retry
    On --> PulsingOff: command OFF
    PulsingOff --> VerifyingOff: pulse complete
    VerifyingOff --> Off: residual flux below threshold
    VerifyingOff --> Fault: residual flux above threshold after retry
    Fault --> Unknown: operator reset
```

**Example**

An illustrative firmware sketch in C. Pin names, thresholds, and timings are placeholders. Real values depend on the coil, capacitor, driver, and sensor, and behavior varies with hardware. Hardware overcurrent protection should always back up firmware limits.

```c
#include <stdint.h>
#include <stdbool.h>
#include <stdlib.h>

/* Platform hooks, implemented per MCU */
extern void     gpio_set(uint8_t pin, bool level);
extern uint16_t adc_read_mv(uint8_t channel);   /* millivolts */
extern int32_t  hall_read_mt(void);             /* signed flux density, mT */
extern void     delay_us(uint32_t us);
extern void     delay_ms(uint32_t ms);
extern uint32_t millis(void);

/* Bridge: A_HI+B_LO drives a positive pulse (ON), B_HI+A_LO a negative one (OFF) */
enum { PIN_A_HI, PIN_A_LO, PIN_B_HI, PIN_B_LO, ADC_CAP };

#define CAP_MIN_MV        44000u   /* minimum capacitor voltage to pulse */
#define PULSE_US          8000u    /* nominal pulse width, tune on hardware */
#define PULSE_MAX_US      12000u   /* absolute software ceiling */
#define MIN_GAP_MS        200u     /* minimum time between pulses */
#define DEADTIME_US       5u       /* shoot-through protection */
#define HALL_ON_MIN_MT    40       /* calibrate per device */
#define HALL_OFF_MAX_MT   5

typedef enum { EPM_UNKNOWN, EPM_OFF, EPM_ON, EPM_FAULT } epm_state_t;

static epm_state_t g_state = EPM_UNKNOWN;
static uint32_t    g_last_pulse_ms = 0;

static void bridge_all_off(void) {
    gpio_set(PIN_A_HI, false); gpio_set(PIN_A_LO, false);
    gpio_set(PIN_B_HI, false); gpio_set(PIN_B_LO, false);
}

static bool fire_pulse(bool positive, uint32_t width_us) {
    if (width_us > PULSE_MAX_US)                        return false;
    if ((millis() - g_last_pulse_ms) < MIN_GAP_MS)      return false;
    if (adc_read_mv(ADC_CAP) < CAP_MIN_MV)              return false;

    bridge_all_off();
    delay_us(DEADTIME_US);
    if (positive) { gpio_set(PIN_A_HI, true); gpio_set(PIN_B_LO, true); }
    else          { gpio_set(PIN_B_HI, true); gpio_set(PIN_A_LO, true); }
    delay_us(width_us);
    bridge_all_off();

    g_last_pulse_ms = millis();
    return true;
}

static bool state_matches(epm_state_t target) {
    int32_t b = hall_read_mt();
    if (target == EPM_ON)  return b > HALL_ON_MIN_MT;
    return abs(b) < HALL_OFF_MAX_MT;
}

bool epm_set(epm_state_t target) {
    for (int attempt = 0; attempt < 2; attempt++) {
        if (!fire_pulse(target == EPM_ON, PULSE_US)) {
            delay_ms(MIN_GAP_MS);       /* wait for recharge or spacing */
            continue;
        }
        delay_ms(20);                   /* let eddy currents settle */
        if (state_matches(target)) { g_state = target; return true; }
    }
    g_state = EPM_FAULT;
    return false;
}
```

Notes on the sketch:

- Turning all switches off and waiting a dead time before enabling the new pair prevents shoot-through.
- A minimum gap and capacitor-voltage check prevent weak or back-to-back pulses.
- The retry-once-then-fault policy avoids repeated stress pulses on a failing device. A fault should be reported to the robot controller so the cell can stop safely.

### Robot-Cell Integration

#### Suggested I/O map

| Signal | Direction (from PLC/robot) | Meaning |
| --- | --- | --- |
| CMD_ON | Output | Rising edge requests magnetization |
| CMD_OFF | Output | Rising edge requests demagnetization |
| STATE_ON | Input | Flux sensor confirms ON |
| STATE_OFF | Input | Flux sensor confirms OFF |
| PART_PRESENT | Input | Proximity or contact sensor |
| FAULT | Input | Driver or verification fault |
| READY | Input | Capacitor charged and driver ready |

**Example**

An illustrative robot-side sequence in Python using a generic I/O interface:

```python
import time

class EPMGripper:
    def __init__(self, io, settle_s=0.05, timeout_s=0.5):
        self.io, self.settle_s, self.timeout_s = io, settle_s, timeout_s

    def _pulse_cmd(self, name):
        self.io.write(name, True)
        time.sleep(0.02)                    # command pulse width, hardware-dependent
        self.io.write(name, False)

    def _wait_for(self, name):
        t0 = time.monotonic()
        while time.monotonic() - t0 < self.timeout_s:
            if self.io.read("FAULT"):
                raise RuntimeError("EPM driver fault")
            if self.io.read(name):
                return True
            time.sleep(0.005)
        return False

    def magnetize(self):
        self._pulse_cmd("CMD_ON")
        return self._wait_for("STATE_ON")

    def demagnetize(self):
        self._pulse_cmd("CMD_OFF")
        return self._wait_for("STATE_OFF")


def pick_and_place(robot, grip, pick, place):
    robot.move_to(pick.above)
    robot.move_linear_until_contact(pick.pose, speed=0.05)
    if not grip.magnetize():
        robot.retreat()
        raise RuntimeError("magnetize failed")
    time.sleep(grip.settle_s)

    robot.move_linear(pick.above, speed=0.10)        # slow initial lift
    if not grip.io.read("PART_PRESENT"):
        grip.demagnetize()
        raise RuntimeError("part not detected after lift")

    robot.move_to(place.above)
    robot.move_linear(place.pose, speed=0.05)
    if not grip.demagnetize():
        raise RuntimeError("demagnetize failed; hold position and stop")
    robot.move_linear(place.above, speed=0.05)       # slow peel
    if grip.io.read("PART_PRESENT"):
        raise RuntimeError("part still attached after release")
```

**Output**

An illustrative run log:

```text
[00.000] MOVE above pick pose
[00.730] CONTACT detected at z=0.2031 m
[00.754] CMD_ON pulse sent
[00.789] STATE_ON confirmed (35 ms)
[00.844] LIFT slow, PART_PRESENT = True
[02.310] MOVE above place pose, descend
[02.920] CMD_OFF pulse sent
[02.951] STATE_OFF confirmed (31 ms)
[03.400] RETREAT slow, PART_PRESENT = False
CYCLE OK
```

If demagnetization fails, the correct reaction is to hold position and stop. Retracting would drag the part and could drop it.

### Safety, Standards, and Risk Mitigation

- **Fail-safe behavior:** EPM and SPM devices retain state through power loss, which is good for load retention. It also means an unpowered system cannot release the part electrically. Provide a defined manual release or recovery procedure. Some designs keep enough stored energy for a final release pulse [Inference].
- **Redundant state verification:** do not rely only on the commanded state. Verify with a flux sensor and a presence sensor before any motion that would be hazardous if the part dropped. The required integrity of this safety function follows from a risk assessment, for example per ISO 13849-1.
- **Robot cell safety:** ISO 10218-1 and -2 govern industrial robot and cell safety. Collaborative operation adds ISO/TS 15066 considerations.
- **Lifting-attachment standards:** if the device is used as a lifting attachment, relevant standards include EN 13155 (non-fixed load lifting attachments) and ASME B30.20 (below-the-hook lifting devices). Applicability depends on use and jurisdiction.
- **Load margins:** use a safety factor on the derated force. Dynamic robot loads, edge effects, and surface contamination all lower real holding force below catalog values.
- **Do not carry loads over personnel** on magnetic hold alone. Add mechanical backup where a drop would be hazardous.
- **Stored energy:** capacitor banks must have bleed resistors and clear discharge procedures before service.
- **Stray fields:** keep implants (pacemakers, neurostimulators), magnetic media, and sensitive instruments out of the field zone. Use warnings and exclusion areas.
- **Impact and pinch hazards:** strong magnets attract tools and workpieces suddenly. Define handling procedures.

### Residual Magnetism and Demagnetization

A ferromagnetic workpiece can retain remanent magnetization after contact with a strong magnetic field. This can cause chips to cling, arc blow during welding, errors in magnetic sensors and instruments, and part-to-part sticking.

Mitigation options:

- Reduce the OFF-state residual field by design (good flux short-circuiting).
- Use an AC decaying-field demagnetizer downstream if the process is sensitive.
- Use an air gap or non-magnetic spacer at release to reduce drag.
- Verify OFF-state residual field with a gaussmeter during commissioning.

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Weak holding force | Air gap, paint, scale, thin or low-permeability workpiece, partial magnetization | Clean faces, check thickness and material, verify full ON pulse, compare to derating curves |
| Part drops during motion | Shear overload, dynamic acceleration, edge pickup, oil film | Reduce acceleration, orient face horizontally, add friction aids or mechanical backup |
| EPM will not switch OFF | Insufficient pulse energy, low capacitor voltage, coil or driver fault | Measure capacitor voltage and pulse current, inspect coil resistance, check retry and fault logs |
| ON force degrades over time | Alnico partially demagnetized by stray fields or open-circuit operation | Re-pulse, check nearby strong fields, review operation without workpiece, replace element if irreversible loss |
| Residual pull after release | Imperfect flux short-circuit, workpiece remanence, pneumatic lift-off design | Slow peel, use stripper, demagnetize workpiece, review design |
| Driver overheating | High cycle rate, long pulse width | Limit pulse width and repetition rate, improve cooling |
| Sensor noise or errors near gripper | Stray magnetic field affecting sensors | Increase spacing, use non-magnetic standoffs or shielding, relocate sensors |
| Multiple sheets picked | Magnetic coupling between stacked sheets | Use separator or fanning magnets, lower force, smaller zones |

### Testing and Validation

- **Pull-off test:** use a load cell on a representative sample (same material, thickness, finish) and record the force-versus-gap curve.
- **Shear test:** pull laterally to find the slip load, with and without oil.
- **Cycle test:** run thousands of ON/OFF cycles while logging force, pulse energy, and driver temperature.
- **State repeatability:** check Hall-sensor readings in ON and OFF states across temperature.
- **Thermal check:** verify the device stays within the Alnico and NdFeB temperature limits, including the coil insulation limit.
- **Stray field mapping:** measure the field around the gripper to define exclusion zones and sensor spacing.
- **Drop and abuse tests:** confirm retention under vibration and shock, and the response to loss of power.

### Applications

- **Sheet metal handling:** picking laser-cut parts and blanks from nests or stacks, press-line loading and unloading. Multi-zone EPM arrays adapt the footprint to the part.
- **Machine tending:** gripping castings, forgings, and plates without jaws, giving open access to the part for other operations.
- **Workholding:** EPM and SPM chucks and fixtures hold steel parts for machining or welding without clamps.
- **Welding fixturing:** magnets hold plates for tacking. Strong currents and arc blow require checking.
- **Tool changing and docking:** magnetic couplers and connectors for quick-change tooling.
- **Modular and reconfigurable robots:** EPMs have been used in research on modular robot connection and programmable matter.
- **Climbing and crawler robots:** switchable magnets allow wheels or feet to attach to and release from steel surfaces.

### Limitations Summary

- Only ferromagnetic workpieces are suitable, and austenitic stainless steel, aluminum, copper, and plastics are not.
- Holding force depends strongly on material, thickness, surface condition, and gap, so catalog values are best-case.
- Shear capacity is limited by friction and is much lower than normal capacity.
- Stray fields can disturb nearby electronics and people with implants.
- Release is never perfectly clean because of residual magnetism.
- Elevated temperature can irreversibly weaken NdFeB, and strong external fields can disturb Alnico.

**Conclusion**

Electropermanent and mechanically switchable magnets give robotic end-effectors the controllability of an electromagnet with the zero-holding-power and state-retention advantages of permanent magnets. EPMs suit fast, silent, multi-zone electrical switching and use a pulse driver with state sensing. Mechanical SPMs suit high-force holding where a simple actuator is acceptable. In both cases, safe use depends on correct force sizing with derating and safety factors, verified state feedback, controlled release, awareness of residual magnetism, and attention to stray fields and standards.

**Related Topics**

- Electromagnetic gripper design and coil thermal limits
- Permanent magnet gripper circuits and Halbach arrays
- Magnetic circuit simulation with finite element analysis
- Sheet separation and destacking for magnetic grippers
- Magnetic tool changers and couplers
- Electroadhesive and gecko-inspired noncontact or low-contact grippers
- Hall-sensor-based gripper state sensing and diagnostics
- Functional safety for end-effectors (ISO 13849-1, ISO 10218)
- Demagnetization and residual magnetism control
- Magnetic climbing robots and switchable-adhesion feet