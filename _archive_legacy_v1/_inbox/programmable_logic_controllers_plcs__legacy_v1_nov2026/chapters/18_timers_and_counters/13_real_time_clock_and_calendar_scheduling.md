## Real Time Clock and Calendar Scheduling


### Overview

A **Real Time Clock (RTC)** is the PLC's hardware or firmware-backed clock that keeps wall-clock date and time (year, month, day, hour, minute, second, and often weekday) independently of the program scan. **Calendar scheduling** is the control logic that uses this clock to start, stop, or enable functions at absolute times: daily lighting, weekly HVAC occupancy, shift-based production recipes, monthly maintenance reports, holiday overrides, and year-end counter resets.

Timers (such as TON) measure *elapsed* time from an event. The RTC measures *absolute* time, so it survives power cycles and lets the controller answer "what time and day is it?" rather than "how long since X?".

**Key Points**

- The RTC provides absolute time. TON/TOF/TP timers provide relative durations. Most real applications use both.
- Clock quality depends on the crystal accuracy, backup power (battery or supercapacitor), time-source synchronization, and time-zone/DST handling.
- Schedule logic should be **level-based** (state derived from the current time) rather than purely **edge-based** (fire when the time equals X). Level-based logic recovers correctly after power loss, clock jumps, and missed scans.
- Behavior, function names, and data formats vary by vendor, model, and firmware. Always verify against the specific controller's documentation.

---

### RTC Architecture

An RTC typically involves four layers: a time source, the hardware oscillator and backup, the PLC operating-system clock, and the application layer that consumes time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">PLC Time Chain (svg_diagram)</text>
<rect x="20" y="50" width="150" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="95" y="80" text-anchor="middle">Time Source</text>
<text x="95" y="100" text-anchor="middle" font-size="11">NTP / SNTP / PTP / GPS / HMI</text>
<rect x="210" y="50" width="150" height="70" rx="8" fill="#eaf6ea" stroke="#2f7d32" />
<text x="285" y="80" text-anchor="middle">RTC Hardware</text>
<text x="285" y="100" text-anchor="middle" font-size="11">Crystal + Battery/Supercap</text>
<rect x="400" y="50" width="150" height="70" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="475" y="80" text-anchor="middle">PLC OS Clock</text>
<text x="475" y="100" text-anchor="middle" font-size="11">UTC + Time Zone + DST</text>
<rect x="590" y="50" width="150" height="70" rx="8" fill="#f6e8f6" stroke="#8a2f8a" />
<text x="665" y="80" text-anchor="middle">User Program</text>
<text x="665" y="100" text-anchor="middle" font-size="11">Read once per scan</text>
<line x1="170" y1="85" x2="208" y2="85" stroke="#333" stroke-width="2" />
<line x1="360" y1="85" x2="398" y2="85" stroke="#333" stroke-width="2" />
<line x1="550" y1="85" x2="588" y2="85" stroke="#333" stroke-width="2" />
<rect x="400" y="170" width="340" height="130" rx="8" fill="#fafafa" stroke="#666" />
<text x="570" y="195" text-anchor="middle" font-weight="bold">Application Consumers</text>
<text x="420" y="222" font-size="12">• Weekly / daily schedules</text>
<text x="420" y="242" font-size="12">• Holiday and exception tables</text>
<text x="420" y="262" font-size="12">• Event time-stamping and logging</text>
<text x="420" y="282" font-size="12">• Periodic reports, resets, maintenance</text>
<line x1="665" y1="120" x2="665" y2="168" stroke="#333" stroke-width="2" />
<rect x="20" y="170" width="340" height="130" rx="8" fill="#fafafa" stroke="#666" />
<text x="190" y="195" text-anchor="middle" font-weight="bold">Failure Modes</text>
<text x="40" y="222" font-size="12">• Battery depleted → clock reset to default</text>
<text x="40" y="242" font-size="12">• Crystal drift → seconds-per-day error</text>
<text x="40" y="262" font-size="12">• Sync step → time jumps forward/backward</text>
<text x="40" y="282" font-size="12">• DST change → skipped/repeated local hour</text>
<line x1="285" y1="120" x2="285" y2="168" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,4" />
</svg>

#### Oscillator accuracy and drift

