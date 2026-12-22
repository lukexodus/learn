## Machine Vision Interfaces: GigE Vision, GenICam, USB3 Vision, Camera Link, CoaXPress


### Overview

A **machine vision interface** is the combination of a physical link, a transport protocol, and a control and description layer that carries images from an industrial camera to a host (a PC, an embedded vision controller, or a frame grabber) and carries commands and parameters in the opposite direction. The interface determines **bandwidth, cable length, latency, determinism, power delivery, cost, and software compatibility**.

Two different layers must be distinguished:

- **Transport and physical layer standards:** how bits move between camera and host. Examples are **GigE Vision**, **USB3 Vision**, **Camera Link**, **Camera Link HS**, **CoaXPress**, and **CoaXPress-over-Fiber**.
- **Camera description and control standard:** **GenICam** (Generic Interface for Cameras) is the common programming interface that sits above all of these transports. It describes camera features in a machine-readable XML file and provides a uniform API, so application code does not depend on a vendor or an interface.

The standards are maintained by the **A3 (Association for Advancing Automation)** machine vision group, **EMVA** (European Machine Vision Association) for GenICam, and **JIIA** (Japan Industrial Imaging Association) for CoaXPress and Camera Link HS. A3 publishes GigE Vision, USB3 Vision, Camera Link, and Camera Link HS. Camera Link HS is mentioned for context only and is not covered in depth.

Machine vision cameras are sensor-level devices. In a plant they usually connect to a vision PC, a smart-camera controller, or an edge device. Results (pass/fail, position, identification) are then passed to a PLC over fieldbus, industrial Ethernet, or discrete I/O. The image data path is therefore normally separate from the control network.

```mermaid
flowchart LR
    subgraph CAM["Camera"]
        SENS["Image sensor"] --> FPGA["FPGA or ISP: readout, correction, formatting"]
        XML["GenICam XML description"]
    end
    FPGA -->|"GigE Vision (GVSP over UDP)"| NIC["Ethernet NIC"]
    FPGA -->|"USB3 Vision"| XHCI["USB3 host controller"]
    FPGA -->|"Camera Link"| FG1["Camera Link frame grabber"]
    FPGA -->|"CoaXPress"| FG2["CoaXPress frame grabber"]
    NIC --> SDK["GenTL producer plus GenApi and application"]
    XHCI --> SDK
    FG1 --> SDK
    FG2 --> SDK
    SDK --> PLC["Results to PLC, MES, or robot"]
```

**Key Points**

- **GenICam** unifies how features (exposure, gain, trigger, pixel format) are described and accessed, independent of the transport.
- **GigE Vision** uses standard Ethernet cabling and switches, cable lengths up to 100 m on copper, and flexible multi-camera topologies. Its performance depends on correct network and driver configuration.
- **USB3 Vision** gives about 5 Gbit/s signaling over simple, low-cost cabling, with a limited cable length of a few metres without active extension.
- **Camera Link** is a mature, deterministic, frame-grabber-based interface with a maximum of about 850 MB/s (Full/80-bit configuration) and short cables.
- **CoaXPress** carries high-speed video, control, trigger, and power over coaxial cable, with up to 12.5 Gbit/s per cable in CXP-12 and long reach at lower speeds.
- The correct choice depends on **bandwidth, cable length, determinism, cost, existing infrastructure, and software ecosystem**.

### Bandwidth Fundamentals

#### Image Data Rate

The raw data rate from a camera is determined by resolution, frame rate, and pixel format:

$$R=W\cdot H\cdot f_{fps}\cdot b_{px}$$

where $W$ and $H$ are the image width and height in pixels, $f_{fps}$ is the frame rate, and $b_{px}$ is the number of bits per pixel (for example 8, 10, 12 for monochrome, 24 for RGB, 8 for Bayer raw).

**Example**

A 5-megapixel monochrome camera (2448 × 2048 pixels, 8 bits per pixel) at 60 frames per second:

```python
def data_rate_mbit(w, h, fps, bits):
    bps = w * h * fps * bits
    return bps / 1e6, bps / 8 / 1e6

mbit, mbyte = data_rate_mbit(2448, 2048, 60, 8)
print(f"{mbit:.1f} Mbit/s = {mbyte:.1f} MB/s")
```

**Output**

```text
2406.4 Mbit/s = 300.8 MB/s
```

This exceeds the payload capacity of 1 Gigabit Ethernet (about 940 Mbit/s or roughly 117 MB/s usable), but it fits within 10 GigE and USB3 (about 400 MB/s practical throughput).

#### Maximum Frame Rate from Link Capacity

$$f_{max}=\frac{C_{link}\cdot\eta}{W\cdot H\cdot b_{px}}$$

where $C_{link}$ is the nominal link capacity in bit/s and $\eta$ is the protocol efficiency (the fraction of capacity available as image payload).

**Example**

The same 5-megapixel, 8-bit camera on 1 GigE with $\eta\approx0.94$:

$$f_{max}=\frac{10^{9}\times0.94}{2448\times2048\times8}\approx23.4\ \text{fps}$$

The same camera at 10 bit per pixel gives about 18.7 fps, which shows the effect of pixel format on frame rate.

#### Pixel Formats and Packing

Pixel formats are defined by the **GenICam Pixel Format Naming Convention (PFNC)**. Examples are `Mono8`, `Mono10`, `Mono12`, `Mono12Packed`, `BayerRG8`, `RGB8`, and `YUV422_8`. **Packed formats** remove unused bits so that, for instance, two 12-bit pixels occupy 3 bytes rather than 4, which lowers bandwidth by 25 % compared with the unpacked 16-bit container.

| Pixel format | Bits per pixel on wire | Relative bandwidth (vs Mono8) |
| --- | --- | --- |
| Mono8 | 8 | 1.0 |
| Mono10Packed | 10 | 1.25 |
| Mono12Packed | 12 | 1.5 |
| Mono12 (16-bit container) | 16 | 2.0 |
| BayerRG8 | 8 | 1.0 |
| RGB8 | 24 | 3.0 |

Sending **Bayer raw** and demosaicing on the host cuts bandwidth to one third of RGB8 for a color camera.

#### Interface Comparison

