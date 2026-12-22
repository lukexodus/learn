## RTUs, PLCs, and Telemetry


### Overview

In a SCADA system, **field controllers** gather process data, execute local control and protection logic, and exchange information with a supervisory master station. The two principal device families are the **PLC (Programmable Logic Controller)** and the **RTU (Remote Terminal Unit)**. **Telemetry** is the measurement and transmission of data from remote or distributed points to a central location, together with the return path for remote commands. It covers the communication media, protocols, scheduling methods, and data-handling features that move values between field devices and the master.

Several related terms are used throughout this reference:

- **PLC**: a ruggedized industrial controller that executes control logic in a repeating scan cycle (read inputs, execute program, write outputs, service communications).
- **RTU**: a field device, typically at a remote or unattended site, that acquires I/O, may run local logic, and communicates with a master over wide-area links, usually with event buffering and time-stamping.
- **PAC (Programmable Automation Controller)**: a controller that blends PLC-style determinism with PC-style data handling and communication.
- **IED (Intelligent Electronic Device)**: a microprocessor-based device (common in electrical systems) such as a protection relay or meter that exposes data and control points over a protocol.
- **Master station**: the supervisory server or front-end that polls or receives data from field devices.
- **Outstation / slave / server**: the field-side endpoint of a SCADA protocol (terminology differs by protocol).
- **Point**: a single data item, such as an analog input, a binary status, a counter, or a control output.
- **Telemetry link**: the communication path between a field device and the master.
- **Store-and-forward**: buffering of timestamped data in the field device during a communication outage, with later transmission.
- **Report by exception (RBE)**: sending data only when a value changes beyond a deadband or an event occurs.
- **SOE (Sequence of Events)**: time-ordered records of discrete state changes with source timestamps.
- **Scan time**: the duration of one complete PLC program cycle.
- **Deadband**: the change a value must exceed before it is reported or logged.

**Key Points**

- Selecting between a PLC and an RTU is not a matter of brand. It depends on the **site environment, communication links, power availability, required protocols, data-buffering needs, and the amount and speed of local control**. Many modern devices blur the distinction.
- Local controllers must keep the process **safe and stable without the master**. Control and protective logic belong in the field device, while the master supervises.
- Telemetry design is a trade-off among **bandwidth, latency, reliability, cost, and security**. The weakest link usually limits overall performance.
- Safety functions must be implemented in safety-rated logic and hardwired protection, independent of telemetry and SCADA.
- Many legacy field protocols provide no authentication or encryption. Security must be provided by the network design and, where available, by secured protocol options (ISA/IEC 62443 and NIST SP 800-82 provide guidance).
- Device capabilities, protocol features, and configuration procedures vary by vendor, model, and firmware version. Verify against the documentation of the specific product.

### Role of Field Controllers in SCADA

```mermaid
flowchart LR
    A["Sensors and Actuators"] --> B["I/O Modules: AI, AO, DI, DO, Counters"]
    B --> C["PLC / RTU: Scaling, local logic, alarming, buffering"]
    C --> D["Communication Module: Serial, Ethernet, Radio, Cellular"]
    D --> E["Telemetry Link: LAN or WAN"]
    E --> F["Master Station: Front-end and SCADA server"]
    F -->|"Supervisory commands"| E
    E --> D
    D --> C
    C --> B
```

| Function | Description |
| --- | --- |
| Data acquisition | Read analog and discrete inputs, counters, and smart-device data |
| Scaling and conditioning | Convert raw counts to engineering units, filter noise, apply deadbands |
| Local control | Execute interlocks, sequences, regulatory loops, and fallback logic |
| Local alarming | Detect abnormal conditions and time-stamp them at the source |
| Data buffering | Hold events and values during communication loss |
| Communication | Respond to polls or send unsolicited reports, and receive commands |
| Command execution | Validate and execute supervisory commands subject to permissives |
| Diagnostics | Monitor power, battery, communication quality, and internal health |
| Time keeping | Maintain a synchronized clock for source timestamps |

### Programmable Logic Controllers (PLCs)

A PLC executes a user program cyclically. A simplified scan model is:

1. Read all inputs into an input image.
2. Execute the program using the input image.
3. Write the output image to the outputs.
4. Service communications and diagnostics.

The scan time can be approximated as:

$$T_{scan} \approx T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ is input update time, $T_{prog}$ is program execution time, $T_{out}$ is output update time, and $T_{comm}$ is communication servicing time. For example, with 2 ms for inputs, 8 ms for the program, 2 ms for outputs, and 3 ms for communications, $T_{scan} \approx 15$ ms. Actual behavior depends on the controller architecture, task configuration, and whether communication runs in a separate task or time slice.