An RTC is driven by a crystal, commonly a 32.768 kHz watch crystal. Its error is expressed in parts per million (ppm). The accumulated error is:

$$\Delta t = f_{ppm} \times 10^{-6} \times T$$

where $\Delta t$ is the accumulated error in seconds, $f_{ppm}$ is the oscillator error, and $T$ is the elapsed time in seconds.

**Example**

For $f_{ppm} = 20$ over one day ($T = 86400$ s):

$$\Delta t = 20 \times 10^{-6} \times 86400 = 1.728 \text{ s/day}$$

**Output**

| Oscillator error | Drift per day | Drift per 30 days |
| --- | --- | --- |
| 5 ppm | about 0.43 s | about 13 s |
| 20 ppm | about 1.73 s | about 52 s |
| 50 ppm | about 4.32 s | about 130 s |

Typical RTC accuracy varies with temperature and aging. Specific figures vary by hardware and should be taken from the datasheet. For schedules that must align to the minute (such as lighting), occasional manual correction may be enough. For multi-controller coordination, time synchronization is needed.

#### Backup power

- RTCs usually keep time during power-off using a **lithium battery** or a **supercapacitor**.
- Battery-backed devices typically expose a "battery low" diagnostic. Supercapacitor-backed devices hold time for a limited period (hours to days, depending on the model).
- If backup is exhausted, many controllers reset the clock to a default date (for example, an epoch or manufacturing date). The program must detect this and avoid acting on a bogus time.

---

### Time Representation

#### IEC 61131-3 date and time types

| Type | Meaning | Literal example |
| --- | --- | --- |
| `DATE` | Calendar date | `D#2026-11-06` |
| `TIME_OF_DAY` / `TOD` | Time since midnight | `TOD#14:30:00` |
| `DATE_AND_TIME` / `DT` | Date plus time | `DT#2026-11-06-14:30:00` |
| `TIME` | Duration | `T#5m30s` |

Edition 3 of the standard adds long variants (such as `LDT`, `LTOD`) and standard conversion functions (such as `DT_TO_DATE`, `DT_TO_TOD`, `CONCAT_DATE_TOD`, `DAY_OF_WEEK`). Support for these functions varies by runtime.

#### Common vendor-specific representations

| Platform family | Typical access method | Notes |
| --- | --- | --- |
| Siemens S7-1200/1500 | `RD_SYS_T` (UTC), `RD_LOC_T` (local time), `WR_SYS_T`, data type `DTL` | `DTL` has `YEAR`, `MONTH`, `DAY`, `WEEKDAY`, `HOUR`, `MINUTE`, `SECOND`, `NANOSECOND`. `WEEKDAY` numbering: 1 = Sunday through 7 = Saturday. Time zone and DST are configured in the CPU properties. |
| Rockwell Logix | `GSV`/`SSV` on the `WallClockTime` object | Provides local date/time components and UTC-related values. Attribute names and availability vary by controller family and firmware. |
| CODESYS-based | `RTC` function block (Util library), system time functions | Behavior depends on the runtime and target. |
| Beckhoff TwinCAT | `FB_LocalSystemTime`, `FB_GetLocalSystemTime`, `NT_GetTime` and related functions | Uses a `TIMESTRUCT` or `DT` representation. |
| Mitsubishi MELSEC | Clock special registers and clock read/write instructions | Often BCD or binary words with weekday; layout varies by series. |
| Omron CP/CJ/CS | Auxiliary Area clock words | Often BCD; verify exact word addresses per model. |

#### BCD versus binary

Some PLC families store clock fields in **Binary Coded Decimal (BCD)**, where each decimal digit occupies 4 bits. For example, minute 45 is stored as `16#45` (not `16#2D`). Reading BCD as binary yields wrong values (`16#45` would be read as 69). Always check the documented encoding and convert if needed.



```
(* BCD byte to integer *)
Minute := ((BCD_Byte AND 16#F0) / 16) * 10 + (BCD_Byte AND 16#0F);
```

#### Year handling

- Two-digit years (BCD `00` to `99`) require a pivot assumption (for example, 2000 + yy).
- Some 32-bit epoch counters overflow in January 2038. Prefer 64-bit or structured date types where available.

---

### UTC, Local Time, and Daylight Saving Time

**Key Points**

