## Factory Calendars and Shift Patterns

### Overview

The Factory Calendar (also called the Shop Calendar, Production Calendar, or Plant Calendar) is the ERP master data object that defines which days and hours a plant, work center, or resource is actually available for production. It establishes the working-time framework against which every date-driven calculation in MRP and capacity planning is resolved — order due dates, planned order release dates, capacity availability, and scheduling all reference the factory calendar to determine what counts as a valid working period versus non-working time (weekends, holidays, planned shutdowns). Without an accurate factory calendar, date calculations that appear mathematically correct can produce operationally impossible results, such as scheduling a planned order to start on a plant holiday.

### Why Factory Calendars Matter in MRP/ERP

- **Date arithmetic validity**: MRP backward and forward scheduling calculations add or subtract lead time from a given date; without a working-day-aware calendar, the system would treat every calendar day as a working day, systematically understating actual elapsed time whenever weekends or holidays fall within the lead time window.
- **Capacity planning accuracy**: Available capacity (see Work Center and Resource Definition) is fundamentally a function of working days and shift hours; the calendar determines how many working hours exist in a given planning period.
- **Multi-site coordination**: Different plants, regions, or even individual work centers may observe different holiday schedules or shift patterns; the calendar structure must accommodate this variation while maintaining consistent overall planning logic.
- **Exception message accuracy**: MRP exception messages (e.g., "reschedule in," "reschedule out," "order past due") are only meaningful if calculated against a calendar that correctly reflects actual working time.

### Calendar Hierarchy in ERP Systems

```mermaid
flowchart TD
    A[Public/Base Calendar] --> B[Factory Calendar: Plant Level]
    B --> C[Work Center Calendar: Resource-Specific]
    C --> D[Shift Pattern Assignment]
    B --> E[Alternate Plant Calendar - other sites]
```

**Key Points**

- **Public/Base Calendar**: Defines universal non-working days such as national holidays, often maintained as a country- or region-specific reference calendar that multiple factory calendars can inherit from.
- **Factory/Plant Calendar**: Applies the base calendar plus plant-specific working day patterns (which days of the week the plant operates), plant-specific holidays or shutdown periods (e.g., a plant-wide annual maintenance shutdown week), and any plant-specific exceptions.
- **Work Center Calendar**: Some ERP systems allow individual work centers to have their own calendar layered on top of the plant calendar — useful when a specific resource operates on a different schedule than the rest of the plant (e.g., a bottleneck resource running 24/7 while the rest of the plant runs single-shift).
- **Shift Pattern**: Defines the specific hours within a working day that the resource is available, layered on top of the calendar's working/non-working day determination.

### Calendar Data Structure

| Field | Description |
| --- | --- |
| Calendar ID | Unique identifier for this calendar |
| Base/Public Holiday Calendar Reference | Link to the underlying holiday calendar this factory calendar inherits |
| Working Day Pattern | Which days of the week are designated as working days by default (e.g., Mon–Fri) |
| Plant-Specific Holidays | Additional non-working days specific to this plant beyond the public holiday calendar |
| Planned Shutdown Periods | Extended non-working periods (annual maintenance, holiday shutdown week) |
| Factory Calendar Year Range | The calendar must be maintained/extended annually or for a defined multi-year horizon; MRP calculations fail or default incorrectly beyond the maintained range |

### Shift Patterns

**Key Points**

- A shift pattern defines the specific start time, end time, and break periods within a working day, and how many shifts operate on a given day.
- Shift patterns are typically defined at the work center or resource level (see Work Center and Resource Definition) since different resources within the same plant may run different shift counts.

**Common Shift Pattern Types**

| Pattern | Description | Typical Use Case |
| --- | --- | --- |
| Single Shift | One shift per working day (e.g., 8 hours) | Low-volume, standard-hours operations |
| Multiple Shift (2-shift, 3-shift) | Two or three shifts covering an extended or full 24-hour day | Higher-volume or capital-intensive equipment requiring extended utilization |
| Continuous/24-7 Operation | No planned downtime except for maintenance; shifts rotate continuously | Process industries, bottleneck equipment, capital-intensive continuous processes |
| Partial/Split Shift | Non-contiguous working periods within a day | Specific labor availability constraints, demand-driven flexible staffing |
| Weekend/Overtime Shift | Additional shift capacity added selectively on non-standard days | Capacity overflow response, seasonal demand peaks |

**Example — Shift Pattern Definition**

| Shift | Start Time | End Time | Break | Net Hours |
| --- | --- | --- | --- | --- |
| Shift 1 | 06:00 | 14:00 | 30 min | 7.5 hrs |
| Shift 2 | 14:00 | 22:00 | 30 min | 7.5 hrs |
| Shift 3 (if active) | 22:00 | 06:00 | 30 min | 7.5 hrs |

### Calendar Impact on Available Capacity Calculation

**Formula**

$$\text{Available Capacity (hrs/day)} = \text{Working Day Flag} \times \text{Shifts Active} \times \text{Net Hours per Shift} \times \text{Number of Resources} \times \text{Utilization Factor}$$

