## Open-Source and Commercial Protocol Stacks


### Overview

A **protocol stack** is the software (and sometimes firmware or HDL) that implements an industrial communication protocol: frame encoding and decoding, state machines, addressing, cyclic and acyclic services, diagnostics, and the application-facing API. Industrial protocols are specified by standards bodies and technology organizations (ETG, PI, ODVA, CiA, OPC Foundation, EPSG, Modbus Organization), and the stack is the executable form of that specification inside a device or controller.

Stacks differ along several axes: protocol role (master/controller vs slave/device), target platform (bare-metal MCU, RTOS, Linux, FPGA), licensing model (permissive, copyleft, commercial), and certification status. This reference covers:

- Stack architecture and porting layers
- Open-source stacks by protocol
- Commercial stack vendors and offerings
- Licensing models and their implications
- Conformance and certification
- Selection criteria, integration patterns, and example code
- Testing, maintenance, security, and common pitfalls

**Key Points**

- A stack is rarely used in isolation. It sits between a hardware layer (MAC, ESC, CAN controller, UART) and the application, and the quality of the porting layer often determines real-world timing behavior.
- Open-source availability does not remove the need for conformance testing, licensing review, or protocol-organization membership (for example vendor IDs).
- Open-source licenses vary widely. GPL-family licenses can impose source-disclosure obligations on the whole device firmware, and some protocol organizations separately license the *specification* or trademark use independently of the code license.
- Product names, license terms, supported platforms, and pricing change over time; verify against current project repositories and vendor documentation [Unverified: details below reflect typical public information and may have changed].

---

### Generic Stack Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Layered Industrial Protocol Stack (svg_diagram)</text>
<rect x="40" y="50" width="560" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="320" y="75" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Application</text>
<text x="320" y="95" text-anchor="middle" fill="#1a1a1a">Device logic, I/O mapping, parameter handling, diagnostics</text>
<rect x="40" y="118" width="560" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="320" y="143" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Application API / Object Dictionary / Data Model</text>
<text x="320" y="163" text-anchor="middle" fill="#1a1a1a">Callbacks, PDO/IO mapping, GSDML/ESI/EDS-driven configuration</text>
<rect x="40" y="186" width="560" height="56" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="320" y="211" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Protocol Core</text>
<text x="320" y="231" text-anchor="middle" fill="#1a1a1a">State machines, cyclic exchange, acyclic services, alarms, watchdogs</text>
<rect x="40" y="254" width="560" height="56" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="320" y="279" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Transport / Network Services</text>
<text x="320" y="299" text-anchor="middle" fill="#1a1a1a">Raw Ethernet, UDP/TCP/IP, CAN frames, serial framing</text>
<rect x="40" y="322" width="560" height="56" rx="8" fill="#e0e7ff" stroke="#4338ca" stroke-width="2" />
<text x="320" y="347" text-anchor="middle" font-weight="bold" fill="#1a1a1a">OS Abstraction + Hardware Abstraction (Porting Layer)</text>
<text x="320" y="367" text-anchor="middle" fill="#1a1a1a">Threads, mutexes, timers, memory, NIC/ESC/CAN driver hooks</text>
<rect x="40" y="390" width="560" height="56" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="320" y="415" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Hardware / OS</text>
<text x="320" y="435" text-anchor="middle" fill="#1a1a1a">MCU/SoC, ESC/ASIC/FPGA, PHY, bare-metal, RTOS, or Linux</text>
<rect x="630" y="50" width="130" height="396" rx="8" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="695" y="80" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Cross-cutting</text>
<text x="695" y="112" text-anchor="middle" fill="#1a1a1a">Configuration</text>
<text x="695" y="140" text-anchor="middle" fill="#1a1a1a">Logging</text>
<text x="695" y="168" text-anchor="middle" fill="#1a1a1a">Diagnostics</text>
<text x="695" y="196" text-anchor="middle" fill="#1a1a1a">Security</text>
<text x="695" y="224" text-anchor="middle" fill="#1a1a1a">Safety layer</text>
<text x="695" y="252" text-anchor="middle" fill="#1a1a1a">Memory policy</text>
<text x="695" y="280" text-anchor="middle" fill="#1a1a1a">Firmware</text>
<text x="695" y="298" text-anchor="middle" fill="#1a1a1a">update</text>
</svg>

#### Porting Layer Responsibilities

