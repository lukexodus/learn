## ICS Simulation Platforms and Virtual PLCs


### Overview

ICS simulation platforms and virtual PLCs let practitioners reproduce the behavior of industrial control systems in software. A **virtual PLC** (also called a soft PLC or software-based controller) executes control logic, typically written in IEC 61131-3 languages, on general-purpose hardware or in a virtual machine or container, instead of on dedicated controller hardware. An **ICS simulation platform** is a broader environment that combines virtual controllers, simulated field devices and processes, HMI or SCADA software, network emulation, and often security tooling, so that engineers and defenders can study operation, failure, and defense without touching a real process.

**Key Points**

- Simulation supports safe learning, control logic testing, detection engineering, architecture validation, incident response practice, and training. It removes physical risk and lets you snapshot, rebuild, and repeat experiments.
- Simulated behavior is an approximation. Timing determinism, hardware quirks, firmware bugs, and fault behavior differ from real controllers, so findings must be validated through engineering-approved procedures before influencing production.
- Simulation environments must be isolated from production networks. Use them only against systems you own or are explicitly authorized to test.
- Products, licenses, and features change quickly. [Unverified] Confirm current versions, licensing terms, and documentation for every tool named below before adopting it.

### Simulation Fidelity Levels

| Level | Description | Typical Use | Limitations |
| --- | --- | --- | --- |
| Protocol-level emulation | A program that answers protocol requests (for example, Modbus registers) with scripted or random values | Protocol analysis, monitoring tool testing | No control logic or process dynamics |
| Soft PLC with scripted I/O | Real IEC 61131-3 runtime driving simulated I/O | Logic development, HMI integration, training | Process behavior is only as good as the model |
| Soft PLC with process model | Runtime coupled to a dynamic plant model (tank, reactor, conveyor) | Realistic training, anomaly detection baselines | Modeling effort, model validity |
| Vendor emulation or virtualization | Vendor-supplied virtual controller running actual or near-actual controller firmware or logic engine | Logic verification, digital twin work | Licensing, vendor lock-in, limited availability |
| Hardware-in-the-loop (HIL) | Physical controller connected to a simulated plant through I/O interfaces | Highest realism for controller behavior | Cost, electrical integration, safety care |
| Full digital twin | Continuously synchronized model of a real plant and its control system | Operations optimization, what-if analysis | Complex, data-sensitive, often organization-specific |

**Key Points**

- Choose the lowest fidelity that meets the learning or testing goal. Higher fidelity increases cost and complexity.
- Hardware-in-the-loop is the bridge between purely virtual labs and real installations, and it requires care with electrical isolation and signal levels.

### Virtual PLC Concepts

#### Soft PLC Execution Model

A PLC executes a repeating scan cycle. A soft PLC reproduces this cycle in software:

1. Read inputs (from I/O drivers, a protocol client, or a simulation interface) into an input image.
2. Execute the user program (ladder diagram, function block diagram, structured text, sequential function chart, or instruction list).
3. Write the output image to outputs.
4. Perform communications and housekeeping.

The scan time is approximately:

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{comm}$$

On a real-time controller, $T_{scan}$ is bounded and predictable. On a general-purpose operating system, scheduling jitter can cause $T_{scan}$ to vary, so the virtual PLC may not meet the timing determinism of hardware.

#### Determinism and Real-Time Considerations

| Factor | Hardware PLC | Soft PLC on General-Purpose OS | Soft PLC on Real-Time OS or Hypervisor |
| --- | --- | --- | --- |
| Scan time jitter | Low, bounded | Higher, load-dependent | Low to moderate |
| I/O access | Dedicated backplane or fieldbus | Network or emulated I/O | Real-time fieldbus possible |
| Fault behavior | Defined by vendor | Depends on host OS | Defined by real-time stack |
| Suitability for production | Standard | Generally limited to non-critical or lab use | Used in production by some vendors |

**Key Points**

