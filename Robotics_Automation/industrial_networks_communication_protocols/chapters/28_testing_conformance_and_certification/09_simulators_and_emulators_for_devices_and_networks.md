## Simulators and Emulators for Devices and Networks


### Overview

Simulators and emulators are software (and sometimes hardware) stand-ins for real devices, networks, and plants. They let engineers exercise protocol implementations, controllers, and network designs without owning every device, without disturbing a production system, and with fully repeatable conditions. In industrial network testing, they are used to run regression suites, create large device populations, inject faults on demand, and check designs before hardware exists.

**Key Points**

- A **simulator** reproduces the *behavior* of a system through a model. It does not need to run the real code, and it may use virtual time.
- An **emulator** reproduces the *interface and operation* of a real component so closely that real software or real peers cannot easily tell the difference. It usually runs in real time, and can execute the actual firmware or interact with real network traffic.
- Fidelity is a design choice with a cost. Higher fidelity gives more trustworthy results but is slower, harder to build, and harder to validate.
- A simulator implements what its authors understood from the specification. It does not implement a vendor's firmware quirks, so it cannot replace testing on real devices or formal certification.
- A simulator is itself a product that needs verification and validation against real measurements.

### Definitions and Terminology

| Term | Meaning | Typical industrial example |
| --- | --- | --- |
| Simulation | Execution of a model that represents the behavior of a system | Discrete-event simulation of an Ethernet ring in a network simulator |
| Emulation | Imitating a real component so that real software or hardware interacts with it normally | Running firmware in an instruction-set emulator, or imposing link delay and loss on real traffic |
| Virtualization | Running a complete software environment on shared hardware | A soft PLC in a virtual machine |
| Stub / mock | A minimal stand-in returning fixed responses | A server that returns canned register values |
| Digital twin | A model continuously linked to a specific real asset | A plant model fed by live process data |
| Hardware-in-the-loop (HIL) | A real device connected to simulated surroundings in real time | A real PLC driving a simulated drive and process |
| Software-in-the-loop (SIL) | Real control code executing against a simulated environment, with no real hardware | Controller code compiled for a host PC |
| Co-simulation | Several models or tools simulating together and exchanging data | Network simulator coupled to a plant model |

### Fidelity Levels

| Level | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| L0: Stub | Fixed canned responses | Trivial, instant | Cannot check behavior beyond the script |
| L1: Message-level simulator | Correct message formats and basic state | Cheap, scalable | Ignores timing and many protocol states |
| L2: Protocol-state-accurate | Implements the specified state machines, error handling, and timers | Good for conformance and regression | Timing is only approximate |
| L3: Timing-calibrated | Delays and jitter parameterized from measurements of real devices | Useful for performance studies | Needs measurement data and validation |
| L4: Firmware emulation | Executes the real firmware on an emulated processor and peripherals | Finds real code defects and integration issues | Slower than real time, peripheral models are incomplete |
| L5: Hardware | Real device or HIL rig | Highest realism | Costly, limited scale |

A test strategy usually mixes levels: L1 and L2 for fast, large-scale automated runs, L3 for performance planning, L4 for early firmware work, and L5 for final verification.

### Device Simulators and Emulators

#### Protocol-Level Device Simulators

A protocol device simulator presents a server, slave, adapter, or node interface to the system under test and answers in a controlled way. Typical uses include testing a client, a controller, a gateway, or a supervisory application before real devices are available.

| Protocol | Common options |
| --- | --- |
| Modbus | Custom servers, open-source libraries such as pymodbus and libmodbus |
| OPC UA | asyncua server, open62541 server, vendor SDK demo servers |
| CANopen and CAN | python-can and python-canopen on a virtual CAN interface, can-utils |
| EtherNet/IP | OpENer (open-source adapter stack) |
| PROFINET | p-net (open-source device stack) |
| MQTT / Sparkplug | Mosquitto and other brokers, simple publisher scripts |
| IEC 61850 | libiec61850 server examples |
| BACnet | BACpypes |
| Vendor tools | Commercial soft controllers and PLC simulators from automation vendors |

#### Firmware and Processor Emulation