- **UTC** is continuous and monotonic (aside from leap-second handling). It is the best reference for logging and for coordinating several controllers.
- **Local time** is UTC plus the time-zone offset plus any DST adjustment. Operators think in local time, so schedules are normally defined in local time.
- DST creates two anomalies:
  - **Spring forward**: a local hour does not exist. A schedule entry at 02:30 may never occur on that day.
  - **Fall back**: a local hour occurs twice. An entry at 01:30 can match twice.

**Design guidance**

1. Store timestamps and logs in UTC.
2. Evaluate operator-facing schedules in local time.
3. Make schedule actions **idempotent** and protected by a "last executed" marker (see the one-shot pattern below), so a repeated hour does not fire twice.
4. Use level-based evaluation so a skipped hour does not leave equipment in the wrong state.
5. Measure durations with timers (monotonic), never by subtracting two local wall-clock readings across a DST boundary.

---

### Time Synchronization

| Method | Typical accuracy | Notes |
| --- | --- | --- |
| Manual set from HMI/programming tool | Seconds to minutes | Simple, but drifts and relies on a person. |
| SNTP/NTP client in the PLC | Typically milliseconds to tens of milliseconds | Needs network access to a reliable server. Accuracy depends on network jitter. |
| IEEE 1588 PTP | Sub-microsecond to microseconds on suitable hardware | Needs PTP-capable network infrastructure. Used where precise sequence-of-events data is needed. |
| GPS/GNSS time receiver | Microsecond-class on suitable hardware | Common in substations and distributed systems. |
| Master-PLC distribution | Varies | One controller syncs from a source and distributes to others. |

**Sync behavior to plan for**

- A correction can be applied as a **step** (an instant jump) or a **slew** (a gradual rate adjustment). Behavior varies by device. A step forward can skip a scheduled minute. A step backward can repeat one.
- Restrict who and what can set the clock. Time is a security-relevant parameter: a spoofed time source can shift schedules and corrupt audit logs. Use authenticated or isolated time sources where the platform supports it, and restrict write access to clock-set functions.

---

### Reading the Clock Safely

**Read once per scan.** If a program reads `HOUR` early in the scan and `MINUTE` later, a rollover between the two reads (for example, 13:59 to 14:00) can produce an inconsistent pair such as 13:00 or 14:59. Capture a single snapshot at the start of the scan and use it everywhere.

**Example**

```iecst
TYPE ST_ClockSnapshot :
STRUCT
    Valid       : BOOL;
    Year        : INT;
    Month       : USINT;
    Day         : USINT;
    Hour        : USINT;
    Minute      : USINT;
    Second      : USINT;
    Weekday     : USINT;   // 0 = Sunday ... 6 = Saturday (normalized)
    MinuteOfDay : UINT;    // 0..1439
    DateKey     : DINT;    // YYYYMMDD
END_STRUCT
END_TYPE
```

Normalize vendor-specific weekday numbering into a single internal convention (here 0 = Sunday) in one place so the rest of the program never needs to know the vendor format.

The conversion formulas are:

$$m = 60h + \text{min}$$



$$K = 10000y + 100\,\text{mo} + d$$

where $m$ is the minute of day (0 to 1439), $h$ is the hour, $y$ is the year, $\text{mo}$ is the month, $d$ is the day, and $K$ is a sortable date key.

```iecst
(* Vendor-neutral snapshot builder: raw values come from a platform-specific read *)
FUNCTION_BLOCK FB_ClockSnapshot
VAR_INPUT
    RawValid  : BOOL;
    RawYear   : INT;
    RawMonth  : USINT;
    RawDay    : USINT;
    RawHour   : USINT;
    RawMinute : USINT;
    RawSecond : USINT;
    RawWeekday: USINT;      // already normalized to 0 = Sunday
END_VAR
VAR_OUTPUT
    Snap : ST_ClockSnapshot;
END_VAR

Snap.Valid       := RawValid
                    AND (RawYear >= 2024) AND (RawYear <= 2099)
                    AND (RawMonth >= 1)  AND (RawMonth <= 12)
                    AND (RawDay >= 1)    AND (RawDay <= 31)
                    AND (RawHour <= 23)  AND (RawMinute <= 59) AND (RawSecond <= 59);
Snap.Year        := RawYear;
Snap.Month       := RawMonth;
Snap.Day         := RawDay;
Snap.Hour        := RawHour;
Snap.Minute      := RawMinute;
Snap.Second      := RawSecond;
Snap.Weekday     := RawWeekday;
Snap.MinuteOfDay := USINT_TO_UINT(RawHour) * 60 + USINT_TO_UINT(RawMinute);
Snap.DateKey     := INT_TO_DINT(RawYear) * 10000
                  + USINT_TO_DINT(RawMonth) * 100
                  + USINT_TO_DINT(RawDay);
END_FUNCTION_BLOCK
```

