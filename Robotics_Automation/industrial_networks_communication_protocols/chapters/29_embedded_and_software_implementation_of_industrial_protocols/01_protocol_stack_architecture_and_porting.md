## Protocol Stack Architecture and Porting


### Overview

A **protocol stack** is the layered software (and sometimes hardware) that implements a communication protocol, from the physical interface up to the application services that a device exposes. **Porting** is the work of adapting an existing stack to a new processor, operating system, network controller, compiler, or product, without changing the protocol behavior the stack implements.

In industrial devices, stack architecture decides whether a product can meet its timing requirements, fit in its memory, pass conformance testing, and be maintained over a product life of ten to twenty years. A well-structured port isolates all platform-specific code in a thin layer, so that the protocol logic, which is the part that is tested and often certified, stays unchanged.

**Key Points**

- Industrial stacks mix several layer models: the OSI model, the TCP/IP model, and fieldbus models that collapse the middle layers (physical, data link, application).
- Where the hardware/software boundary sits varies widely. Some protocols run entirely in software on a microcontroller, others need a dedicated slave controller or ASIC for timing.
- Good stack design uses a **port layer** (also called a porting layer or platform abstraction layer) with a small, documented interface: operating system services, network driver, timers, storage, and configuration.
- Timing, memory, and concurrency choices made in the port determine real-time behavior far more than the protocol code does.
- Keep modifications of vendor or certified stack code to a minimum, because every change can invalidate prior conformance evidence.
- A port is verified by layers: host-based unit tests, driver bring-up, protocol sanity checks, conformance and interoperability tests, and timing and robustness tests.

### Stack Layering Models

#### Reference Models

| Model | Layers | Typical use |
| --- | --- | --- |
| OSI | Physical, data link, network, transport, session, presentation, application | Conceptual reference |
| TCP/IP | Link, internet, transport, application | Ethernet-based protocols with IP (Modbus/TCP, OPC UA, EtherNet/IP explicit messaging) |
| Fieldbus (IEC 61158 style) | Physical, data link, application | Fieldbuses where layers 3 to 6 are empty or merged |
| Industrial Ethernet hybrid | Ethernet MAC plus a real-time channel (direct layer 2 frames) next to a standard TCP/IP channel | PROFINET, EtherCAT, POWERLINK, EtherNet/IP with CIP Sync |

Real-time industrial Ethernet protocols often carry cyclic data directly in Ethernet frames (layer 2, bypassing IP) and carry configuration and diagnostics over UDP or TCP. A stack therefore typically contains **two data paths**: a fast, deterministic path for cyclic process data and a standard path for non-real-time services.

#### Functional Blocks in a Typical Device Stack

| Block | Responsibility |
| --- | --- |
| PHY and MAC drivers | Link management, frame transmission and reception, hardware timestamps, address filters |
| Network layer (IP, ARP, ICMP, DHCP, LLDP, SNMP) | Standard networking services needed by the protocol |
| Transport (TCP, UDP) | Connection and datagram services |
| Protocol core | Frame parsing and building, state machines, timers, connection management |
| Application layer services | Services such as register access, object dictionary access, I/O connection management, node access |
| Device profile or information model | Standardized device behavior (drive profile, I/O profile, information model) |
| Application interface (API) | Calls and callbacks between the stack and the product's own application |
| Management functions | Parameter storage, diagnostics, firmware update, identity |
| Port layer | Operating system, drivers, timers, storage, and configuration bindings |

### Implementation Archetypes

| Archetype | Description | Examples | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Software-only on microcontroller | Entire stack runs on the application processor | Modbus RTU or TCP, CANopen, many OPC UA and MQTT devices | Low cost, flexible | Timing depends on CPU load and OS |
| Software with MAC support | Software stack plus a MAC with hardware timestamping and filtering | Software-based real-time Ethernet with PTP support | Better timing than pure software | Limited to protocols that tolerate software timing |
| Dedicated slave controller or ASIC | Protocol-critical functions in hardware, the host handles the application | EtherCAT slave controllers, PROFINET IRT ASICs | Hard timing, low host load | Hardware dependence, vendor tools, cost |
| Communication coprocessor or module | A separate chip or module runs the whole stack, the host exchanges data through dual-port memory, SPI, or a parallel bus | Embedded fieldbus modules and multi-protocol chips | Fast integration, multi-protocol, offloads host | Extra interface to manage, vendor lock-in |
| Linux-based gateway | Stack in user space or kernel on an embedded Linux system | Edge gateways, soft PLCs, protocol converters | Rich ecosystem, networking tools | Latency and jitter unless a real-time kernel is used |

