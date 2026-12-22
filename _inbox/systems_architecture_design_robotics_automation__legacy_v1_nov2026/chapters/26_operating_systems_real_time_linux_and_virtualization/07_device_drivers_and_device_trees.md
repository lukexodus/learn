## Device Drivers and Device Trees


### Overview

A **device driver** is kernel code that translates between a hardware device and the kernel's generic subsystem interfaces (networking, input, IIO, PWM, GPIO, block, and others). A **Device Tree** (DT) is a data structure, compiled from human-readable source into a flattened binary blob, that describes the non-discoverable hardware of a board: which peripherals exist, where their registers are, which interrupts, clocks, GPIOs, regulators, and pins they use, and how they are wired together. The bootloader hands this blob to the kernel. The kernel uses it to create devices and bind drivers to them, so one kernel image can support many boards without board-specific C code.

For robotics and automation, this matters in three ways. Sensors, motor drivers, fieldbus controllers, and co-processors are attached to SoCs through buses that cannot enumerate themselves (SPI, I2C, memory-mapped IP blocks, GPIO), so the DT is the only description of the hardware. Driver behavior (threaded interrupts, locking, DMA) sets the latency floor of real-time control loops. And board bring-up for custom carrier boards is mostly DT work plus the occasional driver.

**Key Points**

- The **driver model** matches *devices* to *drivers* on a *bus*. Matching is data-driven: on DT systems the `compatible` string in a node is matched against the driver's `of_match_table`.
- The DT describes hardware, not configuration policy. A DT node says "an IMU is on SPI1, chip select 0, interrupt on GPIO 7". It does not say how the application uses it.
- Prefer an existing mainline driver plus a DT node over writing a driver. Write a driver only when no suitable one exists.
- Drivers should use managed resources (`devm_*`), the unified property API (`device_property_*`), and deferred probing (`-EPROBE_DEFER`) to stay correct across boot orders.
- For real-time systems, driver choices (hard vs threaded interrupts, which lock types, how long interrupts stay masked) bound worst-case latency. A bad driver can negate an otherwise well-tuned real-time kernel.
- DT bindings are formal, schema-validated contracts. Treat DT properties as a stable ABI.
- Behavior and API names vary by kernel version. Verify against the documentation and headers of the kernel in use.

### Fundamentals Refresher

| Term | Meaning |
| --- | --- |
| Bus | A device attachment mechanism with a matching policy (platform, SPI, I2C, PCI, USB, and others) |
| Device | The kernel's representation of a hardware instance (`struct device`) |
| Driver | Code bound to devices that match it (`struct device_driver`) |
| Probe | Driver callback invoked when a matching device and driver meet. It claims resources and registers with subsystems |
| Platform device | A device on a bus without enumeration, such as an SoC peripheral described by DT |
| DTS / DTSI | Device Tree Source / include file. `.dtsi` holds shared (SoC-level) content, `.dts` the board |
| DTB / DTBO | Compiled Device Tree Blob / compiled overlay blob |
| `dtc` | The Device Tree Compiler |
| Phandle | A 32-bit handle that lets one node reference another (for example a clock provider) |
| Binding | The documented schema of nodes and properties for a device type |
| Overlay | A DT fragment applied on top of a base tree to add or modify nodes |
| `devm_*` | Device-managed resource APIs whose resources are released automatically when the driver unbinds |
| Threaded IRQ | An interrupt whose handler body runs in a schedulable kernel thread (`irq/<N>-<name>`) |
| MMIO | Memory-mapped I/O: device registers accessed through ordinary load/store instructions with special accessors |

### The Linux Driver Model

**Core Objects**

- **`struct bus_type`** defines how devices and drivers on a bus match (`match()`), and how binding proceeds (`probe()`).
- **`struct device`** represents one device and carries its firmware node (`of_node` or ACPI node), driver data, and resource list.
- **`struct device_driver`** names the driver and holds its match tables and callbacks.
- **Classes** (`/sys/class/...`) group devices by function (for example `net`, `input`, `pwm`) regardless of bus.
- **sysfs** exposes the model: `/sys/bus/<bus>/devices`, `/sys/bus/<bus>/drivers`, `/sys/class/`, and symlinks such as `driver` and `of_node`.

**Binding Flow**

Device registration and driver registration are independent and can happen in either order. Binding is attempted whenever one of them appears.

```mermaid
flowchart TD
    A["Device added (from DT node, ACPI, bus enumeration)"] --> B["Driver core tries every driver on that bus"]
    C["Driver registered (module load or built in)"] --> D["Driver core tries every device on that bus"]
    B --> E{"bus match(): compatible, id_table, or name matches?"}
    D --> E
    E -->|no| F["Stay unbound, wait for a later driver or device"]
    E -->|yes| G["driver probe(dev)"]
    G --> H{"Result"}
    H -->|"0"| I["Bound: device appears under driver in sysfs"]
    H -->|"-EPROBE_DEFER"| J["Dependency missing: retried later on the deferred list"]
    H -->|"other error"| K["Probe failed: managed resources released"]
```

**Platform Bus Match Order** (conceptually, version dependent): an explicit `driver_override`, then the OF `compatible` table, then ACPI IDs, then the driver's `id_table`, and finally a name comparison.

**Compatible List Semantics:** a node can list several strings from most to least specific, such as `"acme,motor-ctrl-v2", "acme,motor-ctrl-v1"`. A driver matches if it supports any entry. Earlier entries rank better when several drivers match.

**Autoloading:** the driver core emits a `MODALIAS` uevent such as `of:NmotorT(null)Cacme,motor-ctrl-v1`. `MODULE_DEVICE_TABLE(of, ...)` records the aliases so that `udev` and `kmod` load the right module automatically.

### Driver Categories and Subsystem Selection

A driver should plug into the subsystem that matches its function, so user space gets a standard interface and generic tools work. A custom character device is the last resort.

| Function | Subsystem | User-space interface |
| --- | --- | --- |
| IMU, ADC, DAC, encoders, force sensors | IIO (Industrial I/O) | `/sys/bus/iio/devices/`, `/dev/iio:deviceN` with buffers, libiio |
| Network, CAN, fieldbus NICs | Network stack (`net_device`), SocketCAN | `ip link`, sockets |
| Buttons, joysticks, rotary inputs | Input | `/dev/input/event*` |
| GPIO lines | gpiolib | `/dev/gpiochipN`, libgpiod |
| PWM outputs (servos, motor drives) | PWM | `/sys/class/pwm/`, consumers via DT `pwms` |
| Serial devices | TTY, serdev | `/dev/ttyXXX` |
| Temperature, voltage, fans | hwmon, thermal | sysfs |
| Cameras, depth sensors | V4L2 / media controller | `/dev/videoN` |
| Audio codecs | ALSA / ASoC | `/dev/snd/*` |
| Co-processors (Cortex-M/R) | remoteproc, rpmsg | `/sys/class/remoteproc/`, `/dev/rpmsg*` |
| Watchdogs | watchdog | `/dev/watchdog*` |
| Storage | block, MTD, MMC | block devices |
| Anything without a fit | Misc or character device (`miscdevice`, `cdev`) | Custom `ioctl` ABI (hard to maintain) |

Supporting frameworks used *inside* drivers include `regmap` (register access over MMIO, SPI, I2C), `clk`, `regulator`, `reset`, `pinctrl`, `dmaengine`, and `gpiod`.

### Why Device Trees

**The Problem:** on PCI and USB the hardware can enumerate itself. An SoC peripheral at a fixed address, an I2C sensor, or an SPI-attached chip cannot. Before DT, each ARM board needed C "board files" that hard-coded device addresses and wiring into the kernel, which did not scale across thousands of boards.

**Hardware Description Mechanisms**