The lower year bound of 2024 is a plausibility check: a clock that fell back to a factory default date (for example, 1970 or 2000) is flagged invalid. Choose the bound to suit the project.

#### Siemens SCL read example

```iecst
// S7-1200/1500 SCL: read local time and normalize weekday
#err := RD_LOC_T(OUT => #dtlLocal);

#raw.Valid   := (#err = 0);
#raw.Year    := UINT_TO_INT(#dtlLocal.YEAR);
#raw.Month   := #dtlLocal.MONTH;
#raw.Day     := #dtlLocal.DAY;
#raw.Hour    := #dtlLocal.HOUR;
#raw.Minute  := #dtlLocal.MINUTE;
#raw.Second  := #dtlLocal.SECOND;
// DTL.WEEKDAY: 1 = Sunday ... 7 = Saturday  ->  0 = Sunday ... 6 = Saturday
#raw.Weekday := #dtlLocal.WEEKDAY - 1;
```

---

### Calendar Scheduling Patterns

#### Pattern 1: Daily on/off window

The active window is defined by an ON minute and an OFF minute. Two cases must be handled:

- **Same-day window** ($m_{on} < m_{off}$): active when $m_{on} \le m < m_{off}$.
- **Overnight window** ($m_{on} > m_{off}$): active when $m \ge m_{on}$ **or** $m < m_{off}$.

If $m_{on} = m_{off}$, define the behavior explicitly (for example, treat as always off, or as a 24-hour window).

```iecst
FUNCTION InWindow : BOOL
VAR_INPUT
    Now    : UINT;   // minute of day
    OnMin  : UINT;
    OffMin : UINT;
END_VAR

IF OnMin = OffMin THEN
    InWindow := FALSE;                         // documented design choice
ELSIF OnMin < OffMin THEN
    InWindow := (Now >= OnMin) AND (Now < OffMin);
ELSE
    InWindow := (Now >= OnMin) OR (Now < OffMin);   // spans midnight
END_IF
END_FUNCTION
```

#### Pattern 2: Weekly schedule with day mask

A **day mask** is one byte where each bit represents a weekday. With bit 0 = Sunday through bit 6 = Saturday:

| Days | Mask (binary) | Mask (hex) |
| --- | --- | --- |
| Monday to Friday | `0011 1110` | `16#3E` |
| Saturday and Sunday | `0100 0001` | `16#41` |
| Every day | `0111 1111` | `16#7F` |
| Sunday only | `0000 0001` | `16#01` |

Overnight entries introduce a subtlety: the part of the window after midnight belongs to the **previous day's** entry. An entry "Friday 22:00 to 06:00" is still active on Saturday at 03:00, so the evaluation must check the day mask for yesterday when evaluating the post-midnight tail.

