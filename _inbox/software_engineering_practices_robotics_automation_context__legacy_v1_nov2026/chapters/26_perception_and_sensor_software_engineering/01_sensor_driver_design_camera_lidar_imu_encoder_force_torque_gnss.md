## Sensor Driver Design (Camera, LiDAR, IMU, Encoder, Force Torque, GNSS)


### Scope and Purpose

A **sensor driver** is the software component that sits between a physical sensor and the rest of a robotic system. It talks to the hardware over its native transport, decodes the raw bytes into physical quantities, attaches a trustworthy timestamp, validates the data, and publishes it in a form that estimation, perception, and control code can consume.

A well-designed driver does four things:

1. It isolates hardware quirks (protocols, vendor SDKs, byte order, bugs) behind a stable interface.
2. It preserves timing information, because perception and state estimation depend on knowing when a measurement was taken, not just when it arrived.
3. It fails loudly and recoverably, with explicit health states instead of silent bad data.
4. It meets the sensor's real-time and throughput demands without starving the rest of the system.

This reference covers shared architecture and design principles first, then sensor-specific design for six common sensors: camera, LiDAR, IMU, encoder, force/torque (F/T), and GNSS.

> Vendor-specific numbers (packet sizes, timing constants, register maps) vary by model and firmware revision. Treat the values below as representative and verify them against the datasheet or interface control document of the actual device.

---

### Driver Responsibilities

| Responsibility | Description |
| --- | --- |
| Transport I/O | Open, configure, read, and write over USB, Ethernet/UDP, SPI, I2C, UART, CAN, EtherCAT, MIPI CSI-2, or GPIO/timer peripherals |
| Framing and parsing | Recover message boundaries from a byte stream or packet sequence and decode fields |
| Validation | Check checksums/CRCs, ranges, sequence counters, and plausibility |
| Timestamping | Assign a measurement time in a well-defined clock domain |
| Unit and frame conversion | Convert raw counts to SI units and tag with a coordinate frame |
| Device control | Configure rate, range, exposure, return mode, trigger source, etc. |
| Health and diagnostics | Report rate, latency, drops, error counts, and state |
| Publication | Hand data to middleware (ROS 2, DDS, shared memory, a message bus) with appropriate QoS |
| Lifecycle | Provide deterministic start, stop, reconfigure, and recovery behavior |

---

### Layered Architecture

A layered structure keeps hardware-specific code small and makes parsers testable offline against recorded bytes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 410" width="680" height="410" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Sensor Driver Layered Architecture (svg_diagram)</title>
<text x="20" y="22" font-size="15" font-weight="bold" fill="#111111">Sensor Driver Layered Architecture (svg_diagram)</text>
<rect x="20" y="40" width="500" height="52" rx="6" fill="#e8f0fe" stroke="#1a73e8" />
<text x="270" y="62" text-anchor="middle" fill="#111111" font-weight="bold">Publication Layer</text>
<text x="270" y="80" text-anchor="middle" fill="#111111">ROS 2 topics / DDS / shared memory, QoS, frame_id</text>
<rect x="20" y="100" width="500" height="52" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="270" y="122" text-anchor="middle" fill="#111111" font-weight="bold">Conversion Layer</text>
<text x="270" y="140" text-anchor="middle" fill="#111111">Raw counts to SI units, axis remap, covariance, point assembly</text>
<rect x="20" y="160" width="500" height="52" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="270" y="182" text-anchor="middle" fill="#111111" font-weight="bold">Timestamping Layer</text>
<text x="270" y="200" text-anchor="middle" fill="#111111">Hardware stamps, device-to-host clock mapping, latency compensation</text>
<rect x="20" y="220" width="500" height="52" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="270" y="242" text-anchor="middle" fill="#111111" font-weight="bold">Framing and Validation Layer</text>
<text x="270" y="260" text-anchor="middle" fill="#111111">Resync, checksums, sequence counters, range checks</text>
<rect x="20" y="280" width="500" height="52" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="270" y="302" text-anchor="middle" fill="#111111" font-weight="bold">Transport Layer</text>
<text x="270" y="320" text-anchor="middle" fill="#111111">V4L2, UDP sockets, SPI/I2C/UART, SocketCAN, EtherCAT, GPIO/QEI</text>
<rect x="20" y="340" width="500" height="52" rx="6" fill="#eeeeee" stroke="#5f6368" />
<text x="270" y="362" text-anchor="middle" fill="#111111" font-weight="bold">Hardware</text>
<text x="270" y="380" text-anchor="middle" fill="#111111">Camera, LiDAR, IMU, Encoder, F/T, GNSS</text>
<rect x="540" y="40" width="120" height="352" rx="6" fill="#ffffff" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="600" y="190" text-anchor="middle" fill="#111111" font-weight="bold">Cross-cutting</text>
<text x="600" y="212" text-anchor="middle" fill="#111111">Lifecycle</text>
<text x="600" y="232" text-anchor="middle" fill="#111111">Configuration</text>
<text x="600" y="252" text-anchor="middle" fill="#111111">Diagnostics</text>
<text x="600" y="272" text-anchor="middle" fill="#111111">Logging</text>
</svg>

**Design rule:** only the transport and framing layers should know the device protocol. The conversion, timestamping, and publication layers should operate on typed, device-independent structures. This lets you replay recorded bytes through the parser in unit tests and swap middleware without touching decoders.

---

### Driver Lifecycle and Data Flow

A driver should be a state machine with explicit transitions, so that other components can reason about whether data is trustworthy. The states mirror the ROS 2 managed-node lifecycle (unconfigured, inactive, active), extended with degraded and error states.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure()
    Inactive --> Active: activate()
    Active --> Degraded: timeouts or error rate exceeded
    Degraded --> Active: link recovered
    Degraded --> Error: retries exhausted
    Active --> Inactive: deactivate()
    Error --> Unconfigured: cleanup()
    Inactive --> Unconfigured: cleanup()
    Unconfigured --> Finalized: shutdown()
    Finalized --> [*]
```

The runtime data path through an active driver:

```mermaid
flowchart LR
    HW["Sensor hardware"] --> TR["Transport read"]
    TR --> FR["Framer and parser"]
    FR --> VA["Validator"]
    VA --> TS["Timestamper"]
    TS --> CV["Converter and calibration"]
    CV --> RB["Ring buffer"]
    RB --> PB["Publisher"]
    FR -. "counters" .-> DG["Diagnostics"]
    VA -. "counters" .-> DG
    TS -. "latency and jitter" .-> DG
    RB -. "overruns" .-> DG
```

---

### Cross-Cutting Design Principles

#### Raw-Faithful Output, Processing Downstream

Publish data as close to what the device reported as practical (raw image, raw point packets or an unprocessed cloud, raw IMU, raw wrench). Put heavy processing, such as rectification, deskewing, filtering, and sensor fusion, in separate components. Reasons:

- It keeps the driver's CPU budget predictable.
- It allows reprocessing recorded data with improved calibration.
- It avoids baking calibration assumptions into a hardware-facing component.

Light, lossless conversions (unit scaling, axis remapping, unwrapping counters) belong in the driver.

#### Units, Frames, and Conventions

- Use SI units on the public interface: meters, radians, seconds, m/s², rad/s, newtons, newton-meters.
- Follow a documented coordinate convention. ROS's REP-103 specifies right-handed frames with x forward, y left, z up for a body frame, and optical frames with z forward, x right, y down.
- Every message carries a frame identifier that matches the calibration tree.
- Convert at the driver boundary and never leak vendor-specific units (LSBs, 0.01° azimuth, 2 mm range units) upward.

#### Threading and Buffering

The common pattern is a dedicated **reader thread** that blocks on I/O with a timeout, does minimal work (frame, validate, timestamp), and hands samples to a **consumer** through a bounded queue. A single-producer single-consumer (SPSC) lock-free ring buffer avoids priority inversion from mutexes.

**Example**

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <utility>

// Single-producer single-consumer ring. N must be a power of two.
// Usable capacity is N - 1.
template <typename T, size_t N>
class SpscRing {
  static_assert((N & (N - 1)) == 0, "N must be a power of two");
 public:
  bool push(T&& v) {
    const size_t h = head_.load(std::memory_order_relaxed);
    const size_t n = (h + 1) & (N - 1);
    if (n == tail_.load(std::memory_order_acquire)) return false;  // full
    buf_[h] = std::move(v);
    head_.store(n, std::memory_order_release);
    return true;
  }
  bool pop(T& out) {
    const size_t t = tail_.load(std::memory_order_relaxed);
    if (t == head_.load(std::memory_order_acquire)) return false;  // empty
    out = std::move(buf_[t]);
    tail_.store((t + 1) & (N - 1), std::memory_order_release);
    return true;
  }
 private:
  alignas(64) std::atomic<size_t> head_{0};
  alignas(64) std::atomic<size_t> tail_{0};
  std::array<T, N> buf_;
};
```

