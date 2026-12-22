## Industrial PCs, Embedded Modules and Edge Computers


### Definition and Motivation

Robotics and automation systems need a "brain" that survives factory floors, vehicles, outdoor enclosures, and battery-powered platforms. Three overlapping hardware categories fill that role:

- **Industrial PC (IPC):** A ruggedized, long-lifecycle computer, usually x86-based, built for continuous operation under vibration, temperature extremes, dust, electrical noise, and wide-range DC or AC power. Form factors include DIN-rail boxes, fanless box PCs, panel PCs, rack-mount chassis, and backplane-based systems.
- **Embedded module:** A compact compute board that carries the processor, memory, and core interfaces, and plugs into a **carrier board** that provides application-specific I/O. Standards include COM Express, COM-HPC, SMARC, Qseven, and OSM. Vendor-specific modules (e.g., NVIDIA Jetson, Raspberry Pi Compute Module) follow the same module-plus-carrier concept.
- **Edge computer:** A packaged system that runs analytics, AI inference, and control logic near the data source instead of in a distant data center. Edge computers frequently combine an SoC or module with rugged enclosure, wireless connectivity, remote-management features, and accelerator hardware.

The categories overlap. An edge AI computer is often an embedded module on a carrier inside a fanless IPC-style enclosure.

**Key Points**

- The selection problem is a multi-way trade among **performance, power and thermal envelope, environmental robustness, I/O, determinism, lifecycle, cost, and certification**.
- Module-plus-carrier designs decouple **fast-moving compute silicon** from **slow-moving application I/O**, which reduces redesign cost across generations.
- Lifecycle, thermal design, and I/O fit typically decide a deployment more than benchmark scores.

### Category Comparison

| Attribute | Industrial PC | Embedded Module + Custom Carrier | Edge AI Computer / Dev-Kit-Derived System | Microcontroller Board (for contrast) |
| --- | --- | --- | --- | --- |
| Typical CPU | x86 (Intel Core/Atom/Xeon, AMD Ryzen Embedded) or Arm | Arm SoC or x86 | Arm SoC with GPU/NPU, or x86 plus discrete GPU | Cortex-M / RISC-V |
| Compute range | Highest general-purpose | Broad, scales by module | Optimized for inference per watt | Low |
| OS | Windows, Linux, RTOS via hypervisor | Linux, Yocto, Android, RTOS | Linux (vendor BSP), containers | RTOS / bare-metal |
| I/O flexibility | High (PCIe/M.2 expansion, legacy ports) | Highest (custom carrier) | Moderate (fixed connectors, some expansion) | Peripheral-rich but low bandwidth |
| Ruggedization | Built in | Design responsibility of integrator | Varies widely by SKU | Design responsibility |
| Development effort | Lowest | Highest (carrier design, BSP bring-up) | Low-moderate | Moderate |
| Unit cost at volume | Moderate-high | Lowest at high volume | Moderate | Lowest |
| Lifecycle support | Often 5-15 years (vendor dependent) | Module standards help; varies by silicon | Varies; consumer-derived kits may be shorter | Long for many parts |

Lifecycle figures vary by vendor, product line, and silicon supplier. Verify longevity commitments in the manufacturer's product-lifecycle documentation.

### Industrial PC Architecture

#### Form Factors

| Form Factor | Description | Typical Robotics Use |
| --- | --- | --- |
| **Fanless box PC** | Sealed aluminum chassis conducting heat through fins | AMRs, AGVs, machine vision cells, kiosks |
| **DIN-rail PC** | Compact, rail-mounted, often 24 V DC | Control cabinets, PLC-adjacent compute |
| **Panel PC / HMI** | Display integrated with compute, front-sealed | Operator interfaces |
| **Rack-mount / 4U** | Backplane with multiple PCIe/PCI slots, redundant power | Multi-camera vision, simulation, gateway servers |
| **Backplane-based (PICMG, CompactPCI, VPX)** | Modular cards on a passive or active backplane | Defense, rail, test systems, high-reliability systems |
| **Vehicle/mobile computer** | Wide-range DC input, ignition control, shock-rated | AGVs, forklifts, mobile manipulators |

#### Typical Features

