## Reading Diagnostic LEDs and Fault Codes


### Overview and Scope

**Diagnostic LEDs** and **fault codes** are the first and fastest sources of information about the health of a PLC system. LEDs give an at-a-glance, physical indication of state at the device. Fault codes give a more specific, usually numeric or alphanumeric identification of what the device detected, and are available through the engineering software, an HMI, a web server, a display on the device, or a network diagnostic tool.

Used together, they allow a technician to answer four questions quickly:

1. **What is the state** of the device (running, stopped, faulted, waiting, communicating)?
2. **Where** is the problem (which module, channel, drive, network node, or program block)?
3. **What kind** of problem is it (power, hardware, configuration, communication, program, process)?
4. **What is the next test** to confirm the cause?

| Information source | Strength | Limitation |
| --- | --- | --- |
| Status LEDs on the device | Immediate, requires no laptop, visible during walkdowns | Limited detail, meaning varies by vendor and model, can be misread |
| Display or keypad on a drive or controller | Shows codes and values at the device | Limited text, may require menu navigation |
| Engineering software diagnostics | Detailed fault description, time stamps, history | Requires a laptop, access, and the correct software version |
| HMI or SCADA diagnostic screens | Available to operators and maintenance staff | Only shows what was configured |
| Web server and network management tools | Remote access, device lists, counters | Needs network access and security permission |
| Log files and fault buffers | History, sequence of events | Can be overwritten or cleared on restart |

**Key Points**

- **LED meaning is vendor-specific and model-specific.** Color, blink rate, and the combinations that indicate a state differ between manufacturers, product families, and even firmware versions. The manufacturer's manual for the exact device is the authority. The patterns in this topic are typical, not universal.
- **Never reset before recording.** A power cycle or fault acknowledgement can erase the evidence. Photograph the LEDs and capture the codes first.
- A code identifies **what the device detected**, which is not always the root cause. A drive overcurrent code is a symptom whose cause may be a jammed gearbox, a short in the cable, or a wrong parameter.
- Combine LED, code, history, and measurement. Any single indicator can mislead.
- **Safety first.** Observation of LEDs can usually be done safely with the panel closed or with appropriate PPE. Opening panels, resetting faults on machinery, and measuring require the site's electrical safety and lockout/tagout procedures.

### Fundamentals of LED Indication

#### Common Conventions

Industrial equipment commonly follows loose conventions, though there are many exceptions:

| Color | Typical meaning |
| --- | --- |
| Green | Normal, run, healthy, link established |
| Yellow or amber | Activity, warning, transitional state, or a data signal (depends on the device) |
| Red | Fault, error, stopped by an error, or an alarm condition |
| Blue | Configuration, identification, or a specific function (for example device identification or a maintenance request). Meaning varies by vendor |
| Off | No power, not active, or no signal (and sometimes "normal" for a fault LED) |
| Two-color (red/green) | Combines run and fault states in one indicator |

Many standards bodies and fieldbus organizations define LED behavior for their protocols (PROFINET, EtherNet/IP, EtherCAT, CANopen, and Modbus devices, for example), which promotes some consistency across vendors for network-related LEDs. Always verify against the device manual.

#### Blink Patterns

| Pattern | Typical appearance | Typical meaning |
| --- | --- | --- |
| Solid on | Continuous | Steady state (healthy or constant fault, depending on the LED) |
| Off | No light | Inactive or no power |
| Slow blink | About 1 flash per second (around 1 Hz) | Waiting, standby, initializing, or a minor condition |
| Fast blink | About 4 to 10 flashes per second | Active error, identification request, or a transient state |
| Flicker | Irregular rapid changes | Data activity (typical on network link LEDs) |
| Single flash | One flash then a long pause | A specific warning or status (for example, "one flash" per defined state) |
| Double flash | Two flashes then a long pause | Another specific state (commonly used for a different condition) |
| Triple flash | Three flashes then a long pause | Another specific state |
| Alternating | Two LEDs alternate | Special mode, for example firmware update or boot |

The blink frequency is related to the period $T$ of one cycle:

$$f = \frac{1}{T}$$

For example, a LED that turns on for 200 ms and off for 800 ms has a period of 1 s and a frequency of 1 Hz. Some standards define flash codes with exact timing (for example, a "single flash" as on for 200 ms and off for 1000 ms), so it is valuable to count the flashes over a few cycles and compare them with the manual instead of estimating by eye.

**Reading technique**

1. Watch for **at least three full cycles** before concluding what a pattern is.
2. Count the flashes in a group, and note the pause between groups.
3. Record the state of **all LEDs on the device**, not just the red one. A combination often means more than a single LED.
4. Note whether the LED is **steady** or **changing** over time (for example, a fault that flashes during start-up and then goes solid).
5. Photograph the panel or record a short video, because blinking patterns are hard to describe from memory.

### Typical LED Sets by Device Type

#### PLC CPU and Controller Modules

