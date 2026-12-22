## Device Files, udev, and Peripheral Access


### Overview

In Linux, hardware is exposed to user space largely through **device files**: special entries (usually under `/dev`) that let programs use ordinary system calls (`open`, `read`, `write`, `ioctl`, `mmap`, `poll`, `close`) to talk to drivers. The **device model** in the kernel represents buses, devices, and drivers as objects, publishes them through **sysfs** (`/sys`), and emits **uevents** when hardware appears, changes, or disappears. **udev** (`systemd-udevd`) listens to those uevents and creates device nodes, sets permissions, creates stable symlinks, loads modules, and triggers actions.

For robotics and automation, peripherals include serial motor drivers, USB cameras, LiDAR units, IMUs, CAN adapters, GPIO lines, I2C/SPI sensors, EtherCAT NICs, joysticks, and GPUs. Unreliable device naming (for example `/dev/ttyUSB0` swapping with `/dev/ttyUSB1` after a reboot), wrong permissions, and hotplug races are common causes of field failures. Understanding device files and udev rules is the basis for deterministic, secure peripheral access.

**Key Points**

- Device nodes are identified by type (character or block) and a **major:minor** number pair; the kernel maps them to a driver and instance.
- `/dev` is normally a `devtmpfs` filesystem populated by the kernel and managed by udev.
- Kernel-assigned names (`ttyUSB0`, `video0`) are not stable; use udev rules to create stable symlinks based on vendor/product IDs, serial numbers, or physical port paths.
- Access control is enforced through file ownership, mode bits, ACLs, and groups. Prefer group-based access (`dialout`, `video`, `plugdev`, custom groups) or udev `TAG+="uaccess"` over `chmod 777`.
- Userspace peripheral frameworks (libgpiod, i2c-dev, spidev, SocketCAN, V4L2, hidraw, libusb) provide access without writing a kernel driver.
- Behavior varies by kernel version, distribution, and udev/systemd version; validate on the target platform.

---

### The Linux Device Model

```mermaid
flowchart TB
    HW["Hardware event: device plugged in / probed"] --> DRV["Kernel driver binds to device"]
    DRV --> KOBJ["kobject registered in sysfs (/sys)"]
    KOBJ --> UEV["Kernel emits uevent (netlink)"]
    UEV --> UDEVD["systemd-udevd processes rules"]
    UDEVD --> NODE["Creates/permissions node in /dev, symlinks, runs RUN programs"]
    NODE --> APP["Application opens /dev/... node"]
    APP --> SYS["System calls: read, write, ioctl, mmap"]
    SYS --> DRV
```

| Concept | Description |
| --- | --- |
| **Bus** | Communication channel type (usb, pci, i2c, spi, platform, serial) |
| **Device** | An instance on a bus (a specific USB camera) |
| **Driver** | Kernel code that binds to matching devices |
| **Class** | Functional grouping regardless of bus (`tty`, `input`, `video4linux`, `net`, `block`) |
| **kobject / sysfs** | Kernel object hierarchy exported as directories and attribute files in `/sys` |
| **uevent** | Notification (`add`, `remove`, `change`, `bind`, `unbind`) sent to user space |
| **udev** | Daemon that reacts to uevents and manages `/dev` |

#### sysfs Layout

| Path | Contents |
| --- | --- |
| `/sys/bus/<bus>/devices/` | Devices on each bus (symlinks) |
| `/sys/bus/<bus>/drivers/` | Drivers registered for each bus |
| `/sys/class/<class>/` | Devices grouped by class (`tty`, `video4linux`, `gpio`, `net`) |
| `/sys/devices/` | The canonical device tree |
| `/sys/block/` | Block devices |
| `/sys/module/` | Loaded kernel modules and their parameters |

```bash
# Explore sysfs for a serial adapter
ls /sys/class/tty/ttyUSB0/
readlink -f /sys/class/tty/ttyUSB0/device

# Show driver bound to a USB interface
ls -l /sys/bus/usb/drivers/
cat /sys/class/tty/ttyUSB0/device/../idVendor
```

---

### Device Files

#### Types

| Type | `ls -l` prefix | Access Pattern | Examples |
| --- | --- | --- | --- |
| **Character device** | `c` | Byte stream or arbitrary control (no block buffering by the kernel) | `/dev/ttyUSB0`, `/dev/video0`, `/dev/input/event3`, `/dev/i2c-1`, `/dev/spidev0.0`, `/dev/gpiochip0`, `/dev/hidraw0` |
| **Block device** | `b` | Random access in fixed-size blocks, goes through the block layer | `/dev/nvme0n1`, `/dev/mmcblk0`, `/dev/sda1` |
| **Pseudo devices** | `c` | Kernel-provided virtual devices | `/dev/null`, `/dev/zero`, `/dev/urandom`, `/dev/full` |
| **Named pipes / sockets** | `p` / `s` | IPC endpoints, not hardware | `/dev/log`, `/run/systemd/...` |

Network interfaces (`eth0`, `wlan0`, `can0`) are the notable exception: they do not have device nodes and are accessed through sockets and netlink.

```bash
ls -l /dev/ttyUSB0 /dev/video0 /dev/nvme0n1
# crw-rw---- 1 root dialout 188, 0 Jan  1 12:00 /dev/ttyUSB0
# crw-rw----+ 1 root video   81, 0 Jan  1 12:00 /dev/video0
# brw-rw---- 1 root disk    259, 0 Jan  1 12:00 /dev/nvme0n1
```

In the output, `188, 0` is the **major, minor** pair: the major number selects the driver, and the minor number selects the instance managed by that driver. Modern kernels allocate many majors dynamically, so do not hardcode them.

#### Creating Nodes Manually

Manual creation is rarely needed because devtmpfs and udev create nodes automatically, but the mechanism is instructive:

```bash
# mknod <name> <type: c|b|p> <major> <minor>
sudo mknod /dev/mydev c 240 0
sudo chmod 660 /dev/mydev
sudo chgrp robotics /dev/mydev
```

#### System Call Interface

| Call | Purpose |
| --- | --- |
| `open` / `close` | Acquire and release a handle to the device |
| `read` / `write` | Data transfer |
| `ioctl` | Device-specific control operations (baud rates, camera controls, GPIO line config) |
| `mmap` | Map device or buffer memory into user space (video buffers, framebuffers) |
| `poll` / `select` / `epoll` | Wait for readiness (input events, serial data) |
| `fcntl` | Flags such as `O_NONBLOCK`, file locks |

