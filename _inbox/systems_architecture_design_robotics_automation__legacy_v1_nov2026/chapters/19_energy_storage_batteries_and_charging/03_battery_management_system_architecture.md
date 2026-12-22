## Battery Management System Architecture


### Introduction

A **Battery Management System (BMS)** is the embedded electronic and software subsystem that monitors, protects, estimates, and communicates the condition of a rechargeable battery pack. In robotics and automation (autonomous mobile robots, AGVs, manipulators, legged robots, UAVs), the BMS is a safety-critical interface between the energy source and the rest of the robot. It determines how much power the robot may draw or accept, when the power path must be opened, and what remaining runtime the planner can rely on.

The **architecture** of a BMS is the partitioning of measurement, computation, protection, balancing, and communication into hardware and software elements, and the topology that connects them across cells, modules, and the pack.

> Note: Thresholds, timings, and component examples below are illustrative engineering values. Actual behavior varies with cell chemistry, silicon vendor, firmware implementation, and application. Always consult cell and IC datasheets and applicable standards.

### Core Functions

| Function | Description |
| --- | --- |
| Measurement | Cell voltages, pack voltage, pack current, cell and ambient temperatures, insulation resistance |
| Protection | Over/under-voltage, over-current, short-circuit, over/under-temperature, contactor control |
| State estimation | State of Charge (SOC), State of Health (SOH), State of Power (SOP), remaining energy and runtime |
| Cell balancing | Equalizing cell charge to maximize usable capacity and lifespan |
| Thermal management | Commanding fans, pumps, heaters, or derating based on temperature |
| Charge control | Charge profile enforcement (CC-CV), charger handshake, termination |
| Communication | CAN, SMBus, UART, Modbus, or a ROS 2 bridge to the robot controller |
| Diagnostics and logging | Fault codes, event logs, cycle counts, black-box data for service |

### BMS Capability Tiers

