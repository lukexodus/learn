## Cross Platform Considerations (Windows, macOS, RTOS)


Robotics software is developed and deployed across a wider range of operating systems than most application domains. Engineers commonly write code on Windows or macOS laptops, run simulation and CI on Linux, and deploy to targets that may run Linux, Windows IoT/Enterprise, or a Real-Time Operating System (RTOS) such as FreeRTOS, Zephyr, or VxWorks on microcontrollers. Each platform differs in process model, scheduling guarantees, file system semantics, device access, build toolchains, and packaging. **Cross-platform engineering** is the practice of structuring code, builds, tests, and deployment so that the same system behaves correctly, and fails predictably, across these environments.

The central design question is rarely "can the code compile everywhere?" but "which guarantees (timing, safety, security, device access) does each platform provide, and which must be re-established?" A control loop that meets its deadline on a Linux PREEMPT_RT target may miss it on stock Windows; a serial driver that works on Linux may need a different API and permission model on macOS.

Support levels, version numbers, and vendor policies change frequently. Verify specifics (for example ROS 2 tier-1 platforms, Windows Subsystem for Linux features, RTOS certification status) against current documentation.

### Platform Landscape

| Platform class | Typical robotics role | Scheduling model | Determinism |
| --- | --- | --- | --- |
| **Linux (desktop/server)** | Reference platform: ROS 2, simulation, perception, CI | Preemptive, time-sharing (CFS/EEVDF); optional real-time classes | Soft real-time; hard real-time with PREEMPT_RT tuning |
| **Windows** | Engineering workstations, HMIs, industrial PCs, vendor SDK tooling, some ROS 2 deployments | Priority-based preemptive | Soft real-time; hard real-time only with add-ons (for example third-party real-time extensions) |
| **macOS** | Developer laptops, mobile app and simulation front ends, occasional lightweight tooling | Mach/XNU priority scheduling with QoS classes | Soft real-time at best; no hard real-time guarantee |
| **RTOS (FreeRTOS, Zephyr, ThreadX, VxWorks, QNX, RTEMS, NuttX)** | Microcontrollers, motor drives, safety controllers, sensor front ends | Priority-based preemptive, bounded interrupt latency | Hard real-time, analyzable worst-case latency |
| **Bare metal** | Simplest microcontroller firmware | Super-loop or interrupt-driven | Deterministic but no OS services |

**Key Points**

- **Hard real-time**: missing a deadline is a failure (motor commutation, safety stop).
- **Firm real-time**: a late result is discarded but the system continues.
- **Soft real-time**: late results degrade quality (video frame, planner update).
- General-purpose desktop operating systems are designed for throughput and fairness, not bounded latency, so timing-critical loops belong on an RTOS, a real-time-configured Linux, or dedicated hardware.
- ROS 2 platform tiers (documented in REP 2000) classify platforms by level of support and testing; Linux is the primary tier, while Windows and macOS have different support levels that change between distributions [verify current tiers].

### Reference Architecture Across Platforms

A common and robust pattern separates **hard real-time control** from **non-real-time application logic**, linked by a well-defined message interface.

```mermaid
flowchart LR
    subgraph Dev[Development Hosts]
        W[Windows laptop]
        M[macOS laptop]
        L[Linux workstation]
    end
    subgraph CI[CI and Simulation]
        C[Linux CI runners<br/>containers, headless sim]
        WM[Windows and macOS CI runners<br/>portability checks]
    end
    subgraph Robot[Robot Target]
        H[Main computer<br/>Linux or Windows IoT<br/>planning, perception, ROS 2]
        R[Real-time controller<br/>RTOS on MCU or PREEMPT_RT<br/>control loops, safety]
        A[Actuators and sensors]
    end
    W --> C
    M --> C
    L --> C
    C --> H
    H <-->|micro-ROS, CAN, EtherCAT, UART, Ethernet| R
    R --> A
```

Design rules that follow from this architecture:

1. Keep timing-critical logic behind a narrow, versioned interface.
2. Keep application logic free of platform-specific calls by isolating them in a **platform abstraction layer (PAL)**.
3. Build and test the portable core on every supported platform in CI.
4. Treat the real-time side as a separately certified or separately verified component.

### Windows

#### Characteristics

