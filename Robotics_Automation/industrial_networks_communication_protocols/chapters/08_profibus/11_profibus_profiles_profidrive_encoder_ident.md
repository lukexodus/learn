## PROFIBUS Profiles (PROFIdrive, Encoder, Ident)


### Overview

PROFIBUS separates its **communication layer** (DP-V0/V1/V2, FMS, PA) from its **application layer**. The communication layer defines how bytes move; an **application profile** defines what those bytes mean: which parameters exist, how process data is structured, which states a device passes through, and how it behaves. Profiles are what make devices from different vendors interchangeable at the application level. They are specified and maintained by PROFIBUS & PROFINET International (PI) and are, for the most part, shared between PROFIBUS and PROFINET.

Three widely used profile families are covered here:

| Profile | Domain | Typical device | PI Profile Number (approx.) |
| --- | --- | --- | --- |
| **PROFIdrive** | Electric drive technology | Frequency converters, servo drives | 3.172 (V4.x) |
| **Encoder** | Position/speed sensing | Absolute/incremental rotary, linear encoders | 3.162 (V4.x) |
| **Ident** | Identification systems | RFID readers, barcode/2D code readers, OCR | 3.172 is not Ident; Ident is commonly cited as 3.142 (RFID, "Ident Profile"); verify against current PI catalogue |

**Note:** Profile numbers and versions are revised over time. [Unverified] The numbers above should be checked against the current PI profile catalogue before being cited in a specification.

### Profile Concept and Architecture

#### Where Profiles Sit

A profile is layered on top of the DP communication services. Cyclic exchange uses DP-V0 (process data objects), while parameter access and diagnostics use acyclic DP-V1 services (MS1/MS2 read and write records).

```mermaid
flowchart TD
    A[Application Profile: PROFIdrive / Encoder / Ident] --> B[Device Model: parameters, state machine, telegrams]
    B --> C[DP-V0 Cyclic Data Exchange]
    B --> D[DP-V1 Acyclic Read/Write Record]
    B --> E[DP-V1 Alarms and Diagnostics]
    C --> F[PROFIBUS DP Layer 2 FDL]
    D --> F
    E --> F
    F --> G[Layer 1: RS-485 or Fiber]
```

#### What a Profile Defines

**Key Points**

- **Cyclic data structure:** the layout and meaning of input/output process data
- **Parameter model:** numbered parameters accessed via acyclic services
- **State machines:** defined operating states and transitions
- **Diagnostics:** standardised alarm and error reporting
- **GSD file conventions:** how the profile is declared in the device description file
- **Conformance:** requirements for PI certification

#### Device Description via GSD

Each device is described by a **GSD (Generic Station Description)** file. Profile-conformant devices declare their **Profile_Ident_Number** and their supported modules. The ident number in the GSD and in the device must agree for the master to configure the slave correctly.

### PROFIdrive

#### Purpose

PROFIdrive standardises the interface between a **controller (drive master)** and **drive units** (frequency converters, servo controllers, positioning drives). It spans simple speed control up to coordinated multi-axis motion with clock-synchronous operation. It is one of the most widely deployed application profiles in motion control.

#### Application Classes

PROFIdrive defines application classes that describe the level of drive functionality:

| Class | Description | Typical Use |
| --- | --- | --- |
| **AC1** | Standard drive, speed control in the drive, setpoint from controller | Pumps, fans, conveyors |
| **AC2** | Standard drive with centralised motion control, angular position | Winders, simple coordinated drives |
| **AC3** | Positioning drive with local motion control, position setpoints and traversing blocks | Point-to-point positioning |
| **AC4** | Speed setpoint interface with central motion control and closed position loop in the controller; needs clock-synchronous, isochronous operation | High-dynamic servo, CNC, robotics |
| **AC5** | Central motion control with position control in the controller, using Dynamic Servo Control (DSC) | High-performance servo axes |
| **AC6** | Central motion control with clocked, with drive-side motion functions | Specialised coordinated axes |

