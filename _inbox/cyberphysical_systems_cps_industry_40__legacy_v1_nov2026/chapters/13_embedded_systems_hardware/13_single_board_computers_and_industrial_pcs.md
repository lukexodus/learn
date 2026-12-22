## Single Board Computers and Industrial PCs


### Overview

A **Single Board Computer (SBC)** is a complete computer built on one circuit board. It integrates the processor (or System-on-Chip, SoC), memory, storage interfaces, networking, and I/O connectors, so it can boot an operating system without additional boards. An **Industrial PC (IPC)** is a computer engineered for continuous operation in factories, energy, transport, and other harsh settings, often built around an SBC, a computer-on-module with a carrier board, or an industrial motherboard. It adds a rugged enclosure, wide-range power input, extended temperature support, fanless cooling, long product lifecycles, and industrial I/O.

Within Cyber-Physical Systems (CPS) and Industry 4.0, SBCs and IPCs typically fill the layer between microcontrollers and the cloud. Examples are edge gateways, machine-vision controllers, soft PLCs, HMI panels, robot controllers, and data-acquisition and protocol-conversion nodes. They run general-purpose operating systems (Linux, Windows IoT), containers, databases, AI inference, and industrial protocol stacks that do not fit on a microcontroller.

**Key Points**

- SBCs optimize for integration, cost, and development speed. IPCs optimize for reliability, environmental tolerance, serviceability, and lifecycle commitment.
- The same silicon can appear in a hobbyist SBC and an IPC. The differences lie in component grade, thermal and mechanical design, certification, firmware support, and supply guarantees.
- General-purpose operating systems are not hard real-time by default. Deterministic control requires a real-time kernel configuration, CPU isolation, a real-time capable network, or a co-processor.
- Standard IPCs are generally not safety-rated. Safety functions belong in a safety controller or safety microcontroller. A safety microcontroller is an MCU with lockstep cores, error-detecting memory, and diagnostic monitors that detect random hardware faults within a bounded time.
- Figures for dimensions, temperatures, and lifetimes below are typical or illustrative. Verify them against each product's datasheet and the current standard specification.

---

### Part 1: Taxonomy and Form Factors

#### 1.1 Categories

| Category | Description | Typical Use |
| --- | --- | --- |
| **Hobbyist / development SBC** | Low-cost board with a general-purpose SoC and headers | Prototyping, education, proof of concept |
| **Industrial SBC** | SBC with wide temperature range, long availability, rugged connectors, watchdog | Embedded products and machine controllers |
| **Computer-on-Module (COM) / System-on-Module (SoM)** | Compact module with CPU, RAM, and (often) storage, plugged into an application-specific carrier board | Custom products needing standardized compute with custom I/O |
| **Embedded box PC** | SBC or COM in a fanless enclosure with I/O panel | Edge gateways, machine controllers |
| **Panel PC** | IPC integrated behind a touch display | HMI, operator stations |
| **Rackmount IPC** | 19-inch chassis with expansion slots and hot-swap storage | Vision servers, plant-level compute |
| **DIN-rail IPC** | Compact unit mounted on DIN rail in control cabinets | Gateways, soft PLC, protocol converters |
| **Edge AI module** | SoC with integrated GPU or NPU for inference | Machine vision, predictive maintenance |

#### 1.2 Common Form Factor Standards

Dimensions are approximate and listed for orientation only. Check the governing specification.

| Standard | Approx. Size (mm) | Notes |
| --- | --- | --- |
| Raspberry Pi style | ~85 × 56 | De facto credit-card SBC footprint with 40-pin header |
| PC/104, PC/104-Plus, PCI/104-Express | ~90 × 96 | Stackable, rugged, long-lived in embedded and defense |
| Pico-ITX | ~100 × 72 | Small x86 or Arm board |
| 3.5-inch SBC | ~146 × 102 | Common industrial x86 SBC size |
| EPIC | ~165 × 115 | Expanded embedded board |
| EBX | ~203 × 146 | Older embedded standard |
| Mini-ITX | ~170 × 170 | Standard PC motherboard size, often used in rugged x86 IPCs |
| COM Express (Basic, Compact, Mini) | ~125×95, 95×95, 84×55 | PICMG standard module, mainly x86, high-speed connectors (PCIe, USB, SATA, display) |
| COM-HPC (Mini, Size A, B, C) | From ~95×70 up to ~160×120 | PICMG successor for high-bandwidth edge and server-class modules |
| SMARC | ~82 × 50 or 82 × 80 | SGET standard, Arm-oriented low-power modules |
| Qseven | ~70 × 70 | SGET standard, compact low-power modules |
| OSM (Open Standard Module) | Size S to XL, solder-down LGA [Unverified dimensions] | SGET standard for solder-down modules, suited to automated assembly |
| VPX / VME / CompactPCI | Eurocard based | Rugged, high-reliability backplane systems |

