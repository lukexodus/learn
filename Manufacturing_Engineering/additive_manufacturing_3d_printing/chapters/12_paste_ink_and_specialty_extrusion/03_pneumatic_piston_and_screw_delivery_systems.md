## Pneumatic, Piston and Screw Delivery Systems


### Overview

Extrusion of pastes, inks and other yield-stress materials requires a delivery system that converts a command (pressure, plunger position, or shaft rotation) into a controlled volumetric flow $Q$ through a nozzle. Three architectures dominate:

- **Pneumatic (pressure-controlled):** compressed gas pushes the material. The operator sets pressure $P$, and the flow $Q$ emerges from the material rheology and nozzle geometry.
- **Piston (displacement-controlled):** a mechanically driven plunger forces a known volume out of a barrel. The operator sets $Q$, and the pressure $P$ emerges.
- **Screw (rotary displacement):** an auger, screw or progressive cavity rotor conveys material along a channel. The flow is approximately a geometric displacement per revolution minus leakage ("slip") that grows with back-pressure.

The central design axis is **pressure-controlled versus displacement-controlled** delivery. It determines start/stop behavior, dose repeatability, sensitivity to rheology drift, and the control strategy.

**Key Points**

- Pneumatic systems are the simplest and gentlest, but flow is only indirectly controlled and depends on fill level, trapped gas and material rheology.
- Piston systems give direct volumetric control and the highest practical pressure, but the effective resolution is limited by system compliance, plunger friction and stepper quantization.
- Screw systems suit continuous, large-volume or very viscous feeds, but a plain screw is a poor pressure generator for thin pastes at low flow. Positive-displacement variants (progressive cavity, pressure-fed auger valve) are preferred for dosing.
- All three must be sized from the nozzle pressure drop. Because of the $R^{-4}$ dependence of capillary flow, small nozzles drive pressure, force and torque requirements sharply upward.
- Numerical values in this reference are starting points. Behavior varies with hardware, firmware version, formulation, temperature and wear, and must be calibrated per material.

---

### Delivery Architectures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-label="Delivery architectures (svg_diagram)" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Delivery Architectures (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold">Delivery Architectures (svg_diagram)</text>
<text x="150" y="50" text-anchor="middle" font-weight="bold">A. Pneumatic</text>
<text x="45" y="76" text-anchor="middle">Air in</text>
<rect x="15" y="82" width="60" height="22" rx="3" fill="none" stroke="currentColor" />
<text x="45" y="97" text-anchor="middle">Regulator</text>
<line x1="45" y1="104" x2="45" y2="112" stroke="currentColor" />
<rect x="15" y="112" width="60" height="22" rx="3" fill="none" stroke="currentColor" />
<text x="45" y="127" text-anchor="middle">3/2 valve</text>
<line x1="45" y1="134" x2="45" y2="150" stroke="currentColor" stroke-dasharray="3 2" />
<text x="45" y="164" text-anchor="middle">vent</text>
<line x1="75" y1="123" x2="100" y2="123" stroke="currentColor" />
<rect x="100" y="80" width="100" height="190" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="102" y="82" width="96" height="60" fill="#4a90d9" fill-opacity="0.15" />
<text x="150" y="116" text-anchor="middle">air headspace</text>
<rect x="102" y="142" width="96" height="10" fill="#888888" fill-opacity="0.6" />
<text x="206" y="151">follower</text>
<rect x="102" y="152" width="96" height="118" fill="#e8913a" fill-opacity="0.35" />
<text x="150" y="215" text-anchor="middle">paste</text>
<polygon points="110,270 190,270 156,330 144,330" fill="#e8913a" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="150" y="350" text-anchor="middle">Q depends on P, rheology, nozzle</text>
<text x="450" y="50" text-anchor="middle" font-weight="bold">B. Piston</text>
<rect x="420" y="62" width="60" height="22" rx="3" fill="none" stroke="currentColor" />
<text x="450" y="77" text-anchor="middle">Stepper</text>
<polyline points="450,84 440,90 460,96 440,102 460,108 450,114" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="102">leadscrew</text>
<rect x="445" y="114" width="10" height="36" fill="#888888" fill-opacity="0.6" stroke="currentColor" />
<rect x="400" y="130" width="100" height="140" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="402" y="150" width="96" height="10" fill="#888888" fill-opacity="0.6" />
<rect x="402" y="160" width="96" height="110" fill="#e8913a" fill-opacity="0.35" />
<text x="450" y="220" text-anchor="middle">paste</text>
<polygon points="410,270 490,270 456,330 444,330" fill="#e8913a" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="450" y="350" text-anchor="middle">Q = A_b x v_p</text>
<text x="750" y="50" text-anchor="middle" font-weight="bold">C. Screw</text>
<rect x="720" y="62" width="60" height="22" rx="3" fill="none" stroke="currentColor" />
<text x="750" y="77" text-anchor="middle">Motor</text>
<rect x="700" y="110" width="100" height="160" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="702" y="112" width="96" height="156" fill="#e8913a" fill-opacity="0.25" />
<rect x="746" y="84" width="8" height="171" fill="#888888" fill-opacity="0.6" stroke="currentColor" />
<polyline points="704,135 796,147 704,159 796,171 704,183 796,195 704,207 796,219 704,231 796,243 704,255" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="800" y="118" width="40" height="14" fill="none" stroke="currentColor" />
<text x="820" y="129" text-anchor="middle" font-size="10">feed</text>
<text x="806" y="150">pressurized</text>
<text x="806" y="164">or hopper</text>
<polygon points="710,270 790,270 756,330 744,330" fill="#e8913a" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="750" y="350" text-anchor="middle">Q = V_rev x N - Q_slip</text>
<text x="450" y="372" text-anchor="middle" font-size="11">Pressure-controlled: P set, Q emerges. Displacement-controlled: Q set, P emerges.</text>
</svg>