#### PLC Characteristics

| Characteristic | Typical Detail |
| --- | --- |
| Deployment | Plant areas, process units, machines, large stations on reliable local networks |
| I/O capacity | Small compact units to thousands of points with expansion racks or remote I/O |
| Programming | IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) |
| Determinism | Scan-based, with periodic or event tasks on many platforms |
| Communications | Ethernet-based industrial protocols, fieldbuses, serial, and OPC UA on many models |
| Redundancy | Redundant CPU and network options on high-availability models |
| Environment | Industrial-rated, but often installed in climate-controlled panels |
| Typical protocols to SCADA | Vendor Ethernet protocols, Modbus TCP, OPC UA, and DNP3 or IEC 60870-5-104 on some models |

#### PLC Strengths and Limits for Remote Telemetry

| Aspect | Consideration |
| --- | --- |
| Strength | Rich logic, large I/O, strong local control and sequencing |
| Strength | Wide availability of engineering tools and skills |
| Limit | Some models lack native store-and-forward or event-buffered protocols, so additional logic or modules may be needed |
| Limit | Power draw can be high for solar or battery sites |
| Limit | Not all models support wide-area protocols or low-bandwidth communication modes |

### Remote Terminal Units (RTUs)

An RTU is optimized for **remote, often unattended sites** with limited power, harsh environments, and low-bandwidth links.

#### RTU Characteristics

| Characteristic | Typical Detail |
| --- | --- |
| Deployment | Pump stations, wellheads, pipeline valves, substations, reservoirs, tank farms |
| I/O capacity | Small to medium, often modular |
| Power | Low-power designs, wide DC input range, solar and battery operation |
| Environment | Extended temperature, humidity, vibration, surge, and lightning protection |
| Communications | Radio, cellular, satellite, serial, Ethernet, with multiple ports and protocols |
| Protocol support | DNP3, IEC 60870-5-101/104, Modbus, and often IEC 61850 or OPC UA on newer models |
| Data handling | Event buffering, source time-stamping, SOE, deadbands, store-and-forward |
| Local logic | Often IEC 61131-3 or vendor logic, with varying capability |
| Remote management | Configuration, diagnostics, and firmware update over the telemetry link |
| Sleep/low-power modes | Reduce consumption on battery-powered sites |

#### Power Budget for Remote Sites

A solar or battery site requires a power budget. The average load current is:

$$I_{avg} = \frac{\sum_i I_i \times d_i}{1}$$

where $I_i$ is the current of load $i$ and $d_i$ is its duty cycle (fraction of time on, between 0 and 1). Battery capacity needed for an autonomy period is:

$$C_{batt} = \frac{I_{avg} \times t_{aut}}{DoD \times \eta}$$

where $t_{aut}$ is the required autonomy in hours, $DoD$ is the allowed depth of discharge (as a fraction), and $\eta$ is a derating factor for temperature and aging.

**Example:** an RTU draws 0.15 A continuously, a radio draws 0.05 A average (duty-cycled), and sensors draw 0.10 A, for $I_{avg} = 0.30$ A. For 72 hours of autonomy with $DoD = 0.5$ and $\eta = 0.8$:

$$C_{batt} = \frac{0.30 \times 72}{0.5 \times 0.8} = \frac{21.6}{0.4} = 54 \text{ Ah}$$

Solar panel sizing, charge controller selection, and seasonal solar availability are additional design steps and are site-specific [Inference: the derating factors shown are illustrative, so use manufacturer data for real designs].

### PLC vs RTU vs IED: Comparison

| Attribute | PLC | RTU | IED |
| --- | --- | --- | --- |
| Primary purpose | Process and machine control | Remote data acquisition and control | Protection, metering, and control of electrical equipment |
| Typical site | Plant, station with good infrastructure | Remote or unattended | Substations and electrical gear |
| Communication focus | Local Ethernet and fieldbus | WAN, low-bandwidth, multi-protocol | Substation protocols (IEC 61850, DNP3) |
| Event buffering / SOE | Varies by model | Common feature | Common feature |
| Power consumption | Moderate | Often low | Low to moderate |
| Local logic richness | Very high | Moderate to high | Function-specific |
| I/O scalability | Very high | Moderate | Fixed, device-specific |
| Remote diagnostics | Model dependent | Typically strong | Typically strong |
| Environmental hardening | Industrial | Rugged, extended range | Substation-rated |

**Selection guidance**