| LED name (typical) | Typical meaning |
| --- | --- |
| POWER (PWR) | Supply present and within range |
| RUN | Program executing in RUN mode |
| STOP | Controller in STOP or program mode |
| ERROR, FAULT, or SF (system fault) | Controller-level fault detected |
| BF (bus fault) | Fault on a fieldbus connection |
| MAINT (maintenance) | Maintenance required or requested |
| FORCE | One or more forces active |
| BATT (battery) | Backup battery weak or missing, or a memory problem |
| SD or memory card | Card present, in use, or faulted |
| COMM, LINK, ACT | Communication port status |

**Typical interpretations**

| Observed pattern | Possible meaning | Next step |
| --- | --- | --- |
| POWER off | No supply or a failed supply | Measure the supply voltage at the module, check fuses and breakers |
| POWER on, RUN off, STOP on, ERROR off | Controller in STOP mode deliberately or after a stop command | Check the mode switch, the engineering software, and the diagnostic log for the reason |
| RUN off, ERROR solid red | Controller in a fault state | Connect and read the fault code and diagnostic buffer |
| RUN blinking | Starting up, or in a transitional state (for example, memory initialization or mode change) | Wait for the start-up to finish, and check the manual if it persists |
| ERROR or SF blinking | A recoverable or minor fault (for example, a module fault or a diagnostic event) | Read the diagnostic buffer for the module and event |
| FORCE on | A force is active | Review and remove forces under procedure before production |
| BATT or battery LED on | Backup battery low | Plan a battery replacement as per the manual, and confirm the program and retentive data backup |
| All LEDs lit or cycling | Self-test or boot in progress, or a hardware fault if it never finishes | Allow the boot time, then consult the manual and the vendor |

#### Digital Input and Output Modules

| LED type | Typical meaning |
| --- | --- |
| One LED per channel (green or yellow) | Channel state: ON when the input has voltage or the output is commanded ON |
| Module status LED | Module healthy, faulted, or waiting for configuration |
| Fault LED per channel (on some modules) | Wire break, short circuit, overload on that channel |
| Field power LED | Field-side supply present |

**Important:** On many output modules, the channel LED reflects the **logic-side command** and does not prove that the output transistor or relay delivers voltage at the terminal. Always confirm by measurement at the field terminal. On many input modules, the LED reflects the signal at the input circuit, which is a good check that the field voltage reached the terminal.

| Observation | Possible meaning | Test |
| --- | --- | --- |
| Input LED off while the sensor is actuated | No signal at the terminal | Measure at the terminal, check the sensor supply and the wiring type |
| Input LED on while the sensor is not actuated | Short, leakage, wrong type, or a stuck sensor | Disconnect the field wire and observe the LED |
| Output LED on, device not operating | Blown fuse, open load wiring, failed channel, or a device problem | Measure at the terminal and at the device, and check the field supply |
| Output LED off while the program command is ON | Module fault, missing supply, or mapping or logic mismatch | Check module diagnostics, the field supply, and the online value of the output bit |
| Module fault LED on | Wire-break, overload, or module error | Read the module diagnostics for the channel |

#### Analog Modules

| LED or diagnostic | Typical meaning |
| --- | --- |
| Module OK or status | Module powered and configured |
| Channel fault (per channel on some modules) | Wire break, over-range, under-range, short circuit, or a missing loop supply |
| Configuration fault | Range or type setting does not match the hardware or the project |

Many analog modules report faults through diagnostic data and not through a clear LED, so check the module diagnostics in software. Under-range, over-range, and wire-break codes for 4 to 20 mA inputs are common. A loop current below roughly 3.6 mA usually indicates a wire break or dead transmitter, and a current above roughly 21 mA usually indicates an over-range or a fault [Inference: thresholds depend on the module and the NAMUR configuration].

#### Power Supplies

| Indicator | Typical meaning |
| --- | --- |
| DC OK LED (green) | Output voltage within the expected range |
| DC OK off | Output below the threshold, overloaded, short circuit, or input power lost |
| DC OK blinking | Overload or a limit condition (device-specific) |
| Relay "DC OK" contact | Remote monitoring signal (can be wired to a PLC input) |

A green LED does not guarantee the voltage is correct under load. Measure the voltage at the load terminals under normal operating load.

#### Network Port LEDs (Ethernet)

Most industrial Ethernet ports have two LEDs, often a **link** LED and an **activity** LED. These are common across vendors, but the colors differ:

| LED | Typical behavior | Meaning |
| --- | --- | --- |
| Link (steady) | On | A physical link is established with the partner |
| Link off | Off | No link: cable, connector, partner power, or port disabled |
| Activity | Flickering or flashing | Traffic is passing |
| Speed indication (on some ports) | Color or LED indicates 10, 100, or 1000 Mbit/s | The negotiated speed |
| Duplex or collision (older devices) | On or flashing | Full-duplex or collisions |

Link on with no activity can mean the physical link is fine, but no protocol traffic is flowing (wrong IP address, disabled communication, or a stopped partner). Link off means the first place to look is the cable and connector.

#### Fieldbus and Industrial Network LEDs

Fieldbus protocols define their own status indicators. The names below are typical for each family. Always consult the device documentation.