**Backpressure policy** must be explicit and counted. When the consumer is slow, the options are:

- Drop the oldest sample (best for live perception, where fresh data matters most).
- Drop the newest sample.
- Block the producer (appropriate only for offline or lossless logging).

Whichever you choose, increment a drop counter and expose it in diagnostics.

#### Error Handling Taxonomy

| Class | Examples | Typical response |
| --- | --- | --- |
| Transient | One checksum failure, one lost UDP packet | Count, discard the sample, continue |
| Recoverable | Link timeout, USB re-enumeration, socket error | Enter Degraded state, reconnect with backoff |
| Fatal | Missing device, config rejected, protocol mismatch | Enter Error state, report, require operator or supervisor action |

Reconnect with exponential backoff and jitter to avoid thundering-herd behavior and log spam:

$$t_{\text{wait},k} = \min\left(t_{\max},\; t_0\, 2^{k}\right) + U(0, j)$$

where $k$ is the retry index, $t_0$ the base delay, $t_{\max}$ the cap, and $U(0,j)$ a uniform random jitter.

#### Configuration

- Validate all parameters at configure time and reject invalid combinations before touching hardware (for example, a frame rate that the selected resolution cannot sustain).
- Separate **driver parameters** (port, IP, baud rate, rate, frame_id) from **calibration data** (intrinsics, extrinsics, cal matrices), which should be versioned and loaded from files.
- Read back the device's actual configuration after setting it. Many devices silently clamp requested values.

#### Diagnostics

Expose at minimum:

- Measured publish rate versus expected rate.
- Interval jitter (for example RMS of $\Delta t - \bar{\Delta t}$).
- Estimated end-to-end latency (host receive time minus measurement stamp).
- Counters: parsed OK, checksum errors, dropped, resyncs, reconnects, queue overruns.
- Device-reported health (temperature, voltage, status words, fix state).

Define a **freshness** rule that consumers can apply:

$$\text{age} = t_{\text{now}} - t_{\text{stamp}} < \tau_{\max}$$

Safety-relevant consumers (for example F/T-based collision monitoring) should treat stale data as a fault.

---

### Reference Driver Skeleton

The following C++ skeleton shows the lifecycle, reader loop, and health handling common to all six sensor types. It is simplified for clarity, and production code needs more careful shutdown ordering and error paths.

```cpp
#include <atomic>
#include <chrono>
#include <cstdint>
#include <functional>
#include <thread>
#include <utility>

enum class DriverState { Unconfigured, Inactive, Active, Degraded, Error, Finalized };
enum class ReadResult  { Ok, Timeout, Corrupt, Fatal };

struct DriverHealth {
  std::atomic<uint64_t> ok{0}, dropped{0}, corrupt{0}, timeouts{0}, reconnects{0};
};

template <typename Sample>
class SensorDriver {
 public:
  using Callback = std::function<void(Sample&&)>;
  virtual ~SensorDriver() { deactivate(); cleanup(); }

  void set_callback(Callback cb) { cb_ = std::move(cb); }
  DriverState state() const { return state_.load(); }
  const DriverHealth& health() const { return health_; }

  bool configure() {
    if (state_ != DriverState::Unconfigured) return false;
    if (!load_and_validate_params()) return false;
    state_ = DriverState::Inactive;
    return true;
  }

  bool activate() {
    if (state_ != DriverState::Inactive) return false;
    if (!open_transport() || !start_streaming()) { state_ = DriverState::Error; return false; }
    running_ = true;
    state_ = DriverState::Active;
    worker_ = std::thread([this] { run(); });
    return true;
  }

  void deactivate() {
    if (state_ != DriverState::Active && state_ != DriverState::Degraded) return;
    running_ = false;
    if (worker_.joinable()) worker_.join();
    stop_streaming();
    close_transport();
    state_ = DriverState::Inactive;
  }

  void cleanup() {
    if (state_ == DriverState::Inactive || state_ == DriverState::Error)
      state_ = DriverState::Unconfigured;
  }

 protected:
  // Hardware-specific hooks
  virtual bool load_and_validate_params() = 0;
  virtual bool open_transport() = 0;
  virtual void close_transport() = 0;
  virtual bool start_streaming() = 0;
  virtual bool stop_streaming() = 0;
  // Blocks up to a timeout. Must fill the sample, including its timestamp.
  virtual ReadResult read_one(Sample& out) = 0;

 private:
  void run() {
    int consecutive_timeouts = 0;
    int retry = 0;
    while (running_) {
      Sample s;
      switch (read_one(s)) {
        case ReadResult::Ok:
          health_.ok++;
          consecutive_timeouts = 0; retry = 0;
          if (state_ == DriverState::Degraded) state_ = DriverState::Active;
          if (cb_) cb_(std::move(s));
          break;
        case ReadResult::Corrupt:
          health_.corrupt++;
          break;
        case ReadResult::Timeout:
          health_.timeouts++;
          if (++consecutive_timeouts >= kTimeoutLimit) {
            state_ = DriverState::Degraded;
            close_transport();
            auto wait = std::chrono::milliseconds(std::min(5000, 100 << std::min(retry, 6)));
            std::this_thread::sleep_for(wait);
            if (open_transport() && start_streaming()) { health_.reconnects++; consecutive_timeouts = 0; }
            else if (++retry > kMaxRetries) { state_ = DriverState::Error; running_ = false; }
          }
          break;
        case ReadResult::Fatal:
          state_ = DriverState::Error; running_ = false; break;
      }
    }
  }

  static constexpr int kTimeoutLimit = 5;
  static constexpr int kMaxRetries = 10;
  std::atomic<DriverState> state_{DriverState::Unconfigured};
  std::atomic<bool> running_{false};
  std::thread worker_;
  Callback cb_;
  DriverHealth health_;
};
```

---

### Robust Stream Framing

Serial and USB-serial devices (IMUs, F/T sensors, GNSS receivers) deliver byte streams with no inherent message boundaries. A correct framer must resynchronize after corruption, tolerate partial messages across reads, and bound its buffer growth. The example below implements the u-blox UBX frame format: sync bytes `0xB5 0x62`, class, ID, 16-bit little-endian length, payload, and a two-byte 8-bit Fletcher checksum over class through payload.

**Example**

```python
class UbxFramer:
    SYNC = b"\xb5\x62"
    MAX_PAYLOAD = 4096

    def __init__(self):
        self.buf = bytearray()
        self.checksum_errors = 0
        self.resyncs = 0

    def feed(self, data: bytes):
        """Append bytes; yield (msg_class, msg_id, payload) for each valid frame."""
        self.buf += data
        while True:
            i = self.buf.find(self.SYNC)
            if i < 0:
                # keep a trailing 0xB5 in case the second sync byte arrives next
                self.buf = bytearray(b"\xb5") if self.buf.endswith(b"\xb5") else bytearray()
                return
            if i > 0:
                del self.buf[:i]
                self.resyncs += 1
            if len(self.buf) < 8:
                return
            length = int.from_bytes(self.buf[4:6], "little")
            if length > self.MAX_PAYLOAD:       # implausible: false sync
                del self.buf[:2]
                self.resyncs += 1
                continue
            total = 8 + length
            if len(self.buf) < total:
                return                           # wait for more bytes
            frame = bytes(self.buf[:total])
            ck_a = ck_b = 0
            for b in frame[2:-2]:
                ck_a = (ck_a + b) & 0xFF
                ck_b = (ck_b + ck_a) & 0xFF
            if (ck_a, ck_b) == (frame[-2], frame[-1]):
                del self.buf[:total]
                yield frame[2], frame[3], frame[6:-2]
            else:
                self.checksum_errors += 1
                del self.buf[:2]                 # skip the false sync and rescan
```