| Situation | Often Suitable |
| --- | --- |
| Complex control with many I/O on a reliable network | PLC |
| Distant, unattended site with cellular or radio and solar power | RTU or a low-power PLC with suitable communication |
| Electrical protection and metering | IED |
| Hybrid site needing complex logic and WAN protocols | PLC or PAC with DNP3/IEC 60870-5 support, or an RTU with advanced logic |
| Many small sites with similar needs | A standardized RTU or compact controller to simplify spares and training |

Whether a given product supports a feature (for example, DNP3 event buffering or secure authentication) must be confirmed for the exact model and firmware.

### Point Types and Data Model

SCADA protocols classify field data by point type.

| Point Type | Description | Examples |
| --- | --- | --- |
| Analog input (AI) | Measured continuous value | Level, flow, pressure, temperature |
| Binary/digital input (DI) | On/off status | Pump running, door open, alarm contact |
| Counter / accumulator | Totalized value | Flow total, energy, run hours |
| Analog output (AO) | Setpoint or analog command | Valve position, speed reference |
| Binary/digital output (DO) | On/off command | Start, stop, open, close |
| Double-point status | Two bits representing four states (for example, intermediate, off, on, indeterminate) | Breaker or valve position |
| Strings / blocks | Text or structured data | Device identification |

**Each reported value should carry:**

| Attribute | Purpose |
| --- | --- |
| Value | The measurement or state |
| Quality | Good, bad, offline, restart, over-range, and so on, as the protocol defines |
| Timestamp | Source time where available, so event order is preserved |
| Point identity | Index or address to map to a tag |

**Analog scaling.** A linear analog input is converted to engineering units by:

$$x = x_{min} + \frac{I - I_{min}}{I_{max} - I_{min}} \times (x_{max} - x_{min})$$

For a 4–20 mA pressure transmitter spanning 0–10 bar, an input of 12 mA gives $x = 0 + \frac{12-4}{20-4} \times 10 = 5.0$ bar. A signal below about 4 mA (for example, 3.5 mA) usually indicates a wire break or instrument fault, with the exact threshold set by the instrument and project standard.

**Deadband (exception reporting).** A change in an analog value is reported when:

$$|x_{new} - x_{last\_reported}| \geq \delta$$

where $\delta$ is the deadband. For example, with a level deadband of 0.5 percent of span and a last reported value of 50.0 percent, the next report occurs when the level reaches 50.5 percent or 49.5 percent. A very small deadband increases traffic from noise, and a very large one hides meaningful change.

### Local Control and Autonomy

Field devices must behave correctly when telemetry fails.

| Principle | Implementation |
| --- | --- |
| Control logic resides locally | Interlocks, permissives, and sequences run in the PLC/RTU |
| Defined communication-loss behavior | Specify hold last state, move to safe state, or run a local mode |
| Watchdog supervision | Detect loss of the master or of a heartbeat |
| Local override | Provide a local/remote selector and local manual operation where required |
| Local priority | A person at the equipment can take control, and remote commands are rejected in local mode |
| Power-fail behavior | Define restart state, retained values, and automatic or manual restart after power return |
| Time loss | Define behavior if the clock is unsynchronized |

**Example: Local/Remote Command Gate (IEC 61131-3 Structured Text)**

A remote command from the master is accepted only when the device is in Remote mode, permissives are satisfied, and the master communication is healthy. The logic is illustrative, and the required behavior comes from the process and safety design.

```iecst
FUNCTION_BLOCK FB_RemoteStartGate
VAR_INPUT
    iRemoteSel   : BOOL;    // TRUE = selector in Remote
    iMasterOk    : BOOL;    // TRUE while master heartbeat is valid
    iPermissive  : BOOL;    // process permissives satisfied
    iTrip        : BOOL;    // TRUE = trip or interlock active
    iReqStart    : BOOL;    // momentary start request from the master
    iReqStop     : BOOL;    // momentary stop request from the master
    iLocalStart  : BOOL;    // local pushbutton start
    iLocalStop   : BOOL;    // local pushbutton stop
END_VAR
VAR_OUTPUT
    qRun         : BOOL;
    qRejected    : BOOL;    // TRUE for one scan when a remote start is refused
    qReason      : INT;     // 0 none, 1 local mode, 2 master lost, 3 permissive, 4 trip
END_VAR
VAR
    xRun         : BOOL;
    rtReq        : R_TRIG;
END_VAR

rtReq(CLK := iReqStart);
qRejected := FALSE;
qReason   := 0;

// Stop and trip always take priority
IF iTrip OR iLocalStop OR (iRemoteSel AND iReqStop) THEN
    xRun := FALSE;
END_IF;

// Local start
IF NOT iRemoteSel AND iLocalStart AND iPermissive AND NOT iTrip THEN
    xRun := TRUE;
END_IF;

// Remote start with explicit rejection reasons
IF rtReq.Q THEN
    IF NOT iRemoteSel THEN
        qRejected := TRUE; qReason := 1;
    ELSIF NOT iMasterOk THEN
        qRejected := TRUE; qReason := 2;
    ELSIF NOT iPermissive THEN
        qRejected := TRUE; qReason := 3;
    ELSIF iTrip THEN
        qRejected := TRUE; qReason := 4;
    ELSE
        xRun := TRUE;
    END_IF;
END_IF;

qRun := xRun;
```