| Porting area | Typical functions | Why it matters |
| --- | --- | --- |
| OS abstraction (OSAL) | Task creation, mutex, semaphore, event, queue, timer, sleep | Lets the same stack run on FreeRTOS, Zephyr, Linux, or bare-metal |
| Network driver glue | Send/receive raw frames, MAC address, link status, multicast filters | Determines latency and jitter on the real-time path |
| Hardware access | ESC register access, CAN controller registers, SPI/parallel PDI | Often the bulk of porting effort for slave devices |
| Time services | Monotonic clock, hardware timers, PTP clock hooks | Needed for cyclic scheduling, watchdogs, and sync |
| Memory services | Static pool configuration, allocator hooks | Supports deterministic operation and certification |
| Non-volatile storage | Parameters, identity, I&M data, SII emulation | Persistent device configuration |
| Logging and tracing | Debug output, event traces | Commissioning and field diagnosis |

#### Common Stack Design Patterns

- **Callback-driven API:** the stack calls application hooks on state changes and data events; keep callbacks short and non-blocking.
- **Polled main loop (`run`/`tick` function):** the application calls the stack periodically from a known context, which simplifies bare-metal scheduling at the cost of requiring a disciplined call rate.
- **Event-driven task model:** the stack owns one or more RTOS tasks, communicating with the application through queues.
- **Static configuration at build time:** compile-time options (`#define` or Kconfig-style) select features, buffer counts, and object dictionary size, reducing RAM and attack surface.

---

### Open-Source Protocol Stacks

The table lists widely known projects by protocol. Maintenance activity, license, and feature completeness vary and must be checked in each repository.

| Protocol | Project | Role | Typical license family | Typical target | Notes |
| --- | --- | --- | --- | --- | --- |
| EtherCAT | **SOEM** (Simple Open EtherCAT Master) | Master | GPL-2.0 with a linking exception (check repository) | Linux, Windows, RTOS | Compact master library; user supplies the cyclic timing thread |
| EtherCAT | **IgH EtherCAT Master** | Master | GPL-2.0 (kernel module), LGPL for user library | Linux (kernel module) | Runs in kernel space; used with real-time Linux variants |
| EtherCAT | **EtherLab / etherlab-based and other Linux masters** | Master | Varies | Linux | Often paired with real-time extensions |
| EtherCAT | **EtherCAT Slave Stack Code (SSC)** | Slave | Provided by ETG/Beckhoff under specific terms | MCU + ESC | Source code generated by a configuration tool; access conditions set by the provider |
| EtherCAT | **ecat/`ethercrab`** (Rust) | Master | Permissive/dual license (check repository) | Embedded and Linux | Example of Rust-based newer implementations |
| PROFINET | **p-net** | Device (IO-Device) | Dual: GPL-3.0 or commercial (check repository) | Linux, RT-Labs-supported RTOS | Open-source device stack maintained by RT-Labs |
| PROFINET | **Profinet-related controller projects** | Controller | Varies | Linux | Fewer mature open-source controllers exist |
| EtherNet/IP | **OpENer** | Adapter (device) | BSD-style (check repository) | Linux, Windows, embedded | Open-source EtherNet/IP I/O adapter; ODVA conformance still required for product claims |
| Modbus | **libmodbus** | Master/slave (RTU, TCP) | LGPL-2.1 | Linux, Windows, macOS | Widely used C library |
| Modbus | **FreeMODBUS** | Slave (RTU, ASCII, TCP) | BSD-style | MCUs, bare-metal | Small footprint, MCU-oriented |
| Modbus | **pymodbus**, **jsmodbus**, **modbus-serial** | Client/server | Permissive | Python, Node.js | High-level languages for gateways and testing |
| CANopen | **CANopenNode** | Slave/master | Apache-2.0 | MCUs, Linux | Portable, widely used on microcontrollers |
| CANopen | **Lely CANopen (lely-core)** | Master/slave | Apache-2.0 | Linux, RTOS | C/C++ library with Python tooling |
| CANopen | **python-canopen** | Master/slave | MIT | Python | Useful for tooling and test |
| OPC UA | **open62541** | Server/client, PubSub | MPL-2.0 | Linux, Windows, RTOS | C implementation; MPL file-level copyleft |
| OPC UA | **Eclipse Milo** | Server/client | EPL-2.0 | Java | Java-based stack |
| OPC UA | **node-opcua**, **python-opcua / asyncua** | Server/client | MIT / LGPL | Node.js, Python | Gateway and tooling use |
| IO-Link | **Open master/device stacks** (various, vendor-supplied reference code) | Master/device | Varies | MCUs | Many reference stacks are vendor-provided rather than community-owned [Unverified] |
| POWERLINK | **openPOWERLINK** | MN/CN | BSD-style (check repository) | Linux, Windows, FPGA | Open-source POWERLINK stack from the EPSG ecosystem |
| TSN/PTP | **linuxptp**, **Linux TSN support (tc, taprio, etf)** | PTP and traffic shaping | GPL-2.0 | Linux | Hardware timestamping and 802.1Qbv scheduling via kernel qdiscs |
| Middleware | **lwIP** | TCP/IP | BSD-style | MCUs | Common companion for Ethernet-based industrial stacks |
| MQTT / Sparkplug | **Eclipse Paho, Mosquitto, Tahu** | IIoT messaging | EPL / EDL | Broad | Used for gateway-to-cloud connectivity |
| Fieldbus tooling | **Wireshark dissectors** | Analysis | GPL-2.0 | Desktop | Dissectors for EtherCAT, PROFINET, CIP, OPC UA, Modbus, CANopen |