| Area | Behavior and implications |
| --- | --- |
| **Process and threads** | Win32 threads with priority levels (1 to 31, with a real-time priority class); no `fork()` |
| **Scheduler and timers** | Default timer resolution is coarse (commonly around 15.6 ms unless raised); `timeBeginPeriod` and high-resolution waitable timers improve it, with power and jitter trade-offs |
| **Real-time capability** | Not hard real-time. Real-time behavior needs extensions (third-party real-time subsystems that run a separate kernel alongside Windows) or offloading to a separate controller |
| **File system** | Case-insensitive by default, backslash separators, drive letters, `MAX_PATH` limit of 260 characters unless long paths are enabled, reserved names (`CON`, `NUL`), file locking prevents deleting open files |
| **Line endings** | CRLF; can corrupt shell scripts and some text protocols if not normalized |
| **Text encoding** | UTF-16 in Win32 wide APIs; legacy code pages for narrow APIs; UTF-8 support has improved in recent versions |
| **Device access** | COM ports (`COM3`), WinUSB/libusb drivers, vendor drivers requiring signing; hot-plug identity changes across reboots |
| **Services** | Windows Services (SCM) instead of `systemd` units |
| **Networking** | Windows Firewall prompts and profiles can silently block DDS multicast discovery |
| **Permissions and security** | UAC, driver signature enforcement, Defender scanning that can slow builds and I/O |
| **Package management** | `winget`, Chocolatey, vcpkg, Conan, MSI/MSIX installers |

#### Toolchain and Build

- **Compilers**: MSVC (`cl.exe`), Clang/`clang-cl`, MinGW-w64 (GCC). MSVC and MinGW use different C++ ABIs, so binaries and libraries must not be mixed.
- **Runtime libraries**: Visual C++ Redistributable versions and static versus dynamic CRT (`/MT` versus `/MD`) must match across all linked components, otherwise heap and `errno` mismatches cause crashes.
- **Symbol visibility**: Windows DLLs export nothing by default, unlike ELF shared objects. Use explicit export macros or CMake's `WINDOWS_EXPORT_ALL_SYMBOLS` as a stopgap.

```cpp
// Portable export macro for shared libraries
#if defined(_WIN32)
  #ifdef ROBOTKIT_BUILDING_DLL
    #define ROBOTKIT_API __declspec(dllexport)
  #else
    #define ROBOTKIT_API __declspec(dllimport)
  #endif
#else
  #define ROBOTKIT_API __attribute__((visibility("default")))
#endif

class ROBOTKIT_API JointController { /* ... */ };
```

```cmake
# CMake: generate the export header instead of hand-writing it
include(GenerateExportHeader)
add_library(robotkit SHARED src/joint_controller.cpp)
generate_export_header(robotkit)
set_target_properties(robotkit PROPERTIES
  CXX_VISIBILITY_PRESET hidden
  VISIBILITY_INLINES_HIDDEN YES)
```

#### Windows Subsystem for Linux (WSL 2)

WSL 2 runs a real Linux kernel in a lightweight virtual machine, allowing Linux-only robotics toolchains on Windows hosts. Considerations:

- Good for development, build, and headless simulation.
- **USB and serial devices** require forwarding (for example `usbipd-win`); performance and latency differ from native Linux.
- **GPU passthrough** and GUI applications (WSLg) are supported in current versions but depend on drivers.
- **Networking** is NAT-based by default; DDS multicast discovery between WSL and other hosts can require mirrored networking mode or manual configuration [behavior varies by Windows version].
- Cross-file-system access (`/mnt/c`) is much slower than the native Linux file system; keep workspaces inside the Linux file system.
- WSL 2 is not a real-time environment.

#### Timing Example (Windows)

```cpp
#include <windows.h>
#include <timeapi.h>
#pragma comment(lib, "winmm.lib")

// Raise timer resolution for the process lifetime (affects system power use).
struct HighResTimerScope {
  HighResTimerScope()  { timeBeginPeriod(1); }
  ~HighResTimerScope() { timeEndPeriod(1); }
};

void SetRealtimeThreadPriority() {
  SetPriorityClass(GetCurrentProcess(), HIGH_PRIORITY_CLASS);
  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_TIME_CRITICAL);
}
```

Even with elevated priority, drivers, DPCs, and other system activity can introduce millisecond-scale jitter; measure on the target hardware.

### macOS

#### Characteristics