| Protocol family | Typical LEDs | Typical examples of meaning |
| --- | --- | --- |
| PROFINET | BF (bus fault), SF (system fault), MT or MAINT (maintenance), DIAG | BF on: no configuration or no data exchange with the controller. SF on: a diagnostic event is present on the device. Blinking (often used for identification): the device is being identified by the engineering tool |
| PROFIBUS | BF, SF, ON, RUN | BF on or flashing: no communication with the master or a wrong baud rate or address |
| EtherNet/IP | MS (module status), NS (network status) | MS green: device operational. MS flashing red: recoverable fault. MS solid red: unrecoverable fault. NS off: no IP address. NS flashing green: IP address configured, no connections. NS solid green: connected. NS flashing red: connection timeout. NS solid red: duplicate IP address |
| EtherCAT | RUN, ERR, L/A (link/activity) | RUN off: Init state. RUN blinking: Pre-Operational. RUN single flash: Safe-Operational. RUN on: Operational. ERR flashing or single or double flash: configuration, sync, or watchdog errors |
| CANopen | RUN, ERR | RUN single flash: Stopped. RUN blinking: Pre-operational. RUN on: Operational. ERR single flash: warning limit. ERR double flash: error control event (for example, heartbeat). ERR on: bus off |
| Modbus RTU/TCP devices | Often vendor-specific TX/RX or status | TX/RX flicker shows traffic. Check the manual for status LEDs |
| IO-Link | Port LED on the master | Green steady: communicating. Green flashing: not yet operational or in a startup state. Red: fault, no device, or a communication error (the mapping varies by master) |
| DeviceNet | MS, NS | Similar to the EtherNet/IP (CIP) family, with module and network status |
| Wireless links | Signal strength, link state | Vendor-specific |

**Example**

An EtherNet/IP remote I/O adapter shows MS solid green and NS flashing green. This pattern commonly means the device is healthy and has an IP address, but no controller has established a connection. The next checks are the controller's I/O configuration (IP address and module definition), whether the controller is in RUN, and the network path between them. If instead NS solid red appeared, a duplicate IP address on the network would be the first suspect.

**Example**

An EtherCAT slave has RUN single flash and ERR off. The slave is in the Safe-Operational state, and it is not yet in Operational. Possible causes include the master not completing the state transition, or a configuration or synchronization problem. Review the master's diagnostics and the state of the other slaves.

#### Drives (VFDs and Servo Amplifiers)

| Indicator | Typical meaning |
| --- | --- |
| READY or RDY | The drive is powered and ready |
| RUN | The drive is running or has a run command |
| FAULT or ERR (red) | A fault is active, and the drive has tripped or stopped |
| WARNING (yellow or amber) | An alarm or warning is active, and the drive continues to run |
| DC bus charge LED | DC link voltage is present, so hazardous voltage may remain after the power is removed |
| Display (7-segment or LCD) | Shows the fault code, the speed, or the status |
| STO status | Safe Torque Off is active or the safety circuit is open |
| Communication LEDs | Link or bus status of the integrated fieldbus interface |

**Safety note:** A **DC bus charge or high-voltage LED** that is lit means dangerous voltage can remain after the supply is removed. Wait for the discharge time stated by the manufacturer and verify with a suitable instrument before touching power terminals. A dark LED is not proof that the bus is discharged.

#### Safety Devices and Safety Controllers

| Indicator | Typical meaning |
| --- | --- |
| OSSD or output LED | Safety output state (ON means the outputs are enabled) |
| Input channel LEDs | State of each dual-channel input, and a **discrepancy** may be indicated by a mismatch between the two |
| Fault, error, or diagnostic LED, often with a blink code | A detected fault, with the number of flashes pointing to a defined cause |
| Reset required LED | The device is waiting for a reset or restart command |
| Muting or override LED | Muting is active |
| Alignment or signal strength display (light curtains) | Signal quality, useful for diagnosing alignment or contamination |

Safety devices commonly use **blink codes** that map a number of flashes to a documented cause (a wiring short, a discrepancy, an external fault, a configuration error). Use the device's table. Do not bypass or alter safety circuits to clear a fault. Find and correct the cause and follow the site's safety procedures for restoring the function.

#### Sensors and Field Devices

Many proximity switches, photo-eyes, and encoders have an output indicator LED and sometimes a stability or signal quality LED:

| LED | Typical meaning |
| --- | --- |
| Output LED (yellow) | Output state (ON when a target is detected for a normally open output, depending on the model) |
| Power or stability LED (green) | Powered, and the target or signal margin is adequate |
| Flashing LED | Marginal detection, short circuit, overload, or a diagnostic condition (varies) |

A flashing or dim stability LED on a photo-eye often indicates a marginal alignment or a dirty lens, and it is an early warning before intermittent faults appear.

### Fault Codes: Structure and Types

#### Where Fault Codes Appear

| Location | Notes |
| --- | --- |
| Engineering software (online diagnostics, diagnostic buffer, fault log) | Most complete descriptions, with time stamps and, often, a help reference |
| Controller or drive display | A short code, sometimes with a text message |
| HMI alarm lists and diagnostic screens | Depends on the configuration |
| Web server of the device | Convenient for remote read-out (observe the cybersecurity rules) |
| Network management tools and SNMP | Switch ports and network device status |
| Return values of communication or motion blocks | Error IDs available in the program, which should be logged or displayed |
| Program-generated alarms | Application-specific messages created by the programmer |

