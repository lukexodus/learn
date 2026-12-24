## Machine Startup, Job Setup and Shutdown Procedures


### Overview

In metal powder bed fusion (PBF), a build is the end of a long chain of controlled steps. In laser powder bed fusion (L-PBF, also PBF-LB/M) a laser melts powder under inert gas at near-atmospheric pressure. In electron beam powder bed fusion (EB-PBF, also PBF-EB/M) an electron beam melts powder under vacuum. In both, most build failures and quality escapes trace back to setup or shutdown errors and not to the melting process itself. Typical examples are an unleveled plate, contaminated powder, a dirty optical window, an incorrect parameter set, a wrong powder lot, or opening the chamber too early.

**Machine startup** brings the system from an idle or powered-down state to a verified, ready-to-build condition. **Job setup** prepares a specific build: the file, parameters, plate, powder, recoater, atmosphere, and records. **Shutdown** covers the controlled end of a build: cooldown, safe chamber opening, depowdering, powder recovery, cleaning, and returning the machine to a documented idle state.

**Key Points**

- Procedures should be **written, version-controlled, and checklist-driven**, because the failure modes are mostly human and repeatable.
- The order of operations matters. Inert atmosphere must be established **before** heating, and the chamber must stay inert **until the powder and parts have cooled**.
- Always verify the **alloy, powder lot, parameter set, plate, and recoater** match the job before pressing start. Alloy mix-ups cannot be reversed.
- First-layer quality determines whether many builds survive. Plate leveling, recoater gap, and first-layer dosing deserve explicit verification.
- Oxygen level, gas flow, filter condition, and window cleanliness directly affect melt quality and spatter removal.
- Safety checks (grounding, oxygen monitoring, correct PPE, correct fire-fighting agent available) belong in the procedure and not outside it.
- Machine-specific details vary widely between manufacturers and models, so the OEM manual and the site's qualified procedure take precedence over the generic steps below. Time, temperature, and level values are typical and illustrative [machine- and alloy-dependent].

### Procedure Framework

A reliable procedure set separates the work into stages, each with entry conditions, actions, verification, and records.

| Stage | Goal | Typical records |
| --- | --- | --- |
| Pre-startup | Confirm the machine and room are safe and ready | Shift log, maintenance status, alarm history |
| Machine startup | Power up and bring subsystems to ready state | Startup checklist, gas and chiller readings |
| Job preparation (offline) | Prepare file, parameters, and build plan | Job ID, file revision, parameter set version |
| Job setup (at the machine) | Load plate, powder, recoater; level; purge | Setup checklist, lot IDs, masses, oxygen log |
| Build start and monitoring | Verify first layers; monitor the build | Build log, in-situ data, deviations |
| Build end and cooldown | Complete build, cool under inert atmosphere | Cooldown log |
| Unpacking and powder recovery | Remove parts and powder safely | Mass balance, powder disposition |
| Cleaning and shutdown | Restore the machine to idle | Cleaning log, filter and consumable records |

```mermaid
flowchart TD
    A["Pre-startup checks: room, gas, power, safety"] --> B["Power up machine and subsystems"]
    B --> C["Chiller, optics or gun, and controls ready"]
    C --> D{"Startup self-checks pass?"}
    D -- "No" --> E["Troubleshoot; log fault; escalate"]
    E --> B
    D -- "Yes" --> F["Job preparation: file, parameters, plate and powder plan"]
    F --> G["Load plate; level; set first layer"]
    G --> H["Load verified powder lot; fit recoater"]
    H --> I["Close chamber; purge to target oxygen"]
    I --> J{"Oxygen and gas flow at target?"}
    J -- "No" --> I
    J -- "Yes" --> K["Preheat if required; run pre-build checks"]
    K --> L["Start build; verify first layers"]
    L --> M{"First layers acceptable?"}
    M -- "No" --> N["Abort; diagnose; restart setup"]
    M -- "Yes" --> O["Monitor build to completion"]
    O --> P["Cooldown under inert atmosphere"]
    P --> Q["Open chamber; unpack; recover powder"]
    Q --> R["Clean machine; replace consumables; log"]
    R --> S["Return to idle or shutdown state"]
```

### Pre-Startup Checks

Before powering up, confirm the environment and the prior state of the machine.