| Area | Behavior and implications |
| --- | --- |
| **Kernel and process model** | XNU (Mach plus BSD); POSIX-compliant (`fork`, pthreads), but not Linux: no `epoll`, `eventfd`, `timerfd`, `/proc`, `sched_setscheduler` for `SCHED_FIFO` |
| **Scheduling** | QoS classes and Mach time-constraint policy (`thread_policy_set` with `THREAD_TIME_CONSTRAINT_POLICY`) for audio-like periodic work; no `SCHED_FIFO` real-time guarantees |
| **Event and I/O APIs** | `kqueue` instead of `epoll`; `mach_absolute_time` and `clock_gettime` with limits on `CLOCK_MONOTONIC_RAW` availability by version |
| **File system** | APFS, case-insensitive by default (case-sensitive optional), Unicode normalization differences (NFD versus NFC filenames) |
| **Shared libraries** | Mach-O format, `.dylib`, `@rpath`/`@loader_path`, `DYLD_*` variables restricted by System Integrity Protection (SIP) |
| **Device access** | Serial at `/dev/cu.*` and `/dev/tty.*` (use `cu.*` for outgoing connections), IOKit for USB and HID, kernel extensions largely replaced by DriverKit system extensions |
| **Security model** | Gatekeeper, notarization, code signing, hardened runtime, and privacy prompts (TCC) for camera, microphone, and file access |
| **Hardware** | Apple silicon (arm64) and legacy Intel (x86_64); universal binaries and Rosetta 2 translation |
| **Networking** | Local Network privacy permission can block multicast discovery until the user grants access |
| **Package management** | Homebrew, MacPorts, Conan, `.pkg` installers, app bundles, DMG |

#### Toolchain and Build

- **Compiler**: Apple Clang with the Xcode command line tools; `libc++` is the default C++ standard library. Feature availability tracks the SDK and deployment target, not just the compiler version.
- **Architectures**: build `arm64` and `x86_64` separately or as universal binaries.
- **Deployment target**: set the minimum macOS version to control API availability.

```cmake
# CMake for macOS: universal binary and deployment target
set(CMAKE_OSX_ARCHITECTURES "arm64;x86_64" CACHE STRING "")
set(CMAKE_OSX_DEPLOYMENT_TARGET "12.0" CACHE STRING "")
set(CMAKE_INSTALL_RPATH "@loader_path/../lib")
```

Dependencies must also be available for both architectures (or built per architecture and combined with `lipo`), which is a frequent source of link errors.

```bash
# Inspect and combine architectures
lipo -info libfoo.dylib
lipo -create libfoo_arm64.dylib libfoo_x86_64.dylib -output libfoo.dylib
otool -L ./robot_node               # list linked dynamic libraries
codesign --sign - --force ./robot_node   # ad-hoc sign (needed on Apple silicon)
```

macOS is generally used for development and non-real-time tooling; ROS 2 support on macOS has historically been limited compared with Linux, so confirm the current tier before planning deployment.

### RTOS

#### What an RTOS Provides

An RTOS offers deterministic scheduling primitives (tasks, priorities, semaphores, mutexes with priority inheritance, queues, timers) with **bounded and documented worst-case latencies**, small memory footprints, and support for running on microcontrollers without an MMU. It does not, by itself, guarantee that an application meets deadlines; that depends on task design, interrupt handling, and analysis of worst-case execution time (WCET).

| RTOS | Notes (verify current licensing and certification) |
| --- | --- |
| **FreeRTOS** | Small kernel, widely ported, MIT license; AWS-maintained ecosystem; safety-certified variants available commercially (for example SAFERTOS) |
| **Zephyr** | Linux Foundation project, rich device model and driver ecosystem, Devicetree and Kconfig, `west` build tool, official micro-ROS support |
| **Azure RTOS ThreadX / Eclipse ThreadX** | Transferred to open source under the Eclipse Foundation; certification history for safety domains |
| **VxWorks** | Commercial, long aerospace/industrial history, POSIX-style APIs, safety-certifiable editions |
| **QNX Neutrino** | Commercial microkernel RTOS with POSIX API, strong in automotive and robotics, certifiable editions |
| **RTEMS** | Open source, POSIX-oriented, space and research use |
| **NuttX** | POSIX-like API, used in PX4 flight stack |
| **Linux with PREEMPT_RT** | Not a separate RTOS, but a real-time configuration of Linux; suits application-class processors |

#### Key RTOS Concepts

**Key Points**

- **Priority-based preemption**: the highest-priority ready task always runs.
- **Rate-Monotonic Scheduling (RMS)**: assigns higher priority to tasks with shorter periods. For $n$ independent periodic tasks, a sufficient utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period of task $i$. As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$. Exceeding the bound does not necessarily mean a task set is unschedulable; exact response-time analysis can show schedulability at higher utilization.

- **Priority inversion**: a high-priority task blocked by a low-priority task that holds a needed lock, while a medium-priority task preempts the low one. Mitigated by **priority inheritance** or **priority ceiling** protocols.
- **Interrupt discipline**: keep interrupt service routines (ISRs) short; defer work to tasks via queues or semaphores.
- **Static allocation**: prefer statically allocated tasks, queues, and buffers to avoid fragmentation and non-deterministic allocation time.
- **Stack sizing**: each task needs its own stack; overflow is a leading cause of embedded failures. Use stack watermark APIs and MPU protection where available.

