## Device Tree and Board Support


### Overview

A **Device Tree (DT)** is a data structure that describes non-discoverable hardware (SoC peripherals, buses, pin configuration, clocks, regulators, interrupts, memory layout) to the Linux kernel, so a single kernel binary can support many boards without board-specific C code. On ARM, ARM64, RISC-V, PowerPC, and some MIPS platforms, the bootloader passes a compiled **Device Tree Blob (DTB)** to the kernel at boot. **Board Support** is the collection of artifacts that make a specific board work: bootloader (U-Boot, UEFI, vendor loaders), device tree sources, kernel configuration and drivers, firmware blobs, and root filesystem integration (a **Board Support Package**, BSP).

Buses such as PCIe and USB are enumerable at run time, but on-chip controllers (I2C, SPI, UART, GPIO, PWM, CAN, ADC) and board wiring (which pin connects to which sensor, what voltage rail powers it) are not. The device tree is the mechanism for declaring them. For robotics platforms such as Raspberry Pi, NVIDIA Jetson, NXP i.MX, Rockchip, TI Sitara/AM6x, and Xilinx Zynq, correct device tree configuration determines whether motor drivers, IMUs, encoders, cameras, CAN transceivers, and safety I/O are visible and correctly configured.

**Key Points**

- The device tree describes hardware; drivers implement behavior. The `compatible` string binds a node to a driver.
- Source files are `.dts` (board), `.dtsi` (shared include), and `.dtso` (overlay); they compile with `dtc` to `.dtb` and `.dtbo`.
- Nodes carry properties such as `reg`, `interrupts`, `clocks`, `pinctrl-*`, `*-gpios`, and `status`.
- Overlays modify the base tree at boot (or at run time on some platforms) to enable expansion hardware without rebuilding the base DTB.
- Bindings (documented under `Documentation/devicetree/bindings/` as YAML schemas) define valid properties, and `dt-validate` checks sources against them.
- Pin multiplexing (pinctrl) is a common cause of "the peripheral is enabled but nothing happens" failures.
- Property names, binding schemas, and tooling vary by kernel version and vendor tree; verify against the exact source you deploy.

---

### Where Device Tree Fits in the Boot Flow

```mermaid
flowchart TB
    ROM["SoC boot ROM"] --> SPL["First-stage loader (SPL / TF-A / vendor)"]
    SPL --> UBOOT["Bootloader (U-Boot / UEFI / vendor)"]
    UBOOT --> LOAD["Load kernel Image + DTB (+ overlays) + initramfs"]
    LOAD --> FIX["Bootloader fixups: memory size, MAC address, bootargs, chosen node"]
    FIX --> KERNEL["Kernel starts: unflatten DT"]
    KERNEL --> POP["of_platform_populate: create platform devices from nodes"]
    POP --> BIND["Match compatible strings to drivers; probe()"]
    BIND --> USER["User space: /dev nodes, sysfs, /proc/device-tree"]
```

| Stage | Device Tree Role |
| --- | --- |
| **Bootloader** | Selects and loads the DTB; may apply overlays, patch `/chosen/bootargs`, insert memory ranges and MAC addresses |
| **Early kernel** | Parses the DTB for memory layout, CPU topology, interrupt controller, and clock/timer sources |
| **Driver model** | Creates devices from nodes; matches `compatible` to `of_match_table` of drivers |
| **Run time** | Exposes the tree at `/proc/device-tree` (symlink to `/sys/firmware/devicetree/base`) |

Some x86 and server ARM platforms use **ACPI** instead of a device tree. On ARM64 servers and some SBCs, UEFI with ACPI or DT can be selected by firmware. Embedded robot controllers are typically DT-based.

---

### Device Tree Source Syntax

#### Structure

A device tree is a hierarchy of **nodes**, each with **properties** (name/value pairs). The root node `/` contains children such as `cpus`, `memory`, `soc`, `chosen`, and `aliases`.

```plaintext
/dts-v1/;

/ {
    model = "Acme Robot Controller Rev B";
    compatible = "acme,robot-controller-b", "vendor,soc-model";
    #address-cells = <1>;
    #size-cells = <1>;

    chosen {
        bootargs = "console=ttyS0,115200 root=/dev/mmcblk0p2 rootwait";
        stdout-path = "serial0:115200n8";
    };

    aliases {
        serial0 = &uart0;
        i2c0 = &i2c1;
        can0 = &can0;
    };

    memory@80000000 {
        device_type = "memory";
        reg = <0x80000000 0x40000000>;     /* 1 GiB at 0x80000000 */
    };

    soc {
        compatible = "simple-bus";
        #address-cells = <1>;
        #size-cells = <1>;
        ranges;

        uart0: serial@10000000 {
            compatible = "vendor,soc-uart";
            reg = <0x10000000 0x1000>;
            interrupts = <0 33 4>;
            clocks = <&clk_uart>;
            status = "okay";
        };
    };
};
```

#### Core Syntax Elements

| Element | Meaning |
| --- | --- |
| `/dts-v1/;` | Version header |
| `node-name@unit-address { ... };` | Node; unit address should match the first `reg` address (hex, no `0x`) |
| `label: node { };` | **Label**: a handle usable in references |
| `&label` | **Phandle reference** to a labeled node (compiled to a numeric handle) |
| `&label { ... };` | Override or extend an existing node (common in board files) |
| `<0x1 0x2>` | Array of 32-bit cells |
| `"string"`, `"a", "b"` | String and string list |
| `[00 11 22]` | Byte array |
| `/bits/ 8 <0x12>` | Element size specifier |
| `/delete-property/ x;`, `/delete-node/ y;` | Removal directives |
| `#include "file.dtsi"` | C preprocessor include (`.dts` files run through `cpp`) |
| `/omit-if-no-ref/` | Drop unreferenced nodes |

#### Frequently Used Properties