- **Wide-range DC input** (e.g., 9-36 V or 12-48 V) with reverse-polarity, surge, and transient protection, plus ignition-sense logic for vehicles.
- **Extended operating temperature** (e.g., -20 to 60 °C standard, -40 to 85 °C extended, depending on model).
- **Conformal coating** and sealed connectors (M12, M8) for moisture and vibration resistance.
- **Legacy and industrial I/O:** RS-232/422/485, CAN/CAN-FD, isolated digital I/O, GPIO, and multiple Ethernet ports.
- **Expansion:** PCIe slots, mini-PCIe, and M.2 (Key M for NVMe, Key B for cellular, Key E for Wi-Fi) for accelerators, frame grabbers, fieldbus cards, and wireless modules.
- **Hardware watchdog, TPM 2.0, and remote management** (e.g., Intel AMT/vPro or a BMC) for secure boot and fleet operation.
- **Long-lifecycle components** and controlled bill-of-materials change notification.

#### Real-Time on an IPC

General-purpose IPC operating systems are not hard real-time by default. Common approaches:

- **PREEMPT_RT Linux** with isolated cores, tuned BIOS settings (disabled deep C-states and SMI sources), and a validated latency profile.
- **Hypervisor partitioning** (e.g., Jailhouse, Xen, ACRN, or commercial hypervisors) hosting an RTOS beside a general-purpose OS.
- **Real-time extensions** on Windows (third-party real-time subsystems) common in traditional PLC-on-PC "soft PLC" products.
- **Offload to a dedicated real-time coprocessor or fieldbus master hardware** when microsecond-level determinism is required.

Achievable latency depends on hardware, firmware (BIOS/UEFI, SMM activity), thermal throttling behavior, and kernel configuration. Validate on the exact target.

### Embedded Module Standards

| Standard | Governing Body | Size / Interface | Notes |
| --- | --- | --- | --- |
| **COM Express** | PICMG | Mini (84×55 mm), Compact (95×95 mm), Basic (125×95 mm); PCIe, SATA, USB, LVDS/DP | Widely used for x86 modules; Type 6 and Type 10 are common |
| **COM-HPC** | PICMG | Client and Server pinouts; larger sizes; PCIe Gen4/5, 25GbE-class I/O | Higher-bandwidth successor for edge servers and high-end embedded |
| **SMARC** | SGET | 82×50 mm (short) and 82×80 mm (full); 314-pin edge connector | Arm-focused low-power modules |
| **Qseven** | SGET | 70×70 mm and 70×40 mm; MXM-style edge connector | Compact, low-power |
| **OSM (Open Standard Module)** | SGET | Solderable, land-grid-array modules in several sizes | Designed for automated assembly, no connector |
| **Vendor-specific SO-DIMM / board-to-board** | NVIDIA, Raspberry Pi, others | Vendor-defined | Requires vendor pinout and carrier design guide |

Verify dimensions, pin counts, and pinout types against the current specification revision.

#### Module-Plus-Carrier Architecture

```mermaid
flowchart TB
    subgraph MOD["Compute Module"]
        SOC["SoC / CPU + GPU/NPU"]
        DRAM["LPDDR / DDR"]
        EMMC["eMMC / boot storage"]
        PMIC["PMIC + reset supervisor"]
    end
    subgraph CAR["Custom Carrier Board"]
        PWR["Wide-range DC-DC input + protection"]
        ETH["Ethernet PHYs / TSN switch"]
        CANT["CAN-FD / RS-485 transceivers"]
        CAMI["Camera connectors (MIPI CSI-2 / GMSL)"]
        M2["M.2: NVMe, 5G, Wi-Fi"]
        GPIO["Isolated GPIO / safety I/O"]
    end
    SOC --> DRAM
    SOC --> EMMC
    PMIC --> SOC
    MOD ==>|"Board-to-board connector (PCIe, USB, CSI, I2C, GPIO)"| CAR
    PWR --> PMIC
```

The carrier absorbs the application-specific work (connectors, isolation, protection, power sequencing, mechanical fit), while the module supplies validated compute, memory, and boot infrastructure.

#### Carrier Board Design Checklist

- **Power:** input protection (TVS, reverse polarity, surge), correct **power-sequencing** per the module's design guide, and adequate transient response for peak module draw.
- **High-speed signals:** controlled-impedance routing for PCIe, USB 3, MIPI CSI-2/DSI, DisplayPort, and Ethernet; length and skew matching per the module's carrier design guide.
- **Boot and recovery:** access to recovery mode pins, UART debug console, and JTAG/SWD.
- **Thermal interface:** heat-spreader mounting, thermal pads, and chassis conduction paths.
- **EMC and ESD:** filtering, shielding, and TVS protection on externally exposed ports.
- **Manufacturing test:** test points and a functional-test plan.

### Edge Computers and AI Accelerated Platforms