**Output**

A remote start request in Local mode is rejected with reason 1, with the master lost with reason 2, with permissives unmet with reason 3, and during a trip with reason 4. Otherwise the run state is set. A stop request or trip clears the run state immediately. The reason code can be reported to the master as a status point so the operator sees why a command was refused. Note that the interlock logic here is a supervisory-level pattern and does not replace hardwired or safety-rated protection.

### Telemetry Communication Media

| Medium | Typical Use | Bandwidth | Latency | Considerations |
| --- | --- | --- | --- | --- |
| Wired Ethernet (copper/fiber) | Plant and site networks | High | Low | Segmentation, managed switches, distance limits for copper |
| Serial (RS-232/RS-485) | Legacy devices, multi-drop radio or modem links | Low | Moderate (sequential) | Baud rate, polling time, cable length limits |
| Licensed narrowband radio | Remote sites, private network | Low to moderate | Low to moderate | Line of sight, license, interference control |
| Unlicensed radio (ISM bands) | Short or medium range sites | Low to moderate | Variable | Interference, security, regulatory limits |
| Spread-spectrum / mesh radio | Distributed sites with relays | Low to moderate | Variable with hops | Routing, hop count, capacity |
| Cellular (LTE, 5G, private LTE) | Wide-area remote sites | Moderate to high | Variable | Carrier dependency, coverage, secure tunnel and private APN |
| Satellite | Very remote locations | Low to moderate | High | Latency and cost, weather effects |
| Microwave backbone | Links between major sites | High | Low | Line of sight and link budget |
| Leased line / fiber WAN | Dedicated critical links | Moderate to high | Low | Cost and provisioning time |
| Dial-up/PSTN | Legacy | Very low | High | Largely obsolete |

**Key Points**

- Media choice is driven by geography, power, availability requirements, and cost. Many designs combine a **primary and a backup path** (for example, fiber plus cellular, or cellular plus radio).
- Shared media (multi-drop radio, cellular with many devices) require careful polling and exception design to avoid collisions and overload.

### Link Budget and Radio Considerations

For radio and microwave links, a **link budget** confirms that the received signal is strong enough.

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{other}$$

where $P_{rx}$ is the received power (dBm), $P_{tx}$ is the transmitter power (dBm), $G_{tx}$ and $G_{rx}$ are antenna gains (dBi), $L_{path}$ is the path loss (dB), and $L_{other}$ covers cable, connector, and miscellaneous losses (dB). Free-space path loss is:

$$L_{fs} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

where $d_{km}$ is the distance in kilometers and $f_{MHz}$ is the frequency in megahertz.

**Example:** a link over 10 km at 450 MHz has $L_{fs} = 20\log_{10}(10) + 20\log_{10}(450) + 32.44 = 20 + 53.06 + 32.44 \approx 105.5$ dB. With $P_{tx} = 33$ dBm (about 2 W), $G_{tx} = G_{rx} = 9$ dBi, and $L_{other} = 4$ dB, $P_{rx} = 33 + 9 + 9 - 105.5 - 4 = -58.5$ dBm. Compared with a receiver sensitivity of, say, $-105$ dBm, this leaves a fade margin of about 46.5 dB. Real links also need terrain, obstruction, Fresnel zone, and weather analysis, and free-space loss is only a first approximation [Inference: real path loss is usually higher than free-space loss].

### Telemetry Protocols

| Protocol | Typical Domain | Key Features |
| --- | --- | --- |
| Modbus RTU/TCP | General | Simple register model, master-slave, no native timestamps or events, no built-in security |
| DNP3 | Water, electric, pipelines | Event classes, source timestamps, unsolicited reporting, integrity and event polls, optional secure authentication |
| IEC 60870-5-101/104 | Electric power | Time-tagged events, spontaneous reporting, serial (101) and TCP/IP (104) |
| IEC 61850 | Substation automation | Object model, MMS client/server, GOOSE fast peer messaging |
| OPC UA | Cross-vendor integration | Secure sessions, information model, subscriptions |
| MQTT / Sparkplug | IIoT and edge-to-cloud | Publish/subscribe, report by exception, state management with Sparkplug |
| Vendor-specific protocols | Many | Efficient within an ecosystem, with less interoperability |
| HART, WirelessHART, ISA100.11a | Smart instruments | Device diagnostics and wireless field instruments |
| LoRaWAN, NB-IoT, LTE-M | Low-power wide area | Low data rates for sensors, with limited latency and payload |

