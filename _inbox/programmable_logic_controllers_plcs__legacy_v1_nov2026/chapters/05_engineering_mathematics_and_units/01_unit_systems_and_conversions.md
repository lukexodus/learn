## Unit Systems and Conversions


Every value a PLC handles represents a physical quantity: a temperature, a pressure, a flow, a speed, a length, or a time. The number alone is meaningless without its unit, and mixing units is a classic cause of commissioning errors, bad scaling, and unsafe setpoints. A unit system is a consistent set of base units from which all other units are derived, and a conversion changes a value from one unit to another without changing the quantity it represents. This reference covers the SI system, US customary units, derived units, dimensional analysis, conversion factors, temperature (which is not a pure ratio conversion), engineering-unit scaling of analog signals, and how to implement and verify conversions safely in PLC code.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Quantity | A measurable property (length, mass, pressure) |
| Unit | A defined reference amount of a quantity (meter, kilogram, pascal) |
| Base unit | A unit defined independently, from which others are built |
| Derived unit | A unit expressed as a combination of base units (newton = kg·m/s²) |
| Unit system | A coherent set of base and derived units (SI, US customary) |
| Conversion factor | A ratio that expresses the same quantity in two units |
| Dimensional analysis | Tracking units through a calculation to check validity |
| Engineering units (EU) | The real-world units of a process variable (°C, bar, L/min) |
| Raw counts | The integer value read from an analog input module |
| Scaling | Mapping raw counts or a signal range to engineering units |
| Prefix | A multiplier attached to a unit (kilo, milli) |
| Dimension | The physical nature of a quantity (length $L$, mass $M$, time $T$) |
| Absolute vs gauge | Pressure referenced to vacuum (absolute) or to atmosphere (gauge) |

### The International System of Units (SI)

SI is the standard system in most of the world and in nearly all instrumentation specifications. It has seven base units.

| Quantity | Base unit | Symbol |
| --- | --- | --- |
| Length | meter | m |
| Mass | kilogram | kg |
| Time | second | s |
| Electric current | ampere | A |
| Thermodynamic temperature | kelvin | K |
| Amount of substance | mole | mol |
| Luminous intensity | candela | cd |

#### Common Derived SI Units in Automation

| Quantity | Unit | Symbol | In base units |
| --- | --- | --- | --- |
| Frequency | hertz | Hz | s⁻¹ |
| Force | newton | N | kg·m·s⁻² |
| Pressure | pascal | Pa | N/m² = kg·m⁻¹·s⁻² |
| Energy, work | joule | J | N·m |
| Power | watt | W | J/s |
| Electric charge | coulomb | C | A·s |
| Voltage | volt | V | W/A |
| Resistance | ohm | Ω | V/A |
| Capacitance | farad | F | C/V |
| Torque | newton-meter | N·m | N·m |
| Velocity | meter per second | m/s | m·s⁻¹ |
| Volumetric flow | cubic meter per second | m³/s | m³·s⁻¹ |
| Mass flow | kilogram per second | kg/s | kg·s⁻¹ |
| Angular velocity | radian per second | rad/s | s⁻¹ |

Several non-SI units are accepted for use with SI and are very common in plants: the liter (L = 0.001 m³), the minute, hour, and day, the degree Celsius, the bar (1 bar = 100,000 Pa), and the revolution per minute (rpm).

### SI Prefixes

Prefixes scale a unit by powers of ten. Using the wrong prefix is a frequent source of errors of a factor of 1,000 or more.

| Prefix | Symbol | Factor |
| --- | --- | --- |
| tera | T | $10^{12}$ |
| giga | G | $10^{9}$ |
| mega | M | $10^{6}$ |
| kilo | k | $10^{3}$ |
| hecto | h | $10^{2}$ |
| deca | da | $10^{1}$ |
| (none) |  | $10^{0}$ |
| deci | d | $10^{-1}$ |
| centi | c | $10^{-2}$ |
| milli | m | $10^{-3}$ |
| micro | µ | $10^{-6}$ |
| nano | n | $10^{-9}$ |
| pico | p | $10^{-12}$ |

**Case matters.** `m` is milli and `M` is mega, so `mW` is a milliwatt and `MW` is a megawatt, a difference of $10^9$. `mA` is a milliampere and `MA` is a megaampere. Use the symbol `µ` (or `u` in plain text) for micro.

**Prefix rules:**

