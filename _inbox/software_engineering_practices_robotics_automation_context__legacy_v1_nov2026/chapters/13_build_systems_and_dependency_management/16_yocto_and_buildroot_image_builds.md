## Yocto and Buildroot Image Builds


Embedded Linux build frameworks produce a complete, reproducible root filesystem image (plus kernel, bootloader, and device tree) from source, tailored to specific hardware. Two dominant open-source systems serve this role: the **Yocto Project** (with its reference build system, **OpenEmbedded/BitBake**) and **Buildroot**. Both cross-compile a toolchain, libraries, applications, and system configuration into a flashable image. They differ in philosophy: Yocto is a layered, metadata-driven, package-feed-capable distribution builder; Buildroot is a simpler, Kconfig/Makefile-based image generator.

In robotics and automation, these tools are used to build controller images for industrial PCs, single-board computers (Raspberry Pi, NVIDIA Jetson via vendor layers, NXP i.MX, TI Sitara, Rockchip), motor-control gateways, and safety-adjacent appliances. Typical requirements include a minimal attack surface, deterministic boot time, real-time kernel options (PREEMPT_RT), read-only root filesystems, A/B over-the-air updates, long-term support, and license and SBOM compliance.

Version numbers, release names, variable names, and defaults change between releases (particularly in Yocto, where syntax changed notably around the 3.4/4.0 series, such as the override separator moving from `_` to `:`). Verify specifics against the documentation for the release you use.

### Concepts and Terminology

**Key Points**

- **Cross-compilation**: building on a host (for example x86_64) for a different target architecture (for example aarch64, armv7).
- **Toolchain**: cross compiler, binutils, C library (glibc, musl, or uClibc-ng), and kernel headers.
- **Root filesystem (rootfs)**: the directory tree that becomes the target's `/`.
- **Image**: a deployable artifact (`.wic`, `.sdcard`, `.ext4`, `.squashfs`, `.tar`, `.itb`) containing the partitioned or packed rootfs and possibly kernel and bootloader.
- **Board Support Package (BSP)**: bootloader, kernel, device tree, and drivers for specific hardware.
- **Reproducibility**: same inputs produce the same outputs; strongly affected by pinned sources, fixed timestamps, and hermetic download mirrors.
- **Sysroot**: the target-architecture headers and libraries used at compile time.

### Yocto Project Architecture

Yocto is a collection of projects: **Poky** (reference distribution, containing BitBake, OpenEmbedded-Core, and `meta-poky`), **BitBake** (task executor and dependency scheduler), **OpenEmbedded-Core** (`meta` layer with base recipes), and additional layers supplied by vendors and the community.

```mermaid
flowchart TD
    A[Layers<br/>meta, meta-oe, meta-BSP, meta-company] --> B[BitBake Parser<br/>recipes .bb .bbappend .bbclass .conf]
    C[Configuration<br/>local.conf, bblayers.conf, distro, machine] --> B
    B --> D[Task Dependency Graph]
    D --> E[Fetch → Unpack → Patch]
    E --> F[Configure → Compile → Install]
    F --> G[Package<br/>rpm / deb / ipk]
    G --> H[Package Feed / sstate-cache]
    H --> I[Rootfs Assembly<br/>do_rootfs]
    I --> J[Image Creation<br/>do_image_*]
    J --> K[Deploy Directory<br/>images, SDK, licenses, SPDX]
```

#### Core Building Blocks

| Element | Purpose |
| --- | --- |
| **Recipe** (`.bb`) | Describes how to fetch, configure, build, and package one piece of software |
| **Append** (`.bbappend`) | Modifies an existing recipe from another layer without copying it |
| **Class** (`.bbclass`) | Reusable build logic (`cmake`, `autotools`, `systemd`, `useradd`) |
| **Layer** (`meta-*`) | A directory of recipes, classes, and configuration with a `conf/layer.conf` |
| **Machine** (`conf/machine/*.conf`) | Describes target hardware (architecture, kernel, bootloader, image types) |
| **Distro** (`conf/distro/*.conf`) | Policy: init system, C library, features, package format |
| **Image recipe** | A recipe whose output is a rootfs image, defining installed packages |
| **Package group** | A recipe grouping related packages for inclusion in images |
| **sstate-cache** | Shared state cache of task outputs, enabling incremental and shared builds |
| **DL_DIR** | Directory holding downloaded source tarballs and git clones |

#### Standard Layer Stack

