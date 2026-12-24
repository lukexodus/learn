## Building a Home ICS Test Lab


### Overview

A home ICS test lab is a small, isolated environment where practitioners can learn industrial protocols, control logic, network architecture, monitoring, and defensive techniques without risking a real process. Because industrial equipment can affect physical systems, the lab's guiding principles are isolation, safety, and legal clarity: the lab must be air-gapped or tightly segmented from home and internet networks, must not control anything hazardous, and must be used only against systems the builder owns.

**Key Points**

- A lab supports learning and defensive skill building: protocol analysis, segmentation design, monitoring, hardening, backup and restore, and incident response practice.
- A lab can be built entirely virtually (no cost), with low-cost hardware (hundreds of dollars), or as a hybrid that mixes simulated and physical devices.
- Never connect lab equipment to real industrial processes, and never point lab tooling at networks or devices you do not own or have written permission to test.
- Behavior of simulators, firmware, and tools varies by version and platform. [Unverified] Confirm current versions, licensing terms, and documentation before purchase or installation.

### Lab Goals and Scope

| Goal | Typical Lab Activities | Minimum Components |
| --- | --- | --- |
| Protocol literacy | Capture and dissect Modbus/TCP, DNP3, EtherNet/IP, S7comm, OPC UA, IEC 61850 | Simulated devices, packet capture tool |
| Architecture and segmentation | Build Purdue-style levels, DMZ, firewall rules, zones and conduits | Virtual firewall, multiple virtual networks |
| Defensive monitoring | Passive asset discovery, anomaly detection, log collection | Span/mirror source, monitoring VM |
| Hardening and configuration | Account controls, disabling services, baselines | HMI/SCADA VM, PLC or soft PLC |
| Resilience | Backup and restore of logic and configurations | Engineering workstation VM, storage |
| Incident response | Tabletop and technical drills on isolated data | Logging stack, snapshots |
| Secure remote access | Jump host, MFA, session logging | Bastion VM, VPN or gateway |

Define the goals first. They determine budget and complexity, and prevent buying hardware that goes unused.

### Safety, Legal, and Ethical Ground Rules

1. **Isolation**: Keep the lab on a separate physical switch or an isolated virtual network with no route to the home LAN or internet unless deliberately and temporarily bridged for updates.
2. **No real processes**: Use lamps, small motors at safe voltage, indicator LEDs, or pure simulation. Avoid mains-voltage loads, heaters, pumps with fluids, or anything that can cause injury or damage.
3. **Electrical safety**: Use properly rated power supplies, fusing, and enclosures. If working with mains-powered devices, follow local electrical codes or use pre-assembled low-voltage kits.
4. **Authorization**: Only test equipment you own. Scanning or probing third-party or internet-exposed industrial systems can be illegal and can disrupt real operations.
5. **Software licensing**: Use vendor trial, community, or educational licenses as permitted. Do not use pirated engineering software.
6. **Data hygiene**: Do not import real plant configurations, credentials, or proprietary documents into the lab.
7. **Malware handling**: Defensive labs generally analyze traffic and logs rather than run live malware. If analyzing malware samples, do so only in a fully isolated environment following established handling practices, and prefer sanitized captures and public datasets.

### Lab Architecture Options

| Option | Description | Cost Tendency | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Fully virtual | Hypervisor hosts simulated PLCs, HMI, historian, firewall, and monitoring | Lowest | Snapshots, easy rebuild, scalable | No real hardware behavior, timing differs |
| Low-cost physical | Single-board computers and entry-level PLCs on a switch | Low to moderate | Real protocol stacks and hardware quirks | Limited scale, electrical care needed |
| Hybrid | Virtual infrastructure plus a few physical PLCs and I/O | Moderate | Balanced realism and flexibility | Integration effort |
| Vendor training kit or trainer | Pre-built panel with PLC, I/O, and HMI | Higher | Safe, structured, realistic | Cost, vendor lock-in |
| Cloud or hosted ranges | Remote training environments | Subscription | No hardware | Less control, ongoing cost |

**Key Points**

- Start virtual, and add physical devices when a specific learning goal requires them.
- Physical devices teach things simulators cannot, such as firmware update behavior, hardware-specific quirks, and fragility under unusual traffic.