[Unverified: the list is representative, not exhaustive. License identifiers, maintainers, and activity status should be confirmed from the project repositories before selection.]

#### Characteristics of Open-Source Stacks

**Strengths**

- Source visibility allows debugging at the protocol and timing level.
- No per-device royalties for the code itself, in most cases.
- Community knowledge and reference implementations accelerate prototyping and education.
- Flexibility to modify or port to unusual hardware.

**Limitations**

- Conformance testing and certification are the integrator's responsibility; passing a test tool is not automatic.
- Documentation, test coverage, and long-term support vary by project.
- Some protocol organizations restrict or condition the use of specification content, vendor IDs, or logos separately from the source license.
- Real-time performance depends on the integrator's porting layer and platform tuning.
- Security patching cadence is not guaranteed.

---

### Commercial Protocol Stacks

Commercial offerings range from source-code stack licenses to pre-certified modules and managed integration services.

| Vendor / product family | Typical coverage | Delivery form | Notes |
| --- | --- | --- | --- |
| **Beckhoff** (TwinCAT, ESC silicon, SSC) | EtherCAT master (TwinCAT), slave silicon and software | Software runtime, silicon, source code | Origin of EtherCAT; ESC chips and IP cores supplied directly |
| **Siemens** (PROFINET ASICs and tools) | PROFINET controller/device components | Silicon (for example ERTEC family), software packages | Ecosystem around PROFINET IRT hardware |
| **Hilscher** (netX, netIC, comX, netHOST) | Multiprotocol master/slave: PROFINET, EtherCAT, EtherNet/IP, POWERLINK, CANopen, Modbus, and others | Multiprotocol SoCs, modules, stack licenses | Integrated communication controllers with loadable firmware |
| **Renesas** (R-IN engine, RZ/N, EtherCAT-capable MCUs) | Industrial Ethernet on MCU/MPU with hardware accelerators | Silicon plus stack/SDK | Integrated switches and protocol accelerators |
| **Texas Instruments** (Sitara, PRU-ICSS, industrial SDK) | Multiple industrial Ethernet protocols on PRU subsystems | SDK with firmware and stack integration | Stack components distributed through the SDK; protocol licenses may apply |
| **NXP** (i.MX RT, LPC, S32 families with industrial communication support) | Industrial Ethernet via partner stacks | Silicon plus partner or in-house stacks | Often combined with third-party stack vendors |
| **STMicroelectronics, Microchip, Infineon** | MCU/ESC combinations, protocol software via partners | Silicon plus ecosystem | Typically rely on partner stacks for full certification |
| **Softing** | PROFINET, EtherNet/IP, OPC UA, CANopen, Modbus | Source-code stacks, protocol-analysis tools | Embedded and PC-based stacks |
| **port GmbH** | CANopen, PROFINET, EtherCAT, EtherNet/IP, POWERLINK, Modbus | Source-code stacks | Embedded stack specialist |
| **emotas** | CANopen, EtherCAT slave/master, CAN FD | Source-code stacks | CAN and EtherCAT focus |
| **acontis technologies** | EtherCAT master (EC-Master), real-time Linux and RTOS integrations | Source-code stack, RTOS ports | Master stack for many operating systems |
| **KUNBUS, Molex, HMS Networks (Anybus)** | Multiprotocol gateways and embedded modules | Pre-certified modules and gateways | Fast integration with host MCU over serial/parallel interface |
| **RT-Labs** | PROFINET (commercial p-net license), EtherNet/IP, ECAT-related | Commercial licensing and support for open-source-derived stacks | Dual-license model |
| **Real-time OS vendors** (Wind River, QNX, Green Hills, Microsoft/Eclipse for ThreadX) | RTOS plus bundled protocol components or partner stacks | Integrated bundles | Often pre-integrated with specific stacks |
| **KW-Software / Lenze, B&R, Bosch Rexroth** | Complete automation runtime including fieldbus masters | Integrated control platforms | Mostly bundled within the vendor's controller ecosystem |

