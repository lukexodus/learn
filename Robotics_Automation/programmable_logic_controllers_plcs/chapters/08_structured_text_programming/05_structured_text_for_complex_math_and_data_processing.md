## Structured text for complex math and data processing


### Overview

Structured Text (ST), the textual language of IEC 61131-3, is the preferred PLC language for computation-heavy work: floating-point arithmetic, numerical algorithms, array and table processing, statistics, filtering, string and binary data handling, and protocol frame construction. These tasks are awkward in Ladder Diagram (LD) or Function Block Diagram (FBD), where every arithmetic step becomes a separate block or rung, but they read naturally as ST expressions and loops.

Doing math on a PLC differs from desktop programming in ways that shape every design decision:

| Constraint | Consequence |
| --- | --- |
| Cyclic scan execution | Computation must finish inside the scan (or be spread across scans) to stay below the watchdog limit |
| Limited CPU and memory | Prefer simple algorithms, fixed-size arrays, and preallocated buffers |
| Fixed-width numeric types | Overflow, rounding, and precision loss must be managed explicitly |
| Deterministic timing expected | Avoid data-dependent loop counts without caps |
| Vendor-specific math libraries | Function names, precision, and availability differ by platform |

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{overhead} < T_{watchdog}$$

**Key Points**

- Use `REAL` (32-bit) for routine engineering values and `LREAL` (64-bit) when accumulating, integrating, or when precision matters. Whether `LREAL` is hardware-accelerated depends on the CPU. [Unverified: performance varies widely by controller family.]
- Convert types explicitly, guard divisors, validate array indexes, and cap all data-dependent loops.
- Wrap reusable computation in functions and function blocks with clear interfaces so it can be tested in isolation.
- Behavior of math functions at domain edges (`SQRT` of a negative number, `LN` of zero, overflow) is implementation-dependent. Verify on the target platform.

### Numeric Foundations

#### Numeric Types and Precision

| Type | Size | Range / Precision | Typical Use |
| --- | --- | --- | --- |
| `SINT` / `USINT` | 8 bit | -128..127 / 0..255 | Small counters, flags |
| `INT` / `UINT` | 16 bit | -32768..32767 / 0..65535 | Raw analog counts |
| `DINT` / `UDINT` | 32 bit | about ±2.1 × 10⁹ / 0..4.29 × 10⁹ | Accumulators, totalizers |
| `LINT` / `ULINT` | 64 bit | about ±9.2 × 10¹⁸ | Timestamps, large counts |
| `REAL` | 32 bit IEEE 754 | about 7 significant decimal digits | Process values |
| `LREAL` | 64 bit IEEE 754 | about 15–16 significant decimal digits | High-precision math |

The machine epsilon (spacing of representable values near 1.0) for IEEE 754 single and double precision is approximately:

$$\varepsilon_{32} \approx 1.19 \times 10^{-7}, \qquad \varepsilon_{64} \approx 2.22 \times 10^{-16}$$

Consequently, a `REAL` cannot represent every integer above $2^{24} = 16{,}777{,}216$ exactly. A totalizer that increments a `REAL` by small amounts will eventually stop changing once the total is large relative to the increment.

```iecst
VAR
    rTotal : REAL := 16777216.0;
END_VAR

rTotal := rTotal + 1.0;      // result stays 16777216.0 in 32-bit REAL: increment is lost
```

Use `LREAL` or a `DINT`/`LINT` accumulator scaled to an integer unit (for example, milliliters instead of liters) for totalizers.

#### Explicit Conversion and Scaling

```iecst
// Raw analog count (0..27648) to engineering units
rEng := rEngMin + (INT_TO_REAL(iRaw) - rRawMin) / (rRawMax - rRawMin) * (rEngMax - rEngMin);

$$
```

The linear scaling equation is:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \cdot (y_{max} - y_{min})$$

A more careful implementation guards the divisor and clamps the result:

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    rIn, rInMin, rInMax, rOutMin, rOutMax : REAL;
END_VAR
VAR
    rSpan : REAL;
END_VAR

rSpan := rInMax - rInMin;
IF ABS(rSpan) < 1.0E-9 THEN
    F_Scale := rOutMin;                    // degenerate range: safe fallback
ELSE
    F_Scale := rOutMin + (rIn - rInMin) / rSpan * (rOutMax - rOutMin);
    F_Scale := LIMIT(MN := MIN(rOutMin, rOutMax), IN := F_Scale, MX := MAX(rOutMin, rOutMax));
END_IF;

END_FUNCTION
```

#### Integer Arithmetic Pitfalls

```iecst
VAR
    a, b : INT := 20000;
    wide : DINT;
END_VAR

// 16-bit overflow: 20000 * 2 = 40000 exceeds 32767
// a * 2  -> platform-dependent result (wrap, saturate, or fault)

wide := INT_TO_DINT(a) * 2;    // 40000, computed in 32-bit
```

Integer division truncates:

```iecst
Percent := (Count * 100) / Total;                 // multiply first to keep resolution
Percent := (Count / Total) * 100;                 // wrong: Count/Total truncates to 0 or 1
```

Always multiply before dividing for scaled integer math, using a type wide enough for the intermediate product.

#### Floating-Point Comparison

```iecst
// Unreliable
IF rA = rB THEN ... END_IF;

// Tolerance-based
IF ABS(rA - rB) <= rTol THEN ... END_IF;

