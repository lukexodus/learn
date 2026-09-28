## Compressor Control Strategies and Sizing


### Overview

Compressor control strategy determines how a compressor's output is matched to varying system demand, directly affecting energy efficiency, equipment wear, and pressure stability. Compressor sizing determines the fundamental capacity, pressure rating, and quantity of compressors needed to reliably meet a facility's demand profile. These two subjects are closely linked: an appropriately sized compressor (or bank of compressors) still performs poorly if paired with an unsuitable control strategy, and even the best control strategy cannot compensate for fundamentally incorrect capacity sizing.

### Compressor Control Strategies

#### Start/Stop Control

The simplest control method: the compressor motor starts when system pressure drops to a set minimum and stops when pressure rises to a set maximum, with the compressor either running at full output or completely off.

```mermaid
flowchart TD
    A[System Pressure Drops to Minimum Setpoint] --> B[Compressor Motor Starts]
    B --> C[Compressor Runs at Full Output]
    C --> D[System Pressure Rises to Maximum Setpoint]
    D --> E[Compressor Motor Stops]
    E --> A
```

**Key Points**

- Start/stop control is suitable only for smaller compressors with infrequent cycling, since frequent motor starting causes excessive electrical inrush current and accelerated motor/mechanical wear.
- Requires adequate receiver volume to limit cycling frequency to within the compressor and motor manufacturer's rated starts-per-hour limit.
- Generally limited to smaller reciprocating compressors; unsuitable for larger industrial units or continuous-duty applications.

#### Load/Unload Control

The compressor motor runs continuously, but the compression element alternates between fully loaded (producing full output) and unloaded (typically via inlet valve closure, with output flow reduced to near zero) states based on system pressure, without stopping the motor itself.

```mermaid
flowchart TD
    A[System Pressure Reaches Maximum Setpoint] --> B[Inlet Valve Closes: Compressor Unloads]
    B --> C[Motor Continues Running, Minimal Output]
    C --> D[System Pressure Drops to Minimum Setpoint]
    D --> E[Inlet Valve Opens: Compressor Loads]
    E --> F[Full Output Resumes]
    F --> A
```

**Key Points**

- Avoids the frequent motor starting concern of start/stop control, making it suitable for larger and more continuously operating compressors.
- Less energy-efficient than modulating or variable-speed alternatives at partial load, since the motor continues drawing meaningful power even while unloaded (though substantially less than full-load power).
- Widely used, particularly on fixed-speed rotary screw compressors, as a straightforward and reliable control method for moderate demand variability.

#### Modulation (Inlet Throttling)

The compressor's inlet valve position is continuously and proportionally adjusted (rather than simply open or closed) to throttle intake airflow, allowing the compressor to operate continuously at a partial output level matched to current demand, rather than cycling fully between loaded and unloaded states.

**Key Points**

- Provides smoother, more continuous partial-load operation than load/unload control, but generally at a lower efficiency than variable speed drive control at reduced output, since the compression element still operates near full rotational speed regardless of throttled intake flow.
- Common on compressors without variable speed drive capability where smoother pressure control (rather than the pressure band cycling of load/unload) is desired.

#### Variable Speed Drive (VSD) Control

An electronically controlled variable frequency drive continuously adjusts motor (and therefore compression element) rotational speed to match output flow directly to current demand, rather than throttling intake or cycling between fixed states.

```mermaid
flowchart TD
    A[Demand Sensor/Pressure Feedback] --> B[VSD Controller Calculates Required Speed]
    B --> C[Motor Speed Continuously Adjusted]
    C --> D[Compression Element Output Matches Demand Proportionally]
    D --> E[Stable System Pressure Maintained Without Cycling]
```

**Key Points**