| Property | GigE Vision (1 GbE) | GigE Vision (10 GbE) | USB3 Vision | Camera Link (Full) | CoaXPress (CXP-6, 1 link) | CoaXPress (CXP-12, 1 link) |
| --- | --- | --- | --- | --- | --- | --- |
| Nominal rate | 1 Gbit/s | 10 Gbit/s | 5 Gbit/s signaling | up to about 6.8 Gbit/s (850 MB/s, 80-bit) | 6.25 Gbit/s | 12.5 Gbit/s |
| Practical payload | about 115 MB/s | about 1.1 GB/s | about 350–400 MB/s | up to 850 MB/s | about 600 MB/s | about 1.2 GB/s |
| Typical max cable length | 100 m (copper), longer with fiber | 30–100 m (media dependent) | 3–5 m passive, longer active or fiber | about 10 m (reduced at highest rates) | about 35 m or more | about 25–30 m (coax, cable dependent) |
| Frame grabber | No (NIC) | No (NIC) | No (USB port) | Yes | Yes | Yes |
| Power over cable | PoE (802.3af/at) | PoE possible with PoE-capable PHY | Bus power up to 4.5 W (USB 3.0) | PoCL (up to 4 W per connector) | Up to 13 W (CXP-6/12 PoCXP, spec dependent) | Same family, check device |
| Multi-camera | Switch-based | Switch-based | Hubs, limited bandwidth | One grabber per camera (or multi) | One or more links per camera | One or more links per camera |
| Determinism | Moderate (network dependent) | Moderate | Moderate (host dependent) | High | High | High |

Values are nominal or typical and vary by device and cable, so confirm figures in camera and cable documentation. The CXP-12 reach range is cable dependent and shrinks with lossy cable types.

### GenICam

#### Purpose and Modules

**GenICam** is a family of standards from EMVA that separates **what a camera can do** from **how an application accesses it**. It consists of several modules:

| Module | Role |
| --- | --- |
| **GenApi** | Reads a camera's XML description and exposes features through nodes in a node map. Handles feature access, dependencies, validity, and caching |
| **SFNC** (Standard Features Naming Convention) | Defines standardized feature names, types, and behavior, so `ExposureTime` or `TriggerMode` work identically across vendors |
| **GenTL** (Transport Layer interface) | A standard C API between consumer software and a **GenTL producer** (a driver or `.cti` file) that implements the transport and delivers image buffers |
| **PFNC** (Pixel Format Naming Convention) | Standard pixel format names and layouts |
| **GenCP** (Generic Control Protocol) | A basic command protocol used by USB3 Vision, CoaXPress, and others for register read, write, and acknowledgements |
| **GenDC** (Generic Data Container) | Describes complex streaming payloads such as multi-component, multi-part, or non-image data |
| **GenICam Reference Implementation** | A freely available C++ implementation of GenApi |

#### Architecture

```mermaid
flowchart TB
    APP["Application"] --> GENAPI["GenApi: node map, feature access"]
    APP --> CONSUMER["GenTL consumer: buffers, events"]
    GENAPI -->|"register read and write"| PORT["Port access in GenTL"]
    CONSUMER --> GTL["GenTL producer (.cti)"]
    PORT --> GTL
    GTL --> T1["GigE Vision transport"]
    GTL --> T2["USB3 Vision transport"]
    GTL --> T3["Camera Link or CoaXPress frame grabber"]
    T1 --> DEV["Camera"]
    T2 --> DEV
    T3 --> DEV
    XML["Camera XML description"] -.-> GENAPI
```

#### XML Camera Description

Each camera exposes (or points to) an **XML description file**, stored in the camera or downloadable from a URL. It defines a **node map**:

- **Register nodes** map to memory addresses on the device.
- **Integer, Float, Boolean, Enumeration, Command, String** nodes provide typed access.
- **Converter** and **SwissKnife** nodes implement formulas that convert between user-facing values and register values.
- **Category** nodes organize features into a tree for display.
- **Visibility levels** (Beginner, Expert, Guru) control which features appear to the user.
- **Pointers** such as `pValue`, `pIsLocked`, and `pIsImplemented` express dependencies between nodes.

A simplified fragment of a feature definition:

```xml
<Float Name="ExposureTime">
  <ToolTip>Exposure time in microseconds</ToolTip>
  <Visibility>Beginner</Visibility>
  <pValue>ExposureTimeConverter</pValue>
  <Min>10.0</Min>
  <Max>1000000.0</Max>
  <Unit>us</Unit>
</Float>

<Converter Name="ExposureTimeConverter">
  <pVariable Name="REG">ExposureTimeReg</pVariable>
  <FormulaTo>FROM / 1.0</FormulaTo>
  <FormulaFrom>TO * 1.0</FormulaFrom>
  <pValue>ExposureTimeReg</pValue>
</Converter>

<IntReg Name="ExposureTimeReg">
  <Address>0x0A10</Address>
  <Length>4</Length>
  <AccessMode>RW</AccessMode>
  <pPort>Device</pPort>
  <Endianess>BigEndian</Endianess>
</IntReg>
```

**Note:** This fragment is simplified and illustrative. Real XML files follow the GenICam schema in detail and are produced by the vendor.

#### Standard Features (SFNC) in Common Use

| Category | Typical features |
| --- | --- |
| Image format | `Width`, `Height`, `OffsetX`, `OffsetY`, `PixelFormat`, `BinningHorizontal`, `ReverseX` |
| Acquisition | `AcquisitionMode`, `AcquisitionStart`, `AcquisitionStop`, `AcquisitionFrameRate`, `AcquisitionFrameRateEnable` |
| Exposure and gain | `ExposureAuto`, `ExposureTime`, `GainAuto`, `Gain`, `BlackLevel` |
| Trigger | `TriggerSelector`, `TriggerMode`, `TriggerSource`, `TriggerActivation`, `TriggerDelay`, `TriggerSoftware` |
| Digital I/O | `LineSelector`, `LineMode`, `LineSource`, `LineStatus`, `UserOutputValue` |
| Counters and timers | `CounterSelector`, `TimerSelector`, `TimerDuration` |
| Transport layer | `PayloadSize`, `GevSCPSPacketSize`, `GevSCPD` (GigE Vision specific) |
| Chunk data | `ChunkModeActive`, `ChunkSelector`, `ChunkEnable`, `ChunkTimestamp`, `ChunkExposureTime` |
| Events | `EventSelector`, `EventNotification`, `EventExposureEnd` |
| Sequencer | `SequencerMode`, `SequencerSetStart`, `SequencerSetSelector` |
| Action commands | `ActionDeviceKey`, `ActionGroupMask` |