#### DNP3 Operation Concepts

| Concept | Description |
| --- | --- |
| Static data | Current values (read via integrity poll, often class 0) |
| Event data | Changes with timestamps stored in event buffers (classes 1, 2, 3 by priority) |
| Integrity poll | Reads all static data, used at start-up and periodically to resynchronize |
| Event poll | Reads buffered events since the last poll |
| Unsolicited response | Outstation sends events without being polled |
| Select-before-operate (SBO) | Two-step control that arms the correct point and then operates it |
| Direct operate | One-step control for lower-consequence commands |
| Time synchronization | Master can set or the device obtains time from a time source |

```mermaid
sequenceDiagram
    participant M as Master Station
    participant O as RTU (Outstation)
    M->>O: Integrity poll (read all static data)
    O-->>M: Current values with quality
    Note over O: Value changes beyond deadband
    O->>O: Store time-stamped event in buffer
    O-->>M: Unsolicited response with event (if enabled)
    M-->>O: Confirm
    M->>O: Periodic event poll (backup)
    O-->>M: Buffered events since last poll
    M->>O: Select (control point)
    O-->>M: Select acknowledged
    M->>O: Operate
    O->>O: Validate permissives, then execute
    O-->>M: Result and updated status
```

**Key Points**

- Event-buffered, timestamped protocols (DNP3, IEC 60870-5, IEC 61850) allow **accurate sequence-of-events** reconstruction and **loss-free reporting** across intermittent links. Polling-only register protocols do not provide these by themselves.
- Unsolicited reporting reduces latency and traffic but requires careful configuration on shared media to avoid collisions and message storms.
- Select-before-operate improves command safety but does not replace controller-side validation of permissives and limits.

### Polling Strategies and Scheduling

| Strategy | Description | Best For | Limitations |
| --- | --- | --- | --- |
| Cyclic polling | Master queries each device in turn | Small systems, simple links | Wastes bandwidth, scan time grows with device count |
| Poll with priority/classes | Fast polls for critical points, slow for others | Mixed requirements | Needs scheduling configuration |
| Report by exception | Devices report changes | Bandwidth-limited links, many sites | Needs device support and integrity polls |
| Unsolicited with periodic integrity poll | Events pushed, state verified periodically | Efficient, resilient | Collision management on shared media |
| Store-and-forward | Buffered data sent after outage | Intermittent links | Buffer capacity and time-stamp accuracy |
| Report on schedule | Data sent at set intervals | Battery-powered or metering sites | Latency up to the interval |

**Polling cycle estimate.** For $N$ devices polled sequentially on a shared channel:

$$T_{cycle} = \sum_{i=1}^{N} \left( t_{req,i} + t_{resp,i} + t_{turn,i} \right)$$

For 25 radio sites with an average total exchange time of 0.6 s each, $T_{cycle} = 25 \times 0.6 = 15$ s. A signal that changes faster than 15 s cannot be tracked reliably by polling alone, so report by exception is appropriate for fast events. Real timing also includes retries and timeouts [Inference: actual values depend on protocol, link speed, and error rate].

**Message transmission time.** For a message of $L$ bits on a link of rate $R$ bit/s:

$$t_{tx} = \frac{L}{R}$$

A 120-byte (960-bit) response at 4800 bit/s needs $960/4800 = 0.2$ s of air time before protocol overhead and turnaround delays.

**Channel utilization.** For a link carrying $N_{msg}$ messages per second of average duration $t_{msg}$:

$$U = N_{msg} \times t_{msg}$$

For example, 3 messages per second at 0.2 s each give $U = 0.6$, or 60 percent utilization. Shared channels generally need substantial headroom, because bursts and retries can quickly saturate a link.

### Data Buffering and Store-and-Forward

| Concern | Guidance |
| --- | --- |
| Buffer capacity | Size for the longest expected outage at the maximum event rate |
| Overflow behavior | Define what is dropped (oldest or newest) and report an overflow indication |
| Timestamps | Use source time so buffered events appear in the correct order after recovery |
| Backfill after outage | Forward buffered events with controlled rate so the link is not overloaded on reconnect |
| Priority | Send critical alarms before routine historical data |
| Persistence | Decide whether the buffer survives power loss (non-volatile memory) |
| Verification | Confirm in testing that data gaps are filled correctly after a simulated outage |

