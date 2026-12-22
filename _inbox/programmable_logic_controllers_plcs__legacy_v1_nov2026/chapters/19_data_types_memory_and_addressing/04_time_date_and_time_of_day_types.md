## Time, Date, and Time of Day Types


### Overview

IEC 61131-3 defines a family of **time-related data types** for representing durations, calendar dates, clock times, and combined date-and-time stamps. They are used for timer presets, elapsed-time measurements, scheduling, event time-stamping, logging, recipe expiry, maintenance intervals, and communication with HMIs, SCADA, and historians.

The core types are:

- **`TIME`**: a **duration** (a length of time, such as 5 minutes 30 seconds). It is not a point on the calendar.
- **`DATE`**: a **calendar date** (year, month, day) with no time-of-day component.
- **`TIME_OF_DAY`** (abbreviated **`TOD`**): a **clock time** measured from midnight, with no date component.
- **`DATE_AND_TIME`** (abbreviated **`DT`**): a **date plus a time of day**, identifying a specific instant on the calendar.

Edition 3 of the standard adds 64-bit variants with finer resolution: **`LTIME`**, **`LDATE`**, **`LTOD`** (`LTIME_OF_DAY`), and **`LDT`** (`LDATE_AND_TIME`). Support for these varies by platform.

**Key Points**

- A `TIME` is a duration; `DATE`, `TOD`, and `DT` are points on a calendar or clock. Mixing them up is a frequent source of defects.
- The **internal storage format, resolution, range, and epoch are implementation-defined** by IEC 61131-3. They differ among vendors, models, and firmware versions. Always verify against the target platform's documentation.
- Arithmetic between these types is defined by a small set of standard operations (for example, `DT - DT` yields `TIME`).
- Time types describe values. They do not by themselves give you the **current** time. That comes from a real-time clock (RTC) read instruction or system function.
- Time zone and daylight saving time are not part of these types. Treat them as a separate concern.

---

### Type Summary

| Type | Meaning | Literal prefix | Example literal |
| --- | --- | --- | --- |
| `TIME` | Duration | `T#` or `TIME#` | `T#1h30m`, `T#-250ms` |
| `DATE` | Calendar date | `D#` or `DATE#` | `D#2026-11-06` |
| `TIME_OF_DAY` / `TOD` | Time since midnight | `TOD#` or `TIME_OF_DAY#` | `TOD#14:30:15.5` |
| `DATE_AND_TIME` / `DT` | Date plus time | `DT#` or `DATE_AND_TIME#` | `DT#2026-11-06-14:30:15` |
| `LTIME` | 64-bit duration (ns resolution) | `LT#` or `LTIME#` | `LT#1d2h3m4s5ms6us7ns` |
| `LDATE` | 64-bit date | `LDATE#` or `LD#` | `LDATE#2026-11-06` |
| `LTOD` | 64-bit time of day | `LTOD#` | `LTOD#14:30:15.123456789` |
| `LDT` | 64-bit date and time | `LDT#` | `LDT#2026-11-06-14:30:15.123456789` |

---

### The `TIME` Type

#### Literal syntax

A `TIME` literal consists of the prefix `T#` followed by one or more duration components, each a number followed by a unit, written from largest to smallest unit.

| Unit | Symbol |
| --- | --- |
| Days | `d` |
| Hours | `h` |
| Minutes | `m` |
| Seconds | `s` |
| Milliseconds | `ms` |
| Microseconds | `us` |
| Nanoseconds | `ns` |

**Examples**

| Literal | Meaning |
| --- | --- |
| `T#500ms` | 500 milliseconds |
| `T#1m30s` | 90 seconds |
| `T#2h15m` | 2 hours 15 minutes |
| `T#1d12h` | 36 hours |
| `T#-5s` | Negative 5 seconds (a negative duration) |
| `T#1.5s` | 1.5 seconds (fractional value in the smallest-unit-position component, where allowed) |
| `T#1_000ms` | 1000 ms (underscore as digit separator) |

The standard allows the **most significant unit to overflow** its natural range (for example, `T#90m` is valid) but requires lower units to stay in range when several are combined. Strict compilers may reject `T#1h75m`. Check your compiler.

#### Resolution and range

The internal representation varies. Common implementations:

| Platform family | Typical `TIME` storage | Typical resolution | Approximate range |
| --- | --- | --- | --- |
| CODESYS-based, Beckhoff TwinCAT 2 | 32-bit unsigned (`UDINT`) of milliseconds | 1 ms | 0 to about 49.7 days |
| Beckhoff TwinCAT 3 | 32-bit milliseconds for `TIME`, 64-bit nanoseconds for `LTIME` | 1 ms / 1 ns | about 49.7 days / about 292 years |
| Siemens S7-1200/1500 | 32-bit signed (`DINT`) of milliseconds | 1 ms | -24d_20h_31m_23s_648ms to +24d_20h_31m_23s_647ms |
| Siemens S7-300/400 | 32-bit signed of milliseconds | 1 ms | same as above |
| Rockwell Logix | No native IEC `TIME` tag type. Timers use a `TIMER` structure (`PRE`, `ACC` in ms as `DINT`). | 1 ms | about $\pm 24.8$ days in `DINT` ms |
| Omron NJ/NX | 64-bit nanoseconds (`TIME`) | 1 ns | very large range |