| Platform Type | Example Families | Architecture | Robotics Fit |
| --- | --- | --- | --- |
| **Arm SoC with integrated GPU/DLA** | NVIDIA Jetson Orin family | Arm CPU + GPU + accelerators on unified memory | Vision-heavy AMRs, manipulators, drones |
| **Arm SoC with NPU** | NXP i.MX 8/9 series, Rockchip RK3588-class, Qualcomm robotics platforms, TI Sitara/TDA4 | Arm CPU + NPU/DSP | Cost-sensitive inference, vision gateways |
| **x86 with integrated GPU/NPU** | Intel Core/Core Ultra, AMD Ryzen Embedded | x86 CPU + iGPU (+ NPU on newer parts) | General-purpose edge, simulation-adjacent workloads |
| **x86 + discrete GPU** | IPCs with PCIe GPU cards | High wattage, high throughput | Multi-camera perception, heavy inference |
| **FPGA/SoC-FPGA edge modules** | AMD Kria, Intel Agilex SoC modules | Arm + programmable logic | Ultra-low-latency vision and sensor preprocessing |
| **Single-board computers** | Raspberry Pi 5, similar | Arm SoC with GPIO headers | Prototyping, light-duty gateways |

Specifications, TOPS ratings, and power modes vary by SKU and firmware version. Vendor TOPS figures often refer to peak sparse-INT8 numbers under ideal conditions, so benchmark your own model.

#### Reference Edge Computer Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-labelledby="t1">
<title id="t1">Rugged edge computer reference architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Rugged Edge Computer (svg_diagram)</text>
<rect x="20" y="45" width="760" height="330" rx="10" fill="#f9fafb" stroke="#111111" stroke-width="2" stroke-dasharray="6,4" />
<text x="400" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fanless sealed enclosure (conduction cooling to chassis)</text>
<rect x="40" y="85" width="270" height="140" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="175" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Compute Module</text>
<text x="175" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPU cluster + GPU / NPU</text>
<text x="175" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">LPDDR / DDR memory</text>
<text x="175" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Boot storage + TPM</text>
<text x="175" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Heat spreader to chassis</text>
<rect x="340" y="85" width="200" height="140" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="440" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Carrier Board</text>
<text x="440" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power conditioning</text>
<text x="440" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PHYs, transceivers</text>
<text x="440" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Isolation + protection</text>
<rect x="570" y="85" width="190" height="140" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="665" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Expansion</text>
<text x="665" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">M.2 NVMe SSD</text>
<text x="665" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">M.2 5G / Wi-Fi</text>
<text x="665" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PCIe accelerator (optional)</text>
<line x1="310" y1="155" x2="340" y2="155" stroke="#374151" stroke-width="2" />
<line x1="540" y1="155" x2="570" y2="155" stroke="#374151" stroke-width="2" />
<rect x="40" y="255" width="720" height="50" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="400" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">External I/O: GbE/TSN (M12), CAN-FD, RS-485, USB, isolated DIO, camera ports (GMSL / CSI-2)</text>
<text x="400" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sealed connectors, ESD/surge protection</text>
<rect x="40" y="325" width="340" height="38" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="210" y="349" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wide-range DC input (e.g., 9-36 V), ignition sense</text>
<rect x="410" y="325" width="350" height="38" rx="8" fill="#cffafe" stroke="#0e7490" stroke-width="2" />
<text x="585" y="349" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Watchdog, remote management, secure boot</text>
<line x1="175" y1="225" x2="175" y2="255" stroke="#374151" stroke-width="2" />
<line x1="440" y1="225" x2="440" y2="255" stroke="#374151" stroke-width="2" />
<line x1="665" y1="225" x2="665" y2="255" stroke="#374151" stroke-width="2" />
</svg>

### Selection Methodology

A structured selection starts from the workload and environment, not the datasheet.

```mermaid
flowchart TD
    A["Define workloads: perception, planning, control, logging"] --> B["Estimate compute, memory, and bandwidth needs"]
    B --> C["Define environment: temperature, vibration, ingress, EMC, power source"]
    C --> D["Define I/O: cameras, LiDAR, fieldbus, safety, wireless"]
    D --> E["Set constraints: power, size, cost, lifecycle, certification"]
    E --> F{"Volume and customization needs?"}
    F -->|"Low volume / fast time to market"| G["Off-the-shelf IPC or edge computer"]
    F -->|"High volume / custom I/O / tight size"| H["Module + custom carrier"]
    F -->|"Prototype only"| I["Dev kit or SBC, then migrate"]
    G --> J["Benchmark real workload on target hardware"]
    H --> J
    I --> J
    J --> K["Validate thermal, EMC, timing, and lifecycle"]
```