| Property | Description |
| --- | --- |
| `compatible` | Ordered list from most specific to most generic: `"vendor,chip-rev", "vendor,chip"`; drives driver binding |
| `reg` | Address and size of registers (or address of a device on a bus, such as an I2C address) |
| `#address-cells`, `#size-cells` | Number of 32-bit cells for `reg` in children |
| `ranges` | Address translation between parent and child buses |
| `status` | `"okay"`, `"disabled"`, `"reserved"`, `"fail"` |
| `interrupts`, `interrupt-parent`, `interrupt-controller`, `#interrupt-cells` | Interrupt wiring |
| `clocks`, `clock-names`, `#clock-cells` | Clock consumers and providers |
| `resets`, `reset-names` | Reset lines |
| `power-domains` | Power domain membership |
| `pinctrl-names`, `pinctrl-0`, `pinctrl-1` | Pin configuration states |
| `gpios`, `<name>-gpios` | GPIO consumers (`<&gpio0 17 GPIO_ACTIVE_LOW>`) |
| `regulators`: `vdd-supply`, `vin-supply` | Power rail references |
| `dmas`, `dma-names` | DMA channel bindings |
| `phy-handle`, `phy-mode` | Ethernet PHY configuration |
| `linux,code`, `label` | Input key codes and human-readable labels |
| `reserved-memory` | Carve-outs (CMA, firmware, shared memory with a co-processor) |

The number of cells in `reg` follows the parent's `#address-cells` and `#size-cells`. A 64-bit SoC often uses `#address-cells = <2>; #size-cells = <2>;`, so a register range becomes `reg = <0x0 0xfe200000 0x0 0x1000>;`.

---

### Compiling, Decompiling, and Inspecting

```bash
# Install the compiler
sudo apt install device-tree-compiler

# Compile source to blob
dtc -I dts -O dtb -o board.dtb board.dts

# Decompile a blob to source
dtc -I dtb -O dts -o board-decompiled.dts board.dtb

# Kernel tree build (uses cpp + dtc with include paths)
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- dtbs
make ARCH=arm64 dtbs_install INSTALL_DTBS_PATH=/tmp/boot/dtbs

# Inspect the live device tree on a running system
ls /proc/device-tree/
cat /proc/device-tree/model; echo
dtc -I fs -O dts /proc/device-tree > live.dts
hexdump -C /proc/device-tree/memory@80000000/reg

# Print a property as a string
tr -d '\0' < /proc/device-tree/compatible; echo

# Compare two DTBs
diff <(dtc -I dtb -O dts a.dtb 2>/dev/null) <(dtc -I dtb -O dts b.dtb 2>/dev/null)

# Query values with fdtget/fdtput/fdtdump (from device-tree-compiler)
fdtget board.dtb /soc/serial@10000000 status
fdtput -t s board.dtb /soc/serial@10000000 status "okay"
fdtdump board.dtb | less
```

**Node-to-device mapping in sysfs**

```bash
# Which driver bound to which DT node?
ls /sys/bus/platform/devices/
readlink /sys/bus/platform/devices/10000000.serial/driver
cat /sys/bus/platform/devices/10000000.serial/of_node/compatible
cat /sys/bus/platform/devices/10000000.serial/uevent

# Devices deferred waiting for a dependency
cat /sys/kernel/debug/devices_deferred          # requires debugfs
```

#### Schema Validation

Modern kernels describe bindings as **YAML schemas** and validate device trees with `dt-schema`.

```bash
pip install dtschema yamllint
# In a kernel tree:
make ARCH=arm64 dt_binding_check
make ARCH=arm64 dtbs_check DT_SCHEMA_FILES=Documentation/devicetree/bindings/net/can/microchip,mcp251xfd.yaml
```

Validation catches misspelled properties, missing required properties, and wrong value types before boot. Running it in CI is inexpensive protection against board bring-up regressions.

---

### File Organization: SoC, Board, and Overlay Layers

```mermaid
flowchart TB
    SOC["SoC .dtsi: CPUs, interrupt controller, buses, all peripherals (status = disabled)"] --> BOARD["Board .dts: enables peripherals, adds chips, pinmux, regulators, aliases"]
    BOARD --> DTB["Base .dtb"]
    OVL1["Overlay .dtbo: HAT / carrier / sensor board"] --> MERGED["Merged live tree"]
    DTB --> MERGED
    MERGED --> KERNEL["Kernel"]
```

| Layer | Contents | Maintained By |
| --- | --- | --- |
| **SoC `.dtsi`** | Everything the silicon provides, mostly `status = "disabled"` | SoC vendor / upstream |
| **Module `.dtsi`** (SoM) | Components on a system-on-module (PMIC, memory, eMMC, PHY) | Module vendor |
| **Board `.dts`** | Carrier-specific wiring, connectors, enabled peripherals | Board or robot designer |
| **Overlay `.dtso`/`.dtbo`** | Optional add-ons | Add-on designer or integrator |

**Example**: Board file enabling and extending SoC peripherals

```plaintext
// acme-robot-b.dts
/dts-v1/;
#include "vendor-soc.dtsi"
#include <dt-bindings/gpio/gpio.h>
#include <dt-bindings/interrupt-controller/irq.h>

/ {
    model = "Acme Robot Controller Rev B";
    compatible = "acme,robot-controller-b", "vendor,soc-model";

    aliases {
        serial0 = &uart0;
        serial1 = &uart2;
    };

    chosen {
        stdout-path = "serial0:115200n8";
    };

    reg_5v0: regulator-5v0 {
        compatible = "regulator-fixed";
        regulator-name = "5V0";
        regulator-min-microvolt = <5000000>;
        regulator-max-microvolt = <5000000>;
        regulator-always-on;
    };

    leds {
        compatible = "gpio-leds";
        status_led: led-status {
            label = "robot:green:status";
            gpios = <&gpio1 4 GPIO_ACTIVE_HIGH>;
            linux,default-trigger = "heartbeat";
        };
    };

    gpio-keys {
        compatible = "gpio-keys";
        estop_input: key-estop {
            label = "E-Stop";
            linux,code = <116>;                  /* KEY_POWER as an example code */
            gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
            debounce-interval = <5>;
        };
    };
};

&uart0 {
    pinctrl-names = "default";
    pinctrl-0 = <&pinctrl_uart0>;
    status = "okay";
};

&i2c1 {
    clock-frequency = <400000>;
    pinctrl-names = "default";
    pinctrl-0 = <&pinctrl_i2c1>;
    status = "okay";

    imu@68 {
        compatible = "invensense,icm42688";
        reg = <0x68>;
        interrupt-parent = <&gpio1>;
        interrupts = <7 IRQ_TYPE_EDGE_RISING>;
        vdd-supply = <&reg_3v3>;
        vddio-supply = <&reg_3v3>;
    };

    eeprom@50 {
        compatible = "atmel,24c02";
        reg = <0x50>;
        pagesize = <8>;
    };
};

&spi0 {
    cs-gpios = <&gpio0 3 GPIO_ACTIVE_LOW>;
    status = "okay";

    can0: can@0 {
        compatible = "microchip,mcp2518fd";
        reg = <0>;
        spi-max-frequency = <10000000>;
        clocks = <&can_osc>;
        interrupt-parent = <&gpio0>;
        interrupts = <25 IRQ_TYPE_LEVEL_LOW>;
        vdd-supply = <&reg_3v3>;
    };
};

&pwm0 {
    #pwm-cells = <3>;
    status = "okay";
};
```

