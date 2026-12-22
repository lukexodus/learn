## Simulation with PLCSIM


### Overview

**SIMATIC S7-PLCSIM** is Siemens' software simulator for S7 controllers. It lets you download a TIA Portal project to a virtual CPU running on a PC, then test program logic, diagnostics, communication and technology functions without physical hardware. Three related products cover different needs:

| Product | Description | Typical Use |
| --- | --- | --- |
| **S7-PLCSIM** (for S7-300/400, classic) | Legacy simulator tied to STEP 7 V5.x and early TIA Portal use | Maintenance of older projects. [Unverified] Not covered further here |
| **S7-PLCSIM V1x/V1x+ (S7-1200/S7-1500 simulator)** | Simulator bundled or licensed with TIA Portal, started from the TIA Portal toolbar | Offline logic testing, quick unit tests, training |
| **S7-PLCSIM Advanced** | Standalone virtual controller platform with an API, virtual Ethernet adapters, TCP/IP communication and multiple instances | Virtual commissioning, integration with third-party tools, automated testing, digital twins |

[Unverified] Product names, version numbers, licensing terms, supported CPU families and feature sets differ between TIA Portal and PLCSIM releases. Always match the PLCSIM version to the TIA Portal version and check the compatibility table in the product documentation.

**Key Points**

- A simulated CPU runs your compiled program, but it does not reproduce all hardware behavior. Timing, I/O electrical behavior, drive dynamics and network performance are approximations or are not modeled.
- Simulation reduces commissioning risk and cost, yet it does not replace testing on real hardware.
- A project downloaded to PLCSIM is a normal TIA Portal download target, which keeps the engineering workflow the same.

```mermaid
flowchart LR
    A["TIA Portal project"] --> B["Compile"]
    B --> C["Download to simulated CPU"]
    C --> D["Virtual CPU in PLCSIM"]
    D <--> E["I/O tables, watch tables, scripts, API"]
    D <--> F["HMI runtime or WinCC simulation"]
    D <--> G["External tools: OPC UA clients, SCADA, 3D plant models"]
```

---

### Architecture and Capabilities

#### S7-PLCSIM (TIA Portal Integrated Simulator)

The integrated simulator is started from TIA Portal (Online, Simulation, Start simulation) and shows a compact view with a CPU control panel and optional project view with tables.

| Feature | Notes |
| --- | --- |
| CPU control panel | RUN, STOP, MRES buttons and status indicators |
| SIM table | Table of I/O, memory and tags, with read and write access |
| Sequence table (event table) | Timed or event-driven sequences of value changes |
| Supported CPUs | S7-1200 and S7-1500 families, within the limits of the version. [Unverified] Some CPU types, firmware versions and special functions are not supported |
| Communication | Typically via a PLCSIM virtual connection to TIA Portal itself and to HMI runtime on the same PC. Network communication with external devices is limited |
| Memory card behavior | Simulated, and persistence works differently from a real card |

#### S7-PLCSIM Advanced

PLCSIM Advanced runs virtual controllers as instances that behave closer to real devices.

| Capability | Description |
| --- | --- |
| Multiple instances | Several virtual CPUs can run in parallel on one PC, each with its own name and IP address |
| Virtual Ethernet adapter | A software network adapter with its own IP range, so instances can talk to the PC, to each other, and to external hosts as separate nodes |
| TCP/IP and S7 communication | Allows S7 communication, open user communication, OPC UA and Web Server access, with limits depending on version and CPU |
| API | A programming interface (for example .NET, C++ and a Python wrapper) to control instances, read and write tags, and manage time. [Unverified] The exact language bindings and calls depend on the PLCSIM Advanced version |
| Runtime modes | Synchronization between simulated time and wall-clock time can be configured, including accelerated or stepped operation |
| Distributed I/O | PROFINET IO devices can be represented through the simulation of an IO system (support is limited). [Unverified] Use only what the documentation lists as supported |
| Technology objects | Motion control, PID and counting objects can run. Behavior of hardware-dependent parts is simulated or limited |
| Virtual time | Time can be sped up, slowed, or controlled step by step to test long processes quickly |

[Unverified] Concurrent instance counts, licensing per instance, supported communication protocols and performance depend on the licensed edition and PC hardware.

---

### Starting a Simulation

#### Integrated Simulator Workflow

