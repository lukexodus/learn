## Embedded Linux Build Systems: Yocto


### Overview

An embedded Linux build system generates a complete, customized Linux image (bootloader, kernel, root filesystem, and toolchain) from source, instead of installing prebuilt binary packages onto a general-purpose distribution. The **Yocto Project** is an open-source collaboration, hosted by the Linux Foundation, that provides templates, tools, and metadata for building custom Linux-based systems regardless of hardware architecture. Its core build engine is **BitBake**, a task scheduler and executor. Its core metadata is **OpenEmbedded-Core (OE-Core)**, a collection of recipes, classes, and configuration shared with the wider OpenEmbedded community.

For robotics and automation, Yocto addresses recurring product needs:

- **Footprint control:** include only the packages the robot needs, which reduces attack surface, boot time, and flash usage.
- **Reproducibility:** pin every layer, source revision, and build option so a fielded robot can be rebuilt years later.
- **Hardware enablement:** package vendor BSPs (board support packages) as layers that provide the kernel, bootloader, and device tree for a board.
- **Real-time configuration:** select a PREEMPT_RT kernel, kernel command-line parameters, and service scheduling settings as versioned metadata.
- **Lifecycle management:** integrate SBOM generation, CVE tracking, signed images, and A/B over-the-air (OTA) updates.

**Key Points**

- Yocto is a build framework, not a distribution. The output is whatever distribution (the "distro") the metadata defines.
- Four pieces of terminology are often conflated. **Yocto Project** is the umbrella project. **BitBake** is the engine. **OE-Core** is the base metadata. **Poky** is the reference distribution combining BitBake, OE-Core, and sample configuration.
- Everything is described by **metadata**: recipes (`.bb`), recipe extensions (`.bbappend`), classes (`.bbclass`), include files (`.inc`), and configuration files (`.conf`), organized into **layers**.
- BitBake builds a directed acyclic graph (DAG) of tasks across recipes. A cache of task outputs (the **shared state cache**, or sstate) lets unchanged tasks be skipped.
- Customization belongs in your own layers. Do not edit upstream layers.
- Syntax, variable names, class names, and defaults change between releases. Items that depend on the release are flagged, and the Yocto Project Reference Manual for the chosen release is authoritative.

### Why Use a Build System

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Yocto / OpenEmbedded | Source-based, layered metadata, package feeds, SDK generation | Maximum control, large ecosystem of BSP layers, scalable to many products, strong license and CVE tooling | Steep learning curve, long first build, large disk footprint |
| Buildroot | Source-based, Kconfig and Makefile driven, produces a root filesystem image | Simple, fast, easy to understand | No native package manager on target, weaker for multi-product layering, less BSP vendor support |
| Debian / Ubuntu based images | Binary distribution with `apt` | Fast to start, huge package catalog | Larger footprint, less reproducible, harder to strip down, vendor kernel coupling |
| Vendor SDK (for example, PetaLinux) | Vendor-curated flow, often Yocto-based underneath | Easiest path for a specific SoC | Lock-in, vendor release cadence |

Yocto is a strong fit when a product line needs long-term maintenance, a custom hardware platform, multiple hardware variants, or compliance evidence. It is a poor fit for a one-off prototype where a stock vendor image is already adequate.

Resource needs are significant. A first full build commonly needs tens of gigabytes of disk (often more than 100 GB with several images and caches) and benefits from many cores and ample RAM. Consult the Reference Manual for the current requirements.

### Architecture

#### Core Terminology

| Term | Meaning |
| --- | --- |
| **Recipe** (`.bb`) | Instructions to fetch, configure, compile, install, and package one piece of software |
| **Append** (`.bbappend`) | Extends or overrides a recipe of the same name from another layer |
| **Class** (`.bbclass`) | Reusable build logic, inherited by recipes (for example `cmake`, `systemd`, `core-image`) |
| **Layer** | A directory of related metadata with a `conf/layer.conf` file (for example `meta-oe`) |
| **Machine** | Hardware target definition (`conf/machine/<name>.conf`), selected with `MACHINE` |
| **Distro** | Policy configuration (`conf/distro/<name>.conf`): init system, features, libc, selected with `DISTRO` |
| **Image** | A recipe that assembles packages into a root filesystem and image files |
| **Package** | A recipe produces one or more packages (ipk, rpm, or deb) in package feeds |
| **Sysroot** | A directory tree of headers and libraries used for cross-compilation |
| **SDK** | A relocatable cross-toolchain plus target sysroot for application developers |
| **sstate** | Shared state cache of task outputs, keyed by task signature |

#### Build Flow

```mermaid
flowchart TD
    CFG["Configuration: local.conf, bblayers.conf, machine, distro"] --> PARSE["BitBake parses recipes, classes, and layers"]
    PARSE --> GRAPH["Resolve DEPENDS and build task DAG"]
    GRAPH --> HASH["Compute task signatures"]
    HASH --> CHK{"Signature in sstate cache?"}
    CHK -- "Yes" --> RESTORE["Restore task output from sstate"]
    CHK -- "No" --> RUN["Run task: fetch, patch, configure, compile, install"]
    RUN --> PKG["Package into ipk, rpm, or deb feeds"]
    RESTORE --> PKG
    PKG --> ROOTFS["Image recipe: do_rootfs installs packages into rootfs"]
    ROOTFS --> IMG["do_image: ext4, squashfs, wic, and other image formats"]
    IMG --> OUT["Deploy directory: images, kernel, DTB, bootloader, SDK"]
```

