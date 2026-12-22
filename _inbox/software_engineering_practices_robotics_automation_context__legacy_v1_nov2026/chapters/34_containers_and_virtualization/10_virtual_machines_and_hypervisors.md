## Virtual Machines and Hypervisors


### Overview

A **virtual machine (VM)** is a software-defined computer: a guest operating system runs on virtualized CPUs, memory, storage, and devices that are presented by a layer of software or firmware. A **hypervisor**, also called a **virtual machine monitor (VMM)**, creates VMs, schedules their virtual CPUs onto physical CPUs, isolates their memory, and mediates their access to hardware.

A VM has its own kernel. A container (an isolated process group that shares the host kernel through namespaces and cgroups) does not. This gives VMs a stronger isolation boundary and the freedom to run a different OS per workload, at the cost of more memory, slower startup, and more tuning for latency-sensitive tasks.

Virtualization appears in robotics and automation engineering in several places:

- **Development and CI**: reproducible build and test machines for several Ubuntu and ROS 2 distribution combinations.
- **Simulation**: farms of simulator VMs, often with GPU access.
- **Hardware-in-the-loop (HIL) and software-in-the-loop (SIL) testing**: software stacks connected to real or simulated buses and sensors.
- **Embedded mixed-criticality systems**: a real-time or safety-certified partition and a general-purpose Linux partition sharing one system-on-chip (SoC).
- **Legacy and vendor tooling**: Windows-only configuration utilities for PLCs, drives, or robot arms.
- **Security isolation**: separating untrusted or third-party software from motion-critical software.
- **Cross-architecture testing**: running arm64 images on amd64 workstations through emulation.

**Key Points**

- Hardware-assisted virtualization (Intel VT-x, AMD-V, ARM EL2, RISC-V H-extension) lets guest code run natively on the CPU, with the hypervisor regaining control only on specific events called **VM exits**.
- Memory is virtualized with two-stage address translation (EPT/NPT on x86, stage-2 on ARM), and DMA is confined with an IOMMU.
- I/O strategy dominates both performance and determinism: emulated devices are slow but compatible, **virtio** paravirtual devices are fast and portable, and **PCIe passthrough** (VFIO) gives near-native access to a dedicated device.
- KVM turns the Linux kernel into a hypervisor. QEMU supplies device models, and libvirt provides management. This stack is the most common open-source choice for robotics development infrastructure.
- Standard virtualization is not hard real-time. Predictable latency requires pinned CPUs, a real-time-capable host and guest, device passthrough, and measurement. Safety-critical systems often use static-partitioning hypervisors instead.
- A VM boundary reduces risk but is not absolute. Device models, side channels, and passthrough devices all widen the attack surface.

### Core Concepts