The device-specific node names and binding properties (`invensense,icm42688`, `microchip,mcp2518fd`) must match the bindings supported by your kernel version. Verify with `grep -r "icm42688" Documentation/devicetree/bindings/` and the driver's `of_match_table`.

---

### Pin Multiplexing and Pin Control

Modern SoC pins are multiplexed among many functions (UART, SPI, I2C, GPIO, PWM, CAN, camera interface). The **pinctrl subsystem** selects each pin's function, pull resistors, drive strength, and slew rate. The device tree carries this configuration per consumer node.

**Example**: Generic pinctrl group (syntax differs between pinctrl drivers)

```plaintext
&iomuxc {
    pinctrl_uart0: uart0grp {
        fsl,pins = <
            MX8MP_IOMUXC_UART1_RXD__UART1_DCE_RX   0x140
            MX8MP_IOMUXC_UART1_TXD__UART1_DCE_TX   0x140
        >;
    };
};
```

**Example**: Generic pinmux/pinconf binding used by many SoCs

```plaintext
&pinctrl {
    i2c1_pins: i2c1-pins {
        pins = "gpio2", "gpio3";
        function = "i2c1";
        bias-pull-up;
        drive-strength = <8>;
    };

    estop_pins: estop-pins {
        pins = "gpio17";
        function = "gpio";
        bias-pull-up;
        input-enable;
    };
};
```

```bash
# Inspect pin states at run time (requires debugfs and CONFIG_PINCTRL)
sudo mount -t debugfs none /sys/kernel/debug 2>/dev/null
sudo cat /sys/kernel/debug/pinctrl/pinctrl-handles
sudo cat /sys/kernel/debug/pinctrl/*/pinmux-pins
sudo cat /sys/kernel/debug/pinctrl/*/pins
sudo cat /sys/kernel/debug/gpio                 # GPIO ownership and state
```

**Diagnostic hint**: If `pinmux-pins` shows a pin claimed by an unexpected function, or shows `UNCLAIMED`, the pinctrl node is missing, misreferenced, or the consumer did not probe. Conflicting claims (two nodes wanting the same pin) result in probe errors with `pin already requested` in `dmesg`.

---

### Interrupts, Clocks, Regulators, and GPIO

#### Interrupts

Interrupt specifiers are interpreted by the parent controller. The number of cells (`#interrupt-cells`) depends on the controller.

```plaintext
gic: interrupt-controller@f9010000 {
    compatible = "arm,gic-400";
    #interrupt-cells = <3>;              /* type, number, flags */
    interrupt-controller;
    reg = <0xf9010000 0x1000>, <0xf9020000 0x2000>;
};

can@e0008000 {
    compatible = "vendor,can";
    reg = <0xe0008000 0x1000>;
    interrupt-parent = <&gic>;
    interrupts = <0 28 4>;               /* SPI 28, level high */
};
```

Use macros from `dt-bindings/interrupt-controller/*.h` (`IRQ_TYPE_LEVEL_LOW`, `GIC_SPI`) instead of magic numbers.

#### Clocks

Clock providers declare `#clock-cells`; consumers reference them by phandle and index. Wrong clock parents or rates commonly cause peripherals such as CAN and UART to run at unexpected bit rates.

```plaintext
can_osc: can-oscillator {
    compatible = "fixed-clock";
    #clock-cells = <0>;
    clock-frequency = <40000000>;        /* crystal on the board */
};
```

```bash
sudo cat /sys/kernel/debug/clk/clk_summary
```

#### Regulators and Power

Sensor and driver ICs need power rails enabled before probing. `*-supply` properties link consumers to regulator nodes; the kernel enables the regulator when the driver requests it.

```plaintext
reg_3v3: regulator-3v3 {
    compatible = "regulator-fixed";
    regulator-name = "3V3";
    regulator-min-microvolt = <3300000>;
    regulator-max-microvolt = <3300000>;
    gpio = <&gpio0 10 GPIO_ACTIVE_HIGH>;
    enable-active-high;
    startup-delay-us = <5000>;
};
```

```bash
ls /sys/class/regulator/
cat /sys/class/regulator/regulator.*/name
```

#### GPIO Consumers and Hogs

```plaintext
&gpio1 {
    motor-enable-hog {
        gpio-hog;
        gpios = <12 GPIO_ACTIVE_HIGH>;
        output-low;                       /* keep motor driver disabled until software enables it */
        line-name = "motor-enable";
    };
};
```

**GPIO hogs** set a line's direction and initial state at boot, which is useful for holding drivers in a safe state before user-space starts. `line-name` labels appear in `gpioinfo`.

```bash
gpiodetect
gpioinfo gpiochip1
```

Hardware safety functions (emergency stop chains, motor brake control) should be implemented in dedicated hardware or safety controllers. A device tree hog is a boot-time default, not a safety mechanism.

---

### Reserved Memory, CMA, and Co-Processors

Robotics SoCs often include real-time co-processors (Cortex-M/R cores, PRU, DSP) and GPUs/ISPs that need dedicated or contiguous memory.

```plaintext
reserved-memory {
    #address-cells = <2>;
    #size-cells = <2>;
    ranges;

    linux,cma {
        compatible = "shared-dma-pool";
        reusable;
        size = <0 0x10000000>;             /* 256 MiB for camera/GPU buffers */
        alloc-ranges = <0 0x40000000 0 0x40000000>;
        linux,cma-default;
    };

    rproc_rtos: rtos@a0000000 {
        reg = <0 0xa0000000 0 0x01000000>;   /* 16 MiB for the M4 firmware and shared rings */
        no-map;
    };
};
```

