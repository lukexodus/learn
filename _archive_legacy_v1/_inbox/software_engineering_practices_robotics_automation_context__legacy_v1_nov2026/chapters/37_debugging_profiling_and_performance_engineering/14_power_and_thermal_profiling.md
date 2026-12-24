## Power and Thermal Profiling


### Overview

**Power profiling** measures how much electrical power and energy a robotic system consumes over time. **Thermal profiling** measures how that dissipated power turns into temperature rise, and how heat limits sustained performance. The two are coupled: power becomes heat, heat triggers throttling, and throttling changes both performance and power.

In robotics and automation this matters for four reasons:

- **Mission endurance:** Battery energy sets runtime for mobile robots, drones, and AMRs. A 10% reduction in average power gives roughly 11% more runtime.
- **Sustained performance:** Perception and planning pipelines often run well in a short benchmark and then degrade after minutes of thermal soak, when the SoC throttles. Latency and frame rate become time-dependent.
- **Safety and reliability:** Over-temperature motor drivers, brownouts caused by voltage sag, and unplanned thermal shutdowns are physical failure modes. They can also leave a robot in an unsafe state.
- **Cost and design:** Heatsinks, fans, enclosures, battery size, and power supply sizing are all driven by measured power and thermal behavior.

Software engineers contribute here because software decides duty cycles, rates, power modes, and workload placement. Those choices are often the cheapest way to meet a power or thermal budget.

### Core Terminology

| Term | Definition |
| --- | --- |
| Power ($P$) | Instantaneous rate of energy transfer, in watts (W) |
| Energy ($E$) | Integral of power over time, in joules (J) or watt-hours (Wh) |
| TDP / PL1 / PL2 | Vendor-defined sustained and burst power limits for a processor (names vary by vendor) |
| Junction temperature ($T_j$) | Temperature of the silicon die |
| Thermal resistance ($R_{th}$) | Temperature rise per watt dissipated, in K/W or °C/W |
| Thermal capacitance ($C_{th}$) | Heat stored per degree of temperature rise, in J/K |
| Thermal time constant ($\tau$) | $R_{th} C_{th}$, the time scale of thermal response |
| Thermal throttling | Automatic reduction of frequency, voltage, or power to keep temperature under a limit |
| DVFS | Dynamic Voltage and Frequency Scaling |
| Trip point | A temperature threshold that triggers a thermal action (passive, active, hot, critical) |
| Thermal soak | Running a load until temperature reaches steady state |
| Duty cycle | Fraction of time a component is active |
| Race-to-idle | Finishing work quickly at high power, then entering a low-power state |
| C-rate | Battery discharge current relative to its capacity |

### Physical Foundations

#### Electrical Power and Energy

$$P = V \cdot I$$



$$E = \int_{0}^{T} P(t)\,dt \approx \sum_{k} \frac{P_k + P_{k+1}}{2}\,\Delta t_k$$

Regulators and converters are not lossless. If a rail with efficiency $\eta$ delivers $P_{out}$ to its load, the upstream draw is:

$$P_{in} = \frac{P_{out}}{\eta}$$

Measuring only the battery input captures total system power. Measuring only a downstream rail misses conversion losses.

#### CMOS Processor Power

$$P_{total} = P_{dyn} + P_{static}$$



$$P_{dyn} = \alpha\, C_{eff}\, V^2 f$$

Here $\alpha$ is the switching activity factor, $C_{eff}$ is the effective switched capacitance, $V$ is the supply voltage, and $f$ is the clock frequency. Static (leakage) power grows with temperature, so a hotter chip draws more power for the same work, which makes it hotter still.

For a task of $W$ cycles, execution time is $W/f$. Dynamic energy per task is then:

$$E_{dyn} = P_{dyn}\cdot\frac{W}{f} = \alpha\, C_{eff}\, V^2\, W$$

Dynamic energy per task depends on $V^2$, not directly on $f$. Lowering frequency saves energy mainly when it permits a lower voltage. Static and platform power continue while the task runs longer, so the best operating point must be measured, not assumed.

The race-to-idle energy model over a period $T_{period}$ is:

$$E = P_{active}\,t_{active} + P_{idle}\,(T_{period} - t_{active})$$

#### Thermal Model

A single-pole lumped model treats a component as a heat capacity $C_{th}$ connected to ambient through a thermal resistance $R_{th}$:

$$C_{th}\frac{dT}{dt} = P - \frac{T - T_a}{R_{th}}$$

For constant $P$ and initial temperature $T_0$:

$$T(t) = T_{ss} - (T_{ss} - T_0)\,e^{-t/\tau}, \quad T_{ss} = T_a + P\,R_{th}, \quad \tau = R_{th}\,C_{th}$$

Useful derived quantities:

- Maximum sustainable power for a throttle threshold $T_{thr}$: $P_{max} = \dfrac{T_{thr} - T_a}{R_{th}}$
- Time until throttling begins (valid only if $T_{ss} > T_{thr}$): $t_{thr} = \tau \ln\dfrac{T_{ss} - T_0}{T_{ss} - T_{thr}}$
- Steady-state requires about $3\tau$ for 95% and $5\tau$ for 99.3% of the final rise.
- For a series heat path: $T_j = T_a + P\,(R_{\theta JC} + R_{\theta CS} + R_{\theta SA})$ (junction-to-case, case-to-sink, sink-to-ambient).