[Unverified] Class descriptions are summarised; exact scope of AC5/AC6 varies between profile versions and should be confirmed against the profile specification.

#### Standard Telegrams

Cyclic data is organised into **standard telegrams**, each identified by a number. The telegram defines which process data words are exchanged.

| Telegram | Content | Application |
| --- | --- | --- |
| **Telegram 1** | Control word 1 (STW1), speed setpoint NSOLL_A (16 bit) / Status word 1 (ZSW1), speed actual NIST_A (16 bit) | Basic speed control (AC1) |
| **Telegram 2** | STW1, NSOLL_B (32 bit), STW2 / ZSW1, NIST_B (32 bit), ZSW2 | Speed control, higher resolution |
| **Telegram 3** | Telegram 2 plus position sensor 1 interface (G1_STW, G1_ZSW, G1_XIST1, G1_XIST2) | Speed control with encoder feedback to controller |
| **Telegram 4** | Telegram 3 plus a second position sensor | Speed control with two encoders |
| **Telegram 5** | Telegram 3 plus DSC (XERR, KPC) | Position control with dynamic servo control |
| **Telegram 6** | Telegram 4 plus DSC | DSC with two encoders |
| **Telegram 7 / 9** | Positioning telegrams (basic positioner with selection of traversing blocks) | AC3 positioning |
| **Telegram 20** | Reduced speed-control telegram (VIK/NAMUR) | Process industry |
| **Telegram 81 / 82 / 83** | Encoder-only telegrams (encoder object) | Standalone encoder |
| **Telegram 220** | Vendor-specific/extended (e.g., Siemens-specific) | Vendor use |
| **Telegram 999 / 100+** | Free/manufacturer-specific telegrams | Custom configuration |

[Unverified] Exact word compositions for telegrams above 6 should be checked against the current profile document, since they are extended in later versions.

#### Control Word 1 (STW1) and Status Word 1 (ZSW1)

STW1 and ZSW1 are 16-bit words that drive the drive state machine.

**Selected STW1 bits (speed-control operating mode):**

| Bit | Meaning |
| --- | --- |
| 0 | ON / OFF1 |
| 1 | No coast stop / OFF2 (coast stop) |
| 2 | No quick stop / OFF3 (quick stop) |
| 3 | Enable operation |
| 4 | Enable ramp generator |
| 5 | Unfreeze ramp generator |
| 6 | Enable setpoint |
| 7 | Acknowledge faults (0 to 1 edge) |
| 10 | Control by PLC (process data valid) |

**Selected ZSW1 bits:**

| Bit | Meaning |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Ready to operate |
| 2 | Operation enabled |
| 3 | Fault present |
| 4 | OFF2 (coast stop) not active |
| 5 | OFF3 (quick stop) not active |
| 6 | Switch-on inhibit |
| 7 | Warning present |
| 8 | Speed deviation within tolerance |
| 9 | Control requested |
| 10 | Speed reached or exceeded |

#### Drive State Machine

```mermaid
stateDiagram-v2
    [*] --> SwitchOnInhibit
    SwitchOnInhibit --> ReadyForSwitchOn: OFF1 active, OFF2 and OFF3 inactive
    ReadyForSwitchOn --> ReadyForOperation: ON command
    ReadyForOperation --> OperationEnabled: Enable operation
    OperationEnabled --> ReadyForOperation: Disable operation
    ReadyForOperation --> ReadyForSwitchOn: OFF1
    OperationEnabled --> SwitchOnInhibit: OFF2 coast stop
    OperationEnabled --> QuickStop: OFF3
    QuickStop --> SwitchOnInhibit: Standstill reached
    OperationEnabled --> Fault: Fault detected
    Fault --> SwitchOnInhibit: Acknowledge fault
```

