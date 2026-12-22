## HART Point-to-Point and Multidrop Modes

### Overview

HART (Highway Addressable Remote Transducer) is a hybrid analog/digital protocol. It superimposes a Bell 202 FSK signal (1200 Hz Mark, 2200 Hz Space, 1200 bps) on a 4–20 mA current loop. A HART network can be wired and configured in two fundamentally different ways:

- **Point-to-point mode:** one field device per loop. The 4–20 mA analog signal carries the primary process variable (PV) while HART digital communication runs concurrently on the same wires.
- **Multidrop mode:** up to 15 devices (HART 5 and earlier, polling addresses 0–15) or up to 63 devices (HART 6 and later, polling addresses 0–63) share a single twisted pair. The analog current is held at a fixed minimum value and **all process data is carried digitally**.

The choice between the modes is made through the **polling address** (short-frame address) of each device, together with the loop-current mode setting.

**Key Points**

- Point-to-point: polling address 0, loop current follows the PV (4–20 mA), digital overlaid.
- Multidrop: polling address nonzero, loop current fixed (typically 4 mA per device, "loop current mode disabled"), digital only.
- Multidrop trades update rate and analog speed for wiring economy.
- A multidrop network has a single analog current that no longer represents any one process variable.
- Maximum device counts and cable lengths depend on the HART revision, power supply, cabling and device current draw, and behavior varies by vendor.

### Network Topologies

#### Point-to-Point

```mermaid
flowchart LR
    PS[24 V DC Supply] --> RL[250 ohm Loop Resistor]
    RL --> TX[HART Field Device, polling address 0]
    TX --> PS
    RL -.->|analog 4-20 mA read| AI[DCS or PLC Analog Input]
    RL -.->|HART FSK| HM[HART Master or Handheld]
```

In point-to-point mode, the analog input card of a DCS or PLC reads the 4–20 mA value as it always has. A HART master (a handheld communicator, a HART-enabled I/O card or a multiplexer) connects across the loop resistor (or across the device terminals) and exchanges digital messages without disturbing the analog value.

#### Multidrop

```mermaid
flowchart LR
    PS[Power Supply] --> RL[Loop Resistor]
    RL --> D1[Device, address 1]
    RL --> D2[Device, address 2]
    RL --> D3[Device, address 3]
    RL --> DN[Device, address N]
    D1 --> PS
    D2 --> PS
    D3 --> PS
    DN --> PS
    HM[HART Master] -.->|digital polling only| RL
```

In multidrop mode, all devices are connected in **parallel** across the same two wires. Each device draws a fixed quiescent current (commonly 4 mA), so the total loop current is the sum of all devices. The analog current carries no process information. The master polls each device by address and reads the PV, status and diagnostics digitally.

### Side-by-Side Comparison

| Attribute | Point-to-Point | Multidrop |
| --- | --- | --- |
| Devices per loop | 1 | Up to 15 (HART 5) or 63 (HART 6+) |
| Polling address | 0 | 1 to 15, or 1 to 63 |
| Analog signal | 4–20 mA, proportional to PV | Fixed (about 4 mA per device) |
| Process data path | Analog + digital | Digital only |
| Update rate | Analog continuous; digital about 2–3 transactions/s | Shared across all devices; per-device rate drops as N grows |
| Analog alarms (NAMUR NE43 levels) | Usable (3.6–3.8 mA or 20.5–21 mA) | Not meaningful |
| Typical use | Control loops, most plant instrumentation | Monitoring, tank farms, pipelines, remote sites |
| Wiring cost | One pair per device | One pair for many devices |
| Control suitability | Good (analog speed) | Poor for fast control (slow digital updates) |

### Addressing

HART defines two address formats at the data-link layer:

- **Short frame address:** a 4-bit polling address (HART 5 and earlier) or 6-bit polling address (HART 6 and later) carried in a single address byte. A 1-byte address is used in the short frame together with the master address bit.
- **Long frame address:** a 38-bit unique address built from the manufacturer ID, device type and device ID, carried in a 5-byte address field. It uniquely identifies a device regardless of its polling address.

The master address bit is 1 for the primary master and 0 for the secondary master.

**Address assignment**