| Term | Meaning |
| --- | --- |
| **Host** | The physical machine, and the OS or hypervisor that controls it |
| **Guest** | The OS (and its applications) running inside a VM |
| **VMM / hypervisor** | Software that creates and runs VMs and enforces isolation |
| **vCPU** | A virtual CPU, scheduled by the host as a thread or a dedicated resource |
| **VM exit / VM entry** | Transition from guest execution to the hypervisor, and back |
| **Second-level address translation (SLAT)** | Hardware translation of guest-physical to host-physical addresses (Intel EPT, AMD NPT, ARM stage-2) |
| **IOMMU** | Hardware that translates and restricts device DMA addresses (Intel VT-d, AMD-Vi, ARM SMMU) |
| **Device model** | Software emulating a hardware device for the guest (for example QEMU's emulated NIC) |
| **virtio** | A standard for paravirtualized devices that guests and hosts implement efficiently |
| **Passthrough** | Assigning a physical device directly to one guest |
| **Overcommit** | Allocating more virtual resources (vCPUs, memory) than physical resources |
| **Emulation vs. virtualization** | Emulation interprets or translates guest instructions of a different architecture. Virtualization runs same-architecture guest instructions natively |

### Virtualization Theory

#### Popek and Goldberg Requirements

A classic 1974 formal analysis defined three properties of an effective VMM:

1. **Equivalence**: a program in the VM behaves the same as on real hardware, apart from timing and resource availability.
2. **Resource control**: the VMM controls all virtualized resources.
3. **Efficiency**: most guest instructions execute directly on hardware without VMM intervention.

The analysis classifies instructions as **privileged** (trap when executed in user mode) and **sensitive** (read or modify machine configuration or resource state). An architecture is classically virtualizable by **trap-and-emulate** if every sensitive instruction is also privileged. The guest kernel runs deprivileged, each sensitive instruction traps to the VMM, and the VMM emulates it against virtual state.

The original x86 architecture violated this condition because some sensitive instructions did not trap, so early x86 virtualization used workarounds.

#### Virtualization Techniques

| Technique | How it works | Status |
| --- | --- | --- |
| **Trap-and-emulate** | Deprivileged guest, VMM emulates trapping instructions | Foundation of all hardware-assisted designs |
| **Binary translation** | VMM rewrites problematic guest instructions at runtime | Used by early x86 products; largely superseded by hardware assist |
| **Paravirtualization (PV)** | Guest kernel is modified to call the hypervisor explicitly (hypercalls) | Still used for I/O (virtio) and selected interfaces; full PV guests are rare today |
| **Hardware-assisted virtualization** | CPU provides a guest mode and a hypervisor mode | Standard approach on modern x86, ARM, and RISC-V |
| **Full system emulation** | Instruction-by-instruction or JIT translation of a different ISA | QEMU TCG mode, used for cross-architecture work; often an order of magnitude or more slower than native, depending on workload [Inference] |

### Hypervisor Types and Landscape

**Type 1** (bare-metal) hypervisors run directly on hardware. **Type 2** (hosted) hypervisors run as an application on a general-purpose host OS. Linux KVM blurs the distinction because the hypervisor is a kernel module in the host OS, so it behaves like Type 1 while Linux serves as the host.

(svg_diagram) Hypervisor Architectures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-label="(svg_diagram) Hypervisor architectures">
<title>(svg_diagram) Hypervisor Architectures</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Hypervisor Architectures</text>
<text x="225" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Type 1 (bare-metal)</text>
<rect x="20" y="75" width="130" height="130" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="85" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">VM 1</text>
<text x="85" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Guest RTOS</text>
<text x="85" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Motor control</text>
<rect x="160" y="75" width="130" height="130" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="225" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">VM 2</text>
<text x="225" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Guest Linux</text>
<text x="225" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">ROS 2 stack</text>
<rect x="300" y="75" width="130" height="130" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="365" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">VM 3</text>
<text x="365" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Guest Linux</text>
<text x="365" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Simulator</text>
<rect x="20" y="215" width="410" height="45" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="225" y="243" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Hypervisor</text>
<rect x="20" y="270" width="410" height="45" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="225" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Hardware (CPU, memory, devices)</text>
<text x="675" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Type 2 (hosted)</text>
<rect x="470" y="75" width="130" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="535" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">VM 1</text>
<text x="535" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Guest Linux</text>
<rect x="610" y="75" width="130" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="675" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">VM 2</text>
<text x="675" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Guest Windows</text>
<rect x="750" y="75" width="130" height="80" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="815" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Host app</text>
<text x="815" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">IDE, browser</text>
<rect x="470" y="165" width="270" height="45" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="605" y="193" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Hosted hypervisor (VMM)</text>
<rect x="470" y="215" width="410" height="45" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="675" y="243" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Host operating system</text>
<rect x="470" y="270" width="410" height="45" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="675" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Hardware (CPU, memory, devices)</text>
<text x="450" y="345" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Linux KVM: the hypervisor is a kernel module inside the host OS, combining traits of both types</text>
</svg>

#### Common Hypervisors

| Hypervisor | Category | Typical robotics-related use |
| --- | --- | --- |
| **KVM + QEMU + libvirt** | Linux kernel-based; open source | CI farms, simulation hosts, lab infrastructure, embedded ARM Linux |
| **Xen** | Type 1; open source; dom0 plus guest domains; `dom0less` boot on ARM; real-time and ARINC 653 schedulers available | Embedded and automotive-style partitioning, cloud |
| **VMware ESXi / Workstation / Fusion** | Commercial | Enterprise datacenters, developer desktops |
| **Microsoft Hyper-V** | Type 1 under Windows and Windows Server | Windows-based engineering workstations, WSL2 utility VM |
| **Proxmox VE** | KVM and LXC management platform | Small-lab and factory-edge virtualization hosts |
| **VirtualBox** | Type 2; open source | Developer desktops, teaching labs |
| **QEMU (TCG mode)** | Full-system emulator | Cross-architecture testing (arm64 guest on amd64 host) |
| **Jailhouse** | Linux-loaded static partitioning hypervisor | Partitioning cores and devices for real-time cells |
| **Bao** | Lightweight static partitioning hypervisor (ARM, RISC-V) | Mixed-criticality research and embedded products |
| **ACRN** | Embedded-focused hypervisor for x86 | Industrial and IoT mixed-criticality (project activity varies) |
| **QNX Hypervisor, PikeOS, Wind River, INTEGRITY Multivisor** | Commercial safety-oriented products | Safety-certified partitioning; certification scope depends on product and version |
| **seL4-based VMMs** | Formally verified microkernel with a VMM layer | High-assurance research and products |
| **Firecracker, Cloud Hypervisor** | KVM-based microVM monitors | Lightweight, minimal-attack-surface VMs |

Capabilities, licensing, and certification status change between releases, so verify against vendor documentation.

### Hardware Support for Virtualization

| Architecture | Mechanism |
| --- | --- |
| **x86-64, Intel** | VT-x: VMX root and non-root modes, the VMCS (a per-vCPU control structure), VMLAUNCH/VMRESUME, EPT, VPID (TLB tagging per VM), APICv (virtual interrupt delivery), VT-d (IOMMU) |
| **x86-64, AMD** | AMD-V (SVM): VMRUN, VMCB, NPT, ASIDs, AVIC, AMD-Vi |
| **ARMv8-A** | EL2 for the hypervisor, EL1 for guest kernels, stage-2 translation, virtual GIC (interrupt controller) interface, virtual timers, SMMU; the Virtualization Host Extensions (VHE) let a host kernel run at EL2 efficiently |
| **RISC-V** | Hypervisor (H) extension: HS-mode and VS/VU-modes, two-stage translation, guest interrupt files |

Not all robot SoCs expose full virtualization support. Some boards ship firmware that boots the kernel at EL1 only, or lack IOMMU support. Always verify before designing around virtualization.

#### VM Exit Handling

```mermaid
flowchart TD
    A["Guest executes natively (non-root mode or EL1)"] --> B{"Sensitive operation or event?"}
    B -- "No" --> A
    B -- "Yes" --> C["VM exit: hardware saves guest state, enters hypervisor (root mode or EL2)"]
    C --> D{"Exit reason"}
    D -- "EPT violation or stage-2 fault" --> E["Map or allocate a host page"]
    D -- "MMIO or port I/O access" --> F["Forward to device model (QEMU, vhost, in-kernel)"]
    D -- "External interrupt or timer" --> G["Handle in host, inject virtual interrupt"]
    D -- "Privileged instruction or hypercall" --> H["Emulate instruction or service hypercall"]
    E --> I["VM entry: restore guest state and resume"]
    F --> I
    G --> I
    H --> I
    I --> A
```

The round-trip cost of an exit and re-entry is typically on the order of a microsecond or less on modern x86 hardware, but servicing the exit (for example emulating a device in user space) can cost far more [Inference]. Performance tuning is largely about reducing the number and cost of exits.

### CPU Virtualization

#### vCPU Scheduling

In KVM, each vCPU is a thread of the QEMU process, scheduled by the host's scheduler like any other thread. In Xen, the hypervisor has its own scheduler (credit-based by default, with real-time options such as RTDS and ARINC 653). In static partitioning hypervisors (Jailhouse, Bao), physical CPUs are assigned to partitions at configuration time and no scheduling occurs.

| Policy | Behavior | Suitability |
| --- | --- | --- |
| Shared, time-sliced | vCPUs compete for physical CPUs | Throughput workloads, CI, simulation |
| Pinned | Each vCPU is fixed to a chosen physical CPU | Latency-sensitive workloads |
| Dedicated and isolated | Pinned plus the host kernel is configured to keep other work off those CPUs | Real-time guests |
| Static partition | CPUs belong to one partition permanently | Mixed-criticality embedded systems |

#### Overcommit

The CPU overcommit ratio over $P$ physical CPUs available to guests, with VM $i$ configured with $v_i$ vCPUs, is

$$R_{cpu} = \frac{\sum_i v_i}{P}$$

**Example**

A simulation host has 32 logical CPUs. Four are reserved for the host and storage or network threads, leaving $P = 28$. Six simulator VMs of 4 vCPUs each give $\sum v_i = 24$, so $R_{cpu} = 24/28 \approx 0.86$. This is not overcommitted. Adding three more such VMs gives $36/28 \approx 1.29$, so vCPUs will queue for physical CPUs, and tail latency rises when all VMs are busy.

Throughput workloads often tolerate $R_{cpu} > 1$. Control loops, sensor drivers, and real-time guests should run at $R_{cpu} \le 1$ with pinning.

#### CPU Model Selection

| Option | Effect |
| --- | --- |
| `host-passthrough` | The guest sees the host CPU's features. Best performance; limits live migration to identical CPUs |
| Named baseline models | Hide newer features for migration compatibility; may disable instructions (AVX-512, for example) that perception code relies on |
| Emulated CPU models | Needed in cross-architecture emulation |

Check that the guest sees the instruction sets that your compiled robot software expects, since a binary built with `-march=native` on one machine can crash with illegal-instruction errors on a VM with a reduced CPU model.

### Memory Virtualization

#### Two-Dimensional Address Translation

Without hardware assist, a hypervisor maintained **shadow page tables** that mapped guest-virtual directly to host-physical addresses, requiring a VM exit on each guest page-table update. SLAT hardware (EPT, NPT, stage-2) removes this overhead. The guest manages its own page tables (guest-virtual to guest-physical), and the hypervisor manages a second table (guest-physical to host-physical).

The cost is a longer worst-case page walk. With an $n$-level guest table and an $m$-level host table, a TLB miss can need up to

$$(n+1)(m+1) - 1$$

memory references. For $n = m = 4$ this is $5 \times 5 - 1 = 24$ references, compared with 4 on bare metal. Using 2 MiB pages at both levels ($n = m = 3$) gives $4 \times 4 - 1 = 15$. Using 1 GiB pages ($n = m = 2$) gives $3 \times 3 - 1 = 8$. TLB caching and paging-structure caches mitigate the real-world cost, but the figures explain why huge pages are the standard tuning step for VMs.

#### Memory Management Features

| Feature | Purpose | Robotics notes |
| --- | --- | --- |
| **Huge pages** (2 MiB or 1 GiB) | Fewer TLB misses and shorter walks; avoids host page-table fragmentation | Standard for simulation and real-time guests; preallocate at boot |
| **Memory locking** | Prevents host from swapping guest memory | Required for predictable latency |
| **Ballooning** (`virtio-balloon`) | Host reclaims memory from a cooperative guest | Avoid on real-time or large-simulation guests |
| **KSM** (kernel same-page merging) | Deduplicates identical pages across VMs | Saves memory across similar guests; adds CPU cost and a side-channel consideration; usually off for latency-sensitive hosts |
| **NUMA placement** | Bind vCPUs and memory to the same NUMA node | Important on multi-socket workstations and servers |
| **Memory hot-plug** | Add memory to a running guest | Rarely needed |

### I/O Virtualization

I/O is the main source of both overhead and non-determinism in VMs.

| Method | How it works | Performance | Isolation and flexibility |
| --- | --- | --- | --- |
| **Full emulation** (for example emulated e1000 NIC or IDE disk) | Device model in the hypervisor mimics real hardware registers | Slowest; many exits per operation | Maximum guest compatibility |
| **virtio** (paravirtual) | Guest driver and host device model share ring buffers (virtqueues) in shared memory; few exits per batch | Good | Portable; supports migration and snapshots |
| **vhost / vhost-user** | virtio data path processed in the host kernel (`vhost-net`) or a user-space process (`vhost-user`, for example with DPDK) | Better | Reduces QEMU involvement |
| **Passthrough (VFIO)** | Physical PCIe device assigned to one guest; IOMMU confines its DMA | Near-native | Device is exclusive to one guest; usually blocks live migration |
| **SR-IOV** | A physical device exposes multiple virtual functions (VFs), each assignable to a VM | Near-native | Needs SR-IOV hardware and driver support |
| **Mediated devices / vGPU** | Vendor or driver mediates a shared physical device | Varies | Vendor-specific, often licensed |
| **Paravirtual GPU** (virtio-gpu, hypervisor-specific GPU paravirtualization) | Guest renders through a paravirtual interface | Varies widely | Good for desktop use, less suitable for heavy compute |

Useful virtio devices: `virtio-net`, `virtio-blk`, `virtio-scsi`, `virtio-fs` (shared directories), `virtio-gpu`, `virtio-balloon`, `virtio-rng`, and `virtio-vsock` (a socket family for host-to-guest communication that does not require IP networking, useful for telemetry or control channels between a robot's host and its guest).

#### Passthrough with VFIO

VFIO assigns a PCIe device to a guest while the IOMMU restricts that device's DMA to the guest's memory. Practical requirements:

1. Enable IOMMU in firmware and on the kernel command line (for example `intel_iommu=on iommu=pt` or `amd_iommu=on iommu=pt`).
2. Check **IOMMU groups**: devices in one group must be assigned together, and some motherboards place many devices in a single group.
3. Bind the device to the `vfio-pci` driver instead of its normal driver.
4. Assign the device to the VM.

```bash
# List IOMMU groups and their devices
for g in /sys/kernel/iommu_groups/*; do
  echo "Group ${g##*/}:"
  for d in "$g"/devices/*; do echo "  $(lspci -nns "${d##*/}")"; done
done

# Bind a device (vendor:device ID 10de:1234 is a placeholder) to vfio-pci
echo "10de 1234" | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
```

Passthrough is common for GPUs used by simulators, for capture cards or industrial fieldbus adapters, and for entire USB controllers. For robotics hardware attached over USB (serial adapters, CAN adapters, cameras), passing through a **whole USB controller** is generally more reliable and lower-latency than forwarding individual USB devices through the hypervisor's USB emulation. GPU virtualization on embedded SoCs is vendor-specific and varies by software release, so verify support for your platform.

#### Storage

| Format or method | Notes |
| --- | --- |
| **raw** | Simplest and fastest; no snapshots in the format itself |
| **qcow2** | Thin provisioning, snapshots, backing files (copy-on-write overlays), compression, encryption; some overhead |
| **Backing-file overlays** | Many VMs share a read-only base image and keep only their differences, ideal for CI runners |
| **LVM / ZFS / Ceph volumes** | Block-level snapshots and clones; common on servers and Proxmox |
| **virtio-fs** | Shares a host directory with the guest, convenient for source trees |

```bash
# Create a golden base image and a disposable overlay for one CI job
qemu-img create -f qcow2 base-ros2.qcow2 40G
qemu-img create -f qcow2 -b base-ros2.qcow2 -F qcow2 job-1234.qcow2
qemu-img info job-1234.qcow2
```

Choose cache and I/O modes deliberately. `cache=none` with `io=native` or `io=io_uring` is common for performance and data integrity. `cache=writeback` is faster but risks data loss on host failure.

#### Networking

| Mode | Behavior | Robotics relevance |
| --- | --- | --- |
| **User-mode NAT** (QEMU `user`) | Simple outbound NAT; no inbound without port forwards | Quick tests |
| **TAP + Linux bridge** | Guest appears as a host on the physical LAN | Preferred for ROS 2 and DDS testing across VMs and real robots |
| **macvtap** | Direct attachment to a physical NIC | Simple bridged setups; host-to-guest traffic limitations |
| **Libvirt NAT network** (`virbr0`) | Isolated NAT network with DHCP | Default for development |
| **SR-IOV VF or passthrough NIC** | Near-native latency | Real-time or high-rate sensor traffic |
| **Isolated internal network** | VMs connected only to each other | Simulation clusters, security labs |

DDS-based middleware (the discovery and transport layer under ROS 2) uses UDP multicast for peer discovery by default. A Linux bridge normally forwards multicast, but NAT networks do not forward it between the LAN and the VMs, and IGMP snooping on bridges or switches can suppress multicast when no querier is present. If discovery fails, use bridged networking, configure unicast peers, or use a discovery server.

#### Timekeeping

Accurate timestamps matter for sensor fusion, logging, and distributed control. Guests read time from paravirtual or hardware clocks.

| Source | Notes |
| --- | --- |
| `kvm-clock` | Paravirtual clock, default on KVM guests |
| TSC | Fast; use only when the host exposes an invariant, synchronized TSC |
| Chrony or ntpd in the guest | Standard network time sync |
| `ptp_kvm` | Lets a KVM guest read the host's clock through a PTP-style device on supported kernels and architectures |
| PTP with passthrough NIC | Hardware timestamping for sub-microsecond sync, dependent on NIC support |

```text
# /etc/chrony/chrony.conf in a guest (device name varies by kernel and udev rules)
refclock PHC /dev/ptp0 poll 2
```

Pausing, snapshotting, or migrating a VM can cause large clock jumps in the guest. Robot software that assumes monotonic, continuous time can misbehave after a resume.

### KVM, QEMU, and libvirt Practice

#### Architecture

| Component | Role |
| --- | --- |
| **KVM** (`kvm`, `kvm_intel` / `kvm_amd`, or ARM equivalents) | Kernel module exposing `/dev/kvm`; handles CPU and memory virtualization, VM exits, interrupt injection |
| **QEMU** | User-space process per VM: device models, firmware loading, machine definition, management monitor (QMP) |
| **libvirt / `virsh` / `virt-manager`** | Management API, XML domain definitions, storage and network pools, daemon |
| **OVMF / AAVMF** | UEFI firmware for amd64 and arm64 guests (Secure Boot capable) |
| **swtpm** | Software TPM for guests |
| **QEMU guest agent** | In-guest service for graceful shutdown, filesystem freeze, and IP queries |

#### Checking Host Support

**Example**

```bash
# x86: CPU virtualization flags (vmx = Intel, svm = AMD)
grep -Ec '(vmx|svm)' /proc/cpuinfo
lscpu | grep -i virtualization

# Any architecture: is the KVM device present?
ls -l /dev/kvm

# libvirt's own checker (checks IOMMU, cgroups, and more)
virt-host-validate

# Nested virtualization (needed for KVM inside a cloud VM)
cat /sys/module/kvm_intel/parameters/nested     # or kvm_amd
```

**Output** (illustrative)

```text
8
crw-rw---- 1 root kvm 10, 232 Oct  6 09:12 /dev/kvm
  QEMU: Checking for hardware virtualization                 : PASS
  QEMU: Checking if device /dev/kvm exists                   : PASS
  QEMU: Checking for device assignment IOMMU support         : PASS
```

Nested virtualization allows a VM to run its own VMs, which CI runners hosted in cloud VMs often need. It adds overhead and is not available on every cloud or instance type.

#### A Minimal QEMU Command

**Example**

```bash
qemu-system-x86_64 \
  -machine q35,accel=kvm -cpu host -smp 4 -m 8G \
  -drive file=job-1234.qcow2,if=virtio,format=qcow2,cache=none \
  -netdev user,id=n0,hostfwd=tcp::2222-:22 \
  -device virtio-net-pci,netdev=n0 \
  -nographic
```

Cross-architecture system emulation (an arm64 guest on an amd64 host) uses the `virt` machine type and UEFI firmware. Firmware paths and package names vary by distribution:

```bash
qemu-system-aarch64 \
  -machine virt -cpu cortex-a72 -smp 4 -m 4G \
  -drive if=pflash,format=raw,readonly=on,file=/usr/share/AAVMF/AAVMF_CODE.fd \
  -drive file=arm64-robot.qcow2,if=virtio,format=qcow2 \
  -netdev user,id=n0,hostfwd=tcp::2223-:22 \
  -device virtio-net-pci,netdev=n0 \
  -nographic
```

On an arm64 host running an arm64 guest, use `accel=kvm -cpu host` instead of an emulated CPU model. This is the fast path on arm64 SBCs and servers that expose EL2. User-mode emulation (`qemu-user-static` with `binfmt_misc`) runs individual foreign-architecture binaries without a full VM. It is commonly used for building multi-architecture container images and is a different mechanism from system emulation.

#### A Tuned libvirt Domain

**Example**

```xml
<domain type='kvm'>
  <name>ros2-sim</name>
  <memory unit='GiB'>16</memory>
  <memoryBacking>
    <hugepages/>
    <locked/>
  </memoryBacking>
  <vcpu placement='static'>4</vcpu>
  <cputune>
    <vcpupin vcpu='0' cpuset='4'/>
    <vcpupin vcpu='1' cpuset='5'/>
    <vcpupin vcpu='2' cpuset='6'/>
    <vcpupin vcpu='3' cpuset='7'/>
    <emulatorpin cpuset='0-1'/>
    <vcpusched vcpus='0-3' scheduler='fifo' priority='1'/>
  </cputune>
  <os>
    <type arch='x86_64' machine='q35'>hvm</type>
    <boot dev='hd'/>
  </os>
  <features><acpi/><apic/></features>
  <cpu mode='host-passthrough' check='none'>
    <topology sockets='1' cores='4' threads='1'/>
  </cpu>
  <devices>
    <disk type='file' device='disk'>
      <driver name='qemu' type='qcow2' cache='none' io='native'/>
      <source file='/var/lib/libvirt/images/ros2-sim.qcow2'/>
      <target dev='vda' bus='virtio'/>
    </disk>
    <interface type='bridge'>
      <source bridge='br0'/>
      <model type='virtio'/>
    </interface>
    <hostdev mode='subsystem' type='pci' managed='yes'>
      <source>
        <address domain='0x0000' bus='0x01' slot='0x00' function='0x0'/>
      </source>
    </hostdev>
    <channel type='unix'>
      <target type='virtio' name='org.qemu.guest_agent.0'/>
    </channel>
  </devices>
</domain>
```

What each tuning element does:

- `hugepages` and `locked` back guest memory with preallocated, non-swappable pages.
- `vcpupin` fixes vCPU threads to physical CPUs 4 to 7, and `emulatorpin` keeps QEMU's own helper threads on CPUs 0 and 1 so they do not interfere.
- `vcpusched` requests a real-time scheduling class for vCPU threads, which should be used carefully so that host housekeeping is not starved.
- `host-passthrough` exposes the host CPU's features.
- The `hostdev` block assigns a PCI device (placeholder address) via VFIO.

Element support varies by libvirt and QEMU version.

#### Everyday Operations

**Example**

```bash
virsh define ros2-sim.xml
virsh start ros2-sim
virsh list --all
virsh console ros2-sim
virsh domstats ros2-sim --cpu-total --balloon
virsh vcpupin ros2-sim                           # show current pinning
virsh snapshot-create-as ros2-sim clean-baseline "fresh ROS 2 install"
virsh snapshot-revert ros2-sim clean-baseline
virsh shutdown ros2-sim                          # graceful (needs ACPI or guest agent)
virsh destroy ros2-sim                           # immediate power-off
```

### Real-Time Virtualization

A standard VM is not a hard real-time environment. Latency for a guest task can be approximated as the sum of several sources (a simplified, illustrative model):

$$L_{guest} \approx L_{native} + L_{exit} + L_{sched} + L_{irq} + L_{hw}$$

where $L_{exit}$ is VM exit and entry overhead, $L_{sched}$ is delay from the host scheduler not running the vCPU, $L_{irq}$ is delay from host interrupts and housekeeping on the same CPU, and $L_{hw}$ covers hardware effects such as system management interrupts (SMIs), power-state transitions, and cache or memory-bandwidth contention.

#### Tuning Measures

| Source of latency | Mitigation |
| --- | --- |
| vCPU waiting for a physical CPU | Pin vCPUs to dedicated CPUs; keep $R_{cpu} \le 1$ |
| Host kernel ticks and housekeeping on guest CPUs | Isolate CPUs (`isolcpus`, `nohz_full`, `rcu_nocbs`, or cpuset-based isolation) and move IRQs elsewhere |
| Host kernel preemption latency | Use a `PREEMPT_RT` host kernel [behavior depends on kernel version and configuration] |
| Guest kernel preemption latency | Use a `PREEMPT_RT` guest kernel for real-time guest tasks |
| Page faults and swapping | Huge pages, locked memory, no ballooning, no KSM |
| Deep CPU idle states | Limit C-states and use `idle=poll` or `halt_poll_ns` where power budget allows |
| Interrupt delivery | Hardware-assisted virtual interrupts (APICv, AVIC, GIC virtualization), posted interrupts, or passthrough devices with interrupt remapping |
| Emulated I/O | Passthrough or SR-IOV for the real-time data path; avoid emulated devices |
| Cache and memory-bandwidth interference from neighbors | Cache partitioning (for example Intel RDT) where supported; run non-critical VMs elsewhere |
| SMIs and firmware activity | Disable firmware features that trigger SMIs; select hardware with real-time firmware support |

A typical host boot configuration (exact options vary by kernel version, CPU vendor, and goals):

```text
# /etc/default/grub (excerpt)
GRUB_CMDLINE_LINUX="isolcpus=4-7 nohz_full=4-7 rcu_nocbs=4-7 \
  intel_iommu=on iommu=pt \
  default_hugepagesz=1G hugepagesz=1G hugepages=16 \
  processor.max_cstate=1 intel_idle.max_cstate=0"
```

Newer kernels also support `isolcpus=` flags such as `managed_irq` and `domain`, and cgroup cpusets can isolate CPUs at runtime. Check the kernel documentation for your version.

#### Measuring Latency

Never trust a tuning guide without measurement. `cyclictest` measures scheduling latency by repeatedly sleeping for a fixed interval and recording how late each wake-up is.

**Example**

```bash
# Inside the guest (and, for comparison, on the bare host)
sudo cyclictest --mlockall --smp --priority=80 --interval=200 \
  --distance=0 --duration=10m --quiet
```

**Output** (illustrative format; the numbers are placeholders and not benchmarks)

```text
T: 0 ( 2301) P:80 I:200 C:3000000 Min:      3 Act:    5 Avg:    6 Max:      41
T: 1 ( 2302) P:80 I:200 C:3000000 Min:      3 Act:    4 Avg:    6 Max:      38
```

The **maximum** latency over a long run is the figure that matters for real-time design, not the average. Run for hours under realistic load (all robot software, neighbor VMs, network and disk stress), repeat on the exact production hardware, and compare against the bare-metal result and the control loop's deadline.

### Mixed-Criticality and Embedded Hypervisors

Modern robot controllers and automotive-style compute platforms often combine workloads of different criticality on one SoC: a small real-time partition that closes motor control loops and monitors safety conditions, and a general-purpose partition that runs perception, planning, and connectivity. A partitioning hypervisor enforces **freedom from interference**: a fault or overload in the general-purpose partition must not corrupt memory, steal CPU time, or block the devices of the safety partition.

(svg_diagram) Mixed-Criticality Robot Controller

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="100%" role="img" aria-label="(svg_diagram) Mixed-criticality robot controller">
<title>(svg_diagram) Mixed-Criticality Robot Controller</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Mixed-Criticality Robot Controller</text>
<rect x="20" y="40" width="270" height="115" rx="8" fill="#ffebee" stroke="#c62828" />
<text x="155" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Safety partition</text>
<text x="155" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">RTOS or bare-metal</text>
<text x="155" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Motor control loop, e-stop monitor</text>
<text x="155" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Watchdog on other partitions</text>
<rect x="315" y="40" width="270" height="115" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="450" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Application partition</text>
<text x="450" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Linux (optionally PREEMPT_RT)</text>
<text x="450" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">ROS 2 navigation and perception</text>
<text x="450" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">GPU inference</text>
<rect x="610" y="40" width="270" height="115" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="745" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Connectivity partition</text>
<text x="745" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Linux</text>
<text x="745" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">OTA updates, telemetry, remote access</text>
<text x="745" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Exposed to external networks</text>
<rect x="20" y="180" width="860" height="30" rx="6" fill="#fffde7" stroke="#f9a825" stroke-dasharray="6,4" />
<text x="450" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Controlled channels: shared-memory rings or virtio between partitions (validated, rate-limited)</text>
<path d="M155,155 V180" stroke="#444" stroke-width="2" fill="none" marker-end="url(#mcarrow)" />
<path d="M450,155 V180" stroke="#444" stroke-width="2" fill="none" marker-end="url(#mcarrow)" />
<path d="M745,155 V180" stroke="#444" stroke-width="2" fill="none" marker-end="url(#mcarrow)" />
<rect x="20" y="225" width="860" height="40" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="450" y="249" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Partitioning hypervisor: static CPU assignment, stage-2 translation, IOMMU/SMMU, interrupt routing</text>
<rect x="20" y="280" width="270" height="45" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="155" y="299" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Cores 0-1, CAN-FD, safety I/O</text>
<text x="155" y="315" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(dedicated hardware)</text>
<rect x="315" y="280" width="270" height="45" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="450" y="299" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Cores 2-5, GPU, camera and LiDAR NICs</text>
<text x="450" y="315" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(dedicated hardware)</text>
<rect x="610" y="280" width="270" height="45" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="745" y="299" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Cores 6-7, Wi-Fi or cellular, storage</text>
<text x="745" y="315" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(dedicated hardware)</text>
</svg>

#### Static Partitioning vs. Dynamic Virtualization

| Property | Static partitioning (Jailhouse, Bao, Xen `dom0less`) | Dynamic (KVM, Xen with scheduling) |
| --- | --- | --- |
| CPU assignment | Fixed at configuration time | Scheduled dynamically |
| Hypervisor size and complexity | Small, easier to analyze or certify | Larger |
| Determinism | High; no scheduler jitter between partitions | Depends on tuning |
| Resource sharing | Limited, by design | Flexible, overcommit possible |
| Typical device strategy | Passthrough per partition; virtio for shared devices | virtio plus selective passthrough |
| Typical use | Safety and real-time embedded | Servers, development, simulation |

#### Safety and Certification Context

Safety standards used in robotics and automation (for example IEC 61508, ISO 13849, ISO 10218 for industrial robots, ISO 26262 for road vehicles, and related standards) do not certify a hypervisor in the abstract. They require a safety argument for the whole system: which functions run in which partition, how interference is excluded, what the diagnostic coverage is, and how the hypervisor and platform hardware are qualified. Some commercial hypervisors ship with certification evidence for specific versions and configurations, and general-purpose KVM-based stacks generally do not [Inference]. Treat safety claims as product- and version-specific and confirm them with the vendor and your assessor.

An alternative to virtualization for mixed workloads is **asymmetric multiprocessing (AMP)**: different cores run different OS instances without a hypervisor, communicating through shared memory and a messaging framework (for example OpenAMP with remoteproc and RPMsg). It offers simple, deterministic separation but weaker enforced isolation than a hypervisor with stage-2 translation, unless hardware memory protection is configured carefully.

### VMs, Containers, and MicroVMs

A **container** is a process group isolated with Linux namespaces and cgroups that shares the host kernel. A **microVM** is a VM with a minimal device model and a stripped-down guest kernel designed for fast startup and a small attack surface.

| Property | Container | Full VM | MicroVM |
| --- | --- | --- | --- |
| Kernel | Shared with host | Own guest kernel | Own guest kernel |
| Isolation boundary | Kernel namespaces, cgroups, seccomp | Hypervisor and hardware virtualization | Hypervisor, with minimal device model |
| Startup time | Milliseconds to seconds | Seconds to tens of seconds | Often on the order of a hundred milliseconds in published figures; varies by configuration |
| Memory overhead | Low | Higher (full guest OS) | Low to moderate |
| Different OS or kernel per workload | No (same kernel) | Yes | Yes (Linux guests mainly) |
| Direct hardware access | Device files, cgroup device rules | Passthrough or virtio | Limited device set |
| Typical tools | Docker, containerd, Podman | KVM/QEMU, Xen, Hyper-V | Firecracker, Cloud Hypervisor, Kata Containers |

Related tooling:

- **Kata Containers** run each container or Kubernetes pod inside a lightweight VM, combining the container workflow with a hardware-isolated boundary.
- **KubeVirt** manages full VMs as Kubernetes custom resources, so a cluster can schedule both pods and VMs.
- **Firecracker** is a KVM-based microVM monitor with a deliberately small device set (virtio network and block, vsock, serial).

```mermaid
flowchart TD
    A{"Hard real-time or safety-certified partition needed?"}
    A -- "Yes" --> P["Static partitioning or certified hypervisor (Jailhouse, Bao, QNX, PikeOS, Xen real-time schedulers)"]
    A -- "No" --> B{"Different kernel or OS needed per workload?"}
    B -- "Yes" --> V["Full VM (KVM/QEMU, Xen, Hyper-V)"]
    B -- "No" --> C{"Untrusted code needing a hardware isolation boundary?"}
    C -- "Yes" --> M["MicroVM or VM-backed containers (Firecracker, Kata)"]
    C -- "No" --> K["Containers on the host kernel"]
```

### Robotics Use Cases

| Use case | VM approach | Notes |
| --- | --- | --- |
| **Simulation farms** (Gazebo, Isaac Sim, CARLA) | One VM per simulator instance; GPU passthrough or vGPU | Pin CPUs; use huge pages; GPU sharing depends on vendor support |
| **CI across OS and ROS 2 distribution combinations** | Golden images with qcow2 overlays; ephemeral VMs per job | Fast reset, strong isolation between jobs |
| **Kernel and driver testing** | Dedicated VM per kernel version | Containers cannot test a different kernel |
| **Software-in-the-loop (SIL)** | Robot stack in a VM connected to simulators over virtual networks and virtual CAN (`vcan`) | Deterministic network configuration |
| **Hardware-in-the-loop (HIL)** | VM with passed-through CAN, EtherCAT, or USB controller | Prefer whole-controller passthrough to per-device forwarding |
| **Cross-architecture testing** | QEMU system emulation (arm64 guest on amd64) | Slow but good for functional tests; final validation needs real hardware |
| **Legacy and vendor tools** | Windows VM with USB or serial passthrough | Snapshot before configuration changes |
| **Soft PLC and virtual commissioning** | Soft PLC runtime and digital twin in VMs | Real-time requirements vary by runtime |
| **Mixed-criticality embedded** | Partitioning hypervisor on SoC | See the section above |
| **Security research labs** | Isolated virtual networks with snapshot and revert | Contain malware and exploitation experiments |
| **Third-party application sandbox** | MicroVM or full VM per untrusted app | Stronger boundary than container-only isolation |

Virtual CAN for SIL tests (inside a Linux guest or host):

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0
candump vcan0 &          # from can-utils
cansend vcan0 123#DEADBEEF
```

### Snapshots, Migration, and Provisioning

#### Snapshots

| Type | Captures | Cautions |
| --- | --- | --- |
| **Disk-only snapshot** | Disk state | Guest may be crash-consistent; use the guest agent to freeze filesystems for consistency |
| **Full (disk + memory) snapshot** | Disk and RAM and device state | Large; passed-through devices cannot normally be snapshotted |
| **Overlay (backing file)** | Differences from a read-only base | Excellent for disposable CI machines; do not modify the base while overlays exist |

Reverting a snapshot jumps the guest's clock backward. Re-sync time after restore.

#### Live Migration

Pre-copy live migration moves a running VM between hosts by copying memory while the guest keeps running, then iteratively copying pages dirtied during the previous round, and finally pausing the guest briefly to transfer the remainder.

With total memory $V_0$, link bandwidth $B$, and page-dirtying rate $D$, the amount to send in round $i+1$ is approximately

$$V_{i+1} = V_i \cdot \frac{D}{B}, \qquad V_i = V_0 \left(\frac{D}{B}\right)^i$$

The process converges only if $D < B$. Downtime is approximately $V_{final}/B$ plus device-state transfer time.

**Example**

A 16 GB guest migrates over a link of about 1.25 GB/s (10 Gbit/s) with a dirty rate of 0.2 GB/s, so $D/B = 0.16$. Round 0 sends 16 GB in about 12.8 s. Round 1 sends about 2.56 GB (about 2.0 s), round 2 about 0.41 GB (about 0.33 s), and round 3 about 0.066 GB (about 52 ms). Pausing the guest at that point gives a final transfer of roughly 66 MB, so downtime is on the order of tens of milliseconds plus device-state overhead. A guest dirtying 1.5 GB/s would never converge on the same link.

Live migration rarely applies to a robot's own compute (passed-through devices usually block it), but it is useful for simulation and CI clusters.

#### Provisioning and Golden Images

Reproducible VMs are built by tooling and not by hand: image builders (Packer, `virt-builder`, `debootstrap`) produce a base image, and first-boot configuration (cloud-init) personalizes it.

**Example**

```yaml
#cloud-config
hostname: sim-runner-01
users:
  - name: robot
    groups: [sudo]
    shell: /bin/bash
    ssh_authorized_keys:
      - ssh-ed25519 AAAA...example ci-key
package_update: true
packages:
  - chrony
  - qemu-guest-agent
runcmd:
  - systemctl enable --now qemu-guest-agent
  - systemctl enable --now chrony
```

Configuration management (Ansible, for example) then installs the middleware, drivers, and application dependencies. Version image definitions in source control, and rebuild images on a schedule so security updates are included.

### Desktop Hypervisors for Development

| Platform | Typical choices | Notes |
| --- | --- | --- |
| **Linux workstation** | KVM/QEMU with virt-manager or libvirt | Best performance and flexibility |
| **Windows** | Hyper-V, VMware Workstation, VirtualBox, WSL2 | WSL2 runs a Linux kernel in a lightweight utility VM; USB devices require a forwarding tool such as `usbipd-win`; GPU compute support is provided through Microsoft's paravirtual GPU path and depends on driver versions |
| **macOS (Apple silicon)** | UTM (QEMU or Apple Virtualization framework), Parallels, VMware Fusion | arm64 Linux guests run at near-native speed; amd64 guests are emulated and slower |
| **macOS (Intel)** | VMware Fusion, VirtualBox, Parallels | Hardware support varies by macOS version |

Many robot development issues in VMs trace to USB forwarding, multicast discovery, and GPU access rather than CPU speed.

### Security

#### Threat Model

A VM boundary is smaller and better defined than a container boundary, but it is still software.

| Risk | Description | Mitigation |
| --- | --- | --- |
| **VM escape** | Bug in the hypervisor or a device model lets a guest execute code on the host | Patch promptly; remove unused emulated devices; run QEMU unprivileged with confinement (SELinux/sVirt or AppArmor, seccomp) |
| **Device-model attack surface** | Emulated devices written in memory-unsafe languages have historically been a common source of bugs | Prefer virtio and minimal device sets; consider microVM monitors written in memory-safe languages |
| **DMA attacks via passthrough** | A malicious or compromised device (or guest driver) accesses arbitrary memory | Enable IOMMU with interrupt remapping; use ACS-aware IOMMU grouping |
| **Side channels** | Speculative-execution and cache-timing attacks between guests or between guest and host (Spectre-class, L1TF, MDS) | Apply microcode and kernel mitigations; avoid co-locating untrusted and sensitive guests on sibling hyperthreads; mitigation cost varies by CPU and workload |
| **Resource exhaustion** | A guest consumes all CPU, memory, or I/O | Cgroup limits, I/O throttling, quotas |
| **Snapshot and image leakage** | Disk images contain keys or credentials | Encrypt images; avoid baking secrets into golden images |
| **Management plane compromise** | Control of libvirt or the cloud API means control of all guests | Restrict API access, use TLS and role-based access, audit |

#### Platform Security Features

| Feature | Purpose |
| --- | --- |
| **UEFI Secure Boot** (OVMF) | Verifies the guest boot chain |
| **vTPM** (`swtpm`) | Gives the guest a TPM for measured boot and key storage |
| **Confidential computing** (AMD SEV-SNP, Intel TDX, Arm CCA) | Encrypts guest memory and protects against a malicious host; hardware and software support varies and adds operational constraints |
| **Disk encryption** | Protects images at rest |

```xml
<devices>
  <tpm model='tpm-crb'>
    <backend type='emulator' version='2.0'/>
  </tpm>
</devices>
```

For safety-relevant robots, put network-facing functionality (remote access, updates) in a different partition or VM from the motion controller, allow only narrow, validated channels between them, and keep the controller operable if the network-facing VM is compromised or crashes.

### Observability and Troubleshooting

| Symptom | Likely cause | Diagnostic |
| --- | --- | --- |
| Guest slow despite idle host | Missing KVM acceleration (falling back to emulation) | Check `/dev/kvm`, `-enable-kvm` or `accel=kvm`; `virsh dumpxml` should show `type='kvm'` |
| Intermittent latency spikes | vCPU contention, host IRQs, C-states, SMIs | `perf kvm stat`, `cyclictest` on host and guest, pinning review |
| ROS 2 nodes in different VMs do not discover each other | NAT network blocks multicast; IGMP snooping | Use bridged networking; set DDS unicast peers or a discovery server |
| USB device resets or drops | USB forwarding instability | Pass through the whole USB controller |
| Illegal instruction in guest | Reduced CPU model lacks required instructions | Use `host-passthrough` or a model that exposes the features |
| Clock drift or jumps | Time source misconfiguration; snapshot restore | Check `chronyc tracking`; use `ptp_kvm` or a hardware PTP clock |
| VM fails to start with passthrough | IOMMU disabled or group conflicts | `dmesg`, check IOMMU groups, `virt-host-validate` |
| Host out of memory | Overcommit with no swap or reservation | Preallocate huge pages; limit total guest memory |

```bash
sudo perf kvm stat record -a -- sleep 10    # record VM-exit statistics
sudo perf kvm stat report                   # summarize exit reasons and latency
sudo kvm_stat -1                            # snapshot of KVM counters
virsh domstats ros2-sim --vcpu --block --interface
```

A high rate of exits from I/O instructions or MMIO accesses indicates emulated devices that should become virtio or passthrough devices.

### Common Pitfalls

1. Assuming a VM is real-time without pinning CPUs, isolating the host, and measuring worst-case latency.
2. Overcommitting vCPUs or memory on hosts that run latency-sensitive guests.
3. Using emulated devices (e1000, IDE) in production guests instead of virtio.
4. Using NAT networking and then debugging multicast discovery failures.
5. Forwarding individual USB devices for robot hardware instead of passing through a controller.
6. Reverting snapshots without re-syncing the guest clock.
7. Building binaries with host-specific optimization flags and running them on a guest with a reduced CPU model.
8. Enabling ballooning or KSM on real-time or large-memory simulation guests.
9. Treating passthrough as free: the device becomes exclusive to one guest and typically prevents live migration and snapshots.
10. Ignoring IOMMU group boundaries, which forces unwanted devices into the same guest.
11. Skipping host and hypervisor patching, which leaves escape and side-channel vulnerabilities open.
12. Putting the safety function and the internet-facing function in the same VM or partition.
13. Assuming that every embedded SoC or vendor BSP supports hypervisor mode, IOMMU, and GPU virtualization.
14. Evaluating performance only with averages instead of worst-case latency under load.

### Hands-On Lab

Goal: create a KVM guest, tune it, and measure how tuning changes scheduling latency.

1. **Verify support**: run `virt-host-validate`, check `/dev/kvm`, and note CPU topology with `lscpu -e`.
2. **Build a base image**: create a qcow2 base image and install a minimal Ubuntu server (or use a cloud image with a cloud-init seed). Add `chrony`, `qemu-guest-agent`, and `rt-tests` (the package that provides `cyclictest`).
3. **Create a baseline VM**: 4 vCPUs, 8 GiB RAM, virtio disk and NIC, no pinning, no huge pages, via libvirt.
4. **Measure the baseline**: stress the host and the guest (for example with `stress-ng`), then run `cyclictest` in the guest for 10 minutes. Save the maximum latency per thread. Run the same test on the bare host for reference.
5. **Tune the host**: reserve CPUs and huge pages through the kernel command line (see the real-time section), reboot, and confirm with `cat /proc/cmdline` and `grep Huge /proc/meminfo`.
6. **Tune the domain**: add `memoryBacking` with huge pages and locked memory, pin vCPUs and the emulator threads, set `host-passthrough`, and restart the VM.
7. **Re-measure** under the same load. Compare maximum latency and the distribution tail against the baseline and the bare host.
8. **Observe exits**: run `perf kvm stat record` during the test and identify the top exit reasons.
9. **Test networking**: create a bridge on the host, attach two VMs, run a ROS 2 talker in one and a listener in the other, and compare discovery under NAT and bridged networking.
10. **Practice snapshots**: take a snapshot, break the guest on purpose, revert, and check `chronyc tracking` afterward.
11. **Optional**: boot an arm64 guest under QEMU emulation and compare build or test time against a native amd64 guest.

**Conclusion**

Virtual machines and hypervisors provide hardware-enforced isolation, flexible resource allocation, and reproducible environments. For robotics and automation teams, they underpin development infrastructure (CI, simulation, HIL), allow legacy and multi-OS tooling to coexist, and, through partitioning hypervisors, let mixed-criticality software share one SoC while keeping safety functions isolated. Their limits are equally important to understand. Standard virtualization adds non-determinism through VM exits, scheduling, and shared hardware. Passthrough trades flexibility for performance, and the hypervisor and its device models are part of the attack surface. Successful designs choose the lightest isolation mechanism that meets the requirement (containers, microVMs, full VMs, or static partitions), tune it deliberately, and verify latency and isolation with measurements on the target hardware.

**Related Topics**

- Intel VT-x, AMD-V, ARM EL2, and RISC-V H-extension programming models
- virtio specification, vhost-user, and DPDK
- VFIO, SR-IOV, and GPU virtualization (vGPU, mediated devices)
- PREEMPT_RT, CPU isolation, and cache partitioning for real-time guests
- Jailhouse, Bao, Xen on ARM, and seL4 VMM configuration
- Mixed-criticality system design and freedom-from-interference analysis
- OpenAMP, remoteproc, and RPMsg for asymmetric multiprocessing
- Firecracker, Cloud Hypervisor, Kata Containers, and KubeVirt
- Confidential computing (SEV-SNP, TDX, Arm CCA) and vTPM attestation
- Packer, cloud-init, and Ansible for golden image pipelines
- PTP time synchronization in virtualized environments
- Virtual commissioning, digital twins, and soft PLC deployment