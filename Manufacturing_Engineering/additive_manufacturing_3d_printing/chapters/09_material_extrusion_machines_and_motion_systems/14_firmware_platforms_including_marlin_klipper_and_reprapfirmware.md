## Firmware Platforms Including Marlin, Klipper and RepRapFirmware


### Overview

Printer firmware is the real-time software that turns G-code (the text command language describing toolpaths and machine actions) into precisely timed electrical signals. It drives stepper motors, regulates heaters, reads sensors and enforces safety limits. In material extrusion (FFF/FDM) machines, the firmware largely determines achievable speed, print quality, configurability and failure behavior.

This reference covers three open-source platforms:

- **Marlin**: a monolithic firmware compiled for a single microcontroller (MCU). It dominates budget and hobby printers.
- **Klipper**: a split architecture in which a host computer (such as a Raspberry Pi) does the heavy planning and a simple MCU firmware executes timestamped step commands.
- **RepRapFirmware (RRF)**: firmware developed primarily by Duet3D. It is configured at runtime through G-code files and is closely tied to Duet controller hardware.

All three are distributed under GPLv3-family open-source licenses, which is why many commercial printers ship customized forks. Defaults, syntax and feature availability change between releases, so verify details against the documentation for your exact version and board.

**Key Points**

- Firmware sits between the slicer's G-code and the physical hardware. It owns motion planning, stepper pulse generation, thermal control and safety.
- Marlin is configured at compile time, Klipper by a text file read at host restart, and RepRapFirmware by G-code files read at boot.
- Klipper moves computation to the host. Marlin and RRF do everything on the controller board.
- Safety features such as thermal runaway protection are firmware features. Verify that they are enabled and working on any machine.

### Responsibilities of Printer Firmware

| Function | Description |
| --- | --- |
| G-code parsing | Interprets motion (`G0`/`G1`), temperature (`M104`/`M109`), fan (`M106`) and configuration commands |
| Motion planning | Builds velocity profiles with acceleration limits, look-ahead and cornering control |
| Step generation | Emits step/direction pulses at precise times to stepper drivers |
| Kinematics | Converts Cartesian toolhead coordinates to motor positions (CoreXY, delta, SCARA and others) |
| Thermal control | Reads thermistors/thermocouples and regulates heater power (PID or model-based) |
| Extrusion control | Retraction, pressure/linear advance, flow handling |
| Calibration support | Bed leveling, probing, resonance compensation, PID autotune |
| Safety | Thermal runaway detection, min/max temperature limits, watchdogs, emergency stop |
| User interface | LCD menus, web interfaces, host protocols |
| Persistence | Storing configuration (EEPROM, config files) |

### Foundational Concepts

#### Steps per Millimeter

A stepper motor turns a fixed number of full steps per revolution (commonly $N_{\text{full}} = 200$ for a 1.8° motor). The driver subdivides each step into $\mu$ microsteps. For a belt-driven axis with belt pitch $p$ and pulley tooth count $z$:

$$\text{steps/mm} = \frac{N_{\text{full}} \cdot \mu}{p \cdot z}$$

**Example**: $200 \times 16 / (2\,\text{mm} \times 20) = 80$ steps/mm. For a leadscrew with lead $L$ (mm per revolution), replace $p \cdot z$ with $L$. An 8 mm lead gives $200 \times 16 / 8 = 400$ steps/mm.

Klipper expresses the same quantity as `rotation_distance`, the distance moved per full motor revolution. For the belt above it is $2 \times 20 = 40$ mm. Marlin and RRF use steps/mm directly (`M92`).

#### Trapezoidal Velocity Profiles and Look-Ahead

Firmware accelerates toward a target feedrate, cruises, then decelerates. Starting from speed $v_0$ and reaching $v$ at acceleration $a$ takes distance:

$$d = \frac{v^2 - v_0^2}{2a}$$

For a move of length $d$ that starts and ends at rest and is too short to reach the cruise speed, the profile is triangular with peak speed:

$$v_{\text{peak}} = \sqrt{a\,d}$$

**Example**: with $a = 3000\ \text{mm/s}^2$ and a 10 mm move, $v_{\text{peak}} = \sqrt{30000} \approx 173$ mm/s. To cruise at 200 mm/s, the toolhead would need $200^2/(2 \cdot 3000) \approx 6.7$ mm just to accelerate, so a 10 mm segment never reaches 200 mm/s.

**Look-ahead** examines queued segments so the toolhead need not stop between them. It computes the maximum speed permitted at each junction, then runs a backward and forward pass so the speeds are reachable under the acceleration limits. All three firmwares implement look-ahead, but they differ in how they limit junction speed.

#### Cornering: Classic Jerk vs. Junction Deviation

- **Classic jerk** (Marlin legacy, RRF `M566`): the maximum instantaneous speed change per axis allowed at a junction without deceleration.
- **Junction deviation** (Marlin default in 2.x, derived from the Grbl project): treats the corner as a virtual arc that deviates from the sharp corner by a distance $\delta$. The maximum junction speed is:

$$v_j = \sqrt{\frac{a\,\delta\,\sin(\theta/2)}{1-\sin(\theta/2)}}$$

Here $\theta$ is the angle between the two segments, so $\theta = 180°$ is a straight continuation and $v_j$ is unbounded.

- **Klipper's `square_corner_velocity`** (SCV): the user specifies the speed permitted at a 90° corner, and Klipper derives an equivalent junction deviation:

$$\delta = \frac{(\sqrt{2}-1)\,v_{\text{scv}}^2}{a}$$

**Example**: with $a = 3000\ \text{mm/s}^2$ and $\delta = 0.013$ mm, a 90° corner gives $v_j \approx 9.7$ mm/s. Klipper with `square_corner_velocity: 5` and $a = 3000$ gives $\delta \approx 0.00345$ mm, and the 90° junction speed is 5 mm/s by construction.

#### Pressure / Linear Advance

Extruder pressure lags behind filament motion, so corners bulge and starts are under-extruded. Pressure compensation adds a correction proportional to extruder velocity:

$$e_{\text{cmd}}(t) = e(t) + K\,\dot{e}(t)$$

- Marlin calls this Linear Advance (`M900 K`).
- Klipper calls it Pressure Advance (`pressure_advance`, in seconds, with a smoothing window).
- RRF calls it Pressure Advance (`M572 D S`, in seconds).

The correct $K$ depends on filament, nozzle, temperature and (strongly) whether the extruder is direct drive or Bowden. It must be calibrated, typically with a test print.

#### Input Shaping and Resonance

A gantry behaves as a spring-mass system with natural frequency:

$$f_0 = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Acceleration changes excite this resonance and cause "ringing" or "ghosting" on the part. **Input shaping** convolves the commanded motion with a short impulse sequence that cancels the induced vibration. For the simplest shaper (ZV), with damping ratio $\zeta$ and damped period $T_d$:

$$K = e^{-\zeta\pi/\sqrt{1-\zeta^2}},\quad A_1 = \frac{1}{1+K},\quad A_2 = \frac{K}{1+K},\quad t_2 = \frac{T_d}{2}$$

Higher-order shapers (MZV, EI, 2HUMP_EI, 3HUMP_EI) are more robust to frequency error but add more smoothing and delay. Klipper and RRF support accelerometer-assisted measurement. Marlin has added input shaping in recent 2.1.x releases (feature scope is version-dependent).

#### Thermal Control