#### Layer Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" role="img" font-family="sans-serif" font-size="13">
<title>Yocto Layer Stack (svg_diagram)</title>
<rect width="760" height="410" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Yocto Layer Stack (svg_diagram)</text>
<rect x="20" y="60" width="130" height="300" fill="#fecaca" stroke="#374151" />
<text x="85" y="170" text-anchor="middle" font-weight="bold" fill="#111827">BitBake</text>
<text x="85" y="195" text-anchor="middle" font-size="12" fill="#111827">parses metadata</text>
<text x="85" y="213" text-anchor="middle" font-size="12" fill="#111827">builds task graph</text>
<text x="85" y="231" text-anchor="middle" font-size="12" fill="#111827">runs tasks</text>
<rect x="180" y="60" width="440" height="60" fill="#bbf7d0" stroke="#374151" />
<text x="400" y="86" text-anchor="middle" font-weight="bold" fill="#111827">Product layers</text>
<text x="400" y="106" text-anchor="middle" font-size="12" fill="#111827">meta-robot-apps (recipes, images), meta-robot-distro</text>
<rect x="180" y="120" width="440" height="60" fill="#fde68a" stroke="#374151" />
<text x="400" y="146" text-anchor="middle" font-weight="bold" fill="#111827">BSP layers</text>
<text x="400" y="166" text-anchor="middle" font-size="12" fill="#111827">meta-robot-bsp, vendor BSP (machine, kernel, bootloader)</text>
<rect x="180" y="180" width="440" height="60" fill="#bfdbfe" stroke="#374151" />
<text x="400" y="206" text-anchor="middle" font-weight="bold" fill="#111827">Ecosystem layers</text>
<text x="400" y="226" text-anchor="middle" font-size="12" fill="#111827">meta-openembedded, meta-ros, meta-virtualization</text>
<rect x="180" y="240" width="440" height="60" fill="#c7d2fe" stroke="#374151" />
<text x="400" y="266" text-anchor="middle" font-weight="bold" fill="#111827">Reference distribution</text>
<text x="400" y="286" text-anchor="middle" font-size="12" fill="#111827">meta-poky, meta-yocto-bsp</text>
<rect x="180" y="300" width="440" height="60" fill="#fed7aa" stroke="#374151" />
<text x="400" y="326" text-anchor="middle" font-weight="bold" fill="#111827">OpenEmbedded-Core (meta)</text>
<text x="400" y="346" text-anchor="middle" font-size="12" fill="#111827">base recipes, classes, default configuration</text>
<line x1="680" y1="350" x2="680" y2="75" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="690" y="170" font-size="12" fill="#111827">higher</text>
<text x="690" y="186" font-size="12" fill="#111827">priority</text>
<text x="690" y="202" font-size="12" fill="#111827">overrides</text>
<text x="380" y="392" text-anchor="middle" font-size="11" fill="#374151">Conceptual layering only; actual precedence is set by BBFILE_PRIORITY and layer order.</text>
</svg>

### Releases and Layer Compatibility

The Yocto Project publishes a stable release roughly every six months (April and October). Each release has a version number and a code name, and a Long Term Support (LTS) release is designated every two years with a multi-year support window. Dunfell (3.1), Kirkstone (4.0), and Scarthgap (5.0) are LTS releases. Under that cadence the next LTS after Scarthgap is the April 2026 release. [Unverified] Confirm its name and support status, and the end-of-life date of any release you intend to use, on the Yocto Project release page.

Each release has a matching branch name in every layer repository. All layers in one build should use the same release branch. A layer declares the releases it supports in `LAYERSERIES_COMPAT_<collection>`, and BitBake refuses to run if a listed layer does not declare compatibility with the core release.

**Key Points**

- Use an LTS release for products with long field lifetimes. Use a newer stable release only when a required BSP or feature demands it.
- Third-party layers (vendor BSPs, ROS layers) track Yocto releases on their own schedule, so BSP availability often decides the release you can use.
- Release-dependent syntax changes include the override syntax and the `UNPACKDIR` change covered below.

### Setting Up a Build

#### Host Preparation

Use a supported Linux distribution, install the required host packages for your release, and ensure adequate disk space. The exact package list is release-specific. Check the Reference Manual's "Required Packages for the Build Host" section. For an Ubuntu-family host, the list is approximately:

```bash
sudo apt install gawk wget git diffstat unzip texinfo gcc build-essential chrpath \
  socat cpio python3 python3-pip python3-pexpect xz-utils debianutils iputils-ping \
  python3-git python3-jinja2 python3-subunit zstd liblz4-tool file locales libacl1
sudo locale-gen en_US.UTF-8
```

If the host's toolchain or Python is too old or too new for the chosen release, use the project's `buildtools` tarball or a container image (the CROPS containers or `kas-container` are common choices). Containers also make CI hosts uniform.

#### First Build

```bash
mkdir -p ~/yocto && cd ~/yocto
git clone -b scarthgap https://git.yoctoproject.org/poky
git clone -b scarthgap https://git.openembedded.org/meta-openembedded

source poky/oe-init-build-env build-robot     # creates and enters build-robot/
bitbake core-image-minimal                    # long on the first run
runqemu qemux86-64 nographic                  # boot the result in QEMU
```

`oe-init-build-env` sets environment variables, creates `conf/local.conf` and `conf/bblayers.conf` on first use, and changes into the build directory. It must be sourced (not executed) in every new shell.

#### Build Directory Layout

| Path (relative to the build directory) | Contents |
| --- | --- |
| `conf/` | `local.conf`, `bblayers.conf`, and other per-build configuration |
| `downloads/` (`DL_DIR`) | Fetched source tarballs and git mirrors |
| `sstate-cache/` (`SSTATE_DIR`) | Cached task outputs |
| `tmp/` (`TMPDIR`) | All build artifacts (large, safe to delete to force a clean rebuild) |
| `tmp/work/<arch>/<recipe>/<version>/` | Per-recipe working directory: sources, build tree, logs, install image |
| `tmp/deploy/images/<machine>/` | Final images, kernel, device trees, bootloader |
| `tmp/deploy/{ipk,rpm,deb}/` | Package feeds |
| `tmp/deploy/sdk/` | SDK installers |
| `tmp/log/` and `tmp/buildstats/` | Build logs and timing statistics |

### Configuration Files

#### `conf/bblayers.conf`



