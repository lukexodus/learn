## PLC-to-Robot Controller Communication


### Overview

**PLC-to-robot controller communication** is the exchange of control, status, and process data between a Programmable Logic Controller (the cell or line master) and an industrial robot controller (the motion and program executor for one or more robot arms). The PLC typically owns cell-level sequencing, interlocks, safety coordination, and operator interaction. The robot controller owns trajectory planning, kinematics, servo control, and robot program execution. The communication interface defines how the two coordinate: start/stop commands, program or job selection, position and status feedback, handshakes for part handling, and fault reporting.

**Key Points**

- The interface is usually a combination of **cyclic (real-time) process data** for commands and status, **acyclic (on-demand) services** for parameters and diagnostics, and **hardwired signals** for safety and critical interlocks.
- The PLC generally acts as the **master (supervisor)** and the robot as a **slave/device**, but role assignment depends on the protocol and architecture. Some robots act as the master (for example, the robot as EtherNet/IP scanner or PROFINET controller for its own I/O).
- A robust interface uses **handshaking, heartbeats, and defined state machines** so that neither side acts on stale or ambiguous data.
- Safety functions (emergency stop, safeguarding, safe speed, safe zones) must be implemented in certified safety circuits or safety protocols, not through standard data bits.
- Behavior, addressing, and available features vary by robot brand, controller generation, and firmware version. Verify against vendor documentation.

---

### Integration Architectures

| Architecture | Description | Typical Use |
| --- | --- | --- |
| PLC-centric | PLC sequences the cell and commands the robot through a defined interface (command/status words, job numbers) | Most common in discrete manufacturing and machine building |
| Robot-centric | Robot program is the master; PLC handles peripherals and answers robot requests | Simple cells, robot-dominant workflows |
| PLC-integrated robot control | Robot motion is programmed and executed inside the PLC runtime (for example, PLC-based motion with robotics function libraries) | Delta, SCARA, gantry, or vendor-integrated platforms |
| Peer-to-peer / distributed | Multiple controllers exchange data as peers (for example, produced/consumed tags, OPC UA) | Multi-robot cells, line-level coordination |
| Supervisory via edge/MES | Higher-level system dispatches jobs to PLC and robot | Flexible manufacturing, AMR/AGV fleets |

```mermaid
flowchart TB
    subgraph Supervisory["Supervisory Level"]
        MES[MES / SCADA / Edge]
    end
    subgraph Cell["Cell Control"]
        PLC[PLC<br/>Cell Sequencing and Interlocks]
        SAFE[Safety Controller<br/>E-Stop, Guards, Safe Zones]
        HMI[HMI]
    end
    subgraph Robot["Robot System"]
        RC[Robot Controller]
        ARM[Manipulator and Servos]
        TOOL[End Effector / Gripper]
        RC --> ARM
        RC --> TOOL
    end
    subgraph Periph["Cell Peripherals"]
        CONV[Conveyors and Feeders]
        VIS[Vision System]
        FIX[Fixtures and Sensors]
    end
    MES <-->|OPC UA / MQTT| PLC
    HMI <--> PLC
    PLC <-->|Industrial Ethernet: cyclic + acyclic| RC
    SAFE <-->|Hardwired or safety protocol| RC
    PLC <--> SAFE
    PLC <--> CONV
    PLC <--> FIX
    VIS -->|Coordinates / results| PLC
    VIS -.->|Direct offsets, if used| RC
```

---

### Communication Methods

#### 1. Hardwired Digital I/O

Discrete signals wired between the PLC and the robot controller I/O.

- **Advantages:** Simple, deterministic, easy to troubleshoot, independent of network state.
- **Limitations:** Limited signal count, wiring cost, no rich data (positions, numeric parameters).
- **Typical uses:** Start/stop, cycle complete, part-present, emergency stop chains, gripper commands, enable signals, and simple handshakes.

#### 2. Fieldbus and Industrial Ethernet (Cyclic Process Data)

Exchanges fixed-size data blocks at a defined update rate.

| Protocol | Transport | Typical Robot Role | Notes |
| --- | --- | --- | --- |
| PROFINET IO | Real-time Ethernet | Robot as IO-Device (or IO-Controller on some controllers) | Common with Siemens PLCs; GSDML device description files configure the device |
| EtherNet/IP (CIP) | Ethernet, UDP/TCP | Robot as adapter (I/O) or scanner; explicit messaging for acyclic data | Common with Rockwell PLCs; EDS files describe devices |
| EtherCAT | Ethernet, master/slave ring | Robot as EtherCAT slave (or PLC integrated with robot drives) | Very low latency; ESI files describe slaves; EtherCAT-based motion in PLC-integrated robotics |
| Modbus TCP | TCP | Robot as Modbus server (or client) | Simple, widely supported, no built-in real-time guarantees or rich diagnostics |
| PROFIBUS DP | Serial fieldbus | Robot as DP slave | Legacy installations |
| DeviceNet | CAN-based | Robot as slave | Legacy installations |
| CC-Link IE (Field/TSN) | Ethernet | Robot as remote/intelligent device | Common with Mitsubishi and in parts of Asia |
| POWERLINK / Sercos | Real-time Ethernet | Motion-oriented integration | Used in motion-centric platforms |