- Polling address **0** conventionally puts the device in point-to-point mode with loop current mode enabled (the analog output tracks the PV).
- A **nonzero polling address** puts the device in multidrop mode. The device typically fixes its loop current at 4 mA (loop current mode disabled).
- HART 7 devices (and HART 6) support addresses 0–63. Older HART 5 devices support only 0–15.

**Important:** in HART 5 and earlier, loop current mode is tied to the polling address (0 = enabled, nonzero = disabled). In later revisions the two are separate parameters, and a device could in principle be configured to keep an analog output with a nonzero address [Inference: verify per device manual, as this varies by manufacturer and revision].

### Setting Multidrop with Commands

The relevant universal commands are:

| Command | Function |
| --- | --- |
| Command 0 | Read Unique Identifier (works with short-frame address; returns long address components) |
| Command 6 | Write Polling Address (and in HART 6+, loop current mode) |
| Command 7 | Read Loop Configuration (address and loop current mode) |
| Command 11 | Read Unique Identifier Associated with Tag |
| Command 12/13 | Read/Write Message and Tag/Descriptor/Date |

**Example**

Setting a transmitter to multidrop address 5 using Command 6 (payload shown conceptually):

```plaintext
Request payload (Command 6):
  Byte 0: polling address = 0x05
  Byte 1: loop current mode = 0x00 (disabled) [HART 6+ only]
Response: echoes accepted values plus response code and device status
```

After the write, the device holds its loop current at the fixed value (about 4 mA) and responds to short-frame requests addressed to polling address 5.

### Polling in Multidrop Mode

A multidrop master has no analog value to monitor, so it **polls** each device. There are two common strategies:

1. **Short-frame polling:** the master sends Command 0 using a short frame (one address byte) to each address 0–63 and records which devices respond. This discovers the devices on the network.
2. **Long-frame polling:** after discovery, the master uses each device's 5-byte unique address for subsequent commands, which is robust against address changes.

```mermaid
flowchart TD
    A[Start: set N = 0] --> B[Send Command 0 short frame to address N]
    B --> C{Response received?}
    C -- Yes --> D[Record device, store long address]
    C -- No --> E[Mark address as empty]
    D --> F{N = max address?}
    E --> F
    F -- No --> G[N = N + 1]
    G --> B
    F -- Yes --> H[Begin cyclic read of PV via Command 1 or 3 to each device]
    H --> H
```

**Timing example**

A typical HART transaction (request plus response) takes roughly 400–500 ms in practice, though it depends on frame size, preamble length and device turnaround [Unverified exact figures; confirm against specific device data].

For a single-master network, the time to refresh all $N$ devices once is approximately

$$T_{\text{cycle}} \approx N \times T_{\text{transaction}}$$

With $N = 15$ and $T_{\text{transaction}} \approx 0.5\ \text{s}$:

$$T_{\text{cycle}} \approx 15 \times 0.5 = 7.5\ \text{s}$$

With $N = 63$ devices, the same arithmetic gives about 31.5 s per full poll. This shows why multidrop is rarely suitable for control loops that need updates faster than several seconds.

### Burst Mode in Multidrop

**Burst mode** lets a device transmit a response message (for example Command 1, 2 or 3) repeatedly without being polled, which can raise the update rate to roughly 3–4 updates per second for a single device on point-to-point wiring.

On a multidrop network, burst mode is generally **limited or not recommended**. Multiple devices bursting on the same pair would collide, and masters would find it hard to insert their own requests. Some HART 7 devices support configurable multiple burst messages and report-by-exception behaviors, but the practical benefit on a shared multidrop pair depends heavily on implementation. Treat burst mode as a point-to-point feature unless the device documentation says otherwise.

### Electrical Design for Multidrop

#### Loop Current Budget

Each device in multidrop mode draws a fixed current $I_{\text{dev}}$ (typically 4 mA, but some devices need more, up to a few mA above that for communication and electronics). The total loop current is

$$I_{\text{total}} = N \times I_{\text{dev}}$$

**Example**

For $N = 15$ devices at 4 mA:

$$I_{\text{total}} = 15 \times 4\ \text{mA} = 60\ \text{mA}$$

For $N = 63$ devices at 4 mA:

$$I_{\text{total}} = 63 \times 4 = 252\ \text{mA}$$