| Tier | Typical Content | Typical Robotics Use |
| --- | --- | --- |
| Protection-only (PCM/PCB) | Protector IC plus MOSFETs: OV, UV, OC, short-circuit, OT | Small hobby or educational robots |
| Protector plus fuel gauge ("smart battery") | Adds Coulomb counting or impedance-tracking gauge, SMBus interface | Service robots, handheld tools, small AMRs |
| Full BMS | Multi-cell AFE, MCU, balancing, contactor drive, CAN, logging | AMRs, AGVs, industrial manipulators |
| Functional-safety BMS | Redundant sensing, independent safety monitor, certified diagnostics | Safety-rated mobile machinery, automotive-derived platforms |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>BMS Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="500" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">BMS Reference Architecture (svg_diagram)</text>
<text x="115" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">Cell Stack</text>
<text x="315" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">Analog Front Ends</text>
<text x="550" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">Pack Controller</text>
<text x="795" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">External Interfaces</text>
<rect x="30" y="70" width="170" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="115" y="100" text-anchor="middle" fill="#111111">Cell Module 1</text>
<text x="115" y="120" text-anchor="middle" font-size="11" fill="#444444">series cells S1..Sn</text>
<rect x="30" y="160" width="170" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="115" y="190" text-anchor="middle" fill="#111111">Cell Module 2</text>
<text x="115" y="210" text-anchor="middle" font-size="11" fill="#444444">series cells S1..Sn</text>
<text x="115" y="256" text-anchor="middle" font-size="18" fill="#444444">...</text>
<rect x="30" y="270" width="170" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="115" y="300" text-anchor="middle" fill="#111111">Cell Module M</text>
<text x="115" y="320" text-anchor="middle" font-size="11" fill="#444444">series cells S1..Sn</text>
<rect x="240" y="70" width="150" height="70" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="315" y="100" text-anchor="middle" fill="#111111">AFE 1</text>
<text x="315" y="120" text-anchor="middle" font-size="11" fill="#444444">Cell V, NTC, balance FETs</text>
<rect x="240" y="160" width="150" height="70" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="315" y="190" text-anchor="middle" fill="#111111">AFE 2</text>
<text x="315" y="210" text-anchor="middle" font-size="11" fill="#444444">Cell V, NTC, balance FETs</text>
<rect x="240" y="270" width="150" height="70" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="315" y="300" text-anchor="middle" fill="#111111">AFE M</text>
<text x="315" y="320" text-anchor="middle" font-size="11" fill="#444444">Cell V, NTC, balance FETs</text>
<line x1="200" y1="105" x2="240" y2="105" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="195" x2="240" y2="195" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="305" x2="240" y2="305" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="315" y1="140" x2="315" y2="160" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="315" y1="230" x2="315" y2="270" stroke="#33507a" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr)" />
<rect x="450" y="70" width="200" height="270" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="550" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Pack Controller (MCU)</text>
<text x="550" y="135" text-anchor="middle" font-size="11" fill="#333333">State machine</text>
<text x="550" y="165" text-anchor="middle" font-size="11" fill="#333333">SOC / SOH / SOP estimation</text>
<text x="550" y="195" text-anchor="middle" font-size="11" fill="#333333">Protection and safety logic</text>
<text x="550" y="225" text-anchor="middle" font-size="11" fill="#333333">Balancing scheduler</text>
<text x="550" y="255" text-anchor="middle" font-size="11" fill="#333333">Diagnostics and event logging</text>
<text x="550" y="285" text-anchor="middle" font-size="11" fill="#333333">Watchdog / safety monitor</text>
<line x1="390" y1="105" x2="450" y2="105" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<text x="420" y="96" text-anchor="middle" font-size="10" fill="#444444">isoSPI/UART</text>
<rect x="240" y="370" width="150" height="50" rx="6" fill="#f3eefb" stroke="#5b3a8a" stroke-width="1.5" />
<text x="315" y="392" text-anchor="middle" fill="#111111">Current Sensor</text>
<text x="315" y="410" text-anchor="middle" font-size="11" fill="#444444">shunt or Hall</text>
<path d="M390,395 L420,395 L420,300 L450,300" fill="none" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="450" y="380" width="200" height="70" rx="6" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="550" y="410" text-anchor="middle" fill="#111111">HV Contactors</text>
<text x="550" y="430" text-anchor="middle" font-size="11" fill="#444444">Precharge, fuse, HVIL</text>
<line x1="550" y1="340" x2="550" y2="380" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="720" y="70" width="150" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="795" y="100" text-anchor="middle" fill="#111111">Robot Controller</text>
<text x="795" y="120" text-anchor="middle" font-size="11" fill="#444444">CAN / ROS 2 bridge</text>
<rect x="720" y="160" width="150" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="795" y="190" text-anchor="middle" fill="#111111">Charger / Dock</text>
<text x="795" y="210" text-anchor="middle" font-size="11" fill="#444444">CAN or PWM handshake</text>
<rect x="720" y="250" width="150" height="70" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="795" y="280" text-anchor="middle" fill="#111111">Thermal Mgmt</text>
<text x="795" y="300" text-anchor="middle" font-size="11" fill="#444444">fans, pumps, heaters</text>
<line x1="650" y1="105" x2="720" y2="105" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="650" y1="195" x2="720" y2="195" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="650" y1="285" x2="720" y2="285" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="720" y="380" width="150" height="70" rx="6" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="795" y="410" text-anchor="middle" fill="#111111">Load / Charge Bus</text>
<text x="795" y="430" text-anchor="middle" font-size="11" fill="#444444">pack + and pack -</text>
<line x1="650" y1="415" x2="720" y2="415" stroke="#8a1c1c" stroke-width="4" />
<line x1="30" y1="478" x2="70" y2="478" stroke="#33507a" stroke-width="1.5" marker-end="url(#arr)" />
<text x="80" y="482" font-size="11" fill="#333333">signal / data</text>
<line x1="190" y1="478" x2="230" y2="478" stroke="#8a1c1c" stroke-width="4" />
<text x="240" y="482" font-size="11" fill="#333333">power path</text>
</svg>

### Topologies

**Centralized.** One board connects to every cell through a wiring harness. It is the lowest cost and simplest option, and it suits packs up to roughly a dozen or two series cells. Its drawbacks are harness complexity, limited scalability, and a single point of failure.

**Modular (master/slave).** Slave boards on each module measure a group of cells and report to a master controller over a daisy-chain or bus. Sense wires are short, and the design scales by adding modules. It needs an isolated inter-module link and costs more.

**Distributed (smart-cell or cell-group).** Each cell or small group has its own measurement and balancing electronics. It gives the best per-cell visibility and the simplest wiring, at the highest cost and with more firmware and communication complexity.

**Hierarchical.** Large systems layer cell, module, string/rack, and system controllers. It is used for high-voltage or high-energy packs and is uncommon in small robots.