Exact feature names, availability, and behavior can differ between vendors and firmware, so consult the camera's SFNC documentation or XML file.

#### Programming Example with a GenICam-Based API

The open-source **Harvester** library (Python) loads a GenTL producer and uses GenApi. A typical acquisition sequence is:

```python
from harvesters.core import Harvester

h = Harvester()
h.add_file("/opt/vendor/lib/producer.cti")   # path to a GenTL producer
h.update()

with h.create(0) as ia:
    nm = ia.remote_device.node_map
    nm.PixelFormat.value = "Mono8"
    nm.ExposureAuto.value = "Off"
    nm.ExposureTime.value = 5000.0            # microseconds
    nm.Gain.value = 6.0                       # dB, device dependent

    ia.start()
    with ia.fetch(timeout=3) as buffer:
        comp = buffer.payload.components[0]
        img = comp.data.reshape(comp.height, comp.width)
        print(img.shape, img.dtype)
    ia.stop()

h.reset()
```

**Note:** The producer path, feature names, valid ranges, and units depend on the camera and driver. Features such as `Gain` may be specified in dB or in raw units depending on the vendor.

Other common GenICam-conformant APIs include **Aravis** (open source, GigE Vision and USB3 Vision on Linux), **EMVA GenICam reference implementation** (C++), **Matrox, Cognex, MVTec HALCON, and NI Vision** acquisition layers, and vendor SDKs that expose GenICam nodes.

#### Using GenICam for Triggered Acquisition

A common configuration is hardware-triggered acquisition with a rising edge on input line 1 and a strobe output:

```python
nm.TriggerSelector.value = "FrameStart"
nm.TriggerMode.value = "On"
nm.TriggerSource.value = "Line1"
nm.TriggerActivation.value = "RisingEdge"

nm.LineSelector.value = "Line2"
nm.LineMode.value = "Output"
nm.LineSource.value = "ExposureActive"      # strobe signal
```

**Note:** Line names and available sources vary by camera. Some models need `AcquisitionMode` or `AcquisitionFrameRateEnable` adjusted as well.

### GigE Vision

#### Overview

**GigE Vision** is an interface standard from A3 that defines how cameras stream images and are controlled over **Ethernet using UDP/IP**. It was first released in 2006. The standard defines three protocols:

| Protocol | Purpose | Transport |
| --- | --- | --- |
| **GVCP** (GigE Vision Control Protocol) | Device discovery, register read and write, events, action commands | UDP, device port 3956 |
| **GVSP** (GigE Vision Streaming Protocol) | Image and data streaming | UDP, port assigned by the application |
| **Bootstrap registers** | Device configuration at standardized addresses (IP configuration, stream channels, XML location) | Accessed through GVCP |

Compared to traditional interfaces, GigE Vision lets the camera communicate over standard Ethernet cabling (Cat5e or Cat6) up to 100 m, supports PoE power delivery, and allows several cameras on one network through switches.

```mermaid
sequenceDiagram
    participant H as Host (application)
    participant C as GigE Vision camera
    H->>C: GVCP DISCOVERY_CMD (broadcast, UDP 3956)
    C-->>H: GVCP DISCOVERY_ACK (IP, MAC, model)
    H->>C: GVCP WRITEREG (take control privilege)
    H->>C: READMEM (download XML description)
    H->>C: WRITEREG (stream destination IP and port, packet size)
    H->>C: WRITEREG (AcquisitionStart)
    loop For every image
        C-->>H: GVSP leader packet
        C-->>H: GVSP payload packets (data blocks)
        C-->>H: GVSP trailer packet
    end
    H->>C: WRITEREG (AcquisitionStop)
    H->>C: Release control privilege
```

#### IP Configuration

A device obtains its IP address through one of three methods, tried in a defined order:

1. **Persistent IP** (static address stored in the device)
2. **DHCP**
3. **LLA** (Link-Local Address, 169.254.x.x), the fallback

Configuration tools use the discovery broadcast to find cameras on the local subnet, and a **force IP** command can set an address if the camera is on a wrong subnet.

#### Streaming and Packet Structure

GVSP divides each image into a **leader packet**, a sequence of **payload packets**, and a **trailer packet**, all carried in UDP datagrams. Each datagram has a block ID (identifying the frame) and a packet ID (identifying the position in the frame), so the receiver can reassemble the frame and detect missing packets.

The **packet size** is the maximum UDP payload plus headers on the wire. With standard Ethernet, the MTU is 1500 bytes. With **jumbo frames**, the MTU can be up to about 9000 bytes, which reduces the packet count and CPU load.

Number of packets per frame:

$$N_{pkt}=\left\lceil\frac{S_{img}}{S_{pl}}\right\rceil$$

where $S_{img}$ is the image size in bytes and $S_{pl}$ is the payload bytes per packet.

Protocol efficiency (payload share of Ethernet bandwidth):

$$\eta=\frac{S_{pl}}{S_{pl}+S_{hdr}}$$

The per-packet overhead includes the Ethernet header and frame check sequence (18 bytes), the preamble and inter-frame gap (20 bytes), the IP header (20 bytes), the UDP header (8 bytes), and the GVSP header (8 bytes for the standard header, or 20 bytes with the extended-ID header). This overhead depends on the GVSP version.

**Example**

Efficiency for standard and jumbo frames, assuming a 1500-byte MTU (so a UDP payload of 1472 bytes, of which 8 bytes are GVSP header) and a 9000-byte MTU, using the overhead of 18 + 20 + 20 + 8 + 8 bytes:

```python
def efficiency(mtu):
    ip_udp = 20 + 8
    gvsp_hdr = 8
    eth_overhead = 18 + 20           # header, FCS, preamble, interframe gap
    payload = mtu - ip_udp - gvsp_hdr
    on_wire = mtu + eth_overhead
    return payload, payload / on_wire

for mtu in (1500, 9000):
    p, e = efficiency(mtu)
    print(f"MTU {mtu}: payload {p} B, efficiency {e*100:.1f} %")
```