- **QEMU** emulates processors and boards, and can run complete operating system images or microcontroller firmware with virtual network interfaces.
- **Renode** is a framework for emulating complete embedded systems, including multiple interconnected devices, and supports scripted scenarios and automated tests [verify current feature set in the project documentation].
- Emulated peripherals (Ethernet controller, timers, fieldbus ASICs) are only as accurate as their models. Timing behavior and unusual hardware states often differ from real silicon.

#### Soft Controllers and Virtual Machines

A soft PLC or soft controller (a PLC runtime executing on a general-purpose computer) can run inside a virtual machine, which makes it easy to create many controller instances for tests.

```bash
qemu-system-x86_64 -m 512 -enable-kvm \
  -drive file=dut.qcow2,format=qcow2 \
  -netdev tap,id=n0,ifname=tap0,script=no,downscript=no \
  -device virtio-net-pci,netdev=n0,mac=52:54:00:12:34:56
```

The tap interface attaches the virtual machine to a host bridge, so real traffic generators and capture tools can talk to it as if it were a physical node. Timing inside a virtual machine includes scheduling noise from the host, which matters for real-time tests.

### Network Simulators and Emulators

#### Simulation Versus Emulation of Networks

| Aspect | Network simulation | Network emulation |
| --- | --- | --- |
| Time | Virtual time, runs as fast or as slow as needed | Real wall-clock time |
| Traffic | Simulated packets in a model | Real packets from real or virtualized software |
| Strength | Large scale, repeatability, analysis of designs that do not exist yet | Testing real software and real implementations against realistic conditions |
| Weakness | Model accuracy, no real code under test (unless integrated) | Limited by host speed and timer accuracy, harder to scale |
| Typical tools | ns-3, OMNeT++ with the INET framework | Linux tc/netem, Mininet, container-based network labs, GNS3 and similar |

OMNeT++ INET includes models for several Time-Sensitive Networking (TSN) features in recent versions, and ns-3 offers modules for wireless and cellular technologies [verify versions and module availability before relying on a feature].

#### Discrete-Event Simulation in Brief

A **discrete-event simulation (DES)** keeps a time-ordered queue of future events. The simulator repeatedly takes the earliest event, advances virtual time to that event's timestamp, runs its handler (which may schedule more events), and continues. Between events nothing happens, so simulated time can jump forward quickly.

The speed of a simulation is often stated as the **real-time factor**:

$$S = \frac{T_{sim}}{T_{wall}}$$

A value of $S > 1$ means the simulation runs faster than real time. An emulator that interacts with real systems must keep $S = 1$, because its peers run on the wall clock.

#### Real-Time Emulation Validity

An emulator is valid only while the host can keep up. If the host is overloaded, packets are delayed by the host rather than by the modeled link, and the experiment no longer represents the intended network. Practices that help:

- Keep host CPU utilization well below saturation, commonly less than about 70 to 80 % [Inference, a rule of thumb].
- Pin emulation processes to dedicated CPU cores.
- Compare the achieved delay and rate of emulated links with their configured values using a measurement run.
- Avoid placing traffic generators and the emulation on the same overloaded host.

#### Link Emulation with Linux

Linux traffic control can emulate delay, jitter, loss, duplication, and reordering, and can shape rate. Effects apply to egress traffic on the interface, and accuracy depends on the kernel, timer resolution, and driver.

```bash
# 10 Mbit/s link, 20 ms delay with 5 ms jitter, 0.5% loss
tc qdisc add dev eth1 root handle 1: netem delay 20ms 5ms loss 0.5%
tc qdisc add dev eth1 parent 1:1 handle 10: tbf rate 10mbit burst 32kbit latency 50ms

# Remove the emulation when finished
tc qdisc del dev eth1 root
```

#### Topology Emulation with Mininet

Mininet creates virtual hosts and switches on one Linux machine, joined by links whose bandwidth, delay, and loss can be set. It needs root privileges.

```python
from mininet.net import Mininet
from mininet.link import TCLink
from mininet.node import OVSBridge

net = Mininet(link=TCLink, switch=OVSBridge, controller=None)
plc = net.addHost("plc", ip="10.0.0.1/24")
io1 = net.addHost("io1", ip="10.0.0.2/24")
s1, s2 = net.addSwitch("s1"), net.addSwitch("s2")

net.addLink(plc, s1, bw=100, delay="0.1ms")
net.addLink(s1, s2, bw=100, delay="0.5ms", loss=0.1)   # trunk with 0.1% loss
net.addLink(s2, io1, bw=100, delay="0.1ms")

net.start()
print(io1.cmd("ping -c 5 10.0.0.1"))
net.stop()
```

