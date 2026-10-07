## Integration with Robot Controllers and Fieldbus Interfaces


### Overview

**Integration** of a force/torque (F/T) sensor means moving its measurements into the robot controller, or into a computer that commands the robot, with the right units, frames, timing, and fault behavior. The sensor reports a **wrench**, the 6-component vector of three forces and three torques, $\mathbf{w}=[F_x,F_y,F_z,\tau_x,\tau_y,\tau_z]^T$. A **fieldbus** is a digital industrial network (for example EtherCAT, PROFINET, or EtherNet/IP) that exchanges small process-data packets between devices at a fixed cycle. A force-controlled application typically closes a loop through this chain: sensor, bus, controller, motion command, robot.

Integration usually goes wrong because of latency, scaling, frames, or fault handling rather than the sensor's accuracy. A well-chosen sensor can perform badly if its data arrives late, jittery, stale, in the wrong frame, or with no reaction when the cable fails.

**Key Points**

- Choose the integration path (direct to the robot controller, via a PLC, or via an external real-time computer) before choosing the interface, because it decides which interfaces are usable.
- Cyclic **process data** carries the wrench every cycle. Acyclic **service data** handles configuration such as tare, filter selection, and tool transforms.
- End-to-end latency is the sum of sensor filtering, bus cycle wait, controller cycle wait, and command handling. It limits the force-loop bandwidth, so budget it explicitly.
- Every sample should carry a counter and status flags so the receiver can detect stale data, dropped samples, saturation, and sensor faults.
- Decide once where tare, gravity compensation, and frame transformation are applied, and apply them in exactly one place.
- Standard fieldbus data is not safety-rated. Safety functions need certified hardware and safety protocols.

### Integration Architectures

| Architecture | Data path | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| A. Direct to robot controller | Sensor is a slave on the robot controller's own fieldbus, or connects to its I/O | Lowest latency, deterministic, no extra computer | Only works if the controller supports the interface and exposes the data to its motion or force-control software |
| B. Via PLC | Sensor to PLC, PLC to robot through I/O or fieldbus | Fits existing cell architecture, PLC handles logic and interlocks | Two cycle times add up, and PLC scan times are often too slow for tight force loops |
| C. External real-time computer | Sensor to computer, computer streams corrections or commands to the robot through a vendor external-motion interface | Full control over algorithms (admittance, hybrid force/position), easy to prototype | Latency and jitter depend on the operating system, network, and the robot's interface cycle |
| D. Robot-integrated sensor | Sensor sold and supported by the robot vendor with software packages | Fastest commissioning, supported end to end | Vendor lock-in, fewer algorithm options |
| E. Gateway or edge module | Analog, serial, or CAN sensor converted to Ethernet by a gateway | Lets legacy sensors join a modern network | Adds a conversion stage, latency, and one more device to configure |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="100%" role="img" aria-label="Sensor integration architectures">
<title>Sensor Integration Architectures (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Sensor Integration Architectures (svg_diagram)</text>
<rect x="20" y="125" width="110" height="60" rx="6" fill="#eef" stroke="#333" />
<text x="75" y="151" text-anchor="middle" font-family="sans-serif" font-size="12">F/T sensor</text>
<text x="75" y="168" text-anchor="middle" font-family="sans-serif" font-size="12">tool flange</text>
<line x1="130" y1="155" x2="170" y2="155" stroke="#333" stroke-width="1.5" />
<line x1="170" y1="65" x2="170" y2="255" stroke="#333" stroke-width="1.5" />
<circle cx="170" cy="65" r="3" fill="#333" />
<circle cx="170" cy="155" r="3" fill="#333" />
<circle cx="170" cy="255" r="3" fill="#333" />
<text x="185" y="52" font-family="sans-serif" font-size="11" fill="#333">Path A: sensor is a fieldbus slave of the robot controller</text>
<line x1="170" y1="65" x2="580" y2="65" stroke="#333" stroke-width="1.5" marker-end="url(#arrI)" />
<rect x="250" y="130" width="140" height="50" rx="6" fill="#ffe" stroke="#333" />
<text x="320" y="152" text-anchor="middle" font-family="sans-serif" font-size="12">PLC</text>
<text x="320" y="168" text-anchor="middle" font-family="sans-serif" font-size="12">fieldbus master</text>
<text x="185" y="122" font-family="sans-serif" font-size="11" fill="#333">Path B: through a PLC</text>
<line x1="170" y1="155" x2="250" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arrI)" />
<line x1="390" y1="155" x2="580" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arrI)" />
<text x="485" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">I/O or fieldbus</text>
<rect x="250" y="225" width="170" height="60" rx="6" fill="#efe" stroke="#333" />
<text x="335" y="250" text-anchor="middle" font-family="sans-serif" font-size="12">External real-time PC</text>
<text x="335" y="268" text-anchor="middle" font-family="sans-serif" font-size="12">force control algorithm</text>
<text x="185" y="217" font-family="sans-serif" font-size="11" fill="#333">Path C: external computer</text>
<line x1="170" y1="255" x2="250" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#arrI)" />
<line x1="420" y1="255" x2="580" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#arrI)" />
<text x="500" y="247" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">external motion interface</text>
<rect x="580" y="40" width="150" height="250" rx="8" fill="#fee" stroke="#333" />
<text x="655" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Robot controller</text>
<text x="655" y="180" text-anchor="middle" font-family="sans-serif" font-size="11">motion planning</text>
<text x="655" y="196" text-anchor="middle" font-family="sans-serif" font-size="11">servo drives</text>
</svg>