---

### Governing Fluid Mechanics

#### Rheological Model

Pastes and inks are commonly described by the **Herschel–Bulkley** model: a fluid with a yield stress $\tau_y$ below which it does not flow, and a power-law (shear-thinning for $n<1$) response above it.

$$\tau = \tau_y + K\dot{\gamma}^{\,n} \quad (\tau > \tau_y)$$

Here $K$ is the consistency index and $n$ the flow index. The **Bingham** model is the special case $n=1$ with plastic viscosity $\mu_p$. Real formulations are also thixotropic (viscosity recovers over time after shear), prone to **wall slip**, and, for high-solids pastes, prone to **liquid-phase migration** (binder expelled from the particle network under pressure gradients).

#### Capillary (Nozzle) Flow

For a straight round capillary of radius $R$ and length $L$ under pressure drop $\Delta P$, the wall shear stress is:

$$\tau_w = \frac{R\,\Delta P}{2L}$$

Flow starts only when $\tau_w > \tau_y$, giving a minimum (yield) pressure:

$$\Delta P_y = \frac{2L\tau_y}{R}$$

For a Newtonian fluid (Hagen–Poiseuille):

$$Q = \frac{\pi R^4 \Delta P}{8\mu L}$$

For a Bingham fluid (Buckingham–Reiner), with $\varphi = \tau_y/\tau_w$:

$$Q = \frac{\pi R^4 \Delta P}{8\mu_p L}\left[1 - \frac{4}{3}\varphi + \frac{1}{3}\varphi^4\right]$$

When $\varphi \ll 1$, a first-order inversion gives $\Delta P \approx \frac{8\mu_p L Q}{\pi R^4} + \frac{4}{3}\cdot\frac{2L\tau_y}{R}$.

For a power-law fluid:

$$Q = \frac{\pi n R^3}{3n+1}\left(\frac{R\,\Delta P}{2KL}\right)^{1/n}$$

so on log–log axes $Q \propto \Delta P^{1/n}$. This is the basis for fitting $n$ from measured pressure–flow data.

The wall shear rate for a power-law fluid uses the Rabinowitsch correction:

$$\dot{\gamma}_w = \frac{3n+1}{4n}\cdot\frac{4Q}{\pi R^3}$$

#### Entrance (Contraction) Pressure Drop

Converging from a barrel of diameter $D_0$ to a nozzle of diameter $D$ adds an entrance loss. The empirical **Benbow–Bridgwater** paste-extrusion relation combines entrance and land contributions:

$$P = 2\left(\sigma_0 + \alpha V^{m}\right)\ln\frac{D_0}{D} + 4\left(\tau_0 + \beta V^{k}\right)\frac{L}{D}$$

Here $V$ is the extrudate velocity, and $\sigma_0,\alpha,m$ (bulk/entrance) and $\tau_0,\beta,k$ (wall/land) are fitted from extrusions at several $V$, $L/D$ and $D_0/D$ ratios.

#### Mass Conservation and Flow Matching

The volumetric flow must equal the deposition demand:

$$Q = A_b v_p = v_{print}\,w\,h \approx v_{print}\frac{\pi d_f^2}{4}$$

Here $A_b$ is the barrel cross-section, $v_p$ the plunger velocity, $w$ and $h$ the deposited strand width and height, and $d_f$ the filament diameter for a round strand. Die swell ratio $B = d_f/d_n$ (extrudate diameter over nozzle diameter) shifts the required $Q$ for a given strand width and is determined empirically.

#### Compliance and Time Constants