- Prefixes are not combined (write nanometer, not millimicrometer).
- The kilogram is the base unit of mass but carries a prefix, so mass prefixes are applied to the gram (milligram, not microkilogram).
- When a prefixed unit is raised to a power, the power applies to the whole unit: $1\ \text{cm}^2 = (10^{-2}\ \text{m})^2 = 10^{-4}\ \text{m}^2$, not $10^{-2}\ \text{m}^2$.

**Example 1:** Convert 2.5 kV to volts and 750 mA to amperes.

$$2.5\ \text{kV} = 2.5 \times 10^{3}\ \text{V} = 2500\ \text{V}$$



$$750\ \text{mA} = 750 \times 10^{-3}\ \text{A} = 0.75\ \text{A}$$

### Binary Prefixes for Data

Computing uses powers of two for memory. The IEC binary prefixes avoid ambiguity with SI decimal prefixes.

| Prefix | Symbol | Value |
| --- | --- | --- |
| kibi | Ki | $2^{10} = 1024$ |
| mebi | Mi | $2^{20} = 1{,}048{,}576$ |
| gibi | Gi | $2^{30}$ |

A kilobyte (kB) is $1000$ bytes in SI usage, while a kibibyte (KiB) is $1024$ bytes. PLC memory specifications can use either convention, so check the datasheet when sizing programs or data logs.

### US Customary and Imperial Units

US customary units remain common in North American plants and equipment documentation. Imperial (UK) units share many names but differ in some volumes, so confirm which is meant.

| Quantity | Unit | Exact or defined equivalence |
| --- | --- | --- |
| Length | inch (in) | 25.4 mm (exact) |
| Length | foot (ft) | 12 in = 0.3048 m (exact) |
| Length | yard (yd) | 3 ft = 0.9144 m (exact) |
| Length | mile (mi) | 5280 ft = 1609.344 m (exact) |
| Mass | pound-mass (lb) | 0.45359237 kg (exact) |
| Mass | ounce (oz) | 1/16 lb |
| Force | pound-force (lbf) | 4.4482216 N (approximately) |
| Pressure | psi (lbf/in²) | about 6894.757 Pa |
| Volume | US gallon (gal) | 3.785411784 L (exact) |
| Volume | Imperial gallon | 4.54609 L |
| Energy | British thermal unit (Btu) | about 1055.06 J (International Table Btu) |
| Power | horsepower (mechanical) | about 745.7 W |

Note: "horsepower" has several definitions (mechanical, metric, electrical, boiler), which differ slightly. Motor nameplates in North America typically use mechanical horsepower, while many other regions use kilowatts. Check the nameplate and the standard it follows.

**Pound-mass versus pound-force.** The pound is used for both mass and force. In customary engineering, a mass of 1 lbm weighs approximately 1 lbf under standard gravity. Equations that mix them need the conversion constant $g_c = 32.174\ \text{lbm·ft/(lbf·s²)}$.

### Dimensional Analysis

Every term in a valid equation has the same dimensions. Tracking units through a calculation catches mistakes before they reach the program.

**Method:**

1. Write each quantity with its unit.
2. Multiply by conversion factors written as fractions equal to 1, arranged so unwanted units cancel.
3. Check that the final unit is the one required.

**Example 2:** Convert a conveyor speed of 90 ft/min to m/s.

$$90\ \frac{\text{ft}}{\text{min}} \times \frac{0.3048\ \text{m}}{1\ \text{ft}} \times \frac{1\ \text{min}}{60\ \text{s}} = 0.4572\ \frac{\text{m}}{\text{s}}$$

**Output:** 90 ft/min equals 0.4572 m/s. The feet and minutes cancel, leaving meters per second.

**Example 3:** Check a flow calculation. Volumetric flow $Q$ equals velocity $v$ times area $A$.

$$Q = v \cdot A \;\Rightarrow\; \frac{\text{m}}{\text{s}} \times \text{m}^2 = \frac{\text{m}^3}{\text{s}}$$

The dimensions give volume per time, which is correct for a flow. If the result had come out in m²/s, an error in the formula would be indicated.

**Example 4:** Convert a pump flow of 150 L/min to m³/s.

$$150\ \frac{\text{L}}{\text{min}} \times \frac{1\ \text{m}^3}{1000\ \text{L}} \times \frac{1\ \text{min}}{60\ \text{s}} = 0.0025\ \frac{\text{m}^3}{\text{s}}$$

### Conversion Factors: Multiplicative Conversions

Most conversions multiply by a constant.

$$X_{new} = X_{old} \times k$$