### Physical and Electrical Layer

Most integration faults that look like signal problems start at the physical layer.

- **Power.** Most F/T sensors run from a 24 V or a lower regulated supply, either through the robot's tool flange connector or a separate supply. Check the voltage tolerance, the inrush current, and whether the flange supply is affected by robot power states such as protective stop or power-off.
- **Connectors and cabling.** Use the specified connector family and a cable rated for continuous flexing if it passes over moving joints. Provide strain relief at the sensor and slack at each joint, since cable tension acts as a force on the sensor.
- **Shielding and grounding.** Terminate the shield as the manufacturer specifies, and avoid ground loops between the sensor housing, the tool, and the robot. Grounding through several paths can add noise that looks like a low-frequency force signal.
- **Isolation.** Where the sensor's electronics are not galvanically isolated from the tool or workpiece (for example during welding or with electrostatic discharge risk), add isolation or an insulating adapter.
- **Tool flange pass-through.** Cobots often route power and a serial or digital interface through the flange. Confirm which signals are available at the flange and their electrical limits before selecting a sensor.
- **Ingress protection.** Match the sensor's and the connector's IP rating to the environment (coolant, dust, washdown).
- **Hot-plugging.** Do not connect or disconnect the sensor while powered unless the manufacturer states it is supported.

### Interface Options

| Interface | Data format | Typical rate | Determinism | Typical use |
| --- | --- | --- | --- | --- |
| Analog voltage (for example $\pm10$ V, 6 channels) | Continuous voltages, converted by an analog input card | Set by the input card and sensor bandwidth | High, when the reading is synchronized with the control cycle | Legacy cells, or with a transducer amplifier |
| Serial (RS-232, RS-422, RS-485), including Modbus RTU | Framed bytes or 16-bit registers | Tens to a few hundred hertz | Moderate, limited by baud rate and turnaround | Cobot tool communication, simple setups |
| USB (virtual serial or vendor driver) | Vendor packets | Hundreds of hertz to about 1 kHz | Low, because the operating system schedules USB traffic | Prototyping and lab work |
| CAN, CANopen, DeviceNet | PDOs or fixed messages | Hundreds of hertz to a few kilohertz | High on a lightly loaded bus | Compact systems, mobile platforms |
| Ethernet streaming (UDP or TCP) | Vendor packets | Hundreds of hertz to several kilohertz | Low to moderate, depending on network and host | Research, external-PC control |
| Industrial Ethernet fieldbus (EtherCAT, PROFINET, EtherNet/IP) | Cyclic process data plus acyclic services | Typically 250 Hz to several kilohertz | High | Production cells |
| Wireless | Vendor packets | Varies | Low | Not recommended for closed-loop force control |

Rates are typical orders of magnitude and vary by product, so consult the datasheet.

#### Analog interface

An analog sensor output is a voltage per channel. Two variants exist: raw strain-gauge signals that need an amplifier and a **calibration matrix** $C$ (which maps gauge signals $\mathbf{g}$ to the wrench through $\mathbf{w}=C\mathbf{g}$), or an amplifier-equipped transducer that outputs already-decoupled wrench channels. Points to check:

- **Converter resolution.** A 16-bit converter over a 20 V span has a step of $20/65536\approx305\ \mu\mathrm{V}$ per count. Compare this with the sensor's sensitivity to see the resulting force resolution.
- **Synchronization.** Analog inputs are often sampled once per controller cycle, so all six channels are read together only if the card samples them simultaneously. Multiplexed cards read channels at slightly different times, which distorts torque and force combinations during fast motion.
- **Noise pickup.** Long unshielded runs and ground loops add noise. Use twisted, shielded pairs and differential inputs.
- **Scaling.** The mapping from volts to newtons lives in the controller configuration, so a wrong scale factor silently mis-sizes every force.

#### Serial and Modbus RTU