**Output**

```text
MTU 1500: payload 1464 B, efficiency 95.1 %
MTU 9000: payload 8964 B, efficiency 99.2 %
```

**Example**

Packets per frame and packet rate for the 5-megapixel, 8-bit image (10,010,880 bytes = 2448 × 2048 × 1 byte) at 20 fps and a payload of 1464 bytes:

$$N_{pkt}=\left\lceil\frac{5{,}013{,}504}{1464}\right\rceil=3425\ \text{packets per frame}$$

(The image has $2448\times2048=5{,}013{,}504$ bytes.) At 20 fps that is about 68,500 packets per second. With jumbo frames of 8964 bytes the count drops to 560 packets per frame, about 11,200 per second, which cuts per-packet processing cost by a factor of six.

#### Packet Resend and Reliability

UDP does not guarantee delivery. GigE Vision therefore includes an optional **packet resend** mechanism. The receiver detects a gap in packet IDs, sends a **PACKET_RESEND_CMD** over GVCP, and the camera retransmits the missing packets from a buffer. Resend depends on the camera's buffer size, receive buffer size, and timing, so it is a recovery tool and not a substitute for correct network design.

Key settings that influence reliability:

- **Receive buffer size** on the host NIC and in the driver (for example, `net.core.rmem_max` on Linux).
- **Interrupt moderation** on the NIC, which batches interrupts and reduces CPU load at the cost of latency.
- **Inter-packet delay** (`GevSCPD`), which spaces packets to avoid bursts.
- **Packet size** (`GevSCPSPacketSize`), which should match the path MTU.

#### Multi-Camera Bandwidth Management

When several cameras share one uplink, the sum of their data rates must stay below the link capacity. Cameras can overload a switch port if they transmit at the same time.

**Example**

Four cameras at 200 Mbit/s each share a 1 Gbit/s uplink. The sum is 800 Mbit/s, which is 80 % of 1 Gbit/s, but synchronized triggering makes all four transmit at the same moment. Packets from all cameras arrive in a burst, and the switch egress buffer can overflow. Mitigations:

- **Inter-packet delay** to spread each camera's transmission across the frame period.
- **Stagger the triggers** or use per-camera **transmission delay** (`GevSCFTD`, frame transmission delay).
- Use a switch with **sufficient buffering**, or link aggregation and a higher-speed uplink (for example, 10 GbE).

The inter-packet delay (in time) needed to spread a frame over the frame period:

$$T_{ipd}\approx\frac{T_{frame}-T_{tx,min}}{N_{pkt}}$$

where $T_{tx,min}$ is the time needed to send the frame at full line rate.

#### Network Design Guidance

- Use **Cat5e or better** cabling, with shielded cables and industrial connectors (M12 X-coded or M12 D-coded variants) in harsh environments.
- Dedicate a **separate network interface and subnet** for cameras, and do not mix camera traffic with the plant control network.
- Enable **jumbo frames** end to end (camera, switch, NIC) if the path supports it.
- Use **managed switches** with non-blocking backplane, adequate buffers, and QoS if shared.
- Disable **energy-efficient Ethernet** and power-saving features on NICs, which can cause dropouts.
- Consider the **Precision Time Protocol (IEEE 1588)**: GigE Vision 2.0 and later support PTP-based timestamps and **scheduled action commands** for synchronizing several cameras over the network.

#### Versions and Features

| Version | Notable additions |
| --- | --- |
| 1.x | Basic control and streaming, packet resend |
| 2.0 | 10 GigE support, extended IDs (64-bit block IDs, 32-bit packet IDs), chunk data enhancements, **action commands**, IEEE 1588 timestamps, multi-zone and compressed image support |
| 2.1 | Further refinements such as improved support for newer pixel formats and features |

**Note:** Some details of version content are summarized. Check the standard text from A3 for exact definitions.

#### Action Commands

**Action commands** are broadcast or multicast GVCP packets that trigger a function (for example, start exposure) on several cameras at once. The camera filters the command by **device key**, **group key**, and **group mask**. This allows software-triggered synchronization over Ethernet. Software timing jitter is typically on the order of tens to hundreds of microseconds, depending on network and host. **[Inference]** For high-precision synchronization, **scheduled action commands** with PTP timestamps, or hardware triggers, are preferred.

#### RDMA Transport (GigE Vision 2.1 and Related)

Recent GigE Vision work adds **RDMA** (Remote Direct Memory Access) options for high-speed (10 GbE and above) streaming, which bypass much of the CPU and kernel network stack. **[Unverified]** Details and hardware requirements should be taken from the current A3 GigE Vision specification and vendor documentation.

#### Example: Computing Inter-Packet Delay

For a camera streaming a 5,013,504-byte frame at 20 fps over a 1 Gbit/s link with 1464-byte payload packets:

```python
frame_bytes = 5_013_504
payload = 1464
fps = 20
link_bps = 1e9
wire_overhead = 66          # Ethernet, IP, UDP, GVSP headers and inter-frame gap, bytes

n_pkt = -(-frame_bytes // payload)
wire_bytes = n_pkt * (payload + wire_overhead)
t_frame = 1.0 / fps
t_tx_min = wire_bytes * 8 / link_bps
ipd = (t_frame - t_tx_min) / n_pkt
print(f"packets {n_pkt}, min tx time {t_tx_min*1e3:.2f} ms, delay per packet {ipd*1e6:.1f} us")
```

**Output**

```text
packets 3425, min tx time 41.92 ms, delay per packet 2.3 us
```

A full-frame-period spread of the traffic (about 2.3 µs gap per packet) is the upper bound. Practical settings use a smaller gap and accept a short burst.

### USB3 Vision

#### Overview

**USB3 Vision** is an A3 standard (first released in 2013) that defines camera control and streaming over **USB 3.0 and higher** using the standard USB software stack and host controllers. Cameras are discovered through the USB descriptors and use GenICam for control.