```iecst
TYPE ST_ScheduleEntry :
STRUCT
    Enabled   : BOOL;
    DayMask   : BYTE;    // bit0 = Sunday ... bit6 = Saturday
    OnMinute  : UINT;    // 0..1439
    OffMinute : UINT;    // 0..1439
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_WeeklySchedule
VAR_INPUT
    ClockValid       : BOOL;
    Weekday          : USINT;   // 0 = Sunday ... 6 = Saturday
    MinuteOfDay      : UINT;
    HolidayToday     : BOOL;
    HolidayYesterday : BOOL;
    FailSafeState    : BOOL;    // output state used when the clock is invalid
END_VAR
VAR_IN_OUT
    Entries : ARRAY[1..8] OF ST_ScheduleEntry;
END_VAR
VAR_OUTPUT
    Active      : BOOL;
    ActiveIndex : USINT;        // first matching entry, 0 = none
END_VAR
VAR
    i         : INT;
    todayDay  : USINT;
    yestDay   : USINT;
    todayHit  : BOOL;
    yestHit   : BOOL;
    hit       : BOOL;
END_VAR

Active      := FALSE;
ActiveIndex := 0;

IF NOT ClockValid THEN
    Active := FailSafeState;
    RETURN;
END_IF

// Effective day profile: holidays use the Sunday profile (bit 0) in this design
IF HolidayToday THEN
    todayDay := 0;
ELSE
    todayDay := Weekday;
END_IF

IF HolidayYesterday THEN
    yestDay := 0;
ELSE
    yestDay := (Weekday + 6) MOD 7;
END_IF

FOR i := 1 TO 8 DO
    IF Entries[i].Enabled THEN
        todayHit := (Entries[i].DayMask AND SHL(BYTE#1, todayDay)) <> 0;
        yestHit  := (Entries[i].DayMask AND SHL(BYTE#1, yestDay))  <> 0;
        hit := FALSE;

        IF Entries[i].OnMinute < Entries[i].OffMinute THEN
            // same-day window
            hit := todayHit
                   AND (MinuteOfDay >= Entries[i].OnMinute)
                   AND (MinuteOfDay <  Entries[i].OffMinute);
        ELSIF Entries[i].OnMinute > Entries[i].OffMinute THEN
            // overnight window: evening part uses today, morning tail uses yesterday
            hit := (todayHit AND (MinuteOfDay >= Entries[i].OnMinute))
                OR (yestHit  AND (MinuteOfDay <  Entries[i].OffMinute));
        END_IF

        IF hit THEN
            Active := TRUE;
            IF ActiveIndex = 0 THEN
                ActiveIndex := INT_TO_USINT(i);
            END_IF;
        END_IF
    END_IF
END_FOR
END_FUNCTION_BLOCK
```

The `<> 0` comparison on a `BYTE` and the `SHL` argument types are accepted by many but not all compilers. Adapt with explicit conversions if your platform requires them.

**Output**

Example configuration: Entry 1 is Monday to Friday, 06:00 to 18:00 (`16#3E`, 360 to 1080). Entry 2 is Friday and Saturday nights, 22:00 to 02:00 (`16#60`, 1320 to 120).

| Day / local time | Weekday | Active | ActiveIndex |
| --- | --- | --- | --- |
| Monday 05:59 | 1 | FALSE | 0 |
| Monday 06:00 | 1 | TRUE | 1 |
| Friday 17:59 | 5 | TRUE | 1 |
| Friday 22:30 | 5 | TRUE | 2 |
| Saturday 01:30 (tail of Friday) | 6 | TRUE | 2 |
| Saturday 02:00 | 6 | FALSE | 0 |
| Sunday 01:30 (tail of Saturday) | 0 | TRUE | 2 |

#### Pattern 3: One-shot daily event with a "last executed" marker

Use this for actions that must happen **once** per day (reset counters, start a report, trigger a backup). Comparing the minute for equality is fragile because a scan can be missed, the clock can jump, or DST can skip the minute. Instead, fire when the time has **reached or passed** the target and the action has not yet run today.

```iecst
FUNCTION_BLOCK FB_DailyOneShot
VAR_INPUT
    ClockValid  : BOOL;
    DateKey     : DINT;    // YYYYMMDD
    MinuteOfDay : UINT;
    TargetMin   : UINT;
    CatchUpMax  : UINT;    // latest minutes after target that still fire (0 = fire only at target)
END_VAR
VAR_OUTPUT
    Fire : BOOL;           // one-scan pulse
END_VAR
VAR RETAIN
    LastDateKey : DINT;
END_VAR

Fire := FALSE;

IF ClockValid
   AND (MinuteOfDay >= TargetMin)
   AND (MinuteOfDay <= TargetMin + CatchUpMax)
   AND (DateKey <> LastDateKey) THEN
    Fire := TRUE;
    LastDateKey := DateKey;
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- `LastDateKey` is declared `RETAIN` so a power cycle shortly after the event does not repeat it. Retention behavior varies by platform.
- `CatchUpMax` allows a late firing after a power outage or a DST skip, but limits it so an action does not fire many hours late. Choose it based on the consequence of firing late.
- A backward clock step does not repeat the action because `DateKey` is unchanged. A forward step past midnight allows the next day's firing, which is the desired behavior.

#### Pattern 4: Monthly and nth-weekday events

Some events depend on the day of the month or an ordinal weekday (for example, "first Monday" or "last Sunday").

**Day of week from a date (Sakamoto's algorithm)**, returning 0 = Sunday:

```iecst
FUNCTION DayOfWeekCalc : USINT
VAR_INPUT
    Y : INT;
    M : USINT;     // 1..12
    D : USINT;     // 1..31