Modbus RTU exchanges 16-bit registers, so a 32-bit value spans two registers, and the **word order** (which register holds the high half) is device-specific and is a common source of garbled values.

**Example**

Reading 12 registers (six 32-bit values) at 115200 baud, 8 data bits, no parity, 1 stop bit (10 bits per byte on the wire):

- Request: 8 bytes (address, function, start register, count, CRC).
- Response: 29 bytes (address, function, byte count, 24 data bytes, CRC).
- Bits on the wire: $(8+29)\times10=370$, which takes $370/115200\approx3.2\ \mathrm{ms}$.
- Two silent intervals of 3.5 character times add about $2\times0.3=0.6\ \mathrm{ms}$.

**Output**

One poll takes about 3.8 ms before the device's own turnaround time, so the maximum update rate is roughly 260 Hz. This is adequate for monitoring and slow guarding but marginal for a force control loop, where delay directly limits achievable gain.

#### CAN, CANopen, and DeviceNet

CANopen sensors typically send the wrench as one or more **Process Data Objects (PDOs)** triggered by a timer or a synchronization message. The **SYNC** message makes several nodes sample together, which helps when the sensor and other devices must be time-aligned. Classic CAN frames carry at most 8 data bytes, so six 32-bit values need several frames, which lengthens the transfer time and can reduce the effective rate on a busy bus.

#### Ethernet streaming

Many sensors offer a UDP or TCP stream over ordinary Ethernet, often started by a command sent to the sensor. Ethernet streaming is convenient, but ordinary networks and operating systems provide no timing guarantee. Precautions:

- Use a dedicated point-to-point link or an isolated network segment, and avoid sharing it with cameras or office traffic.
- Prefer UDP for the streaming data so retransmission delay cannot pile up old samples, and rely on a sample counter to detect loss.
- Read in a dedicated high-priority thread (or a real-time kernel) and drain the socket so the newest sample is always used.
- Timestamp arrival, but treat the timestamp as an approximation of the sampling time.

#### Industrial Ethernet fieldbuses

| Property | EtherCAT | PROFINET | EtherNet/IP |
| --- | --- | --- | --- |
| Model | One master, many slaves, frame processed as it passes through each slave | Controller and device, with real-time classes | Scanner and adapter over the Common Industrial Protocol (CIP) |
| Cyclic data | Process data objects (PDOs) in one shared frame | Cyclic I/O data with an update time | Implicit messaging over UDP, at a requested packet interval (RPI) |
| Acyclic data | CANopen over EtherCAT service data objects (SDOs) | Record data services | Explicit messaging over TCP |
| Device description | ESI file (XML) | GSDML file (XML) | EDS file |
| Synchronization | Distributed clocks (DC) | Isochronous real-time (IRT) class where supported | CIP Sync (IEEE 1588) where supported |
| Typical cycle | Around 100 µs to a few ms | Around 250 µs (IRT) to several ms | Around 1 ms to tens of ms |
| Byte order | Little-endian | Big-endian (network order) | Little-endian |

Cycle figures are typical orders of magnitude, since achievable values depend on the master, the controller, and network size. The byte orders listed are a common source of mistakes when moving data between systems, so verify against the device description.

### EtherCAT Integration Details

**Process data mapping.** In CANopen over EtherCAT, the master configures which objects appear in the cyclic frame using **PDO mapping objects**. Standard conventions place transmit PDO mappings (slave to master) at 0x1A00 and up, receive PDO mappings (master to slave) at 0x1600 and up, and the assignment of PDOs to the synchronization managers at 0x1C13 and 0x1C12 respectively. Manufacturer-specific configuration objects sit in the 0x2000 to 0x5FFF range and device-profile objects from 0x6000 up. The layout below is a hypothetical example of a wrench sensor's object map, not any specific product.

| Direction | Entry | Type | Purpose |
| --- | --- | --- | --- |
| Slave to master (TxPDO) | Status word | UINT32 | Saturation, fault, and calibration-active bits |
| Slave to master (TxPDO) | Fx, Fy, Fz, Tx, Ty, Tz | INT32 (6 values) | Raw counts of the wrench |
| Slave to master (TxPDO) | Sample counter | UINT32 | Increments once per sensor sample |
| Master to slave (RxPDO) | Control word | UINT32 | Commands such as tare or start of a stream |
| Acyclic (SDO) | Counts per force, counts per torque | UINT32 | Scaling factors |
| Acyclic (SDO) | Filter selection, output rate | UINT16 | Sensor-internal filter configuration |
| Acyclic (SDO) | Tool transform | REAL32 (6 values) | Offset and orientation applied inside the sensor, if supported |