Real systems have several coupled time constants (die in milliseconds to seconds, heatsink in minutes, enclosure in tens of minutes), so the single-pole model is an approximation. It fits well over a limited time window.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Thermal RC Equivalent Circuit (svg_diagram)</title>
<rect x="1" y="1" width="638" height="318" fill="#ffffff" stroke="#999999" />
<text x="320" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">Thermal RC Equivalent Circuit (svg_diagram)</text>
<line x1="80" y1="80" x2="520" y2="80" stroke="#333333" stroke-width="2" />
<line x1="80" y1="250" x2="520" y2="250" stroke="#333333" stroke-width="2" />
<line x1="80" y1="80" x2="80" y2="132" stroke="#333333" stroke-width="2" />
<circle cx="80" cy="160" r="28" fill="#ffffff" stroke="#333333" stroke-width="2" />
<line x1="80" y1="174" x2="80" y2="150" stroke="#c0392b" stroke-width="2" />
<polygon points="80,144 74,156 86,156" fill="#c0392b" />
<line x1="80" y1="188" x2="80" y2="250" stroke="#333333" stroke-width="2" />
<text x="118" y="165" font-family="sans-serif" font-size="14" fill="#000000">P(t) heat source</text>
<circle cx="250" cy="80" r="4" fill="#333333" />
<line x1="250" y1="80" x2="250" y2="150" stroke="#333333" stroke-width="2" />
<line x1="230" y1="150" x2="270" y2="150" stroke="#333333" stroke-width="3" />
<line x1="230" y1="164" x2="270" y2="164" stroke="#333333" stroke-width="3" />
<line x1="250" y1="164" x2="250" y2="250" stroke="#333333" stroke-width="2" />
<circle cx="250" cy="250" r="4" fill="#333333" />
<text x="282" y="162" font-family="sans-serif" font-size="14" fill="#000000">C_th</text>
<circle cx="420" cy="80" r="4" fill="#333333" />
<polyline points="420,80 420,110 408,120 432,140 408,160 432,180 408,200 420,210 420,250" fill="none" stroke="#333333" stroke-width="2" />
<text x="445" y="168" font-family="sans-serif" font-size="14" fill="#000000">R_th</text>
<text x="250" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#000000">Node temperature T</text>
<text x="300" y="276" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#000000">Ambient reference T_a</text>
<text x="320" y="304" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#000000">tau = R_th x C_th ; T_ss = T_a + P x R_th</text>
</svg>

#### Actuator Power

Motors dominate the power budget of many robots. Mechanical output power and electrical input power are related by:

$$P_{mech} = \tau\,\omega$$



$$P_{elec} = V I = P_{mech} + I^2 R_{winding} + P_{driver\ loss}$$

With torque constant $K_t$, torque is $\tau = K_t I$, so winding dissipation is:

$$P_{Joule} = \left(\frac{\tau}{K_t}\right)^2 R_{winding}$$

Two robotics-specific consequences follow:

- A joint holding a gravity-loaded pose produces zero mechanical power but still dissipates $I^2R$ heat. Static holding can be a major thermal and energy cost for manipulators and legged robots.
- Copper winding resistance rises with temperature, $R(T) = R_0\,[1 + \alpha (T - T_0)]$ with $\alpha \approx 0.0039\ \text{K}^{-1}$. Hot motors therefore waste more power for the same torque.

For locomotion efficiency, the dimensionless **cost of transport** is:

$$\mathrm{CoT} = \frac{P}{m\,g\,v}$$

#### Battery Runtime and Voltage Sag

$$t_{runtime} \approx \frac{V_{nom}\,Q\,\mathrm{DoD}\,\eta_{sys}}{\bar{P}}$$

$Q$ is the capacity in ampere-hours, DoD is the usable depth of discharge, and $\eta_{sys}$ is the system conversion efficiency. Terminal voltage under load is:

$$V_{term} = V_{oc} - I\,R_{int}$$

High current bursts (motor inrush, GPU bursts) cause voltage dips that can trip brownout detectors and reset compute boards. Cold temperatures raise internal resistance and reduce available capacity. Battery capacity is therefore temperature-dependent, and runtime measurements must record ambient temperature.

### Power Budget of a Robotic System

**Illustrative order-of-magnitude ranges (consult datasheets and measure your own hardware; values vary widely by model and operating mode):**

| Subsystem | Typical Power Range | Profiling Notes |
| --- | --- | --- |
| Embedded compute (SoC with GPU/NPU) | ~5–60 W depending on power mode | Varies strongly with workload and power mode |
| Desktop-class compute (x86 + dGPU) | ~50–400+ W | Dominated by GPU under inference/training |
| 3D LiDAR | ~5–30 W | Mostly constant; may have standby modes |
| Cameras (RGB/depth) | ~1–5 W each | Scales with resolution and frame rate |
| IMU / GNSS | well under 1–2 W | Negligible in most budgets |
| Radios (Wi-Fi, cellular) | ~1–5 W with bursts | Depends on traffic and signal quality |
| Drive motors (mobile base) | tens to hundreds of W | Peaks at acceleration, slopes, and stalls |
| Manipulator joints | wide range | Gravity holding drives continuous heat |
| Fans / heaters | ~1–10 W | Heaters matter in cold environments |

### Profiling Workflow

