## Hot Swap and Online Module Replacement


### Overview

**Hot swap** means physically removing and inserting an I/O module, power supply, or communication module while the system stays powered and the controller keeps running. Rockwell Automation calls this **Removal and Insertion Under Power (RIUP)**. **Online module replacement** is the broader practice of replacing a failed module and returning it to service, with its configuration restored, without stopping the controller or the process.

The goal is to shorten repair time and keep unaffected parts of the process running. Whether hot swapping is allowed depends entirely on the specific product family, module type, firmware, and installation environment. A module that is "hot-swappable" in one system can be damaged or can cause a fault if removed under power in another.

**Key Points**

- Hot swap is a design property declared by the manufacturer. Never assume it. Confirm it in the module's installation manual and certifications.
- Safe hot swap depends on hardware (staggered contacts, inrush control, removable terminal blocks), controller behavior (diagnostic alarms, module inhibit), and the user program.
- Removing an output module de-energizes its field outputs, and removing an input module makes its data invalid. The process must tolerate this.
- The replacement module must receive the correct identity and configuration (electronic keying, address, parameters, firmware) before it can take over.
- Safety modules, hazardous-area installations, and live field circuits carry extra restrictions.
- Behavior, limits, and terminology vary by vendor, firmware, and engineering software version. Always verify against the device manual.

### Terminology and Replacement Classes

| Class | System power during swap | Controller state | Typical use |
| --- | --- | --- | --- |
| Cold swap | Off | Stopped | Any module, lowest risk, longest downtime |
| Warm swap | On | Stopped or in program mode | Modules that tolerate insertion under power but need a restart or download |
| Hot swap (RIUP) | On | Running | Modules rated for removal and insertion under power |
| Hot standby / redundant failover | On | Running on a standby partner | Redundant CPUs, power supplies, or networks |
| Online configuration (adding modules in RUN) | On | Running | Adding or reconfiguring I/O without a stop |

Related terms:

- **Hot swap versus hot standby:** hot swap is a *maintenance action* on a single device. Hot standby is an *architecture* where a duplicate device takes over automatically.
- **Hot plug:** the connection of a device to a live network (for example, EtherCAT hot connect) as opposed to a backplane.
- **Removable terminal block (RTB):** a field wiring connector that stays attached to the field cables while the electronics are replaced.

### Electrical Principles of Hot Swap

When a module is inserted into a live backplane, its input capacitors suddenly connect to the supply rail. Without limiting, this draws a large inrush current that can sag the backplane voltage, reset other modules, trip a supply, or damage contacts. Contact bounce can also cause repeated connect and disconnect events.

#### Staggered Contacts

Hot-swappable connectors use pins of different lengths so that contact is made in a safe order and broken in the reverse order.