Mininet hosts are lightweight processes with separate network namespaces, so they can run real client and server software. They are not hardware-accurate models of industrial switches (for example, they do not reproduce hardware gate scheduling of TSN switches).

#### A Device Farm with Network Namespaces

Linux network namespaces let one machine host many virtual devices, each with its own IP address and MAC address, which is useful for scale tests.

```bash
ip link add br-sim type bridge && ip link set br-sim up
ip addr add 10.10.0.1/24 dev br-sim

for i in 1 2 3; do
  ip netns add dev$i
  ip link add veth$i type veth peer name veth$i-br
  ip link set veth$i netns dev$i
  ip link set veth$i-br master br-sim && ip link set veth$i-br up
  ip -n dev$i addr add 10.10.0.$((10+i))/24 dev veth$i
  ip -n dev$i link set veth$i up
  ip -n dev$i link set lo up
done

# Start one simulated device inside each namespace
for i in 1 2 3; do ip netns exec dev$i python3 modbus_sim.py & done
```

Extending the loop count creates hundreds of virtual nodes. Memory, CPU, and the kernel's neighbor and connection tables set the practical limit.

### Architecture of a Simulation and Emulation Test Environment

(svg_diagram) shows how the main pieces fit together.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img">
<title>Simulation and Emulation Test Environment (svg_diagram)</title>
<rect width="780" height="340" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Simulation and Emulation Test Environment (svg_diagram)</text>
<rect x="250" y="40" width="280" height="40" rx="6" fill="#f3e8fb" stroke="#6a1b9a" />
<text x="390" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Orchestrator and Scenario Files</text>
<rect x="20" y="130" width="200" height="90" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="120" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device Simulators</text>
<text x="120" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">N virtual devices</text>
<rect x="290" y="130" width="200" height="90" rx="8" fill="#fff4d6" stroke="#b58900" />
<text x="390" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Network Emulator</text>
<text x="390" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">delay, loss, rate, topology</text>
<rect x="560" y="130" width="200" height="90" rx="8" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="660" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">System Under Test</text>
<text x="660" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">real controller or gateway</text>
<rect x="20" y="260" width="200" height="50" rx="6" fill="#ffffff" stroke="#555555" />
<text x="120" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Plant Model (FMU, Simulink)</text>
<rect x="290" y="260" width="200" height="50" rx="6" fill="#ffffff" stroke="#555555" />
<text x="390" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Capture and Metrics</text>
<line x1="220" y1="175" x2="290" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#c1)" />
<line x1="490" y1="175" x2="560" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#c1)" />
<line x1="120" y1="260" x2="120" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#c1)" />
<line x1="390" y1="220" x2="390" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#c1)" />
<line x1="330" y1="80" x2="120" y2="130" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#c1)" />
<line x1="390" y1="80" x2="390" y2="130" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#c1)" />
<line x1="450" y1="80" x2="660" y2="130" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#c1)" />
</svg>

The orchestrator reads a scenario, starts the device population, configures network conditions, drives the system under test, and collects measurements.

#### A Scenario Description

Scenario files make runs reproducible and reviewable. The following format is illustrative and framework-agnostic:

```yaml
scenario: line3_recovery
seed: 42
devices:
  - type: modbus_server
    count: 50
    base_ip: 10.10.0.11
    registers: {0: 1000}
    behavior: {response_delay_ms: [1, 4]}
faults:
  - at: 30s
    target: devices[10..14]
    action: drop_responses
    duration: 10s
  - at: 60s
    target: trunk1
    action: link_down
    duration: 2s
assertions:
  - metric: poll_cycle_p99_ms
    less_than: 120
```

### Building a Simple Device Simulator

The following Modbus/TCP simulator is a small, version-independent L2-style device with fault knobs. It answers read and write register requests, returns standard exception codes, and can delay or drop responses.