[Inference] Values above are typical and can change with firmware. Verify the platform's data type reference.

For a signed 32-bit millisecond representation, the maximum duration is:

$$t_{max} = \frac{2^{31} - 1}{1000 \cdot 86400} \text{ days} \approx 24.855 \text{ days}$$

For an unsigned 32-bit millisecond representation:

$$t_{max} = \frac{2^{32} - 1}{1000 \cdot 86400} \text{ days} \approx 49.710 \text{ days}$$

For a 64-bit signed nanosecond representation:

$$t_{max} = \frac{2^{63} - 1}{10^{9} \cdot 86400 \cdot 365.25} \text{ years} \approx 292.3 \text{ years}$$

**Example: rollover of a free-running millisecond counter**

A free-running 32-bit unsigned millisecond tick wraps after about 49.7 days. A program that compares two absolute tick values with `>` can fail at the wrap. Use unsigned subtraction to compute the elapsed time instead.

```iecst
(* Elapsed time across a possible wrap of a UDINT millisecond tick *)
ElapsedMs := NowMs - StartMs;     (* unsigned arithmetic wraps correctly *)
IF ElapsedMs >= 5000 THEN
    TimeoutReached := TRUE;
END_IF
```

#### Arithmetic with `TIME`

| Operation | Result type | Example |
| --- | --- | --- |
| `TIME + TIME` | `TIME` | `T#1s + T#500ms = T#1s500ms` |
| `TIME - TIME` | `TIME` | `T#1s - T#300ms = T#700ms` |
| `TIME * ANY_NUM` | `TIME` | `T#200ms * 5 = T#1s` |
| `TIME / ANY_NUM` | `TIME` | `T#1s / 4 = T#250ms` |
| Comparison (`=`, `<`, `>`, and so on) | `BOOL` | `T#1s > T#999ms` is TRUE |

IEC 61131-3 defines the multiplication and division functions as `MUL` and `DIV` with `TIME` and a numeric type. Operator forms (`*`, `/`) are accepted by most compilers. Overflow behavior is implementation-defined: it can wrap, saturate, or fault.

**Example**

```iecst
Preset    := T#2s;
Scaled    := Preset * 3;            (* T#6s *)
Half      := Preset / 2;            (* T#1s *)
Remaining := Preset - Elapsed;      (* can be negative if Elapsed > Preset *)
```

#### Conversion between `TIME` and numeric types

| Conversion | Typical result |
| --- | --- |
| `TIME_TO_DINT(T#1s)` | 1000 on platforms with ms resolution (units depend on implementation) |
| `TIME_TO_REAL(T#1s)` | 1000.0 (ms) on ms platforms |
| `DINT_TO_TIME(1500)` | `T#1s500ms` on ms platforms |
| `TIME_TO_STRING(T#1s500ms)` | `'T#1s500ms'` (format is implementation-specific) |

[Inference] Do not assume the numeric unit is always milliseconds. On nanosecond platforms (such as TwinCAT `LTIME` or Omron `TIME`), `TIME_TO_DINT` may return nanoseconds and overflow quickly. Divide by a documented constant, or use vendor conversion functions that state their unit.

**Converting to seconds in `REAL`**

$$t_{s} = \frac{t_{ms}}{1000}$$

```iecst
Seconds := DINT_TO_REAL(TIME_TO_DINT(Elapsed)) / 1000.0;   (* ms platform *)
```

#### Typical uses

- Preset (`PT`) and elapsed (`ET`) values of IEC timer function blocks (`TON`, `TOF`, `TP`).
- Delay and timeout parameters.
- Runtime and cycle-time measurements.
- Time-based ramp rates and interval configuration.

**Example: timer with a `TIME` preset**

```iecst
Delay(IN := StartCmd, PT := T#3s500ms);
Ready := Delay.Q;
Progress := DINT_TO_REAL(TIME_TO_DINT(Delay.ET)) / DINT_TO_REAL(TIME_TO_DINT(Delay.PT));
```

**Output**

| `Delay.ET` | `Delay.PT` | `Progress` |
| --- | --- | --- |
| `T#0ms` | `T#3s500ms` | 0.0 |
| `T#1s750ms` | `T#3s500ms` | 0.5 |
| `T#3s500ms` | `T#3s500ms` | 1.0 |

---

### The `DATE` Type

A `DATE` represents a calendar day (year, month, day). It has no time-of-day component.

#### Literal syntax

`D#YYYY-MM-DD`, for example `D#2026-11-06`.

#### Representation and range

