## Integrating Variable Frequency Drives with PLCs

### Overview

Integrating a variable frequency drive with a PLC requires selecting an appropriate command/feedback interface method, correctly configuring both the drive's parameters and the PLC's I/O or communication modules, and implementing control logic that accounts for the drive's startup, fault, and status reporting behavior. This item covers the practical integration methods, parameterization, and programming patterns used to control a VFD from a PLC.

### Integration Method Comparison

| Method | Wiring Complexity | Data Richness | Typical Use Case |
| --- | --- | --- | --- |
| Discrete I/O (start/stop/direction) | Low | Minimal — on/off states only | Simple fixed or preset-speed applications |
| Analog speed reference + discrete control | Moderate | Speed setpoint added, but no drive diagnostics returned | Single-variable speed control without need for drive telemetry |
| Fieldbus/network (Ethernet/IP, Profinet, Modbus TCP/RTU, DeviceNet) | Wiring-light, configuration-heavy | Full — speed reference, control words, status words, fault codes, actual current/voltage/frequency | Most modern installations; preferred where multiple drives or diagnostic visibility is required |

### Discrete I/O Integration

The simplest integration wires PLC digital outputs directly to VFD digital input terminals, typically configured for:

- **Run forward / Run reverse:** Separate discrete inputs commanding direction and run state.
- **Preset speed selection:** Multiple digital inputs selecting among a small number of pre-programmed speed values stored in drive parameters (e.g., a 2-bit or 3-bit binary-coded selection yielding up to 4 or 8 preset speeds).
- **Fault reset:** A discrete input, often pulsed, to clear a latched drive fault and allow restart.

Drive status is typically returned via relay-style output contacts on the drive (e.g., "Running," "Fault," "At Speed") wired into PLC digital inputs for monitoring.

```mermaid
flowchart LR
    A[PLC Digital Output: Run Forward] --> B[VFD Digital Input Terminal]
    C[PLC Digital Output: Preset Speed Select] --> D[VFD Digital Input Terminal]
    E[VFD Relay Output: Fault] --> F[PLC Digital Input]
    E2[VFD Relay Output: Running] --> F2[PLC Digital Input]
```

### Analog Speed Reference Integration

Where continuously variable speed is required without network communication, a PLC analog output (commonly 4–20 mA or 0–10V) is wired to the VFD's analog input terminal, scaled within the drive to a frequency or speed range (e.g., 4mA = 0 Hz, 20mA = 60 Hz).

**PLC-side scaling to produce the output signal (structured text example):**



```
// Scale a 0-100% speed demand to a 4-20mA output (assuming 0-100% maps to raw output counts)
Raw_Output_Counts := (SpeedDemand_Percent / 100.0) * (MaxRawCount - MinRawCount) + MinRawCount;
```

The exact raw count range depends on the specific analog output module's resolution and configured range; consulting the module's documentation for the counts-to-current/voltage relationship is necessary before applying this scaling.

### Fieldbus/Network Integration

Modern VFD integration increasingly uses a networked protocol, exchanging structured cyclic data between the PLC and drive without dedicated point-to-point wiring for each signal.

**Common protocols:**

- **Ethernet/IP (with CIP):** Common in Rockwell/Allen-Bradley-centric architectures; drives typically support an Assembly Object structure exchanging control/status words and reference/feedback values in a defined I/O data table.
- **Profinet:** Common in Siemens-centric architectures; uses a similar cyclic process data exchange defined via GSD/GSDML device description files.
- **Modbus TCP/RTU:** Widely supported across nearly all drive manufacturers as a lowest-common-denominator option; register-based read/write of control words, references, and status.
- **DeviceNet, CANopen:** Legacy but still deployed in existing installations.

### The Control Word and Status Word Pattern

Most networked VFDs implement a standardized bitmapped **control word** (PLC-to-drive) and **status word** (drive-to-PLC) pattern, often following or closely resembling the PROFIdrive or similar profile conventions:

**Typical control word bits (conceptual — exact bit mapping is manufacturer/profile-specific):**

| Bit | Function |
| --- | --- |
| 0 | Enable/Run |
| 1 | Enable voltage / no coast-stop |
| 2 | Quick stop (inverted logic in some profiles) |
| 3 | Enable operation |
| 7 | Fault reset (often rising-edge triggered) |
| 11 | Direction (forward/reverse), in some profiles |

**Typical status word bits (conceptual):**

| Bit | Function |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Switched on |
| 2 | Operation enabled (running) |
| 3 | Fault present |
| 5 | Quick stop active |
| 7 | Warning present |
| 10 | Reference reached / at speed |

[Inference] Because exact bit assignments and required state-machine sequencing (the order in which control word bits must be set to transition the drive from off to running) differ between manufacturers and between profile versions even within the same manufacturer's product line, the specific drive's communication manual should always be consulted rather than assuming a universal bit layout applies.