- `no-map` keeps Linux from mapping the region; use it for firmware images and shared memory owned by another core.
- `reusable` with `shared-dma-pool` lets the kernel use the region for movable pages until a driver needs contiguous memory.
- The `cma=` kernel parameter can override the default CMA size on some configurations.
- Remoteproc and RPMsg use device tree entries for firmware names, memory regions, and mailboxes (`memory-region`, `mboxes`), a common pattern to run a hard real-time control loop on a microcontroller core alongside Linux [platform-dependent].

```bash
cat /proc/meminfo | grep -i cma
cat /sys/class/remoteproc/remoteproc0/state
echo start | sudo tee /sys/class/remoteproc/remoteproc0/state
```

---

### Device Tree Overlays

**Overlays** (`.dtbo`) apply patches to a base tree, allowing expansion hardware (HATs, capes, camera modules, carrier variants) to be enabled without modifying the base DTB.

#### Overlay Source

```plaintext
/dts-v1/;
/plugin/;

/ {
    compatible = "acme,robot-controller-b";

    fragment@0 {
        target = <&spi0>;
        __overlay__ {
            status = "okay";
            #address-cells = <1>;
            #size-cells = <0>;

            lidar_adc: adc@1 {
                compatible = "microchip,mcp3208";
                reg = <1>;
                spi-max-frequency = <1000000>;
                vref-supply = <&reg_3v3>;
            };
        };
    };
};
```

Newer syntax (used in upstream kernels) applies changes directly with target-path or label references:

```plaintext
/dts-v1/;
/plugin/;

&i2c1 {
    #address-cells = <1>;
    #size-cells = <0>;

    tof@29 {
        compatible = "st,vl53l0x";
        reg = <0x29>;
        status = "okay";
    };
};
```

Overlay compilation requires the `-@` flag on the base DTB (to emit `__symbols__` so labels resolve) and on overlays:

```bash
dtc -@ -I dts -O dtb -o acme-robot-b.dtb acme-robot-b.dts
dtc -@ -I dts -O dtb -o tof-sensor.dtbo tof-sensor.dts
```

#### Applying Overlays

| Method | Platform | Notes |
| --- | --- | --- |
| **U-Boot `fdt apply`** | Generic U-Boot | Overlay merged before booting the kernel |
| **U-Boot `fdtoverlay` / `extlinux.conf` `fdtoverlays`** | Generic U-Boot / distros | Static merge or boot-menu entry |
| **`fdtoverlay` (build-time)** | Any | Merge overlays into a final DTB ahead of time |
| **Raspberry Pi `config.txt`** | Raspberry Pi | `dtoverlay=name,param=value` handled by the firmware |
| **Jetson-IO / `extlinux.conf` `OVERLAYS`** | NVIDIA Jetson | Tool-driven configuration of 40-pin header and camera overlays |
| **Kernel configfs overlay loader** (`/sys/kernel/config/device-tree/overlays/`) | Some vendors and kernels | Run-time loading; support varies and is not enabled everywhere |
| **UEFI / systemd-boot** | UEFI-based boards | DTB and overlay handling depends on firmware and boot manager version |

```bash
# Build-time merge with fdtoverlay
fdtoverlay -i acme-robot-b.dtb -o acme-robot-b-merged.dtb tof-sensor.dtbo

# U-Boot console
=> load mmc 0:1 ${fdt_addr_r} acme-robot-b.dtb
=> fdt addr ${fdt_addr_r}
=> fdt resize 8192
=> load mmc 0:1 ${overlay_addr} tof-sensor.dtbo
=> fdt apply ${overlay_addr}
=> booti ${kernel_addr_r} - ${fdt_addr_r}

# Raspberry Pi: /boot/firmware/config.txt (path differs by OS release)
# dtparam=i2c_arm=on
# dtparam=spi=on
# dtoverlay=mcp2515-can0,oscillator=16000000,interrupt=25
# dtoverlay=disable-bt

# Run-time loading through configfs (where supported)
sudo mkdir /sys/kernel/config/device-tree/overlays/tof
sudo sh -c 'cat tof-sensor.dtbo > /sys/kernel/config/device-tree/overlays/tof/dtbo'
cat /sys/kernel/config/device-tree/overlays/tof/status
sudo rmdir /sys/kernel/config/device-tree/overlays/tof
```

**Overlay limitations and cautions**

- Overlays can only reference labels that exist in the base tree's `__symbols__`; build the base with `-@`.
- Run-time overlays may not cleanly unload drivers that do not support removal, and mainline support for arbitrary dynamic overlay application is limited [Inference: verify per kernel and platform].
- Overlays are tied to a base tree layout. A base DTB change (renamed labels or reorganized nodes) can silently break overlays; version them together.
- Prefer static, validated merges (`fdtoverlay` in CI) for production fleets to avoid boot-time surprises.

---

### Bindings and Drivers: How Matching Works

The kernel matches nodes to drivers through `of_match_table` entries.

```c
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/platform_device.h>
#include <linux/property.h>
#include <linux/clk.h>

struct robot_pwm_priv {
    void __iomem *base;
    struct clk *clk;
    u32 max_duty;
};

static int robot_pwm_probe(struct platform_device *pdev)
{
    struct device *dev = &pdev->dev;
    struct robot_pwm_priv *priv;
    int ret;

    priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
    if (!priv)
        return -ENOMEM;

    priv->base = devm_platform_ioremap_resource(pdev, 0);   /* reg property */
    if (IS_ERR(priv->base))
        return PTR_ERR(priv->base);

    priv->clk = devm_clk_get_enabled(dev, NULL);            /* clocks property */
    if (IS_ERR(priv->clk))
        return dev_err_probe(dev, PTR_ERR(priv->clk), "failed to get clock\n");

    /* Custom property with a default */
    ret = device_property_read_u32(dev, "acme,max-duty", &priv->max_duty);
    if (ret)
        priv->max_duty = 1000;

    platform_set_drvdata(pdev, priv);
    dev_info(dev, "probed, max_duty=%u\n", priv->max_duty);
    return 0;
}

static const struct of_device_id robot_pwm_of_match[] = {
    { .compatible = "acme,robot-pwm" },
    { /* sentinel */ }
};
MODULE_DEVICE_TABLE(of, robot_pwm_of_match);

static struct platform_driver robot_pwm_driver = {
    .probe = robot_pwm_probe,
    .driver = {
        .name = "robot-pwm",
        .of_match_table = robot_pwm_of_match,
    },
};
module_platform_driver(robot_pwm_driver);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Example driver using device tree properties");
```