#### Requirement Categories

| Category | Questions to Answer |
| --- | --- |
| **Compute** | Peak and sustained CPU, GPU, and NPU load? Which frameworks and model formats must run? |
| **Memory** | Working-set size, bandwidth need (e.g., multi-camera, large maps), ECC requirement? |
| **Storage** | Capacity, endurance (TBW/DWPD), power-loss protection, log data rate? |
| **I/O** | Camera count and interface type, LiDAR interfaces, fieldbus, CAN, serial, GPIO, isolation? |
| **Networking** | Ethernet port count, TSN, PoE, 5G/Wi-Fi, redundancy? |
| **Environmental** | Ambient range, shock/vibration class, IP rating, humidity, altitude, salt or chemical exposure? |
| **Power** | Input voltage range, peak and average draw, battery runtime target, ride-through, ignition control? |
| **Real-time** | Latency and jitter bounds, need for a coprocessor or hypervisor? |
| **Security** | Secure boot, TPM, disk encryption, remote attestation, update authentication? |
| **Lifecycle** | Required support years, availability of long-term-supply silicon, change-notification policy? |
| **Compliance** | CE, FCC, UL, IEC 61010, IEC 61000 EMC family, EN 50155 (rail), ISO 7637 / ISO 16750 (vehicle), functional-safety needs? |

### Thermal Design and Power Budgeting

#### Power Budget

Sum the worst-case draw of all subsystems, then add margin for conversion losses:

$$P_{in} = \frac{\sum_i P_i}{\eta_{conv}}$$

where $P_i$ are the peak loads of the compute module, storage, radios, peripherals, and attached sensors, and $\eta_{conv}$ is the DC-DC conversion efficiency (commonly 0.85-0.95 depending on load and design).

**Example**

A compute module peaks at 30 W, an NVMe SSD at 6 W, a 5G modem at 5 W, camera and sensor power at 12 W, and miscellaneous board loads at 4 W. The sum is 57 W. With $\eta_{conv} = 0.9$:

$$P_{in} = \frac{57}{0.9} \approx 63.3\ \text{W}$$

On a 24 V nominal input this is about 2.6 A. Size the input fuse, connector, and wiring for the worst case at the minimum supply voltage (current rises as voltage falls), and add headroom for inrush.

#### Battery Runtime

$$t_{runtime} = \frac{E_{usable}}{P_{avg,\,system}}$$

For a 500 Wh battery with 80% usable capacity and a whole-robot average draw of 200 W, runtime is $\frac{400}{200} = 2$ h. The compute platform's share of that draw (say 45 W of the 200 W) is a substantial lever if the rest of the robot is efficient, so **power-mode selection and workload scheduling** directly affect mission time.

#### Thermal Resistance Model

Steady-state junction temperature follows a thermal-resistance chain:

$$T_j = T_a + P \cdot (R_{\theta,jc} + R_{\theta,cs} + R_{\theta,sa})$$

where $T_a$ is ambient temperature, $P$ is dissipated power, and the terms are junction-to-case, case-to-sink (interface material), and sink-to-ambient thermal resistances.

**Example**

A module dissipates $P = 25$ W with $R_{\theta,jc} = 0.5$ °C/W, $R_{\theta,cs} = 0.3$ °C/W (thermal pad), and a fanless enclosure with $R_{\theta,sa} = 1.2$ °C/W. At $T_a = 50$ °C:

$$T_j = 50 + 25 \times (0.5 + 0.3 + 1.2) = 50 + 50 = 100\ °C$$

If the junction limit is around 105 °C, the margin is only about 5 °C, and the processor is likely to throttle in hotter conditions. Options are a larger heatsink surface, conduction to a metal machine frame, a lower power mode, or active cooling. Real designs need measurement, because thermal resistance varies with orientation, airflow, and enclosure mounting. The values here are illustrative.

#### Cooling Strategies

| Strategy | Pros | Cons |
| --- | --- | --- |
| **Fanless / passive conduction** | No moving parts, sealed, silent | Limited wattage per volume, sensitive to ambient |
| **Forced air (fans)** | Higher power density | Dust ingress, fan wear, needs filters and monitoring |
| **Heat pipes / vapor chambers** | Spread heat to remote fins | Cost, orientation sensitivity |
| **Liquid cooling** | High density | Complexity; rare on mobile robots |
| **Chassis conduction to machine frame** | Uses existing mass | Requires mechanical integration |

#### Throttling Behavior