**Example**: Minimal character-device access loop with `epoll`

```c
#include <fcntl.h>
#include <stdio.h>
#include <sys/epoll.h>
#include <unistd.h>

int main(void) {
    int fd = open("/dev/input/event3", O_RDONLY | O_NONBLOCK | O_CLOEXEC);
    if (fd < 0) { perror("open"); return 1; }

    int ep = epoll_create1(EPOLL_CLOEXEC);
    struct epoll_event ev = { .events = EPOLLIN, .data.fd = fd };
    epoll_ctl(ep, EPOLL_CTL_ADD, fd, &ev);

    struct epoll_event out;
    while (epoll_wait(ep, &out, 1, 1000) >= 0) {
        char buf[256];
        ssize_t n = read(fd, buf, sizeof buf);
        if (n > 0) printf("read %zd bytes\n", n);
    }
    close(fd);
    return 0;
}
```

---

### devtmpfs, udev, and the /dev Lifecycle

1. The kernel mounts **devtmpfs** at `/dev` early, creating basic nodes as drivers register devices.
2. `systemd-udevd` starts, receives uevents, and applies **rules** to adjust ownership, permissions, create symlinks, and run helpers.
3. Coldplug at boot is performed by replaying events for existing devices (`udevadm trigger`).
4. Hotplug events are handled as they arrive.

```bash
# Service status
systemctl status systemd-udevd

# Live event monitor (kernel uevents and udev-processed events)
udevadm monitor --kernel --udev --property

# Query information about a device node
udevadm info /dev/ttyUSB0
udevadm info -a -n /dev/ttyUSB0      # attribute walk up the parent chain

# Simulate rule processing without plugging hardware
udevadm test /sys/class/tty/ttyUSB0
```

---

### Writing udev Rules

#### Rule Locations and Ordering

| Directory | Purpose |
| --- | --- |
| `/usr/lib/udev/rules.d/` | Packaged (vendor) rules; do not edit |
| `/run/udev/rules.d/` | Runtime-generated rules |
| `/etc/udev/rules.d/` | Administrator rules; override same-named files above |

Files are processed in **lexical order** by filename, so numeric prefixes control ordering (for example `50-`, `60-`, `99-`). Custom robot rules commonly use `99-` names, but rules that must run before vendor rules (such as `uaccess` handling at `70-uaccess.rules`) require a lower number. Files must end in `.rules`.

#### Syntax

Each rule is a comma-separated list of **match keys** (using `==` or `!=`) and **assignment keys** (using `=`, `+=`, `-=`, `:=`).

| Match Key | Meaning |
| --- | --- |
| `ACTION` | `add`, `remove`, `change`, `bind`, `unbind` |
| `SUBSYSTEM` | Kernel subsystem (`tty`, `usb`, `video4linux`, `input`, `block`, `net`, `gpio`) |
| `KERNEL` | Kernel device name (glob patterns allowed: `ttyUSB*`) |
| `DRIVER` | Bound driver name |
| `ATTR{name}` | Attribute of the matching device itself |
| `ATTRS{name}` | Attribute of the device **or any parent** in the chain |
| `ENV{key}` | Device property (for example `ID_VENDOR_ID`, `ID_SERIAL_SHORT`) |
| `TAG` | Tag assigned to the device |
| `KERNELS` / `SUBSYSTEMS` | Match names or subsystems of parent devices |
| `PROGRAM` / `RESULT` | Run a program and match its output |

| Assignment Key | Meaning |
| --- | --- |
| `NAME` | Network interface rename only (device node names are kernel-assigned) |
| `SYMLINK+=` | Create additional symlinks under `/dev` |
| `OWNER`, `GROUP`, `MODE` | Ownership and permissions of the node |
| `TAG+=` | Add a tag (`uaccess`, `systemd`) |
| `ENV{key}=` | Set a property |
| `RUN+=` | Program to run after processing (must be short-lived) |
| `OPTIONS+=` | Rule options such as `link_priority=`, `static_node=` |
| `GOTO` / `LABEL` | Flow control within a file |

**Example**: Stable name for a serial motor controller by vendor and product ID

```plaintext
# /etc/udev/rules.d/99-robot-motor.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", \
    SYMLINK+="ttyMOTOR", GROUP="dialout", MODE="0660"
```

**Example**: Distinguish two identical adapters by USB serial number

```plaintext
# /etc/udev/rules.d/99-robot-serial.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", \
    ATTRS{serial}=="A50285BI", SYMLINK+="ttyLEFT_WHEEL",  GROUP="dialout", MODE="0660"
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", \
    ATTRS{serial}=="A50285BJ", SYMLINK+="ttyRIGHT_WHEEL", GROUP="dialout", MODE="0660"
```

**Example**: Identical adapters without unique serial numbers: match by physical USB port path

```plaintext
# /etc/udev/rules.d/99-robot-lidar-port.rules
SUBSYSTEM=="tty", KERNELS=="1-1.3:1.0", SYMLINK+="ttyLIDAR", GROUP="dialout", MODE="0660"
```

The `KERNELS` value is the sysfs path component (bus-port chain) discovered with `udevadm info -a`. It is stable only while the device stays in the same physical port and the hub topology is unchanged.

**Example**: Camera symlink, restricting to the capture node (UVC cameras expose metadata nodes too)

```plaintext
# /etc/udev/rules.d/99-robot-camera.rules
SUBSYSTEM=="video4linux", ATTRS{idVendor}=="046d", ATTRS{idProduct}=="0825", \
    ATTR{index}=="0", SYMLINK+="cam_front", GROUP="video", MODE="0660"
```

**Example**: Grant access to the logged-in seat user (workstation or teleoperation console)

```plaintext
# /etc/udev/rules.d/70-joystick.rules
SUBSYSTEM=="input", ATTRS{idVendor}=="054c", ENV{ID_INPUT_JOYSTICK}=="1", TAG+="uaccess"
```

**Example**: Group access for GPIO, I2C, and SPI character devices