Heaters are commonly regulated by PID control:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $e(t)$ is the temperature error. Each firmware offers autotune (`M303` in Marlin and RRF, `PID_CALIBRATE` in Klipper). Newer releases of some firmwares also offer model-based alternatives (Marlin's MPC, and MPC support in Klipper and its forks). Treat those as version-dependent and check your release's documentation.

#### Kinematic Transforms

For CoreXY, the motor positions $A$, $B$ relate to toolhead position by:

$$A = X + Y,\qquad B = X - Y$$

with inverse $X = (A+B)/2$ and $Y = (A-B)/2$. For a delta printer, the carriage height for tower $i$ at position $(x_i, y_i)$ with rod length $L$ is:

$$Z_i = z + \sqrt{L^2 - (x - x_i)^2 - (y - y_i)^2}$$

### Architecture Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="100%" role="img" aria-label="Firmware Architectures (svg_diagram)">
<title>Firmware Architectures (svg_diagram)</title>
<rect x="0" y="0" width="960" height="470" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b1b1b">Firmware Architectures (svg_diagram)</text>
<text x="160" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1565c0">Marlin</text>
<rect x="20" y="68" width="280" height="58" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="160" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Host / UI (optional)</text>
<text x="160" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">OctoPrint, LCD, SD card</text>
<line x1="160" y1="126" x2="160" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="152" width="280" height="58" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="160" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">G-code parser</text>
<text x="160" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">serial, SD and UI command queue</text>
<line x1="160" y1="210" x2="160" y2="234" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="236" width="280" height="58" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="160" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Planner</text>
<text x="160" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">look-ahead, junction deviation</text>
<line x1="160" y1="294" x2="160" y2="318" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="320" width="280" height="58" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="160" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Stepper + temperature ISRs</text>
<text x="160" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">Bresenham stepping, PID, linear advance</text>
<line x1="160" y1="378" x2="160" y2="402" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="404" width="280" height="44" rx="6" fill="#eeeeee" stroke="#666666" />
<text x="160" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b1b1b">Drivers, heaters, sensors</text>
<text x="480" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#2e7d32">Klipper</text>
<rect x="340" y="68" width="280" height="58" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="480" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Web UI</text>
<text x="480" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">Mainsail, Fluidd, KlipperScreen</text>
<line x1="480" y1="126" x2="480" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="340" y="152" width="280" height="58" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="480" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Moonraker API server</text>
<text x="480" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">HTTP / WebSocket, file management</text>
<line x1="480" y1="210" x2="480" y2="234" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="340" y="236" width="280" height="58" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="480" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Klippy host (Python + C helpers)</text>
<text x="480" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">look-ahead, kinematics, input shaping</text>
<line x1="480" y1="294" x2="480" y2="318" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="340" y="320" width="280" height="58" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="480" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">MCU firmware (C), one or more MCUs</text>
<text x="480" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">timestamped step queue, ADC, PWM, watchdog</text>
<line x1="480" y1="378" x2="480" y2="402" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="340" y="404" width="280" height="44" rx="6" fill="#eeeeee" stroke="#666666" />
<text x="480" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b1b1b">Drivers, heaters, sensors</text>
<text x="800" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ef6c00">RepRapFirmware</text>
<rect x="660" y="68" width="280" height="58" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="800" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Duet Web Control / PanelDue</text>
<text x="800" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">browser UI or touchscreen</text>
<line x1="800" y1="126" x2="800" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="660" y="152" width="280" height="58" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="800" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">Standalone web server or SBC</text>
<text x="800" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">WiFi/Ethernet, or Duet Software Framework</text>
<line x1="800" y1="210" x2="800" y2="234" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="660" y="236" width="280" height="58" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="800" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">RRF core on main board</text>
<text x="800" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">G-code files, Move/DDA, Heat, object model</text>
<line x1="800" y1="294" x2="800" y2="318" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="660" y="320" width="280" height="58" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="800" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b1b1b">CAN-FD expansion / tool boards</text>
<text x="800" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b1b1b">Duet 3 only, optional</text>
<line x1="800" y1="378" x2="800" y2="402" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="660" y="404" width="280" height="44" rx="6" fill="#eeeeee" stroke="#666666" />
<text x="800" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b1b1b">Drivers, heaters, sensors</text>
</svg>

The motion pipelines differ most in where planning and step timing are computed:

```mermaid
flowchart LR
    subgraph MAR["Marlin: single MCU"]
        direction LR
        A1["G-code parser"] --> A2["Planner: look-ahead"] --> A3["Stepper ISR: Bresenham"]
    end
    subgraph KLI["Klipper: host plus MCU"]
        direction LR
        B1["Klippy G-code"] --> B2["Look-ahead and kinematics"] --> B3["Step compression"] --> B4["MCU step queue"]
    end
    subgraph RRF["RepRapFirmware: main board"]
        direction LR
        C1["G-code interpreter"] --> C2["Move: DDA objects"] --> C3["Step ISR and drivers"]
    end
```

### Marlin

#### Background and Architecture

Marlin originated in the early 2010s as an Arduino-based firmware derived from the Sprinter and Grbl projects. Marlin 2.x added a hardware abstraction layer (HAL) enabling 32-bit targets, including STM32, LPC176x, SAMD and others, alongside the original 8-bit AVR (ATmega2560 on RAMPS-style boards). Active development typically occurs on a `bugfix-2.1.x` branch, with example configurations in a separate repository.

Marlin is a single-image firmware. One MCU runs the G-code parser, planner, stepper interrupt service routine (ISR), temperature management and display. Steps are generated inside a timer-driven ISR using a Bresenham-style algorithm that interleaves axes, with acceleration applied per block.

#### Configuration Model

Marlin is configured at compile time through `Configuration.h` and `Configuration_adv.h` (plus pin definitions per board). Features are enabled with `#define` and disabled by commenting them out, which reduces flash usage on small MCUs. Changing a feature or board requires recompiling and reflashing. Many runtime values (steps/mm, acceleration, PID, probe offset) can be changed with G-code and persisted to EEPROM with `M500` when `EEPROM_SETTINGS` is enabled.

Typical build workflow: edit configuration files, build with PlatformIO (commonly through VS Code) for the board's environment, and flash the resulting binary via SD card bootloader, DFU or ISP. Behavior varies by board bootloader.

**Example**: a representative `Configuration.h` fragment (illustrative values for a CoreXY-like machine with a probe):

```c
#define MOTHERBOARD BOARD_BTT_SKR_V1_4_TURBO
#define SERIAL_PORT 0
#define BAUDRATE 250000
#define EXTRUDERS 1

#define TEMP_SENSOR_0 1          // 100k thermistor table
#define TEMP_SENSOR_BED 1
#define HEATER_0_MAXTEMP 275
#define BED_MAXTEMP 120
#define PIDTEMP
#define PIDTEMP_BED
#define THERMAL_PROTECTION_HOTENDS
#define THERMAL_PROTECTION_BED

#define X_DRIVER_TYPE TMC2209
#define Y_DRIVER_TYPE TMC2209
#define Z_DRIVER_TYPE TMC2209
#define E0_DRIVER_TYPE TMC2209

//                                  X    Y    Z    E
#define DEFAULT_AXIS_STEPS_PER_UNIT { 80,  80, 400,  93 }
#define DEFAULT_MAX_FEEDRATE        { 300, 300,  10,  50 }   // mm/s
#define DEFAULT_MAX_ACCELERATION    { 3000, 3000, 100, 5000 } // mm/s^2
#define DEFAULT_ACCELERATION        3000
#define DEFAULT_TRAVEL_ACCELERATION 3000

#define JUNCTION_DEVIATION_MM 0.013

#define BLTOUCH
#define NOZZLE_TO_PROBE_OFFSET { -40, -10, 0 }
#define AUTO_BED_LEVELING_BILINEAR
#define EEPROM_SETTINGS
```

And in `Configuration_adv.h`:

```c
#define LIN_ADVANCE
#if ENABLED(LIN_ADVANCE)
  #define ADVANCE_K 0.0      // calibrate per filament / extruder
#endif
#define S_CURVE_ACCELERATION  // optional smoother acceleration
```

#### Notable Features

- **Bed leveling**: manual mesh (MBL), bilinear, 3-point, and Unified Bed Leveling (UBL, with `G29` sub-commands and mesh editing). Probes include BLTouch, inductive/capacitive sensors and nozzle-contact sensors.
- **Drivers**: native TMC2130/2208/2209/5160 support (SPI/UART), with StealthChop/SpreadChop selection and sensorless homing options.
- **Motion**: junction deviation, optional classic jerk, S-curve acceleration, Linear Advance, and recent input-shaping support (version-dependent).
- **Safety and reliability**: thermal runaway protection, watchdog, power-loss recovery (`POWER_LOSS_RECOVERY`), filament runout handling, emergency parser (`M112`, `M108`, `M410` handled even when the command buffer is full).
- **Kinematics**: Cartesian, CoreXY/XZ/YZ, delta, SCARA and others (set at compile time).
- **Multi-tool**: multiple extruders, dual X carriage, mixing extruders, and switching or parking tool options.
- **Hosts and UIs**: serial hosts such as OctoPrint, many LCD and TFT controllers, and the host action command protocol for pause/resume prompts.

**Output**: `M503` reports active settings (format is illustrative and varies by version):



```
echo:; Steps per unit:
echo:  M92 X80.00 Y80.00 Z400.00 E93.00
echo:; Maximum feedrates (units/s):
echo:  M203 X300.00 Y300.00 Z10.00 E50.00
echo:; Maximum Acceleration (units/s2):
echo:  M201 X3000 Y3000 Z100 E5000
echo:; Acceleration (units/s2):
echo:  M204 P3000.00 R3000.00 T3000.00
echo:; Advanced:
echo:  M205 B20000.00 S0.00 T0.00 J0.01
echo:; Linear Advance:
echo:  M900 K0.00
```

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Standalone: no host computer required | Changing features or board settings requires recompiling and reflashing |
| Huge community, widely documented, runs on very cheap boards | Planning and stepping share one MCU, which limits peak speed on 8-bit and slower 32-bit MCUs |
| Mature safety features and UI support | Configuration is spread over large header files and is error-prone |
| Predictable behavior, easy to diagnose with serial logs | Tuning workflows (resonance, accelerometers) are less integrated than in Klipper or RRF |

### Klipper

#### Background and Architecture

Klipper separates responsibilities between two processors:

1. **Host (Klippy)**: a Python program (with C helper modules) running on a Linux computer. It parses G-code, runs look-ahead planning, applies kinematics, pressure advance and input shaping, and computes step times for every stepper.
2. **MCU firmware**: a small C firmware on the control board. It maintains a queue of future step events, reads sensors, drives PWM outputs and enforces timeouts.

The two communicate over USB, UART or CAN using a compact binary protocol with sequence numbers, CRC and retransmission. The protocol vocabulary is negotiated when the host connects, so the host adapts to the MCU build. The host also synchronizes its clock with each MCU's clock, so it can schedule events at MCU clock times.

Steps are sent as compressed `queue_step`-style commands, each carrying an interval, a count and a per-step interval change (an "add" term). This lets one command describe many steps with constant or linearly changing spacing, which suits acceleration ramps. The host keeps the MCU queues filled a short time ahead (on the order of seconds; buffer sizes are implementation details that may change between versions).

Because planning runs on a fast host CPU, Klipper can combine high step rates and acceleration with features such as input shaping that would burden a small MCU. It also supports multiple MCUs (for example a main board plus a toolhead board over CAN), with a clock synchronization mechanism across them.

#### Software Stack

- **Klipper (Klippy + MCU firmware)**: `printer.cfg` is the configuration.
- **Moonraker**: an HTTP/WebSocket API server for file handling, job queue, and integrations.
- **Mainsail or Fluidd**: browser UIs. **KlipperScreen**: touchscreen UI.
- **KIAUH** and prebuilt images such as MainsailOS are common installation helpers.

Klipper's MCU firmware is built per MCU using a menu configuration (`make menuconfig`, then `make`) selecting the MCU architecture, bootloader offset, clock source and communication interface, then flashed with the board's mechanism. When Klipper is updated, the host and MCU protocol versions must stay compatible, so MCUs generally need to be reflashed after significant updates.

#### Configuration Model

`printer.cfg` is an INI-style text file read when Klipper starts. Most changes only require a `RESTART` (host reload), not reflashing. Tuning commands such as `PID_CALIBRATE` and `PROBE_CALIBRATE` write results into an auto-generated block at the end of the file when `SAVE_CONFIG` is issued.

**Example**: a representative CoreXY `printer.cfg` fragment (pin names are placeholders):

```ini
[mcu]
serial: /dev/serial/by-id/usb-Klipper_stm32f446xx_XXXXXXXX-if00

[printer]
kinematics: corexy
max_velocity: 300
max_accel: 3000
minimum_cruise_ratio: 0.5       # older versions: max_accel_to_decel
square_corner_velocity: 5.0
max_z_velocity: 15
max_z_accel: 100

[stepper_x]
step_pin: PF13
dir_pin: PF12
enable_pin: !PF14
microsteps: 16
rotation_distance: 40            # 2 mm pitch x 20 teeth
endstop_pin: ^PG6
position_endstop: 0
position_max: 300
homing_speed: 50

[tmc2209 stepper_x]
uart_pin: PC4
run_current: 0.8
stealthchop_threshold: 0

[extruder]
step_pin: PB3
dir_pin: PB2
enable_pin: !PD5
microsteps: 16
rotation_distance: 22.68
nozzle_diameter: 0.400
filament_diameter: 1.750
heater_pin: PA2
sensor_type: ATC Semitec 104GT-2
sensor_pin: PF4
control: pid
pid_Kp: 22.2
pid_Ki: 1.08
pid_Kd: 114
min_temp: 0
max_temp: 270
pressure_advance: 0.04

[heater_bed]
heater_pin: PA3
sensor_type: ATC Semitec 104GT-2
sensor_pin: PF3
control: watermark
min_temp: 0
max_temp: 120

[input_shaper]
shaper_freq_x: 55.0
shaper_type_x: mzv
shaper_freq_y: 47.6
shaper_type_y: mzv

[gcode_macro START_PRINT]
gcode:
    {% set BED_TEMP = params.BED_TEMP|default(60)|float %}
    {% set EXTRUDER_TEMP = params.EXTRUDER_TEMP|default(200)|float %}
    M140 S{BED_TEMP}
    M104 S{EXTRUDER_TEMP}
    G28
    M190 S{BED_TEMP}
    M109 S{EXTRUDER_TEMP}
```

The slicer's start G-code then calls `START_PRINT BED_TEMP=60 EXTRUDER_TEMP=210` (using the slicer's own placeholder variables; names differ between slicers).

