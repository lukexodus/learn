## Interface Design for Operators


### Overview

An **operator interface** is any channel through which a person observes, understands, commands, or intervenes in the behavior of an Autonomous Mobile Robot (AMR) or a fleet of them. It covers screens, physical controls, lights, sounds, handheld devices, and remote consoles. Its quality determines how quickly people notice problems, whether they diagnose them correctly, and whether their commands do what they intended.

AMR deployments rarely have a single kind of "operator." Different roles need different information, authority, and response times.

| Role | Typical tasks | Time pressure | Primary interface |
| --- | --- | --- | --- |
| Fleet supervisor | Monitor throughput, reprioritize missions, handle exceptions | Seconds to minutes | Fleet dashboard (web) |
| Floor worker / bystander | Work near robots, load and unload, yield or pass | Sub-second | Onboard lights, sounds, projected intent, physical buttons |
| Maintenance technician | Diagnose faults, calibrate, update software, swap batteries | Minutes to hours | Handheld app, service mode HMI, logs |
| Remote assistance operator | Resolve stuck robots, guide through ambiguous situations | Seconds | Teleoperation or assist console |
| Integrator / site engineer | Edit maps, zones, rules, and parameters | Hours to days | Configuration and mapping tools |
| Safety officer / auditor | Review incidents, verify compliance | Days | Audit logs, replay tools |

**Key Points**

- Design interfaces per **role**, because a single screen for everyone usually fits no one.
- The core goals are **situation awareness**, **appropriate workload**, **error prevention**, and **fast, correct recovery**.
- Safety-critical functions such as emergency stop must not depend on software UIs. Hardwired, safety-rated paths remain the responsibility of standards-compliant designs (verify the applicable standards, e.g., ISO 13850 for emergency stop, ISO 3691-4 and ANSI/A3 R15.08 for mobile robots).

### Human-Factors Foundations

**Situation Awareness (SA).** Endsley's model defines three levels: Level 1 is *perception* of elements, Level 2 is *comprehension* of their meaning, and Level 3 is *projection* of near-future status. Operator interfaces should support all three.

| SA level | Question the operator asks | Interface support |
| --- | --- | --- |
| 1 Perception | What is happening? | Robot positions, states, battery, mission status, alarms |
| 2 Comprehension | Why, and does it matter? | Reason codes, causal context, prioritization, highlighting of exceptions |
| 3 Projection | What happens next? | ETAs, predicted congestion, battery-to-task feasibility, planned paths |

**Supervisory control and levels of automation.** In supervisory control, the operator sets goals and monitors while the robot executes autonomously. Sheridan and Verplank's ten-point scale of automation runs from fully manual to fully autonomous. Operators can be *in the loop* (approving each action), *on the loop* (monitoring and intervening by exception), or *out of the loop*. Fleets typically run **on the loop**, which is why management by exception matters.

**Ironies of automation.** Bainbridge observed that as automation improves, operators become passive monitors and are poor at sustained vigilance, yet they are still expected to handle the hardest edge cases. Design implications include:

- Keep operators engaged through meaningful tasks rather than staring at a quiet screen.
- Support rapid re-orientation when an operator takes over: context, history, and recent events.
- Guard against **automation bias** (over-trusting suggestions) and **complacency** by showing confidence and reasons.

**Quantitative laws useful in UI design**

Fitts's law predicts pointing time to a target of width $W$ at distance $D$ (Shannon formulation):

$$MT = a + b \log_2\!\left(\frac{D}{W} + 1\right)$$

where $a$ and $b$ are empirical constants for the device and user. Larger, closer targets are faster to hit, which matters for gloved touch use and for critical buttons.

The Hick–Hyman law predicts choice reaction time for $n$ equally likely options:

$$RT = a + b \log_2(n + 1)$$

Reaction time grows roughly logarithmically with the number of choices, so structured menus and a small number of prominent actions beat flat lists of dozens of commands.

**Usability and process standards (verify current editions).** ISO 9241-11 defines usability as effectiveness, efficiency, and satisfaction in a context of use. ISO 9241-210 describes a human-centered design lifecycle: understand the context, specify requirements, produce designs, and evaluate them, iterating. ISO 11064 addresses ergonomic design of control centers, and WCAG 2.2 gives accessibility guidance for web interfaces.