```plaintext
# /etc/udev/rules.d/60-robot-buses.rules
SUBSYSTEM=="gpio",   KERNEL=="gpiochip*", GROUP="gpio", MODE="0660"
SUBSYSTEM=="i2c-dev", GROUP="i2c",  MODE="0660"
SUBSYSTEM=="spidev",  GROUP="spi",  MODE="0660"
```

**Example**: Run a helper when a device is added (delegate long work to systemd)

```plaintext
# /etc/udev/rules.d/99-robot-imu.rules
ACTION=="add", SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", \
    TAG+="systemd", ENV{SYSTEMD_WANTS}="imu-driver@%k.service"
```

udev kills long-running `RUN` programs after a timeout and expects them not to daemonize. Starting a systemd unit through `SYSTEMD_WANTS` is the recommended pattern for launching drivers.

**Example**: Companion systemd template unit

```ini
# /etc/systemd/system/imu-driver@.service
[Unit]
Description=IMU driver on %I
BindsTo=dev-%i.device
After=dev-%i.device

[Service]
User=robot
ExecStart=/opt/robot/bin/imu_node --port /dev/%I
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

#### Applying Rules

```bash
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=tty --action=add   # replay for a subsystem
# Or for a single device:
sudo udevadm trigger --name-match=/dev/ttyUSB0 --action=change

# Verify
ls -l /dev/ttyMOTOR
udevadm test $(udevadm info -q path -n /dev/ttyUSB0) 2>&1 | grep -E 'SYMLINK|GROUP|MODE|Reading rules'
```

Also validate syntax with `udevadm verify` on newer systemd versions [version-dependent].

#### Common Rule Mistakes

| Mistake | Effect |
| --- | --- |
| Using `=` instead of `==` in a match | Assigns instead of matches; rule misbehaves |
| Using `ATTR` where `ATTRS` (parent chain) is required | Rule never matches USB-level attributes |
| Matching `ATTRS{serial}` on multiple sibling nodes | Multiple devices (camera metadata, multiple interfaces) get the same symlink; use `ATTR{index}` or `ENV{ID_USB_INTERFACE_NUM}` |
| Editing files in `/usr/lib/udev/rules.d/` | Overwritten by package upgrades |
| Long-running `RUN+=` | Killed by timeout and blocks event processing |
| Reloading rules without triggering | Rules apply only to future events |
| Missing line continuation `\` | Rule is truncated |

---

### Discovering Device Attributes

```bash
# Enumerate USB devices
lsusb
lsusb -t
lsusb -v -d 0403:6001

# PCI devices
lspci -nnk

# Device properties as udev sees them
udevadm info --query=property --name=/dev/ttyUSB0
# Typical keys: ID_VENDOR_ID, ID_MODEL_ID, ID_SERIAL_SHORT, ID_PATH, ID_BUS, DEVLINKS

# Kernel messages when plugging a device
dmesg -w
journalctl -k -f

# Persistent symlinks udev already provides
ls -l /dev/serial/by-id /dev/serial/by-path
ls -l /dev/v4l/by-id /dev/v4l/by-path
ls -l /dev/input/by-id /dev/input/by-path
```

The built-in `by-id` symlinks derive from vendor, model, and serial values and are often sufficient without custom rules. `by-path` links reflect the physical topology.

| Identification Strategy | Stable Across Replug in Other Port | Stable Across Device Replacement | Requires Unique Serial |
| --- | --- | --- | --- |
| `by-id` / `ATTRS{serial}` | Yes | No (new unit has new serial) | Yes |
| `by-path` / `KERNELS` | No | Yes (same port) | No |
| Vendor:Product only | Yes | Yes | No (fails with duplicates) |

Choose based on whether the **unit** or the **slot** is the logical identity in the robot design.

---

### Permissions, Groups, and Security

#### Access Model

Device access is governed by standard file permissions plus optional ACLs and LSM policies (AppArmor, SELinux). Typical distribution groups:

| Group | Typical Devices |
| --- | --- |
| `dialout` | Serial ports (`/dev/ttyS*`, `/dev/ttyUSB*`, `/dev/ttyACM*`) |
| `video` | Cameras, DRM/framebuffer |
| `render` | GPU render nodes (`/dev/dri/renderD128`) |
| `input` | Input event devices |
| `plugdev` | Removable devices (distribution-dependent) |
| `gpio`, `i2c`, `spi` | Bus access (Raspberry Pi OS and others; may need to be created on other distributions) |
| `disk` | Raw block devices (powerful; avoid granting) |
| `audio` | Sound devices |

```bash
# Add the service account to required groups (re-login or restart service to apply)
sudo usermod -aG dialout,video,i2c,gpio robot

# Check effective access
id robot
sudo -u robot test -r /dev/ttyMOTOR && echo "read ok"
namei -l /dev/ttyMOTOR

# Use ACLs for a single extra user
sudo setfacl -m u:analyst:rw /dev/ttyMOTOR
getfacl /dev/ttyMOTOR
```

#### Guidelines

- Grant the minimum group necessary, and do not run perception or control nodes as root just to reach a device.
- Ownership set with `chmod` or `chown` on `/dev` entries is lost when the node is recreated; set permissions in udev rules instead.
- For systemd services, use `SupplementaryGroups=`, `DeviceAllow=`, and `PrivateDevices=` for sandboxing:

```ini
[Service]
User=robot
SupplementaryGroups=dialout video
DevicePolicy=closed
DeviceAllow=/dev/ttyMOTOR rw
DeviceAllow=char-video4linux rw
```

- Containers do not automatically see host devices; pass them explicitly:

```bash
docker run --device=/dev/ttyMOTOR:/dev/ttyMOTOR \
           --device=/dev/video0 \
           --group-add dialout \
           robot/control:latest

