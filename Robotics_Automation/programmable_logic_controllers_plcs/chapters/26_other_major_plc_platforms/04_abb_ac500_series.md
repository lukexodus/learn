## ABB AC500 series


### Overview

The ABB AC500 series is a scalable family of programmable logic controllers built around a common hardware philosophy and a common engineering environment. The AC500 platform covers entry-level to high-end PLC solutions, and the whole range is programmed with the Automation Builder engineering suite. The same platform also covers extreme environments, functional safety, condition monitoring, motion and drive integration. [manualslib](https://www.manualslib.com/manual/3360286/Abb-Ac500-Eco-V3.html)

**Key Points**

- **Scalable by design:** the same IEC 61131-3 programming model, I/O family and engineering tool span compact machine controllers to high-performance modular controllers.
- **Two software generations:** AC500 V2 (CODESYS V2.3-based runtime) and AC500 V3 (CODESYS V3.5-based runtime) coexist in the market.
- **Drive-centric heritage:** ABB is a major drives vendor, so AC500 has strong integration with ABB drives, motors and low-voltage products.
- **Specialised variants:** AC500-XC (extreme conditions) and AC500-S (functional safety) extend the platform without changing the programming paradigm.
- Part numbers, memory sizes and feature availability change between releases. Verify them against the current datasheets and hardware manuals.

### Platform Family Structure

ABB's PLC catalog organises the range as AC500-eCo (entry level), AC500 (high-performance modular), AC500-XC (extreme conditions) and AC500-S (functional safety). The catalog also covers CP600 control panels and the Automation Builder engineering suite. [efo](https://efobasen.efo.no/API/Produktfiler/LastNed?id=1685032)

| Family | Positioning | Typical use |
| --- | --- | --- |
| **AC500-eCo** | Compact, cost-efficient PLC with onboard I/O and communication | Small machines, OEM equipment, simple process skids |
| **AC500** | Modular, high-performance PLC with pluggable communication modules | Mid-to-large machines, process plants, distributed control |
| **AC500-XC** | AC500 hardware designed for harsh environments | Outdoor, marine, mining, offshore, wide-temperature or corrosive sites |
| **AC500-S** | Safety-rated controller extension | Machine safety, emergency stop, safe process shutdown |
| **CP600 panels** | Operator panels (eCo, standard, Pro) | HMI for AC500 systems |

```mermaid
flowchart TD
    P[ABB AC500 Platform] --> E[AC500-eCo<br/>Entry level]
    P --> S[AC500<br/>Modular high performance]
    P --> X[AC500-XC<br/>Extreme conditions]
    P --> F[AC500-S<br/>Functional safety]
    P --> AB[Automation Builder<br/>Engineering suite]
    P --> CP[CP600 Control Panels]
    E --> V3E[eCo V3: Basic / Standard / Pro]
    S --> V2[AC500 V2 CPUs: PM57x, PM58x, PM59x]
    S --> V3[AC500 V3 CPUs: PM56xx]
    F --> SM[SM560-S safety CPU modules<br/>+ S500-S safety I/O]
```

### AC500-eCo

AC500-eCo is the compact tier. The eCo V3 line is aimed at cost-effective automation of applications where small, flexible PLCs are the right fit. The eCo V3 CPUs come in three performance classes (Basic, Standard and Pro) that are compatible with each other, so a project can be scaled between them. [manualslib](https://www.manualslib.com/manual/3360286/Abb-Ac500-Eco-V3.html)[abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco/cpus)

**Documented eCo capabilities**

- Up to 8 MB of user memory for program, data and web data, and up to 100 kB of remanent data with no battery required. [abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco/cpus)
- Instruction processing times down to 0.02 µs per instruction, with floating-point hardware. [abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco/cpus)
- One or two independent Ethernet interfaces with switch capability, and up to three RS485 serial interfaces using option boards. [abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco/cpus)
- Central expansion with up to 10 I/O modules, mixing standard S500 and S500-eCo modules, for up to 335 local I/O channels. [abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco/cpus)
- Motion I/O supports simple point-to-point motion on up to 4 axes, and a program can be loaded from a memory card without a programming tool. [abb](https://new.abb.com/plc/programmable-logic-controllers-plcs/ac500-eco)

Example V3 eCo CPU designations include PM5012, PM5032, PM5052 and PM5072 with suffixes such as `-T-ETH` (transistor outputs) or `-R-ETH` (relay outputs). The exact model list may differ by release.

### AC500 (Standard) Modular Range

The standard AC500 range is a modular design. A CPU is mounted on a **terminal base**, which carries the CPU, power connection, onboard Ethernet and slots for communication modules. S500 I/O modules are added to the right, and further I/O can be attached through communication interface modules.

**Architecture elements**

- **CPU module:** runs the IEC 61131-3 runtime.
- **Terminal base (TB):** provides slots for CPU and communication modules, plus the I/O bus connection.
- **Power supply:** external 24 V DC supplies the CPU and I/O.
- **Communication modules (CM):** add fieldbus or Ethernet protocols (for example PROFIBUS DP, PROFINET IO, EtherCAT, CANopen, serial). Examples include the CM592-DP, CM579-PNIO, CM579-ETHCAT and CM578-CN families.
- **S500 I/O modules:** digital, analog and mixed modules with pluggable terminal blocks.
- **Communication interface modules (CI):** remote I/O heads that give decentralised S500 stations on PROFINET, PROFIBUS, EtherCAT, CANopen or ABB's CS31 bus.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" font-family="Arial, sans-serif" font-size="12">
<text x="20" y="24" font-size="15" font-weight="bold">AC500 Station Architecture (svg_diagram)</text>
<rect x="20" y="50" width="120" height="40" fill="#e8eef7" stroke="#345" />
<text x="30" y="75">Automation Builder PC</text>
<rect x="180" y="50" width="120" height="40" fill="#e8eef7" stroke="#345" />
<text x="200" y="75">CP600 HMI Panel</text>
<rect x="340" y="50" width="120" height="40" fill="#e8eef7" stroke="#345" />
<text x="360" y="75">ABB Drives</text>
<rect x="500" y="50" width="120" height="40" fill="#e8eef7" stroke="#345" />
<text x="515" y="75">SCADA / OPC UA</text>
<line x1="80" y1="90" x2="80" y2="140" stroke="#345" />
<line x1="240" y1="90" x2="240" y2="140" stroke="#345" />
<line x1="400" y1="90" x2="400" y2="140" stroke="#345" />
<line x1="560" y1="90" x2="560" y2="140" stroke="#345" />
<line x1="20" y1="140" x2="720" y2="140" stroke="#345" stroke-width="3" />
<text x="20" y="132">Ethernet / fieldbus network</text>
<line x1="120" y1="140" x2="120" y2="180" stroke="#345" />
<rect x="20" y="180" width="80" height="90" fill="#fff4d6" stroke="#345" />
<text x="30" y="215">24 V DC</text>
<text x="30" y="232">Power</text>
<rect x="100" y="180" width="140" height="90" fill="#d9f0d9" stroke="#345" />
<text x="112" y="215">CPU on</text>
<text x="112" y="232">Terminal Base</text>
<rect x="240" y="180" width="100" height="90" fill="#f7dede" stroke="#345" />
<text x="250" y="215">Comm.</text>
<text x="250" y="232">Module (CM)</text>
<rect x="340" y="180" width="100" height="90" fill="#eee" stroke="#345" />
<text x="352" y="215">S500 DI/DO</text>
<rect x="440" y="180" width="100" height="90" fill="#eee" stroke="#345" />
<text x="452" y="215">S500 AI/AO</text>
<rect x="540" y="180" width="100" height="90" fill="#eee" stroke="#345" />
<text x="552" y="215">S500 I/O</text>
<rect x="640" y="180" width="90" height="90" fill="#dde" stroke="#345" />
<text x="650" y="215">CI module</text>
<text x="650" y="232">(remote I/O)</text>
<text x="20" y="305">Station layout is illustrative; the number of local modules and slots depends on the CPU and terminal base.</text>
</svg>

### AC500 V2 and AC500 V3 Generations

ABB's catalog provides separate CPU selectors for AC500 V2 and AC500 V3, and describes V3 as offering enhanced connectivity and performance. Both are engineered in Automation Builder. [efo](https://efobasen.efo.no/API/Produktfiler/LastNed?id=1685032)

| Aspect | AC500 V2 | AC500 V3 |
| --- | --- | --- |
| Runtime basis | CODESYS V2.3-based | CODESYS V3.5-based |
| Example CPUs | PM571, PM573-ETH, PM583-ETH, PM585-ETH, PM590-ETH, PM591-ETH, PM592-ETH, PM595 | PM5630-2ETH, PM5650-2ETH, PM5670-2ETH |
| Language extensions | Classic IEC 61131-3 | Object-oriented extensions (function blocks with methods, interfaces, inheritance) |
| Connectivity | Ethernet plus communication modules | Two Ethernet ports on many CPUs, with additional protocols such as OPC UA and MQTT [Inference: availability differs per CPU and firmware] |
| Visualization | Web-based HMI on supported CPUs | CODESYS-style web visualization on supported CPUs |
| Migration | Not directly binary-compatible with V3 | Needs project migration and testing |

**Important:** projects are not portable between V2 and V3 without conversion. Library differences and task behavior can change, so regression testing is required.

### Communication and Protocols

AC500 supports many industrial communication options through onboard ports and pluggable modules.

**Ethernet-based:** Modbus TCP, PROFINET IO, EtherCAT, EtherNet/IP (selected devices and firmware), OPC UA (V3), MQTT (V3), and standard IT services. Configurable services include FTP, HTTP, SMTP, SNTP, DHCP, DNS, PING, IEC 60870-5, SQL and socket programming. [abb](https://new.abb.com/plc/legacy-products/control-builder)

**Serial and legacy:** Modbus RTU, ASCII/free-protocol serial, and ABB's proprietary **CS31** bus for remote I/O.

**Fieldbus:** PROFIBUS DP, CANopen, and CANopen-based ABB drive integration.

Third-party devices can be integrated on fieldbus and industrial Ethernet using electronic device descriptors, and CSV import/export allows data exchange with other tools. [abb](https://new.abb.com/plc/legacy-products/control-builder)

### Engineering Software: Automation Builder

Automation Builder includes AC500 Engineering, which covers configuration, programming, debugging and diagnostics for AC500, and is the successor of the earlier Control Builder. Automation Builder is also used for configuring ABB drives, CP600 panels, safety programs and network devices in one project. [abb](https://new.abb.com/plc/legacy-products/control-builder)

**Supported IEC 61131-3 languages**

- Structured Text (ST)
- Ladder Diagram (LD)
- Function Block Diagram (FBD)
- Sequential Function Chart (SFC)
- Instruction List (IL)
- Continuous Function Chart (CFC) as a CODESYS extension

**Typical project workflow**

1. Create a new project and select the AC500 CPU type (for example PM5650-2ETH for V3).
2. Add the terminal base, communication modules and S500 I/O modules in the device tree.
3. Configure the CPU IP address and communication parameters.
4. Map I/O channels to variables in the I/O mapping tab.
5. Write POU code and assign it to tasks in the task configuration.
6. Compile, log in to the CPU and download the application.
7. Run in online mode, monitor variables and use diagnostic tools.

### Task Model and Scan Cycle

AC500 runtimes execute the application in **tasks**. Common task types are cyclic tasks with a fixed interval, freewheeling tasks and event- or interrupt-driven tasks. Priorities decide preemption. Exact task types, priorities and limits vary by CPU generation.

The effective cyclic response can be approximated as:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

Here $T_{in}$ and $T_{out}$ are the input and output update times, $T_{prog}$ is program execution, and $T_{comm}$ is the communication overhead. Fieldbus cycle times add additional delay outside the CPU scan. Behavior may vary with CPU load, task configuration and module count.

### Addressing and Variables

AC500 uses IEC 61131-3 direct addresses such as `%IX0.0` (input bit), `%QX0.0` (output bit) and `%MW10` (memory word). V3 projects favor symbolic I/O mapping over fixed addresses. In V2 projects, the I/O configuration assigns addresses automatically according to the module order.

Retentive and persistent variables keep their values across power cycles, depending on how they are declared and on the CPU's remanent memory.

### Example: Motor Start/Stop with Seal-In and Overload

**Example**

```iecst
PROGRAM MotorControl
VAR
    bStart      AT %IX0.0 : BOOL;   // Start pushbutton (NO)
    bStop       AT %IX0.1 : BOOL;   // Stop pushbutton (NC, TRUE = healthy)
    bOverload   AT %IX0.2 : BOOL;   // Thermal overload contact (NC, TRUE = healthy)
    bContactor  AT %QX0.0 : BOOL;   // Motor contactor
    bRun        : BOOL;
    tStartDelay : TON;
END_VAR

// Latch with stop and overload priority
bRun := (bStart OR bRun) AND bStop AND bOverload;

// Delay before the contactor is energised, e.g. to ensure a permissive is stable
tStartDelay(IN := bRun, PT := T#500MS);
bContactor := tStartDelay.Q;
END_PROGRAM
```

**Output**

When `bStart` is pressed while `bStop` and `bOverload` are healthy, `bRun` latches. After 500 ms, `bContactor` energises. Opening the stop or overload contact resets `bRun` and de-energises the contactor immediately. Direct addresses such as `%IX0.0` depend on the actual hardware configuration.

### Example: Modbus TCP Communication Setup

1. In the device tree, add an Ethernet adapter under the CPU.
2. Add a **Modbus TCP Master** and then a **Modbus TCP Slave** for each remote device.
3. Set the slave IP address and Unit ID.
4. Define channels: function code (for example FC03 for reading holding registers), start register, length and cycle time.
5. Map the channel data to PLC variables.
6. Download and check the master and slave status flags online.

**Note:** register map, byte/word order and timeout behavior are device-specific. Confirm them against the remote device documentation.

### AC500-XC (Extreme Conditions)

AC500-XC uses AC500 architecture in hardware designed for harsher environments than standard modules. The typical differences are an extended operating temperature range, higher tolerance for humidity and condensation, altitude, vibration and shock, and resistance to corrosive gases. The commonly cited lower temperature limit is around -40 °C, but verify the exact rating and any derating in the specific module datasheet. Programming and engineering are the same as for standard AC500. XC components generally need to be used as a matched set, because mixing standard and XC modules can reduce the environmental rating of the whole station.

### AC500-S (Functional Safety)

AC500-S adds safety-rated processing to an AC500 station. A safety CPU module (SM560-S family, with variants for different communication options) is fitted to the terminal base next to the standard CPU. Safety I/O modules such as the DI581-S and DX581-S provide safe inputs and outputs. The safety module runs a separately programmed and validated safety application, while the standard CPU handles non-safety logic.

**Key Points**

- The safety program is developed in the same Automation Builder environment, typically in FBD using certified safety function blocks.
- Safety-related functions include emergency stop, light curtains, two-hand control, safe speed monitoring and safe shutdown.
- The system is intended for applications up to SIL 3 (IEC 61508) and PL e (ISO 13849-1). Actual achievable levels depend on the complete safety function design, sensor and actuator selection, and validation.
- Safety configuration is protected by checksums and password levels. Every change after commissioning requires re-validation.

### Motion and Drive Integration

AC500 integrates with ABB drives such as the ACS series, and with third-party servo drives. Common approaches are:

- Fieldbus control of drives using the ABB drives profile over PROFINET, EtherCAT, CANopen or Modbus.
- PLCopen-based motion function blocks for single and coordinated axes, available in optional motion libraries (some functions may need licensing).
- Simple point-to-point motion using onboard motion I/O on eCo CPUs, as mentioned above.
- Drive configuration and commissioning through Automation Builder together with drive-specific tools.

### High Availability and Condition Monitoring

The catalog highlights a high-end PM595 controller system and a Condition Monitoring System (CMS) based on AC500. High-availability options use redundant controller architectures for continuous processes, and condition monitoring adds vibration and diagnostics measurement for rotating equipment. Redundancy modes, switchover times and supported protocols depend on the exact hardware pairing, so consult the current system manual before design. [efo](https://efobasen.efo.no/API/Produktfiler/LastNed?id=1685032)

### HMI: CP600 Control Panels

CP600 panels (CP600-eCo, CP600 and CP600-Pro) are ABB's operator panels, configured with Panel Builder software in the same Automation Builder ecosystem. They communicate with AC500 over Ethernet using Modbus TCP or native ABB drivers. AC500 CPUs with web visualization support can also serve HMI screens directly to a browser.

### Diagnostics and Maintenance

- **LEDs:** RUN, ERR, power, and per-channel status indicators on modules.
- **Online diagnostics:** the Automation Builder diagnostic view lists module errors, communication states and CPU faults.
- **Web server:** on supported CPUs, browse to the CPU IP address for status and visualization.
- **SD/memory card:** used for program backup, restoring and data logging on supported CPUs.
- **Firmware:** update the CPU and communication module firmware in a controlled way, and test on a non-production system first.

### Cybersecurity Practices

- Change default passwords and enable CPU access protection.
- Disable unused services such as FTP, the web server and unused Ethernet ports.
- Segment the control network from the enterprise network and use firewalls.
- Use encrypted and authenticated protocols such as OPC UA with security policies where supported.
- Align the design with IEC 62443 practices.

### Comparison with Other Major PLC Platforms

| Aspect | ABB AC500 | Typical peers |
| --- | --- | --- |
| Programming base | CODESYS-based runtime | Siemens: TIA Portal (proprietary); Rockwell: Studio 5000 (proprietary); many others also use CODESYS |
| Scaling | eCo to high-end and safety in one engineering tool | Comparable scaling in the major families |
| Strengths | Drive integration, extreme-condition variants, flexible fieldbus mix | Larger ecosystems in some regions and industries |
| Considerations | V2/V3 migration effort, smaller third-party community than the largest vendors | Vendor-specific lock-in varies |

### Design and Selection Guidelines

1. Decide the environment first: standard or XC.
2. Identify safety needs early to determine whether AC500-S is required.
3. Choose V3 for new projects unless V2 compatibility is required.
4. Size CPU memory and task performance with headroom.
5. Plan communication modules and the maximum number of local I/O modules per station.
6. Standardise libraries and coding conventions across projects.
7. Keep the Automation Builder version consistent with the firmware versions on site.

### Common Pitfalls

- Mixing V2 and V3 assumptions when migrating projects.
- Ignoring module derating and environmental limits.
- Exceeding the local I/O expansion limit or backplane power budget.
- Forgetting to re-validate the safety program after any change.
- Using default IP addresses and passwords in production.

**Conclusion**

The ABB AC500 series is a scalable PLC platform whose main strengths are its common engineering environment, close integration with ABB drives and low-voltage products, and specialised variants for harsh environments (XC) and safety applications (S). The main practical decisions when working with it are the software generation (V2 or V3), the hardware tier (eCo or standard) and the environmental and safety requirements.

**Related Topics**

- Automation Builder project structure and libraries
- CODESYS V2.3 and V3.5 runtime differences
- AC500 V2 to V3 migration
- S500 and S500-eCo I/O module selection
- PROFINET, EtherCAT and Modbus TCP configuration on AC500
- OPC UA and MQTT on AC500 V3
- AC500-S safety programming and validation
- ABB drive integration and PLCopen motion control
- CP600 panel configuration with Panel Builder
- AC500 high availability and condition monitoring
- IEC 62443 security hardening for PLCs