| Platform family | Typical storage | Epoch and range |
| --- | --- | --- |
| CODESYS-based | 32-bit unsigned seconds since 1970-01-01 (stored as a `DWORD`, with time portion zero) | 1970-01-01 to 2106-02-07 |
| Beckhoff TwinCAT | 32-bit seconds since 1970-01-01 (`DATE`), 64-bit nanoseconds (`LDATE`) | 1970-01-01 to 2106-02-07 for 32-bit |
| Siemens S7-1200/1500 | 16-bit unsigned count of days since 1990-01-01 | 1990-01-01 to 2168-12-31 |
| Siemens S7-300/400 | 16-bit count of days since 1990-01-01 | 1990-01-01 to 2168-12-31 |
| Omron NJ/NX | 64-bit nanoseconds since epoch | wide range |

[Inference] The epoch and range differ by platform. Verify before exchanging raw `DATE` values between systems.

For a 16-bit unsigned count of days, the maximum span is:

$$\frac{65535}{365.2425} \approx 179.4 \text{ years}$$

For a 32-bit unsigned count of seconds since the Unix epoch, the end of range is:

$$\frac{2^{32}}{86400 \cdot 365.2425} \approx 136.1 \text{ years after 1970, approximately year 2106}$$

#### Operations on `DATE`

| Operation | Result type | Meaning |
| --- | --- | --- |
| `DATE - DATE` | `TIME` | Duration between two dates |
| `DATE + TIME` | `DATE` | A later date (platform may restrict to whole days) |
| `DATE - TIME` | `DATE` | An earlier date |
| `DATE` comparisons | `BOOL` | Chronological ordering |
| `DATE_TO_STRING` | `STRING` | Text such as `'D#2026-11-06'` |
| `CONCAT_DATE_TOD(DATE, TOD)` | `DT` | Combine into date and time |
| `DT_TO_DATE(DT)` | `DATE` | Extract the date part |
| `DAY_OF_WEEK(DATE)` | `SINT`/`INT` | 0 = Sunday ... 6 = Saturday (IEC 61131-3 Edition 3) |

Support for `DATE + TIME` and `DATE - TIME` varies. When available, `T#1d` (one day) added to a date typically yields the next calendar date.

**Example: days until an expiry date**

```iecst
DaysLeft := TIME_TO_DINT(ExpiryDate - CurrentDate) / 86400000;    (* ms platform *)
```

Here `ExpiryDate - CurrentDate` yields a `TIME`, converted to milliseconds and divided by $86{,}400{,}000$ ms per day.

**Output**

| `CurrentDate` | `ExpiryDate` | `DaysLeft` |
| --- | --- | --- |
| `D#2026-11-06` | `D#2026-11-16` | 10 |
| `D#2026-11-06` | `D#2026-11-06` | 0 |
| `D#2026-11-06` | `D#2026-11-01` | -5 |

[Inference] On platforms where a `DATE - DATE` result is limited to a signed 32-bit millisecond `TIME`, differences above about 24.8 days overflow. For long spans, convert the dates to day counts or Julian-day numbers and subtract as integers (see below).

#### Day-count arithmetic

For reliable long-span arithmetic independent of vendor representations, convert a calendar date to a **day number** and use integer math. A standard formula (valid for the Gregorian calendar) uses a shifted year so March is month 1:

$$a = \left\lfloor \frac{14 - m}{12} \right\rfloor, \quad y' = y + 4800 - a, \quad m' = m + 12a - 3$$