# Or, with a cgroup device allow rule for entire classes (less restrictive)
docker run --device-cgroup-rule='c 188:* rmw' -v /dev:/dev robot/control:latest
```

In containers, symlinks created by udev on the host may not exist unless the `/dev` tree is bind-mounted or the symlink is passed as a `--device` argument. Hotplugged devices require a rule or a bind-mounted `/dev`. Details vary by container runtime.

- Treat USB devices as potentially untrusted: **USBGuard** or `authorized` attributes in sysfs can restrict which devices are accepted.

```bash
# Deauthorize a USB device by bus path
echo 0 | sudo tee /sys/bus/usb/devices/1-1.3/authorized
```

---

### Serial Devices (UART, USB-Serial, RS-485)

Many actuators, motor drivers, GPS receivers, and legacy sensors use serial protocols through `/dev/ttyS*` (on-board UARTs), `/dev/ttyAMA*` or `/dev/ttyTHS*` (SoC-specific), `/dev/ttyUSB*` (USB-to-serial converters such as FTDI, CP210x, CH340), and `/dev/ttyACM*` (USB CDC-ACM devices).

```bash
# Inspect and configure line settings
stty -F /dev/ttyMOTOR -a
stty -F /dev/ttyMOTOR 115200 cs8 -parenb -cstopb raw -echo

# Terminal tools
picocom -b 115200 /dev/ttyMOTOR
screen /dev/ttyMOTOR 115200

# Low-latency mode for FTDI-based adapters (reduces USB latency timer, default 16 ms)
cat /sys/bus/usb-serial/devices/ttyUSB0/latency_timer
echo 1 | sudo tee /sys/bus/usb-serial/devices/ttyUSB0/latency_timer
sudo setserial /dev/ttyUSB0 low_latency
```

**Example**: Opening and configuring a serial port with `termios` in C

```c
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <termios.h>
#include <unistd.h>

int open_serial(const char *path, speed_t baud) {
    int fd = open(path, O_RDWR | O_NOCTTY | O_CLOEXEC);
    if (fd < 0) { perror("open"); return -1; }

    struct termios tio;
    if (tcgetattr(fd, &tio) != 0) { perror("tcgetattr"); close(fd); return -1; }

    cfmakeraw(&tio);
    cfsetispeed(&tio, baud);
    cfsetospeed(&tio, baud);
    tio.c_cflag |= (CLOCAL | CREAD);
    tio.c_cflag &= ~(PARENB | CSTOPB | CSIZE);
    tio.c_cflag |= CS8;
    tio.c_cc[VMIN]  = 0;      // non-blocking read with timeout
    tio.c_cc[VTIME] = 1;      // 100 ms timeout

    if (tcsetattr(fd, TCSANOW, &tio) != 0) { perror("tcsetattr"); close(fd); return -1; }
    tcflush(fd, TCIOFLUSH);
    return fd;
}
```

**Example**: Python with `pyserial` and exclusive access

```python
import serial

with serial.Serial("/dev/ttyMOTOR", baudrate=115200, timeout=0.1, exclusive=True) as port:
    port.write(b"\x01\x02\x03")
    reply = port.read(16)
    print(reply.hex())
```

**Considerations**

- **Modem manager interference**: On desktop distributions, `ModemManager` may probe new serial devices and disrupt them. Exclude robot devices with `ENV{ID_MM_DEVICE_IGNORE}="1"` in a udev rule, or disable the service on robot images.
- **`brltty`** on some distributions claims certain CP210x/CH340 adapters; remove it or mask conflicting rules if `ttyUSB` devices vanish immediately after plug-in.
- **Locking**: Use `flock`, `TIOCEXCL` (exclusive mode), or pyserial `exclusive=True` to prevent two processes from opening the same port.
- **RS-485**: Half-duplex direction control may be handled by hardware (auto-direction converters) or by the kernel via `TIOCSRS485` on supporting UART drivers.
- **Latency and jitter**: USB-serial adapters batch data in USB frames (1 ms full-speed frames); do not assume sub-millisecond determinism.

```plaintext
# /etc/udev/rules.d/98-robot-nomm.rules
ATTRS{idVendor}=="0403", ENV{ID_MM_DEVICE_IGNORE}="1"
```

---

### USB Devices and libusb

Some peripherals expose vendor-specific USB interfaces without a kernel class driver. User-space libraries (`libusb`, `pyusb`, `hidapi`) talk to them through `/dev/bus/usb/<bus>/<device>` nodes.

```plaintext
# /etc/udev/rules.d/99-robot-usb-raw.rules
SUBSYSTEM=="usb", ATTRS{idVendor}=="1234", ATTRS{idProduct}=="5678", MODE="0660", GROUP="plugdev"
# HID raw nodes
KERNEL=="hidraw*", ATTRS{idVendor}=="1234", MODE="0660", GROUP="plugdev"
```

```bash
# Enumerate and inspect
lsusb -t
usb-devices
sudo usbmon      # kernel USB packet capture (see also Wireshark with usbmon)
```

**Power management**: USB autosuspend may cause latency or dropouts on sensors. Disable per device or globally when needed:

```plaintext
ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="1234", ATTR{power/control}="on"
```

```bash
# Global kernel parameter (boot command line)
usbcore.autosuspend=-1
```

**Bandwidth**: Multiple cameras on one USB controller share the host's bandwidth. Inspect topology with `lsusb -t` and distribute high-bandwidth devices across separate root hubs or PCIe USB cards.

---

### Video Devices (V4L2)

Cameras appear as `/dev/videoN` (capture and output), with UVC devices often exposing extra nodes for metadata. Media controller devices (`/dev/media*`) and subdevices (`/dev/v4l-subdev*`) appear for complex embedded pipelines (MIPI CSI on Jetson, Raspberry Pi with libcamera, i.MX).

```bash
v4l2-ctl --list-devices
v4l2-ctl -d /dev/cam_front --list-formats-ext
v4l2-ctl -d /dev/cam_front --set-fmt-video=width=1280,height=720,pixelformat=MJPG
v4l2-ctl -d /dev/cam_front --list-ctrls
v4l2-ctl -d /dev/cam_front --set-ctrl=exposure_auto=1,exposure_absolute=100
v4l2-ctl -d /dev/cam_front --stream-mmap --stream-count=100 --stream-to=/dev/null
```

The V4L2 streaming model uses buffers negotiated by `ioctl` (`VIDIOC_REQBUFS`, `VIDIOC_QBUF`, `VIDIOC_DQBUF`) and memory-mapped or DMA-buf-shared memory to avoid copies.

**Example**: Reading device capabilities in C

```c
#include <fcntl.h>
#include <linux/videodev2.h>
#include <stdio.h>
#include <sys/ioctl.h>
#include <unistd.h>