| Property | Description |
| --- | --- |
| Physical layer | USB 3.0 (5 Gbit/s signaling), also USB 3.1 Gen 2 (10 Gbit/s) and USB 3.2 devices |
| Connector | USB 3.0 Micro-B (with screw-lock variants) or Type-C, industrial locking versions |
| Power | Bus power through the cable (USB 3.0 provides up to 900 mA at 5 V, i.e. 4.5 W), or external power |
| Control protocol | **GenCP** over bulk endpoints, with a defined control channel |
| Streaming | Bulk transfers on a **stream endpoint**, with leader, payload, and trailer |
| Hot plug | Supported |
| Cable length | Typically up to 3–5 m with passive cables, up to 10–20 m or more with active cables, extenders, or fiber |

#### Architecture

A USB3 Vision device exposes a **device interface** with several USB endpoints:

- **Control endpoint pair (bulk in/out):** carries GenCP commands such as register read and write.
- **Event endpoint (optional bulk in):** carries asynchronous events.
- **Stream endpoint (bulk in):** carries image data, split into **leader**, **payload transfers**, and **trailer**.

Because USB uses **polled, host-scheduled bulk transfers**, the host controller initiates all transfers. There is no packet loss in the Ethernet sense (USB protocol-level error recovery handles errors), but throughput depends on the host controller, driver, and other devices on the bus.

#### Throughput

Theoretical USB 3.0 throughput after 8b/10b encoding is $5\times0.8=4$ Gbit/s, or 500 MB/s. The practical payload is usually 350–400 MB/s after protocol overhead. USB 3.1 Gen 2 uses 128b/132b encoding, giving a theoretical 9.7 Gbit/s, and practical throughput of about 800–1000 MB/s.

**Example**

Maximum frame rate for the 5-megapixel, 8-bit camera at a practical 380 MB/s:

$$f_{max}=\frac{380\times10^{6}}{5{,}013{,}504}\approx75.8\ \text{fps}$$

Two such cameras on one host controller must share the controller's bandwidth, so each would be limited to about 38 fps if they stream at the same time on one controller.

#### Design Considerations

- Use a **dedicated host controller** per camera or per group of cameras for high bandwidth, since USB ports on one PC may share a controller internally.
- Select **industrial-grade cables** with screw-locking connectors, with specified length and shielding. Not all USB 3.0 cables perform equally at length.
- Use **active cables** or **fiber extenders** for lengths beyond about 5 m.
- Be aware of **USB power management** (selective suspend and link power management) on the host, which can cause dropouts. Disable it for camera ports.
- USB is **not deterministic** in the way a dedicated frame grabber link is. Trigger-to-image latency can vary with host load, so hardware trigger inputs on the camera are used when timing matters.
- **Cable length, connector retention, and EMI** are the usual causes of field issues.

#### Example: Checking Throughput Margin

```python
def usb_margin(width, height, fps, bits, cameras, practical_mb_s=380.0):
    per_cam = width * height * fps * bits / 8 / 1e6
    total = per_cam * cameras
    return per_cam, total, practical_mb_s - total

per_cam, total, margin = usb_margin(1920, 1200, 100, 8, 2)
print(f"per camera {per_cam:.1f} MB/s, total {total:.1f} MB/s, margin {margin:.1f} MB/s")
```

**Output**

```text
per camera 230.4 MB/s, total 460.8 MB/s, margin -80.8 MB/s
```

The negative margin shows that two such cameras exceed the practical capacity of one USB 3.0 controller, so they need separate controllers or a lower frame rate.

### Camera Link

#### Overview

**Camera Link** is an A3 standard (introduced in 2000) for high-speed, **point-to-point digital video** between a camera and a **frame grabber**. It uses **Channel Link** serializer chips (LVDS, low-voltage differential signaling) and dedicated cables with **MDR-26 (Mini Delta Ribbon)** or **SDR-26** connectors. It remains in service in many legacy and high-speed lines.

The interface carries:

- **Video data** on parallel LVDS channels, with a pixel clock.
- **Four camera control lines (CC1 to CC4)** from the frame grabber to the camera, typically used for **triggering, exposure control, and integration**.
- **Asynchronous serial communication** (SerTFG and SerTC), typically at 9600 baud by default, for camera configuration.
- **Frame valid, line valid, and data valid** strobes (FVAL, LVAL, DVAL).

#### Configurations

| Configuration | Cables / connectors | Data width | Max pixel clock | Max throughput (approx.) |
| --- | --- | --- | --- | --- |
| **Base** | 1 cable, 1 connector | 24 bits (1 chip) | 85 MHz | about 255 MB/s |
| **Medium** | 2 connectors | 48 bits (2 chips) | 85 MHz | about 510 MB/s |
| **Full** | 2 connectors | 64 bits (3 chips, 8 taps of 8 bits) | 85 MHz | about 680 MB/s |
| **80-bit (Deca)** | 2 connectors | 80 bits (10 taps of 8 bits) | 85 MHz | about 850 MB/s |

Throughput relates to bit width and pixel clock:

$$T=\frac{N_{bits}}{8}\cdot f_{clk}$$

Here $N_{bits}$ is the number of data bits per clock (the pixel data width) and $f_{clk}$ is the pixel clock.

**Example**

For the Full configuration with 64 data bits per clock at 85 MHz:

$$T=\frac{64}{8}\times85\times10^{6}=680\ \text{MB/s}$$

For the 80-bit configuration, $\frac{80}{8}\times85=850\ \text{MB/s}$. For Base with 24 bits, $\frac{24}{8}\times85=255\ \text{MB/s}$.

#### Taps and Pixel Reconstruction

Camera Link transmits several pixels per clock, each in a **tap**. A frame grabber must be configured for the camera's **tap geometry** (for example, 2 taps for odd and even pixels, or multiple taps reading from different image regions) to reassemble the image. A mismatch causes scrambled or striped images.

#### Power over Camera Link (PoCL)

**PoCL** (introduced in version 1.2 of the specification) supplies power to the camera over the same cable as the data, using dedicated pins and lowering the number of cables. The grabber and camera must both support PoCL, and mixing a PoCL grabber with a non-PoCL camera and a standard cable can damage equipment if wiring and detection are not handled correctly. Check compatibility before connecting.

#### Cable Length