END_VAR
VAR
    t  : ARRAY[1..12] OF INT := [0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4];
    yy : INT;
    r  : INT;
END_VAR

yy := Y;
IF M < 3 THEN
    yy := yy - 1;
END_IF

r := (yy + yy / 4 - yy / 100 + yy / 400 + t[M] + USINT_TO_INT(D)) MOD 7;
DayOfWeekCalc := INT_TO_USINT(r);
END_FUNCTION
```

**Date of the nth occurrence of a weekday in a month.** Let $w$ be the target weekday (0 to 6), $w_1$ the weekday of the first day of the month, and $n$ the ordinal (1 to 4):

$$d = 1 + ((w - w_1 + 7) \bmod 7) + 7(n - 1)$$

For the "last" occurrence, compute the 4th occurrence and add 7 if the result is still within the month length. This pattern is how many DST rules are expressed (for example, "last Sunday of March").

**Month length** must account for leap years: a year is a leap year if it is divisible by 4, except years divisible by 100 that are not divisible by 400.

#### Pattern 5: Holiday and exception table

Fixed-date holidays can be stored as month/day pairs. Movable holidays (those that depend on a weekday rule or on lunar calendars) are best computed with the nth-weekday formula, or loaded as explicit dates by the operator each year.

```iecst
TYPE ST_Holiday :
STRUCT
    Enabled : BOOL;
    Year    : INT;     // 0 = every year (fixed-date), otherwise a specific year
    Month   : USINT;
    Day     : USINT;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION IsHoliday : BOOL
VAR_INPUT
    Year  : INT;
    Month : USINT;
    Day   : USINT;
END_VAR
VAR_IN_OUT
    Table : ARRAY[1..32] OF ST_Holiday;
END_VAR
VAR
    i : INT;
END_VAR

IsHoliday := FALSE;
FOR i := 1 TO 32 DO
    IF Table[i].Enabled
       AND (Table[i].Month = Month)
       AND (Table[i].Day = Day)
       AND ((Table[i].Year = 0) OR (Table[i].Year = Year)) THEN
        IsHoliday := TRUE;
        EXIT;
    END_IF
END_FOR
END_FUNCTION
```

**Design choices**

- A holiday can substitute a different weekday profile (Sunday, in the earlier example) or a dedicated "holiday" profile.
- Evaluate the holiday status for both today and yesterday so overnight tails stay consistent across midnight.
- Provide a **special-event override** (date range plus profile) for plant shutdowns or one-off occupancy.

#### Pattern 6: Interval and periodic scheduling

For "every N minutes" or "every hour on the hour," derive the period index from the clock instead of a free-running timer so the cycle stays aligned after restarts:

$$\text{period index} = \left\lfloor \frac{m}{N} \right\rfloor$$

Trigger when the period index changes relative to a stored value. This keeps, for example, a 15-minute data-logging cycle aligned to :00, :15, :30, and :45 regardless of when the PLC started.

---

### Schedule Evaluation Flow

```mermaid
flowchart TD
    A[Start of scan] --> B[Read clock once into snapshot]
    B --> C{Clock valid?}
    C -- No --> D[Use fail-safe state and raise alarm]
    C -- Yes --> E[Determine weekday and holiday status]
    E --> F[Select effective day profile]
    F --> G[Evaluate window entries incl. overnight tails]
    G --> H{Manual override active?}
    H -- Yes --> I[Use override state]
    H -- No --> J[Use schedule state]
    D --> K[Apply output with interlocks]
    I --> K
    J --> K
    K --> L[Evaluate one-shot events using last-executed markers]
    L --> M[End of scan]