1. In TIA Portal, select the PLC in the project tree.
2. In the toolbar choose **Start simulation** (or Online, Simulation, Start). PLCSIM opens.
3. In the hardware configuration, check that the CPU type and firmware version are supported by the simulator. Compile the project.
4. Download to the simulated CPU. In the **Extended download** dialog, select the **PN/IE** interface type and the **PLCSIM** connection entry.
5. In the CPU panel, switch the CPU to RUN.
6. Use the SIM table or a watch table in TIA Portal to change inputs and observe outputs.

**Key Points**

- During the first download, the project may ask whether to start the simulation. Confirm and load the hardware configuration and software.
- After modifying the hardware configuration, a full download to the simulator is needed. Changes in software only usually allow a software download.
- Remember to stop the simulation before changing the compile target or switching between hardware and simulator, to avoid downloading to the wrong target.

#### PLCSIM Advanced Workflow

1. Open the PLCSIM Advanced control panel and select the network adapter, for example **PLCSIM Virtual Eth. Adapter**.
2. Create an instance: give it a name, choose the CPU type, and set the IP address of the instance. The address must be in the subnet of the adapter.
3. Start the instance. It appears as a virtual CPU in **Accessible devices** in TIA Portal when the programming device is set to use the same adapter.
4. In TIA Portal, choose the matching adapter and download the program. Place the CPU in RUN.
5. Optionally open the Web Server or OPC UA of the virtual CPU, if it is enabled in the project and supported.
6. Use the API or a script to control the instance and write test sequences.

**Typical Parameters of an Instance**

| Parameter | Description |
| --- | --- |
| Instance name | Unique name used by the API and by the control panel |
| CPU type and firmware | Must match the project hardware configuration |
| IP address and subnet mask | Used by TIA Portal, HMI, and other nodes |
| Communication interface | Virtual adapter (TCP/IP) or software-only (the "PLCSIM" interface type) |
| Operating mode on start | Run, stop, or last mode |
| Time mode | Wall-clock or controlled time |
| Storage path | Location of the virtual memory card data. [Unverified] Persistence behavior differs by version |

[Unverified] The names of the controls and fields vary by version.

---

### Testing Techniques

#### Manual Testing with Tables

| Tool | Description |
| --- | --- |
| **SIM table** | Lists inputs and outputs by address or symbol. You set inputs and monitor outputs |
| **Watch table** | The TIA Portal tool, usable with the simulator in the same way as with a real CPU |
| **Force table** | Not typically needed in simulation. [Unverified] Support can differ from hardware behavior |
| **Program status** | Works as online monitoring on the simulated CPU, with the same tools used for hardware |

Typical manual checks:

- Set start and stop inputs and verify motor outputs and interlocks.
- Modify analog input raw values (for example 0 to 27648) and verify scaled results.
- Trigger fault inputs and verify alarms and safe states.

**Example: Analog Input Test Values**

For a unipolar 4 to 20 mA input scaled from 0 to 27648 to an engineering range of 0 to 100 bar:

$$p = \frac{x}{27648} \times 100$$

| Raw value $x$ | Expected pressure |
| --- | --- |
| 0 | 0 bar |
| 6912 | 25 bar |
| 13824 | 50 bar |
| 27648 | 100 bar |

In the simulator, write the raw values to the input address (for example `%IW64`) and compare the scaled tag against the table. Test values just outside the range (for example -1 or 28000) to verify clamping or error detection.

#### Sequence (Event) Tables

A **sequence table** applies predefined changes to inputs over time or on conditions. It automates repetitive tests, such as simulating a conveyor with a product detected after 2 seconds and a full tank after 15 seconds.

| Column | Meaning |
| --- | --- |
| Time or event | When the value is applied, relative to the start or to a trigger tag |
| Address or tag | What to change |
| Value | The new value |
| Wait / condition | A tag state to wait for |

#### Simulating Process Behavior in the PLC Program

A common technique is a **simulation function block** that models a physical process inside the CPU or in a second virtual CPU. For example, a tank level model:

$$L_{k+1} = L_k + \frac{T_s}{A}\,(Q_{in} - Q_{out})$$

where $L$ is the level, $T_s$ the sample time, $A$ the tank cross-section area, and $Q_{in}$, $Q_{out}$ the inflow and outflow.