**Synchronization modes.** An EtherCAT slave typically supports a free-run mode, a mode synchronized to the master's frame, and a mode synchronized to the **distributed clocks**. With distributed clocks, slaves share a common system time, and each slave can latch its sample at a fixed offset within the cycle. This gives the tightest and most repeatable timing between sensor and drives. The achievable precision depends on the hardware, so check the device's datasheet.

**Master software.** EtherCAT needs a master with real-time access to the network interface. Examples include commercial PLC and motion controller masters and the open-source SOEM and IgH EtherCAT Master libraries. A general-purpose operating system without real-time extensions may show cycle jitter that degrades the force loop.

### PROFINET and EtherNet/IP Integration Details

- **Device description import.** Import the GSDML (PROFINET) or EDS (EtherNet/IP) file into the engineering tool so that the input and output data modules match the sensor.
- **Addressing.** Assign a unique device name (PROFINET) or IP address (EtherNet/IP) to the sensor. A mismatch between the configured and actual name is a frequent cause of "device not found" faults.
- **Update time and RPI.** Set the update time (PROFINET) or requested packet interval (EtherNet/IP) no slower than the control loop needs, and check that the sensor supports the chosen value. A setting faster than the sensor's actual sampling rate yields repeated values, so use the sample counter to recognize duplicates.
- **Watchdog.** These protocols detect lost data with a configurable multiplier of the cycle time. Choose it so that a fault is detected within the time your safety analysis allows.
- **Data conversion.** Fixed-point counts must be scaled to engineering units in the PLC or robot program. A wrong byte order produces values of the right size but the wrong magnitude.

### Process Data Design

#### Payload contents

A good sensor payload holds the six wrench components, a sample counter, and a status word. Sensors often send the wrench as signed 32-bit integers (counts) because fixed-point avoids floating-point conversion on small devices, while some send 32-bit floats directly.

#### Scaling to engineering units

With **counts per force** (CPF) and **counts per torque** (CPT) from the sensor's calibration data:

$$F_i=\frac{n_i}{\mathrm{CPF}},\qquad \tau_i=\frac{n_i}{\mathrm{CPT}}$$

**Example**

For a hypothetical sensor with $\mathrm{CPF}=1000\ \mathrm{counts/N}$ and $\mathrm{CPT}=1000\ \mathrm{counts/(N\cdot m)}$:

- A raw $F_z$ of 24500 counts gives $F_z=24500/1000=24.5\ \mathrm{N}$.
- A raw $\tau_x$ of $-4820$ counts gives $\tau_x=-4.82\ \mathrm{N\cdot m}$.
- One count corresponds to 1 mN or 1 mN·m, so the resolution is set by the counts per unit, and it should be well below the sensor's own noise.

**Output**

The controller works with $F_z=24.5\ \mathrm{N}$ and $\tau_x=-4.82\ \mathrm{N\cdot m}$. If the scale factors were entered wrongly, every downstream threshold and gain would be wrong by the same ratio, so verify scaling with a known reference weight.

#### Status and diagnostics

Useful status information includes:

- A **saturation** flag for an axis at or beyond its measuring range.
- A **fault** flag for internal errors (supply, temperature, or self-check failures).
- An indication that a **tare or bias** operation is active.
- A **calibration or filter** setting identifier, so the receiver knows which configuration produced the sample.

#### Sample counter logic

The counter increments once per sensor sample and wraps around at its bit width. The change between successive counters, computed modulo the counter range, reveals what happened:

$$\Delta n_k=(n_k-n_{k-1})\bmod 2^{B}$$

where $B$ is the counter width in bits. $\Delta n_k=0$ means a repeated sample (stale), $\Delta n_k=1$ is normal, and $\Delta n_k>1$ means $\Delta n_k-1$ samples were missed. A very large $\Delta n_k$ (more than half the range) indicates out-of-order delivery and should be discarded.

### Timing and Latency

#### Latency budget

Loop delay comes from every stage between the physical load and the motion command. The example below is for a hypothetical system with independent (unsynchronized) cycle phases.

| Stage | Average | Worst case |
| --- | --- | --- |
| Sensor internal filter (group delay) | 1.5 ms | 1.5 ms |
| Wait for the next 1 ms bus cycle | 0.5 ms | 1.0 ms |
| Wait for the next 2 ms controller cycle | 1.0 ms | 2.0 ms |
| Command handling and interpolation in the motion interface | 2.0 ms | 2.0 ms |
| **Total** | **5.0 ms** | **6.5 ms** |

Synchronizing the sensor sample, bus cycle, and controller cycle (for example, through distributed clocks) removes most of the cycle-wait terms, leaving the filter and command stages.

#### Effect of delay on loop performance

A pure delay $t_d$ adds phase lag that grows with frequency:

$$\phi=\omega_c t_d$$

where $\omega_c$ is the loop's gain crossover frequency in rad/s. The phase margin (the safety distance from instability) shrinks by this amount.