Matching DT node and binding schema:

```plaintext
pwm_motor: pwm@fe20c000 {
    compatible = "acme,robot-pwm";
    reg = <0xfe20c000 0x28>;
    clocks = <&clk_pwm>;
    acme,max-duty = <2000>;
    #pwm-cells = <3>;
    status = "okay";
};
```

```yaml
# Documentation/devicetree/bindings/pwm/acme,robot-pwm.yaml
%YAML 1.2
---
$id: http://devicetree.org/schemas/pwm/acme,robot-pwm.yaml#
$schema: http://devicetree.org/meta-schemas/core.yaml#

title: Acme Robot PWM controller

maintainers:
  - Robotics Team <robotics@example.com>

properties:
  compatible:
    const: acme,robot-pwm
  reg:
    maxItems: 1
  clocks:
    maxItems: 1
  acme,max-duty:
    $ref: /schemas/types.yaml#/definitions/uint32
    description: Maximum duty-cycle count.
    default: 1000
  "#pwm-cells":
    const: 3

required:
  - compatible
  - reg
  - clocks

additionalProperties: false

examples:
  - |
    pwm@fe20c000 {
        compatible = "acme,robot-pwm";
        reg = <0xfe20c000 0x28>;
        clocks = <&clk_pwm>;
        #pwm-cells = <3>;
    };
```

**Probe deferral**: If a dependency (clock, regulator, GPIO controller, pinctrl) has not probed yet, the driver returns `-EPROBE_DEFER`, and the kernel retries later. Persistent deferral usually means a missing provider node, misspelled phandle, or provider driver not enabled in the kernel configuration.

---

### Board Support Package (BSP) Components

| Component | Purpose | Notes for Robotics |
| --- | --- | --- |
| **Boot ROM / first-stage loader** | Initializes DRAM, loads next stage | Fixed by silicon vendor; boot mode straps select media |
| **TF-A / OP-TEE / secure monitor** | ARM Trusted Firmware, secure world services | PSCI power management; secure boot chain |
| **Bootloader (U-Boot, barebox, UEFI)** | Loads kernel, DTB, initramfs; environment and scripting | A/B boot logic, rollback counters, fastboot/USB recovery |
| **Kernel** | Mainline, LTS with backports, or vendor fork | Vendor kernels often lag mainline; check RT and driver support |
| **Device tree(s)** | Board description | Versioned with kernel; one DTB per hardware revision |
| **Firmware blobs** | Wi-Fi, GPU, ISP, codec, co-processor firmware | Distributed under vendor licenses; in `/lib/firmware` |
| **Drivers (in-tree or out-of-tree)** | Vendor peripherals | Prefer upstreamed drivers; DKMS or build system for out-of-tree |
| **Root filesystem** | Userspace | Yocto, Buildroot, Debian/Ubuntu images |
| **Flashing/provisioning tools** | Write images to eMMC/NVMe/SD | `rkdeveloptool`, `uuu`, `flash.sh`, `bmaptool`, `fastboot`, `rpiboot` |
| **Documentation and pin maps** | Hardware reference | Essential for carrier board designers |

#### Common Robotics Platforms and Their Board Support Style

| Platform | Typical Boot/BSP Approach | Device Tree Handling |
| --- | --- | --- |
| **Raspberry Pi** | VideoCore firmware loads kernel and DTB from FAT boot partition | Firmware selects DTB and applies overlays from `config.txt`; `dtparam` toggles nodes |
| **NVIDIA Jetson (L4T)** | UEFI/CBoot + L4T kernel, `extlinux.conf` | Vendor kernel and DTBs; Jetson-IO for 40-pin and camera overlays; flashing via NVIDIA SDK tools |
| **NXP i.MX 8/9** | SPL + U-Boot + TF-A, Yocto BSP (`meta-imx`) | Board DTS in kernel tree; overlays supported via U-Boot |
| **Rockchip RK3399/RK3588** | idbloader + U-Boot + TF-A | Mainline support improving; vendor kernels common |
| **TI AM62/AM64/AM335x** | SPL + U-Boot, Processor SDK | Overlays and PRU/remoteproc for real-time I/O |
| **Xilinx/AMD Zynq, Kria** | FSBL/PMUFW + U-Boot, PetaLinux/Yocto | Device tree generated from the hardware design (XSA) by `dtg`/SDT tools, plus user overlays for FPGA logic |
| **BeagleBone family** | U-Boot with overlay support | Cape overlays through U-Boot `uboot_overlay_addr` |
| **Industrial x86 PCs** | UEFI + ACPI | No DT; hardware described by ACPI tables and PCI enumeration |

Distribution, tooling, and defaults differ across releases; consult the vendor documentation for your exact BSP version.

---

### Creating Board Support with Yocto and Buildroot

#### Yocto Project

Yocto organizes board support in a **BSP layer** (`meta-<vendor>` or `meta-<board>`), with machine configuration and kernel/bootloader recipes.

```plaintext
meta-acme-robot/
├── conf/
│   ├── layer.conf
│   └── machine/
│       └── acme-robot-b.conf
├── recipes-bsp/
│   └── u-boot/
│       ├── u-boot_%.bbappend
│       └── files/
│           └── 0001-add-acme-robot-b.patch
├── recipes-kernel/
│   └── linux/
│       ├── linux-acme_6.6.bb
│       └── files/
│           ├── acme-robot-b.dts
│           ├── robot.cfg                  # kernel config fragment
│           └── 0001-dts-add-acme-robot-b.patch
└── recipes-core/
    └── images/
        └── robot-image.bb
```

```plaintext
# conf/machine/acme-robot-b.conf
#@TYPE: Machine
#@NAME: Acme Robot Controller Rev B
require conf/machine/include/arm/armv8a/tune-cortexa53.inc

MACHINE_FEATURES += "usbhost ext2 wifi can"
PREFERRED_PROVIDER_virtual/kernel = "linux-acme"
KERNEL_IMAGETYPE = "Image"
KERNEL_DEVICETREE = "vendor/acme-robot-b.dtb vendor/acme-robot-b-camera.dtbo"
UBOOT_MACHINE = "acme_robot_b_defconfig"
SERIAL_CONSOLES = "115200;ttyS0"
IMAGE_FSTYPES = "wic.bz2 wic.bmap"
WKS_FILE = "acme-robot-b.wks"
```