Cable length decreases as the pixel clock increases, because skew and signal attenuation degrade the LVDS signals. Typical guidance is up to about 10 m at moderate clock rates, and as short as 3–5 m at 85 MHz with some cables. Vendor guidance and cable quality grade decide the actual limit. Use repeaters or fiber converters for long runs.

#### Characteristics

- **Deterministic**: fixed timing from camera clock to frame grabber, with no network or protocol retransmission.
- **Low latency**: only the frame grabber and DMA transfer to the host memory.
- **Direct trigger and control** through the CC lines, with low jitter.
- **Requires a frame grabber** (a PCIe card), which adds cost and a vendor driver.
- **Heavy cables** with limited flexibility, and lower cost-efficiency compared with newer interfaces.
- **GenICam support**: the **GenICam for Camera Link (CLProtocol)** standard lets the serial communication use a vendor-supplied protocol library that translates GenICam commands to the camera's serial commands.

#### Camera Link HS (Context)

**Camera Link HS** (High Speed) is a separate A3 standard from 2012 for higher bandwidth, with **CX4 (copper) and SFP+ (fiber)** connectors, multiple lanes up to 10 Gbit/s each, and built-in packet-based error handling. It is not electrically or logically compatible with Camera Link, and it is mentioned here only to avoid confusion between the two names.

### CoaXPress

#### Overview

**CoaXPress (CXP)** is a high-speed serial interface standard, first released in 2011 and maintained by **JIIA** (the Japan Industrial Imaging Association), and standardized in the A3 and EMVA arenas through cooperation among the machine vision associations. It sends **video data, control commands, trigger signals, and power** over a single **75 Ω coaxial cable**. Multiple coaxial cables can be combined into one **link** for higher bandwidth.

#### Speed Grades

| Grade | Line rate per coax | Approx. usable data (per coax) | Typical max cable length (RG-11 or high-quality coax, indicative) |
| --- | --- | --- | --- |
| CXP-1 | 1.25 Gbit/s | about 100 MB/s | very long (over 200 m) |
| CXP-2 | 2.5 Gbit/s | about 200 MB/s | over 150 m |
| CXP-3 | 3.125 Gbit/s | about 250 MB/s | about 130 m |
| CXP-5 | 5.0 Gbit/s | about 400 MB/s | about 100 m |
| CXP-6 | 6.25 Gbit/s | about 500–600 MB/s | about 35–100 m |
| CXP-10 | 10.0 Gbit/s | about 800–900 MB/s | about 40 m |
| CXP-12 | 12.5 Gbit/s | about 1.0–1.2 GB/s | about 25–40 m |

Usable data rate takes the 8b/10b line coding into account (CXP-12 uses 64b/66b in the newer revisions). The reach depends on the cable type and is longer for lower speeds. These values are indicative, so check the cable and equipment documentation.

**Example**

Usable payload per coax for CXP-6 after 8b/10b coding (80 % efficiency):

$$R_{usable}=6.25\ \text{Gbit/s}\times0.8=5.0\ \text{Gbit/s}=625\ \text{MB/s (before protocol overhead)}$$

Practical payload is lower, typically about 600 MB/s.

For multiple connections, the aggregate scales with the number of coax cables $n$:

$$R_{total}=n\cdot R_{coax}$$

A camera with four CXP-12 connections can deliver about $4\times1.2=4.8\ \text{GB/s}$.

#### Architecture

A CoaXPress link has these logical elements:

- **Downstream (device to host):** high-speed video stream and control acknowledgements on the same coax.
- **Upstream (host to device):** a low-speed control and trigger channel at **20.833 Mbit/s** (and an optional high-speed upstream link in later versions).
- **Power:** typically **24 V DC supplied from the frame grabber** over the cable, up to **13 W per coax connection** in the common power classes (**PoCXP**). **[Unverified]** Exact power classes depend on the specification version, so consult the standard.
- **Triggers:** the upstream channel carries trigger events with a fixed low-jitter latency (low microsecond range, with a small number of bits of resolution defined by the standard).
- **Master and extension connections:** the **master connection** carries control and some video, and **extension connections** add bandwidth.

```mermaid
flowchart LR
    CAM["CoaXPress camera"] -->|"Master connection: video, control, power"| FG["CoaXPress frame grabber"]
    CAM -->|"Extension connection 1"| FG
    CAM -->|"Extension connection 2"| FG
    CAM -->|"Extension connection 3"| FG
    FG -->|"Upstream: trigger, control, 24 V power"| CAM
    FG --> PCIE["PCIe DMA to host memory"]
```

#### Protocol Features

- **Connection discovery and speed negotiation:** the camera and grabber detect the highest common speed.
- **Trigger forwarding:** low-latency, low-jitter hardware triggers over the cable.
- **Packet-based video format** with stream and control packets, tagged with **data integrity checks (CRC)**.
- **GenICam compatibility:** CoaXPress uses **GenCP** for register access and GenICam for feature description, with a **GenTL producer** supplied by the frame grabber vendor.
- **Hot-pluggable cabling** and typical use with **BNC, DIN 1.0/2.3, or Micro-BNC** connectors, depending on camera size.

#### CoaXPress-over-Fiber

**CoaXPress-over-Fiber (CoF)** is a JIIA extension that maps CoaXPress onto **fiber optic** links (SFP, SFP+, or QSFP) for **long distances** (hundreds of metres to kilometres), higher aggregate speeds (up to 25 Gbit/s per lane in newer revisions), and immunity from electrical noise. The frame grabber needs matching optical interfaces. **[Unverified]** Details such as maximum lane speeds vary by revision, so check the current standard.

#### Characteristics

- **High bandwidth** and **long cable length** on inexpensive coaxial cables.
- **Deterministic** low-latency path, with **fixed trigger latency**.
- **Single cable** for data, control, trigger, and power, which simplifies installation in moving cable chains.
- **Frame grabber required**, which limits flexibility and adds cost compared to GigE or USB3.
- **Cable quality matters:** the achievable length depends on the coax type, connectors, and quality of installation.

#### Example: Choosing CoaXPress Grade and Link Count

Select a CXP configuration for a camera delivering 12-megapixel 8-bit images at 150 fps:

```python
import math

w, h, fps, bits = 4096, 3000, 150, 8
need_mb_s = w * h * fps * bits / 8 / 1e6
print(f"required: {need_mb_s:.0f} MB/s")

options = {"CXP-6": 600, "CXP-12": 1200}
margin = 0.85   # keep 15 % headroom
for name, per_coax in options.items():
    links = math.ceil(need_mb_s / (per_coax * margin))
    print(f"{name}: {links} coax link(s)")
```

**Output**

```text
required: 1843 MB/s
CXP-6: 4 coax link(s)
CXP-12: 2 coax link(s)
```

Using CXP-12 halves the cable count and the number of grabber inputs compared with CXP-6 for this camera.

### Comparing the Interfaces

| Criterion | GigE Vision | USB3 Vision | Camera Link | CoaXPress |
| --- | --- | --- | --- | --- |
| Standard owner | A3 | A3 | A3 | JIIA |
| Control layer | GVCP and GenICam | GenCP and GenICam | Serial (CLProtocol) and GenICam | GenCP and GenICam |
| Frame grabber | Not required | Not required | Required | Required |
| Max bandwidth (typical single connection) | 1 or 10 Gbit/s | about 5 Gbit/s (or 10 Gbit/s Gen 2) | up to about 6.8 Gbit/s | 12.5 Gbit/s per coax, multiple coax per link |
| Typical cable length | 100 m copper | 3–5 m passive | about 3–10 m | up to 100 m or more (speed dependent) |
| Power over cable | PoE | Bus power (limited) | PoCL | PoCXP (up to 13 W per coax) |
| Latency and determinism | Moderate (network) | Moderate (host) | Excellent | Excellent |
| Multi-camera | Easy through switches | Limited by controllers | Needs multiple grabbers or ports | Needs multiple grabber ports |
| Cost | Low to moderate | Low | High (grabber, cables) | High (grabber), moderate cables |
| Typical use | Inspection lines, distributed vision | Benchtop, embedded, compact systems | Legacy and high-speed line scan | High-resolution, high-speed, long-distance |

#### Selection Flow

```mermaid
flowchart TD
    A["Define resolution, frame rate, pixel format"] --> B{"Required data rate?"}
    B -->|"Up to about 110 MB/s"| C["1 GigE Vision"]
    B -->|"About 110 to 400 MB/s"| D{"Cable length under 5 m and few cameras?"}
    D -->|Yes| E["USB3 Vision"]
    D -->|No| F["10 GigE Vision or multi-GigE"]
    B -->|"Above about 400 MB/s"| G{"Need determinism, long cables, or very high rates?"}
    G -->|Yes| H["CoaXPress or Camera Link HS"]
    G -->|No, switch-based network available| I["10 GigE Vision"]
    B -->|"Existing legacy Camera Link equipment"| J["Camera Link (retain)"]
```

| Factor | Guidance |
| --- | --- |
| Bandwidth | Compute the data rate first, include headroom of at least 10 to 20 % |
| Cable length | GigE and CoaXPress for long runs, USB3 for short, Camera Link up to a few metres |
| Multi-camera | GigE with switches is the easiest to scale |
| Latency and trigger precision | Camera Link and CoaXPress give the most deterministic trigger-to-image timing |
| Cost and complexity | USB3 and GigE avoid frame grabbers |
| Host platform | Embedded boards typically offer GigE and USB3, and PCIe frame grabbers need a suitable slot |
| Cable robustness | Cable chains and robot-mounted cameras favor flexible single-cable options (PoE GigE, CoaXPress) |
| Software ecosystem | Check support for the chosen SDK, operating system, and GenTL producer |

### Triggering and Synchronization

Timing quality matters in motion inspection. The sources of uncertainty differ per interface.

| Method | Description | Jitter (typical order) |
| --- | --- | --- |
| **Hardware trigger input** | Opto-isolated or TTL input on the camera, directly starts exposure | Sub-microsecond to a few microseconds |
| **Frame grabber trigger forwarding** (Camera Link CC lines, CoaXPress upstream) | Grabber forwards a trigger with fixed latency | Sub-microsecond to low microseconds |
| **Software trigger** | A command from the host over the link | Hundreds of microseconds to milliseconds (host and network dependent) |
| **GigE Vision action command** | Broadcast network command | Tens to hundreds of microseconds, better with PTP scheduling |

**Example**

For a part moving at $v=2\ \text{m/s}$, the position uncertainty from trigger jitter $\Delta t$ is:

$$\Delta x=v\cdot\Delta t$$

With a software trigger jitter of 1 ms, $\Delta x=2\ \text{mm}$. With a hardware trigger jitter of 5 µs, $\Delta x=10\ \mu\text{m}$. The first is too coarse for precision measurement, so hardware triggers (often from an encoder) are the norm.

**Exposure blur** limits image sharpness. For motion blur in pixels:

$$b_{px}=\frac{v\cdot t_{exp}}{p_{obj}}$$

where $p_{obj}$ is the pixel size on the object. For $v=2\ \text{m/s}$, $t_{exp}=50\ \mu\text{s}$, and $p_{obj}=0.1\ \text{mm}$:

$$b_{px}=\frac{2\times50\times10^{-6}}{0.0001}=1.0\ \text{pixel}$$

Strobed LED illumination allows short exposures of this kind.

**Strobe and exposure timing:** the camera's `ExposureActive` or strobe output line can be wired to a light controller, so illumination coincides with the exposure.

### Integration into Industrial Automation

- **Separation of data and control paths:** image data flows to the vision PC, while the control result (for example, pass/fail, coordinates, a code string) is sent to the PLC through **PROFINET, EtherNet/IP, Modbus TCP, OPC UA, or discrete I/O**.
- **Hardware handshakes:** a PLC output starts the acquisition through the trigger input, and the vision system returns a result bit and a data-valid bit.
- **Smart cameras and embedded vision controllers** run the processing on the camera or an edge device and expose industrial protocols directly, reducing PLC integration effort.
- **Time synchronization:** where multiple cameras or other sensors must be correlated, use **IEEE 1588 PTP** and the camera's timestamp chunk data.
- **Machine vision and OPC UA:** the **OPC UA for Machine Vision (OPC 40100)** companion specification (developed by VDMA together with the OPC Foundation) defines an information model for vision systems, covering state management, recipes, and results. **[Unverified]** Check each vendor's implementation level.