// Relative tolerance for large magnitudes
IF ABS(rA - rB) <= rTol * MAX(ABS(rA), ABS(rB)) THEN ... END_IF;
```

Written mathematically:

$$|a - b| \le \varepsilon_{rel} \cdot \max(|a|, |b|)$$

#### Special Values (NaN, Infinity)

IEEE 754 floating-point operations can produce infinity or NaN (not a number), for example `1.0 / 0.0` or `SQRT(-1.0)`. NaN compares false against everything, including itself, on most implementations, which can silently defeat alarm logic. Guard inputs before computation and check results where the platform provides an `IS_NAN`-style function or a self-inequality test. [Unverified: support and behavior vary by controller and firmware.]

```iecst
IF rX <> rX THEN            // TRUE only for NaN on IEEE 754 compliant math
    xBadValue := TRUE;
END_IF;
```

### Standard Math Functions

| Function | Meaning | Domain Note |
| --- | --- | --- |
| `ABS(x)` | Absolute value | Any numeric |
| `SQRT(x)` | Square root | $x \ge 0$ |
| `LN(x)` | Natural logarithm | $x > 0$ |
| `LOG(x)` | Base-10 logarithm | $x > 0$ |
| `EXP(x)` | $e^x$ | Overflow for large $x$ |
| `SIN`, `COS`, `TAN` | Trigonometric | Radians |
| `ASIN`, `ACOS`, `ATAN` | Inverse trigonometric | `ASIN`/`ACOS` need $-1 \le x \le 1$ |
| `x ** y` | Exponentiation | Real operands |
| `MIN`, `MAX`, `LIMIT` | Selection and clamping |  |
| `TRUNC(x)` | Truncate toward zero |  |
| `MOD` | Remainder | Integer operands |

`ATAN2` is not part of the base standard's function list but is offered by many vendors. [Unverified: check the target library.]

Unit conversion for angles:

$$\text{rad} = \text{deg} \cdot \frac{\pi}{180}, \qquad \text{deg} = \text{rad} \cdot \frac{180}{\pi}$$

```iecst
VAR CONSTANT
    PI : REAL := 3.14159265;
END_VAR

rRad := rDeg * PI / 180.0;
rSin := SIN(rRad);
```

### Numerical Algorithms

#### Polynomial Evaluation (Horner's Method)

A polynomial

$$p(x) = a_n x^n + a_{n-1} x^{n-1} + \dots + a_1 x + a_0$$

is evaluated with $n$ multiplications and $n$ additions using Horner's form:

$$p(x) = (\dots((a_n x + a_{n-1})x + a_{n-2})x + \dots + a_1)x + a_0$$

```iecst
FUNCTION F_Horner : REAL
VAR_INPUT
    aCoef  : ARRAY[0..5] OF REAL;   // aCoef[0] = a0 (constant term) ... aCoef[5] = a5
    rX     : REAL;
END_VAR
VAR
    i      : INT;
    rAcc   : REAL;
END_VAR

rAcc := aCoef[5];
FOR i := 4 TO 0 BY -1 DO
    rAcc := rAcc * rX + aCoef[i];
END_FOR;
F_Horner := rAcc;

END_FUNCTION
```

Polynomial curve fits for sensor linearization (thermocouples, flow sensors) commonly use this pattern.

#### Linear Interpolation With a Lookup Table

```iecst
FUNCTION F_Interp : REAL
VAR_INPUT
    rX    : REAL;
    aX    : ARRAY[0..9] OF REAL;    // strictly increasing
    aY    : ARRAY[0..9] OF REAL;
END_VAR
VAR
    i     : INT;
    iSeg  : INT;
END_VAR

IF rX <= aX[0] THEN
    F_Interp := aY[0];
ELSIF rX >= aX[9] THEN
    F_Interp := aY[9];
ELSE
    iSeg := 0;
    FOR i := 0 TO 8 DO
        IF rX >= aX[i] THEN
            iSeg := i;
        END_IF;
    END_FOR;
    F_Interp := aY[iSeg] + (rX - aX[iSeg]) * (aY[iSeg + 1] - aY[iSeg]) / (aX[iSeg + 1] - aX[iSeg]);
END_IF;

END_FUNCTION
```

$$y = y_i + (x - x_i)\,\frac{y_{i+1} - y_i}{x_{i+1} - x_i}, \quad x_i \le x < x_{i+1}$$

The function clamps at both ends (no extrapolation), which is usually the safe behavior for control inputs. The table must be validated at commissioning: strictly increasing $x$ values prevent division by zero.

#### Root Finding: Newton–Raphson With Iteration Cap

$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$$

Example: solve for $x$ where $f(x) = x^3 - c$ (cube root of $c$):

$$x_{n+1} = x_n - \frac{x_n^3 - c}{3x_n^2} = \frac{2x_n + c/x_n^2}{3}$$

```iecst
FUNCTION F_CubeRoot : REAL
VAR_INPUT
    rC : REAL;                         // assumed > 0
END_VAR
VAR
    rX    : REAL;
    iIter : INT;
END_VAR

IF rC <= 0.0 THEN
    F_CubeRoot := 0.0;
    RETURN;
END_IF;

rX := rC;                              // initial guess (positive)
iIter := 0;
REPEAT
    rX := (2.0 * rX + rC / (rX * rX)) / 3.0;
    iIter := iIter + 1;
UNTIL (ABS(rX * rX * rX - rC) <= 1.0E-6 * rC) OR (iIter >= 30)
END_REPEAT;

F_CubeRoot := rX;