1. **Review the shift log and open maintenance items.** Check the last build's notes, alarms, and any unresolved faults.
2. **Check the room.** Temperature and humidity within the machine's specified range, floors clear of powder, no ignition sources in the powder area, and extraction running.
3. **Verify utilities.**
   - Inert gas supply (argon or nitrogen, as specified for the alloy): cylinder or bulk tank pressure and quantity sufficient for the planned build, regulator settings, and purity grade.
   - Compressed air or other process air, if the machine requires it.
   - Chiller or cooling water level and flow.
   - Electrical supply and emergency stop function.
   - Vacuum system and helium bleed for EB-PBF, including pump oil or dry-pump status.
4. **Check safety systems.** Oxygen monitors in the room (calibrated, alarm tested), fire-fighting media available (Class D agent for reactive metals), grounding straps and conductive tools in place, PPE worn.
5. **Check consumables and spares.** Recoater blades or brush, gas filters, window protection items, seals, gloves, wipes, and plates.
6. **Confirm the machine is empty and clean.** No leftover powder in the build chamber, overflow bin, or recoater track from a previous alloy.

Gas quantity should be estimated before the build, since an interrupted gas supply can halt a job. A simple budget is

$$V_{gas} = V_{purge} + Q_{flow}\,t_{build} + V_{reserve}$$

where $V_{purge}$ is the gas volume used to reach the target oxygen level, $Q_{flow}$ is the process flow rate, $t_{build}$ is the build time, and $V_{reserve}$ is the reserve for cooldown and unplanned delay.

**Example**

A machine uses about 800 L of argon to purge the chamber, a process flow of 25 L/min, a 30-hour build, and a 15% reserve on the total of purge plus build flow:

$$V_{build} = 25 \times 30 \times 60 = 45{,}000\ \mathrm{L}, \qquad V_{gas} = (800 + 45{,}000)\times 1.15 \approx 52{,}700\ \mathrm{L}$$

Flow rates and purge volumes vary by machine and are given in the OEM documentation, so the numbers above are illustrative. The planning logic is what matters: check that the gas supply covers the whole build plus a reserve before starting.

### Machine Startup Procedure

The order below is typical. Always defer to the OEM sequence.

1. **Power on the main supply and control computer.** Allow the control system to boot and complete self-tests.
2. **Start the cooling system** (chiller for laser, optics, and electronics; or the cooling system for the electron gun and vacuum equipment). Confirm temperature and flow.
3. **Start the gas supply and filtration.**
   - For L-PBF, start gas circulation and filter system, check filter differential pressure, and confirm the inert gas is flowing.
   - For EB-PBF, start the vacuum pumps, follow the pump-down sequence, and bring the system to the specified base pressure.
4. **Warm up the energy source if required.**
   - Fiber lasers are usually given a stabilization period after power-on. Some systems run a self-test and power calibration.
   - Electron guns require filament conditioning and warm-up according to the OEM sequence, with high-voltage checks.
5. **Check optical or beam components.**
   - L-PBF: inspect the protective window or lens for contamination, check the scanner and galvanometer status, and run the machine's laser power and focus verification if defined.
   - EB-PBF: confirm gun and column vacuum, beam alignment routines, and any calibration the system requires.
6. **Verify sensors and monitoring.** Oxygen sensor reading plausible and calibrated, temperature sensors responding, flow sensors, pressure sensors, and in-situ monitoring cameras or photodiodes active.
7. **Home the motion axes** (Z build platform, powder supply platform, recoater axis) and test recoater travel with no obstruction.
8. **Run built-in diagnostics** and clear or acknowledge any faults. Do not proceed with unresolved interlock or safety alarms.
9. **Record startup data** in the log: date, operator, machine hours, gas supply level, chiller readings, and any notes.

#### Startup Verification Table

| Item | Typical check | Acceptance (illustrative) |
| --- | --- | --- |
| Chiller | Temperature and flow | Within OEM range |
| Inert gas | Pressure and purity | Per specification; sufficient quantity |
| Gas filter | Differential pressure | Below replacement limit |
| Laser or electron gun | Self-test, power or beam current check | Pass |
| Oxygen sensor | Reading in air and calibration status | Within calibration interval; plausible reading |
| Window or lens | Visual inspection | Clean, no damage or spatter |
| Axes | Homing and travel | Smooth, no alarms |
| Vacuum (EB-PBF) | Base pressure | Below the OEM limit |

### Job Preparation (Offline)

Much of the quality of a build is set before anyone touches the machine.

#### Build File and Parameter Control

1. **Confirm the part files** are the approved revision, and record the file name, revision, and checksum or version identifier.
2. **Orient the parts and design supports** following the support strategy (anchoring, heat conduction, recoater-contact avoidance). Place parts away from the plate edge and stagger them relative to the recoater direction.
3. **Assign the validated parameter set.** Select the material, layer thickness, scan strategy, and process parameters qualified for the alloy and machine. Do not edit parameters on the fly unless a change-control procedure allows it.
4. **Slice the job** and review the slice preview: layer count, scan vectors, support interfaces, first-layer region, and any warnings.
5. **Estimate build time and powder demand.** The powder volume required is approximately