**Example**

For a force loop with a crossover at 20 Hz, $\omega_c=2\pi\times20\approx125.7\ \mathrm{rad/s}$:

- With the average delay of 5.0 ms: $\phi=125.7\times0.005\approx0.628\ \mathrm{rad}\approx36.0^\circ$.
- With the worst-case delay of 6.5 ms: $\phi=125.7\times0.0065\approx0.817\ \mathrm{rad}\approx46.8^\circ$.

**Output**

Between 36 and 47 degrees of phase margin is consumed by transport delay alone at a 20 Hz crossover, before counting the controller's own dynamics and the robot's response. This is why reducing latency or lowering the loop's crossover frequency is often necessary for stable contact. [Inference] Practical crossover frequencies are usually chosen well below $1/(2\pi t_d)$, which is about 32 Hz for a 5 ms delay, but the right value depends on the environment's stiffness and the controller.

#### Sample-rate mismatch

| Situation | Problem | Remedy |
| --- | --- | --- |
| Sensor rate higher than control rate | Aliasing folds high-frequency noise into the band of interest | Use the sensor's own low-pass filter or apply an anti-alias filter and average or decimate before sampling |
| Sensor rate lower than control rate | The controller sees repeated values that behave like extra delay and a staircase signal | Detect duplicates with the counter, avoid differentiating the raw signal, and consider interpolation with care |
| Rates not integer multiples | Beating between the two clocks causes irregular sample age | Synchronize clocks or accept and model the jitter |

A simple decimation by averaging $N$ consecutive samples gives:

$$\bar{\mathbf{w}}=\frac{1}{N}\sum_{j=0}^{N-1}\mathbf{w}_{j}$$

This acts as a low-pass filter with a delay of about $(N-1)/2$ samples at the fast rate.

#### Bus load

Bus bandwidth is rarely the limit. An EtherCAT frame of about 100 bytes plus roughly 20 bytes of Ethernet framing overhead, sent at 1 kHz, uses $120\times8\times1000\approx0.96\ \mathrm{Mbit/s}$, about 1 percent of a 100 Mbit/s link. Timing, synchronization, and jitter matter far more than throughput.

#### Jitter

**Jitter** is the variation in the time between consecutive samples or cycles. A controller that assumes a fixed sampling period will see jitter as noise in derived quantities such as force rate. Real-time operating systems, isolated CPU cores, and hardware timestamps reduce it. [Inference] For an external PC controlling over Ethernet, jitter is often the dominant timing problem, so measure it rather than assuming a nominal value.

### Coordinate Frames and Compensation Placement

#### Frames

Three frames commonly appear: the **sensor frame** (where the wrench is reported), the **tool flange frame**, and the **tool center point (TCP) frame** (the point of interest for the task). Errors to avoid:

- **Axis mismatch.** The sensor's axes may be rotated relative to the flange by the mounting pattern. Verify with a known load along each axis.
- **Sign convention.** Some sensors report the load the sensor applies to the tool, others the load applied by the tool or environment. Confirm the convention before writing any controller logic, since a sign error turns negative feedback into positive feedback.
- **Wrench transformation.** Moving a wrench from the sensor origin to the TCP keeps the force and shifts the torque by a cross product. If $\mathbf{p}$ is the position of the sensor origin relative to the TCP, and $R$ rotates sensor-frame vectors into the TCP frame:

$$\mathbf{f}_t=R\,\mathbf{f}_s,\qquad \boldsymbol{\tau}_t=R\,\boldsymbol{\tau}_s+\mathbf{p}\times\mathbf{f}_t$$

This form assumes the wrench is the load the environment applies to the tool. For the opposite sign convention, negate the whole wrench first.

#### Where to compensate

**Gravity compensation** removes the tool's own weight from the reading (it depends on tool orientation and on the tool's mass and center of mass). **Tare** (bias removal) zeroes the sensor's offset at a reference condition. Either can be done in the sensor, in the robot controller, or in an external computer.

| Location | Advantages | Risks |
| --- | --- | --- |
| Inside the sensor | Fixed and fast, independent of the controller | The sensor does not know the robot's orientation, so it cannot do orientation-dependent gravity removal on its own |
| In the robot controller | Knows pose and payload, uses the robot's own tool definition | Depends on correct payload data in the robot configuration |
| In an external computer | Full algorithmic flexibility | Must receive the robot pose with consistent timing |

The main rule: **apply each correction once.** Double compensation (for example, a payload defined in the robot and also subtracted in the external computer) yields a pose-dependent false force. Record which layer owns each correction in the cell documentation, and repeat payload identification and tare after every tool change.

### Robot Controller Interfaces