```

---

### Priority and Arbitration

Real systems combine several sources of commands. A common priority order (highest to lowest) is:

1. **Safety and interlocks** (always win; never overridden by a schedule)
2. **Manual / local override** (with an automatic expiry)
3. **Holiday or special-event schedule**
4. **Weekly schedule**
5. **Default state**

**Override expiry.** A manual override that never expires is a common source of equipment running unintentionally for days. Use a TON timer (or an expiry date/time) to return control to the schedule automatically.

---

### Handling Clock Faults and Time Jumps

| Condition | Risk | Mitigation |
| --- | --- | --- |
| Battery/supercap depleted, clock reset to default | Schedules run at wrong times | Plausibility check on the year; set a `ClockValid` flag; use a fail-safe output state; alarm the operator. |
| Forward time step (sync or manual set) | Entries skipped | Level-based evaluation; catch-up window for one-shot events. |
| Backward time step | Entries repeat | `LastDateKey` markers; idempotent actions. |
| DST spring forward | A local hour is missing | Level-based windows; catch-up window. |
| DST fall back | A local hour occurs twice | Last-executed markers; do not use equality triggers. |
| Controller was powered off during a scheduled window | Wrong state at power-up | Compute the state from the current time at startup rather than waiting for an edge. |
| Scan overrun | Minute equality missed | Use ">= target" logic instead of "= target". |

**Detecting a clock jump** (compare successive seconds readings against a monotonic tick):

```iecst
(* ElapsedMs: monotonic time elapsed since previous scan from a platform tick *)
(* ClockDeltaMs: wall-clock difference between current and previous snapshot *)
ClockJump := ABS(ClockDeltaMs - ElapsedMs) > JumpToleranceMs;
```

When `ClockJump` is true, log the event with both the old and new time, and consider holding schedule transitions for one scan so downstream logic can resynchronize.

---

### Setting the Clock

- Allow clock writes only from authorized sources (an engineering station or an authenticated HMI user).
- Validate the values before writing (month 1 to 12, day valid for that month and leap year, hour 0 to 23, and so on).
- Record who changed the time and the old and new values in an event log.
- If the platform distinguishes UTC from local time, write the UTC value and let the time-zone configuration derive local time, to avoid DST ambiguity.

```iecst
FUNCTION ValidateDateTime : BOOL
VAR_INPUT
    Y : INT;  Mo : USINT;  D : USINT;
    H : USINT; Mi : USINT; S : USINT;
END_VAR
VAR
    maxDay  : USINT;
    isLeap  : BOOL;
END_VAR

isLeap := ((Y MOD 4 = 0) AND (Y MOD 100 <> 0)) OR (Y MOD 400 = 0);

CASE Mo OF
    1,3,5,7,8,10,12: maxDay := 31;
    4,6,9,11:        maxDay := 30;
    2:               maxDay := SEL(isLeap, 28, 29);
ELSE
    maxDay := 0;
END_CASE

ValidateDateTime := (Y >= 2024) AND (Y <= 2099)
                    AND (Mo >= 1) AND (Mo <= 12)
                    AND (D >= 1)  AND (D <= maxDay)
                    AND (H <= 23) AND (Mi <= 59) AND (S <= 59);
END_FUNCTION
```

---

### Scheduling for Maintenance and Run-Time Data

The RTC works alongside counters and timers in several common maintenance patterns:

- **Daily production counters:** reset the counter with the one-shot pattern at shift change, and store the previous total in a history register before resetting.
- **Shift detection:** map minute-of-day ranges to shift numbers (for example, 360 to 839 = shift 1).
- **Run-hour accumulation:** use a TON-based (or scan-time-based) accumulator for hours, then use the calendar only to timestamp when thresholds were reached.
- **Periodic reports and backups:** one-shot events with a catch-up window.
- **Time-stamped alarms:** log UTC and local time with each event for later correlation.

**Example: shift number from minute of day**

```iecst
IF (MinuteOfDay >= 360) AND (MinuteOfDay < 840) THEN
    Shift := 1;      // 06:00 - 13:59
ELSIF (MinuteOfDay >= 840) AND (MinuteOfDay < 1320) THEN
    Shift := 2;      // 14:00 - 21:59
ELSE
    Shift := 3;      // 22:00 - 05:59 (spans midnight)