| Platform type | How devices are described |
| --- | --- |
| ARM, ARM64, RISC-V, PowerPC, MIPS embedded | Device Tree (primary) |
| x86 PCs and servers, many ARM servers | ACPI tables plus bus enumeration |
| PCI/PCIe, USB, Thunderbolt | Self-describing (descriptors, config space). DT nodes are optional extras |
| Microcontroller RTOSs (for example Zephyr) | Also use devicetree syntax, with different tooling [Unverified for specific RTOS versions] |

The DT is OS-independent. Linux, U-Boot, and other software read the same description. The Linux kernel tree hosts the canonical bindings and many board DTS files.

### Device Tree Language

**Basic Structure**

A tree of **nodes**, each containing **properties** (name/value pairs) and child nodes. Node names have the form `name@unit-address`, where the unit address equals the first address in the node's `reg`.

```dts
/dts-v1/;
#include <dt-bindings/gpio/gpio.h>
#include <dt-bindings/interrupt-controller/irq.h>
#include "vendor-soc.dtsi"                    /* SoC-level description */

/ {
	model = "Acme Robot Controller Rev B";
	compatible = "acme,robot-ctrl-b", "vendor,soc-x";   /* most specific first */
	#address-cells = <2>;
	#size-cells = <2>;

	chosen {
		stdout-path = "serial0:115200n8";
	};

	aliases {
		serial0 = &uart0;
		can0    = &mcp_can;
	};

	memory@80000000 {
		device_type = "memory";
		reg = <0x0 0x80000000 0x0 0x40000000>;     /* 1 GiB at 0x80000000 */
	};

	reserved-memory {
		#address-cells = <2>;
		#size-cells = <2>;
		ranges;
		rt_shared: rt-shared@bf000000 {
			compatible = "shared-dma-pool";
			reg = <0x0 0xbf000000 0x0 0x00100000>;  /* 1 MiB */
			no-map;
		};
	};

	reg_3v3: regulator-3v3 {
		compatible = "regulator-fixed";
		regulator-name = "3v3";
		regulator-min-microvolt = <3300000>;
		regulator-max-microvolt = <3300000>;
		regulator-always-on;
	};

	osc_can: oscillator-can {
		compatible = "fixed-clock";
		#clock-cells = <0>;
		clock-frequency = <16000000>;
	};
};

&uart0 { status = "okay"; };                       /* enable a node defined in the .dtsi */
```

**Property Value Types**

| Syntax | Meaning |
| --- | --- |
| `"text"`, `"a", "b"` | String, string list |
| `<0x10 0x20>` | Array of 32-bit cells (big-endian in the blob) |
| `/bits/ 8 <0x01 0x02>` | Cells of another width (8, 16, 32, 64) |
| `[00 11 22]` | Raw byte string |
| `<&label>` | Phandle reference to a labeled node |
| `<&gpio0 18 GPIO_ACTIVE_LOW>` | Phandle plus specifier cells whose count the target defines |
| `property;` | Boolean (presence means true) |
| `&label { ... };` | Modify an existing labeled node |
| `/delete-property/ name;`, `/delete-node/ name;` | Remove content inherited from an include |

**Frequently Used Standard Properties**

| Property | Purpose |
| --- | --- |
| `compatible` | Strings that select the driver. Format `vendor,device` |
| `reg` | Address and size (or bus address such as I2C slave address or SPI chip select) |
| `#address-cells`, `#size-cells` | How many 32-bit cells child `reg` entries use for address and size |
| `ranges`, `dma-ranges` | Translate child address spaces to the parent (CPU view and DMA view) |
| `status` | `"okay"` (default), `"disabled"`, `"reserved"`, `"fail"`. Non-okay nodes get no device |
| `interrupts`, `interrupts-extended`, `interrupt-parent`, `interrupt-controller`, `#interrupt-cells` | Interrupt wiring |
| `clocks`, `clock-names`, `#clock-cells` | Clock inputs and providers |
| `resets`, `reset-names` | Reset lines |
| `<name>-gpios`, `gpio-controller`, `#gpio-cells` | GPIO consumers and providers |
| `pinctrl-names`, `pinctrl-0` | Pin multiplexing states |
| `<name>-supply` | Regulator inputs |
| `power-domains`, `iommus`, `dmas`, `dma-names`, `phys`, `pwms` | Power domains, IOMMU, DMA channels, PHYs, PWM channels |
| `memory-region` | Reference to a `reserved-memory` node |
| `label`, `linux,code`, `linux,default-trigger` | Names and Linux-specific hints (in bindings) |

**Address Translation**

A parent bus node with `ranges = <child_base parent_base length>` maps a child address $A_{child}$ to the parent space:

$$A_{parent} = A_{child} - B_{child} + B_{parent}, \quad B_{child} \le A_{child} < B_{child} + L$$

An empty `ranges;` means a 1:1 mapping. Without a `ranges` property, children are not memory-mapped into the parent (for example I2C and SPI children, whose `reg` is a bus address). A `reg` entry occupies `#address-cells + #size-cells` cells of the *parent*.

**Interrupt Specifier Conventions** (controller-defined; check the controller binding)

| Controller type | Cells | Example |
| --- | --- | --- |
| ARM GIC | 3: type, number, flags | `<GIC_SPI 45 IRQ_TYPE_LEVEL_HIGH>` (DT SPI number is the hardware ID minus 32) |
| GPIO-based interrupt controller | 2: line, flags | `<7 IRQ_TYPE_EDGE_FALLING>` |

Trigger flags: `IRQ_TYPE_EDGE_RISING` (1), `IRQ_TYPE_EDGE_FALLING` (2), `IRQ_TYPE_EDGE_BOTH` (3), `IRQ_TYPE_LEVEL_HIGH` (4), `IRQ_TYPE_LEVEL_LOW` (8).

### Describing Resources: Clocks, GPIO, Pins, Regulators, DMA

```dts
&spi1 {
	status = "okay";
	pinctrl-names = "default";
	pinctrl-0 = <&spi1_pins>;
	cs-gpios = <&gpio0 18 GPIO_ACTIVE_LOW>;

	imu@0 {                                      /* mainline IIO driver: DT only, no new code */
		compatible = "invensense,icm42688";
		reg = <0>;                           /* chip select 0 */
		spi-max-frequency = <12000000>;
		interrupt-parent = <&gpio1>;
		interrupts = <7 IRQ_TYPE_EDGE_FALLING>;
		vdd-supply = <&reg_3v3>;
		vddio-supply = <&reg_3v3>;
	};

	mcp_can: can@1 {                             /* SPI CAN controller, driven by SocketCAN */
		compatible = "microchip,mcp2515";
		reg = <1>;                           /* chip select 1 */
		spi-max-frequency = <10000000>;
		clocks = <&osc_can>;                 /* 16 MHz oscillator on the board */
		interrupt-parent = <&gpio1>;
		interrupts = <9 IRQ_TYPE_LEVEL_LOW>;
		vdd-supply = <&reg_3v3>;
	};
};

&pinctrl {
	spi1_pins: spi1-pins {                       /* property names are pin controller specific */
		pins = "gpio16", "gpio17", "gpio19";
		function = "spi1";
		bias-disable;
	};
};
```

Check each binding in `Documentation/devicetree/bindings/` for the exact property names and required supplies, since they differ per device and per pin controller [Unverified for the exact parts above on every kernel version].

**Resource Consumer Reference**