Robot vendors expose different ways to bring external data or corrections into the motion system. The names below are examples, and features, rates, and licensing change with software versions, so [Unverified] check each against current vendor documentation.

| Robot family | Examples of relevant interfaces | Typical use |
| --- | --- | --- |
| Universal Robots | Tool flange connector with tool I/O and RS-485 tool communication, real-time data exchange (RTDE) over Ethernet, URCaps (plug-in packages), Modbus TCP, optional EtherNet/IP and PROFINET | Cobot-mounted sensors with vendor packages, or an external computer streaming setpoints |
| ABB | Externally guided motion (EGM) for streaming corrections, EtherNet/IP and PROFINET options, force control options | Sensor guided paths, contact tasks |
| KUKA | Robot sensor interface (RSI) for cyclic external correction, EtherCAT, PROFINET, and EtherNet/IP options, force control technology packages | Sensor guided motion with a fixed exchange cycle |
| FANUC | EtherNet/IP and PROFINET options, force control options, external streaming motion option | Cell integration, external control |
| Franka Emika family | Low-level control interface streaming at 1 kHz, joint torque sensing in the arm | Research with external wrench estimation without an added sensor |

**ROS 2 building blocks.** In ROS 2, the `ros2_control` framework separates hardware access from controllers. The parts commonly used for F/T sensing are listed below.

| Component | Role |
| --- | --- |
| Hardware interface for a sensor | Reads the device (EtherCAT, UDP, serial) and exposes force and torque as state interfaces |
| Force torque sensor broadcaster | Publishes the state interfaces as a stamped wrench message for other nodes to consume |
| Admittance controller (in the controllers package) | Closes the admittance loop using the wrench and commands the robot |
| EtherCAT master libraries | Cyclic exchange with slaves from a real-time thread |

[Unverified] Package names, parameter names, and interfaces change between ROS 2 distributions, so confirm them against the documentation of the installed release.

**Command interfaces for external control.** External computers usually send one of three command types: joint positions or velocities, Cartesian pose or twist setpoints, or small **pose corrections** applied on top of a programmed path. The exchange cycle and the interface's built-in interpolation set part of the latency budget above, and some interfaces reject commands that arrive late or with large steps, so smooth the commands and enforce velocity limits before sending.

### Implementation Example

The following Python sketch parses a fixed-layout UDP packet, checks the counter and status, scales the values, subtracts a bias, applies a watchdog timeout, and transforms the wrench to the TCP. It is illustrative: the packet layout is hypothetical, the sensor's start-streaming handshake is device-specific and omitted, and production code belongs in a real-time thread with proper error handling.

```python
import struct
import time
import numpy as np

PACKET_FMT = "<II6i"                          # counter, status, Fx Fy Fz Tx Ty Tz (raw counts)
PACKET_SIZE = struct.calcsize(PACKET_FMT)     # 32 bytes
COUNTER_MOD = 1 << 32

STATUS_SATURATED = 0x1
STATUS_FAULT = 0x2


class FTReceiver:
    """Reads wrench packets from a non-blocking UDP socket.
    cpf, cpt: counts per newton and counts per newton-metre."""

    def __init__(self, sock, cpf, cpt, timeout_s=0.010):
        self.sock = sock
        self.sock.setblocking(False)
        self.scale = np.array([cpf] * 3 + [cpt] * 3, dtype=float)
        self.timeout_s = timeout_s
        self.bias = np.zeros(6)               # engineering units
        self.raw_eng = np.zeros(6)            # scaled, before bias removal
        self.status = 0
        self.last_counter = None
        self.last_rx = time.monotonic()
        self.dropped = 0
        self.stale_polls = 0

    def tare(self, samples):
        """samples: (N, 6) array of raw_eng values recorded with the sensor unloaded
        in the pose where the bias is to be defined."""
        self.bias = np.mean(np.asarray(samples, dtype=float), axis=0)

    def poll(self):
        """Drain the socket, keep the newest valid packet.
        Returns (wrench, ok). ok is False on timeout or a sensor fault."""
        got_new = False
        while True:
            try:
                data, _ = self.sock.recvfrom(PACKET_SIZE)
            except BlockingIOError:
                break
            if len(data) != PACKET_SIZE:
                continue
            counter, status, *raw = struct.unpack(PACKET_FMT, data)
            if self.last_counter is not None:
                gap = (counter - self.last_counter) % COUNTER_MOD
                if gap == 0 or gap > COUNTER_MOD // 2:
                    continue                  # duplicate or out-of-order packet
                self.dropped += gap - 1       # samples missed between packets
            self.last_counter = counter
            self.status = status
            self.raw_eng = np.asarray(raw, dtype=float) / self.scale
            self.last_rx = time.monotonic()
            got_new = True

        if not got_new:
            self.stale_polls += 1

        timed_out = (time.monotonic() - self.last_rx) > self.timeout_s
        faulted = bool(self.status & STATUS_FAULT)
        ok = not (timed_out or faulted)
        return self.raw_eng - self.bias, ok

    @property
    def saturated(self):
        return bool(self.status & STATUS_SATURATED)


def wrench_to_tcp(w_s, R_ts, p_ts):
    """Express a sensor-frame wrench about the TCP.
    R_ts: 3x3 rotation taking sensor-frame vectors into the TCP frame
    p_ts: position of the sensor origin relative to the TCP, in the TCP frame
    Assumes w_s is the load the environment applies to the tool."""
    f_t = R_ts @ w_s[:3]
    t_t = R_ts @ w_s[3:] + np.cross(p_ts, f_t)
    return np.concatenate([f_t, t_t])


def phase_lag_deg(f_cross_hz, delay_s):
    """Phase lag added by a pure delay at the loop crossover frequency."""
    return np.degrees(2.0 * np.pi * f_cross_hz * delay_s)


def modbus_rtu_poll_time(n_registers, baud, bits_per_byte=10):
    """Approximate poll time for a Modbus RTU read, excluding device turnaround."""
    request = 8
    response = 5 + 2 * n_registers
    t_bits = (request + response) * bits_per_byte / baud
    t_gap = 2 * 3.5 * bits_per_byte / baud    # two inter-frame silent intervals
    return t_bits + t_gap
```