```mermaid
flowchart TD
    A["Define mission scenarios and power/thermal budget"] --> B["Instrument: external meter, on-board sensors, OS counters"]
    B --> C["Establish idle and cold-start baseline"]
    C --> D["Run scenario under controlled ambient"]
    D --> E["Collect time-synchronized logs"]
    E --> F["Analyze: energy, peaks, steady-state temperature, throttling"]
    F --> G{"Within budget?"}
    G -- "No" --> H["Optimize: software, power modes, mechanical design"]
    H --> D
    G -- "Yes" --> I["Record baseline and add CI regression gate"]
```

#### Recommended Scenarios

| Scenario | Purpose | Minimum Duration | Key Metrics |
| --- | --- | --- | --- |
| Idle / standby | Baseline floor power | 5–10 min | Idle W, idle temperature |
| Cold boot | Startup transient, inrush | Until stable | Peak W, boot energy, voltage dip |
| Nominal mission loop | Typical energy per mission | Full mission | Average W, Wh per mission |
| Peak perception burst | Worst-case compute load | 5–10 min | Peak W, P95 W, frame latency |
| Thermal soak | Steady-state temperature | 3–5 $\tau$ (often 30–60 min) | $T_{ss}$, throttle onset, frequency vs time |
| Worst-case ambient | Validate at hot or cold limit | As above | Margin to throttle and shutdown |
| Charging / dock | Charge-phase heat | Full charge | Battery and charger temperature |

Always record the ambient temperature, enclosure state (lid on or off), fan setting, power mode, and firmware/kernel versions with every run. Without that metadata, results cannot be compared.

### Measurement Layers

Power and thermal data come from several layers with different accuracy and bandwidth. Combine them rather than relying on one.

| Layer | Examples | Typical Sampling | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| External power analyzer | Joulescope, Otii Arc, Monsoon, Nordic PPK2, bench source with logging | Up to hundreds of kS/s or more, device-dependent | Ground truth, captures microsecond transients | Cost, wiring effort, external sync needed |
| Shunt + current-sense IC | INA219 / INA226 / INA3221 | Roughly 1 Hz to a few kHz depending on configuration | Cheap, per-rail visibility | Shunt placement, resolution, averaging window |
| Oscilloscope + current probe | Scope with clamp or shunt | MHz and above | Inrush, switching noise | Short capture windows |
| PMIC / SoC telemetry | Jetson rail monitors, Pi 5 PMIC ADC, battery fuel gauge | ~1–100 Hz | No extra hardware | Coverage and accuracy vary by platform |
| OS counters | RAPL, NVML, hwmon | ms to s polling | Software-accessible, scriptable | Some counters are modeled, not measured |
| Temperature sensors | On-die diodes, thermistors, thermocouples, IR camera | 0.1–10 Hz typical | Directly relates to limits | Placement matters; IR needs emissivity correction |
| Software attribution | Per-process estimators (for example Scaphandre) | Polling | Attribute energy to processes | Model-based estimates, not measurements |

#### Shunt Measurement Basics

$$I = \frac{V_{shunt}}{R_{shunt}}$$

- Use Kelvin (four-wire) sensing to avoid lead-resistance error.
- A larger shunt gives better resolution but adds burden voltage drop; a smaller shunt reduces drop but worsens signal-to-noise.
- Measure at the battery input for total system power and at individual rails for attribution.
- Check ground loops when measuring with both a scope and a data acquisition device.

#### Sampling Rate Guidance

As a rule of thumb, sample at least 5–10 times faster than the fastest dynamics you care about, and never below the Nyquist rate of $2 f_{max}$:

- Thermal dynamics with $\tau$ of tens of seconds to minutes: 1 Hz is typically sufficient.
- DVFS and throttling events: 10 Hz or faster.
- Motor inrush, inference bursts, regulator dips: kHz to hundreds of kHz with an external analyzer.

Averaging windows hide peaks. An INA-style monitor averaging over 100 ms will not reveal a 5 ms current spike that resets a board.

### Linux Interfaces

The following paths and commands exist on most Linux-based robot computers, but availability, naming, and permissions vary by kernel version, board, and driver.

| Interface | Path or Command | Units | Notes |
| --- | --- | --- | --- |
| Thermal zones | `/sys/class/thermal/thermal_zone*/temp` | millidegrees Celsius | `type` file names the sensor |
| Cooling devices | `/sys/class/thermal/cooling_device*/cur_state` | state index | Includes cpufreq cooling and fans |
| CPU frequency | `/sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq` | kHz | `scaling_governor`, `scaling_max_freq`, `cpuinfo_max_freq` also useful |
| RAPL energy | `/sys/class/powercap/intel-rapl:*/energy_uj` | microjoules | Counter wraps at `max_energy_range_uj`; root-only on newer kernels |
| hwmon | `/sys/class/hwmon/hwmon*/` | `temp*_input` m°C, `in*_input` mV, `curr*_input` mA, `power*_input` µW, `energy*_input` µJ | Where present, exposes board sensors |
| devfreq (GPU, memory) | `/sys/class/devfreq/*/cur_freq` | Hz | Common on ARM SoCs |
| Battery | `/sys/class/power_supply/*/` | µV, µA, µW, % | `voltage_now`, `current_now`, `power_now`, `capacity` |

#### Linux Thermal Framework

The kernel thermal framework connects temperature sensors to cooling devices through governors:

- **Trip points:** `passive` (reduce performance), `active` (turn on fans), `hot` (notify), `critical` (orderly shutdown or reboot).
- **Governors:** `step_wise`, `fair_share`, `bang_bang`, `user_space`, and `power_allocator`. Available policies are listed in each zone's `available_policies`.
- **Cooling devices:** CPU frequency limiters, GPU devfreq limiters, and PWM fans.

