## Camera Interface Standards (GenICam, GigE Vision, USB3 Vision, MIPI CSI)


### Scope and Purpose

A **camera interface standard** defines how a camera is discovered, configured, triggered, and how its pixel data is moved to a host, so that software written against the standard works across vendors. In robotics and automation, four standards dominate:

| Standard | Governing body | Layer it defines | Primary use |
| --- | --- | --- | --- |
| **GenICam** | EMVA (European Machine Vision Association) | Device description, feature naming, transport abstraction | Software API common to all machine-vision transports |
| **GigE Vision** | AIA (Automated Imaging Association) | Transport over Ethernet (UDP streaming, control protocol) | Long cable runs, multi-camera rigs, PoE |
| **USB3 Vision** | AIA | Transport over USB 3.x | Compact, low-cost, short cables |
| **MIPI CSI-2** | MIPI Alliance | Sensor-to-SoC serial link and protocol | Embedded boards, mobile, automotive SoCs |

GenICam is not a transport. It sits *above* GigE Vision and USB3 Vision (and others such as CoaXPress and Camera Link HS) and gives applications one programming model. MIPI CSI-2 is a different class of interface: it connects a bare image sensor (or module) directly to a processor's camera receiver, usually through the operating system's media framework and an image signal processor (ISP), and is not governed by GenICam.

> Standard revision numbers, speed grades, and feature sets evolve. Treat the figures below as representative and confirm them against the current specification and the specific camera or SoC datasheet.

---