| Resource | DT consumer properties | Driver API |
| --- | --- | --- |
| Clock | `clocks = <&provider N>; clock-names = "core";` | `devm_clk_get(dev, "core")`, `clk_prepare_enable()`, or `devm_clk_get_enabled()` (newer kernels) |
| Regulator | `vdd-supply = <&reg>;` | `devm_regulator_get(dev, "vdd")`, `regulator_enable()` |
| GPIO | `reset-gpios = <&gpio0 5 GPIO_ACTIVE_LOW>;` | `devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH)` |
| Interrupt | `interrupts = <...>;` | `platform_get_irq()`, `of_irq_get()`, or `spi->irq`/`client->irq` |
| Reset line | `resets = <&rst 3>;` | `devm_reset_control_get()` |
| Pin state | `pinctrl-0 = <&state>;` | Applied by the driver core before probe |
| DMA channel | `dmas = <&dma 4>; dma-names = "rx";` | `dma_request_chan(dev, "rx")` |
| PWM | `pwms = <&pwm0 0 20000000 0>;` (channel, period in ns, flags) | `devm_pwm_get(dev, NULL)` |
| Reserved memory | `memory-region = <&rt_shared>;` | `of_reserved_mem_*`, `dma_declare_coherent_memory` style helpers |

### DTB Format, Compilation, and Boot Handoff

**Flattened Device Tree Layout** (all fields big-endian)

| Part | Content |
| --- | --- |
| Header | `magic = 0xd00dfeed`, `totalsize`, `off_dt_struct`, `off_dt_strings`, `off_mem_rsvmap`, `version`, `last_comp_version`, `boot_cpuid_phys`, `size_dt_strings`, `size_dt_struct` |
| Memory reservation map | Physical regions the kernel must not use |
| Structure block | Token stream: `FDT_BEGIN_NODE` (1), `FDT_END_NODE` (2), `FDT_PROP` (3), `FDT_NOP` (4), `FDT_END` (9) |
| Strings block | Property names, stored once and referenced by offset |

**Boot Sequence**

```mermaid
sequenceDiagram
    participant BL as Bootloader (for example U-Boot)
    participant K as Kernel early boot
    participant OF as OF core (drivers/of)
    participant DC as Driver core
    participant DR as Drivers
    BL->>BL: load kernel image and DTB (apply overlays, edit chosen/bootargs)
    BL->>K: jump with DTB address (arm64: x0, Arm32: r2, RISC-V: a1)
    K->>OF: unflatten DTB into struct device_node tree
    OF->>OF: early scan: memory, reserved-memory, chosen, CPUs
    K->>OF: of_platform_populate() creates platform devices
    OF->>DC: register platform_device for each node with compatible
    DR->>DC: platform_driver_register() (module load or built in)
    DC->>DR: match compatible then probe()
    DR->>DC: bus drivers (SPI, I2C controllers) register child devices from their DT subnodes
```

**Compile and Inspect**

```bash
# Kernel build integration (preferred): compiles all DTBs for the architecture
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- dtbs

# Standalone compile (preprocess includes first)
cpp -nostdinc -I include -I arch/arm64/boot/dts -undef -x assembler-with-cpp \
    board.dts | dtc -I dts -O dtb -@ -o board.dtb -

# Decompile a blob or the live tree
dtc -I dtb -O dts -o - board.dtb
dtc -I fs  -O dts -o - /sys/firmware/devicetree/base      # live device tree on the target

# Look at one property of the running tree
hexdump -C /proc/device-tree/model
```

`/proc/device-tree` is a symlink to `/sys/firmware/devicetree/base`. The `-@` flag makes `dtc` emit a `__symbols__` node (label-to-path map) so overlays can reference base-tree labels.

**Kernel-Side API**

| Level | Example calls | Notes |
| --- | --- | --- |
| Unified property API | `device_property_read_u32()`, `device_property_present()`, `device_property_read_string()`, `fwnode_*` | Works with DT and ACPI. Preferred in new drivers |
| OF-specific API | `of_property_read_u32()`, `of_find_node_by_path()`, `of_parse_phandle()`, `of_device_is_compatible()` | Use when DT-specific features are needed |
| Resource getters | `platform_get_resource()`, `devm_platform_ioremap_resource()` | Translate `reg` and `interrupts` into usable resources |

### Device Tree Overlays

Overlays modify a base tree after it has been built, for add-on boards, optional peripherals, or per-variant configuration.

**Overlay Source** (fragment syntax, widely supported)

```dts
/dts-v1/;
/plugin/;

#include <dt-bindings/interrupt-controller/irq.h>

/ {
	compatible = "vendor,soc-x";                /* must match the base tree's root compatible, if checked */

	fragment@0 {
		target = <&spi1>;                   /* label from the base tree's __symbols__ */
		__overlay__ {
			#address-cells = <1>;
			#size-cells = <0>;
			status = "okay";

			imu@0 {
				compatible = "invensense,icm42688";
				reg = <0>;
				spi-max-frequency = <10000000>;
				interrupt-parent = <&gpio1>;
				interrupts = <7 IRQ_TYPE_EDGE_FALLING>;
			};
		};
	};
};
```

Newer `dtc` versions also accept a shorter form in `/plugin/` files, `&spi1 { imu@0 { ... }; };`, which the compiler expands into fragments.

**Build and Apply**

```bash
# Compile (-@ records symbol fixups needed for label references)
dtc -@ -I dts -O dtb -o imu.dtbo imu-overlay.dts

# Static merge at build or deploy time
fdtoverlay -i base.dtb -o merged.dtb imu.dtbo

# U-Boot (at the bootloader prompt or in a boot script)
#   fdt addr ${fdt_addr_r}
#   fdt resize 8192
#   load mmc 0:1 ${overlay_addr_r} /boot/imu.dtbo
#   fdt apply ${overlay_addr_r}

# Runtime via configfs, where the kernel provides the interface (vendor kernels commonly do)
mkdir /sys/kernel/config/device_tree/overlays/imu
cat imu.dtbo > /sys/kernel/config/device_tree/overlays/imu/dtbo
cat /sys/kernel/config/device_tree/overlays/imu/status      # "applied" on success
rmdir /sys/kernel/config/device_tree/overlays/imu          # remove (reverse order of application)
```

**Overlay Mechanisms Compared**

| Method | When applied | Notes |
| --- | --- | --- |
| Bootloader overlay (U-Boot `fdt apply`, board vendor boot config such as Raspberry Pi `dtoverlay=` lines) | Before the kernel starts | Most portable and robust. Needs a reboot to change |
| `fdtoverlay` / build-time merge | Image build | Reproducible, no runtime machinery |
| Runtime configfs or in-kernel `of_overlay_fdt_apply()` | After boot | Requires `CONFIG_OF_OVERLAY`. The configfs front end is common in vendor kernels but is not assumed by default upstream [Unverified per kernel]. Drivers must tolerate hot-added and removed devices |

**Limitations:** runtime overlays cannot safely change everything (nodes already used by bound drivers, early-boot data such as memory layout). Overlays are applied in order and removed in reverse order. Keep overlays small and focused on one function.

### Bindings and Schema Validation

Bindings are written as **YAML** schemas (JSON-Schema vocabulary) in `Documentation/devicetree/bindings/`. The `dt-schema` tooling validates DTS files against them.

**Example: Binding for the Motor Controller Used Below**

```yaml
# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
%YAML 1.2
---
$id: http://devicetree.org/schemas/motor/acme,motor-ctrl-v1.yaml#
$schema: http://devicetree.org/meta-schemas/core.yaml#

title: ACME memory-mapped motor controller

maintainers:
  - Jane Doe <jane.doe@example.com>

description: |
  Single-channel PWM motor controller IP block with a fault interrupt.

properties:
  compatible:
    const: acme,motor-ctrl-v1

  reg:
    maxItems: 1

  interrupts:
    maxItems: 1

  clocks:
    maxItems: 1

  clock-names:
    items:
      - const: core

  acme,max-duty:
    $ref: /schemas/types.yaml#/definitions/uint32
    description: Maximum permitted duty value, in controller ticks.
    minimum: 1
    maximum: 65535
    default: 1000

required:
  - compatible
  - reg
  - interrupts
  - clocks
  - clock-names

additionalProperties: false

examples:
  - |
    #include <dt-bindings/interrupt-controller/arm-gic.h>

    motor-controller@40010000 {
        compatible = "acme,motor-ctrl-v1";
        reg = <0x40010000 0x1000>;
        interrupts = <GIC_SPI 45 IRQ_TYPE_LEVEL_HIGH>;
        clocks = <&clk_peri 12>;
        clock-names = "core";
        acme,max-duty = <2000>;
    };
```