```bash
source oe-init-build-env build
bitbake-layers add-layer ../meta-acme-robot
MACHINE=acme-robot-b bitbake robot-image
bitbake -c devshell virtual/kernel          # shell in the kernel work directory
bitbake -c menuconfig virtual/kernel
bitbake -c diffconfig virtual/kernel        # generate a config fragment
devtool modify virtual/kernel               # iterate on kernel/DTS in a workspace
```

#### Buildroot

```bash
make acme_robot_b_defconfig
make menuconfig                     # Kernel, bootloader, device tree name, overlays
make linux-menuconfig
make linux-rebuild
make uboot-rebuild
```

`BR2_LINUX_KERNEL_INTREE_DTS_NAME`, `BR2_LINUX_KERNEL_CUSTOM_DTS_PATH`, and board-specific `board/<vendor>/<board>/` directories hold device trees, post-image scripts, and genimage configuration.

---

### Adding a New Board or Peripheral: Bring-Up Workflow

```mermaid
flowchart TB
    S1["1. Collect schematics, pin map, SoC reference manual, datasheets"] --> S2["2. Start from the closest reference board DTS"]
    S2 --> S3["3. Boot with serial console: memory, UART, eMMC/SD, Ethernet"]
    S3 --> S4["4. Enable buses: I2C, SPI, UART, CAN, GPIO with correct pinctrl"]
    S4 --> S5["5. Add devices: regulators, sensors, PMIC, PHYs, motor drivers"]
    S5 --> S6["6. Validate: dtbs_check, dmesg, sysfs, logic analyzer / scope"]
    S6 --> S7["7. Add overlays for optional hardware and variants"]
    S7 --> S8["8. Package in BSP layer; CI builds, boot tests on hardware"]
```

**Step-by-step practice**

1. **Start from a reference**: Copy the nearest vendor or upstream board DTS and strip or rename it, rather than writing from scratch.
2. **Get a serial console first**: Set `stdout-path` and `console=` early, and verify UART pin mux and clock so that early boot messages and panics are visible.
3. **Bring up in layers**: Memory and clocks, then storage, then network, then low-speed buses, then application-specific peripherals.
4. **Verify against hardware, not just the schematic**: Measure rails, reset lines, and I2C addresses. Use `i2cdetect` (carefully, since scanning can disturb some devices) and a logic analyzer for SPI/CAN issues.
5. **Match compatibles to drivers**: `modinfo <driver> | grep alias` and the driver source show accepted `compatible` strings. Enable the corresponding `CONFIG_` option.
6. **Check `dmesg` for probe results**: Look for `probe failed`, `-EPROBE_DEFER`, `failed to get clock`, and `can't request pin`.
7. **Version-control everything**: DTS, overlays, kernel fragments, U-Boot patches, and BSP recipes.

```bash
# Typical bring-up diagnostics on the target
dmesg | grep -Ei 'of:|deferred|probe|pinctrl|regulator|clk|failed'
cat /sys/kernel/debug/devices_deferred
ls /sys/bus/i2c/devices/ /sys/bus/spi/devices/
i2cdetect -l
cat /sys/kernel/debug/gpio
cat /proc/interrupts
find /sys/firmware/devicetree/base -name status -exec sh -c 'echo "$1: $(cat $1)"' _ {} \; | grep -v okay
```

---

### Interaction with Kernel Configuration and Modules

The device tree and kernel configuration must agree:

- A DT node without an enabled driver stays unbound (no error, just no device). Search for the `compatible` string in the kernel source and enable the matching `CONFIG_` option (as `y` or `m`).
- A driver built as a module loads when udev processes the device's `MODALIAS` (of the form `of:N*T*Cvendor,chip`), provided the module and its alias map (`modules.alias`) are installed.
- Drivers needed for early boot (storage, console, PMIC, clocks, pinctrl, regulators feeding the root device) should be **built in**, or the initramfs must include them.
- Missing regulators, clocks, or pin controllers in the kernel configuration cause dependent devices to defer indefinitely.

```bash
# Which drivers claim this compatible string?
grep -R "acme,robot-pwm" drivers/ Documentation/devicetree/bindings/

# Alias visible to udev/modprobe
modinfo -F alias robot_pwm
cat /sys/bus/platform/devices/fe20c000.pwm/modalias

# Does the running kernel have the driver?
zcat /proc/config.gz | grep -E 'CONFIG_PWM|CONFIG_MCP251XFD'
```

---

### Runtime Observation and Manipulation

```bash
# Enumerate compatibles present in the live tree
find /proc/device-tree -name compatible -exec sh -c 'printf "%s: " "$1"; tr "\0" " " < "$1"; echo' _ {} \;

# Check a specific node
ls /proc/device-tree/soc/
cat /proc/device-tree/soc/serial@10000000/status

# Overlay status (where configfs is supported)
ls /sys/kernel/config/device-tree/overlays/ 2>/dev/null

# Verify GPIO names and line ownership
gpioinfo | grep -E 'named|motor|estop'

# Confirm the bootloader-selected DTB
cat /proc/device-tree/model; echo
cat /proc/cmdline
```

Bootloader-provided values (memory size, MAC addresses, serial number, secure-boot state) are inserted into the DT before the kernel starts, so the live tree can differ from the `.dtb` file on disk. Compare `dtc -I fs -O dts /proc/device-tree` against the file to see what the bootloader changed.

---

### Robotics-Specific Device Tree Patterns

#### CAN Bus with Bit-Timing and Transceiver Control

```plaintext
&can0 {
    pinctrl-names = "default";
    pinctrl-0 = <&pinctrl_can0>;
    xceiver-supply = <&reg_can_xcvr>;         /* transceiver enable rail */
    standby-gpios = <&gpio2 8 GPIO_ACTIVE_HIGH>;
    status = "okay";
};
```

Bit rate is configured at run time (`ip link set can0 type can bitrate 1000000`), while the DT supplies clocks, pins, and transceiver control.

#### Camera Pipelines (MIPI CSI)

Camera nodes use the **media graph** with `port`/`endpoint` links between sensor, CSI receiver, and ISP.