**Output**

`poll` returns the bias-corrected wrench and an `ok` flag that is `False` when no new packet has arrived within `timeout_s` or the sensor reports a fault. The control code should treat `ok == False` as a stop condition rather than reusing the last value. `dropped` and `stale_polls` accumulate diagnostics, and `phase_lag_deg(20, 0.0065)` evaluates to about 46.8 degrees, matching the worst-case example above. The transform assumes the wrench convention stated in the docstring, so verify it against the sensor's documentation.

### Fault Handling and Diagnostics

| Condition | Detection | Suggested reaction |
| --- | --- | --- |
| Bus or cable failure | No new sample or counter change within the watchdog time | Stop force-controlled motion, hold or retract as configured, latch a fault |
| Stale data | Counter unchanged for more than $N$ consecutive control cycles | Tolerate a defined small number of cycles, then fault |
| Dropped samples | Counter gap larger than one | Log, and fault if the gap or the drop rate exceeds a limit |
| Saturation | Status flag or reading at range limit | Limit or stop the motion, inspect the sensor for overload |
| Internal sensor fault | Fault bit or failed self-check | Stop, do not resume until cleared and verified |
| Unexpected offset | Free-space wrench differs from the recorded baseline beyond tolerance | Re-tare, re-identify the payload, inspect for damage or cable strain |
| Wrong frame or scale | Force appears on the wrong axis, or with wrong magnitude, under a known test load | Correct configuration before enabling force control |
| Network configuration change | Device identity mismatch at startup | Refuse to enable, report the mismatch |

Configure the **watchdog** so that its timeout is short enough for the application's hazard analysis but long enough to ride out a single normal jitter event. A controller should always define what "no valid force" means for the robot: usually a controlled stop or a transition to a safe position-controlled behavior, chosen so the reaction itself is not hazardous.

### Safety Considerations

- Cyclic data on a standard fieldbus is not safety-rated. Where a force or torque limit protects people, the sensing, evaluation, and stop function must be built from components certified for that purpose and connected through a safety protocol such as Fail Safe over EtherCAT, PROFIsafe, or CIP Safety.
- Software checks such as thresholds, watchdogs, and range checks protect equipment and process quality, but they do not by themselves make a function safety-rated.
- Collaborative operation requirements are described in ISO 10218 and ISO/TS 15066. Editions and requirements change, so verify the current documents, local regulations, and the application's risk assessment.
- A sensor or network failure must lead to a defined safe state, and the reaction should be tested by deliberately disconnecting the sensor.

### Commissioning Workflow

```mermaid
flowchart TD
    A[Select architecture and sensor interface] --> B[Mount, wire, power, ground, and shield]
    B --> C[Import device description file and set addressing]
    C --> D[Map process data and set scaling]
    D --> E[Verify axes, signs, and units with known loads]
    E --> F[Assign tare, gravity compensation, and frame transform to one layer]
    F --> G[Measure end-to-end latency and jitter]
    G --> H{Meets loop timing needs?}
    H -->|No| I[Adjust filter, cycle times, or synchronization]
    I --> G
    H -->|Yes| J[Configure watchdog, stale-data, and fault reactions]
    J --> K[Test fault behavior: unplug cable, block traffic, force saturation]
    K --> L[Validate against risk assessment and safety functions]
    L --> M[Release and record baseline data]
```