Where the **Working Day Flag** (1 for a working day, 0 for a non-working day per the calendar) gates the entire calculation — this is the direct mechanism by which the factory calendar determines available capacity for any given date.

**Example**

A work center runs 2 shifts of 7.5 net hours each, with 3 machines, at 85% planned utilization:

$$\text{Available Capacity (working day)} = 1 \times 2 \times 7.5 \times 3 \times 0.85 = 38.25 \text{ hours}$$



$$\text{Available Capacity (non-working day, e.g., holiday)} = 0 \times 2 \times 7.5 \times 3 \times 0.85 = 0 \text{ hours}$$

### Calendar Impact on Date Scheduling

**Key Points**

- MRP's backward and forward scheduling logic (see Manufacturing Lead Time Components) must resolve lead time offsets in **working days**, not calendar days, referencing the factory calendar to skip non-working days during the calculation.
- If an order's calculated release date or due date lands on a non-working day, the system typically applies a configured rule to shift the date forward or backward to the nearest valid working day — the specific direction depends on system configuration and whether the date is a release date (often shifted earlier) or a due date (often shifted to ensure availability by end of the working day).

**Example — Working-Day-Aware Backward Scheduling**

| Parameter | Value |
| --- | --- |
| Required Date | Monday, 2026-11-30 |
| Manufacturing Lead Time | 5 working days |
| Naive Calendar-Day Calculation (incorrect) | 2026-11-25 (simple subtraction, ignoring weekend) |
| Working-Day-Aware Calculation (correct) | 2026-11-23 (skips Sat 11/28 and Sun 11/29) |

This example illustrates why calendar-aware date logic is essential: a naive calendar-day subtraction would understate the actual lead time buffer needed by two full days whenever a weekend falls within the lead time window — a systemic error that compounds across every planned order in the system if the calendar is misconfigured or not properly referenced.

### Multi-Site and Multi-Calendar Considerations

**Key Points**

- Organizations operating multiple plants or facilities across different regions or countries typically require **distinct factory calendars per site**, since national holidays, regional shutdown conventions, and shift practices vary by location.
- In multi-plant MRP environments, a component supplied from one plant to another (intercompany or inter-plant transfer) must have its lead time and scheduling calculated with awareness of **both** the supplying plant's calendar (for production/shipping availability) and the receiving plant's calendar (for receipt and consumption), a complexity that increases the importance of accurate, well-maintained calendar master data at each site.
- Global organizations often maintain a base "company calendar" capturing globally observed closures (e.g., New Year's Day) with each plant-level calendar layering on region- or site-specific holidays (e.g., national holidays specific to that country, or a plant-specific shutdown week for annual maintenance).

### Calendar Maintenance and Extension

**Key Points**

- Factory calendars must be actively maintained and extended into future years on an ongoing basis; a calendar populated only through the current year will cause scheduling errors or system defaults for any calculation reaching beyond the maintained horizon (particularly relevant for cumulative lead time calculations spanning many months, or long-term capacity planning).
- Annual calendar maintenance is typically a scheduled administrative task, often performed by a master data or IT function in coordination with HR/operations for confirmed holiday schedules.
- Mid-year calendar changes (an unplanned plant shutdown, an added overtime shift period) require prompt calendar updates to keep MRP and capacity planning calculations aligned with actual operating conditions.

### Common Pitfalls

- **Calendar not extended far enough into the future**: Cumulative lead time calculations or long-horizon capacity planning reaching beyond the maintained calendar range, causing calculation errors or silent incorrect defaults (commonly defaulting to treating all days as working days beyond the maintained range).
- **Plant-specific holidays or shutdown weeks omitted**: Using only a generic public holiday calendar without capturing plant-specific closures (annual maintenance shutdown, local observance days), causing MRP to plan production during periods when the plant is actually closed.
- **Shift pattern changes not reflected promptly**: A temporary or permanent shift change (adding overtime, reducing to single shift during a slow period) implemented on the floor but not updated in the system calendar/work center capacity data, causing capacity plans to diverge from actual availability.
- **Inconsistent calendar assignment across work centers within the same plant**: Some work centers correctly reflect a special schedule (e.g., a bottleneck resource running 3 shifts while the rest of the plant runs 1) while others incorrectly inherit only the default plant calendar, producing inaccurate capacity data for those exceptions.
- **Multi-plant calendar misalignment not accounted for in intercompany scheduling**: Inter-plant transfer lead times calculated without properly considering that the supplying and receiving plants may observe different holidays, causing shipment or receipt date assumptions to be operationally invalid on one end.
- **Calendar changes made without impact assessment on open orders**: A calendar update (e.g., adding an unplanned shutdown period) applied without recalculating already-open planned or firm orders whose dates now conflict with the new non-working period.

### Related Topics

- Work Center and Resource Definition
- Manufacturing Lead Time Components
- Capacity Requirements Planning (CRP)
- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy
- Multi-Plant/Multi-Site ERP Configuration
- MRP Exception Messages and Reschedule Logic
- Finite vs. Infinite Capacity Scheduling