[Unverified: vendor product lines, company ownership, and naming change frequently through acquisitions and rebranding; confirm current availability and terms directly with each vendor.]

#### Delivery Models

| Model | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| **Source-code license** | Customer receives the stack source and builds it for the target | Full control, flexible porting | Customer owns porting, test, and maintenance effort |
| **Binary/library license** | Precompiled library for specific targets | Faster integration, lower build risk | Limited customization, platform-bound |
| **Pre-certified module** | Hardware module with a certified stack and host interface | Fastest time-to-market, lowest certification burden | Higher unit cost, less timing control, vendor dependence |
| **Chip + stack bundle** | Silicon with an included or licensed stack | Optimized for the silicon | Silicon lock-in |
| **Managed service** | Vendor integrates and maintains the stack | Reduced internal expertise needed | Ongoing cost, vendor dependence |

#### Typical Commercial Cost Components

- One-time source or SDK license fee
- Per-unit royalty (sometimes waived above a license tier)
- Annual maintenance and support
- Tooling (configurators, test tools, analyzers)
- Conformance test and certification fees (paid to the organization or lab, separate from the stack vendor)
- Membership and vendor ID fees (for example for ETG, PI, ODVA, or CiA)

[Inference: for low volumes, module-based integration often has the lowest total cost; for high volumes, silicon plus a source license can become cheaper, though the crossover point depends strongly on the project.]

---

### Licensing Models and Implications

| License family | Examples | Key obligations | Industrial implications |
| --- | --- | --- | --- |
| **Permissive** (MIT, BSD, Apache-2.0) | CANopenNode, OpENer-style projects, lwIP, FreeMODBUS | Attribution, notice retention; Apache-2.0 adds a patent grant | Generally compatible with proprietary firmware |
| **Weak copyleft** (LGPL, MPL-2.0, EPL) | libmodbus, open62541, Eclipse Milo | Modifications to the library files must be shared; linking rules apply | Often acceptable if the library is dynamically linked or kept separable; evaluate static linking on MCUs carefully |
| **Strong copyleft** (GPL-2.0/3.0) | IgH kernel module, linuxptp, p-net (GPL option) | Derivative works must be released under the same license when distributed | Can force source disclosure of the combined work; may conflict with proprietary application code |
| **Dual license** | p-net (GPL or commercial) | Choose the open or commercial path | Commercial license removes copyleft obligations at a cost |
| **Proprietary / commercial** | Hilscher, port, Softing, acontis | Contractual terms, royalties, NDA | Predictable support and indemnification, but cost and lock-in |

**Practical licensing checklist**

1. Identify every license in the dependency tree, including transitive libraries and drivers.
2. Determine whether the stack links statically or dynamically with proprietary code.
3. Check patent clauses and any additional restrictions imposed by the protocol organization.
4. Confirm the right to redistribute binaries, including in firmware update images.
5. Review GPLv3 anti-tivoization implications for locked-down devices [Unverified: legal interpretation varies; consult counsel].
6. Record all licenses in a software bill of materials (SBOM), for example in SPDX or CycloneDX format.

---

### Conformance, Certification, and Organizational Requirements

| Protocol | Organization | Typical requirements for a product |
| --- | --- | --- |
| EtherCAT | EtherCAT Technology Group (ETG) | Vendor ID, ESI file, ETG Conformance Test Tool, optional certification at a test lab |
| PROFINET | PROFIBUS & PROFINET International (PI) | Vendor ID, GSDML file, certification test at a PI test lab |
| EtherNet/IP, CIP | ODVA | Vendor ID, EDS file, conformance testing, compliance mark licensing |
| CANopen, CAN FD | CAN in Automation (CiA) | Vendor ID, EDS/DCF, conformance test tool |
| OPC UA | OPC Foundation | Compliance Test Tool, profile claims, optional certification |
| POWERLINK | EPSG | Conformance test, vendor ID |
| Modbus | Modbus Organization | Conformance testing is available but less commonly mandated |
| IO-Link | IO-Link Community | IODD file, device certification |

**Key Points**

- A conformant stack does not automatically make a conformant *device*: the hardware, timing, and application behavior are part of the test.
- Using a pre-certified stack on the same silicon and software baseline can shorten the certification path, but changes to the stack, driver, or hardware may require re-testing.
- Plan certification time and cost, including re-test cycles, within the project schedule.

---

### Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Role | Does the device need a master/controller or a slave/device implementation? |
| Protocol and version | Which conformance classes and versions (for example PROFINET RT vs IRT, EtherCAT with DC, CIP Safety) are required? |
| Platform fit | Is there an existing port for the RTOS, MCU, or SoC in use? How large is the footprint (ROM, RAM)? |
| Real-time behavior | What are the measured cycle and jitter figures on comparable hardware? |
| Licensing | Is copyleft acceptable? Are royalties acceptable at expected volume? |
| Maintenance | Release cadence, issue response, long-term support commitments |
| Certification | Is there a certified reference design or prior certification evidence? |
| Safety and security | Availability of a safety layer (PROFIsafe, CIP Safety, FSoE) and secure update, TLS, or OPC UA security support |
| Tooling | Configuration tools, simulators, trace and analysis support |
| Multiprotocol roadmap | Can the same architecture later support more protocols? |
| Vendor risk | Company stability, source escrow availability, second source |

#### Decision Matrix Example

Weighted scoring is a common approach. Assign weights $w_i$ (summing to 1) to criteria and score $s_{ij}$ (0–10) for each candidate $j$:

$$S_j = \sum_i w_i \, s_{ij}$$

**Example**

Three candidate EtherCAT slave approaches, with weights: time-to-market 0.30, unit cost 0.25, timing control 0.25, certification risk 0.20.

| Candidate | Time-to-market | Unit cost | Timing control | Certification risk (higher = lower risk) |
| --- | --- | --- | --- | --- |
| A: Pre-certified module | 9 | 5 | 5 | 9 |
| B: ESC chip + source-code stack | 6 | 8 | 8 | 6 |
| C: FPGA IP + custom integration | 4 | 6 | 10 | 4 |

Scores:

- $S_A = 0.30 \times 9 + 0.25 \times 5 + 0.25 \times 5 + 0.20 \times 9 = 2.70 + 1.25 + 1.25 + 1.80 = 7.00$
- $S_B = 0.30 \times 6 + 0.25 \times 8 + 0.25 \times 8 + 0.20 \times 6 = 1.80 + 2.00 + 2.00 + 1.20 = 7.00$
- $S_C = 0.30 \times 4 + 0.25 \times 6 + 0.25 \times 10 + 0.20 \times 4 = 1.20 + 1.50 + 2.50 + 0.80 = 6.00$

**Output**

| Candidate | Weighted score |
| --- | --- |
| A: Pre-certified module | 7.00 |
| B: ESC chip + source-code stack | 7.00 |
| C: FPGA IP + custom integration | 6.00 |

A tie between A and B shows that the weights, not the raw scores, decide the outcome; a sensitivity analysis over the weights is advisable. The scores above are illustrative.

---

### Integration Patterns

```mermaid
flowchart TB
    subgraph APP["Application Domain"]
        A1[Control / I/O logic]
        A2[Parameter store]
    end
    subgraph STACK["Protocol Stack"]
        S1[API / Callbacks]
        S2[Protocol core + state machines]
        S3[Transport: raw Ethernet / UDP / TCP / CAN]
    end
    subgraph PORT["Porting Layer"]
        P1[OSAL: tasks, timers, mutexes]
        P2[HAL: NIC / ESC / CAN driver]
        P3[Storage + time services]
    end
    subgraph HW["Hardware"]
        H1[MCU / SoC / FPGA]
        H2[PHY / ESC / CAN controller]
    end
    A1 <--> S1
    A2 <--> S1
    S1 <--> S2
    S2 <--> S3
    S2 --> P1
    S3 --> P2
    S2 --> P3
    P1 --> H1
    P2 --> H2
    P3 --> H1
```

#### Pattern 1: Host Stack on RTOS or Bare-Metal MCU

The stack runs on the device MCU, which talks to an ESC or Ethernet MAC. The porting layer is small but critical. This pattern gives the greatest control and the lowest unit cost.

#### Pattern 2: Linux-Based Controller with User-Space Master

A user-space master library (for example an EtherCAT master or an OPC UA server) runs in a real-time thread on a Linux system with the `PREEMPT_RT` kernel configuration, with raw socket or dedicated NIC driver access. This pattern is common for soft-PLC and gateway products.

#### Pattern 3: Communication Co-Processor or Module

A pre-certified communication module or multiprotocol controller runs the stack, and the host MCU exchanges process data over SPI, dual-port RAM, or a parallel interface. The host software is thin, and the same host design can support several protocols by swapping the module.

#### Pattern 4: Gateway Architecture

A gateway runs multiple stacks simultaneously (for example a PROFINET device toward the PLC and Modbus TCP or OPC UA toward other systems) and maps data between them through a common internal data model.

**Gateway data model considerations**

- Define a protocol-neutral internal tag database with data types, units, quality flags, and timestamps.
- Keep the real-time protocol task decoupled from the translation logic through lock-free buffers or double-buffered process images.
- Handle differing byte orders, scaling, and update rates explicitly; document the mapping.