**Validation Commands (in the kernel source tree, with `dtschema` installed)**

```bash
make dt_binding_check DT_SCHEMA_FILES=acme,motor-ctrl-v1.yaml   # check the schema and its example
make ARCH=arm64 dtbs_check DT_SCHEMA_FILES=acme,motor-ctrl-v1.yaml
```

**Binding Design Rules**

- Describe hardware (registers, wiring, capabilities), not software policy or driver tunables.
- Vendor-specific properties carry a registered vendor prefix (`acme,max-duty`). Generic properties come from the common bindings.
- Add new `compatible` strings for new hardware revisions rather than overloading old ones. Use a fallback entry for compatible revisions (`"acme,motor-ctrl-v2", "acme,motor-ctrl-v1"`).
- Treat bindings as an ABI: old DTBs should continue to work with newer kernels.
- In upstream submissions, the binding, the driver, and the DTS change go in separate patches.

### From Node to Device: How Devices Are Created

| Where the node lives | Who creates the kernel device |
| --- | --- |
| Child of the root or of `simple-bus`, `simple-mfd`, and similar bus nodes (with `compatible`, `status` okay) | `of_platform_populate()` creates a `platform_device` |
| Child of an SPI controller node | The SPI controller driver registers `spi_device` children (chip select from `reg`) |
| Child of an I2C controller node | The I2C adapter registers `i2c_client` children (slave address from `reg`) |
| Child of a PCI or USB device node (optional) | Device enumerated by hardware. The DT node is attached for extra properties (wiring, supplies) |
| Interrupt, clock, GPIO, and regulator *provider* nodes | Their own drivers bind. Consumers wait for them (`-EPROBE_DEFER` or device links) |
| Nodes with `status = "disabled"` | No device is created |