Inspect trip points with:

```bash
for z in /sys/class/thermal/thermal_zone*; do
  echo "== $z: $(cat $z/type) $(( $(cat $z/temp) / 1000 ))C policy=$(cat $z/policy 2>/dev/null)"
  for t in $z/trip_point_*_temp; do
    [ -e "$t" ] || continue
    base=${t%_temp}
    echo "   $(basename $base): $(( $(cat $t) / 1000 ))C type=$(cat ${base}_type)"
  done
done
```

### Platform-Specific Tooling

#### x86 Linux Computers

```bash
# Temperatures and fan speeds (lm-sensors)
sensors

# CPU package power, frequency, temperature
sudo turbostat --quiet --interval 1 --show Core,CPU,Avg_MHz,Busy%,Bzy_MHz,PkgTmp,PkgWatt

# Package energy over a command using perf and RAPL
sudo perf stat -a -e power/energy-pkg/ -- ./run_benchmark.sh

# Idle wakeups and power tuning suggestions
sudo powertop

# Reproducible CPU load
stress-ng --cpu 0 --cpu-method matrixprod --timeout 600s --metrics-brief
```

RAPL counters were restricted to root in newer Linux kernels as a side-channel mitigation. RAPL reports package, core, DRAM, and sometimes platform-domain energy, depending on the CPU. It does not measure whole-board or peripheral power, so it cannot replace a wall or battery-side measurement.

#### Raspberry Pi

```bash
vcgencmd measure_temp
vcgencmd measure_clock arm
vcgencmd get_throttled
```

`get_throttled` returns a bitmask. Decode it with:

```bash
raw=$(vcgencmd get_throttled | cut -d= -f2)
val=$((raw))
declare -A F=(
  [0]="Under-voltage detected"
  [1]="Arm frequency capped"
  [2]="Currently throttled"
  [3]="Soft temperature limit active"
  [16]="Under-voltage has occurred"
  [17]="Arm frequency capping has occurred"
  [18]="Throttling has occurred"
  [19]="Soft temperature limit has occurred"
)
for b in 0 1 2 3 16 17 18 19; do
  (( (val >> b) & 1 )) && echo "bit $b: ${F[$b]}"
done
```

Under-voltage bits indicate an inadequate power supply or cable, a frequent cause of random robot behavior on single-board computers. Newer Pi models expose PMIC readings via `vcgencmd pmic_read_adc`; availability depends on model and firmware.

#### NVIDIA Jetson

```bash
# Live utilization, frequencies, temperatures, rail power
tegrastats --interval 500 --logfile tegrastats.log

# Query and set the power mode (mode IDs differ per module)
sudo nvpmodel -q
sudo nvpmodel -m 0

# Lock clocks to maximum (removes DVFS variability for benchmarking)
sudo jetson_clocks
sudo jetson_clocks --show

# Community monitoring tool
sudo pip3 install jetson-stats
jtop
```

**Output** (illustrative; the exact field set and format vary by JetPack version and module):

```text
11-24-2026 10:15:02 RAM 3120/7620MB CPU [45%@1510,38%@1510,12%@1510,9%@1510] GR3D_FREQ 62% cpu@58.2C gpu@56.8C tj@59.1C VDD_IN 9120mW/8870mW
```

Power modes (`nvpmodel`) cap core counts, CPU/GPU clocks, and power budget. Profiling must state the active mode, and benchmark comparisons should fix both the mode and the clock-lock state.

#### NVIDIA Discrete GPUs

```bash
nvidia-smi --query-gpu=timestamp,power.draw,temperature.gpu,clocks.sm,clocks_throttle_reasons.active \
           --format=csv -l 1
```

Field names (such as throttle-reason fields) can change between driver versions. List the valid ones with `nvidia-smi --help-query-gpu`. Programmatic access uses NVML:

```python
import pynvml

pynvml.nvmlInit()
h = pynvml.nvmlDeviceGetHandleByIndex(0)
power_w = pynvml.nvmlDeviceGetPowerUsage(h) / 1000.0            # reported in mW
temp_c = pynvml.nvmlDeviceGetTemperature(h, pynvml.NVML_TEMPERATURE_GPU)
energy_j = pynvml.nvmlDeviceGetTotalEnergyConsumption(h) / 1000.0  # reported in mJ (supported GPUs)
print(power_w, temp_c, energy_j)
pynvml.nvmlShutdown()
```

NVML support on integrated Jetson GPUs may be limited, so use `tegrastats` there.

#### Microcontrollers

- Use a dedicated current profiler (Otii Arc, Nordic PPK2, vendor power shields) between the supply and the board. Multimeters are too slow for sleep/wake cycles.
- Profile power states separately: active, idle, light sleep, deep sleep, and radio TX/RX.
- Check wake-up sources. A floating pin or misconfigured peripheral can keep a "sleeping" MCU at milliamps.
- Read the on-die temperature through the ADC where supported. Calibrate against an external sensor.
- Zephyr and FreeRTOS-based systems expose power-management hooks (idle hooks, tickless idle). Verify with measurement that the intended low-power state is actually reached.

### Building a Sampler

**Example:** a low-overhead Python sampler that logs thermal zones, CPU frequency, and RAPL power (with counter wrap-around handling) to CSV.