---

### Implementation Examples

#### Example 1: Modbus TCP Server with libmodbus

The example uses the public libmodbus C API. Error handling is abbreviated.

```c
#include <modbus.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    modbus_t *ctx = modbus_new_tcp("0.0.0.0", 1502);   /* non-privileged port */
    if (ctx == NULL) {
        fprintf(stderr, "Unable to allocate libmodbus context\n");
        return EXIT_FAILURE;
    }

    /* 16 coils, 16 discrete inputs, 32 holding registers, 16 input registers */
    modbus_mapping_t *map = modbus_mapping_new(16, 16, 32, 16);
    if (map == NULL) {
        fprintf(stderr, "Failed to allocate mapping: %s\n", modbus_strerror(errno));
        modbus_free(ctx);
        return EXIT_FAILURE;
    }

    int server_socket = modbus_tcp_listen(ctx, 1);
    modbus_tcp_accept(ctx, &server_socket);

    for (;;) {
        uint8_t query[MODBUS_TCP_MAX_ADU_LENGTH];
        int rc = modbus_receive(ctx, query);
        if (rc > 0) {
            map->tab_registers[0] = 1234;               /* example application value */
            modbus_reply(ctx, query, rc, map);
        } else if (rc == -1) {
            break;                                      /* connection closed or error */
        }
    }

    modbus_mapping_free(map);
    modbus_close(ctx);
    modbus_free(ctx);
    return EXIT_SUCCESS;
}
```

**Key Points**

- libmodbus is LGPL-2.1; dynamic linking typically satisfies the license's relink requirement, but a legal review is advisable for proprietary products.
- The loop above serves a single TCP client; production servers use `select()` or a thread per connection and add access control, since Modbus has no built-in authentication.

#### Example 2: EtherCAT Master Scan with SOEM

The example follows the commonly documented SOEM API. Function names and signatures can differ between SOEM releases, so confirm against the version in use [Unverified: API details vary between SOEM versions].

```c
#include <stdio.h>
#include <string.h>
#include "ethercat.h"

#define IOMAP_SIZE 4096
static char IOmap[IOMAP_SIZE];

int main(int argc, char *argv[])
{
    const char *ifname = (argc > 1) ? argv[1] : "eth0";

    if (!ec_init(ifname)) {
        fprintf(stderr, "No socket on %s (needs raw socket privileges)\n", ifname);
        return 1;
    }

    if (ec_config_init(FALSE) > 0) {
        printf("%d slaves found\n", ec_slavecount);
        ec_config_map(&IOmap);
        ec_configdc();                                   /* configure distributed clocks */

        ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

        ec_slave[0].state = EC_STATE_OPERATIONAL;
        ec_send_processdata();
        ec_receive_processdata(EC_TIMEOUTRET);
        ec_writestate(0);

        for (int i = 0; i < 1000; i++) {                 /* simplified cyclic loop */
            ec_send_processdata();
            int wkc = ec_receive_processdata(EC_TIMEOUTRET);
            if (wkc < ec_group[0].expectedWKC) {
                /* working counter mismatch: slave missing or not responding */
            }
            osal_usleep(1000);                           /* 1 ms; use a real-time timer in production */
        }

        ec_slave[0].state = EC_STATE_INIT;
        ec_writestate(0);
    } else {
        printf("No slaves found\n");
    }

    ec_close();
    return 0;
}
```

**Key Points**

- The **working counter (WKC)** is incremented by each slave that processes a datagram; comparing it to the expected value is the primary run-time health check.
- `osal_usleep` is not a deterministic timer. Production masters use an absolute-time periodic loop on a real-time thread, as described for `SCHED_FIFO` and `clock_nanosleep` in real-time Linux practice.
- Raw socket access requires elevated privileges or specific capabilities (`CAP_NET_RAW`).

#### Example 3: CANopen Slave Initialization Pattern (CANopenNode-style)

The structure below shows the typical lifecycle of the CANopenNode-style API: reset communication, then a periodic processing loop. Function names and parameters differ between versions, so treat this as a pattern and consult the project's documentation for the exact signatures [Unverified: API varies by version].