#### 1.3 SBC vs. COM + Carrier Board

| Factor | Monolithic SBC | COM/SoM + Carrier |
| --- | --- | --- |
| Time to market | Fast | Fast for compute, extra time for the carrier |
| Custom I/O | Limited to what the board offers | Fully customizable on the carrier |
| Upgrade path | Replace the whole board | Swap the module to a newer processor, often with the same carrier |
| Engineering effort | Low | Higher (high-speed carrier layout), but core compute risk is reduced |
| Unit cost at volume | Moderate | Often lower at volume due to a tailored carrier |
| Lifecycle control | Vendor-defined | Module vendor-defined, carrier is yours |

---

### Part 2: Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="Typical SBC block structure">
<title>Typical SBC Block Structure (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Typical SBC Block Structure (svg_diagram)</text>
<rect x="230" y="60" width="260" height="270" fill="#eef3fb" stroke="#1a4a8a" stroke-width="2" />
<text x="360" y="76" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">SoC / Processor</text>
<rect x="250" y="85" width="220" height="38" fill="#e6f4ea" stroke="#1e7a3c" />
<text x="360" y="108" font-family="sans-serif" font-size="12" text-anchor="middle">CPU cluster (Arm Cortex-A or x86)</text>
<rect x="250" y="133" width="220" height="38" fill="#fff4e0" stroke="#b36b00" />
<text x="360" y="156" font-family="sans-serif" font-size="12" text-anchor="middle">GPU / NPU / video engine</text>
<rect x="250" y="181" width="220" height="38" fill="#f3e8fd" stroke="#6a2c91" />
<text x="360" y="204" font-family="sans-serif" font-size="12" text-anchor="middle">Memory controller</text>
<rect x="250" y="229" width="220" height="38" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="360" y="246" font-family="sans-serif" font-size="11" text-anchor="middle">Peripheral controllers</text>
<text x="360" y="260" font-family="sans-serif" font-size="11" text-anchor="middle">UART SPI I2C CAN USB PCIe ETH</text>
<rect x="250" y="277" width="220" height="38" fill="#fde8e8" stroke="#a11d1d" />
<text x="360" y="300" font-family="sans-serif" font-size="12" text-anchor="middle">Security: secure boot, crypto, TPM</text>
<rect x="30" y="85" width="120" height="50" fill="#f3e8fd" stroke="#6a2c91" />
<text x="90" y="106" font-family="sans-serif" font-size="12" text-anchor="middle">DRAM</text>
<text x="90" y="122" font-family="sans-serif" font-size="11" text-anchor="middle">LPDDR4 / DDR4</text>
<rect x="30" y="185" width="120" height="60" fill="#f3e8fd" stroke="#6a2c91" />
<text x="90" y="208" font-family="sans-serif" font-size="12" text-anchor="middle">Boot + storage</text>
<text x="90" y="224" font-family="sans-serif" font-size="11" text-anchor="middle">eMMC / SD / NVMe</text>
<rect x="30" y="270" width="120" height="50" fill="#fff4e0" stroke="#b36b00" />
<text x="90" y="291" font-family="sans-serif" font-size="12" text-anchor="middle">PMIC</text>
<text x="90" y="307" font-family="sans-serif" font-size="11" text-anchor="middle">wide-range input</text>
<rect x="550" y="70" width="150" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="625" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">Ethernet PHY / TSN</text>
<rect x="550" y="125" width="150" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="625" y="149" font-family="sans-serif" font-size="11" text-anchor="middle">USB / PCIe / M.2</text>
<rect x="550" y="180" width="150" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="625" y="196" font-family="sans-serif" font-size="11" text-anchor="middle">CAN / RS-485 transceivers</text>
<text x="625" y="210" font-family="sans-serif" font-size="11" text-anchor="middle">(often isolated)</text>
<rect x="550" y="235" width="150" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="625" y="251" font-family="sans-serif" font-size="11" text-anchor="middle">GPIO / ADC / expansion</text>
<text x="625" y="265" font-family="sans-serif" font-size="11" text-anchor="middle">header</text>
<rect x="550" y="290" width="150" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="625" y="314" font-family="sans-serif" font-size="11" text-anchor="middle">Display / camera (MIPI)</text>
<polyline points="150,110 200,110 200,195 250,195" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<polyline points="150,215 200,215 200,248 250,248" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="150" y1="295" x2="230" y2="295" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="90" x2="550" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="145" x2="550" y2="145" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="200" x2="550" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="255" x2="550" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="310" x2="550" y2="310" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<text x="360" y="372" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">Illustrative structure only. Actual blocks differ by SoC and board.</text>
</svg>

#### 2.1 Processor Architectures

| Architecture | Strengths | Considerations |
| --- | --- | --- |
| **Arm (Cortex-A, sometimes with a Cortex-M co-processor)** | Low power, wide SoC variety, strong embedded Linux ecosystem, heterogeneous cores for real-time offload | Boot flow and device trees are board-specific; BSP quality varies by vendor |
| **x86-64 (Intel Atom, Core, and AMD embedded families)** | Standard PC software compatibility, Windows support, UEFI boot, strong single-thread performance, PCIe-rich | Higher power, more thermal design effort, TDP-bound fanless limits |
| **RISC-V** | Open ISA, growing SoC options | Ecosystem is younger; check OS and driver maturity for your product |
| **SoC with FPGA fabric** | Custom hardware acceleration and deterministic I/O next to a Linux-capable CPU | More complex toolchain and development flow |
| **SoC with integrated AI accelerator (GPU, NPU)** | On-device inference for vision and analytics | Model-compiler and toolchain dependency |

**Heterogeneous SoCs:** many industrial Arm SoCs combine application cores (running Linux) with one or more real-time cores (for example, Cortex-M or Cortex-R) sharing memory. Linux manages the real-time core through a framework such as remoteproc with RPMsg messaging. This pattern gives deterministic I/O on the real-time core and rich software on the application cores.

#### 2.2 Memory and Storage

| Element | Options | Industrial Considerations |
| --- | --- | --- |
| **RAM** | LPDDR4/LPDDR5, DDR4/DDR5, SO-DIMM or soldered | ECC improves resilience to bit flips (some platforms); soldered RAM resists vibration |
| **Boot storage** | SPI NOR, eMMC, SD card, NVMe SSD | SD cards are a common field-failure source; prefer industrial-grade eMMC or SSD with power-loss protection |
| **Bulk storage** | SATA SSD, NVMe | Wide-temperature, power-loss-protected, endurance-rated SSDs |
| **NVRAM / FRAM** | Small, high-endurance non-volatile memory | For frequent parameter or counter writes |

**Flash endurance estimate (illustrative):**

$$T_{life} \approx \frac{C \cdot N_{PE}}{WAF \cdot W_{day}}$$

where $C$ is usable capacity, $N_{PE}$ the rated program/erase cycles, $WAF$ the write amplification factor, and $W_{day}$ the daily host writes (all in consistent units). Worked example: a 32 GB device rated for 30,000 cycles (for example, pseudo-SLC mode), $WAF = 3$, and 20 GB written per day gives $T_{life} \approx (32 \times 30000) / (3 \times 20) = 16000$ days, about 44 years. A 3,000-cycle consumer-grade part under the same load gives about 1,600 days, roughly 4.4 years. Real endurance depends on the controller, wear leveling, temperature, and retention requirements.

#### 2.3 I/O and Expansion

| Interface | Industrial Use |
| --- | --- |
| Gigabit or multi-gigabit Ethernet (with hardware timestamping, optionally TSN-capable) | Fieldbus over Ethernet, OPC UA, MQTT, time-sensitive traffic |
| CAN / CAN FD | Machine and vehicle networks, CANopen |
| RS-232 / RS-422 / RS-485 | Modbus RTU, legacy devices |
| USB 2.0/3.x | Peripherals, dongles, cameras |
| PCIe, M.2 (Key B, E, M), mini PCIe | Cellular or 5G modems, Wi-Fi, NVMe, FPGA and fieldbus cards, accelerators |
| GPIO, SPI, I2C, ADC | Sensors, relays, simple I/O |
| Isolated digital in/out | Field signals (24 V logic) with galvanic isolation |
| MIPI CSI / DSI, HDMI, DisplayPort, LVDS | Cameras and displays |
| Expansion headers and stackable boards | HAT-style add-ons, PC/104 stack, mezzanine connectors |
| Serial-to-fieldbus gateways, PCIe fieldbus master cards | PROFINET, EtherCAT, PROFIBUS, and similar protocols |

---

### Part 3: What Makes an IPC "Industrial"

| Attribute | Typical Industrial Requirement | Why It Matters |
| --- | --- | --- |
| **Temperature range** | Extended (for example -20 to 60 °C) or wide (for example -40 to 85 °C), specified at full load | Commercial parts may throttle or fail in hot cabinets or cold outdoor sites |
| **Cooling** | Fanless, with conduction to a finned enclosure | Fans fail, clog, and recirculate dust |
| **Input power** | Wide DC range (for example 9 to 36 V or 12 to 48 V), reverse-polarity, surge, and overvoltage protection | Industrial supplies are noisy and variable |
| **Vibration and shock** | Tested against standards such as IEC 60068-2-6 (vibration) and IEC 60068-2-27 (shock) | Mobile machinery and press lines |
| **EMC** | Emissions and immunity for industrial environments (for example, IEC 61000-6-2 and IEC 61000-6-4 families, plus ESD, EFT, and surge tests in IEC 61000-4 series) | Electrical noise from drives, relays, and welders |
| **Safety approvals** | For example, IEC/UL 62368-1 or 61010-1, plus regional marks (CE, UKCA, UL/cUL) | Market access and liability |
| **Ingress protection** | IP20 (cabinet) to IP65/IP67 (washdown, outdoor) | Dust, water, and chemicals |
| **Reliability data** | Stated MTBF, component grade, conformal coating options | Maintenance planning |
| **Lifecycle** | Multi-year availability commitment (often 5 to 15 years) and change notification | Machines outlive consumer SBCs by a decade or more |
| **Serviceability** | Hot-swap drives, tool-less access, DIN-rail or VESA mounting | Maintenance in the field |
| **Watchdog and monitoring** | Hardware watchdog, temperature and voltage sensors, hardware RTC with battery | Recover from hangs, enable condition monitoring |
| **Security hardware** | TPM 2.0, secure boot, tamper options | Industrial cybersecurity requirements |

**Reliability math (constant failure rate assumption):**

$$R(t) = e^{-\lambda t}, \qquad \lambda = \frac{1}{MTBF}$$

Example: with a stated $MTBF = 200{,}000$ hours, the probability of at least one failure in one year (8,760 hours) is $1 - e^{-8760/200000} \approx 4.3\%$ per unit. Across a fleet of 1,000 units, expect roughly 43 failures per year. Vendor MTBF figures depend on the prediction model and operating conditions (temperature, duty cycle), so treat them as comparative rather than guaranteed.

#### 3.1 Thermal Design

Fanless IPCs rely on conduction from hot components to the chassis and convection or radiation from the enclosure.

$$T_{case} \approx T_{ambient} + P_{total} \cdot \theta_{CA}, \qquad T_{junction} = T_{case} + P_{chip} \cdot \theta_{JC}$$

where $\theta_{CA}$ is the thermal resistance from enclosure to ambient and $\theta_{JC}$ the junction-to-case resistance. Illustrative example: $P_{total} = 15$ W, $\theta_{CA} = 2.5$ °C/W, $T_{ambient} = 50$ °C gives $T_{case} \approx 87.5$ °C, which may already approach limits for internal components such as storage and capacitors. Mitigations include selecting a lower-TDP SoC, capping sustained power limits (configurable TDP), adding heat spreaders or larger fins, and placing the unit where ambient temperature is lower. Always validate at maximum ambient temperature under worst-case load, and expect frequency throttling to affect real-time behavior.

#### 3.2 Power Considerations

- **Wide-range input with protection:** reverse polarity, surge (IEC 61000-4-5), and transients from motors.
- **Hold-up and brown-out behavior:** supply dropouts can corrupt storage. Use power-fail detection, supercapacitor or battery hold-up, and filesystem strategies that tolerate abrupt power loss.
- **Power sequencing:** SoCs and PMICs require defined rail sequencing. On modules, the carrier must honor the module's power-up requirements.
- **Ignition / switching supplies:** for mobile machinery, handle cranking dips and load dump according to the target standard.
- **Energy budget:** include peripherals (modems, cameras, accelerators) in sizing.

---

### Part 4: Operating Systems and Software Stack

| Option | Characteristics | Typical Use |
| --- | --- | --- |
| **Linux (Yocto, Buildroot, Debian-based)** | Open, customizable, strong networking, containers, long-term support kernels | Edge gateways, machine controllers |
| **Linux with PREEMPT_RT** | Fully preemptible kernel for bounded latency (merged into the mainline kernel in recent releases; older kernels need a patch set) | Soft and firm real-time control loops |
| **Windows 10/11 IoT Enterprise (LTSC)** | PC software compatibility, vendor drivers, long servicing channels | HMI, SCADA clients, legacy industrial software |
| **RTOS (Zephyr, FreeRTOS, VxWorks, QNX, and others)** | Deterministic scheduling, small footprint, often safety-certified variants | Hard real-time or safety-related tasks, real-time core of a heterogeneous SoC |
| **Hypervisor-based consolidation** (for example, Xen, Jailhouse, or vendor real-time hypervisors) | Runs a general-purpose OS and a real-time OS on the same hardware with partitioning | Workload consolidation with isolation |
| **Container runtimes and lightweight orchestration** | Packaged, updatable applications | Edge application deployment and fleet management |
| **Soft PLC runtimes (IEC 61131-3)** | PLC programming model on IPC hardware | Machine control, motion |

**Typical software layers on an industrial edge IPC:**

1. Bootloader (U-Boot or UEFI) with secure boot.
2. Kernel with board support package (BSP) drivers.
3. Root filesystem (often read-only) plus writable data partition.
4. Hardware abstraction (I/O drivers, fieldbus stacks).
5. Middleware (MQTT client, OPC UA server/client, time series database).
6. Application containers or services.
7. Device management (remote update, telemetry, fleet configuration).

#### 4.1 Decision Flow for Platform Selection

```mermaid
flowchart TD
    A["Define workload and environment"] --> B{"Hard real-time or safety function?"}
    B -- "Yes" --> C["Use safety controller or MCU for the hard real-time and safety part"]
    B -- "No" --> D{"Needs Windows or x86-only software?"}
    C --> E["Pair with SBC or IPC for high-level compute"]
    D -- "Yes" --> F["x86 IPC: fanless box PC or panel PC"]
    D -- "No" --> G{"Custom I/O or high volume?"}
    E --> D
    G -- "Yes" --> H["COM or SoM plus custom carrier board"]
    G -- "No" --> I["Industrial SBC or embedded box PC"]
    F --> J{"AI inference needed?"}
    H --> J
    I --> J
    J -- "Yes" --> K["Select SoC or module with GPU or NPU, or add PCIe accelerator"]
    J -- "No" --> L["Select CPU by performance per watt"]
    K --> M["Verify thermal, lifecycle, security, certifications"]
    L --> M
```

---

### Part 5: Real-Time Behavior on SBCs and IPCs

General-purpose kernels optimize throughput, so worst-case latency can be large. Industrial control loops (for example, 1 ms motion or 100 µs I/O cycles) need bounded latency.

**Sources of non-determinism:** interrupts and deferred work, scheduler latency, memory allocation and page faults, cache and memory contention, CPU frequency scaling and power states, System Management Interrupts (SMIs) on x86 firmware, bus contention, and non-deterministic network paths.

**Common techniques:**

| Technique | Effect |
| --- | --- |
| PREEMPT_RT kernel | Makes most kernel code preemptible to bound scheduling latency |
| `SCHED_FIFO` / `SCHED_DEADLINE` scheduling | Gives control threads priority over normal tasks |
| CPU isolation (`isolcpus`, `nohz_full`, `rcu_nocbs`) and thread affinity | Dedicates cores to real-time work |
| IRQ affinity | Moves interrupts off isolated cores |
| `mlockall()` and pre-faulting memory | Avoids page faults in the control loop |
| Disable deep C-states and frequency scaling | Reduces wake-up and speed variation |
| Avoid dynamic allocation and blocking calls in the loop | Removes unbounded delays |
| Firmware tuning (disable SMI sources where possible) | Reduces hidden latency spikes [behavior varies by firmware and platform] |
| Real-time co-processor (Cortex-M core, PRU, or FPGA) | Moves the hard-deadline part off Linux |
| Hardware timestamping and Time-Sensitive Networking (TSN, IEEE 802.1AS time sync and 802.1Qbv scheduling) | Deterministic network timing |

**Example: periodic real-time loop in C (Linux, run with sufficient privileges; adjust the CPU index to a core that exists and is isolated on your system):**

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L      /* 1 ms control period */
#define CYCLES       60000         /* about 60 s */

static inline void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

static inline int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

static void *rt_loop(void *arg)
{
    (void)arg;
    struct timespec next, now;
    int64_t worst_ns = 0;

    clock_gettime(CLOCK_MONOTONIC, &next);
    for (int i = 0; i < CYCLES; i++) {
        ts_add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t latency = ts_diff_ns(&now, &next);      /* wake-up lateness */
        if (latency > worst_ns) { worst_ns = latency; }

        /* read inputs -> compute -> write outputs (bounded, no blocking calls) */
    }
    printf("Worst wake-up latency: %lld us\n", (long long)(worst_ns / 1000));
    return NULL;
}

int main(void)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { perror("mlockall"); }

    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = 80 };
    cpu_set_t set;

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);

    CPU_ZERO(&set);
    CPU_SET(3, &set);                                    /* assumes at least 4 cores */
    pthread_attr_setaffinity_np(&attr, sizeof(set), &set);

    pthread_t th;
    int rc = pthread_create(&th, &attr, rt_loop, NULL);
    if (rc != 0) {
        fprintf(stderr, "pthread_create failed: %s (root or CAP_SYS_NICE needed)\n", strerror(rc));
        return 1;
    }
    pthread_join(th, NULL);
    return 0;
}
```

Build with `gcc -O2 -pthread rt_loop.c -o rt_loop`.

**Kernel command line fragment for core isolation (syntax and supported flags vary by kernel version):**

```text
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 intel_idle.max_cstate=0 processor.max_cstate=1
```

**Measuring latency:** run the `cyclictest` tool from the rt-tests package under representative load (CPU stress, I/O, network traffic) for long durations, and judge the **maximum** latency, not the average. Worst-case values can appear only rarely, so short tests are not sufficient evidence. For example:

```bash
sudo cyclictest --mlockall --priority=80 --interval=1000 --distance=0 --affinity=3 --duration=1h
```

**Time synchronization across devices (PTP with the Linux PTP project tools; hardware timestamping needs NIC support):**

```bash
sudo ptp4l -i eth0 -m -2                        # run PTP on eth0 using Layer 2 transport
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m    # sync system clock to the NIC clock
```

---

### Part 6: Practical Implementation Examples

#### 6.1 CAN Bus Bring-Up with SocketCAN

```bash
# Classic CAN at 500 kbit/s
sudo ip link set can0 type can bitrate 500000
sudo ip link set up can0