### Reference Architecture

```mermaid
flowchart TD
    subgraph L4[Enterprise Zone - Simulated IT]
        A1[Windows/Linux VM: file server]
        A2[Analyst workstation]
    end
    subgraph DMZ[Industrial DMZ]
        B1[Jump host / bastion]
        B2[Historian replica]
        B3[Patch and file staging]
    end
    subgraph L3[Operations Zone]
        C1[SCADA server VM]
        C2[Historian VM]
        C3[Engineering workstation VM]
    end
    subgraph L2[Control Zone]
        D1[HMI VM]
    end
    subgraph L1[Field / Control Devices]
        E1[Soft PLC]
        E2[Physical PLC]
        E3[Simulated RTU / IED]
    end
    F1[Virtual firewall]
    M1[Monitoring VM with mirrored traffic]
    A1 --> F1
    A2 --> F1
    F1 --> B1
    F1 --> B2
    B1 --> C3
    B2 --> C2
    C1 --> D1
    D1 --> E1
    D1 --> E2
    C1 --> E3
    F1 -.mirror.-> M1
```

The layout follows a Purdue-style model with a demilitarized zone between simulated IT and OT. Adapt the number of zones to the available resources, since even a two-zone design (IT and OT with one firewall) teaches core segmentation principles.

### Hardware Planning

#### Compute Host

| Component | Suggested Baseline | Notes |
| --- | --- | --- |
| CPU | 6 or more cores with virtualization support | Nested virtualization helps if running a hypervisor inside a VM |
| Memory | 32 GB or more | Multiple Windows VMs consume memory quickly. 16 GB is workable for a minimal lab |
| Storage | 500 GB to 1 TB SSD | Snapshots and images grow quickly |
| Network | 2 or more network interfaces, or a USB adapter | Needed for physical isolation and traffic mirroring |
| Power | Standard desktop or used workstation or server | Used enterprise hardware is common, though noise and power draw vary |

#### Networking Gear

| Item | Purpose | Notes |
| --- | --- | --- |
| Managed switch with VLANs and port mirroring (SPAN) | Segmentation and passive monitoring | Entry-level managed switches often support both |
| Small firewall appliance or virtual firewall | Zone enforcement | Open-source firewall distributions run on a VM or small appliance |
| Network tap (optional) | Passive capture without switch configuration | Useful for capturing lossless traffic |
| Cables and labeling | Physical clarity | Label everything, since cabling errors cause confusing faults |
| USB serial adapters | Access to serial-based devices and consoles | Some legacy protocols use serial links |

#### Physical Control Devices (Optional)

| Device Type | Examples of Categories | Notes |
| --- | --- | --- |
| Entry-level PLC | Small programmable logic controllers and educational logic modules | Choose devices with documented protocols and available free or low-cost programming software |
| Single-board computer as PLC or protocol server | Boards running open-source PLC runtimes or protocol libraries | Cheap and flexible. Timing and I/O are not industrial-grade |
| Remote I/O and sensors | Low-voltage digital and analog I/O modules, push buttons, indicator lamps | Use safe low-voltage circuits |
| HMI panel (optional) | Small touchscreen HMI | Often expensive, and a virtual HMI is a reasonable substitute |
| Educational trainer kits | Sealed panels with lamps, switches, and motors | Safer for beginners, and an easy path to realistic behavior |

Prefer secondhand entry-level equipment only from reputable sources, and reset it to a known state. Some used devices carry locked configurations or unknown provenance, so verify before connecting them to your engineering workstation.

### Software and Simulation Components