The same pattern (sync search, length sanity bound, checksum, skip-and-rescan) applies to most binary IMU, F/T, and GNSS serial protocols. Only the header layout and checksum algorithm change.

---

### Timestamping and Synchronization

#### Why Timestamps Matter

Sensor fusion treats each measurement as taken at a specific instant. An error $\delta t$ in a timestamp corresponds to a state error of roughly $v\,\delta t$ for a sensor moving at speed $v$. For example, a 10 ms stamp error on a platform moving at 5 m/s corresponds to 5 cm of position error. For rotational sensing, the angular error is $\omega\,\delta t$.

#### Timestamp Semantics

Define precisely what a stamp denotes, and keep it consistent:

| Sensor | Preferred stamp meaning |
| --- | --- |
| Camera | Mid-exposure (or start-of-exposure plus a known offset) |
| LiDAR | Time of first point in the scan or packet, plus per-point offsets |
| IMU | Time the sample was taken (data-ready edge), not the time it was read |
| Encoder | Time of the counter latch |
| F/T | Time of the ADC conversion |
| GNSS | Time of validity of the solution (GNSS time-of-week), not serial arrival |

#### Timestamp Sources, Best to Worst

1. **Hardware timestamp** generated by the device, a PHC-enabled NIC, or a timer capture peripheral tied to the physical event.
2. **Device-side counter** mapped to host time (see the clock mapper below).
3. **Host receive timestamp** minus an estimated fixed latency.
4. **Host receive timestamp** with no correction, the weakest option. Scheduling jitter, buffering, and transport delay all leak in.

For a host receive stamp, the corrected stamp is:

$$t_{\text{stamp}} = t_{\text{rx}} - \delta_{\text{latency}}$$

where $\delta_{\text{latency}}$ is a calibrated mean transport and processing delay. This removes bias but not jitter.

#### Device-to-Host Clock Mapping

If the sensor exposes a free-running tick counter, model the relationship as:

$$t_{\text{host}} = (1+\epsilon)\,t_{\text{dev}} + \theta + \nu$$

where $\epsilon$ is the relative drift between clocks (parts per million scale), $\theta$ is the offset, and $\nu \ge 0$ is the transport delay noise. Because delay can only add to the apparent offset, a **windowed minimum** of $t_{\text{host},i} - t_{\text{dev},i}$ is a simple, robust estimator of $\theta$.

**Example**

```python
from collections import deque

class DeviceClockMapper:
    """Maps device ticks to host nanoseconds using a windowed-minimum offset."""
    def __init__(self, tick_hz: int, counter_bits: int = 32, window: int = 500):
        self.tick_hz = tick_hz
        self.mod = 1 << counter_bits
        self.last_raw = None
        self.unwrapped = 0
        self.window = deque(maxlen=window)

    def _unwrap(self, ticks: int) -> int:
        if self.last_raw is None:
            self.unwrapped = ticks
        else:
            self.unwrapped += (ticks - self.last_raw) % self.mod  # handles rollover
        self.last_raw = ticks
        return self.unwrapped

    def stamp(self, ticks: int, host_rx_ns: int) -> int:
        dev_ns = self._unwrap(ticks) * 1_000_000_000 // self.tick_hz
        self.window.append(host_rx_ns - dev_ns)
        return dev_ns + min(self.window)
```

The window length trades responsiveness to drift against noise rejection. A window sized to cover a few seconds of data is a common starting point [Inference: the best value depends on clock stability and sample rate]. If the relative drift $\epsilon$ is significant over the window, the min-filter output develops a sawtooth, and a linear fit of the lower envelope is more appropriate.

#### Network and Hardware Synchronization Mechanisms