#### FreeRTOS Example: Periodic Control Task

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"

#define CONTROL_PERIOD_MS 1
#define CONTROL_TASK_PRIORITY (configMAX_PRIORITIES - 2)

static StaticTask_t control_tcb;
static StackType_t  control_stack[512];
static QueueHandle_t setpoint_queue;

static void ControlTask(void *arg) {
  TickType_t last_wake = xTaskGetTickCount();
  float setpoint = 0.0f;

  for (;;) {
    /* Non-blocking read of the newest setpoint */
    (void)xQueueReceive(setpoint_queue, &setpoint, 0);

    float measurement = read_encoder();               /* bounded-time call */
    float command = pid_step(setpoint, measurement);  /* no heap, no blocking */
    write_pwm(command);

    vTaskDelayUntil(&last_wake, pdMS_TO_TICKS(CONTROL_PERIOD_MS));  /* fixed period */
  }
}

void StartControl(void) {
  setpoint_queue = xQueueCreate(4, sizeof(float));
  xTaskCreateStatic(ControlTask, "control", 512, NULL,
                    CONTROL_TASK_PRIORITY, control_stack, &control_tcb);
}
```

`vTaskDelayUntil` keeps a fixed period independent of execution time; `vTaskDelay` would accumulate drift. A 1 ms tick requires an appropriate `configTICK_RATE_HZ` for your port.

#### Zephyr Example: Devicetree and Kconfig

```dts
/* boards/mycompany_robot.overlay */
/ {
    aliases {
        motor-pwm = &pwm0;
    };
};

&pwm0 {
    status = "okay";
};
```

```ini
# prj.conf
CONFIG_GPIO=y
CONFIG_PWM=y
CONFIG_SERIAL=y
CONFIG_THREAD_STACK_INFO=y
CONFIG_STACK_SENTINEL=y
CONFIG_ASSERT=y
```

```bash
west init -m https://github.com/zephyrproject-rtos/zephyr zephyrproject
cd zephyrproject && west update
west build -b <board> path/to/app
west flash
```

Board names, Kconfig symbols, and SDK setup differ between Zephyr releases; verify against the documentation for your version.

#### micro-ROS: Bridging RTOS and ROS 2

**micro-ROS** brings ROS 2 concepts (nodes, publishers, subscribers, services, parameters) to microcontrollers using a lightweight DDS implementation (Micro XRCE-DDS) with a client on the MCU and an agent on the host.

```mermaid
flowchart LR
    subgraph MCU[Microcontroller: RTOS]
        C[micro-ROS client<br/>rclc + Micro XRCE-DDS client]
        T[Control tasks]
        C <--> T
    end
    subgraph Host[Linux or Windows host]
        AG[micro-ROS agent]
        RN[ROS 2 graph<br/>DDS nodes and topics]
        AG <--> RN
    end
    C <-->|serial, UDP, or CAN transport| AG
```

Supported RTOS and board combinations vary by micro-ROS release; verify against the current micro-ROS documentation. Keep hard real-time loops independent of the micro-ROS communication task so that a network stall cannot delay control.

### Real-Time Linux as an Alternative to a Separate RTOS

For application processors that also run perception and planning, **PREEMPT_RT** (integrated into the mainline kernel in recent versions, verify by kernel release) can meet tight but not absolute latency bounds with proper configuration:

- Use `SCHED_FIFO` or `SCHED_DEADLINE` for control threads.
- Lock memory with `mlockall(MCL_CURRENT | MCL_FUTURE)` and pre-fault stacks and heaps.
- Isolate CPUs (`isolcpus`, `nohz_full`, `rcu_nocbs`) and pin threads with affinity.
- Disable frequency scaling and deep C-states for critical cores.
- Avoid page faults, dynamic allocation, and blocking I/O in the loop.
- Measure with `cyclictest` and long-duration stress tests.

```c
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

int ConfigureRealtime(int priority) {
  struct sched_param sp = { .sched_priority = priority };
  if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) return -1;
  if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) return -2;
  return 0;
}