#### Notable Features

- **Kinematics**: Cartesian, CoreXY, CoreXZ, hybrid variants, delta, deltesian, rotary delta, polar and cable winch, plus others in current releases.
- **Pressure Advance** with a configurable smoothing window.
- **Resonance compensation**: ADXL345-class accelerometer support, `TEST_RESONANCES` and `SHAPER_CALIBRATE`, with ZV, MZV, EI, 2HUMP_EI and 3HUMP_EI shapers.
- **Bed leveling and gantry alignment**: `BED_MESH_CALIBRATE`, `Z_TILT_ADJUST`, `QUAD_GANTRY_LEVEL`, `SCREWS_TILT_CALCULATE`, `PROBE_CALIBRATE`.
- **Macros** using Jinja2 templates, with conditionals, loops and variables.
- **Extended G-code**: `COMMAND PARAM=value` style (for example `SET_VELOCITY_LIMIT`, `SET_PRESSURE_ADVANCE`, `EXCLUDE_OBJECT`).
- **Multi-MCU**: several MCUs and CAN toolhead boards, with firmware and host kept in step.
- **Drivers**: TMC2130/2208/2209/2660/5160 configuration over SPI/UART, runtime current adjustment, sensorless homing via virtual endstops.
- **Thermal safety**: `verify_heater` monitoring, `min_temp`/`max_temp` shutdown, and MCU-side heater timeouts if the host stops communicating (exact defaults are version-dependent).