### Where Each Standard Sits

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Camera Interface Standards Stack (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="#111111">Camera Interface Standards Stack (svg_diagram)</text>
<rect x="20" y="40" width="680" height="46" rx="6" fill="#e8f0fe" stroke="#1a73e8" />
<text x="360" y="68" text-anchor="middle" fill="#111111" font-weight="bold">Application (robot perception, inspection, SLAM)</text>
<rect x="20" y="96" width="400" height="60" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="220" y="120" text-anchor="middle" fill="#111111" font-weight="bold">GenICam</text>
<text x="220" y="140" text-anchor="middle" fill="#111111">GenApi, SFNC, GenTL, GenCP, GenTL-SFNC</text>
<rect x="440" y="96" width="260" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="570" y="120" text-anchor="middle" fill="#111111" font-weight="bold">V4L2 / libcamera / vendor ISP API</text>
<text x="570" y="140" text-anchor="middle" fill="#111111">(embedded Linux path)</text>
<rect x="20" y="166" width="196" height="60" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="118" y="190" text-anchor="middle" fill="#111111" font-weight="bold">GigE Vision</text>
<text x="118" y="210" text-anchor="middle" fill="#111111">GVCP (control) + GVSP (stream)</text>
<rect x="224" y="166" width="196" height="60" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="322" y="190" text-anchor="middle" fill="#111111" font-weight="bold">USB3 Vision</text>
<text x="322" y="210" text-anchor="middle" fill="#111111">Control + Event + Stream endpoints</text>
<rect x="440" y="166" width="260" height="60" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="570" y="190" text-anchor="middle" fill="#111111" font-weight="bold">MIPI CSI-2 receiver driver</text>
<text x="570" y="210" text-anchor="middle" fill="#111111">Media controller, sub-devices, DMA</text>
<rect x="20" y="236" width="196" height="50" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="118" y="258" text-anchor="middle" fill="#111111" font-weight="bold">UDP / IP / Ethernet</text>
<text x="118" y="274" text-anchor="middle" fill="#111111">1G, 2.5G, 5G, 10G</text>
<rect x="224" y="236" width="196" height="50" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="322" y="258" text-anchor="middle" fill="#111111" font-weight="bold">USB 3.x bulk transfers</text>
<text x="322" y="274" text-anchor="middle" fill="#111111">xHCI host controller</text>
<rect x="440" y="236" width="260" height="50" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="570" y="258" text-anchor="middle" fill="#111111" font-weight="bold">MIPI D-PHY / C-PHY / A-PHY</text>
<text x="570" y="274" text-anchor="middle" fill="#111111">Lanes or trios, serial differential</text>
<rect x="20" y="296" width="680" height="46" rx="6" fill="#eeeeee" stroke="#5f6368" />
<text x="360" y="324" text-anchor="middle" fill="#111111" font-weight="bold">Physical cable / board trace</text>
<rect x="20" y="352" width="680" height="46" rx="6" fill="#ffffff" stroke="#5f6368" />
<text x="360" y="380" text-anchor="middle" fill="#111111" font-weight="bold">Image sensor + camera electronics</text>
</svg>

---

### GenICam

#### What It Is

GenICam (Generic Interface for Cameras) is a family of EMVA specifications that gives applications a uniform way to describe, discover, and control cameras regardless of the transport. A user changes exposure with the same feature name on a GigE Vision camera from one vendor and a USB3 Vision camera from another.

#### GenICam Modules

| Module | Role |
| --- | --- |
| **GenApi** | Defines an XML-based device description file and the runtime that reads it, building a tree of named *features* (nodes) |
| **SFNC** (Standard Features Naming Convention) | Defines the standard names, types, and semantics of common features such as `ExposureTime`, `Gain`, `PixelFormat`, `TriggerMode` |
| **GenTL** (Transport Layer interface) | A C API (implemented as a producer library, a `.cti` file) that abstracts discovery, control, and streaming across transports |
| **GenCP** (Generic Control Protocol) | A packet-level protocol for register read/write and events, reused by transports such as USB3 Vision |
| **GenTL SFNC / PFNC** | **PFNC** (Pixel Format Naming Convention) standardizes pixel format names and bit layouts |
| **GenDC** | Generic Data Container, a structure for carrying multi-component data (for example image plus metadata, or 3D data) |
| **GenICam for 3D** | Naming and conventions for 3D sensors (depth, point cloud) under SFNC |

#### The Device Description File

Each camera carries (or can download) an XML file describing its registers and features. The file maps human-readable features to register addresses and encodes validity rules, so the host library can enforce constraints without vendor-specific code.

Key node types in GenApi:

| Node type | Meaning |
| --- | --- |
| `Integer`, `Float`, `Boolean`, `String` | Basic value features |
| `Enumeration` / `EnumEntry` | A choice among named values (for example `PixelFormat`) |
| `Command` | An action (for example `AcquisitionStart`) |
| `Category` | Groups features for display |
| `Register`, `IntReg`, `FloatReg`, `StringReg` | Memory-mapped device registers |
| `SwissKnife`, `IntSwissKnife`, `Converter`, `IntConverter` | Formula nodes that compute a value from other nodes |
| `pValue`, `pIsAvailable`, `pIsLocked` | Links expressing dependencies and availability |

Illustrative fragment (simplified; real description files are larger and include namespace and schema headers):

```xml
<Category Name="AcquisitionControl">
  <pFeature>AcquisitionMode</pFeature>
  <pFeature>ExposureTime</pFeature>
  <pFeature>TriggerMode</pFeature>
</Category>

<Float Name="ExposureTime">
  <ToolTip>Exposure duration in microseconds.</ToolTip>
  <pIsAvailable>ExposureAutoOffCondition</pIsAvailable>
  <pValue>ExposureTimeRaw</pValue>
  <Min>10.0</Min>
  <pMax>ExposureTimeMaxReg</pMax>
  <Unit>us</Unit>
</Float>

<IntReg Name="ExposureTimeRaw">
  <Address>0x0000A014</Address>
  <Length>4</Length>
  <AccessMode>RW</AccessMode>
  <pPort>Device</pPort>
  <Endianess>BigEndian</Endianess>
</IntReg>
```

#### Standard Features (SFNC) Commonly Used

| Category | Features |
| --- | --- |
| Image format | `Width`, `Height`, `OffsetX`, `OffsetY`, `PixelFormat`, `BinningHorizontal`, `ReverseX` |
| Acquisition | `AcquisitionMode`, `AcquisitionFrameRate`, `AcquisitionFrameRateEnable`, `AcquisitionStart`, `AcquisitionStop` |
| Exposure/gain | `ExposureMode`, `ExposureTime`, `ExposureAuto`, `Gain`, `GainAuto`, `BlackLevel`, `Gamma` |
| Trigger | `TriggerSelector`, `TriggerMode`, `TriggerSource`, `TriggerActivation`, `TriggerSoftware`, `TriggerDelay` |
| I/O | `LineSelector`, `LineMode`, `LineSource`, `LineInverter`, `UserOutputSelector` |
| Transport | `PayloadSize`, `GevSCPSPacketSize`, `GevSCPD` (GigE Vision), `DeviceLinkThroughputLimit` |
| Chunk data | `ChunkModeActive`, `ChunkSelector`, `ChunkEnable` (embedded per-frame metadata) |
| Device | `DeviceModelName`, `DeviceSerialNumber`, `DeviceFirmwareVersion`, `DeviceTemperature` |

#### Producer / Consumer Model (GenTL)

GenTL splits software into a **producer** (a vendor-supplied `.cti` shared library that knows the transport) and a **consumer** (the application or an SDK such as Aravis-based tooling, Harvester, or a commercial library). The producer exposes a hierarchy:

```mermaid
flowchart TD
    SYS["System (TLOpen)"] --> IF["Interface (NIC or USB host)"]
    IF --> DEV["Device (camera)"]
    DEV --> DS["DataStream (image channel)"]
    DS --> BUF["Buffers (announced by consumer)"]
    DEV --> PORT["Remote port (GenApi XML, registers)"]
    SYS --> PORTS["System / Interface / Stream local ports"]
```

A typical GenTL acquisition sequence:

1. Load the `.cti` producer and open the **System** module.
2. Update and enumerate **Interfaces**, then **Devices** on each.
3. Open a **Device**, read its XML via the remote port, and build the GenApi node map.
4. Set features (pixel format, exposure, trigger) through the node map.
5. Open the **DataStream**, query the required buffer size (`PayloadSize`), allocate buffers, and *announce* then *queue* them.
6. Start acquisition on the stream and on the device (`AcquisitionStart`).
7. Wait on an event, retrieve a filled buffer, process or copy it, and **re-queue** it.
8. Stop acquisition, flush and revoke buffers, close the stream and device.

#### Python Example (Harvester with a GenTL Producer)

```python
from harvesters.core import Harvester

h = Harvester()
h.add_file("/opt/vendor/lib/producer.cti")   # path depends on the installed producer
h.update()

print([d.property_dict.get("model") for d in h.device_info_list])

ia = h.create(0)                              # first device
nm = ia.remote_device.node_map                # GenApi node map

nm.PixelFormat.value = "Mono8"
nm.ExposureAuto.value = "Off"
nm.ExposureTime.value = 5000.0                # microseconds, constrained by Min/Max
nm.TriggerMode.value = "Off"

ia.start()
try:
    for _ in range(10):
        with ia.fetch(timeout=2.0) as buffer:
            comp = buffer.payload.components[0]
            frame = comp.data.reshape(comp.height, comp.width)   # numpy view into the buffer
            print(frame.shape, frame.dtype, buffer.timestamp_ns)
finally:
    ia.stop()
    ia.destroy()
    h.reset()
```

The image array is a view of a buffer that is re-queued when the `with` block exits, so copy the data if it must outlive the block. Feature names, availability, and allowed enumeration values depend on the camera and its description file, so enumerate them rather than assuming them.

#### Design Guidance for GenICam Consumers

- Always read min/max/increment (`.min`, `.max`, `.inc`) before writing numeric features. Many sensors require widths and offsets to be multiples of 2, 4, or 8.
- Set features in a dependency-safe order: pixel format and region of interest (ROI) first, then frame rate and exposure (whose limits depend on the image size), then trigger configuration.
- Treat `pIsLocked` and `pIsAvailable` as live state. A feature can become read-only while acquisition is running, so configure before `AcquisitionStart`.
- Persist and restore configurations with **user sets** (`UserSetSelector`, `UserSetLoad`, `UserSetSave`) or by exporting features as a file (the GenICam persistence format), so deployments are reproducible.
- Prefer SFNC names. Use vendor-specific features (usually prefixed or in vendor categories) only when no standard equivalent exists, and isolate them.

---

### GigE Vision

#### Overview

GigE Vision is an AIA standard that defines how cameras are controlled and streamed over IP/Ethernet. It uses UDP for both the control and stream channels and relies on GenICam for the feature description. Typical benefits are cable lengths up to about 100 m on copper (standard Ethernet limits), multi-camera rigs through switches, Power over Ethernet, and the ability to use commodity NICs. Versions of the standard have added features such as chunk data, extended IDs, action commands, and support for higher-speed links. Check the specific version supported by the device.

#### Protocols

| Protocol | Purpose | Transport details |
| --- | --- | --- |
| **GVCP** (GigE Vision Control Protocol) | Device discovery, register read/write, events, action commands | UDP; the device listens on the well-known port 3956; uses an acknowledgement and retry scheme |
| **GVSP** (GigE Vision Streaming Protocol) | Image data streaming from device to host | UDP to a host-chosen port; packetized with leader, payload, and trailer packets |
| **Message channel** | Asynchronous events from the device (for example frame-start events) | UDP to a host port |

#### Device Discovery and Control Access

1. The host broadcasts a `DISCOVERY_CMD` on GVCP and devices respond with a `DISCOVERY_ACK` containing IP configuration, MAC, model, serial, and manufacturer information.
2. IP configuration of the device uses one or more of: **persistent IP**, **DHCP**, or **LLA** (link-local, 169.254.0.0/16). The camera tries them in priority order. The `FORCEIP` command can set a temporary address for a camera that is on the wrong subnet.
3. A host takes control by writing to the **Control Channel Privilege (CCP)** register. Privilege levels include exclusive control, control with switchover enabled, and read-only access (monitoring). Only one controller at a time may write.
4. The host keeps the connection alive by reading or writing within a **heartbeat timeout** (a configurable register). If the application crashes without releasing control, the camera releases it after the timeout, and a debugger breakpoint that pauses the application can cause the camera to drop control unless the heartbeat is disabled during debugging.

#### GVSP Packet Format and Frame Assembly

A frame (a "block") is sent as a sequence of UDP datagrams:

```plaintext
[ Leader packet ] [ Payload packet 1 ] ... [ Payload packet N ] [ Trailer packet ]
```

- Each packet carries a **block ID** (frame identifier) and a **packet ID** (position in the block), so the host can detect reordering and loss.
- The leader carries the payload type, timestamp, pixel format, and image dimensions. The trailer signals the end of the block.
- The host places each payload packet at the offset derived from its packet ID and the negotiated packet size, which allows out-of-order arrival to be reassembled correctly.
- Newer versions use an *extended ID* mode with larger block ID and packet ID fields, needed for very large frames or very high packet counts.

If packets are missing at the end of a block, the host can request a **packet resend** (GVCP `PACKETRESEND_CMD`), and the camera retransmits from a limited history buffer if it supports resend. Resend support, buffer depth, and behavior differ between devices.

#### Bandwidth, Packet Size, and Inter-Packet Delay

Payload bandwidth demand per camera:

$$B = W \cdot H \cdot \frac{\text{bpp}}{8} \cdot f$$

with width $W$, height $H$, bits per pixel $\text{bpp}$, and frame rate $f$ in frames per second. The wire rate is higher than this because of per-packet overhead. For a payload of $P$ bytes per packet and total header overhead of $O$ bytes (Ethernet, IP, UDP, GVSP headers), the efficiency is roughly:

$$\eta \approx \frac{P}{P + O}$$

Larger packets (jumbo frames, for example 9000-byte MTU) reduce overhead and interrupt load, which is why they are strongly recommended for high-rate cameras when the NIC and switches support them.

**Packet size** (`GevSCPSPacketSize`) must not exceed the path MTU minus headers. The camera typically offers a **packet size negotiation** (test packets) to find the largest working size.

**Inter-packet delay** (`GevSCPD`, in device ticks) spaces packets so that several cameras sharing one uplink do not burst simultaneously and overflow switch buffers. The frame transmission time should satisfy:

$$\sum_{i} B_i \cdot (1 + \text{overhead}) \le \text{link capacity} \cdot \eta_{\text{link}}$$

for all cameras $i$ sharing a link, where $\eta_{\text{link}}$ is a safety margin below 1 (leaving headroom is prudent, since sustained operation near the line rate invites drops [Inference: the appropriate margin depends on NIC, switch, and traffic]).

**Worked example.** A 2048 × 1536 Mono8 camera at 30 fps produces:

$$B = 2048 \times 1536 \times 1 \times 30 \approx 94.4\ \text{MB/s} \approx 755\ \text{Mbit/s}$$

That is already near the practical throughput of a 1 Gbit/s link, so a second camera on the same 1 GbE link would not fit. A multi-gigabit link (2.5G/5G/10G) or separate NICs per camera would be required.

#### Linux Host Tuning

Packet loss at the host is the most common GigE Vision problem, and it is usually a receive-path configuration issue:

```bash
# Enable jumbo frames on the camera-facing NIC (camera and switches must support it)
sudo ip link set dev enp3s0 mtu 9000

# Increase socket receive buffer limits (values are starting points, tune for the rate)
sudo sysctl -w net.core.rmem_max=33554432
sudo sysctl -w net.core.rmem_default=33554432

# Increase NIC ring buffers (check supported maxima first)
ethtool -g enp3s0
sudo ethtool -G enp3s0 rx 4096

# Relax reverse path filtering if the camera is on a link-local or different subnet
sudo sysctl -w net.ipv4.conf.enp3s0.rp_filter=0
```

Other measures: use a dedicated NIC or VLAN per camera group, disable energy-efficient Ethernet, keep firewall rules from dropping UDP from the camera, pin NIC interrupts and the receive thread to isolated CPU cores, and consider vendor *filter drivers* or kernel-bypass receive paths where offered, since they reduce CPU load at high rates. Results vary with kernel, NIC, and switch hardware.

#### Timestamps, Triggering, and Synchronization

- **Device timestamp:** the camera has a free-running tick counter (`GevTimestampTickFrequency`, `GevTimestampValue`), and a timestamp is included in the GVSP leader (and optionally in chunk data). Map device ticks to host time with a windowed-minimum or linear-fit estimator rather than trusting arrival time.
- **Hardware trigger:** a digital input line (`TriggerSource = Line1`) starts exposure, which is the tightest synchronization method for multi-camera rigs.
- **Action commands:** a GVCP broadcast that makes several cameras act simultaneously on the network (for example trigger an acquisition). The timing precision depends on network jitter unless *scheduled* action commands are used with synchronized device clocks.
- **PTP (IEEE 1588):** many GigE cameras support PTP so that device timestamps share a network-wide clock (`PtpEnable`, `PtpStatus`). Combined with scheduled action commands this enables synchronized capture without dedicated trigger wiring.

#### Common GigE Vision Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Camera not discovered | Wrong subnet, rp_filter, firewall, host NIC without an address in the camera's subnet |
| Frequent incomplete frames | Insufficient socket buffer, small MTU with high rate, congested switch, CPU starvation |
| Works at low rate, fails at full rate | Link saturation or overhead underestimated |
| Control lost unexpectedly | Heartbeat timeout expired (paused debugger, blocked thread) |
| Frames out of order or duplicated | Multiple NIC paths or link aggregation reordering packets |
| Overheating or throttling | Camera thermal limits, check `DeviceTemperature` |

---

### USB3 Vision

#### Overview

USB3 Vision is an AIA standard for machine-vision cameras on USB 3.x. It builds on the USB device model, uses GenICam for features, and uses GenCP for the control channel. It targets compact installations, a single cable that carries data and power, and high bandwidth with low CPU use through bulk transfers.

#### Device Model and Endpoints

A USB3 Vision device exposes a vendor-neutral interface class (the machine-vision *Miscellaneous* device class with a specific interface protocol) with these interfaces:

| Interface | Purpose | Transfer type |
| --- | --- | --- |
| **Control** | GenCP register access and device control | Bulk endpoints (command out, acknowledge in) |
| **Event** (optional) | Asynchronous device events | Bulk in |
| **Streaming** (optional, one or more) | Image and metadata payload | Bulk in |

The device also exposes a **device descriptor** with identifying GUIDs, and the location of its GenICam XML (stored on the device, or referenced by a URL).

#### Stream Format

Each frame is carried as a **leader**, a series of payload transfers, and a **trailer**. The host queues multiple large bulk transfers so that the xHCI controller can write frame data directly into host memory by DMA. The negotiation parameters in the streaming interface registers include the maximum leader/trailer size, the payload transfer size, and the payload transfer count, so that the transfer size is aligned to the host controller's constraints. A larger transfer size improves efficiency and reduces CPU overhead.

#### Bandwidth

USB 3.0 (5 Gbit/s signaling, "SuperSpeed") achieves a sustained payload throughput in practice of roughly 350–400 MB/s, and 10 Gbit/s signaling (USB 3.1 Gen 2 or later) supports higher rates. These practical numbers depend on the host controller, drivers, cable, and other devices on the bus [Inference: representative values, not guaranteed]. Use the same bandwidth formula as for GigE Vision, and compare against the practical, not the nominal, figure.

#### Practical Considerations

| Topic | Guidance |
| --- | --- |
| **Cable length** | Passive cables are limited to a few meters at full speed. Longer runs need active cables, optical extenders, or repeaters, and cable quality is a leading cause of intermittent faults. |
| **Host controller** | Controller chipset and driver quality matter. Dedicated PCIe USB3 host adapters (one controller per camera or per pair) often outperform shared root hubs. |
| **Hubs** | Bandwidth is shared across ports behind a hub, and hub chipsets vary in behavior. Avoid hubs for high-rate cameras. |
| **Power** | USB supplies limited bus power (often up to about 4.5 W at USB 3.0). Cameras that exceed it need external power. |
| **Hot-plug** | The driver must handle disconnect and re-enumeration at any time, releasing buffers cleanly and recovering. |
| **Linux specifics** | Many USB3 Vision stacks use `libusb`. Install `udev` rules for device permissions, and in some setups raise the usbfs memory limit (for example `usbcore.usbfs_memory_mb`) so that several large transfers can be queued. |
| **Latency** | Bulk transfers have no guaranteed latency (no reserved bandwidth), so heavy bus contention increases jitter. For deterministic timing, use hardware triggering and device timestamps. |
| **Power management** | Disable USB autosuspend for camera devices, since suspend and resume interrupt streaming. |

```bash
# Example udev rule (replace the vendor ID with the camera's)
echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="1234", MODE="0666", GROUP="plugdev"' | \
  sudo tee /etc/udev/rules.d/99-usb3vision.rules
sudo udevadm control --reload-rules && sudo udevadm trigger

# Raise usbfs buffer limit (value in MB; persistent setting is via kernel parameter or modprobe)
echo 1000 | sudo tee /sys/module/usbcore/parameters/usbfs_memory_mb

# Disable autosuspend globally for the running system
echo -1 | sudo tee /sys/module/usbcore/parameters/autosuspend
```

#### Common USB3 Vision Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Camera enumerates as USB 2.0 | Poor cable, non-SuperSpeed port, hub limitation |
| Random disconnects | Marginal cable, power shortfall, autosuspend, EMI |
| Dropped or incomplete frames | Bandwidth contention, too few queued transfers, host controller quirks |
| Cannot open device | Missing `udev` permissions, another process holds the device |
| Slow startup or odd timing | Shared bus with other high-bandwidth devices |

---

### GigE Vision vs USB3 Vision

| Aspect | GigE Vision | USB3 Vision |
| --- | --- | --- |
| Transport | UDP over IP/Ethernet | USB 3.x bulk transfers |
| Control protocol | GVCP | GenCP over USB |
| Stream protocol | GVSP (packets, resend possible) | Bulk transfers (reliable at the USB layer) |
| Typical cable reach | Up to about 100 m copper, longer with fiber | A few meters passive, longer with active or optical |
| Multi-camera | Switches, NIC per camera, PTP sync | Multiple host controllers, hubs share bandwidth |
| Power | PoE available | Bus power (limited) or external |
| Loss handling | Application-visible packet loss, resend in some cameras | Transport is reliable, but overload still drops frames |
| Latency determinism | Good with dedicated links and tuned hosts | Depends on bus load |
| Typical cost | Higher (NIC, switch, cameras) | Lower |
| Best for | Distributed rigs, long runs, industrial cells | Compact, short-cable, cost-sensitive systems |

---

### MIPI CSI-2

#### Overview

MIPI CSI-2 (Camera Serial Interface 2) is the MIPI Alliance's serial interface between an image sensor and an application processor. It is not a "camera control" standard like GenICam. It specifies how pixel data and associated packets travel over a high-speed differential serial link, while camera *control* (exposure, gain, mode) happens on a separate low-speed bus, usually **I²C** (or I3C/CCI, the Camera Control Interface).

It dominates embedded robotics hardware because it is power efficient, compact, and supported by SoC vendors' camera receivers and ISPs (for example in NVIDIA Jetson, Raspberry Pi, i.MX, Qualcomm, and Rockchip platforms).

#### Layers

| Layer | Content |
| --- | --- |
| **Application** | Image data (pixel formats), embedded metadata |
| **Pixel-to-byte / Protocol** | Packs pixels into bytes, builds packets with header and checksum or CRC, supports virtual channels and data types |
| **Lane management** | Distributes bytes across lanes and merges at the receiver |
| **Physical (PHY)** | **D-PHY**, **C-PHY**, or **A-PHY** (long-reach automotive) electrical signaling |

#### Physical Layers

| PHY | Signaling | Notes |
| --- | --- | --- |
| **D-PHY** | One clock lane plus 1 to 4 data lanes (more in some versions), differential pairs; low-power and high-speed modes | Most widely used in embedded boards |
| **C-PHY** | 3-wire "trios" with embedded clock using three-level signaling | Higher throughput per wire, used in high-resolution mobile sensors |
| **A-PHY** | Long-reach asymmetric link for automotive (up to about 15 m) | Used in automotive serializer-style designs |

D-PHY aggregate throughput scales with lane count $L$ and per-lane rate $R_\ell$:

$$R_{\text{link}} = L \cdot R_\ell$$

and the usable pixel throughput is less than the raw link rate because of packet overhead and blanking. A feasibility check is:

$$W \cdot H \cdot \text{bpp} \cdot f \cdot (1 + \epsilon_{\text{blank}}) \le L \cdot R_\ell \cdot \eta_{\text{proto}}$$

with $\epsilon_{\text{blank}}$ representing horizontal and vertical blanking overhead and $\eta_{\text{proto}}$ the protocol efficiency. Sensor datasheets usually state the supported combination of resolution, frame rate, lane count, and lane rate as sensor *modes*.

**Worked example.** A 3840 × 2160 sensor at 10-bit RAW and 30 fps needs a pixel payload of:

$$3840 \times 2160 \times 10 \times 30 \approx 2.49\ \text{Gbit/s}$$

With 5–10 % blanking and protocol overhead, a 4-lane D-PHY configuration at 1.5 Gbit/s per lane (6 Gbit/s aggregate) has sufficient headroom, while a 2-lane link at 1.0 Gbit/s per lane (2 Gbit/s aggregate) does not.

#### Packet Structure

A CSI-2 transmission is a sequence of **short packets** and **long packets**:

```plaintext
Frame Start (FS, short) 
  Line Start (LS, short, optional)
    Long packet: [Packet Header (data type, virtual channel, word count, ECC)] [Payload] [Packet Footer (CRC-16)]
  Line End (LE, short, optional)
  ... repeated for every line ...
Frame End (FE, short)
```

- The **Data Identifier** byte encodes a **virtual channel (VC)** and a **data type (DT)**. Virtual channels let multiple streams share one physical link (for example several cameras behind a deserializer hub), and data types identify the content (for example RAW8, RAW10, RAW12, YUV422 8-bit, RGB888, embedded 8-bit non-image data).
- The header is protected by an ECC that can correct single-bit errors, and the payload by a 16-bit CRC.
- **Embedded data lines** carry sensor metadata such as exposure time and gain for the corresponding frame, a very useful source of exact per-frame settings for downstream algorithms.
- Newer CSI-2 versions add features such as extended virtual channels, Smart Region of Interest, and Always-On sentinel conditions, and many features are optional. Verify what the SoC receiver and the sensor actually implement.

#### Linux Software Stack (V4L2, Media Controller, libcamera)

Unlike GenICam cameras, a CSI-2 camera is not a single device. It is a *pipeline* of kernel entities that user space configures.

```mermaid
flowchart LR
    SEN["Image sensor sub-device (I2C control)"] -->|"CSI-2 link"| CSI["CSI-2 receiver sub-device"]
    CSI --> ISP["ISP (optional sub-device)"]
    ISP --> VID["Video node /dev/videoN (DMA capture)"]
    CSI --> VID
    DT["Device Tree: endpoints, lanes, clocks, regulators"] -.-> SEN
    DT -.-> CSI
```

Components:

- **Sensor driver** (a V4L2 sub-device): controls exposure, gain, flip, and mode over I²C, and exposes selectable formats and frame sizes. Many are upstream in the Linux kernel, while others are vendor-supplied.
- **CSI-2 receiver driver**: configures the receiver PHY (lane count, lane rate) and writes incoming data by DMA into buffers.
- **ISP** (if present): demosaics, denoises, applies auto-exposure, auto-white-balance, and lens-shading correction. It may be hardware inside the SoC, controlled by a closed or open "3A" algorithm library.
- **Device Tree**: describes the physical wiring, including the sensor's I²C address, reset and power GPIOs, clocks, regulators, and the CSI-2 endpoint with `data-lanes` and `link-frequencies`.
- **Media controller API**: exposes the topology as entities, pads, and links so that user space (or a framework) can inspect and configure them. This is the main difference from a simple UVC webcam.
- **libcamera** (a userspace framework) or vendor pipelines (for example NVIDIA Argus, GStreamer plugins) hide the pipeline complexity and run the 3A algorithms for raw sensors.

Representative Device Tree fragment (illustrative, with property names from the video-interface bindings; node names and compatible strings vary by sensor and platform):

```dts
&i2c2 {
    camera@1a {
        compatible = "vendor,sensor-model";
        reg = <0x1a>;
        clocks = <&cam_clk>;
        reset-gpios = <&gpio3 14 GPIO_ACTIVE_LOW>;
        avdd-supply = <&reg_cam_avdd>;
        dovdd-supply = <&reg_cam_dovdd>;
        dvdd-supply = <&reg_cam_dvdd>;

        port {
            sensor_out: endpoint {
                remote-endpoint = <&csi_in>;
                data-lanes = <1 2>;                 /* 2-lane D-PHY */
                link-frequencies = /bits/ 64 <456000000>;
                clock-noncontinuous;
            };
        };
    };
};
```

Inspecting and configuring a pipeline from the command line:

```bash
# List media devices and their topology
media-ctl -p -d /dev/media0

# Set the sensor output format (names depend on the platform and driver)
media-ctl -d /dev/media0 --set-v4l2 '"imx219 10-0010":0[fmt:SRGGB10_1X10/1920x1080]'

# List formats the capture node supports
v4l2-ctl -d /dev/video0 --list-formats-ext

# Capture raw frames to a file
v4l2-ctl -d /dev/video0 --set-fmt-video=width=1920,height=1080,pixelformat=RG10 \
         --stream-mmap --stream-count=100 --stream-to=frames.raw

# Using libcamera
cam --list
cam -c 1 --capture=10 --file=frame-#.bin
```

Entity names, pad indices, and supported formats vary by platform, kernel version, and sensor driver.

#### Python Example (Reading Frames via V4L2 with OpenCV)

```python
import cv2

cap = cv2.VideoCapture(0, cv2.CAP_V4L2)
cap.set(cv2.CAP_PROP_FRAME_WIDTH, 1280)
cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 720)
cap.set(cv2.CAP_PROP_FPS, 30)

if not cap.isOpened():
    raise RuntimeError("cannot open camera")

for _ in range(30):
    ok, frame = cap.read()
    if not ok:
        break
    print(frame.shape)

cap.release()
```

This path works only when the platform presents the sensor as a ready-to-use `/dev/video` node (typically ISP-processed output). Raw sensors on complex pipelines usually need `media-ctl` setup, libcamera, or a vendor framework first. For robotics, GStreamer pipelines that use hardware-accelerated elements are common (element names depend on the platform):

```bash
gst-launch-1.0 nvarguscamerasrc sensor-id=0 ! \
  'video/x-raw(memory:NVMM),width=1920,height=1080,framerate=30/1' ! \
  nvvidconv ! 'video/x-raw,format=BGRx' ! videoconvert ! appsink
```

#### Synchronization and Timing on CSI-2

- **Timestamps** come from the kernel's V4L2 buffer (`v4l2_buffer.timestamp`), whose meaning (start of frame, end of frame, or DMA completion) depends on the receiver driver and is indicated by the buffer timestamp-source flags. Some drivers record the time of the frame-start interrupt, and others the time the buffer completed.
- **Hardware sync:** many global-shutter and some rolling-shutter sensors have a **FSIN/XVS/trigger** pin for external frame synchronization (a master sensor drives a slave), and a **strobe** output that marks exposure. Multi-camera robots commonly wire these between sensors.
- **Metadata:** embedded-data lines or a metadata video node carry the actual exposure and gain applied to each frame, which is more reliable than assuming the requested values were applied (sensors often apply settings with a latency of one or more frames).
- **Rolling vs global shutter:** the driver or calibration should record the line readout time for rolling-shutter compensation.

#### Common CSI-2 Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Sensor not detected on I²C | Power sequencing, wrong address, missing clock, wrong Device Tree |
| Stream starts but no frames arrive | Lane count or link frequency mismatch, wrong data type or pixel format, PHY not configured |
| Corrupted or shifted images | Marginal signal integrity, cable too long or poor impedance control, wrong lane order or polarity |
| Occasional CRC or ECC errors | Cable or connector quality, EMI, lane rate too high for the board |
| Black or wrongly colored frames | Missing ISP tuning file or bad Bayer order handling |
| Auto-exposure absent | No 3A algorithms running because a raw pipeline was used without an ISP stack |

---

### Choosing a Standard

```mermaid
flowchart TD
    A["Need a camera for a robot or automation cell"] --> B{"Host is an embedded SoC with CSI receiver, and the camera is on the board or within about 30 cm?"}
    B -- "Yes" --> C["MIPI CSI-2 (V4L2, libcamera, vendor ISP)"]
    B -- "No" --> D{"Cable longer than about 5 m, or many cameras on one network?"}
    D -- "Yes" --> E["GigE Vision (GenICam), PoE, dedicated NICs or switch, PTP"]
    D -- "No" --> F{"Need maximum bandwidth with a short cable and low cost?"}
    F -- "Yes" --> G["USB3 Vision (GenICam), dedicated host controllers"]
    F -- "No" --> H["Either GigE Vision or USB3 Vision, decide on ecosystem and sync needs"]
    C --> I["Need long reach on an embedded platform?"]
    I -- "Yes" --> J["Use a serializer/deserializer link (GMSL or FPD-Link) that carries CSI-2"]
```

Summary comparison:

| Aspect | GigE Vision | USB3 Vision | MIPI CSI-2 |
| --- | --- | --- | --- |
| Standardizes | Transport + control + streaming | Transport + control + streaming | Sensor-to-SoC link and packet protocol |
| Feature control | GenICam (XML, SFNC) | GenICam (XML, SFNC) | I²C registers via V4L2 controls / libcamera (no GenICam) |
| Camera abstraction | Complete camera with on-board processing | Complete camera with on-board processing | Often a bare sensor plus SoC ISP |
| Typical reach | Up to about 100 m copper | A few meters (more with active/optical) | Centimeters (board or short flex), longer via SerDes |
| Throughput (representative) | 1 to 10 Gbit/s links | 5 to 10 Gbit/s signaling | Several Gbit/s per link (lane-count dependent) |
| Typical hosts | PC, industrial computer, edge server | PC, industrial computer, edge computer | Embedded SoC (Jetson, i.MX, Raspberry Pi) |
| Synchronization | Hardware trigger, PTP, action commands | Hardware trigger (device timestamps) | FSIN/XVS pins, SoC-level sync |
| CPU load | Moderate (UDP stack, mitigated with tuning) | Low (bulk DMA) | Lowest (DMA straight to memory) |
| Hot-plug | Yes (network) | Yes (USB) | No (typically fixed wiring) |
| Typical cost | Higher | Lower | Lowest per sensor, higher integration effort |

---

### Pixel Formats (PFNC and Beyond)

GenICam's **PFNC** defines names like `Mono8`, `Mono10`, `Mono12`, `Mono12Packed`, `BayerRG8`, `BayerRG10`, `YUV422_8`, `RGB8`, `BGR8`, and `Coord3D_ABC32f` (3D coordinates). V4L2 and MIPI use different identifiers for equivalent layouts (for example `V4L2_PIX_FMT_SRGGB10`, `V4L2_PIX_FMT_YUYV`, and media bus codes such as `MEDIA_BUS_FMT_SRGGB10_1X10`). Mappings:

| PFNC | V4L2 (FourCC) | Notes |
| --- | --- | --- |
| `Mono8` | `GREY` | 8-bit grayscale |
| `BayerRG8` | `RGGB` | 8-bit Bayer, red-green on the first row |
| `BayerRG10` | `RG10` | 10 bits stored in 16-bit words |
| `BayerRG10Packed` | `pRAA` (MIPI CSI-2 packed) | 4 pixels in 5 bytes |
| `YUV422_8_UYVY` | `UYVY` | Packed 4:2:2 |
| `RGB8` | `RGB3` | Packed 24-bit RGB |

Design considerations:

- **Stride and padding:** a row in memory may be longer than `width × bytes_per_pixel`, so use the reported stride (`pitch`).
- **Packed formats** save bandwidth but require unpacking. For 10-bit packed MIPI RAW10, every 5 bytes hold 4 pixels (4 bytes of the upper 8 bits of each pixel, followed by one byte holding the 4 pairs of lower 2 bits).
- **Bit depth versus bandwidth:** choose the lowest depth that meets the algorithm's dynamic range requirement, because it directly reduces bandwidth and memory traffic.
- **Debayering location:** doing it on the camera, in the ISP, on the GPU, or on the CPU is a trade among bandwidth (raw is smaller than RGB), latency, and flexibility.

**Example** (unpacking MIPI RAW10 with NumPy)

```python
import numpy as np

def unpack_raw10(buf: bytes, width: int, height: int, stride: int) -> np.ndarray:
    """Unpack CSI-2 packed RAW10 (4 pixels per 5 bytes) to uint16 values 0..1023."""
    raw = np.frombuffer(buf, dtype=np.uint8).reshape(height, stride)
    groups = width // 4
    data = raw[:, : groups * 5].reshape(height, groups, 5).astype(np.uint16)
    out = np.empty((height, groups, 4), dtype=np.uint16)
    for i in range(4):
        low = (data[:, :, 4] >> (2 * i)) & 0x3
        out[:, :, i] = (data[:, :, i] << 2) | low
    return out.reshape(height, groups * 4)
```

---

### Triggering and Chunk Data

#### Trigger Modes (SFNC-Based)

| Mode | Behavior | Use |
| --- | --- | --- |
| Free-run (`TriggerMode = Off`) | Camera exposes continuously at `AcquisitionFrameRate` | General video |
| Hardware frame trigger | An input edge (`TriggerSource = LineN`, with `TriggerActivation`) starts one exposure | Synchronized capture, conveyor tracking |
| Software trigger | `TriggerSoftware` command from the host | Simple on-demand capture (timing jitter from host and transport) |
| Frame burst start | One trigger yields several frames | Burst capture |
| Exposure active output | Camera drives an output line during exposure | Strobe lighting control, syncing other devices |
| Action command (GigE Vision) | Network-broadcast trigger | Multi-camera sync without wiring |

The relationship between trigger timing and the readout can be summarized as follows. For a global-shutter sensor triggered at $t_0$ with exposure $t_{\text{exp}}$ and an internal trigger latency $\delta_{\text{trig}}$ (given in the datasheet, often microseconds), the mid-exposure time is:

$$t_{\text{mid}} = t_0 + \delta_{\text{trig}} + \frac{t_{\text{exp}}}{2}$$

The maximum trigger rate is bounded by the sensor's readout time $t_{\text{readout}}$ and the transport (a new trigger during readout or while the previous frame cannot yet be sent is ignored or produces an error, depending on the camera).

#### Chunk Data (Per-Frame Metadata)

Enabling chunk data makes the camera append metadata to each frame, in the same stream, with an identifier per chunk. Common chunks are the frame timestamp, the actual exposure time and gain used, the trigger counter, and the line status.

```python
nm.ChunkModeActive.value = True
for name in ("Timestamp", "ExposureTime", "Gain"):
    nm.ChunkSelector.value = name
    nm.ChunkEnable.value = True
```

Using chunk data to record the actual exposure and timestamp per frame is more reliable than correlating with the commanded values, particularly under auto-exposure.

---

### Integration Patterns for Robotics

#### Open-Source and Common Libraries

| Library / tool | Role |
| --- | --- |
| **Aravis** | Open-source GenICam camera library for GigE Vision and USB3 Vision on Linux (GObject-based, used by several ROS drivers) |
| **Harvester** (with a GenTL producer) | Python GenICam consumer |
| **GenICam reference implementation** (GenApi, GenTL) | Standards-based parsing and node map handling |
| **Vendor SDKs** | Proprietary APIs that include optimized GigE Vision and USB3 Vision stacks and diagnostics |
| **V4L2 / v4l-utils** | Linux video capture and media controller tools |
| **libcamera** | Camera framework for CSI-2 raw sensors and ISP pipelines |
| **GStreamer** | Pipeline framework often used with hardware-accelerated elements on embedded SoCs |

The exact ROS driver packages differ by ROS distribution and maintenance status, so check which are currently maintained for the target distribution.

#### Architecture Recommendations

1. **Hide the transport behind an interface.** A `CameraSource` abstraction with implementations for GenICam, V4L2, and a file replay lets the perception pipeline run on any camera and in simulation.

```cpp
#include <cstdint>
#include <memory>
#include <optional>
#include <string>

struct Frame {
  int64_t stamp_ns;            // measurement (exposure) time on the host clock
  uint32_t width, height, stride;
  std::string pixel_format;    // PFNC-style name
  double exposure_us;          // actual value from chunk or metadata when available
  double gain_db;
  uint64_t sequence;
  std::shared_ptr<const uint8_t[]> data;
};

class CameraSource {
 public:
  virtual ~CameraSource() = default;
  virtual bool configure(const std::string& yaml_config) = 0;
  virtual bool start() = 0;
  virtual std::optional<Frame> next(int timeout_ms) = 0;
  virtual void stop() = 0;
};
```

2. **Detect and report dropped frames** using the transport's block IDs (GigE Vision), frame counters (chunk data), or V4L2 sequence numbers, and expose them in diagnostics.
3. **Manage buffers as a pool** with zero-copy hand-off where possible (DMABUF on CSI-2 platforms, memory-mapped transport buffers on GenICam), and copy only when the consumer must hold data longer than the pool allows.
4. **Version and load configuration from files** (GenICam user sets or exported feature files, Device Tree overlays), not from hand-typed values.
5. **Monitor health:** temperature, link speed, dropped packets, incomplete frames, resend counts, and reconnections. Raise a degraded state before the data becomes unusable.
6. **Plan the synchronization topology up front:** a shared hardware trigger or PTP domain for all cameras (and the IMU or LiDAR when fused), because it is difficult to retrofit.

---

### Selection and Validation Checklist

| Item | Question to answer |
| --- | --- |
| Bandwidth | Does the required resolution, bit depth, and frame rate fit within the *practical* link throughput with margin? |
| Reach | What cable length and routing are needed, and is the link rated for it? |
| Synchronization | Is a hardware trigger, PTP, or a sync pin available and wired? |
| Host support | Does the host have the NICs, USB controllers, or CSI receivers (and drivers) required? |
| Software stack | Is a maintained GenICam, V4L2, or ROS driver available for the target OS and distribution? |
| Latency | Is the end-to-end latency (exposure to application) acceptable and measured? |
| Power | Does the interface (PoE, USB bus power, board regulator) meet the camera's needs? |
| Environment | Are connectors and cables rated for vibration, flex, and EMI (industrial M12 connectors, screw-lock USB, shielded cables)? |
| Compliance | Does the camera declare conformance to the specific standard version (for example through vendor documentation or conformance listings)? |
| Recovery | Does the driver handle disconnect, reconnect, and power cycling cleanly? |

Validation tests: run a long-duration soak test at full rate (hours), inject load on the host CPU and network, unplug and reconnect the camera, trigger at the maximum rate, and compare device timestamps against an external reference. Behavior varies with host hardware and firmware revision.

---

### Common Pitfalls

1. Assuming that every GenICam feature in a vendor's SDK is an SFNC-standard feature, and then hardcoding vendor names into portable code.
2. Writing numeric features without checking min, max, and increment, causing silent clamping or errors.
3. Changing pixel format or ROI while streaming, or configuring features in an order that violates dependencies.
4. Leaving the GigE Vision heartbeat enabled during debugging, so the camera drops control at a breakpoint.
5. Testing GigE Vision with a single camera and then discovering the network cannot carry several at full rate.
6. Ignoring MTU and socket buffer settings, and attributing packet loss to the camera.
7. Using USB hubs, long passive cables, or shared controllers for high-rate USB3 Vision cameras.
8. Treating a CSI-2 sensor like a UVC webcam, ignoring the media pipeline, ISP tuning, and Device Tree configuration.
9. Using the buffer arrival time as the exposure time instead of a device timestamp, trigger time, or metadata.
10. Assuming requested exposure and gain were applied on the frame they were requested, when many sensors apply them with a frame or more of latency.
11. Not copying frame data that lives in a re-queued transport buffer, resulting in corrupted frames.
12. Ignoring stride and packed pixel layouts when interpreting raw buffers.

---

**Key Points**

- GenICam standardizes *how cameras are described and controlled* (GenApi XML, SFNC names, GenTL producer/consumer API, PFNC pixel formats). GigE Vision and USB3 Vision standardize the *transports* beneath it, and MIPI CSI-2 is a separate sensor-to-SoC link that is controlled through V4L2, the media controller, and libcamera or vendor frameworks.
- GigE Vision uses GVCP (control, port 3956) and GVSP (UDP streaming with leader, payload, trailer packets and optional resend). It scales to long cables and multi-camera networks but needs careful NIC, MTU, socket buffer, and bandwidth planning.
- USB3 Vision uses GenCP over bulk endpoints and large bulk transfers for streaming, giving high bandwidth and low CPU load over short cables, while depending on host controller quality, cable quality, and bus sharing.
- MIPI CSI-2 moves packetized pixel data over D-PHY, C-PHY, or A-PHY lanes with virtual channels, data types, ECC, and CRC, and requires Device Tree, kernel sub-device drivers, and an ISP or libcamera pipeline to become a usable camera.
- Bandwidth planning uses $B = W \cdot H \cdot \text{bpp}/8 \cdot f$ against practical (not nominal) link capacity, and timing correctness depends on device timestamps, chunk or embedded metadata, and hardware triggers or PTP.
- Robust integration hides transports behind an interface, tracks dropped frames, uses buffer pools, loads configuration from files, and validates under stress.

**Conclusion**

Choosing and integrating a camera interface is a systems decision as much as a driver one. GenICam gives a uniform control model across GigE Vision and USB3 Vision, so software can be portable across vendors, while MIPI CSI-2 trades that portability for compactness, low power, and tight SoC integration. Success depends on matching the standard to the reach, bandwidth, synchronization, and platform constraints of the robot, then applying the transport-specific tuning (jumbo frames and socket buffers for GigE Vision, controller and cable quality for USB3 Vision, lane and Device Tree configuration for CSI-2). Specification versions, feature support, and platform behavior vary, so confirm them against the camera's documentation and validate on the target hardware.

**Related Topics**

- GenICam GenApi node map internals and the GenICam persistence format
- GigE Vision action commands, scheduled triggers, and PTP-based multi-camera synchronization
- Link aggregation, multi-gigabit Ethernet, and network design for camera arrays
- USB3 Vision host controller selection, optical USB extenders, and USB-C connectors
- CoaXPress, Camera Link HS, and other high-bandwidth machine-vision interfaces
- MIPI CSI-2 on SerDes links (GMSL, FPD-Link) and multi-camera aggregation
- V4L2 media controller topology, Device Tree bindings, and sensor driver development
- libcamera pipeline handlers, ISP tuning, and 3A algorithms
- Rolling-shutter modeling and camera-IMU temporal calibration
- Zero-copy image pipelines (DMABUF, GPU interop, shared memory) for robotics middleware