Any elastic or compressible element (trapped gas, tubing, syringe wall, plunger stopper, the paste itself) behaves as a hydraulic compliance $C = \Delta V/\Delta P$. Together with the nozzle's hydraulic resistance $R_h = \Delta P/Q$, it forms a lumped first-order lag:

$$\tau = R_h C_{sys}$$

The volume that must be displaced to reach operating pressure, and which is later released as ooze, is $V_{loss} = C_{sys}\Delta P_{op}$. For gas with volume $V_g$ at absolute pressure $P_{abs}$ under isothermal behavior, $C_g = V_g/P_{abs}$. Even microliter-scale bubbles in a paste add large compliance relative to the liquid.

#### Viscous Heating

An adiabatic upper bound on temperature rise from pressure-driven dissipation is:

$$\Delta T_{ad} = \frac{\Delta P}{\rho c_p}$$

This is negligible at 0.1 MPa but can reach several kelvin at tens of MPa, which matters for thermally sensitive or reactive materials. Screw systems add shear heating from the channel shear rate $\dot{\gamma} \approx \pi D N / h$.

---

### Pneumatic Delivery

#### Architecture and Components

- **Gas supply:** compressed air or inert gas (nitrogen for oxidation- or moisture-sensitive materials), dried and filtered. Sterile applications add a 0.2 µm inline filter.
- **Regulator:** a precision manual regulator, or an electro-pneumatic proportional regulator accepting an analog setpoint for programmable pressure.
- **Valve:** a 3/2-way solenoid valve connects the barrel to supply (extrude) or to exhaust (vent). Venting is essential for fast stop.
- **Barrel and cap:** a syringe, cartridge or stainless reservoir with a pressure adapter cap and Luer-lock or threaded nozzle interface.
- **Follower (piston plug):** a floating plunger between gas and paste prevents gas blow-through ("tunneling"), reduces dissolution and entrainment of gas, and improves emptying of viscous materials.
- **Sensors:** a pressure transducer on the headspace line enables closed-loop control. A vacuum port enables suck-back.

#### Pressure–Flow Behavior

Because $Q$ is set indirectly, flow depends on $\tau_y$, $K$, $n$, temperature, nozzle radius and land length, and any plunger friction. The force balance on the paste is $F = P A_b$, and the effective pressure at the paste is $P - F_f/A_b$ where $F_f$ is follower friction. A pneumatic cylinder driving a plunger instead of gas acting directly on the paste intensifies pressure by the area ratio:

$$P_{paste} = P_{air}\frac{A_c}{A_b}\,\eta$$

where $A_c$ is the cylinder piston area and $\eta$ the mechanical efficiency.

**Advantages:** very simple, no moving parts, gentle on cells and fibers, high force from small hardware, wide viscosity range, and a wide range of barrel sizes.

**Limitations:**