Such currents are significant, and the supply, barriers (in hazardous areas) and cable resistance must be sized for them.

#### Voltage Budget

The supply must satisfy

$$V_{\text{supply}} \geq V_{\text{dev,min}} + I_{\text{total}} \cdot R_{\text{loop}} + I_{\text{total}} \cdot R_{\text{cable}}$$

where $V_{\text{dev,min}}$ is the lowest terminal voltage at which the farthest device still operates (commonly around 10–12 V for a typical transmitter, although it varies), $R_{\text{loop}}$ is the communication resistor, and $R_{\text{cable}}$ is the round-trip cable resistance to the farthest device.

**Example**

Take $N = 10$ devices at 4 mA, so $I_{\text{total}} = 40$ mA. Use a 250 Ω communication resistor, 50 Ω of cable resistance and $V_{\text{dev,min}} = 12$ V:

$$V_{\text{supply}} \geq 12 + 0.040 \times 250 + 0.040 \times 50 = 12 + 10 + 2 = 24\ \text{V}$$

This is just at the edge of a standard 24 V supply, so the designer would lower $R_{\text{loop}}$ (although HART needs at least about 230 Ω in total loop impedance for a strong signal), raise the supply voltage or reduce the device count. In real installations the cable resistance is not lumped, and each device sees a slightly different voltage.

Note that the voltage drop across the cable is not the same for all devices, because current in each segment depends on how many devices lie downstream.

#### Signal Integrity and Capacitance

Every device and every meter of cable adds capacitance. Combined with the loop resistance, this forms a low-pass filter that attenuates the 2200 Hz Space tone:

$$f_c = \frac{1}{2\pi R C_{\text{total}}}$$



$$C_{\text{total}} = C_{\text{cable}} + N \times C_{\text{device}}$$

**Example**

With 1000 m of cable at 100 pF/m (100 nF), 15 devices at 5 nF each (75 nF) and R = 250 Ω:

$$C_{\text{total}} = 100 + 75 = 175\ \text{nF}$$



$$f_c = \frac{1}{2\pi \cdot 250 \cdot 175 \times 10^{-9}} \approx 3.64\ \text{kHz}$$

The 2200 Hz tone is attenuated to $\approx 1/\sqrt{1 + (2200/3640)^2} \approx 0.86$ of its original amplitude. Since a multidrop pair carries up to 63 devices, capacitance is the main limiter of both device count and cable length. Per-device capacitance values are device-specific [Unverified: check each datasheet].

**Cable length guidance** (illustrative; always check HCF and vendor guidance, since actual limits vary with cable type, device count and capacitance):

| Configuration | Typical Maximum Length (shielded twisted pair) |
| --- | --- |
| Point-to-point | About 3000 m (10,000 ft) for common cable |
| Multidrop | Shorter, often limited to roughly 1500 m or less, decreasing with device count [Unverified] |

### Multiple Masters

A HART network permits up to two masters:

- **Primary master:** usually the DCS, PLC or asset management host.
- **Secondary master:** usually a handheld communicator or a maintenance tool.

Because the physical layer is half-duplex, the master/slave protocol uses timing rules to avoid collisions. After a response, a master waits a defined period before transmitting, and the master that did not make the last request yields the bus. In multidrop mode, the two masters and up to 63 slaves compete for the same pair, so the data-link timers (retry delay, slave timeout, response timing) matter more than in point-to-point.

### Hazardous Areas and Multidrop

In intrinsically safe (IS) installations, the barrier or isolator limits the available voltage and current (entity parameters). Multidrop adds two constraints:

- The **sum of device currents** must stay within what the barrier can pass.
- The **sum of device capacitances and inductances** plus cable parameters must stay within the entity limits (Co, Lo) of the barrier.

For these reasons, multidrop in a hazardous area normally has a small practical device count, and the barrier must be HART transparent. Never assume a standard analog barrier passes HART. Verify entity parameters in the system certificate.

### Practical Example: Tank Farm Monitoring

Suppose six level transmitters on a remote tank farm must report to a control room 1 km away. The goal is to minimize cabling.