The sequence to start a drive from standstill is typically: set OFF2 and OFF3 inactive with ON/OFF1 low (reach *Ready for switch-on*), then set ON (reach *Ready for operation*), then set Enable operation, ramp generator bits, and enable setpoint (reach *Operation enabled*).

#### Speed Normalisation

Setpoints and actual values are transmitted as fixed-point numbers normalised to a reference speed $n_{ref}$ (parameter P2000 in the standard numbering).

For a 16-bit word (NSOLL_A) where $4000_{hex}$ represents 100 %:

$$n = \frac{\text{NSOLL\_A}}{4000_{hex}} \cdot n_{ref}$$

For 32-bit values (NSOLL_B) where $40000000_{hex}$ represents 100 %:

$$n = \frac{\text{NSOLL\_B}}{40000000_{hex}} \cdot n_{ref}$$

**Example:** with $n_{ref} = 3000\ \text{rpm}$ and NSOLL_A $= 2000_{hex} = 8192$:

$$n = \frac{8192}{16384} \cdot 3000 = 1500\ \text{rpm}$$

#### Parameter Access (Acyclic)

PROFIdrive defines a **Parameter Channel** accessed through DP-V1 acyclic services. Parameters are addressed by **parameter number (PNU)**, **index (subindex)** and the number of elements. A request is issued with a Write Record to a defined data block and the response is fetched with a Read Record.

**Parameter request structure (conceptual):**

| Field | Description |
| --- | --- |
| Request Reference | Matches request to response |
| Request ID | Request Parameter (0x01) or Change Parameter (0x02) |
| Axis / DO-ID | Identifies the drive object |
| No. of Parameters | Count of parameters in the request |
| Attribute | Value, description, or text |
| No. of Elements | For array parameters |
| Parameter Number | PNU |
| Subindex | Element index |

**Selected standard parameters (numbering per profile):**

| PNU | Meaning |
| --- | --- |
| 922 | Telegram selection |
| 923 | List of all parameters |
| 927 | Parameter write access rights |
| 930 | Operating mode |
| 944 | Fault message counter |
| 947 | Fault number |
| 964 | Drive unit identification |
| 965 | Profile identification number |
| 975 | Drive object identification |

#### Example: Reading a Parameter (Pseudo-Python)

```python
# Conceptual illustration only. Not a specific vendor API.
def read_profidrive_parameter(master, slave_addr, axis, pnu, subindex=0):
    request = build_request(
        request_ref=0x01,
        request_id=0x01,      # Request Parameter
        axis=axis,
        num_params=1,
        attribute=0x10,       # Value
        num_elements=1,
        pnu=pnu,
        subindex=subindex,
    )
    master.write_record(slave_addr, slot=0, index=47, data=request)
    response = master.read_record(slave_addr, slot=0, index=47)
    return parse_response(response)

speed_ref = read_profidrive_parameter(master, 5, axis=1, pnu=2000)
```

**Output**

```plaintext
Response: request_ref=0x01, response_id=0x01 (OK), value=3000.0 [rpm]
```

[Unverified] Record index 47 is the conventional index used for the PROFIdrive parameter channel on many implementations, but slot and index assignment can vary with the device and configuration.

#### Isochronous Mode (Clock Synchronism)

For high-dynamic applications (AC4/AC5), PROFIdrive over PROFIBUS DP-V2 uses **isochronous mode**. The master sends a **Global Control** clock telegram (a "Global Control" frame) at fixed cycle intervals, and all drives synchronise their internal control loops to it.

**Key Points**

- The bus cycle is fixed and equidistant.
- **$T_{DX}$** is the data exchange time; **$T_{PLL}$** relates to the phase-locked loop of the drive.
- **Slave-to-slave communication (DXB, Data eXchange Broadcast)** allows a drive to publish its actual position to other drives.
- Jitter must remain small compared to the cycle time to maintain axis coordination.