### Interface Ecosystem

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img">
<title>AMR Operator Interface Ecosystem (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">AMR Operator Interface Ecosystem (svg_diagram)</text>
<text x="20" y="52" font-family="sans-serif" font-size="12" font-weight="bold" fill="#333333">Operator roles</text>
<rect x="20" y="60" width="200" height="46" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="120" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Fleet Supervisor</text>
<rect x="240" y="60" width="200" height="46" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="340" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Floor Worker / Bystander</text>
<rect x="460" y="60" width="200" height="46" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="560" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Maintenance Technician</text>
<rect x="680" y="60" width="200" height="46" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="780" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Remote Assistance Operator</text>
<text x="20" y="142" font-family="sans-serif" font-size="12" font-weight="bold" fill="#333333">Interfaces</text>
<rect x="20" y="150" width="200" height="46" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="120" y="178" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Fleet Dashboard (web)</text>
<rect x="240" y="150" width="200" height="46" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="340" y="178" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Onboard HMI, Beacons, Audio</text>
<rect x="460" y="150" width="200" height="46" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="560" y="178" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Handheld / Tablet App</text>
<rect x="680" y="150" width="200" height="46" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="780" y="178" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Teleoperation Console</text>
<text x="20" y="232" font-family="sans-serif" font-size="12" font-weight="bold" fill="#333333">Fleet services</text>
<rect x="20" y="240" width="200" height="46" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="120" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Mission &amp; Traffic Mgmt</text>
<rect x="240" y="240" width="200" height="46" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="340" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Alarm &amp; Event Mgmt</text>
<rect x="460" y="240" width="200" height="46" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="560" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Telemetry &amp; Map Services</text>
<rect x="680" y="240" width="200" height="46" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="780" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Access Control &amp; Audit Log</text>
<text x="20" y="322" font-family="sans-serif" font-size="12" font-weight="bold" fill="#333333">Robots</text>
<rect x="20" y="330" width="860" height="46" rx="8" fill="#f3eafb" stroke="#7a4fa3" stroke-width="2" />
<text x="450" y="358" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">AMR Fleet (navigation, sensors, safety controller, hardwired E-stop)</text>
<line x1="120" y1="106" x2="120" y2="148" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="340" y1="106" x2="340" y2="148" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="560" y1="106" x2="560" y2="148" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="780" y1="106" x2="780" y2="148" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="120" y1="196" x2="120" y2="238" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="340" y1="196" x2="340" y2="238" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="560" y1="196" x2="560" y2="238" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="780" y1="196" x2="780" y2="238" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="120" y1="286" x2="120" y2="328" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="340" y1="286" x2="340" y2="328" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="560" y1="286" x2="560" y2="328" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<line x1="780" y1="286" x2="780" y2="328" stroke="#555555" stroke-width="2" marker-start="url(#aStart)" marker-end="url(#aEnd)" />
<text x="450" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Safety-rated stop paths operate independently of the software layers above.</text>
</svg>

### Design Principles for AMR Operator Interfaces

1. **Visibility of system status.** Always show what the robot is doing, what it intends to do next, and how fresh the data is.
2. **Management by exception.** Normal operation should be visually quiet. Draw the eye only to what needs attention.
3. **Overview first, zoom and filter, details on demand** (Shneiderman's information-seeking mantra). The hierarchy is usually fleet, then zone, then robot, then subsystem.
4. **Recognition over recall.** Show options, reasons, and next steps rather than requiring memorized codes.
5. **Error prevention over error correction.** Use constrained inputs, confirmations for irreversible or hazardous commands, previews of effects, and undo where feasible.
6. **Consistency.** The same state should have the same color, shape, wording, and location on the dashboard, handheld, robot beacon, and documentation.
7. **Redundant coding.** Never rely on color alone. Combine color with shape, icon, text, position, or motion, both for color-vision deficiency and for glare.
8. **Explain, don't just report.** "Stopped: person in aisle 4 for 20 s" beats "Error 0x2F."
9. **Graceful degradation.** Show stale or missing data explicitly, and never display a last-known value as if it were live.
10. **Human authority with bounded risk.** Operators can override autonomy, but the system still enforces safety limits.

### Fleet Dashboard Design

**Layout pattern**

| Region | Content | Design notes |
| --- | --- | --- |
| Header strip | Fleet health summary: robots by state, active alarm counts, throughput KPIs, connectivity | Compact, always visible, and trend-aware |
| Map (center) | Facility map with robots, paths, zones, obstacles, congestion | Layer toggles, pan/zoom, click-to-select, follow-robot mode |
| Attention queue (side) | Prioritized alarms and assist requests with reasons and suggested actions | Sorted by priority and age, with actions in place |
| Robot list / detail drawer | Searchable list, then per-robot state, battery, mission, sensors, recent events | Progressive disclosure, with diagnostics behind an "advanced" section |
| Mission panel | Queue, priorities, assignments, ETAs | Drag-to-reprioritize with confirmation for disruptive changes |

**Color strategy.** Use a muted, neutral palette for normal states and reserve saturated color for abnormal ones (a principle associated with high-performance HMI guidance such as ISA-101, which originates in process industries). If every robot is bright green, a red one is easy to see. If ten colors are always in play, none of them carry urgency.

**Map layers.** Common layers include:

- Static: occupancy map, zones (no-go, slow, one-way, charging), fixtures, doors.
- Dynamic: robot poses with heading arrows, planned paths, reserved corridors or intersections.
- Diagnostic (opt-in): localization uncertainty ellipses, laser scan overlays, costmaps, detected obstacles.
- Analytical: congestion heatmaps, dwell times, historical paths.

Show **pose uncertainty** when it matters. A robot whose localization covariance has grown deserves a visible cue such as a growing halo or dashed outline, because "where the robot thinks it is" and "where it is" may diverge.

**Time and staleness.** Every live element should indicate freshness. A robot marker that has not updated in a few seconds should visibly change (e.g., hollow marker with a "no data" label), rather than silently freezing in place.

**Scaling to many robots.** Cluster or aggregate markers at low zoom, offer filters (state, zone, mission type), and provide a "needs attention" filter. Operator-to-robot ratios that are workable depend heavily on the exception rate and task complexity [Inference: no universal ratio applies, so measure with realistic scenarios].

**Example**

A telemetry feed for a dashboard can be a WebSocket service that sends an initial snapshot and then per-robot deltas, stamping each with receive time so the UI can compute staleness. This sketch uses FastAPI. Library APIs and behavior may vary by version.

```python
import json
import time
from fastapi import FastAPI, WebSocket, WebSocketDisconnect

app = FastAPI()
clients: set[WebSocket] = set()
latest: dict[str, dict] = {}          # robot_id -> latest state


@app.websocket("/ws/fleet")
async def fleet_ws(ws: WebSocket):
    await ws.accept()
    clients.add(ws)
    try:
        await ws.send_text(json.dumps({
            "type": "snapshot",
            "robots": latest,
            "server_time": time.time(),
        }))
        while True:
            await ws.receive_text()   # keep the connection open; ignore client text here
    except WebSocketDisconnect:
        pass
    finally:
        clients.discard(ws)


async def publish(robot_id: str, state: dict) -> None:
    """Call from the fleet-adapter code whenever a robot reports."""
    state["rx_time"] = time.time()
    latest[robot_id] = state
    msg = json.dumps({
        "type": "delta",
        "robot_id": robot_id,
        "state": state,
        "server_time": time.time(),
    })
    dead = []
    for c in list(clients):
        try:
            await c.send_text(msg)
        except Exception:
            dead.append(c)
    for c in dead:
        clients.discard(c)
```

On the browser side, compute data age against the server clock rather than the local clock:

```javascript
const STALE_AFTER_MS = 3000;

// clockOffsetMs = server_time * 1000 - Date.now(), estimated from the latest message
function robotFreshness(robot, clockOffsetMs) {
  const nowServerMs = Date.now() + clockOffsetMs;
  const ageMs = nowServerMs - robot.rx_time * 1000;
  const stale = ageMs > STALE_AFTER_MS;
  return {
    ageMs,
    stale,
    label: stale ? `NO DATA ${Math.round(ageMs / 1000)} s` : "live",
  };
}
```

Fleets with many robots often coalesce updates (for example, a few messages per second per robot for the overview and higher rates only for the selected robot) to avoid overwhelming the browser and network [Inference: appropriate rates depend on fleet size and hardware].

### Onboard and Physical Interfaces

**Emergency stop.** Emergency stops must be **physical, hardwired or safety-rated**, clearly identifiable (conventionally a red mushroom-head button on a yellow background), latching, and reachable from where people actually stand. They must never be implemented only as an on-screen button. Verify requirements in ISO 13850 and in the standards that apply to your vehicle type.

**Status lights (beacons and light bars).** Robot-mounted lights give bystanders and supervisors an at-a-glance status. There is no single universal AMR light scheme, so define one per site or product and train people on it. Indicator color conventions in IEC 60073 (verify) associate red with danger or emergency, yellow with abnormal conditions, green with normal, and blue with a required action. The table below is an illustrative scheme.

| Robot state | Beacon (illustrative) | Audio (illustrative) | Dashboard label |
| --- | --- | --- | --- |
| Idle / available | Steady low-intensity green | None | Idle |
| Executing mission | Slow green pulse | None | Moving |
| Yielding / waiting | Slow amber pulse | None | Waiting |
| Turning / reversing | Amber directional indication | Soft repeating tone when reversing | Turning / Reversing |
| Needs assistance | Fast amber flash | Attention chime | Needs help |
| Protective stop | Steady red | None or single tone | Stopped |
| Fault / E-stop | Flashing red | Alarm tone | Fault |
| Charging | Slow blue pulse | None | Charging |
| Manual / teleoperated | Steady blue | None | Manual |

**Audio.** Industrial environments are noisy, so audio should supplement rather than replace visual cues. Use distinct, learnable sounds, avoid constant beeping that becomes background noise, and consider directional or volume-adaptive speakers [Inference: effectiveness depends on site acoustics, so test in situ].

**Onboard touchscreen or button panel.** Typical functions include acknowledging or clearing a stop, entering manual mode, confirming a load, sending the robot to a charger, and viewing status. Design for gloves and one-handed use, with large targets and few steps. Keep the function set small, and use physical buttons or badge readers for frequent or safety-relevant actions.

**Manual mode.** Modes that allow moving the robot by hand or joystick should use a deliberate entry action, a visible mode indicator, reduced speed, and a hold-to-run (enabling) control, subject to applicable standards.

### Communicating Robot Intent to Nearby People

People around an AMR act as **bystander operators**. They need to know what the robot will do so they can yield, pass, or stand clear.

- **Path projection:** light projected onto the floor showing the intended path or stopping zone.
- **Directional signaling:** turn-signal-style lights on the side of intended travel.
- **State signaling:** distinct patterns for yielding, stopping, and reversing.
- **Consistency:** the same signals across robot models and shifts.
- **Verification:** test with people who were not involved in the design, and measure whether they interpret signals correctly and act appropriately.

Intent signals help, but they do not replace protective sensing and safety-rated stopping behavior.

### Mission Management Interface

Typical operator actions include creating or cancelling missions, prioritizing them, assigning or reassigning robots, pausing, sending to charge, and modifying routes or zones.

Design guidelines:

- **Preview consequences.** Before applying, show which robots and missions are affected (e.g., "3 robots will be rerouted, ETAs +2 min").
- **Confirm proportionally.** Cheap, reversible actions need no dialog, while disruptive or hazardous ones do. Overusing confirmations trains people to click through.
- **Support undo or revert** where the physical world allows it.
- **Provide bulk actions** with guardrails for fleet-wide changes.
- **Record who did what, when, and why** in an audit log.
- **Show queued, in-flight, and completed states** so operators do not resend commands out of uncertainty.

### Alarm and Exception Management

Fleet operations produce a stream of events. An **alarm** is a notification that requires operator attention or action. Process-industry standards such as ISA-18.2 and EEMUA 191 provide mature alarm-management practice, which transfers well to fleets.

**Qualities of a good alarm** (per common alarm-management guidance): relevant, unique, timely, prioritized, understandable, diagnostic, advisory (tells what to do), and focusing (draws attention to the important).

**Design rules**

| Rule | Rationale |
| --- | --- |
| Every alarm has a defined operator response | Otherwise it is information, not an alarm |
| Prioritize (e.g., advisory, warning, critical) by consequence and time-to-respond | Lets operators triage during busy periods |
| De-duplicate repeated events per robot and code | Prevents one problem generating dozens of entries |
| Group by cause (e.g., a Wi-Fi outage) | Avoids flooding with symptoms |
| Suppress by state (e.g., docked, maintenance mode) | Avoids nuisance alarms |
| Allow shelving with a timeout and reason | Handles known problems without permanently hiding them |
| Track alarm KPIs (rate, standing alarms, top offenders) | Alarm systems degrade without monitoring |

**Alarm floods.** Too many alarms in a short time overwhelm operators. Commonly cited guidance for process operators suggests an average of roughly one alarm per 10 minutes as a manageable target and about ten alarms in ten minutes as a flood indicator [Unverified: confirm the exact figures against the current EEMUA 191 and ISA-18.2 editions, and adapt to fleet context].

**Example**

An alarm manager that de-duplicates, prioritizes, supports acknowledgment and shelving, and detects floods:

```python
from collections import deque
from dataclasses import dataclass
from enum import IntEnum


class Priority(IntEnum):
    ADVISORY = 1
    WARNING = 2
    CRITICAL = 3


@dataclass
class Alarm:
    key: str
    robot_id: str
    code: str
    priority: Priority
    message: str
    action: str
    first_t: float
    last_t: float
    count: int = 1
    acked: bool = False


class AlarmManager:
    def __init__(self, flood_limit: int = 10, flood_window_s: float = 600.0):
        self.flood_limit = flood_limit
        self.flood_window_s = flood_window_s
        self._alarms: dict[str, Alarm] = {}
        self._shelved_until: dict[str, float] = {}
        self._activations: deque[float] = deque()

    def raise_alarm(self, t, robot_id, code, priority, message, action) -> bool:
        """Returns True only if a new alarm becomes visible."""
        key = f"{robot_id}:{code}"
        if self._shelved_until.get(key, -1.0) > t:
            return False                                  # shelved: suppressed
        existing = self._alarms.get(key)
        if existing is not None:                          # de-duplicate
            existing.last_t = t
            existing.count += 1
            existing.priority = max(existing.priority, priority)
            return False
        self._alarms[key] = Alarm(key, robot_id, code, priority, message, action, t, t)
        self._activations.append(t)
        return True

    def acknowledge(self, key: str) -> None:
        if key in self._alarms:
            self._alarms[key].acked = True

    def clear(self, robot_id: str, code: str) -> None:
        self._alarms.pop(f"{robot_id}:{code}", None)

    def shelve(self, key: str, t: float, duration_s: float) -> None:
        self._shelved_until[key] = t + duration_s
        self._alarms.pop(key, None)

    def activation_rate(self, t: float) -> int:
        while self._activations and t - self._activations[0] > self.flood_window_s:
            self._activations.popleft()
        return len(self._activations)

    def in_flood(self, t: float) -> bool:
        return self.activation_rate(t) > self.flood_limit

    def active(self) -> list[Alarm]:
        # highest priority first, unacknowledged before acknowledged, oldest first
        return sorted(self._alarms.values(),
                      key=lambda a: (-int(a.priority), a.acked, a.first_t))


if __name__ == "__main__":
    mgr = AlarmManager(flood_limit=3, flood_window_s=600.0)
    events = [
        (0.0,  "amr-07", "LIDAR_STALE",  Priority.CRITICAL, "Front LiDAR data is stale",
         "Robot stopped. Check LiDAR cable, then restart driver."),
        (5.0,  "amr-03", "BATT_LOW",     Priority.WARNING,  "Battery below 20%",
         "Send to charger."),
        (6.0,  "amr-03", "BATT_LOW",     Priority.WARNING,  "Battery below 20%",
         "Send to charger."),
        (10.0, "amr-11", "PATH_BLOCKED", Priority.ADVISORY, "Path blocked by obstacle",
         "Wait, reroute, or request assistance."),
        (12.0, "amr-12", "PATH_BLOCKED", Priority.ADVISORY, "Path blocked by obstacle",
         "Wait, reroute, or request assistance."),
    ]
    for t, rid, code, pri, msg, act in events:
        new = mgr.raise_alarm(t, rid, code, pri, msg, act)
        print(f"t={t:4.1f} {rid}:{code} new={new}")

    mgr.acknowledge("amr-07:LIDAR_STALE")
    print("--- active ---")
    for a in mgr.active():
        print(f"{a.priority.name:<8} {a.key:<20} x{a.count} acked={a.acked} | {a.message}")
    print(f"activations in window={mgr.activation_rate(12.0)} flood={mgr.in_flood(12.0)}")

    mgr.shelve("amr-11:PATH_BLOCKED", 13.0, 1800.0)
    accepted = mgr.raise_alarm(20.0, "amr-11", "PATH_BLOCKED", Priority.ADVISORY,
                               "Path blocked by obstacle", "Wait, reroute, or request assistance.")
    print(f"raise after shelve accepted={accepted}")
```

**Output**

```text
t= 0.0 amr-07:LIDAR_STALE new=True
t= 5.0 amr-03:BATT_LOW new=True
t= 6.0 amr-03:BATT_LOW new=False
t=10.0 amr-11:PATH_BLOCKED new=True
t=12.0 amr-12:PATH_BLOCKED new=True
--- active ---
CRITICAL amr-07:LIDAR_STALE   x1 acked=True | Front LiDAR data is stale
WARNING  amr-03:BATT_LOW      x2 acked=False | Battery below 20%
ADVISORY amr-11:PATH_BLOCKED  x1 acked=False | Path blocked by obstacle
ADVISORY amr-12:PATH_BLOCKED  x1 acked=False | Path blocked by obstacle
activations in window=4 flood=True
raise after shelve accepted=False
```

Note that in this sort order an acknowledged critical alarm still ranks above unacknowledged lower-priority ones, because priority is the primary sort key.

### Explainability and Recovery Guidance

When a robot stops or asks for help, the interface should answer four questions: *what happened, why, what has the robot already tried, and what can the operator do now.*

**Example**

A structured status message that supports both display and analytics:

```json
{
  "robot_id": "amr-07",
  "state": "STOPPED",
  "reason_code": "PATH_BLOCKED_DYNAMIC",
  "summary": "Stopped: person detected in aisle 4 for more than 20 s",
  "severity": "WARNING",
  "since": "2025-01-01T08:14:05Z",
  "recovery_attempted": ["wait", "replan"],
  "suggested_actions": [
    {"id": "retry",   "label": "Retry route now"},
    {"id": "reroute", "label": "Reroute via aisle 6"},
    {"id": "assist",  "label": "Request remote assistance"}
  ],
  "requires_ack": false
}
```

Guidelines for messages:

- Lead with plain language, and keep the machine-readable `reason_code` available for diagnostics.
- Separate **causes the operator can affect** from those they cannot.
- Offer actions that match the situation, and avoid generic "OK" dialogs.
- Keep wording consistent across the dashboard, handheld, and documentation.

```mermaid
flowchart TD
    F["Robot detects exception"] --> R{"Autonomous recovery succeeds?"}
    R -->|"yes"| N["Log event and resume mission"]
    R -->|"no"| C["Classify: severity, cause, time criticality"]
    C --> Q["Add to attention queue with reason and suggested actions"]
    Q --> O["Operator reviews map, camera, and history"]
    O --> D{"Chosen action"}
    D -->|"retry or reroute"| A1["Send command with confirmation"]
    D -->|"remote assist"| A2["Enter supervised teleoperation with speed limit"]
    D -->|"physical intervention"| A3["Dispatch floor technician"]
    A1 --> V["Verify robot state change"]
    A2 --> V
    A3 --> V
    V -->|"resolved"| N
    V -->|"not resolved"| Q
```

### Teleoperation and Remote Assistance

Remote operators help AMRs through ambiguous situations such as blocked corridors, unusual obstacles, or localization loss. The interface design depends on how much control the human takes.

| Mode | Human provides | Robot provides | Latency sensitivity |
| --- | --- | --- | --- |
| Direct teleoperation | Continuous velocity commands | Actuation only, plus safety stop | Very high |
| Assisted teleoperation (shared autonomy) | Direction or velocity intent | Obstacle avoidance and speed limiting | High to moderate |
| Waypoint / goal-level assistance | Goals, waypoints, or path choices | Local planning and control | Low |
| Decision-level assistance | Choices among robot-proposed options (e.g., "wait / reroute / pass") | Everything else | Very low |

Prefer the higher-level modes. They tolerate network delay far better and reduce operator workload and skill requirements.

**Latency and safe speed.** Total loop latency $t_{lat}$ includes sensing, encoding, network transit, display, operator reaction, command transit, and actuation. If the operator can reliably perceive an obstacle at distance $d_{sense}$ and the robot decelerates at $a$, the stopping condition is

$$v\,t_{lat} + \frac{v^2}{2a} \le d_{sense}$$

Solving for the largest permissible speed gives

$$v_{max} = -a\,t_{lat} + \sqrt{a^2 t_{lat}^2 + 2\,a\,d_{sense}}$$

This simplified kinematic model ignores operator variability, jitter, and perception limits. It illustrates why an interface should limit teleoperation speed as measured latency grows. On-board protective sensing must remain the primary collision protection.

**Example**

```python
import math


def max_teleop_speed(a: float, d_sense: float, t_lat: float) -> float:
    """Largest speed v with v*t_lat + v**2 / (2*a) <= d_sense."""
    return -a * t_lat + math.sqrt((a * t_lat) ** 2 + 2.0 * a * d_sense)


for t in (0.0, 0.2, 0.6, 1.0, 2.0):
    print(f"latency={t:.1f} s  v_max={max_teleop_speed(0.5, 2.0, t):.2f} m/s")
```

**Output**

```text
latency=0.0 s  v_max=1.41 m/s
latency=0.2 s  v_max=1.32 m/s
latency=0.6 s  v_max=1.15 m/s
latency=1.0 s  v_max=1.00 m/s
latency=2.0 s  v_max=0.73 m/s
```

**Teleoperation interface guidelines**

- Display **measured latency and link quality** prominently, and automatically reduce the speed limit or hand control back as they degrade.
- Use a **command watchdog** on the robot so it stops if commands stop arriving (choose the timeout per platform and risk assessment).
- Provide **multi-view awareness**: forward camera, surround or bird's-eye view, and a map with the robot pose. Overlay the robot footprint and predicted stopping distance.
- Consider **predictive displays** that show where the robot will be after the latency interval.
- Support **fast context handover**: recent events, the reason for the request, and the robot's plan.
- Enforce **exclusive control** (one operator per robot at a time) with explicit take and release.
- Log sessions for review and training.

### Handheld and Mobile Interfaces

Technicians and floor staff often use tablets or phones near the robots.

- **Touch targets:** WCAG 2.2 sets a 24 by 24 CSS pixel minimum for target size at level AA, and 44 by 44 at level AAA. Platform guidance is commonly 44 pt (Apple) and 48 dp (Material). Gloved use usually calls for larger targets [Inference: test with the gloves in use].
- **Readability:** high contrast (WCAG suggests at least 4.5:1 for normal text), large type, and glare-resistant themes for bright docks.
- **Connectivity:** handle Wi-Fi roaming and drops with clear offline states and queued, clearly marked commands.
- **Proximity workflows:** scanning a QR code or NFC tag on the robot to select it avoids misidentification errors.
- **Service mode safeguards:** hazardous diagnostics (e.g., moving actuators) should require authentication, physical proximity checks, and visible mode indication.

### Roles, Access Control, and Security

- **Role-based access control (RBAC):** limit dangerous commands (e.g., changing safety zones, parameter edits, firmware updates) to authorized roles.
- **Strong authentication** (e.g., badge or single sign-on) instead of shared accounts.
- **Two-person or approval rules** for high-impact changes.
- **Audit trail:** who, what, when, and from where, with tamper-resistant storage.
- **Secure transport:** encrypted channels and authenticated devices. IEC 62443 provides industrial cybersecurity guidance (verify applicability).
- **Fail-safe defaults:** a UI that loses its backend should not silently keep showing "all clear."

### Interoperability and Tooling

- **VDA 5050:** an open interface specification for communication between fleet control and AGVs/AMRs (orders, state, instant actions, visualization, factsheet). Multi-vendor fleets can show a unified status by consuming standardized state messages (verify the version your vendors support).
- **ROS 2 tools:** RViz2 for developer-level visualization, `rosbridge_suite` for exposing ROS topics to web clients over WebSocket, and Foxglove for browser or desktop visualization and log replay. Open-RMF (with its web dashboard components) targets multi-fleet coordination. Features and APIs vary by distribution and release.
- **Design-system practice:** maintain a shared component library and design tokens so status colors, icons, and wording stay consistent across web, handheld, and embedded UIs.

### Accessibility and Ergonomics

- Do not encode meaning in **color alone**. Add icons, text, or patterns.
- Support **color-vision deficiency** with distinguishable palettes and luminance differences.
- Allow **font scaling** and provide **dark and light themes** for control rooms and bright docks.
- Keep **alert sounds** distinguishable, and provide visual equivalents for hearing-impaired users and noisy areas.
- In control rooms, follow **ergonomic guidance** for screen placement, lighting, and break scheduling (see ISO 11064).
- Design for **shift handover**: unresolved alarms, shelved items, and open assist requests should be visible to the incoming operator.

### Evaluating Operator Interfaces

**Methods**

- **Contextual inquiry and task analysis** to discover real workflows before design.
- **Simulated fleets** and scripted fault scenarios (including "wizard of Oz" setups) to test decisions without risk.
- **Replay-based evaluation** using recorded events.
- **Usability testing** with representative users, including gloved or noisy conditions.
- **Situation awareness probes** (e.g., freeze-and-query techniques such as SAGAT).
- **Standard questionnaires:** the System Usability Scale (SUS) and NASA-TLX for workload.

**Operational metrics**

| Metric | Meaning |
| --- | --- |
| Time to detect | Fault onset to operator awareness |
| Time to diagnose and time to resolve | Awareness to correct action and to recovery |
| Wrong-action rate | Commands that made things worse or were reversed |
| Missed-alarm rate | Alarms not acknowledged within the target time |
| Alarm rate and standing alarms | Alarm system health |
| Interventions per robot-hour | Autonomy quality as seen by operators |

**SUS scoring.** Ten items rated 1 to 5. Odd items contribute (response minus 1), even items contribute (5 minus response), and the sum is multiplied by 2.5, giving 0 to 100. A score near 68 is commonly cited as an average across studies.

**Example**

```python
def sus_score(responses):
    """responses: ten integers in 1..5, item 1 first."""
    if len(responses) != 10 or any(r not in (1, 2, 3, 4, 5) for r in responses):
        raise ValueError("SUS needs ten responses in 1..5")
    adjusted = [(r - 1) if i % 2 == 0 else (5 - r) for i, r in enumerate(responses)]
    return 2.5 * sum(adjusted)


def raw_tlx(subscales):
    """Unweighted NASA-TLX: mean of six subscale ratings (0..100)."""
    return sum(subscales) / len(subscales)


print(f"SUS = {sus_score([4, 2, 4, 1, 5, 2, 4, 2, 5, 1]):.1f}")
print(f"Raw TLX = {raw_tlx([40, 20, 50, 35, 30, 25]):.1f}")
```

**Output**

```text
SUS = 85.0
Raw TLX = 33.3
```

Questionnaires complement, but do not replace, observed task performance on realistic fault scenarios.

### Common Pitfalls

- **One interface for all roles,** which overloads supervisors with technician detail or starves technicians of it.
- **Alarm floods and nuisance alarms,** which train operators to ignore or mass-acknowledge.
- **Color-only status coding,** which fails for color-vision deficiency and in glare.
- **Hidden staleness,** where a frozen last-known position looks live.
- **Software-only emergency stop,** which is unacceptable as the sole means of stopping.
- **Inconsistent signals across robot models,** which produce dangerous misinterpretation by bystanders.
- **Excessive confirmation dialogs,** which cause click-through habits.
- **Teleoperation without latency awareness or speed limiting.**
- **Unexplained stops,** where operators must guess the cause.
- **Testing only in the lab,** which misses gloves, noise, lighting, connectivity gaps, and shift-change conditions.
- **Ignoring automation bias,** where operators accept robot suggestions without checking evidence.

**Key Points**

- Design for distinct **roles**, each with its own information needs, authority, and time pressure.
- Support all three levels of **situation awareness**: perceive, comprehend, and project.
- Adopt **management by exception**. Keep normal states visually quiet and use saturated color and sound sparingly.
- Provide **structured alarm management**: prioritization, de-duplication, shelving, flood detection, and defined responses.
- Make robot behavior **explainable**, with reason codes, plain-language summaries, and suggested actions.
- Prefer **higher-level teleoperation modes**, display latency, and scale permitted speed with it.
- Keep **emergency stop and safety functions hardwired or safety-rated** and independent of the software UI.
- Use **redundant coding** (color plus shape plus text) and consistent signals across dashboard, handheld, and robot.
- Enforce **RBAC, authentication, and audit logs** for commands that change robot behavior or safety configuration.
- Evaluate with **realistic fault scenarios**, operational metrics, and standard instruments such as SUS and NASA-TLX.

**Conclusion**

Operator interfaces are the point where autonomy meets human judgment. A well-designed system tells each person what they need to know, when they need it, in a form they can act on, and it prevents mistakes. It stays quiet during normal operation, explains itself during exceptions, and degrades safely when data or connectivity fails. Standards, thresholds, and best-practice figures cited here vary by jurisdiction, edition, and application, so verify them against current documents and validate designs with real operators in realistic conditions.

**Related Topics**

- Situation awareness measurement and mental-model elicitation
- Shared autonomy and human-in-the-loop planning
- Explainable robotics and natural-language status reporting
- Augmented reality interfaces for robot intent and maintenance
- Voice and gesture interaction with mobile robots
- Alarm rationalization and ISA-18.2 lifecycle
- Functional safety for mobile robots (ISO 13849, ISO 3691-4, ANSI/A3 R15.08)
- Fleet management and traffic coordination (VDA 5050, Open-RMF)
- Remote operation networking (5G/Wi-Fi roaming, video streaming, latency compensation)
- Human-robot proxemics and pedestrian interaction