END_FUNCTION
```

Always cap the iteration count. Guard the derivative (here $x_n \ne 0$, guaranteed by a positive guess and $c > 0$).

#### Numerical Integration and Differentiation

Discrete-time integration (rectangular and trapezoidal) with sample time $T_s$:

$$I_k = I_{k-1} + x_k \, T_s \qquad \text{(rectangular)}$$



$$I_k = I_{k-1} + \frac{x_k + x_{k-1}}{2}\, T_s \qquad \text{(trapezoidal)}$$

Backward-difference derivative:

$$\dot{x}_k \approx \frac{x_k - x_{k-1}}{T_s}$$

```iecst
FUNCTION_BLOCK FB_Integrator
VAR_INPUT
    rIn      : REAL;
    rTs      : REAL;        // sample time in seconds
    xReset   : BOOL;
    rResetTo : REAL;
END_VAR
VAR_OUTPUT
    rOut     : LREAL;
END_VAR
VAR
    rPrev    : REAL;
    xFirst   : BOOL := TRUE;
END_VAR

IF xReset THEN
    rOut   := REAL_TO_LREAL(rResetTo);
    xFirst := TRUE;
ELSE
    IF xFirst THEN
        rPrev  := rIn;
        xFirst := FALSE;
    END_IF;
    rOut  := rOut + REAL_TO_LREAL((rIn + rPrev) * 0.5 * rTs);
    rPrev := rIn;
END_IF;

END_FUNCTION_BLOCK
```

Use an `LREAL` accumulator to reduce round-off in long-running integrals such as flow totalizers. Pass a *measured or known* $T_s$, since assuming the nominal task period can introduce error when scan time jitters. The current scan interval can often be read from platform-specific system data.

#### Discrete Filters

**First-order low-pass (exponential filter):**

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    rIn : REAL;
    rTs : REAL;
    rTf : REAL;          // filter time constant, seconds
END_VAR
VAR_OUTPUT
    rOut : REAL;
END_VAR
VAR
    xInit : BOOL := TRUE;
    rAlpha : REAL;
END_VAR

IF xInit THEN
    rOut  := rIn;
    xInit := FALSE;
END_IF;
rAlpha := rTs / (rTf + rTs);
rOut   := rOut + rAlpha * (rIn - rOut);

END_FUNCTION_BLOCK
```

**Moving average over $N$ samples:**

$$\bar{x}_k = \frac{1}{N}\sum_{j=0}^{N-1} x_{k-j}$$

An efficient running form updates a sum by adding the newest sample and subtracting the oldest, avoiding a loop over the whole window (beware slow drift from floating-point round-off; recompute the sum periodically or use `LREAL`).

```iecst
FUNCTION_BLOCK FB_MovAvg
VAR_INPUT
    rIn : REAL;
END_VAR
VAR_OUTPUT
    rAvg : REAL;
END_VAR
VAR
    aBuf   : ARRAY[0..9] OF REAL;
    iHead  : INT := 0;
    iCount : INT := 0;
    rSum   : LREAL := 0.0;
END_VAR

IF iCount = 10 THEN
    rSum := rSum - REAL_TO_LREAL(aBuf[iHead]);     // remove oldest
ELSE
    iCount := iCount + 1;
END_IF;

aBuf[iHead] := rIn;
rSum   := rSum + REAL_TO_LREAL(rIn);
iHead  := (iHead + 1) MOD 10;
rAvg   := LREAL_TO_REAL(rSum / INT_TO_LREAL(iCount));

END_FUNCTION_BLOCK
```

**Median filter (spike rejection):** sort a small window and select the middle value. Median filters reject isolated spikes better than averages.

```iecst
FUNCTION F_Median5 : REAL
VAR_INPUT
    aIn : ARRAY[0..4] OF REAL;
END_VAR
VAR
    aTmp : ARRAY[0..4] OF REAL;
    i, j : INT;
    rSwap : REAL;
END_VAR

aTmp := aIn;
// insertion sort (small fixed size)
FOR i := 1 TO 4 DO
    rSwap := aTmp[i];
    j := i - 1;
    WHILE (j >= 0) DO
        IF aTmp[j] > rSwap THEN
            aTmp[j + 1] := aTmp[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF;
    END_WHILE;
    aTmp[j + 1] := rSwap;
END_FOR;

F_Median5 := aTmp[2];

END_FUNCTION
```

The `WHILE` loop is bounded by the array size, so its worst case is known.

### Statistical Processing

#### Mean, Variance, and Standard Deviation

For $N$ samples $x_i$:

$$\mu = \frac{1}{N}\sum_{i=1}^{N} x_i, \qquad s^2 = \frac{1}{N-1}\sum_{i=1}^{N} (x_i - \mu)^2, \qquad s = \sqrt{s^2}$$

```iecst
FUNCTION F_StdDev : REAL
VAR_INPUT
    aData : ARRAY[0..49] OF REAL;
    iN    : INT;                    // number of valid samples, 2..50
END_VAR
VAR
    i     : INT;
    rMean : LREAL;
    rSumSq: LREAL;
    rD    : LREAL;
END_VAR

IF iN < 2 THEN
    F_StdDev := 0.0;
    RETURN;
END_IF;

rMean := 0.0;
FOR i := 0 TO iN - 1 DO
    rMean := rMean + REAL_TO_LREAL(aData[i]);
END_FOR;
rMean := rMean / INT_TO_LREAL(iN);

rSumSq := 0.0;
FOR i := 0 TO iN - 1 DO
    rD     := REAL_TO_LREAL(aData[i]) - rMean;
    rSumSq := rSumSq + rD * rD;
END_FOR;

F_StdDev := LREAL_TO_REAL(SQRT(rSumSq / INT_TO_LREAL(iN - 1)));

END_FUNCTION
```