#### 3. Acyclic and Message-Based Communication

On-demand exchanges for larger or infrequent data:

- **Explicit messaging** (CIP explicit messages, PROFINET acyclic record read/write) for parameters, recipes, and diagnostics.
- **Socket/TCP-UDP communication** for custom protocols, including string or structured payloads (for example, vision results, job data).
- **Vendor-specific data services** (for example, PC-SDK/API-style interfaces, shared register or variable access).
- **File transfer** (FTP/SFTP) for backing up and downloading robot programs, offsets, and configuration.

#### 4. Higher-Level and Standards-Based Interfaces

- **OPC UA** with robotics companion specifications (OPC UA for Robotics, VDMA) exposes robot state, program, and axis data through a standardized information model, suited to supervisory and IT/OT integration. [Unverified] Robot vendor support level and feature coverage vary by product and firmware.
- **MQTT** for telemetry to edge and cloud platforms.
- **ROS 2 / ROS-Industrial bridges** for research and flexible applications; typically not a substitute for the PLC-robot control interface in production cells.

#### 5. Functionally Safe Communication

Safety data exchanged over black-channel protocols with certified safety layers:

| Safety Protocol | Underlying Network |
| --- | --- |
| PROFIsafe | PROFINET / PROFIBUS |
| CIP Safety | EtherNet/IP / DeviceNet |
| FSoE (Fail Safe over EtherCAT) | EtherCAT |
| CC-Link IE Safety | CC-Link IE |

Safety communication supports functions such as safe stop, safeguard-open signals, safe operating modes, and safe zone or safe speed monitoring between the safety PLC and the robot's safety controller.

---

### Protocol Selection Considerations

| Criterion | Guidance |
| --- | --- |
| PLC brand ecosystem | Prefer the protocol native to the PLC (PROFINET for Siemens, EtherNet/IP for Rockwell) to reduce configuration and licensing effort |
| Update rate | Cyclic real-time protocols support milliseconds-level updates; TCP-based approaches have variable latency |
| Data richness | Use acyclic or socket services for large or variable payloads |
| Safety | Use safety-rated protocol or hardwired safety circuits |
| Availability of robot option | Some robot controllers require an optional fieldbus card or software option |
| Diagnostics | Real-time Ethernet stacks generally provide better device diagnostics than raw Modbus TCP |
| Tooling | Availability of device description files (GSDML, EDS, ESI) and example function blocks or add-on instructions |
| Openness | OPC UA suits multi-vendor and IT integration but is not commonly used for hard real-time PLC-robot handshakes |

---

### Interface Design: Signal Groups

A well-structured PLC-robot interface partitions data by purpose. The exact bit assignment is defined jointly by the integrator and the robot vendor's interface specification.

#### PLC → Robot (Commands)

| Signal | Type | Purpose |
| --- | --- | --- |
| Drives enable / motors on request | BOOL | Request servo power (subject to safety) |
| Start / continue | BOOL (pulse or level) | Start or resume the selected program |
| Stop / pause | BOOL | Controlled stop of program execution |
| Reset / acknowledge fault | BOOL (edge-triggered) | Clear resettable faults |
| Program/job number | INT/DINT | Select the robot routine (with strobe) |
| Program select strobe | BOOL | Latch the job number |
| Mode request | INT | Automatic external, manual, or other |
| Speed override | INT/REAL | Scale programmed speed (percent) |
| Handshake bits | BOOL | Part present, clamp closed, zone clear, and so on |
| Numeric parameters | REAL/INT array | Pick offsets, part type, pallet index, recipe values |
| Heartbeat (watchdog) | BOOL/UINT | Toggle or counter proving PLC liveness |

#### Robot → PLC (Status)

| Signal | Type | Purpose |
| --- | --- | --- |
| Ready / drives on | BOOL | Robot is able to run |
| Program running | BOOL | Program execution state |
| In home position | BOOL | Safe reference position reached |
| Cycle complete / done | BOOL | Requested job finished |
| Fault active / fault code | BOOL + INT | Error state and identifier |
| Mode status | INT | Actual operating mode |
| In zone / area occupied | BOOL | Robot inside a shared workspace region |
| Requests | BOOL | Robot requests a part, a release, or a decision |
| Current program/job echo | INT | Confirms received selection |
| Actual position / TCP | REAL array | Monitoring or coordinated logic |
| Heartbeat | BOOL/UINT | Proves robot-side liveness |

---

### State Machine Coordination

The PLC tracks the robot through a defined state model to avoid issuing commands in invalid states.

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Initializing: Comms established, heartbeat OK
    Initializing --> NotReady: Robot booted
    NotReady --> Ready: Drives on, no fault, external mode
    Ready --> Running: Job selected and start pulse
    Running --> Done: Cycle complete signal
    Done --> Ready: Handshake acknowledged
    Running --> Paused: Stop requested
    Paused --> Running: Continue
    Running --> Faulted: Robot fault or comms loss
    Ready --> Faulted: Fault
    Faulted --> NotReady: Reset accepted
    Ready --> Offline: Comms loss
    Running --> Offline: Comms loss (controlled stop applied)