```mermaid
sequenceDiagram
    participant M as Class 1 Master
    participant D1 as Drive 1
    participant D2 as Drive 2
    M->>D1: Output data (setpoints)
    D1-->>M: Input data (actuals)
    M->>D2: Output data (setpoints)
    D2-->>M: Input data (actuals)
    M->>D1: Global Control (clock sync)
    M->>D2: Global Control (clock sync)
    Note over D1,D2: Control loops aligned to the clock
```

#### DSC (Dynamic Servo Control)

DSC moves the fast position-control inner loop into the drive. The controller sends the position setpoint together with the **position deviation XERR** and the **position loop gain KPC**, so the drive can apply proportional correction at its own high sampling rate while the higher-level controller works at the slower bus cycle.

#### Diagnostics and Alarms

PROFIdrive drives report faults through the fault buffer parameters and through DP-V1 alarms. The profile also defines **PROFIdrive alarm classes** used to signal maintenance and fault conditions to the controller. Diagnostic data appear in the standard DP diagnostic frame with the profile-specific channel diagnostics.

### Encoder Profile

#### Purpose

The **Encoder Profile** defines a uniform interface for rotary, angular, and linear encoders on PROFIBUS. It lets a controller read position, speed, and status from encoders of different manufacturers using a common data model.

#### Encoder Classes

| Class | Function | Description |
| --- | --- | --- |
| **Class 1** | Basic position | Position value with simple scaling parameters |
| **Class 2** | Full-featured | Class 1 plus preset, scaling, velocity, and additional configuration |
| **Class 3** | Programmable, no cyclic | [Unverified] Historical designation; exact usage varies |
| **Class 4** | Full-featured with speed and additional functions | Superset of Class 2, including velocity output and extended parameterisation |

[Unverified] The classes listed as 3 and 4 differ across documentation versions. Confirm exact class content against the profile version implemented.

#### Data Model

The encoder exposes:

- **Position value** (absolute)
- **Velocity value** (in Class 4)
- **Preset** function to set the current position to a defined value
- **Scaling** parameters to convert raw steps into engineering units
- **Operating parameters** such as code sequence and direction

#### Scaling

An encoder with a physical resolution of $N_{steps}$ steps per revolution and $N_{rev}$ distinguishable revolutions may be scaled to a user-defined number of steps per revolution $M_{steps}$ and total measuring range $M_{total}$.

The scaled position is:

$$P_{scaled} = P_{raw} \cdot \frac{M_{total}}{N_{steps} \cdot N_{rev}}$$

**Example:** a multiturn encoder with $N_{steps} = 8192$ and $N_{rev} = 4096$ has a total physical range of:

$$N_{total} = 8192 \cdot 4096 = 33{,}554{,}432\ \text{steps}$$

If the user wants a measuring range of $M_{total} = 10{,}000{,}000$ units:

$$P_{scaled} = P_{raw} \cdot \frac{10{,}000{,}000}{33{,}554{,}432} \approx P_{raw} \cdot 0.298$$

**Note:** in practice the profile restricts allowed scaling combinations so that a full number of measuring units fits into the physical range, for example by requiring the total measuring range to divide the physical range in a way that avoids position jumps at the rollover.

#### Operating Parameters

**Key Points**

- **Code sequence:** clockwise (CW) or counter-clockwise (CCW) increasing values
- **Class 4 functionality:** enables or disables additional functions
- **Commissioning diagnostics:** enables extended diagnostic messages
- **Scaling function control:** enables or disables scaling
- **Measuring units per revolution** and **Total measuring range** as scaling inputs

#### Cyclic Data

The cyclic input data of a Class 2 encoder typically consists of a 32-bit position value. Class 4 encoders add a velocity value, and the output data may include a preset value and control bits.

| Direction | Content |
| --- | --- |
| Input (encoder to master) | Position (16/32 bit); velocity (Class 4) |
| Output (master to encoder) | Preset value and control bits (Class 4) |