Modern SoCs reduce clock frequency when temperature or power limits are reached. Throttling silently lowers throughput and can violate latency budgets. Design for **sustained** performance at worst-case ambient temperature, and log temperature and clock frequency during validation. Throttling thresholds and behavior are SoC- and firmware-specific.

### Power Input, Protection and Resilience

| Concern | Typical Countermeasure |
| --- | --- |
| Reverse polarity | Ideal-diode controller or series MOSFET |
| Surge and load-dump transients | TVS diodes, surge-stopper ICs, wide-input DC-DC converters (relevant standards include ISO 7637-2 and ISO 16750-2 for vehicles) |
| Brownout and sag | Input hold-up capacitance, supercapacitor bridge, undervoltage lockout with graceful shutdown |
| Inrush current | Soft-start, NTC or active limiting |
| Power-loss data corruption | Journaling filesystems, read-only root filesystem with overlay, SSDs with power-loss protection |
| Ignition-controlled start/stop | Ignition-sense input with programmable delay-off for a clean OS shutdown |
| Hot-plug and ground-loop noise | Isolated DC-DC, isolation on external interfaces, single-point grounding |

**Hold-up capacitor sizing.** The energy needed to run a load $P$ for a hold-up time $t_h$ while a capacitor discharges from $V_1$ to a minimum usable $V_2$:

$$\frac{1}{2}C\left(V_1^2 - V_2^2\right) = P \cdot t_h \quad\Rightarrow\quad C = \frac{2 P t_h}{V_1^2 - V_2^2}$$

For $P = 60$ W, $t_h = 50$ ms, $V_1 = 24$ V, and $V_2 = 12$ V: $C = \frac{2 \times 60 \times 0.05}{576 - 144} = \frac{6}{432} \approx 13.9$ mF. This ignores converter efficiency and capacitor ESR and tolerance, so a practical design adds margin.

### Storage, Memory and Data Integrity

- **Storage type:** industrial-grade eMMC, SATA, or NVMe SSDs with wide-temperature ratings. Consumer SSDs may lack power-loss protection and temperature range.
- **Endurance:** estimate write volume. Logging high-rate sensor data (e.g., multi-camera video, LiDAR point clouds) can exhaust flash endurance. Use SLC or pSLC modes, over-provisioning, or rotate logs to external storage.
- **Filesystem strategy:** read-only root with an overlay (e.g., overlayfs) for volatile state, plus a dedicated log partition. Use A/B partitioning for atomic updates and rollback.
- **ECC memory:** protects against soft errors. Some Arm modules and industrial x86 platforms support ECC (inline or side-band), which matters for long-running, safety-relevant, or high-altitude systems. Availability varies by silicon and module.
- **Secure storage:** TPM 2.0 or secure element for key storage, full-disk encryption, and measured boot.

### Interfaces and Connectivity

| Interface | Role | Considerations |
| --- | --- | --- |
| **Gigabit / 2.5G / 10G Ethernet** | LiDAR, cameras (GigE Vision), fleet networking | Use hardware timestamping (PTP) and jumbo frames where useful |
| **TSN Ethernet** | Deterministic traffic (IEEE 802.1Qbv, 802.1AS) | Requires TSN-capable NICs/switches |
| **EtherCAT / PROFINET master** | Drive and I/O networks | Use a dedicated NIC and a real-time-capable master stack |
| **CAN / CAN-FD** | Drives, battery management, sensors | Isolation and termination; bus-load budgeting |
| **RS-232/422/485** | Legacy devices, Modbus RTU | Isolation and proper biasing/termination |
| **USB 3.x** | Cameras, peripherals | Cable quality and connector retention matter in vibration |
| **MIPI CSI-2 / GMSL / FPD-Link** | Cameras | Serializer/deserializer chains allow long cable runs; check driver support |
| **PCIe / M.2** | NVMe, accelerators, 5G, Wi-Fi | Lane budget per module; bifurcation options |
| **Isolated digital I/O** | Safety and process signals | Not a substitute for a certified safety controller |
| **Cellular (4G/5G), Wi-Fi 6/6E/7, Bluetooth** | Fleet and cloud connectivity | Antenna placement, certification, coexistence |
| **GNSS / IMU** | Localization | PPS timing signal for time synchronization |

**Bandwidth check example.** Four 1920×1080, 30 fps cameras at 12 bits per pixel (raw-style pipeline before ISP):

$$B = 4 \times 1920 \times 1080 \times 12 \times 30 \approx 2.99\ \text{Gbit/s}$$