- Virtual PLCs in labs are learning tools. Production soft controllers and virtualized control platforms exist, but they use real-time-capable runtimes and vendor-validated architectures. [Unverified] Capabilities differ by vendor and product generation.
- Testing timing-sensitive behavior (for example, watchdogs and high-speed loops) in a non-real-time simulation can yield misleading conclusions.

#### IEC 61131-3 Programming Languages

| Language | Style | Common Use |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical, relay-like | Discrete logic, interlocks |
| Function Block Diagram (FBD) | Graphical, data flow | Analog control, continuous processes |
| Structured Text (ST) | Textual, Pascal-like | Complex math, algorithms |
| Sequential Function Chart (SFC) | Graphical state machine | Batch and sequential processes |
| Instruction List (IL) | Low-level textual | Deprecated in newer edition of the standard |

### Categories of Platforms and Tools

Names below are examples of categories and are not endorsements. [Unverified] Verify status, license, and maintenance before use.

| Category | Examples | Notes |
| --- | --- | --- |
| Open-source soft PLC runtimes | OpenPLC (runtime and editor), Beremiz, other IEC 61131-3 runtimes | Free, suitable for labs, supports common protocols such as Modbus |
| Commercial soft PLC runtimes | CODESYS Control runtimes, other vendor soft controllers | Trial or educational licenses may be available. Runtime licensing varies |
| Vendor simulators and emulators | Vendor programming-suite simulators (for example, PLC simulators bundled with engineering software) and vendor virtual controllers | Behavior close to vendor logic engines. Licensing and network exposure features vary |
| Protocol simulators and libraries | pymodbus, libmodbus, OpenDNP3, IEC 60870-5-104 libraries, open62541 and other OPC UA SDKs, libiec61850 | Build custom simulated devices programmatically |
| HMI and SCADA | ScadaBR, Ignition (trial or free editions), other community and commercial SCADA suites | Visualization, alarms, historian, tag databases |
| Flow-based and scripting tools | Node-RED, Python scripts | Fast process models and glue logic |
| Process and plant simulation | Python (SciPy), MATLAB/Simulink, Modelica-based tools, OpenModelica, FMI-based co-simulation | Dynamic plant models coupled to controllers |
| Cyber range and ICS security testbeds | Open-source and academic testbeds (for example, published water-treatment, smart grid, and power system testbeds), commercial cyber ranges | Combine simulated processes with security scenarios |
| Network emulation | GNS3, EVE-NG, Containerlab, Mininet | Build multi-zone topologies with virtual routers and firewalls |
| Containers and virtualization | Docker, Podman, KVM, Proxmox, VirtualBox | Package and reproduce environments |
| Security monitoring | Zeek with ICS parsers, Suricata, Security Onion, Malcolm | Detection practice on simulated traffic |
| Power system and grid simulation | Real-time digital simulators and open power-flow tools | Specialized for electric utility scenarios |

### Reference Architecture

```mermaid
flowchart TD
    subgraph SIM[Process Simulation Layer]
        P1[Plant model: tank, pump, valves]
    end
    subgraph CTRL[Virtual Control Layer]
        C1[Soft PLC runtime]
        C2[Protocol server: Modbus/TCP, OPC UA]
    end
    subgraph SUP[Supervisory Layer]
        S1[HMI / SCADA]
        S2[Historian]
    end
    subgraph ENG[Engineering Layer]
        E1[Engineering workstation: PLC editor]
    end
    subgraph SEC[Security and Monitoring]
        M1[Virtual firewall]
        M2[Passive monitor: Zeek / Suricata]
        M3[Log platform]
    end
    P1 -- sensor values --> C1
    C1 -- actuator commands --> P1
    C1 --- C2
    C2 --- S1
    S1 --- S2
    E1 -- download logic --> C1
    C2 -.mirrored traffic.-> M2
    M1 -.-> M2
    M2 --> M3
```

The process simulation layer plays the role of field devices and physical plant. It exchanges values with the soft PLC through an I/O interface, which may be a shared memory link, a protocol connection, or a co-simulation interface.

### Coupling a Virtual PLC to a Process Model

There are three common integration patterns.