- **Hardware trigger:** a master pulse (from an MCU, FPGA, or a camera's strobe output) triggers exposure on every sensor, which gives the tightest alignment. The driver then maps trigger events to frames.
- **PPS (pulse-per-second):** a GNSS receiver emits one pulse per second aligned to UTC (or GPS time). Feeding PPS to LiDARs, to a host interrupt line (for example Linux `/dev/pps0`), or to a time daemon lets all devices share a time base.
- **PTP (IEEE 1588, Precision Time Protocol):** distributes time over Ethernet. With NICs and switches that support hardware timestamping it can reach sub-microsecond class synchronization, while software-only timestamping is considerably looser (results vary with hardware and network load). On Linux this is commonly done with `ptp4l` and `phc2sys`.
- **NTP/chrony:** typically millisecond-class accuracy over a LAN, which is adequate for logging but usually insufficient for tight fusion.

#### Cross-Sensor Time Offset

Even with synchronized clocks, residual constant offsets exist between, for example, camera and IMU because of internal filtering and readout latency. Model it as $t_{\text{imu}} = t_{\text{cam}} + t_d$ and estimate $t_d$ during calibration (offline tools such as Kalibr perform joint camera-IMU temporal calibration). Store $t_d$ with the calibration data and keep it out of driver code.

---

### Camera Driver Design

#### Interfaces and Standards

| Interface | Notes |
| --- | --- |
| USB (UVC, USB3 Vision) | Plug-and-play; UVC is usually exposed as a V4L2 device on Linux |
| GigE Vision / 10GigE | Ethernet; GVCP for control, GVSP for streaming; jumbo frames and packet resend matter |
| MIPI CSI-2 | Embedded boards; goes through an ISP and a V4L2 or vendor framework |
| GMSL / FPD-Link | Serializer-deserializer links for automotive-style long cables |
| GenICam | Standard feature description (exposure, gain, trigger) used by GigE Vision and USB3 Vision |

#### Key Design Concerns

**Bandwidth budgeting.** Uncompressed throughput is:

$$B = W \cdot H \cdot \frac{\text{bpp}}{8} \cdot f$$

with image width $W$, height $H$, bits per pixel bpp, and frame rate $f$. A 1920×1080 8-bit mono stream at 30 fps is about 62 MB/s, and an RGB stream at the same settings is three times that. Compare against the practical (not nominal) throughput of the link, which is lower than the headline rate.

**Shutter and exposure timing.** For a global shutter, all pixels share one exposure window, so the mid-exposure stamp is:

$$t_{\text{mid}} = t_{\text{SOE}} + \frac{t_{\text{exp}}}{2}$$

with $t_{\text{SOE}}$ the start of exposure and $t_{\text{exp}}$ the exposure time. For a rolling shutter, row $r$ starts exposing at approximately:

$$t_r = t_0 + r\,t_{\text{line}}$$

where $t_{\text{line}}$ is the line readout time. A driver should expose $t_{\text{line}}$ (or total readout time) as metadata so downstream rolling-shutter-aware algorithms can compensate.

**Auto-exposure.** When auto-exposure is enabled, the exposure time changes per frame. Read the actual exposure from per-frame metadata when available, because it shifts the mid-exposure time.

**Trigger modes.** Free-run, software trigger, hardware trigger via GPIO, and (for GigE Vision) scheduled action commands over the network. For multi-camera rigs prefer a shared hardware trigger.

**Buffer management.** Use a pool of pre-allocated buffers and avoid per-frame allocation. On Linux, V4L2 supports `MMAP`, `USERPTR`, and `DMABUF` memory models, and DMABUF enables zero-copy sharing with GPU or encoder pipelines. Respect line stride (pitch), which may be larger than `width × bytes_per_pixel`.

**Pixel formats.** Mono8/10/12/16, Bayer patterns (RGGB, GRBG, …), YUV422 (YUYV/UYVY), and packed vs unpacked high-bit-depth formats. Publish the format truthfully and let a separate component debayer or convert unless an on-device ISP already does so.

**Failure modes.** Dropped frames (sequence gaps), incomplete frames (missing packets or truncated transfers), frozen frames (the sensor repeats the last image while still delivering buffers), over-/under-exposure, and thermal throttling.

**Example** (Linux V4L2 capture loop with sequence-gap and timestamp-source handling)

```cpp
#include <fcntl.h>
#include <linux/videodev2.h>
#include <poll.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <vector>

static int xioctl(int fd, unsigned long req, void* arg) {
  int r;
  do { r = ioctl(fd, req, arg); } while (r == -1 && errno == EINTR);
  return r;
}

int main() {
  int fd = open("/dev/video0", O_RDWR | O_NONBLOCK);
  if (fd < 0) { perror("open"); return 1; }

  v4l2_format fmt{};
  fmt.type = V4L2_BUF_TYPE_VIDEO_CAPTURE;
  fmt.fmt.pix.width = 1280;
  fmt.fmt.pix.height = 720;
  fmt.fmt.pix.pixelformat = V4L2_PIX_FMT_YUYV;
  fmt.fmt.pix.field = V4L2_FIELD_NONE;
  if (xioctl(fd, VIDIOC_S_FMT, &fmt) < 0) { perror("S_FMT"); return 1; }
  // The driver may adjust the request: always read back fmt.fmt.pix.* afterwards.

  v4l2_requestbuffers req{};
  req.count = 4;
  req.type = V4L2_BUF_TYPE_VIDEO_CAPTURE;
  req.memory = V4L2_MEMORY_MMAP;
  if (xioctl(fd, VIDIOC_REQBUFS, &req) < 0) { perror("REQBUFS"); return 1; }

  struct Buf { void* ptr; size_t len; };
  std::vector<Buf> bufs(req.count);
  for (uint32_t i = 0; i < req.count; ++i) {
    v4l2_buffer b{};
    b.type = req.type; b.memory = V4L2_MEMORY_MMAP; b.index = i;
    xioctl(fd, VIDIOC_QUERYBUF, &b);
    bufs[i].len = b.length;
    bufs[i].ptr = mmap(nullptr, b.length, PROT_READ | PROT_WRITE, MAP_SHARED, fd, b.m.offset);
    xioctl(fd, VIDIOC_QBUF, &b);
  }

  v4l2_buf_type type = V4L2_BUF_TYPE_VIDEO_CAPTURE;
  xioctl(fd, VIDIOC_STREAMON, &type);

  uint32_t last_seq = 0;
  bool have_seq = false;
  uint64_t dropped = 0;

  for (;;) {
    pollfd p{fd, POLLIN, 0};
    int pr = poll(&p, 1, 1000);
    if (pr == 0) { /* timeout: report Degraded */ continue; }
    if (pr < 0) { if (errno == EINTR) continue; break; }

    v4l2_buffer b{};
    b.type = V4L2_BUF_TYPE_VIDEO_CAPTURE;
    b.memory = V4L2_MEMORY_MMAP;
    if (xioctl(fd, VIDIOC_DQBUF, &b) < 0) { if (errno == EAGAIN) continue; break; }

    int64_t stamp_ns = int64_t(b.timestamp.tv_sec) * 1000000000LL +
                       int64_t(b.timestamp.tv_usec) * 1000LL;
    bool monotonic = (b.flags & V4L2_BUF_FLAG_TIMESTAMP_MASK) == V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
    bool start_of_exposure = (b.flags & V4L2_BUF_FLAG_TSTAMP_SRC_MASK) == V4L2_BUF_FLAG_TSTAMP_SRC_SOE;

    if (have_seq && b.sequence != last_seq + 1) dropped += b.sequence - last_seq - 1;
    last_seq = b.sequence; have_seq = true;

    if (!(b.flags & V4L2_BUF_FLAG_ERROR)) {
      // publish(bufs[b.index].ptr, b.bytesused, stamp_ns, monotonic, start_of_exposure);
      std::printf("seq=%u t=%lld mono=%d soe=%d dropped=%llu\n", b.sequence,
                  (long long)stamp_ns, monotonic, start_of_exposure,
                  (unsigned long long)dropped);
    }
    xioctl(fd, VIDIOC_QBUF, &b);   // return the buffer to the driver promptly
  }
  close(fd);
}
```

The meaning of the V4L2 buffer timestamp depends on the kernel driver. Always inspect the timestamp-type and timestamp-source flags instead of assuming. Behavior varies across camera drivers and kernel versions.

---

### LiDAR Driver Design

#### Interfaces

Most 3D spinning and solid-state LiDARs stream measurements as **UDP packets over Ethernet** (Velodyne, Ouster, Hesai, Livox, RoboSense and others, each with its own packet format). 2D scanners commonly use USB/serial or Ethernet with their own protocols. Configuration (RPM, return mode, field of view, network settings) usually goes over a separate control channel such as HTTP or TCP.

#### From Packets to Scans

A driver typically does the following:

1. Receive UDP packets (unicast or multicast).
2. Detect packet loss from sequence counters, timestamps, or azimuth discontinuities.
3. Decode firing data into polar measurements (range, azimuth, elevation/channel, intensity).
4. Convert to Cartesian coordinates.
5. Accumulate points until a scan boundary (azimuth rollover for spinning units, a frame ID from the packet, or a fixed time window for non-repetitive scan patterns).
6. Publish a point cloud with per-point time offsets.

**Spherical to Cartesian** (a Velodyne-style convention, where azimuth $\alpha$ is measured clockwise from the +Y axis and elevation $\omega$ from the horizontal plane):

$$x = r\cos\omega\sin\alpha,\qquad y = r\cos\omega\cos\alpha,\qquad z = r\sin\omega$$

Other vendors use different axis conventions, so follow the device's documentation.

#### Per-Point Time and Motion Deskew

A spinning LiDAR takes about 50–100 ms per revolution at typical rates, and the platform moves during that time. For each point with time offset $t_i$ and an interpolated sensor pose $\mathbf{T}(t_i)$ (from odometry or IMU), the deskewed point in the scan reference frame is:

$$\mathbf{p}_i^{\text{ref}} = \mathbf{T}(t_{\text{ref}})^{-1}\,\mathbf{T}(t_i)\,\mathbf{p}_i$$

Drivers should publish per-point time offsets (a `time` or `t` field) so a downstream node can do this. The driver itself generally should not deskew, because it has no pose source.

#### Networking Considerations

- UDP provides no retransmission, so lost packets produce holes in the scan. Increase the socket receive buffer (`SO_RCVBUF`), and raise the kernel limit (`net.core.rmem_max`). A value in the tens of megabytes is a common starting point for high-rate sensors [Inference: depends on rate and scheduler latency].
- Use a dedicated NIC or VLAN, set the NIC IRQ affinity away from latency-critical cores, and consider jumbo frames only if the sensor supports them.
- Check reverse-path filtering and firewall rules, since a common "no data" cause is the host dropping packets from a sensor on a different subnet.
- Track `packets_received`, `packets_lost` (from sequence gaps), and `late_packets`.

#### Point Cloud Representation

- **Organized** clouds keep a (ring × column) grid, which suits range-image processing, and mark invalid returns as NaN.
- **Unorganized** clouds are a flat list, which suits sparse or non-repetitive patterns.
- Typical fields: `x, y, z, intensity (or reflectivity), ring (channel), time offset, ambient/other vendor fields`.
- Set a flag indicating whether the cloud contains NaNs (for example `is_dense` in `sensor_msgs/PointCloud2`).

**Example** (decoding a Velodyne VLP-16-style data packet; model-specific constants should be checked against the manual)

```python
import math
import struct

VLP16_ELEV = [-15, 1, -13, 3, -11, 5, -9, 7, -7, 9, -5, 11, -3, 13, -1, 15]  # degrees
BLOCK_FLAG = 0xEEFF           # bytes FF EE read as little-endian uint16
FIRING_CYCLE_US = 55.296      # one 16-channel firing sequence
CHANNEL_DT_US = 2.304         # per-channel offset within a sequence

def decode_vlp16(packet: bytes):
    """Return (packet_timestamp_us, [(x, y, z, reflectivity, t_offset_us), ...])."""
    if len(packet) != 1206:
        raise ValueError("unexpected packet length")
    ts_us, _factory = struct.unpack_from("<IH", packet, 1200)

    azimuths = []
    for b in range(12):
        flag, az = struct.unpack_from("<HH", packet, b * 100)
        if flag != BLOCK_FLAG:
            raise ValueError("bad block flag")
        azimuths.append(az / 100.0)

    gaps = [(azimuths[i + 1] - azimuths[i]) % 360.0 for i in range(11)]
    gaps.append(gaps[-1])  # reuse the last gap for the final block

    points = []
    for b in range(12):
        for seq in (0, 1):                       # two firing sequences per block
            az_deg = (azimuths[b] + seq * gaps[b] / 2.0) % 360.0
            for ch in range(16):
                off = b * 100 + 4 + (seq * 16 + ch) * 3
                dist_raw, refl = struct.unpack_from("<HB", packet, off)
                if dist_raw == 0:
                    continue                     # no return
                r = dist_raw * 0.002             # 2 mm units
                w = math.radians(VLP16_ELEV[ch])
                a = math.radians(az_deg)
                x = r * math.cos(w) * math.sin(a)
                y = r * math.cos(w) * math.cos(a)
                z = r * math.sin(w)
                t_off = (b * 2 + seq) * FIRING_CYCLE_US + ch * CHANNEL_DT_US
                points.append((x, y, z, refl, t_off))
    return ts_us, points
```

**Output** (illustrative; values depend on the scene)

```plaintext
ts_us = 1234567890
points[0] = (3.412, 8.027, -0.915, 87, 0.0)
len(points) up to 384 per packet (12 blocks x 2 sequences x 16 channels)
```

#### Failure Modes

Motor spin-up (data invalid until the target RPM is reached), thermal limits, a dirty or obstructed window, multi-LiDAR interference, rain or dust returns, and clock steps when a PPS or PTP source appears or disappears.

---

### IMU Driver Design

#### Interfaces

SPI (preferred for high rates and low jitter), I2C (simple but slower), UART/USB-serial (common for packaged AHRS units), and CAN. On Linux the kernel IIO subsystem and `spidev` are common options, and many robots use a microcontroller as a real-time front end that forwards timestamped samples to the host.

#### Measurement Model

An IMU reports angular rate and specific force corrupted by bias, scale error, and noise:

$$\tilde{\boldsymbol{\omega}} = \boldsymbol{\omega} + \mathbf{b}_g + \mathbf{n}_g$$



$$\tilde{\mathbf{a}} = \mathbf{R}^\top(\mathbf{a}_W - \mathbf{g}_W) + \mathbf{b}_a + \mathbf{n}_a$$

where $\mathbf{R}$ is the rotation from the sensor frame to the world frame, $\mathbf{g}_W = [0,0,-9.81]^\top$ is gravity in the world frame, $\mathbf{b}$ are slowly varying biases modeled as random walks ($\dot{\mathbf{b}} = \mathbf{n}_b$), and $\mathbf{n}$ is white noise. A stationary, level, z-up IMU therefore reads approximately $+9.81\ \text{m/s}^2$ on its z accelerometer axis, not zero.

Noise parameters are commonly characterized with **Allan variance**, a statistical method that plots the stability of a signal versus averaging time $\tau$:

$$\sigma^2(\tau) = \frac{1}{2(M-1)}\sum_{k=1}^{M-1}\left(\bar{y}_{k+1}-\bar{y}_k\right)^2$$

where $\bar{y}_k$ is the mean of the $k$-th of $M$ consecutive clusters of duration $\tau$. Angle/velocity random walk is read from the $-1/2$ slope region (at $\tau = 1\ \text{s}$), and bias instability from the minimum of the curve. These values feed estimator tuning, and they are not driver parameters.

#### Key Design Concerns

**Timestamp at the sampling instant.** The most common IMU driver error is stamping a sample when it is read rather than when it was taken. Preferred techniques:

- Capture the device's data-ready interrupt with a hardware timer or kernel GPIO event timestamp.
- When reading a FIFO burst of $N$ samples at output rate $f_s$, reconstruct sample times backward from a reliable reference:

$$t_i = t_{\text{ref}} - (N-1-i)\,\frac{1}{f_s}$$

and, if the device exposes a sample counter or timestamp, compare with the nominal period to detect FIFO overflow or missed samples.

**Digital filter latency.** Built-in low-pass filters add group delay. Take it from the datasheet and either compensate or document it.

**Burst reads.** Read all axes in one transaction to keep samples coherent, and verify the status/overrun bits.

**Units and scaling.** Convert with the configured full-scale range:

```cpp
#include <array>
#include <cmath>
#include <cstdint>

constexpr double kGravity = 9.80665;
constexpr double kDegToRad = M_PI / 180.0;

struct ImuSample {
  int64_t stamp_ns;
  std::array<double, 3> accel;   // m/s^2
  std::array<double, 3> gyro;    // rad/s
  float temperature_c;
};

inline double accel_to_ms2(int16_t raw, double range_g) {
  return raw * (range_g / 32768.0) * kGravity;
}
inline double gyro_to_rads(int16_t raw, double range_dps) {
  return raw * (range_dps / 32768.0) * kDegToRad;
}
```

**Axis alignment.** Apply the mounting rotation from the sensor's body axes to the platform's `imu_link` frame at the driver boundary, then publish with the right `frame_id`.

**Saturation.** Detect raw values at full-scale and flag them, since integration across saturated samples is wrong.

**Bias handling.** A driver may estimate gyro bias at startup while stationary, but it must verify the platform is actually still, and should publish raw data separately from bias-corrected data. Long-term bias estimation belongs in the state estimator.

**Orientation.** Some units (AHRS devices) output a fused quaternion. If the device does not provide orientation, set the orientation covariance's first element to `-1` in `sensor_msgs/Imu` to signal that it is absent. Magnetometers need hard-iron and soft-iron calibration and are easily disturbed by motors and structures.

#### Failure Modes

FIFO overflow, bus errors from a noisy SPI/I2C line, scale-range misconfiguration, vibration saturation, and temperature-dependent bias drift.

---

### Encoder Driver Design

#### Encoder Types

| Type | Output | Notes |
| --- | --- | --- |
| Incremental quadrature | A/B (and Z index) square waves | Needs counting hardware; position is relative until homed |
| Absolute single-turn | SSI, BiSS-C, SPI, CAN, EtherCAT | Reports angle within one revolution |
| Absolute multi-turn | Same as above plus a turn counter | Turn counter may use battery backup or gearing |

#### Quadrature Decoding

With $N$ lines per revolution, 4× decoding (counting every edge of A and B) gives:

$$\text{CPR} = 4N$$

counts per revolution, and the joint angle from a count $n$ is:

$$\theta = \frac{2\pi}{\text{CPR}}\,n$$

Use a hardware quadrature encoder interface (QEI) peripheral or an FPGA when edge rates are high. Software decoding through GPIO interrupts is easily overwhelmed and loses counts. Enable the input glitch filter to reject noise-induced spurious edges.

#### Counter Wraparound

Hardware counters are finite (commonly 16 or 32 bits). Accumulate **signed deltas** with modular arithmetic so wrap is handled automatically:

```c
#include <stdint.h>

typedef struct {
    uint16_t last_raw;
    int64_t  total;       /* unwrapped count */
} enc_t;

static inline void enc_update(enc_t *e, uint16_t raw) {
    /* Modular subtraction; valid if |true delta| < 32768 counts between calls */
    int16_t delta = (int16_t)(uint16_t)(raw - e->last_raw);
    e->total += delta;
    e->last_raw = raw;
}
```

The sampling period must be short enough that the true change between reads never exceeds half the counter range. Verify this against the maximum shaft speed.

#### Velocity Estimation

Differentiating position amplifies quantization noise. The common methods are:

- **M method** (count edges over a fixed window $T_s$): $\omega \approx \frac{2\pi}{\text{CPR}}\frac{\Delta n}{T_s}$. The velocity quantization step is $\delta\omega = \frac{2\pi}{\text{CPR}\,T_s}$, which is poor at low speed.
- **T method** (time the interval between edges): precise at low speed, noisy at high speed.
- **M/T method** (combine both): measure the number of edges $\Delta n$ and the exact time between the first and last edges within a window, giving $\omega = \frac{2\pi}{\text{CPR}}\frac{\Delta n}{\Delta t_{\text{edge}}}$, which behaves well across the speed range.

If the motor drive already provides a filtered velocity, prefer it over recomputing.

#### Absolute Encoder Concerns

- Some absolute encoders output Gray code, which converts to binary as:

```c
static inline uint32_t gray_to_bin(uint32_t g) {
    uint32_t b = g;
    while (g >>= 1) b ^= g;
    return b;
}
```

- Serial absolute protocols (SSI, BiSS-C) introduce a read latency, so stamp at the latch time and compensate for the transfer delay.
- On EtherCAT, use distributed clocks so the position sample time is deterministic.
- Always read and honor error and warning bits (for example BiSS-C detail bits).

#### Joint-Level Conversion

The driver (or the `ros2_control` hardware interface that wraps it) should apply:

- **Gear ratio** (motor-side to joint-side).
- **Direction sign** and **zero offset** (homing).
- **Index-pulse homing** for incremental encoders: record the count at the Z pulse and define the reference from it.
- **Unit conversion** to radians (or meters for linear axes).

Publish position, velocity, and, when available, effort (for example `sensor_msgs/JointState`, or `ros2_control` state interfaces).

#### Failure Modes

Missed counts from electrical noise, a loose coupling or slipped encoder, wire breaks (some line-driver encoders provide differential error outputs), counter overflow from an overly slow sample loop, and a lost multi-turn reference after a power loss.

---

### Force/Torque Sensor Driver Design

#### Principle and Interfaces

A six-axis F/T sensor uses strain gauges in Wheatstone bridge configurations. The resulting small voltages are amplified and digitized (frequently 16–24 bit ADCs), then converted into a wrench $\mathbf{w} = [F_x, F_y, F_z, T_x, T_y, T_z]^\top$. Interfaces include analog outputs read by a DAQ, RS-422/serial, CAN, EtherCAT, and Ethernet (UDP/TCP streaming). Sample rates range from about 100 Hz to several kHz depending on the model and interface.

#### Calibration Matrix

The six gauge signals map to a wrench through a factory calibration matrix $\mathbf{C} \in \mathbb{R}^{6\times 6}$ (non-diagonal, to account for cross-coupling), after subtracting a stored bias:

$$\mathbf{w} = \mathbf{C}\,(\mathbf{g} - \mathbf{g}_0)$$

where $\mathbf{g}$ is the vector of gauge readings and $\mathbf{g}_0$ the bias. Some sensors apply $\mathbf{C}$ internally and stream calibrated values, while others stream raw gauge counts and require the host to apply it. Check which one applies, and apply it exactly once.

#### Bias (Tare) and Gravity Compensation

- **Bias/tare:** average $N$ samples while the sensor is unloaded (or in a known reference state) to estimate the offset.
- **Gravity compensation:** an attached tool with mass $m$ and center of mass $\mathbf{c}$ (in the sensor frame) produces a pose-dependent wrench. For a rotation $\mathbf{R}_{SW}$ from world to sensor frame:

$$\mathbf{f}_g = m\,\mathbf{R}_{SW}\,\mathbf{g}_W,\qquad \boldsymbol{\tau}_g = \mathbf{c}\times\mathbf{f}_g$$



$$\mathbf{w}_{\text{comp}} = \mathbf{w}_{\text{meas}} - \mathbf{w}_b - \begin{bmatrix}\mathbf{f}_g\\ \boldsymbol{\tau}_g\end{bmatrix}$$

The unknowns $m$, $m\mathbf{c}$, and the intrinsic bias $\mathbf{w}_b$ can be estimated jointly with linear least squares from readings at several static orientations, since $\mathbf{f}_{\text{meas}} = \mathbf{f}_b + m\,\mathbf{R}_{SW}\mathbf{g}_W$ and $\boldsymbol{\tau}_{\text{meas}} = \boldsymbol{\tau}_b - [\mathbf{R}_{SW}\mathbf{g}_W]_\times (m\mathbf{c})$. Take care not to subtract gravity twice if the tare was captured with the tool attached.

**Example**

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]],
                     [v[2], 0, -v[0]],
                     [-v[1], v[0], 0]])