The two-pass method (mean first, then squared deviations) is numerically more stable than the one-pass formula $\sum x^2 - N\mu^2$, which can suffer catastrophic cancellation when the mean is large relative to the spread.

#### Running Statistics (Welford's Algorithm)

Welford's online algorithm updates the mean and the sum of squared deviations $M_2$ per sample without storing the window:

$$\delta = x_k - \mu_{k-1}, \quad \mu_k = \mu_{k-1} + \frac{\delta}{k}, \quad M_{2,k} = M_{2,k-1} + \delta\,(x_k - \mu_k)$$



$$s^2_k = \frac{M_{2,k}}{k - 1}$$

```iecst
FUNCTION_BLOCK FB_RunStats
VAR_INPUT
    rIn    : REAL;
    xReset : BOOL;
END_VAR
VAR_OUTPUT
    rMean  : LREAL;
    rStdDev: LREAL;
    diCount: DINT;
END_VAR
VAR
    rM2    : LREAL;
    rDelta : LREAL;
END_VAR

IF xReset THEN
    rMean := 0.0; rM2 := 0.0; diCount := 0; rStdDev := 0.0;
ELSE
    diCount := diCount + 1;
    rDelta  := REAL_TO_LREAL(rIn) - rMean;
    rMean   := rMean + rDelta / DINT_TO_LREAL(diCount);
    rM2     := rM2 + rDelta * (REAL_TO_LREAL(rIn) - rMean);
    IF diCount > 1 THEN
        rStdDev := SQRT(rM2 / DINT_TO_LREAL(diCount - 1));
    END_IF;
END_IF;

END_FUNCTION_BLOCK
```

This form is well suited to quality monitoring and process-capability calculations on controllers with limited memory. Call it once per new sample (for example on a trigger), not on every scan unless one sample per scan is intended.

#### Min, Max, and Range Tracking

```iecst
IF rIn > rMax THEN rMax := rIn; END_IF;
IF rIn < rMin THEN rMin := rIn; END_IF;
rRange := rMax - rMin;
```

#### Linear Regression (Least Squares)

For a line $y = m x + b$ fitted to $N$ points:

$$m = \frac{N\sum x_i y_i - \sum x_i \sum y_i}{N\sum x_i^2 - \left(\sum x_i\right)^2}, \qquad b = \frac{\sum y_i - m\sum x_i}{N}$$

```iecst
FUNCTION F_LinFit : BOOL          // returns FALSE if the fit is degenerate
VAR_INPUT
    aX, aY : ARRAY[0..19] OF REAL;
    iN     : INT;
END_VAR
VAR_OUTPUT
    rSlope, rIntercept : REAL;
END_VAR
VAR
    i : INT;
    Sx, Sy, Sxx, Sxy, Den : LREAL;
END_VAR

Sx := 0.0; Sy := 0.0; Sxx := 0.0; Sxy := 0.0;
FOR i := 0 TO iN - 1 DO
    Sx  := Sx  + REAL_TO_LREAL(aX[i]);
    Sy  := Sy  + REAL_TO_LREAL(aY[i]);
    Sxx := Sxx + REAL_TO_LREAL(aX[i]) * REAL_TO_LREAL(aX[i]);
    Sxy := Sxy + REAL_TO_LREAL(aX[i]) * REAL_TO_LREAL(aY[i]);
END_FOR;

Den := INT_TO_LREAL(iN) * Sxx - Sx * Sx;
IF ABS(Den) < 1.0E-12 THEN
    F_LinFit := FALSE;
ELSE
    rSlope     := LREAL_TO_REAL((INT_TO_LREAL(iN) * Sxy - Sx * Sy) / Den);
    rIntercept := LREAL_TO_REAL((Sy - REAL_TO_LREAL(rSlope) * Sx) / INT_TO_LREAL(iN));
    F_LinFit := TRUE;
END_IF;

END_FUNCTION
```

Use cases include calibration curves, drift estimation, and predictive maintenance trend slopes. Note that on platforms where functions cannot have `VAR_OUTPUT`, implement this as a function block instead. [Unverified: function output support varies.]

### Data Processing: Arrays and Tables

#### Sorting a Small Array (Bubble Sort)

```iecst
VAR
    aData : ARRAY[0..9] OF REAL;
    i, j  : INT;
    rTmp  : REAL;
END_VAR

FOR i := 0 TO 8 DO
    FOR j := 0 TO 8 - i DO
        IF aData[j] > aData[j + 1] THEN
            rTmp        := aData[j];
            aData[j]    := aData[j + 1];
            aData[j+1]  := rTmp;
        END_IF;
    END_FOR;
END_FOR;
```

Worst-case comparisons scale as $O(n^2)$; for larger arrays use a slicing scheme across scans or a more efficient algorithm on a small fixed size.

$$C_{bubble}(n) = \frac{n(n-1)}{2}$$

For $n = 10$ that is 45 comparisons per full sort.

#### Searching

Linear search is $O(n)$. Binary search is $O(\log_2 n)$ but requires sorted data:

```iecst
FUNCTION F_BinSearch : INT       // returns index or -1
VAR_INPUT
    aSorted : ARRAY[0..99] OF REAL;
    rKey    : REAL;
END_VAR
VAR
    iLo, iHi, iMid, iGuard : INT;
END_VAR

iLo := 0; iHi := 99; iGuard := 0;
F_BinSearch := -1;

WHILE (iLo <= iHi) AND (iGuard < 16) DO       // log2(100) ≈ 7, cap generously
    iMid := (iLo + iHi) / 2;
    IF aSorted[iMid] = rKey THEN
        F_BinSearch := iMid;
        EXIT;
    ELSIF aSorted[iMid] < rKey THEN
        iLo := iMid + 1;
    ELSE
        iHi := iMid - 1;
    END_IF;
    iGuard := iGuard + 1;
END_WHILE;

END_FUNCTION
```

The iteration guard bounds worst-case time even if the input array is not actually sorted. For `REAL` keys, use an approximate match (tolerance) rather than `=` when values come from measurements.

#### Matrix Operations

```iecst
// C = A * B for 3x3 matrices
VAR
    A, B, C : ARRAY[0..2, 0..2] OF REAL;
    i, j, k : INT;
END_VAR

FOR i := 0 TO 2 DO
    FOR j := 0 TO 2 DO
        C[i, j] := 0.0;
        FOR k := 0 TO 2 DO
            C[i, j] := C[i, j] + A[i, k] * B[k, j];
        END_FOR;
    END_FOR;
END_FOR;
```

$$C_{ij} = \sum_{k=0}^{2} A_{ik}\,B_{kj}$$

The triple loop costs $n^3$ multiply-adds ($27$ for $n = 3$). Keep matrices small on PLCs, and consider whether the calculation belongs on a PC, edge device, or motion controller.

#### Ring Buffers for Data Logging

A circular buffer stores the most recent $N$ values without shifting data:

```iecst
VAR
    aLog    : ARRAY[0..99] OF REAL;
    iHead   : INT := 0;            // next write position
    iCount  : INT := 0;
END_VAR

// Write
aLog[iHead] := rNewValue;
iHead := (iHead + 1) MOD 100;
IF iCount < 100 THEN iCount := iCount + 1; END_IF;

// Read the k-th most recent value (k = 0 is newest)
iIdx := (iHead - 1 - k + 100) MOD 100;
rValue := aLog[iIdx];
```

The `+ 100` inside the modulo prevents a negative left operand, whose `MOD` result is implementation-dependent.

### Bit, Byte, and Binary Data Processing

#### Bit Manipulation

```iecst
VAR
    dwFlags : DWORD;
END_VAR

dwFlags := dwFlags OR SHL(DWORD#1, 5);              // set bit 5
dwFlags := dwFlags AND NOT SHL(DWORD#1, 5);         // clear bit 5
xBit5   := (dwFlags AND SHL(DWORD#1, 5)) <> 0;      // test bit 5
dwFlags := dwFlags XOR SHL(DWORD#1, 5);             // toggle bit 5
```

#### Packing and Unpacking Bytes

```iecst
// Combine two bytes into a WORD (big-endian: high byte first)
wValue := SHL(BYTE_TO_WORD(bHigh), 8) OR BYTE_TO_WORD(bLow);

// Split a WORD
bHigh := WORD_TO_BYTE(SHR(wValue, 8));
bLow  := WORD_TO_BYTE(wValue AND 16#00FF);
```

Byte order matters when exchanging data with drives, meters, and networks. Modbus registers are 16-bit big-endian words, whereas multi-register 32-bit values (for example IEEE 754 floats) may use different word orders per device. Consult the device documentation. [Unverified: word order differs among vendors.]

#### Reinterpreting a 32-bit Float From Two Registers

Reinterpretation methods (`MEMCPY`, pointers, unions, or vendor conversion functions such as `DWORD_AS_REAL`) are platform-specific:

```iecst
// CODESYS-style example; other platforms use different mechanisms
dwRaw := SHL(WORD_TO_DWORD(wRegHigh), 16) OR WORD_TO_DWORD(wRegLow);
rValue := DWORD_TO_REAL_BITS(dwRaw);   // hypothetical name: use the vendor's bit-level conversion function
```

Do not use `DWORD_TO_REAL` for this purpose: that function converts the *numeric value* of the integer, not the bit pattern.

#### CRC and Checksum Calculation

An XOR checksum is the simplest:

$$\text{LRC} = \bigoplus_{i} b_i$$

A CRC-16 (Modbus RTU, polynomial `16#A001` reflected) implementation:

```iecst
FUNCTION F_CRC16Modbus : WORD
VAR_INPUT
    aBytes : ARRAY[0..255] OF BYTE;
    iLen   : INT;
END_VAR
VAR
    i, b   : INT;
    wCrc   : WORD := 16#FFFF;
END_VAR

wCrc := 16#FFFF;
FOR i := 0 TO iLen - 1 DO
    wCrc := wCrc XOR BYTE_TO_WORD(aBytes[i]);
    FOR b := 1 TO 8 DO
        IF (wCrc AND 16#0001) <> 0 THEN
            wCrc := SHR(wCrc, 1) XOR 16#A001;
        ELSE
            wCrc := SHR(wCrc, 1);
        END_IF;
    END_FOR;
END_FOR;

F_CRC16Modbus := wCrc;

END_FUNCTION
```