```plaintext
&i2c2 {
    camera@10 {
        compatible = "sony,imx219";
        reg = <0x10>;
        clocks = <&clk_cam>;
        VANA-supply = <&reg_cam_2v8>;
        VDIG-supply = <&reg_cam_1v8>;
        VDDL-supply = <&reg_cam_1v2>;
        reset-gpios = <&gpio3 4 GPIO_ACTIVE_LOW>;

        port {
            imx219_out: endpoint {
                remote-endpoint = <&csi_in>;
                data-lanes = <1 2>;
                clock-noncontinuous;
                link-frequencies = /bits/ 64 <456000000>;
            };
        };
    };
};

&csi {
    status = "okay";
    port {
        csi_in: endpoint {
            remote-endpoint = <&imx219_out>;
            data-lanes = <1 2>;
        };
    };
};
```

```bash
media-ctl -p -d /dev/media0
v4l2-ctl --list-devices
```

#### Ethernet and Time-Sensitive Networking

```plaintext
&eth0 {
    phy-mode = "rgmii-id";
    phy-handle = <&phy0>;
    status = "okay";

    mdio {
        #address-cells = <1>;
        #size-cells = <0>;
        phy0: ethernet-phy@1 {
            reg = <1>;
            reset-gpios = <&gpio1 9 GPIO_ACTIVE_LOW>;
            reset-assert-us = <10000>;
            reset-deassert-us = <30000>;
        };
    };
};
```

An incorrect `phy-mode` (RGMII delay configuration) is a frequent cause of Ethernet links that come up but drop packets.

#### IMU and Sensor Interrupt Wiring

Sensors that support data-ready interrupts need their interrupt line described. Without `interrupts`, many IIO drivers fall back to polling or reject triggered buffers.

```plaintext
imu@68 {
    compatible = "invensense,icm42688";
    reg = <0x68>;
    interrupt-parent = <&gpio1>;
    interrupts = <7 IRQ_TYPE_EDGE_RISING>;
    mount-matrix = "0", "-1", "0",
                   "1",  "0", "0",
                   "0",  "0", "1";        /* orientation on the robot chassis */
};
```

`mount-matrix` is an example of a board-specific fact (sensor orientation) that belongs in the device tree.

#### CPU Isolation and Real-Time Hints

CPU isolation is normally a boot parameter (`isolcpus=`, `nohz_full=`), but device tree can influence real-time behavior through interrupt affinity for particular controllers, reserved memory for co-processors, and cpufreq/operating-points definitions. Keep power and frequency scaling configuration (`operating-points-v2`, `cpu-idle-states`) consistent with the determinism required by the robot.

---

### Testing and Continuous Integration for Device Trees

| Practice | Tooling |
| --- | --- |
| Syntax and schema validation | `dtc -W all`, `make dtbs_check`, `dt-validate` |
| Static merge verification | `fdtoverlay` producing merged DTBs in CI |
| Golden output checks | Decompile the DTB and diff against expected `.dts` |
| Boot tests | QEMU (`virt` machine with custom DTB) or hardware-in-the-loop farms (LAVA, labgrid, Fastboot/serial automation) |
| Peripheral regression checks | Scripts verifying `/sys/bus/i2c/devices`, `gpioinfo`, `ip link show can0`, `v4l2-ctl --list-devices` |
| Version pairing | Store DTB, kernel, and bootloader hash together in release manifests |

```bash
#!/bin/bash
# ci/check-dts.sh
set -euo pipefail
dtc -@ -W no-unit_address_vs_reg -I dts -O dtb -o /tmp/base.dtb acme-robot-b.dts
for ovl in overlays/*.dts; do
    dtc -@ -I dts -O dtb -o "/tmp/$(basename "${ovl%.dts}").dtbo" "$ovl"
    fdtoverlay -i /tmp/base.dtb -o /tmp/merged.dtb "/tmp/$(basename "${ovl%.dts}").dtbo"
done
echo "Device tree and overlays validated"
```

---

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Diagnostics |
| --- | --- | --- |
| Kernel does not boot; no output | Wrong DTB, wrong `stdout-path`/`console=`, UART pin mux or clock wrong | Serial with early console (`earlycon`), verify DTB name in bootloader |
| Peripheral node present but no device in `/dev` or sysfs | `status = "disabled"`, driver not enabled, wrong `compatible` | `find /proc/device-tree -name status`, `grep compatible`, check `CONFIG_` |
| Driver in `devices_deferred` | Missing clock, regulator, GPIO, or pinctrl provider | `cat /sys/kernel/debug/devices_deferred`, `dmesg` for the dependency |
| `pin already requested` / `pinctrl` errors | Two nodes claim the same pin, or a hog conflicts | `cat /sys/kernel/debug/pinctrl/*/pinmux-pins` |
| I2C device not detected | Wrong address, missing pull-ups, rail off, bus not enabled, wrong pins | Scope/logic analyzer, `i2cdetect -y N`, check regulator state |
| SPI device returns garbage | Wrong mode (CPOL/CPHA), clock too fast, missing chip select | `spi-max-frequency`, `spi-cpol`, `spi-cpha`, `cs-gpios` |
| CAN interface wrong bit rate or no traffic | Oscillator frequency in DT does not match the crystal | Check `clock-frequency`, transceiver enable and termination |
| Ethernet link up but packet loss | Incorrect `phy-mode` delay setting | Try `rgmii-id`/`rgmii-rxid`/`rgmii-txid` per hardware |
| Camera not enumerated | Wrong lane count, reset/power sequence, missing clock, endpoint mismatch | `media-ctl -p`, `dmesg`, verify `remote-endpoint` symmetry |
| Overlay does not apply | Base DTB lacks `__symbols__`, overlay `compatible` mismatch, bootloader lacks overlay support | Build base with `-@`, check U-Boot messages |
| Memory size wrong or truncated | Bootloader fixup missing or `/memory` node incorrect | `dtc -I fs`, `cat /proc/meminfo` |
| Kernel warns `unable to find compatible` or property missing | Binding mismatch between DTS and kernel version | Run `dtbs_check`; align DTS with kernel binding |
| Works with vendor kernel, fails with mainline | Vendor-specific bindings and out-of-tree drivers | Port the node to mainline binding or keep the vendor kernel |
| After OS upgrade, peripherals vanish | DTB not updated with kernel, or a newer kernel changed binding | Ship DTB and kernel as a pair; check `dmesg` and `dtbs_check` |