END_IF
```

---

### HMI Schedule Editing

When operators edit schedules from an HMI, consider the following:

- **Validation:** reject out-of-range minutes, empty day masks on enabled entries, or overlapping windows when the design does not allow them.
- **Atomic update:** edit a copy of the schedule and commit the whole structure at once so the PLC never evaluates a half-written entry.
- **Retention:** store schedules in retentive or persistent memory so they survive power loss and program downloads (verify download behavior per platform).
- **Display:** show the PLC's current clock and clock-valid status next to the schedule so users can see when a schedule is based on wrong time.
- **Access control:** require appropriate permissions to change schedules.

---

### Testing and Commissioning

1. **Simulated clock:** make the schedule logic accept an injected `ClockSnapshot` (a test mode input) so you can run test vectors without waiting for real time.
2. **Boundary tests:** 23:59 to 00:00, 00:00 equal to OFF minute, entries with `OnMinute = OffMinute`, Sunday to Monday, month end, leap day (February 29), and year end.
3. **DST tests:** simulate the missing hour and the repeated hour by feeding recorded local-time sequences.
4. **Power-cycle tests:** power off before, during, and after a window and confirm the output state after restart.
5. **Clock-fault tests:** force an invalid clock and confirm the fail-safe state and alarm.
6. **Sync tests:** apply a step change in both directions and confirm there are no duplicate or missing one-shot events.

**Example test vectors**

| Case | Entry | Input (weekday, minute) | Expected |
| --- | --- | --- | --- |
| Same-day start | Mon-Fri 360 to 1080 | (1, 360) | Active |
| Same-day end | Mon-Fri 360 to 1080 | (1, 1080) | Inactive |
| Overnight evening | Fri/Sat 1320 to 120 | (5, 1380) | Active |
| Overnight tail | Fri/Sat 1320 to 120 | (6, 60) | Active |
| Overnight tail, wrong day | Fri/Sat 1320 to 120 | (5, 60) | Inactive (Thursday not enabled) |
| Invalid clock | any | ClockValid = FALSE | FailSafeState |

---

### Common Pitfalls

- Using `=` on a minute value to trigger events instead of `>=` with a last-executed marker.
- Reading clock components at different points in the scan, which produces inconsistent snapshots at rollover.
- Forgetting that overnight windows belong to the previous day's mask.
- Mixing vendor weekday numbering (Sunday = 0, Sunday = 1, or Monday = 1) without a single normalization point.
- Treating BCD clock fields as binary.
- Ignoring the "clock invalid after battery loss" case.
- Computing elapsed time by subtracting local timestamps across a DST change.
- Letting manual overrides persist indefinitely.
- Allowing unrestricted clock writes or unauthenticated time sources.
- Assuming a sync step is always a smooth slew.

---

### Best Practices Checklist

- Read the RTC once per scan and normalize it into a single snapshot structure.
- Validate the clock and expose a `ClockValid` flag and an alarm.
- Run schedules on level-based logic, with last-executed markers for one-shot events.
- Keep logs in UTC and show schedules in local time.
- Define explicit behavior for degenerate cases (equal ON/OFF minutes, empty masks).
- Use fail-safe output states that match the process risk.
- Give every override an expiry.
- Document the weekday convention, holiday policy, and DST behavior in the program header.
- Test with an injected clock before commissioning.
- Verify controller-specific RTC behavior against the manufacturer's documentation, since function names, data formats, DST support, and backup duration vary.

---

**Conclusion**

Real-time clock access and calendar scheduling turn a PLC from a purely event-driven controller into one that can follow the plant's calendar. Reliable results depend on more than comparing the hour to a constant: the clock must be validated and sampled consistently, schedules must be evaluated by level rather than by edge, and overnight windows, holidays, DST changes, and time jumps must each be handled deliberately. Combined with timers and counters for relative durations, these patterns give robust, auditable time-based control.

**Related Topics**

- IEC 61131-3 `DATE`, `TOD`, and `DT` types and conversion functions
- SNTP/NTP client configuration on PLCs and industrial network time architecture
- IEEE 1588 Precision Time Protocol for sequence-of-events recording
- Sequence of Events (SOE) and high-resolution time-stamping
- Retentive memory, battery backup management, and diagnostics
- Shift management, production counters, and OEE time accounting
- HMI schedule editors and alarm/event logging with time-stamps
- Cybersecurity of time sources and clock-set access control
- Building automation scheduling (occupancy, setback, optimal start)
- Run-hour meters and predictive maintenance intervals