def apply_calibration(gauges, C, gauge_bias):
    """gauges: (6,) raw gauge values -> (6,) wrench [Fx Fy Fz Tx Ty Tz]."""
    return C @ (gauges - gauge_bias)

def gravity_wrench(R_sw, mass, com_s, g_w=np.array([0.0, 0.0, -9.80665])):
    f = mass * (R_sw @ g_w)
    tau = np.cross(com_s, f)
    return np.hstack([f, tau])

def compensate(w_meas, w_bias, R_sw, mass, com_s):
    return w_meas - w_bias - gravity_wrench(R_sw, mass, com_s)

def estimate_load(R_sw_list, w_meas_list, g_w=np.array([0.0, 0.0, -9.80665])):
    """Least-squares estimate of [bias(6), mass, mass*com(3)] from static poses."""
    A, y = [], []
    for R_sw, w in zip(R_sw_list, w_meas_list):
        gs = R_sw @ g_w
        A_f = np.hstack([np.eye(3), np.zeros((3, 3)), gs.reshape(3, 1), np.zeros((3, 3))])
        A_t = np.hstack([np.zeros((3, 3)), np.eye(3), np.zeros((3, 1)), -skew(gs)])
        A += [A_f, A_t]
        y += [w[:3], w[3:]]
    x, *_ = np.linalg.lstsq(np.vstack(A), np.hstack(y), rcond=None)
    bias, mass, mc = x[:6], x[6], x[7:]
    return bias, mass, mc / mass if abs(mass) > 1e-9 else mc