The cost is $8 \cdot L$ inner iterations for a frame of $L$ bytes, so bound `iLen`. Many controllers provide a built-in CRC instruction or library function, which is generally faster and preferable.

### String and Text Data Processing

Standard string functions include `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, and `FIND`. Numeric-to-string conversions (`INT_TO_STRING`, `REAL_TO_STRING`) format numbers, but the resulting format (decimal places, exponent form, locale) is vendor-dependent.

#### Parsing a Delimited Record

```iecst
FUNCTION_BLOCK FB_ParseCSV
VAR_INPUT
    sLine : STRING[100];              // e.g. '12.5;340;OK'
END_VAR
VAR_OUTPUT
    aField : ARRAY[0..3] OF STRING[30];
    iFields : INT;
END_VAR
VAR
    sWork  : STRING[100];
    iPos   : INT;
    iGuard : INT;
END_VAR

sWork   := sLine;
iFields := 0;
iGuard  := 0;

WHILE (LEN(sWork) > 0) AND (iFields < 4) AND (iGuard < 10) DO
    iPos := FIND(sWork, ';');
    IF iPos = 0 THEN
        aField[iFields] := sWork;
        sWork := '';
    ELSE
        aField[iFields] := LEFT(sWork, iPos - 1);
        sWork := DELETE(sWork, iPos, 1);                  // remove delimiter
        sWork := RIGHT(sWork, LEN(sWork) - (iPos - 1));   // drop the extracted field
    END_IF;
    iFields := iFields + 1;
    iGuard  := iGuard + 1;
END_WHILE;

END_FUNCTION_BLOCK
```

`FIND` returns 0 when the substring is absent and the 1-based position otherwise (standard behavior). Argument order of `DELETE`, `INSERT`, and `REPLACE` follows the standard, but vendor implementations vary. [Unverified: verify each string function's signature on the target platform.] Fixed-size string declarations bound memory use.

#### Formatting Numeric Output

```iecst
sMsg := CONCAT('Temp=', REAL_TO_STRING(rTemp));
sMsg := CONCAT(sMsg, ' C');
```

The number of decimals in `REAL_TO_STRING` is not portable. To control formatting, scale to an integer and insert the decimal point manually:

```iecst
diScaled := REAL_TO_DINT(rTemp * 10.0);                    // one decimal place
sMsg     := CONCAT(DINT_TO_STRING(diScaled / 10), '.');
sMsg     := CONCAT(sMsg, DINT_TO_STRING(ABS(diScaled MOD 10)));
```

### Time and Date Arithmetic

```iecst
tElapsed := tNow - tStart;                                 // TIME - TIME = TIME
rSeconds := TIME_TO_REAL(tElapsed) / 1000.0;               // TIME_TO_REAL yields milliseconds on many platforms
dtLater  := dtNow + T#2h30m;                               // DATE_AND_TIME + TIME
tDiff    := dtEnd - dtStart;                               // DT - DT = TIME
```

The internal unit and range of `TIME` (commonly milliseconds in a 32-bit value, spanning roughly 49.7 days for an unsigned 32-bit count) differ by platform. [Unverified.] For long durations use a 64-bit tick counter or `LTIME` where supported.

Measuring the actual scan period for $T_s$ in filters and integrators:

$$T_s = t_k - t_{k-1}$$

### Fixed-Point Arithmetic

Fixed-point math represents fractional values as scaled integers, which avoids floating-point cost and non-determinism on CPUs without an FPU.

$$x_{fixed} = \text{round}(x \cdot 2^{F})$$

or with decimal scaling (for example, hundredths):

$$x_{scaled} = \text{round}(x \cdot 100)$$

```iecst
VAR
    diTempX100 : DINT;      // temperature in hundredths of a degree
    diGainX1000 : DINT := 1250;   // gain 1.250
    diResult   : DINT;
END_VAR

diResult := (diTempX100 * diGainX1000) / 1000;      // multiply first, then rescale
```

Use `LINT` for the intermediate product if `diTempX100 * diGainX1000` could exceed the `DINT` range ($\pm 2.147 \times 10^9$).

### Function Blocks Versus Functions for Computation

| Need | Use |
| --- | --- |
| Stateless calculation (scaling, conversion, CRC) | `FUNCTION` |
| Stateful calculation (filter, integrator, running statistics, ring buffer) | `FUNCTION_BLOCK` |
| Multiple outputs | `FUNCTION_BLOCK` (or function with `VAR_OUTPUT` where supported) |
| Large arrays passed without copying | `VAR_IN_OUT` |

Passing large arrays by value into a function copies them each call. Use `VAR_IN_OUT` to pass by reference and avoid the copy overhead.

```iecst
FUNCTION_BLOCK FB_ArrayStats
VAR_IN_OUT
    aData : ARRAY[0..99] OF REAL;      // referenced, not copied
END_VAR
VAR_OUTPUT
    rMean, rMin, rMax : REAL;
END_VAR
VAR
    i    : INT;
    rSum : LREAL;
END_VAR

rSum := 0.0; rMin := aData[0]; rMax := aData[0];
FOR i := 0 TO 99 DO
    rSum := rSum + REAL_TO_LREAL(aData[i]);
    IF aData[i] < rMin THEN rMin := aData[i]; END_IF;
    IF aData[i] > rMax THEN rMax := aData[i]; END_IF;
END_FOR;
rMean := LREAL_TO_REAL(rSum / 100.0);