```python
import asyncio, struct, random

REGS = [0] * 100
FAULT = {"delay_ms": 0, "drop_prob": 0.0}

async def handle(reader, writer):
    try:
        while True:
            hdr = await reader.readexactly(7)
            tid, pid, length, unit = struct.unpack(">HHHB", hdr)
            pdu = await reader.readexactly(length - 1)

            if random.random() < FAULT["drop_prob"]:
                continue                          # emulate a lost response
            await asyncio.sleep(FAULT["delay_ms"] / 1000)

            fc = pdu[0]
            if fc == 0x03 and len(pdu) == 5:      # read holding registers
                addr, qty = struct.unpack(">HH", pdu[1:5])
                if not 1 <= qty <= 125:
                    resp = bytes([0x83, 0x03])    # illegal data value
                elif addr + qty > len(REGS):
                    resp = bytes([0x83, 0x02])    # illegal data address
                else:
                    data = b"".join(struct.pack(">H", r) for r in REGS[addr:addr + qty])
                    resp = bytes([0x03, len(data)]) + data
            elif fc == 0x06 and len(pdu) == 5:    # write single register
                addr, val = struct.unpack(">HH", pdu[1:5])
                if addr >= len(REGS):
                    resp = bytes([0x86, 0x02])
                else:
                    REGS[addr] = val
                    resp = pdu                    # normal response echoes the request
            else:
                resp = bytes([fc | 0x80, 0x01])   # illegal function

            writer.write(struct.pack(">HHHB", tid, 0, len(resp) + 1, unit) + resp)
            await writer.drain()
    except (asyncio.IncompleteReadError, ConnectionResetError):
        pass
    finally:
        writer.close()

async def main():
    server = await asyncio.start_server(handle, "0.0.0.0", 1502)
    async with server:
        await server.serve_forever()

asyncio.run(main())
```

Even this simple simulator makes failures testable: setting `FAULT["delay_ms"]` shows how a client handles slow devices, and `FAULT["drop_prob"]` exercises retries and time-outs.

#### OPC UA Device Simulator with Changing Values

```python
import asyncio, math
from asyncua import Server

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840")
    idx = await server.register_namespace("urn:sim:pump")

    pump = await server.nodes.objects.add_object(idx, "Pump")
    pressure = await pump.add_variable(idx, "Pressure", 1.0)
    setpoint = await pump.add_variable(idx, "Setpoint", 1.0)
    await setpoint.set_writable()

    async with server:
        t = 0.0
        while True:
            await pressure.write_value(1.0 + 0.2 * math.sin(t))   # synthetic process value
            t += 0.1
            await asyncio.sleep(0.1)

asyncio.run(main())
```

Library API details vary between versions, so check the installed library's documentation. A realistic simulator should also model security settings, certificate handling, and subscription behavior, because those are common sources of integration failures.

### CAN Bus Simulation

Virtual CAN interfaces on Linux (SocketCAN) allow CAN and CANopen software to run without hardware.

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0

# Generate traffic: 8-byte frames, ID 0x123, one frame every 10 ms
cangen vcan0 -I 123 -L 8 -D r -g 10

# Observe the bus and record a log
candump -L vcan0 > run.log

# Replay a recorded log
canplayer -I run.log
```

A virtual CAN bus has no arbitration delay, electrical noise, or bit-level timing. Latency and bus-load behavior from the real bus must come from a separate model or from hardware tests.

### Plant Simulation and Co-Simulation

A controller or protocol stack behaves differently when its inputs follow a realistic process. A **plant model** (physics of a pump, conveyor, tank, or drive) closes the loop.

- **FMI (Functional Mock-up Interface)** is a standard for packaging a model as a **Functional Mock-up Unit (FMU)** that can be exchanged between tools.
- In **co-simulation**, a master algorithm steps several FMUs or tools together and exchanges variables at fixed communication points.

A fixed-step co-simulation master follows this pattern (pseudocode):



```
t = 0
while t < t_end:
    inputs_plant = outputs_controller_interface(t)    # read values from the protocol side
    plant.set_inputs(inputs_plant)
    plant.do_step(t, h)                               # advance plant by step h
    controller_interface.publish(plant.get_outputs()) # expose over OPC UA, Modbus, or fieldbus
    t = t + h