| Function | Open-Source or Free Options (Categories and Examples) | Notes |
| --- | --- | --- |
| Hypervisor | KVM/libvirt, Proxmox VE, VirtualBox, VMware Workstation Player or ESXi (where licensing allows) | Choose based on hardware and familiarity |
| Soft PLC / runtime | OpenPLC, CODESYS-based runtimes (license terms apply) | Supports IEC 61131-3 languages |
| Protocol simulators | Modbus simulators and libraries (for example, pymodbus, diagslave-style tools), DNP3 and IEC 60870-5-104 stacks, OPC UA SDKs and demo servers, IEC 61850 libraries | Availability and maintenance status vary. [Unverified] Confirm current project status |
| HMI / SCADA | ScadaBR, Ignition (trial or free editions subject to licensing), other community SCADA packages | Check current licensing and features |
| Process simulation | Simple Python or Node-RED models, physical process simulators | Model a tank, conveyor, or heat exchanger to drive I/O values |
| Firewall / router | pfSense, OPNsense, VyOS, or Linux nftables | For zones, conduits, and rule practice |
| Packet capture and analysis | Wireshark, tshark, tcpdump | Protocol dissectors exist for many industrial protocols |
| Passive OT monitoring | Zeek with ICS protocol parsers, Suricata, Security Onion, Malcolm | Useful for detection and asset discovery practice |
| Log management | Elastic stack, Graylog, Wazuh, Loki with Grafana | Central logging and dashboards |
| Traffic replay | tcpreplay with public PCAPs | Practice detection on recorded data without live devices |
| Configuration and backup | Git for logic and configuration versioning | Teaches change control and restore |
| Jump host / remote access | Apache Guacamole, SSH bastion, VPN gateway | Practice controlled remote access with logging |

**Key Points**

- Tool ecosystems change quickly. [Unverified] Names, features, and licenses above are examples, so check each project's documentation for current status.
- Public PCAP collections and educational datasets let you practice analysis without any live device.

### Step-by-Step Build Plan

1. **Define objectives and budget**: choose two or three learning goals for the first phase.
2. **Prepare the host**: install a hypervisor, enable virtualization in firmware, and plan storage layout.
3. **Create isolated virtual networks**: define at least an IT network, a DMZ, and an OT network. Do not bridge them to the home LAN.
4. **Deploy the firewall VM**: give it one interface per zone and default-deny between zones.
5. **Deploy simulated field devices**: a soft PLC or protocol simulator serving values, with a simple process model behind it.
6. **Deploy HMI or SCADA and historian VMs** and connect them to the simulated devices.
7. **Add an engineering workstation VM** with PLC programming software (where licensing allows).
8. **Add monitoring**: mirror traffic from the OT network into a monitoring VM running packet capture and passive detection tools.
9. **Add a jump host in the DMZ** as the only path for administrative access into the OT zone.
10. **Snapshot the clean baseline** of every VM.
11. **Document the lab**: network diagram, IP plan, credentials (lab-only), and configuration notes.
12. **Run exercises and iterate**, adding physical devices and complexity as needs emerge.

#### Example IP and Zone Plan

| Zone | Subnet (Example) | Members |
| --- | --- | --- |
| Enterprise (simulated IT) | 10.10.10.0/24 | Analyst workstation, file server |
| Industrial DMZ | 10.10.20.0/24 | Jump host, staging server |
| Operations | 10.10.30.0/24 | SCADA, historian, engineering workstation |
| Control | 10.10.40.0/24 | HMI, PLCs, simulated devices |
| Monitoring / management | 10.10.99.0/24 | Monitoring VM, log server (out-of-band) |

Use private address ranges that do not overlap with the home network, which avoids routing confusion if a bridge is ever needed temporarily.

#### Example Default-Deny Firewall Policy (Conceptual)

```plaintext
Policy (conceptual, vendor-neutral)
1. Default: deny all between zones, log denied traffic.
2. Enterprise -> DMZ: allow HTTPS to staging server only.
3. DMZ jump host -> Operations: allow RDP/SSH to engineering workstation only.
4. Operations -> Control: allow only the industrial protocol ports in use
   (for example, Modbus/TCP 502 from SCADA server to specific PLC addresses).
5. Control -> any other zone: deny, except responses to established sessions.
6. Any zone -> Monitoring: mirror only, no inbound management from OT.
```

### Simulating a Simple Process

A small process model gives the lab something meaningful to monitor and protect. A first-order tank level model is a useful starting point:

$$\frac{dh}{dt} = \frac{1}{A}\left(q_{in} - q_{out}\right)$$

where $h$ is level, $A$ is the tank cross-sectional area, $q_{in}$ is inflow (controlled by a pump or valve output), and $q_{out}$ is outflow. A discrete update with time step $\Delta t$ is:

$$h_{k+1} = h_k + \frac{\Delta t}{A}\left(q_{in,k} - q_{out,k}\right)$$

**Example**

A minimal process simulation loop (conceptual pseudocode) drives PLC input registers and reads coil outputs:

```plaintext
loop every 100 ms:
    read pump_command from PLC output (coil)
    q_in  = PUMP_RATE if pump_command else 0
    q_out = OUTFLOW_RATE
    level = level + (dt / AREA) * (q_in - q_out)
    clamp level between 0 and MAX_LEVEL
    write level into PLC input register (scaled integer)
```

The PLC program implements a simple control rule, for example start the pump when the level falls below a low setpoint and stop it above a high setpoint (hysteresis). The HMI displays the level and pump state, and the historian records both.

**Key Points**

- Keep the model simple and observable. Understanding the normal behavior of the process is the foundation for recognizing abnormal behavior later.
- Add alarms, setpoint limits, and a safety trip (a simulated independent high-level shutdown) to practice discussing safety versus control functions.

### Practical Exercises

| Exercise | Objective | Method |
| --- | --- | --- |
| Passive asset discovery | Build an inventory without active scanning | Capture mirrored traffic, list devices, protocols, and communication pairs |
| Protocol dissection | Understand industrial protocol structure | Capture normal SCADA-to-PLC polling and identify function codes and register addresses |
| Baseline and deviation | Recognize anomalies | Record normal traffic, then introduce a legitimate change (new master, changed polling rate) and observe alerts |
| Segmentation validation | Test zone and conduit rules | Attempt permitted and denied flows between your own lab zones, and confirm logs |
| Hardening review | Reduce attack surface on lab hosts | Disable unused services, enforce unique accounts, and compare against a checklist |
| Backup and restore drill | Prove recoverability | Export PLC logic and HMI projects, destroy a VM, and restore from backup and snapshot |
| Remote access control | Enforce a single audited path | Require the jump host, enable session recording, and verify that direct paths are blocked |
| Change control practice | Manage logic versions | Store logic in version control, review differences, and roll back |
| Detection engineering | Write and tune detection rules | Use public PCAPs or lab-generated traffic to craft alerts, and measure false positives |
| Incident response tabletop | Practice coordination | Walk through a scenario using lab logs as evidence, and document decisions and timing |

**Key Points**

- Every exercise runs only against your own lab systems.
- Record observations and lessons in a lab notebook or wiki, since documentation is itself a professional skill.
- Testing fragile physical devices with unusual traffic can crash them. Snapshot or back up first, and treat crashes as learning opportunities about availability risk.

### Monitoring and Logging Setup

| Data Source | Collection Method | Purpose |
| --- | --- | --- |
| Mirrored OT network traffic | SPAN port or tap to monitoring VM | Passive detection, asset discovery, protocol analysis |
| Firewall logs | Syslog to log server | Conduit enforcement evidence |
| Windows event logs | Agent or forwarder | Host-level activity on HMI and engineering VMs |
| Historian data | Database export or connector | Process baselines |
| Jump host session logs | Recording and audit logs | Accountability of administrative access |

Keep the monitoring and management network separate from the OT zones, so that monitoring failure or compromise does not affect the process simulation, and lab logs remain trustworthy.