# CAN FD: 500 kbit/s arbitration, 2 Mbit/s data phase
# sudo ip link set can0 type can bitrate 500000 dbitrate 2000000 fd on

candump can0                       # show traffic (from the can-utils package)
cansend can0 123#DEADBEEF          # send one frame
```

On boards using an SPI CAN controller such as the MCP2515, the driver is usually enabled through a device tree overlay. On Raspberry Pi style boards this is typically a line such as the following in the boot configuration (oscillator frequency and interrupt pin depend on your hardware):

```text
dtoverlay=mcp2515-can0,oscillator=16000000,interrupt=25
```

#### 6.2 GPIO Access with libgpiod (Python, libgpiod v2 bindings; the API differs in v1, and line numbers and chip names are board-specific)

```python
import time
import gpiod
from gpiod.line import Direction, Value

CHIP = "/dev/gpiochip0"
LINE = 17            # board-specific line offset

with gpiod.request_lines(
    CHIP,
    consumer="relay-demo",
    config={LINE: gpiod.LineSettings(direction=Direction.OUTPUT,
                                     output_value=Value.INACTIVE)},
) as request:
    for _ in range(5):
        request.set_value(LINE, Value.ACTIVE)
        time.sleep(0.5)
        request.set_value(LINE, Value.INACTIVE)
        time.sleep(0.5)