| Topology | Wiring | Scalability | Cost | Fault Isolation | Typical Robotics Fit |
| --- | --- | --- | --- | --- | --- |
| Centralized | Long harness | Low | Low | Poor | Small to mid packs (up to about 100 V) |
| Modular | Short sense leads plus bus | High | Medium | Good | Large AMRs, AGV fleets |
| Distributed | Minimal | Very high | High | Very good | Specialized or high-reliability systems |
| Hierarchical | Layered buses | Very high | High | Very good | Stationary or heavy-duty systems |

Wireless BMS variants replace the wired daisy-chain with a radio link. Their maturity and suitability for safety-rated robots vary by vendor [Unverified].

### Hardware Subsystems

**Analog Front End (AFE).** A dedicated IC (representative families include TI BQ769xx, Analog Devices LTC681x/ADBMS68xx, and NXP MC3377x) multiplexes cell voltages into a high-resolution ADC. It often includes internal balancing FETs, thermistor inputs, hardware comparators for OV/UV, and a daisy-chain interface. Typical cell-voltage accuracy targets are ±2 mV to ±5 mV. Tight accuracy matters most for chemistries with flat open-circuit voltage (OCV) curves such as LFP, where only a few millivolts separate adjacent SOC values on the plateau.

**Pack controller.** The MCU runs estimation, state logic, and communication. Safety-oriented designs use lockstep-core MCUs or a second, independent supervisor MCU.

**Current sensing.** A shunt resistor with an amplifier or Coulomb-counter IC gives high accuracy and low drift, but dissipates $P = I^2 R_s$. For example, 100 A through a 0.5 mΩ shunt produces 50 mV and 5 W. Hall-effect or fluxgate sensors provide inherent isolation and lower dissipation, with greater offset drift.

**Temperature sensing.** NTC thermistors, placed on cells, busbars, connectors, the contactor, and the power electronics. Placement strategy matters because cell core temperature differs from surface temperature.

**Isolation.** The high-voltage domain is separated from the low-voltage domain using isolated communication (isoSPI, isolated UART/CAN) and isolated power. Creepage and clearance are dimensioned per the applicable standard.

**Power path.** It consists of:

- Main contactors (positive and negative) or protection MOSFETs for low-voltage packs
- A precharge resistor and relay
- A fuse or pyro-fuse
- A High-Voltage Interlock Loop (HVIL)
- An isolation monitor (insulation-resistance measurement between pack and chassis)

**Power and wake-up.** The BMS has a low-power sleep mode and wake sources (key switch, charger detect, CAN wake, timer). Sleep current budget directly affects shelf life of a robot stored on a dock or in a warehouse.

### Software Architecture

A layered structure keeps safety logic independent of convenience features.

| Layer | Responsibility |
| --- | --- |
| Hardware abstraction / drivers | AFE, ADC, GPIO, CAN, non-volatile memory |
| Measurement services | Scheduling, filtering, plausibility checks, calibration |
| Estimation | SOC, SOH, SOP, remaining energy |
| Protection and safety | Limit checking, debounce, fault latching, safe-state control |
| Control | Balancing, thermal control, charge profile, contactor sequencing |
| State management | Top-level state machine, mode arbitration |
| Communication | CAN dictionary, diagnostics (UDS/CANopen), ROS 2 bridge |
| Logging and diagnostics | Event log, counters, min/max statistics |

Illustrative task periods (actual values depend on hardware and cell dynamics):

| Task | Typical Period |
| --- | --- |
| Current measurement | 1–10 ms |
| Cell voltage scan | 10–100 ms |
| Protection evaluation | 10 ms |
| Temperature scan | 100 ms–1 s |
| SOC estimator | 100 ms–1 s |
| Balancing decision | 1–10 s |
| CAN status broadcast | 10–100 ms |

### Operating State Machine

The top-level state machine sequences the power path and ensures the safe state (contactors open) is reachable from every state.

```mermaid
stateDiagram-v2
    [*] --> Sleep
    Sleep --> Standby: Wake event (CAN, charger, key)
    Standby --> SelfTest: Enable request
    SelfTest --> Precharge: Self-test pass
    SelfTest --> Fault: Self-test fail
    Precharge --> Discharge: Bus voltage reaches threshold
    Precharge --> Fault: Precharge timeout
    Standby --> Charge: Charger detected and permitted
    Discharge --> Standby: Disable request
    Charge --> Standby: Charge complete or terminated
    Discharge --> Fault: Protection trip
    Charge --> Fault: Protection trip
    Fault --> Standby: Fault cleared and reset accepted
    Fault --> Shutdown: Critical fault
    Standby --> Sleep: Idle timeout
    Shutdown --> [*]
```