```
POKY_BBLAYERS_CONF_VERSION = "2"
BBPATH = "${TOPDIR}"
BBFILES ?= ""

BBLAYERS ?= " \
    ${TOPDIR}/../poky/meta \
    ${TOPDIR}/../poky/meta-poky \
    ${TOPDIR}/../poky/meta-yocto-bsp \
    ${TOPDIR}/../meta-openembedded/meta-oe \
    ${TOPDIR}/../meta-openembedded/meta-python \
    ${TOPDIR}/../meta-openembedded/meta-networking \
    ${TOPDIR}/../meta-robot-bsp \
    ${TOPDIR}/../meta-robot-distro \
    ${TOPDIR}/../meta-robot-apps \
"
```

#### `conf/local.conf`



```
MACHINE ??= "qemux86-64"
DISTRO ?= "poky"
PACKAGE_CLASSES ?= "package_ipk"

# Share caches across builds to avoid refetching and rebuilding
DL_DIR ?= "${TOPDIR}/../shared/downloads"
SSTATE_DIR ?= "${TOPDIR}/../shared/sstate-cache"

# Parallelism: BitBake tasks vs. jobs per task
BB_NUMBER_THREADS ?= "${@oe.utils.cpu_count()}"
PARALLEL_MAKE ?= "-j ${@oe.utils.cpu_count()}"

# Reclaim disk space as recipes finish
INHERIT += "rm_work"
RM_WORK_EXCLUDE += "robot-controller"
```

#### Frequently Used Variables

| Variable | Purpose |
| --- | --- |
| `MACHINE` | Hardware target (selects `conf/machine/<name>.conf`) |
| `DISTRO` | Distribution policy (selects `conf/distro/<name>.conf`) |
| `DISTRO_FEATURES` | Features compiled into the whole distribution (for example `systemd`, `pam`, `virtualization`) |
| `MACHINE_FEATURES` | Hardware capabilities (for example `usbhost`, `can`, `pci`) |
| `IMAGE_FEATURES` | Image-level features (for example `ssh-server-openssh`, `read-only-rootfs`) |
| `IMAGE_INSTALL` | Packages explicitly installed in an image |
| `PACKAGE_CLASSES` | Package format (`package_ipk`, `package_rpm`, `package_deb`) |
| `PREFERRED_PROVIDER_*`, `PREFERRED_VERSION_*` | Choose among alternative recipes or versions |
| `DL_DIR`, `SSTATE_DIR`, `TMPDIR` | Locations of fetch cache, state cache, and build output |
| `PN`, `PV`, `PR`, `BPN`, `BP` | Recipe name, version, revision, base name, and name-version |
| `WORKDIR`, `S`, `B`, `D` | Recipe work, source, build, and install-destination directories |

### The Metadata Language

BitBake metadata combines a variable-assignment syntax, shell functions, Python functions, and inline Python expressions.

#### Assignment Operators

| Syntax | Effect |
| --- | --- |
| `VAR = "x"` | Assign (value is expanded when used) |
| `VAR := "x"` | Assign with immediate expansion |
| `VAR ?= "x"` | Default value if not yet set when parsed |
| `VAR ??= "x"` | Weak default, applied last |
| `VAR += "x"` / `VAR =+ "x"` | Append / prepend, with a space separator |
| `VAR .= "x"` / `VAR =. "x"` | Append / prepend, with no separator |
| `VAR:append = "x"` | Append applied at the end of parsing (no space added) |
| `VAR:prepend = "x"` | Prepend applied at the end of parsing |
| `VAR:remove = "x"` | Remove matching words at the end of parsing |

#### Overrides

Overrides conditionally change a variable based on machine, distro, architecture, or package name:



```
IMAGE_INSTALL:append:rc1 = " rc1-calibration-tool"
KERNEL_DEVICETREE:rc1 = "example/rc1.dtb"
FILES:${PN}-dev += "${includedir}/robot"
```

Releases before Honister (3.4) used underscores for overrides (`VAR_append`, `VAR_machine`). Honister and later use colons. Older third-party layers may need converting, and OE-Core provides a script (`scripts/contrib/convert-overrides.py`) to assist.

#### Functions and Inline Python



```
do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${B}/robot_ctl ${D}${bindir}/
}

python do_check_version() {
    pv = d.getVar('PV')
    bb.note("Building version %s" % pv)
}
addtask check_version before do_configure after do_patch

CORES = "${@oe.utils.cpu_count()}"
```

`d` is the BitBake datastore. `d.getVar()` and `d.setVar()` read and write variables. Anonymous Python functions (`python () { ... }`) run at parse time and can set variables conditionally.

### Task Execution Model

#### Standard Recipe Tasks

| Task | Role |
| --- | --- |
| `do_fetch` | Download sources (tarballs, git, local files) per `SRC_URI` |
| `do_unpack` | Extract sources into the work directory |
| `do_patch` | Apply patches listed in `SRC_URI` |
| `do_prepare_recipe_sysroot` | Assemble the sysroot from dependencies' outputs |
| `do_configure` | Configure the build (CMake, autotools, kernel config, and so on) |
| `do_compile` | Compile |
| `do_install` | Install into the staging directory `${D}` |
| `do_package` and `do_package_write_*` | Split `${D}` into packages and write ipk, rpm, or deb files |
| `do_populate_sysroot` | Publish headers and libraries for other recipes to consume |
| `do_rootfs` and `do_image*` | Image recipes only: install packages into a rootfs and create image files |
| `do_populate_sdk` | Image recipes only: build an SDK installer |

Run `bitbake -c listtasks <recipe>` to see the tasks for a recipe. `bitbake <recipe> -c <task>` runs one task and its prerequisites. Appending `-f` forces a re-run of that task.

#### Task Signatures and Shared State

Each task has a signature, a hash over its code, the variables it uses, and the signatures of the tasks it depends on:

$$H_t = \mathrm{hash}\left(\mathrm{code}_t,\ \mathrm{vars}_t,\ \{H_d : d \in \mathrm{deps}(t)\}\right)$$