| Quantity | From | To | Multiply by |
| --- | --- | --- | --- |
| Length | in | mm | 25.4 |
| Length | ft | m | 0.3048 |
| Length | mile | km | 1.609344 |
| Mass | lb | kg | 0.45359237 |
| Pressure | bar | kPa | 100 |
| Pressure | psi | kPa | 6.894757 |
| Pressure | psi | bar | 0.06894757 |
| Pressure | atm | kPa | 101.325 |
| Pressure | mmHg (torr) | Pa | 133.322 |
| Pressure | inH₂O (4 °C) | Pa | about 249.09 |
| Volume | US gal | L | 3.785412 |
| Volume | ft³ | L | 28.3168 |
| Flow | GPM (US) | L/min | 3.785412 |
| Flow | CFM | m³/h | 1.699011 |
| Power | hp (mechanical) | kW | 0.7457 |
| Energy | kWh | MJ | 3.6 |
| Energy | Btu | kJ | 1.05506 |
| Torque | lbf·ft | N·m | 1.355818 |
| Speed | rpm | rad/s | $2\pi/60 \approx 0.104720$ |
| Speed | rpm | Hz | $1/60$ |
| Frequency | Hz | rad/s | $2\pi$ |
| Angle | degrees | radians | $\pi/180 \approx 0.0174533$ |

Values flagged as "about" or with limited digits depend on definitions (such as the temperature of the water for inH₂O). Use the definition required by the instrument or specification, and keep enough significant digits.

**Inverse conversions.** To reverse a conversion, divide by the factor, or multiply by its reciprocal.

$$X_{old} = \frac{X_{new}}{k}$$

**Example 5:** A pressure transmitter outputs 6.2 bar. Convert to psi.

$$6.2\ \text{bar} \times \frac{14.5038\ \text{psi}}{1\ \text{bar}} = 89.92\ \text{psi}$$

(using $1\ \text{bar} = 14.5038\ \text{psi}$, from $100{,}000 / 6894.757$).

### Compound and Area/Volume Conversions

Squared and cubed units require squaring or cubing the factor.

| Conversion | Factor |
| --- | --- |
| in² to mm² | $25.4^2 = 645.16$ |
| ft² to m² | $0.3048^2 = 0.092903$ |
| in³ to mm³ | $25.4^3 = 16{,}387.06$ |
| ft³ to m³ | $0.3048^3 = 0.0283168$ |
| m³ to L | 1000 |
| cm³ to mL | 1 (equal) |

**Example 6:** Convert a tank volume of 0.75 m³ to liters and to US gallons.

$$0.75\ \text{m}^3 \times 1000\ \frac{\text{L}}{\text{m}^3} = 750\ \text{L}$$



$$750\ \text{L} \times \frac{1\ \text{gal}}{3.785412\ \text{L}} = 198.13\ \text{gal}$$

**Example 7:** A piston has a bore diameter of 63 mm. Compute its area in cm², then the force at 6 bar.

Area:

$$A = \pi \frac{d^2}{4} = \pi \frac{(63\ \text{mm})^2}{4} = 3117.2\ \text{mm}^2 = 31.17\ \text{cm}^2$$

Force: $6\ \text{bar} = 0.6\ \text{N/mm}^2$ (since $1\ \text{bar} = 0.1\ \text{N/mm}^2$ ... check: $100{,}000\ \text{Pa} = 100{,}000\ \text{N/m}^2 = 0.1\ \text{N/mm}^2$).

$$6\ \text{bar} = 0.6\ \text{N/mm}^2 \quad\Rightarrow\quad F = 0.6\ \frac{\text{N}}{\text{mm}^2} \times 3117.2\ \text{mm}^2 \approx 1870\ \text{N}$$

**Output:** The theoretical extension force is about 1.87 kN (before friction and seal losses). Working in N and mm² avoids a conversion through m².

### Temperature Conversions (Offset Conversions)

Temperature scales have different zero points, so conversion between them involves an offset in addition to a scale factor. Do not simply multiply.

| Scale | Symbol | Zero point |
| --- | --- | --- |
| Kelvin | K | Absolute zero |
| Celsius | °C | Freezing point of water (273.15 K) |
| Fahrenheit | °F | 32 °F at the freezing point of water |
| Rankine | °R | Absolute zero (Fahrenheit-size degree) |

$$T_{K} = T_{°C} + 273.15$$



$$T_{°F} = \frac{9}{5}\,T_{°C} + 32 \qquad T_{°C} = \frac{5}{9}\,(T_{°F} - 32)$$



$$T_{°R} = T_{°F} + 459.67$$

**Temperature differences scale without the offset.** A change of 10 °C equals a change of 10 K and a change of 18 °F:

$$\Delta T_{°F} = \frac{9}{5}\,\Delta T_{°C}$$