A buffer sizing estimate is:

$$N_{buf} = R_{evt} \times t_{out}$$

where $R_{evt}$ is the average event rate (events per second) and $t_{out}$ is the longest outage to cover (seconds). For example, 0.05 events per second over a 48-hour outage ($172{,}800$ s) needs $0.05 \times 172{,}800 = 8{,}640$ events, plus margin for bursts during upsets.

### Time Synchronization

| Source | Typical Accuracy Class | Use |
| --- | --- | --- |
| NTP over IP | Milliseconds to tens of milliseconds, depending on network | General SCADA timestamps |
| GPS-based time source | Sub-microsecond to microsecond class at the receiver | Substations and precise event sequencing |
| IRIG-B | Microsecond class | Substation and protection devices |
| PTP (IEEE 1588) | Sub-microsecond on suitable networks | High-accuracy industrial and power systems |
| Master-sent time over SCADA protocol | Limited by link latency | Remote sites without other sources |
| Local free-running clock | Drifts over time | Fallback only |

Best practices:

- Store timestamps in **UTC** and convert for display.
- Prefer source timestamps from the field device over server arrival times.
- Monitor device clock status and raise an alarm for loss of synchronization, because unsynchronized devices scramble event order.
- Account for the **latency of master-sent time** over slow links, where the master compensates for round-trip delay if the protocol supports it.

### Remote I/O and Distributed Architectures

| Architecture | Description | Considerations |
| --- | --- | --- |
| Centralized I/O | All I/O wired to one controller | Simple, long cable runs |
| Remote I/O over fieldbus/Ethernet | I/O racks near the process, connected to the controller by network | Reduces wiring, but depends on network health and defined failure states |
| Multiple RTUs reporting to one master | Each site has its own controller | Local autonomy, scalable |
| Peer-to-peer between field controllers | Controllers exchange data directly (for example, radio peer messaging) | Reduces master dependency, needs careful design |
| Hierarchical (site controller plus sub-RTUs) | A site-level controller aggregates sub-devices | Reduces WAN connections, adds a layer to manage |

Remote I/O modules should have **defined output states on communication loss** (hold or fail to a safe value), configured and documented.

### Power, Environment, and Protection

| Topic | Practice |
| --- | --- |
| Supply voltage and range | Match the device's rated input range, with surge and reverse polarity protection |
| UPS/battery backup | Provide runtime for communications and controllers through outages, with battery monitoring |
| Solar and battery | Perform a power budget, include winter and cloud margin, and monitor battery voltage |
| Grounding and surge protection | Protect power, signal, antenna, and communication lines, especially at exposed sites and with lightning risk |
| Enclosure rating | Choose ingress protection and corrosion resistance for the site |
| Temperature management | Heating, cooling, or heat dissipation sized for extremes |
| Hazardous areas | Use certified equipment and installation methods where flammable atmospheres exist |
| EMC | Follow shielding and separation practices for noisy environments |
| Physical security | Locks, tamper switches, and intrusion alarms for unattended sites |

### Security of RTUs, PLCs, and Telemetry

Field controllers and telemetry links are part of the attack surface. Guidance appears in ISA/IEC 62443 and NIST SP 800-82.

| Control | Purpose |
| --- | --- |
| Network segmentation | Place controllers and telemetry gateways in defined zones, with firewall-controlled conduits |
| Secure tunnels (VPN, IPsec, TLS) | Protect unauthenticated protocols traveling over cellular, radio, or public paths |
| Private APN or private network | Avoid exposing devices to the public internet |
| Protocol security features | Enable DNP3 secure authentication, OPC UA security modes, or TLS options where supported |
| Strong device authentication | Change default passwords, use individual accounts, and disable unused services |
| Controller access protection | Use mode key switches, programming passwords, and restrict engineering access |
| Disable unused ports and protocols | Reduces exposure |
| Firmware management | Verify source and integrity of firmware, test before deployment, and manage under change control |
| Logging and monitoring | Record configuration changes, access attempts, and communication anomalies |
| Physical protection | Locked enclosures, tamper detection, and secured removable media ports |
| Remote access control | Gateway, multi-factor authentication, session logging, and time-limited vendor access |

**Key Points**

- Never expose a PLC or RTU directly to the internet. Use a controlled gateway or VPN.
- Where devices cannot support authentication or encryption, compensate at the network layer with tunnels and protocol-aware firewalls.
- Security is part of the telemetry design, so include its effect on bandwidth, latency, and device processing load, because encryption adds overhead.