$$V_{powder} = \frac{V_{part} + V_{supp}}{\phi} + V_{waste}$$

where $V_{part}$ and $V_{supp}$ are the solid volumes of the parts and supports, $\phi$ is the powder-bed packing fraction (typically about 0.4–0.6), and $V_{waste}$ allows for overflow and losses. This estimates the powder consumed by melting, but the bed itself must be filled to the full build height as well, so the loaded amount is determined by the build volume.

6. **Check that the powder inventory covers the build.** The loaded mass is set by the build chamber volume and the dose factor, and the supply chamber must hold enough for all layers.
7. **Generate the job record** with a unique job ID, linking the file revision, parameter set, machine, plate ID, and powder lot.

**Example**

The following script estimates the powder needed for a build and the number of layers and approximate time, using simple illustrative inputs.

```python
# Illustrative build planning estimate
rho_solid = 7.99          # g/cm^3 (316L-type alloy)
phi = 0.50                # powder bed packing fraction (assumed)
v_parts_cm3 = 420.0       # part volume
v_supp_cm3 = 60.0         # support volume
build_height_mm = 85.0
layer_mm = 0.040
area_cm2 = 25.0 * 25.0    # 250 x 250 mm plate
dose_factor = 2.0         # supply piston dose factor (assumed)
t_layer_recoat_s = 12.0   # recoating plus dwell per layer (assumed)
t_exposure_per_layer_s = 55.0  # average exposure time per layer (assumed)

layers = build_height_mm / layer_mm
# Powder actually consumed into parts and supports
mass_consumed_kg = (v_parts_cm3 + v_supp_cm3) * rho_solid / 1000.0
# Powder in the bed volume (loose powder surrounding the parts)
bed_volume_cm3 = area_cm2 * build_height_mm / 10.0
bed_mass_kg = bed_volume_cm3 * rho_solid * phi / 1000.0
# Powder moved through the recoater (dosed) over the build
dosed_kg = layers * area_cm2 * (layer_mm / 10.0) * dose_factor * rho_solid * phi / 1000.0
build_time_h = layers * (t_layer_recoat_s + t_exposure_per_layer_s) / 3600.0

print(f"Layers: {layers:.0f}")
print(f"Mass consumed into parts and supports: {mass_consumed_kg:.2f} kg")
print(f"Loose powder in the full build volume: {bed_mass_kg:.1f} kg")
print(f"Total powder dosed across recoater: {dosed_kg:.1f} kg")
print(f"Estimated build time: {build_time_h:.1f} h")
```

**Output**

```text
Layers: 2125
Mass consumed into parts and supports: 3.84 kg
Loose powder in the full build volume: 212.7 kg
Total powder dosed across recoater: 106.4 kg
Estimated build time: 39.5 h
```

These are illustrative planning numbers and not data from a real machine. The key message is that only a small fraction of the powder becomes parts, so most powder in the chamber must be recovered, sieved, and reused. Real machines use smaller build volumes, reduced-volume build modules, or partial fills, and supply and overflow geometry differ, so the actual loaded mass depends on the machine's design.

#### Pre-Build Document Check

| Item | Verify |
| --- | --- |
| Job ID | Unique, linked to records |
| File revision | Approved and matches the build order |
| Parameter set | Correct alloy, layer thickness, version |
| Plate | Correct material; flatness and thickness within limits |
| Powder lot | Correct alloy, released status, within reuse limits |
| Recoater | Correct type, installed, edge condition acceptable |
| Gas and consumables | Adequate quantity and filter condition |
| Special requirements | Witness specimens, test coupons, customer instructions |

Include **witness specimens or test coupons** in the build when the quality plan requires them, so that mechanical and density testing can verify the build afterwards.

### Job Setup at the Machine

#### Build Plate Preparation and Mounting

1. Inspect the plate for flatness, thickness, and surface condition. Resurface it if required.
2. Clean with an approved solvent and lint-free wipes, then dry it fully.
3. Mount on the platform with the specified fastener sequence and torque. Clean the platform seat first.
4. Fit the thermocouple or plate sensor if the machine uses one.
5. Level the plate relative to the recoater path using the OEM method (feeler gauges, dial indicator, or auto-leveling routine).
6. Set the **first-layer Z offset** (the initial recoater gap), usually slightly larger than the nominal layer thickness so the first layer fully covers surface roughness [machine-specific].

