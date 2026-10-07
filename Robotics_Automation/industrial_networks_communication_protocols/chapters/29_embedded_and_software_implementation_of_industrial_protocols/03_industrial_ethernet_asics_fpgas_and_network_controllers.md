## Industrial Ethernet ASICs, FPGAs, and Network Controllers


### Overview

Industrial Ethernet protocols such as PROFINET IRT, EtherCAT, POWERLINK, SERCOS III, CC-Link IE, and EtherNet/IP with DLR place timing, forwarding, and synchronization demands that a general-purpose MAC and a software TCP/IP stack often cannot meet. Dedicated silicon (ASICs and ASSPs), programmable logic (FPGAs and SoC-FPGAs), and integrated MCU/SoC peripherals (such as PRU-style real-time subsystems) move the time-critical frame handling out of software and into hardware.

This reference covers:

- Why hardware assistance is used
- Device categories and their architectures
- Protocol-specific hardware (EtherCAT ESCs, PROFINET ASICs, multiprotocol devices)
- Host interfaces and process data RAM
- Hardware timestamping and distributed clocks
- FPGA implementation approaches and IP cores
- Selection criteria and an example design flow
- Verification, conformance, and pitfalls

**Key Points**

- Hardware offload shrinks the *worst-case* latency and jitter, which software scheduling alone struggles to bound at microsecond-scale cycles.
- Protocols differ in how much hardware they demand. EtherCAT slaves effectively require an EtherCAT Slave Controller (ESC); Modbus TCP and basic EtherNet/IP run on standard MACs.
- The host CPU typically sees a **process data interface** (dual-port RAM, SPI, parallel bus, or on-chip bus) rather than raw Ethernet frames.
- Part availability, product lines, and feature sets change; confirm against current vendor datasheets before design-in [Unverified: specific part numbers and features may have been revised since this was written].

---

### Why Hardware Assistance Is Needed

| Requirement | Software-only limitation | Hardware solution |
| --- | --- | --- |
| Processing-on-the-fly (EtherCAT) | A frame must be read and modified while passing through, with nanosecond-scale forwarding delay | ESC processes the frame in the MAC/FMMU datapath |
| Time-slotted transmission (PROFINET IRT, TSN Qbv) | Software wake-up jitter exceeds the slot tolerance | Hardware scheduler or gate control list releases frames at precise times |
| Sub-microsecond clock sync | Software timestamps include interrupt and stack jitter | Timestamping unit at the MII/PHY boundary |
| Embedded cut-through switching | A CPU cannot forward line-rate traffic deterministically | Integrated multi-port switch fabric |
| CPU relief | Protocol handling consumes cycles needed for control | Offload parsing, CRC, addressing, and watchdogs |
| Redundancy (DLR, MRP, PRP/HSR, FRER) | Failover time depends on software reaction | Hardware-assisted ring detection or duplicate handling |

---