```

**Key Points**

- Only issue **job start** when the robot reports **Ready**, **in external/automatic mode**, and **no fault**.
- Use **edge-triggered start/reset** to avoid repeated triggering, and require the robot to acknowledge each command.
- Define behavior on communication loss on both sides (for example, robot performs a controlled stop; PLC sets the cell to a safe state).

---

### Handshake Patterns

#### Command/Acknowledge (Four-Phase Handshake)

For a request such as "select job and start":

1. PLC writes the job number and raises the **request** bit.
2. Robot reads the job number and raises **acknowledge**.
3. PLC lowers **request**.
4. Robot lowers **acknowledge** when it has finished processing the command.

This protects against lost or duplicated commands, tolerates slow scan or network delays, and makes timeouts detectable.

```mermaid
sequenceDiagram
    participant PLC
    participant ROB as Robot Controller
    PLC->>ROB: Job number = 5
    PLC->>ROB: Request = 1
    ROB-->>PLC: Acknowledge = 1 (job latched)
    PLC->>ROB: Request = 0
    ROB-->>PLC: Acknowledge = 0
    PLC->>ROB: Start pulse
    ROB-->>PLC: Running = 1
    ROB-->>PLC: Done = 1 (after cycle)
    PLC->>ROB: Done acknowledge = 1
    ROB-->>PLC: Done = 0
    PLC->>ROB: Done acknowledge = 0
```

#### Shared-Zone (Interference Area) Handshake

Prevents collision between a robot and other equipment, or between two robots, in a shared space:

1. Robot (or other party) requests **zone access**.
2. PLC grants **zone permitted** only if the zone is clear.
3. Robot enters, performs the task, and signals **zone released** on exit.
4. PLC reallocates the zone.

This logic coordinates operation. It does not replace safety-rated zone monitoring where personnel or hazardous conditions are involved.

#### Heartbeat / Watchdog

Each side toggles a bit (or increments a counter) at a fixed rate. The peer treats a missing change within a timeout as communication failure.

$$t_{\text{timeout}} \ge k \cdot T_{\text{heartbeat}} + \Delta_{\text{net}}$$

where $T_{\text{heartbeat}}$ is the toggle period, $k$ is the number of tolerated missed updates (commonly 2 to 3), and $\Delta_{\text{net}}$ is the worst-case network latency and jitter allowance.

---

### Data Types, Alignment, and Byte Order

Interface errors often come from data representation mismatches:

- **Byte order (endianness):** Different devices may use different orders for multi-byte values. PLC and robot data may need byte or word swapping.
- **Data type mapping:** BOOL, SINT/INT/DINT, REAL (IEEE 754 32-bit), and LREAL (64-bit) must be mapped consistently.
- **Word-level packing:** Bits may be packed into 16-bit or 32-bit words with defined bit positions.
- **Signed versus unsigned interpretation.**
- **Scaling and units:** Position in millimeters versus meters, angles in degrees versus radians, integers scaled by 10 or 100 to carry decimals.
- **Structure alignment and padding:** UDT layouts may include padding depending on platform.
- **Coordinate frames:** Base, tool, user, and world frames must be explicitly agreed upon.

Integer scaling for a value $x$ transmitted as a scaled integer with scale factor $s$:

$$n = \text{round}(x \cdot s), \qquad \hat{x} = \frac{n}{s}$$

For example, with $s = 100$, a position of $123.45$ mm is transmitted as $12345$. The quantization error is bounded by $\frac{1}{2s}$.

---

### Timing and Determinism

- **Cyclic update time:** Set by the protocol configuration (for example, PROFINET update time, EtherNet/IP Requested Packet Interval). Choose a value that satisfies the fastest handshake or process requirement.
- **PLC scan time:** The PLC sees robot data only once per scan (or per task cycle), so effective response time includes scan phases.

A conservative bound on end-to-end handshake response:

$$T_{\text{resp}} \le T_{\text{scan,PLC}} + T_{\text{net}} + T_{\text{update,robot}} + T_{\text{scan,PLC}} + T_{\text{net}}$$

This reflects command issuance, robot detection, robot response, and PLC detection of that response. Actual worst-case values depend on task priorities, network load, and controller internals, so measure them on the target system.

- **Bandwidth:** Cyclic process data volume is small compared with modern Ethernet capacity; latency and jitter, not bandwidth, are usually the limiting factors.
- **Network load:** Avoid mixing heavy IT traffic (file transfers, video) with control traffic on the same segment. Use VLANs, segmentation, and where available, QoS or TSN.
- **Acyclic traffic:** Large explicit messages can add latency to shared communication resources on some devices. Schedule bulk transfers outside critical phases.

---

### Practical Examples

#### Example 1: PLC Data Structure for a Robot Interface (Structured Text)

```iecst
TYPE ST_RobotCmd :
STRUCT
    bDrivesOn      : BOOL;   // Request drives on
    bStart         : BOOL;   // Start (edge or level per vendor spec)
    bStop          : BOOL;   // Controlled stop
    bReset         : BOOL;   // Fault reset
    bJobRequest    : BOOL;   // Job strobe
    bDoneAck       : BOOL;   // Acknowledge cycle done
    bHeartbeat     : BOOL;   // PLC heartbeat
    iJobNumber     : INT;    // Robot routine number
    iSpeedPct      : INT;    // Speed override 0..100
    rOffsetX       : REAL;   // Pick offset (mm)
    rOffsetY       : REAL;
    rOffsetRz      : REAL;   // Rotation offset (deg)