**Example 8:** Convert 175 °F to °C and K.

$$T_{°C} = \frac{5}{9}(175 - 32) = \frac{5}{9}(143) = 79.44\ °C$$



$$T_{K} = 79.44 + 273.15 = 352.59\ \text{K}$$

**Example 9:** A process alarm is set at a rise of 20 °F above the setpoint. Express the deviation in °C.

Because it is a difference, apply only the scale factor:

$$\Delta T_{°C} = \frac{5}{9} \times 20 = 11.11\ °C$$

Applying the full offset formula to a difference ($\frac{5}{9}(20 - 32) = -6.67$) would be wrong.

**Structured Text implementation:**

```iecst
FUNCTION F_To_C : REAL
VAR_INPUT
    DegF : REAL;
END_VAR

F_To_C := (DegF - 32.0) * 5.0 / 9.0;
END_FUNCTION

FUNCTION C_To_K : REAL
VAR_INPUT
    DegC : REAL;
END_VAR

C_To_K := DegC + 273.15;
END_FUNCTION
```

Use `REAL` constants with a decimal point (`5.0 / 9.0`). Integer division such as `5 / 9` evaluates to 0 in languages with integer arithmetic, which destroys the result. In IEC 61131-3 Structured Text, mixing `INT` and `REAL` operands in one expression may require explicit conversion on some platforms, and the intermediate type used for a constant expression varies by platform.

**Gas laws and absolute temperature.** Equations involving gases (ideal gas law, flow compensation) require absolute temperature (K or °R) and often absolute pressure. Using °C or gauge pressure in such formulas gives wrong results.

### Pressure: Absolute, Gauge, Differential

| Type | Reference | Relationship |
| --- | --- | --- |
| Absolute (abs, a) | Perfect vacuum | $P_{abs} = P_{gauge} + P_{atm}$ |
| Gauge (g) | Local atmospheric pressure | $P_{gauge} = P_{abs} - P_{atm}$ |
| Differential (d) | Another pressure | $\Delta P = P_1 - P_2$ |
| Vacuum | Below atmospheric | Reported as negative gauge or as absolute |

Standard atmospheric pressure is 101.325 kPa (1.01325 bar, 14.696 psi), but the local value varies with altitude and weather. Units are often written psig (gauge) and psia (absolute).

**Example 10:** A gas line reads 5.0 bar gauge. Convert to bar absolute.

$$P_{abs} = 5.0 + 1.013 = 6.013\ \text{bar(a)}$$

[Inference] For routine process work the standard value of 1.013 bar is typically used, while precision work may use a measured local barometric pressure.

### Engineering-Unit Scaling of Analog Signals

PLC analog input modules convert a signal (4–20 mA, 0–10 V) into raw integer counts, and the program must convert counts into engineering units. This is a linear mapping, and it is the most common unit conversion in PLC programming.

#### Linear Scaling Equation

Given a raw range $[R_{min}, R_{max}]$ that corresponds to an engineering range $[E_{min}, E_{max}]$:

$$E = E_{min} + (R - R_{min}) \times \frac{E_{max} - E_{min}}{R_{max} - R_{min}}$$

Inverse (engineering units to raw, used for analog outputs):

$$R = R_{min} + (E - E_{min}) \times \frac{R_{max} - R_{min}}{E_{max} - E_{min}}$$

Raw ranges are module specific. The values below are typical examples, and the module datasheet gives the actual ranges.

| Signal | Typical raw range (example, varies by module) |
| --- | --- |
| 4–20 mA | 0 to 27648 (some Siemens modules), 6242 to 31208 (some Allen-Bradley modules), 0 to 32767 (many others) |
| 0–10 V | 0 to 27648 or 0 to 32767, depending on module |
| Bipolar ±10 V | -27648 to +27648 or -32768 to +32767, depending on module |

Some modules map 4 mA to 0 counts so the raw range starts at 0, while others map 0 mA to 0 counts so that 4 mA appears as a non-zero value. Consult the module manual and the scaling mode set in the configuration.

**Example 11:** A pressure transmitter spans 0 to 10 bar over 4–20 mA. The module returns 0 to 27648 counts for 4–20 mA. The reading is 13824 counts.

$$E = 0 + (13824 - 0) \times \frac{10 - 0}{27648 - 0} = 13824 \times 0.000361690 = 5.0\ \text{bar}$$

**Output:** 13824 counts is exactly midscale (12 mA), which corresponds to 5.0 bar.

**Example 12:** The same transmitter in a module that reports 0 mA as 0 counts, with raw 6242 for 4 mA and 31208 for 20 mA. The reading is 18725 counts.