```

#### 6.3 Supervised Service with Watchdog (systemd)

```ini
# /etc/systemd/system/edge-app.service
[Unit]
Description=Edge control application
After=network-online.target
Wants=network-online.target

[Service]
Type=notify
ExecStart=/opt/edge/edge_app
WatchdogSec=10
NotifyAccess=main
Restart=on-failure
RestartSec=2
LimitMEMLOCK=infinity
CPUAffinity=0 1

[Install]
WantedBy=multi-user.target
```

Inside the application (using libsystemd), signal readiness and send periodic keep-alives from a code path that proves the application is healthy:

```c
#include <systemd/sd-daemon.h>

sd_notify(0, "READY=1");
/* In the main health-checked loop, at least once per WatchdogSec/2: */
sd_notify(0, "WATCHDOG=1");
```

To also let systemd service the hardware watchdog so a hung kernel or userspace reboots the board, set values such as these in `/etc/systemd/system.conf` (requires a watchdog device driver):

```ini
RuntimeWatchdogSec=20s
RebootWatchdogSec=2min
```

#### 6.4 Power-Loss-Tolerant Storage Layout

```text
# /etc/fstab (example layout for an industrial eMMC or SSD)
/dev/mmcblk0p2   /          ext4   ro,noatime                 0 1
/dev/mmcblk0p3   /data      ext4   rw,noatime,commit=60       0 2
tmpfs            /var/log   tmpfs  size=32m,mode=0755         0 0
tmpfs            /tmp       tmpfs  size=64m,mode=1777         0 0
```

A read-only root filesystem with a separate writable data partition reduces corruption risk and flash wear. For updates, use an **A/B (dual-slot) scheme** so a failed update can roll back to the previous working image.

#### 6.5 Yocto Image Configuration Fragment

```text
# conf/local.conf (excerpt; machine and layer names depend on your BSP)
MACHINE = "your-board-machine"
IMAGE_INSTALL:append = " can-utils libgpiod libgpiod-tools python3 linuxptp rt-tests"
IMAGE_FEATURES += "ssh-server-openssh read-only-rootfs"
```

Yocto and Buildroot produce reproducible, minimal images with a known software bill of materials, which supports long-term maintenance and security auditing.

---

### Part 7: Security

| Measure | Purpose |
| --- | --- |
| Secure boot (verified boot chain from ROM to kernel to rootfs) | Only authorized firmware runs |
| TPM 2.0 or secure element, measured boot | Key protection and platform attestation |
| Disk encryption for sensitive data | Protect data at rest |
| Hardened OS image (minimal packages, no default credentials, disabled debug ports) | Reduce attack surface |
| Network segmentation and firewalling (zones and conduits) | Limit lateral movement in the plant network |
| Signed, authenticated over-the-air updates with rollback | Patch safely at scale |
| Device identity (unique certificates per device) | Mutual authentication with cloud and plant systems |
| Logging and monitoring | Detect anomalies |
| Lifecycle vulnerability management | Track CVEs against the software bill of materials |

The IEC 62443 series (industrial automation and control systems security) provides a widely used framework, including component-level requirements for embedded devices and host devices (IEC 62443-4-2). Product makers should also check applicable regional regulations that may impose security and update obligations.

---

### Part 8: Industrial PC vs. Related Platforms

| Attribute | Microcontroller Board | SBC / Embedded Linux | Industrial PC (x86) | PLC |
| --- | --- | --- | --- | --- |
| Typical OS | Bare metal / RTOS | Linux, RTOS | Windows, Linux | Vendor runtime |
| Real-time determinism | Excellent (hard real-time) | Moderate (with PREEMPT_RT tuning) | Moderate (tuning, real-time extensions) | Excellent, built-in scan cycle |
| Compute and memory | Low | Moderate | High | Low to moderate |
| Programming model | C/C++ | Any Linux language | Any | IEC 61131-3 (ladder, ST, FBD) |
| Environmental rating | Board-dependent | Board-dependent | Often rugged | Industrial by design |
| Safety certification | Possible (safety MCUs) | Uncommon | Uncommon (safety runtimes or hypervisors exist) | Safety PLC variants common |
| AI and vision | Limited | Good (with NPU/GPU) | Strong | Limited |
| Ecosystem fit | Sensors, drives | Gateways, custom devices | HMI, vision, soft PLC, SCADA | Machine and process control |
| Cost and lifecycle | Low cost, varied lifecycle | Low to moderate | Moderate to high, long lifecycle | High, very long lifecycle |

A common Industry 4.0 pattern places a **PLC or safety controller** in charge of deterministic machine control and safety, and an **IPC or SBC** beside it for data aggregation, protocol translation (for example, to OPC UA or MQTT), analytics, vision, and communication with cloud or Manufacturing Execution System (MES) layers.

#### 8.1 Example Edge Gateway Architecture

```mermaid
flowchart LR
    subgraph Field["Field Level"]
        S1["Sensors and drives"]
        P1["PLC and safety controller"]
    end
    subgraph Edge["Edge IPC or SBC"]
        D1["Fieldbus and protocol drivers"]
        M1["Message broker and buffer"]
        A1["Analytics and AI inference containers"]
        U1["Update and device management agent"]
    end
    subgraph Enterprise["Plant and Cloud"]
        O1["OPC UA and MQTT consumers"]
        C1["Cloud platform and MES"]
    end
    S1 --> D1
    P1 --> D1
    D1 --> M1
    M1 --> A1
    A1 --> M1
    M1 --> O1
    O1 --> C1
    C1 --> U1
    U1 --> Edge