END_FUNCTION_BLOCK
```

### Scan-Time Management for Heavy Computation

Heavy computations should be either fast enough to fit within the scan or distributed.

#### Estimating Cost

$$T_{compute} \approx N_{ops} \cdot t_{op}$$

Estimate operation counts (for example, $n^3$ for a matrix multiply, $n^2$ for bubble sort) and compare with the available time budget. Measure on the target CPU, since per-instruction time varies widely. [Inference: no universal per-operation figures apply; measure on the controller.]

#### Strategies

| Strategy | Description |
| --- | --- |
| Slicing | Process a fixed number of elements per scan using a retained index |
| Lower-priority task | Run non-critical math in a slower or lower-priority cyclic task |
| Event/trigger execution | Compute only when new data arrives, not every scan |
| Precomputation | Use lookup tables instead of computing transcendental functions online |
| Move offline | Perform very heavy analytics on an edge device, PC, or cloud service and pass only results to the PLC |

```mermaid
flowchart TD
    A[New computation requirement] --> B{Estimated worst-case time fits scan budget?}
    B -->|Yes| C[Implement directly in ST with bounded loops]
    B -->|No| D{Result needed every scan?}
    D -->|No| E[Slice across scans or trigger on demand]
    D -->|Yes| F{Can a lookup table or approximation replace it?}
    F -->|Yes| G[Precompute table and interpolate]
    F -->|No| H[Move to faster task, dedicated CPU, or edge device]
    C --> I[Validate on simulator and measure scan time]
    E --> I
    G --> I
    H --> I
```

### Worked Example: Flow Totalizer With Filtering, Scaling, and Statistics

**Requirement:** Read a 4–20 mA flow signal, scale it to m³/h, filter noise, integrate to a volume total in m³, and track short-term mean and standard deviation for diagnostics.

```iecst
PROGRAM PRG_FlowCalc
VAR
    iRaw      : INT;                     // analog input count
    rFlowRaw  : REAL;                    // scaled, m3/h
    rFlowFilt : REAL;                    // filtered, m3/h
    rTs       : REAL := 0.1;             // task period in seconds (assumed fixed 100 ms task)
    fbLP      : FB_LowPass;
    fbInt     : FB_Integrator;
    fbStat    : FB_RunStats;
    lrVolume  : LREAL;                   // m3
    xBad      : BOOL;
END_VAR

// 1. Validate and scale (4-20 mA over 0..27648 counts, range 0..500 m3/h)
xBad := (iRaw < -500) OR (iRaw > 28500);        // out-of-range: wire break / over-range
IF NOT xBad THEN
    rFlowRaw := F_Scale(INT_TO_REAL(iRaw), 0.0, 27648.0, 0.0, 500.0);
END_IF;

// 2. Filter (time constant 1.0 s)
fbLP(rIn := rFlowRaw, rTs := rTs, rTf := 1.0);
rFlowFilt := fbLP.rOut;

// 3. Integrate: m3/h * s / 3600 = m3
fbInt(rIn := rFlowFilt / 3600.0, rTs := rTs, xReset := FALSE, rResetTo := 0.0);
lrVolume := fbInt.rOut;

// 4. Running statistics on filtered flow
fbStat(rIn := rFlowFilt, xReset := FALSE);