void RunLoop(long period_ns) {
  struct timespec next;
  clock_gettime(CLOCK_MONOTONIC, &next);
  for (;;) {
    ControlStep();
    next.tv_nsec += period_ns;
    while (next.tv_nsec >= 1000000000L) { next.tv_nsec -= 1000000000L; next.tv_sec++; }
    clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
  }
}
```

Using `TIMER_ABSTIME` with a monotonic clock avoids cumulative drift and immunity to wall-clock adjustments. This POSIX approach works on Linux and on POSIX RTOSs such as QNX, but not on Windows or on macOS with the same semantics.

### Portability Strategy

#### Platform Abstraction Layer

Isolate every operating-system dependency behind an interface the rest of the code depends on.

```mermaid
flowchart TD
    A[Application and algorithms<br/>portable C++/Python] --> B[Platform Abstraction Layer<br/>interfaces only]
    B --> C1[Linux/POSIX backend]
    B --> C2[Windows backend]
    B --> C3[macOS backend]
    B --> C4[RTOS backend<br/>FreeRTOS / Zephyr]
    B --> C5[Simulation backend<br/>fake clock, fake I/O]
```

```cpp
// pal/clock.hpp -- interface
class Clock {
 public:
  virtual ~Clock() = default;
  virtual std::chrono::nanoseconds Now() const = 0;
  virtual void SleepUntil(std::chrono::nanoseconds t) = 0;
};

// pal/serial_port.hpp -- interface
class SerialPort {
 public:
  virtual ~SerialPort() = default;
  virtual bool Open(const std::string& device, int baud) = 0;
  virtual std::size_t Read(std::uint8_t* buf, std::size_t max, std::chrono::milliseconds timeout) = 0;
  virtual std::size_t Write(const std::uint8_t* buf, std::size_t len) = 0;
  virtual void Close() = 0;
};
```

Pure-virtual interfaces have dispatch overhead, so in real-time paths prefer compile-time selection (templates, policy classes, or per-platform source files selected by the build system) to avoid virtual calls and heap allocation.

**Key Points**

- A **simulation or fake backend** for the PAL enables deterministic unit testing on any development machine, including hardware-free CI.
- Keep the portable core free of `#ifdef _WIN32` scattered through logic; confine conditionals to the PAL.
- Prefer the C++ standard library (`<chrono>`, `<thread>`, `<filesystem>`, `<atomic>`) and vetted libraries (Boost.Asio, `libuv`, `asio`) over raw OS calls where the abstraction cost is acceptable.
- On RTOS targets, the standard library may be restricted (no exceptions, no RTTI, limited heap, `newlib` or `picolibc`); use `-fno-exceptions -fno-rtti` and check which C++ features are supported.

#### Language-Level Portability Traps