Choosing an archetype is the first architectural decision, and it constrains everything after it. As a rule, the stricter the timing and the higher the cyclic rate, the more of the protocol must move into hardware [Inference: the actual boundary depends on the protocol and the product requirements].

### Reference Architecture with a Porting Boundary

(svg_diagram) shows a layered view with the port layer isolated between the portable stack and the platform.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img">
<title>Protocol Stack Layers and Porting Boundary (svg_diagram)</title>
<rect width="780" height="400" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Protocol Stack Layers and Porting Boundary (svg_diagram)</text>
<rect x="20" y="40" width="520" height="44" rx="6" fill="#f3e8fb" stroke="#6a1b9a" />
<text x="280" y="67" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Product Application: device logic, process data, parameters</text>
<rect x="20" y="94" width="520" height="44" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="280" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device Profile and Application Services</text>
<rect x="20" y="148" width="520" height="44" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="280" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protocol Core: parsers, state machines, timers, connections</text>
<rect x="20" y="202" width="520" height="44" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="280" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Transport and Network: TCP, UDP, IP, or direct layer 2 frames</text>
<rect x="20" y="262" width="520" height="56" rx="6" fill="#fff4d6" stroke="#b58900" stroke-width="2" stroke-dasharray="7,4" />
<text x="280" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Port Layer (porting boundary)</text>
<text x="280" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OSAL, network port, timer, storage, configuration</text>
<rect x="20" y="328" width="250" height="44" rx="6" fill="#e9f7ec" stroke="#2e7d32" />
<text x="145" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RTOS, HAL, drivers</text>
<rect x="290" y="328" width="250" height="44" rx="6" fill="#e9f7ec" stroke="#2e7d32" />
<text x="415" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MCU, MAC, PHY, ASIC</text>
<rect x="580" y="94" width="180" height="152" rx="6" fill="#ffffff" stroke="#555555" />
<text x="670" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Portable stack</text>
<text x="670" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor maintained</text>
<text x="670" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">conformance tested</text>
<text x="670" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">keep changes minimal</text>
<rect x="580" y="262" width="180" height="110" rx="6" fill="#ffffff" stroke="#555555" />
<text x="670" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Platform specific</text>
<text x="670" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">your port and drivers</text>
<text x="670" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">changes with each target</text>
<line x1="540" y1="170" x2="580" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="540" y1="320" x2="580" y2="320" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
</svg>

#### Data Paths Through the Stack

- **Receive path:** the MAC receives a frame, DMA places it in a buffer, an interrupt signals the driver, the driver hands the buffer to the stack (directly for layer 2 real-time frames, through the IP stack for UDP and TCP), the protocol core parses it, and the application layer delivers data or a request to the product's application.
- **Transmit path:** the application or protocol core builds a message, the stack frames it, the driver queues it for DMA, and the MAC sends it.
- **Cyclic data path:** the protocol core copies input data between frames and a **process image** (a fixed memory area holding current input and output values), which the application reads and writes on its own schedule.
- **Acyclic path:** requests for parameters, diagnostics, or configuration are queued and processed outside the time-critical cycle.

### Interface Design for the Port Layer

A clean port interface follows the principle of **dependency inversion**: the portable stack declares what it needs, and the platform supplies it. The interface should be small, synchronous where possible, and free of any operating system or vendor type in the stack headers.

| Port interface | Typical functions |
| --- | --- |
| Operating system abstraction layer (OSAL) | Threads, mutexes, semaphores, queues, timers, tick count, delays |
| Network port | Initialize interface, send frame, receive frame or register receive callback, link state and speed, multicast filter, timestamp access |
| Timer and time base | Monotonic microsecond or millisecond time, one-shot and periodic timer, hardware cycle trigger |
| Storage | Read and write parameters in non-volatile memory, identity data, unique MAC address |
| Memory | Allocation hooks or buffer pools, alignment rules |
| Configuration | Compile-time options that scale features and resources |
| Logging and diagnostics | Log output function, assert hook, error counters |
| Critical sections | Interrupt masking or scheduler lock for short protected regions |