$$E = 0 + (18725 - 6242) \times \frac{10 - 0}{31208 - 6242} = 12483 \times 0.00040055 = 5.0\ \text{bar}$$

The scaling formula is the same, but with different $R_{min}$ and $R_{max}$.

#### Structured Text Scaling Function

```iecst
FUNCTION_BLOCK FB_ScaleLinear
VAR_INPUT
    RawIn   : INT;
    RawMin  : INT;
    RawMax  : INT;
    EuMin   : REAL;
    EuMax   : REAL;
END_VAR
VAR_OUTPUT
    EuOut   : REAL;
    Fault   : BOOL;     // TRUE when the raw value is out of range or the span is invalid
END_VAR
VAR
    span    : REAL;
END_VAR

span := INT_TO_REAL(RawMax - RawMin);

IF span = 0.0 THEN
    EuOut := EuMin;
    Fault := TRUE;
ELSE
    EuOut := EuMin + (INT_TO_REAL(RawIn - RawMin) * (EuMax - EuMin) / span);
    // Flag readings outside the valid raw range (under-range or over-range)
    Fault := (RawIn < RawMin) OR (RawIn > RawMax);
END_IF;
END_FUNCTION_BLOCK
```

**Notes on this implementation:**

- Convert to `REAL` before multiplying and dividing, so integer arithmetic does not truncate. `INT_TO_REAL` is the standard conversion name, but the exact name and the allowed implicit conversions vary by platform.
- Subtracting `RawMin` from `RawMax` as `INT` is safe for typical module ranges, but extreme combinations could overflow a 16-bit `INT`, so use `DINT` or convert first if the span is large.
- The `Fault` flag gives a hook for under-range and over-range detection. A 4–20 mA loop with a broken wire reads near 0 mA, which falls below the valid 4 mA raw value and should be treated as a fault, not as a legitimate low reading. The exact raw value at which a module reports wire break or under-range differs by module and configuration.
- Many PLC platforms provide built-in scaling instructions (often named `SCALE`, `NORM_X`, `SCL`, or similar). These simplify the work, but verify their clamping and rounding behavior in the manual.

**Example 13: Usage.**

```iecst
VAR
    PT101 : FB_ScaleLinear;
    Pressure_bar : REAL;
    PT101_Fault  : BOOL;
END_VAR

PT101(RawIn := AI_PT101_Raw, RawMin := 0, RawMax := 27648, EuMin := 0.0, EuMax := 10.0);
Pressure_bar := PT101.EuOut;
PT101_Fault  := PT101.Fault;
```

#### Linear Scaling Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Analog Input Scaling: Raw Counts to Engineering Units (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">Linear Scaling: Raw Counts to Engineering Units (svg_diagram)</text>
<line x1="80" y1="280" x2="580" y2="280" stroke="#333333" stroke-width="2" />
<line x1="80" y1="280" x2="80" y2="50" stroke="#333333" stroke-width="2" />
<line x1="80" y1="280" x2="560" y2="70" stroke="#0066cc" stroke-width="3" />
<circle cx="80" cy="280" r="5" fill="#0066cc" />
<circle cx="560" cy="70" r="5" fill="#0066cc" />
<circle cx="320" cy="175" r="6" fill="#cc6600" />
<line x1="320" y1="175" x2="320" y2="280" stroke="#cc6600" stroke-width="2" stroke-dasharray="6 4" />
<line x1="320" y1="175" x2="80" y2="175" stroke="#cc6600" stroke-width="2" stroke-dasharray="6 4" />
<g font-family="monospace" font-size="12" fill="#111111">
<text x="60" y="296" text-anchor="end">0</text>
<text x="80" y="302" text-anchor="middle">Rmin = 0</text>
<text x="560" y="302" text-anchor="middle">Rmax = 27648</text>
<text x="320" y="302" text-anchor="middle">13824</text>
<text x="72" y="284" text-anchor="end">0 bar</text>
<text x="72" y="178" text-anchor="end">5 bar</text>
<text x="72" y="74" text-anchor="end">10 bar</text>
<text x="330" y="165">midscale: 12 mA, 5 bar</text>
<text x="330" y="325" text-anchor="middle">Raw counts</text>
<text x="96" y="46">Engineering units (bar)</text>
<text x="360" y="130" fill="#0066cc">E = Emin + (R - Rmin) x (Emax - Emin) / (Rmax - Rmin)</text>
</g>
</svg>

#### Scaling for Inverted or Offset Ranges