**Output**: `SHAPER_CALIBRATE` summarizing candidate shapers (values are illustrative, and the exact format varies by version):



```
Fitted shaper 'zv' frequency = 55.4 Hz (vibrations = 22.1%, smoothing ~= 0.121)
Fitted shaper 'mzv' frequency = 53.8 Hz (vibrations = 7.2%, smoothing ~= 0.146)
Fitted shaper 'ei' frequency = 62.0 Hz (vibrations = 4.1%, smoothing ~= 0.133)
Recommended shaper_type_x = mzv, shaper_freq_x = 53.8 Hz
```

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| High speed and acceleration without a fast MCU | Requires a host computer, which adds cost and an extra failure point |
| Integrated resonance tuning and pressure advance | If the host crashes or loses connection mid-print, the print typically stops |
| Configuration changes without recompiling the MCU firmware | Not every Marlin M-code exists natively; some require macros or modules |
| Excellent flexibility and multi-MCU support | Host and MCU versions must stay compatible after updates |
| Active ecosystem of UIs and community macros | Web interfaces are typically unauthenticated by default and need network hygiene |

Community forks exist (such as Kalico, formerly known as Danger Klipper) that add features ahead of mainline. Check their compatibility notes before mixing documentation.

### RepRapFirmware

#### Background and Architecture

RepRapFirmware (RRF) descends from the RepRap project's firmware and is developed primarily by Duet3D for its Duet boards (Duet 2 and the Duet 3 family). Its design goals include runtime configurability, rich G-code semantics and tight integration with a web interface.

- **Duet 2**: ARM Cortex-M4 based, standalone with WiFi or Ethernet.
- **Duet 3 MB6HC / MB6XD / Mini 5+**: 32-bit boards with more drivers and CAN-FD, enabling expansion and tool boards (such as the 1LC) on a CAN bus. Duet 3 can run standalone or with a single-board computer (SBC) using the Duet Software Framework (DSF).
- Community ports exist for some STM32 and LPC boards, with varying feature coverage.

In RRF, each planned move is represented by a digital differential analyzer (DDA) object, and step generation is driven by the main board's step timer interrupts. All planning happens on the board, but the board's MCU is considerably more capable than an 8-bit AVR.

#### Configuration Model

RRF has no compile-time hardware configuration. A set of G-code files in the `/sys` directory configure and operate the machine:

| File | Purpose |
| --- | --- |
| `config.g` | Executed at boot: hardware mapping, kinematics, limits, heaters, tools |
| `config-override.g` | Values saved with `M500` (for example heater tuning, probe trigger height) |
| `homeall.g`, `homex.g`, `homey.g`, `homez.g` | Homing sequences |
| `bed.g` | Run by `G32`: bed leveling or tilt correction sequences |
| `tpre#.g`, `tpost#.g`, `tfree#.g` | Tool change macros |
| `pause.g`, `resume.g`, `stop.g`, `cancel.g` | Job control macros |
| `/macros` | User-callable macros |

Hardware is described with G-code commands: pins are named as strings (for example `"io1.in"`, `"out0"`), heaters and fans are created with `M950`, sensors with `M308`, drivers with `M584`/`M569`. RRF G-code supports conditionals (`if`, `while`), variables and expressions backed by an **object model**, a structured tree of machine state queryable with `M409` and referenced in expressions.

**Example**: a representative `config.g` fragment for a CoreXY Duet 3 (illustrative; verify pin names and commands against your board and RRF version):