### State Estimation

#### State of Charge (SOC)

**SOC** is the ratio of remaining extractable charge to rated capacity $C_n$.

**Coulomb counting** integrates current:

$$SOC(t) = SOC(t_0) - \frac{1}{C_n}\int_{t_0}^{t} \eta\, i(\tau)\, d\tau$$

where $i$ is positive during discharge and $\eta$ is the charge efficiency. It is simple and responsive, but sensor offset and initial-SOC error accumulate without bound.

**OCV lookup** maps rested terminal voltage to SOC through the chemistry's $OCV(SOC)$ curve. It is accurate after relaxation but unusable under load, and ineffective on flat curves.

**Model-based filtering** fuses both. A first-order Thevenin equivalent circuit model (ECM) represents the cell:

$$V_t = OCV(SOC) - i R_0 - V_1, \qquad \dot{V}_1 = -\frac{V_1}{R_1 C_1} + \frac{i}{C_1}$$

An Extended Kalman Filter (EKF) uses state $x = [SOC,\ V_1]^T$ with the following steps:

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1}, u_k), \qquad P_{k|k-1} = F P_{k-1} F^T + Q$$



$$K_k = P_{k|k-1} H^T (H P_{k|k-1} H^T + R)^{-1}$$



$$\hat{x}_k = \hat{x}_{k|k-1} + K_k\,(z_k - h(\hat{x}_{k|k-1})), \qquad P_k = (I - K_k H) P_{k|k-1}$$

where $H = \left[\frac{\partial OCV}{\partial SOC},\ -1\right]$.

**Example**

```python
import numpy as np

SOC_TBL = np.linspace(0.0, 1.0, 11)
OCV_TBL = np.array([3.00, 3.42, 3.55, 3.62, 3.68, 3.74,
                    3.82, 3.90, 4.00, 4.10, 4.20])  # illustrative values, not from a specific cell

def ocv(soc):
    return float(np.interp(soc, SOC_TBL, OCV_TBL))

def docv_dsoc(soc, eps=1e-3):
    lo, hi = max(soc - eps, 0.0), min(soc + eps, 1.0)
    return (ocv(hi) - ocv(lo)) / (hi - lo)

class EkfSoc:
    """1-RC Thevenin ECM EKF. Current sign: positive = discharge."""
    def __init__(self, cap_ah, r0, r1, c1, dt, soc0=0.8, eta=1.0):
        self.cap_as = cap_ah * 3600.0
        self.r0, self.r1, self.c1, self.dt, self.eta = r0, r1, c1, dt, eta
        self.a = np.exp(-dt / (r1 * c1))
        self.x = np.array([soc0, 0.0])
        self.P = np.diag([0.05**2, 0.01**2])
        self.Q = np.diag([1e-8, 1e-6])
        self.R = np.array([[(5e-3) ** 2]])

    def step(self, i_a, v_meas):
        soc, v1 = self.x
        # Predict
        soc_p = soc - self.eta * i_a * self.dt / self.cap_as
        v1_p = self.a * v1 + self.r1 * (1.0 - self.a) * i_a
        x_p = np.array([min(max(soc_p, 0.0), 1.0), v1_p])
        F = np.array([[1.0, 0.0], [0.0, self.a]])
        P_p = F @ self.P @ F.T + self.Q
        # Update
        H = np.array([[docv_dsoc(x_p[0]), -1.0]])
        v_pred = ocv(x_p[0]) - x_p[1] - self.r0 * i_a
        S = H @ P_p @ H.T + self.R
        K = P_p @ H.T @ np.linalg.inv(S)
        self.x = x_p + (K * (v_meas - v_pred)).ravel()
        self.P = (np.eye(2) - K @ H) @ P_p
        return float(self.x[0])

ekf = EkfSoc(cap_ah=5.0, r0=0.020, r1=0.015, c1=2000.0, dt=0.1)
soc = ekf.step(i_a=10.0, v_meas=3.92)
```

ECM parameters ($R_0$, $R_1$, $C_1$) vary with SOC, temperature, current, and age. Production estimators use lookup tables or online parameter adaptation.

#### State of Health (SOH)

Common definitions, which vary by manufacturer and application:

$$SOH_C = \frac{C_{now}}{C_{nom}}, \qquad SOH_R = \frac{R_{EOL} - R_{now}}{R_{EOL} - R_{new}}$$

End-of-life (EOL) is frequently declared at 80 % of nominal capacity or a doubling of internal resistance, but these criteria are application-specific.

#### State of Power (SOP)

SOP is the maximum power the pack can source or sink over a prediction horizon without violating limits. A simple voltage-limited estimate with equivalent resistance $R_{eq}$:

$$I_{max,dis} = \frac{OCV - V_{min}}{R_{eq}}, \qquad I_{max,chg} = \frac{V_{max} - OCV}{R_{eq}}$$



$$P_{max,dis} = V_{min}\, I_{max,dis}$$

The final limit is the minimum of the voltage-limited value, the cell current rating, and a temperature- and SOC-dependent derate. The robot controller uses it to cap acceleration, regenerative braking, and manipulator torque.

### Protection and Functional Safety

#### Typical Cell Limits

| Chemistry | Max Cell Voltage | Nominal | Min Cell Voltage | Notes |
| --- | --- | --- | --- | --- |
| NMC / NCA | 4.20 V (some variants 4.35 V) | about 3.6–3.7 V | about 2.5–3.0 V | Higher energy density |
| LFP | 3.65 V | about 3.2 V | about 2.0–2.5 V | Flat OCV curve |
| LTO | about 2.8 V | about 2.3–2.4 V | about 1.5–1.8 V | Fast charge, long life |

These are typical datasheet ranges. The cell manufacturer's datasheet is authoritative.

Li-ion cells are commonly restricted to roughly 0–45 °C for charging and about −20–60 °C for discharging. Charging below freezing risks lithium plating.

#### Protection Matrix

| Fault | Detection | Typical Response |
| --- | --- | --- |
| Cell over-voltage | AFE comparator plus MCU check | Stop charge, open charge path |
| Cell under-voltage | AFE comparator plus MCU check | Derate, then open discharge path |
| Over-current (discharge/charge) | Current sensor, time-current curve | Derate, then open contactors |
| Short circuit | Hardware comparator or fuse | Immediate hardware trip |
| Over/under-temperature | NTC readings | Derate, thermal action, then open |
| Sensor plausibility failure | Sum of cells vs. independent pack-voltage measurement | Fault, safe state |
| Open sense wire | AFE open-wire diagnostic | Fault |
| Contactor weld | Auxiliary contact or voltage check | Fault, prevent re-close |
| Insulation fault | Isolation monitor | Fault, safe state |
| Communication loss | Timeout or watchdog | Safe state or limp mode |

#### Fault Escalation

```mermaid
flowchart TD
    A[Measurement sample] --> B{Plausible?}
    B -- No --> F[Sensor fault]
    B -- Yes --> C{Beyond warning limit?}
    C -- No --> N[Normal operation]
    C -- Yes --> D{Beyond trip limit for debounce time?}
    D -- No --> W[Warning and derate request]
    D -- Yes --> E{Severity}
    E -- Recoverable --> L[Latch fault and open contactors]
    E -- Critical --> S[Shutdown and log event]
    F --> L
    L --> R{Reset conditions met?}
    R -- Yes --> N
    R -- No --> L
```

#### Debounce and Hysteresis

Debouncing prevents noise-induced nuisance trips, and hysteresis prevents fault chatter near a limit.

**Example**

```c
#include <stdbool.h>
#include <stdint.h>

typedef enum { LIMIT_HIGH, LIMIT_LOW } LimitType;

typedef struct {
    LimitType type;
    float     trip;         /* threshold that starts the trip timer   */
    float     clear;        /* threshold that starts the clear timer  */
    uint16_t  trip_ticks;   /* consecutive samples beyond trip        */
    uint16_t  clear_ticks;  /* consecutive samples inside clear band  */
    uint16_t  counter;
    bool      active;
} ProtectionChannel;

static inline bool beyond_trip(const ProtectionChannel *c, float v) {
    return (c->type == LIMIT_HIGH) ? (v >= c->trip) : (v <= c->trip);
}
static inline bool inside_clear(const ProtectionChannel *c, float v) {
    return (c->type == LIMIT_HIGH) ? (v <= c->clear) : (v >= c->clear);
}

void protection_update(ProtectionChannel *c, float v) {
    if (!c->active) {
        if (beyond_trip(c, v)) {
            if (++c->counter >= c->trip_ticks) { c->active = true; c->counter = 0; }
        } else {
            c->counter = 0;
        }
    } else {
        if (inside_clear(c, v)) {
            if (++c->counter >= c->clear_ticks) { c->active = false; c->counter = 0; }
        } else {
            c->counter = 0;
        }
    }
}

/* Cell over-voltage: trip at 4.25 V for 50 ms, clear below 4.15 V for 1 s (10 ms tick) */
ProtectionChannel cell_ov = { LIMIT_HIGH, 4.25f, 4.15f, 5, 100, 0, false };
```