- **Reverse-acting spans:** If $E_{max} < E_{min}$ (for example a level transmitter installed so that a high signal means a low level), the same formula applies, and the slope is negative.
- **Zero suppression and elevation:** Level and differential-pressure transmitters sometimes have a calibrated range offset from zero (for example -50 to 200 mbar). Use the calibrated $E_{min}$ and $E_{max}$ from the instrument datasheet.
- **Square-root extraction:** Differential-pressure flow transmitters measure $\Delta P$, which is proportional to flow squared. Flow is then:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

Some transmitters perform the extraction internally, and others output a signal proportional to $\Delta P$. Whether the PLC must apply the square root depends on the instrument configuration, so check the transmitter setting.

#### Current Signal Conversions

For a 4–20 mA signal, the fraction of span (percent of range) is:

$$\%\text{span} = \frac{I - 4\ \text{mA}}{16\ \text{mA}} \times 100$$



$$I = 4 + 16 \times \frac{\%\text{span}}{100}$$

| Current | % of span |
| --- | --- |
| 4 mA | 0 % |
| 8 mA | 25 % |
| 12 mA | 50 % |
| 16 mA | 75 % |
| 20 mA | 100 % |

**Example 14:** A 4–20 mA temperature transmitter spans 0 to 200 °C. The loop reads 9.6 mA.

$$\%\text{span} = \frac{9.6 - 4}{16} \times 100 = 35\ \%$$



$$T = 0 + 0.35 \times 200 = 70\ °C$$

For a 0–10 V signal, the percent of span is $V/10 \times 100$.

### Rate and Time Unit Conversions

Rates mix a quantity unit with a time unit, so both must be converted.

| Time unit | Seconds |
| --- | --- |
| 1 minute | 60 s |
| 1 hour | 3600 s |
| 1 day | 86,400 s |
| 1 ms | 0.001 s |

IEC 61131-3 `TIME` literals (`T#500ms`, `T#2s`) carry units in the literal. How a `TIME` value is stored internally (commonly as milliseconds in a 32-bit integer, but implementation varies) affects conversions, so convert explicitly, for example with a vendor function or by dividing a `TIME` converted to a numeric type.

**Example 15: Flow totalizer.** A flow meter reports 120 L/min. Compute the volume added during one 100 ms scan.

$$\Delta V = 120\ \frac{\text{L}}{\text{min}} \times \frac{1\ \text{min}}{60\ \text{s}} \times 0.1\ \text{s} = 0.2\ \text{L}$$

```iecst
VAR
    Flow_Lpm   : REAL;      // engineering units: L/min
    ScanSec    : REAL := 0.1; // measured or configured scan period in seconds
    Total_L    : LREAL;     // totalizer in liters
END_VAR

Total_L := Total_L + REAL_TO_LREAL(Flow_Lpm / 60.0 * ScanSec);
```

**Output:** The totalizer accumulates liters. Use the actual elapsed time between executions (for example from a periodic task with a known period, or a measured delta time), not an assumed value, since a variable scan time otherwise introduces integration error. Accumulating small increments in a 32-bit `REAL` loses precision as the total grows (the increment can fall below the float resolution), so use a double-precision `LREAL`, or accumulate in integer units, for long-running totalizers. Type names and availability (`LREAL`) depend on the platform.

**Example 16: Speed conversion for a drive.** A conveyor roller has a diameter of 0.15 m and the motor speed is 1200 rpm after the gearbox. Compute the belt speed.

$$v = \omega r = \frac{1200 \times 2\pi}{60}\ \frac{\text{rad}}{\text{s}} \times 0.075\ \text{m} = 125.66 \times 0.075 = 9.42\ \frac{\text{m}}{\text{s}}$$

(using the roller radius, $r = 0.075\ \text{m}$; the result applies directly to the roller surface speed.)

### Electrical Unit Relationships

| Quantity | Relationship |
| --- | --- |
| Ohm's law | $V = IR$ |
| DC power | $P = VI = I^2R = V^2/R$ |
| Three-phase real power | $P = \sqrt{3}\, V_{LL} I_L \cos\varphi$ |
| Apparent power | $S = \sqrt{3}\, V_{LL} I_L$ (VA) |
| Energy | $E = P \times t$ (kWh when $P$ is in kW and $t$ in h) |
| Motor shaft power | $P = \tau \omega$ (W when torque in N·m and speed in rad/s) |
| Torque from power and speed | $\tau\ (\text{N·m}) = \dfrac{9549 \times P\ (\text{kW})}{n\ (\text{rpm})}$ |

**Example 17:** A 7.5 kW motor runs at 1450 rpm. Estimate the shaft torque.