#### Example OSAL Interface

```c
/* osal.h: the only operating system interface the stack may use */
#include <stdint.h>
#include <stdbool.h>

typedef struct osal_mutex osal_mutex_t;
typedef struct osal_sem   osal_sem_t;
typedef void (*osal_thread_fn)(void *arg);

osal_mutex_t *osal_mutex_create(void);
void          osal_mutex_lock(osal_mutex_t *m);
void          osal_mutex_unlock(osal_mutex_t *m);

osal_sem_t   *osal_sem_create(uint32_t initial);
bool          osal_sem_wait(osal_sem_t *s, uint32_t timeout_ms);  /* false on timeout */
void          osal_sem_post(osal_sem_t *s);
void          osal_sem_post_from_isr(osal_sem_t *s);

int           osal_thread_create(const char *name, osal_thread_fn fn, void *arg,
                                 uint32_t prio, uint32_t stack_bytes);
uint32_t      osal_time_ms(void);
uint64_t      osal_time_us(void);
void          osal_sleep_ms(uint32_t ms);
```

#### FreeRTOS Implementation Excerpt

This excerpt needs static allocation support enabled in the kernel configuration (`configSUPPORT_STATIC_ALLOCATION`). Allocation uses the kernel's heap once at initialization, and a static pool can replace it where dynamic allocation is forbidden.

```c
#include "FreeRTOS.h"
#include "semphr.h"
#include "task.h"
#include "osal.h"

struct osal_mutex { StaticSemaphore_t storage; SemaphoreHandle_t h; };
struct osal_sem   { StaticSemaphore_t storage; SemaphoreHandle_t h; };

osal_mutex_t *osal_mutex_create(void) {
    osal_mutex_t *m = pvPortMalloc(sizeof *m);
    if (!m) return NULL;
    m->h = xSemaphoreCreateMutexStatic(&m->storage);   /* mutexes use priority inheritance */
    return m;
}
void osal_mutex_lock(osal_mutex_t *m)   { xSemaphoreTake(m->h, portMAX_DELAY); }
void osal_mutex_unlock(osal_mutex_t *m) { xSemaphoreGive(m->h); }

osal_sem_t *osal_sem_create(uint32_t initial) {
    osal_sem_t *s = pvPortMalloc(sizeof *s);
    if (!s) return NULL;
    s->h = xSemaphoreCreateCountingStatic(0xFFFF, initial, &s->storage);
    return s;
}
bool osal_sem_wait(osal_sem_t *s, uint32_t timeout_ms) {
    return xSemaphoreTake(s->h, pdMS_TO_TICKS(timeout_ms)) == pdTRUE;
}
void osal_sem_post(osal_sem_t *s) { xSemaphoreGive(s->h); }
void osal_sem_post_from_isr(osal_sem_t *s) {
    BaseType_t woken = pdFALSE;
    xSemaphoreGiveFromISR(s->h, &woken);
    portYIELD_FROM_ISR(woken);
}
uint32_t osal_time_ms(void) { return xTaskGetTickCount() * portTICK_PERIOD_MS; }
```

A POSIX implementation (pthreads, `clock_gettime(CLOCK_MONOTONIC)`) lets the same stack run on a development host, which makes host-based testing possible.

#### Example Network Port Interface

```c
/* net_port.h: abstract frame-level network access */
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

typedef struct {
    int  (*init)(const char *ifname, uint8_t mac[6]);
    int  (*send)(const uint8_t *frame, size_t len);
    /* returns frame length, 0 on timeout, negative on error; rx_ts_ns may be NULL */
    int  (*recv)(uint8_t *frame, size_t max, uint32_t timeout_us, uint64_t *rx_ts_ns);
    void (*get_link)(bool *up, uint32_t *speed_mbps, bool *full_duplex);
    int  (*set_mcast_filter)(const uint8_t mac[6], bool enable);
} net_port_t;
```

The stack calls through this table. A Linux implementation could use raw packet sockets, and a microcontroller implementation could wrap the MAC driver's DMA descriptors, with the stack code identical in both.

### Memory Architecture