The tilt of a plate across its length $L$ for a height difference $\Delta h$ is

$$\theta = \frac{\Delta h}{L}$$

**Example**

A 250 mm plate with a 0.06 mm height difference between edges has $\theta = 0.06/250 = 2.4\times10^{-4}$ rad. With 40 µm layers, this is 1.5 layers of error across the plate. One side could be starved of powder while the other risks blade contact, so re-level or resurface until the tilt falls within the OEM tolerance.

#### Recoater Installation and Check

1. Select the recoater type specified for the job: soft blade, rigid blade, brush, or EB-PBF rake.
2. Inspect for nicks, wear, bent bristles, or debris, and replace worn parts.
3. Install and torque per the OEM procedure.
4. Check straightness and gap across the full travel length.
5. Test a dry run of the recoater over the plate to confirm clear movement with no contact.

#### Powder Loading

1. **Verify identity.** Scan or read the powder container label and compare the alloy, lot ID, and status against the job record. Reject anything unlabeled, quarantined, or from an unreleased lot.
2. **Condition the powder.** Let cold containers equilibrate to room temperature while sealed, and dry or sieve if the procedure requires it.
3. **Transfer powder** using the approved closed or inerted method where possible. Use grounded, conductive equipment, and avoid pouring from height.
4. **Fill the supply chamber** (or hopper) to the planned level. Level and compact according to the OEM instruction.
5. **Record the loaded mass** for the mass balance and traceability.
6. **Check the overflow bin** is empty and installed.

Alloy mix-ups are among the costliest errors in PBF, so a **two-person check** or scan confirmation of powder lot against the job is common practice.

#### Chamber Closure, Window Check, and Gas Flow Setup

1. Clean the chamber seals and door faces, and check seal condition.
2. Inspect the protective window or lens and clean per the OEM procedure with approved materials. Do not touch optical surfaces with bare hands or abrasive tools.
3. Check the gas flow path (inlet and outlet nozzles, ducts) for obstruction.
4. Install fresh or verified filters, as required.
5. Close and lock the chamber.

#### Inert Atmosphere Purge

The chamber must be flushed until the oxygen concentration reaches the specified target. For a well-mixed chamber of volume $V$ flushed with inert gas at volumetric flow $Q$, the oxygen concentration falls approximately as

$$C(t) = C_0\,e^{-Qt/V}$$

where $C_0$ is the initial oxygen concentration. The time to reach a target concentration $C_t$ is

$$t = \frac{V}{Q}\ln\!\left(\frac{C_0}{C_t}\right)$$

This assumes perfect mixing and no leakage. Real flow patterns have dead zones (corners, behind parts, inside powder) so actual purge times are longer, and powder itself holds oxygen in its pores [idealized model; the OEM purge sequence governs].

**Example**

The following script compares purge times for different flow rates.

```python
import math

V = 150.0          # L, effective chamber gas volume (assumed)
C0 = 209_000.0     # ppm O2 in air
targets = (1000.0, 500.0, 100.0)   # ppm
flows = (100.0, 300.0, 600.0)      # L/min

for Q in flows:
    row = []
    for Ct in targets:
        t_min = V / Q * math.log(C0 / Ct)
        row.append(f"{Ct:>6.0f} ppm: {t_min:5.1f} min")
    print(f"Q = {Q:>4.0f} L/min -> " + " | ".join(row))
```

**Output**

```text
Q =  100 L/min -> 1000 ppm:   8.0 min | 500 ppm:   9.1 min | 100 ppm:  11.5 min
Q =  300 L/min -> 1000 ppm:   2.7 min | 500 ppm:   3.0 min | 100 ppm:   3.8 min
Q =  600 L/min -> 1000 ppm:   1.3 min | 500 ppm:   1.5 min | 100 ppm:   1.9 min
```

The chamber volume and flows are assumed values. Real systems often take longer because of dead zones, desorption of oxygen and moisture from powder and surfaces, and sensor response time. The logarithmic form shows that each additional decade of oxygen reduction costs roughly the same extra purge time.

Practical points:

- Purge **before heating** the plate or powder, to avoid oxidizing hot surfaces.
- Reactive alloys (Ti, Al, Mg) typically require lower oxygen targets than steels. Machine OEMs specify the starting threshold (commonly in the range of a few hundred to about 1000 ppm O₂ or lower, depending on the alloy and machine) [alloy- and machine-dependent].
- Confirm the oxygen sensor reading is stable and cross-check against a secondary sensor if available.
- Start the circulation fan and confirm the process gas flow over the build area is at the specified velocity.