```

#### Wrench Frame Transformation

To express a wrench measured in frame $A$ in frame $B$ (where $\mathbf{R}$ rotates $A$ vectors into $B$, and $\mathbf{p}$ is the position of $A$'s origin expressed in $B$):

$$\begin{bmatrix}\mathbf{f}_B\\ \boldsymbol{\tau}_B\end{bmatrix} = \begin{bmatrix}\mathbf{R} & \mathbf{0}\\ [\mathbf{p}]_\times\mathbf{R} & \mathbf{R}\end{bmatrix}\begin{bmatrix}\mathbf{f}_A\\ \boldsymbol{\tau}_A\end{bmatrix}$$

The driver publishes in the sensor frame, and a tool-frame transform is applied downstream.

#### Other Design Concerns

- **Temperature drift.** Strain-gauge offsets drift with temperature. Many sensors include a temperature channel or compensation, and re-tare policies should be explicit.
- **Overload and saturation.** Detect gauge or wrench values near the rated capacity and flag them. Overload can permanently damage the sensor, so surface this to the safety layer.
- **Filtering.** Low-pass filtering reduces noise, but it adds delay. Report the filter's effective latency, because force controllers are sensitive to it.
- **Latency and determinism.** Contact detection and impedance control require low and predictable latency. Prefer fieldbus interfaces with deterministic timing (EtherCAT) for control loops, and timestamp at conversion time.
- **Staleness.** Apply the freshness rule from the diagnostics section. If the wrench stops updating, an interlock should treat it as a fault.
- **Zero-offset on power-up.** Do not silently re-tare during motion.

#### Failure Modes

Bias drift, gauge or cable damage (a stuck or flat channel), saturation, vibration-induced noise, electromagnetic interference on analog lines, and cable strain that mimics real load.

---

### GNSS Driver Design

#### Interfaces and Protocols

| Item | Description |
| --- | --- |
| Transport | UART or USB serial, Ethernet (some units), CAN |
| NMEA 0183 | Human-readable ASCII sentences (GGA, RMC, GSA, GSV, GST, …); simple but low resolution and sometimes lossy |
| Binary vendor protocols | u-blox UBX, NovAtel, Septentrio SBF, Trimble, and others; higher rate, richer fields, accuracy estimates |
| RTCM 3.x | Differential correction messages sent **to** the receiver for RTK |
| NTRIP | HTTP-based protocol that streams RTCM from a caster (server) over the internet |

#### Core Concepts

**Fix type** reflects solution quality. Typical NMEA GGA fix-quality codes are 0 (invalid), 1 (standalone GPS), 2 (differential), 4 (RTK fixed), and 5 (RTK float). An RTK fixed solution can reach centimeter-level accuracy, while a standalone solution is typically meters. Preserve the distinction in the published data, because `sensor_msgs/NavSatStatus` alone cannot represent RTK states, so it is usually carried in an additional field or message.

**DOP and accuracy estimates.** Dilution of precision (HDOP/VDOP/PDOP) describes satellite geometry. Binary protocols report estimated accuracy (for example horizontal and vertical accuracy in meters), which is better for covariance than approximating $\sigma_h \approx \text{HDOP}\cdot\sigma_{\text{UERE}}$ (a rough approximation using a nominal user-equivalent range error).

**Time.** GNSS time of week identifies when the solution is valid. GPS time differs from UTC by an integer number of leap seconds (18 s since the 2017 leap second; this may change if future leap seconds are introduced [Unverified: read the current value from the receiver's leap-second field instead of hardcoding it]). Stamp a position with its time of validity, and use PPS to align host time.

**Latency.** The solution is computed from measurements slightly before it is transmitted, and then travels over the link. Stamp with the receiver's time of validity, not the arrival time of the serial bytes.

#### Coordinate Conversion

GNSS reports geodetic latitude $\phi$, longitude $\lambda$, and height $h$ on the WGS84 ellipsoid ($a = 6378137.0\ \text{m}$, $f = 1/298.257223563$, $e^2 = f(2-f)$). To convert to Earth-centered Earth-fixed (ECEF):

$$N = \frac{a}{\sqrt{1 - e^2\sin^2\phi}}$$



$$X = (N+h)\cos\phi\cos\lambda,\quad Y = (N+h)\cos\phi\sin\lambda,\quad Z = \left(N(1-e^2)+h\right)\sin\phi$$

and then into a local east-north-up (ENU) frame about a reference point $(\phi_0, \lambda_0)$ with ECEF coordinates $(X_0,Y_0,Z_0)$:

$$\begin{bmatrix}e\\ n\\ u\end{bmatrix} = \begin{bmatrix}-\sin\lambda_0 & \cos\lambda_0 & 0\\ -\sin\phi_0\cos\lambda_0 & -\sin\phi_0\sin\lambda_0 & \cos\phi_0\\ \cos\phi_0\cos\lambda_0 & \cos\phi_0\sin\lambda_0 & \sin\phi_0\end{bmatrix}\begin{bmatrix}X-X_0\\ Y-Y_0\\ Z-Z_0\end{bmatrix}$$

The driver typically publishes geodetic coordinates (`sensor_msgs/NavSatFix`, which defines altitude relative to the WGS84 ellipsoid) and leaves projection to ENU or UTM to a separate component. Note that NMEA GGA reports altitude above mean sea level with a separate geoid separation field.

#### RTK and NTRIP

An NTRIP client in or beside the driver:

1. Connects to the caster with credentials and a mountpoint.
2. Receives RTCM messages and writes them to the receiver's correction port.
3. For virtual-reference-station (VRS) networks, periodically sends the rover's own GGA sentence to the caster.
4. Reconnects with backoff, and reports correction age.

Correction age and fix type should be diagnosed. RTK fixed solutions degrade to float or standalone when corrections lapse.

**Example** (NMEA GGA parsing with checksum validation)

```python
from functools import reduce