If the signature matches a cached sstate object, BitBake restores the result instead of running the task. A change to one source file therefore invalidates the signatures of that recipe's later tasks and everything downstream that depends on its outputs. With hash equivalence enabled (the default in recent Poky configurations, `BB_HASHSERVE = "auto"`), a rebuilt task that produces identical output can still allow dependents to reuse their cached results.

#### Dependency Types

| Variable | Scope | Meaning |
| --- | --- | --- |
| `DEPENDS` | Build time, recipe level | Recipes whose sysroot output is needed to build this one |
| `RDEPENDS:${PN}` | Runtime, package level | Packages that must be installed together with this package |
| `RRECOMMENDS:${PN}` | Runtime, soft | Installed if available, not fatal if missing |
| `PROVIDES` / `RPROVIDES` | Build / runtime | Alternative names (for example `virtual/kernel`) a recipe or package can satisfy |

### Writing Recipes

#### Example: Application Recipe with CMake and systemd



```
# meta-robot-apps/recipes-robot/robot-controller/robot-controller_1.0.bb
SUMMARY = "Robot motion controller"
DESCRIPTION = "Real-time motion control daemon with CAN bus and systemd integration"
HOMEPAGE = "https://example.com/robot-controller"
SECTION = "robotics"

LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=<md5-of-license-file>"

SRC_URI = "git://git.example.com/robot/controller.git;protocol=https;branch=main \
           file://robot-controller.service \
           file://0001-increase-can-timeout.patch"
SRCREV = "0123456789abcdef0123456789abcdef01234567"
PV = "1.0+git"
S = "${WORKDIR}/git"

inherit cmake systemd

DEPENDS = "yaml-cpp libgpiod"
RDEPENDS:${PN} = "can-utils"

PACKAGECONFIG ??= "can"
PACKAGECONFIG[can] = "-DENABLE_CAN=ON,-DENABLE_CAN=OFF,libsocketcan,libsocketcan"

EXTRA_OECMAKE = "-DBUILD_TESTING=OFF -DENABLE_RT=ON"

do_install:append() {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/robot-controller.service ${D}${systemd_system_unitdir}/
    install -d ${D}${sysconfdir}/robot
    install -m 0644 ${S}/config/controller.yaml ${D}${sysconfdir}/robot/
}

SYSTEMD_SERVICE:${PN} = "robot-controller.service"
SYSTEMD_AUTO_ENABLE:${PN} = "enable"
CONFFILES:${PN} = "${sysconfdir}/robot/controller.yaml"
FILES:${PN} += "${systemd_system_unitdir}/robot-controller.service ${sysconfdir}/robot"
```

The accompanying unit file, `files/robot-controller.service`:

```ini
[Unit]
Description=Robot motion controller
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/robot_controller --config /etc/robot/controller.yaml
Restart=on-failure
RestartSec=500ms
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
LimitMEMLOCK=infinity

[Install]
WantedBy=multi-user.target
```

**Key Points**

- `LIC_FILES_CHKSUM` is mandatory. If the license text changes upstream, the build fails until a human reviews it.
- Pin `SRCREV` to a full commit hash for reproducibility. `SRCREV = "${AUTOREV}"` tracks the branch tip, makes builds non-reproducible, and is suitable only for development.
- Recent releases require the `branch=` and `protocol=` parameters on `git://` URIs.
- The `PACKAGECONFIG` string has the ordered fields: enable arguments, disable arguments, build dependencies, runtime dependencies, runtime recommendations, and conflicts. Users toggle features with `PACKAGECONFIG:append = " can"` or `PACKAGECONFIG:remove = "can"` without editing the recipe.
- The `S` and `WORKDIR` handling for fetched sources changed in newer releases. Styhead (5.1) and later introduced `UNPACKDIR`, with `S = "${UNPACKDIR}/${BP}"` replacing `${WORKDIR}/git` for git sources and `${UNPACKDIR}` replacing `${WORKDIR}` when referencing `file://` items. Use the form that matches your release, because the old form can produce warnings or errors on newer ones.
- Package splitting follows `PACKAGES` and `FILES:<package>` patterns. Anything installed but not claimed by a package raises an `installed-vs-shipped` QA error.

#### Cross-Compilation Variants

| Variant | Meaning | How enabled |
| --- | --- | --- |
| Target | Built for the robot's architecture | Default |
| `-native` | Runs on the build host during the build (tools such as `cmake-native`) | `BBCLASSEXTEND = "native"` |
| `nativesdk-` | Runs on the developer's machine inside the SDK | `BBCLASSEXTEND = "nativesdk"` |

Dependencies on host tools appear in `DEPENDS` as `<tool>-native`. Recipes may build against the target sysroot (`recipe-sysroot`) or the native one (`recipe-sysroot-native`), and using the wrong one is a common cross-compilation bug.

### Modifying Existing Recipes

A `.bbappend` extends a recipe from another layer without copying it. Its name must match the recipe name, optionally with `%` as a version wildcard (for example `linux-yocto_%.bbappend`).

#### Example: Kernel Configuration Fragment and Patch



```
# meta-robot-bsp/recipes-kernel/linux/linux-yocto_%.bbappend
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://rt-tuning.cfg \
            file://0001-fix-can-driver-timestamp.patch"
```



```
# files/rt-tuning.cfg  (kernel config fragment)
CONFIG_PREEMPT_RT=y
CONFIG_HZ_1000=y
CONFIG_NO_HZ_FULL=y
CONFIG_RCU_NOCB_CPU=y
CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
CONFIG_CAN=y
# CONFIG_DEBUG_PREEMPT is not set
```

Availability of `CONFIG_PREEMPT_RT` depends on the kernel version and architecture. Mainline Linux includes it in recent kernels, and older kernels need the RT patch set applied. Kernel configuration dependencies can silently drop an option if its prerequisites are unmet.

#### Kernel Workflow Commands

```bash
bitbake virtual/kernel -c menuconfig          # interactive configuration
bitbake virtual/kernel -c diffconfig          # emit a fragment of your changes
bitbake virtual/kernel -c kernel_configcheck -f   # audit fragments (linux-yocto)
bitbake-layers show-appends                   # list all appends and their targets
```