- Generally offers the best partial-load energy efficiency among common control strategies, since motor power draw scales down more proportionally with reduced speed/output than load/unload or modulation control typically achieve — VSD compressors particularly excel in applications with substantial demand variability.
- Also provides tighter, more stable system pressure control (narrower pressure band) than cycling-based strategies, since output continuously tracks demand rather than oscillating between load states.
- VSD control's efficiency advantage is most pronounced when a facility's demand profile includes substantial periods of partial or variable load; a facility running consistently near full, stable demand realizes less relative benefit from VSD control compared to simpler fixed-speed strategies. [Inference — the specific magnitude of energy savings from VSD control depends heavily on the facility's actual demand profile and should be evaluated through a site-specific energy audit rather than assumed as a universal percentage.]

### Comparative Summary of Control Strategies

| Strategy | Cycling Behavior | Partial-Load Efficiency | Pressure Stability | Typical Application |
| --- | --- | --- | --- | --- |
| Start/Stop | Motor stops/starts | Good (motor fully off) but limited by starts/hour | Wider pressure band | Small compressors, infrequent cycling |
| Load/Unload | Motor runs continuously, element cycles | Moderate | Moderate pressure band | Fixed-speed screw compressors, moderate demand variability |
| Modulation | Continuous, throttled | Moderate to lower at deep partial load | Smoother than load/unload | Compressors without VSD needing smoother control |
| Variable Speed Drive | Continuous, speed-matched | Best, especially at variable/partial load | Tightest pressure band | Facilities with significant demand variability |

### Multi-Compressor System Control (Sequencing)

Facilities with more than one compressor commonly employ a master sequencing controller that coordinates multiple units, bringing additional compressors online as demand rises and taking units offline (or to standby) as demand falls, often designating one unit (frequently a VSD-equipped unit) as a "trim" compressor that continuously follows fine demand fluctuations while base-load units operate at full, stable output.

```mermaid
flowchart TD
    A[Master Sequencing Controller] --> B[Monitors System Pressure/Demand]
    B --> C{Demand Level}
    C -->|Low| D[Trim Compressor Only, Reduced Speed]
    C -->|Moderate| E[Trim Compressor + One Base-Load Unit]
    C -->|High| F[Trim Compressor + Multiple Base-Load Units]
    D --> G[Base-Load Units Sequenced On/Off Based on Demand Thresholds]
    E --> G
    F --> G
```

**Key Points**

- Multi-compressor sequencing allows a facility to combine the efficiency of running base-load units at their most efficient full-load point with the fine demand-following capability of a VSD trim compressor, generally outperforming a single very large compressor attempting to cover the full demand range alone.
- Sequencing control also provides redundancy: if one compressor requires maintenance or fails, remaining units can often continue supplying at least partial system demand, an operational benefit distinct from the efficiency considerations of control strategy alone.

### Compressor Sizing

#### Demand Profile Analysis

Correct sizing begins with characterizing the facility's actual air demand profile — average flow, peak flow, demand variability throughout a production cycle or day, and any seasonal or planned future capacity growth — since sizing based only on a single average or peak figure without understanding the full demand pattern risks either chronic undersizing (unable to meet peak demand) or oversizing (excessive capital cost and poor partial-load efficiency).

#### Sizing for Peak Demand with Adequate Margin

Total installed compressor capacity should meet peak facility demand with an appropriate margin for future growth, redundancy considerations, and to avoid operating consistently at the very edge of maximum capacity (which limits flexibility and can indicate inadequate reserve for unexpected demand spikes or equipment aging effects on delivered capacity).

$$\text{Total Installed Capacity} \geq \text{Peak Demand} \times (1 + \text{Margin Factor})$$

[Inference — the specific margin factor applied is a facility-specific engineering and business decision balancing capital cost against operational flexibility and growth headroom, not a fixed universal percentage.]

#### Redundancy (N+1) Considerations

For facilities where compressed air supply interruption would cause significant production loss, sizing often incorporates redundancy — for example, sizing so that the facility's peak demand can still be met even with the single largest compressor offline for maintenance or failure (commonly referred to as N+1 redundancy) — trading additional capital cost for reduced production interruption risk.

```mermaid
flowchart TD
    A[Determine Peak Facility Demand] --> B[Add Growth/Safety Margin]
    B --> C{Redundancy Required?}
    C -->|Yes, N+1| D[Size Total Fleet So Peak Demand Met With Largest Unit Offline]
    C -->|No| E[Size Total Fleet to Meet Margined Peak Demand Directly]
    D --> F[Select Individual Unit Sizes and Control Strategy]
    E --> F
```

#### Right-Sizing for Efficiency

Beyond meeting peak demand, sizing should also consider efficiency across the facility's actual demand range — a single very large compressor sized purely for peak demand, without adequate turndown capability or a smaller trim unit, often performs poorly at the lower demand levels a facility may experience for the majority of its operating time, reinforcing the value of a multi-compressor system with an appropriately sized VSD trim unit for facilities with substantial demand variability.

**Example**

A facility's demand profile analysis shows average demand of 400 SCFM with occasional peaks to 600 SCFM during specific production events, and demand frequently drops to 150-200 SCFM during off-peak periods. Rather than installing a single 600+ SCFM compressor (which would operate significantly below its efficient output range during the frequent off-peak periods), a more efficient sizing approach might install two base-load fixed-speed compressors sized to cover the 400 SCFM average demand between them, plus a smaller VSD trim compressor sized to follow demand fluctuations up to the 600 SCFM peak and down through the 150-200 SCFM off-peak range — allowing base-load units to run at their efficient full-load point while the trim unit absorbs variability, rather than forcing a single large unit to inefficiently modulate or cycle across the facility's full demand range.

**Key Points**

- Compressor sizing should be based on a genuine demand profile analysis (average, peak, and variability pattern), not a single peak-only or average-only figure.
- Redundancy considerations (N+1 sizing) trade additional capital cost for reduced risk of production-affecting supply interruption, and should be evaluated based on the actual cost of a compressed air supply interruption to the specific facility.
- A multi-compressor system with an appropriately sized VSD trim unit often achieves better overall efficiency across a variable demand profile than a single large compressor sized purely for peak demand, since it allows base-load units to operate near their most efficient full-load point.

### Related Topics

- Positive displacement versus dynamic compressors
- Rotary screw compressors
- Air receivers and distribution piping design
- Multistage compression and intercooling
- Compressed air leak detection and energy auditing
- Reciprocating compressors