int main(void) {
    int fd = open("/dev/video0", O_RDWR | O_CLOEXEC);
    if (fd < 0) { perror("open"); return 1; }

    struct v4l2_capability cap = {0};
    if (ioctl(fd, VIDIOC_QUERYCAP, &cap) == 0) {
        printf("driver=%s card=%s caps=0x%08x device_caps=0x%08x\n",
               cap.driver, cap.card, cap.capabilities, cap.device_caps);
        if (cap.device_caps & V4L2_CAP_VIDEO_CAPTURE)
            puts("supports video capture");
    }
    close(fd);
    return 0;
}
```

Always check `device_caps` to select the capture node rather than assuming `/dev/video0` is the image stream.

---

### GPIO, I2C, SPI, and PWM

#### GPIO: the Character Device Interface

The legacy sysfs GPIO interface (`/sys/class/gpio`) is deprecated in favor of the **GPIO character device** (`/dev/gpiochipN`) and the **libgpiod** library and tools.

```bash
gpiodetect
gpioinfo gpiochip0
gpioget gpiochip0 17
gpioset gpiochip0 27=1
gpiomon --num-events=5 --rising-edge gpiochip0 22
```

libgpiod tool syntax differs between v1.x and v2.x; consult `--help` for the installed version [version-dependent].

**Example**: Python with `gpiod` (v2 API) for an emergency-stop input

```python
import gpiod
from gpiod.line import Direction, Edge, Bias

with gpiod.request_lines(
    "/dev/gpiochip0",
    consumer="estop-monitor",
    config={22: gpiod.LineSettings(direction=Direction.INPUT,
                                   edge_detection=Edge.BOTH,
                                   bias=Bias.PULL_UP,
                                   debounce_period=__import__("datetime").timedelta(milliseconds=5))},
) as request:
    while True:
        if request.wait_edge_events(timeout=1.0):
            for event in request.read_edge_events():
                print(event.event_type, event.timestamp_ns)
```

GPIO lines requested by one process are exclusively owned. Software polling of GPIO from a non-real-time process should not be relied upon for safety functions; use hardware interlocks for emergency stops.

#### I2C

Enable `i2c-dev` (`modprobe i2c-dev`) to expose `/dev/i2c-N`.

```bash
i2cdetect -l              # list buses
i2cdetect -y 1            # scan bus 1
i2cget -y 1 0x68 0x75     # read register (WHO_AM_I on many IMUs)
i2cdump -y 1 0x68
```

```c
#include <fcntl.h>
#include <linux/i2c-dev.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/ioctl.h>
#include <unistd.h>

int main(void) {
    int fd = open("/dev/i2c-1", O_RDWR | O_CLOEXEC);
    if (fd < 0) { perror("open"); return 1; }
    if (ioctl(fd, I2C_SLAVE, 0x68) < 0) { perror("I2C_SLAVE"); return 1; }

    uint8_t reg = 0x75, val = 0;
    if (write(fd, &reg, 1) != 1 || read(fd, &val, 1) != 1) { perror("i2c xfer"); return 1; }
    printf("WHO_AM_I = 0x%02x\n", val);
    close(fd);
    return 0;
}
```

Scanning with `i2cdetect` can disturb some devices; do not scan buses with sensitive peripherals. If a kernel driver already owns an address, use `I2C_SLAVE_FORCE` cautiously or prefer the kernel driver's IIO/hwmon interface.

#### SPI

`/dev/spidevB.C` (bus B, chip select C) exposes raw SPI transfers via `ioctl(SPI_IOC_MESSAGE)`. It requires a device tree node with `compatible = "spidev"` variants or an equivalent overlay [platform and kernel-version dependent, since newer kernels restrict generic `spidev` bindings].

```c
#include <fcntl.h>
#include <linux/spi/spidev.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

int main(void) {
    int fd = open("/dev/spidev0.0", O_RDWR | O_CLOEXEC);
    if (fd < 0) { perror("open"); return 1; }

    uint8_t mode = SPI_MODE_0, bits = 8;
    uint32_t speed = 4000000;
    ioctl(fd, SPI_IOC_WR_MODE, &mode);
    ioctl(fd, SPI_IOC_WR_BITS_PER_WORD, &bits);
    ioctl(fd, SPI_IOC_WR_MAX_SPEED_HZ, &speed);

    uint8_t tx[4] = {0x80, 0, 0, 0}, rx[4] = {0};
    struct spi_ioc_transfer tr = {
        .tx_buf = (unsigned long)tx,
        .rx_buf = (unsigned long)rx,
        .len = sizeof tx,
        .speed_hz = speed,
        .bits_per_word = bits,
    };
    if (ioctl(fd, SPI_IOC_MESSAGE(1), &tr) < 0) { perror("SPI_IOC_MESSAGE"); return 1; }
    printf("rx: %02x %02x %02x %02x\n", rx[0], rx[1], rx[2], rx[3]);
    close(fd);
    return 0;
}
```

#### PWM and Industrial I/O

- **PWM** is exposed under `/sys/class/pwm/pwmchipN/` (export channel, set `period`, `duty_cycle`, `enable`). Times are in nanoseconds.
- **IIO (Industrial I/O)** exposes ADCs, DACs, IMUs, and other sensors under `/sys/bus/iio/devices/iio:deviceN/` and as `/dev/iio:deviceN` for buffered capture.
- **hwmon** exposes temperature, voltage, and fan sensors under `/sys/class/hwmon/`.

```bash
# PWM example (nanoseconds)
echo 0 | sudo tee /sys/class/pwm/pwmchip0/export
echo 20000000 | sudo tee /sys/class/pwm/pwmchip0/pwm0/period       # 50 Hz
echo 1500000  | sudo tee /sys/class/pwm/pwmchip0/pwm0/duty_cycle    # 1.5 ms pulse (servo center)
echo 1        | sudo tee /sys/class/pwm/pwmchip0/pwm0/enable

# IIO raw reads
cat /sys/bus/iio/devices/iio:device0/in_voltage0_raw
cat /sys/bus/iio/devices/iio:device0/in_voltage_scale
```

The duty cycle ratio is:

$$D = \frac{t_{on}}{T}$$

where $t_{on}$ is the pulse width and $T$ is the period. In the example, $D = 1.5\,\text{ms} / 20\,\text{ms} = 0.075$.

---

### CAN Bus (SocketCAN)

CAN adapters appear as **network interfaces** (`can0`), not device nodes, and applications use sockets with the `PF_CAN` family. udev may still be used to rename interfaces or start configuration.

```bash
# Bring up a CAN interface at 500 kbit/s
sudo ip link set can0 type can bitrate 500000 restart-ms 100
sudo ip link set can0 up