```pascal
// FB "FB_TankSim": executed in a cyclic interrupt OB with a fixed sample time Ts
VAR_INPUT
    inValveOpen  : Bool;
    outValveOpen : Bool;
    ts           : Real;   // sample time in seconds
END_VAR
VAR_OUTPUT
    level        : Real;   // level in meters
END_VAR
VAR
    area         : Real := 2.0;   // m^2
    qInMax       : Real := 0.010; // m^3/s
    qOutMax      : Real := 0.008; // m^3/s
END_VAR
VAR_TEMP
    qIn  : Real;
    qOut : Real;
END_VAR

BEGIN
    IF #inValveOpen THEN #qIn := #qInMax; ELSE #qIn := 0.0; END_IF;
    IF #outValveOpen THEN #qOut := #qOutMax; ELSE #qOut := 0.0; END_IF;

    #level := #level + (#ts / #area) * (#qIn - #qOut);

    // Physical limits
    IF #level < 0.0 THEN #level := 0.0; END_IF;
    IF #level > 3.0 THEN #level := 3.0; END_IF;
END_FUNCTION_BLOCK
```

The model output is then mapped to the analog input tag that the control program reads. Keep the simulation blocks in a separate, clearly marked group, and remove or disable them for the real hardware build, for example with a conditional **simulation enable** tag or a separate project variant.

[Inference] A model inside the same CPU shares the cycle time and memory with the control program, so measurements of scan time are no longer representative. Use a second PLCSIM Advanced instance for the model when timing matters.

#### Simulation of Failures

Typical fault tests to run:

| Fault | How to simulate |
| --- | --- |
| Sensor wire break | Write an out-of-range raw value, such as -32768 or a value defined by the module's overflow/underflow limits |
| Valve fails to open | Hold the feedback input at false |
| Station failure | Stop the simulated device or instance, or disable it with `D_ACT_DP` where the simulation supports it |
| Communication loss | Stop the partner instance or disconnect the virtual adapter |
| Power cycle | Switch the CPU to STOP, then RUN, or restart the instance, and check startup logic |

---

### PLCSIM Advanced API and Automation

#### Concept

The API lets an external program create and control instances, read and write tags, change operating states and manage time. It is the basis for automated tests, continuous integration pipelines and virtual commissioning with other software.

**Typical Operations**

| Operation | Purpose |
| --- | --- |
| Register or create instance | Establish a handle to a virtual CPU |
| Power on, run, stop, memory reset | Control the CPU lifecycle |
| Read and write tags | Access by symbolic name or by absolute address. [Unverified] Symbolic access may require the project's tag information to be exported or loaded in the instance |
| Time control | Run in wall-clock time, pause, or advance by a number of cycles |
| Events | Subscribe to mode changes, cycle completion and similar events |
| Download and upload | [Unverified] Support depends on the version |

**Example: Automated Test Outline (Python-style pseudocode)**

```python
# Pseudocode only. The module name and function names are illustrative,
# and differ between the available API wrappers and versions.
import plcsim_api as sim   # hypothetical wrapper

inst = sim.attach("Line1_PLC")        # attach to an existing instance by name
inst.set_mode("RUN")

def test_motor_start():
    inst.write("Start_PB", False)
    inst.write("Stop_PB", False)
    inst.run_cycles(5)
    assert inst.read("Motor_Run") is False

    inst.write("Start_PB", True)
    inst.run_cycles(2)
    inst.write("Start_PB", False)
    inst.run_cycles(2)
    assert inst.read("Motor_Run") is True          # seal-in holds

    inst.write("Stop_PB", True)
    inst.run_cycles(2)
    assert inst.read("Motor_Run") is False

test_motor_start()
print("Test passed")
```

Treat this as an outline of structure: arrange the initial state, apply stimuli, advance time, check outputs. Adapt it to the actual API of your installed version.

**Key Points**

- Prefer deterministic stepping, where the API advances a fixed number of cycles, over sleeping on wall-clock time. Tests become repeatable and run faster.
- Reset the CPU between tests (memory reset and download) so that retentive data and leftover state do not leak across tests.
- Store expected values in a table or a data file, so that new test cases do not require changing the test code.

#### Time Control and Synchronization

PLCSIM Advanced can run virtual time at a different rate from the wall clock. If simulated time runs at a speed factor $k$:

$$t_{sim} = k \cdot t_{wall}$$

A 10-minute process timer completes in $10/k$ minutes of real time. With $k = 10$, it takes 1 minute. [Unverified] The achievable speed factor depends on the PC performance, the program size and the connected tools. Timers inside the CPU follow the simulated time when the time mode is configured for it. External tools that run on wall-clock time may then go out of step.

---

### Virtual Commissioning

**Virtual commissioning** connects the virtual controller to a **plant model** (a simulation of machines, sensors and actuators) so that the control program is tested against realistic behavior before the machine exists.