### Layers

A layer is a directory conventionally named `meta-<name>` that contains a `conf/layer.conf` and subdirectories such as `recipes-*`, `conf/machine`, `conf/distro`, and `classes`.

```bash
bitbake-layers create-layer ../meta-robot-apps
bitbake-layers add-layer ../meta-robot-apps
bitbake-layers show-layers
bitbake-layers show-recipes "robot-*"
```



```
# conf/layer.conf
BBPATH .= ":${LAYERDIR}"
BBFILES += "${LAYERDIR}/recipes-*/*/*.bb ${LAYERDIR}/recipes-*/*/*.bbappend"

BBFILE_COLLECTIONS += "robot-apps"
BBFILE_PATTERN_robot-apps = "^${LAYERDIR}/"
BBFILE_PRIORITY_robot-apps = "10"

LAYERDEPENDS_robot-apps = "core openembedded-layer"
LAYERSERIES_COMPAT_robot-apps = "scarthgap"
```

`BBFILE_PRIORITY` decides which layer wins when two layers provide the same recipe or file. `LAYERDEPENDS` states required layers by collection name.

**Recommended organization for a product line:**

| Layer | Contents | Reuse |
| --- | --- | --- |
| `meta-<company>-bsp` | Machine configs, kernel and bootloader appends, device trees, WIC files | Per hardware platform |
| `meta-<company>-distro` | Distro configuration, security policy, update framework integration | Per product family |
| `meta-<company>-apps` | Application recipes, packagegroups, image recipes | Per product |

Separating hardware, policy, and application concerns lets one application layer build for several hardware platforms by changing only `MACHINE`.

### Machine and Distro Configuration

#### Machine Configuration



```
# meta-robot-bsp/conf/machine/rc1.conf
#@TYPE: Machine
#@NAME: Example RC-1 robot controller board
#@DESCRIPTION: 4x Cortex-A72 controller with CAN-FD and Ethernet

require conf/machine/include/arm/armv8a/tune-cortexa72.inc

MACHINE_FEATURES = "usbhost serial can ext2 vfat"

PREFERRED_PROVIDER_virtual/kernel ?= "linux-yocto"
PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot"
UBOOT_MACHINE = "rc1_defconfig"

KERNEL_IMAGETYPE = "Image"
KERNEL_DEVICETREE = "example/rc1.dtb"
MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "kernel-image kernel-devicetree"

SERIAL_CONSOLES = "115200;ttyS0"
IMAGE_FSTYPES += "wic wic.bmap"
WKS_FILE = "robot-ab.wks"
```

The tune include path differs between releases (older releases used `conf/machine/include/tune-cortexa72.inc`). A **device tree** is the data structure that describes a board's non-discoverable hardware to the kernel. `KERNEL_DEVICETREE` selects which compiled device tree blobs are built and deployed.

#### Distro Configuration



```
# meta-robot-distro/conf/distro/robot-os.conf
require conf/distro/poky.conf

DISTRO = "robot-os"
DISTRO_NAME = "Robot OS"
DISTRO_VERSION = "1.0"

INIT_MANAGER = "systemd"
DISTRO_FEATURES:append = " pam virtualization"
DISTRO_FEATURES:remove = "x11 wayland"
```

`INIT_MANAGER = "systemd"` selects systemd as PID 1 (the first user-space process) and sets the related runtime providers. In releases without it, the equivalent is `DISTRO_FEATURES:append = " systemd"`, `DISTRO_FEATURES_BACKFILL_CONSIDERED = "sysvinit"`, and `VIRTUAL-RUNTIME_init_manager = "systemd"`. Select the distro with `DISTRO = "robot-os"` in `local.conf` or the CI configuration.

### Image Recipes and WIC

#### Image Recipe



```
# meta-robot-apps/recipes-core/images/robot-image.bb
SUMMARY = "Production robot controller image"
LICENSE = "MIT"

inherit core-image extrausers

IMAGE_FEATURES += "ssh-server-openssh read-only-rootfs"

IMAGE_INSTALL:append = " \
    robot-controller \
    can-utils \
    chrony \
    libgpiod-tools \
    rt-tests \
"

EXTRA_USERS_PARAMS = "useradd -m -G dialout robot; usermod -L root;"
```

**Key Points**

- Use `IMAGE_INSTALL:append` (or `+=` placed after `inherit core-image`). The `core-image` class sets a default `IMAGE_INSTALL` with `?=`, so an earlier `+=` can cause the default packages to be lost, and the boot packages may then be missing.
- `read-only-rootfs` requires every writable path (`/var`, `/etc` changes, logs) to be handled explicitly, using a data partition, tmpfs, or overlay. Test early, because many daemons assume writable state directories.
- Avoid the development convenience feature `debug-tweaks` in production images. It enables passwordless root login and related settings. Newer releases split it into finer-grained features, so check the documentation for yours.
- `rt-tests` provides `cyclictest`, which is used to measure scheduling latency later in this document.

#### WIC: Partitioned Disk Images

**WIC** (OpenEmbedded Image Creator) generates partitioned, bootable disk images from a `.wks` kickstart-style description.



```
# meta-robot-bsp/wic/robot-ab.wks
part --source bootimg-partition --ondisk mmcblk0 --fstype=vfat --label boot --active --align 4096 --fixed-size 64M
part / --source rootfs --ondisk mmcblk0 --fstype=ext4 --label rootA --align 4096 --fixed-size 1024M
part --ondisk mmcblk0 --fstype=ext4 --label rootB --align 4096 --fixed-size 1024M
part /data --ondisk mmcblk0 --fstype=ext4 --label data --align 4096 --fixed-size 512M
bootloader --ptable gpt
```

This layout reserves two root slots (A and B) for resilient updates, plus a persistent data partition. The `bootimg-partition` source needs `IMAGE_BOOT_FILES` to be set for the machine. Partition names, sizes, and plugins depend on the board and bootloader.