def with_checksum(body: str) -> str:
    cs = reduce(lambda a, c: a ^ ord(c), body, 0)
    return f"${body}*{cs:02X}"

def nmea_checksum_ok(sentence: str) -> bool:
    if not sentence.startswith("$") or "*" not in sentence:
        return False
    body, _, given = sentence[1:].partition("*")
    calc = reduce(lambda a, c: a ^ ord(c), body, 0)
    try:
        return calc == int(given.strip()[:2], 16)
    except ValueError:
        return False

def dm_to_deg(dm: str, hemi: str) -> float:
    dot = dm.index(".")
    deg = int(dm[: dot - 2])
    minutes = float(dm[dot - 2:])
    val = deg + minutes / 60.0
    return -val if hemi in ("S", "W") else val

def parse_gga(sentence: str):
    if not nmea_checksum_ok(sentence):
        raise ValueError("bad checksum")
    f = sentence.split("*")[0].split(",")
    if not f[0].endswith("GGA"):
        raise ValueError("not a GGA sentence")
    fix = int(f[6] or 0)
    if fix == 0:
        return None                      # no valid fix
    return {
        "utc": f[1],
        "lat": dm_to_deg(f[2], f[3]),
        "lon": dm_to_deg(f[4], f[5]),
        "fix_quality": fix,
        "num_sats": int(f[7] or 0),
        "hdop": float(f[8]) if f[8] else None,
        "alt_msl_m": float(f[9]) if f[9] else None,
        "geoid_sep_m": float(f[11]) if f[11] else None,
    }

sentence = with_checksum("GPGGA,092750.000,5321.6802,N,00630.3372,W,1,8,1.03,61.7,M,55.2,M,,")
print(parse_gga(sentence))
```

**Output**

```plaintext
{'utc': '092750.000', 'lat': 53.36133666666667, 'lon': -6.5056200000000004,
 'fix_quality': 1, 'num_sats': 8, 'hdop': 1.03, 'alt_msl_m': 61.7, 'geoid_sep_m': 55.2}
```

(Floating-point formatting may vary slightly between Python versions.)

#### Failure Modes

Loss of fix under canopy, in urban canyons, or in tunnels; multipath producing position jumps; RTK corrections lapsing; antenna cable faults; and jamming or spoofing. Monitor receiver-provided indicators such as carrier-to-noise ratio, automatic gain control level, and any jamming or spoofing flags, and flag sudden position jumps that are inconsistent with the vehicle's dynamics.

---

### Middleware Integration (ROS 2)

| Sensor | Typical message type | Notes |
| --- | --- | --- |
| Camera | `sensor_msgs/Image` + `sensor_msgs/CameraInfo` | Optical frame; publish intrinsics with the same stamp |
| LiDAR (3D) | `sensor_msgs/PointCloud2` | Include ring and time fields; NaN for invalid |
| LiDAR (2D) | `sensor_msgs/LaserScan` | Angular range, increments, time increment |
| IMU | `sensor_msgs/Imu` | Covariances; orientation covariance first element `-1` if absent |
| Encoder | `sensor_msgs/JointState` or `ros2_control` state interfaces | Position, velocity, effort |
| F/T | `geometry_msgs/WrenchStamped` | Sensor frame |
| GNSS | `sensor_msgs/NavSatFix` (+ velocity/time-reference as needed) | Covariance and status must be filled |

**Quality of service.** High-rate streaming sensor data typically uses `SensorDataQoS` (best-effort reliability, small depth), so that a slow subscriber does not stall the publisher. Latched or reliable QoS suits configuration-style topics such as camera info.

**Example**

```cpp
auto qos = rclcpp::SensorDataQoS();
imu_pub_ = create_publisher<sensor_msgs::msg::Imu>("imu/data_raw", qos);

