## End Effector and Gripper Software Integration


### Overview

An end effector is the tool that physically interacts with the workpiece: a gripper, vacuum cup array, magnetic head, screwdriver, dispenser, welding torch or deburring spindle. From the software side it is a **device with its own state, timing, feedback and failure modes**, mounted at the end of a kinematic chain whose dynamics it also changes (payload, center of gravity, tool center point).

Integration covers six concerns:

1. **Electrical and pneumatic interface**: how commands and feedback physically reach the tool.
2. **Control interface**: discrete I/O, IO-Link, fieldbus, serial or vendor API.
3. **Device abstraction**: a stable software boundary so cell logic is independent of the gripper model.
4. **Grasp logic**: commanding, verifying, and recovering a grasp.
5. **Robot coupling**: tool frame, payload, motion timing, tool changers.
6. **Safety and diagnostics**: fail-safe behavior, collaborative limits, condition monitoring.

**Key Points**

- A grip command is not a grip. Always confirm the result with feedback (position window, vacuum level, force or current, or an independent sensor) and apply a timeout.
- Replace fixed dwell times with event-based waits plus a timeout. Fixed waits are either too long (lost cycle time) or too short (dropped parts).
- Update the robot's payload and tool data when the load changes. Otherwise the controller's dynamic model, collision detection and speed limits work from wrong data.
- Define a fail-safe state for loss of power, air or communication. Gripper behavior in these cases is a safety-relevant design decision, not a default.
- The tool's own safety functions (grip-force limiting, tool-changer lock monitoring) belong on certified channels, not in the standard signal set.