**Verification steps in detail**

1. **Scaling check.** Hang a known mass on the tool with the sensor's axis aligned with gravity. The reading should equal the weight, and the torque should equal the weight times the lever arm.
2. **Axis and sign check.** Push gently along each axis and rotate about each axis while watching the wrench. Confirm that each component responds on the expected axis with the expected sign.
3. **Free-space noise and drift.** Record the unloaded, stationary wrench for several minutes at several poses and note the noise level and any slow offsets.
4. **Latency measurement.** Apply a sharp tap and compare the sensor's own output with the value seen by the controller, using a logic analyzer, scope, or timestamped logs. Repeat many times to find the distribution, not just the mean.
5. **Rate and duplicate check.** Count samples per second at the receiver and verify with the counter that duplicates and gaps match expectations.
6. **Fault injection.** Disconnect the cable, stop the sensor, and saturate an axis in a safe way, confirming each reaction.
7. **Baseline record.** Save the tare values, scaling, latency numbers, and network configuration so later changes can be compared.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Force magnitude wrong by a constant factor | Wrong counts-per-unit scaling or unit mismatch | Recheck scale factors against the datasheet, verify with a reference weight |
| Values look random or huge | Byte order or word order mismatch | Check the device description for endianness and register word order |
| Force appears on the wrong axis | Sensor frame rotated relative to the assumed frame | Determine the mounting rotation from test loads and correct the transform |
| Control loop is unstable or oscillates on contact | Loop delay too large for the chosen gains, or delay jitter | Reduce gains or crossover, lower latency, synchronize clocks, filter carefully |
| Readings step or look "staircase" | Sensor rate lower than control rate, repeated samples | Use the counter to detect repeats, avoid differentiating raw data |
| Occasional spikes at fixed intervals | Packet loss, a burst of jitter, or other network traffic | Isolate the network, check the counter for gaps, raise thread priority |
| Pose-dependent false force | Wrong payload data, or compensation applied twice | Re-identify the payload and ensure a single compensation layer |
| Offset changes after tool change | Payload or tare not updated | Repeat tare and payload identification for each tool |
| Device not found at startup | Name or IP mismatch, or wrong device description version | Correct the addressing and reimport the description file |
| Random dropouts on a serial link | Baud or parity mismatch, noise, or poor grounding | Check settings, improve shielding, shorten cable |
| Sensor works on bench, fails on robot | Cable flexing damage, flange supply behavior, or grounding difference | Test the cable under motion, measure supply voltage under all robot states |
| Analog readings drift with temperature or cable movement | Cabling issues or converter drift | Use shielded twisted pairs, allow warm-up, re-tare per session |

### Design Guidelines

1. Select the architecture from the required loop rate and determinism first, and the physical interface second.
2. Prefer a deterministic industrial fieldbus with synchronized sampling for force loops, and keep ordinary Ethernet or USB for lower-rate or non-critical uses.
3. Include a sample counter and status word in every payload, and use them on every cycle.
4. Write down a latency budget with average and worst-case values, and confirm it by measurement.
5. Filter at the sensor or before decimation so that noise cannot alias into the control band.
6. Decide once which layer applies tare, gravity compensation, and frame transformation, and document it.
7. Verify scaling, axis directions, and signs with known loads before enabling any force control.
8. Define the reaction to lost, stale, saturated, or faulted data, and test each reaction.
9. Keep the sensor network isolated from unrelated traffic and protect the cable from strain and flexing damage.
10. Where people are at risk, use safety-rated sensing and communication rather than relying on a standard fieldbus and software checks.
11. Store a baseline (scale factors, tare, noise, latency, configuration) so later changes can be compared.

**Conclusion**

Integrating a force/torque sensor is a system-level task that connects an electrical interface, a communication protocol, a timing budget, a coordinate-frame convention, and a fault strategy. Industrial fieldbuses such as EtherCAT, PROFINET, and EtherNet/IP provide deterministic cyclic delivery, while serial, USB, and plain Ethernet suit lower-rate or prototyping work. Latency and jitter set the achievable force-loop bandwidth, so they should be budgeted and measured. Scaling, frames, and compensation placement are common sources of silent errors, and a sample counter with status flags makes stale, lost, and faulted data visible. Human safety requires safety-rated components and protocols in addition to the integration measures above.

**Related Topics**

- EtherCAT distributed clocks and PDO mapping
- PROFINET and EtherNet/IP device configuration
- Real-time operating systems and jitter measurement
- Payload identification and gravity compensation for F/T sensors
- Admittance and impedance control loop design with time delay
- Sensor calibration, tare, and drift management
- Robot external motion and streaming interfaces
- Functional safety protocols and collaborative robot standards (ISO 10218, ISO/TS 15066)