```python
#!/usr/bin/env python3
"""Low-overhead power/thermal sampler for Linux-based robot computers.

Logs thermal zones, CPU frequency, and (if readable) RAPL energy counters
to CSV at a fixed period. Run as root if RAPL counters are required.
"""
import argparse
import csv
import glob
import os
import time
from pathlib import Path


def read_text(path):
    try:
        return Path(path).read_text().strip()
    except OSError:
        return None


def read_int(path):
    txt = read_text(path)
    try:
        return int(txt) if txt is not None else None
    except ValueError:
        return None


def discover_thermal():
    sources = {}
    for zone in sorted(glob.glob("/sys/class/thermal/thermal_zone*")):
        ztype = read_text(os.path.join(zone, "type")) or "unknown"
        key = f"temp_c.{os.path.basename(zone)}.{ztype}"
        sources[key] = os.path.join(zone, "temp")
    return sources


def discover_rapl():
    domains = {}
    for d in sorted(glob.glob("/sys/class/powercap/intel-rapl:*")):
        name = read_text(os.path.join(d, "name"))
        max_range = read_int(os.path.join(d, "max_energy_range_uj"))
        energy_path = os.path.join(d, "energy_uj")
        if name and max_range and read_int(energy_path) is not None:
            domains[f"power_w.{os.path.basename(d)}.{name}"] = (energy_path, max_range)
    return domains


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--period", type=float, default=1.0, help="sample period in seconds")
    ap.add_argument("--duration", type=float, default=0.0, help="seconds; 0 = until Ctrl-C")
    ap.add_argument("--out", default="power_thermal.csv")
    args = ap.parse_args()

    thermal = discover_thermal()
    rapl = discover_rapl()
    freq_paths = sorted(glob.glob("/sys/devices/system/cpu/cpu[0-9]*/cpufreq/scaling_cur_freq"))

    header = ["t_wall", "t_mono"] + list(thermal) + list(rapl) + [
        "cpu_freq_mhz_mean", "cpu_freq_mhz_max"]
    t_start = time.monotonic()
    prev = {k: (read_int(p), t_start) for k, (p, _) in rapl.items()}

    with open(args.out, "w", newline="") as fh:
        writer = csv.writer(fh)
        writer.writerow(header)
        next_tick = t_start + args.period
        try:
            while True:
                time.sleep(max(0.0, next_tick - time.monotonic()))
                now = time.monotonic()
                row = [f"{time.time():.3f}", f"{now:.3f}"]

                for path in thermal.values():
                    raw = read_int(path)
                    row.append("" if raw is None else f"{raw / 1000.0:.1f}")

                for key, (path, max_range) in rapl.items():
                    cur = read_int(path)
                    last, t_last = prev[key]
                    if cur is None or last is None:
                        row.append("")
                    else:
                        delta = cur - last if cur >= last else cur + max_range - last
                        row.append(f"{delta / 1e6 / (now - t_last):.3f}")
                    prev[key] = (cur, now)

                freqs = [f for f in (read_int(p) for p in freq_paths) if f is not None]
                if freqs:
                    row += [f"{sum(freqs) / len(freqs) / 1000:.0f}", f"{max(freqs) / 1000:.0f}"]
                else:
                    row += ["", ""]

                writer.writerow(row)
                fh.flush()
                next_tick += args.period
                if args.duration and now - t_start >= args.duration:
                    break
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
```

Run it with low priority and pinned to one core so the sampler does not distort the measurement:

```bash
sudo nice -n 10 taskset -c 0 python3 sampler.py --period 1.0 --out run_nav_01.csv
```

**Output** (illustrative):

```text
t_wall,t_mono,temp_c.thermal_zone0.x86_pkg_temp,power_w.intel-rapl:0.package-0,cpu_freq_mhz_mean,cpu_freq_mhz_max
1790244902.113,10234.512,48.0,6.412,1180,1400
1790244903.114,10235.513,49.0,18.947,2910,3400
```

Measure the sampler's own overhead by running it alone on an idle system and comparing against a run without it.

### Integrating with ROS 2

Publishing thermal and power data as ROS 2 topics lets them be recorded in rosbags next to application data, so you can correlate a temperature rise with a specific behavior or node.

**Example:** a thermal monitor node publishing `sensor_msgs/Temperature` and `diagnostic_msgs/DiagnosticArray`.

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Temperature
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue
from pathlib import Path


class ThermalMonitor(Node):
    def __init__(self):
        super().__init__("thermal_monitor")
        self.declare_parameter("zone_path", "/sys/class/thermal/thermal_zone0/temp")
        self.declare_parameter("warn_c", 75.0)
        self.declare_parameter("error_c", 85.0)
        self.declare_parameter("period_s", 1.0)

        self.zone_path = Path(self.get_parameter("zone_path").value)
        self.warn_c = float(self.get_parameter("warn_c").value)
        self.error_c = float(self.get_parameter("error_c").value)

        self.temp_pub = self.create_publisher(Temperature, "soc/temperature", 10)
        self.diag_pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self.create_timer(float(self.get_parameter("period_s").value), self.tick)

    def tick(self):
        try:
            temp_c = int(self.zone_path.read_text().strip()) / 1000.0
        except (OSError, ValueError) as exc:
            self.get_logger().warn(f"Cannot read {self.zone_path}: {exc}")
            return

        stamp = self.get_clock().now().to_msg()

        msg = Temperature()
        msg.header.stamp = stamp
        msg.header.frame_id = "soc"
        msg.temperature = temp_c
        msg.variance = 0.0  # 0.0 means variance unknown
        self.temp_pub.publish(msg)

        status = DiagnosticStatus()
        status.name = "compute/soc_temperature"
        status.hardware_id = "main_computer"
        if temp_c >= self.error_c:
            status.level, status.message = DiagnosticStatus.ERROR, "Over temperature"
        elif temp_c >= self.warn_c:
            status.level, status.message = DiagnosticStatus.WARN, "High temperature"
        else:
            status.level, status.message = DiagnosticStatus.OK, "Nominal"
        status.values = [KeyValue(key="temperature_c", value=f"{temp_c:.1f}")]

        arr = DiagnosticArray()
        arr.header.stamp = stamp
        arr.status = [status]
        self.diag_pub.publish(arr)