**Probe Ordering:** consumers may probe before their providers. `fw_devlink` derives dependencies from DT properties (`clocks`, `interrupts`, `*-supply`, and others) and orders probing and suspend/resume accordingly. Drivers must still return `-EPROBE_DEFER` when a resource is not available yet (usually via `dev_err_probe()`, which quietly records the reason).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img">
<title>Device Tree to Driver Binding Pipeline (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Device Tree to Driver Binding Pipeline (svg_diagram)</text>
<rect x="20" y="45" width="230" height="285" rx="10" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="135" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Build time and boot</text>
<rect x="38" y="82" width="194" height="40" rx="6" fill="#fff" stroke="#b7791f" />
<text x="135" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">board.dts + soc.dtsi + bindings</text>
<rect x="38" y="140" width="194" height="40" rx="6" fill="#fff" stroke="#b7791f" />
<text x="135" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">dtc compiles to board.dtb (+ .dtbo)</text>
<rect x="38" y="198" width="194" height="40" rx="6" fill="#fff" stroke="#b7791f" />
<text x="135" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Bootloader applies overlays</text>
<rect x="38" y="256" width="194" height="40" rx="6" fill="#fff" stroke="#b7791f" />
<text x="135" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">DTB address passed to kernel</text>
<line x1="135" y1="122" x2="135" y2="140" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<line x1="135" y1="180" x2="135" y2="198" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<line x1="135" y1="238" x2="135" y2="256" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<rect x="285" y="45" width="260" height="285" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="415" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Kernel</text>
<rect x="303" y="82" width="224" height="40" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="415" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">unflatten: struct device_node tree</text>
<rect x="303" y="140" width="224" height="40" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="415" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">platform / spi / i2c devices created</text>
<rect x="303" y="198" width="224" height="40" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="415" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">driver core: compatible matches of_match_table</text>
<rect x="303" y="256" width="224" height="40" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="415" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">probe(): clk, irq, gpio, regs via devm</text>
<line x1="415" y1="122" x2="415" y2="140" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<line x1="415" y1="180" x2="415" y2="198" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<line x1="415" y1="238" x2="415" y2="256" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<line x1="250" y1="276" x2="285" y2="276" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<rect x="580" y="45" width="200" height="285" rx="10" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="680" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Subsystems and user space</text>
<rect x="596" y="82" width="168" height="34" rx="6" fill="#fff" stroke="#2f855a" />
<text x="680" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">IIO: imu, adc</text>
<rect x="596" y="126" width="168" height="34" rx="6" fill="#fff" stroke="#2f855a" />
<text x="680" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">SocketCAN: can0</text>
<rect x="596" y="170" width="168" height="34" rx="6" fill="#fff" stroke="#2f855a" />
<text x="680" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">PWM, GPIO, input, hwmon</text>
<rect x="596" y="214" width="168" height="34" rx="6" fill="#fff" stroke="#2f855a" />
<text x="680" y="236" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">remoteproc / rpmsg</text>
<rect x="596" y="258" width="168" height="38" rx="6" fill="#fff" stroke="#2f855a" />
<text x="680" y="274" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">/dev, sysfs, netlink</text>
<text x="680" y="288" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">robot application</text>
<line x1="527" y1="276" x2="580" y2="276" stroke="#333" stroke-width="2" marker-end="url(#dt)" />
<rect x="20" y="355" width="760" height="95" rx="8" fill="#f7fafc" stroke="#4a5568" stroke-width="2" />
<text x="400" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111">Latency-relevant points</text>
<text x="400" y="398" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Interrupt wiring and trigger type in DT decide hard vs threaded handling and wake-up path</text>
<text x="400" y="416" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">CPU idle-states, OPP tables, and thermal nodes in DT set exit latency and frequency jitter</text>
<text x="400" y="434" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Driver locking and interrupt-off sections set the worst-case floor</text>
</svg>

### Writing a Platform Driver

**Scenario:** a memory-mapped motor controller IP block with three registers, a clock, one fault interrupt, and an optional DT property for the maximum permitted duty.

**Device Tree Node** (matching the binding above)

```dts
motor0: motor-controller@40010000 {
	compatible = "acme,motor-ctrl-v1";
	reg = <0x40010000 0x1000>;
	interrupts = <GIC_SPI 45 IRQ_TYPE_LEVEL_HIGH>;
	clocks = <&clk_peri 12>;
	clock-names = "core";
	acme,max-duty = <2000>;
};
```

**Driver (illustrative, `acme_motor.c`)**

```c
// SPDX-License-Identifier: GPL-2.0
/* Illustrative platform driver for a memory-mapped motor controller. */
#include <linux/bits.h>
#include <linux/clk.h>
#include <linux/device.h>
#include <linux/err.h>
#include <linux/interrupt.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/mutex.h>
#include <linux/of.h>
#include <linux/platform_device.h>
#include <linux/property.h>
#include <linux/sysfs.h>

#define ACME_REG_CTRL      0x00
#define ACME_REG_DUTY      0x04
#define ACME_REG_STATUS    0x08

#define ACME_CTRL_EN       BIT(0)
#define ACME_STATUS_FAULT  BIT(0)

struct acme_motor {
	struct device *dev;
	void __iomem  *base;
	struct clk    *clk;
	struct mutex   lock;       /* serializes CTRL and DUTY updates (process context only) */
	u32            max_duty;
};

/* Hard-IRQ part: minimal. Only decide whether the interrupt is ours. */
static irqreturn_t acme_hardirq(int irq, void *data)
{
	struct acme_motor *m = data;

	if (!(readl(m->base + ACME_REG_STATUS) & ACME_STATUS_FAULT))
		return IRQ_NONE;
	return IRQ_WAKE_THREAD;
}

/* Threaded part: may sleep, so it can take a mutex. Fails safe on a hardware fault. */
static irqreturn_t acme_irq_thread(int irq, void *data)
{
	struct acme_motor *m = data;

	mutex_lock(&m->lock);
	writel(0, m->base + ACME_REG_DUTY);                    /* zero output first */
	writel(0, m->base + ACME_REG_CTRL);                    /* then disable the power stage */
	writel(ACME_STATUS_FAULT, m->base + ACME_REG_STATUS);  /* write-1-to-clear (device specific) */
	mutex_unlock(&m->lock);

	dev_err_ratelimited(m->dev, "hardware fault: output disabled\n");
	return IRQ_HANDLED;
}

static ssize_t duty_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct acme_motor *m = dev_get_drvdata(dev);

	return sysfs_emit(buf, "%u\n", readl(m->base + ACME_REG_DUTY));
}

static ssize_t duty_store(struct device *dev, struct device_attribute *attr,
			  const char *buf, size_t count)
{
	struct acme_motor *m = dev_get_drvdata(dev);
	u32 val;
	int ret;

	ret = kstrtou32(buf, 0, &val);
	if (ret)
		return ret;
	if (val > m->max_duty)
		return -ERANGE;

	mutex_lock(&m->lock);
	writel(val, m->base + ACME_REG_DUTY);
	mutex_unlock(&m->lock);
	return count;
}
static DEVICE_ATTR_RW(duty);

static ssize_t enable_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct acme_motor *m = dev_get_drvdata(dev);

	return sysfs_emit(buf, "%d\n", !!(readl(m->base + ACME_REG_CTRL) & ACME_CTRL_EN));
}

static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
			    const char *buf, size_t count)
{
	struct acme_motor *m = dev_get_drvdata(dev);
	bool on;
	u32 ctrl;
	int ret;

	ret = kstrtobool(buf, &on);
	if (ret)
		return ret;

	mutex_lock(&m->lock);
	ctrl = readl(m->base + ACME_REG_CTRL);
	ctrl = on ? (ctrl | ACME_CTRL_EN) : (ctrl & ~ACME_CTRL_EN);
	writel(ctrl, m->base + ACME_REG_CTRL);
	mutex_unlock(&m->lock);
	return count;
}
static DEVICE_ATTR_RW(enable);

static struct attribute *acme_attrs[] = {
	&dev_attr_duty.attr,
	&dev_attr_enable.attr,
	NULL,
};
ATTRIBUTE_GROUPS(acme);        /* creates acme_groups; attached by the core after a successful probe */

static int acme_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct acme_motor *m;
	int irq, ret;

	m = devm_kzalloc(dev, sizeof(*m), GFP_KERNEL);
	if (!m)
		return -ENOMEM;
	m->dev = dev;
	mutex_init(&m->lock);

	m->base = devm_platform_ioremap_resource(pdev, 0);
	if (IS_ERR(m->base))
		return PTR_ERR(m->base);

	/* Get and enable the clock; deferral is reported quietly by dev_err_probe(). */
	m->clk = devm_clk_get_enabled(dev, "core");
	if (IS_ERR(m->clk))
		return dev_err_probe(dev, PTR_ERR(m->clk), "failed to get core clock\n");

	if (device_property_read_u32(dev, "acme,max-duty", &m->max_duty))
		m->max_duty = 1000;                           /* documented default */

	/* Known safe state before any interrupt can fire. */
	writel(0, m->base + ACME_REG_DUTY);
	writel(0, m->base + ACME_REG_CTRL);

	irq = platform_get_irq(pdev, 0);
	if (irq < 0)
		return irq;

	ret = devm_request_threaded_irq(dev, irq, acme_hardirq, acme_irq_thread,
					IRQF_ONESHOT, dev_name(dev), m);
	if (ret)
		return dev_err_probe(dev, ret, "failed to request irq %d\n", irq);

	platform_set_drvdata(pdev, m);
	dev_info(dev, "registered, max_duty=%u\n", m->max_duty);
	return 0;
}

/* Kernels 6.11 and later: remove returns void. Earlier kernels used int
 * (and .remove_new in 6.1 to 6.10 for the void variant). Adapt to the target kernel. */
static void acme_remove(struct platform_device *pdev)
{
	struct acme_motor *m = platform_get_drvdata(pdev);

	/* Leave the hardware in a safe state. devm releases irq and clock after this returns. */
	writel(0, m->base + ACME_REG_DUTY);
	writel(0, m->base + ACME_REG_CTRL);
}

static const struct of_device_id acme_of_match[] = {
	{ .compatible = "acme,motor-ctrl-v1" },
	{ /* sentinel */ }
};
MODULE_DEVICE_TABLE(of, acme_of_match);

static struct platform_driver acme_driver = {
	.probe  = acme_probe,
	.remove = acme_remove,
	.driver = {
		.name           = "acme-motor",
		.of_match_table = acme_of_match,
		.dev_groups     = acme_groups,
	},
};
module_platform_driver(acme_driver);

MODULE_DESCRIPTION("ACME motor controller driver (illustrative)");
MODULE_AUTHOR("Jane Doe <jane.doe@example.com>");
MODULE_LICENSE("GPL");
```

**Out-of-Tree Build**

```make
# Makefile (recipe lines start with a tab)
obj-m += acme_motor.o
KDIR ?= /lib/modules/$(shell uname -r)/build

all:
	$(MAKE) -C $(KDIR) M=$(CURDIR) modules
clean:
	$(MAKE) -C $(KDIR) M=$(CURDIR) clean
```

```bash
# Cross-compile against a kernel build tree
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- KDIR=/path/to/kernel-build
```

**Verify Binding and Operation**

```bash
sudo insmod acme_motor.ko                       # or modprobe after installing into /lib/modules
ls /sys/bus/platform/devices | grep motor
readlink /sys/bus/platform/devices/40010000.motor-controller/driver
cat /sys/bus/platform/devices/40010000.motor-controller/modalias
echo 500 | sudo tee /sys/bus/platform/devices/40010000.motor-controller/duty
echo 1   | sudo tee /sys/bus/platform/devices/40010000.motor-controller/enable
```

**Output** (illustrative format)



```
[  4.512] acme-motor 40010000.motor-controller: registered, max_duty=2000
../../../../bus/platform/drivers/acme-motor
of:Nmotor-controllerT(null)Cacme,motor-ctrl-v1
```

**Design Notes**

| Choice | Reason |
| --- | --- |
| `devm_*` for memory, ioremap, clock, IRQ | Automatic reverse-order cleanup on failure and on unbind |
| `dev_err_probe()` | Handles `-EPROBE_DEFER` without log noise and records the reason in `devices_deferred` |
| `device_property_*` | Same code works with DT and ACPI properties |
| Safe hardware state before IRQ registration | An interrupt can arrive the moment the handler is installed |
| `dev_groups` for sysfs attributes | Attributes appear only after probe finishes, with no race against `drvdata` setup |
| Threaded IRQ with a minimal hard handler | Keeps interrupt-off time short, and the thread can use mutexes |
| Fail-safe action in `remove` | Unbinding must not leave an actuator driven |
| Mutex, not spinlock | All register updates run in process context in this example |

### Bus-Attached Drivers: SPI and I2C

**Prefer a mainline Driver and a DT Node.** The IMU and CAN controller in the earlier DT example need no new C code if the kernel config enables the corresponding drivers (the IIO InvenSense ICM-42600 family driver and the `mcp251x` SocketCAN driver, respectively [Unverified: confirm availability in the target kernel version]).

```bash
# CAN controller brought up through SocketCAN
ip link set can0 up type can bitrate 1000000
candump can0

# IIO device inspection
ls /sys/bus/iio/devices/iio:device0/
cat /sys/bus/iio/devices/iio:device0/in_accel_x_raw
iio_info                                  # libiio tool
```

**Skeleton of an SPI Driver using `regmap`**

```c
#include <linux/module.h>
#include <linux/of.h>
#include <linux/regmap.h>
#include <linux/spi/spi.h>

static const struct regmap_config acme_regmap_cfg = {
	.reg_bits        = 8,
	.val_bits        = 8,
	.read_flag_mask  = 0x80,          /* device convention: bit 7 set for reads */
	.max_register    = 0x7f,
};

static int acme_spi_probe(struct spi_device *spi)
{
	struct regmap *map;
	unsigned int id;
	int ret;

	map = devm_regmap_init_spi(spi, &acme_regmap_cfg);
	if (IS_ERR(map))
		return dev_err_probe(&spi->dev, PTR_ERR(map), "regmap init failed\n");

	ret = regmap_read(map, 0x00, &id);                  /* WHO_AM_I style register */
	if (ret)
		return ret;
	dev_info(&spi->dev, "chip id 0x%02x, irq %d\n", id, spi->irq);
	return 0;
}

static const struct of_device_id acme_spi_of[] = {
	{ .compatible = "acme,imu6" },
	{ }
};
MODULE_DEVICE_TABLE(of, acme_spi_of);

static const struct spi_device_id acme_spi_ids[] = {
	{ "imu6" },
	{ }
};
MODULE_DEVICE_TABLE(spi, acme_spi_ids);

static struct spi_driver acme_spi_driver = {
	.driver   = { .name = "acme-imu6", .of_match_table = acme_spi_of },
	.probe    = acme_spi_probe,
	.id_table = acme_spi_ids,
};
module_spi_driver(acme_spi_driver);
MODULE_LICENSE("GPL");
```

For I2C the structure is analogous (`struct i2c_driver`, `module_i2c_driver`, `devm_regmap_init_i2c`). Sensor drivers that sample data should register with IIO (with triggers and buffers) rather than invent a custom interface.

### Kernel Context, Concurrency, and DMA

**Execution Contexts**

| Context | May sleep? | Typical allocation flag | Notes |
| --- | --- | --- | --- |
| Process (probe, sysfs, ioctl, workqueue, threaded IRQ) | Yes | `GFP_KERNEL` | Can take mutexes, call `copy_to_user` |
| Hard IRQ handler | No | `GFP_ATOMIC` | Keep minimal. Only raw-lock-safe operations on real-time kernels |
| Softirq / tasklet | No | `GFP_ATOMIC` | Network and block completion paths |
| Atomic sections (spinlock held, IRQs off) | No | `GFP_ATOMIC` | `might_sleep()` and `CONFIG_DEBUG_ATOMIC_SLEEP` catch violations |

**Locking Choices**

| Primitive | Use when |
| --- | --- |
| `mutex` | Process-context critical sections that may sleep |
| `spinlock_t` | Short sections shared with atomic contexts. Becomes a sleeping lock on PREEMPT_RT |
| `raw_spinlock_t` | Sections that must stay truly atomic (interrupt controllers, core timers, hard-IRQ-only data) |
| `atomic_t`, `READ_ONCE/WRITE_ONCE`, RCU | Lock-free counters and read-mostly data |
| `completion`, `wait_queue_head_t` | Waiting for events, such as a transfer completing |
| `local_lock_t` | Per-CPU data protection (replaces open-coded `local_irq_disable()` on real-time kernels) |

**MMIO Accessors**

| Accessor | Behavior |
| --- | --- |
| `readl()` / `writel()` | Ordered with respect to other device and memory accesses. Default choice |
| `readl_relaxed()` / `writel_relaxed()` | No implicit barriers. Use only with deliberate ordering |
| `ioread32()` / `iowrite32()` | Work for both MMIO and port I/O |
| Posted writes | A write may complete later. Read a register back to flush when ordering matters |

**DMA**

| Concept | Notes |
| --- | --- |
| Coherent buffers | `dma_alloc_coherent()` returns memory visible to both CPU and device without explicit cache maintenance |
| Streaming mappings | `dma_map_single()`/`dma_map_sg()` with `dma_sync_*` calls for ownership transfer |
| Addressing | Set masks with `dma_set_mask_and_coherent()`. DT `dma-ranges` and IOMMU nodes describe translations |
| dmaengine | Request channels via DT (`dmas`, `dma-names`) for peripheral DMA |
| High-bandwidth sensors | Camera and LiDAR pipelines use `videobuf2` with contiguous or scatter-gather DMA buffers |

**Lifetime Pitfalls**

- A device can be unbound while user space still holds a file descriptor. Use reference counting, and make operations fail cleanly after removal.
- Do not touch device registers after `remove()` returns. `devm` resources (IRQ, clock) are released after `remove()`, so shut the hardware down inside it.
- Never free memory that an interrupt handler or DMA engine may still use.
- Handlers installed with `devm_request_irq()` can run as soon as the call returns, so all state they use must be initialized before it.

### Real-Time Considerations for Drivers

Latency from an external event to application response is composed of the pieces below. Drivers and DT influence every term except the application's own execution.

$$L_{wake} = L_{hw} + L_{irq} + L_{thread} + L_{sched} + L_{ctx}$$

- $L_{hw}$: firmware, bus, and device latency.
- $L_{irq}$: time to the top-half handler, which grows with hard-IRQ-off sections elsewhere in the kernel.
- $L_{thread}$: wake-up of the threaded handler.
- $L_{sched}$: waiting for the scheduler to pick the thread or application.
- $L_{ctx}$: context switch and cache refill.

**Behavior of Locks and Interrupts under PREEMPT_RT** (the fully preemptible kernel configuration that runs most interrupt handlers as threads and converts spinlocks to sleeping locks)

| Mechanism | Stock kernel | PREEMPT_RT |
| --- | --- | --- |
| `spinlock_t` | Spins with preemption disabled | Sleeping lock with priority inheritance |
| `raw_spinlock_t` | Spins | Unchanged. Spins with preemption disabled |
| IRQ handler registered with `request_irq()` | Runs in hard-IRQ context | Runs in a thread, unless `IRQF_NO_THREAD` is set |
| `local_irq_disable()` for per-CPU protection | Masks interrupts | Replaced by `local_lock_t` plus migration disabling in converted code |
| Tasklets / softirqs | Run after hard IRQ | Run in the context of the raising task or `ksoftirqd` |

**Driver Rules for Predictable Latency**

- Keep hard-IRQ handlers tiny: acknowledge, mask if needed, wake the thread. Never take `spinlock_t` in a handler flagged `IRQF_NO_THREAD`, and never sleep there.
- Use `IRQF_ONESHOT` for threaded handlers on level-triggered lines so the line stays masked until the thread finishes.
- Avoid long interrupt-disabled loops, busy-waits with interrupts off, and unbounded polling in drivers.
- Do not allocate memory with sleeping flags where deterministic timing is needed. Pre-allocate in `probe()`.
- Bound bus transactions: SPI and I2C transfers have fixed clock rates, so transfer time is $t_{xfer} \approx \frac{8N}{f_{clk}}$ for $N$ bytes plus controller overhead. Choose clock rates and burst sizes against the loop period.
- Prefer hardware timestamps and hardware triggers (interrupt on data-ready, DMA-driven acquisition) over software polling for sampling.
- Test with the debug options of a development kernel (`CONFIG_DEBUG_ATOMIC_SLEEP`, `CONFIG_PROVE_LOCKING`, `CONFIG_PROVE_RAW_LOCK_NESTING`), then qualify latency on a production configuration without them.

**Priorities and Affinity of Threaded Interrupts**

```bash
ps -eo pid,cls,rtprio,psr,comm | grep 'irq/'                 # list IRQ threads, class, priority, CPU
chrt -f -p 90 "$(pgrep -f 'irq/[0-9]+-can0')"                 # raise the fieldbus IRQ thread
echo 2 > /proc/irq/<N>/smp_affinity_list                      # steer the interrupt (the thread follows)
```

Application threads that consume the data should run below the priority of the IRQ thread that feeds them, and above unrelated work.

**Device Tree Properties That Set Latency Floors**

| DT feature | Effect | Real-time implication |
| --- | --- | --- |
| CPU `idle-states` nodes | Declare entry/exit latency per idle state | Deep states with large exit latency add wake-up jitter |
| `operating-points-v2` (OPP tables), CPU clocks | Frequency scaling choices | Frequency changes alter execution time and add transition jitter |
| Thermal zones and cooling maps | Throttling policy | Throttling can slow control loops under sustained load |
| `status = "disabled"` on unused nodes | Removes devices and their interrupts | Fewer interrupt sources and kernel threads |
| Interrupt routing (`interrupt-parent`, controller selection) | Which controller and line serves a device | Determines affinity options and sharing |
| `reserved-memory` with `no-map` | Memory not touched by the kernel | Dedicated buffers for co-processors and DMA without page-fault or cache surprises |

```dts
cpus {
	idle-states {
		entry-method = "psci";
		CPU_SLEEP: cpu-sleep {
			compatible = "arm,idle-state";
			arm,psci-suspend-param = <0x0010000>;
			entry-latency-us = <40>;                /* illustrative values only */
			exit-latency-us = <100>;
			min-residency-us = <300>;
			local-timer-stop;
		};
	};
};
```

A CPU idle state is eligible only if its exit latency satisfies the active PM QoS constraint: $t_{exit} \le L_{qos}$. A process that holds `/dev/cpu_dma_latency` open with value `0` therefore restricts the system to the shallowest states while it runs.

### Heterogeneous Robotics SoCs: Co-Processors and Shared Memory

Many robotics SoCs combine application cores (Linux) with real-time microcontroller cores. The DT describes the shared resources and the Linux side manages the co-processor lifecycle.

```dts
reserved-memory {
	#address-cells = <2>;
	#size-cells = <2>;
	ranges;

	m4_fw: m4-firmware@a0000000 {
		reg = <0x0 0xa0000000 0x0 0x00200000>;
		no-map;
	};
	vdev0vring0: vdev0vring0@a0200000 {
		reg = <0x0 0xa0200000 0x0 0x2000>;
		no-map;
	};
};

m4_proc: remoteproc-m4 {
	compatible = "vendor,soc-x-cm4";                 /* binding is SoC specific */
	memory-region = <&m4_fw>, <&vdev0vring0>;
	mboxes = <&mailbox 0>, <&mailbox 1>;
	mbox-names = "tx", "rx";
};
```

| Piece | Role |
| --- | --- |
| `remoteproc` | Loads firmware, starts and stops the co-processor |
| `rpmsg` / virtio | Message transport between Linux and the co-processor |
| Mailbox | Doorbell interrupts between cores |
| `reserved-memory` | Firmware image, vring buffers, and shared data regions that Linux must not use |

This pattern lets a hard-real-time control loop run on the microcontroller core while Linux handles perception, planning, and networking. The binding names and properties are SoC specific [Unverified per platform], so use the vendor's binding documentation.

### User-Space Device Access

| Interface | Used for | Real-time suitability | Notes |
| --- | --- | --- | --- |
| `spidev` (`/dev/spidevB.C`) | Raw SPI transfers | Moderate. Each `ioctl` is a syscall into a process-context transfer | Needs a matching device node. Use a compatible accepted by the `spidev` driver, or bind via `driver_override` |
| `i2c-dev` (`/dev/i2c-N`) | Raw I2C access | Moderate | Good for bring-up. Kernel drivers are preferred for production |
| libgpiod (`/dev/gpiochipN`) | GPIO read, write, edge events | Low to moderate for edge events | Replaces the legacy sysfs GPIO interface |
| IIO buffers (`/dev/iio:deviceN`) | Streaming sensor data | Good with hardware triggers | Kernel handles timing, user space reads blocks |
| UIO (`/dev/uioN`) | User-space driver for an MMIO block with one interrupt | Good if the loop is on an isolated, pinned core | Interrupt arrives via `read()`/`poll()` on the device |
| VFIO | Direct device access with IOMMU protection | Good | Used for PCIe devices and DPDK-style stacks |
| `/dev/mem` | Raw physical memory | Poor from a safety standpoint | Avoid. Often disabled by `CONFIG_STRICT_DEVMEM` |

```bash
# SPI device bound to spidev without editing the driver's match table
echo spidev | sudo tee /sys/bus/spi/devices/spi1.0/driver_override
echo spi1.0 | sudo tee /sys/bus/spi/drivers/spidev/bind

# GPIO inspection and event monitoring with libgpiod tools
gpioinfo
gpiomon --num-events=5 --rising-edge gpiochip1 7
```

Command options differ between libgpiod major versions [Unverified for the installed version]. Check `--help`.

### Power Management

| Feature | Description |
| --- | --- |
| Runtime PM | `pm_runtime_enable()`, `pm_runtime_get_sync()`/`pm_runtime_put()` power a device only while in use. Autosuspend delay trades power for latency |
| System sleep | `struct dev_pm_ops` (`DEFINE_SIMPLE_DEV_PM_OPS`) with suspend and resume callbacks |
| Power domains | DT `power-domains` link devices to domain controllers |
| Wake-up | `wakeup-source` DT property and `device_init_wakeup()` |

For control hardware, a runtime-suspended device adds wake-up latency to the first access. Disable runtime autosuspend (or set a long delay) for devices on the control path, and verify behavior after resume from system sleep.

### Debugging and Validation

**Binding and Probe Diagnostics**

```bash
dmesg | grep -i -E 'probe|deferred|dt|of:'
cat /sys/kernel/debug/devices_deferred                     # devices waiting on dependencies, with reasons
ls -l /sys/bus/platform/devices/<dev>/driver               # absent: not bound
ls -l /sys/bus/platform/devices/<dev>/of_node              # link to the DT node
cat /sys/bus/spi/devices/spi1.0/uevent                     # shows OF_COMPATIBLE_* and MODALIAS
echo <dev> > /sys/bus/platform/drivers/<drv>/unbind        # manual unbind
echo <dev> > /sys/bus/platform/drivers/<drv>/bind          # manual bind
modinfo acme_motor | grep -E 'alias|depends'
```

```bash
# Dynamic debug: enable dev_dbg()/pr_debug() output in one file at runtime
echo 'file acme_motor.c +p' > /sys/kernel/debug/dynamic_debug/control

# Boot-time tracing of probe order and duration
#   kernel parameters: initcall_debug  deferred_probe_timeout=10
```

**Common Failure Modes**

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Device never appears in sysfs | Node has `status = "disabled"`, wrong parent, or missing `compatible` | `dtc -I fs -O dts /sys/firmware/devicetree/base`, check the node and its parents |
| Device exists, no driver bound | Driver not built or loaded, or `compatible` mismatch | `modinfo`, `uevent` compatible strings vs `of_match_table`, kernel config |
| Stays on `devices_deferred` | A provider (clock, regulator, GPIO, pin controller, PHY) is missing or disabled | Reason in `devices_deferred`, provider node status |
| `-EINVAL`/`-ENXIO` from `platform_get_irq` | Wrong `interrupts` cell count or missing interrupt controller | `#interrupt-cells` of the parent, `interrupt-parent` |
| Wrong registers touched, bus faults | Wrong `#address-cells`/`ranges` translation or `reg` values | Decompile live tree, check address math against the SoC manual |
| Interrupts never fire or storm | Wrong trigger type (edge vs level), inverted polarity, missing clear in handler | `/proc/interrupts` counts, scope on the interrupt line |
| `can0` or IIO device missing | Bus controller disabled, wrong chip select, wrong supplies | `ls /sys/bus/spi/devices`, supply nodes, `dmesg` |
| Overlay will not apply | Missing `__symbols__` in the base DTB, wrong target label, compatible mismatch | Rebuild base with `-@`, `dtc -I dtb -O dts` and look for `__symbols__` |
| Latency spikes correlated with one device | Long interrupt-off section or non-threaded work in the driver | `irqsoff` tracer, `rtla timerlat`, `cyclictest` under load that exercises the device |

**Static and Dynamic Checks**

| Tool | Purpose |
| --- | --- |
| `dtc -W all`, `make dtbs_check` | DT syntax warnings and schema validation |
| `scripts/checkpatch.pl`, `sparse`, `smatch`, Coccinelle | Style and static analysis for driver code |
| `KASAN`, `KMEMLEAK`, `lockdep`, `DEBUG_ATOMIC_SLEEP` (development kernels) | Memory errors, leaks, locking and sleep-in-atomic bugs |
| Bind/unbind and module load/unload loops | Lifetime and cleanup bugs |
| Fault injection (`failslab`, `fail_function`) | Error-path testing in `probe()` |
| `ftrace`, `trace-cmd`, `perf` | Probe timing, interrupt paths |

**Example: Machine-Readable Driver Acceptance Criteria**

```json
{
  "dt": { "dtbs_check": "no warnings", "binding_example": "validates" },
  "driver": {
    "probe_defer_resolves": true,
    "bind_unbind_cycles": 1000,
    "sleep_in_atomic_warnings": 0,
    "lockdep_splats": 0
  },
  "latency": {
    "test": "cyclictest -m -Sp99 -i200 -a 2-3 -t 2 -D 24h with device exercised at nominal rate",
    "max_latency_us": 100
  },
  "notes": "Thresholds are project-specific design choices"
}
```

### Build Systems and Workflow

| Tool | Relevant mechanism |
| --- | --- |
| Kernel tree | `arch/<arch>/boot/dts/` for DTS/DTSI, `Documentation/devicetree/bindings/` for schemas, `include/dt-bindings/` for shared constant headers |
| Out-of-tree modules | Kbuild with `M=` (shown above) |
| Yocto | `KERNEL_DEVICETREE` selects DTBs. Layers add patches, overlays, and out-of-tree module recipes |
| Buildroot | Kernel DTS name settings plus package recipes for out-of-tree modules |
| U-Boot | Loads DTB or FIT image, applies overlays, can edit nodes (`fdt set`, `fdt rm`) |
| Vendor tools | Board vendors ship overlay selectors and pin-configuration helpers (names and mechanisms vary) |

**Workflow for a New Peripheral**

1. Find the existing mainline driver and its binding. Enable it in the kernel configuration.
2. Add the DT node (or overlay) with the right `compatible`, `reg`, interrupts, supplies, clocks, and pins.
3. Validate with `dtbs_check`, boot, and confirm binding in sysfs.
4. If no driver exists, write the binding first, then the driver against it, using the subsystem that matches the function.
5. Exercise under load, run the lifetime and latency tests, and keep the binding stable.

### Security and Safety Considerations

- The DTB is trusted input: a modified DTB can remap memory, enable debug interfaces, or change which drivers bind. Include the DTB in the verified-boot chain (signed FIT images, for example) on products where integrity matters.
- Runtime overlay interfaces require root and can add arbitrary devices. Disable them in production images, or restrict them by policy.
- Enabling raw access interfaces (`spidev`, `i2c-dev`, `/dev/mem`, UIO) widens the attack surface and bypasses driver safety checks. Remove them from production images when a kernel driver exists.
- Actuator drivers should fail safe: default outputs off at probe, off on unbind, off on fault. A software driver cannot replace an independent hardware safety chain. Emergency-stop functions belong in certified hardware, not in a `gpio-keys` node.
- Neither a Linux driver nor a DT node is safety-certified by itself. Functional-safety claims require a system-level argument and, usually, an independent safety controller.
- Validate every value read from device registers and user-space inputs (range checks as in `duty_store`). Never trust sizes or indexes from user space.

### Pitfalls and Design Rules

- **Hard-coding addresses or IRQ numbers in drivers:** take them from DT or platform resources, or the driver cannot move between boards.
- **Ignoring `-EPROBE_DEFER`:** probing fails permanently on boards where the provider appears later.
- **Missing `MODULE_DEVICE_TABLE`:** the driver builds as a module but never autoloads.
- **Wrong `#address-cells`/`#size-cells`:** registers land at wrong addresses. Decompile the live tree and check.
- **Overloading `compatible`:** new silicon revisions that differ in behavior need new strings, with fallback entries only for truly compatible hardware.
- **Driver tunables in the DT:** the DT describes hardware. Tuning parameters that depend on use belong in sysfs, module parameters, or user-space configuration.
- **Long work in hard-IRQ handlers:** use threaded handlers or workqueues and keep the top half tiny, especially on real-time kernels.
- **Sleeping with a spinlock held:** on real-time kernels `spinlock_t` is a sleeping lock, so code that was accidentally atomic-safe on stock kernels may break, and code that sleeps in true atomic context (`raw_spinlock_t`, hard IRQ) remains an error on both.
- **Leaving hardware active after unbind or error:** set outputs safe in `remove()` and in error paths.
- **Custom character devices for standard functions:** reinventing IIO, input, or PWM yields incompatible ABIs and unmaintainable user-space code.
- **Version drift:** API signatures (`remove` return type, `devm_clk_get_enabled`, overlay interfaces) change across kernel releases. Pin the target kernel and read its headers.
- **Behavior varies:** results depend on kernel version, SoC, bus controller drivers, firmware, and load. Treat any published latency or bring-up recipe as a starting hypothesis.

**Conclusion**

Device drivers connect hardware to the kernel's subsystem interfaces, and Device Trees tell the kernel what hardware exists on boards whose buses cannot enumerate themselves. The driver core matches DT-created devices to drivers by `compatible`, drivers acquire resources (registers, interrupts, clocks, supplies, GPIOs) through managed APIs, and subsystems expose the result to applications. Good practice is to reuse mainline drivers, express hardware faithfully in schema-validated bindings, handle probe deferral and lifetime correctly, and keep interrupt paths short. In real-time robotics systems, driver structure and DT-declared power and interrupt behavior directly bound control-loop latency, so they must be validated by long-duration measurement under realistic load rather than assumed.

**Related Topics**

- Linux kernel module internals: Kbuild, symbol export, module signing, and loading
- Interrupt controller architectures (GIC, APIC, MSI/MSI-X) and IRQ domains
- IIO subsystem: triggers, buffers, and high-rate sensor acquisition
- SocketCAN, EtherCAT, and TSN network device drivers
- `regmap`, `pinctrl`, `clk`, and `regulator` framework internals
- DMA engine and IOMMU configuration for high-bandwidth sensors
- `remoteproc`, `rpmsg`, and heterogeneous AMP design on robotics SoCs
- U-Boot boot flow, FIT images, verified boot, and DTB handling
- Device Tree specification, `dtc` internals, and `fdtoverlay` tooling
- Zephyr and other RTOS devicetree and driver models for microcontroller firmware
- Runtime PM, system suspend, and power-domain design for battery-powered robots
- Driver testing: KUnit, fault injection, and fuzzing of ioctl interfaces