| Pattern | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Protocol bridge | Simulation acts as a Modbus or OPC UA server or client to the soft PLC | Realistic network behavior, protocol traffic for monitoring | Added latency, synchronization effort |
| Direct I/O interface | Runtime-specific driver or shared memory links simulation and logic | Fast, simple | Less network realism |
| Co-simulation (FMI or similar) | Standardized interface exchanges values between tools at defined steps | Integrates dynamic models from different tools | Setup complexity, time-step management |

A discrete tank model driven by pump command $u_k \in \{0,1\}$ can be updated as:

$$h_{k+1} = h_k + \frac{\Delta t}{A}\left(u_k \, q_{pump} - q_{out}\right)$$

where $h$ is level, $A$ is tank area, $q_{pump}$ is pump flow, and $q_{out}$ is outflow. Choose $\Delta t$ small compared with the process time constant and the PLC scan time so that the model and controller interact stably.

**Example**

A conceptual Structured Text program implementing on/off control with hysteresis:

```plaintext
PROGRAM TankControl
VAR
    LevelRaw   : INT;      (* scaled input register from simulation *)
    PumpCmd    : BOOL;     (* output coil to simulation *)
    LowSP      : INT := 300;
    HighSP     : INT := 700;
    HighHigh   : INT := 900;
    TripActive : BOOL;
END_VAR

IF LevelRaw >= HighHigh THEN
    TripActive := TRUE;    (* independent high-level trip *)
END_IF;

IF TripActive THEN
    PumpCmd := FALSE;
ELSIF LevelRaw <= LowSP THEN
    PumpCmd := TRUE;
ELSIF LevelRaw >= HighSP THEN
    PumpCmd := FALSE;
END_IF;
END_PROGRAM
```

The simulation reads `PumpCmd`, advances the tank model, and writes the scaled level to `LevelRaw`. The high-high trip illustrates the separation between basic control and a protective function. In real plants, such safety functions are implemented in independent safety systems, not in the same control logic.

### Setting Up a Virtual PLC Environment

#### Typical Build Steps

1. **Prepare the host**: install a hypervisor or container runtime, and create an isolated virtual network with no route to production or home networks.
2. **Deploy the soft PLC runtime** in a VM or container, following the project's documentation for installation and network exposure.
3. **Install the engineering environment** (editor or IDE) on a separate engineering workstation VM.
4. **Create a simple logic project**, compile it, and download it to the runtime.
5. **Deploy the process simulation**, and connect it to the runtime through the chosen coupling pattern.
6. **Deploy HMI or SCADA** and map tags to PLC registers or OPC UA nodes.
7. **Add a firewall** between supervisory and control zones with default-deny rules.
8. **Add passive monitoring** on a mirrored interface.
9. **Snapshot** each VM in a clean, working state.
10. **Document** IP addressing, tags, and normal behavior.

#### Containerized Deployment Concept

Many open-source runtimes and simulators can be packaged as containers, so a full lab can be described declaratively.

```plaintext
# Conceptual docker-compose layout (structure only; image names are placeholders)
services:
  softplc:
    image: <softplc-runtime-image>
    networks: [control_net]
  process_sim:
    image: <process-simulation-image>
    networks: [control_net]
  scada:
    image: <scada-image>
    networks: [control_net, ops_net]
  monitor:
    image: <passive-monitor-image>
    networks: [mirror_net]
networks:
  control_net: { internal: true }
  ops_net:     { internal: true }
  mirror_net:  { internal: true }
```

Container networks marked internal have no external route. Traffic mirroring across container networks needs additional configuration (for example, a dedicated capture interface), and the exact method depends on the platform. [Unverified] Confirm the recommended approach in each tool's documentation.

**Key Points**

- Use pinned image versions and record them, so experiments are reproducible.
- Do not publish soft PLC ports to external interfaces, since simulated controllers typically lack authentication and hardening.

### Security Use Cases