$$JDN = d + \left\lfloor \frac{153\,m' + 2}{5} \right\rfloor + 365\,y' + \left\lfloor \frac{y'}{4} \right\rfloor - \left\lfloor \frac{y'}{100} \right\rfloor + \left\lfloor \frac{y'}{400} \right\rfloor - 32045$$

where $y$, $m$, and $d$ are the year, month, and day, and $JDN$ is the Julian Day Number. The difference of two $JDN$ values is the exact number of days between the dates.

**Example**

For 2026-11-06: $a = \lfloor (14 - 11)/12 \rfloor = 0$, $y' = 6826$, $m' = 8$.

$$JDN = 6 + \left\lfloor \frac{153 \cdot 8 + 2}{5} \right\rfloor + 365 \cdot 6826 + \left\lfloor \frac{6826}{4} \right\rfloor - \left\lfloor \frac{6826}{100} \right\rfloor + \left\lfloor \frac{6826}{400} \right\rfloor - 32045$$



$$JDN = 6 + 245 + 2{,}491{,}490 + 1706 - 68 + 17 - 32045 = 2{,}461{,}351$$

```iecst
FUNCTION DayNumber : DINT
VAR_INPUT
    Y : INT;  M : INT;  D : INT;
END_VAR
VAR
    a, yy, mm : DINT;
END_VAR

a  := (14 - M) / 12;
yy := Y + 4800 - a;
mm := M + 12 * a - 3;
DayNumber := D + (153 * mm + 2) / 5 + 365 * yy + yy / 4 - yy / 100 + yy / 400 - 32045;
END_FUNCTION
```

**Output**

| Date | Day number |
| --- | --- |
| 2026-11-06 | 2,461,351 |
| 2026-11-16 | 2,461,361 |
| 2026-12-31 | 2,461,406 |

The difference between 2026-11-16 and 2026-11-06 is 10 days, as expected.

---

### The `TIME_OF_DAY` (`TOD`) Type

A `TOD` represents a time of day measured from midnight (00:00:00). It has no date component and is therefore cyclic: after 23:59:59.999 it returns to 00:00:00.000.

#### Literal syntax

`TOD#HH:MM:SS` with an optional fractional seconds part, for example `TOD#08:30:00` or `TOD#23:59:59.999`.

#### Representation and range

| Platform family | Typical storage | Resolution | Range |
| --- | --- | --- | --- |
| CODESYS-based, TwinCAT 2 | 32-bit unsigned milliseconds since midnight | 1 ms | 0 to 86,399,999 |
| Siemens S7-1200/1500, S7-300/400 | 32-bit unsigned milliseconds since midnight | 1 ms | `TOD#00:00:00.000` to `TOD#23:59:59.999` |
| TwinCAT 3 `LTOD` | 64-bit nanoseconds | 1 ns | 0 to 86,399,999,999,999 |

The number of milliseconds in a day is:

$$24 \times 60 \times 60 \times 1000 = 86{,}400{,}000$$

so the largest valid `TOD` value in millisecond resolution is $86{,}399{,}999$.

#### Operations on `TOD`

| Operation | Result type | Meaning |
| --- | --- | --- |
| `TOD - TOD` | `TIME` | Duration between two times of day |
| `TOD + TIME` | `TOD` | Later time of day (platform-specific wrap behavior) |
| `TOD - TIME` | `TOD` | Earlier time of day |
| `TOD` comparisons | `BOOL` | Ordering within one day |
| `TOD_TO_STRING` | `STRING` | Text such as `'TOD#14:30:15.500'` |
| `DT_TO_TOD(DT)` | `TOD` | Extract the time portion |
| `TOD_TO_TIME` | `TIME` | Reinterpret as elapsed time since midnight |

**Wraparound hazard.** Adding a `TIME` to a `TOD` can exceed 24 hours. Standard behavior is implementation-defined: some platforms wrap modulo 24 hours, others raise an error or return an invalid value.

$$TOD_{result} = (TOD + \Delta t) \bmod 86{,}400{,}000 \text{ ms (if wrapping)}$$

**Example: scheduled window across midnight**

```iecst
(* TRUE when Now is inside the window [StartT, EndT), including windows that cross midnight *)
IF StartT < EndT THEN
    InWindow := (Now >= StartT) AND (Now < EndT);
ELSE
    InWindow := (Now >= StartT) OR (Now < EndT);
END_IF
```

**Output**

| `StartT` | `EndT` | `Now` | `InWindow` |
| --- | --- | --- | --- |
| `TOD#06:00:00` | `TOD#18:00:00` | `TOD#12:00:00` | TRUE |
| `TOD#06:00:00` | `TOD#18:00:00` | `TOD#20:00:00` | FALSE |
| `TOD#22:00:00` | `TOD#06:00:00` | `TOD#23:30:00` | TRUE |
| `TOD#22:00:00` | `TOD#06:00:00` | `TOD#03:00:00` | TRUE |
| `TOD#22:00:00` | `TOD#06:00:00` | `TOD#12:00:00` | FALSE |

**Example: converting `TOD` to hours, minutes, seconds**

Given $t$ milliseconds since midnight:

$$h = \left\lfloor \frac{t}{3{,}600{,}000} \right\rfloor, \quad m = \left\lfloor \frac{t \bmod 3{,}600{,}000}{60{,}000} \right\rfloor, \quad s = \left\lfloor \frac{t \bmod 60{,}000}{1000} \right\rfloor$$

```iecst
Ms := TIME_TO_DINT(TOD_TO_TIME(Now));       (* ms platform *)
H  := Ms / 3600000;
Mi := (Ms MOD 3600000) / 60000;
S  := (Ms MOD 60000) / 1000;
```

For `TOD#14:30:15` ($t = 52{,}215{,}000$ ms): $h = 14$, $m = 30$, $s = 15$.

---

### The `DATE_AND_TIME` (`DT`) Type

A `DT` combines a date and a time of day to identify a specific instant. It is the usual type for time-stamps, logs, and event records.

#### Literal syntax

`DT#YYYY-MM-DD-HH:MM:SS` with optional fractional seconds, for example `DT#2026-11-06-14:30:15.250`.

#### Representation and range

| Platform family | Typical storage | Resolution | Range |
| --- | --- | --- | --- |
| CODESYS-based, TwinCAT 2/3 `DT` | 32-bit unsigned seconds since 1970-01-01 | 1 s | 1970-01-01-00:00:00 to 2106-02-07-06:28:15 |
| TwinCAT 3 `LDT` | 64-bit nanoseconds since 1970-01-01 | 1 ns | about 1970 to 2262 |
| Siemens S7-300/400 `DATE_AND_TIME` | 8 bytes in BCD (year, month, day, hour, minute, second, ms, weekday) | 1 ms | 1990-01-01 to 2089-12-31 |
| Siemens S7-1200/1500 `DTL` | 12-byte structure (`YEAR` as `UINT`, month, day, weekday, hour, minute, second as `USINT`, `NANOSECOND` as `UDINT`) | 1 ns | 1970-01-01-00:00:00 to 2262-04-11-23:47:16.854775807 |
| Omron NJ/NX `DATE_AND_TIME` | 64-bit nanoseconds since 1970-01-01 | 1 ns | wide |

[Inference] Siemens `DATE_AND_TIME` in BCD means each byte holds two decimal digits, so a minute of 45 is stored as `16#45`, not `16#2D`. Reading it as a plain integer produces wrong values. See the BCD example below.

For a 32-bit unsigned count of seconds since the Unix epoch, the final representable instant is:

$$\text{2106-02-07 06:28:15 UTC}$$

after which the counter wraps. For a signed 32-bit counter of seconds the limit is 2038-01-19 03:14:07 UTC, which is the well-known year-2038 problem.

#### Siemens `DTL` structure

```iecst
// Siemens S7-1200/1500 SCL
VAR
    dtlNow : DTL;
END_VAR

// Fields: YEAR (UInt), MONTH (USInt), DAY (USInt), WEEKDAY (USInt),
//         HOUR (USInt), MINUTE (USInt), SECOND (USInt), NANOSECOND (UDInt)
// WEEKDAY: 1 = Sunday ... 7 = Saturday

#hourNow := dtlNow.HOUR;
#isWeekend := (dtlNow.WEEKDAY = 1) OR (dtlNow.WEEKDAY = 7);
```

#### Siemens BCD `DATE_AND_TIME` byte layout

| Byte | Content | Encoding |
| --- | --- | --- |
| 0 | Year (00 to 99; 90 to 99 means 1990 to 1999, 00 to 89 means 2000 to 2089) | BCD |
| 1 | Month (01 to 12) | BCD |
| 2 | Day (01 to 31) | BCD |
| 3 | Hour (00 to 23) | BCD |
| 4 | Minute (00 to 59) | BCD |
| 5 | Second (00 to 59) | BCD |
| 6 | Millisecond, high two digits | BCD |
| 7 high nibble | Millisecond, lowest digit | BCD |
| 7 low nibble | Weekday (1 = Sunday ... 7 = Saturday) | BCD |

```iecst
(* Convert one BCD byte to a decimal integer *)
FUNCTION BcdByteToInt : INT
VAR_INPUT
    B : BYTE;
END_VAR
BcdByteToInt := BYTE_TO_INT(SHR(B, 4)) * 10 + BYTE_TO_INT(B AND 16#0F);
END_FUNCTION
```

**Example**

Byte `16#45` converts to $4 \times 10 + 5 = 45$.

#### Operations on `DT`

| Operation | Result type | Meaning |
| --- | --- | --- |
| `DT - DT` | `TIME` | Duration between two instants |
| `DT + TIME` | `DT` | Later instant |
| `DT - TIME` | `DT` | Earlier instant |
| `DT` comparisons | `BOOL` | Chronological order |
| `CONCAT_DATE_TOD(D, T)` | `DT` | Build from date and time of day |
| `DT_TO_DATE(DT)` | `DATE` | Extract date |
| `DT_TO_TOD(DT)` | `TOD` | Extract time of day |
| `DT_TO_STRING(DT)` | `STRING` | Text form |

**Example: elapsed time between two time-stamps**

```iecst
Elapsed := EndStamp - StartStamp;                         (* TIME *)
ElapsedMinutes := TIME_TO_DINT(Elapsed) / 60000;          (* ms platform *)
```

**Output**

| `StartStamp` | `EndStamp` | `Elapsed` | `ElapsedMinutes` |
| --- | --- | --- | --- |
| `DT#2026-11-06-08:00:00` | `DT#2026-11-06-08:45:30` | `T#45m30s` | 45 |
| `DT#2026-11-06-23:50:00` | `DT#2026-11-07-00:10:00` | `T#20m` | 20 |

**Example: scheduling a future event**

```iecst
NextService := LastService + T#30d;      (* DT + TIME, if supported and TIME range allows it *)
```

On a platform with signed 32-bit millisecond `TIME`, `T#30d` is $2{,}592{,}000{,}000$ ms, which exceeds the maximum of $2{,}147{,}483{,}647$ ms (about 24.8 days), so that literal fails to compile or overflows. Use a platform with `LTIME` or convert to day counts, or add repeated smaller increments.

---

### Type Relationships and Conversions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Time Type Relationships (svg_diagram)</text>
<rect x="320" y="45" width="160" height="50" rx="8" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="400" y="68" text-anchor="middle" font-weight="bold">DT / DATE_AND_TIME</text>
<text x="400" y="85" text-anchor="middle" font-size="11">instant on the calendar</text>
<rect x="80" y="170" width="160" height="50" rx="8" fill="#eaf6ea" stroke="#2f7d32" />
<text x="160" y="193" text-anchor="middle" font-weight="bold">DATE</text>
<text x="160" y="210" text-anchor="middle" font-size="11">calendar day</text>
<rect x="560" y="170" width="160" height="50" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="640" y="193" text-anchor="middle" font-weight="bold">TOD / TIME_OF_DAY</text>
<text x="640" y="210" text-anchor="middle" font-size="11">time since midnight</text>
<rect x="320" y="260" width="160" height="50" rx="8" fill="#f6e8f6" stroke="#8a2f8a" />
<text x="400" y="283" text-anchor="middle" font-weight="bold">TIME</text>
<text x="400" y="300" text-anchor="middle" font-size="11">duration</text>
<line x1="340" y1="95" x2="190" y2="168" stroke="#333" stroke-width="2" />
<text x="230" y="125" font-size="11">DT_TO_DATE</text>
<line x1="460" y1="95" x2="610" y2="168" stroke="#333" stroke-width="2" />
<text x="540" y="125" font-size="11">DT_TO_TOD</text>
<line x1="160" y1="222" x2="160" y2="240" stroke="#333" stroke-width="2" />
<line x1="160" y1="240" x2="320" y2="280" stroke="#333" stroke-width="2" />
<text x="170" y="256" font-size="11">DATE - DATE</text>
<line x1="640" y1="222" x2="640" y2="240" stroke="#333" stroke-width="2" />
<line x1="640" y1="240" x2="480" y2="280" stroke="#333" stroke-width="2" />
<text x="520" y="256" font-size="11">TOD - TOD</text>
<text x="400" y="145" text-anchor="middle" font-size="11">CONCAT_DATE_TOD(DATE, TOD) builds a DT</text>
</svg>

#### Standard operation matrix

| Left operand | Operator | Right operand | Result |
| --- | --- | --- | --- |
| `TIME` | `+` | `TIME` | `TIME` |
| `TIME` | `-` | `TIME` | `TIME` |
| `TIME` | `*` or `/` | numeric | `TIME` |
| `TOD` | `+` | `TIME` | `TOD` |
| `TOD` | `-` | `TIME` | `TOD` |
| `TOD` | `-` | `TOD` | `TIME` |
| `DT` | `+` | `TIME` | `DT` |
| `DT` | `-` | `TIME` | `DT` |
| `DT` | `-` | `DT` | `TIME` |
| `DATE` | `-` | `DATE` | `TIME` |

Edition 3 of IEC 61131-3 lists `DATE + TIME` and `DATE - TIME` operations in some tables, and compiler support varies.

#### Common conversion functions

| Function | Purpose |
| --- | --- |
| `TIME_TO_*`, `*_TO_TIME` | Convert between `TIME` and numeric types (unit is implementation-defined) |
| `DT_TO_DATE`, `DT_TO_TOD` | Split a `DT` |
| `CONCAT_DATE_TOD` | Combine `DATE` and `TOD` into `DT` |
| `CONCAT_DATE` (Edition 3) | Build a `DATE` from year, month, day integers |
| `SPLIT_DATE`, `SPLIT_TOD`, `SPLIT_DT` (Edition 3) | Decompose into integer components |
| `DAY_OF_WEEK` (Edition 3) | Weekday from a `DATE` |
| `*_TO_STRING`, `STRING_TO_*` | Text conversion |

[Inference] Many older platforms lack the Edition 3 split and concat functions. In that case use vendor functions (such as Siemens `T_COMBINE`, `T_CONV`, `T_ADD`, `T_SUB`, and `T_DIFF`) or implement the conversions with the arithmetic shown above.

---

### Reading the Current Time

Time types hold values. The current wall-clock time comes from the controller's real-time clock via a platform-specific call.

| Platform | Typical read method |
| --- | --- |
| Siemens S7-1200/1500 | `RD_SYS_T` (UTC system time), `RD_LOC_T` (local time) into a `DTL` |
| Siemens S7-300/400 | `RD_SYS_T`, `RD_LOC_T` into `DATE_AND_TIME` (BCD) |
| Rockwell Logix | `GSV` of the `WallClockTime` object |
| CODESYS-based | `RTC` or system time library functions |
| Beckhoff TwinCAT | `FB_LocalSystemTime`, `NT_GetTime`, and related blocks |

**Key Points**

- Read the clock **once per scan** into a snapshot, then use the snapshot everywhere in that scan. This avoids inconsistent values across a minute or second rollover.
- Distinguish **UTC** from **local time**. Store logs and time-stamps in UTC, and show local time to operators.
- The types `DATE`, `TOD`, and `DT` do not carry time-zone or daylight-saving information. Conversion to local time is the program's responsibility.

---

### Time Zones, Daylight Saving, and Leap Seconds

- **Time zone offset:** local time equals UTC plus an offset. The offset is not stored inside a `DT`.
- **Daylight saving time (DST):** a local hour may be skipped (spring forward) or repeated (fall back). A `DT` expressed in local time can therefore be ambiguous or nonexistent during the transition. Avoid computing durations by subtracting local time-stamps across a DST boundary. Use UTC, or a monotonic timer, for duration measurement.
- **Leap seconds:** most PLC clocks do not represent the 61st second of a minute. Time services may step or smear the clock instead. [Inference] Behavior depends on the time source and the controller firmware.

**Example: the DST pitfall**

On the night clocks fall back one hour, a local-time subtraction between `DT#2026-11-01-00:30:00` and `DT#2026-11-01-03:30:00` yields 3 hours, though 4 real hours elapsed (if the zone repeats 01:00 to 02:00). The same subtraction in UTC yields the correct 4 hours. [Inference] Dates and the exact transition rule depend on the region.

---

### Validity Checking and Calendar Rules

Validate externally supplied dates before use (for example, values typed on an HMI or received from a device).

A year is a **leap year** if it is divisible by 4, except years divisible by 100 that are not divisible by 400:

$$\text{leap}(y) = (y \bmod 4 = 0) \land \left( (y \bmod 100 \ne 0) \lor (y \bmod 400 = 0) \right)$$

```iecst
FUNCTION DaysInMonth : INT
VAR_INPUT
    Y : INT;  M : INT;
END_VAR
VAR
    leap : BOOL;
END_VAR

leap := ((Y MOD 4 = 0) AND (Y MOD 100 <> 0)) OR (Y MOD 400 = 0);

CASE M OF
    1,3,5,7,8,10,12: DaysInMonth := 31;
    4,6,9,11:        DaysInMonth := 30;
    2:               DaysInMonth := SEL(leap, 28, 29);
ELSE
    DaysInMonth := 0;      (* invalid month *)
END_CASE
END_FUNCTION
```

**Output**

| Year | Month | `DaysInMonth` |
| --- | --- | --- |
| 2026 | 2 | 28 |
| 2028 | 2 | 29 |
| 2100 | 2 | 28 |
| 2000 | 2 | 29 |
| 2026 | 11 | 30 |

**Day of week (Sakamoto's algorithm), returning 0 = Sunday:**

```iecst
FUNCTION DayOfWeekCalc : INT
VAR_INPUT
    Y : INT;  M : INT;  D : INT;
END_VAR
VAR
    t  : ARRAY[1..12] OF INT := [0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4];
    yy : INT;
END_VAR

yy := Y;
IF M < 3 THEN yy := yy - 1; END_IF
DayOfWeekCalc := (yy + yy / 4 - yy / 100 + yy / 400 + t[M] + D) MOD 7;
END_FUNCTION
```

For 2026-11-06 the result is 5 (Friday).

---

### Worked Example: Elapsed Run Time and Age Check

**Problem.** A machine records the start instant of a batch as a `DT` in UTC. Compute the elapsed duration as a `REAL` number of hours, and raise a warning when the batch age exceeds 8 hours. The platform has 32-bit millisecond `TIME`.

```iecst
FUNCTION_BLOCK FB_BatchAge
VAR_INPUT
    StartUtc : DT;
    NowUtc   : DT;
    LimitH   : REAL := 8.0;
END_VAR
VAR_OUTPUT
    AgeHours : REAL;
    TooOld   : BOOL;
    Valid    : BOOL;
END_VAR
VAR
    Age : TIME;
END_VAR

IF NowUtc < StartUtc THEN
    Valid    := FALSE;      (* clock stepped backwards or bad input *)
    AgeHours := 0.0;
    TooOld   := FALSE;
    RETURN;
END_IF

Age      := NowUtc - StartUtc;
AgeHours := DINT_TO_REAL(TIME_TO_DINT(Age)) / 3600000.0;
TooOld   := AgeHours > LimitH;
Valid    := TRUE;
END_FUNCTION_BLOCK
```

**Output**

| `StartUtc` | `NowUtc` | `AgeHours` | `TooOld` | `Valid` |
| --- | --- | --- | --- | --- |
| `DT#2026-11-06-00:00:00` | `DT#2026-11-06-04:30:00` | 4.5 | FALSE | TRUE |
| `DT#2026-11-06-00:00:00` | `DT#2026-11-06-09:15:00` | 9.25 | TRUE | TRUE |
| `DT#2026-11-06-10:00:00` | `DT#2026-11-06-09:00:00` | 0.0 | FALSE | FALSE |

The 32-bit millisecond `TIME` limits this approach to spans under about 24.8 days (signed). For longer intervals, use `LTIME`/`LDT` where available, or compute with day numbers.

---

### Data Exchange Considerations

When time values cross a boundary (PLC to HMI, historian, OPC UA, MQTT, Modbus, or another PLC), agree on:

1. **Representation:** native type, epoch-based integer, ISO 8601 text, or BCD fields.
2. **Epoch and resolution:** for example, Unix seconds versus milliseconds versus 100-ns ticks.
3. **Time basis:** UTC or local.
4. **Byte and word order** for multi-register values (see the multi-byte addressing and endianness topics).
5. **Range:** a 32-bit seconds counter overflows in 2106 (unsigned) or 2038 (signed).

**Example: ISO 8601 text**

```iecst
Text := DT_TO_STRING(StampUtc);       (* format is implementation-specific *)
```

[Inference] The exact string format returned by `DT_TO_STRING` differs by vendor (for example, `DT#2026-11-06-14:30:15` versus `2026-11-06-14:30:15`). If a receiving system needs strict ISO 8601 such as `2026-11-06T14:30:15Z`, build the string from integer components instead of relying on the default conversion.

**Example: OPC UA mapping**

OPC UA `DateTime` is a 64-bit count of 100-nanosecond intervals since 1601-01-01 UTC. A PLC `DT` with a Unix epoch must be converted before exchange. The difference between the two epochs is $11{,}644{,}473{,}600$ seconds.

$$t_{OPC} = (t_{unix} + 11{,}644{,}473{,}600) \times 10^{7}$$



---

### Selecting a Time Type

```mermaid
flowchart TD
    A[What are you representing?] --> B{A length of time?}
    B -- Yes --> C{Range above about 24 days or resolution finer than 1 ms?}
    C -- Yes --> D[Use LTIME or integer ticks in a LINT/UDINT]
    C -- No --> E[Use TIME]
    B -- No --> F{Need both date and time?}
    F -- Yes --> G{Need sub-second or post-2106 range?}
    G -- Yes --> H[Use LDT or DTL / 64-bit stamp]
    G -- No --> I[Use DT]
    F -- No --> J{Date only?}
    J -- Yes --> K[Use DATE]
    J -- No --> L[Use TOD for a daily clock time]
    I --> M[Store in UTC; convert to local for display]
    H --> M
```

---

### Testing Strategies

1. **Boundary values:** `T#0ms`, maximum `TIME`, `TOD#00:00:00`, `TOD#23:59:59.999`, first and last valid `DATE`.
2. **Midnight crossing:** `DT` subtraction across 23:59:59 to 00:00:00, and `TOD` windows that wrap.
3. **Month and year boundaries:** end of February in leap and non-leap years, December 31 to January 1.
4. **Overflow:** durations that exceed the signed 32-bit millisecond limit, and free-running tick wrap at about 49.7 days.
5. **DST:** use a simulated clock to test the skipped and repeated local hours.
6. **Invalid input:** month 13, day 31 in a 30-day month, February 29 in a non-leap year, negative durations where not expected.
7. **Interface tests:** exchange a known time-stamp (for example `DT#2026-01-01-00:00:00`) with each external system and verify the decoded value and time basis on both sides.

---

### Common Pitfalls

- Confusing `TIME` (duration) with `TOD` (clock time) or `DT` (instant).
- Assuming `TIME_TO_DINT` returns milliseconds on every platform.
- Overflowing a signed 32-bit millisecond `TIME` with durations beyond about 24.8 days.
- Comparing free-running tick values directly across the 49.7-day wrap instead of using unsigned subtraction.
- Treating BCD time fields as binary integers.
- Reading the clock several times in a scan and getting an inconsistent hour and minute at rollover.
- Subtracting local-time stamps across a DST change instead of using UTC.
- Ignoring the epoch and range differences between platforms when exchanging raw `DATE` or `DT` values.
- Using a 32-bit seconds counter without planning for the 2038 (signed) or 2106 (unsigned) limit.
- Forgetting leap years, 30-day months, and the century rule when validating dates.
- Relying on `DATE + TIME` or `DATE - TIME` being available on every compiler.
- Assuming `DT_TO_STRING` output matches ISO 8601.

---

### Best Practices Checklist

- Use the type that matches the meaning: `TIME` for durations, `DATE` for days, `TOD` for clock times, `DT` for instants.
- Prefer 64-bit types (`LTIME`, `LDT`) or `DTL` where available when long ranges or fine resolution are needed.
- Store and exchange time-stamps in UTC, and convert to local time only for display.
- Read the RTC once per scan into a snapshot structure and reuse it.
- Use unsigned subtraction for tick-based elapsed time, and use timers (`TON`, `TOF`) for relative delays instead of subtracting wall-clock readings.
- Validate dates and times from operators and external devices before use.
- Wrap cross-platform conversions in one documented function block that states the epoch, unit, and time basis.
- Document the range limit of each time variable in the interface specification.
- Test with boundary dates and a simulated clock before commissioning.
- Verify the internal representation, range, resolution, and conversion functions in the target vendor's documentation, since they vary by platform and firmware.

---

**Conclusion**

The `TIME`, `DATE`, `TIME_OF_DAY`, and `DATE_AND_TIME` types give PLC programs a structured way to handle durations, calendar days, daily clock times, and absolute instants, with 64-bit long variants extending range and resolution on capable platforms. Correct use depends on choosing the type that matches the quantity, understanding that storage format, epoch, resolution, and range are implementation-defined, performing duration arithmetic in ranges that do not overflow, handling UTC, local time, and daylight saving deliberately, and validating values at system boundaries. Each project should confirm the exact behavior of these types and functions in the documentation for the target controller.

**Related Topics**

- Real time clock and calendar scheduling
- IEC 61131-3 timer function blocks (`TON`, `TOF`, `TP`)
- Timer accuracy and scan time effects
- BCD encoding and conversion
- Signed and unsigned integer types
- Bit, byte, word, and double word memory units
- Endianness and word order in industrial protocols
- Time synchronization (NTP, SNTP, IEEE 1588 PTP)
- Event time-stamping and sequence of events recording
- OPC UA and ISO 8601 time representation