| Concern | Typical practice |
| --- | --- |
| Allocation strategy | Static allocation or fixed-size buffer pools for deterministic behavior. Dynamic allocation (heap) only at initialization, or avoided entirely in the cyclic path, because it can fragment and has non-deterministic timing. |
| Buffers | Pools of frame buffers, with lengths set by the maximum frame size plus alignment. Zero-copy designs pass buffer references between layers instead of copying. |
| Alignment | DMA engines and caches impose alignment, commonly 4 or 32 bytes. |
| Placement | Time-critical buffers and descriptors in fast or non-cacheable RAM regions, set through the linker script and the memory protection unit (MPU). |
| Process image | A fixed-layout area with explicit consistency rules (see below). |
| Stack sizes | Task stacks sized with measured high-water marks, plus margin. |

#### Memory Budget

A first estimate for RAM is:

$$M = M_{static} + N_{conn}\,(M_{ctx} + M_{rx} + M_{tx})$$

where $M_{static}$ covers the stack core, buffer pools, and tables, $N_{conn}$ is the number of simultaneous connections, and $M_{ctx}$, $M_{rx}$, $M_{tx}$ are per-connection context and buffers.

**Example**

A device with $M_{static} = 24$ KiB (24,576 bytes) supports 8 connections with 256 bytes of context and 512 bytes each for receive and transmit buffers:

$$M = 24576 + 8\,(256 + 512 + 512) = 24576 + 10240 = 34816\ \text{bytes} \approx 34\ \text{KiB}$$