```

---

### Part 9: Selection Checklist

| Area | Questions |
| --- | --- |
| **Workload** | CPU, memory, AI, and I/O bandwidth needs? Peak vs. sustained load? |
| **Determinism** | Required cycle time and maximum jitter? Is hard real-time handled elsewhere? |
| **Environment** | Ambient range, vibration, dust, moisture, altitude, EMC class? |
| **Power** | Input range, protection, hold-up, consumption at peak? |
| **Interfaces** | Fieldbuses, serial ports, cameras, displays, wireless modems, expansion needs? |
| **Software** | OS, driver and BSP support, kernel version longevity, container support? |
| **Security** | Secure boot, TPM, update mechanism, vendor vulnerability handling? |
| **Lifecycle** | Guaranteed availability, end-of-life notice policy, second source or drop-in successor? |
| **Certification** | Required safety, EMC, hazardous-area, and regional approvals? |
| **Mechanical** | Mounting (DIN, VESA, rack), enclosure, connector access, serviceability? |
| **Cost** | Unit cost, engineering effort (carrier design), total cost of ownership? |
| **Vendor support** | Documentation, reference designs, long-term support, response time? |

---

### Common Pitfalls

1. **Using consumer SBCs in production without lifecycle guarantees.** Parts and BSPs can change or be discontinued.
2. **Relying on SD cards for critical storage.** Corruption and wear are frequent field failures. Use industrial eMMC or SSD and power-loss-tolerant filesystems.
3. **Assuming Linux is real-time out of the box.** Measure worst-case latency under load on the final hardware and configuration.
4. **Ignoring thermal limits in sealed cabinets.** Throttling changes timing and performance, and heat shortens component life.
5. **Underestimating power-supply quality.** Industrial supplies carry transients, dips, and noise that require protection.
6. **Leaving default credentials and open debug ports.** Harden before deployment.
7. **No update and rollback strategy.** Fleets need signed updates with safe fallback.
8. **Mixing safety functions onto a non-safety platform.** Keep safety functions on certified safety hardware and software.
9. **Neglecting kernel and driver maintenance.** Vendor BSP kernels may lag behind security fixes, so plan a maintenance path.
10. **Choosing by peak benchmark instead of sustained performance per watt** within the thermal envelope.

---

**Conclusion**

Single board computers and industrial PCs give CPS and Industry 4.0 systems a flexible middle layer between deterministic controllers and enterprise software. SBCs deliver fast integration and rich software ecosystems. IPCs add the environmental hardening, power robustness, security features, and lifecycle commitments that industrial deployments demand. A successful design matches the processor architecture and form factor to the workload, treats thermal, power, and storage durability as first-class requirements, tunes or offloads real-time behavior deliberately, builds in secure boot and safe update mechanisms, and keeps safety and hard real-time functions on hardware purpose-built for them. Specific standards, product capabilities, and performance numbers should be verified against current datasheets and normative documents before committing to a design.

**Related Topics**

- Computer-on-Module carrier board design and high-speed layout
- Embedded Linux build systems (Yocto Project, Buildroot) and BSP development
- PREEMPT_RT tuning, latency analysis, and real-time containers
- Time-Sensitive Networking (TSN) and precision time synchronization (IEEE 1588)
- Fieldbus masters on Linux (EtherCAT, PROFINET, CANopen)
- Soft PLC and IEC 61131-3 runtimes on IPCs
- Edge AI deployment (model optimization, NPUs, GPU inference)
- Hypervisors and mixed-criticality consolidation
- Secure boot, TPM, and IEC 62443 device security requirements
- Over-the-air update architectures (A/B partitions, delta updates)
- Fleet management and remote monitoring for edge devices
- Thermal design and fanless enclosure engineering