- No direct volumetric control, and flow drifts with fill level, temperature and rheology.
- Pressure rise and decay lag from headspace compliance.
- Gas can dissolve in or tunnel through the material.
- Polymer barrels and fittings have pressure ratings, which vary by vendor (verify against the manufacturer's ratings). Metal barrels and cartridges allow considerably higher pressures.

#### Dynamics: Lag, Ooze and Compensation

When the valve closes without venting, trapped headspace pressure continues to drive flow with time constant $\tau = R_h C_g$. For a Newtonian-equivalent resistance, $\tau = \frac{8\mu L V_g}{\pi R^4 P_{abs}}$. For yield-stress pastes, flow ceases when the headspace pressure falls to $\Delta P_y$, but the volume expelled before then can be substantial. Practical measures:

- **Vent actively** with a 3/2 valve to exhaust and minimize the dead volume between valve and barrel.
- **Pre-open and pre-close:** command the valve at $t_{open} = t_{move\,start} - \tau_{on}$ and $t_{close} = t_{move\,end} - \tau_{off}$, where $\tau_{on}$ and $\tau_{off}$ are measured response delays.
- **Suck-back:** apply brief vacuum after closing to retract the meniscus.
- **Reduce headspace** by using appropriately sized barrels and a follower.
- **Pressure modulation with speed:** scale the pressure setpoint with print speed ($Q \propto v_{print}$). For $n<1$, the required $\Delta P$ rises more slowly than linearly with $Q$, so a pressure-versus-speed lookup table fitted from calibration is more accurate than a linear scale.

#### Closed-Loop Pneumatics

```mermaid
flowchart LR
    SP["Pressure setpoint from speed or G-code"] --> PID["PI controller plus feedforward"]
    PID --> REG["Proportional regulator"]
    REG --> BAR["Barrel headspace and paste"]
    BAR --> NOZ["Nozzle flow Q"]
    BAR --> SENS["Pressure sensor"]
    SENS --> PID
```

A pressure sensor on the headspace line allows the loop to hold $P$ against supply fluctuation, but it does not measure flow. Adding a mass-flow measurement (scale feedback, or an inline flow sensor in compatible fluids) closes the outer loop on $Q$.

**Example (Arduino-style skeleton for pressure hold with valve gating)**

```cpp
// Example scaling: 0.5-4.5 V transducer = 0-600 kPa; gains must be tuned per system
const int PIN_SENSOR = A0, PIN_REG = 9, PIN_VALVE = 7;
float Kp = 0.8, Ki = 2.0, integ = 0.0, setpoint_kPa = 110.0;
bool extrude = false;
unsigned long tPrev;

float readKPa() {
  float v = analogRead(PIN_SENSOR) * (5.0 / 1023.0);
  return (v - 0.5) / 4.0 * 600.0;
}

void setup() {
  pinMode(PIN_VALVE, OUTPUT);
  pinMode(PIN_REG, OUTPUT);
  Serial.begin(115200);
  tPrev = millis();
}

void loop() {
  if (Serial.available()) {
    char c = Serial.read();
    if (c == 'E') extrude = true;
    if (c == 'S') extrude = false;
  }
  digitalWrite(PIN_VALVE, extrude ? HIGH : LOW);   // LOW = vent to exhaust

  unsigned long now = millis();
  float dt = (now - tPrev) / 1000.0;
  if (dt < 0.01) return;
  tPrev = now;

  float e = setpoint_kPa - readKPa();
  integ = constrain(integ + e * dt, -50.0, 50.0);   // anti-windup clamp
  float u = Kp * e + Ki * integ + setpoint_kPa * (255.0 / 600.0);  // feedforward term
  analogWrite(PIN_REG, constrain((int)u, 0, 255));  // PWM to 0-10 V stage driving regulator
}
```

---

### Piston Delivery

#### Drive Variants

- **Leadscrew/ballscrew plunger drive:** a stepper or servo drives a nut that pushes the plunger rod. This is the most common arrangement in desktop paste printheads.
- **Direct-drive vs geared:** gear reduction lowers the plunger speed per motor step and multiplies force, trading speed range for resolution.
- **Linear actuator or voice-coil/solenoid drive:** compact, with limited stroke or force.
- **Pneumatically driven piston:** a pneumatic cylinder pushes the plunger. This combines simple control with intensification and a mechanical separation of gas from paste.
- **Hydraulic piston:** gives high force at high stiffness for large cartridges, with more plumbing and seal complexity.
- **Remote (Bowden-style) piston with tubing:** the barrel sits off the gantry and a tube carries paste to the nozzle. Tube compliance and extra dead volume degrade start/stop response, so this is typically used for large-area or heavy systems.

#### Kinematics and Resolution

Plunger velocity from a screw drive with lead $p$ (mm of travel per revolution), $N_s$ full steps per revolution, microstepping factor $\mu$ and gear ratio $g$:

$$\Delta x = \frac{p}{N_s\,\mu\,g}, \qquad v_p = f_{step}\,\Delta x, \qquad \Delta V = A_b\,\Delta x$$

Here $f_{step}$ is the microstep pulse frequency. For a barrel inner diameter $D_b$, $A_b = \pi D_b^2/4$. The firmware steps-per-mm value is $\frac{N_s\mu g}{p}$.

**Key Points**

- Smaller barrels give finer dispensed volume per microstep and a higher step rate at a given $Q$, which avoids low-frequency stepper resonance and pulsatile motion. The cost is less material per fill and higher pressure per unit force requirement being easier to meet.
- The mechanical $\Delta V$ per microstep is a theoretical lower bound. Effective resolution is limited by compliance, plunger stick–slip and backlash, so true deposition resolution is usually coarser.

#### Force and Pressure Capability

The force on the plunger is $F = P A_b$. For a screw drive with lead $p$, motor torque $T$ and screw efficiency $\eta$:

$$F = \frac{2\pi\eta T}{p}$$

so the achievable pressure is $P_{max} = F_{max}/A_b$, which scales as $D_b^{-2}$. Smaller barrels reach higher pressure from the same motor. Limiting motor current (torque) also limits maximum pressure, which serves as a crude overpressure safeguard. Better practice is a **load cell** between the push block and plunger: $P_{est} \approx (F_{meas} - F_f)/A_b$, usable as a pressure feedback or safety interlock.

#### Compliance and Backlash

Sources of compliance in a piston system include the barrel wall (polymer barrels are more compliant than metal), the elastomeric plunger stopper, the Luer or fitting interface, tubing, and entrained air. The consequences are:

- **Delayed start:** the plunger must first displace $V_{loss} = C_{sys}\Delta P_{op}$ before steady flow begins.
- **Ooze after stop:** the stored volume releases through the nozzle with time constant $\tau = R_h C_{sys}$.
- **Mitigation:** use metal or thick-wall barrels, avoid long tubing, degas the paste, and apply retraction (a small negative plunger move) at stops plus a prime move at starts. Use anti-backlash nuts or preloaded ball screws and a rigid coupling.

#### Dual-Piston and Mixed Systems

For two-part materials (silicones, epoxies) with a static mixer, ganged plungers on dual cartridges set the mix ratio by barrel area ratio when driven at the same plunger velocity:

$$\frac{Q_A}{Q_B} = \frac{A_A}{A_B}$$

Static mixers add their own pressure drop and dead volume, which must be included in $\Delta P$ and in waste estimates.

---

### Screw Delivery

#### Variants

- **Auger valve (screw dispensing valve):** a short screw in a tube meters a defined volume per revolution. It is typically pressure-fed (pneumatic reservoir above) so the flights fill completely. The screw seals the flow path when stopped, giving good shut-off, and reverse rotation can provide suck-back.
- **Progressive cavity (Moineau) pump:** a helical rotor turning eccentrically in a double-helix elastomer stator forms sealed cavities that advance axially. Delivery is nearly pulse-free, approximately proportional to speed, and tolerant of shear-sensitive or abrasive pastes. It is limited by stator wear, swelling from solvents and compression set.
- **Single-screw micro-extruder printhead:** a miniature screw conveys paste, clay, food or granular feedstock from a hopper to the nozzle. It is used for large-format clay, cementitious and food printing, where long runs and large volumes matter.
- **Combined systems:** a high-pressure pump (progressive cavity or piston) feeds a hose to a screw or valve printhead that provides local metering and shut-off.

#### Flow Models

For a conventional metering channel, the Newtonian shallow-channel model gives net flow as drag flow minus pressure (back) flow:

$$Q = Q_d - Q_p$$



$$Q_d = \tfrac{1}{2}\pi^2 D^2 N h \sin\phi\cos\phi$$



$$Q_p = \frac{\pi D h^3 \sin^2\phi}{12\mu}\cdot\frac{\Delta P}{L}$$

Here $D$ is the screw (barrel) diameter, $N$ the rotation speed in rev/s, $h$ the channel depth, $L$ the axial length of the metering section, and $\phi$ the helix angle with $\tan\phi = p/(\pi D)$ for pitch $p$. Leakage over the flight clearance is neglected and adds further back-flow. Drag flow is nearly independent of viscosity, while pressure flow scales inversely with viscosity, so low-viscosity or shear-thinned pastes slip more.

Setting $Q=0$ gives the maximum pressure the screw can build:

$$\Delta P_{max} = \frac{6\pi\mu N D L\cot\phi}{h^2}$$

For a progressive cavity pump with rotor diameter $d$, eccentricity $e$ and stator pitch length $p_s$, the displacement per revolution is:

$$V_{rev} = 4\,e\,d\,p_s, \qquad Q = V_{rev}N - Q_{slip}(\Delta P,\mu,\text{clearance})$$

The slip term increases with pressure and with wear, and decreases with viscosity. Auger valves follow the same logic: $V_{dose} \approx (\text{displacement per revolution})\times(\text{revolutions}) - \text{slip}$.

For granular or crumbly feedstocks, forward conveying depends on friction: the barrel-surface friction must exceed the screw-surface friction (the Darnell–Mol solids-conveying picture). This is why polished screws and grooved or rough barrels are used for solids feeding.

**Example (plain screw as pressure generator)**

Consider a Newtonian estimate with $D=10$ mm, $h=1.5$ mm, $p=10$ mm (so $\phi \approx 17.7^\circ$ and $\cot\phi = \pi$), $L=30$ mm and $\mu = 10$ Pa·s.

- At $N = 1$ rev/s, $Q_d \approx 214$ mm³/s and $\Delta P_{max} \approx 79$ kPa.
- To deliver a small flow of about 1 mm³/s against roughly 111 kPa requires $N \approx 1.4$ rev/s, at which $Q_d \approx 300$ mm³/s and $Q_p \approx 299$ mm³/s.

The net flow is therefore the small difference of two large terms and is hypersensitive to viscosity, clearance and temperature. [Inference] The higher apparent viscosity of a yield-stress paste at low channel shear rates would raise $\Delta P_{max}$, but the sensitivity conclusion is expected to hold. This is why plain screws are poor fine-dosing pressure sources and positive-displacement designs are preferred.

#### Feeding, Shear and Control

- **Starvation and air:** unfilled flights entrain air and cause pulsing. Use pressurized feed, a stuffer, or a vacuum de-airing chamber (common in ceramic extrusion).
- **Shear exposure:** the channel shear rate is $\dot{\gamma} \approx \pi D N/h$, and clearances and flight tips concentrate shear. Screw delivery is generally unfavorable for living cells and fragile fibers compared with low-pressure pneumatic or large-bore piston delivery.
- **Heating:** viscous dissipation $\approx \mu\dot{\gamma}^2$ per unit volume can raise paste temperature, especially for reactive or thermally sensitive materials.
- **Control:** use a servo or encoder-equipped BLDC drive for speed, monitor motor torque as a viscosity or blockage surrogate, and place a pressure transducer at the head where possible. Stop with reverse rotation to decompress.
- **Wear and chemistry:** abrasive fillers wear screws and stators. Solvents can swell elastomer stators, and dry running damages them.

---

### Comparative Selection

| Attribute | Pneumatic | Piston | Screw / progressive cavity |
| --- | --- | --- | --- |
| Controlled variable | Pressure | Plunger displacement (volume) | Rotation (volume per revolution) |
| Flow determinant | Pressure, rheology, nozzle | Plunger speed, barrel area | Speed, geometry, slip |
| Start/stop response | Gas-compliance lag, needs venting | Stored compliance, use retract/prime | Good (positive displacement), reverse for suck-back |
| Dose repeatability | Moderate, drifts with fill level and temperature | High, limited by compliance | High for progressive cavity and auger valve |
| Pressure capability | Set by barrel and fittings | Highest, set by barrel and drive force | Set by stage count, elastomer and clearance |
| Shear/damage to payload | Lowest | Low | Highest |
| Dead volume/waste | Low | Low to moderate | Moderate to high |
| Viscosity range | Wide | Wide | Best for high viscosity |
| Cost/complexity | Lowest | Moderate | Highest |
| Scalability to large volumes | Limited by barrel size | Limited by barrel stroke | Excellent (continuous feed) |
| Typical uses | Bioinks, inks, silicones, lab-scale | Ceramics, high-pressure inks, precise dosing | Clay, cementitious, food, adhesives, large format |

```mermaid
flowchart TD
    A["Define material: yield stress, viscosity, particle size, shear sensitivity"] --> B{"Shear-sensitive payload such as cells or fibers?"}
    B -- Yes --> C{"Need absolute volumetric dosing?"}
    C -- No --> P["Pneumatic, low pressure, wide nozzle"]
    C -- Yes --> D["Piston, large barrel, low plunger speed"]
    B -- No --> E{"Required pressure above about 1 MPa or very high viscosity?"}
    E -- Yes --> F{"Continuous long run or large volume?"}
    F -- Yes --> G["Screw or progressive cavity, pressure-fed"]
    F -- No --> H["Piston with rigid metal barrel"]
    E -- No --> I{"Need fast start-stop and repeatable dosing?"}
    I -- Yes --> J["Piston or auger valve"]
    I -- No --> K["Pneumatic time-pressure"]
```

---

### Worked Sizing Example

**Example**

Inputs: a Bingham-type paste with $\tau_y = 150$ Pa, $\mu_p = 10$ Pa·s and an assumed bulk entrance yield $\sigma_0 = 400$ Pa. The nozzle is 0.4 mm ID with a 6 mm straight land, printing at 8 mm/s with a strand diameter equal to the nozzle diameter. The piston drive is a direct-drive T8×2 leadscrew (2 mm lead) with a 200-step motor at 16× microstepping, compared across 10 mL (14.5 mm ID) and 1 mL (4.78 mm ID) barrels.

```python
import math

def area_mm2(d_mm):
    return math.pi * (d_mm / 2) ** 2

def bingham_dp_pa(q_m3s, r_m, l_m, tau_y, mu_p):
    """First-order Buckingham-Reiner: valid when tau_y / tau_w is small."""
    dp_viscous = 8 * mu_p * l_m * q_m3s / (math.pi * r_m ** 4)
    dp_yield = (4 / 3) * (2 * l_m * tau_y / r_m)
    return dp_viscous + dp_yield

def entry_dp_pa(sigma0, d_barrel_mm, d_nozzle_mm):
    return 2 * sigma0 * math.log(d_barrel_mm / d_nozzle_mm)

d_n, v_print = 0.4, 8.0
L_land = 6.0
tau_y, mu_p, sigma0 = 150.0, 10.0, 400.0
barrels = {"10 mL": 14.5, "1 mL": 4.78}
full_steps, microsteps, lead = 200, 16, 2.0

q = v_print * area_mm2(d_n)
print(f"Q = {q:.4f} mm^3/s")
dp_cap = bingham_dp_pa(q * 1e-9, d_n / 2 * 1e-3, L_land * 1e-3, tau_y, mu_p)
print(f"capillary dP = {dp_cap / 1e3:.1f} kPa")
for name, d_b in barrels.items():
    a_b = area_mm2(d_b)
    dp = dp_cap + entry_dp_pa(sigma0, d_b, d_n)
    v_p = q / a_b
    dx = lead / (full_steps * microsteps)
    print(f"{name}: A_b={a_b:.2f} mm^2, dP={dp / 1e3:.1f} kPa, F={dp * a_b * 1e-6:.1f} N, "
          f"v_p={v_p:.4f} mm/s, step rate={v_p / dx:.1f} Hz, dV/step={a_b * dx:.4f} uL")
```

**Output**



```
Q = 1.0053 mm^3/s
capillary dP = 108.0 kPa
10 mL: A_b=165.13 mm^2, dP=110.9 kPa, F=18.3 N, v_p=0.0061 mm/s, step rate=9.7 Hz, dV/step=0.1032 uL
1 mL: A_b=17.94 mm^2, dP=110.0 kPa, F=2.0 N, v_p=0.0560 mm/s, step rate=89.6 Hz, dV/step=0.0112 uL
```

Interpretation:

- **Validity check:** $\tau_w = R\Delta P/(2L) \approx 1.8$ kPa, so $\varphi = \tau_y/\tau_w \approx 0.083$, which supports the first-order approximation.
- **Pneumatic:** a regulator setpoint of roughly 1.1 bar gauge at the paste surface is the nominal requirement. Add margin for follower friction, fittings and rheology variation, then tune.
- **Piston, 10 mL barrel:** the force is about 18 N plus plunger friction, but the required step rate is only about 10 Hz, which risks pulsatile motion and low-speed stepper resonance. The 1 mL barrel needs about 2 N and a step rate near 90 Hz, giving smoother delivery.
- **Run length:** at $Q \approx 1.0$ mm³/s, a 1 mL fill lasts about 16.6 minutes and corresponds to roughly 8 m of printed strand at this speed.
- **Trapped-gas lag:** with 5 mL of unvented headspace at about 2.1 bar absolute and $R_h = \Delta P/Q \approx 1.07\times10^{14}$ Pa·s/m³, the linearized $\tau = R_h C_g \approx 2.5\times10^{3}$ s (about 42 min). Trapped headspace pressure cannot be relied on to decay, so the valve must vent. For a yield-stress paste, flow actually stops once pressure falls to the yield pressure, but the expelled volume can still be significant.

**Example (G-code for the 1 mL barrel, Marlin-style firmware)**

```gcode
M302 S0            ; allow cold extrusion (syntax and behavior vary by firmware version)
M83                ; relative extruder moves (E = mm of plunger travel)
M92 E1600          ; steps/mm: 200 x 16 / 2 mm lead = 1600
G1 E0.05 F6        ; prime: 0.05 mm of plunger travel ~ 0.9 mm^3
G4 P500            ; dwell while pressure builds
G1 X20 E0.1401 F480 ; 20 mm line at 8 mm/s; E = 20 x (0.1257 mm^2 / 17.94 mm^2)
G1 E-0.03 F12      ; retract to relieve pressure (tune empirically)
```

The per-millimetre plunger travel is $\Delta E = \frac{\pi d_f^2/4}{A_b} \approx 0.0070$ mm per mm of path for this barrel and strand. Verify firmware steps, speed limits and feed-rate units on the actual controller.

---

### Calibration and Process Control

- **Gravimetric flow calibration:** extrude for a time $t$ at a fixed setting, weigh the mass $m$, and compute $Q = \frac{m}{\rho t}$. Repeat across several pressure or plunger-speed settings and across fill levels.
- **Pressure–flow fitting (pneumatic):** plot $\log Q$ against $\log \Delta P$. The slope at high flow estimates $1/n$, and the low-flow cutoff estimates the yield pressure $\Delta P_y$.
- **Flow multiplier:** after calibration, apply an extrusion multiplier (ratio of measured to commanded volume) and a die-swell factor to match deposited strand width.
- **Start/stop timing:** measure the lag from command to first flow ($\tau_{on}$) and from command to flow stop ($\tau_{off}$) with a camera or scale, then apply the pre-open/pre-close offsets or prime/retract distances.
- **Temperature:** hold barrel and nozzle temperature constant or compensate setpoints, since viscosity is typically strongly temperature dependent for pastes and hydrogels.
- **Homogeneity:** mix and degas (centrifugal or vacuum) before loading. Re-stir sedimenting inks. Avoid long dwells at high pressure for high-solids pastes.
- **Nozzle sizing rule of thumb:** keep nozzle diameter at least roughly 10× the largest particle size to limit bridging and clogging.

---

### Material-Specific Guidance

| Material class | Common delivery | Notes |
| --- | --- | --- |
| Hydrogel bioinks (alginate, GelMA, collagen) | Pneumatic (low pressure) or piston | Gentle delivery, temperature control, sterile filtered gas. Pneumatic pressures of about 10–300 kPa are commonly reported (indicative, varies with nozzle and formulation). |
| Silicones (shear-thinning PDMS, two-part) | Pneumatic or piston, dual-cartridge with static mixer | Degas thoroughly. Account for pot life and mixer pressure drop. |
| Ceramic and clay pastes | Piston (high solids), screw/auger (large volume) | Watch liquid-phase migration, de-air before loading, expect high pressures through fine nozzles. |
| Conductive inks (silver flake, carbon) | Pneumatic or piston | Fine nozzles, clogging, sedimentation, solvent evaporation at the tip. |
| Cementitious and geopolymer mixes | Progressive cavity pump plus screw/valve head | Long hoses, pot life, abrasion, accelerator dosing at the nozzle. |
| Food (chocolate, dough, purées) | Pneumatic, piston or screw | Temperature control, hygiene and cleanability drive the choice. |
| Powder–binder (metal or ceramic) feedstock pastes | Piston or screw | Debinding and sintering follow. Control binder separation. |
| Adhesives and epoxies | Auger valve or pneumatic | Pot life, cleaning and purge strategy. |

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Pulsing or intermittent flow | Entrained air, stepper quantization at very low speed, starved screw | Degas paste, choose smaller barrel or gearing, pressure-feed or de-air screw. |
| Drooling after stop | Trapped pressure, system compliance | Vent via 3/2 valve, add suck-back or retract, reduce headspace, use stiffer barrel and shorter tubing. |
| Under-extrusion at line start | Pressure rise time, compliance, yield stress | Pre-open valve, prime move, dwell, calibrate $\tau_{on}$. |
| Dose drifts with fill level (pneumatic) | Changing headspace compliance, thixotropy, temperature | Use a follower, closed-loop pressure, temperature control, recalibrate by fill level. |
| Nozzle clogging | Particle bridging, drying at tip | Increase nozzle-to-particle ratio, prevent evaporation, purge routine. |
| Pressure spikes, paste dries in barrel | Liquid-phase migration under pressure | Reformulate, lower pressure, use larger orifice or shorter land, avoid long dwells. |
| Air blow-through (pneumatic) | No follower with viscous paste | Add a floating plunger or follower plate. |
| Flow falls at the same speed (screw / progressive cavity) | Stator or screw wear raising slip | Inspect and replace worn parts, check back-pressure. |
| Paste heats up | Viscous dissipation, screw shear | Reduce speed, use larger channel, add cooling. |
| Leakage at plunger or fittings | Seal wear, loose Luer interface, pressure beyond rating | Use metal or rated fittings, replace seals, stay within barrel rating. |

---

### Safety and Maintenance

- Use only barrels, fittings and tubing rated above the maximum operating pressure, and install a relief valve on pressurized lines.
- Depressurize and vent before loosening caps, nozzles or fittings, and wear eye protection. Stored energy in compressed gas and in compliant paste can eject material.
- Confirm seal and stator elastomer compatibility with solvents, binders and cleaning agents.
- Follow material safety data sheets for solvents, fine powders and reactive components, and control dust during mixing and loading.
- Establish a documented cleaning and purge routine (flush, disassemble, inspect flights, stators and plunger seals). Replace wear parts on a schedule based on measured flow drift.

---

**Conclusion**

Pneumatic, piston and screw systems occupy different points on the control, pressure and volume trade-off. Pneumatic delivery offers simplicity and gentleness with indirect flow control, piston delivery offers direct volumetric control and high pressure limited by compliance and resolution, and screw or progressive cavity delivery offers continuous high-volume feeding and good dosing when positive displacement is used. Sizing begins with the nozzle pressure drop from the rheology and geometry, then checks that the chosen drive can supply the required pressure, force or torque at the needed flow with acceptable lag. Calibration against measured flow, with explicit start/stop compensation, is what turns a nominally capable system into a repeatable process.

**Related Topics**

- Paste rheology characterization (rotational and capillary rheometry, thixotropy and recovery tests)
- Nozzle geometry design (tapered vs straight, land length, die swell and clogging)
- Coaxial, multi-material and static-mixer printheads
- Gear, peristaltic and syringe pumps for continuous ink supply
- Jetting and non-contact dispensing (piezo, voice-coil, pneumatic jet valves)
- Extrusion bioprinting and cell viability under shear
- Ceramic and metal paste extrusion: de-airing, liquid-phase migration and debinding
- Large-scale cementitious and clay printing pump and hose systems
- Pressure advance and flow compensation in printing firmware
- Temperature-controlled printheads and in-situ curing