def main():
    rclpy.init()
    node = ThermalMonitor()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

`sensor_msgs/BatteryState` provides standard fields (`voltage`, `current`, `charge`, `capacity`, `percentage`, `temperature`) for battery telemetry. Record all of these in a rosbag, for example:

```bash
ros2 bag record /soc/temperature /diagnostics /battery_state /cmd_vel /odom
```

#### Time Synchronization

Correlating an external power analyzer with software events requires a shared time reference:

- Within one computer, use a monotonic clock for durations and the wall clock only for labeling.
- Across devices, synchronize with chrony/NTP or PTP.
- For high-precision alignment, toggle a GPIO pin at scenario start and end and capture it on the analyzer's digital input, while logging the same event in the rosbag.
- `ros2_tracing` (LTTng-based) can be used to timestamp callback executions and correlate them with power traces.

### Analyzing the Data

**Example:** compute energy, power statistics, a thermal time-constant fit, a predicted time-to-throttle, and a throttling fraction from a sampler CSV.

```python
import json
import numpy as np
import pandas as pd
from scipy.optimize import curve_fit


def integrate_energy_j(t, p):
    t = np.asarray(t, dtype=float)
    p = np.asarray(p, dtype=float)
    return float(np.sum(0.5 * (p[1:] + p[:-1]) * np.diff(t)))


def first_order_rise(t, t_ss, t0, tau):
    return t_ss - (t_ss - t0) * np.exp(-t / tau)


def summarize(csv_path, temp_col, power_col, freq_col, trip_c):
    df = pd.read_csv(csv_path).dropna(subset=[temp_col, power_col, freq_col])
    t = (df["t_mono"] - df["t_mono"].iloc[0]).to_numpy()
    temp = df[temp_col].to_numpy()
    p = df[power_col].to_numpy()

    energy_j = integrate_energy_j(t, p)
    summary = {
        "duration_s": float(t[-1]),
        "avg_power_w": float(energy_j / t[-1]),
        "peak_power_w": float(p.max()),
        "p95_power_w": float(np.percentile(p, 95)),
        "energy_j": energy_j,
        "energy_wh": energy_j / 3600.0,
        "max_temp_c": float(temp.max()),
    }

    # Single-pole thermal fit (valid while power is roughly constant)
    try:
        (t_ss, t0, tau), _ = curve_fit(
            first_order_rise, t, temp,
            p0=[temp.max() + 5.0, temp[0], 120.0], maxfev=10000)
        summary.update({"fit_t_ss_c": float(t_ss), "fit_tau_s": float(tau)})
        if t_ss > trip_c > t0:
            summary["predicted_time_to_trip_s"] = float(
                tau * np.log((t_ss - t0) / (t_ss - trip_c)))
    except (RuntimeError, ValueError):
        summary["fit_error"] = "curve_fit failed to converge"

    # Throttling heuristic: frequency well below its typical maximum near the trip point
    f_ref = df[freq_col].quantile(0.95)
    throttled = (df[freq_col] < 0.9 * f_ref) & (df[temp_col] >= trip_c - 3.0)
    summary["throttled_fraction"] = float(throttled.mean())
    return summary


if __name__ == "__main__":
    s = summarize("run_nav_01.csv",
                  temp_col="temp_c.thermal_zone0.x86_pkg_temp",
                  power_col="power_w.intel-rapl:0.package-0",
                  freq_col="cpu_freq_mhz_mean",
                  trip_c=85.0)
    print(json.dumps(s, indent=2))
```

#### Derived Efficiency Metrics

| Metric | Formula | Use |
| --- | --- | --- |
| Energy per mission | $E = \int P\,dt$ | Battery sizing, mission planning |
| Energy per inference | $E_{inf} = \bar{P} / \text{throughput}$ | Comparing models, precision, hardware |
| Performance per watt | $\text{throughput} / \bar{P}$ | Platform selection |
| Energy per meter | $E / d$ | Navigation efficiency |
| Cost of transport | $P/(m g v)$ | Locomotion efficiency |
| Throttle-free runtime | Time until frequency first drops | Sustained-performance claims |

Report distributions, not just means: average, P95, peak, and standard deviation. A hot, throttled, steady-state run must be reported separately from a cold-start run.

### Diagnosing Thermal Throttling

```mermaid
flowchart LR
    W["Workload"] --> P["Power dissipation"]
    P --> T["Temperature rise"]
    T --> S["Thermal sensor"]
    S --> G["Thermal governor"]
    G -->|"Above trip point"| C["Cap frequency or increase fan speed"]
    C --> P
    G -->|"Below trip point minus hysteresis"| R["Release cap"]
    R --> P
```

**Symptoms of throttling:**

- Frame rate, inference latency, or control-loop jitter worsen after several minutes, with no code change.
- CPU/GPU frequency drops while utilization stays high.
- Temperature plateaus near a trip point while frequency oscillates.
- Benchmarks are fast on a cold start and slow on repeated runs.