#### Functional Safety Mechanisms

- **Independent hardware protection:** AFE comparators or a secondary protector IC can trip the power path without firmware involvement.
- **Redundant measurement:** Compare the sum of cell voltages against an independently measured pack voltage. Cross-check current against a second sensor where required.
- **Diagnostics:** ADC self-test, open-wire detection, thermistor range checks, memory CRC, and clock monitoring.
- **Watchdog:** An external window watchdog forces the safe state if the firmware stalls.
- **Safe state:** Contactors open (de-energize-to-open), balancing off, fault latched.
- **Latching:** Critical faults require an explicit reset condition rather than a timeout.

Relevant standards include IEC 62133-2 (portable cells), IEC 62619 (industrial lithium cells and batteries), UL 1973, UN 38.3 (transport), ISO 26262 and IEC 61508 (functional safety), and ISO 13849-1 and ISO 3691-4 (machinery and driverless industrial trucks). Scope and edition applicability depend on product category and jurisdiction.

### Cell Balancing

Series cells drift apart in SOC because of capacity, self-discharge, and temperature differences. The weakest cell limits usable pack capacity, so balancing redistributes or dissipates charge to equalize cells.

**Passive balancing** bleeds the higher cells through a resistor $R_b$:

$$I_b = \frac{V_{cell}}{R_b}, \qquad P_b = \frac{V_{cell}^2}{R_b}, \qquad t_{bal} = \frac{\Delta Q}{I_b}$$

**Active balancing** moves charge from high cells to low cells using capacitor-shuttle, inductor, or transformer-based converters. It can improve usable capacity and reduce heat, but adds cost, complexity, and efficiency losses. Gains in real packs depend on the application [Inference].

**Example**

A 2 Ah cell is 3 % SOC above its neighbors at 4.10 V with a 33 Ω bleed resistor:

- $I_b = 4.10 / 33 \approx 124$ mA
- $P_b = 4.10^2 / 33 \approx 0.51$ W
- $\Delta Q = 0.03 \times 2\ \text{Ah} = 60$ mAh
- $t_{bal} = 60 / 124 \approx 0.48$ h, about 29 minutes

Because passive balancing converts energy to heat, firmware limits the number of simultaneous balance channels and the per-channel duty cycle based on temperature.

| Aspect | Passive | Active |
| --- | --- | --- |
| Mechanism | Resistive dissipation | Charge transfer |
| Typical current | Tens to a few hundred mA | Hundreds of mA to several A |
| Cost and complexity | Low | High |
| Efficiency | Wastes energy as heat | Recovers most energy, with converter losses |
| Best fit | Small to mid packs, tight cell matching | Large packs, mismatched or aged cells |

Balancing is typically performed when charging near the top of the voltage range (top balancing). It can also run at rest if the voltage reading is reliable, which is less accurate on flat-OCV chemistries.

### Contactor Control and Precharge

Closing a contactor into a capacitive load such as a motor-drive DC link causes an inrush current that can weld the contacts. A precharge circuit charges the load capacitance through a resistor first.

$$\tau = R_{pre} C_{load}, \qquad V_{bus}(t) = V_{pack}\left(1 - e^{-t/\tau}\right)$$



$$E_{R} = \tfrac{1}{2} C_{load} V_{pack}^2$$

**Example**

A 100 V pack feeds a drive with 2 mF DC-link capacitance through a 100 Ω precharge resistor:

- $\tau = 100 \times 0.002 = 0.2$ s
- After $5\tau = 1.0$ s, the bus reaches about 99.3 % of pack voltage
- Initial current is $100 / 100 = 1$ A, and initial resistor power is $100^2 / 100 = 100$ W
- Energy dissipated in the resistor is $0.5 \times 0.002 \times 100^2 = 10$ J

Sequencing:

1. Close the negative contactor.
2. Close the precharge relay.
3. Monitor bus voltage until it reaches a threshold (commonly about 90–95 % of pack voltage) or a timeout expires.
4. Close the positive contactor.
5. Open the precharge relay.

A precharge timeout or a bus voltage that never rises indicates a short, a missing resistor, or a failed relay, and sends the state machine to Fault. Before each close command, the BMS checks for welded contacts, for example by confirming the bus is at zero volts when contactors are commanded open.

### Thermal Management Integration

The BMS is the sensor and decision layer for thermal management:

- **Sensing:** Distributed NTC readings plus estimated cell core temperature.
- **Actuation:** Fan PWM, pump enable, heater enable, or a request to the robot controller to reduce load.
- **Derating:** Charge and discharge current limits as functions of temperature and SOC, published to the robot controller as SOP limits.
- **Pre-conditioning:** Heating before charging in cold environments (for example, cold-storage robots).
- **Runaway detection:** Rate-of-rise monitoring, and voltage-drop or gas-sensor inputs where fitted, which trigger shutdown and alarm.

### Communication and Robotics Integration

#### CAN Message Design

CAN 2.0 frames carry up to 8 data bytes, and CAN FD carries up to 64. Higher-level profiles in use for batteries include CANopen device profiles and SAE J1939, and smaller packs commonly use SMBus (Smart Battery Data). The table below is an application-defined example, not a standard.

| CAN ID (illustrative) | Period | Payload |
| --- | --- | --- |
| 0x300 | 100 ms | Pack voltage (0.1 V, u16), pack current (0.1 A, s16), SOC (0.5 %, u8), state (u8), fault flags (u16) |
| 0x301 | 100 ms | Max charge current, max discharge current, max charge voltage, min discharge voltage (each u16) |
| 0x302 | 500 ms | Min/max cell voltage (mV, u16 each), min/max cell temperature (0.1 °C, s16 each) |
| 0x303 | On event | Fault and warning bitfield plus fault counters |

#### ROS 2 Bridge

The standard `sensor_msgs/msg/BatteryState` message carries voltage, current (negative when discharging), charge, capacity, percentage (0 to 1), status, health, technology, and per-cell voltage and temperature arrays.

**Example**