```gcode
; General
G90
M83
M550 P"MyPrinter"
M669 K1                                      ; CoreXY

; Drives (Duet 3 standalone addresses drivers as 0.n; Duet 2 uses plain integers)
M569 P0.0 S1                                 ; X
M569 P0.1 S1                                 ; Y
M569 P0.2 S0                                 ; Z
M569 P0.3 S0                                 ; E
M584 X0.0 Y0.1 Z0.2 E0.3
M350 X16 Y16 Z16 E16 I1                      ; 16x microstepping, interpolation on
M92 X80 Y80 Z400 E420                        ; steps/mm
M566 X900 Y900 Z60 E120                      ; jerk, mm/min
M203 X18000 Y18000 Z900 E7200                ; max speeds, mm/min
M201 X3000 Y3000 Z100 E1500                  ; max accelerations, mm/s^2
M906 X1000 Y1000 Z1000 E800 I30              ; motor currents mA, idle %
M84 S30                                      ; idle timeout
M208 X0:300 Y0:300 Z0:350                    ; axis limits
M574 X1 S1 P"io1.in"                         ; low-end X endstop
M574 Y1 S1 P"io2.in"

; Heaters and sensors
M308 S0 P"temp0" Y"thermistor" T100000 B4138 A"Bed"
M950 H0 C"out0" T0
M140 P0 H0
M143 H0 S120
M308 S1 P"temp1" Y"thermistor" T100000 B4725 C7.06e-8 A"Nozzle"
M950 H1 C"out1" T1
M143 H1 S280

; Fans and tool
M950 F0 C"out3" Q500
M106 P0 S0 H-1 C"Part fan"
M563 P0 S"Extruder" D0 H1 F0
G10 P0 X0 Y0 Z0

; Pressure advance and input shaping (syntax/availability depend on RRF version)
M572 D0 S0.04
M593 P"zvd" F45
```

A probe and leveling setup might look like this (also illustrative):

```gcode
M558 P9 C"io3.in" H5 F300 T6000     ; BLTouch-type probe
G31 P500 X-30 Y-10 Z2.5             ; trigger value and offsets
M557 X20:280 Y20:280 S65            ; mesh grid
```

```gcode
; bed.g - three-point correction with leadscrews
M671 X-10:150:310 Y0:300:0 S5
G30 P0 X20 Y20 Z-99999
G30 P1 X150 Y280 Z-99999
G30 P2 X280 Y20 Z-99999 S3
```

```gcode
; homeall.g (G1 H1 moves until the endstop triggers; H2 moves without requiring homed axes)
G91
G1 H2 Z5 F600
G1 H1 X-310 Y-310 F3600
G1 X5 Y5 F6000
G1 H1 X-10 Y-10 F360
G90
```

**Output**: `M115` firmware identification (illustrative):



```
FIRMWARE_NAME: RepRapFirmware for Duet 3 MB6HC FIRMWARE_VERSION: 3.5.x ELECTRONICS: Duet 3 MB6HC v1.02 or later FIRMWARE_DATE: <build date>
```

#### Notable Features

- **Runtime configuration** with no reflashing for hardware changes; configuration lives on an SD card and is viewable and editable through the web UI.
- **Duet Web Control (DWC)**: a built-in web interface for standalone boards, with file editor, macro buttons, console and live status.
- **Object model and expressions**: macros can read live machine state (positions, temperatures, tool offsets) and make decisions.
- **Heightmap compensation**: `G29` probes a grid defined by `M557` and stores a heightmap, with taper control (`M376`).
- **Tool changing and multi-tool**: `M563` defines tools, `G10` sets offsets, and tool change macros run on selection. RRF is widely used on tool changer machines.
- **Machine modes**: `M451` (FFF), `M452` (laser) and `M453` (CNC) allow multi-purpose machines.
- **Kinematics**: Cartesian, CoreXY and related Core variants, delta, SCARA, Hangprinter and polar variants (version-dependent).
- **Drivers and sensorless homing**: TMC driver control through the firmware (`M915` for stall detection with `M574 ... S3`).
- **Power-fail handling**: some Duet boards offer power loss detection and a `resurrect` mechanism (`M916`, `M911`), with hardware support dependent on the board.
- **CAN-FD expansion** (Duet 3): remote toolboards for fewer wires and distributed I/O.
- **Heater tuning**: `M303` autotune with results stored via `M307`/`M500`.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| No compile step: configuration is G-code, editable in the browser | Tied mainly to Duet hardware, which costs more than generic boards |
| Rich object model, conditional G-code and macros | Some units differ from Marlin (feedrates in mm/min), which causes migration mistakes |
| Excellent for tool changers and multi-axis machines | Smaller community than Marlin, and ports to non-Duet boards may lag |
| Strong standalone experience with no extra host | Peak planning throughput is bounded by the main board (Klipper can offload to a host) |

### Side-by-Side Comparison