### Lab Topology Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" role="img" aria-label="Home ICS lab topology">
<title>Home ICS Lab Topology (svg_diagram)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Home ICS Lab Topology (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">
<rect x="30" y="60" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="90" y="90">Enterprise (sim IT)</text>



```
<rect x="200" y="125" width="110" height="50" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="255" y="155">Virtual firewall</text>

<rect x="360" y="60" width="120" height="50" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="420" y="90">DMZ / jump host</text>

<rect x="360" y="190" width="120" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="420" y="220">Ops: SCADA, hist.</text>

<rect x="540" y="190" width="130" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="605" y="212">Control: HMI,</text>
<text x="605" y="228">soft PLC, PLC</text>

<rect x="200" y="235" width="110" height="45" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="255" y="255">Monitoring VM</text>
<text x="255" y="271">(mirrored traffic)</text>
```

</g>
<g stroke="#1a1a1a" stroke-width="1.8" fill="none">
<line x1="150" y1="85" x2="200" y2="140" />
<line x1="310" y1="140" x2="360" y2="90" />
<line x1="310" y1="160" x2="360" y2="210" />
<line x1="480" y1="215" x2="540" y2="215" />
<line x1="255" y1="175" x2="255" y2="235" stroke-dasharray="5 4" />
</g>
<text x="350" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Dashed line = mirrored traffic. Lab has no route to home LAN or internet.</text>
</svg>

### Budget Tiers

| Tier | Approximate Scope | Contents |
| --- | --- | --- |
| Starter (near zero cost) | Existing PC | Hypervisor, soft PLC, protocol simulator, HMI VM, Wireshark, public PCAPs |
| Intermediate (low hundreds of dollars) | Used workstation and managed switch | Multi-zone virtual lab, firewall VM, monitoring stack, one or two single-board computers |
| Advanced (higher) | Dedicated host, physical PLC and I/O, trainer panel | Hybrid lab with real hardware, tap, and dedicated firewall |

Costs vary by region, market, and equipment availability, and the tiers are illustrative only.

### Maintenance and Operations of the Lab

- **Snapshots and rebuilds**: keep clean baseline snapshots so any experiment can be reversed.
- **Version control**: store configurations, scripts, and logic files in Git.
- **Patching the lab**: update hypervisor and monitoring tools while the lab is isolated, using downloaded packages staged through a controlled path rather than opening the lab to the internet.
- **Documentation**: maintain diagrams, an IP plan, and an exercise log.
- **Credential discipline**: use lab-only credentials, never reused from real accounts.
- **Physical safety review**: periodically inspect wiring, power supplies, and enclosures.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Bridging the lab to the home network | Exposure of vulnerable simulated devices, or lab traffic disrupting home devices | Physical or virtual isolation and default-deny rules |
| Buying hardware before defining goals | Unused equipment, wasted budget | Start virtual and add hardware to meet specific needs |
| Testing tools against non-owned systems | Legal and safety consequences | Keep tooling scoped to lab address ranges |
| Unsafe electrical setups | Injury or fire | Low-voltage designs, proper fusing, and trainer kits |
| No baseline snapshots | Slow recovery after experiments | Snapshot after each stable configuration |
| Over-complexity early on | Frustration and stalled learning | Build incrementally and verify each layer |
| Unlicensed software | Legal exposure | Use trial, community, or educational licenses |
| Monitoring on the same network as OT | Weak evidence integrity | Separate management and monitoring network |
| No documentation | Cannot reproduce or learn from results | Keep a lab notebook or wiki |
| Assuming lab results equal production behavior | Unsafe conclusions | Treat the lab as a learning tool, and validate in production only through engineering-approved procedures |

### Transitioning Lab Skills to Professional Practice

- Use lab findings to inform, not replace, production decisions. Real plants have vendor requirements, safety cases, and change management processes.
- Contribute to defensive knowledge by documenting detection rules, hardening checklists, and architecture patterns (without publishing sensitive or proprietary details).
- Consider structured learning paths, community groups, and formal training aligned with recognized standards such as IEC 62443 and NIST SP 800-82.
- Practice communicating findings in business and safety terms, a skill that transfers directly to real programs.

### Conclusion

A home ICS test lab is most valuable when it is isolated, safe, and tied to clear learning goals. Starting with a virtual multi-zone environment, a soft PLC, a simple process model, and passive monitoring provides most of the core learning at minimal cost, and physical devices can be added when specific goals require real hardware behavior. Disciplined snapshots, documentation, default-deny segmentation, and a strict rule of testing only owned systems keep the lab safe and legal while building practical skills in protocol analysis, architecture, monitoring, hardening, and recovery that transfer to professional industrial cybersecurity work.

**Related Topics**

- Virtual ICS lab automation with infrastructure as code
- Soft PLC programming with IEC 61131-3 languages
- Modbus/TCP and DNP3 protocol analysis with Wireshark
- Passive OT monitoring with Zeek and Suricata
- Designing zones and conduits with a virtual firewall
- Process simulation for security training
- Detection engineering using public ICS PCAP datasets
- Backup, restore, and configuration management of PLC logic
- Building a jump host with session recording for OT remote access
- Capture-the-flag and defensive exercise design for ICS