1. Assign polling addresses 1 through 6 using Command 6. Each transmitter now holds a fixed 4 mA loop current.
2. Wire all six transmitters in parallel on a single shielded twisted pair.
3. Total loop current $I_{\text{total}} = 6 \times 4 = 24$ mA. With a 24 V supply, 250 Ω resistor and short cable resistance, the voltage budget is



   $$V_{\text{avail at device}} = 24 - 0.024 \times 250 - 0.024 \times 20 \approx 24 - 6.0 - 0.5 = 17.5\ \text{V}$$

   which exceeds a typical 12 V minimum terminal voltage.
4. Configure a HART multiplexer or HART-capable I/O gateway as the primary master. It polls each address in turn using Command 1 or Command 3 to obtain the level PV.
5. A refresh cycle of roughly $6 \times 0.5 = 3$ s is acceptable for slow tank levels.

If instead each tank level needed a fast control loop, point-to-point wiring would be the appropriate choice.

### Changing Between Modes

To convert a device from multidrop back to point-to-point:

1. Communicate with the device using its current polling address (or long address).
2. Use Command 6 to write polling address 0 and enable loop current mode.
3. Verify with Command 7 that the loop configuration is updated, and confirm that the analog output now follows the PV.
4. Perform a loop check or analog output trim, since the analog output may not have been exercised while in fixed-current mode.

A **common field error** is a device left at a nonzero polling address after replacement or bench testing, so it appears to output a constant 4 mA and ignores the process. Checking the loop configuration is a standard troubleshooting step.

A related frequent problem is two devices with the same polling address on a multidrop pair. They respond simultaneously and corrupt each other's FSK, so the master sees framing or checksum errors. Using long-frame addressing and scanning one device at a time during commissioning avoids this.

### Advantages and Limitations

**Key Points**

Advantages of multidrop:

- Substantial reduction in cable, conduit and I/O channel count
- A single analog input (or HART gateway) serves many devices
- Well suited to slow, distributed monitoring

Limitations of multidrop:

- Slow update rate, which grows with the number of devices
- No usable analog signal (no analog alarm levels, no loop-integrity indication from current alone)
- Burst mode and fast-response features are restricted
- Capacitance and current budgets limit device count
- Difficulty with intrinsically safe approvals
- Not appropriate for safety-critical or fast control functions

Advantages of point-to-point:

- Full-speed analog signal for control
- Digital diagnostics available alongside the PV
- Simple, familiar commissioning and loop checks
- Burst mode available for faster digital updates

Limitations of point-to-point:

- One pair per device, so higher wiring cost
- Digital throughput is limited to about 2–3 transactions per second

### Troubleshooting Checklist

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Device outputs constant 4 mA | Nonzero polling address (multidrop mode) | Read configuration with Command 7; write address 0 |
| No response from any device | Loop resistance too low, supply AC impedance too high, or a non-HART-transparent barrier | Measure resistor value; scope the FSK signal on the loop |
| Intermittent communication errors | Excess cable or device capacitance, or noise | Compute $f_c$; inspect shield grounding |
| Two devices respond to the same address | Duplicate polling addresses | Scan addresses with Command 0 individually; reassign |
| Supply collapses when devices are added | Total current exceeds supply or barrier rating | Recompute $N \times I_{\text{dev}}$ and voltage budget |
| Master sees garbled responses on bursting devices | Multiple devices in burst mode | Disable burst mode on multidrop devices |

### Conclusion

Point-to-point and multidrop are two operating modes of the same HART physical and data-link layers, distinguished by how many devices share the pair and whether the analog current carries the process variable. Point-to-point preserves a traditional 4–20 mA loop and adds digital diagnostics on top. Multidrop sacrifices the analog signal and update speed to share one cable among many devices, which suits slow monitoring applications. A correct design requires attention to polling addresses, loop current and voltage budgets, total capacitance, intrinsic safety limits and master polling timing.

**Related Topics**

- HART data link layer: short and long frames, address field and master bit
- HART universal commands (0, 1, 3, 6, 7, 11) and their payloads
- HART burst mode and report-by-exception in HART 7
- HART physical layer: Bell 202 FSK, signal amplitude and receiver thresholds
- HART-compatible barriers, isolators and intrinsic safety entity parameters
- HART multiplexers and gateways for asset management
- NAMUR NE43 analog failure signaling and its relation to HART status
- WirelessHART as an alternative for distributed monitoring
- Commissioning, loop checks and HART loop-calibration procedures