```python
import math
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState


def read_bms():
    """Placeholder: replace with CAN/serial read of the BMS status frames."""
    return {
        "pack_v": 25.2, "pack_a": 8.5, "soc": 0.74,
        "cells_v": [4.20, 4.19, 4.20, 4.18, 4.20, 4.19, 4.20],
        "cells_t": [29.5, 30.1],
        "charging": False, "fault": False,
    }


class BmsBridge(Node):
    def __init__(self):
        super().__init__("bms_bridge")
        self.pub = self.create_publisher(BatteryState, "battery_state", 10)
        self.timer = self.create_timer(0.5, self.publish_state)

    def publish_state(self):
        d = read_bms()
        msg = BatteryState()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.voltage = d["pack_v"]
        msg.current = -d["pack_a"] if not d["charging"] else d["pack_a"]  # negative when discharging
        msg.charge = float("nan")
        msg.capacity = float("nan")
        msg.design_capacity = float("nan")
        msg.percentage = d["soc"]  # 0.0 to 1.0
        msg.power_supply_status = (BatteryState.POWER_SUPPLY_STATUS_CHARGING
                                   if d["charging"]
                                   else BatteryState.POWER_SUPPLY_STATUS_DISCHARGING)
        msg.power_supply_health = (BatteryState.POWER_SUPPLY_HEALTH_UNSPEC_FAILURE
                                   if d["fault"] else BatteryState.POWER_SUPPLY_HEALTH_GOOD)
        msg.power_supply_technology = BatteryState.POWER_SUPPLY_TECHNOLOGY_LION
        msg.present = True
        msg.cell_voltage = [float(v) for v in d["cells_v"]]
        msg.cell_temperature = [float(t) for t in d["cells_t"]]
        self.pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(BmsBridge())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

A ROS 2 bridge is a monitoring path, not a safety path. Protection must not depend on the robot's general-purpose compute.

#### Robot-Level Considerations

- **Regenerative braking:** Charge current limits must be broadcast so the motor drive does not push current into a cold or full pack.
- **Peak loads:** Manipulator start-up or climbing a ramp creates current spikes, so SOP limits and pack voltage sag must be visible to the motion planner.
- **Runtime estimation:** Remaining energy (Wh) is more useful to a mission planner than SOC alone, and it depends on temperature and expected power draw.
- **Docking and charging:** Charger handshake (CAN or PWM pilot), contact-based or wireless charging, and charge-enable interlock with the BMS state machine.
- **E-stop integration:** An emergency stop typically removes drive power through the robot safety circuit. The BMS contactor commands must be coordinated with it so the pack is not opened under full load unless required.
- **Hot-swap:** Swappable packs need a pack-presence signal, inrush limiting, and pack-ID or serial identification for fleet management.
- **Redundancy:** Dual parallel packs need current sharing and back-feed protection so a faulted pack cannot be driven by the healthy one.

### Design Trade-offs

| Decision | Option A | Option B | Consideration |
| --- | --- | --- | --- |
| Topology | Centralized | Modular | Cost and simplicity vs. scalability and harness length |
| Current sensing | Shunt | Hall | Accuracy and cost vs. isolation and dissipation |
| Balancing | Passive | Active | Cost and thermal load vs. efficiency and balancing speed |
| Estimation | Coulomb counting plus OCV correction | Model-based EKF | Compute and tuning effort vs. accuracy |
| Power switch | Contactors | MOSFETs | High-voltage capability vs. low-voltage compactness and speed |
| Safety architecture | Single MCU plus AFE comparators | Dual-channel with independent monitor | Cost vs. required diagnostic coverage |
| Communication | CAN | Ethernet/wireless | Robustness and determinism vs. bandwidth |

### Verification and Validation

- **Unit and model-in-the-loop tests:** Estimator accuracy against recorded drive cycles and lab cell data.
- **Hardware-in-the-loop (HIL):** Cell simulators emulate voltages and temperatures, and fault injection tests OV, UV, open-wire, sensor drift, and communication loss.
- **Fault response timing:** Measure time from fault onset to contactor opening against the requirement.
- **Environmental tests:** Temperature extremes, vibration, shock, EMC, and ingress protection appropriate to the robot's duty environment.
- **Safety analysis:** FMEA, FTA, and diagnostic coverage calculations as required by the chosen safety standard.
- **Endurance testing:** Cycle life, calendar aging, and estimator drift over extended operation.

### Common Pitfalls

- Relying solely on firmware for over-voltage or short-circuit protection with no independent hardware path.
- Ignoring sensor offset drift, which makes Coulomb counting diverge.
- Trusting SOC from OCV on flat-curve chemistries such as LFP.
- Undersized precharge resistor power ratings, or omitting precharge timeouts.
- Placing thermistors away from hot spots, which hides real cell temperatures.
- Sleep-current budget overlooked, which leaves the pack deeply discharged after storage.
- Missing hysteresis or debounce, which causes contactor chatter and wear.
- Publishing SOC without limits, so the robot controller demands more power than the pack can safely supply.

**Key Points**

- A BMS combines measurement, protection, estimation, balancing, thermal control, and communication around a safe power path.
- The topology (centralized, modular, distributed, hierarchical) is driven by pack size, cost, and required fault isolation.
- Independent hardware protection and a defined safe state (contactors open) are the foundation of BMS safety.
- SOC, SOH, and SOP estimators fuse current integration with voltage-based models, and the robot controller uses their outputs for planning and derating.
- Passive balancing is simple and dominant in small packs, while active balancing trades complexity for efficiency in large or mismatched packs.
- Precharge sequencing protects contactors, and its timing follows from $\tau = R_{pre} C_{load}$.
- Robotics integration needs current and voltage limits broadcast over a deterministic bus, with ROS 2 treated as a monitoring path.

**Conclusion**

BMS architecture is the set of decisions that decide how a robot's battery is sensed, protected, estimated, and exposed to the rest of the system. A sound design separates a minimal, independent safety path from richer estimation and communication layers. It sizes the measurement and balancing hardware to the chemistry and pack size, and publishes power limits, not just SOC, to the motion and mission layers.

**Related Topics**

- Equivalent circuit modeling and parameter identification for Li-ion cells
- SOH estimation and remaining useful life prediction
- Charging algorithms (CC-CV, pulse, fast charge) and charger communication protocols
- Thermal management design (air, liquid, phase-change) for robot battery packs
- Functional safety lifecycle (ISO 26262, IEC 61508, ISO 13849) for power systems
- Battery pack mechanical and electrical design (busbars, fusing, connectors)
- Wireless charging and automated docking for AMR fleets
- Fleet-level battery analytics and predictive maintenance