### Software Layering

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img">
<title>End Effector Software Layers (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">End Effector Software Layers (svg_diagram)</text>
<rect x="30" y="50" width="540" height="70" rx="8" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="300" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Cell / Application Logic</text>
<text x="300" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pick/place sequences, recipes, part types, retry policy</text>
<rect x="30" y="150" width="540" height="90" rx="8" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="300" y="176" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Gripper Abstraction Layer</text>
<text x="300" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">grip(spec) / release(spec) / status() / diagnostics()</text>
<text x="300" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">State machine, grasp verification, timeouts, fault codes</text>
<rect x="30" y="270" width="540" height="70" rx="8" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="300" y="296" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Device Drivers</text>
<text x="300" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Digital I/O | IO-Link | Fieldbus | Serial/Modbus | Vendor API</text>
<rect x="30" y="370" width="540" height="70" rx="8" fill="#f3f3f3" stroke="#888888" stroke-width="2" />
<text x="300" y="396" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Hardware</text>
<text x="300" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Valves, ejectors, electric gripper, sensors, tool changer</text>
<line x1="300" y1="120" x2="300" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#ee)" />
<line x1="300" y1="240" x2="300" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#ee)" />
<line x1="300" y1="340" x2="300" y2="370" stroke="#333333" stroke-width="2" marker-end="url(#ee)" />
<rect x="610" y="50" width="150" height="150" rx="8" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="685" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot Controller</text>
<text x="685" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Tool frame (TCP)</text>
<text x="685" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Payload mass/CoG</text>
<text x="685" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Path-synced I/O</text>
<text x="685" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Motion enable</text>
<line x1="570" y1="95" x2="610" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#ee)" />
<rect x="610" y="270" width="150" height="170" rx="8" fill="#fde8e8" stroke="#c5221f" stroke-width="2" />
<text x="685" y="296" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety Channel</text>
<text x="685" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Tool changer lock</text>
<text x="685" y="340" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Force limit (if rated)</text>
<text x="685" y="358" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Guarding / E-stop</text>
<text x="685" y="376" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Separate from the</text>
<text x="685" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">standard signal path</text>
<line x1="610" y1="355" x2="570" y2="405" stroke="#c5221f" stroke-width="2" marker-end="url(#ee)" />
</svg>

### End Effector Taxonomy

| Type | Principle | Typical control signals | Typical feedback | Key integration concern |
| --- | --- | --- | --- | --- |
| **Pneumatic parallel/angular gripper** | Air cylinder drives jaws | 1 or 2 solenoid valve outputs | End-position sensors (reed/magnetic/inductive) | Air-loss behavior, valve type, flow control for speed |
| **Electric gripper** | Motor-driven jaws with position, speed, force parameters | Digital I/O, IO-Link, fieldbus, Modbus | Position, current/force, stall flag | Homing, parameter sets, thermal limits, part detection via stall |
| **Vacuum gripper** | Ejector or pump creates suction | Vacuum valve, blow-off valve | Vacuum switch or analog pressure sensor | Leak monitoring, build/release time, filters, porous parts |
| **Magnetic gripper** | Permanent or electro-magnet | On/off, sometimes demagnetize pulse | Proximity or holding-force sensor | Residual magnetism, sheet separation, fail-safe holding |
| **Soft / adaptive gripper** | Compliant fingers, inflatable or underactuated | Pressure setpoints or valve | Pressure, optional position | Slow dynamics, pressure-to-force mapping |
| **Needle / Bernoulli / specialty** | Application-specific | Valve or analog | Varies | Part-specific verification |
| **Process tool** (screwdriver, dispenser, torch, spindle) | Performs a process | Start/stop, setpoints, program select | Process result (OK/NOK, torque, flow, current) | Process data traceability, cable/hose dress, timing against motion |
| **Tool changer** | Locking coupler between flange and tool | Lock/unlock valves | Locked/unlocked sensors, tool-present, tool ID | Interlocks, power/air sequencing, frame and payload switching |
| **Force/torque sensor** (adjunct) | Strain-based wrench measurement | Usually none (data stream) | 6-axis force/torque | Gravity compensation, bias, filtering, frame |

### Mechanical and Electrical Interface Basics

- **Flange standard.** The mechanical interface between robot and tool is commonly specified by ISO 9409-1 [verify the pattern size for your robot model]. Tool changers add their own mounting pattern.
- **Utilities through the arm.** Air, vacuum, 24 V power, signal lines and sometimes fieldbus conductors travel along or through the arm. Cable and hose routing affects reachable orientations and fatigue life.
- **Tool flange I/O.** Many robots provide a small number of digital I/O points and power at the flange. Some collaborative robot flanges also expose a serial (for example RS-485) tool interface [varies by robot]. Always check current limits and whether the power can be switched by software.
- **Valve islands.** For many I/O points (multi-zone vacuum, several grippers), a valve island or IO-Link master mounted on the arm reduces wiring and conductor count.
- **Tool changer utility modules.** Signal modules in the coupler pass tool I/O. Confirm contact count, current rating and whether power is only available after the lock is confirmed.

### Control Interface Options

| Interface | Strengths | Limitations |
| --- | --- | --- |
| **Discrete I/O** | Simple, deterministic, vendor-neutral | One bit per function, no rich data, limited diagnostics |
| **IO-Link** | Point-to-point, cyclic process data plus acyclic parameters and diagnostics, tool parameters stored and cloned via the master. Devices are described by IODD files | Needs an IO-Link master. Parameter transfer is acyclic and slower than cyclic data |
| **Fieldbus (PROFINET, EtherNet/IP, EtherCAT, etc.)** | Rich data in the standard process image, central diagnostics | Configuration files and a networked device on the arm |
| **Serial (RS-485 / Modbus RTU)** | Available on some tool flanges, register-based parameters | Slower, timing and polling to design, register maps are vendor-specific |
| **Vendor plug-ins / APIs** (robot-side packages for specific grippers) | Fast setup, integrated teach UI | Ties program to robot brand and package version |
| **ROS 2 interfaces** | Standardized action and controller interfaces | Real-time, safety and vendor driver quality depend on the driver |

**Command semantics.** Pick one of these styles per device and document it:

- **Level command:** `Grip = TRUE` means hold, `FALSE` means release. Simple and robust against missed edges.
- **Pulse command:** separate `Close` and `Open` pulses. Needs a pulse width longer than the slowest scan or poll, and a defined state after power-up.
- **Parameterized command:** target width, force and speed written first, then a trigger. For multi-field commands use a **sequence-counter echo handshake**: the sender writes the data, then increments a sequence number. The receiver echoes it when the command is accepted and again when it completes. This avoids stale-bit and clear-order races.

### Ownership: Who Commands the Tool

| Model | Description | Advantage | Risk |
| --- | --- | --- | --- |
| **Robot-owned** | Tool I/O lives on the robot controller. The robot program grips and releases inline with motion. | Best motion synchronization, simple sequences | PLC has limited visibility unless status is mirrored |
| **PLC-owned** | Valve island or IO-Link master on the PLC network. The PLC drives the tool and tells the robot when to move. | Central diagnostics and recipes, tool logic with other cell devices | Latency in the loop. Needs a robust handshake with the robot |
| **Shared** | Robot owns fast grip actions, PLC owns configuration, recipes and monitoring | Balanced | Ambiguity risk. Define a **single writer** for each signal |

Whichever model is used, the PLC should receive a mirrored status (state, result code, held/not held) so that diagnostics are cell-wide.

### Grip State Machine

A gripper abstraction should expose explicit states, not just booleans.

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Referencing: Power on or reset
    Referencing --> Open: Homing complete
    Open --> Closing: Grip command
    Closing --> Holding: Verified in window
    Closing --> Fault: Timeout or missed part
    Holding --> Opening: Release command
    Holding --> Fault: Part lost or leak
    Opening --> Open: Open confirmed
    Opening --> Fault: Open timeout
    Fault --> Referencing: Reset and recover
    Open --> Fault: Device fault
```

Key behaviors to define for each transition: the entry action (which outputs change), the exit condition (which sensor or value), the timeout and the fault code.

### Grasp Verification

| Gripper type | Verification method | Failure signature |
| --- | --- | --- |
| Pneumatic | Closed-position sensors plus the open sensor going inactive | Both end sensors inactive for longer than stroke time means jammed, wrong air pressure or a part in a non-expected position |
| Electric (position) | Measured width inside an expected window | Width at the fully closed limit means missed part. Width outside the window means wrong size or misgrip. |
| Electric (force/current) | Stall detection at set force, combined with position | Stall too early or too late |
| Vacuum | Vacuum level above a threshold within a time limit, then maintained above a hold limit | Slow build means leak or porous part. Sudden drop means part lost |
| Magnetic | Proximity sensor or holding sensor | No part sensed |
| Independent | Photoelectric or camera check at the gripper | Catches cases the gripper's own sensors miss |

**Tolerance window** for width-based verification:

$$w_{nom} - \delta \le w_{meas} \le w_{nom} + \delta$$

Choose $\delta$ from the part tolerance plus the gripper position-sensor resolution plus jaw compliance. If $w_{meas}$ is at or near the fully closed value, the jaws closed on nothing.

**Debounce.** Require the condition to hold for a short time (for example several consecutive polls) to avoid reacting to transient readings during motion. Keep debounce shorter than the time in which a dropped part would cause damage.

### Grip Force and Holding Calculations

**Friction grip** with $n$ contact surfaces, each pressed with force $F$, friction coefficient $\mu$, part mass $m$, peak acceleration $a$ and safety factor $S$ (a factor of 2 or more is common for dynamic handling; choose per risk and application):

$$F \ge \frac{S\, m\,(g + a)}{\mu\, n}$$

where $g = 9.81\ \text{m/s}^2$ and the worst case assumes the acceleration acts against the weight. For form-fit (shape-matched) grasps the geometry carries the load and the required force is lower, but verify the fingers' strength.

**Vacuum grip.** For $N$ cups of effective area $A$ at gauge vacuum $\Delta p$:

$$F_{hold} = N\, \Delta p\, A\, \eta$$

where $\eta \le 1$ is an effectiveness factor covering seal quality, surface condition and cup deformation. For vertical lifting the requirement is $F_{hold} \ge S\,m(g+a)$. For loads that act sideways on the cup (shear), the available force is approximately $\mu\,F_{hold}$, which is usually much smaller. Also check **torque**: an off-center center of gravity produces a moment that tilts the part off the cups.

**Worked example (illustrative).** $m = 2\ \text{kg}$, $a = 5\ \text{m/s}^2$, $S = 2$:

$$F_{req} = 2 \times 2 \times (9.81 + 5) \approx 59.2\ \text{N}$$

A 40 mm diameter cup has $A = \pi (0.02)^2 \approx 1.26\times10^{-3}\ \text{m}^2$. At $\Delta p = 60\ \text{kPa}$ and $\eta = 0.7$ [assumed], one cup gives about $60000 \times 1.26\times10^{-3}\times 0.7 \approx 52.8\ \text{N}$. Two or more cups are required, and more are likely needed to resist tipping moments and shear. Real sizing should use the supplier's data and a test with worst-case parts.

**Vacuum build time.** For a volume $V$ evacuated at an approximately constant volumetric flow $Q$ at the port:

$$t \approx \frac{V}{Q}\ln\frac{p_{atm}}{p}$$

Real ejector flow falls as vacuum deepens, so this tends to underestimate the time [Inference]. Measure the actual build time with representative parts and surfaces and use it to set the evacuation timeout.

### Timing Budget

A grip's total time is the sum of controller, valve and mechanical delays:

$$t_{grip} = t_{cmd} + t_{valve} + t_{stroke} + t_{settle} + t_{sense}$$

| Component | Typical contributors |
| --- | --- |
| $t_{cmd}$ | Program scan, bus update, driver polling |
| $t_{valve}$ | Solenoid response, tubing length and volume |
| $t_{stroke}$ | Jaw travel at the set speed, or vacuum build time |
| $t_{settle}$ | Force build-up, mechanical settling, part stabilization |
| $t_{sense}$ | Sensor response, filter or debounce time |

As a rough guide [Inference: highly dependent on model, air supply, tubing and parameters], small pneumatic grippers close in tens of milliseconds, vacuum with an ejector builds in tens to hundreds of milliseconds, and electric grippers take hundreds of milliseconds depending on stroke and speed.

**Cycle-time techniques**

- **Pre-open** the jaws to just wider than the part during the approach, instead of fully opening.
- **Start vacuum slightly before contact** (only if the process tolerates it and filters and cups are suited).
- **Path-synchronized I/O.** Many robot controllers can switch an output at a position or time offset along the path without stopping [feature name and behavior vary by controller].
- **Early release.** Begin opening or blow-off as the robot decelerates into the place pose, provided the part is already supported.
- **Event waits.** Wait on the verification signal with a timeout instead of a fixed delay.

### Robot Coupling: Tool Frame and Payload

**Tool center point (TCP).** Each tool, and each significant grip state, may have a different TCP. The motion planner computes joint motion to place the TCP at the target, so a wrong TCP translates directly into positioning error (and rotation errors move the TCP in an arc). Define the tool frame per tool and per tool state where the geometry changes (for example, a double-gripper head with two active positions).

**Payload.** Controllers use mass, center of gravity (CoG) and sometimes inertia of the tool and load to compute dynamics, limit speeds and detect collisions. When a part is picked, combine the tool and part:

$$m_{tot} = m_{tool} + m_{part}, \qquad \mathbf{r}_{cog} = \frac{m_{tool}\,\mathbf{r}_{tool} + m_{part}\,\mathbf{r}_{part}}{m_{tot}}$$

with both CoG vectors expressed in the same (flange or tool) frame. Update the controller's payload after a verified grasp and restore the empty-tool payload after release. Without this, expect nuisance protective stops (collision detection), speed limitation, vibration or overload faults.

Behavior and API for setting payload at runtime differs by vendor, and some controllers apply the change only at a stop point or at a specific instruction. Check the controller documentation.

### Tool Changers

A tool change is a safety-relevant sequence with strict interlocks.

```mermaid
flowchart TD
    A["Request tool change"] --> B{"Robot stationary at tool stand?"}
    B -- "No" --> X["Refuse and alarm"]
    B -- "Yes" --> C{"Tool seated in stand?"}
    C -- "No" --> X
    C -- "Yes" --> D["Remove air and power from tool utilities"]
    D --> E{"Pressure and power off confirmed?"}
    E -- "No" --> X
    E -- "Yes" --> F["Unlock coupler"]
    F --> G{"Unlocked sensor and timeout OK?"}
    G -- "No" --> X
    G -- "Yes" --> H["Withdraw and move to next tool stand"]
    H --> I["Approach and seat new tool"]
    I --> J["Lock coupler"]
    J --> K{"Locked sensor and tool present?"}
    K -- "No" --> X
    K -- "Yes" --> L["Read and verify tool ID"]
    L --> M{"ID matches expected?"}
    M -- "No" --> X
    M -- "Yes" --> N["Enable utilities and load tool frame and payload"]
    N --> O["Run tool self-check"]
    O --> P["Release for production"]
```

**Rules**

- **Never unlock unless** the tool is confirmed in its stand and the robot is stopped. A dropped tool is a serious hazard.
- **Never run the tool unless** the lock is confirmed. Lock and tool-present signals are typically wired to the safety system where the risk assessment requires it.
- **Mechanical fail-safe:** many couplers hold the lock by spring or by a mechanism that stays locked on air loss. Confirm the behavior of your model and design the software on top of it.
- **Tool identification:** binary ID inputs, resistor coding, RFID, or an IO-Link ID. Verify the ID against the expected tool before loading TCP and payload.
- **Switch the whole tool context together:** tool frame, payload, I/O mapping, driver instance and safety configuration (where tool-specific zones or limits exist). Treat it as one atomic "tool mounted" transition.
- ISO 11593 covers vocabulary and characteristics for automatic end effector exchange systems [verify the edition applicable to your project].

### Process End Effectors

Process tools add result data and process-critical timing.

| Tool | Commands | Result and traceability data | Integration notes |
| --- | --- | --- | --- |
| **Electric screwdriver** | Program select, start/stop, reverse | OK/NOK, final torque, angle, time | Store results per part serial. Synchronize feed and engagement. Define behavior on cross-thread or timeout. |
| **Dispenser** | Pressure/flow setpoint, start/stop, retract | Pressure, volume, bead check | Trigger relative to the path. Use start and end offsets, and a purge or suck-back at stops. |
| **Welding torch** | Arc start/stop, wire feed, program number | Current, voltage, arc OK | Usually via the welding power source interface, which has its own handshake and safety. |
| **Deburring/polishing spindle** | Spindle on/off and speed, force setpoint | Spindle load, force | Often uses force-compliant mounts or active force control. Contact detection is process-critical. |
| **Camera or sensor tool** | Trigger, program select | Measurement result | Synchronize pose capture to exposure time. |

The same pattern holds as for grippers: command, confirm acceptance, wait for the completion signal with a timeout, evaluate the result, and report a structured result code to the cell controller.

### Gripper Abstraction Layer (Example)

An abstraction layer isolates grasp logic from the driver and the specific model. The example below shows a driver boundary, a recipe-style grasp specification, and verification logic for a position-controlled parallel gripper.

```python
from __future__ import annotations

import time
from abc import ABC, abstractmethod
from dataclasses import dataclass
from enum import Enum


class GripResult(Enum):
    HELD = "held"
    MISSED = "missed"                # jaws reached the closed limit with no part
    OUT_OF_WINDOW = "out_of_window"  # something is held but the width is wrong
    TIMEOUT = "timeout"
    FAULT = "fault"


@dataclass(frozen=True)
class GraspSpec:
    open_width_mm: float
    nominal_width_mm: float      # expected part width at the grip
    width_tol_mm: float          # accepted deviation from nominal
    closed_mm: float             # reading when fully closed on nothing
    force_n: float
    speed_mm_s: float
    timeout_s: float = 2.0
    part_mass_kg: float = 0.0


class GripperIO(ABC):
    """Driver boundary: hides discrete I/O, IO-Link, fieldbus, serial or vendor API."""

    @abstractmethod
    def command_move(self, width_mm: float, force_n: float, speed_mm_s: float) -> None: ...

    @abstractmethod
    def width_mm(self) -> float: ...

    @abstractmethod
    def is_moving(self) -> bool: ...

    @abstractmethod
    def has_fault(self) -> bool: ...

    @abstractmethod
    def stop(self) -> None: ...


class ParallelGripper:
    def __init__(self, io: GripperIO, poll_s: float = 0.005, start_grace_s: float = 0.05):
        self.io = io
        self.poll_s = poll_s
        self.start_grace_s = start_grace_s

    def _wait_settled(self, timeout_s: float) -> bool:
        """Wait until motion has started (or the grace period passes, which covers
        the case where the jaws are already at the target) and then stopped."""
        t_end = time.monotonic() + timeout_s
        grace_end = time.monotonic() + self.start_grace_s
        while time.monotonic() < grace_end and not self.io.is_moving():
            time.sleep(self.poll_s)

        stable = 0
        while time.monotonic() < t_end:
            if self.io.has_fault():
                return False
            stable = stable + 1 if not self.io.is_moving() else 0
            if stable >= 3:                      # debounce: 3 consecutive polls
                return True
            time.sleep(self.poll_s)
        return False

    def release(self, spec: GraspSpec) -> bool:
        self.io.command_move(spec.open_width_mm, spec.force_n, spec.speed_mm_s)
        ok = self._wait_settled(spec.timeout_s)
        return ok and abs(self.io.width_mm() - spec.open_width_mm) < 1.0

    def grip(self, spec: GraspSpec) -> GripResult:
        # Command the closed limit so the jaws stall on the part at the set force.
        self.io.command_move(spec.closed_mm, spec.force_n, spec.speed_mm_s)
        if not self._wait_settled(spec.timeout_s):
            self.io.stop()
            return GripResult.FAULT if self.io.has_fault() else GripResult.TIMEOUT

        w = self.io.width_mm()
        if w <= spec.closed_mm + 0.5:
            return GripResult.MISSED
        if abs(w - spec.nominal_width_mm) <= spec.width_tol_mm:
            return GripResult.HELD
        return GripResult.OUT_OF_WINDOW
```

**Design notes**

- The driver interface is intentionally small. A new gripper model needs only a new `GripperIO` implementation.
- `GraspSpec` carries per-part data, so changing part types changes data, not code.
- The stall-on-closed-limit strategy means "closed on nothing" and "closed on the part" are distinguished by measured width.
- Real driver details (units, register scaling, force percentage versus Newtons, homing requirements) vary by gripper and must be verified.

### Part Recipes (Configuration as Data)

Keep per-part grasp parameters in a versioned recipe, not in program code.

```json
{
  "recipe_version": 3,
  "part_type": "housing_A",
  "gripper": "parallel_electric_01",
  "grasp": {
    "open_width_mm": 62.0,
    "nominal_width_mm": 48.0,
    "width_tol_mm": 0.8,
    "closed_mm": 0.0,
    "force_n": 60.0,
    "speed_mm_s": 80.0,
    "timeout_s": 2.0
  },
  "payload": {
    "part_mass_kg": 1.35,
    "part_cog_in_tool_mm": [0.0, 0.0, 42.0]
  },
  "motion": {
    "approach_offset_mm": 60.0,
    "carry_accel_scale": 0.7
  }
}
```

Validate recipe values on load: ranges (force within the gripper's rated range), required fields and the recipe version. Reject unknown part types with an explicit error rather than a default.

### PLC Example: Vacuum Gripper Function Block

This IEC 61131-3 Structured Text block controls a vacuum gripper with an analog vacuum sensor, a vacuum valve and a blow-off valve. It uses a **hold hysteresis** (a lower threshold for leak detection than for initial grip detection) and debounced evaluation.

```iecst
FUNCTION_BLOCK FB_VacuumGripper
VAR_INPUT
    xGrip          : BOOL;          // TRUE = hold part, FALSE = release
    xReset         : BOOL;          // rising edge clears a fault
    rVacuum_kPa    : REAL;          // measured vacuum below atmosphere, positive number
    rGripLevel_kPa : REAL := 50.0;  // part considered gripped above this
    rHoldMin_kPa   : REAL := 35.0;  // leak alarm below this while holding
    tEvacTimeout   : TIME := T#1S;
    tGripDebounce  : TIME := T#50MS;
    tLeakDebounce  : TIME := T#100MS;
    tBlowOff       : TIME := T#150MS;
END_VAR
VAR_OUTPUT
    xVacuumValve   : BOOL;
    xBlowOffValve  : BOOL;
    xGripped       : BOOL;
    xReleased      : BOOL;
    xFault         : BOOL;
    iFaultId       : INT;           // 1 no vacuum (miss or leak), 2 part lost
END_VAR
VAR
    eState  : INT := 0;             // 0 idle, 10 evacuate, 20 hold, 30 blow-off, 90 fault
    tonEvac : TON;
    tonGrip : TON;
    tonLeak : TON;
    tonBlow : TON;
    rtReset : R_TRIG;
END_VAR

rtReset(CLK := xReset);

// Timers run every scan, before the state logic
tonEvac(IN := (eState = 10), PT := tEvacTimeout);
tonGrip(IN := ((eState = 10) AND (rVacuum_kPa >= rGripLevel_kPa)), PT := tGripDebounce);
tonLeak(IN := ((eState = 20) AND (rVacuum_kPa < rHoldMin_kPa)), PT := tLeakDebounce);
tonBlow(IN := (eState = 30), PT := tBlowOff);

CASE eState OF
    0:  // IDLE
        xVacuumValve := FALSE;
        xBlowOffValve := FALSE;
        xGripped := FALSE;
        xFault := FALSE;
        IF xGrip THEN
            xReleased := FALSE;
            iFaultId := 0;
            eState := 10;
        END_IF;

    10: // EVACUATE: vacuum on until grip level is reached or timeout
        xVacuumValve := TRUE;
        xBlowOffValve := FALSE;
        IF tonGrip.Q THEN
            xGripped := TRUE;
            eState := 20;
        ELSIF NOT xGrip THEN
            eState := 30;                       // aborted
        ELSIF tonEvac.Q THEN
            iFaultId := 1;
            eState := 90;
        END_IF;

    20: // HOLD: monitor for leak or part loss
        xVacuumValve := TRUE;
        xBlowOffValve := FALSE;
        IF NOT xGrip THEN
            xGripped := FALSE;
            eState := 30;
        ELSIF tonLeak.Q THEN
            xGripped := FALSE;
            iFaultId := 2;
            eState := 90;
        END_IF;

    30: // BLOW-OFF: break the vacuum to release the part
        xVacuumValve := FALSE;
        xBlowOffValve := TRUE;
        IF tonBlow.Q THEN
            xBlowOffValve := FALSE;
            xReleased := TRUE;
            eState := 0;
        END_IF;

    90: // FAULT: valves off, wait for reset with release requested
        xVacuumValve := FALSE;
        xBlowOffValve := FALSE;
        xGripped := FALSE;
        xFault := TRUE;
        IF rtReset.Q AND NOT xGrip THEN
            xFault := FALSE;
            eState := 0;
        END_IF;
END_CASE;
```

**Design notes**

- A vacuum fault de-energizes the valves. For a lifted part this means the part is released. If dropping is unacceptable, add a vacuum reservoir, a check valve or a vacuum-holding valve, and size it based on the risk assessment.
- The thresholds, timeouts and blow-off duration depend on cup type, part surface, hose volume and supply pressure. Tune them on the real part set.
- A blow-off pulse that is too long can displace the part. A pulse that is too short can leave the part stuck to the cup.

### Robot-Side Pick and Place with Grip Verification (Pseudocode)

```plaintext
// Map to RAPID / KRL / TP / URScript / INFORM equivalents on your controller.
FUNCTION pick(part_recipe, P_pick)
    set_tool(TOOL_GRIPPER)                          // tool frame (TCP)
    set_payload(EMPTY_TOOL_PAYLOAD)

    gripper_preopen(part_recipe)                    // open just wider than the part during approach
    MoveJ(offset(P_pick, 0, 0, APPROACH_Z))
    MoveL(P_pick)                                   // slow final approach, avoid impact
    result = gripper_grip(part_recipe)              // blocks until verified or timeout

    SWITCH result
        CASE HELD:
            set_payload(tool_plus_part_payload(part_recipe))   // update mass and CoG
            MoveL(offset(P_pick, 0, 0, APPROACH_Z))            // lift
            IF NOT gripper_still_holding() THEN                 // check again after lift
                RETURN PICK_LOST_ON_LIFT
            RETURN PICK_OK
        CASE MISSED:
            gripper_release(part_recipe)
            MoveL(offset(P_pick, 0, 0, APPROACH_Z))
            RETURN PICK_NO_PART
        CASE OUT_OF_WINDOW:
            gripper_release(part_recipe)
            MoveL(offset(P_pick, 0, 0, APPROACH_Z))
            RETURN PICK_WRONG_PART
        DEFAULT:                                    // TIMEOUT, FAULT
            gripper_release_if_safe()
            RETURN PICK_GRIPPER_FAULT
    END

FUNCTION place(part_recipe, P_place)
    MoveJ(offset(P_place, 0, 0, APPROACH_Z))
    MoveL(P_place)
    gripper_release(part_recipe)                    // verify open, then restore payload
    set_payload(EMPTY_TOOL_PAYLOAD)
    MoveL(offset(P_place, 0, 0, APPROACH_Z))
```

The structure is vendor-independent: set tool context, approach, grip, verify, update payload, verify again after the first acceleration, and return a specific result code instead of a single generic failure.

### Grasp Sequence

```mermaid
sequenceDiagram
    participant APP as Cell Logic
    participant ROB as Robot Controller
    participant GRP as Gripper Layer
    participant HW as Gripper Hardware
    APP->>ROB: Pick request with recipe id
    ROB->>GRP: Pre-open for part width
    GRP->>HW: Move to pre-open width
    ROB->>ROB: Approach and final slow move
    ROB->>GRP: Grip with GraspSpec
    GRP->>HW: Close at set force and speed
    HW-->>GRP: Position, stall, current
    GRP->>GRP: Verify width window within timeout
    GRP-->>ROB: Result HELD
    ROB->>ROB: Update payload mass and CoG
    ROB->>ROB: Lift with reduced acceleration
    ROB->>GRP: Confirm still holding
    GRP-->>ROB: Holding OK
    ROB-->>APP: Pick done, result code
```

### ROS 2 Gripper Integration (Example)

In ROS 2, the `control_msgs/action/GripperCommand` action is a common interface for simple grippers: the goal has a target position and a maximum effort, and the result reports the position reached, the effort, and whether the gripper stalled or reached the goal. The action name and the units depend on the driver or controller configuration.

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from control_msgs.action import GripperCommand


class GripperClient(Node):
    def __init__(self, action_name: str = "/gripper_controller/gripper_cmd"):
        super().__init__("gripper_client")
        self._client = ActionClient(self, GripperCommand, action_name)

    def command(self, position: float, max_effort: float, timeout_s: float = 3.0):
        """Send a goal and wait for the result. Returns the result message or None."""
        if not self._client.wait_for_server(timeout_sec=2.0):
            raise RuntimeError("gripper action server unavailable")

        goal = GripperCommand.Goal()
        goal.command.position = position       # units depend on the driver (m or rad)
        goal.command.max_effort = max_effort   # units depend on the driver (N or Nm)

        send_future = self._client.send_goal_async(goal)
        rclpy.spin_until_future_complete(self, send_future, timeout_sec=timeout_s)
        handle = send_future.result()
        if handle is None or not handle.accepted:
            return None

        result_future = handle.get_result_async()
        rclpy.spin_until_future_complete(self, result_future, timeout_sec=timeout_s)
        wrapped = result_future.result()
        return None if wrapped is None else wrapped.result
```

A caller then checks `result.reached_goal` (finger moved to the target, e.g. an open command) and `result.stalled` (jaws stopped against an obstacle, which for a closing command is the expected sign of a grasp), and confirms against the measured position.

For motion planning, MoveIt 2 can attach a grasped object to the robot's end-effector link in the planning scene so that later plans account for the carried part. Detach it after release. Gripper joint naming, controller configuration and real-time behavior depend on the hardware driver. ROS 2 is typically not a safety-certified runtime, so protective functions must remain on separate certified channels.

### Safety and Fail-Safe Design

**Loss scenarios to design for**

| Event | Hazard | Typical design response |
| --- | --- | --- |
| Air or vacuum supply lost | Part drops | Pressure-monitoring switch, check valves, vacuum reservoir, spring-closed or self-locking gripper, reduced speed over people |
| Power loss | Part drops or jaws open unexpectedly | Valve type that holds position (for example, a double-solenoid valve that holds last state) or mechanical self-locking. Define power-up state explicitly |
| Communication loss to tool | Undefined tool state | Heartbeat or timeout, tool-specific safe state, robot stop category as determined by risk assessment |
| E-stop / protective stop | Part dropped during stop | Decide per application whether to hold or release. Holding is the common default for carried loads |
| Part or tool collision | Tool damage, part ejection | Compliance, break-away mounts, collision detection with correct payload data |

**Collaborative operation.** When a gripper operates near people, additional hazards appear: pinching and crushing between jaws, sharp or hot parts, and ejected parts. Mitigations include force-limited or power-limited grippers, finger shielding, rounded geometry, speed limits around the gripper, and risk-assessed limits for contact force and pressure by body region. ISO/TS 15066 provides guidance on collaborative operation, and its content is being integrated into the revised ISO 10218 series [verify the editions and requirements applicable to your project].

**Rules**

- Protective functions (grip-force limiting for human protection, tool-changer lock monitoring, safe tool state) run on certified, safety-rated channels, validated per the applicable standards (for example, ISO 10218 and ISO 13849 / IEC 62061).
- Never use a standard (non-safety) "gripper closed" signal as a protective interlock.
- Document the grip force, speed and stroke limits and the justification in the risk assessment.
- This reference is not a substitute for a documented risk assessment and competent validation.

### Fault Handling and Recovery

| Fault | Detection | Recommended reaction |
| --- | --- | --- |
| Grip timeout | No verified grip within the timeout | Stop gripper, report timeout, retry once, then escalate |
| Missed part | Width at the closed limit, or low vacuum | Release, re-approach or request a new part. Report as "no part", which is not necessarily a device fault |
| Wrong size | Width outside the window | Release at a safe location and flag the part |
| Part lost in transit | Hold feedback drops while moving | Stop motion safely and signal the PLC. Do not continue the place sequence |
| Release failure | Open not confirmed, part stuck | Hold in a safe state, alarm, require operator action |
| Over-temperature or over-current (electric gripper) | Device fault | Stop commands, cool down, report |
| Sensor failure | Both end sensors active, or implausible vacuum | Invalid-state fault, inhibit operation |
| Communication loss | Link or heartbeat loss | Enter the configured safe state, alarm |
| Tool mismatch | ID differs from expected | Do not enable the tool, alarm |

**Recovery design.** After a stop or power cycle the software may not know whether a part is in the gripper. Provide a recovery routine that reads the actual gripper state, moves to a known safe location, and asks for confirmation (or uses a sensor) before releasing or restarting. Make state machines restartable from any state.

**Structured results.** Return a result code (held, missed, out-of-window, timeout, fault) together with the device's native error number, and map them to HMI text. Avoid a single generic "gripper fault".

### Diagnostics and Condition Monitoring

- **Cycle counters** per gripper, valve and tool changer, to schedule maintenance (seals, cups, jaws, coupler).
- **Timing signatures**: closing time, vacuum build time and release time. Drift from the baseline indicates wear, leaks or contamination.
- **Vacuum leak rate** while holding: the slope of vacuum decay, for example $\dot{p} \approx \Delta p / \Delta t$ over a monitoring window. A rising leak rate points to worn or dirty cups, filters or tubing.
- **Force/current trends** on electric grippers, and temperature.
- **Part statistics**: width distribution at grip. Slow drift can indicate upstream process changes.
- **Event logs** with part type, recipe version, result code and timestamps.
- **Remote parameterization** and diagnostics through IO-Link or the fieldbus, if supported, with read-back verification after any parameter write.

### Commissioning and Testing

1. **Configuration check**: confirm that the I/O map, IO-Link/fieldbus device description files, and units agree on both sides.
2. **Signal loop-back**: exercise each command and feedback signal in manual mode with the tool disconnected from the load.
3. **Stroke and timing measurement**: record real closing, opening, vacuum build and release times and set timeouts from measured values plus margin.
4. **Frame and payload verification**: check the TCP (for example, with a multi-orientation test) and verify payload mass and CoG with the controller's identification function where available [availability varies].
5. **Grasp validation with real parts**: test across the full tolerance range of the parts, including worst-case mass, finish (oily, dusty, wet), and orientation.
6. **Dynamic holding test**: run the highest planned accelerations and velocities with the heaviest part, including emergency stop and protective stop scenarios, and observe for slip or loss.
7. **Fault injection**: remove air, remove the part, block the jaws, disconnect the sensor and the communication, and verify the documented reactions.
8. **Tool changer test**: repeat mounting and unmounting many times, test interlocks with sensors forced, and confirm utility sequencing.
9. **Soak test**: run thousands of cycles and watch for drift in timings, counter rollover and intermittent faults.
10. **Simulation**: use the vendor's offline tool or a digital twin for logic testing [fidelity of gripper and contact simulation is limited, so real-hardware validation remains necessary].

### Design Guidelines and Anti-Patterns

**Guidelines**

- Define the interface in one specification: signals, units, states, timeouts, result codes and fail-safe behavior.
- Use a single writer per signal and a defined owner (robot or PLC) for each tool function.
- Verify every grasp and re-verify after lift, because the first acceleration is where marginal grasps fail.
- Keep grasp parameters, payload data and tool frames in versioned recipes tied to the program version.
- Update payload and TCP as part of the same transition that changes the tool or load state.
- Reduce acceleration while carrying fragile, heavy or poorly gripped parts.
- Treat "no part", "wrong part" and "device fault" as separate outcomes with separate responses.
- Log the data needed to diagnose intermittent problems.

**Anti-patterns**

- Fixed `Wait` delays instead of confirmation with timeouts.
- Treating a commanded close as a successful grip.
- Leaving the empty-tool payload active while carrying a heavy part (or vice versa).
- Mixing safety and standard tool signals.
- Sharing write access to one output between robot and PLC.
- Hard-coding force, speed and width in the motion program.
- Unlocking a tool changer based only on a software state.
- Relying on vacuum level alone for porous or deformable parts without testing.
- Ignoring power-up and air-loss states.
- Using one threshold for both grip detection and leak detection (no hysteresis).

**Conclusion**

End effector integration is the point where software meets physical contact. Reliable cells use an abstraction layer with explicit states and result codes, confirm every grasp with feedback and timeouts, keep grasp parameters in recipes, and update tool frame and payload together with the load state. Safety-relevant tool functions stay on certified channels, with defined behavior for loss of air, power and communication. Validate with real parts, worst-case dynamics and fault injection, and keep timing, leak and force trends under watch to catch wear before it causes a drop.

**Related Topics**

- IO-Link master configuration, IODD files and parameter management
- Vacuum system design: ejectors, cups, filters and flow/leak sizing
- Electric gripper parameterization: force, speed, homing and stall detection
- Payload identification and robot dynamic model calibration
- Tool changer standards (ISO 11593) and utility module design
- Force/torque sensor integration: bias, gravity compensation and contact detection
- Force-controlled and compliant end effectors for finishing processes
- Collaborative gripper risk assessment and ISO 10218 / ISO/TS 15066 guidance
- Grasp planning and MoveIt 2 attached-object handling
- Predictive maintenance for pneumatic and electric end effectors