#### Output Artifacts

Running `bitbake robot-image` with `MACHINE = "rc1"` deposits files such as the following in `tmp/deploy/images/rc1/`:



```
robot-image-rc1.rootfs.wic.bmap
robot-image-rc1.rootfs.wic
robot-image-rc1.rootfs.manifest      # list of installed packages
Image
rc1.dtb
u-boot.bin
modules-rc1.tgz
```

Exact file names depend on the release, the image name, and `IMAGE_FSTYPES`. Flash a `.wic` image with `bmaptool copy` or `dd`, and double-check the target device before writing.

### Real-Time Linux Configuration

**PREEMPT_RT** is the kernel configuration that makes nearly all kernel code preemptible and runs interrupt handlers as schedulable threads, bounding scheduling latency. Yocto exposes real-time tuning at several levels:

| Level | Mechanism | Example |
| --- | --- | --- |
| Kernel recipe | Select an RT-capable kernel or apply RT patches | `PREFERRED_PROVIDER_virtual/kernel = "linux-yocto-rt"`, where available for your release and kernel version |
| Kernel config | Fragment through `.bbappend` | `CONFIG_PREEMPT_RT=y`, `CONFIG_NO_HZ_FULL=y` |
| Kernel command line | Bootloader or WIC `bootloader --append` (x86 bootloader plugins) | `isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3` |
| Services | systemd directives in the unit file | `CPUSchedulingPolicy=fifo`, `CPUAffinity=2 3`, `LimitMEMLOCK=infinity` |
| Test tooling | Include measurement tools in the image | `rt-tests` (provides `cyclictest`, `hwlatdetect`) |

On boards booted with U-Boot, the command line is set in the boot script or environment (`bootargs`), not in the WIC file. On the same note, `isolcpus=` syntax and modifiers vary by kernel version, so consult the kernel documentation for the one you build.

**Example: Measuring Latency on the Target**

```bash
# Run on the robot, with the real-time application idle or under representative load
cyclictest --mlockall --smp --priority=95 --interval=200 --distance=0 --duration=30m
```

The output reports minimum, average, and maximum latency per CPU. The maximum is the figure that matters for hard deadlines. Treat any single run as a sample, because worst-case latency can show up only after hours of load. Pair it with `stress-ng` or the real workload, and re-measure after every kernel, firmware, or configuration change.

### Robotics Software Stacks

| Need | Typical layer or recipe | Notes |
| --- | --- | --- |
| ROS 2 | `meta-ros` (ROS 2 distribution layers) | Layer branches and supported ROS distributions are tied to Yocto releases. Image recipe names and the `ROS_DISTRO` selection are layer-version dependent, so check the layer's README |
| CAN, SocketCAN | `can-utils`, `libsocketcan` (`meta-oe`) | Interface bring-up is usually handled by a systemd unit or systemd-networkd |
| GPIO, I2C, SPI | `libgpiod`, `i2c-tools` | Prefer the kernel's character-device GPIO interface over legacy sysfs GPIO |
| Time sync | `chrony`, `linuxptp` | Needed for coordinated multi-robot or sensor-fusion timing |
| Messaging | `mosquitto`, DDS implementations | Usually supplied by `meta-oe` or the ROS layer |
| Containers | `meta-virtualization` (`docker`, `podman`) | Allows isolating non-critical applications on a minimal host OS |
| Hardware vendors | `meta-raspberrypi`, `meta-tegra`, `meta-ti`, `meta-xilinx`, `meta-intel`, and similar | Community or vendor BSP layers. Maintenance level varies, so check branch activity |

A common design is a minimal, read-only host image holding the kernel, real-time control stack, and safety logic, with higher-level non-real-time applications (perception, planning) delivered as containers or a separate application image.

### Developer Workflow: devtool and the SDK

#### devtool

`devtool` supports iterative development on top of a Yocto build. It creates a temporary workspace layer and holds sources in a working tree, so you can edit code and rebuild without hand-writing patches.

```bash
devtool add robot-controller https://git.example.com/robot/controller.git
devtool build robot-controller
devtool deploy-target robot-controller root@192.168.7.2   # push to a running board over SSH
devtool modify linux-yocto                                # extract sources for editing
devtool finish robot-controller ../meta-robot-apps        # convert changes into recipe or patches
devtool upgrade <recipe>                                  # move a recipe to a newer upstream version
```

#### Standard and Extensible SDK

An SDK lets application developers cross-compile against the exact sysroot of the target image without running a full Yocto build.

```bash
bitbake robot-image -c populate_sdk        # standard SDK installer
bitbake robot-image -c populate_sdk_ext    # extensible SDK (includes devtool)

# Install and use (installer name and path vary by release and machine)
./tmp/deploy/sdk/<sdk-installer>.sh
. /opt/poky/<version>/environment-setup-cortexa72-poky-linux

$CXX -o robot_ctl robot_ctl.cpp
cmake -DCMAKE_TOOLCHAIN_FILE=$OECORE_NATIVE_SYSROOT/usr/share/cmake/OEToolchainConfig.cmake ..
```

After sourcing the environment script, variables such as `CC`, `CXX`, and `CFLAGS` point at the cross-toolchain. Add `-dev` packages to `TOOLCHAIN_TARGET_TASK` so required libraries and headers appear in the SDK sysroot.

### Caching, Mirrors, and Build Performance

An approximate model of build time with a shared-state cache is:

$$T_{build} \approx (1-h)\,T_{compile} + h\,T_{restore}$$

where $h$ is the fraction of tasks restored from sstate, $T_{compile}$ is the cost of executing tasks, and $T_{restore}$ is the (much smaller) cost of unpacking cached outputs. The model is illustrative, so measure actual hit rates on your own pipeline.

Peak CPU load from parallelism is roughly the product of concurrent BitBake tasks and parallel jobs per task:

$$L_{peak} \approx BB\_NUMBER\_THREADS \times N_{jobs}$$