END_PROGRAM
```

The volume is computed as

$$V(t) = \int_0^t \frac{Q(\tau)}{3600}\,d\tau \quad [\text{m}^3], \qquad Q \text{ in m}^3/\text{h}$$

**Example numeric check:** a constant flow of 360 m³/h for 10 s contributes $360/3600 \cdot 10 = 1.0$ m³.

**Key Points of this design**

- Range validation precedes scaling so a broken wire does not create a plausible-looking value. Production code should also define what happens to the filter and integrator during a fault (hold, zero, or flag).
- The integrator accumulates in `LREAL` to avoid the `REAL` absorption problem at large totals.
- Each function block instance is called once per scan.
- The assumed $T_s$ must match the actual task period. If the task can overrun or jitter, use a measured value.
- Totalizer values that must survive power loss should be stored in retentive or persistent variables, subject to platform rules.

### Common Errors and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| `REAL` accumulator for long-term totals | Increments lost when total is large | Use `LREAL` or scaled integers |
| Integer division before multiplication | Loss of resolution | Multiply first, in a wider type |
| 16-bit overflow in intermediate products | Wrong or faulting results | Convert to `DINT`/`LINT` before multiplying |
| Comparing `REAL` values with `=` | False negatives | Absolute or relative tolerance |
| `SQRT`/`LN`/`ASIN` domain violations | NaN or fault | Validate inputs |
| Division by a computed value that can be zero | Fault or infinity | Guard denominators |
| NaN propagating through filters | Locked-up outputs | Detect and reject bad inputs; reset filters |
| Assuming task period equals `rTs` | Filter/integrator scaling errors | Measure scan interval or verify fixed cycle |
| Unbounded iterative algorithms | Watchdog fault | Iteration caps and convergence fault flags |
| Large arrays passed by value | Extra copying, scan-time growth | `VAR_IN_OUT` |
| Nested loops with large bounds | Multiplicative scan-time growth | Slice or relocate computation |
| Byte/word order mismatch with devices | Garbled values | Confirm order from device documentation |
| `DWORD_TO_REAL` used for bit reinterpretation | Wrong value (numeric conversion instead) | Use the platform's bit-level reinterpretation |
| Formatting with `REAL_TO_STRING` assumed portable | Inconsistent decimals across platforms | Scale to integers and format manually |
| Using `MOD` on negative operands | Implementation-dependent sign | Add an offset to keep operands non-negative |
| Uninitialized filter/integrator state at startup | Output spikes | Use first-scan initialization flags |
| Function calls with side effects inside expressions | Order-dependent results | Compute into temporaries first |

### Best Practices

1. **Choose numeric types deliberately.** `LREAL` for accumulation and integration, `DINT`/`LINT` for scaled counts, and `REAL` for routine values.
2. **Validate inputs** for range, NaN, and bad quality before computing.
3. **Guard every divisor and domain-limited function.**
4. **Cap all iterative and data-dependent loops.**
5. **Encapsulate algorithms** in documented functions and function blocks with units in the names (`rFlow_m3h`).
6. **Pass large arrays by reference** with `VAR_IN_OUT`.
7. **Initialize state on the first scan** (filters, integrators, buffers), and define behavior after resets and power cycles.
8. **Know your sample time.** Use a fixed cyclic task, and pass the correct $T_s$.
9. **Prefer built-in or vendor library instructions** (CRC, sorting, statistics, PID) when available, because they are typically optimized and tested. Verify their semantics.
10. **Budget scan time.** Estimate worst-case cost, measure on the target, and slice or relocate heavy jobs.
11. **Unit test algorithms** with known inputs and expected outputs in a simulator, including edge cases: zero, negative, maximum, NaN, empty and full buffers.
12. **Document assumptions**: units, ranges, sample time, endianness, rounding rules, and platform-specific behavior.
13. **Keep safety functions simple and deterministic.** Complex numeric processing generally does not belong in a safety controller's logic.

### Verification Checklist

| Test | Purpose |
| --- | --- |
| Known-answer test vectors (for example CRC of a reference frame, statistics of a known data set) | Algorithm correctness |
| Boundary inputs (zero, min, max, out-of-range) | Robustness |
| Long-duration run | Totalizer drift, precision loss, timer overflow |
| Worst-case scan-time measurement | Watchdog margin |
| Power-cycle test | Retentive variable behavior |
| Fault injection (wire break, NaN, stale data) | Fail-safe handling |
| Comparison with offline reference (PC/Python/spreadsheet) | Numerical agreement |

### SVG: Data Processing Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200" width="700" height="200" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">ST Data Processing Pipeline (svg_diagram)</text>
<rect x="15" y="70" width="100" height="55" fill="#fef3c7" stroke="#b45309" />
<text x="65" y="93" text-anchor="middle">Raw Input</text>
<text x="65" y="110" text-anchor="middle">counts</text>
<rect x="145" y="70" width="100" height="55" fill="#fce7f3" stroke="#be185d" />
<text x="195" y="93" text-anchor="middle">Validate</text>
<text x="195" y="110" text-anchor="middle">range, NaN</text>
<rect x="275" y="70" width="100" height="55" fill="#e8f0fe" stroke="#1a56db" />
<text x="325" y="93" text-anchor="middle">Scale</text>
<text x="325" y="110" text-anchor="middle">engineering</text>
<rect x="405" y="70" width="100" height="55" fill="#dcfce7" stroke="#15803d" />
<text x="455" y="93" text-anchor="middle">Filter /</text>
<text x="455" y="110" text-anchor="middle">Integrate</text>
<rect x="535" y="70" width="100" height="55" fill="#f3f4f6" stroke="#374151" />
<text x="585" y="93" text-anchor="middle">Statistics</text>
<text x="585" y="110" text-anchor="middle">Log / Output</text>
<line x1="115" y1="97" x2="145" y2="97" stroke="#111" marker-end="url(#pp)" />
<line x1="245" y1="97" x2="275" y2="97" stroke="#111" marker-end="url(#pp)" />
<line x1="375" y1="97" x2="405" y2="97" stroke="#111" marker-end="url(#pp)" />
<line x1="505" y1="97" x2="535" y2="97" stroke="#111" marker-end="url(#pp)" />
<text x="350" y="165" text-anchor="middle" font-size="11">Each stage: bounded loops, guarded math, one call per scan per instance</text>
</svg>

### Conclusion

Structured Text is the natural PLC language for complex mathematics and data processing because it expresses formulas, loops, arrays, and string operations concisely. Reliable use requires PLC-specific discipline: selecting numeric types to control precision and overflow, validating inputs and guarding domain limits, capping iterative algorithms, keeping computation within the scan-time budget (or distributing it across scans), and packaging algorithms as testable functions and function blocks. Classical building blocks such as scaling, Horner polynomial evaluation, interpolation tables, discrete filters, numerical integration, running statistics (Welford), sorting and searching, ring buffers, bit and byte manipulation, CRC, and string parsing cover most industrial needs. Platform-specific behavior, including math-function edge cases, type-conversion rounding, string-function signatures, byte and word order, and execution speed, must be verified against the target controller's documentation and confirmed by testing.

### Related Topics

- Structured Text syntax fundamentals
- Loop constructs: `FOR`, `WHILE`, and `REPEAT`
- Expressions, operators, and assignment statements
- Floating-point representation and numerical robustness
- Digital filtering and signal conditioning in PLCs
- PID algorithm implementation and tuning
- Data logging, recipe handling, and ring buffers
- Communication data handling: Modbus registers, endianness, and CRC
- String handling and text parsing in PLC programs
- Fixed-point arithmetic for controllers without an FPU
- Scan-time analysis, task configuration, and watchdog management
- Unit testing and simulation of numerical PLC code