### Cabling and Environmental Considerations

| Interface | Cabling | Typical connectors | Notes |
| --- | --- | --- | --- |
| GigE Vision | Cat5e, Cat6, Cat6a, shielded | RJ45 with screw-lock, **M12 X-coded or D-coded** | PoE reduces cabling. Use industrial high-flex cable on moving axes |
| USB3 Vision | USB 3.0 industrial cable | Micro-B with screw lock, Type-C with lock | Keep length short, avoid unshielded cables, use ferrites or active cables if needed |
| Camera Link | MDR-26 / SDR-26 shielded cable | MDR26, SDR26 | Rigid, thick, length limited by clock rate |
| CoaXPress | 75 Ω coax (RG-59, RG-6, RG-11, or specialty micro-coax) | BNC, DIN 1.0/2.3, Micro-BNC | Match connectors to cable, check impedance and bend radius |

General rules:

- Select **high-flex** cable rated for the number of bending cycles on robots or moving axes.
- Observe **bend radii**. Tight bends damage coax and twisted-pair conductors.
- Separate camera cables from **motor and power cables**, and keep shielding intact with correct 360° termination.
- Provide **strain relief** at connectors. A high share of field problems in machine vision comes from connectors and cables.
- Use **opto-isolation** on trigger and I/O lines to avoid ground loops.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| GigE: missing or incomplete frames | Packet loss, small receive buffers, switch congestion | Resend statistics, receive buffer size, jumbo frames, inter-packet delay |
| GigE: camera not discovered | Wrong subnet, firewall blocking UDP | IP configuration, firewall rules for UDP 3956 and the stream port, force IP |
| GigE: low frame rate | Link negotiated at 100 Mbit/s, bad cable, shared uplink | Link speed, cable, bandwidth sum across cameras |
| GigE: high CPU load | Small packets, no jumbo frames, interrupt storm | Jumbo frames, driver settings, filter driver |
| USB3: dropped frames | Controller bandwidth shared, power management | Dedicated host controller, USB selective suspend off |
| USB3: camera disconnects | Poor cable, EMI, bus power insufficient | Cable quality and length, external power, active cable |
| Camera Link: scrambled image | Wrong tap geometry or configuration | Frame grabber tap settings, camera mode |
| Camera Link: noise or flicker | Cable too long for clock, skew | Shorter cable, lower pixel clock, repeaters |
| Camera Link: no serial communication | Wrong baud rate or protocol library | CLProtocol, baud rate, serial port mapping |
| CoaXPress: link not at full speed | Cable too long or poor quality, connector fault | Cable grade, connector termination, negotiated speed |
| CoaXPress: camera does not power up | Power class mismatch, PoCXP not enabled | Grabber power setting, cable continuity |
| Any: random image corruption | Mismatched bandwidth, loose connectors, EMI | Cable integrity, shielding, rate vs capability |
| Feature missing in software | Firmware or XML version mismatch, visibility level | Camera firmware, XML version, SFNC naming, visibility |
| Timestamps drift between cameras | No clock synchronization | PTP configuration, chunk timestamps |

A useful first step across all interfaces is to **reduce the data rate** (lower resolution, frame rate, or pixel depth). If the fault disappears, the cause is bandwidth or link quality rather than configuration.

### Best Practices

- **Calculate the data rate** and the required headroom before choosing an interface, and verify real throughput with the intended cable and host.
- Choose **GenICam-conformant** cameras and GenTL producers to keep application code portable across vendors and interfaces.
- For GigE Vision, use a **dedicated NIC**, **jumbo frames**, adequate **receive buffers**, and a managed switch, and monitor **packet resends**.
- For USB3 Vision, use **dedicated controllers**, locking connectors, and short or active cables, and disable USB power saving.
- For Camera Link and CoaXPress, select the **frame grabber** with the matching configuration, and validate the cable grade for the required speed and length.
- Use **hardware triggers** (preferably encoder-based) for moving objects, and use strobed illumination to freeze motion.
- Keep **image data off the control network**, and pass results to the PLC through standard industrial protocols.
- Use **chunk data** (timestamps, exposure, counters) to correlate images with process data and to detect missed frames.
- Document **firmware versions, XML versions, network settings, and feature configurations**, and store camera parameter sets (user sets) for fast replacement.
- Plan **cable management and strain relief**, and use high-flex cable on moving parts.
- Secure the vision network by **segmenting** it and restricting access, following IEC 62443 zones and conduits.
- Behavior and limits vary by camera, driver, and firmware, so confirm parameters against product documentation.

**Conclusion**

Machine vision interfaces differ in how they carry image data, but the **GenICam** standard gives them a common description and programming model. **GigE Vision** offers flexible, long-distance, multi-camera networking over standard Ethernet, at the price of careful network configuration. **USB3 Vision** gives simple, low-cost, high-bandwidth connections over short distances. **Camera Link** provides a deterministic frame-grabber link that remains common in legacy and line-scan installations. **CoaXPress** delivers very high bandwidth, long reach, low latency, and power over coaxial cable, using a frame grabber. The best choice follows from the data rate, cable length, determinism, cost, and the host platform, and reliable systems combine the right interface with a correct trigger design, adequate bandwidth headroom, and robust cabling.

**Related Topics**

- GenICam GenApi, SFNC, GenTL, PFNC, and GenDC in detail
- GigE Vision 2.x features: action commands, PTP timestamps, compressed images, RDMA
- Network tuning for GigE Vision: NIC offloads, interrupt moderation, Linux and Windows buffers
- IEEE 1588 PTP and time-sensitive networking (TSN) for synchronized vision
- Camera Link HS, CoaXPress-over-Fiber, and fiber-based machine vision links
- MIPI CSI-2 and embedded camera interfaces, and the A3 Embedded Vision initiatives
- Machine vision illumination, strobing, and optics selection
- Line scan versus area scan acquisition and encoder triggering
- Smart cameras and edge vision controllers with industrial protocol integration
- OPC UA for Machine Vision (OPC 40100) and fieldbus integration of vision results
- Camera calibration, color management, and image preprocessing in hardware
- IEC 62443 security for vision networks and edge devices