| Element | Role |
| --- | --- |
| Virtual controller | PLCSIM Advanced instance running the real program |
| Plant model | A physics or kinematic simulation, for example SIMIT, NX MCD, Plant Simulation or a third-party tool. [Unverified] Available integrations depend on the tool and version |
| Signal interface | Connection of the model's sensors and actuators to the PLC's I/O addresses, through the API, a shared memory interface, PROFINET simulation, or OPC UA |
| Virtual HMI | WinCC Runtime or Unified PC runtime connected to the instance |

```mermaid
flowchart LR
    M["Plant model: kinematics, sensors, drives"] <--> I["Signal interface: API, OPC UA, shared memory, virtual PROFINET"]
    I <--> P["PLCSIM Advanced instance running the control program"]
    P <--> H["HMI runtime"]
    P --> D["Diagnostics, trace, logs"]
    T["Test automation scripts"] --> P
    T --> M
```

#### Benefits and Limits

| Benefit | Limit |
| --- | --- |
| Parallel development of mechanics and control | Model accuracy decides how useful the tests are |
| Earlier detection of logic and sequence errors | Real network timing, jitter and electrical behavior are not reproduced |
| Safe testing of hazardous or rare conditions | Safety functions and certified safety hardware need proper testing on real devices |
| Repeatable regression tests | Setup effort for the model and the signal interface can be large |

---

### HMI and Communication in Simulation

| Scenario | Approach |
| --- | --- |
| HMI testing with the integrated simulator | Start the HMI runtime simulation from TIA Portal, and select the PLCSIM connection in the HMI connection settings |
| HMI with PLCSIM Advanced | Connect the HMI runtime to the instance's virtual IP address. The runtime can be on the same PC or on another PC that can reach the virtual adapter |
| OPC UA client testing | Enable the OPC UA server in the project, download to the instance, and connect a client to `opc.tcp://<instance-ip>:4840`. [Unverified] Server availability in simulation depends on the version |
| Web Server | Enable the Web Server in the CPU properties and open `https://<instance-ip>`. [Unverified] Support depends on the version |
| Controller-to-controller | Use two instances in the same subnet and configure S7 or open user communication between them |
| PROFINET devices | The simulator represents IO devices through the configuration. Real or third-party device behavior is not reproduced unless a device simulator is used. [Unverified] |

**Network Setup Notes**

- The virtual adapter and the real network cards are separate. Whether instances can be reached from other PCs depends on the PC's network and firewall configuration, and sometimes on routing or bridging the virtual adapter.
- Keep instance IP addresses unique, and keep them in a subnet that does not overlap with real plant networks, to avoid conflicts if the PC is connected to a plant network.
- Windows firewall rules may block the virtual adapter. Allow the required ports for the specific protocols.

---

### Technology Objects in Simulation

| Technology | Simulation behavior |
| --- | --- |
| PID_Compact and similar | Run as in a real CPU, but tuning needs a plant model that responds like the process. Pretuning against a static or unresponsive input fails |
| Motion control axes | An axis can often be commanded, and the simulated axis follows the commanded motion. The drive and the mechanics are not modeled. [Unverified] Support differs by instruction and axis type |
| Counters and technology modules | Hardware counting is not driven by real pulses. Write the count values or use a model |
| Safety (F-CPU) | [Unverified] Support for fail-safe CPUs in simulation is restricted by version. Check the documentation |

**Key Points**

- Use a simple first-order or integrating process model to test the PID start-up and tuning behavior. The simulated plant should have a similar time constant and dead time to the real process.
- Use a trace to record the simulated loop response and to compare it with the expected performance.

---

### Limitations and Differences from Hardware

| Area | Typical Difference |
| --- | --- |
| Scan and cycle timing | The cycle time depends on the PC, not on the CPU's hardware. [Inference] Do not use simulated cycle times for performance sign-off |
| I/O | There is no electrical behavior, no wire-break detection from real modules unless simulated, and no signal noise or filtering |
| Diagnostics | System diagnostics reflect the configuration, but many real hardware faults cannot occur |
| Distributed I/O | Device startup, name assignment and topology behavior are not the same as in a real PROFINET network |
| Memory | Memory limits and card behavior may not match the real CPU |
| Firmware | Specific firmware bugs and features may be missing. Keep the simulated firmware version equal to the target |
| Interrupt latency | Hardware interrupts and isochronous modes do not reproduce hardware timing |
| Communication | Throughput, latency and the number of connections differ from the real device |
| Know-how protection and licensing | Protected blocks and some licensed functions can behave differently or be unsupported. [Unverified] |