#### Typical Structure of Codes

Fault codes follow different schemes by vendor:

| Format | Example form | Notes |
| --- | --- | --- |
| Decimal number | `F0001`, `E-12`, `Fault 38` | Common on drives |
| Prefix plus number | `A` for alarm or warning, `F` for fault | Distinguishes severity classes |
| Hexadecimal | `16#8100`, `0x6320` | Typical for communication and device error codes, including CANopen emergency codes and EtherCAT or CIP status codes |
| Major and minor code pairs | Major fault type and minor code (for example, a family code plus a detail code) | Common on controllers: the pair identifies the category and the specific event |
| Event ID plus message text | Numeric ID with an explanatory text | Common in diagnostic buffers |
| Bit patterns in status or error words | Each bit represents one fault condition | Common in drive status words and diagnostic data |

**Decoding a bit-coded fault word**

A 16-bit fault word may use each bit for an independent condition. To test a bit $n$ in a value $W$, apply a mask:

$$\text{bit}_n = \left\lfloor \frac{W}{2^n} \right\rfloor \bmod 2$$

**Example**

A drive reports a fault word of `16#0204` (binary `0000 0010 0000 0100`). The set bits are bit 2 and bit 9. If the manual defines bit 2 as "overcurrent" and bit 9 as "overtemperature", both conditions were present. The lowest numbered or earliest recorded fault is often the initiating one, but the manual and the time stamps should confirm this.

```iecst
FUNCTION_BLOCK FB_DecodeFaultWord
VAR_INPUT
    wFault : WORD;            // Fault word read from the drive
END_VAR
VAR_OUTPUT
    bOvercurrent  : BOOL;     // Bit 2 in this example (defined by the drive manual)
    bOvervoltage  : BOOL;     // Bit 3
    bOvertemp     : BOOL;     // Bit 9
    bCommLoss     : BOOL;     // Bit 12
    bAnyFault     : BOOL;
END_VAR

bOvercurrent := (wFault AND 16#0004) <> 0;
bOvervoltage := (wFault AND 16#0008) <> 0;
bOvertemp    := (wFault AND 16#0200) <> 0;
bCommLoss    := (wFault AND 16#1000) <> 0;
bAnyFault    := (wFault <> 0);
END_FUNCTION_BLOCK
```

**Output**

For `wFault = 16#0204`, the block sets `bOvercurrent = TRUE`, `bOvertemp = TRUE`, and `bAnyFault = TRUE`, and leaves the others FALSE. The bit assignments here are examples. Use the actual definitions from the drive manual.

#### Severity Classes

Devices commonly classify events into severity levels, and the reaction of the device depends on the level:

| Class | Typical name | Typical behavior |
| --- | --- | --- |
| Information or event | Message, notice | Logged only |
| Warning or alarm | Alarm, warning (`A` codes) | The device continues, with an advisory for the operator |
| Minor or recoverable fault | Non-fatal fault | May stop a function or a task. Can be cleared and restarted |
| Major or critical fault | Major fault, unrecoverable | The controller or drive stops. Needs a reset and sometimes a power cycle or a repair |
| Hardware or fatal fault | Hardware failure | The device may need replacement |
| Safety fault | Safety-related error | Safe state is maintained until the cause is cleared and an acknowledgement is performed under the safety procedure |

#### Fault Categories and Typical Sources

| Category | Typical examples |
| --- | --- |
| Power | Under-voltage, supply loss, brown-out, battery low |
| Hardware | Module failure, internal fault, memory error, backplane or bus fault |
| Configuration | Mismatched module or parameter, wrong firmware, missing hardware, unsupported setting |
| Communication | Timeouts, connection loss, duplicate address, checksum or CRC errors, watchdog |
| Program | Divide by zero, array index out of range, invalid pointer, task overrun, watchdog timeout |
| I/O | Wire break, short circuit, over-range, under-range, overload |
| Drive and motor | Overcurrent, overvoltage, undervoltage, overtemperature, ground fault, encoder loss, motor overload |
| Process or application | Custom alarms (low level, high pressure, jam) generated by the program |
| Safety | Discrepancy, test pulse failure, safety address mismatch, reset required |

### Reading Controller Faults

Controller faults fall into two broad groups: **hardware or system faults** from the firmware, and **program faults** caused by logic or data errors.

#### Typical Controller Diagnostic Information

| Item | What it provides |
| --- | --- |
| Diagnostic or fault buffer | Chronological list of events with time stamps, event IDs, and descriptions |
| Fault code (major and minor) | Category and detail of the fault that stopped the controller |
| Fault location | The program block, routine, instruction, or I/O module concerned |
| Power-up or restart reason | Whether the controller restarted because of power loss, a watchdog, a manual command, or a fault |
| Task and scan statistics | Watchdog events, overruns, maximum scan time |
| Module status | Presence, identity, and health of each module |
| Memory status | Free memory, corruption, memory card state |
| Time and date status | Whether the real-time clock is valid, because time stamps depend on it |