END_STRUCT
END_TYPE

TYPE ST_RobotSts :
STRUCT
    bReady         : BOOL;
    bDrivesOn      : BOOL;
    bRunning       : BOOL;
    bDone          : BOOL;
    bFault         : BOOL;
    bAtHome        : BOOL;
    bJobAck        : BOOL;
    bAutoMode      : BOOL;
    bHeartbeat     : BOOL;   // Robot heartbeat
    iFaultCode     : INT;
    iActiveJob     : INT;
    bInSharedZone  : BOOL;
END_STRUCT
END_TYPE
```

**Output**

Two structures that map to the cyclic output and input areas of the robot device in the PLC's hardware configuration. The exact layout, size, and bit order must match the robot's interface definition.

#### Example 2: Job Execution Sequencer with Four-Phase Handshake (Structured Text)

```iecst
FUNCTION_BLOCK FB_RobotJob
VAR_INPUT
    bExecute     : BOOL;           // Rising edge starts job
    iJob         : INT;            // Requested job number
    stSts        : ST_RobotSts;    // Robot status (input image)
    tAckTimeout  : TIME := T#2S;
    tJobTimeout  : TIME := T#60S;
END_VAR
VAR_IN_OUT
    stCmd        : ST_RobotCmd;    // Robot commands (output image)
END_VAR
VAR_OUTPUT
    bBusy        : BOOL;
    bDone        : BOOL;
    bError       : BOOL;
    iErrorId     : INT;            // 1=not ready, 2=ack timeout, 3=job timeout, 4=robot fault
END_VAR
VAR
    fbExec       : R_TRIG;
    iState       : INT := 0;
    tonAck       : TON;
    tonJob       : TON;
END_VAR

fbExec(CLK := bExecute);

CASE iState OF
    0: // Idle
        bBusy := FALSE;
        IF fbExec.Q THEN
            bDone := FALSE; bError := FALSE; iErrorId := 0;
            IF stSts.bReady AND stSts.bAutoMode AND NOT stSts.bFault AND stSts.bAtHome THEN
                stCmd.iJobNumber := iJob;
                stCmd.bJobRequest := TRUE;
                bBusy := TRUE;
                iState := 10;
            ELSE
                bError := TRUE; iErrorId := 1;
            END_IF
        END_IF

    10: // Wait for job acknowledge
        tonAck(IN := TRUE, PT := tAckTimeout);
        IF stSts.bJobAck AND stSts.iActiveJob = iJob THEN
            stCmd.bJobRequest := FALSE;
            tonAck(IN := FALSE);
            iState := 20;
        ELSIF tonAck.Q THEN
            stCmd.bJobRequest := FALSE;
            tonAck(IN := FALSE);
            bError := TRUE; iErrorId := 2; bBusy := FALSE; iState := 0;
        END_IF

    20: // Wait for robot to drop acknowledge, then start
        IF NOT stSts.bJobAck THEN
            stCmd.bStart := TRUE;
            iState := 30;
        END_IF

    30: // Wait for running, then release start pulse
        IF stSts.bRunning THEN
            stCmd.bStart := FALSE;
            iState := 40;
        END_IF

    40: // Wait for done
        tonJob(IN := TRUE, PT := tJobTimeout);
        IF stSts.bFault THEN
            tonJob(IN := FALSE);
            bError := TRUE; iErrorId := 4; bBusy := FALSE; iState := 0;
        ELSIF stSts.bDone THEN
            stCmd.bDoneAck := TRUE;
            tonJob(IN := FALSE);
            iState := 50;
        ELSIF tonJob.Q THEN
            tonJob(IN := FALSE);
            bError := TRUE; iErrorId := 3; bBusy := FALSE; iState := 0;
        END_IF

    50: // Complete handshake
        IF NOT stSts.bDone THEN
            stCmd.bDoneAck := FALSE;
            bDone := TRUE;
            bBusy := FALSE;
            iState := 0;
        END_IF
END_CASE
```

**Output**

`bBusy` is set during the exchange, `bDone` pulses on successful completion, and `bError` with `iErrorId` reports not-ready, acknowledge timeout, job timeout, or robot fault. On a timeout or fault, the sequence does not itself stop the robot. The cell logic must decide the response (controlled stop, alarm, operator intervention). Timer behavior and start semantics vary by platform and robot.

#### Example 3: Heartbeat Supervision (Structured Text)

```iecst
FUNCTION_BLOCK FB_CommWatchdog
VAR_INPUT
    bPeerHeartbeat : BOOL;
    tTimeout       : TIME := T#500MS;
END_VAR
VAR_OUTPUT
    bCommOk        : BOOL;
    bMyHeartbeat   : BOOL;
END_VAR
VAR
    bLastPeer      : BOOL;
    tonLoss        : TON;
    tonToggle      : TON;
    bPeerChanged   : BOOL;
END_VAR