| Aspect | Marlin | Klipper | RepRapFirmware |
| --- | --- | --- | --- |
| Architecture | Monolithic, single MCU | Host (Python) plus MCU(s) | Monolithic on main board, optional SBC |
| Configuration | Compile-time headers; runtime EEPROM values | `printer.cfg`, reload on `RESTART` | G-code files at boot (`config.g`) |
| Typical hardware | Wide range of 8-bit and 32-bit boards | Many 32-bit MCUs plus a Linux host | Duet 2 / Duet 3 boards (some ports) |
| Host required | No | Yes | No (optional SBC) |
| Cornering control | Junction deviation or classic jerk | Square corner velocity | Jerk (`M566`) |
| Pressure compensation | Linear Advance (`M900`) | Pressure Advance | Pressure Advance (`M572`) |
| Input shaping | Recent 2.1.x (limited shapers, version-dependent) | Yes, with accelerometer calibration | Yes (`M593`), with accelerometer support |
| Mesh leveling | ABL variants, UBL | `bed_mesh` | `G29` heightmap |
| UI | LCD/TFT, OctoPrint | Mainsail, Fluidd, KlipperScreen | DWC, PanelDue |
| Multi-MCU / CAN | No | Yes | Yes (Duet 3 CAN-FD) |
| Tool changing | Built-in parking/switching options | Macros and community modules | Native, well-established |
| Reload cost | Recompile and reflash | Restart host service | Re-run config or reboot |
| Power-loss recovery | `POWER_LOSS_RECOVERY` | Macro/module-based (varies) | Hardware-assisted on some boards |
| Learning curve | Moderate (header editing) | Moderate to high (host stack) | Moderate (G-code configuration) |

### Translating Settings Between Platforms

| Concept | Marlin | Klipper | RepRapFirmware |
| --- | --- | --- | --- |
| Steps / distance | `M92`, `DEFAULT_AXIS_STEPS_PER_UNIT` | `rotation_distance` + `microsteps` | `M92`, `M350` |
| Max feedrate | `M203` (mm/s) | `max_velocity`, `SET_VELOCITY_LIMIT` | `M203` (mm/min) |
| Acceleration | `M204`, `M201` | `max_accel` | `M204` (P/T), `M201` |
| Cornering | `M205 J` / `M205 X Y` | `square_corner_velocity` | `M566` (mm/min) |
| Extrusion pressure | `M900 K` | `pressure_advance` | `M572 D S` |
| Heater tuning | `M303`, `M301` | `PID_CALIBRATE` + `SAVE_CONFIG` | `M303`, `M307` |
| Save settings | `M500` | `SAVE_CONFIG` | `M500` (`config-override.g`) |
| Probe offsets | `M851`, `NOZZLE_TO_PROBE_OFFSET` | `[probe]` offsets, `PROBE_CALIBRATE` | `M558`, `G31` |
| Mesh | `G29` | `BED_MESH_CALIBRATE` | `G29` |
| Sensorless homing | `SENSORLESS_HOMING` | `virtual_endstop` | `M915` + `M574 S3` |

**Unit hazard**: Marlin `M203` uses mm/s, while RRF `M203` and `M566` use mm/min. Copying numbers between platforms without converting units is a common cause of slow or unstable machines.

**Slicer G-code flavor**: slicers have flavor options (Marlin, Klipper, RepRapFirmware) that affect start/end G-code, pressure advance insertion, and acceleration commands. Choose the one matching your firmware and review start/end scripts.

### Commissioning Workflow

A typical bring-up sequence is similar across the three platforms, differing mainly in where each step is performed:

```mermaid
flowchart TD
    A["Select board and firmware"] --> B["Install or flash firmware"]
    B --> C["Configure kinematics, steps/mm, limits"]
    C --> D["Verify motor direction and endstops"]
    D --> E{"Axes move correctly?"}
    E -- "No" --> C
    E -- "Yes" --> F["Verify thermistors and heater response"]
    F --> G["Test thermal protection and PID tune"]
    G --> H["Calibrate probe and bed leveling"]
    H --> I["Calibrate extruder steps / rotation_distance"]
    I --> J["Tune pressure or linear advance"]
    J --> K["Measure resonance and set input shaping"]
    K --> L["Tune flow, temperature, speed"]
    L --> M["Save configuration and back it up"]
```

**Practical checklist**

1. Verify the thermistor reads room temperature before enabling heaters.
2. Test each endstop manually before homing. Home slowly with a hand near the power switch the first time.
3. Confirm motor direction at low speed with the axes clear of end stops.
4. Run PID tuning with the part cooling fan at its typical print speed, since cooling affects the thermal model.
5. Intentionally test thermal protection behavior if you can do so safely (for example, unplugging a heater cartridge on a cold printer to confirm the firmware reports an error).
6. Calibrate extruder `rotation_distance` / E-steps by measuring extruded filament length.
7. Keep configuration files under version control (Klipper and RRF files are plain text, and Marlin configuration headers can be committed alongside the source tree).

### Safety Considerations

- **Thermal runaway protection**: a firmware feature that shuts down heaters if the temperature does not rise as expected or deviates from the target. Marlin enables it through `THERMAL_PROTECTION_*` options, Klipper through `verify_heater` sections and `max_temp`, and RRF through heater fault monitoring (the `M570` family and model checks). Some vendor-modified firmwares disable or weaken these protections, so verify before unattended use.
- **Maximum temperature limits**: set hotend and bed maxima consistent with hardware (PTFE-lined hotends, bed adhesive, wiring).
- **Hardware backstops**: firmware cannot fix a stuck heater MOSFET or loose connector. Use appropriately rated wiring, strain relief, and a fuse or thermal fuse where appropriate.
- **Watchdogs and communication loss**: Klipper's MCU shuts down heaters if the host stops communicating, while Marlin and RRF run planning on the board and rely on a watchdog reset. Behavior on failure varies by version and configuration.
- **Network exposure**: web interfaces (Moonraker/Mainsail, DWC) should be kept off the public internet. Use a trusted LAN, VPN or authenticated reverse proxy, and consider the password options in your firmware.
- **Updating firmware**: back up working configurations first. After updates, home and move slowly, and re-check temperatures and limits before starting a long print.