**Diagnostic steps:**

1. Log temperature, frequency, utilization, and power on the same time base.
2. Confirm that frequency drops correlate with temperature approaching a trip point rather than with load changes.
3. Check platform throttle flags: `get_throttled` on Raspberry Pi, throttle-reason fields in `nvidia-smi`, and cooling-device `cur_state` on Linux.
4. Check for power-based throttling (a power limit or under-voltage) as well as temperature-based throttling. They look alike on a frequency plot.
5. Repeat with the enclosure open or the fan forced to maximum. If the throttling disappears, the root cause is thermal design rather than software.

### Thermal-Aware Control

Robots can adapt to thermal conditions rather than simply being throttled by the OS. A staged policy with **hysteresis** prevents oscillation near a threshold.

```python
class HysteresisGovernor:
    """Multi-stage thermal policy.

    stages: ascending list of (enter_c, exit_c) with exit_c < enter_c.
    Level 0 is normal; level k means stage k-1 is active.
    """

    def __init__(self, stages):
        self.stages = stages
        self.level = 0

    def update(self, temp_c):
        while self.level < len(self.stages) and temp_c >= self.stages[self.level][0]:
            self.level += 1
        while self.level > 0 and temp_c <= self.stages[self.level - 1][1]:
            self.level -= 1
        return self.level


# Example mapping of levels to behavior
ACTIONS = {
    0: "full performance",
    1: "reduce perception rate and disable optional nodes",
    2: "limit velocity and offload heavy work",
    3: "safe stop and request cooldown",
}

gov = HysteresisGovernor([(70.0, 65.0), (80.0, 75.0), (88.0, 83.0)])
for temp in [60, 72, 79, 82, 90, 84, 74, 64]:
    level = gov.update(temp)
    print(temp, level, ACTIONS[level])
```

Design guidance:

- Use hysteresis (a gap between enter and exit temperatures) to avoid rapid toggling.
- Degrade gracefully by reducing non-critical workloads first, such as visualization, logging, and optional perception, and keeping safety-critical functions alive.
- Treat the critical stage as a safety function with its own test coverage. A thermal safe-stop must be exercised in hardware-in-the-loop testing, not just in simulation.
- In ROS 2, lifecycle nodes allow a supervisor to deactivate subsystems cleanly as thermal stages escalate.

### Optimization Strategies

#### Software and Algorithms

- **Reduce rates to match need.** Run perception at the frame rate the controller actually uses. A 30 Hz camera pipeline feeding a 10 Hz planner wastes power.
- **Event-driven over polling.** Replace busy-wait loops with timers, condition variables, or blocking I/O. A spin loop with no sleep can pin a core at full power.
- **Lower precision and optimized runtimes.** FP16 or INT8 inference through optimized engines (for example TensorRT on NVIDIA platforms) typically lowers energy per inference, with accuracy validated per model. Results vary by hardware and model.
- **Use dedicated accelerators** (GPU, DLA, NPU, VPU) where they do the work at lower energy than the CPU.
- **Avoid unnecessary copies and serialization.** In ROS 2, composable nodes with intra-process communication reduce CPU cost for large messages such as images and point clouds.
- **Batch and schedule work** to allow deep idle states rather than continuous low-level activity.
- **Lifecycle management.** Deactivate sensors and pipelines not needed for the current mission phase.

#### System and Power Modes

- Select a platform power mode (for example `nvpmodel` on Jetson) that fits the mission rather than defaulting to maximum.
- Evaluate race-to-idle against lower-frequency operation by measuring energy per task. The winner depends on static and platform power.
- Set CPU governors deliberately: `performance` for latency-critical benchmarking, `schedutil` or `ondemand` for efficiency.
- Pin latency-critical real-time threads to dedicated cores and keep background work off them. This also avoids heating cores unevenly.

#### Actuation

- Smooth trajectories to reduce acceleration peaks, since motor current scales with torque.
- Use regenerative braking where hardware supports it.
- Reduce holding torque via mechanical counterbalance, brakes, or gear ratios that lower holding current.
- Monitor winding temperature or estimate it from $I^2R$ with a thermal model, and derate torque before limits are reached.

#### Mechanical and Environmental

- Improve the heat path: heatsink contact, thermal interface material, airflow, and conduction to the chassis.
- Account for dust, sealed enclosures, and direct sunlight, which change $R_{th}$ and $T_a$ in the field.
- Place heat-sensitive components (IMU, camera sensors) away from hot compute modules. Temperature drift can degrade IMU and camera calibration.

### Regression Testing and CI

Power and thermal behavior regresses silently as software changes. A hardware-in-the-loop (HIL) rig can run a fixed scenario on a real robot or compute module after each significant change, collect a summary, and gate on thresholds.

```python
import json
import pathlib
import pytest

BASELINE = json.loads(pathlib.Path("baselines/nav_steady.json").read_text())
CURRENT = json.loads(pathlib.Path("artifacts/nav_steady_summary.json").read_text())

REL_TOL = {"avg_power_w": 0.10, "energy_wh": 0.10, "p95_power_w": 0.15}
MAX_TEMP_C = 80.0
MAX_THROTTLED_FRACTION = 0.02


@pytest.mark.hil
@pytest.mark.parametrize("key,tol", REL_TOL.items())
def test_power_regression(key, tol):
    assert CURRENT[key] <= BASELINE[key] * (1 + tol), (
        f"{key} regressed: {CURRENT[key]:.2f} vs baseline {BASELINE[key]:.2f}")


@pytest.mark.hil
def test_thermal_budget():
    assert CURRENT["max_temp_c"] <= MAX_TEMP_C


@pytest.mark.hil
def test_no_sustained_throttling():
    assert CURRENT["throttled_fraction"] <= MAX_THROTTLED_FRACTION
```