#### Preset Function

The preset function assigns a chosen value to the current physical position. The internal **offset** is recalculated so that subsequent readings are shifted accordingly:

$$\text{Offset} = P_{preset} - P_{scaled,current}$$



$$P_{output} = P_{scaled} + \text{Offset}$$

**Example:** current scaled reading is $1500$, preset requested is $0$:

$$\text{Offset} = 0 - 1500 = -1500$$

Reading afterwards: $1500 + (-1500) = 0$.

#### Encoder in PROFIdrive

Newer implementations model encoders as **encoder objects** within the PROFIdrive framework (telegrams 81, 82, 83), which reuse PROFIdrive's parameter channel and state signalling. These are relevant for devices that must work in both a classic Encoder Profile setup and a PROFIdrive-based controller.

#### Diagnostics

The encoder reports through standard DP diagnostics, including:

- Position error
- Battery or supply warnings (for battery-backed multiturn devices)
- Memory error
- Commissioning diagnostic messages
- Extended diagnostic data such as operating time and temperature, depending on class

### Ident Profile

#### Purpose

The **Ident Profile** targets **identification systems**: RFID readers and writers, barcode scanners, 2D code readers, and optical character recognition units. It defines a common interface for reading and writing data on **transponders/tags** and for reporting code data.

[Unverified] The Ident Profile is commonly associated with the "Ident Profile" for PROFIBUS and the "I&M" style ident functions on PROFINET. The relationship to other identification interfaces (for example the **OMRON/Siemens-specific** interfaces) is vendor-dependent.

#### Reader Model

```mermaid
flowchart LR
    A[PLC / Controller] <-->|PROFIBUS DP| B[Ident Reader Module]
    B <-->|RF or optical| C[Tag / Code Carrier]
    B --> D[Command Interface]
    B --> E[Status and Error Reporting]
```

#### Command-Based Interface

Ident devices are usually driven through a **command/response** interface layered on cyclic data (and, for larger payloads, on acyclic records). A command block carries an opcode plus parameters, and the reader returns a response block with status and data.

**Typical command set:**

| Command | Function |
| --- | --- |
| **Read** | Read a memory area of the tag |
| **Write** | Write data to a tag |
| **Init** | Initialise a tag or reader |
| **Inventory** | Detect tags in the field |
| **Lock / Unlock** | Protect or release memory areas |
| **Reset** | Reset the reader |
| **Set/Get Parameters** | Configure reader parameters |

#### Handshake Mechanism

Because cyclic data is exchanged continuously, a **toggle-bit or handshake** scheme is used to know when a new command is issued and when a response is valid:

1. The controller places command data in the output area.
2. It changes a **command toggle/handshake bit**.
3. The reader detects the change, executes the command, and prepares the response.
4. The reader mirrors the toggle bit in its input area together with status.
5. The controller reads the response when the mirrored bit matches.

```mermaid
sequenceDiagram
    participant PLC
    participant Reader
    PLC->>Reader: Command block + toggle bit flipped
    Reader->>Reader: Execute (e.g., read tag)
    Reader-->>PLC: Response block + toggle bit mirrored
    PLC->>PLC: Detect match, consume response data
```

[Unverified] The exact bit positions and block layout are vendor-specific in many implementations and should be taken from the device manual and GSD file.

#### Example: Reading Tag Memory (Pseudo-Code)

```python
# Conceptual illustration only. Field names vary by vendor.
def ident_read(io, start_addr, length):
    io.out.command = 0x01            # Read
    io.out.address = start_addr
    io.out.length  = length
    io.out.toggle ^= 1               # signal new command

    wait_until(lambda: io.inp.toggle == io.out.toggle, timeout_ms=500)

    if io.inp.status != 0x00:
        raise IdentError(io.inp.status)
    return bytes(io.inp.data[:length])

data = ident_read(io, start_addr=0x0000, length=16)
```