Footprint varies strongly with the protocol and features. A minimal Modbus stack can fit in a few kilobytes, while a full OPC UA server or a PROFINET device stack commonly needs hundreds of kilobytes of flash and tens to hundreds of kilobytes of RAM [Inference: confirm sizes with the vendor's documentation and with a measured build].

### Concurrency and Timing Architecture

#### Execution Models

| Model | Description | Suitable for |
| --- | --- | --- |
| Superloop (bare metal) | One loop polls drivers and calls the stack's periodic function | Small devices, simple protocols |
| Interrupt plus deferred processing | ISRs capture events, tasks or a main loop process them | Most embedded designs |
| RTOS threads | Separate tasks for driver, stack, and application, with priorities | Moderate complexity, multiple protocols |
| Time-triggered | A hardware timer or the network cycle triggers a fixed schedule | Tight cyclic real-time exchange |
| Linux user space | Processes and threads, optionally with a real-time kernel | Gateways and soft controllers |

#### Interrupt Handling Rules

- Keep interrupt service routines short. They should acknowledge hardware, move or flag the data, and notify a task.
- Use only interrupt-safe operating system calls inside ISRs (the `FromISR` family in FreeRTOS, for example).
- Defer protocol processing to a task with the correct priority, since long ISRs raise worst-case latency for all other interrupts.

```c
/* Ethernet receive interrupt: signal the stack task, do nothing else */
void ETH_IRQHandler(void) {
    eth_clear_rx_interrupt();
    osal_sem_post_from_isr(g_rx_sem);
}

/* Stack task */
static void stack_task(void *arg) {
    for (;;) {
        if (osal_sem_wait(g_rx_sem, 1)) {      /* wake on frame or after 1 ms */
            stack_process_rx();                /* drain all received frames */
        }
        stack_periodic();                      /* timers, watchdogs, cyclic work */
    }
}
```

#### CPU Budget per Cycle

For a cyclic protocol with cycle time $T_{cycle}$, the processor load of the communication path is:

$$U_{cpu} = \frac{C_{rx} + C_{proto} + C_{app} + C_{tx}}{T_{cycle}}$$

where each $C$ is the worst-case execution time of receive handling, protocol processing, application processing, and transmit handling. For a set of $n$ independent periodic tasks scheduled with fixed rate-monotonic priorities, a sufficient (not necessary) schedulability condition is:

$$U \le n\,\left(2^{1/n} - 1\right)$$

For $n = 3$ the bound is about 0.78, and it approaches 0.69 for large $n$.

**Example**

With a 1 ms cycle, $C_{rx} = 40$ µs, $C_{proto} = 120$ µs, $C_{app} = 200$ µs, and $C_{tx} = 40$ µs, then $U_{cpu} = 0.40$. This leaves margin for the other tasks, but the worst-case values must come from measurement under peak load, including cache misses and interrupt interference.

#### Response Time Through the Stack

A request-response protocol's worst-case response time at the device can be decomposed as:

$$T_{resp} = T_{irq} + T_{sched} + T_{proto} + T_{app} + T_{tx}$$

Interrupt latency, scheduling delay, protocol processing, application callback time, and transmit queuing add up. A callback that blocks, or a mutex held by a low-priority task, shows up as response time outliers.

### Process Image Consistency

When the protocol task and the application task share the process image, the application must never see a half-updated set of values (a **torn read**) and the protocol must never send a half-updated set of outputs. Options include:

- A mutex around copy operations, which is simple but can cause blocking and priority inversion.
- Disabling interrupts for a very short copy, which is acceptable only for small images.
- **Lock-free triple buffering** for one producer and one consumer, where neither side ever waits.

```c
#include <stdatomic.h>
#include <stdint.h>

#define PD_SIZE 64

typedef struct {
    uint8_t      buf[3][PD_SIZE];
    atomic_uint  state;    /* bits 0-1: index of the middle buffer, bit 2: new-data flag */
    uint8_t      back;     /* producer's private buffer index */
    uint8_t      front;    /* consumer's private buffer index */
} tbuf_t;

void tbuf_init(tbuf_t *t) {
    t->back = 0;
    t->front = 1;
    atomic_init(&t->state, 2u);          /* middle = 2, no new data */
}

uint8_t *tbuf_write_begin(tbuf_t *t) { return t->buf[t->back]; }

void tbuf_write_commit(tbuf_t *t) {
    unsigned old = atomic_exchange(&t->state, (unsigned)t->back | 0x4u);  /* publish */
    t->back = (uint8_t)(old & 0x3u);                                      /* reuse old middle */
}

const uint8_t *tbuf_read_begin(tbuf_t *t) {
    if (atomic_load(&t->state) & 0x4u) {                    /* new data present */
        unsigned old = atomic_exchange(&t->state, t->front);  /* swap, clear flag */
        t->front = (uint8_t)(old & 0x3u);
    }
    return t->buf[t->front];
}
```

This design is correct for exactly one producer and one consumer. On processors without hardware atomic exchange instructions (some Cortex-M0 class devices), the compiler's atomic support may fall back to disabling interrupts or to a library, so check the generated code. For several values that must be consistent across tasks, keep them in the same buffer.

### Hardware Interface Concerns

#### Ethernet MAC and PHY

- **Interface type:** MII, RMII, or RGMII between MAC and PHY, with matching clock configuration.
- **PHY management:** MDIO reads and writes for link status, auto-negotiation, and errata workarounds.
- **Link events:** link up and down must be passed to the stack because many protocols restart connections or recompute topology.
- **Address filtering:** the MAC must accept the multicast and special destination addresses that the protocol uses (for example for discovery and topology protocols), or run in promiscuous mode with software filtering.
- **Hardware timestamping:** if the MAC supports IEEE 1588-style timestamps, expose them through the network port, because time-synchronized protocols depend on them.
- **Embedded switches:** devices with two Ethernet ports often use an embedded switch, and its configuration (forwarding rules, VLAN, priority queues, ring redundancy handling) is part of the port.

#### DMA and Cache Coherency

On processors with data caches, DMA bypasses the cache, so software must keep cache and memory consistent or place buffers in a non-cacheable region. A typical Cortex-M7 pattern:

```c
#define ALIGN32(x) (((x) + 31u) & ~31u)

/* After DMA has written a received frame into rx_buf (buffer is 32-byte aligned) */
SCB_InvalidateDCache_by_Addr((uint32_t *)rx_buf, (int32_t)ALIGN32(len));

/* Before starting a DMA transmit from tx_buf */
SCB_CleanDCache_by_Addr((uint32_t *)tx_buf, (int32_t)ALIGN32(len));
```

Buffers and descriptors must be cache-line aligned and padded so that unrelated data does not share a cache line with a DMA buffer. Configuring a region as non-cacheable through the MPU avoids per-frame maintenance, at the cost of slower CPU access to that memory.

#### Slave Controllers and Coprocessors

When a dedicated slave controller handles the protocol (for example an EtherCAT slave controller), the port consists of the host interface (SPI, parallel bus, or on-chip bus), interrupt lines, synchronization signals for distributed clocks, and access to the controller's process data memory. Accesses must respect the controller's timing and its mailbox and register handshake rules, and the byte order of the host bus must match the controller's.

#### Serial and Fieldbus Interfaces

For serial protocols such as Modbus RTU, frame delimitation depends on silent intervals. The inter-frame gap is 3.5 character times, with a fixed 1.75 ms value commonly used above 19,200 baud:

$$t_{3.5} = \frac{3.5 \cdot 11}{\text{baud}}\ \text{s}$$

with 11 bits per character (start, 8 data, parity, stop). At 9600 baud this is about 4.01 ms.

```c
static uint32_t modbus_t35_us(uint32_t baud) {
    if (baud > 19200u) return 1750u;       /* fixed value above 19200 baud */
    return 38500000u / baud;               /* 3.5 chars * 11 bits * 1e6 us / baud */
}
```

A hardware timer with microsecond resolution should measure the gap, since an operating system tick of 1 ms is too coarse. CAN-based stacks need correct bit timing (prescaler and segment settings), acceptance filters, and error-state handling in the driver.

### Portability of Code

| Issue | Problem | Practice |
| --- | --- | --- |
| Byte order | Network protocols commonly use big-endian, many processors are little-endian | Use explicit read and write helper functions, not casts |
| Structure packing and alignment | Padding differs between compilers, unaligned access can fault | Parse byte by byte or with `memcpy`, avoid casting buffers to structs |
| Integer sizes | `int` and `long` differ between targets | Use fixed-width types (`uint16_t`, `uint32_t`) |
| Compiler extensions | Attributes and pragmas are not portable | Wrap them in macros in one header |
| Time representation | 32-bit millisecond counters wrap after about 49.7 days | Use wrap-safe subtraction or 64-bit time |
| Floating point | Hardware support and formats differ | Avoid in protocol logic, convert at the application boundary |
| Standard library | Some functions are unavailable or non-deterministic | Restrict to a documented subset |

```c
static inline uint16_t rd_be16(const uint8_t *p) {
    return (uint16_t)((p[0] \<\< 8) | p[1]);
}
static inline uint32_t rd_be32(const uint8_t *p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] << 8)  |  (uint32_t)p[3];
}
static inline void wr_be16(uint8_t *p, uint16_t v) {
    p[0] = (uint8_t)(v \>\> 8);
    p[1] = (uint8_t)v;
}
```

These helpers work on any byte order and any alignment.

### Common Stack Building Blocks

Open-source and commercial stacks exist for most protocols. The list is illustrative, and licenses, maturity, and conformance status must be checked for each project [verify before use].

| Function | Examples |
| --- | --- |
| TCP/IP | lwIP, FreeRTOS+TCP, NetX Duo, Zephyr networking |
| Modbus | libmodbus, FreeMODBUS |
| CANopen | CANopenNode |
| EtherCAT slave | Simple Open EtherCAT Slave (SOES), vendor slave stack code |
| EtherCAT master | SOEM, IgH EtherCAT Master |
| EtherNet/IP adapter | OpENer |
| PROFINET device | p-net |
| OPC UA | open62541 and commercial SDKs |
| MQTT | Eclipse Paho embedded clients, coreMQTT |
| IEC 61850 | libiec61850 |
| DNP3 | opendnp3 |
| BACnet | BACnet stack projects |

Selection criteria include conformance and certification status, licensing terms (permissive, copyleft, or commercial) and their effect on product distribution, supported operating systems, resource footprint, real-time capability, vendor support, and update policy.

### Porting Process

```mermaid
flowchart TD
    A[Analyze stack requirements: OS, memory, timers, network, compiler] --> B[Define port boundary and interfaces]
    B --> C[Set up build: toolchain, linker script, configuration]
    C --> D[Implement OSAL, time base, storage, logging]
    D --> E[Bring up network driver: link, DMA, interrupts, filters]
    E --> F[Loopback and ping-level tests]
    F --> G[Integrate stack and run protocol sanity tests]
    G --> H[Run conformance and interoperability tests]
    H --> I{Timing and resource targets met?}
    I -- No --> J[Profile, tune priorities, buffers, and driver paths]
    J --> G
    I -- Yes --> K[Robustness, soak, and fault tests]
    K --> L[Document port, freeze baseline, plan maintenance]
```

#### Step Detail

1. **Analyze the stack.** Read the integration guide for the required operating system services, memory model, timing requirements, supported compilers, configuration options, and conformance conditions. Note any code the vendor forbids changing.
2. **Define the boundary.** Decide which interfaces you implement and which parts of the stack you do not touch. Keep platform conditionals out of stack files.
3. **Build integration.** Create the build rules, linker script (memory regions for buffers and the process image), and a configuration header. Pin tool versions.
4. **Implement the port.** Write the OSAL, time base, storage, and logging modules first, because they have no hardware dependence beyond the kernel and can be tested on a host.
5. **Bring up the driver.** Verify link detection, frame reception and transmission, DMA, interrupts, and cache handling with simple tests (ARP, ping, raw frame loopback) before enabling the protocol.
6. **Integrate and test the protocol.** Start with discovery and a single connection, then add cyclic data, acyclic services, and diagnostics.
7. **Verify conformance.** Run the protocol organization's test tool or recommended test procedures, and keep the results with the exact stack, port, and hardware versions.
8. **Verify timing and resources.** Measure update jitter, response time, CPU load, stack usage, and heap use under peak load.
9. **Test robustness.** Run malformed-input tests, link-flap tests, overload tests, and long soak tests.
10. **Document and maintain.** Record the port interface, configuration choices, known limitations, and the upgrade procedure.

#### Configuration Header Example

```c
/* stack_cfg.h: scale the stack to the product */
#define STACK_CFG_MAX_CONNECTIONS       8
#define STACK_CFG_RX_BUFFERS            16
#define STACK_CFG_TX_BUFFERS            8
#define STACK_CFG_FRAME_MAX             1518
#define STACK_CFG_USE_DYNAMIC_ALLOC     0     /* static pools only */
#define STACK_CFG_CYCLE_TIME_US         1000
#define STACK_CFG_WATCHDOG_FACTOR       3
#define STACK_CFG_ENABLE_DIAGNOSTICS    1
#define STACK_CFG_LOG_LEVEL             2
```

#### Build Integration Example

```cmake
add_library(stack STATIC ${STACK_SOURCES})
target_include_directories(stack PUBLIC stack/include port/include)
target_compile_definitions(stack PRIVATE STACK_CFG_FROM_PROJECT=1)

add_library(port STATIC
    port/osal_freertos.c
    port/net_port_eth.c
    port/storage_port.c)
target_link_libraries(port PUBLIC stack freertos_kernel)

add_executable(device_fw src/main.c src/app.c)
target_link_libraries(device_fw PRIVATE stack port)
```

### Certification and Conformance Considerations

- **Scope of certification:** certification is granted to a product (hardware, software, and firmware version). A vendor-certified stack lowers risk, but the product still needs its own conformance test, since the port, driver, and timing belong to the product.
- **Modification rules:** many certified stacks restrict changes to protocol code, and changing it can require retesting. Put adaptations in the port layer, and document any stack patch with the reason.
- **Version control:** record the exact versions of stack, port, drivers, RTOS, compiler, and configuration for each firmware release.
- **Regression testing:** rerun the conformance and timing tests after each stack or driver update.
- **Safety-related stacks:** a safety communication layer is usually delivered with its own safety manual and conditions of use, and any change to the underlying standard stack must keep the assumptions of that safety layer valid. The porting team should treat the safety layer's code as read-only.
- **Coding standards:** many projects apply MISRA C or similar rules and static analysis to port code, and document deviations.

### Testing a Port

| Level | What | How |
| --- | --- | --- |
| Host-based unit tests | OSAL logic, parsers, state machines | Build the stack with a POSIX port on a development machine, run unit tests with sanitizers |
| Driver tests | Frame send and receive, link events, filters | Loopback, ping, packet generator and capture |
| Protocol sanity | Discovery, connection setup, data exchange | Protocol analyzer, reference master or controller |
| Conformance | Behavior against the specification | Official or recommended test tools |
| Interoperability | Operation with partner devices | Test matrix with other vendors' devices |
| Timing | Cycle jitter, response time, update time | Hardware-timestamped capture, oscilloscope on GPIO markers |
| Resource | RAM, flash, CPU, stack and heap use | Map files, runtime watermarks, profiling |
| Robustness | Malformed frames, overload, link flaps | Fuzzing, flood and fault injection |
| Soak | Hours to days under load | Unattended rigs with counters and logs |

#### Fuzzing a Parser on the Host

Parsers that handle network input are common sources of defects. A coverage-guided fuzzer (libFuzzer) can exercise a parser compiled on a development machine:

```c
#include <stdint.h>
#include <stddef.h>

int parse_frame(const uint8_t *buf, size_t len);   /* stack function under test */

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    parse_frame(data, size);
    return 0;
}
```

```bash
clang -g -O1 -fsanitize=fuzzer,address,undefined harness.c parser.c -o fuzz_parser
./fuzz_parser corpus/ -max_total_time=600
```

Any crash or sanitizer report is a defect candidate. Findings in vendor code should be reported to the vendor rather than patched silently.

#### GPIO Markers for Timing

Toggling a GPIO pin at defined points (start of interrupt, start of protocol processing, application callback, end of cycle) lets an oscilloscope or logic analyzer measure latency and jitter with nanosecond-level resolution and with very small overhead. Remove or compile out the markers in release builds if they affect timing or pin use.

### Maintaining the Port

- **Vendor branch strategy:** keep an unmodified copy of the vendor stack in version control, apply local patches as a documented patch series, and track upstream releases so updates merge cleanly.
- **Semantic versioning of the port interface:** change it deliberately, and update all platform ports together.
- **Automated builds and tests:** a continuous integration pipeline builds all supported targets, runs host tests, and, where a hardware rig exists, runs timing and conformance regression tests.
- **Security updates:** track vulnerabilities in the stack and its dependencies (for example the TCP/IP stack and cryptographic library), and plan a field update path.
- **Long-term support:** record the toolchain, the debugger setup, and the test equipment needed to rebuild and requalify the firmware years later.

### Common Pitfalls

- **Platform conditionals scattered through stack code.** Everything platform-specific should live in the port directory.
- **Blocking calls in the cyclic path.** Mutexes with long hold times, logging to a slow UART, and flash writes break determinism.
- **Dynamic allocation in time-critical paths.** Heap use can fragment and has variable execution time.
- **Missing cache maintenance or buffer alignment** with DMA, causing sporadic corrupted frames.
- **Priority inversion.** A low-priority task holding a lock needed by the protocol task, without priority inheritance.
- **Unsafe operating system calls in interrupts.**
- **Flash programming stalls.** On single-bank flash, erasing or writing can block code fetch for milliseconds, so parameter storage during cyclic operation needs RAM-resident code, dual-bank flash, or a quiet period.
- **Wrong or non-unique MAC addresses and device identity,** which break discovery and commissioning.
- **Casting packed network buffers to structs,** causing alignment faults and byte-order bugs.
- **Tick resolution too coarse** for protocol timers.
- **Ignoring PHY errata and strapping options.**
- **Insufficient stack size,** which causes rare crashes. Measure high-water marks under worst-case load.
- **Watchdog interactions,** such as a hardware watchdog serviced from a task that can be starved by the cyclic task.
- **Unrecorded local patches,** which block later upgrades and invalidate conformance evidence.
- **Testing only on the development host,** while the target's timing and cache behavior differ.

**Conclusion**

Protocol stack architecture and porting determine whether an industrial device meets its timing, resource, conformance, and maintenance goals. The reliable approach separates a stable, portable protocol core from a thin, well-defined port layer, chooses the hardware/software split to match the timing requirements, treats memory and concurrency as design decisions, and verifies the port in stages from host-based tests through conformance and timing measurements to long-duration robustness runs. Disciplined version control and minimal changes to certified code keep the product maintainable throughout its service life.

**Related Topics**

- Real-time operating systems and scheduling for fieldbus devices
- Ethernet MAC, PHY, DMA, and cache coherency on microcontrollers
- EtherCAT slave controller integration and distributed clocks
- PROFINET device stack integration and IRT hardware
- OPC UA server footprint optimization for constrained devices
- Lock-free data exchange and process image design
- Hardware timestamping and IEEE 1588 on embedded targets
- MISRA C, static analysis, and coding standards for communication software
- Firmware update, secure boot, and long-term maintenance of protocol stacks
- Embedded Linux with PREEMPT_RT as a platform for industrial protocols