### Device Categories

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Industrial Ethernet Hardware Implementation Options (svg_diagram)</text>
<rect x="30" y="50" width="220" height="300" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="140" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Dedicated ASIC / ESC</text>
<text x="140" y="104" text-anchor="middle" fill="#1a1a1a">Fixed-function protocol</text>
<text x="140" y="124" text-anchor="middle" fill="#1a1a1a">Lowest unit cost at volume</text>
<text x="140" y="144" text-anchor="middle" fill="#1a1a1a">Very low latency</text>
<text x="140" y="164" text-anchor="middle" fill="#1a1a1a">Certified, low design risk</text>
<text x="140" y="184" text-anchor="middle" fill="#1a1a1a">Limited flexibility</text>
<text x="140" y="224" text-anchor="middle" fill="#1a1a1a">Examples: EtherCAT ESC,</text>
<text x="140" y="244" text-anchor="middle" fill="#1a1a1a">PROFINET slave ASIC</text>
<rect x="280" y="50" width="220" height="300" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="390" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">FPGA / SoC-FPGA</text>
<text x="390" y="104" text-anchor="middle" fill="#1a1a1a">Soft or licensed IP cores</text>
<text x="390" y="124" text-anchor="middle" fill="#1a1a1a">Multiprotocol by reconfiguration</text>
<text x="390" y="144" text-anchor="middle" fill="#1a1a1a">Custom logic alongside protocol</text>
<text x="390" y="164" text-anchor="middle" fill="#1a1a1a">IP license + development effort</text>
<text x="390" y="184" text-anchor="middle" fill="#1a1a1a">Highest design flexibility</text>
<text x="390" y="224" text-anchor="middle" fill="#1a1a1a">Examples: ESC IP core,</text>
<text x="390" y="244" text-anchor="middle" fill="#1a1a1a">TSN endpoint IP</text>
<rect x="530" y="50" width="220" height="300" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="640" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Integrated MCU / SoC</text>
<text x="640" y="104" text-anchor="middle" fill="#1a1a1a">On-chip MAC, switch, or PRU</text>
<text x="640" y="124" text-anchor="middle" fill="#1a1a1a">Firmware-defined protocol</text>
<text x="640" y="144" text-anchor="middle" fill="#1a1a1a">Single-chip BOM</text>
<text x="640" y="164" text-anchor="middle" fill="#1a1a1a">Stack license required</text>
<text x="640" y="184" text-anchor="middle" fill="#1a1a1a">Moderate flexibility</text>
<text x="640" y="224" text-anchor="middle" fill="#1a1a1a">Examples: MCUs with ESC or</text>
<text x="640" y="244" text-anchor="middle" fill="#1a1a1a">industrial communication subsystem</text>
<text x="390" y="388" text-anchor="middle" fill="#1a1a1a">Trade-off axes: flexibility, unit cost, development effort, latency, certification effort</text>
<text x="390" y="410" text-anchor="middle" fill="#1a1a1a">The choice follows from protocol, volume, and required hardware determinism.</text>
</svg>

#### Comparison

| Aspect | ASIC / ASSP | FPGA / SoC-FPGA | MCU/SoC with integrated industrial peripheral |
| --- | --- | --- | --- |
| Protocol flexibility | Fixed or limited set | High (reprogrammable) | Medium (firmware loads) |
| Unit cost at volume | Low | Medium to high | Low to medium |
| Non-recurring effort | Low (integration only) | Medium to high (IP integration, timing closure) | Medium (stack integration) |
| Latency / jitter | Excellent | Excellent (design-dependent) | Good to excellent |
| Custom logic integration | None | Excellent | Limited |
| Conformance path | Pre-tested silicon eases it | Must be demonstrated for the combined design | Depends on stack and silicon |
| Long-term availability | Vendor roadmap dependent | Long-lived families, but IP licenses matter | Vendor roadmap dependent |

---

### Protocol-Specific Hardware

#### EtherCAT Slave Controllers (ESC)

An **EtherCAT Slave Controller** is the hardware block that processes EtherCAT frames on the fly. A frame passes through each slave; the ESC extracts output data addressed to it and inserts input data into the same frame while it travels, so forwarding delay per node is typically in the hundreds of nanoseconds range [Unverified: depends on PHY type and port configuration].

Core ESC functional blocks:

| Block | Function |
| --- | --- |
| Ports (2 to 4, MII/RMII/RGMII or integrated PHY) | Line interface; ring topology via automatic loop closure |
| EtherCAT Processing Unit (EPU) | Frame parsing, address matching (auto-increment, configured station, logical), datagram execution |
| **FMMU** (Fieldbus Memory Management Unit) | Maps logical addresses in the frame to physical addresses in the ESC memory (bit-level granularity) |
| **SyncManager** | Controls access to process data RAM; mailbox mode (handshake, for acyclic data) or buffered mode (3-buffer, for cyclic data) |
| Process Data RAM | Dual-port memory shared between the network side and the local application |
| Distributed Clocks (DC) unit | 64-bit (or 32-bit) system time, propagation delay measurement, SYNC/LATCH signals |
| Register space and EEPROM (SII) | Configuration, device identity, PDO mapping information |
| Watchdogs | Process data watchdog and PDI watchdog |
| PDI (Process Data Interface) | Host interface to the local microcontroller |

**Process Data Interface options:**

| PDI type | Typical use | Notes |
| --- | --- | --- |
| SPI | Small MCUs, low pin count | Simplest wiring; throughput limited by SPI clock; slave typically initiates via IRQ |
| 8/16-bit asynchronous or synchronous parallel (microcontroller interface) | Mid-range MCUs | Lower latency, higher pin count |
| Digital I/O | Simple I/O terminals without MCU | ESC maps process data directly to pins |
| On-chip bus (Avalon, AXI, OPB depending on FPGA IP) | FPGA/SoC integration | Memory-mapped access from a soft or hard CPU |