**Output**

```plaintext
Status: 0x00 (OK)
Data: 45 30 30 34 01 A2 00 00 12 34 56 78 9A BC DE F0
```

#### Data Handling

- Payloads longer than the cyclic window are **fragmented** across multiple cycles or transferred via acyclic records.
- Tag data are typically addressed by **byte offset** into tag user memory.
- Some readers support **multi-tag** operation and report a list of detected identifiers.
- Reader-to-tag communication time depends on the tag technology and data length [Inference]; it is much slower than the bus cycle, hence the asynchronous handshake.

#### Error and Status Reporting

Typical status categories include:

- Command accepted / executing / complete
- No tag in field
- Tag memory error or write-protected area
- Communication error with tag
- Reader hardware fault
- Invalid parameter

### Profile Selection and GSD Integration

**Key Points**

- The **GSD file** lists modules that correspond to telegram or class options.
- The engineering tool reads the GSD and offers modules (for example a PROFIdrive telegram choice or an Encoder class).
- The **Ident_Number** in the GSD must match the device.
- The master's configuration defines the **input/output lengths** which must equal the device's expected lengths, otherwise parameterisation or configuration faults are reported.

**Typical commissioning sequence:**

1. Import the GSD file into the engineering tool.
2. Insert the device and assign the **PROFIBUS address** (0 to 125; addresses 126 is the default for unconfigured devices).
3. Choose the telegram, encoder class, or ident module.
4. Set parameters (for example encoder scaling or reference speed).
5. Download the configuration and verify data exchange.
6. Check diagnostics.

### Comparison Summary

| Aspect | PROFIdrive | Encoder | Ident |
| --- | --- | --- | --- |
| Primary purpose | Drive control and motion | Position/speed sensing | Identification of objects |
| Cyclic data | Control/status words, setpoints, actuals | Position, velocity, preset | Command/response blocks |
| Acyclic use | Parameter channel | Parameters, diagnostics | Large data transfer, configuration |
| Timing | Optionally isochronous | Optionally isochronous | Asynchronous |
| State model | Defined drive state machine | Simple operating state | Command handshake |
| Complexity | High | Medium | Medium |

### Common Pitfalls

- **Telegram mismatch:** configured telegram in the master differs from the drive's selected telegram (PNU 922), causing configuration faults.
- **Wrong normalisation:** reference speed not matching in controller and drive, so the actual speed differs from expectation.
- **State machine violations:** commanding Enable operation before the drive reaches the correct preceding state.
- **Encoder scaling errors:** total measuring range that does not divide the physical range, causing a jump at rollover.
- **Ident handshake misuse:** not toggling the command bit, or reading a response before the mirrored toggle matches.
- **Ignoring isochronous requirements:** exceeding the bus cycle budget in multi-axis clock-synchronous setups.

**Behavior may vary** by device firmware, profile version, and controller engineering tool; always consult the device documentation and GSD file.

### Conclusion

PROFIBUS profiles turn a generic transport into an interoperable application interface. PROFIdrive defines telegram structures, a state machine, a parameter channel, and optional isochronous control for drives. The Encoder Profile provides a unified position and velocity model with scaling and preset. The Ident Profile supplies a command/response interface for reading and writing identification carriers. Understanding each profile's data model, state handling, and GSD-based configuration is what allows reliable multi-vendor integration.

**Related Topics**

- PROFIdrive application classes in depth (AC1 to AC6)
- DP-V2 isochronous mode and slave-to-slave communication
- DP-V1 acyclic services (MS1/MS2 read/write record)
- GSD file structure and Ident_Number registration
- PROFIsafe and safety-related drive functions
- PROFINET equivalents of PROFIdrive, Encoder, and Ident
- Encoder scaling and multiturn range design
- RFID technology fundamentals (LF, HF, UHF) for Ident applications
- PI conformance testing and certification