### Diagnostics and Maintenance

| Item | Method |
| --- | --- |
| Communication statistics | Message counts, error rates, retries, and timeouts per link |
| Signal quality | Radio RSSI and signal-to-noise, cellular signal strength |
| Device health | Power supply voltage, battery status, temperature, and internal diagnostics |
| Heartbeat/watchdog | Counters showing the device and the master are alive |
| Remote configuration and firmware update | Over the telemetry link, with controlled procedures |
| Configuration backup | Regular backups of device programs and settings |
| Spare and standardization | Common models and templates to ease replacement |
| Preventive maintenance | Battery replacement, antenna inspection, surge protector checks, and calibration |

**Availability of a remote site telemetry chain.** If the series elements (instrument, RTU, radio, tower power) have individual availabilities $A_i$, the overall availability for data delivery is:

$$A_{chain} = \prod_{i=1}^{n} A_i$$

For example, with $A = 0.999$ (RTU), $0.995$ (radio link), $0.998$ (site power), and $0.999$ (master front-end), $A_{chain} = 0.999 \times 0.995 \times 0.998 \times 0.999 \approx 0.9910$, or about 99.10 percent. Series dependencies reduce availability, which motivates redundancy and local autonomy. The figures are illustrative and real values must come from analysis and field data.

### Design Workflow

```mermaid
flowchart TD
    A["Define site requirements: I/O, control, availability, power"] --> B["Select controller type: PLC, RTU, or hybrid"]
    B --> C["Choose telemetry media and backup path"]
    C --> D["Select protocol and polling or exception scheme"]
    D --> E["Design local autonomy and communication-loss behavior"]
    E --> F["Design power, protection, and environment"]
    F --> G["Design security: tunnels, access, hardening"]
    G --> H["Define time sync, buffering, and diagnostics"]
    H --> I["Test: I/O, comms, failover, outage recovery"]
    I --> J["Commission, document, and maintain"]
    J --> A
```

### Worked Example: Remote Pump Station Telemetry

**Situation:** a utility adds 30 remote pump stations to an existing SCADA master. Each site has two pumps, a wet-well level transmitter, a flow meter, a discharge pressure transmitter, intrusion and power-fail inputs, and solar and battery power with cellular communication.

1. **Controller selection:** a low-power RTU with about 16 inputs and 6 outputs, IEC 61131-3 logic, DNP3 support, event buffering, and battery-friendly operation. Spare capacity of roughly 20 percent is included for growth.
2. **Local control:** the RTU runs level-based start/stop with lead/lag alternation, run-fail detection, and high-level logic. A local/remote selector gates remote commands, as in the earlier gate example.
3. **Telemetry:** cellular with a private APN and encrypted tunnel to the control center. A licensed radio is installed at the 3 most critical stations as a backup path.
4. **Protocol:** DNP3 with deadbands (for example, 1 percent for level), event classes by priority, unsolicited reporting for alarms, and periodic integrity polls for resynchronization.
5. **Buffering:** the RTU stores at least 48 hours of events at the expected rate, with non-volatile storage and overflow indication. After an outage, backfill is rate-limited.
6. **Power budget:** the earlier battery calculation indicates a required capacity of about 54 Ah for 72 hours of autonomy, and the design adds winter solar margin and low-voltage alarms.
7. **Communication-loss behavior:** pumps continue under local level control. Remote setpoints revert to a documented default after a defined timeout, and the master shows a communication alarm.
8. **Time:** NTP over the tunnel, with a clock-status point and an alarm on loss of synchronization. Timestamps are UTC.
9. **Security:** no public addressing, devices placed in a defined zone, individual device accounts, default credentials changed, unused services disabled, and vendor access limited to a gateway with MFA and time limits.
10. **Testing and commissioning:** point-to-point I/O checks, command checks with select-before-operate and controller-side rejection tests, a simulated 24-hour outage to verify buffering and backfill, failover to the backup path, and a power-loss and restart test. Results and as-built configurations are recorded.

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Point-to-point I/O check | Each field signal reads, scales, and displays correctly at the master |
| Analog accuracy | Readings at several input values are within the specified tolerance |
| Command test | Each command reaches the correct output, and feedback confirms the result |
| Command rejection | Commands are rejected in Local mode, on master loss, with permissives unmet, or during a trip, with reason codes |
| Local control during link loss | The process continues under local logic and the master shows bad quality and a communication alarm |
| Store-and-forward | Events during a simulated outage appear after recovery in correct order with source timestamps |
| Buffer overflow | Overflow is indicated and behavior matches the specification |
| Polling and exception behavior | Update times and traffic match the design at normal and peak event rates |
| Radio/cellular signal | Signal strength meets margin, and the system tolerates degradation |
| Backup path failover | Failover and failback occur within the required time |
| Power loss and restore | Device returns to a defined state, retained values are correct, and the master is notified |
| Low-battery behavior | Low-battery alarm appears, and shutdown behavior is as specified |
| Time synchronization | Timestamps align across devices, and a clock-loss alarm works |
| Security checks | Unauthorized access is blocked, default credentials are absent, and unused ports are closed |
| Firmware and configuration backup/restore | A replaced device can be restored to a known configuration |
| Soak test | Stable operation over extended time with no memory growth or communication degradation |