### Common Failure Modes and Troubleshooting

| Symptom | Likely cause | Where to look |
| --- | --- | --- |
| Heater shutdown with "thermal runaway" or "heater not heating at expected rate" | Loose thermistor or heater wire, wrong sensor type, failing heater, mistuned PID | Wiring; sensor type setting; `verify_heater` (Klipper) / thermal protection options (Marlin) / heater fault settings (RRF) |
| MINTEMP/MAXTEMP error at boot | Thermistor open or shorted, wrong table or pin | Thermistor connector; `TEMP_SENSOR_*` (Marlin), `sensor_type` (Klipper), `M308` (RRF) |
| Lost communication with MCU (Klipper) | USB cable or power noise, host overload, wrong serial path, version mismatch | Cable quality, power supply, host load, rebuild MCU firmware |
| "Timer too close" (Klipper) | Step scheduling too dense for MCU or host stall | Reduce microsteps/speed, check host CPU load, MCU clock settings |
| Axis moves wrong distance | Incorrect steps/mm, rotation distance or microstepping | `M92`/`M350` (Marlin/RRF), `rotation_distance` (Klipper) |
| Axis moves wrong direction | Direction pin polarity | `M569` (RRF), `!` on `dir_pin` (Klipper), `INVERT_*_DIR` (Marlin) |
| Skipped steps or layer shifts | Excessive current/accel, driver overheating, mechanical binding | Motor current, acceleration, belt tension |
| Ringing on prints | Resonance | Input shaping, lower acceleration, mechanical tightening |
| Blobs at corners or gaps at starts | Pressure compensation not tuned | Pressure/linear advance calibration |
| Homing fails | Endstop polarity or sensorless threshold | Endstop wiring and config |
| Wrong speeds after copying settings | Unit mismatch (mm/s vs mm/min) | `M203`/`M566` units |

### Other Firmware Platforms

- **Prusa-Firmware-Buddy**: Marlin-derived firmware for Prusa's newer 32-bit printers, extended with printer-specific features.
- **Smoothieware**: an older 32-bit open-source platform, largely superseded in new designs.
- **Repetier-Firmware**: another historical open-source firmware, with a reduced presence in current machines.
- **grblHAL and FluidNC**: firmware for CNC and laser machines, sometimes used in multi-process builds.
- **Proprietary vendor firmware**: closed-source stacks on commercial printers, which often implement their own planners and may expose limited configuration.
- **Klipper-derived vendor firmware**: several commercial printers ship customized Klipper builds with vendor UIs and restricted access. Feature parity with mainline varies by vendor.

### Selecting a Firmware

| If your priority is... | Consider |
| --- | --- |
| A simple standalone printer on common budget hardware | Marlin |
| High acceleration, resonance tuning and fast iteration on settings | Klipper |
| Tool changers, multi-axis or highly customized machines with runtime configuration | RepRapFirmware on Duet hardware |
| Avoiding a host computer entirely | Marlin or RepRapFirmware |
| Distributed toolhead boards over CAN | Klipper (CAN MCUs) or Duet 3 (CAN-FD) |
| Easy sharing and diffing of configuration | Klipper or RepRapFirmware (plain text config) |
| Minimum cost | Marlin on an inexpensive board |

These are general tendencies, not guarantees. Actual results depend on the mechanical design, controller board, firmware version and tuning effort.

### Best Practices

- Start from the vendor's or community's known-good configuration for your specific machine, then change one parameter group at a time.
- Keep a record of firmware versions, board revisions and configuration backups.
- Test acceleration and speed changes with resonance and print tests rather than trusting the maximum a board can generate. Mechanical rigidity is usually the limiting factor.
- Calibrate extrusion before tuning pressure advance, and tune pressure advance before judging input shaping artifacts on printed corners.
- After any firmware update, re-run basic motion, temperature and probing checks before long prints.
- Keep the printer's web interface off untrusted networks.

**Conclusion**

Marlin, Klipper and RepRapFirmware solve the same problem with different trade-offs. Marlin offers a self-contained, widely supported firmware configured at compile time. Klipper offloads planning to a host computer, gaining speed and tuning flexibility at the cost of a more complex stack. RepRapFirmware provides runtime G-code configuration, an expressive object model and strong tool-changing support, mostly on Duet hardware. Understanding the shared fundamentals (steps/mm, acceleration planning, junction control, pressure compensation, input shaping, thermal control and safety) makes it easier to evaluate any of them and to migrate settings between platforms.

**Related Topics**

- Stepper motor drivers (TMC2209, TMC5160), StealthChop/SpreadCycle and sensorless homing
- Motion kinematics: CoreXY, delta, SCARA and Cartesian
- Bed leveling and probing methods (BLTouch, inductive, strain-gauge nozzle sensors)
- Input shaping theory and accelerometer-based resonance measurement
- Pressure advance / Linear Advance calibration procedures
- PID tuning and model-predictive heater control
- Control board selection, MCU families and bootloaders
- Host software: OctoPrint, Moonraker, Mainsail, Fluidd, Duet Web Control
- CAN bus toolheads and distributed electronics
- G-code dialects and slicer integration
- Multi-material and tool-changer systems
- Firmware safety standards and thermal runaway validation
- Power-loss recovery and print resumption