| Use Case | Method | Outcome |
| --- | --- | --- |
| Passive asset and protocol discovery | Capture mirrored traffic from simulated devices | Inventory practice without touching real systems |
| Detection engineering | Generate normal and abnormal-but-benign traffic (for example, new master, changed polling rate, unusual function codes from your own test client) and tune rules | Baselines, rule tuning, false positive measurement |
| Segmentation testing | Validate allowed and denied flows across virtual firewall zones | Verified zone and conduit rules |
| Hardening exercises | Compare default and hardened configurations of lab hosts | Attack surface reduction skills |
| Logic integrity and change detection | Version control logic and detect unauthorized changes through configuration comparison | Change management practice |
| Backup and recovery drills | Destroy and restore PLC runtime, HMI project, and historian VMs | Recovery time measurement |
| Incident response exercises | Use lab logs as evidence during tabletop and technical drills | Response process refinement |
| Secure remote access design | Jump host, MFA, and session recording in front of the engineering workstation | Access control validation |
| Vendor tool and patch evaluation | Test firmware or software updates in simulation before production planning | Reduced change risk |

**Key Points**

- Simulated devices commonly lack real-world protections such as authentication, so results from attack-style experiments are only educational. Limit offensive testing to owned lab systems and focus on defensive learning.
- Public PCAP datasets can supplement live simulation for detection work.

### Digital Twins vs. Simulation

| Aspect | Simulation Lab | Digital Twin |
| --- | --- | --- |
| Purpose | Learning, testing, training | Mirror and analyze a specific real system |
| Data source | Synthetic or model-generated | Synchronized with live plant data |
| Fidelity | Variable, goal-driven | High, calibrated to the real asset |
| Risk | Low | Includes data protection and connectivity risks |
| Typical owner | Security, training, engineering teams | Operations, engineering, vendors |

A digital twin that ingests production data creates a data path into an engineering environment. That path must be secured and governed like any other OT connection, with one-way data flow where feasible. [Inference] Twins built from real configurations carry sensitive plant information, so their storage and access controls should match the sensitivity of the source system.

### Validation and Fidelity Assessment

Before trusting results, check how faithful the simulation is for the question at hand.

| Check | Question |
| --- | --- |
| Functional equivalence | Does the logic produce the same outputs for the same inputs as the target controller? |
| Timing | Are scan time and communication latency representative? |
| Protocol behavior | Does the simulator implement the same function codes, error handling, and limits as real devices? |
| Fault behavior | How does the simulation respond to malformed input, overload, or loss of communication? |
| Process dynamics | Does the plant model match real time constants and nonlinearities? |

A simple model error metric compares simulated output $y_{sim}$ with reference data $y_{ref}$ over $N$ samples:

$$RMSE = \sqrt{\frac{1}{N}\sum_{k=1}^{N}\left(y_{sim,k} - y_{ref,k}\right)^2}$$

A low $RMSE$ relative to the signal range indicates a closer match, and it reflects only the tested operating conditions.

**Key Points**

- Document known differences between the simulation and the target system, and state them when reporting conclusions.
- Behavior may vary by runtime version, host operating system, and configuration.

### Selecting a Platform

| Criterion | Questions to Ask |
| --- | --- |
| Learning objective | Logic, protocols, security monitoring, or full architecture? |
| Fidelity needed | Protocol stub, soft PLC, vendor emulation, or HIL? |
| Protocol support | Which protocols are needed (Modbus, OPC UA, DNP3, EtherNet/IP, S7, IEC 61850)? |
| Licensing and cost | Free, trial, educational, or commercial license? Are runtime and editor licensed separately? |
| Ecosystem and community | Documentation, active maintenance, examples |
| Automation and reproducibility | Scriptable, containerizable, version-controlled? |
| Integration | Compatible with HMI, historian, monitoring tools, and process models? |
| Resource footprint | CPU, memory, and disk needs |
| Vendor relevance | Does it reflect the vendor platforms used in your target environment? |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating simulation results as proof of production behavior | Unsafe or incorrect decisions | Validate through engineering-approved procedures |
| Exposing simulated controllers to a routable network | Unauthenticated services reachable by others | Isolated virtual networks and default-deny rules |
| Ignoring timing differences | Misleading performance conclusions | Note jitter, and use real-time runtimes when timing matters |
| Overly simple process models | Unrealistic baselines and weak detection tuning | Add noise, delays, disturbances, and alarms |
| Licensing violations | Legal exposure | Use trial, community, or educational licenses as permitted |
| No reproducibility | Cannot repeat or share experiments | Container images, pinned versions, infrastructure as code |
| Importing real plant configurations | Sensitive data leakage | Use synthetic or sanitized data |
| Using the same logic for control and protection | Poor safety-architecture understanding | Model independent protective functions separately |
| Unmaintained tools | Broken builds and security flaws in the lab | Check project activity and update within the isolated environment |
| Mixing lab and production credentials | Credential exposure | Lab-only accounts and separate identity stores |