That is roughly 373 MB/s of raw ingest before memory reads/writes for preprocessing, and each stage that copies frames multiplies DRAM traffic. On a shared-memory SoC, count every read and write to estimate total DRAM bandwidth demand.

### Software Platform and Operations

#### Software Stack Layers

1. **Firmware:** UEFI/BIOS or U-Boot, secure boot chain, power-mode configuration.
2. **OS and BSP:** vendor board-support package on Linux (Ubuntu-based images, Yocto/Buildroot custom images), optionally PREEMPT_RT.
3. **Drivers and accelerators:** camera drivers, GPU/NPU runtimes, fieldbus drivers.
4. **Container runtime:** Docker/Podman/containerd to isolate applications and pin dependencies.
5. **Middleware:** ROS 2, DDS, MQTT, OPC UA.
6. **Applications:** perception, navigation, manipulation, fleet agents.
7. **Management agent:** telemetry, remote logging, and OTA update client.

#### Build Approaches

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| **Vendor image (e.g., Ubuntu-based BSP)** | Fast start, broad package support | Large footprint, harder reproducibility, update risk |
| **Yocto Project custom image** | Reproducible, minimal, long-term maintainable, SBOM generation | Steep learning curve, long builds |
| **Buildroot** | Simpler than Yocto for small systems | Less package ecosystem, fewer update tools |
| **Containerized apps on a minimal host** | Portable deployments, easier rollback | Requires GPU/accelerator passthrough configuration |

#### Containerized Deployment Example

```yaml
# docker-compose.yml: illustrative edge deployment (device names and runtimes vary by platform)
services:
  perception:
    image: registry.example.com/robot/perception:1.4.2
    restart: unless-stopped
    runtime: nvidia            # or the accelerator runtime for your platform
    network_mode: host         # simplifies DDS discovery; consider security implications
    ipc: host                  # enables shared-memory transports between containers
    devices:
      - /dev/video0:/dev/video0
    volumes:
      - /data/models:/models:ro
      - /data/logs:/logs
    healthcheck:
      test: ["CMD", "/app/healthcheck.sh"]
      interval: 10s
      timeout: 3s
      retries: 3

  fleet-agent:
    image: registry.example.com/robot/agent:2.0.1
    restart: unless-stopped
    environment:
      - FLEET_ENDPOINT=https://fleet.example.com
    volumes:
      - /etc/robot/certs:/certs:ro
```

`network_mode: host` and `ipc: host` weaken container isolation. Use them deliberately, and prefer explicit network configuration and shared-memory volumes where security requirements are strict.

#### Power-Mode and Monitoring Example

```bash
# Inspect and set platform power mode (tool names vary; example uses NVIDIA Jetson utilities)
sudo nvpmodel -q                # query the current power mode
sudo nvpmodel -m 2              # select a lower-power profile by index (profile numbering varies by device)
sudo jetson_clocks --show       # display current clock settings

# Generic temperature and frequency monitoring on Linux
watch -n 1 'cat /sys/class/thermal/thermal_zone*/temp; \
            grep MHz /proc/cpuinfo | head -n 4'

# Kernel throttling messages
dmesg | grep -i -E "throttl|thermal"
```

#### Over-the-Air (OTA) Updates

- **A/B (dual-slot) root filesystem:** update the inactive slot, reboot into it, and roll back automatically if health checks fail.
- **Frameworks:** Mender, RAUC, SWUpdate, and OSTree-based systems provide signed, atomic, rollback-capable updates.
- **Signing and verification:** sign update bundles, verify signatures on-device, and tie the trust anchor to secure boot.
- **Staged rollouts:** deploy to a canary subset, monitor telemetry, then expand.
- **Delta updates:** reduce bandwidth over cellular links.

### Security

| Layer | Measure |
| --- | --- |
| **Hardware root of trust** | Secure boot, TPM 2.0, secure elements, fused keys |
| **Boot integrity** | Signed bootloader and kernel, measured boot, remote attestation where supported |
| **Data at rest** | Full-disk or partition encryption, key sealing to TPM state |
| **Network** | Mutual TLS, VPN (e.g., WireGuard), firewall default-deny, network segmentation between IT and OT |
| **Access** | Disable unused ports and services, key-based SSH, role-based access, no default credentials |
| **Supply chain** | SBOM, signed containers, vulnerability scanning, patch policy |
| **Industrial security frameworks** | IEC 62443 (zones, conduits, security levels), NIST guidance, EU Cyber Resilience Act obligations for products with digital elements (verify current applicability and timelines) |

### Environmental and Compliance Considerations