#### Procedure for a Faulted Controller

```mermaid
flowchart TD
    A[Controller shows fault or STOP] --> B[Photograph LED states]
    B --> C[Go online without changing the program]
    C --> D[Read fault code, location, and diagnostic buffer]
    D --> E{Fault type}
    E -- Power or hardware --> F[Check supply, modules, backplane, and memory]
    E -- Configuration --> G[Compare hardware configuration with installed modules]
    E -- Communication --> H[Check network and connections]
    E -- Program --> I[Locate the instruction, review data and conditions]
    E -- Watchdog or overrun --> J[Review task load and scan time]
    F --> K[Correct and test]
    G --> K
    H --> K
    I --> K
    J --> K
    K --> L[Clear fault under procedure and restart]
    L --> M[Verify operation and record findings]
```

1. **Record before acting.** Photograph the LEDs. Note the mode switch position.
2. **Go online** with the engineering software, preferably with a method that does not change the controller state. Avoid a download until the cause is understood.
3. **Read the fault information.** Capture the fault code, the location, the time stamp, and the surrounding events in the diagnostic buffer.
4. **Check the context.** Was there a power event, a recent download, a mode change, an I/O module replacement, or a network change?
5. **Interpret the fault** using the manufacturer's documentation for the exact code.
6. **Test the suspected cause** (measure the supply, inspect the module, review the data at the faulted instruction).
7. **Correct the cause** under change control.
8. **Clear the fault** (if the controller requires it) and restart under the site's procedure. Ensure the machine is safe to start.
9. **Verify** the operation and record the root cause.

#### Typical Program Fault Examples

| Fault type | Typical cause | Typical investigation |
| --- | --- | --- |
| Watchdog timeout or task overrun | A task did not finish in its allowed time (an infinite loop, an overly heavy calculation, or a communication stall) | Review the scan time trend, the task configuration, and any loop or heavy instruction near the fault location |
| Divide by zero or arithmetic overflow | A divisor of zero or a value out of range | Check the data feeding the calculation (scaling parameters, uninitialized values) and add protection |
| Array index out of range | An index beyond the array length | Find the index source, add a range check |
| Invalid pointer or reference | A reference to an unavailable or uninitialized object | Review the initialization and the conditions under which the reference is used |
| Stack or memory exhaustion | Deep recursion, large local variables, memory leak in dynamic memory use | Review memory use and the structure of the program |
| Missing or mismatched I/O module | The configured module differs from the installed one | Compare the hardware configuration with the installed modules |
| Invalid instruction parameters | An out-of-range parameter for a function block | Check the parameter values at the fault location |
| Firmware or version conflict | An incompatible module or project version | Check the firmware versions and the compatibility tables |

**Example: protecting a division**

```iecst
// Avoid a divide-by-zero fault when the divisor comes from a scaling parameter
VAR
    rSpanRaw   : REAL;     // Raw span (could be zero if the parameter is not initialized)
    rValueRaw  : REAL;
    rResult    : REAL;
    bScaleFault : BOOL;
END_VAR

IF ABS(rSpanRaw) > 0.000001 THEN
    rResult := rValueRaw / rSpanRaw;
    bScaleFault := FALSE;
ELSE
    rResult := 0.0;
    bScaleFault := TRUE;    // Raises an application alarm: scaling span is invalid
END_IF;
```

Handling the invalid state in the program converts a possible controller fault into a clear application alarm that identifies the cause.

**Example: range-checked array access**

```iecst
VAR
    aRecipe : ARRAY[0..49] OF REAL;
    iIndex  : INT;
    rValue  : REAL;
    bIndexFault : BOOL;
END_VAR

IF iIndex >= 0 AND iIndex <= 49 THEN
    rValue := aRecipe[iIndex];
    bIndexFault := FALSE;
ELSE
    rValue := 0.0;
    bIndexFault := TRUE;    // Alarm: recipe index out of range
END_IF;
```

### Reading Drive Faults

Drive fault codes are among the most frequently used by maintenance staff. They are also the best examples of how the same symptom has several causes.

#### What to Record at the Drive

| Item | Why it matters |
| --- | --- |
| Fault code and text | Identifies the trip reason |
| Fault history (last several faults) | Shows repeated events and the earliest fault |
| Operating values at the trip (output current, DC bus voltage, frequency, temperature, torque) | Shows the conditions at the moment of the fault |
| Status of the digital inputs and the control word | Confirms the commanded state |
| Run and operating hours, number of starts | Context for wear-related faults |
| Warning flags before the trip | Indicates a developing problem |

#### Common Drive Faults, Causes, and Checks