**Example: LAN/ESC data path**

```mermaid
flowchart LR
    M[EtherCAT Master] -->|Frame| P0[ESC Port 0]
    P0 --> EPU[EtherCAT Processing Unit]
    EPU --> FMMU[FMMU: logical to physical]
    FMMU --> SM[SyncManagers]
    SM <--> RAM[Process Data RAM]
    RAM <--> PDI[PDI: SPI / Parallel / On-chip bus]
    PDI <--> HOST[Host MCU or Soft CPU]
    EPU --> P1[ESC Port 1]
    P1 -->|Frame to next slave| NEXT[Next Slave]
    DC[Distributed Clocks Unit] -.timestamps.-> P0
    DC -.timestamps.-> P1
    DC -->|SYNC0 / SYNC1 / LATCH| HOST
```

**Distributed Clocks synchronization.** Each ESC with DC support captures hardware timestamps when a frame passes through its ports. The master reads the timestamps, computes per-link propagation delays, and writes offsets so that all slaves share a reference time. The offset compensation is conceptually:

$$t_{local\_corrected} = t_{local} + \Delta_{offset} - \Delta_{propagation}$$

Each slave can then generate **SYNC0/SYNC1 pulses** at configurable cycle times aligned to system time, or latch events with **LATCH0/LATCH1** inputs. Synchronization accuracy in well-designed systems is commonly cited in the sub-microsecond range [Unverified: actual figures depend on PHYs, cable lengths, and oscillator quality].

**Key Points**

- EtherCAT slave implementations must use an ESC (ASIC, FPGA IP, or MCU with an integrated ESC); a standard MAC cannot do on-the-fly processing at the required latency.
- EtherCAT *masters*, in contrast, usually use a standard Ethernet MAC and send raw frames from software, relying on software timing discipline on the host.
- Device identity is stored in the SII EEPROM; incorrect content is a frequent commissioning problem.
- The EtherCAT Technology Group (ETG) publishes the device description (ESI) format and the conformance test tool.

#### PROFINET Hardware

PROFINET spans three performance tiers, and the hardware requirement grows with the tier.

| Class | Typical mechanism | Hardware needed |
| --- | --- | --- |
| PROFINET CC-A / RT (Real-Time) | Prioritized Ethernet frames (EtherType `0x8892`), VLAN priority | Standard MAC plus fast software path may suffice at ~1 ms+ cycles |
| PROFINET IRT (Isochronous RT) | Time-slotted transmission in reserved phases, send clock in 31.25 µs multiples | ASIC or FPGA with an IRT-capable switch core and time-aware scheduler |
| PROFINET over TSN | 802.1AS, 802.1Qbv, 802.1Qbu for deterministic scheduling | TSN-capable MAC/switch silicon |

PROFINET device ASICs and IP typically integrate a **2-port (or 3-port) cut-through switch**, hardware time-stamping for 1588/802.1AS, an IRT scheduler, buffer memory, and a host interface. Vendors supply a reference protocol stack that runs on the host, with the cyclic data exchange handled in hardware.

#### EtherNet/IP, Modbus TCP, and Standard-Ethernet Protocols

These protocols run on standard Ethernet MACs and TCP/UDP. Hardware assistance helps in specific areas:

- **DLR (Device Level Ring):** a beacon-based ring protocol; two-port embedded switches with DLR support provide fast fault detection and reconfiguration, with recovery in the low-millisecond range under typical conditions [Unverified].
- **CIP Sync / 1588:** hardware timestamping in the MAC or PHY.
- **Multicast filtering and IGMP snooping** in the embedded switch to limit traffic on a device port.

#### Other Protocol Hardware

| Protocol | Hardware approach |
| --- | --- |
| POWERLINK | Software master/slave on a standard MAC is possible; FPGA IP cores provide tighter cycle and timing |
| SERCOS III | Dedicated FPGA/ASIC IP for the ring and cyclic/non-cyclic channel timing |
| CC-Link IE (Field, TSN) | Vendor ASICs or FPGA IP for slaves; TSN variant relies on TSN-capable silicon |
| CANopen / CAN FD | Standalone CAN controllers or integrated MCU peripherals (hardware message filtering, timestamping) |
| IO-Link | Dedicated master and device transceiver/controller chips |
| Multiprotocol modules | Single ASIC supporting several fieldbus and Ethernet protocols via downloadable firmware |