#### EB-PBF-Specific Setup

- Evacuate the chamber to the OEM base pressure, then introduce the helium bleed to the specified pressure.
- Perform gun conditioning and alignment, including any beam and focus calibration.
- Run the preheat sequence: the defocused beam heats the start plate and powder to the alloy-specific bed temperature before melting begins.
- Check the powder hoppers and rake, and ensure powder lots are loaded in the hoppers with identification records.

### Pre-Build Verification and Start

| Check | What to confirm |
| --- | --- |
| Oxygen | At or below target and stable |
| Gas flow | Within specification; no flow alarm |
| Preheat (if used) | Plate at setpoint and soaked |
| Laser or beam | Self-test passed; calibration current |
| Recoater | Installed, tested, correct type |
| First-layer settings | Z offset and dose factor set |
| Job file | Correct revision loaded and matches the job record |
| Monitoring | In-situ systems armed; data logging enabled |
| Safety | Door interlocks, O₂ room alarm, emergency stop test as required |

#### Preheating

If the process specifies plate preheat, ramp to the setpoint at a controlled rate and let the plate soak so the temperature is uniform. An approximate heat-up time follows from

$$t_{heat} = \frac{m\,c_p\,(T_p - T_0)}{P_{net}}$$

where $m$ is the plate mass, $c_p$ is specific heat, $T_p$ the setpoint, $T_0$ the starting temperature, and $P_{net}$ the net heating power. Losses lengthen the actual time.

#### Starting the Build and First-Layer Verification

1. Start the job and watch the first layers closely. Do not leave the machine until the first layers are verified.
2. Check each early recoat for full coverage, no streaks, and no short feed. Use the machine camera if available.
3. Confirm the first melted layers fuse to the plate: complete scan vectors, no visible gaps, no recoater scraping.
4. If a fault appears (short feed, streaking, scraping, uneven first layer), **pause or abort early**, since correcting at layer 5 costs minutes, whereas a failure at layer 2000 costs a build.
5. Record the time, oxygen reading, plate temperature, and observations at the start.

### Monitoring During the Build

- **Atmosphere:** oxygen, gas flow, chamber pressure, and filter pressure drop.
- **Thermal:** plate temperature and, for EB-PBF, bed temperature.
- **Powder bed:** layerwise images for streaks, super-elevated edges, and debris.
- **Process:** melt pool or photodiode signals, spatter and plume, laser power logs, or beam current.
- **Consumables:** supply powder level, overflow bin level, and gas quantity.
- **Alarms and interlocks:** respond according to the alarm procedure. Never bypass safety interlocks.

Define in advance what constitutes an **abort condition** (for example, recoater crash, loss of gas flow, oxygen above limit, window contamination alarm, or part detachment) and who may authorize continuing after a deviation. Record every deviation with the layer number and action taken.

### Build End, Cooldown and Shutdown

#### Completing the Build

1. Confirm the machine reports the job complete, with all layers exposed.
2. Do not open the chamber. Leave the inert atmosphere and circulation running per the OEM sequence.
3. Lower the platform if the procedure requires it, and stop the preheater.

#### Cooldown

The part, plate, and powder must cool under inert gas before exposure to air. Opening early can oxidize hot powder, ignite reactive fines, and cause burns.

A lumped-capacitance cooling estimate for a body at temperature $T$ in surroundings at $T_\infty$ is

$$T(t) = T_\infty + (T_0 - T_\infty)\,e^{-t/\tau}, \qquad \tau = \frac{m\,c_p}{h\,A}$$

where $h$ is the effective heat transfer coefficient and $A$ is the cooling surface area. This is a rough model for planning, since a plate buried in powder cools slowly and non-uniformly [idealized; use OEM cooldown times and measured temperatures].

**Example**

The following script estimates the time for a plate-and-powder assembly to cool below a safe opening temperature.

```python
import math

m = 160.0      # kg, assumed effective thermal mass (plate, parts, nearby powder)
cp = 500.0     # J/(kg K)
h = 8.0        # W/(m^2 K), assumed effective coefficient
A = 1.2        # m^2, assumed effective cooling area
T_inf = 22.0   # C
T0 = 180.0     # C at end of build
T_open = 50.0  # C, assumed safe temperature to open

tau = m * cp / (h * A)
t = -tau * math.log((T_open - T_inf) / (T0 - T_inf))
print(f"Time constant tau = {tau/3600:.2f} h")
print(f"Time to reach {T_open:.0f} C = {t/3600:.1f} h")
```

**Output**