| Fault type | Typical causes | Typical checks |
| --- | --- | --- |
| Overcurrent or short circuit | Jammed or overloaded mechanics, short in the motor or cable, wrong motor data, acceleration too fast, damaged output stage | Turn the shaft by hand with the power locked out, test the insulation (with the drive disconnected), review the parameters and ramps |
| Ground fault | Insulation failure in the motor or cable, moisture, long cable capacitance | Disconnect the motor and test the insulation, inspect the cable and the terminal box |
| Overvoltage (DC bus) | Regenerative energy during deceleration, supply overvoltage, braking resistor missing or failed | Lengthen the deceleration, check the braking resistor and chopper, measure the line voltage |
| Undervoltage | Supply sag, a phase missing, loose input connection, pre-charge problem | Measure the three-phase voltage at the drive, check the input fuses and contactors |
| Phase loss (input or output) | Blown fuse, loose terminal, motor open winding | Check the phase voltages and the motor winding resistances |
| Overtemperature (drive) | Blocked ventilation, failed fan, high ambient, excessive carrier frequency, overload | Check the fans, the filters, the heat sink, and the load |
| Motor overload or thermal trip | Sustained overload, wrong motor current setting, poor cooling at low speed, failed thermistor circuit | Check the load, the parameter for the motor rated current, and the sensor wiring |
| Encoder or feedback fault | Cable damage, loose connector, interference, wrong parameter or type | Check the connector and shield, the supply to the encoder, and the settings |
| Communication loss | Network cable or switch fault, controller stopped, loss-action parameter set to trip | Check the network LEDs, the controller state, and the timeout settings |
| Safe Torque Off active | Safety circuit open (E-stop, guard), or an STO wiring fault | Check the safety chain and the STO inputs under the safety procedure |
| Parameter or configuration error | Inconsistent parameter combination, incompatible option module | Review the recently changed parameters, restore a known-good parameter set |
| External fault input | A wired external trip signal activated (for example a thermal switch, a pressure switch) | Identify the external device that sent the trip |

Because a trip is stored with the operating conditions, interpretation of those values often identifies the cause:

| Drive values at trip | Possible interpretation |
| --- | --- |
| Very high current within the first second of start | Short circuit, locked rotor, wrong motor data, or a mechanical jam |
| Current rising gradually over time until trip | Increasing mechanical load, bearing wear, or a process change |
| DC bus voltage rising during deceleration | Regeneration without enough braking capacity |
| Low DC bus voltage at the trip | Supply problem or a phase issue |
| Fault only at high ambient temperature | Cooling insufficient, clogged filters, or fan problem |

**Fault reset behavior.** Some faults can be reset immediately, while others (for example overtemperature, ground fault, or hardware faults) require the cause to be removed or conditions to be restored first. Repeated resets on a drive that trips on overcurrent or ground fault can damage the drive or the motor. Find the cause before restarting. Auto-reset functions should be used with caution and according to the application and safety assessment.

### Reading Communication Fault Codes

Communication diagnostics combine LEDs, device status, and error codes in the controller.

#### Typical Layers and Checks

| Layer | What to check | Tools and indicators |
| --- | --- | --- |
| Physical | Cable, connector, power of the partner, link LED | Link and activity LEDs, cable tester |
| Data link | Switch port status, VLAN, duplex, CRC errors, topology | Switch diagnostics, port counters |
| Network and addressing | IP address, subnet, device name, duplicate addresses | Ping, network scanner, the engineering tool's device list |
| Protocol and connection | Connection status, timeouts, configuration, update rate | Controller connection diagnostics, device status codes |
| Application | Data mapping, scaling, data validity | Watch tables, HMI diagnostics |

Many protocols supply **status or error codes** for connections and devices. In EtherNet/IP and CIP-based systems, for example, a connection fault is reported with a general status code and an extended status code. In PROFINET, diagnostic alarms report a channel error type per channel. In CANopen, emergency messages include an error code and an error register. EtherCAT slaves report an AL status code when a state change fails. The exact tables are in the protocol and device documentation.

**Example**

A controller reports a connection timeout to a remote I/O adapter. The adapter shows NS flashing red, and the switch port shows an increasing CRC error counter. Combined, these point toward a physical-layer problem (a damaged cable, a poor connector, or noise). The next steps are to replace or test the cable, check the shield and routing, and observe whether the error counter stops increasing.

**Error counters.** A counter that increases continuously is a stronger indicator of an active problem than a counter that shows a number from the past. Note the value, wait a defined time, and read it again, so the rate of increase is known:

$$\text{Error rate} = \frac{\Delta N_{errors}}{\Delta t}$$

For example, an increase from 120 to 480 CRC errors in 60 s is $\frac{360}{60} = 6$ errors per second, which indicates an active physical fault, while an unchanging counter of 480 indicates a past event.

### Interpreting Combinations of Indicators

Single indicators can mislead. Combine them into a consistent picture.

**Example**

| Observation | Interpretation | Action |
| --- | --- | --- |
| CPU POWER on, RUN off, ERROR off, STOP on | The controller was put in STOP (by a command, a mode switch, or a stop instruction) | Read the diagnostic buffer for the reason before returning it to RUN |
| CPU ERROR on, a module's fault LED on | Module-level fault is the probable cause of the controller fault | Read the module diagnostics for the channel and the error type |
| Link LED on, NS flashing green | Network OK but no connection from the controller | Check the controller's configuration and the mode |
| Input LED on, but the PLC bit is off | Wiring correct to the module, so check the addressing, the module configuration, and the program | Compare the I/O mapping and look at the online value |
| Output bit on, LED off | Module not driving, or a configuration issue | Check the module fault status, field supply, and the module parameters |
| Drive READY off, STO status active | Safety circuit has removed torque enabling | Check the safety chain, do not bypass |