```bash
# Compact diagnostic bundle
uname -r
cat /proc/device-tree/model; echo
dmesg | grep -Ei 'OF:|of_|probe|defer|pinctrl|clk|regulator|dts|dtb' | tail -50
cat /sys/kernel/debug/devices_deferred 2>/dev/null
ls /sys/bus/platform/devices | head -50
```

---

### Security and Maintenance Considerations

- **Secure boot** chains should authenticate the kernel, DTB, and overlays; an unsigned DTB or overlay can redefine hardware, memory maps, and reserved regions. Use FIT images (`.itb`) in U-Boot, which bundle kernel, DTB, and signatures, or platform-specific signed boot mechanisms.
- **Rollback and A/B updates**: Update the kernel and DTB atomically as one bootable unit per slot so a rollback never pairs a new DTB with an old kernel.
- **Treat overlays as code**: Run-time overlay loading and `/dev/mem` allow altering hardware descriptions and memory access; restrict them with lockdown and permissions.
- **Fleet variants**: Use a hardware revision ID (GPIO straps, EEPROM contents, ADC values) and let the bootloader choose the appropriate DTB or overlay set.
- **Long-term support**: Track binding changes across kernel upgrades; upstreaming DTS and drivers reduces maintenance burden.

```plaintext
/* U-Boot FIT image source: kernel + DTB variants with signature */
/dts-v1/;
/ {
    description = "Robot firmware image";
    #address-cells = <1>;
    images {
        kernel-1 {
            description = "Linux kernel";
            data = /incbin/("Image.gz");
            type = "kernel";
            arch = "arm64";
            os = "linux";
            compression = "gzip";
            load = <0x80080000>;
            entry = <0x80080000>;
            hash-1 { algo = "sha256"; };
        };
        fdt-rev-b {
            description = "DTB rev B";
            data = /incbin/("acme-robot-b.dtb");
            type = "flat_dt";
            arch = "arm64";
            compression = "none";
            hash-1 { algo = "sha256"; };
        };
    };
    configurations {
        default = "conf-rev-b";
        conf-rev-b {
            kernel = "kernel-1";
            fdt = "fdt-rev-b";
            signature-1 {
                algo = "sha256,rsa2048";
                key-name-hint = "robot-dev";
                sign-images = "fdt", "kernel";
            };
        };
    };
};
```

```bash
mkimage -f robot.its robot.itb
mkimage -F -k keys -K u-boot.dtb -r robot.itb       # sign
```

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Describe hardware, do not encode policy**: Put wiring, addresses, clocks, rails, and orientation in the device tree; put behavior and tuning in drivers and user-space configuration.
2. **Build from a validated reference**: Start from the SoC vendor or upstream board DTS, and run `dtbs_check` against the binding schemas on every change.
3. **Layer your trees**: SoC `.dtsi`, module `.dtsi`, board `.dts`, and overlays for optional hardware and variants keep changes small and reviewable.
4. **Own the pin map**: Maintain a single authoritative table of pins, functions, and pull settings shared by electrical and software teams, and generate or cross-check DT nodes against it.
5. **Prefer upstream drivers and bindings**: Reduce vendor-fork drift and future upgrade cost; document any custom `vendor,` properties with binding schemas.
6. **Keep DTB and kernel paired**: Ship them as one unit and test them together on hardware; never assume DTB backward compatibility across kernel versions.
7. **Hold hardware in a safe state at boot**: Use pinctrl defaults, GPIO hogs, and pull resistors to keep motor drivers, brakes, and actuators inactive until software takes control, and back that with hardware safeguards.
8. **Automate validation**: Run schema checks, overlay merges, and boot smoke tests in CI, with hardware-in-the-loop tests for peripheral enumeration.
9. **Secure the boot chain**: Sign kernel, DTB, and overlays; restrict run-time overlay and physical memory access on production systems.
10. **Document variants**: Record which DTB or overlay combination applies to each hardware revision, and expose the revision to software through `/proc/device-tree/model` or an identifying EEPROM.

**Example**: Board-revision-aware selection in U-Boot (boot script sketch)

```plaintext
# boot.cmd
# Read a hardware revision from a GPIO strap and pick the matching DTB
gpio input 20
if test $? -eq 1; then setenv fdtfile acme-robot-b.dtb; else setenv fdtfile acme-robot-a.dtb; fi

load mmc 0:1 ${kernel_addr_r} Image
load mmc 0:1 ${fdt_addr_r} ${fdtfile}
fdt addr ${fdt_addr_r}
fdt resize 8192
for ovl in ${overlays}; do
    load mmc 0:1 ${overlay_addr} ${ovl}.dtbo && fdt apply ${overlay_addr}
done
setenv bootargs console=ttyS0,115200 root=/dev/mmcblk0p2 rootwait rw
booti ${kernel_addr_r} - ${fdt_addr_r}
```

Shell-like syntax in U-Boot scripts depends on the U-Boot configuration (`CONFIG_HUSH_PARSER`) and the specific commands compiled in [version- and configuration-dependent].

**Conclusion**

The device tree separates hardware description from driver code, allowing one kernel to support many boards and making board wiring explicit, reviewable, and versionable. Reliable robotics platforms treat the device tree as part of the product: layered from SoC to board to overlays, validated against binding schemas, paired with a specific kernel and bootloader, and exercised by boot tests on real hardware. Careful handling of pin multiplexing, clocks, regulators, interrupts, reserved memory, and boot-time GPIO states prevents the majority of bring-up failures, while signed boot chains and controlled overlay use protect the integrity of the hardware description in the field. Node names, bindings, and tools vary by kernel version, vendor BSP, and bootloader, so validate against the exact software and hardware you deploy.

---

**Related Topics**

- Kernel configuration, modules, and out-of-tree driver integration
- U-Boot, TF-A, and secure boot chains for embedded robotics
- Yocto and Buildroot for reproducible robot OS images
- Device files, udev, and peripheral access
- Pin control, GPIO, I2C, SPI, and CAN driver frameworks
- Remoteproc, RPMsg, and heterogeneous multicore (Linux + real-time core) design
- V4L2 media controller and MIPI CSI camera bring-up
- Real-time Linux (PREEMPT_RT) and interrupt/CPU isolation
- FPGA and programmable logic integration (Zynq, Kria) with device tree overlays
- OTA updates with A/B slots and paired kernel/DTB deployment