```

The communication step $h$ introduces an effective data delay of up to one step, which affects accuracy and stability of the loop. A step much smaller than the fastest dynamics of the plant and the controller's cycle time keeps this error small, while a step that is too small wastes computation.

When a real controller is in the loop, the co-simulation must run in **real time**. A step that takes longer than $h$ to compute breaks the timing, so the master needs a deadline check and an overrun counter.

### Time Handling

| Setup | Time basis | Consequence |
| --- | --- | --- |
| Pure simulation | Virtual time | No wall-clock coupling, any speed |
| Emulation with real peers | Wall-clock | Must run at real-time speed, jitter from host scheduling |
| Hybrid (simulation connected to real traffic) | Simulator synchronized to the wall clock | Simulator must keep up, otherwise events are late; ns-3, for example, has a real-time scheduler mode for this purpose |
| Virtual machines | Guest clock driven by host | Clock drift and scheduling noise, so precise PTP experiments need care |

Time synchronization experiments (for example IEEE 1588) are sensitive to timestamping. Software timestamping in virtual machines and emulators has errors that are much larger than hardware timestamping on real network interfaces, so these results are suitable only for functional checks, not for accuracy claims [Inference].

### Validating a Simulator

A simulator that has not been validated can give confident but wrong answers. Two activities are distinguished:

- **Verification:** was the model built correctly (does the code implement the intended model)?
- **Validation:** is it the right model (does its behavior match the real system for the intended use)?

#### Validation Against Analytic Results

A queueing model gives a known answer for simple cases. For a single first-in first-out link with Poisson arrivals and a constant service time $D$ (an **M/D/1 queue**), the mean queuing delay at utilization $\rho$ is:

$$W_q = \frac{\rho\,D}{2\,(1-\rho)}$$

**Example**

A 100 Mbit/s link carries 1000-byte frames. Adding 20 bytes of preamble and inter-frame gap, the service time is:

$$D = \frac{(1000 + 20)\cdot 8}{10^{8}} = 81.6\ \mu s$$

At $\rho = 0.8$, the expected mean queuing delay is:

$$W_q = \frac{0.8 \cdot 81.6}{2\,(1 - 0.8)} = 163.2\ \mu s$$

A simulator of this link should reproduce about 163 µs within statistical error. The following minimal simulation uses the single-queue recursion for FIFO waiting times (Lindley recursion), which is equivalent to an event-driven simulation of this one queue:

```python
import random

def md1_mean_wait(rho, service_s, n=500000, seed=1):
    rnd = random.Random(seed)
    rate = rho / service_s                 # arrival rate in packets per second
    t = 0.0
    server_free = 0.0
    total_wait = 0.0
    for _ in range(n):
        t += rnd.expovariate(rate)         # Poisson arrivals
        start = max(t, server_free)        # wait if the server is busy
        total_wait += start - t
        server_free = start + service_s
    return total_wait / n

print(f"{md1_mean_wait(0.8, 81.6e-6) * 1e6:.1f} us")
```

**Output** (illustrative, varies with seed and sample count):



```
163.9 us
```

Passing this check shows the basic mechanics of the model are right, but it does not show that a full network model is realistic.

#### Validation Against Real Measurements

Compare the simulated or emulated results with measurements from a real setup under the same conditions, such as the latency distribution, loss rate, and recovery time. One measure of distribution difference is the Kolmogorov-Smirnov statistic:

$$D_{KS} = \sup_x \left| F_{sim}(x) - F_{real}(x) \right|$$

where $F_{sim}$ and $F_{real}$ are the empirical cumulative distribution functions.

```python
import numpy as np
from scipy.stats import ks_2samp

real = np.loadtxt("real_latency_us.txt")
sim = np.loadtxt("sim_latency_us.txt")