---

### Multiprotocol and Programmable Industrial Communication Subsystems

Several vendors offer silicon that can run different industrial protocols from the same device.

| Approach | Architecture | Notes |
| --- | --- | --- |
| Dedicated multiprotocol ASIC with embedded CPU | Integrated Ethernet switch and communication processor; protocol firmware loaded at boot | Typically paired with a host interface; protocol stacks licensed per protocol |
| MCU/MPU with real-time communication subsystem (for example PRU-style programmable units) | Small real-time cores with deterministic instruction timing, plus shared memory and MII access | Firmware defines the MAC behavior; supports EtherCAT, PROFINET, EtherNet/IP and others depending on the vendor package |
| MCU with integrated ESC | EtherCAT slave controller as an on-chip peripheral | Single-chip EtherCAT slave; PDI is an internal bus |
| Network-controller modules (communication modules/daughterboards) | Pre-certified module with host interface (SPI, dual-port RAM, UART) | Fastest path to market; per-unit module cost is higher |

**Selecting between host-based and module-based integration:**

| Option | Time-to-market | Unit cost | Control over timing | Certification burden |
| --- | --- | --- | --- | --- |
| Pre-certified module | Fastest | Higher | Limited | Lowest |
| Chip with vendor stack | Medium | Medium | Good | Medium |
| FPGA with licensed IP | Slower | Medium to high | Highest | Higher (full device conformance) |

[Inference: the ranking above reflects typical industry experience; individual projects can differ, particularly when volume or custom hardware dominates the decision.]

---

### Hardware Timestamping and Time Synchronization

Accurate timestamps are captured where the frame crosses a well-defined physical boundary.

| Capture point | Accuracy | Remarks |
| --- | --- | --- |
| Software (in ISR or stack) | Microseconds to tens of microseconds, with jitter | Affected by interrupt latency |
| MAC (at the MII/RMII/RGMII interface) | Tens of nanoseconds | Common in MCUs and FPGA IP; PHY latency must be compensated |
| PHY (at the line interface) | Single-digit nanoseconds in capable parts | Removes MAC-to-PHY uncertainty |

A hardware **PTP Hardware Clock (PHC)** is a free-running counter with adjustable rate and offset, driven by a local oscillator. A synchronization service servos the PHC to the grandmaster. Oscillator stability matters; a TCXO or OCXO improves holdover and reduces servo noise.

The offset estimate in a two-way exchange follows the standard PTP calculation, with $t_1$ (master send), $t_2$ (slave receive), $t_3$ (slave delay-request send), and $t_4$ (master receive):

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$