**Triage by tree**

```mermaid
flowchart TD
    A[Device not working] --> B{POWER LED on?}
    B -- No --> C[Check supply, fuse, breaker, connections]
    B -- Yes --> D{Any red or fault indicator?}
    D -- No --> E{Communication LEDs normal?}
    D -- Yes --> F[Read the fault code and history]
    E -- No --> G[Check cable, address, configuration, partner state]
    E -- Yes --> H[Check program logic, parameters, field devices, mechanics]
    F --> I[Look up the code in the manual and test the likely causes]
```

### Fault History, Time Stamps, and Sequence

The **order** of events often matters more than any single code.

- **First-out analysis.** When a fault causes consequential faults (for example, a power dip causing many device and network alarms), the earliest event is typically the initiating one. Sort the log by time.
- **Time validity.** If the real-time clock was not set or was reset (battery failure, no time synchronization), time stamps can be wrong or inconsistent between devices. Check the time source before relying on cross-device sequences.
- **Time resolution.** A controller diagnostic buffer may have a resolution of milliseconds, while an HMI alarm log may be in seconds, so the apparent order of near-simultaneous events can differ.
- **Buffer size.** Diagnostic buffers are limited in length and can be overwritten, so older events may be lost in a fault avalanche.
- **Cleared on restart.** Some logs are volatile and are cleared by a power cycle, a memory reset, or a download.
- **Cascade effect.** A device fault can produce a cascade of alarms in the process. Distinguish the cause from the effects.

**Example**

| Time | Source | Event |
| --- | --- | --- |
| 14:02:11.348 | Power monitor | Supply voltage dip |
| 14:02:11.412 | Remote I/O 3 | Module supply fault |
| 14:02:11.500 | PLC | Connection to remote I/O 3 lost |
| 14:02:11.620 | Drive VFD-07 | Undervoltage |
| 14:02:12.004 | HMI | Eleven process alarms |

The earliest event is the supply voltage dip. Investigating the drive or the HMI alarms first would miss the root cause. The correct line of enquiry is the power quality and the upstream supply.

### Fault Reset and Acknowledgement

| Concept | Description |
| --- | --- |
| **Acknowledge** | Confirms that a person has seen the alarm. It does not necessarily remove the cause or reset the device |
| **Reset** | Commands the device to clear a latched fault and attempt to resume. It succeeds only if the cause has been removed |
| **Auto-reset** | The device restarts itself after a delay. It is used for transient conditions but can hide recurring faults and create hazards |
| **Power cycle** | Removes the power to clear the fault. It can erase the evidence and is a last resort |
| **Safety reset** | A deliberate, monitored reset of a safety function after the cause has been corrected, following the site's procedure |

Guidelines:

- Record the fault, then reset **once**. If the fault returns immediately, the cause is still present, and repeated resets only add stress.
- Do not repeatedly reset a drive tripping on overcurrent or ground fault.
- Do not bypass safety functions to clear a safety fault.
- Check that it is **safe to restart** before resetting: the area clear, no stored energy, no unexpected motion on restart.
- After a reset, **verify** the device state with the LEDs and the software and confirm that the condition has genuinely been cleared.

### Building Diagnostics into the Application

A good program turns raw codes into meaningful, actionable information for operators and maintenance staff.

| Practice | Benefit |
| --- | --- |
| Read the system diagnostics (module status, device health, connection status) into the program and display them on the HMI | Faults are visible without a laptop |
| Convert error codes to **plain-language messages** with cause and action | Shorter diagnosis time |
| Record **first-out** and time-stamped events | Identifies the initiating fault |
| Log the error IDs returned by motion, communication, and file blocks | Many blocks fail silently if the error output is not evaluated |
| Provide **fault counters and last-fault values** for repeated events | Shows trends |
| Provide a **device health overview screen** (network map, drive status, module status) | Quick orientation |
| Keep an **alarm philosophy** (priority, grouping, suppression of consequential alarms) | Avoids alarm floods |
| Add **watchdog and heartbeat** monitoring of key devices | Detects silent failures |

**Example: Plain-language fault text from a code**

```iecst
FUNCTION FC_DriveFaultText : STRING[64]
VAR_INPUT
    iCode : INT;     // Drive fault code (the mapping must come from the drive manual)
END_VAR

CASE iCode OF
    0:   FC_DriveFaultText := 'No fault';
    1:   FC_DriveFaultText := 'Overcurrent: check load, cable, and motor';
    2:   FC_DriveFaultText := 'DC bus overvoltage: check ramp and braking';
    3:   FC_DriveFaultText := 'DC bus undervoltage: check supply';
    7:   FC_DriveFaultText := 'Drive overtemperature: check fan and filter';
    12:  FC_DriveFaultText := 'Communication loss: check network and PLC state';
ELSE
    FC_DriveFaultText := 'Unknown code: see the drive manual';
END_CASE;
END_FUNCTION
```