```text
meta-mycompany-robot/        # product-specific: image, distro, app recipes
meta-mycompany-bsp/          # your machine definition and kernel customizations
meta-vendor-bsp/             # SoC or board vendor layer
meta-ros/ (meta-ros2-*)      # ROS / ROS 2 recipes
meta-openembedded/           # meta-oe, meta-python, meta-networking, ...
meta-security/               # hardening and security tools (optional)
meta-rauc / meta-mender      # OTA update integration (optional)
poky/meta, meta-poky         # OpenEmbedded-Core, reference distro
```

Higher-priority layers (set with `BBFILE_PRIORITY`) override lower ones. Layer compatibility is declared with `LAYERSERIES_COMPAT_<layer>`, which restricts a layer to particular Yocto release series.

### Setting Up a Yocto Build

#### Host Requirements

A Linux host with substantial disk (often 100 GB or more for a full build), RAM, and CPU cores is advisable. Install the distribution-specific packages listed in the Yocto documentation for your release (for example `gawk wget git diffstat unzip texinfo gcc build-essential chrpath socat cpio python3 python3-pip xz-utils zstd liblz4-tool`). For reproducible CI, build inside a container using the Yocto-supported base image.

#### Fetching Layers

```bash
mkdir -p ~/yocto && cd ~/yocto
git clone -b scarthgap git://git.yoctoproject.org/poky
git clone -b scarthgap git://git.openembedded.org/meta-openembedded
git clone -b scarthgap https://github.com/example/meta-vendor-bsp.git
git clone https://git.example.org/robotics/meta-mycompany-robot.git

source poky/oe-init-build-env build     # creates and enters ./build
bitbake-layers add-layer ../meta-openembedded/meta-oe
bitbake-layers add-layer ../meta-openembedded/meta-python
bitbake-layers add-layer ../meta-vendor-bsp
bitbake-layers add-layer ../meta-mycompany-robot
bitbake-layers show-layers
```

Release codenames (`scarthgap`, `styhead`, and so on) are examples; choose a Long-Term Support release for products that need multi-year maintenance, and verify current support status.