# Inspect and monitor
ip -details -statistics link show can0
candump can0
cansend can0 123#DEADBEEF
cangen can0 -g 10 -I 123 -L 8     # test traffic

# USB serial-line CAN adapters (slcan)
sudo slcand -o -c -s6 /dev/ttyACM0 can0
sudo ip link set can0 up
```

Stable interface naming can be set via systemd `.link` files or udev rules (`SUBSYSTEM=="net", ATTRS{serial}=="...", NAME="can_arm"`):

```ini
# /etc/systemd/network/10-can-arm.link
[Match]
Property=ID_SERIAL_SHORT=ABC12345

[Link]
Name=can_arm
```

**Example**: Raw CAN frame reception in C

```c
#include <linux/can.h>
#include <linux/can/raw.h>
#include <net/if.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int main(void) {
    int s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
    struct ifreq ifr;
    strncpy(ifr.ifr_name, "can0", IFNAMSIZ);
    ioctl(s, SIOCGIFINDEX, &ifr);

    struct sockaddr_can addr = { .can_family = AF_CAN, .can_ifindex = ifr.ifr_ifindex };
    bind(s, (struct sockaddr *)&addr, sizeof addr);

    struct can_frame f;
    while (read(s, &f, sizeof f) == sizeof f)
        printf("ID=0x%03X DLC=%d\n", f.can_id, f.can_dlc);
    close(s);
    return 0;
}
```

---

### Input Devices and Joysticks

Input devices (joysticks, gamepads, keyboards, touch panels, some encoders) appear as `/dev/input/eventN` and are handled by the **evdev** interface; legacy `/dev/input/jsN` nodes may also exist.

```bash
sudo evtest                      # interactive listing and event display
sudo libinput list-devices
ls -l /dev/input/by-id /dev/input/by-path
```

```python
import evdev

dev = evdev.InputDevice("/dev/input/by-id/usb-Logitech_Gamepad_F710-event-joystick")
print(dev.name, dev.capabilities(verbose=True))
for event in dev.read_loop():
    if event.type == evdev.ecodes.EV_ABS:
        print(evdev.categorize(event))