$$\tau = \frac{9549 \times 7.5}{1450} = 49.4\ \text{N·m}$$

The constant 9549 comes from $60 \times 1000 / (2\pi)$. Rated and actual power depend on load, so this gives the torque at the stated power.

### Significant Figures, Rounding, and Precision

| Practice | Reason |
| --- | --- |
| Keep extra digits during calculation, and round only the final result | Early rounding accumulates error |
| Match displayed precision to instrument accuracy | A transmitter accurate to ±0.25 % does not justify five decimals on an HMI |
| Do not use `REAL` equality tests on computed values | Floating-point results rarely match exactly; compare with a tolerance |
| Use `LREAL` or integer arithmetic for totalizers and long accumulation | `REAL` has about 7 decimal digits of precision |
| Beware of `INT` overflow in intermediate results | Multiplying two 16-bit values before dividing can exceed 32767 |

**Example 18: Integer scaling with intermediate overflow avoided.** Scale a raw 0–27648 value to 0–1000 (tenths of a percent) using integer math.

Unsafe (16-bit overflow): `Raw * 1000 / 27648` overflows an `INT` because $27648 \times 1000 = 27{,}648{,}000$.

Safe (32-bit intermediate):

```iecst
VAR
    Raw    : INT;
    Scaled : INT;
END_VAR

Scaled := DINT_TO_INT( (INT_TO_DINT(Raw) * 1000) / 27648 );
```

**Output:** For `Raw = 13824`, `Scaled = 500`. Integer division truncates, so the result can be 1 count lower than the rounded value, and adding half the divisor before dividing gives rounding to nearest: `(INT_TO_DINT(Raw) * 1000 + 13824) / 27648`.

**Fixed-point representation.** Many fieldbus devices send values as integers with an implied decimal point (for example 253 meaning 25.3 °C). The scaling factor must be documented, and the program divides by 10 (as `REAL`) to get engineering units.

### Unit Handling in PLC Programs

| Practice | Guidance |
| --- | --- |
| Pick one internal unit set | Store and calculate in one consistent set (for example SI), and convert only at the boundaries (HMI display, communications) |
| Encode units in tag names or descriptions | `Tank_Level_m`, `Flow_Lpm`, `Press_bar`, so a unit mismatch is visible in the code |
| Convert at the edges | Convert raw counts to engineering units on input and engineering units to raw on output, and keep logic in engineering units |
| Define scaling constants once | Use named constants for ranges, so a transmitter change is a single edit |
| Allow operator unit selection carefully | If the HMI shows alternate units, convert only for display and keep setpoints stored in the internal unit |
| Document sources | Record the instrument range, calibration, and conversion factors |
| Validate ranges | Check configuration inputs for plausible limits |

**Example 19: Display units selected by the operator, with internal SI storage.**

```iecst
VAR
    Press_bar     : REAL;     // internal unit: bar
    UnitSel       : INT;      // 0 = bar, 1 = psi, 2 = kPa
    Press_Display : REAL;
END_VAR

CASE UnitSel OF
    0: Press_Display := Press_bar;
    1: Press_Display := Press_bar * 14.5038;
    2: Press_Display := Press_bar * 100.0;
ELSE
    Press_Display := Press_bar;
END_CASE;
```

**Output:** Control logic and alarms continue to use `Press_bar`, and only the HMI value changes with the operator's choice. If the operator can also enter setpoints in the displayed unit, convert the entered value back to the internal unit before it is written to the control logic, and apply the same range checks.

### Unit Conversion Workflow

```mermaid
flowchart TD
    A["Identify the quantity and the source unit"] --> B["Confirm unit details: gauge or absolute, US or Imperial, definition of the unit"]
    B --> C{"Offset conversion needed? (temperature)"}
    C -->|"Yes"| D["Apply offset and scale factor to the value; scale factor only for differences"]
    C -->|"No"| E["Multiply by conversion factors arranged to cancel units"]
    D --> F["Check the result unit by dimensional analysis"]
    E --> F
    F --> G["Check plausibility against the expected magnitude"]
    G --> H["Implement in code using REAL or wider types, named constants, and unit-tagged names"]
    H --> I["Verify with known values (for example midscale, zero, full scale)"]
```

### Well-Known Conversion Failures