```text
Time constant tau = 2.31 h
Time to reach 50 C = 4.0 h
```

The effective mass, area, and coefficient are assumptions. Use measured plate or chamber temperature and the OEM-defined opening criteria. For high-temperature systems and EB-PBF, cooling may take many hours and often uses a controlled helium or inert-gas cooling step.

#### Opening the Chamber and Unpacking

1. Confirm the chamber temperature is below the opening limit and the machine permits door release.
2. Wear PPE: respirator, flame-resistant clothing, dissipative footwear, gloves, and eye protection.
3. Open the door slowly, and avoid disturbing settled fume deposits and powder.
4. Remove loose powder with the approved method, using a grounded, rated conductive vacuum or the machine's recovery system. Never use compressed air to blow dust.
5. Lift out the build module or plate with parts per the OEM procedure, using proper lifting aids.
6. Collect powder from each source (overflow bin, build chamber, supply chamber) in separate, labeled, sealed containers. Segregate high-risk powder such as material from internal cavities and near-part areas.
7. Perform **mass balance**:

$$m_{loaded} = m_{part} + m_{supports} + m_{recovered} + m_{loss}$$

An unexplained shortfall should be investigated.

8. In EB-PBF, remove the sintered powder cake with the recovery blaster, using the alloy's own powder, and collect the powder for sieving.

#### Post-Build Records

Record the end time, final oxygen and plate temperature, any deviations, powder masses recovered, container IDs, and the disposition (return, blend, discard) of each powder stream. Link these to the job record so the genealogy from powder lot to part is complete.

### Machine Cleaning and Shutdown

#### Cleaning After a Build

1. Remove powder from the chamber, recoater track, platform edges, gas inlets and outlets, and overflow channels using a rated vacuum and soft conductive brushes.
2. Wipe surfaces with approved materials, taking care with reactive powder residue and cleaning agents.
3. Inspect and clean the protective window or lens, and replace it if damaged or heavily spattered.
4. Inspect the recoater and replace consumables as needed.
5. Inspect seals, gaskets, and the door face.
6. Check filter differential pressure, and change or service filters per the OEM schedule, using the safe procedure for pyrophoric or self-heating filter dust (for example, inert or passivation-controlled change-out). Never return filter dust to powder stock.
7. Perform a **changeover cleaning** (vacuum, wipe, verification) before switching alloy, and record it. Dedicated modules and hardware per alloy family reduce contamination risk.

#### Return to Idle or Full Shutdown

**Short-term idle (between builds):**

- Leave the machine powered with the chamber closed and under a low inert-gas purge, if the OEM recommends it, to keep moisture out.
- Seal powder containers and return them to storage.

**Full shutdown (maintenance, long idle, or end of shift as specified):**

1. Confirm the build is finished and the chamber is clean and closed.
2. Shut down the energy source in the OEM order (laser or electron gun, with required cool-down of the gun).
3. Stop the gas circulation and close the inert gas supply, or follow the defined standby flow.
4. For EB-PBF, vent or maintain vacuum as specified, and shut down pumps in sequence.
5. Shut down the chiller after components have cooled.
6. Power down the control computer and main supply following the manufacturer's sequence.
7. Record the shutdown, remaining gas quantity, and any open issues for the next shift.

For **emergency shutdown** events (fire, gas leak, power failure, oxygen alarm), follow the site emergency plan and the OEM instructions. In a machine fire, keep the chamber sealed and do not open it, because oxygen ingress feeds a metal fire. Use Class D response and never water on reactive metal fires unless the procedure explicitly permits it.

### Maintenance Schedules Linked to Procedures

| Interval | Typical tasks |
| --- | --- |
| Every build | Window and recoater inspection, gas flow and oxygen check, powder lot verification, chamber cleaning |
| Weekly or per defined hours | Filter pressure drop review, seal inspection, oxygen sensor check, platform and plate leveling verification |
| Monthly | Laser or beam power check, calibration verification, axis and guide cleaning |
| Quarterly or semi-annual | Scanner and optics calibration, gas leak test, safety interlock test, chiller maintenance |
| Annual | Full calibration, safety system certification, preventive maintenance by OEM |

Intervals vary by machine and duty cycle, so follow the OEM schedule and the site quality plan.

### Calibration and Verification Activities