Practices for reliable gating:

- Control ambient temperature, or record it and normalize. Otherwise thresholds will flap with room temperature.
- Start each run from a defined thermal state (cooldown to a target temperature before starting).
- Run multiple repetitions and compare medians. Thresholds around 10% are a common starting point for power regression gates [Inference]; tune them using the measured run-to-run variance of your rig.
- Archive raw CSVs, rosbags, kernel/firmware versions, and the power mode alongside each summary.
- Version baselines with the hardware revision, since a new board or heatsink changes results.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Measuring only a short burst | Misses thermal soak and throttling | Run for at least $3\tau$ to $5\tau$ |
| Ignoring ambient temperature | Non-comparable results | Log ambient and control the environment |
| Trusting RAPL as whole-system power | Underestimates total draw | Use battery-side or wall measurement for system totals |
| Not handling counter wrap-around | Negative or huge power spikes | Use `max_energy_range_uj` to correct deltas |
| Averaging windows hide spikes | Brownouts unexplained | Capture with a high-bandwidth analyzer |
| Sampler perturbs the system | Biased results | Pin to one core, lower priority, measure its overhead |
| Unsynchronized clocks | Cannot correlate events with power | Sync clocks and use GPIO markers |
| Comparing different power modes or clock locks | Invalid comparisons | Record mode, governor, and clock-lock state with every run |
| Confusing power and thermal throttling | Wrong root cause | Check platform throttle flags and under-voltage indicators |
| Poor temperature sensor placement | Misleading data | Validate with thermocouples or an IR camera |
| Testing only with a fan on a bench | Fails in the sealed enclosure | Test in the final enclosure and worst-case ambient |
| Single-pole fit applied to varying load | Bad $\tau$ estimate | Fit only constant-load windows; consider multi-pole models |

### Practical Checklist

1. Define the power and thermal budget (battery runtime target, temperature limits, throttle margin).
2. Select instrumentation at two or more layers (external meter plus on-board telemetry).
3. Record metadata: ambient, enclosure, firmware, kernel, power mode, fan state.
4. Capture idle, cold-boot, nominal mission, peak burst, and thermal-soak scenarios.
5. Synchronize clocks and mark scenario boundaries.
6. Compute energy, P95/peak power, steady-state temperature, time-to-throttle, and throttled fraction.
7. Optimize starting with the largest consumers, then re-measure.
8. Add adaptive thermal behavior with hysteresis and safe-stop levels.
9. Gate regressions in CI on real hardware, with variance-aware thresholds.
10. Revalidate whenever hardware, enclosure, or power mode changes.

**Key Points**

- Power becomes heat, and heat limits sustained performance, so profile both together and over long enough durations to reach thermal steady state.
- Energy is the integral of power over time. Use it for mission-level decisions, and use average, P95, and peak power for sizing and thermal analysis.
- Dynamic CPU energy per task scales with $V^2$, and leakage rises with temperature, so the best operating point must be measured rather than assumed.
- A first-order thermal model ($\tau = R_{th}C_{th}$, $T_{ss} = T_a + P R_{th}$) gives useful estimates of steady-state temperature and time to throttle, with the caveat that real systems have multiple time constants.
- Combine external measurement (ground truth, high bandwidth) with on-board telemetry (convenient, correlatable with software) and understand what each does and does not cover.
- Motors often dominate robot power, and gravity-holding poses create heat with no mechanical output.
- Thermal and power throttling look alike on frequency plots. Check platform flags to distinguish them.
- Interface paths, tool output formats, and counter availability vary by kernel version, board, and driver, so verify on your target hardware.
- Add hysteresis and staged degradation to thermal-aware behavior, and treat the final safe-stop stage as a tested safety function.
- Put power and thermal regression checks into hardware-in-the-loop CI with controlled ambient and versioned baselines.

**Conclusion**

Power and thermal profiling turns energy and heat from late-stage surprises into engineering quantities that are measured, budgeted, and regression-tested. The core loop is to define a budget, instrument at multiple layers, run representative and worst-case scenarios long enough to reach thermal steady state, analyze energy, peaks, temperatures, and throttling, then optimize in software, power modes, actuation, and mechanical design. Embedding adaptive thermal behavior and CI-based regression gates keeps robots running within their limits across the product lifecycle.

**Related Topics**

- Battery management systems and state-of-charge estimation
- Dynamic voltage and frequency scaling and CPU governor tuning
- Real-time scheduling, latency, and jitter analysis on embedded Linux
- ROS 2 tracing and performance analysis with LTTng
- Hardware-in-the-loop testing and automated benchmarking rigs
- GPU and accelerator profiling for inference workloads (TensorRT, DLA, NPU)
- Multi-pole thermal modeling and computational fluid dynamics for enclosure design
- Motor thermal modeling and torque derating
- Energy-aware motion planning and mission scheduling
- Functional safety: thermal limits, watchdogs, and safe-state design
- Power integrity: voltage sag, brownout detection, and rail sequencing
- Fleet-wide power and thermal telemetry and anomaly detection