// Own heartbeat: toggle every 100 ms
tonToggle(IN := NOT tonToggle.Q, PT := T#100MS);
IF tonToggle.Q THEN
    bMyHeartbeat := NOT bMyHeartbeat;
END_IF

// Peer supervision: any change resets the loss timer
bPeerChanged := (bPeerHeartbeat <> bLastPeer);
bLastPeer := bPeerHeartbeat;
tonLoss(IN := NOT bPeerChanged, PT := tTimeout);

bCommOk := NOT tonLoss.Q;
```

**Output**

`bCommOk` drops when the peer heartbeat has not changed for the timeout. Use it to inhibit new job starts and trigger a defined stop or alarm behavior. The timer retriggering used here is a simplified illustration; verify timer semantics on the target PLC.

#### Example 4: Passing Vision-Derived Pick Coordinates to the Robot (Structured Text)

```iecst
FUNCTION_BLOCK FB_PickOffsetTransfer
VAR_INPUT
    rVisX      : REAL;   // mm, camera frame result (already calibrated to robot frame)
    rVisY      : REAL;
    rVisRz     : REAL;   // deg
    bVisValid  : BOOL;
    rMaxXY     : REAL := 50.0;
    rMaxRz     : REAL := 15.0;
END_VAR
VAR_IN_OUT
    stCmd      : ST_RobotCmd;
END_VAR
VAR_OUTPUT
    bOffsetOk  : BOOL;
END_VAR

bOffsetOk := bVisValid
             AND (ABS(rVisX) <= rMaxXY)
             AND (ABS(rVisY) <= rMaxXY)
             AND (ABS(rVisRz) <= rMaxRz);

IF bOffsetOk THEN
    stCmd.rOffsetX  := rVisX;
    stCmd.rOffsetY  := rVisY;
    stCmd.rOffsetRz := rVisRz;
END_IF
```

**Output**

Offsets are forwarded only when valid and within plausible limits, protecting the robot from spurious vision data. The robot program must apply the offsets in the agreed frame and perform its own range checks.

#### Example 5: Robot-Side Concept (Pseudocode)

Robot languages are vendor-specific (for example, RAPID, KRL, TP/KAREL, INFORM, URScript, V+). The following pseudocode shows the typical structure of a PLC-driven robot program:



```
PROGRAM Main
  LOOP
    WAIT UNTIL PLC_JobRequest = TRUE
    job := PLC_JobNumber
    SET Robot_JobAck                      // acknowledge
    WAIT UNTIL PLC_JobRequest = FALSE
    RESET Robot_JobAck

    WAIT UNTIL PLC_Start = TRUE
    SET Robot_Running

    SELECT job
      CASE 1: CALL PickFromConveyor(PLC_OffsetX, PLC_OffsetY, PLC_OffsetRz)
      CASE 2: CALL PlaceOnPallet(PLC_PalletIndex)
      CASE 3: CALL GoHome
      DEFAULT: SET Robot_Fault (code = 101)   // invalid job number
    END SELECT

    RESET Robot_Running
    SET Robot_Done
    WAIT UNTIL PLC_DoneAck = TRUE
    RESET Robot_Done
  END LOOP
END PROGRAM
```

**Key Points**

- The robot program validates the job number and rejects unknown values with a fault code.
- The robot never assumes inputs are valid; it waits for explicit handshake bits.

#### Example 6: Modbus TCP Register Map for a Simple Interface

A register layout used when the robot exposes holding registers over Modbus TCP (illustrative):

| Register Address | Direction | Content | Type |
| --- | --- | --- | --- |
| 40001 | PLC → Robot | Command word (bit0 start, bit1 stop, bit2 reset, bit3 job strobe) | UINT16 |
| 40002 | PLC → Robot | Job number | UINT16 |
| 40003 | PLC → Robot | Speed override (percent) | UINT16 |
| 40004 to 40005 | PLC → Robot | Offset X (mm × 100) | INT32 |
| 40006 to 40007 | PLC → Robot | Offset Y (mm × 100) | INT32 |
| 40008 | PLC → Robot | Heartbeat counter | UINT16 |
| 30001 | Robot → PLC | Status word (bit0 ready, bit1 running, bit2 done, bit3 fault, bit4 job ack) | UINT16 |
| 30002 | Robot → PLC | Fault code | UINT16 |
| 30003 | Robot → PLC | Active job | UINT16 |
| 30004 | Robot → PLC | Heartbeat counter | UINT16 |

**Key Points**

- Address numbering conventions (0-based versus 1-based, 4xxxx versus 400001) differ between tools and devices.
- Modbus TCP has no built-in safety, diagnostics, or determinism guarantees. Use it only where those properties are not required, and pair it with hardwired safety.

#### Example 7: Python Socket Exchange for a Vision-to-Robot Message (Illustrative)

A vision or edge computer sends a structured message to the robot controller (or to the PLC), which then acts under its own interlocks.

```python
import json
import socket

ROBOT_HOST = "192.168.20.10"   # example address
ROBOT_PORT = 30002             # example port defined by robot socket service

def send_pick(x_mm: float, y_mm: float, rz_deg: float, part_id: int, seq: int) -> str:
    msg = {"seq": seq, "part": part_id, "x": round(x_mm, 2),
           "y": round(y_mm, 2), "rz": round(rz_deg, 2)}
    payload = (json.dumps(msg) + "\n").encode("utf-8")
    with socket.create_connection((ROBOT_HOST, ROBOT_PORT), timeout=1.0) as s:
        s.sendall(payload)
        s.settimeout(1.0)
        return s.recv(256).decode("utf-8").strip()   # e.g., '{"seq": 42, "ack": true}'

print(send_pick(12.34, -5.67, 3.2, part_id=7, seq=42))
```

**Output**

The robot returns an acknowledgment carrying the same sequence number. Message framing, encoding, and port numbers are defined by the robot-side socket program. Custom protocols require explicit handling of partial reads, timeouts, retries, and duplicate detection (sequence numbers).

---

### Configuration Workflow (Fieldbus Integration)

```mermaid
flowchart TD
    A[Obtain Robot Interface Specification<br/>Signal list, data types, bit maps] --> B[Enable Fieldbus Option on Robot<br/>Card / Software Option / Licenses]
    B --> C[Import Device Description into PLC Project<br/>GSDML / EDS / ESI]
    C --> D[Configure Robot Network Settings<br/>IP, Device Name, Subnet]
    D --> E[Assign Device in PLC Hardware Config<br/>Update Time, Input/Output Sizes]
    E --> F[Map I/O Images to PLC Structures<br/>UDT Alignment, Byte Order]
    F --> G[Robot Side: Map Fieldbus Signals<br/>to Robot Program I/O]
    G --> H[Commissioning Tests<br/>Bit-by-bit verification]
    H --> I[Handshake and Timeout Tests<br/>Comms Loss, Fault Injection]
    I --> J[Document and Backup<br/>Configuration, Programs, IP Plan]
```

**Steps in Detail**

1. **Obtain the interface specification** from the robot vendor and agree on a signal list between controls and robotics engineers.
2. **Enable the protocol option** on the robot controller (hardware card, software license, or configuration setting).
3. **Import the device description file** (GSDML, EDS, or ESI) into the PLC engineering tool.
4. **Configure network parameters:** IP address, subnet, device name (PROFINET), and IP plan documentation.
5. **Set cyclic parameters:** update time or packet interval, watchdog, input and output sizes.
6. **Map I/O to structured PLC data** to avoid direct use of raw addresses throughout the program.
7. **Map robot-side signals** to program variables and system inputs and outputs (start, stop, program select, and similar).
8. **Verify bit by bit** using force or simulation tools, then test the complete handshake sequences.
9. **Test failure modes:** cable removal, PLC stop, robot fault, power loss, and watchdog expiry.
10. **Back up and document** PLC project, robot programs, and network configuration.

---

### Coordinated Cell Operation Example

A palletizing cell illustrates the division of responsibility.

| Function | PLC | Robot Controller |
| --- | --- | --- |
| Cell mode and sequencing | Owns | Follows commands |
| Conveyor and infeed sensing | Owns | Receives part-present signal |
| Pallet pattern data (index, layer) | Sends part type, layer, or slot index | Computes or looks up pose |
| Trajectory and kinematics | None | Owns |
| Gripper actuation | Either (choose one owner and document it) | Either (choose one owner and document it) |
| Zone permission | Grants and monitors | Requests and releases |
| Fault handling | Cell-level alarms and recovery sequence | Robot faults, error codes, recovery motion |
| Safety | Safety PLC, interlocks, guard status | Safety controller, safe motion monitoring |

**Key Points**

- Assign **one owner** for each output device (for example, the gripper) to avoid conflicting commands.
- Send **indices and identifiers** (pallet slot number) instead of streaming coordinates whenever possible; the robot holds taught positions and patterns, which simplifies commissioning and maintenance.

---

### Safety Integration

- **Emergency stop and safeguarding** are wired into the robot's safety inputs (dual-channel) or communicated over a safety protocol (PROFIsafe, CIP Safety, FSoE) via a safety PLC. Do not use standard (non-safety) bits for these functions.
- **Safe operating modes** (for example, collaborative or reduced-speed operation) and safe zones are monitored by the robot's safety controller or a dedicated safety system.
- **Cell-level safety design** follows the applicable standards, commonly including ISO 10218-1 and ISO 10218-2 (robots and robot systems), ISO/TS 15066 (collaborative robots), ISO 13849-1 and IEC 62061 (safety control performance), and IEC 61508. Requirements depend on jurisdiction and application, and a documented risk assessment is required.
- **Muting, bypass, and mode changes** require controlled procedures and safeguards.
- **Standard-interface faults are not safety events.** A lost heartbeat should trigger a controlled stop through standard logic, while hazardous conditions must be handled by the safety system independently.

---

### Cybersecurity Considerations

- **Network segmentation:** Place the PLC and robot controller on a dedicated control network or VLAN; apply IEC 62443 zone-and-conduit principles.
- **Disable unused services** on the robot controller (FTP, Telnet, web servers, remote debugging) or restrict them to engineering access.
- **Change default credentials** and apply role-based access for engineering and operator functions.
- **Restrict engineering access:** Use jump hosts, multifactor authentication, and audit logging for program downloads and configuration changes.
- **Protocol hardening:** Use OPC UA security policies and TLS where supported. Recognize that many legacy real-time protocols and Modbus TCP lack native authentication or encryption, so compensate with segmentation and firewalling.
- **Backup and integrity:** Keep versioned backups of robot programs and PLC projects, and verify integrity before restoration.
- **Patch management:** Coordinate robot firmware, PLC firmware, and network device updates with validation of communication behavior after updates.

---

### Diagnostics and Troubleshooting

| Symptom | Common Causes | Checks |
| --- | --- | --- |
| Device not found / not connecting | Wrong IP or device name, subnet mismatch, missing protocol option, cabling or switch issue | Verify IP plan, device name, link LEDs, and protocol option status on the robot |
| Connection established, wrong values | Byte order mismatch, wrong data type, offset/alignment error, scaling mismatch | Compare raw words on both sides, test with known values |
| Intermittent dropouts | Network congestion, faulty cable/connector, update time too aggressive, switch configuration | Inspect network diagnostics, reduce load, check cable quality, adjust update time or watchdog |
| Start commands ignored | Robot not in external/auto mode, not ready, wrong start edge/level semantics, interlock not satisfied | Read robot status word and mode; consult vendor's start conditions |
| Duplicate or missed commands | Level versus edge confusion, missing handshake, scan-time race | Introduce four-phase handshake and edge detection |
| Job number rejected | Strobe timing, invalid range, robot not latching | Check strobe/ack sequence, validate range, view robot logs |
| Robot stops on PLC stop | Robot configured to fault on comms loss or PLC-stop state | Review the robot's behavior on fieldbus loss and configure intentionally |
| Long response times | Slow update time, low-priority PLC task, heavy acyclic traffic | Measure end-to-end timing, adjust task priority and communication settings |

**Useful tools:** Protocol analyzers (for example, Wireshark with industrial dissectors), PLC online diagnostics and trace, robot controller I/O monitors and event logs, and network switch diagnostics.

---

### Design Guidelines and Best Practices

1. **Write the interface specification first.** Document every signal (name, type, direction, units, scaling, timing, and initial or failsafe state) and version it.
2. **Use the native protocol** of the PLC ecosystem where practical, and prefer real-time Ethernet protocols over Modbus TCP for cyclic control interfaces.
3. **Use structured data (UDTs) and one interface function block per robot** to avoid scattered raw addresses.
4. **Implement command/acknowledge handshakes** and edge-triggered commands with explicit timeouts.
5. **Supervise communication** with heartbeats on both sides and define fail-safe behavior for loss of communication.
6. **Keep safety independent** through safety-rated hardware or protocols, and never depend on standard bits for hazard protection.
7. **Validate everything at boundaries:** Range-check numeric parameters and job numbers on both PLC and robot sides.
8. **Assign clear ownership** of each device, zone, and state to one controller.
9. **Send identifiers, not raw motion data,** when possible, and keep taught positions in the robot.
10. **Design for restart and recovery:** Define how the cell resumes after a fault, power loss, or mid-cycle stop, including robot return-to-home routines.
11. **Manage data consistency:** Transfer multi-word values atomically (for example, using a handshake or a sequence counter) so the receiver does not read a half-updated set.
12. **Test failure modes** during commissioning, including cable removal, power cycling of each device, and fault injection.
13. **Manage versions:** Track robot program, PLC program, interface specification, and firmware versions together.
14. **Segment and secure the network** and restrict engineering access.
15. **Simulate before commissioning** using virtual commissioning tools or robot offline simulators connected to a PLC simulation where available.

---

### Common Challenges

- **Vendor-specific behavior:** Start conditions, mode handling, and system-signal mappings differ between robot brands and even between controller generations.
- **Byte order and data type mismatches** that produce plausible but wrong values.
- **Scan-time race conditions** where the PLC or robot samples a pulse too briefly to detect it.
- **Ambiguous ownership** of grippers, clamps, or zones leading to conflicting commands.
- **Insufficient fault handling,** leaving the cell in an undefined state after aborted cycles.
- **Communication loss behavior** left at defaults, producing unexpected stops or, worse, continued motion.
- **Integration of vision and coordinate frames,** including calibration drift and frame convention errors.
- **Multi-vendor cells** requiring several protocols and gateways.
- **Skill boundaries** between PLC programmers and robot programmers, requiring shared documentation and coordinated testing.
- **Firmware and option compatibility** affecting protocol availability.

---

### Implementation Roadmap

1. **Define cell functions and division of responsibility** between PLC and robot.
2. **Select the communication method(s):** cyclic fieldbus, safety protocol, hardwired signals, and any higher-level interfaces.
3. **Verify robot options and compatibility:** Protocol card or license, firmware version, device description files.
4. **Write the interface specification and signal list,** and review it with both programming teams.
5. **Design the network:** IP plan, segmentation, switch selection, and cabling.
6. **Configure the PLC and robot** using the device description files and mapped structures.
7. **Develop PLC interface function blocks** and robot-side handling routines with handshakes and validation.
8. **Simulate or test off-line** where possible, then commission bit by bit.
9. **Test normal cycles, fault recovery, and communication loss behavior.**
10. **Validate safety functions** independently under the applicable standards.
11. **Document, back up, and train** operators and maintenance staff.
12. **Monitor and maintain:** Track communication diagnostics, manage firmware updates, and re-validate after changes.

---

### Illustration: PLC-Robot Interface Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" font-family="Arial, sans-serif" font-size="13">
<title>PLC-Robot Interface Layers (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-weight="bold">PLC-Robot Interface Layers (svg_diagram)</text>
<rect x="30" y="50" width="200" height="250" rx="10" fill="#e6f4ea" stroke="#2e7d32" />
<text x="130" y="72" text-anchor="middle" font-weight="bold">PLC</text>
<rect x="45" y="85" width="170" height="38" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="130" y="109" text-anchor="middle" font-size="12">Cell sequencing</text>
<rect x="45" y="133" width="170" height="38" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="130" y="157" text-anchor="middle" font-size="12">Interface FB + UDTs</text>
<rect x="45" y="181" width="170" height="38" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="130" y="205" text-anchor="middle" font-size="12">Fieldbus stack</text>
<rect x="45" y="229" width="170" height="55" rx="6" fill="#fde7e9" stroke="#c62828" />
<text x="130" y="252" text-anchor="middle" font-size="12">Safety PLC / safety I/O</text>
<text x="130" y="270" text-anchor="middle" font-size="11">(independent)</text>
<rect x="590" y="50" width="200" height="250" rx="10" fill="#e8f0fe" stroke="#3b5998" />
<text x="690" y="72" text-anchor="middle" font-weight="bold">Robot Controller</text>
<rect x="605" y="85" width="170" height="38" rx="6" fill="#ffffff" stroke="#3b5998" />
<text x="690" y="109" text-anchor="middle" font-size="12">Robot program</text>
<rect x="605" y="133" width="170" height="38" rx="6" fill="#ffffff" stroke="#3b5998" />
<text x="690" y="157" text-anchor="middle" font-size="12">Signal mapping</text>
<rect x="605" y="181" width="170" height="38" rx="6" fill="#ffffff" stroke="#3b5998" />
<text x="690" y="205" text-anchor="middle" font-size="12">Fieldbus device/adapter</text>
<rect x="605" y="229" width="170" height="55" rx="6" fill="#fde7e9" stroke="#c62828" />
<text x="690" y="252" text-anchor="middle" font-size="12">Robot safety controller</text>
<text x="690" y="270" text-anchor="middle" font-size="11">(E-Stop, safe motion)</text>
<line x1="215" y1="200" x2="605" y2="200" stroke="#333" stroke-width="2" marker-end="url(#prArrow)" />
<line x1="605" y1="212" x2="215" y2="212" stroke="#333" stroke-width="2" marker-end="url(#prArrow)" />
<text x="410" y="190" text-anchor="middle" font-size="12">Cyclic data: commands and status</text>
<line x1="215" y1="150" x2="605" y2="150" stroke="#ef6c00" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#prArrow)" />
<text x="410" y="142" text-anchor="middle" font-size="12" fill="#ef6c00">Acyclic: parameters, diagnostics</text>
<line x1="215" y1="256" x2="605" y2="256" stroke="#c62828" stroke-width="2.5" />
<text x="410" y="248" text-anchor="middle" font-size="12" fill="#c62828">Hardwired or safety protocol</text>

<text x="410" y="322" text-anchor="middle" font-size="12">Standard data path and safety path remain independent</text>

</svg>

---

### Summary

**Conclusion**

PLC-to-robot controller communication connects cell-level sequencing in the PLC with the motion execution of the robot controller through a layered interface: cyclic fieldbus or industrial Ethernet process data for commands and status, acyclic and message-based services for parameters and diagnostics, and independent hardwired or protocol-based safety signaling. Reliable implementations start with a written interface specification, use structured data and explicit state machines, apply command/acknowledge handshakes with timeouts, supervise communication with heartbeats, and define fail-safe behavior for loss of communication. Careful attention to data types, byte order, scaling, coordinate frames, and timing prevents the most common integration faults, while clear ownership of devices and zones avoids conflicting commands. Safety functions remain in certified safety systems, and the network is segmented and hardened following IEC 62443 principles. Protocols, options, and behaviors differ across vendors and firmware versions, so verify details against current documentation and validate the complete interface, including failure modes, on the target equipment.

**Related Topics**

- PROFINET, EtherNet/IP, and EtherCAT device integration (GSDML, EDS, ESI)
- Functional safety protocols: PROFIsafe, CIP Safety, and FSoE
- Robot safety standards (ISO 10218, ISO/TS 15066) and collaborative operation
- OPC UA for Robotics and companion specifications
- PLC-integrated robot control and motion function libraries
- Robot programming languages and external control modes (RAPID, KRL, TP, URScript)
- Machine vision integration and coordinate frame calibration
- Multi-robot coordination and shared-workspace management
- Virtual commissioning of robot cells and offline simulation
- Time-Sensitive Networking (TSN) for converged control networks
- Cybersecurity for robot cells under IEC 62443
- AMR/AGV and mobile manipulator integration with PLCs
- Fault recovery, restart strategies, and cell state management