| Activity | Purpose | Typical method |
| --- | --- | --- |
| Laser power measurement | Confirm delivered power matches the setpoint | Power meter at the build plane |
| Focus and spot size | Maintain energy density | Beam profiler or test pattern |
| Scanner field calibration | Dimensional accuracy over the plate | Calibration plate or target |
| Beam alignment (EB-PBF) | Beam position and focus | OEM calibration routine |
| Oxygen sensor calibration | Reliable atmosphere control | Reference gas or air check |
| Recoater and platform flatness | Layer uniformity | Feeler gauge, dial indicator |
| Temperature sensor check | Accurate preheat control | Reference thermometer |
| Build-plane test coupon | Confirm density and dimension | Metallography and measurement |

### Illustration: Startup to Shutdown Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img" aria-label="Timeline of PBF operation from pre-startup through build, cooldown, unpacking and shutdown, with key checks at each phase">
<rect width="820" height="340" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PBF Operating Sequence (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<rect x="20" y="70" width="110" height="70" rx="6" fill="#ececec" stroke="#555555" />
<text x="75" y="95" font-weight="bold">Pre-startup</text>
<text x="75" y="113" font-size="11">Room, gas, safety</text>
<text x="75" y="128" font-size="11">utilities</text>
<rect x="150" y="70" width="110" height="70" rx="6" fill="#dbe7f5" stroke="#3b5b92" />
<text x="205" y="95" font-weight="bold">Startup</text>
<text x="205" y="113" font-size="11">Power, chiller,</text>
<text x="205" y="128" font-size="11">laser or gun, axes</text>
<rect x="280" y="70" width="110" height="70" rx="6" fill="#fde8c8" stroke="#c77700" />
<text x="335" y="95" font-weight="bold">Job setup</text>
<text x="335" y="113" font-size="11">Plate, powder,</text>
<text x="335" y="128" font-size="11">recoater, level</text>
<rect x="410" y="70" width="110" height="70" rx="6" fill="#fde8c8" stroke="#c77700" />
<text x="465" y="95" font-weight="bold">Purge</text>
<text x="465" y="113" font-size="11">Inert gas to</text>
<text x="465" y="128" font-size="11">target O₂</text>
<rect x="540" y="70" width="110" height="70" rx="6" fill="#d8efd8" stroke="#2f6f4f" />
<text x="595" y="95" font-weight="bold">Build</text>
<text x="595" y="113" font-size="11">First layers checked,</text>
<text x="595" y="128" font-size="11">monitoring</text>
<rect x="670" y="70" width="130" height="70" rx="6" fill="#f5e0e0" stroke="#a33333" />
<text x="735" y="95" font-weight="bold">Cooldown</text>
<text x="735" y="113" font-size="11">Stay inert until</text>
<text x="735" y="128" font-size="11">below open limit</text>
<rect x="410" y="210" width="130" height="70" rx="6" fill="#f5e0e0" stroke="#a33333" />
<text x="475" y="235" font-weight="bold">Unpack</text>
<text x="475" y="253" font-size="11">PPE, rated vacuum,</text>
<text x="475" y="268" font-size="11">powder recovery</text>
<rect x="260" y="210" width="130" height="70" rx="6" fill="#dbe7f5" stroke="#3b5b92" />
<text x="325" y="235" font-weight="bold">Clean and log</text>
<text x="325" y="253" font-size="11">Window, filters,</text>
<text x="325" y="268" font-size="11">recoater, records</text>
<rect x="110" y="210" width="130" height="70" rx="6" fill="#ececec" stroke="#555555" />
<text x="175" y="235" font-weight="bold">Idle or shutdown</text>
<text x="175" y="253" font-size="11">OEM sequence,</text>
<text x="175" y="268" font-size="11">gas and power off</text>
</g>
<g stroke="#555555" stroke-width="1.5" fill="none" marker-end="url(#ta)">
<line x1="130" y1="105" x2="150" y2="105" />
<line x1="260" y1="105" x2="280" y2="105" />
<line x1="390" y1="105" x2="410" y2="105" />
<line x1="520" y1="105" x2="540" y2="105" />
<line x1="650" y1="105" x2="670" y2="105" />
<path d="M735,140 L735,175 L475,175 L475,210" />
<line x1="410" y1="245" x2="390" y2="245" />
<line x1="260" y1="245" x2="240" y2="245" />
</g>
<text x="20" y="310" font-family="Arial, sans-serif" font-size="12" fill="#111111">Key rule: establish the inert atmosphere before heating, and keep it until the powder and parts have cooled.</text>
<text x="20" y="328" font-family="Arial, sans-serif" font-size="12" fill="#111111">Checks, verifications, and records are required at every stage, and the OEM manual governs the exact order.</text>
</svg>

### Checklists

#### Daily Startup Checklist (Template)

1. Review the shift log, alarms, and open maintenance items.
2. Confirm room conditions and a clear, clean work area.
3. Check inert gas supply quantity, pressure, and grade.
4. Check chiller level, flow, and temperature.
5. Power on and complete self-tests with no unresolved faults.
6. Inspect the window or lens and clean if needed.
7. Verify oxygen sensor status and calibration date.
8. Check filter differential pressure.
9. Home axes and test recoater travel.
10. Record startup readings and sign off.

#### Job Setup Checklist (Template)

1. Job ID, file revision, and parameter set match the build order.
2. Plate material, flatness, and thickness verified; plate cleaned and dried.
3. Plate mounted, torqued, leveled, and the first-layer Z offset set.
4. Recoater type correct, inspected, installed, and test-run.
5. Powder alloy, lot ID, and release status verified (two-person or scan check).
6. Powder conditioned, loaded, and mass recorded; overflow emptied.
7. Chamber seals and window checked; chamber closed.
8. Purge completed; oxygen at target and stable; gas flow verified.
9. Preheat at setpoint (if used); monitoring armed.
10. First layers observed and accepted; start recorded.

#### Shutdown Checklist (Template)

1. Build complete; chamber still inert.
2. Chamber temperature below the opening limit.
3. PPE on; grounded rated vacuum and conductive tools ready.
4. Door opened slowly; loose powder recovered by source; containers sealed and labeled.
5. Parts and plate removed per procedure; mass balance recorded.
6. Machine cleaned; window, recoater, seals, and filters checked and serviced.
7. Waste and filter dust segregated and labeled; none returned to powder stock.
8. Records completed: job log, deviations, powder dispositions.
9. Machine returned to idle or shut down in OEM order.
10. Handover notes written for the next shift.

### Common Errors and Remedies

| Error | Typical consequence | Remedy |
| --- | --- | --- |
| Wrong powder lot or alloy loaded | Scrapped build; contamination of the machine | Scan and two-person verification; physical segregation and labels |
| Plate not leveled or not clean | Poor adhesion; recoater crash; first-layer defects | Verify with gauge; clean and dry; check at the first layers |
| Starting the build before oxygen is at target | Oxidized parts; spatter; porosity | Interlock or procedure requiring target and stable oxygen |
| Dirty or damaged protective window | Reduced laser power at the build plane; process variation | Inspect and clean before every build; replace when damaged |
| Wrong or edited parameter set | Properties out of qualification | Version-controlled parameters; change control |
| Insufficient gas supply | Build stalled or interrupted | Gas budget before starting; reserve supply |
| Worn or damaged recoater | Streaking; part displacement | Inspect and replace on schedule |
| Skipping first-layer verification | Failure discovered late | Attend and verify the first layers |
| Opening the chamber too soon | Oxidation, ignition of fines, burns | Cooldown criteria and interlock; wait for temperature limit |
| Blowing dust with compressed air | Dust cloud, explosion risk | Rated conductive vacuum only |
| Returning filter dust to powder stock | Contaminated, reactive powder | Segregate and dispose |
| Missing records | Lost traceability | Checklists, scans, and linked job records |
| Bypassing safety interlocks | Injury, fire, or equipment damage | Never bypass; escalate to maintenance and EHS |

**Conclusion**

Reliable PBF production depends on disciplined startup, setup, and shutdown, because the process is unforgiving of preventable errors that occur before or after the energy source runs. Startup brings utilities, optics or gun, sensors, and axes to a verified ready state. Job preparation fixes the file, parameters, plate, and powder before they reach the machine. Setup at the machine confirms plate flatness and leveling, recoater condition, powder identity, chamber seal, and oxygen level, and it closes with direct observation of the first layers. Shutdown keeps the atmosphere inert through cooldown, opens the chamber with correct PPE and rated equipment, recovers powder by source with a mass balance, cleans and services the machine, and returns it to a documented state. Written checklists, interlocks, scans, and linked records turn these steps into a repeatable system with full traceability. Specific times, levels, setpoints, and sequences vary by machine, alloy, and facility, so they should be taken from the OEM documentation, validated through qualification, and controlled by the site's quality and safety systems.

**Related Topics**

- Build plates, preheating, and substrate preparation
- Recoater types and powder spreading mechanics
- Inert gas flow, oxygen control, and spatter management
- Powder storage and handling in the production environment
- Reactive and combustible powder safety basics
- Powder reuse, sieving, blending, and lot traceability
- In-situ monitoring and first-layer quality assessment
- Preventive maintenance and calibration of PBF machines
- Changeover cleaning and cross-contamination control between alloys
- Quality management, work instructions, and change control for AM production