## Industrial PC Selection and Hardening


### Overview

An **industrial PC (IPC)** that runs a soft PLC, such as the TwinCAT 3 runtime or a CODESYS Control runtime, becomes the machine's controller. A poor selection shows up as jitter, premature storage failure, or end-of-life surprises. A poor configuration shows up as patch-induced outages, or a ransomware infection reaching the control system. This topic covers choosing the hardware, operating system, and runtime for the application, and hardening the result so it remains deterministic, recoverable, and secure for its lifetime.

**Key Points**

- Treat the IPC as a **controller**, not an office computer. Determinism, availability, and a long lifecycle outrank peak benchmark performance.
- Selection and hardening are linked. Decisions about the OS, virtualization, and storage in the selection phase determine what can be hardened later.
- TwinCAT can turn almost any PC-based system into a real-time controller, but only hardware and OS combinations the vendor documents for the runtime should be used in production. Check the vendor's compatibility information for the chosen runtime version. [beckhoff](https://www.beckhoff.com/zh-tw/products/ipc/software-and-tools/twincat-bsd/)
- Hardening is a layered process: physical, firmware, operating system, runtime, network, data, and operations. No single layer is sufficient.
- Statements about vendor-specific features, ports, versions, and support dates change over time. Verify them in current vendor documentation before committing to a design.

---

### Architecture of a Hardened Control PC

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 430" width="860" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Hardened IPC Layers, Cores, and Network Interfaces (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Hardened IPC Layers, Cores, and Network Interfaces (svg_diagram)</text>
<text x="195" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Software and hardware stack</text>
<rect x="30" y="56" width="330" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="195" y="78" text-anchor="middle" font-weight="bold" fill="#000000">Applications</text>
<text x="195" y="96" text-anchor="middle" fill="#000000">PLC tasks, HMI, OPC UA server</text>
<rect x="30" y="114" width="330" height="50" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="195" y="136" text-anchor="middle" font-weight="bold" fill="#000000">Real-time runtime</text>
<text x="195" y="154" text-anchor="middle" fill="#000000">TwinCAT XAR or CODESYS Control</text>
<rect x="30" y="172" width="330" height="50" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="195" y="194" text-anchor="middle" font-weight="bold" fill="#000000">Hardened operating system</text>
<text x="195" y="212" text-anchor="middle" fill="#000000">LTSC or BSD/Linux, firewall, least privilege</text>
<rect x="30" y="230" width="330" height="50" rx="6" fill="#f3e8ff" stroke="#581c87" stroke-width="2" />
<text x="195" y="252" text-anchor="middle" font-weight="bold" fill="#000000">Firmware</text>
<text x="195" y="270" text-anchor="middle" fill="#000000">UEFI password, Secure Boot, TPM</text>
<rect x="30" y="288" width="330" height="50" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="195" y="310" text-anchor="middle" font-weight="bold" fill="#000000">Hardware</text>
<text x="195" y="328" text-anchor="middle" fill="#000000">Fanless chassis, industrial SSD, UPS</text>
<text x="500" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">CPU cores (4-core example)</text>
<rect x="400" y="56" width="200" height="50" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="500" y="78" text-anchor="middle" font-weight="bold" fill="#000000">Core 0</text>
<text x="500" y="96" text-anchor="middle" fill="#000000">OS, HMI, services</text>
<rect x="400" y="114" width="200" height="50" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="500" y="136" text-anchor="middle" font-weight="bold" fill="#000000">Core 1 (isolated)</text>
<text x="500" y="154" text-anchor="middle" fill="#000000">Fast PLC task, 1 ms</text>
<rect x="400" y="172" width="200" height="50" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="500" y="194" text-anchor="middle" font-weight="bold" fill="#000000">Core 2 (isolated)</text>
<text x="500" y="212" text-anchor="middle" fill="#000000">Motion task, 2 ms</text>
<rect x="400" y="230" width="200" height="50" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="500" y="252" text-anchor="middle" font-weight="bold" fill="#000000">Core 3 (isolated)</text>
<text x="500" y="270" text-anchor="middle" fill="#000000">Slow task, 10 ms</text>
<text x="740" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Network interfaces</text>
<rect x="640" y="56" width="200" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="740" y="80" text-anchor="middle" font-weight="bold" fill="#000000">NIC 1: fieldbus</text>
<text x="740" y="98" text-anchor="middle" fill="#000000">EtherCAT real-time driver</text>
<text x="740" y="114" text-anchor="middle" fill="#000000">No IP stack, not routed</text>
<rect x="640" y="136" width="200" height="70" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="740" y="160" text-anchor="middle" font-weight="bold" fill="#000000">NIC 2: machine LAN</text>
<text x="740" y="178" text-anchor="middle" fill="#000000">HMI, drives, ADS/OPC UA</text>
<text x="740" y="194" text-anchor="middle" fill="#000000">Firewalled, allow-listed</text>
<rect x="640" y="216" width="200" height="70" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="740" y="240" text-anchor="middle" font-weight="bold" fill="#000000">NIC 3: service / plant</text>
<text x="740" y="258" text-anchor="middle" fill="#000000">VPN or jump host only</text>
<text x="740" y="274" text-anchor="middle" fill="#000000">No direct inbound from IT</text>
<text x="430" y="378" text-anchor="middle" font-size="12" fill="currentColor">Real-time tasks run on cores reserved from the general-purpose OS. The fieldbus NIC is separate from IT-facing NICs.</text>
<text x="430" y="398" text-anchor="middle" font-size="12" fill="currentColor">Core counts, NIC counts, and driver behavior depend on the IPC, runtime, and version.</text>
</svg>

---

### Form Factors and Product Classes