```c
/* Pseudocode-level C following the CANopenNode pattern */
#include "CANopen.h"

static CO_t *CO;

void app_main(void)
{
    CO_NMT_reset_cmd_t reset = CO_RESET_NOT;

    while (reset != CO_RESET_APP) {
        /* 1) Communication reset: allocate objects, configure CAN, initialize OD */
        CO = CO_new(NULL, NULL);
        /* CO_CANinit(CO, canModule, bitrate); */
        /* CO_CANopenInit(CO, ..., nodeId, ...); */
        /* CO_CANsetNormalMode(CO->CANmodule); */

        reset = CO_RESET_NOT;

        /* 2) Main processing loop */
        while (reset == CO_RESET_NOT) {
            uint32_t us_since_last = /* elapsed time from a hardware timer */ 1000;
            reset = CO_process(CO, false, us_since_last, NULL);
            /* 3) Real-time work (PDO exchange) runs from a periodic timer interrupt:
                  CO_process_RPDO(...); application I/O; CO_process_TPDO(...); */
        }
        /* CO_delete(CO) on communication reset */
    }
}
```

**Key Points**

- Splitting work between a *non-time-critical* main loop (SDO, NMT, heartbeat, emergency) and a *timer-driven* PDO path preserves determinism.
- The object dictionary typically comes from a generated source file based on the device's EDS.

#### Example 4: OPC UA Server with open62541

The following sketch shows a minimal server exposing one variable, using the documented open62541 server API (v1.x). Parameter details vary between releases.

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <signal.h>

static volatile UA_Boolean running = true;
static void stop_handler(int sig) { (void)sig; running = false; }