The code numbers above are examples. The real numbers and meanings depend on the drive manufacturer and model.

**Example: Evaluating the error output of a communication block**

```iecst
VAR
    fbRead      : MB_Read;        // Placeholder for a vendor communication block
    bError      : BOOL;
    iErrorID    : DINT;
    iLastError  : DINT;
    uiErrorCount: UDINT;
    fbErrTrig   : R_TRIG;
END_VAR

bError   := fbRead.Error;
iErrorID := fbRead.ErrorID;

fbErrTrig(CLK := bError);
IF fbErrTrig.Q THEN
    iLastError   := iErrorID;                 // Keep the last error for the HMI
    uiErrorCount := uiErrorCount + 1;         // Count occurrences
END_IF;
```

Evaluating and storing the error output gives the maintenance team the error code and the frequency of the problem without needing an online connection at the moment of the failure.

### Documentation and Reference Materials

Keep the following within reach of maintenance staff:

| Item | Purpose |
| --- | --- |
| Manufacturer manuals and diagnostic guides for each device family | Authoritative LED and code tables |
| A site **LED and fault code quick reference** for common devices | Fast interpretation |
| Drawings, I/O lists, and network diagrams | Locating the signal and the device |
| Fault and alarm guide for the machine | Cause and action for application alarms |
| Lists of firmware versions | LED or code meanings can change between versions |
| A log of past faults and fixes | Pattern recognition |
| Contacts for vendor support | Escalation |

Create a simple **fault code lookup** for the most common devices, in a form such as:

| Device | Indicator or code | Meaning | First check | Reference |
| --- | --- | --- | --- | --- |
| Drive VFD-07 | F0001 | Overcurrent | Jam, cable, motor data | Drive manual, fault table |
| Remote I/O RIO-03 | MS flashing red | Recoverable fault | Module configuration, supply | Adapter manual, LED table |
| Safety relay SR-02 | 3 flashes (red) | Per the relay manual | Check against the relay table | Safety relay manual |
| Switch SW-01 port 4 | Link off | No link | Cable, partner power | Switch manual |

### Common Pitfalls

**Key Points**

- Assuming LED colors and blink patterns mean the same on every product. Always consult the manual for the exact model.
- Resetting or power cycling before photographing LEDs and capturing codes.
- Treating the fault code as the root cause instead of the first clue.
- Relying on an output LED as proof that voltage reaches the load.
- Relying on a green power LED as proof that the supply is correct under load.
- Ignoring the warnings and alarms that precede a trip.
- Misreading a blink code by watching it for only a few seconds.
- Overlooking the fault history and the order of events, and chasing consequential alarms.
- Trusting time stamps when the clock was not synchronized.
- Repeatedly resetting a drive or a controller that returns to a fault.
- Bypassing a safety circuit, or forcing a signal, to make a fault disappear.
- Leaving active forces or forgetting that the FORCE LED is on.
- Not evaluating the error output of communication, motion, and file blocks in the program.
- Using documentation for a different firmware or hardware revision than the installed one.
- Not recording the findings, so the same fault is diagnosed from scratch next time.
- Touching power terminals because the display or LED is dark, without verifying the absence of voltage.

### Quick-Reference Procedure

1. **Make it safe.** Observe hazards and follow the site's rules.
2. **Look.** Photograph all LEDs and displays. Note the mode and any forces.
3. **Record.** Capture codes, the fault history, and operating values before any reset.
4. **Identify.** Look up the codes in the manual for the exact device and firmware.
5. **Correlate.** Combine the LEDs, codes, event order, and recent changes.
6. **Test.** Measure and check the most likely cause with the simplest, safest test.
7. **Correct.** Fix the root cause under change control.
8. **Reset once**, safely, and verify that the fault does not return.
9. **Document** the cause, the fix, and any lessons for the fault guide.

**Conclusion**

Diagnostic LEDs and fault codes provide a fast route from a symptom to the right area of investigation. LEDs show state at the device, and fault codes, histories, and operating values show what was detected, where, and when. Their value comes from careful reading: observing all indicators over several cycles, recording before resetting, using the manufacturer's tables for the exact model, correlating the event order, and confirming the suspected cause with a measurement. Programs that evaluate and present diagnostic information in plain language shorten diagnosis further. Indicator behavior, code meanings, and reset rules vary by manufacturer, product family, and firmware version, so always rely on the vendor documentation and the site's safety and change-control procedures.

**Related Topics**

- Systematic troubleshooting methodology
- PLC diagnostic buffer and fault log analysis
- Drive fault code interpretation and parameter checks
- Industrial network diagnostics (PROFINET, EtherNet/IP, EtherCAT, CANopen)
- Safety device diagnostics and blink codes
- Alarm management and first-out analysis
- Online monitoring, trace, and data logging
- Electrical measurement techniques for field troubleshooting
- Building diagnostic screens and fault guides on the HMI
- Preventive and predictive maintenance using diagnostic data
- Backup, restore, and firmware management