| Domain | Standards / Concepts (verify editions and applicability) |
| --- | --- |
| **Ingress protection** | IEC 60529 IP ratings (e.g., IP65 dust-tight and water-jet protected, IP67 temporary immersion) |
| **Shock and vibration** | IEC 60068-2-6 (vibration), IEC 60068-2-27 (shock), MIL-STD-810 methods |
| **EMC** | IEC 61000-6-2 / 61000-6-4 (industrial immunity/emissions), IEC 61000-4 series tests (ESD, EFT, surge) |
| **Electrical safety** | IEC 61010-1, IEC 62368-1 |
| **Vehicle electronics** | ISO 16750, ISO 7637-2, E-mark / UNECE R10 for road vehicles |
| **Rail** | EN 50155 |
| **Hazardous locations** | ATEX / IECEx / UL Class I Div 2 |
| **Functional safety** | IEC 61508, ISO 13849 (compute platforms are typically not safety-rated unless explicitly certified) |
| **Radio** | FCC Part 15, CE-RED, regional certification for cellular/Wi-Fi modules |

Achieving compliance is a property of the **complete integrated product**, not of a component alone. A pre-certified module reduces effort but does not certify the final system.

### Worked Examples

#### Example 1: Choosing a Platform for an AMR

**Requirements:** an autonomous mobile robot with 4 cameras, one 3D LiDAR, wheel odometry over CAN, ROS 2 navigation, an inference model at 30 Hz, a 48 V battery bus, 0-45 °C operating range, and a 5-year production life.

| Candidate | Fit | Concerns |
| --- | --- | --- |
| Off-the-shelf fanless x86 IPC + discrete GPU | Strong compute, easy software | 100+ W, thermal design, larger volume, higher battery drain |
| Arm edge module (GPU + DLA) on a custom carrier | Good perf/W, camera-friendly interfaces (CSI/GMSL) | Carrier design effort, BSP/driver versions to manage |
| Off-the-shelf rugged edge computer built on an Arm module | Fast start, integrated GMSL/CAN, wide-range DC input | Vendor lock-in, fixed I/O |

A reasonable decision path: prototype on a dev kit, benchmark the real perception and navigation stack, then choose an off-the-shelf rugged edge computer for low volume or a custom carrier for high volume. Pin the software stack version to the selected vendor release.

#### Example 2: Thermal Validation Test Plan

1. Mount the system in its intended enclosure and orientation.
2. Place it in a thermal chamber at maximum rated ambient temperature.
3. Run the full application plus a synthetic stress load on CPU, GPU, and I/O simultaneously.
4. Log SoC temperature, clock frequencies, power draw, and application latency every second for several hours or until temperatures stabilize.
5. Pass criteria: no thermal shutdown, no throttling below the frequency required to meet latency budgets, and margin to junction limits.
6. Repeat at minimum input voltage (highest current draw) and at cold-start minimum temperature.

#### Example 3: Detecting Throttling Programmatically

```python
import time, pathlib

def read_temp_c():
    temps = []
    for p in pathlib.Path("/sys/class/thermal").glob("thermal_zone*/temp"):
        try:
            temps.append(int(p.read_text().strip()) / 1000.0)
        except (OSError, ValueError):
            pass
    return max(temps) if temps else float("nan")

def read_cpu_khz():
    p = pathlib.Path("/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq")
    try:
        return int(p.read_text().strip())
    except (OSError, ValueError):
        return -1

baseline = read_cpu_khz()
while True:
    t, f = read_temp_c(), read_cpu_khz()
    if baseline > 0 and f > 0 and f < 0.8 * baseline:
        print(f"WARNING throttling suspected: {t:.1f} C, {f/1000:.0f} MHz")
    time.sleep(1.0)
```

Sysfs paths and exposed sensors differ by platform and kernel version. The baseline here is read at startup, so start it under a cool, idle condition or use the platform's maximum frequency instead.

#### Example 4: Storage Endurance Estimate

An SSD is rated at 600 TBW. A robot logs 4 camera streams compressed at 20 Mbit/s each (80 Mbit/s total, 10 MB/s) for 16 hours per day:

$$W_{day} = 10\ \text{MB/s} \times 16 \times 3600\ \text{s} = 576{,}000\ \text{MB} \approx 0.576\ \text{TB/day}$$



$$t_{life} = \frac{600}{0.576} \approx 1{,}042\ \text{days} \approx 2.9\ \text{years}$$

Write amplification can shorten this, so the real lifetime may be shorter. Options are event-triggered recording, higher-endurance media, larger capacity with wear leveling, or offloading data at the dock.