| Trap | Effect | Mitigation |
| --- | --- | --- |
| Endianness | Binary protocols misparsed between little-endian hosts and big-endian MCUs | Serialize explicitly (`htonl`, protobuf, CDR, or manual byte packing) |
| `long` width | 32-bit on Windows (LLP64), 64-bit on Linux/macOS (LP64) | Use `<cstdint>` fixed-width types |
| `wchar_t` size | 16-bit on Windows, 32-bit elsewhere | Use UTF-8 `char` strings, convert at the OS boundary |
| Struct padding and alignment | Differing layouts break memory-mapped protocols | Use explicit packing with static asserts and serialization, not raw struct casts |
| Floating-point behavior | Different FPUs, no FPU on some MCUs, denormal handling, fused multiply-add differences | Fixed-point or software float awareness; tolerance-based tests |
| `char` signedness | Signed on x86, unsigned on many ARM ABIs | Use explicit `signed char` or `unsigned char` or `std::uint8_t` |
| Path handling | Separators, drive letters, case sensitivity | `std::filesystem::path`, never concatenate with hard-coded `/` or `\` |
| Line endings and BOMs | Script and text parsing failures | `.gitattributes` with `* text=auto eol=lf` for scripts |
| Time sources | Wall clock jumps versus monotonic | Use monotonic clocks for intervals |
| Process spawning | `fork` unavailable on Windows | Use a portable process library or `posix_spawn`/`CreateProcess` in the PAL |
| Signals | POSIX signals do not map to Windows | Use graceful-shutdown abstractions (`SIGINT` handler plus Windows console control handler) |
| Dynamic library lookup | `LD_LIBRARY_PATH`, `PATH`, `DYLD_*` | Use RPATH/`@rpath`, explicit install layout |

```cpp
// Portable fixed-layout parsing (no struct cast)
static inline std::uint32_t ReadU32LE(const std::uint8_t* p) {
  return  static_cast<std::uint32_t>(p[0])
| (static_cast<std::uint32_t>(p[1]) << 8)
| (static_cast<std::uint32_t>(p[2]) << 16)
| (static_cast<std::uint32_t>(p[3]) << 24);
}
```

#### Python Portability

- Use `pathlib`, `subprocess` without `shell=True`, and `os.name`/`sys.platform` checks only inside adapter modules.
- Native wheels are platform-specific; confirm that all dependencies publish wheels for Windows, macOS (arm64 and x86_64), and Linux (`manylinux`, `aarch64`).
- `multiprocessing` defaults differ (`spawn` on Windows and recent macOS, `fork` on Linux in many versions); write code that works under `spawn` by guarding entry points with `if __name__ == "__main__":`.
- Serial access: `pyserial` abstracts the port naming differences (`COM3`, `/dev/ttyUSB0`, `/dev/cu.usbserial-*`).

### Build System and Toolchain Strategy

#### CMake with Presets and Toolchain Files

```json
{
  "version": 6,
  "configurePresets": [
    { "name": "linux-release",   "generator": "Ninja",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "Release" } },
    { "name": "windows-msvc",    "generator": "Visual Studio 17 2022",
      "architecture": "x64" },
    { "name": "macos-universal", "generator": "Ninja",
      "cacheVariables": {
        "CMAKE_OSX_ARCHITECTURES": "arm64;x86_64",
        "CMAKE_OSX_DEPLOYMENT_TARGET": "12.0" } }
  ]
}
```

```cmake
# toolchain-cortex-m4.cmake -- bare-metal / RTOS cross toolchain
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER   arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
set(CPU_FLAGS "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
set(CMAKE_C_FLAGS_INIT   "${CPU_FLAGS} -ffunction-sections -fdata-sections")
set(CMAKE_CXX_FLAGS_INIT "${CPU_FLAGS} -fno-exceptions -fno-rtti -ffunction-sections -fdata-sections")
set(CMAKE_EXE_LINKER_FLAGS_INIT "-Wl,--gc-sections --specs=nano.specs")
```

```bash
cmake --preset linux-release
cmake --build --preset linux-release
cmake -S . -B build-mcu -DCMAKE_TOOLCHAIN_FILE=toolchain-cortex-m4.cmake
```

Preset schema versions require a sufficiently recent CMake; check `cmake --version`.

#### Dependency Management

- **Conan** and **vcpkg** provide per-platform binary packages and manifest-based reproducibility.
- **ROS 2** uses `rosdep` keys mapped per operating system; keys that resolve on Ubuntu may lack mappings on Windows or macOS.
- **Zephyr** uses `west` manifests, and **PlatformIO** or vendor IDEs pin toolchains for MCU targets.
- Pin toolchain and dependency versions (lock files, manifests) so that a Windows developer and a Linux CI runner build the same graph.

### Hardware Interfaces Across Platforms

| Interface | Linux | Windows | macOS | RTOS / MCU |
| --- | --- | --- | --- | --- |
| **Serial/UART** | `/dev/ttyUSB*`, `/dev/ttyACM*`, termios, udev rules | `COMn`, Win32 comm API | `/dev/cu.*`, termios | UART peripheral driver, DMA |
| **USB** | libusb, kernel drivers, udev | WinUSB, libusb with driver installation | IOKit, libusb | USB device/host stack |
| **CAN** | SocketCAN | Vendor APIs (PCAN, Vector, Kvaser drivers) | Vendor APIs, limited support | Native CAN peripheral, CAN FD |
| **EtherCAT** | IgH master, SOEM; real-time kernel advisable | SOEM with vendor NIC drivers, or commercial masters | Limited | Typically runs as a slave device |
| **GPIO/I2C/SPI** | `/dev` character devices, `libgpiod` | Via USB bridges or vendor APIs | Via USB bridges | Native peripherals |
| **Cameras** | V4L2 | Media Foundation, DirectShow | AVFoundation | Camera interface (DCMI) or external module |
| **Networking / DDS** | Multicast generally available | Firewall rules and multicast interface selection | Local network permission | lwIP or vendor stack, often unicast |

**Key Points**

- Device naming is unstable across reboots and machines. Use stable identifiers (udev symlinks by serial number on Linux, device instance IDs on Windows) and make port names configurable, never hard-coded.
- Permission models differ: Linux group membership (`dialout`, `plugdev`) or udev rules, Windows driver installation with administrator rights, macOS privacy prompts and entitlements for sandboxed apps.
- Vendor SDKs are frequently available only for a subset of platforms; isolate them behind the PAL and provide a stub for unsupported platforms so builds do not fail.

### Networking and Middleware

- **DDS discovery** relies on UDP multicast by default. On Windows, firewall profiles and multiple network adapters (Wi-Fi, VPN, virtual switches) can misroute discovery; on macOS, Local Network permission can block it; on WSL 2, NAT can hide peers. Use explicit discovery servers or unicast peer lists where multicast is unreliable.
- **QoS mismatches** (reliability, durability) between nodes on different platforms produce silently unmatched endpoints; log and verify QoS compatibility.
- **Time synchronization**: use NTP, chrony, PTP (IEEE 1588), or a dedicated time source. Clock offsets between an RTOS controller and a host break timestamp-based sensor fusion; explicitly timestamp at acquisition and record the clock domain.
- **Serialization compatibility**: fixed schemas (protobuf, CDR, FlatBuffers) protect against ABI and endianness differences between hosts and MCUs.

```bash
# Discovery workaround example (ROS 2, verify variable names for your distribution)
export ROS_DOMAIN_ID=42
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
export ROS_STATIC_PEERS="192.168.1.20;192.168.1.21"
```

### Deployment and Packaging per Platform

| Platform | Common packaging | Notes |
| --- | --- | --- |
| Linux | `.deb`, `.rpm`, Snap, Flatpak, containers, Yocto/Buildroot images | Best-supported path for robots |
| Windows | MSI, MSIX, NSIS/Inno Setup installers, `winget`, ZIP with VC++ redistributable | Code signing recommended to avoid SmartScreen warnings; services registered via SCM |
| macOS | `.pkg`, DMG/app bundle, Homebrew formula | Requires code signing and notarization for distribution outside development machines |
| RTOS/MCU | Firmware images (`.bin`, `.hex`, `.elf`, signed bundles), MCUboot | Secure bootloader with signed, versioned images and rollback |
| Containers | OCI images (Linux) | Windows containers exist but with different constraints; Docker Desktop on macOS and Windows runs a Linux VM, so device passthrough and real-time behavior differ from native Linux |

Firmware updates on RTOS devices should use a bootloader that verifies signatures and supports A/B slots or rollback (for example MCUboot with Zephyr); interrupted updates must never brick the controller.

### Testing Across Platforms

```mermaid
flowchart LR
    A[Commit] --> B[Matrix build<br/>Linux, Windows, macOS]
    B --> C[Portable unit tests<br/>fake clock, fake I/O]
    C --> D[Static analysis and sanitizers<br/>per platform]
    D --> E[Cross-compile RTOS targets]
    E --> F[Emulator tests<br/>QEMU, Renode, native_sim]
    F --> G[Hardware-in-the-loop<br/>real boards, timing tests]
    G --> H[Release artifacts<br/>signed per platform]
```

- **Matrix CI**: build and unit-test on Linux, Windows, and macOS runners to catch portability defects early.
- **Sanitizers**: AddressSanitizer and UndefinedBehaviorSanitizer work on Linux and macOS with Clang/GCC; MSVC offers AddressSanitizer in recent versions, with limitations.
- **Emulation**: QEMU and Renode emulate microcontroller boards; Zephyr's `native_sim` runs an RTOS application as a host process for logic testing. Emulators do not reproduce real interrupt timing or peripheral quirks.
- **Timing tests**: measure latency and jitter on real target hardware under load. Record maximum, not just mean, latency. Desktop timing results do not transfer to the target.
- **Deterministic simulation**: inject a fake clock into the PAL so time-dependent logic (timeouts, watchdogs, filters) can be tested without sleeping.
- **Golden data tests**: replay recorded sensor data through the portable core on every platform and compare with tolerance, accounting for floating-point differences.

```yaml
# GitHub Actions matrix (illustrative)
jobs:
  build:
    strategy:
      matrix:
        os: [ubuntu-22.04, windows-2022, macos-14]
    runs-on: ${{ matrix.os }}
    steps:
      - uses: actions/checkout@v4
      - run: cmake --preset ci
      - run: cmake --build --preset ci
      - run: ctest --preset ci --output-on-failure
```

Runner labels, image versions, and hosted-runner architectures (for example Apple silicon runners) change over time; verify against current CI documentation.

### Safety, Security, and Certification Considerations

- **Safety functions belong on platforms with appropriate assurance**: safety-rated controllers, certified RTOS variants, or dedicated safety PLCs, not on general-purpose Windows or macOS processes. Standards such as IEC 61508, ISO 13849, and ISO 26262 define integrity requirements; which apply depends on the product and jurisdiction.
- **Do not assume portability of safety evidence**: a qualification of a toolchain, RTOS, or library on one platform and configuration does not transfer to another.
- **Attack surface differs**: Windows and desktop Linux expose more services and larger patch surfaces than a minimal RTOS image. Harden each platform, minimize services, and apply IEC 62443-oriented practices where relevant.
- **Update policy**: Windows and macOS receive frequent, sometimes forced, OS updates that can break drivers or timing behavior; industrial deployments usually control update windows and validate updates before rollout.
- **Secure boot and code signing**: use platform-native mechanisms (UEFI Secure Boot, Windows code signing, macOS notarization, MCU secure boot with signed images).

### Decision Guide

| Requirement | Suggested platform choice |
| --- | --- |
| Sub-millisecond hard deadlines, motor commutation, safety stop | RTOS on an MCU, FPGA, or dedicated drive electronics |
| Millisecond-scale control with rich software stack | Linux with PREEMPT_RT on an application processor |
| Operator HMI, engineering tools, vendor configuration software | Windows (or cross-platform GUI toolkit such as Qt) |
| Developer laptops and lightweight simulation front ends | macOS, Windows, or Linux with CI on Linux |
| Perception and planning with GPU acceleration | Linux (best driver and framework support) |
| Long-life, locked-down appliance with OTA updates | Yocto/Buildroot Linux image or RTOS with secure bootloader |
| Mixed fleet with heterogeneous hosts | PAL with Linux as reference and portability CI for others |

### Common Pitfalls

- **Assuming Linux behavior everywhere**: `epoll`, `/proc`, `SCHED_FIFO`, signals, `fork`, and case-sensitive paths do not exist or differ elsewhere.
- **Relying on desktop timing for control**: timing measured on a laptop says little about latency on the target; always test on target hardware.
- **Mixing ABIs and CRT versions on Windows**: leads to crashes at library boundaries.
- **Forgetting architecture differences on macOS**: arm64 versus x86_64 dependency mismatches.
- **Hard-coded device paths and ports**: break when devices re-enumerate or on another operating system.
- **Multicast-dependent discovery** without a fallback: works in the lab, fails on corporate networks, VPNs, WSL, or firewalled hosts.
- **Endianness and struct-layout assumptions** in binary protocols shared between host and MCU.
- **Dynamic allocation, blocking calls, or logging inside RTOS control loops**: causes unbounded latency.
- **Unbounded priority inversion**: shared mutexes without priority inheritance.
- **Line-ending and encoding drift**: CRLF in shell scripts and configuration files copied from Windows.
- **Testing only on the developer's platform**: defects surface in the field, on the platform nobody tried.
- **Ignoring toolchain drift**: different compiler versions across developers produce different warnings, ABI, and floating-point results; pin them.
- **Treating emulation as proof of timing correctness**: emulators validate logic, not real-time behavior.
- **Unsigned or unnotarized binaries** blocked by Windows SmartScreen or macOS Gatekeeper at customer sites.

### Conclusion

Cross-platform robotics engineering is less about making one binary run everywhere and more about matching each responsibility to the platform that can guarantee it. Linux typically hosts the reference software stack; Windows and macOS serve development, tooling, and operator-facing roles; RTOS and real-time-configured Linux targets carry timing-critical control and safety functions. A platform abstraction layer, portable build configuration, pinned toolchains, explicit serialization, and a CI matrix that includes emulation and hardware-in-the-loop testing keep the system consistent across these environments, while measured latency, hardened deployment, and honest safety scoping keep it dependable.

**Next Steps**

- Define a PAL for clock, serial, and file access in a small C++ library, implement POSIX, Windows, and fake backends, and run its unit tests in a three-OS CI matrix.
- Write a periodic control task on Linux with `SCHED_FIFO`, `mlockall`, and `clock_nanosleep`, then measure jitter with `cyclictest` under load.
- Port the same control logic to a FreeRTOS or Zephyr target using a CMake toolchain file, and compare worst-case latency on hardware.
- Connect the MCU to a ROS 2 graph via micro-ROS over serial and verify behavior when the agent disconnects.
- Configure DDS discovery over a VPN or WSL 2 network using unicast peers and document the working settings.
- Add signed firmware update support (for example MCUboot) and test interrupted-update recovery.

**Related Topics**

- Real-time Linux tuning, PREEMPT_RT, and latency measurement
- Rate-monotonic and deadline scheduling analysis
- micro-ROS and embedded ROS 2 integration
- Zephyr and FreeRTOS application development
- Hardware abstraction layers and driver architecture
- Devicetree and Kconfig for embedded targets
- DDS discovery, QoS, and network configuration
- Cross-compilation toolchains and sysroots
- Secure boot, firmware signing, and OTA update design
- Functional safety and certified RTOS selection
- Windows real-time extensions and industrial PC platforms
- Containers, virtualization, and device passthrough for robotics
- Hardware-in-the-loop and emulator-based testing