int main(void)
{
    signal(SIGINT, stop_handler);

    UA_Server *server = UA_Server_new();
    UA_ServerConfig_setDefault(UA_Server_getConfig(server));

    UA_Int32 value = 42;
    UA_VariableAttributes attr = UA_VariableAttributes_default;
    UA_Variant_setScalar(&attr.value, &value, &UA_TYPES[UA_TYPES_INT32]);
    attr.description = UA_LOCALIZEDTEXT("en-US", "Process value");
    attr.displayName = UA_LOCALIZEDTEXT("en-US", "ProcessValue");
    attr.accessLevel = UA_ACCESSLEVELMASK_READ | UA_ACCESSLEVELMASK_WRITE;

    UA_NodeId nodeId = UA_NODEID_STRING(1, "process.value");
    UA_QualifiedName name = UA_QUALIFIEDNAME(1, "ProcessValue");
    UA_NodeId parent = UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER);
    UA_NodeId refType = UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES);

    UA_Server_addVariableNode(server, nodeId, parent, refType, name,
                              UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE),
                              attr, NULL, NULL);

    UA_StatusCode rc = UA_Server_run(server, &running);
    UA_Server_delete(server);
    return (rc == UA_STATUSCODE_GOOD) ? 0 : 1;
}
```

**Key Points**

- The default configuration uses an unsecured endpoint, which is acceptable for development but not for production. Production deployments configure certificates, security policies (for example Basic256Sha256 or newer), user authentication, and role-based access.
- OPC UA information models (companion specifications such as PackML or Machinery) are loaded from NodeSet files rather than hand-coded.

---

### Memory and Footprint Considerations

Footprint depends heavily on feature selection, compiler, and architecture. The ranges below are rough orders of magnitude for planning only.

| Stack type | Typical ROM | Typical RAM | Notes |
| --- | --- | --- | --- |
| Modbus RTU slave (small) | Low single-digit KB to tens of KB | Hundreds of bytes to a few KB | Very small |
| CANopen slave | Tens of KB | Several KB, dependent on object dictionary size | Scales with PDO and SDO configuration |
| EtherCAT slave (host stack with ESC) | Tens to low hundreds of KB | Tens of KB | Protocol heavy lifting is in hardware |
| PROFINET device (host stack) | Hundreds of KB | Tens to hundreds of KB | Includes alarms, I&M, and acyclic services; larger when TCP/IP, LLDP, SNMP, and web services are included |
| EtherNet/IP adapter | Hundreds of KB | Tens to hundreds of KB | Includes TCP/IP and CIP object library |
| OPC UA server | Hundreds of KB to MB | Hundreds of KB and up | Depends strongly on information model and security features |

[Unverified: values are indicative only and should be replaced by measured figures for the chosen toolchain and configuration.]

---

### Testing and Quality Assurance

| Activity | Method |
| --- | --- |
| Unit testing of the porting layer | Mock the OSAL and HAL; verify timeouts, error paths, and buffer limits |
| Protocol conformance | Official conformance tools (ETG, PI, ODVA, CiA, OPC Foundation) |
| Interoperability | Test against masters/controllers and devices from several vendors |
| Timing and jitter | Oscilloscope or logic analyzer on GPIO markers; trace tools; `cyclictest` for Linux hosts |
| Robustness and fuzzing | Malformed frame injection, protocol fuzzers, traffic storms, connection churn |
| Static analysis | MISRA C or CERT C rule checking, compiler warnings as errors, sanitizers on host builds |
| Long-duration soak | Days-long operation with fault injection (cable pulls, power cycling, bus-off events) |
| Regression automation | Hardware-in-the-loop rigs with scripted masters, run on every release candidate |

---

### Security, Safety, and Lifecycle

#### Security

- Track upstream security advisories (CVE feeds) for every stack and dependency, including TCP/IP and TLS libraries.
- Prefer stacks that support the secure variants of their protocols: OPC UA security policies, CIP Security, PROFINET Security Classes, and TLS for web and MQTT interfaces.
- Disable unused services (web server, FTP, SNMP write access) at build time.
- Align the development process with IEC 62443-4-1 (secure product development lifecycle) and device capabilities with IEC 62443-4-2 [Unverified: the applicable security level depends on the target environment].
- Provide a signed firmware update path and a rollback mechanism.

#### Functional Safety

Safety protocols (PROFIsafe, CIP Safety, FSoE) use a **black channel** concept, so the underlying standard stack need not be safety-certified, but the safety layer itself must be developed and certified to the target SIL or PL (IEC 61508, ISO 13849). Commercial safety stacks are generally delivered with a safety manual, certificates, and defined integration constraints. Open-source safety-layer implementations that carry certification are uncommon [Inference: based on typical industry practice, not an exhaustive survey].

#### Lifecycle and Maintenance

- Pin stack versions and record them in the SBOM.
- Agree on long-term support commitments for the product lifetime, which in industrial equipment can reach 10–20 years.
- For open-source stacks, plan an internal maintenance capability or a support contract, and consider upstreaming fixes to reduce divergence.
- For commercial stacks, negotiate source-code escrow, end-of-life notice periods, and update terms.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Assuming an open-source stack is certified | Product fails conformance or lacks the mandatory marks | Budget for conformance work; verify vendor ID and test requirements |
| Overlooking copyleft implications | Forced source disclosure or release blockers | Review licenses early and maintain an SBOM |
| Porting layer with unbounded blocking calls | Jitter and missed cycles | Use bounded timeouts, priority inheritance, and static buffers |
| Running protocol stack and application at the same priority | Priority conflicts and starvation | Assign priorities per task criticality; test under load |
| Relying on non-deterministic sleep for cycle timing | Drift and jitter in masters | Use absolute-time periodic loops and hardware timers |
| Static linking against LGPL code without a compliance plan | License violation risk | Use dynamic linking or provide relinkable objects |
| Version drift between ESI/GSDML/EDS files and firmware | Configuration mismatches in the field | Generate device description files from the same source as the firmware |
| Ignoring stack security defaults | Open endpoints, default credentials | Harden configuration before release |
| Selecting a stack based on a feature list alone | Poor fit with RTOS, hardware, or support expectations | Prototype on the target and measure |
| Single-source vendor dependence | Supply or support disruption | Evaluate escrow, alternatives, and abstraction layers |

---

### Conclusion

Open-source and commercial protocol stacks both have a place in industrial communication products. Open-source stacks provide transparency, flexibility, and low entry cost, and they excel in prototyping, test tooling, gateways, and Linux-based controllers. Commercial stacks and pre-certified modules reduce certification risk and integration effort, and they come with support, safety options, and contractual assurances. The right choice depends on the protocol role, platform, licensing constraints, volume, certification obligations, and the lifetime of the product. Whichever path is chosen, the porting layer, real-time configuration, security hardening, and conformance testing determine whether the final device behaves correctly in the field.

**Next Steps**

- Build a shortlist of stacks for the target protocol and role, and prototype each on the target hardware with a minimal I/O application.
- Complete a license audit and produce an SBOM before committing to an architecture.
- Measure cycle time, jitter, and footprint on the actual platform.
- Plan conformance testing, vendor ID acquisition, and device description files (ESI, GSDML, EDS, IODD) as part of the schedule.
- Define the long-term maintenance strategy: update cadence, security advisory handling, and escrow or support agreements.

**Related Topics**

- Real-time operating systems and OS abstraction layers for industrial stacks
- EtherCAT master and slave stack architecture
- PROFINET device and controller stack design
- EtherNet/IP and CIP object model implementation
- CANopen object dictionary and PDO/SDO configuration
- OPC UA information modeling, PubSub, and security
- Industrial Ethernet ASICs, FPGAs, and network controllers
- Linux real-time configuration (`PREEMPT_RT`, CPU isolation, NIC tuning)
- Software bill of materials and open-source license compliance
- IEC 62443 secure development lifecycle for embedded stacks
- Functional safety layers over fieldbus (PROFIsafe, CIP Safety, FSoE)
- Conformance test tools and certification workflows
- Protocol gateways and unified data models for IIoT