Test on the deployed architecture (devices, links, gateways, and master station), because behavior can differ from bench setups. For general testing practice, see the topic *HMI Testing and Operator Training*.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Choosing a controller by brand rather than site needs | Poor fit for power, environment, or protocol | Requirements-based selection |
| Relying on the master for control | Process affected by link or server failure | Keep control and protection local |
| Undefined behavior on communication loss | Unpredictable outputs | Specify and test hold, safe, or local mode |
| Pure polling over slow shared links | Stale data and long cycle times | Report by exception with integrity polls |
| No source timestamps or event buffering | Lost or misordered events | Use protocols and devices with time-tagged events and buffering |
| Unauthenticated protocols exposed on WAN | Spoofed data and commands | Secure tunnels, private networks, and protocol-aware firewalls |
| Underestimated power budget | Site outages in winter or after cloud cover | Power budget with margin and monitoring |
| Poor surge protection and grounding | Equipment damage at exposed sites | Protection on power, signal, and antenna lines |
| No fade margin on radio links | Intermittent communication | Link budget, path survey, and margin |
| Unlimited backfill after reconnect | Link overload and delayed alarms | Rate-limited, prioritized forwarding |
| Default credentials left in place | Easy unauthorized access | Change at commissioning and verify |
| Unsynchronized clocks | Unreliable sequencing | NTP/PTP/GPS, UTC storage, and clock alarms |
| Mixed unstandardized devices across sites | Spares and training burden | Standard models and configuration templates |
| No configuration backup | Long outage after device failure | Scheduled, verified backups |
| Ignoring encryption overhead | Latency or processing issues | Include in bandwidth and device capacity planning |
| Treating the heartbeat as a safety function | False sense of protection | Use safety-rated logic for safety functions |
| Command retries without design | Repeated physical actions | Define which commands are safe to repeat |

### Documentation Checklist for RTU, PLC, and Telemetry Design

- Site requirements and I/O list with signal types, ranges, and scaling
- Controller selection rationale and model and firmware versions
- Local control narrative, including communication-loss and power-fail behavior
- Point list with protocol addresses, point types, deadbands, classes, and alarm settings
- Telemetry design: media, link budget, backup path, and bandwidth calculation
- Protocol configuration: polling, exception, unsolicited, SBO, timeouts, and retries
- Buffering design and sizing calculation
- Time synchronization design
- Power budget, protection, grounding, and environmental design
- Security design: zones, tunnels, accounts, hardening, and remote access
- Diagnostics and maintenance plan
- Configuration backup and restore procedure
- Test plans, records, and acceptance results
- As-built drawings and configuration records, with change history

**Conclusion**

PLCs, RTUs, and IEDs form the field layer of a SCADA system, acquiring data, executing local control and protection, and exchanging information with the master. The choice among them depends on environment, power, communications, protocol, buffering, and logic needs, and not on a rigid category. Telemetry design then connects these devices to the master through media and protocols suited to the geography, using report by exception, source timestamps, and store-and-forward to make the best use of limited links while preserving event order and data completeness. Reliable systems keep control local, define behavior on communication and power loss, budget power and radio links with margin, synchronize time, secure every path with segmentation and encryption where protocols lack it, and validate the whole chain through outage, failover, and security testing before commissioning.

**Related Topics**

- DNP3 object model, event classes, and secure authentication
- IEC 60870-5-101/104 telemetry
- IEC 61850 GOOSE and MMS for substations
- Radio network engineering and path surveys
- Cellular private APN and private LTE for industrial telemetry
- Solar and battery power system design for remote sites
- Surge protection, grounding, and lightning protection
- Low-power wide-area networks for sensor telemetry
- Time synchronization with GPS, IRIG-B, and PTP
- Remote firmware management and configuration control
- Edge gateways and protocol conversion
- SCADA redundancy and communication failover design