where $N_{jobs}$ is the count in `PARALLEL_MAKE`. Oversubscribing memory causes swapping or out-of-memory kills during large C++ compiles, so tune both values together.

| Technique | Configuration |
| --- | --- |
| Shared download cache | `DL_DIR` on a persistent volume, shared between builders |
| Shared state cache | `SSTATE_DIR` locally and `SSTATE_MIRRORS = "file://.* https://sstate.example.com/PATH;downloadfilename=PATH"` for a remote cache |
| Source mirror | `SOURCE_MIRROR_URL`, `INHERIT += "own-mirrors"`, and `BB_GENERATE_MIRROR_TARBALLS = "1"` on the builder that populates it |
| Offline builds | `BB_NO_NETWORK = "1"` once sources are mirrored |
| Disk reclamation | `INHERIT += "rm_work"` (with `RM_WORK_EXCLUDE` for recipes you debug) |
| Load control | `BB_PRESSURE_MAX_CPU`, `BB_PRESSURE_MAX_IO`, and related pressure-based limits (kernel PSI required, availability depends on release) |
| Avoid needless rebuilds | Keep `DISTRO_FEATURES` and global flags stable. Changing them invalidates a large part of the cache |

Reproducibility is a goal for OE-Core's package set, supported by the `reproducible_build` class and `SOURCE_DATE_EPOCH`. Third-party layers and some packages may not be bit-for-bit reproducible, so verify by building twice and comparing outputs.

### Multiconfig and Mixed-Criticality Builds

**Multiconfig** lets one BitBake invocation build several configurations (different machines or distros) together. In robotics it is used to build a Linux image and the firmware for a co-processor (for example a Zephyr or bare-metal microcontroller image) in a single build, then include the firmware in the Linux rootfs or update bundle.



```
# conf/local.conf
BBMULTICONFIG = "mcu"

# conf/multiconfig/mcu.conf
MACHINE = "rc1-mcu"
DISTRO = "zephyr"
TMPDIR = "${TOPDIR}/tmp-mcu"
```



```
# In an image or firmware-packaging recipe
do_image[mcdepends] = "mc::mcu:mcu-firmware:do_deploy"
```

Build everything with `bitbake mc:mcu:mcu-firmware robot-image`, or let the `mcdepends` dependency pull it in automatically. Each configuration uses its own `TMPDIR`, so the two builds do not collide. The `mcdepends` syntax and some multiconfig behaviors vary by release.

### Testing and Continuous Integration

#### Layer Management with kas

`kas` is a tool that reads a YAML file listing repositories, layers, machine, distro, and target, then checks out the exact revisions and runs the build. It gives CI and developers an identical, version-controlled build recipe.

```yaml
header:
  version: 14          # set to a header version supported by your kas release

machine: rc1
distro: robot-os
target:
  - robot-image

repos:
  meta-robot-bsp:      # no URL: the repository containing this file
  poky:
    url: https://git.yoctoproject.org/poky
    refspec: scarthgap
    layers:
      meta:
      meta-poky:
  meta-openembedded:
    url: https://git.openembedded.org/meta-openembedded
    refspec: scarthgap
    layers:
      meta-oe:
      meta-python:
      meta-networking:

local_conf_header:
  ci: |
    SSTATE_MIRRORS ?= "file://.* https://sstate.example.com/PATH;downloadfilename=PATH"
    INHERIT += "create-spdx"
```

Run it with `kas build robot.yml` or inside a container with `kas-container build robot.yml`. [Unverified] The `header: version` number accepted by a specific kas release should be confirmed in its documentation, since older releases reject newer schema versions.

#### Automated Testing

| Level | Tool | Notes |
| --- | --- | --- |
| Recipe-level unit tests | `ptest` (package tests) | Enable `ptest` in `DISTRO_FEATURES` and `ptest-pkgs` in `EXTRA_IMAGE_FEATURES`. Runs in the target image |
| Image-level runtime tests | `testimage` class | Boots the image in QEMU (or on real hardware via a configured controller) and runs Python test cases over SSH or serial |
| Metadata self tests | `oe-selftest` | Used to validate the build system and layers themselves |
| Simulation | `runqemu` | Boots images under QEMU for functional tests without hardware |



```
# local.conf
INHERIT += "testimage"
TEST_SUITES = "ping ssh df python"
```

```bash
bitbake robot-image -c testimage
```

QEMU timing is not representative of real hardware. Use it for functional checks, and run latency and hardware-in-the-loop tests on actual boards.

#### Pipeline Sketch

```mermaid
flowchart LR
    A["Commit to layer repos"] --> B["kas build with shared sstate and downloads"]
    B --> C["QEMU testimage and ptest"]
    C --> D["SBOM, licence, and CVE reports"]
    D --> E["Sign artifacts: wic image, update bundle"]
    E --> F["Publish to artifact store"]
    F --> G["Hardware-in-the-loop and latency tests"]
    G --> H["Staged OTA rollout to fleet"]
```

### Security, Licensing, and Compliance

| Concern | Mechanism |
| --- | --- |
| License tracking | Every recipe declares `LICENSE` and `LIC_FILES_CHKSUM`. The build produces license manifests, and `INCOMPATIBLE_LICENSE` can block specific licenses from an image |
| SBOM | `INHERIT += "create-spdx"` generates SPDX documents for packages and images. Newer releases add SPDX 3.0 support, and the class name and output format depend on the release |
| Vulnerability tracking | The `cve-check` class matches recipe versions against NVD data. Newer releases are moving toward separate SBOM-based CVE tooling, so verify the supported approach for your release. Results show known CVEs only and require triage |
| Hardening | Remove debug features, lock the root account, run services as unprivileged users with systemd sandboxing directives, enable `read-only-rootfs`, and disable unneeded `DISTRO_FEATURES` |
| Integrity | Verified boot in the bootloader, plus `dm-verity` on a read-only root filesystem (image class and layer support, such as `meta-security` and `meta-secure-core`, vary by release) |
| Supply-chain pinning | Pin `SRCREV`, use `SRC_URI` checksums for tarballs (`SRC_URI[sha256sum]`), mirror sources, and review layer updates before merging |