```

Use `by-id` symlinks in configuration files because `eventN` numbering changes.

---

### Memory-Mapped Device Access, DMA, and Bulk Data Paths

| Interface | Description | Typical Use |
| --- | --- | --- |
| `/dev/mem` | Raw physical memory (restricted by `CONFIG_STRICT_DEVMEM`) | Register poking during bring-up; discouraged in production |
| **UIO** (`/dev/uioN`) | User-space I/O with interrupt notification via `read` and `mmap` of device regions | FPGA and custom hardware peripherals |
| **VFIO** (`/dev/vfio/*`) | Safe user-space device access with IOMMU protection | High-performance NICs, DPDK, GPUs, PCIe cards |
| **dma-buf** | Kernel framework for sharing DMA buffers across drivers | Camera to GPU zero-copy pipelines |
| **DRM/KMS** (`/dev/dri/card*`, `renderD*`) | GPU and display access | Rendering, compute, display output |
| **Memory-mapped file/device** with `mmap` | Zero-copy access | V4L2 buffers, framebuffers |

```c
// UIO: map a device register region and wait for interrupts
int fd = open("/dev/uio0", O_RDWR);
volatile uint32_t *regs = mmap(NULL, 0x1000, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
uint32_t irq_count;
read(fd, &irq_count, sizeof irq_count);   // blocks until the next interrupt
uint32_t enable = 1;
write(fd, &enable, sizeof enable);         // re-enable the interrupt
```

Memory-mapped register access requires `volatile` and, where needed, memory barriers; endianness and alignment requirements depend on the device.

---

### Kernel Modules and Driver Binding

Drivers may be built in or provided as loadable modules. udev and the kernel use **modaliases** to load the correct module when a device appears.

```bash
lsmod                                   # loaded modules
modinfo ftdi_sio                        # module metadata, aliases, parameters
sudo modprobe i2c-dev                   # load a module
sudo modprobe -r ftdi_sio               # unload
cat /sys/bus/usb-serial/drivers/ftdi_sio/new_id 2>/dev/null

# Load at boot
echo i2c-dev | sudo tee /etc/modules-load.d/i2c-dev.conf
# Module options
echo 'options uvcvideo quirks=128' | sudo tee /etc/modprobe.d/uvc.conf

# Prevent auto-loading of a conflicting driver
echo 'blacklist brltty' | sudo tee /etc/modprobe.d/blacklist-brltty.conf
```

**Manual bind/unbind** (useful for reassigning a device to a different driver, such as `vfio-pci` or `usbfs`):

```bash
echo 0000:03:00.0 | sudo tee /sys/bus/pci/drivers/nvidia/unbind
echo vfio-pci     | sudo tee /sys/bus/pci/devices/0000:03:00.0/driver_override
echo 0000:03:00.0 | sudo tee /sys/bus/pci/drivers_probe
```

---

### Device Tree and Platform Devices (Embedded Robotics)

On ARM and RISC-V SoCs (Raspberry Pi, Jetson, i.MX, Rockchip), on-board peripherals are described by a **device tree** rather than discovered on a bus. Overlays enable and configure peripherals at boot.

```bash
# Inspect the live device tree
ls /proc/device-tree/
dtc -I fs -O dts /proc/device-tree | less

# Raspberry Pi: enable buses in /boot/firmware/config.txt (path varies by OS version)
# dtparam=i2c_arm=on
# dtparam=spi=on
# dtoverlay=mcp2515-can0,oscillator=16000000,interrupt=25
# dtoverlay=uart2
```

**Example**: Device tree snippet describing an SPI CAN controller

```plaintext
&spi0 {
    status = "okay";
    can0: mcp2515@0 {
        compatible = "microchip,mcp2515";
        reg = <0>;
        spi-max-frequency = <10000000>;
        clocks = <&can_osc>;
        interrupt-parent = <&gpio>;
        interrupts = <25 IRQ_TYPE_LEVEL_LOW>;
    };
};
```

Pin multiplexing (pinmux), pull-ups, and clock configuration are also declared in the device tree. Vendor tools (for example NVIDIA Jetson-IO, `raspi-config`, `config-by-pin`) manage overlays on their respective platforms.

---

### Hotplug Handling and Robustness

Peripherals may be unplugged, brown out, or reset during operation. Robotics software should handle these events without crashing or issuing unsafe commands.

```mermaid
flowchart TB
    A["Node starts"] --> B{"Device node present?"}
    B -- No --> W["Wait via inotify or udev monitor; publish diagnostics WARN"]
    W --> B
    B -- Yes --> O["Open device (exclusive, O_CLOEXEC)"]
    O --> I["Initialize and verify identity/firmware"]
    I --> R["Run: read/write loop with timeouts"]
    R --> E{"I/O error, EIO, ENODEV, timeout?"}
    E -- No --> R
    E -- Yes --> S["Enter safe state (stop motion, zero outputs)"]
    S --> C["Close fd, release resources"]
    C --> B
```

**Design practices**

- Treat `EIO`, `ENODEV`, `ENXIO`, and read timeouts as expected runtime conditions and transition to a **safe state** before attempting reconnect.
- Use `inotify` on `/dev` (or the by-id directory) or a udev monitor (`libudev`, `pyudev`) to detect arrival and departure.
- Re-validate device identity on reconnect (serial number, firmware version) to avoid commanding the wrong actuator.
- Apply **watchdogs** in both the host and the peripheral: the peripheral should stop or brake if commands cease for a bounded time.
- Use systemd `Restart=` with rate limiting (`StartLimitIntervalSec`, `StartLimitBurst`) for driver services.
- Do not keep a stale file descriptor after `ENODEV`; a re-plugged device receives a new node instance.

**Example**: Python with `pyudev` to monitor device events

```python
import pyudev

context = pyudev.Context()
monitor = pyudev.Monitor.from_netlink(context)
monitor.filter_by(subsystem="tty")

for device in iter(monitor.poll, None):
    if device.action == "add":
        print("added:", device.device_node, device.get("ID_SERIAL_SHORT"))
    elif device.action == "remove":
        print("removed:", device.device_node)
```

**Example**: Waiting for a device node with `inotify` in a shell service wrapper

```bash
#!/bin/bash
DEV=/dev/ttyMOTOR
while [ ! -e "$DEV" ]; do
    inotifywait -qq -t 5 -e create /dev 2>/dev/null
done
exec /opt/robot/bin/motor_driver --port "$DEV"
```

For systemd-managed drivers, using `BindsTo=dev-ttyMOTOR.device` together with `After=` ties the service lifecycle to the device unit that systemd derives from udev tagged devices (requires the `systemd` tag, which is applied by default on tty and many subsystems; verify with `udevadm info`).

---

### Boot-Time Ordering and Naming Issues

- **Race at boot**: Applications that start before udev finishes may fail to find symlinks. Use `After=systemd-udev-settle.service` sparingly (deprecated; slows boot) and prefer `.device` unit dependencies or retry loops.
- **Enumeration order**: USB enumeration order is not guaranteed between boots. Do not rely on `ttyUSB0` order.
- **Network interface naming**: systemd uses predictable names (`enp3s0`, `wlp2s0`); adjust with `.link` files or the `net.ifnames=0` kernel argument if required.
- **initramfs**: Devices needed for root (storage, keyboard) are handled early by initramfs udev; rules for them may need to be included in the initramfs image.
- **Read-only root**: Custom rules placed in `/etc/udev/rules.d/` must be part of the image build; runtime generation (`70-persistent-net.rules`) fails on read-only roots unless redirected.

---

### ROS 2 and Middleware Integration

Robotics middleware reads device paths from configuration or parameters. Use stable symlinks rather than kernel-assigned names.

```yaml
# motor_driver.yaml
motor_driver:
  ros__parameters:
    port: /dev/ttyMOTOR
    baud: 115200
camera_driver:
  ros__parameters:
    video_device: /dev/cam_front
    image_width: 1280
    image_height: 720
```

```bash
ros2 run usb_cam usb_cam_node_exe --ros-args -p video_device:=/dev/cam_front
ros2 launch my_robot bringup.launch.py serial_port:=/dev/ttyMOTOR
```

Many vendors ship ready-made rule files (for example RPLIDAR, Hokuyo, RealSense, Dynamixel adapters). These are typically installed into `/etc/udev/rules.d/` by a script or package and then activated with `udevadm control --reload-rules && udevadm trigger`. Inspect any vendor rule before installing it, since rules run with root privileges and can execute programs.

**Container and workspace practices**

- Provision udev rules on the **host**; containers share the host kernel and rely on host udev for naming and permissions.
- Package rules with the robot's OS image or a deployment package (`.deb`), not only in developer documentation.
- Version-control rule files and test them in CI using `udevadm verify` (where available) and hardware-in-the-loop checks.

---

### Real-Time and Performance Considerations

- **USB latency**: USB-serial and USB cameras introduce frame-aligned (1 ms or 125 µs microframe) scheduling latency; combine with class-specific settings (FTDI latency timer) for lower delay. Sub-100 µs deterministic I/O generally requires PCIe, on-board UART/SPI, or fieldbus hardware such as EtherCAT [Inference: achievable latency depends on hardware and kernel configuration].
- **Interrupt affinity**: Pin peripheral IRQs to housekeeping CPUs and keep isolated real-time cores free of unrelated interrupts.

```bash
cat /proc/interrupts
echo 2 | sudo tee /proc/irq/45/smp_affinity          # CPU mask (hex) : CPU 1
echo 1-3 | sudo tee /proc/irq/45/smp_affinity_list   # CPU list form
```

- **Threaded IRQs and priorities**: On PREEMPT_RT kernels, interrupt handlers run as kernel threads (`irq/45-...`) whose scheduling priority can be adjusted with `chrt` to prioritize critical devices.

```bash
ps -eLo pid,cls,rtprio,comm | grep irq/
sudo chrt -f -p 80 <irq-thread-pid>
```

- **Blocking I/O in control loops**: Use non-blocking descriptors with `poll`/`epoll` and bounded timeouts, or separate I/O threads feeding lock-free queues to the control thread.
- **Zero-copy**: Prefer `mmap`-based buffers (V4L2, DMA-buf) for high-bandwidth sensors.
- **Latency measurement**: Timestamp with `CLOCK_MONOTONIC_RAW` or hardware timestamps (V4L2 buffer timestamps, SocketCAN `SO_TIMESTAMPING`) to distinguish device latency from application latency.

---

### Troubleshooting Guide

| Symptom | Likely Causes | Diagnostics |
| --- | --- | --- |
| `Permission denied` opening `/dev/ttyUSB0` | User not in `dialout`; wrong `MODE`/`GROUP`; group change not yet applied | `ls -l`, `id`, `namei -l`, re-login |
| Device appears then disappears immediately | `brltty` or ModemManager claiming it; power issues; unstable USB hub | `journalctl -f`, `dmesg -w`, `lsusb -t` |
| Symlink not created | Rule syntax error; wrong attribute level (`ATTR` vs `ATTRS`); rules not reloaded/triggered | `udevadm test`, `udevadm control --reload-rules`, `udevadm trigger` |
| Symlink points to the wrong device | Attribute matched several nodes (camera metadata) or non-unique IDs | `udevadm info -a`, add `ATTR{index}=="0"` or `ENV{ID_USB_INTERFACE_NUM}` |
| `Device or resource busy` | Another process or driver owns the port | `fuser -v /dev/ttyMOTOR`, `lsof /dev/ttyMOTOR` |
| Rule works when replugged but not at boot | Boot ordering race; rule file in initramfs missing | `systemctl status`, `udevadm trigger`, `.device` dependencies |
| Works as root but not in container | Device not passed through; symlink missing in container `/dev`; cgroup device policy | `docker inspect`, `--device`, host vs container `ls -l /dev` |
| Camera frame drops | USB bandwidth exhaustion, autosuspend, power | `lsusb -t`, `power/control`, `v4l2-ctl --stream-mmap` stats |
| I2C `Remote I/O error` | Wrong address, missing pull-ups, bus not enabled, device unpowered | `i2cdetect`, oscilloscope/logic analyzer, device tree |
| GPIO line busy | Another process or kernel driver requested it | `gpioinfo` (shows consumer), stop the other owner |
| USB device unauthorized | USBGuard policy or `authorized=0` | `usbguard list-devices`, `cat authorized` |

```bash
# A compact diagnostic bundle
uname -a
lsusb -t
ls -l /dev/serial/by-id /dev/v4l/by-id /dev/input/by-id 2>/dev/null
udevadm info -q all -n /dev/ttyMOTOR
journalctl -u systemd-udevd -b --no-pager | tail -50
dmesg --ctime | tail -50
```

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Name devices by role, not by enumeration**: Create symlinks such as `/dev/ttyLIDAR`, `/dev/cam_front`, `/dev/can_arm`, and reference only those in configuration.
2. **Choose identity keys deliberately**: Serial number for unit-bound identity, port path for slot-bound identity, and verify at runtime.
3. **Least privilege**: Use dedicated groups and per-service permissions; avoid running as root and avoid `MODE="0666"`.
4. **Ship rules with the software**: Package udev rules, group creation, and module configuration with the robot's image or installer, and test them on clean systems.
5. **Handle disconnects as normal**: Detect removal, enter a safe state, reconnect with identity validation, and publish diagnostics.
6. **Prefer kernel-provided interfaces over legacy ones**: libgpiod over sysfs GPIO, IIO over ad hoc sysfs parsing, SocketCAN over serial CAN protocols where possible.
7. **Guard against interference**: Exclude robot devices from ModemManager and other auto-probing services; disable USB autosuspend where it harms sensors.
8. **Design for determinism**: Isolate IRQs, use appropriate buses for latency-critical loops, and measure end to end.
9. **Document the hardware map**: Maintain a table of device role, bus, vendor:product IDs, serial numbers or ports, symlink names, and the responsible driver service.
10. **Test hotplug and reboot repeatedly**: Include unplug/replug, cold boot, and power-cycle scenarios in hardware-in-the-loop testing.

**Example**: Hardware map documentation template

| Role | Interface | Vendor:Product | Identity Key | Symlink | Consumer Service | Group |
| --- | --- | --- | --- | --- | --- | --- |
| Left wheel driver | USB-serial | 0403:6001 | Serial `A50285BI` | `/dev/ttyLEFT_WHEEL` | `motor-left.service` | `dialout` |
| LiDAR | USB-serial | 10c4:ea60 | Port `1-1.3` | `/dev/ttyLIDAR` | `lidar.service` | `dialout` |
| Front camera | UVC | 046d:0825 | `by-id` + index 0 | `/dev/cam_front` | `camera.service` | `video` |
| Arm CAN | SocketCAN | 1d50:606f | Serial | `can_arm` | `arm.service` | n/a |

**Conclusion**

Device files and udev form the boundary where Linux applications meet physical hardware. Kernel drivers expose peripherals as nodes, sysfs attributes, or network interfaces, and udev turns transient, order-dependent enumeration into stable, permissioned, and event-driven names and actions. Reliable robotic systems use stable role-based symlinks, least-privilege group access, driver-launch via systemd, and defensive handling of disconnects and boot races. Choosing the proper user-space interface for each bus (termios for UART, V4L2 for cameras, libgpiod for GPIO, i2c-dev and spidev for bus devices, SocketCAN for CAN, and UIO/VFIO for custom hardware) allows robotics software to reach peripherals without custom kernel code. Behavior differs across kernel versions, distributions, udev/systemd releases, and hardware platforms, so validate rules and access paths on the target system through repeated boot, hotplug, and fault-injection testing.

---

**Related Topics**

- Linux kernel modules, drivers, and device tree overlays
- Real-time Linux (PREEMPT_RT), IRQ affinity, and latency tuning
- Serial protocols and fieldbus integration (Modbus, CANopen, EtherCAT)
- V4L2, libcamera, and camera pipelines for robotic vision
- systemd services, targets, and device-bound units
- Containerized robotics deployments and device passthrough
- USB security, USBGuard, and secure boot chains
- Linux IIO subsystem and sensor drivers
- GPIO, PWM, and pin multiplexing on embedded SoCs
- Hardware-in-the-loop testing and fleet provisioning