stat, p = ks_2samp(real, sim)
print(f"KS D={stat:.3f}  p={p:.3g}")
print("p99 real/sim:", np.percentile(real, 99), np.percentile(sim, 99))
print("max  real/sim:", real.max(), sim.max())
```

With very large samples, the test flags tiny differences as significant, so judge the statistic $D_{KS}$ and the tail percentiles (p99, p99.9, maximum), which matter most for real-time behavior, and not only the p-value.

#### Statistical Treatment of Simulation Runs

- Run several **independent replications** with different random seeds.
- Discard an initial **warm-up** period when the model starts empty.
- Report confidence intervals. For $n$ replications with sample mean $\bar{x}$ and sample standard deviation $s$:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

- Record the seeds so a run can be reproduced exactly.

### Role in Conformance and Certification

| Use | How simulators and emulators help | Limit |
| --- | --- | --- |
| Pre-certification checks | Run conformance-style tests against the DUT using simulated peers | The official tool and lab procedure still decide the result |
| Self-test of the simulator | Run an official test tool against a simulator to find simulator defects | A simulator passing a test is not a certified product |
| Scale and interoperability | Many virtual devices stress a controller, gateway, or server | Real devices differ in timing and quirks |
| Topology and redundancy | Emulated rings and meshes show convergence behavior with real software | Hardware switch behavior may differ |
| Design validation | Time-Sensitive Networking schedules can be checked for feasibility in a simulator or analytic tool before hardware exists | Final timing must be measured on hardware |
| Fault injection | Safe, repeatable link failures, loss, and delay | Fault models are only as good as the assumptions behind them |
| Security labs | Isolated replicas of an industrial network for attack and defense testing | Replicas can omit real device weaknesses |
| Training and commissioning | Rehearse procedures without risking equipment | Not a substitute for site acceptance |

### Choosing the Right Tool

```mermaid
flowchart TD
    A[What must be validated?] --> B{Real software or firmware under test?}
    B -- Firmware code and drivers --> C[Firmware emulation: QEMU or Renode]
    B -- Controller or application software --> D{Need real-time interaction with real peers?}
    B -- Network design only --> E{Need real packets from real software?}
    D -- Yes --> F[Device simulators plus network emulation]
    D -- No --> G[SIL with virtual time and plant model]
    E -- Yes --> H[Network emulation: netem, Mininet, containers]
    E -- No --> I[Discrete-event simulation: ns-3 or OMNeT++]
    F --> J{Timing accuracy at microsecond level needed?}
    J -- Yes --> K[Use hardware-in-the-loop with hardware timestamping]
    J -- No --> L[Emulation is sufficient, calibrate and monitor host load]
```

### Practical Guidance

1. **State the question first.** The required fidelity follows from what the test must show (functional behavior, scale, timing, or recovery).
2. **Start simple.** A stub or L1 simulator often reveals most integration issues quickly. Add state machines and timing only where the tests need them.
3. **Parameterize from measurements.** Use recorded delays, jitter, and error behavior from real devices instead of guesses.
4. **Model faults explicitly.** Include malformed responses, time-outs, partial outages, and slow responders.
5. **Control randomness.** Use seeds and log them.
6. **Keep the simulator under version control and test it.** Treat it as part of the test infrastructure with its own regression tests.
7. **Monitor the host.** Record CPU load and timer behavior during emulation runs, and mark runs as invalid when the host was saturated.
8. **Document assumptions and limits** in every report, such as "timing from software timestamps, simulator implements the specification clauses listed in the appendix."

### Common Pitfalls

- **Treating simulator results as device results.** A simulator reflects its authors' reading of the specification, and real devices have implementation differences.
- **Overloaded emulation host.** Delays caused by the host instead of the modeled link silently invalidate results.
- **Unrealistic perfection.** A simulator that never delays, drops, or misbehaves hides robustness defects in the system under test.
- **Ignoring clock and timestamp quality** in virtual machines and virtual interfaces.
- **Incompatible time bases** when coupling simulators and real systems, without a real-time scheduler or a time-dilation approach.
- **No validation.** Results from an unvalidated model carry unknown error.
- **Hidden state between runs.** Leftover configuration or cached state makes runs irreproducible.
- **Scaling surprises.** Kernel limits (file descriptors, neighbor tables, connection tracking) cap the number of virtual devices before CPU does.
- **Simulating only the happy path** of the protocol, so error handling is never exercised.

**Conclusion**

Simulators and emulators extend what industrial network and protocol testing can do: they provide scale, repeatability, early availability, and safe fault injection. The best results come from matching fidelity to the question, combining device simulators, network emulation, and plant models in a controlled and observable environment, and validating the models against analytic results and real measurements. They support and prepare for hardware testing and certification, and they do not replace either.

**Related Topics**

- Discrete-event network simulation with ns-3 and OMNeT++ (INET)
- Time-Sensitive Networking schedule synthesis and simulation
- Firmware emulation with QEMU and Renode
- Hardware-in-the-loop test benches and real-time simulators
- FMI, FMUs, and co-simulation master algorithms
- Network digital twins for industrial plants
- Wireless and 5G channel emulation for industrial scenarios
- Cyber ranges and OT security testbeds
- Container-based network labs and infrastructure-as-code for test environments
- Model validation techniques and statistical output analysis