A signed kernel does not protect a writable, unverified root filesystem. Verified boot should cover each stage down to the root filesystem.

### Updates and Field Resilience

Yocto itself produces images and package feeds, while update frameworks deliver them to devices. A **dual-bank (A/B) update** keeps two root filesystem slots, writes new software into the inactive one, boots it once, and commits only if the system proves healthy, otherwise the bootloader falls back to the old slot.

| Framework | Layer | Characteristics |
| --- | --- | --- |
| RAUC | `meta-rauc` | Signed bundles, slot-based A/B, integrates with U-Boot and GRUB |
| SWUpdate | `meta-swupdate` | Flexible update descriptors (`sw-description`), supports A/B and single-copy strategies |
| Mender | `meta-mender` | Client and server ecosystem, A/B with automatic rollback |
| OSTree | `meta-updater` | Content-addressed filesystem tree updates |

Integration details (partition layout, bootloader scripts, key handling) differ per framework. Whichever framework you choose, test power loss at every stage of the update and the rollback path on real hardware.

### Debugging Builds

| Task | Command or location |
| --- | --- |
| Show a variable's final value and history | `bitbake -e <recipe> | grep ^VARNAME=` (or `bitbake-getvar VARNAME -r <recipe>`) |
| List tasks | `bitbake -c listtasks <recipe>` |
| View logs | `tmp/work/<arch>/<recipe>/<ver>/temp/log.do_<task>` and `run.do_<task>` (the exact script run) |
| Interactive shell in the build environment | `bitbake <recipe> -c devshell` |
| Force a task to re-run | `bitbake <recipe> -c <task> -f` |
| Clean a recipe | `bitbake -c cleansstate <recipe>` |
| Explore the dependency graph | `bitbake -g robot-image` then `bitbake -g -u taskexp robot-image` (GUI) |
| Why did a task re-run? | `bitbake-diffsigs` or `bitbake-whatchanged` to compare signatures |
| Find which package ships a file | `oe-pkgdata-util find-path /usr/bin/robot_controller` |
| Inspect the installed package list | The `.manifest` file next to the image, or `buildhistory` output |
| Profile build time | `tmp/buildstats/` (the `pybootchartgui` tool can visualize it) |
| Continue past errors | `bitbake -k <target>` |

### Common Pitfalls

| Symptom | Likely cause |
| --- | --- |
| `Nothing PROVIDES '<name>'` | Layer missing from `bblayers.conf`, wrong release branch, or a typo in `DEPENDS` |
| `LAYERSERIES_COMPAT` error at parse | Layer does not declare compatibility with the core release |
| `LIC_FILES_CHKSUM` mismatch | Upstream license file changed, or the checksum is a placeholder |
| QA error `installed-vs-shipped` | Files installed to `${D}` but not claimed by any `FILES:<pkg>` pattern |
| QA error `file-rdeps` or `ldflags` | Missing runtime dependency or improper link flags in a hand-written build |
| Package missing from the image | Added to the wrong variable, `IMAGE_INSTALL +=` used before `inherit core-image`, or recipe name differs from package name |
| Override has no effect | Legacy `_append` syntax on a release that uses `:append`, or a missing leading space inside the appended string |
| Service never starts | `SYSTEMD_AUTO_ENABLE` unset, unit not listed in `SYSTEMD_SERVICE`, or `systemd` not in `DISTRO_FEATURES` |
| Works on the build host but not in the build | Recipe links against host libraries or fetches from the network during `do_compile` (network is expected to be unavailable except during fetch) |
| Whole system rebuilds after a small change | A global variable such as `DISTRO_FEATURES` or `TUNE_FEATURES` changed, invalidating many signatures |
| Out-of-memory or disk-full errors | `PARALLEL_MAKE` too high, or no `rm_work` and insufficient disk |
| Different results on CI and a laptop | Unpinned `SRCREV`, differing layer revisions, or leaked host settings. Manage everything through `kas` and containers |
| Read-only rootfs boots but daemons fail | Daemons write to `/var`, `/etc`, or home directories that are not writable on this image |
| Kernel config option disappears | Missing dependency options, so `kernel_configcheck` reports the mismatch |

**Conclusion**

Yocto turns an embedded Linux system into versioned, reviewable metadata. BitBake parses layered recipes and configuration, builds a task graph, and reuses cached results keyed by task signatures. OE-Core and ecosystem layers supply the software catalog, BSP layers supply the hardware enablement, and product layers define the distro policy, applications, and images. For robotics, that structure carries the real-time kernel configuration, the systemd services with scheduling and affinity settings, the read-only root filesystem, and the A/B update layout through every build in the same, reviewed form. The workflow practices that keep it manageable are pinning all layers and sources, using `kas` and shared caches in CI, testing images in QEMU and on real hardware, generating SBOM and CVE reports, and verifying real-time latency on the target after each change.

**Related Topics**

- BitBake internals: parsing, datastore, task scheduler, and hash server
- Writing custom classes and `PACKAGECONFIG`-driven recipe design
- BSP layer development: bootloader, kernel, and device tree recipes
- `linux-yocto` kernel tooling: `.scc` feature descriptions and config auditing
- U-Boot verified boot and Falcon mode integration in Yocto
- RAUC, SWUpdate, and Mender integration for A/B OTA updates
- `meta-ros` and ROS 2 image design for embedded targets
- Container-based application delivery with `meta-virtualization`
- Secure boot, dm-verity, and TPM-backed measured boot in Yocto
- SBOM generation (SPDX), CVE triage workflows, and license compliance
- Reproducible builds, source mirrors, and offline build infrastructure
- Cross-compilation toolchains, extensible SDK usage, and IDE integration
- Multiconfig builds for heterogeneous (Linux plus RTOS) systems
- Buildroot and Debian-based image generation as alternatives to Yocto