### Reliability and Maintainability

- **Watchdogs:** hardware watchdog timers reset hung systems. Pair them with application-level health checks.
- **MTBF and derating:** reliability predictions (e.g., using FIDES or similar methods) depend heavily on temperature and duty cycle. Treat published MTBF numbers as comparative, not as guarantees.
- **Connector reliability:** use locking connectors (M12, screw-lock) in vibration. Strain-relieve cables.
- **Serviceability:** field-replaceable modules, accessible storage, and labeled ports shorten repair time.
- **Remote management:** out-of-band access (BMC, cellular management channel), remote reboot, and log retrieval reduce site visits.
- **Spare-parts strategy:** last-time-buy planning and second-source qualification for critical parts.

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Choosing by peak TOPS or GHz | Real workload underperforms | Benchmark the actual pipeline, including preprocessing and I/O |
| Ignoring sustained thermal behavior | Frame-rate decay over time | Soak test in the enclosure at worst-case ambient |
| Underestimating memory bandwidth | Multi-sensor system stalls | Count every DRAM read/write; use zero-copy pipelines |
| Consumer-grade storage or power design | Corruption after power loss | Industrial media, power-loss protection, hold-up circuits, read-only root |
| Carrier board power-sequencing errors | Intermittent boot failures | Follow the module design guide exactly; validate across temperature |
| Unpinned vendor BSP updates | Regressions, driver breakage | Lock versions, use a hardware-in-the-loop regression suite |
| Assuming a general-purpose OS is real-time | Missed control deadlines | PREEMPT_RT validation, dedicated real-time coprocessor, or hypervisor partitioning |
| Underspecified I/O isolation | Ground loops, damaged ports | Isolated transceivers, surge protection, proper shielding |
| Prototype-to-production gap | Dev-kit design does not survive volume production | Plan the migration to a production module and carrier early |
| Lifecycle surprises | End-of-life notice mid-program | Verify longevity commitments; keep a last-time-buy and redesign plan |
| Security added late | Unpatched, default-credential fleets | Secure boot, signed OTA, and network segmentation from day one |
| Treating a compute platform as safety-rated | Non-compliant safety function | Keep safety functions on certified controllers |

### Decision Summary

| Situation | Typical Choice |
| --- | --- |
| One-off machine or low-volume cell, need fast integration | Off-the-shelf fanless or DIN-rail IPC |
| High-volume product with custom I/O and size limits | Embedded module on a custom carrier |
| Vision-centric mobile robot with tight power budget | Arm edge module with GPU/NPU, or a rugged edge computer built on it |
| Multi-camera, heavy inference, power available | x86 IPC with discrete GPU, or a high-end Arm edge system |
| Hard real-time servo control | Add a real-time coprocessor, drive-level controllers, or a hypervisor-partitioned design |
| Prototype and algorithm development | Dev kit or SBC, then migrate |
| Safety-rated stop and monitoring functions | Certified safety controller or safety-rated module, independent of the edge computer |

**Conclusion**

Industrial PCs, embedded modules, and edge computers are three packaging strategies for the same underlying task: hosting robot software reliably in real environments. The IPC minimizes integration effort and maximizes ruggedization and expansion. The module-plus-carrier approach minimizes per-unit cost and maximizes tailoring at the price of engineering effort. Edge computers built on AI-accelerated SoCs deliver perception performance per watt in compact sealed systems. Across all three, success depends on evidence-based selection (benchmarking real workloads), thermal and power design validated at worst-case conditions, resilient storage and power handling, secure and updatable software, and an honest partition between what the compute platform does (perception, planning, orchestration) and what dedicated real-time and safety hardware must do.

**Related Topics**

- Thermal simulation and enclosure design for fanless systems
- COM-HPC and SMARC carrier board design guides
- PREEMPT_RT tuning and hypervisor partitioning for mixed-criticality systems
- Yocto Project and BSP maintenance for long-lived products
- OTA update frameworks (Mender, RAUC, SWUpdate) and A/B rollback design
- IEC 62443 and the EU Cyber Resilience Act for industrial edge devices
- Time-Sensitive Networking and PTP time synchronization
- GMSL/FPD-Link camera bring-up and MIPI CSI-2 driver integration
- Power-loss protection, hold-up circuits, and filesystem resilience
- Edge AI model optimization: quantization, TensorRT, and accelerator compilation
- Fleet management, remote diagnostics, and observability for edge robots
- Ruggedization standards: IEC 60068, MIL-STD-810, EN 50155, and ISO 16750