$$\text{meanPathDelay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

This calculation assumes a symmetric path; asymmetry between transmit and receive paths introduces a constant error equal to half the asymmetry.

---

### Time-Sensitive Networking Silicon

TSN-capable MACs and switches implement IEEE 802.1 features in hardware.

| Feature | Hardware element | Effect |
| --- | --- | --- |
| 802.1AS | Hardware timestamping and PHC | Network-wide time base |
| 802.1Qbv | Gate control list driving per-queue gates | Time-aware shaper creating exclusive windows for scheduled traffic |
| 802.1Qbu / 802.3br | Express and preemptable MAC (eMAC/pMAC) | Interrupts a long frame so a high-priority frame can be sent immediately |
| 802.1Qci | Per-stream filters, gates, and meters | Protects against faulty or malicious talkers |
| 802.1CB | Sequence generation, replication, elimination | Seamless redundancy |
| 802.1Qav | Credit-based shaper | Bandwidth shaping for streams |

The gate schedule repeats with a **cycle time** $T_{cycle}$, and a gate control list entry defines which queues are open for each interval. For a scheduled stream, the minimum window length must cover frame serialization and any guard band:

$$t_{window} \ge \frac{L_{frame} + L_{overhead}}{R_{link}} + t_{guard}$$

where $L_{frame}$ is the frame length in bits, $L_{overhead}$ covers preamble, SFD, and inter-frame gap, $R_{link}$ is the link rate, and $t_{guard}$ is the guard band (for example the transmission time of a maximum-size interfering frame, unless preemption is used).

**Example**

A 100-byte payload frame (frame length 118 bytes including Ethernet header, VLAN tag, and FCS, plus 20 bytes of preamble/SFD/IFG overhead) at 1 Gbit/s:

- On-wire bits: $(118 + 20) \times 8 = 1104$ bits
- Serialization time: $1104 / 10^9 = 1.104\ \mu s$
- If a maximum-size interfering frame (1542 bytes on wire, about 12.3 µs at 1 Gbit/s) could already be in transmission when the window opens, the guard band must cover about 12.3 µs unless frame preemption removes that need.

**Output**

| Quantity | Value |
| --- | --- |
| Serialization time (scheduled frame) | ≈ 1.10 µs |
| Guard band without preemption | ≈ 12.3 µs |
| Minimum window without preemption | ≈ 13.4 µs |

---

### FPGA Implementation

#### Architecture Patterns

| Pattern | Description | Typical use |
| --- | --- | --- |
| **Soft-CPU plus protocol IP** | A soft processor (for example RISC-V or vendor soft core) runs application and stack; protocol IP handles frames | Small to mid FPGAs, single-chip devices |
| **Hard processor system (SoC-FPGA)** | An Arm hard processor system with FPGA fabric on one die | Linux or RTOS host with fabric-based real-time offload |
| **Pure logic, no CPU** | All protocol and application logic in fabric | Very low latency I/O terminals and sensor nodes |
| **Companion FPGA** | FPGA next to an MCU/MPU, connected via parallel bus, SPI, or PCIe | Adding a protocol to an existing processor design |

```mermaid
flowchart TB
    subgraph FPGA["FPGA / SoC-FPGA"]
        MAC0[Ethernet MAC + Port 0] --> ESC[Protocol IP: ESC / IRT / TSN core]
        MAC1[Ethernet MAC + Port 1] --> ESC
        ESC <--> BUS[On-chip bus: AXI / Avalon]
        BUS <--> CPU[Soft or Hard CPU]
        BUS <--> APP[Application logic: PWM, encoders, ADC]
        PLL[Clock/PLL + PHC] --> ESC
    end
    PHY0[PHY 0] <-->|RMII / RGMII| MAC0
    PHY1[PHY 1] <-->|RMII / RGMII| MAC1
    CPU <--> MEM[(External RAM / Flash)]
    PHY0 --- RJ0[RJ45]
    PHY1 --- RJ1[RJ45]
```

#### Design Considerations

1. **PHY interface.** MII (25 MHz at 100 Mbit/s), RMII (50 MHz, 2-bit), RGMII (125 MHz DDR for gigabit). Constrain input delay and skew correctly; RGMII often needs internal or external clock delay (~2 ns) to meet setup/hold.
2. **Clocking.** Use a low-jitter oscillator; derive the 25 MHz PHY clock and the 100 MHz or higher ESC/MAC clock from the same source where the IP requires synchronous operation. A PLL's lock status should hold the design in reset until stable.
3. **Resource budget.** ESC and TSN IP cores consume logic elements, block RAM (process data RAM, FIFOs), and DSP or multiplier resources in modest quantities; check the IP documentation for current figures [Unverified: resource counts vary by feature selection and device family].
4. **Timing closure.** Cut-through paths and 125 MHz or 250 MHz clock domains require careful constraint of clock domain crossings (CDC). Use synchronizers or asynchronous FIFOs and verify with CDC tools.
5. **Licensing.** Commercial ESC, PROFINET, and TSN IP typically require runtime or per-device licenses; EtherCAT requires a vendor ID from the ETG for production devices [Unverified: licensing terms vary by provider and change over time].
6. **Reconfiguration and update.** Plan for a fallback image, secure boot of the bitstream, and authenticated field updates in line with IEC 62443 practice.
7. **Safety.** If the FPGA hosts a safety function (for example FSoE or PROFIsafe), the safety logic requires its own development process to the target SIL, and independence between safety and non-safety logic must be demonstrated.

#### Example: ESC Reset and Init Sequence (conceptual HDL integration)

The fragment below shows a typical wrapper pattern: hold the protocol core in reset until the PLL locks and the PHYs are released from reset. Signal names are illustrative.

```verilog
module esc_reset_ctrl (
    input  wire clk_25m,        // PHY reference clock
    input  wire pll_locked,     // From PLL
    output reg  phy_rst_n,      // To PHYs (active low)
    output reg  esc_rst_n       // To ESC core (active low)
);
    // PHY datasheets require a minimum reset assertion and a post-reset
    // wait before management access; values here are placeholders.
    localparam integer PHY_RST_CYCLES  = 25_000;   // ~1 ms at 25 MHz
    localparam integer PHY_WAIT_CYCLES = 250_000;  // ~10 ms

    reg [18:0] cnt;
    reg [1:0]  state;

    always @(posedge clk_25m or negedge pll_locked) begin
        if (!pll_locked) begin
            state     <= 2'd0;
            cnt       <= 19'd0;
            phy_rst_n <= 1'b0;
            esc_rst_n <= 1'b0;
        end else begin
            case (state)
                2'd0: begin                       // Hold PHY in reset
                    phy_rst_n <= 1'b0;
                    if (cnt == PHY_RST_CYCLES) begin
                        cnt   <= 19'd0;
                        state <= 2'd1;
                    end else cnt <= cnt + 1'b1;
                end
                2'd1: begin                       // Release PHY, wait for it to settle
                    phy_rst_n <= 1'b1;
                    if (cnt == PHY_WAIT_CYCLES) begin
                        cnt   <= 19'd0;
                        state <= 2'd2;
                    end else cnt <= cnt + 1'b1;
                end
                2'd2: begin                       // Release the protocol core
                    esc_rst_n <= 1'b1;
                end
                default: state <= 2'd0;
            endcase
        end
    end
endmodule
```

**Key Points**

- Real PHY reset timing, strap pin sampling (PHY address, mode, interface selection), and EEPROM load timing must follow the specific PHY and ESC datasheets.
- The ESC may require the PHY link status and PHY address offset to be configured to match board wiring.

---

### Host Interface Software Considerations

When a host MCU talks to an ESC, PROFINET ASIC, or module, the host software becomes a thin driver around a memory-mapped or register-based interface.

#### Access Pattern for Process Data (conceptual)

```c
#include <stdint.h>

/* Placeholders for the board-specific bus layer (SPI, parallel, memory-mapped) */
extern void     esc_read (uint16_t addr, void *dst, uint16_t len);
extern void     esc_write(uint16_t addr, const void *src, uint16_t len);

#define ESC_AL_CONTROL    0x0120U   /* Application Layer control register (written by master) */
#define ESC_AL_STATUS     0x0130U   /* Application Layer status register (written by slave) */
#define ESC_AL_EVENT      0x0220U   /* AL event request register (interrupt sources) */

#define SM_OUT_START      0x1000U   /* Example start of the outputs buffer: set per ESI/SII */
#define SM_IN_START       0x1100U   /* Example start of the inputs buffer */

typedef struct { uint16_t cmd; int32_t target_pos; } rx_pdo_t;   /* master -> slave */
typedef struct { uint16_t status; int32_t actual_pos; } tx_pdo_t; /* slave -> master */

void ecat_app_cycle(void)
{
    uint16_t event;
    rx_pdo_t rx;
    tx_pdo_t tx;

    esc_read(ESC_AL_EVENT, &event, sizeof(event));

    /* A new-output event indicates the master wrote the SyncManager 2 buffer */
    esc_read(SM_OUT_START, &rx, sizeof(rx));       /* reading the last byte releases the buffer */

    /* ... run control with rx.cmd and rx.target_pos ... */

    tx.status     = 0x0237;                         /* example status word */
    tx.actual_pos = 0;                              /* measured position */
    esc_write(SM_IN_START, &tx, sizeof(tx));        /* writing the last byte hands over the buffer */
}
```

**Key Points**

- In buffered (3-buffer) mode, a SyncManager hands over the buffer when the last byte is accessed; software must read or write the whole configured area in order for the handshake to complete.
- Register addresses and layout are defined by the ESC specification; the offsets above should be checked against the actual device documentation.
- SPI PDI access should use DMA and burst transfers to keep the cycle time budget manageable. Latency rises with the number of bytes transferred.
- The AL state machine (Init, Pre-Operational, Safe-Operational, Operational, and Bootstrap) must be implemented according to the stack, and error flags must be reported through the AL status code register.

#### Throughput Budget

For an SPI PDI at clock frequency $f_{SPI}$ transferring $N$ process data bytes plus $H$ header bytes (command and address) per access:

$$t_{xfer} \approx \frac{8(N + H)}{f_{SPI}} + t_{overhead}$$

**Example**

A 40 MHz SPI clock, 32 bytes of inputs and 32 bytes of outputs, 3-byte headers for each of two transfers, and 5 µs of software overhead per transfer:

- Per transfer: $8(32 + 3)/40 \times 10^6 = 7.0\ \mu s$, plus 5 µs overhead gives 12.0 µs
- Two transfers: 24.0 µs

**Output**

| Quantity | Value |
| --- | --- |
| Per transfer | ≈ 12.0 µs |
| Both transfers | ≈ 24.0 µs |
| Share of a 1 ms cycle | ≈ 2.4 % |

Longer process images or additional SPI devices on the bus increase this share, which is a primary reason parallel or on-chip PDI is preferred for sub-250 µs cycles.

---

### PHY and Physical-Layer Considerations

| Topic | Guidance |
| --- | --- |
| PHY selection | Choose industrial temperature grade (commonly –40 to +85 °C or higher), supporting the required MII variant, with deterministic and documented latency |
| Latency determinism | Fixed, low RX and TX latency (tens to a few hundred ns) is valuable for timestamp compensation and cut-through forwarding |
| Auto-negotiation | EtherCAT and PROFINET IRT generally require fixed 100 Mbit/s full duplex on the real-time ports; verify protocol requirements |
| Auto-MDI/MDI-X | Needed so cable orientation does not matter in the field |
| Link-loss detection | Fast, reliable link status (and interrupt or LED signal) because EtherCAT port closing and ring redundancy depend on it |
| EMC and surge | Magnetics, common-mode chokes, TVS protection, and shielded connectors sized for IEC 61000-4 immunity levels |
| Power over Ethernet / Single-Pair Ethernet | 10BASE-T1L (IEEE 802.3cg) targets long-reach, field-level devices; protocol stacks and ESC variants for SPE continue to emerge [Unverified: ecosystem maturity varies by protocol] |
| Isolation | Isolation magnetics provide the required galvanic separation for field wiring |

---

### Selection Criteria

| Criterion | Questions to answer |
| --- | --- |
| Protocol coverage | Which protocols and conformance classes are required now and in the product lifetime? |
| Performance | Required minimum cycle, jitter, and synchronization accuracy |
| Topology | Line, ring, star; number of ports; need for embedded switching |
| Host interface | SPI, parallel, on-chip bus; process image size; host CPU capabilities |
| Integration | Single chip vs chip plus host; footprint; power |
| Software stack | Source availability, supported RTOS, licensing model, support quality |
| Certification | Pre-certified silicon or modules; time and cost to achieve conformance |
| Safety and security | Support for black-channel safety protocols, secure boot, crypto accelerators |
| Supply chain | Longevity programs, second sources, vendor roadmap |
| Cost model | Silicon price, stack licensing, royalty, tooling, certification |

---

### Example Design Flow: EtherCAT Slave with an ESC and an MCU

1. **Define requirements:** number of I/O channels, PDO sizes, cycle time, DC synchronization need, mailbox protocols (CoE, FoE, EoE) required.
2. **Choose the ESC form factor:** standalone ESC chip, MCU with integrated ESC, or FPGA IP, and select the PDI.
3. **Hardware design:** PHYs with matching MII variant, magnetics and connectors, SII EEPROM, clock source, strap pin configuration, ESD/EMC protection.
4. **Obtain identifiers:** an EtherCAT Vendor ID from the ETG; assign a Product Code.
5. **Stack integration:** configure the slave stack for PDO mapping, SyncManager setup, DC mode (free-run, SM-synchronous, or DC-synchronous), and mailbox services.
6. **Create the ESI file:** XML device description defining the PDOs, objects, and capabilities for the master's configuration tool.
7. **Program the SII EEPROM** with identity and initial configuration so that the ESC can operate before the application starts.
8. **Bring-up:** verify link, AL state transitions, and SyncManager configuration with a commercial or open-source master.
9. **Timing validation:** measure SYNC0 jitter and output update latency with an oscilloscope; verify the DC offset between slaves.
10. **Conformance:** run the ETG EtherCAT Conformance Test Tool and address failures before submission to a test lab.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: Mailbox SyncManagers configured
    PreOp --> SafeOp: PDO mapping and SM config done
    SafeOp --> Op: Valid outputs / DC locked
    Op --> SafeOp: Error or master request
    SafeOp --> PreOp: Master request
    PreOp --> Init: Master request
    Init --> Boot: Firmware update (optional)
    Boot --> Init: Update complete
```

---

### Verification and Conformance

| Activity | Tools and methods |
| --- | --- |
| Frame-level debugging | Network taps, Wireshark (with EtherCAT and PROFINET dissectors), hardware sniffers with nanosecond timestamps |
| Timing verification | Oscilloscope or logic analyzer on SYNC pins, GPIO outputs, and frame-start signals |
| Protocol conformance | ETG Conformance Test Tool (EtherCAT), PI Test Lab procedures (PROFINET), ODVA conformance test (EtherNet/IP), CiA test tools (CANopen) |
| Interoperability | Test with several third-party masters or controllers |
| Robustness | Cable pull and ring-break tests, malformed frame injection, traffic storms, power-cycle during operation |
| EMC | IEC 61000-4-2 (ESD), 4-3 (radiated), 4-4 (burst), 4-5 (surge), 4-6 (conducted) tests |
| FPGA-specific | RTL simulation, CDC analysis, static timing analysis, on-board logic analysis (embedded logic analyzers) |

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Incorrect PHY strap or address configuration | Ports do not link or ESC cannot read PHY status | Check strap values and PHY address offset against datasheets |
| Wrong MII/RMII clocking or timing | Intermittent CRC errors, link drops | Verify clock source, skew, and RGMII delays |
| Missing or corrupt SII EEPROM | Slave not identified, stays in Init | Program and verify EEPROM content; keep a recovery method |
| Process data size mismatch with ESI | Configuration errors in the master | Keep ESI, SyncManager lengths, and firmware in sync |
| Slow PDI access | Application misses cycle deadlines | Use DMA and burst transfers; move to a parallel or on-chip PDI |
| Ignoring PHY latency in DC calibration | Constant sync offset between nodes | Use PHYs with documented latency; apply compensation |
| Oscillator quality ignored | Servo noise, poor holdover, sync loss | Use appropriate-stability oscillators and check PLL jitter |
| Unplanned stack and IP licensing costs | Budget overruns at production | Evaluate licensing and royalty terms early |
| Treating the FPGA as a pure software target | Timing failures after place-and-route changes | Apply timing constraints early; re-verify after every build |
| Mixing safety and standard logic without separation | Safety certification failure | Define a safety architecture with demonstrated independence |

---

### Conclusion

Industrial Ethernet ASICs, FPGAs, and network controllers form the hardware foundation of deterministic communication at fieldbus and TSN speeds. Fixed-function ESCs and PROFINET ASICs provide the shortest route to a conformant device, FPGAs provide flexibility and integration of custom logic, and MCUs with integrated industrial communication subsystems provide a middle path with a single-chip bill of materials. Success depends on matching the silicon to the protocol's timing model, designing the host interface and PHY layer carefully, using hardware timestamping for synchronization, and validating the finished design through measurement and formal conformance testing.

**Next Steps**

- Prototype the chosen device with a vendor evaluation kit and a reference stack, then measure SYNC jitter and cycle timing.
- Build a timing budget covering PHY latency, PDI transfer time, and application execution.
- Plan the conformance, licensing, and Vendor ID steps as part of the project schedule.
- Compare FPGA-IP and ASIC-based implementations on cost, effort, and risk for the expected volume.

**Related Topics**

- EtherCAT slave stack architecture (SSC, AL state machine, CoE/FoE/EoE)
- PROFINET device stack and IRT scheduling
- EtherNet/IP adapter stacks and DLR
- Time-Sensitive Networking silicon and gate control list configuration
- IEEE 1588 and 802.1AS hardware timestamping and servo design
- RGMII/RMII/MII interface timing and PHY selection
- PRU-style programmable real-time units and firmware-defined MACs
- FPGA clock domain crossing, timing closure, and verification
- Single-Pair Ethernet (10BASE-T1L) and Advanced Physical Layer (APL)
- Functional safety for FPGAs and black-channel protocols (FSoE, PROFIsafe, CIP Safety)
- Industrial cybersecurity (IEC 62443) for programmable logic and firmware updates
- Conformance testing and certification processes (ETG, PI, ODVA, CiA)