void publish(const ImuSample& s) {
  sensor_msgs::msg::Imu msg;
  msg.header.stamp = rclcpp::Time(s.stamp_ns);   // measurement time, not publish time
  msg.header.frame_id = "imu_link";
  msg.linear_acceleration.x = s.accel[0];
  msg.linear_acceleration.y = s.accel[1];
  msg.linear_acceleration.z = s.accel[2];
  msg.angular_velocity.x = s.gyro[0];
  msg.angular_velocity.y = s.gyro[1];
  msg.angular_velocity.z = s.gyro[2];
  msg.orientation_covariance[0] = -1.0;          // no orientation estimate
  imu_pub_->publish(msg);
}
```

**Implementation tips**

- Implement the driver as a **managed (lifecycle) node** so a supervisor can configure, activate, and deactivate it deterministically.
- For high-bandwidth images and point clouds, use **composable nodes with intra-process communication** or loaned messages to avoid copies. Behavior depends on the RMW implementation and QoS settings.
- For actuators' joint sensors, implementing `hardware_interface::SensorInterface` or `SystemInterface` in `ros2_control` places the driver in the real-time control loop with deterministic read/write cycles.
- Publish `diagnostic_msgs/DiagnosticArray` (for example through `diagnostic_updater`) for health.

---

### Sensor Comparison

| Aspect | Camera | LiDAR | IMU | Encoder | F/T | GNSS |
| --- | --- | --- | --- | --- | --- | --- |
| Typical transport | USB3, GigE, MIPI CSI-2 | UDP/Ethernet | SPI, I2C, UART | QEI, SSI/BiSS-C, EtherCAT | EtherCAT, Ethernet, serial, analog | UART/USB, Ethernet |
| Typical rate | 15–120+ Hz | 5–20 Hz scans | 100–1000+ Hz | 1 kHz and up | 100 Hz to several kHz | 1–20 Hz (some higher) |
| Data volume | High (tens to hundreds of MB/s) | Medium to high | Low | Very low | Low | Very low |
| Main timing challenge | Exposure-relative stamp, rolling shutter | Per-point time, packet loss | Sample vs read time, FIFO | Latch time, serial latency | Conversion time, filter delay | Time of validity, latency, PPS |
| Key conversion | Pixel format, stride | Polar to Cartesian, deskew data | Units, axis remap, bias | Counts to angle, gear ratio | Cal matrix, tare, gravity | Fix type, geodetic frames |
| Dominant failure modes | Dropped/frozen frames | Packet loss, spin-up | Saturation, FIFO overflow | Missed counts, wrap | Overload, drift, staleness | Loss of fix, multipath, RTK lapse |

---

### Testing and Validation

#### Test Layers

1. **Parser unit tests** feed recorded byte captures (golden files) and assert exact decoded values.
2. **Fuzz and property tests** feed random or corrupted bytes and assert that the parser never crashes, never loops forever, and bounds its buffer.
3. **Fault injection** simulates truncated packets, bit flips, sequence gaps, clock rollover, and USB or socket disconnects.
4. **Replay tests** run recorded raw data (for example bag files or pcap captures) through the full driver offline, which makes timing behavior reproducible.
5. **Hardware-in-the-loop tests** run with the real sensor on a bench, and verify rate, jitter, and latency against thresholds.
6. **Simulation** uses simulated sensors or a device emulator that speaks the real protocol, which enables CI without hardware.

**Example** (property-based test for the framer)

```python
from hypothesis import given, strategies as st

@given(st.binary(max_size=4096))
def test_framer_survives_garbage(data):
    framer = UbxFramer()
    for _cls, _id, payload in framer.feed(data):
        assert len(payload) <= UbxFramer.MAX_PAYLOAD
    assert len(framer.buf) <= UbxFramer.MAX_PAYLOAD + 8
```

#### Timing Validation Checks

- Compare driver stamps against an independent reference (for example an oscilloscope or logic analyzer on the trigger line, or a PPS reference).
- Verify monotonic stamps (no backward jumps), and detect duplicates.
- Measure interval statistics: mean, standard deviation, and maximum gap.
- Confirm rate stability under CPU load, because scheduling delays often surface only under stress.

---

### Performance and Real-Time Tuning

- Preallocate all buffers and avoid heap allocation, locks that can block, and logging on the hot path.
- Use a real-time scheduling policy (for example `SCHED_FIFO`) with an appropriate priority for the reader thread, and pin it to an isolated core when determinism matters. Avoid running real-time threads at a priority above critical kernel threads.
- Set interrupt affinity so NIC or serial interrupts land on cores away from the busiest user processes.
- Use zero-copy paths (DMABUF, shared memory, loaned messages) for images and point clouds.
- Prefer batch reads (FIFO bursts, `recvmmsg` for UDP) over per-sample system calls when latency permits.
- Measure with tracing tools (`perf`, `ftrace`, `cyclictest`) instead of guessing. Results vary with kernel configuration and hardware.

---

### Safety and Security Considerations

- **Fail-safe defaults.** A driver that stops publishing should be detected by consumers through the freshness rule. A silent stall must never look like valid data.
- **Safety-rated sensing.** Signals used for safety functions (for example F/T-based collision stops, encoder-based safe-speed limits) typically require certified hardware, redundant channels, and a safety-rated communication layer. A general-purpose driver is not sufficient on its own.
- **Input validation.** Treat all network and serial input as untrusted. Bound lengths, validate checksums, and do not trust length fields.
- **Credentials.** NTRIP credentials and device-control endpoints should not be hardcoded or logged.
- **GNSS integrity.** Spoofing and jamming are real threats to outdoor robots. Cross-check GNSS against inertial and odometry data, and flag implausible jumps.
- **Network exposure.** Isolate sensor networks (VLAN or dedicated NIC), and disable unneeded services on the sensor.

---

### Common Pitfalls

1. Stamping with the host receive time instead of the measurement time.
2. Assuming a UDP or serial read returns exactly one message.
3. Ignoring counter rollover, in either encoder counts or device tick timestamps.
4. Applying a calibration matrix twice, or forgetting that the sensor already applied it.
5. Subtracting gravity twice (tare taken with the tool mounted plus model-based compensation).
6. Silent frame drops, with no counters or diagnostics.
7. Allocating memory per frame or per packet on the hot path.
8. Hardcoding vendor constants (leap seconds, packet sizes, firing timing) without a model or firmware check.
9. Mixing frame conventions (camera optical versus body, NED versus ENU) without explicit transforms.
10. Publishing processed data under a raw topic name, or vice versa, which makes reprocessing impossible.
11. Reconnecting in a tight loop with no backoff.
12. Letting the reader thread block on a slow consumer, which turns a downstream slowdown into data loss at the source.

---

**Key Points**

- A sensor driver is a layered pipeline of transport, framing and validation, timestamping, conversion, and publication, supervised by an explicit lifecycle state machine and exposed through diagnostics.
- Timestamp meaning is the central design decision: use the sample or exposure time, prefer hardware or device-side clocks, and map device time to host time with a robust estimator.
- Framers must resynchronize, bound their buffers, and verify checksums, and parsers should be tested against recorded bytes and fuzzed input.
- Camera drivers manage bandwidth, shutter and exposure timing, buffer pools, and dropped-frame detection. LiDAR drivers manage UDP loss, scan assembly, and per-point times for deskewing.
- IMU drivers stamp at the data-ready edge, handle FIFO bursts, and preserve raw data. Encoder drivers use hardware counters, modular delta accumulation, and M/T velocity estimation.
- F/T drivers apply the calibration matrix once, support tare and gravity compensation, and watch for overload and staleness. GNSS drivers handle fix types, time of validity, geodetic conversion, and RTK correction streams.
- Publish raw-faithful data in SI units with explicit frames, and keep heavy processing and calibration application in downstream components.
- Safety-relevant sensing needs freshness monitoring and, where required, certified hardware beyond a general-purpose driver.

**Conclusion**

Good sensor drivers are defined less by decoding bytes than by what they guarantee: correct timing semantics, honest health reporting, bounded resource use, and recoverable failure behavior. The architecture and techniques above (layering, lifecycle management, robust framing, device-to-host clock mapping, and per-sensor handling of exposure, scan, sample, counter, wrench, and fix semantics) apply across vendors and middleware. Vendor-specific constants and kernel-driver behavior will vary, so confirm them against datasheets and test on the target hardware.

**Related Topics**

- Time synchronization with PTP, PPS, and hardware triggering
- Camera calibration (intrinsics, extrinsics, rolling-shutter models) and camera-IMU temporal calibration
- LiDAR motion compensation, point cloud filtering, and multi-LiDAR calibration
- IMU noise characterization (Allan variance) and preintegration
- Joint-space state estimation and `ros2_control` hardware interfaces
- Force control, impedance control, and contact detection with F/T feedback
- RTK GNSS, NTRIP infrastructure, and GNSS/INS fusion
- Real-time Linux tuning (PREEMPT_RT, CPU isolation, IRQ affinity)
- Sensor data recording and replay (bag files, pcap), and hardware-in-the-loop test benches
- Functional safety for sensing (redundancy, diagnostics coverage, safety-rated buses)