### Implementation Roadmap

1. **Define objectives** and required fidelity.
2. **Select platform components** using the criteria above.
3. **Build an isolated network** with zones matching the target architecture at reduced scale.
4. **Deploy a soft PLC and a minimal process model**, and confirm closed-loop behavior.
5. **Add HMI and historian**, and record normal operating baselines.
6. **Add segmentation and passive monitoring.**
7. **Snapshot and version-control** configurations and logic.
8. **Run structured exercises** (discovery, detection, segmentation validation, recovery).
9. **Assess fidelity** and document limitations.
10. **Scale up** with additional processes, physical devices (HIL), or vendor emulation as objectives require.

### Platform Layering Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" role="img" aria-label="Simulation fidelity ladder">
<title>Simulation Fidelity Ladder (svg_diagram)</title>
<rect width="700" height="280" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Simulation Fidelity Ladder (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="middle">
<rect x="60" y="205" width="140" height="45" fill="#dbeafe" stroke="#1d4ed8" />
<text x="130" y="225">Protocol</text>
<text x="130" y="240">emulation</text>



```
<rect x="200" y="170" width="140" height="80" fill="#dcfce7" stroke="#15803d" />
<text x="270" y="205">Soft PLC +</text>
<text x="270" y="220">scripted I/O</text>

<rect x="340" y="135" width="140" height="115" fill="#fef9c3" stroke="#a16207" />
<text x="410" y="185">Soft PLC +</text>
<text x="410" y="200">process model</text>

<rect x="480" y="100" width="140" height="150" fill="#fee2e2" stroke="#b91c1c" />
<text x="550" y="165">Hardware-in-</text>
<text x="550" y="180">the-loop</text>
```

</g>
<g font-family="sans-serif" font-size="11" fill="#444444" text-anchor="middle">
<text x="350" y="60">Increasing realism, cost, and integration effort</text>
<line x1="80" y1="70" x2="620" y2="70" stroke="#444444" stroke-width="1.5" />
<text x="350" y="270">Illustrative ordering. Vendor emulation and digital twins occupy positions that depend on the product and configuration.</text>
</g>
</svg>

### Conclusion

ICS simulation platforms and virtual PLCs provide a safe, repeatable way to learn control logic, protocol behavior, network architecture, monitoring, and recovery. The most effective approach starts with a low-fidelity, isolated environment built from a soft PLC runtime, a simple process model, an HMI, and passive monitoring, then adds fidelity through richer plant models, vendor emulation, or hardware-in-the-loop as objectives demand. Because simulations approximate real systems, practitioners should document known differences in timing, protocol behavior, and fault response, keep environments isolated and reproducible, respect licensing, and treat lab findings as inputs to, rather than substitutes for, engineering-validated decisions in production.

**Related Topics**

- OpenPLC runtime installation and IEC 61131-3 program deployment
- CODESYS soft PLC configuration and licensing models
- Modbus/TCP simulator design with pymodbus
- OPC UA server and client simulation with open62541
- FMI co-simulation of plant models with control logic
- Hardware-in-the-loop testbed design for ICS
- Building ICS security testbeds and cyber ranges
- Network emulation for OT topologies with GNS3 and Containerlab
- Digital twin architecture and data flow security
- Detection engineering with Zeek and Suricata on simulated ICS traffic