```mermaid
flowchart TD
    A[Power On - Not Ready] -->|Control Word: Enable Voltage| B[Ready to Switch On]
    B -->|Control Word: Switch On| C[Switched On]
    C -->|Control Word: Enable Operation| D[Operation Enabled - Running]
    D -->|Fault Condition Detected| E[Fault State]
    E -->|Control Word: Fault Reset bit rising edge| B
```

### Example PLC Logic Pattern (Fieldbus Control Word Sequencing)



```
// Pseudocode: simplified drive enable sequence via fieldbus control word
IF Drive_StatusWord.Bit3 THEN  // Fault present
    IF FaultReset_Command THEN
        ControlWord.Bit7 := TRUE;   // Pulse fault reset
    END_IF;
ELSIF NOT Drive_StatusWord.Bit0 THEN  // Not ready to switch on
    ControlWord.Bit1 := TRUE;   // Enable voltage
ELSIF NOT Drive_StatusWord.Bit1 THEN  // Not switched on
    ControlWord.Bit0 := TRUE;   // Switch on
ELSIF RunCommand THEN
    ControlWord.Bit3 := TRUE;   // Enable operation - drive runs
    SpeedReference := DesiredSpeed_Hz;
ELSE
    ControlWord.Bit3 := FALSE;  // Disable operation - drive stops per configured method
END_IF;
```

### Drive Parameterization for PLC Control

Before PLC control logic can function correctly, the drive itself must be parameterized to accept commands from the intended source:

- **Command source selection:** Most drives have a parameter explicitly selecting whether run/stop commands originate from local control panel, discrete terminals, or the network/fieldbus interface — a drive left in "local" or "terminal" mode will not respond to network commands regardless of correct PLC programming.
- **Reference source selection:** Similarly, a separate parameter often selects whether the speed reference comes from an analog input, a fixed preset, the local keypad, or the network.
- **Network address/node ID configuration:** Required for multi-drop networks (Modbus RTU node address, DeviceNet MAC ID) or fixed IP/device name assignment for Ethernet-based protocols.
- **Acceleration/deceleration ramps, min/max frequency, and motor nameplate data:** Configured as covered in general VFD parameterization, independent of the chosen PLC interface method.

### Status and Diagnostic Data Available Over Fieldbus

Beyond basic run/stop/speed control, networked integration typically exposes additional real-time data useful for PLC-level monitoring, trending, and predictive maintenance logic:

- Actual output frequency and calculated motor speed (RPM)
- Motor current, voltage, and calculated power/torque
- DC bus voltage
- Drive heatsink/internal temperature
- Fault and warning history/codes
- Elapsed run time and power-on hours

### Handling Faults and Interlocks in PLC Logic

A robust PLC integration should not simply command "run" and assume success; it should verify drive readiness and handle fault conditions explicitly:

- **Pre-run interlocks:** Confirm upstream conditions (e.g., safety circuit satisfied, associated equipment ready) before issuing a run command, rather than relying solely on the drive's own protective functions.
- **Fault latching and operator notification:** Drive fault status should typically be latched at the PLC/HMI level with a clear fault code/description for the operator, rather than only reflected as a generic "drive fault" bit.
- **Loss-of-communication handling:** For network-based control, the PLC program should detect and safely respond to a communication timeout with the drive (e.g., commanding a safe stop state) rather than continuing to hold a stale run command with no confirmation the drive received it.
- **Restart behavior after fault reset:** Explicit logic should determine whether a drive resumes running automatically after a fault is cleared or requires a fresh run command, based on the specific process safety requirements — automatic restart after a fault is often undesirable without additional safeguards.

### Common Integration Pitfalls

- **Mismatched command/reference source parameters:** The most frequent commissioning issue — PLC logic appears correct, but the drive is still configured to accept commands from its local keypad or terminal strip.
- **Incorrect analog scaling:** Mismatched min/max range assumptions between the PLC analog output configuration and the drive's analog input scaling parameter, leading to incorrect or unexpectedly limited speed range.
- **Ignoring drive state-machine sequencing:** Attempting to command "run" directly without progressing through required intermediate states (voltage enable, switch-on) defined by the drive's control word protocol, resulting in the drive never actually starting despite an apparently correct run bit.
- **No timeout/watchdog on networked control:** Absence of communication-loss detection logic, leaving a drive to continue running (or fail to stop) if the PLC-to-drive network connection is lost.

**Related Topics:**

- Variable Frequency Drive Fundamentals
- Fieldbus Protocols: Ethernet/IP, Profinet, and Modbus Comparison
- PLC Analog Output Configuration and Scaling
- Safety Interlocking for Rotating Equipment
- Predictive Maintenance Using Drive Diagnostic Data
- PROFIdrive and Common Drive Communication Profiles