For team reproducibility, manage layer revisions with `kas`, `repo` (Google's tool), or `git submodules` instead of ad hoc clones.

#### kas Example (Declarative Build Definition)

```yaml
# kas-robot.yml
header:
  version: 14

machine: mycompany-robot-cm
distro: mycompany-distro
target: mycompany-robot-image

repos:
  meta-mycompany-robot:
  poky:
    url: https://git.yoctoproject.org/poky
    branch: scarthgap
    layers:
      meta:
      meta-poky:
  meta-openembedded:
    url: https://git.openembedded.org/meta-openembedded
    branch: scarthgap
    layers:
      meta-oe:
      meta-python:

local_conf_header:
  base: |
    PACKAGE_CLASSES = "package_ipk"
    INHERIT += "create-spdx"
    DL_DIR ?= "/srv/yocto/downloads"
    SSTATE_DIR ?= "/srv/yocto/sstate"
```

```bash
pip install kas
kas build kas-robot.yml
kas shell kas-robot.yml       # interactive environment for debugging
```

`kas` schema version numbers and options evolve; check its documentation.

#### Core Configuration (`conf/local.conf`)

```bitbake
MACHINE ?= "mycompany-robot-cm"
DISTRO ?= "mycompany-distro"

# Parallelism
BB_NUMBER_THREADS ?= "${@oe.utils.cpu_count()}"
PARALLEL_MAKE ?= "-j ${@oe.utils.cpu_count()}"

# Cache locations (shareable across builds and CI runners)
DL_DIR ?= "${TOPDIR}/../downloads"
SSTATE_DIR ?= "${TOPDIR}/../sstate-cache"

# Package format
PACKAGE_CLASSES ?= "package_ipk"

# Development conveniences (remove for production)
EXTRA_IMAGE_FEATURES ?= "debug-tweaks"
```

`debug-tweaks` enables empty root passwords and similar conveniences and must not ship in production images.

### Writing Yocto Metadata

#### A Recipe for a C++ Application

```bitbake
# meta-mycompany-robot/recipes-apps/motion-daemon/motion-daemon_1.4.2.bb
SUMMARY = "Motion control daemon"
DESCRIPTION = "Real-time motion controller exposing a local API"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=<checksum>"

SRC_URI = "git://git.example.org/robotics/motion-daemon.git;protocol=https;branch=main \
           file://motion-daemon.service \
           file://motion.conf"
SRCREV = "0123456789abcdef0123456789abcdef01234567"

S = "${WORKDIR}/git"

DEPENDS = "boost yaml-cpp"
RDEPENDS:${PN} = "libstdc++"

inherit cmake systemd

EXTRA_OECMAKE = "-DBUILD_TESTING=OFF"

SYSTEMD_SERVICE:${PN} = "motion-daemon.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install:append() {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/motion-daemon.service ${D}${systemd_system_unitdir}/
    install -d ${D}${sysconfdir}/motion
    install -m 0644 ${WORKDIR}/motion.conf ${D}${sysconfdir}/motion/
}

FILES:${PN} += "${sysconfdir}/motion"
```

Key concepts illustrated:

- **`DEPENDS`** lists build-time dependencies (installed into the recipe's sysroot); **`RDEPENDS`** lists runtime dependencies (installed in the image).
- **`SRCREV`** pins a git commit for reproducibility; using `${AUTOREV}` defeats reproducibility and should be avoided in release builds.
- **`LIC_FILES_CHKSUM`** forces the build to notice when license text changes.
- **`D`** is the installation destination staging directory; **`WORKDIR`**, **`S`** (source), and **`B`** (build) define the working paths.
- Override syntax: `RDEPENDS:${PN}` (colon) is used in recent releases; older releases use `RDEPENDS_${PN}`. Verify for your release.

#### A Python Package Recipe

```bitbake
SUMMARY = "Robot kinematics library"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=<checksum>"

SRC_URI[sha256sum] = "<sha256>"
PYPI_PACKAGE = "robotkit"

inherit pypi python_setuptools_build_meta

RDEPENDS:${PN} += "python3-numpy python3-pyserial"
```

Recipes for common PyPI packages are often already available in `meta-python`; search with `bitbake-layers show-recipes` or the OpenEmbedded Layer Index before writing one.

#### Modifying Existing Recipes with `.bbappend`

```bitbake
# meta-mycompany-robot/recipes-connectivity/openssh/openssh_%.bbappend
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += "file://sshd_config"

do_install:append() {
    install -m 0600 ${WORKDIR}/sshd_config ${D}${sysconfdir}/ssh/sshd_config
}
```

The `%` wildcard matches any version, so the append survives version upgrades of the base recipe.

#### An Image Recipe

```bitbake
# meta-mycompany-robot/recipes-core/images/mycompany-robot-image.bb
SUMMARY = "Production robot controller image"
LICENSE = "MIT"

inherit core-image

IMAGE_FEATURES += "ssh-server-openssh read-only-rootfs"
IMAGE_INSTALL:append = " \
    motion-daemon \
    python3-robotkit \
    ros-core \
    chrony \
    packagegroup-core-boot \
"

IMAGE_FSTYPES = "wic.bz2 wic.bmap"
WKS_FILE = "mycompany-ab-layout.wks"

# Reproducibility and hygiene
IMAGE_LINGUAS = ""
IMAGE_ROOTFS_EXTRA_SPACE = "0"

inherit extrausers
EXTRA_USERS_PARAMS = "usermod -p '<hashed-password>' root;"
```

Notes:

- `IMAGE_INSTALL` selects packages, `IMAGE_FEATURES` toggles feature bundles such as `read-only-rootfs`.
- `IMAGE_FSTYPES` selects output formats; `wic` creates partitioned disk images from a `.wks` layout file.
- Do not hard-code secrets in recipes; supply credentials via a provisioning step or an update-time secret mechanism.

#### Machine Configuration

```bitbake
# meta-mycompany-bsp/conf/machine/mycompany-robot-cm.conf
#@TYPE: Machine
#@NAME: MyCompany Robot Compute Module
require conf/machine/include/arm/armv8a/tune-cortexa53.inc

SERIAL_CONSOLES = "115200;ttyS0"
KERNEL_IMAGETYPE = "Image"
KERNEL_DEVICETREE = "vendor/mycompany-robot-cm.dtb"
PREFERRED_PROVIDER_virtual/kernel = "linux-mycompany"
PREFERRED_PROVIDER_virtual/bootloader = "u-boot-mycompany"
MACHINE_FEATURES = "usbhost ext2 can"
IMAGE_FSTYPES ?= "wic"
```

`PREFERRED_PROVIDER_*` variable syntax also varies by release (newer releases use a colon form for some overrides but not for this one; check documentation).

#### Custom Distro Configuration

```bitbake
# meta-mycompany-robot/conf/distro/mycompany-distro.conf
require conf/distro/poky.conf
DISTRO = "mycompany-distro"
DISTRO_NAME = "MyCompany Robot OS"
DISTRO_VERSION = "2026.09"

DISTRO_FEATURES:append = " systemd usrmerge"
DISTRO_FEATURES_BACKFILL_CONSIDERED = "sysvinit"
VIRTUAL-RUNTIME_init_manager = "systemd"
INIT_MANAGER = "systemd"
```

#### Wic Partition Layout for A/B Updates

```text
# mycompany-ab-layout.wks
part /boot   --source bootimg-partition --fstype=vfat --label boot   --size 64M  --active
part /       --source rootfs            --fstype=ext4 --label rootA  --size 1024M --align 4096
part /rootB  --fstype=ext4 --label rootB --size 1024M --align 4096
part /data   --fstype=ext4 --label data  --size 512M  --align 4096
bootloader --ptable gpt
```

Real A/B update layouts are typically produced by an integration layer such as `meta-rauc` or `meta-mender`, which adds its own partition conventions and bootloader scripts; treat the file above as an illustration of the mechanism.

### Running and Debugging Yocto Builds

```bash
bitbake mycompany-robot-image            # build the image
bitbake -c cleansstate motion-daemon     # discard cached state for a recipe
bitbake -e motion-daemon | grep ^SRC_URI # inspect fully expanded variables
bitbake -c devshell motion-daemon        # shell in the recipe's build environment
bitbake -g mycompany-robot-image         # emit dependency graph files
bitbake-layers show-appends
bitbake-layers show-overlayed
oe-pkgdata-util find-path /usr/bin/motiond   # which package owns a file
buildhistory-diff                        # compare images across builds (if enabled)
runqemu qemuarm64 nographic              # boot in QEMU (for qemu machines)
devtool modify motion-daemon             # check out source for iterative editing
devtool build motion-daemon
devtool finish motion-daemon meta-mycompany-robot
```

Output locations:

```text
build/tmp/deploy/images/<machine>/   # images, kernel, dtb, bootloader
build/tmp/deploy/licenses/           # license manifests
build/tmp/deploy/spdx/               # SPDX output when create-spdx is inherited
build/tmp/work/<arch>/<recipe>/<ver>/temp/log.do_compile   # task logs
```

**Key Points**

- Task logs (`log.do_*` and `run.do_*`) in each recipe's `temp/` directory are the first stop for build failures.
- `devtool` streamlines workflows for modifying or adding recipes and generating patches.
- Enable `buildhistory` to track package, file, and size changes between builds, which supports regression review.

### Buildroot Architecture

Buildroot generates a cross-compilation toolchain, a root filesystem, a kernel image, and a bootloader image using a Kconfig configuration interface (the same used by the Linux kernel) and GNU Make. Its design goals are simplicity, small images, and fast, understandable builds. Unlike Yocto, it has no native runtime package manager and produces a monolithic rootfs; any update is a whole-image replacement (or a custom overlay strategy).

```mermaid
flowchart TD
    A[defconfig<br/>board or product configuration] --> B[make menuconfig / olddefconfig<br/>.config]
    B --> C[Toolchain<br/>internal, or external prebuilt]
    C --> D[Packages<br/>package/*.mk + Config.in]
    D --> E[Target Staging<br/>output/target and output/staging]
    E --> F[Rootfs Overlays and Post-Build Scripts]
    F --> G[Filesystem Images<br/>ext4, squashfs, cpio, ubifs]
    G --> H[Post-Image Scripts<br/>genimage / sdcard.img]
    H --> I[output/images]
```

#### Directory Layout

```text
buildroot/
├── Config.in          # top-level configuration options
├── Makefile
├── package/           # package definitions (Config.in + .mk + .hash)
├── board/             # board-specific files (overlays, scripts)
├── configs/           # in-tree defconfigs (for example raspberrypi4_64_defconfig)
├── support/           # scripts and helpers
├── toolchain/
└── output/            # build results (or a custom O= directory)
    ├── build/         # per-package source and build trees
    ├── host/          # host tools and cross toolchain
    ├── staging/       # symlink to the toolchain sysroot
    ├── target/        # the root filesystem contents
    └── images/        # final images
```

### Using Buildroot

```bash
git clone https://gitlab.com/buildroot.org/buildroot.git
cd buildroot
git checkout 2024.02.x           # use a release branch/tag; LTS branches are typically annual

make raspberrypi4_64_defconfig   # start from a board defconfig
make menuconfig                  # adjust: toolchain, kernel, packages, filesystem
make -j"$(nproc)"                # build everything

make savedefconfig               # write minimal defconfig for version control
make linux-menuconfig            # tweak kernel configuration
make busybox-menuconfig
make <pkg>-rebuild               # rebuild one package
make <pkg>-dirclean              # remove a package's build directory
make graph-depends               # dependency graph (needs graphviz)
make legal-info                  # collect licenses and sources
```

Results appear in `output/images/` (for example `sdcard.img`, `Image`, `rootfs.ext4`). Use `make -j` with an appropriate job count; Buildroot's top-level builds packages serially by default, with parallelism inside each package. A "per-package directories" option (`BR2_PER_PACKAGE_DIRECTORIES`) enables top-level parallel builds.

#### Out-of-Tree Customization with `BR2_EXTERNAL`

Keep product customizations outside the Buildroot source tree so upgrades remain simple.

```text
br2-external-robot/
├── external.desc              # name: ROBOT
├── external.mk
├── Config.in
├── configs/
│   └── robot_cm_defconfig
├── board/mycompany/robot-cm/
│   ├── overlay/               # files copied onto rootfs
│   ├── linux.fragment         # kernel config fragment
│   ├── genimage.cfg
│   ├── post-build.sh
│   └── post-image.sh
└── package/
    └── motion-daemon/
        ├── Config.in
        ├── motion-daemon.mk
        ├── motion-daemon.hash
        └── S90motion-daemon    # init script
```

```bash
make BR2_EXTERNAL=../br2-external-robot O=../out-robot robot_cm_defconfig
make O=../out-robot -j"$(nproc)"
```

`external.desc`:

```text
name: ROBOT
desc: Robot controller customizations
```

Inside the external tree, `$(BR2_EXTERNAL_ROBOT_PATH)` resolves to its location.

#### A Buildroot Package

`package/motion-daemon/Config.in`:

```text
config BR2_PACKAGE_MOTION_DAEMON
	bool "motion-daemon"
	depends on BR2_INSTALL_LIBSTDCPP
	select BR2_PACKAGE_BOOST
	select BR2_PACKAGE_BOOST_SYSTEM
	help
	  Real-time motion control daemon.

comment "motion-daemon needs a toolchain w/ C++"
	depends on !BR2_INSTALL_LIBSTDCPP
```

`package/motion-daemon/motion-daemon.mk`:

```makefile
MOTION_DAEMON_VERSION = 1.4.2
MOTION_DAEMON_SITE = https://git.example.org/robotics/motion-daemon/archive
MOTION_DAEMON_SOURCE = v$(MOTION_DAEMON_VERSION).tar.gz
MOTION_DAEMON_LICENSE = Apache-2.0
MOTION_DAEMON_LICENSE_FILES = LICENSE
MOTION_DAEMON_DEPENDENCIES = boost

MOTION_DAEMON_CONF_OPTS = -DBUILD_TESTING=OFF

define MOTION_DAEMON_INSTALL_INIT_SYSV
	$(INSTALL) -D -m 0755 $(MOTION_DAEMON_PKGDIR)/S90motion-daemon \
		$(TARGET_DIR)/etc/init.d/S90motion-daemon
endef

$(eval $(cmake-package))
```

The package's `.hash` file records SHA-256 digests of downloaded archives and license files, which Buildroot verifies to guard against tampering.

```text
# motion-daemon.hash
sha256  <archive-sha256>  v1.4.2.tar.gz
sha256  <license-sha256>  LICENSE
```

Buildroot supplies infrastructure macros for common build systems: `$(generic-package)`, `$(autotools-package)`, `$(cmake-package)`, `$(meson-package)`, `$(python-package)`, `$(golang-package)`, `$(cargo-package)`, and `$(kconfig-package)`.

#### Post-Build and Post-Image Scripts

```bash
#!/bin/sh
# board/mycompany/robot-cm/post-build.sh -- receives $TARGET_DIR as $1
set -e
TARGET_DIR="$1"
echo "ROBOT_RELEASE=2026.09" > "${TARGET_DIR}/etc/robot-release"
```

```bash
#!/bin/sh
# board/mycompany/robot-cm/post-image.sh -- receives $BINARIES_DIR as $1
set -e
support/scripts/genimage.sh -c "${BR2_EXTERNAL_ROBOT_PATH}/board/mycompany/robot-cm/genimage.cfg"
```

Scripts are wired via `BR2_ROOTFS_POST_BUILD_SCRIPT` and `BR2_ROOTFS_POST_IMAGE_SCRIPT` in the configuration.

### Comparing Yocto and Buildroot

| Criterion | Yocto / OpenEmbedded | Buildroot |
| --- | --- | --- |
| Configuration model | BitBake metadata, layers, variables | Kconfig, Makefiles |
| Learning curve | Steeper | Gentler |
| Build time (clean) | Long (hours for full builds) | Shorter (often tens of minutes to a couple of hours) |
| Incremental builds | Strong (sstate-cache, task hashing) | Limited (package-level rebuild; broad config changes often need a full rebuild) |
| Package management on target | Optional (`rpm`, `deb`, `ipk` feeds) | None built-in |
| Number of available recipes | Very large ecosystem (meta-oe, vendor BSP layers, meta-ros) | Smaller, curated in-tree set |
| Vendor BSP support | Broad; most SoC vendors ship Yocto layers | Good for common boards; vendor SDKs frequently target Yocto first |
| SDK generation | `populate_sdk` produces installable cross SDK | External toolchain or `make sdk` |
| Update ecosystem | RAUC, Mender, SWUpdate, OSTree integrations | RAUC, Mender, SWUpdate via packages/scripts |
| Reproducibility support | Strong tooling (hash equivalence, reproducible-build classes) | Reproducible builds supported by configuration option |
| SBOM / license | `create-spdx`, license manifests | `make legal-info`, SBOM generation in recent releases (verify) |
| Multiple images / variants | First-class (multiconfig, multiple images per build) | One configuration per output directory |
| Typical fit | Product families, long-lived platforms, ROS 2 images, many packages | Small appliances, minimal images, single-purpose devices |

**Key Points**

- Choose Yocto when the product needs many packages, multiple machines, a package feed, vendor BSP layers, or ROS 2 via `meta-ros`.
- Choose Buildroot when the image is small and simple, the team wants fast comprehension, and the vendor provides a Buildroot-compatible BSP.
- Both can be used for real-time systems; real-time behavior depends on the kernel configuration (PREEMPT_RT patches or mainline RT support) and system design rather than on the build system.

### Robotics Specifics

#### ROS 2 on Yocto

The `meta-ros` layers (from the `ros/meta-ros` repository) provide recipes generated from the ROS distribution index (using `superflore`). Typical use:

```bitbake
# In an image recipe
inherit ros_distro_humble        # or the distro matching your meta-ros branch
IMAGE_INSTALL:append = " ros-core ros2launch ros-base my-robot-nodes"
```

Guidance:

- Select the `meta-ros` branch that matches both your Yocto release and your ROS distribution; the pairing is constrained and version-specific [verify current compatibility matrix].
- Add your own ROS packages as recipes that `inherit ros_ament_cmake` (or the class appropriate to the build type).
- Compile-time rosdep keys must map to Yocto recipes, which `meta-ros` handles through generated mappings; custom system dependencies require an appended mapping.

#### ROS 2 on Buildroot

Buildroot has no official comprehensive ROS 2 package set in-tree. Common approaches: (1) cross-compile a ROS 2 workspace with `colcon` using the Buildroot toolchain and install the result via a rootfs overlay or custom package, (2) maintain a `BR2_EXTERNAL` package that invokes `colcon`, or (3) use Yocto when ROS 2 breadth is needed. Approach (1) and (2) require careful handling of the Python and DDS dependencies [Inference: effort depends on the ROS 2 subset required].

#### Real-Time and Determinism

- Enable a PREEMPT_RT kernel via a kernel recipe or fragment (Yocto: `linux-yocto-rt` or a vendor RT kernel; Buildroot: custom kernel with a config fragment).
- Isolate CPUs (`isolcpus`, `nohz_full`, `rcu_nocbs`) via kernel command line in the bootloader configuration.
- Minimize services and enable `read-only-rootfs` with a separate writable data partition to protect against corruption from power loss.

#### Hardware Interface Support

Enable in the kernel configuration and image: SocketCAN (`CAN`, `CAN_RAW`, controller drivers), EtherCAT master (for example IgH EtherCAT master or SOEM as a userspace library), serial/UART, SPI/I2C, GPIO character device, and industrial Ethernet. Deliver `can-utils`, `ethtool`, and `iproute2` tooling in development images only.

### Reproducibility, Caching, and CI

#### Yocto Caching

```bitbake
# Shared caches and mirrors
SSTATE_MIRRORS ?= "file://.* https://sstate.example.org/PATH;downloadfilename=PATH"
SOURCE_MIRROR_URL ?= "https://downloads.example.org/"
INHERIT += "own-mirrors"
BB_GENERATE_MIRROR_TARBALLS = "1"

# Enforce that all builds use pinned, mirrored sources
BB_NO_NETWORK = "1"          # after priming DL_DIR (the build fails if a fetch would be needed)
```

- **sstate-cache** allows CI runners to skip tasks whose input hashes are unchanged; sharing it across runners can dramatically cut build times.
- **Hash equivalence** (`BB_HASHSERVE`) lets BitBake reuse outputs when a change does not alter the actual task output.
- Reproducible builds: Yocto includes classes and testing (`reproducible_build`, `oe-selftest -r reproducible`) that aim for bit-identical package output; success varies by recipe [Unverified for any specific image without testing].

#### Buildroot Caching

```bash
# Shared download directory
export BR2_DL_DIR=/srv/buildroot/dl
# Compiler cache
# In config: BR2_CCACHE=y, BR2_CCACHE_DIR="/srv/buildroot/ccache"
```

Reproducible output in Buildroot is enabled with `BR2_REPRODUCIBLE=y`, which sets timestamps and related variables from a fixed epoch.

#### CI Pipeline

```mermaid
flowchart LR
    A[Commit or Tag] --> B[Fetch layers pinned via kas / repo / submodules]
    B --> C[Build in container<br/>with shared sstate + downloads]
    C --> D[Run image tests<br/>QEMU or hardware-in-the-loop]
    D --> E[Generate SBOM, license manifest, CVE report]
    E --> F[Sign image and update bundle]
    F --> G[Publish artifacts and update channel]
    G --> H[OTA rollout to fleet<br/>staged / canary]
```

Example GitLab CI job:

```yaml
build-image:
  image: registry.example.org/ci/yocto-builder:scarthgap
  variables:
    SSTATE_DIR: /cache/sstate
    DL_DIR: /cache/downloads
  script:
    - kas build kas-robot.yml
    - ls -lh build/tmp/deploy/images/mycompany-robot-cm/
  artifacts:
    paths:
      - build/tmp/deploy/images/mycompany-robot-cm/*.wic.bz2
      - build/tmp/deploy/spdx/
    expire_in: 30 days
  cache:
    key: yocto-cache
    paths:
      - /cache/
```

Runner cache paths and `cache:` semantics depend on your CI system's configuration; the paths above are illustrative.

### Testing Images

- **Yocto `ptest`**: recipes can install package test suites (`PTEST_ENABLED`, `ptest-runner`) that run on the target.
- **Yocto `testimage`**: `INHERIT += "testimage"` with `TEST_TARGET` (`qemu` or `simpleremote`) runs automated tests against the built image; `bitbake -c testimage <image>`.
- **Buildroot**: `support/testing` contains a test framework driven by Python and QEMU (`./support/testing/run-tests`).
- **QEMU** targets validate userspace and service startup for ARM/AArch64/x86 machines before hardware testing.
- **Hardware-in-the-loop (HIL)**: use board farms (for example LAVA, labgrid) to flash images and run integration tests over serial, network, and power control.
- Test the **update path** (old image to new image and rollback), not just fresh-flash behavior.

### Security and Compliance

**Key Points**

- **Least privilege**: remove compilers, package managers, shells, and debug tools from production images; use `IMAGE_FEATURES` and package selection to enforce this in Yocto, and package selection in Buildroot.
- **Hardening**: enable stack protection, position-independent executables, `_FORTIFY_SOURCE`, and RELRO through the toolchain and distro settings (Yocto's `security_flags.inc` from Poky; Buildroot's `BR2_RELRO_*`, `BR2_SSP_*`, and `BR2_FORTIFY_SOURCE_*` options).
- **Secure boot and verified boot**: chain from ROM to bootloader (U-Boot verified boot with FIT images) to kernel and rootfs (dm-verity). Requirements depend on the SoC.
- **CVE tracking**: Yocto's `cve-check` class and Buildroot's `make pkg-stats` report known CVEs against included versions. Results depend on NVD data quality and CPE mapping and should be triaged rather than trusted blindly.
- **SBOM**: Yocto's `create-spdx` class and Buildroot's legal-info and SBOM facilities (verify availability in your release) produce inventories per build.
- **License compliance**: Yocto's `LICENSE` and `COPYLEFT_*` machinery and Buildroot's `make legal-info` collect license texts and corresponding sources; copyleft components (GPL) impose source-offer obligations that require legal review. This is technical background, not legal advice.
- **Secrets**: keep keys and credentials out of layers and recipes; inject them during signing or provisioning.

### Over-the-Air Updates

| Solution | Model | Notes |
| --- | --- | --- |
| **RAUC** | A/B rootfs bundles, signed | Integrates with `meta-rauc`; works with U-Boot and GRUB |
| **Mender** | A/B with server, client daemon | Hosted or self-hosted; `meta-mender` integration |
| **SWUpdate** | Flexible, image and file updates | Works in Yocto and Buildroot |
| **OSTree** | Content-addressed file trees | Used via `meta-updater` (Uptane/aktualizr) |
| **A/B via bootloader counters** | Custom | Requires careful rollback logic and bootloader scripting |

Principles: sign update bundles, verify on-device, keep a known-good slot, use bootloader-level boot counters for automatic rollback, and keep the data partition separate from the rootfs.

### Common Pitfalls

- **Untracked layer revisions**: floating branches produce non-repeatable builds; pin commits with `kas`, `repo`, or submodules.
- **`AUTOREV` and unpinned `SRC_URI`** in release builds break reproducibility.
- **Layer and release mismatches**: a layer whose `LAYERSERIES_COMPAT` does not include your Yocto release fails to parse or behaves unpredictably.
- **Old syntax on new releases**: `_` overrides on releases that expect `:` cause silent misbehavior or parse errors.
- **Insufficient disk or RAM**: Yocto builds fail cryptically when storage or memory runs out; monitor with `BB_DISKMON_DIRS`.
- **Editing files in `tmp/work`**: changes are lost on rebuild; use `devtool` or patches in a layer.
- **Forgetting `LIC_FILES_CHKSUM` updates** when upstream changes license text.
- **Buildroot partial rebuilds**: changing toolchain or global options without a full clean (`make clean`) leaves inconsistent output.
- **Development features in production**: `debug-tweaks`, `tools-debug`, open serial consoles, and default passwords.
- **Ignoring kernel configuration drift**: manage kernel changes as config fragments checked into your layer or external tree rather than ad hoc `menuconfig` edits.
- **Host contamination**: builds that depend on host-installed libraries or tools fail elsewhere; build in a container and rely on Yocto's/Buildroot's own host tools.
- **No update-path testing**: images that flash correctly but cannot update in the field are common failures.

### Conclusion

Yocto and Buildroot solve the same fundamental problem, turning source code and configuration into a bootable device image, with different trade-offs. Yocto offers a layered, cache-rich, ecosystem-supported framework suited to product families, long-lived platforms, vendor BSPs, and ROS 2 deployments. Buildroot offers a compact, quickly understood system suited to minimal, single-purpose appliances. In both, robust robotics practice means pinning all inputs, keeping product logic in out-of-tree layers or `BR2_EXTERNAL` trees, building in containers with shared caches, generating SBOM and license artifacts, hardening the runtime, testing on QEMU and real hardware, and pairing images with a signed, rollback-capable update mechanism.

**Next Steps**

- Build `core-image-minimal` for `qemuarm64` with Yocto and boot it under `runqemu` to internalize the fetch, compile, package, and image flow.
- Create a product layer with a custom distro, machine, image recipe, and an application recipe, then manage layer revisions with `kas`.
- Build a Buildroot image using `BR2_EXTERNAL` with a custom package, a rootfs overlay, and a `genimage` SD card layout.
- Add A/B updates with RAUC or Mender and test forced-failure rollback.
- Enable `create-spdx`, `cve-check`, and license manifest generation in CI, and archive the outputs with each release.

**Related Topics**

- BitBake syntax, variable overrides, and the task execution model
- Kernel recipes, config fragments, and device tree management
- U-Boot configuration, verified boot, and FIT images
- PREEMPT_RT and real-time tuning for control loops
- `meta-ros` and `superflore` for ROS 2 on Yocto
- Yocto SDK and eSDK generation for application developers
- RAUC, Mender, SWUpdate, and OSTree update frameworks
- dm-verity, dm-crypt, and read-only root filesystem design
- Hardware-in-the-loop test farms (LAVA, labgrid)
- SBOM generation and supply-chain attestation for embedded images
- Nix and Bazel as alternative hermetic build approaches
- Debian-based image builders (`debos`, `mkosi`, `ubuntu-image`) as alternatives