| Class | Description | Typical strengths | Typical limits |
| --- | --- | --- | --- |
| DIN-rail embedded PC (compact) | Modular controller, often fanless, with a bus-terminal or I/O connection and 24 V DC power | Small footprint, low power, built-in UPS options, long lifecycle | Limited expansion and CPU headroom per unit |
| Panel PC | Display and computer in one unit for operator interfaces | One device for HMI plus control | Heat, display, and control share one enclosure, and a display failure takes the controller with it |
| Box (fanless or fan-cooled) IPC | Standalone industrial computer with PCIe or M.2 expansion | Flexibility, more cores, add-in cards such as vision or fieldbus cards | Larger, more power, stricter thermal planning |
| Rack-mount or high-performance IPC | Server-class compute for heavy workloads | Many cores, ECC memory, virtualization capacity | Cooling, noise, cost, mounting, and a shorter list of validated real-time configurations |
| Edge or gateway device | A computer focused on connectivity and data handling | Protocol conversion, data collection | Often unsuitable as the real-time controller itself |
| Commercial off-the-shelf PC | Office or workstation hardware | Low cost | Short lifecycle, weak environmental ratings, and no long-term availability. Rarely appropriate for production control. |

Beckhoff's CX5340 embedded PC, for example, lists TwinCAT 3 platform level "Performance Plus (50)". A higher-end CX2062 lists "Very High Performance (80)". TwinCAT 3 platform levels are the vendor's way of classifying PC performance for licensing and sizing. CODESYS-based devices have their own runtime licensing and sizing models, which vary by device manufacturer. [beckhoff](https://www-edge.beckhoff.com/ko-kr/products/ipc/embedded-pcs/cx5300-intel-atom-r-x6/cx5340.html)[beckhoff](https://www.beckhoff.com/cx2062)

---

### Selection Workflow

```mermaid
flowchart TD
    A[Collect requirements: cycle times, axes, I/O count, HMI, protocols, environment, lifetime] --> B[Estimate CPU load per task and per core]
    B --> C[Choose runtime and OS: TwinCAT or CODESYS, Windows LTSC, BSD, or Linux RT]
    C --> D{Is the combination validated by the vendors?}
    D -- No --> E[Choose another OS or hardware, or ask the vendors for support statements]
    E --> C
    D -- Yes --> F[Select hardware class and form factor]
    F --> G[Check environment, power, UPS, interfaces, storage, security features]
    G --> H[Check lifecycle: hardware availability, OS support, runtime support]
    H --> I{All requirements met with margin?}
    I -- No --> F
    I -- Yes --> J[Prototype: measure jitter, load, thermals, power-fail behavior]
    J --> K{Acceptance criteria met?}
    K -- No --> B
    K -- Yes --> L[Freeze configuration, create golden image, document hardening baseline]
```

---

### Selection Criteria

#### Real-Time Performance and CPU Sizing

A soft PLC runs deterministic tasks on a general-purpose CPU. Sizing starts from the task list, not from a processor model.

For each real-time task $i$, estimate the worst-case execution time $t_{exec,i}$ and cycle time $T_i$. The utilization of a core that hosts a set of tasks is:

$$U = \sum_i \frac{t_{exec,i}}{T_i}$$

Jitter must also fit in the cycle:

$$T_i \ge t_{exec,i} + j_{max} + t_{margin}$$

where $j_{max}$ is the maximum measured latency (jitter) on that core and $t_{margin}$ covers load growth.

**Worked example**

| Task | Cycle $T$ | Measured worst-case $t_{exec}$ | Utilization |
| --- | --- | --- | --- |
| Fast I/O and logic | 1 ms | 180 µs | 18% |
| Motion (several axes) | 2 ms | 350 µs | 17.5% |
| Slow process logic | 10 ms | 1.2 ms | 12% |

If each task runs on its own isolated core, the per-core utilization stays low, and a core could take about twice the present load. A commonly used planning guideline is to keep real-time core utilization well below 50% so that future growth and rare worst cases fit. [Inference] This is a guideline, not a vendor rule. Check the vendor's sizing documentation.

Important points:

- Real-time performance depends on **single-thread speed, cache behavior, memory latency, and system latency sources** (power management, system management interrupts, graphics drivers), more than on core count or headline benchmark scores.
- Whether a task can reserve cores for exclusive use depends on the runtime and OS. TwinCAT/BSD supports multiple cores and can dedicate individual cores exclusively to TwinCAT. Windows-based TwinCAT installations also support core isolation through runtime configuration. [beckhoff](https://www.beckhoff.com/sv-se/products/ipc/software-and-tools/twincat-bsd/)
- Check what else must share the machine: HMI, vision, databases, analytics, virtualization. Heavy non-real-time workloads need cores of their own, or a separate machine.

#### Memory

- Size RAM for the OS, the runtime, the HMI or visualization, logging, and growth. A minimum figure from a vendor is often a floor, not a recommendation. Beckhoff, for instance, recommends extending a 4 GB configuration to 8 GB for optimum operation with Windows 11 IoT Enterprise on certain compact devices. [beckhoff](https://www.beckhoff.com/CX5330)
- ECC memory protects against single-bit errors and is valuable for long-running, high-availability systems. Check whether the platform and chipset support it.
- Persistent PLC variables need non-volatile storage. Some embedded PCs include a small NOVRAM (128 kB in one example) for persistent data, which is a different mechanism from the file system and keeps working through a power loss. Confirm size and behavior for the selected model. [beckhoff](https://www-edge.beckhoff.com/cs-cz/products/ipc/embedded-pcs/cx20x3-amd-ryzen/cx2043.html)

#### Storage

Storage failures are one of the more common field failures of IPCs.

| Factor | Guidance |
| --- | --- |
| Media type | Industrial-grade SSD, CFast, M.2 SATA, or NVMe. Avoid consumer SSDs and rotating disks in vibrating environments. |
| Cell type and endurance | Prefer media with SLC, pSLC, or high-endurance flash for write-heavy workloads. |
| Power-loss protection | Prefer drives with power-loss protection or capacitor-backed write caches. |
| Capacity | OS-dependent. Windows 11 IoT Enterprise 2024 LTSC needs about 10 GB of free space for future security updates, and 80 GB or more is recommended depending on the installed software. TwinCAT/BSD and Beckhoff RT Linux require at least 20 GB on the CFast card. |
| Temperature range | Match the flash's rated range to the cabinet temperature, including worst case. |
| Wear monitoring | Choose media that exposes SMART data, and monitor it. [beckhoff](https://www.beckhoff.com/CX5330) |

**Endurance estimate**

$$L_{years} = \frac{TBW}{W_{day} \cdot WAF \cdot 365}$$

where $TBW$ is the rated terabytes written (in GB when $W_{day}$ is in GB), $W_{day}$ is the host data written per day, and $WAF$ is the write amplification factor.

**Example:** A 120 GB industrial SSD rated for 300 TBW (300,000 GB) with 20 GB/day written and a conservative WAF of 3:

$$L_{years} = \frac{300{,}000}{20 \cdot 3 \cdot 365} \approx 13.7 \text{ years}$$

Vendors define TBW differently, and some already include write amplification in the rating. [Inference] Treat this as a planning estimate, and use the vendor's own method when it exists. Reduce writes with log rotation, a RAM disk for temporary data, write filters, and by moving high-volume logging elsewhere.

#### Interfaces and I/O

- **Ethernet:** Count the NICs required. A typical IPC needs separate ports for the real-time fieldbus (for example EtherCAT), the machine network, and the plant or service network. Real-time Ethernet drivers support only certain NIC chipsets, so use the chipsets and ports that the runtime vendor lists.
- **Fieldbus and I/O attachment:** Built-in fieldbus master, PCIe fieldbus cards, or an I/O bus on the IPC itself. Verify driver support for the OS and runtime combination.
- **Serial, USB, CAN, and legacy ports:** Check which ports exist, and which can be disabled in firmware.
- **Display outputs:** Only if a local HMI is required. Some operating systems (for example TwinCAT/BSD in the selected product families) do not support all display options. Beckhoff notes, for example, that an additional DisplayPort option is not supported by TwinCAT/BSD on some devices. [beckhoff](https://www.beckhoff.com/th-th/products/ipc/embedded-pcs/cx5300-intel-atom-r-x6/cx5340.html)
- **Expansion slots:** For vision, safety, or special protocol cards, plan for slot count, power, and cooling.

#### Environmental and Electrical Requirements

| Requirement | What to specify |
| --- | --- |
| Operating temperature | Worst-case cabinet temperature, not room temperature. Account for self-heating and derating. |
| Humidity and condensation | Rating and conformal coating where needed |
| Vibration and shock | Test standards such as IEC 60068-2-6 and IEC 60068-2-27, as relevant |
| EMC | Industrial immunity and emissions, such as the IEC 61000-6 series |
| Ingress protection | IP rating for panel PCs and any exposed enclosures |
| Approvals | CE, UL, and other regional marks relevant to the machine's market |
| Supply voltage | Usually 24 V DC. For example, one Beckhoff embedded PC specifies 24 V DC with a tolerance of -15% to +20%, electrically isolated. Check against the actual supply quality. |
| Power consumption | Maximum, not typical. Include any attached add-in cards and displays. |
| Cooling | Fanless designs avoid moving parts but require adequate heat dissipation. Fan-cooled designs need maintained filters and fan lifetime planning. |
| Mounting | Orientation, clearances, and cabinet airflow [beckhoff](https://www.beckhoff.com/en-ca/products/ipc/embedded-pcs/cx5600-amd-ryzen/cx5620.html) |

#### Power Protection and UPS

Unplanned power loss can corrupt file systems and persistent data. There are two main approaches:

| Approach | Description | Notes |
| --- | --- | --- |
| Capacitor or battery-backed UPS integrated with the IPC | A UPS module or built-in function that signals a power failure and supplies energy for an orderly shutdown. Some Beckhoff embedded PCs are "UPS OCT-capable", meaning they support a one-cable-technology UPS integration. | Check whether a particular BIOS setting or variant is required. One embedded PC lists a specific BIOS with activated UPS OCT as an option instead of the standard BIOS. |
| External DC or AC UPS | Battery UPS in the cabinet or upstream | Larger capacity, but check the signaling and shutdown integration |
| Storage-level protection | Industrial SSD with power-loss protection, write filters | Reduces, but does not remove, the need for orderly shutdown [beckhoff](https://www-edge.beckhoff.com/cs-cz/products/ipc/embedded-pcs/cx20x3-amd-ryzen/cx2043.html)[beckhoff](https://www.beckhoff.com/en-ca/products/ipc/embedded-pcs/cx5600-amd-ryzen/cx5620.html) |

**Hold-up energy sizing for a capacitor-based supply**

Energy needed to carry a load $P$ for a shutdown time $t$:

$$E = P \cdot t$$

Capacitance needed to deliver that energy while the voltage falls from $V_1$ to $V_2$:

$$C = \frac{2E}{V_1^2 - V_2^2}$$

**Example:** $P = 45$ W, $t = 20$ s, supply falls from 24 V to 18 V:

$$E = 45 \cdot 20 = 900 \text{ J}, \qquad C = \frac{2 \cdot 900}{24^2 - 18^2} = \frac{1800}{252} \approx 7.1 \text{ F}$$

Add margin for converter efficiency, capacitor aging, and low-temperature capacity loss. Dedicated UPS products handle this design. The calculation shows why shutdown time budgets matter.

#### Lifecycle and Availability

Machines often stay in service for 10 to 20 years, while commercial PC components change every few years.

- Ask for the **vendor's availability commitment** for the exact IPC model, and for **product change notifications**.
- Plan for **spares**: identical units, plus a documented process to recreate the software configuration on a new device.
- Check **OS support dates**. Beckhoff states, for example, that the extended support of Windows 10 IoT Enterprise 2016 LTSB has already ended, so up-to-date security updates can no longer be provided for that OS. A machine on an expired OS becomes a security and compliance liability. [beckhoff](https://www.beckhoff.com/cx2062)
- Check **runtime support**: which TwinCAT or CODESYS versions support the OS version, and for how long.
- Prefer **LTSC (Long-Term Servicing Channel)** editions of Windows IoT Enterprise. LTSC editions have a long, predictable support period and a frozen feature set. Support end dates are published by Microsoft and should be checked before each project. [Unverified] for any specific date.

#### Operating System Options

| Option | Description | Considerations |
| --- | --- | --- |
| Windows IoT Enterprise LTSC | Familiar environment, wide driver and software support, easy HMI integration. Beckhoff lists Windows 10 IoT Enterprise 2021 LTSC, Windows 11 IoT Enterprise 2024 LTSC, and TwinCAT/BSD as operating systems for the same compact embedded PC family. | Large attack surface, forced-update and restart behavior to manage, and the real-time runtime coexists with the Windows kernel |
| TwinCAT/BSD | Combines the TwinCAT runtime with FreeBSD, supports all TwinCAT 3 runtime functions, and is programmed from a Windows development PC with the usual TwinCAT 3 XAE. | Small footprint, smaller attack surface, no local Windows HMI unless virtualized. Package-based administration. |
| Beckhoff RT Linux | Listed as an option for the CX5340 together with the TwinCAT 3 runtime. | Linux-based real-time option in the vendor's lineup. Check supported platforms. |
| Linux with a real-time kernel (CODESYS Control for Linux and similar) | Open-source OS with real-time patches or a co-kernel | Needs careful kernel, driver, and latency tuning, and support from the runtime vendor |
| Virtualized (hypervisor) | The TwinCAT/BSD Hypervisor runs virtual machines and TwinCAT real-time applications side by side on one IPC. A Windows virtual machine can restart without interrupting real-time control, because only the guest restarts. | Separates HMI and IT workloads from the control runtime. Adds configuration complexity and needs sufficient cores and memory. [www-edge.beckhoff.com +4](https://www-edge.beckhoff.com/ko-kr/products/ipc/embedded-pcs/cx5300-intel-atom-r-x6/cx5340.html) |

Choose the OS based on the whole system, including HMI requirements, available skills, patching process, and the runtime's validated configurations.

---

### Hardening Strategy

Hardening reduces the ways the system can be attacked or accidentally disturbed, without breaking determinism or serviceability. Apply it as defense in depth: each layer assumes the others may fail.

**Foundational standards**

- **IEC 62443** is the family of standards for industrial automation and control system security. It defines **zones** (groups of assets with equal security needs) and **conduits** (controlled communication paths between zones). Its parts cover system requirements (62443-3-3), component requirements (62443-4-2), secure product development (62443-4-1), and service provider practices (62443-2-4).
- **NIST SP 800-82** provides guidance for operational technology security.
- Vendor hardening guides (Beckhoff, CODESYS Group, Microsoft) give platform-specific detail and should be followed alongside the above.

#### Layer 1: Physical Security

- Mount the IPC in a **lockable cabinet** with controlled key management.
- **Disable or physically block unused USB and other ports.** Use port locks, or disable them in firmware. A removable-media policy is also required for maintenance ports.
- Protect against theft or tampering of storage media (cabinet locks, tamper-evident seals).
- Restrict access to the **power supply and reset** controls.

#### Layer 2: Firmware (BIOS/UEFI)

| Setting | Purpose |
| --- | --- |
| Administrator password | Prevents unauthorized firmware changes |
| Boot order and removable boot devices | Allow only the system drive, and disable USB and network boot unless needed |
| Secure Boot | Allows only signed boot loaders. Confirm compatibility with the OS and any real-time kernel drivers. |
| TPM | Enable for disk encryption keys and attestation where used |
| Unused devices | Disable unused serial ports, audio, wireless, and similar |
| Remote management features | Disable, or secure carefully, vendor out-of-band management (for example, Intel management engine features) |
| Wake-on-LAN | Disable unless required |
| Power-saving states | Disable deep CPU sleep states and frequency scaling for deterministic latency, as recommended by the real-time runtime vendor |
| Simultaneous multithreading and similar | Follow the runtime vendor's recommendation. Many vendors recommend disabling hyper-threading for the best real-time performance. [Inference] Behavior varies by CPU and runtime. |
| Firmware update policy | Update only through controlled maintenance, and test first |

Firmware settings that affect latency (system management interrupts, power states) are also **real-time** settings. Verify the effect with latency measurements.

#### Layer 3: Operating System (Windows IoT Enterprise)

| Measure | Details |
| --- | --- |
| Use an LTSC image | Remove consumer features, store apps, and unnecessary components |
| Minimal installation | Remove or disable unused services, roles, and optional features. Each removed component reduces patching and risk. |
| Accounts and privileges | Remove or disable default accounts, use unique strong credentials, give operators standard user rights, and keep administrator rights for maintenance only. Use centrally managed accounts where the plant provides them. |
| Local firewall | Default deny inbound, and allow only the ports the machine needs, from the networks that need them |
| Application control | Use allow-listing (for example, Windows Defender Application Control or AppLocker) so that only approved executables run. This is often more suitable than signature-based antivirus alone on a fixed-function machine. |
| Anti-malware | Where used, exclude real-time data paths and the runtime's directories as recommended by the vendor, and test the performance impact. |
| Write protection | Windows IoT Enterprise offers the **Unified Write Filter** to redirect writes to a cache or RAM and protect the system volume from change and wear. Plan how the boot project, logs, and persistent data are stored, and which paths are excluded. Verify the interaction with the runtime on your versions. |
| Disk encryption | BitLocker with TPM protects data on a stolen disk. Weigh it against recovery complexity, unattended restart behavior, and key management. |
| Updates | Disable forced restarts and automatic installation. Apply updates in maintenance windows after testing. See the patch management section below. |
| Legacy protocols | Disable SMBv1 and other legacy network protocols and services that are not needed |
| Remote access | Prefer a managed remote-access solution (VPN with multi-factor authentication, jump host). Disable or restrict RDP, and never expose it directly to the internet. |
| Screen saver, sleep, hibernate | Disable. Fast startup, hibernate, and sleep states can interfere with the real-time runtime. |
| Time synchronization | Configure a trusted time source, and keep clocks consistent between devices for logs and diagnostics |
| Virtualization-based security features | Features such as Hyper-V and memory integrity can affect real-time latency or driver compatibility. Follow the runtime vendor's release notes for supported settings. [Unverified] Behavior varies by version. |

#### Layer 3 (alternative): TwinCAT/BSD and Linux-Based Systems

- Install only the required packages. TwinCAT/BSD software packages are loaded to a development computer and then installed on the IPC, and an operator can also host their own package server. A controlled local package server supports offline and approved-package-only environments. [beckhoff](https://www.beckhoff.com/zh-tw/products/ipc/software-and-tools/twincat-bsd/)
- Use **key-based SSH**, disable password login and direct root login, and restrict SSH to management networks.
- Enable the **packet filter firewall** with a default-deny policy.
- Protect the web-based device management interface with HTTPS, strong credentials, and network restrictions.
- A TwinCAT/BSD system can be backed up and restored with a USB stick, similar to the Beckhoff Service Tool for Windows. Use this for golden-image backups. [beckhoff](https://www.beckhoff.com/zh-tw/products/ipc/software-and-tools/twincat-bsd/)
- Remove compilers, debugging tools, and other unnecessary software from production devices.

#### Layer 4: Runtime and Application Security

| Measure | TwinCAT 3 | CODESYS |
| --- | --- | --- |
| Communication encryption | Use the secured variant of the runtime's native protocol (for example, Secure ADS) where available, with certificates | Enable TLS on the runtime communication and web services where supported |
| User management | Restrict access to runtime configuration and remote tools. Use route and account controls. | Use the runtime's device user management and access rights, and protect online change and download with passwords |
| Source and boot project protection | Use source code protection and encrypted or signed boot projects where the version supports them | Use project and application encryption features and protection settings |
| Disable unused services | Turn off unused protocol servers (OPC UA, web services, and remote display) | Turn off unused services, such as web visualization, OPC UA, and remote access |
| OPC UA | Require authentication, encryption, and certificate trust lists. Disable anonymous access and the "None" security mode. | The same |
| Licenses and dongles | Protect licenses, and plan for replacement on hardware change | The same, with device-specific licensing |
| Online change and debugging | Restrict in production. Remove or disable development access when not needed. | The same |

Exact features and menu names vary by product and version. [Unverified] Consult the current vendor security guide for your release.

#### Layer 5: Network Hardening

- **Segment** the machine network from the plant and IT networks. Place the IPC in a defined zone, and control traffic through conduits (firewalls or industrial security gateways).
- **Separate NICs** for the real-time fieldbus, the machine network, and the service network. The fieldbus NIC should carry only fieldbus traffic and have no routed IP connectivity.
- **Allow-list traffic** by source, destination, and port. Deny by default.
- Disable unused NICs in firmware and in the OS.
- Use **VPN with multi-factor authentication and logging** for remote access, and a jump host in a demilitarized zone for vendor support access.
- Do not expose engineering protocols directly to the plant or internet network.
- Monitor with a passive OT intrusion detection system where the plant offers one, and forward logs to a central system.

**Commonly used ports to review**

| Service | Typical port | Notes |
| --- | --- | --- |
| ADS (TwinCAT) | TCP 48898, UDP 48899 | Engineering and data exchange. Restrict to the machine network. |
| Secure ADS (TwinCAT) | TCP 8016 | Encrypted ADS where used |
| OPC UA | TCP 4840 | Default. Servers may use other ports. |
| CODESYS gateway | TCP 1217 | Engineering access |
| CODESYS runtime discovery | UDP in the range around 1740 to 1743 | Network scan |
| RDP | TCP 3389 | Prefer access through a jump host or VPN |
| SSH | TCP 22 | Management of BSD or Linux systems |
| HTTP/HTTPS | TCP 80, 443 | Web interfaces |

Port numbers are commonly used defaults and can differ by product version and configuration. [Unverified] Confirm in the documentation for your versions, and scan the actual device.

#### Layer 6: Data Protection and Recovery

- Create a **golden image** after hardening and commissioning. Keep it versioned, signed or hashed, and stored offline.
- Back up the **PLC project, boot project, configuration, licenses, certificates, and persistent data** separately from the image.
- **Test restores** on spare hardware at regular intervals. A backup that has never been restored is an assumption, not a recovery plan.
- Keep a **configuration baseline** (installed software and versions, firmware settings, services, firewall rules, accounts) under change control.
- Protect backups with access control and encryption, because they contain credentials and intellectual property.

#### Layer 7: Operations, Monitoring, and Patching

**Patch management**

1. Subscribe to vendor and CERT security advisories for the OS, runtime, and IPC firmware.
2. Assess applicability and severity, and decide on action within a defined time.
3. Test patches on a **representative test system** (same hardware, same runtime version) and check real-time latency afterward.
4. Deploy in a planned maintenance window, with a rollback image ready.
5. Record the change in the baseline.

**Monitoring**

- CPU temperature, fan state, SSD health (SMART), memory use, free disk space.
- PLC task execution time, cycle overruns, and jitter statistics.
- Failed logins, new accounts, changes to firewall rules, USB insertion events, and unexpected network connections.
- Forward OS and application logs to a central log collector, with time synchronization.

**Regulatory context (EU)**

The EU **Cyber Resilience Act (CRA)** sets cybersecurity requirements for products with digital elements, including industrial control systems. Mandatory vulnerability and incident reporting under the CRA applies from 11 September 2026, including for products already on the market. Manufacturers must report actively exploited vulnerabilities within 24 hours and severe incidents within 72 hours, using a platform managed by ENISA. Full compliance with the regulation is required by 11 December 2027. The obligations fall on **manufacturers**, which includes machine builders who place products with digital elements on the EU market under their own name. Importers and distributors have their own separate duties but are not the addressees of the reporting duties. Whether a given company or product is in scope, and what must be done, needs legal and compliance review. In practice, the CRA favors IPC platforms with documented vulnerability handling, defined support periods, and a clear update process. [The EU Cyber Resilience Act's vulnerability and incident reporting requirements are now live +3](https://www.traverssmith.com/knowledge/knowledge-container/the-eu-cyber-resilience-acts-vulnerability-and-incident-reporting-requirements-are-now-live/)

---

### Real-Time Determinism Checklist

Hardening and performance tuning interact. Apply security measures in a way that does not add latency.

| Item | Recommendation |
| --- | --- |
| Core isolation | Reserve cores for real-time tasks, and keep OS, HMI, and security tools on the remaining cores |
| Power management | Disable CPU sleep states and frequency scaling, as recommended by the runtime vendor |
| Graphics and drivers | Use vendor-approved graphics and chipset drivers, and avoid heavy graphical effects on the real-time system |
| Interrupts | Avoid sharing interrupts between real-time NICs and heavy peripherals |
| Antivirus and scanning | Test the scan impact on latency, and tune exclusions as the vendor recommends |
| Background tasks | Disable indexing, scheduled defragmentation, telemetry, and automatic maintenance tasks |
| Measure | Record maximum latency over a long run under load (hours or days), and compare it with the cycle time and the jitter requirement |
| Retest | Repeat the latency test after every OS, driver, firmware, or runtime change |

---

### Complete Example

**Scenario:** A packaging machine with eight servo axes, a 1 ms I/O task, a 2 ms motion task, a 10 ms process task, a local operator HMI, and OPC UA data export to the plant. The machine is sold in the EU and has an expected lifetime of 12 years.

#### Requirements Summary

| Requirement | Value |
| --- | --- |
| Real-time tasks | 1 ms, 2 ms, and 10 ms, with worst-case execution times of 180 µs, 350 µs, and 1.2 ms |
| Maximum accepted jitter | Less than 100 µs on the fast task |
| Fieldbus | EtherCAT master for drives and I/O |
| HMI | Local touchscreen HMI plus a remote service connection |
| Cabinet temperature | Up to 45 °C |
| Power | 24 V DC, with a requirement for orderly shutdown on power loss |
| Lifetime | 12 years of operation, and spare parts for the full period |
| Compliance | EU market (CRA), customer requests for IEC 62443-oriented security |

#### Selection Decisions

| Decision | Choice and reason |
| --- | --- |
| Class | Fanless DIN-rail or box IPC with a quad-core CPU, for lower maintenance and sufficient cores |
| Cores | Three isolated cores for the real-time tasks and one core for the OS and HMI, which matches the utilization calculation of 18%, 17.5%, and 12% |
| Memory | 16 GB, with ECC if the platform offers it, for runtime, HMI, logging, and growth |
| Storage | Industrial SSD of 120 GB or more with power-loss protection and SMART monitoring. The estimated endurance of about 13.7 years at 20 GB per day exceeds the 12-year life, with a safety margin only if daily writes are controlled. |
| NICs | Three Ethernet ports: EtherCAT fieldbus, machine LAN, and service or plant LAN |
| OS | Windows 11 IoT Enterprise LTSC for the local HMI, or TwinCAT/BSD with a hypervisor-hosted Windows guest if HMI isolation is a priority. Check the support end date and the vendor's validated combinations. |
| Power | UPS integrated with the IPC, with a shutdown budget of 20 s at 45 W (about 900 J, from the hold-up calculation) |
| Lifecycle | Written availability commitment from the vendor for the model, a spare IPC kept in stock, and a restore procedure from the golden image |

#### Hardening Baseline Applied

| Layer | Actions |
| --- | --- |
| Physical | Locked cabinet, USB ports disabled in firmware, and a controlled service port |
| Firmware | Administrator password, Secure Boot and TPM enabled where compatible with the runtime, removable boot devices disabled, sleep states disabled |
| OS | LTSC image with unneeded components removed, standard user for operators, firewall default-deny, application allow-listing, write filter on the system volume, update installation controlled |
| Runtime | Encrypted engineering protocol, OPC UA with certificates and no anonymous access, unused services disabled, online change restricted |
| Network | EtherCAT NIC with no IP bindings, machine LAN firewalled, service LAN reachable only through VPN with multi-factor authentication |
| Data | Golden image stored offline, project and configuration backups, a tested restore |
| Operations | Advisory subscriptions, a patch test system, central log forwarding, and health monitoring in the PLC |

#### Health Monitoring in the PLC

The following Structured Text reads task statistics from the TwinCAT task information array and flags high utilization and overruns. The names and units (task time is reported in 100 ns units) are representative of TwinCAT 3. Confirm the member names and units for your version before using them.

```text
FUNCTION_BLOCK FB_TaskHealth
VAR_INPUT
    rWarnUtilPct : REAL := 50.0;    // warning threshold for task utilization
END_VAR
VAR_OUTPUT
    rExecUs      : REAL;            // last execution time in microseconds
    rUtilPct     : REAL;            // last execution time relative to the cycle time
    rMaxExecUs   : REAL;            // highest execution time since reset
    bUtilWarning : BOOL;
    bOverrun     : BOOL;            // cycle time exceeded
END_VAR
VAR
    nIdx         : BYTE;
    rCycleUs     : REAL;
END_VAR

nIdx := GETCURTASKINDEXEX();

// Task info times are in units of 100 ns, so divide by 10 for microseconds
rExecUs  := UDINT_TO_REAL(_TaskInfo[nIdx].LastExecTime) / 10.0;
rCycleUs := UDINT_TO_REAL(_TaskInfo[nIdx].CycleTime)   / 10.0;

IF rCycleUs > 0.0 THEN
    rUtilPct := (rExecUs / rCycleUs) * 100.0;
ELSE
    rUtilPct := 0.0;
END_IF;

IF rExecUs > rMaxExecUs THEN
    rMaxExecUs := rExecUs;
END_IF;

bUtilWarning := rUtilPct > rWarnUtilPct;
bOverrun     := _TaskInfo[nIdx].CycleTimeExceeded;
```

For the 1 ms task, an execution time of 180 µs gives $rUtilPct = 18\%$, which is below the 50% warning level. Instantiate one monitor per task, and log the outputs to detect trends before an overrun occurs.

#### Orderly Shutdown on Power Loss

The sequence is vendor-neutral. The status input depends on the UPS in use, and the integration (for example, a vendor function block or a digital input) varies.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> RideThrough: Mains lost
    RideThrough --> Normal: Mains restored within grace time
    RideThrough --> SaveAndStop: Grace time expired or battery low
    SaveAndStop --> Shutdown: Save complete or time budget expired
    Shutdown --> [*]: OS shutdown requested
```

```text
FUNCTION_BLOCK FB_PowerFailHandler
VAR_INPUT
    bMainsOk         : BOOL;      // from the UPS status contact or function block
    bBatteryLow      : BOOL;      // from the UPS
END_VAR
VAR_OUTPUT
    bStopMachine     : BOOL;      // command the machine sequence to a safe stop
    bSaveData        : BOOL;      // command persistent data to be written
    bRequestShutdown : BOOL;      // command the operating system to shut down
END_VAR
VAR
    nState  : INT := 0;           // 0 normal, 1 ride-through, 2 save and stop, 3 shutdown
    tGrace  : TON;                // ride-through time
    tBudget : TON;                // time allowed for stopping and saving
END_VAR

// Timers are called every cycle, outside the CASE statement
tGrace(IN := (nState = 1), PT := T#2S);
tBudget(IN := (nState = 2), PT := T#8S);

CASE nState OF
    0:  // Normal operation
        bStopMachine := FALSE;
        bSaveData := FALSE;
        IF NOT bMainsOk THEN
            nState := 1;
        END_IF;

    1:  // Ride through short dips
        IF bMainsOk THEN
            nState := 0;
        ELSIF tGrace.Q OR bBatteryLow THEN
            nState := 2;
        END_IF;

    2:  // Controlled stop and data save, and do not resume if mains returns
        bStopMachine := TRUE;
        bSaveData := TRUE;
        IF tBudget.Q THEN
            nState := 3;
        END_IF;

    3:  // Request the OS shutdown
        bRequestShutdown := TRUE;
END_CASE;
```

The handler does not resume automatically once it has begun saving. This avoids repeated start and stop cycles when the supply is unstable. The save step should confirm completion (for example, from a persistent-data writer) so that the budget timer does not always run to its limit.

#### Acceptance Tests

| Test | Pass criterion |
| --- | --- |
| Latency over 24 hours under full load, including HMI activity | Maximum jitter below 100 µs, and no cycle overruns |
| Thermal test at the maximum cabinet temperature | CPU and SSD temperatures within rated limits with margin |
| Power-fail test, repeated at least 20 times | No file system or persistent-data corruption, and controlled shutdown within the budget |
| Restore test from the golden image on spare hardware | Machine runs after restore, with the license and certificates handled by the documented procedure |
| Port scan from the plant and service networks | Only the allow-listed ports respond |
| Credential and account review | No default or shared accounts, and administrator rights restricted |
| Patch rehearsal on the test system | The update is installed, latency retested, and rollback verified |
| USB and removable media test | Unauthorized devices are blocked |

**Output**

| Scenario | Observed result if the design meets the requirements |
| --- | --- |
| Normal operation | Task utilization 12% to 18% per isolated core, and jitter below the limit |
| Brief mains dip under 2 s | Machine keeps running, and the handler returns to the normal state |
| Mains outage longer than 2 s | Machine stops in a controlled way, data is saved, and the OS shuts down within the UPS budget |
| Port scan from the plant LAN | The OPC UA port is reachable and the engineering ports are blocked |
| After an OS patch | Latency rechecked on the test system before the production rollout |

---

### Vendor and Product Considerations

| Topic | What to check |
| --- | --- |
| Validated hardware and OS combinations | Does the runtime vendor list the IPC model, OS version, and drivers? |
| License model | With Beckhoff, for example, the TwinCAT 3 runtime is preinstalled without licenses, and the licenses are ordered separately. Other runtimes have per-device or per-feature licensing. Confirm what happens to the license on hardware replacement. |
| Real-time driver support | Which NIC chipsets are supported for the fieldbus master? |
| Hardware abstraction | Can the application move to another IPC type with a documented procedure? |
| Support and security processes | Does the vendor publish security advisories, support periods, and a vulnerability handling process? |
| Diagnostics | Does the IPC expose temperature, fan, and UPS status to the PLC? |
| Service tools | Does the vendor offer backup, restore, and device management tools? |
| Third-party peripherals | Are drivers for the add-in cards available for the chosen OS? [beckhoff](https://www.beckhoff.com/CX5330) |

---

### Common Problems and Troubleshooting

| Symptom | Likely causes | Typical resolution |
| --- | --- | --- |
| Occasional cycle overruns or jitter spikes | Power management, system management interrupts, shared cores, heavy HMI or antivirus activity | Isolate cores, disable sleep states, tune exclusions, remove heavy background tasks, and retest |
| Jitter appeared after an update | New driver, firmware, or OS feature | Roll back to the baseline, test the update on a test system, and ask the vendor for the supported combination |
| Random reboots | Power supply instability, overheating, or driver faults | Check supply quality and temperature logs, review dump files, and run a stress test |
| File system corruption after power loss | No UPS, no write protection, or an insufficient shutdown time | Add a UPS, enable a write filter, and extend the hold-up time |
| SSD fails early | Excessive writes from logging, consumer-grade media, high temperature | Use industrial media, reduce writes, and monitor SMART health |
| Persistent variables lost | Persistent data stored on a volume that was reset by a write filter, or a different storage mechanism than expected | Store persistent data on an excluded path or in the NOVRAM, and test power-cycle behavior |
| Runtime will not start after an OS update | Version mismatch or a changed driver or security setting | Check the vendor compatibility notes, and roll back using the image |
| EtherCAT frame loss | NIC not bound to the real-time driver, bad cable, or interrupt sharing | Verify driver binding, cabling, and interrupt assignment |
| Unwanted network exposure | Firewall rules too broad, or a service listening on all interfaces | Scan the device, restrict services to specific interfaces, and apply default-deny rules |
| Remote support causes a security finding | Direct inbound remote access | Replace with VPN and a jump host with multi-factor authentication and logging |
| Cannot recreate a machine after hardware failure | No image, no license record, or undocumented changes | Maintain a golden image, a baseline document, and restore tests |

---

### Best Practices

- Start from **requirements and measured worst-case task times**, and size the IPC with at least 50% margin on real-time cores. [Inference] Tune the margin to the application.
- Confirm that the **combination of IPC, OS version, and runtime version** is supported by the vendors, and freeze it as a validated baseline.
- Prefer **fanless, industrial-grade hardware** with a stated lifecycle commitment, and keep spares.
- Use **industrial storage** with wear monitoring, reduce writes, and protect against power loss.
- Provide an **orderly shutdown path** with a UPS, and test it repeatedly.
- Keep the **real-time fieldbus network isolated**, and segment the machine, plant, and service networks.
- Apply **least privilege, allow-listing, and default-deny** at the OS and network layers.
- Disable what is not needed: ports, services, protocols, and boot devices.
- Create and protect a **golden image and a configuration baseline**, and rehearse the restore.
- Test every **patch, driver, and firmware** change on a representative system before the production rollout, and measure latency afterward.
- Monitor **health and security events**, and forward logs centrally.
- Use **remote access** only through controlled, logged, multi-factor channels.
- Track **OS, runtime, and hardware end-of-life dates** in an asset register, and plan migrations early.
- Align the documentation with **IEC 62443 and applicable regulation** such as the EU Cyber Resilience Act, and confirm obligations with compliance specialists.
- Never trade determinism for security in an uncontrolled way. Verify both with measurement.

---

**Conclusion**

Choosing and hardening an industrial PC for PC-based control means matching hardware, operating system, and runtime to a measured real-time workload, then limiting the system to what the machine needs. Sound selection covers CPU sizing from task budgets, storage endurance, power protection, environment, interfaces, and a lifecycle that matches the machine's service life. Hardening applies defense in depth across physical, firmware, OS, runtime, network, data, and operations, while keeping latency under control. The result should be a documented, tested, and recoverable baseline that can be reproduced on spare hardware and defended in an audit. Specific products, versions, ports, and support dates change, so confirm them in current vendor documentation for every project.

**Next Steps**

- Build a task-budget spreadsheet for an existing machine, calculate per-core utilization, and compare it with a long-run latency measurement.
- Draft a hardening baseline document for one IPC and OS combination, and verify each item with a port scan and an account review.
- Create a golden image, then restore it to a spare IPC and record the time and the manual steps required.
- Run a repeated power-fail test, and size the UPS hold-up time with the energy calculation.
- Review the vendor's security advisories and support periods for your OS and runtime, and enter the end-of-life dates in the asset register.

**Related Topics**

- Real-Time Latency Measurement and Tuning for Soft PLCs
- TwinCAT/BSD Administration and Hypervisor Setup
- Windows IoT Enterprise LTSC Configuration for Control Systems
- Unified Write Filter and Persistent Data Strategies
- IEC 62443 Zones, Conduits, and Security Levels
- OT Network Segmentation and Industrial Firewalls
- Secure Remote Access for Machine Builders
- Secure ADS and OPC UA Security Configuration
- CODESYS Runtime Security Features
- Backup, Restore, and Disaster Recovery for PC-Based Control
- UPS Integration and Orderly Shutdown Design
- EU Cyber Resilience Act for Machine Builders
- IPC Health Monitoring and Predictive Maintenance