(svg_diagram) Staggered pin mating sequence:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img">
<title>Staggered Pin Mating Sequence (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" />
<text x="400" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Staggered Pin Mating Sequence (svg_diagram)</text>
<rect x="40" y="70" width="220" height="160" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="150" y="95" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Module</text>
<text x="60" y="114" font-family="Arial, sans-serif" font-size="12" fill="#111111">GND / PE</text>
<text x="60" y="154" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power (precharge)</text>
<text x="60" y="194" font-family="Arial, sans-serif" font-size="12" fill="#111111">Signal / present</text>
<line x1="260" y1="110" x2="560" y2="110" stroke="#166534" stroke-width="6" />
<line x1="260" y1="150" x2="520" y2="150" stroke="#92400e" stroke-width="6" />
<line x1="260" y1="190" x2="480" y2="190" stroke="#1e3a8a" stroke-width="6" />
<rect x="560" y="70" width="140" height="160" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="630" y="150" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Backplane</text>
<text x="630" y="170" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">connector</text>
<circle cx="560" cy="58" r="10" fill="#166534" />
<text x="560" y="62" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#ffffff">1</text>
<circle cx="520" cy="58" r="10" fill="#92400e" />
<text x="520" y="62" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#ffffff">2</text>
<circle cx="480" cy="58" r="10" fill="#1e3a8a" />
<text x="480" y="62" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#ffffff">3</text>
<line x1="300" y1="250" x2="500" y2="250" stroke="#111111" stroke-width="2" />
<polygon points="500,244 512,250 500,256" fill="#111111" />
<text x="400" y="244" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Insertion direction</text>
<text x="400" y="280" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">1 = ground first, 2 = power via precharge, 3 = signal / present-detect last. Removal reverses the order.</text>
</svg>

#### Inrush Current

The capacitor charging current is:

$$I_{inrush} = C_{bulk} \cdot \frac{dV}{dt}$$

A hot-swap controller or precharge circuit limits the voltage ramp rate so the current stays below a chosen limit. The ramp time needed for a current limit $I_{lim}$ is:

$$t_{ramp} = \frac{C_{bulk} \cdot V}{I_{lim}}$$

**Example**

A module has $C_{bulk} = 100\ \mu F$ on a 24 V rail.

- To keep inrush under 0.5 A: $t_{ramp} = \frac{100 \times 10^{-6} \cdot 24}{0.5} = 4.8\ \text{ms}$
- With a 10 ms controlled ramp: $I_{inrush} = 100 \times 10^{-6} \cdot \frac{24}{0.01} = 0.24\ \text{A}$
- Energy stored in the capacitor: $E = \frac{1}{2} C V^2 = 0.5 \cdot 100 \times 10^{-6} \cdot 576 = 28.8\ \text{mJ}$

The capacitance value is assumed for illustration. Real values come from the module's datasheet or manual. Without ramp control, inrush is limited only by contact and source resistance and can be many times higher.

### Architectural Features That Enable Hot Swap

| Feature | Purpose |
| --- | --- |
| Staggered or "make first, break last" pins | Ground connects before power, and signal connects last |
| Precharge or hot-swap controller | Limits inrush and prevents backplane brownout |
| Active backplane bus | Isolates the inserted slot's bus lines until the module is seated and powered |
| Removable terminal blocks (RTB) | Keep field wiring, and in some thermocouple modules the cold-junction sensor, in place |
| Mechanical keying | Prevents inserting a wrong module type into a wired base |
| Separate field-power and system-power feeds | Allows field power to be isolated without removing system power |
| Per-group fusing | Contains a failed channel or short circuit |
| Latching and release mechanisms | Ensures full seating and prevents partial contact during removal |
| Module presence detection | Reports insertion and removal to the controller |
| Hot-swap rated power supplies | Redundant supplies with diode or ideal-diode OR-ing |

### Controller-Side Behavior

When a module is removed or inserted, the controller and network stack react as follows. Exact behavior depends on vendor and configuration.

- **Removal event:** the module's connection drops. A diagnostic alarm or fault is raised, the channel data is flagged invalid or frozen, and an output module's field outputs go to their de-energized state because the electronics are gone.
- **Insertion event:** the controller detects a new module, compares its identity with the configuration (keying check), downloads parameters, and then starts cyclic data exchange.
- **Fault response:** the controller can be configured to **ignore** the event, **raise a minor fault**, or **fault the CPU** (major fault) when a module connection fails in run mode. For hot swap this setting must be chosen deliberately.

Examples of vendor mechanisms [terminology varies by product and version]:

- **Rockwell Logix:** per-module "Inhibit Module" option and a "Major Fault On Controller If Connection Fails While in Run Mode" checkbox. Electronic keying (see below) governs which replacement modules are accepted.
- **Siemens SIMATIC:** insert/remove and diagnostic organization blocks (for example OB83 and OB82), rack/station failure OBs (for example OB86), and I/O access error OBs (for example OB122). Instructions exist to disable and enable distributed I/O stations (for example D_ACT_DP).
- **IEC 61131-3 and CODESYS-style runtimes:** status and diagnostic variables exposed by the fieldbus master, queried from the program.

#### Electronic Keying

Electronic keying is a configured check of the module's identity data against what the engineer specified.

| Keying mode | Behavior | Hot-swap implication |
| --- | --- | --- |
| Exact match | Vendor, product type, catalog number, and major and minor revision must match | Safest, but a spare with a different firmware revision is rejected |
| Compatible module | Allows a replacement with the same or newer minor revision, within the same major revision | Common practical choice |
| Disable keying | No check | Risk of silently running the wrong module or parameters |

### Planning for Hot Swap

Design decisions made at engineering time determine whether hot swap is practical on the plant floor.

- **Choose hot-swap-rated modules and bases.** Confirm the rating for the module, the base or backplane, and the power supply.
- **Segment field power** so one group can be isolated without affecting others, and use per-group fusing and indication.
- **Use removable terminal blocks** wherever a failure is plausible, so field wiring is not disturbed.
- **Label everything:** slot, tag, module catalog number, and wiring, on the module and in the cabinet drawings.
- **Reserve spare slots and spare channels** for online additions. A common design allowance is 10 to 20% [common practice, not a standard].
- **Define fail-safe states** for every output: de-energize, hold last value, or substitute value. A removed module cannot hold a value, so outputs that must stay energized need a redundant or alternative path.
- **Keep spares matched** by catalog number, series, and firmware revision, and keep a documented spare-parts list.
- **Enable automatic configuration restoration** where the platform supports it (see below).
- **Write the procedure** as a work instruction and review it against the hazard analysis.

### Replacement Procedure

```mermaid
flowchart TD
    A["Fault detected, module identified"] --> B{"Module rated for hot swap?"}
    B -- "No" --> C["Plan a controlled stop and cold swap"]
    B -- "Yes" --> D{"Hazardous area, safety module, or live field circuit risk?"}
    D -- "Yes" --> E["Apply permit, isolate, or use cold swap"]
    D -- "No" --> F["Verify spare: catalog number, series, firmware, keying"]
    F --> G["Place affected process in manual or safe state"]
    G --> H["Inhibit module or disable station, suppress nuisance alarms"]
    H --> I["Remove module, keep RTB wiring in place"]
    I --> J["Insert replacement and confirm it is seated"]
    J --> K["Wait for configuration restore and LEDs normal"]
    K --> L{"Diagnostics clear and keying accepted?"}
    L -- "No" --> M["Check firmware, parameters, address, config download"]
    M --> K
    L -- "Yes" --> N["Un-inhibit module, test each channel"]
    N --> O["Return process to automatic, record the change"]
```

**Example**

Replacing a failed 16-channel digital input module on a rack that stays in RUN:

1. Confirm in the manual that the module and base support removal under power, and check any warning labels.
2. Verify the spare's catalog number, series, and firmware revision against the installed module and the keying setting.
3. Put the machine function that depends on those inputs in a safe state, or confirm the inputs are not needed for the next several minutes.
4. Inhibit the module in the engineering software, or disable the station, so its loss is not treated as a fault.
5. Wear an ESD strap. Release the latch and pull the module straight out. Leave the removable terminal block wired.
6. Insert the replacement fully until the latch clicks. Do not hover at partial contact.
7. Wait for the status LEDs to indicate normal operation and for the controller to show the connection as running.
8. Un-inhibit the module and test every channel. Use a known input state or a simulated sensor.
9. Return the function to automatic and record the date, serial numbers, and any firmware changes.

### Module-Specific Considerations

| Module type | Concern during swap | Mitigation |
| --- | --- | --- |
| Digital input | Inputs read as OFF or become invalid when removed | Gate input logic with a validity bit, and hold safe interlocks |
| Digital output | Outputs de-energize at removal, and may pulse on insertion if preset or preload values are used | Verify "outputs on insertion" behavior, and place actuators in a safe state first |
| Analog input | Value drops to zero or an error code, and loops may need settling time | Hold last good value and wait for settling after reinsertion |
| Thermocouple / RTD | Cold-junction compensation sensor can reside in the terminal block | Keep the RTB with the wiring, and allow thermal stabilization |
| Analog output | Output goes to zero or hold, and a valve or drive may move | Use manual mode or a bypass before the swap |
| High-speed counter / encoder | Counts lost, and position reference lost | Plan a re-home or reset after replacement |
| Communication module / gateway | All downstream nodes drop together | Treat as a station-level event with a larger plan |
| Power supply | Backplane or field supply loss | Use redundant supplies with load sharing |
| CPU | Program and runtime state | Use a redundant controller pair with synchronization |
| IO-Link master | Device parameters on all ports | Use a parameter server (see below) |
| Safety module | Safety function integrity and addressing | Follow the safety manual (see below) |

### Safety and Hazard Considerations

**Electrical hazards**

- Removing a module can expose live terminals or connectors, particularly with AC modules or modules with field supply on the terminal block. Low-voltage DC does not remove the risk of shorts, arcing, or injury from stored energy.
- Local rules (for example NFPA 70E in the United States) and the site's electrical safety program govern energized work, PPE, and lockout/tagout. Consult them before relying on hot swap [applicability depends on jurisdiction].
- ESD can damage modules, so use grounding straps and anti-static handling.

**Hazardous locations**

- In a classified area (for example Class I Division 2 or Zone 2), modules are typically labeled that they must not be removed or replaced while the circuit is live, unless the area is known to be non-hazardous. Follow the label, the site permit, and the area classification drawings.

**Functional safety**

- Safety I/O modules use safety protocols (for example PROFIsafe, CIP Safety, FSoE) and have addressing, signature, or ownership rules. After replacement, the safety controller may require the module to be re-configured, the safety signature or address checked, and the safety function **re-validated** before the process restarts.
- The module's safety manual determines whether replacement under power is permitted. If it does not say so, assume it is not [conservative practice].
- Never bypass or force a safety input to complete a swap unless the site's management-of-change procedure explicitly allows it.

**Process hazards**

- Outputs can drop at removal, so valves, drives, and heaters need a defined safe state.
- Inputs can read as OFF, so interlocks that depend on "healthy" signals can fail open or closed depending on logic. Review each affected interlock in advance.

### Configuration Restoration by Network Type

A replacement module only works if it receives the correct identity and parameters. Features differ by platform.

| Technology | Replacement mechanism | Notes |
| --- | --- | --- |
| Backplane I/O (controller-owned) | Controller downloads configuration automatically after keying check | Keying mode controls acceptance |
| EtherNet/IP | Automatic Device Configuration or equivalent, plus DHCP or BOOTP for IP address | Requires the controller to hold device configuration, and keying not disabled [vendor-specific] |
| PROFINET IO | Device name restored through topology and LLDP neighbor detection, or through removable media in the device | The replacement device usually must be at factory defaults [verify per device] |
| PROFIBUS DP | Address set by switches or tool, and parameter and configuration data downloaded by the master at startup | Replacement slave must support the same GSD configuration |
| DeviceNet | Automatic Device Replacement (ADR), with node address, EDS parameters, and configuration stored in the scanner | ADR availability depends on the scanner |
| CANopen | Node ID and configuration restored by the NMT master or configuration manager | Needs a configured bus master |
| Modbus RTU/TCP | No device description. Address and register map set manually | Replacement must be configured with the same address and settings |
| EtherCAT | Master downloads ESI-defined configuration at startup. Hot connect groups allow modules to appear and disappear | Master and slave must support hot connect |
| IO-Link | Parameter server (data storage) in the master downloads stored parameters to the replacement device | The replacement must be the same type, and data storage must be enabled |

### Online Configuration Changes

Adding or changing I/O without stopping the controller is sometimes called **configuration in run**, "add I/O online", or "reconfiguration in RUN" depending on the vendor.

- **Typical requirements:** the controller and engineering software must support the feature, the module must support online insertion, and changes are limited to certain edit types (for example adding a module or changing parameters, but not changing the rack structure).
- **Process:** add the module in the engineering software, apply the change online, then physically insert the module, or physically insert it first, depending on the platform.
- **Constraints:** limited memory for new I/O tags, a limit on the number of simultaneous changes, and some modules that cannot be added online.
- **Risk:** online edits alter live logic or I/O mapping. Test each change and keep a backup of the previous project [common practice].

### Programming for Swap Tolerance

The user program should treat a module's health as an input and handle loss and recovery explicitly. This avoids acting on stale or invalid data and avoids unexpected re-energizing of outputs after a swap.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ModuleMissing : "ModuleOK false"
    ModuleMissing --> Settling : "ModuleOK true"
    Settling --> ModuleMissing : "ModuleOK false"
    Settling --> AwaitAck : "settle timer done"
    AwaitAck --> ModuleMissing : "ModuleOK false"
    AwaitAck --> Normal : "operator acknowledge"
```

**Example**

IEC 61131-3 Structured Text function block that holds the last good value on loss, enforces a settling time after reinsertion, and requires an operator acknowledgment before outputs are permitted. Variable names are illustrative, and the source of `ModuleOK` (a diagnostic bit, a status word, or a connection-state tag) depends on the platform.

```pascal
FUNCTION_BLOCK FB_ModuleSwapGuard
VAR_INPUT
    ModuleOK     : BOOL;          // module health from I/O diagnostics (platform-specific source)
    RawValue     : REAL;          // value read from the module
    OperatorAck  : BOOL;          // operator confirms return to service
    MaintBypass  : BOOL;          // maintenance has inhibited the module for planned replacement
    SettleTime   : TIME := T#5S;  // stabilisation time after reinsertion
END_VAR
VAR_OUTPUT
    Value            : REAL;      // live value or last good value
    InputValid       : BOOL;      // TRUE only in normal operation
    OutputsPermitted : BOOL;      // TRUE only in normal operation and not bypassed
    SwapState        : INT;       // 0 normal, 1 module missing, 2 settling, 3 await acknowledge
END_VAR
VAR
    rtAck    : R_TRIG;
    tSettle  : TON;
    LastGood : REAL;
END_VAR

rtAck(CLK := OperatorAck);

// State transitions
CASE SwapState OF
    0:  // normal operation
        IF NOT ModuleOK THEN
            SwapState := 1;
        END_IF;
    1:  // module missing
        IF ModuleOK THEN
            SwapState := 2;
        END_IF;
    2:  // module present, waiting for settle time
        IF NOT ModuleOK THEN
            SwapState := 1;
        ELSIF tSettle.Q THEN
            SwapState := 3;
        END_IF;
    3:  // waiting for a fresh operator acknowledgment
        IF NOT ModuleOK THEN
            SwapState := 1;
        ELSIF rtAck.Q THEN
            SwapState := 0;
        END_IF;
END_CASE;

tSettle(IN := (SwapState = 2), PT := SettleTime);

// State-dependent outputs
IF SwapState = 0 THEN
    LastGood         := RawValue;
    Value            := RawValue;
    InputValid       := TRUE;
    OutputsPermitted := NOT MaintBypass;
ELSE
    Value            := LastGood;
    InputValid       := FALSE;
    OutputsPermitted := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

Example sequence during a swap (settle time 5 s):

| Time | Event | SwapState | InputValid | OutputsPermitted | Value |
| --- | --- | --- | --- | --- | --- |
| 0 s | Normal run | 0 | TRUE | TRUE | Live |
| 10 s | Module pulled | 1 | FALSE | FALSE | Last good |
| 40 s | Replacement inserted | 2 | FALSE | FALSE | Last good |
| 45 s | Settle timer done | 3 | FALSE | FALSE | Last good |
| 50 s | Operator acknowledges | 0 | TRUE | TRUE | Live |

The last good value may include a corrupted sample from the scan in which the module was removed. To reduce this risk, a short delay line or a median of recent samples can be added [design choice]. The acknowledgment is edge-triggered so a held or stuck acknowledge input cannot skip the confirmation step. The status bit source, bit-access syntax, and handling of invalid analog values differ between PLC platforms.

### Availability Benefit

Steady-state availability of a function is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Hot swap does not change the failure rate. It reduces the time the affected function is unavailable per failure.

**Example (illustrative assumptions)**

A plant has $N = 40$ I/O modules, each with an assumed $MTBF = 200{,}000\ \text{h}$.

- Expected failures per year: $N \cdot \frac{8760}{MTBF} = 40 \cdot \frac{8760}{200000} = 1.752$
- Cold swap, with total unavailability of 2.5 h per failure (stop, replace, restart, and recovery): $1.752 \cdot 2.5 = 4.38\ \text{h/yr}$
- Hot swap, with 0.25 h per failure for the affected function only: $1.752 \cdot 0.25 = 0.438\ \text{h/yr}$

The values are assumptions to show the calculation. Actual MTBF, repair times, and the share of the process affected depend on the installation.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| New module shows a configuration or keying fault | Series, revision, or catalog number mismatch, or keying set to exact match | Check the module label and keying mode, and use a compatible module or update the configuration |
| Module inserted but no connection | Not fully seated, wrong address, or network identity not restored | Reseat, check the address, name, or IP, and check restore settings |
| CPU faults when a module is removed | "Fault on connection loss" enabled, or no handler for the removal event | Inhibit the module first, or configure the fault response deliberately |
| Backplane or other modules reset on insertion | Inrush or contact bounce on a non-rated base | Stop hot swapping on that base and switch to a controlled shutdown procedure |
| Outputs pulse on insertion | Preset or preload values, or initial data from the previous module | Check output-on-insertion and substitute-value settings |
| Wrong or noisy analog readings after swap | Settling time, scaling, or cold-junction compensation | Allow stabilization, keep the original terminal block, and verify range settings |
| Replacement device has the wrong name or IP | Automatic restoration not available or not enabled | Assign manually or use a topology-based method |
| Safety module will not enter run | Safety address, signature, or ownership mismatch | Follow the safety manual and perform re-validation |
| IO-Link device runs with factory parameters | Parameter server disabled or device type mismatch | Enable data storage and use an identical device type |

### Best Practices

- Treat hot swap as a controlled maintenance procedure with a written work instruction, not as an improvised repair.
- Confirm hot-swap capability at design time and mark non-hot-swappable modules clearly.
- Keep the project, configuration, and parameter backups current, with firmware versions recorded.
- Keep spare modules identical in catalog number, series, and firmware, and store them in ESD-safe packaging.
- Use removable terminal blocks and keep wiring labeled to avoid miswiring.
- Inhibit or disable the module before removal to avoid nuisance faults and unintended fault responses.
- Build validity, settling, and acknowledgment logic into the program for critical signals.
- Include the replacement in the plant's management-of-change process, especially for safety and hazardous-area equipment.
- Test the swap during commissioning or a planned outage on a non-critical module, and record the result.

**Conclusion**

Hot swap and online module replacement reduce downtime by letting a failed module be replaced while the controller runs. They work only when the hardware is rated for it, the controller handles the removal and insertion events cleanly, the replacement receives its configuration automatically or by procedure, and the program and process tolerate the temporary loss of the module's signals. Safety, hazardous-area, and electrical-hazard rules take priority over the convenience of working live.

**Related Topics**

- Electronic keying modes and firmware management strategies
- Removable terminal blocks and field wiring practices
- Redundant controllers, power supplies, and network topologies
- Automatic Device Configuration, Automatic Device Replacement, and PROFINET topology-based device replacement
- IO-Link data storage and parameter servers
- Online editing and configuration in RUN
- Safety I/O replacement, proof testing, and re-validation
- Electrical safety practices for energized equipment and hazardous locations
- Spare-parts strategy and obsolescence management
- Diagnostics, alarm handling, and HMI presentation of module health