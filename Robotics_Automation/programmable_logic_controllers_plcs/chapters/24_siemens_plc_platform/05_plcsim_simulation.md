## PLCSIM Simulation


### Introduction

SIMATIC PLCSIM is Siemens' simulation software for S7-1200 and S7-1500 controllers. It runs a virtual CPU on the engineering PC so that PLC programs, written in the Totally Integrated Automation Portal (TIA Portal, Siemens' unified engineering environment for controllers, HMI, and drives), can be downloaded, executed, monitored, and tested without physical hardware. Two products exist: **PLCSIM**, which is integrated with TIA Portal for basic logic testing, and **PLCSIM Advanced**, a separate product that adds an API, a virtual network adapter, multiple instances, and broader function coverage for virtual commissioning and automated testing.

**Key Points**

- PLCSIM executes the compiled program blocks in a software CPU, using the same block, tag, and data block model as the real controller.
- The **SIM table** and **Watch tables** provide virtual inputs and outputs so the engineer can stimulate the program by hand.
- PLCSIM Advanced exposes an **API** (C#/.NET, C++, and others) and can connect to external simulation tools, HMI runtimes, and virtual PROFINET networks.
- Simulation approximates real hardware. Timing, hardware-dependent functions, some technology objects, and some communication services differ from a physical CPU [Unverified for individual instructions and versions].
- Supported CPU types, firmware versions, and functions depend on the TIA Portal and PLCSIM versions installed. Check the Siemens compatibility documentation before starting.

### PLCSIM vs. PLCSIM Advanced

| Aspect | PLCSIM (integrated) | PLCSIM Advanced |
| --- | --- | --- |
| Installation | Installed with or as an option to TIA Portal | Separate product with its own installer and license |
| Supported controllers | S7-1200 and S7-1500 with a limited function scope | S7-1500 (including many F, T, and Software Controller variants) and S7-1200 on newer versions [Unverified] |
| Instances | Typically one at a time | Multiple simultaneous instances |
| Network access | Simulated internally; no real TCP/IP or PROFINET traffic | Virtual Ethernet adapter, plus TCP/IP mode with real network stack |
| External API | None | Yes (Runtime API) |
| OPC UA server | Not available | Available on supported CPUs, subject to configuration |
| Web server | Limited or unavailable | Supported on supported instances |
| Typical use | Logic checks during development | Virtual commissioning, digital twin, automated testing, HMI integration |

Feature scope changes between releases [Unverified], so consult the release notes for the versions in use.

### Architecture

```mermaid
flowchart TD
    A[TIA Portal Project] --> B[Compile Hardware and Software]
    B --> C{Simulation Target}
    C -->|PLCSIM| D[Virtual CPU in TIA Portal]
    C -->|PLCSIM Advanced| E[Virtual CPU Instance]

    D --> F[SIM Table and Watch Tables]
    E --> F
    E --> G[Runtime API]
    E --> H[Virtual Ethernet Adapter]

    G --> I[External Simulation or Test Scripts]
    H --> J[WinCC Runtime / OPC UA Client / Other PLCSIM Instances]
    I --> E
```

The virtual CPU runs the same cyclic execution model as a real S7 controller: update the process image of inputs, execute OB1 and interrupt OBs, write the process image of outputs, then handle communication. Simulated time is derived from the PC, so scan times do not reflect real hardware performance.

### Simulation Workflow with Integrated PLCSIM

1. **Compile** the project (hardware and software) and fix all errors.
2. **Start the simulation** using the *Start simulation* command in TIA Portal. The compact PLCSIM window opens.
3. **Download** to the simulated PLC. The extended download dialog offers the PLCSIM interface as the target.
4. **Start the CPU** (RUN) from the PLCSIM window or the Online tools.
5. **Create a SIM table** (in the compact or project view) and add the inputs, outputs, and memory addresses to stimulate.
6. **Force inputs** by clicking bit boxes or entering values, and observe the outputs and data block contents.
7. **Monitor** the program in the block editor with the *Monitoring on/off* function.
8. **Stop the simulation** and, if needed, reset the virtual CPU (memory reset) before the next test.

**Views**

| View | Purpose |
| --- | --- |
| **Compact view** | Small window with CPU state, run/stop buttons, and interface selection |
| **Project view** | Larger view with SIM tables, sequence tables, and event tables |

### SIM Tables, Sequence Tables, and Event Tables

| Tool | Description |
| --- | --- |
| **SIM table** | Lists I/O and memory addresses. Each row allows setting or reading a value, either as bits, bytes, or other formats |
| **Sequence table** | Records a timed series of value changes on selected variables and plays it back, useful for repeatable stimulus |
| **Event table** | Triggers selected events (for example diagnostic interrupts, module removal, or pull/plug events) to test error-handling OBs |

Sequence tables allow interpolation of values over time, which can emulate an analog signal ramp, and their playback can be repeated.

### Example: Testing a Tank Level Function Block

The following function block scales an analog value and raises a high alarm. It can be tested in PLCSIM by writing to the analog input address without any hardware.

**Example**

```pascal
FUNCTION_BLOCK "FB_TankLevel"
VERSION : 0.1
   VAR_INPUT
      RawValue  : Int;      // 0..27648 for the nominal range
      HighLimit : Real;     // Engineering unit
   END_VAR
   VAR_OUTPUT
      Level     : Real;     // 0.0 to 100.0 percent
      HighAlarm : Bool;
   END_VAR
   VAR
      Hysteresis : Real := 2.0;
   END_VAR

BEGIN
   #Level := (INT_TO_REAL(#RawValue) / 27648.0) * 100.0;

   IF #Level >= #HighLimit THEN
      #HighAlarm := TRUE;
   ELSIF #Level <= (#HighLimit - #Hysteresis) THEN
      #HighAlarm := FALSE;
   END_IF;
END_FUNCTION_BLOCK
```

**Test procedure in the SIM table**

1. Add the analog input address mapped to `RawValue` (for example `%IW64`) to the SIM table.
2. Set `HighLimit` to 80.0 in the instance data block start value or from a calling block.
3. Write the raw values listed below and record the outputs.

**Output**

| RawValue | Level (%) | HighAlarm |
| --- | --- | --- |
| 0 | 0.0 | FALSE |
| 13824 | 50.0 | FALSE |
| 22118 | about 80.0 | TRUE |
| 21000 | about 76.0 | TRUE (inside hysteresis band, stays latched) |
| 20000 | about 72.3 | FALSE |

The scaling relation is:

$$Level = \frac{Raw}{27648} \times 100$$

The raw-to-percent conversion assumes a unipolar module range of 0 to 27648, which depends on the actual module type and configuration. The simulated result therefore validates logic, not the module's real-world range or over-range behavior.

### PLCSIM Advanced Setup

#### Instance Creation

The **PLCSIM Advanced control panel** manages virtual controllers.

| Setting | Meaning |
| --- | --- |
| **Instance name** | Identifier used by TIA Portal and the API |
| **PLC type** | Unspecified, S7-1500, or ET 200SP CPU, and other supported types |
| **Communication interface** | *PLCSIM Virtual Eth. Adapter* or *TCP/IP* (with a physical or virtual network adapter) |
| **IP address and subnet** | Assigned to the virtual CPU's interface |
| **Operating mode** | Standard, or *Time scaling* (controlling simulation speed relative to real time) |

#### Communication Modes

| Mode | Description | Typical use |
| --- | --- | --- |
| **PLCSIM Virtual Eth. Adapter** | A software network adapter on the PC that carries S7 and PROFINET-like traffic only between local applications and instances | TIA Portal downloads, WinCC runtime, multiple local instances |
| **TCP/IP single adapter** | Binds the instance to a real NIC, so external devices on the network can reach it | Connecting a real HMI or external OPC UA client |
| **TCP/IP multiple adapters** | Multiple network interfaces for a more complex topology | Simulation of separated networks |

The virtual adapter mode does not carry all real-world traffic. Support for specific protocols varies by version [Unverified].

#### Download from TIA Portal

1. In the project, select the PLC and choose *Extended download to device*.
2. Choose the PG/PC interface that matches the PLCSIM adapter (for example *PLCSIM Virtual Eth. Adapter*).
3. Start the search, select the instance, and download.

Some settings, for example the "Support simulation during block compilation" option in the block properties or project protection options, must be enabled for the download to succeed on the S7-1500. Where the block property is required, the instance cannot run the program without it.

### PLCSIM Advanced Runtime API

The Runtime API lets external programs create instances, control CPU state, and read or write tags.

**Key capabilities**

- Register and unregister instances.
- Start, stop, and reset the virtual CPU.
- Read and write **inputs, outputs, and memory**, and tags by name (after a tag-list update).
- Subscribe to **events** such as operating-state changes.
- Control **simulation speed** and the *run-to-next-cycle* stepping function.
- Read and write **data block variables** by symbolic name.

**Example**

```csharp
// Illustrative outline only. Namespaces, class names, and required DLL versions
// vary by PLCSIM Advanced version.
using Siemens.Simatic.Simulation.Runtime;

IInstance instance = SimulationRuntimeManager.CreateInterface("Line3_PLC");
instance.UpdateTagList();               // Import tag names from the project
instance.PowerOn();
instance.Run();

// Stimulate an input tag and read an output
instance.WriteBool("Start_PB", true);
instance.RunCycles(5);                  // Run a fixed number of cycles
bool motor = instance.ReadBool("Motor_Q");

instance.Stop();
instance.PowerOff();
SimulationRuntimeManager.UnregisterInstance("Line3_PLC");
```

**Output**

The script creates the instance, applies the stimulus, advances five PLC cycles, and reads the resulting output. Errors surface as exceptions or error codes from the API. Tag access by name requires a current tag list, and the exact method names may differ by version [Unverified].

### Automated Testing Pattern

```mermaid
flowchart LR
    A[Test Runner] --> B[Create or Reset Instance]
    B --> C[Download Program via TIA Openness]
    C --> D[Run CPU]
    D --> E[Apply Stimulus via API]
    E --> F[Advance Cycles]
    F --> G[Read Outputs and Compare to Expected]
    G --> H{More Test Cases?}
    H -- Yes --> E
    H -- No --> I[Generate Report]
```

Combining TIA Portal Openness (the engineering automation API) for compile and download with the PLCSIM Advanced Runtime API for stimulus and verification supports continuous integration of PLC code. Each test case should start from a known state, ideally after a memory reset, so results are repeatable.

### Coupling with HMI and External Simulation

| Coupling target | Approach |
| --- | --- |
| **WinCC runtime (PC)** | Connect through the virtual Ethernet adapter, and use the WinCC runtime simulation to test screens against the simulated PLC |
| **Comfort or Unified panel simulation** | Start the HMI simulation from TIA Portal and connect it to the instance |
| **Real HMI panel** | Use TCP/IP mode with a real network adapter |
| **Other PLCSIM instances** | Communicate via the virtual adapter to simulate multi-controller systems, including I-device relationships and PROFINET IO controller and device roles where supported |
| **OPC UA clients** | Enable the OPC UA server on the simulated CPU (if supported in the version) and connect through TCP/IP mode |
| **Physics or process simulators** | Use the API, shared memory interfaces, or a supported gateway to exchange I/O with tools such as machine or plant simulation software |

This coupling is the basis of **virtual commissioning**, in which the control program is tested against a model of the machine before hardware is installed.

### Supported and Unsupported Functions

Function coverage is indicative and version-dependent [Unverified], so verify it in the release notes.

| Area | Typical behavior in simulation |
| --- | --- |
| Standard program logic (LAD, FBD, SCL, STL) | Supported |
| Data blocks (optimized and standard) | Supported |
| Timers, counters, PID_Compact | Generally supported |
| Interrupt OBs (cyclic, time-of-day, delay) | Supported in most cases |
| Hardware interrupts and diagnostic events | Triggered via event tables or the API |
| Motion control technology objects | Partly supported, with limits on some axis types and drive interfaces |
| Failsafe (F-CPU) programs | Supported in PLCSIM Advanced with additional considerations |
| PROFINET IO to real devices | Not supported over the virtual adapter |
| Some communication modules and processors | Not simulated |
| Firmware-specific security functions | May be partially supported |
| Real-time and timing-critical behavior | Not representative |

### Timing and Scan Behavior

- The virtual CPU's cycle time depends on the PC's load and scheduler, not on the real CPU's performance.
- PLCSIM Advanced offers **time scaling**, which can accelerate or slow simulated time relative to the wall clock. Timers in the program follow simulated time.
- The **run-to-next-cycle** or *RunCycles* stepping functions allow deterministic tests where the number of scans is controlled.
- Cycle-time monitoring (watchdog) violations that occur on real hardware may not occur in simulation, and vice versa.

### Limitations and Differences from Real Hardware

- No physical I/O behavior: electrical characteristics, wiring faults, signal noise, filter times, and module diagnostics are not modeled.
- Analog module scaling, over-range and underflow behavior must be simulated by the engineer.
- Hardware-dependent instructions and modules (for example specialized technology or communication modules) may be unsupported.
- Performance benchmarks from the simulator are not predictive of real CPU execution times.
- Some security and firmware behaviors, such as secure communication with external devices, are not identical.
- The simulated CPU's retentive memory behavior may differ slightly on memory reset and power cycle [Unverified].

**Key rule:** simulation reduces risk but does not replace factory acceptance testing on the target hardware.

### Safety and Project Handling Cautions

- **Never connect a simulated program to a live plant** by mistake. Confirm the target interface in the download dialog, since a wrong selection can download to a real controller on the same network.
- Use distinct IP addresses for simulation instances that do not conflict with real devices in TCP/IP mode.
- Keep a clean project copy before enabling simulation-specific settings, and remove or review those settings before releasing to production.
- Simulation of failsafe programs does not constitute safety validation. Safety functions must be verified on certified hardware following the applicable functional safety procedures.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Download to the simulator fails | Simulation support setting missing, or the wrong interface selected | Enable the required project setting, then select the PLCSIM interface |
| Instance not found in the device search | Instance is not started or is on a different adapter | Start the instance and check the interface mode and IP address |
| Tags not accessible by name through the API | Tag list not updated after a compile | Call the tag-list update function again |
| WinCC runtime cannot connect | Connection uses a different IP or adapter than the instance | Align the connection settings with the instance |
| CPU stays in STOP | Programming error or missing OB | Check the diagnostic buffer and error OBs |
| Timer behavior appears wrong | Time scaling or PC load affecting cycle timing | Reset time scaling and reduce the PC load |
| Simulation runs but real hardware fails | Differences in hardware configuration, timing, or I/O behavior | Validate the hardware configuration and test with real I/O |

### Best Practices

1. Compile with no errors before starting simulation, and treat warnings seriously.
2. Build **test cases** as sequence tables or scripts, with clear expected results.
3. Reset the virtual CPU (memory reset) before each independent test run to guarantee a clean state.
4. Test **fault paths**, including sensor failures, module removal, and out-of-range values, using event tables and direct value manipulation.
5. Use **PLCSIM Advanced** with the API for regression tests, and keep test scripts under version control alongside the PLC project.
6. Model **process behavior** in an external simulator for closed-loop tests such as PID tuning approximations, keeping in mind that such results need verification on the real plant.
7. Document what simulation covered and what remains for site acceptance testing.

### Common Pitfalls

- Treating a successful simulation as proof of correct hardware behavior.
- Forgetting to enable the simulation-related project or block setting required for S7-1500 downloads.
- Selecting the wrong PG/PC interface and downloading to real hardware.
- Assuming timers and scan behavior match the target CPU.
- Leaving analog scaling and over-range logic untested.
- Not updating the tag list before API access, leading to stale or missing tags.
- Mixing virtual adapter and real network traffic, then wondering why devices cannot communicate.
- Neglecting to reset retained data between test runs.

**Conclusion**

PLCSIM and PLCSIM Advanced allow control logic to be developed, debugged, and regression-tested well before hardware is available. The integrated PLCSIM suits fast checks of program logic with SIM tables, while PLCSIM Advanced adds multiple instances, virtual networking, an API, and coupling with HMI and process simulators for virtual commissioning and automated testing. Because simulation cannot reproduce real hardware timing, electrical behavior, or every communication and technology function, results should be treated as evidence of logical correctness, followed by verification on the target system. Supported functions, settings, and API details vary by product version, so confirm specifics in the documentation matching the installed software.

**Related Topics**

- TIA Portal Openness for automated compile and download
- Virtual commissioning and digital twin concepts
- WinCC runtime simulation and HMI testing
- SIM tables, sequence tables, and event tables in depth
- PLCSIM Advanced Runtime API programming
- Automated PLC test frameworks and continuous integration
- PROFINET I-device and multi-instance simulation
- Simulating failsafe programs and their limits
- Process and machine simulation coupling (for example plant and mechatronic models)
- Site acceptance testing and factory acceptance testing procedures