| Incident type | Lesson |
| --- | --- |
| Spacecraft or engineering projects losing performance due to a mix of metric and customary units between teams | Specify the unit system in every interface document and check it at the boundary [Unverified: specific incident details are widely reported but should be confirmed against primary sources before being cited] |
| Fuel or dosing miscalculations from kg versus lb confusion | Display and store the unit with the value, and use unit-tagged names |
| Scaled analog values that jump when a transmitter is replaced with a different range | Keep ranges in configurable constants and check them during commissioning |

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Value off by a factor of 1000 | Prefix error (m vs k, mA vs A, L vs m³) | Write out the units and cancel them |
| Value off by a factor of about 14.5 or 6.9 | bar and psi confusion | Verify the pressure unit in the instrument and HMI |
| Gauge pressure used in a gas equation | Absolute pressure needed | Add atmospheric pressure |
| Temperature converted with the wrong formula | Offset ignored, or offset applied to a difference | Distinguish absolute temperatures from differences |
| Result is 0 after `5/9` | Integer division | Use `5.0 / 9.0` and `REAL` types |
| Scaled value stuck at zero or steps coarsely | Integer truncation in intermediate steps | Convert to `REAL` before the division, or use 32-bit intermediates |
| Scaled value saturates or wraps | `INT` overflow in `Raw * Span` | Use `DINT` for intermediate results |
| Reading at 4 mA shows a non-zero value | Raw range does not start at 0, or wrong scaling mode | Check the module datasheet and configuration |
| Broken loop looks like a valid low reading | No fault detection on under-range | Monitor raw counts below the 4 mA value and flag a fault |
| Totalizer drifts or stops incrementing | `REAL` precision loss, or assumed scan time differs from actual | Use `LREAL` or integers and the actual elapsed time |
| Wrong horsepower or kW result | Different horsepower definitions | Check the nameplate and its standard |
| Gallons differ between sources | US versus Imperial gallon | Confirm which is meant |
| Flow does not match after changing a DP transmitter | Square-root extraction applied twice or not at all | Check whether the transmitter linearizes the signal |
| HMI shows the right unit label but wrong number | Label changed without converting the value | Convert the value and the label together |
| Setpoint written in the wrong unit after a unit switch | Entry not converted back to the internal unit | Convert operator input to the internal unit |

### Best Practices

- State the unit of every value in the tag name, description, or HMI label.
- Use a single consistent internal unit set, and convert only at the edges.
- Define conversion factors and instrument ranges as named constants in one place.
- Use dimensional analysis to check formulas and conversions before coding them.
- Treat temperature offsets carefully, and use absolute temperature and absolute pressure in gas equations.
- Use `REAL` (or `LREAL`) arithmetic with decimal-point constants, and avoid early integer truncation and intermediate overflow.
- Detect under-range, over-range, and wire-break conditions on analog inputs, and handle them as faults.
- Verify each scaled channel at zero, midscale, and full scale during commissioning with a known simulated signal, and record the results.
- Confirm the definition behind ambiguous units (psi gauge or absolute, US or Imperial gallon, horsepower type, inH₂O reference temperature).
- Keep safety-related limits and trip points in the units and ranges defined by the safety documentation, and do not alter their scaling without a controlled change process.

**Key Points**

- SI has seven base units, and derived units such as the newton, pascal, joule, and watt are built from them.
- Prefix case matters (m is milli, M is mega), and powers apply to the whole prefixed unit.
- Most conversions multiply by a constant, and conversion factors arranged as fractions equal to 1 let units cancel, which provides a built-in check (dimensional analysis).
- Temperature conversion uses an offset for absolute readings, but only the scale factor for differences, and gas equations require absolute temperature and absolute pressure.
- Analog scaling is a linear mapping $E = E_{min} + (R - R_{min})\,(E_{max} - E_{min})/(R_{max} - R_{min})$, and the raw range is module specific.
- In code, use `REAL` arithmetic with decimal constants, avoid integer truncation and overflow, and use higher precision for long accumulation.
- Keep one internal unit set, convert at the boundaries, and encode units in tag names.
- Verify conversions at known points (zero, midscale, full scale), and detect wire-break and out-of-range signals.

**Conclusion**

Unit systems and conversions connect the physical process to the numbers inside the PLC. Careful handling of prefixes, conversion factors, temperature offsets, pressure references, and analog scaling, combined with consistent internal units and verified code, prevents errors that would otherwise surface as wrong readings, unstable control, or unsafe setpoints.

**Related Topics**

- Analog Input and Output Scaling
- Sensors, Transmitters, and 4–20 mA Signals
- Data Types, Ranges, and Overflow
- Floating-Point Arithmetic and Precision
- Percent, Ratio, and Proportion Calculations
- Flow, Level, Pressure, and Temperature Measurement
- Motor and Drive Calculations
- HMI Unit Display and Alarm Limits
- Calibration and Commissioning Procedures