[Unverified] Treat any item in this table as version-dependent, and verify it in the documentation of the PLCSIM version in use.

---

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Download to the simulator fails | Wrong CPU type or firmware for the simulator, wrong interface selected, simulation not started | Check the CPU support list, select the PLCSIM interface in the download dialog, restart the simulation |
| CPU goes to STOP right after download | A missing OB for a startup event, a program error, or a configuration inconsistency | Read the diagnostic buffer. Add the required OBs |
| Instance not visible in Accessible devices | Wrong adapter selected in TIA Portal, IP address conflict, firewall rules | Select the PLCSIM virtual adapter, check the IP address, adjust the firewall |
| HMI cannot connect | HMI connection points to a different IP or interface, the instance is in STOP | Check the connection settings and the CPU state |
| Tags not found through the API | The tag is optimized or not exported, symbolic access not enabled, name mismatch | Check the tag's accessibility, reload the tag list, use exact names |
| Timers behave unexpectedly | Time mode differs from wall-clock, or the speed factor is not 1 | Check the time settings, and the clock of external tools |
| Simulation is slow | High CPU load on the PC, many instances, heavy HMI or model | Reduce instances, close other applications, raise the PC resources |
| Behavior differs from hardware | A simulation limit | Compare against the limitations table, and confirm on real hardware |
| PID tuning fails | The simulated process does not react realistically | Use a plant model with proper dynamics |
| Retentive data is lost | Memory reset or a new download clears it | Check how the instance stores data, and avoid unneeded resets |

---

### Best Practices

- Match the PLCSIM version, firmware and CPU type to the TIA Portal project and to the target hardware.
- Keep the simulation and the real hardware builds clearly separated, for example with project variants, library elements marked for simulation, or an explicit simulation-enable switch that cannot be active on a real machine.
- Write test cases first for critical logic such as interlocks, safe states and error handling, and run them every time the program changes.
- Prefer deterministic, stepped tests (cycle-based) over fixed-time waits.
- Use a plant model for anything with dynamics: control loops, motion, filling and heating.
- Test failure cases and recovery, such as wire break, station failure, communication loss and power cycles, as carefully as normal operation.
- Archive the test scripts, the sequence tables, and the model parameters together with the project.
- Keep a short list of known simulation differences for your project, and mark which tests must be repeated on hardware.
- Do not treat a passed simulation as final approval. Re-run key tests on the real equipment during commissioning, especially safety functions and timing-critical parts.

**Conclusion**

PLCSIM allows you to run and test Siemens control programs without hardware. The integrated simulator is quick for logic checks with SIM tables and sequence tables. PLCSIM Advanced extends this with multiple instances, virtual networking, an API, time control and connections to plant models for virtual commissioning and automated testing. Effective use combines a clear test plan, a realistic process model where dynamics matter, and awareness of the limits that separate a simulated CPU from real hardware. Product features, supported CPUs, protocols and performance depend on the PLCSIM and TIA Portal versions, so verify them against the documentation for your setup, and confirm critical behavior on the real machine.

**Hands-On Exercises**

1. Create a project with a simple motor start/stop program, start the integrated simulator, download, and test the seal-in logic using a SIM table.
2. Build a sequence table that simulates a product sensor and a fault input, and check that the program reacts in the right order.
3. Write the `FB_TankSim` block, connect its level output to the analog input scaling of a `PID_Compact` loop, and run pretuning in the simulator. Record the response with a trace.
4. Create a PLCSIM Advanced instance with a fixed IP address, download the project over the virtual adapter, and connect an HMI runtime and an OPC UA client.
5. Write an automated test (using the API of your version) that applies a start command, advances 10 cycles, and checks the motor output. Add a failure case for a sensor wire break.
6. Run a test with accelerated virtual time and compare a 5-minute timer's completion time against the speed factor you set.

**Related Topics**

- PLCSIM Advanced API usage (.NET, C++ and Python wrappers)
- Virtual commissioning with SIMIT and NX Mechatronics Concept Designer
- Digital twin workflows for automation projects
- Unit testing frameworks and continuous integration for PLC programs
- Plant modeling basics: first-order systems, dead time and integrators
- WinCC and Unified HMI simulation with virtual controllers
- OPC UA and Web Server testing on virtual CPUs
- Technology object tuning with the Trace function
- Safety program testing and F-CPU simulation limits
- Archive, version control and test documentation for TIA Portal projects