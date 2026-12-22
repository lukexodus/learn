## Fuzz Testing


**Fuzz testing (fuzzing)** is an automated testing technique that feeds a program large numbers of invalid, unexpected, malformed, or random inputs and watches for abnormal behavior such as crashes, hangs, memory-safety violations, assertion failures, or broken invariants. The technique was named in 1988 by Barton Miller and colleagues at the University of Wisconsin, who found that random input crashed a large fraction of the Unix utilities they tried. Modern fuzzers are rarely purely random. **Coverage-guided fuzzers** such as AFL++, libFuzzer, and honggfuzz instrument the target, observe which code paths each input reaches, and evolve inputs that reach new code.

In robotics and automation, fuzzing matters because robots are systems that parse untrusted or noisy data from many sources: network protocols, serial and CAN buses, sensor drivers, map and model files, configuration files, operator commands, and inter-process messages. A parser defect in a motion controller can mean memory corruption, a stalled control loop, or an unsafe actuator command, not just a crashed process.

### Definitions and Terminology

- **Fuzzer**: a tool that generates, mutates, and executes inputs against a target.
- **Target (system under test)**: the program, library, or function being fuzzed.
- **Fuzz harness (fuzz target)**: the small piece of glue code that receives fuzzer-provided bytes and passes them to the code under test.
- **Seed corpus**: a set of valid or interesting initial inputs from which the fuzzer starts mutating.
- **Corpus**: the evolving set of inputs the fuzzer retains because each reached new coverage.
- **Mutation-based fuzzing**: new inputs are produced by modifying existing ones (bit flips, byte substitutions, insertions, deletions, splicing).
- **Generation-based fuzzing**: inputs are built from a model of the format (a grammar, schema, or protocol description).
- **Black-box / grey-box / white-box fuzzing**: no knowledge of the internals; lightweight instrumentation feedback such as coverage; or heavy program analysis such as symbolic execution.
- **Coverage-guided fuzzing (CGF)**: a grey-box approach that keeps inputs that reach new code coverage.
- **Edge coverage**: coverage measured as transitions between basic blocks, which is more informative than line coverage.
- **Oracle**: the mechanism that decides whether a run is a failure. In fuzzing, it is usually a crash, a sanitizer report, a timeout, or an assertion.
- **Sanitizer**: a compiler-inserted runtime checker (AddressSanitizer, UndefinedBehaviorSanitizer, and others) that turns silent memory or undefined-behavior errors into detectable failures.
- **Dictionary**: a list of tokens (magic numbers, keywords) that the fuzzer splices into inputs.
- **Structure-aware fuzzing**: fuzzing that preserves the input's structure so inputs get past parsers and checksums and reach deeper logic.
- **Crash triage**: reproducing, minimizing, deduplicating, and root-causing fuzzer-found failures.
- **Differential fuzzing**: running the same input through two implementations and flagging disagreement.
- **Executions per second (exec/s)**: the fuzzer's throughput, a primary driver of effectiveness.

### The Fuzzing Loop

```mermaid
flowchart TD
    A["Seed corpus"] --> B["Select an input from the corpus"]
    B --> C["Mutate input"]
    C --> D["Execute target via harness"]
    D --> E{"Abnormal behavior? crash, sanitizer report, timeout, assertion"}
    E -->|yes| F["Save crashing input as a finding"]
    E -->|no| G{"New coverage reached?"}
    G -->|yes| H["Add input to corpus"]
    G -->|no| I["Discard input"]
    H --> B
    I --> B
    F --> J["Triage: reproduce, minimize, deduplicate, fix"]
    J --> K["Add fixed input to regression corpus"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" role="img" aria-label="Coverage-guided fuzzing feedback loop">
<rect width="700" height="260" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Coverage-Guided Fuzzing Feedback Loop (svg_diagram)</text>
<rect x="30" y="90" width="120" height="60" rx="6" fill="#cfe8ff" stroke="#1f6feb" stroke-width="2" />
<text x="90" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Corpus</text>
<text x="90" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">seeds + kept inputs</text>
<rect x="210" y="90" width="120" height="60" rx="6" fill="#ffe9c7" stroke="#d9730d" stroke-width="2" />
<text x="270" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Mutator</text>
<text x="270" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">flip, splice, insert</text>
<rect x="390" y="90" width="120" height="60" rx="6" fill="#d9f2dc" stroke="#1a7f37" stroke-width="2" />
<text x="450" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Instrumented target</text>
<text x="450" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">+ sanitizers</text>
<rect x="570" y="40" width="110" height="50" rx="6" fill="#ffd9d9" stroke="#b42318" stroke-width="2" />
<text x="625" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Crash / finding</text>
<rect x="570" y="150" width="110" height="50" rx="6" fill="#e8e0ff" stroke="#6b4fd8" stroke-width="2" />
<text x="625" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Coverage map</text>
<text x="625" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">new edges?</text>
<line x1="150" y1="120" x2="210" y2="120" stroke="#222222" stroke-width="2" />
<line x1="330" y1="120" x2="390" y2="120" stroke="#222222" stroke-width="2" />
<line x1="510" y1="105" x2="570" y2="68" stroke="#222222" stroke-width="2" />
<line x1="510" y1="135" x2="570" y2="170" stroke="#222222" stroke-width="2" />
<polyline points="625,200 625,232 90,232 90,150" fill="none" stroke="#6b4fd8" stroke-width="2" stroke-dasharray="6 4" />
<text x="360" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">inputs that reach new coverage are added back to the corpus</text>
</svg>

**Key Points**

- The feedback loop is the key idea: coverage tells the fuzzer which mutations were productive, so it focuses effort on inputs that explore new behavior.
- Fuzzing is only as good as its **harness**, **oracle**, and **speed**. A harness that rejects everything at the first check explores nothing.
- A fuzzer does not know what "correct" means. It detects crashes and violated checks, so the quality of assertions and sanitizers determines what kinds of bugs it can reveal.

### Taxonomy of Fuzzing Approaches

```mermaid
flowchart TD
    F["Fuzzing"] --> A["By knowledge of target"]
    F --> B["By input production"]
    F --> C["By feedback"]
    A --> A1["Black-box"]
    A --> A2["Grey-box"]
    A --> A3["White-box"]
    B --> B1["Mutation-based"]
    B --> B2["Generation-based / grammar-based"]
    B --> B3["Structure-aware"]
    C --> C1["Undirected: coverage-guided"]
    C --> C2["Directed: toward specific code or states"]
    C --> C3["Stateful: protocol state feedback"]
```

| Dimension | Option | Description | Typical tools |
| --- | --- | --- | --- |
| Knowledge | Black-box | No instrumentation; inputs sent to a running system | Boofuzz, Radamsa, custom scripts |
| Knowledge | Grey-box | Compile-time or binary instrumentation for coverage feedback | AFL++, libFuzzer, honggfuzz |
| Knowledge | White-box | Symbolic or concolic execution solves path constraints | KLEE, SymCC (research and specialized use) |
| Input production | Mutation | Alters existing inputs; needs good seeds | AFL++, libFuzzer, Radamsa |
| Input production | Generation | Builds inputs from a format specification | Boofuzz, Peach-style models, Grammarinator |
| Input production | Structure-aware | Mutates a parsed or typed representation | libprotobuf-mutator, FuzzedDataProvider, custom mutators |
| Target scope | Library / function | In-process harness around a single API | libFuzzer, cargo-fuzz, Atheris, Jazzer |
| Target scope | Whole program | Fuzzes the executable's input channel | AFL++ (file or stdin), QEMU mode for binaries |
| Target scope | Network / protocol | Sends messages to a live service | Boofuzz, AFLNet |
| Target scope | Cyber-physical | Fuzzes sensor, command, and environment inputs in simulation | Research tools (see the robotics section) |

### How Coverage Guidance Works

#### Edge Coverage Instrumentation

Compilers insert code at each basic block so the runtime can record which control-flow *edges* were taken. AFL-style instrumentation updates a shared bitmap using a hash of the previous and current block identifiers:

$$\text{index} = (\text{cur\_loc} \oplus (\text{prev\_loc} \gg 1)) \bmod M$$

and then increments `map[index]`. The shift distinguishes the edge A→B from B→A and from loops on a single block. $M$ is the map size (AFL's classic default is 64 KiB, and AFL++ makes this configurable). Because distinct edges can collide on the same index, very large targets may need a bigger map. libFuzzer uses a different mechanism (SanitizerCoverage inline 8-bit counters, optionally with value profiling), but the principle is the same.

#### Why Feedback Beats Blind Randomness

Consider a parser that requires a 4-byte magic number before doing anything interesting. A blind random fuzzer has to guess all four bytes at once:

$$E_{\text{blind}} \approx 2^{8k} = 2^{32} \approx 4.3 \times 10^{9} \ \text{executions for } k=4$$

If the check is a sequence of byte-wise comparisons, a coverage-guided fuzzer can discover the bytes incrementally, because matching the first byte already reaches a new edge and gets saved to the corpus:

$$E_{\text{guided}} \approx k \cdot 2^{8} = 1024 \ \text{executions for } k=4$$

[Inference] This is an idealized estimate. It holds only when the comparison is compiled as separate byte-wise branches. A single 32-bit compare gives no partial feedback unless the fuzzer uses comparison-tracing features (libFuzzer's value profile and `-use_value_profile`, AFL++ `cmplog`, or compile-time comparison splitting such as laf-intel), and real speedups depend on the target.

#### Estimating Remaining Discovery Potential

Fuzzing campaigns have no natural end. A statistical estimator from the literature, based on the Good-Turing idea, approximates the probability that the *next* input reveals new coverage:

$$\hat{p}_{\text{new}} \approx \frac{N_1}{n}$$

where $n$ is the number of executions so far and $N_1$ is the number of coverage elements (for example, edges) that were observed in exactly one execution. A falling $\hat{p}_{\text{new}}$ indicates diminishing returns. This is a heuristic indicator, not a guarantee of absence of bugs, and its accuracy depends on modelling assumptions.

### Oracles and Sanitizers

A crash is a weak oracle. Many serious memory errors (out-of-bounds reads, use-after-free, signed overflow) do not crash a normal build. Compiling with sanitizers makes them observable.

| Sanitizer | Flag (Clang/GCC) | Detects | Notes |
| --- | --- | --- | --- |
| AddressSanitizer (ASan) | `-fsanitize=address` | Buffer overflows (heap, stack, global), use-after-free, double free, leaks (via LeakSanitizer) | Most common default for fuzzing; roughly 2x slowdown or more |
| UndefinedBehaviorSanitizer (UBSan) | `-fsanitize=undefined` | Signed overflow, invalid shifts, null dereference, misaligned access, and more | Often combined with ASan |
| MemorySanitizer (MSan) | `-fsanitize=memory` | Reads of uninitialized memory | Clang only; needs all dependencies instrumented; cannot be combined with ASan |
| ThreadSanitizer (TSan) | `-fsanitize=thread` | Data races | Cannot be combined with ASan; used for concurrent code |

Beyond memory errors, useful oracles for robotics code include:

| Oracle | Example |
| --- | --- |
| Assertions / contracts | `assert(std::isfinite(cmd.left))` |
| Invariants | Output wheel speed never exceeds the hardware limit; battery state stays in [0, 1] |
| Round trip | `decode(encode(x)) == x`, or `encode(decode(bytes))` is stable for accepted inputs |
| Differential | Optimized implementation agrees with a simple reference |
| Timeouts | A parser that takes seconds on a 1 KB input signals algorithmic complexity problems that can starve a control loop |
| Resource limits | RSS limit catches unbounded allocation from attacker-controlled length fields |

Sanitizers add overhead and change timing, so a fuzzing build is a *different build* from the production build. Findings should be confirmed against the production configuration when behavior depends on optimization level or memory layout.

### Worked Example: Fuzzing a Frame Parser with libFuzzer

**libFuzzer** is an in-process, coverage-guided fuzzer built into LLVM/Clang. The harness exposes a single entry point, and the fuzzer calls it millions of times in one process, which is fast because it avoids process startup costs.

#### Code Under Test (with Deliberate Defects)

A simple serial frame: byte 0 is a magic value `0xAA`, byte 1 is a message type, byte 2 is the payload length, followed by the payload and a one-byte XOR checksum.

```cpp
// parser.hpp
#pragma once
#include <cstddef>
#include <cstdint>

struct Frame {
  uint8_t type;
  uint8_t length;
  uint8_t payload[32];
};

uint8_t xor_checksum(const uint8_t* p, size_t n);
bool parse_frame(const uint8_t* data, size_t size, Frame* out);
```

```cpp
// parser.cpp  (vulnerable version, for illustration only)
#include "parser.hpp"
#include <cstring>

uint8_t xor_checksum(const uint8_t* p, size_t n) {
  uint8_t sum = 0;
  for (size_t i = 0; i < n; ++i) sum ^= p[i];
  return sum;
}

bool parse_frame(const uint8_t* data, size_t size, Frame* out) {
  if (size < 4 || data[0] != 0xAA) return false;

  out->type = data[1];
  out->length = data[2];

  // DEFECT 1: length is attacker-controlled; no check against sizeof(out->payload)
  //           or against the number of bytes actually available.
  std::memcpy(out->payload, data + 3, out->length);

  // DEFECT 2: reads the checksum byte without verifying that it exists.
  const uint8_t expected = data[3 + out->length];
  return expected == xor_checksum(data + 1, 2 + out->length);
}
```

#### The Harness

```cpp
// fuzz_parser.cpp
#include "parser.hpp"
#include <cstddef>
#include <cstdint>

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
  Frame frame{};
  parse_frame(data, size, &frame);
  return 0;  // non-zero return values are reserved by libFuzzer
}
```

#### Build and Run

```bash
# Compile with libFuzzer, AddressSanitizer, and UBSan
clang++ -g -O1 -fno-omit-frame-pointer \
  -fsanitize=fuzzer,address,undefined \
  fuzz_parser.cpp parser.cpp -o fuzz_parser

# A single valid seed: magic, type=1, length=2, payload, checksum
mkdir -p corpus
printf '\xAA\x01\x02\x10\x20\x33' > corpus/seed_valid

# Fuzz for 60 seconds, limiting input size to 64 bytes
./fuzz_parser corpus/ -max_len=64 -max_total_time=60
```

The XOR checksum in the seed is computed as `0x01 ^ 0x02 ^ 0x10 ^ 0x20 = 0x33`. Exact flags can vary slightly between Clang versions, so check `./fuzz_parser -help=1` for the installed version.

**Output**

Illustrative output only; addresses, frame details, and counters vary by compiler version, platform, and run.

```text
INFO: Seed: 3141592653
INFO: Loaded 1 modules   (47 inline 8-bit counters)
INFO: seed corpus: files: 1 min: 6b max: 6b total: 6b rss: 31Mb
#2      INITED cov: 8 ft: 8 corp: 1/6b exec/s: 0 rss: 32Mb
=================================================================
==12345==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7ffc...
WRITE of size 255 at 0x7ffc... thread T0
    #0 0x... in __asan_memcpy
    #1 0x... in parse_frame(unsigned char const*, unsigned long, Frame*) parser.cpp:20
    #2 0x... in LLVMFuzzerTestOneInput fuzz_parser.cpp:7
...
artifact_prefix='./'; Test unit written to ./crash-0a1b2c3d...
```

The fuzzer saves the failing input in a file named `crash-<hash>`. Reproduce it deterministically by passing the file to the harness binary:

```bash
./fuzz_parser crash-0a1b2c3d
./fuzz_parser -minimize_crash=1 -runs=10000 crash-0a1b2c3d   # shrink the reproducer
```

#### Fix

The fix validates every length and offset **before** use:

```cpp
// parser.cpp  (hardened version)
bool parse_frame(const uint8_t* data, size_t size, Frame* out) {
  if (size < 4 || data[0] != 0xAA) return false;

  const uint8_t type = data[1];
  const uint8_t length = data[2];

  if (length > sizeof(out->payload)) return false;          // bound by destination
  if (size < static_cast<size_t>(3) + length + 1) return false;  // bound by available input

  if (data[3 + length] != xor_checksum(data + 1, 2 + length)) return false;

  out->type = type;
  out->length = length;
  std::memcpy(out->payload, data + 3, length);              // copy after validation
  return true;
}
```

Two rules summarized by this example: derive sizes from trusted bounds (destination capacity and bytes actually received), and validate before use rather than after.

### Handling Checksums, Magic Values, and Structure

Parsers that verify a checksum or CRC reject almost all mutated inputs, so the fuzzer cannot get past the check and the code behind it stays unexplored. Common solutions:

| Technique | Description | Trade-off |
| --- | --- | --- |
| Dictionary | Supply tokens such as magic bytes and valid type codes | Easy; helps magic values, not checksums |
| Fuzz-mode build switch | Skip the checksum under a macro such as `FUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION` | Simple; the skipped code is not tested, and the macro must never reach production |
| Custom mutator | Mutate, then recompute the checksum so inputs stay valid | Preserves checksum code in the test; needs format knowledge |
| Harness fix-up | Harness recomputes the checksum before calling the parser | Fast to write; inputs always pass the check, so invalid-checksum paths need separate tests |
| Structure-aware input | Fuzz fields (type, length, payload) instead of raw bytes | Best depth; harness builds the byte stream |
| Comparison tracing | cmplog, value profile, or laf-intel help satisfy multi-byte comparisons | Handles magic constants; not arbitrary computed checksums |

**Dictionary file** (libFuzzer and AFL++ share a similar format):

```text
# frame.dict
magic="\xAA"
type_velocity="\x01"
type_stop="\x02"
```

```bash
./fuzz_parser corpus/ -dict=frame.dict -max_total_time=60
```

**Custom mutator** that keeps frames structurally valid:

```cpp
// fuzz_parser_custom.cpp
#include "parser.hpp"
#include <cstddef>
#include <cstdint>

extern "C" size_t LLVMFuzzerMutate(uint8_t* data, size_t size, size_t max_size);

extern "C" size_t LLVMFuzzerCustomMutator(uint8_t* data, size_t size,
                                          size_t max_size, unsigned int seed) {
  (void)seed;
  size = LLVMFuzzerMutate(data, size, max_size);   // let libFuzzer mutate first
  if (size >= 4) {
    data[0] = 0xAA;                                 // restore magic
    const size_t len = data[2];
    if (3 + len < size) {
      data[3 + len] = xor_checksum(data + 1, 2 + len);  // repair checksum
    }
  }
  return size;
}

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
  Frame frame{};
  parse_frame(data, size, &frame);
  return 0;
}
```

Keeping one harness that always repairs the checksum and another that does not gives coverage of both the deep logic and the rejection path.

### Structure-Aware Fuzzing of Control Logic

Not every target parses bytes. Control and safety functions take typed values, and the interesting inputs are numeric extremes and special values. `FuzzedDataProvider` (shipped with LLVM) splits the fuzzer's byte stream into typed values.

#### Code Under Test

```cpp
// drive.hpp
#pragma once
#include <algorithm>
#include <cmath>

struct WheelSpeeds { double left; double right; };

// Converts linear (m/s) and angular (rad/s) velocity to wheel speeds (rad/s).
inline WheelSpeeds compute_wheel_speeds(double v, double w) {
  constexpr double kTrackM = 0.30;
  constexpr double kRadiusM = 0.05;
  constexpr double kLimit = 20.0;  // rad/s per wheel

  if (!std::isfinite(v) || !std::isfinite(w)) return {0.0, 0.0};

  double left = (v - w * kTrackM / 2.0) / kRadiusM;
  double right = (v + w * kTrackM / 2.0) / kRadiusM;

  const double peak = std::max(std::fabs(left), std::fabs(right));
  if (peak > kLimit) {
    const double scale = kLimit / peak;   // preserve turn curvature
    left *= scale;
    right *= scale;
  }
  return {left, right};
}
```

#### Harness with Safety Invariants

```cpp
// fuzz_drive.cpp
#include "drive.hpp"
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <fuzzer/FuzzedDataProvider.h>

static double bits_to_double(uint64_t bits) {
  double d;
  std::memcpy(&d, &bits, sizeof d);   // can produce NaN and infinity
  return d;
}

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
  FuzzedDataProvider fdp(data, size);
  const double v = bits_to_double(fdp.ConsumeIntegral<uint64_t>());
  const double w = bits_to_double(fdp.ConsumeIntegral<uint64_t>());

  const WheelSpeeds out = compute_wheel_speeds(v, w);

  // Safety invariants: output is always finite and within the hardware limit.
  if (!std::isfinite(out.left) || !std::isfinite(out.right)) std::abort();
  if (std::fabs(out.left) > 20.0 + 1e-9) std::abort();
  if (std::fabs(out.right) > 20.0 + 1e-9) std::abort();
  return 0;
}
```

Building raw bit patterns lets the harness reach NaN, infinity, subnormals, and huge magnitudes. `FuzzedDataProvider::ConsumeFloatingPoint<double>()` instead returns values within the finite range of the type, which is useful when infinities are not wanted.

**Output**

Illustrative; the exact reproducer differs between runs.

```text
==23456==ERROR: libFuzzer: deadly signal
    #0 0x... in abort
    #1 0x... in LLVMFuzzerTestOneInput fuzz_drive.cpp:21
...
artifact_prefix='./'; Test unit written to ./crash-7f8e9d...
```

#### Root Cause

A very large but finite input such as $v = 10^{308}$ is not caught by the `isfinite` check. Dividing by the wheel radius $0.05$ overflows to $+\infty$. The saturation step then computes $\text{scale} = 20/\infty = 0$, and $\infty \times 0$ evaluates to NaN under IEEE 754. A *finite* input has produced a NaN output that would propagate into the motor command. Example-based tests with realistic velocities would never find this.

#### Fix

Reject or clamp inputs to the physically meaningful range *before* arithmetic:

```cpp
inline WheelSpeeds compute_wheel_speeds(double v, double w) {
  constexpr double kMaxLinear = 5.0;    // m/s, platform limit
  constexpr double kMaxAngular = 10.0;  // rad/s, platform limit
  // ... other constants as before ...

  if (!std::isfinite(v) || !std::isfinite(w)) return {0.0, 0.0};
  v = std::clamp(v, -kMaxLinear, kMaxLinear);
  w = std::clamp(w, -kMaxAngular, kMaxAngular);
  // ... remainder unchanged ...
}
```

Whether to clamp or to reject out-of-range commands is a design decision that belongs in the specification. For a safety function, rejecting and entering a safe state is often preferable to silently altering a command.

### Fuzzing Python Code with Atheris

**Atheris** is a coverage-guided fuzzer for Python (and Python native extensions), built on libFuzzer.

```bash
pip install atheris
```

```python
# fuzz_decode.py
import sys

import atheris

with atheris.instrument_imports():
    # Hypothetical project module that decodes a binary telemetry message.
    from robot_core.codec import decode_telemetry, encode_telemetry


def test_one_input(data: bytes) -> None:
    try:
        message = decode_telemetry(data)
    except ValueError:
        return  # expected rejection of malformed input; not a bug

    # Round-trip oracle: anything accepted must re-encode and decode identically.
    assert decode_telemetry(encode_telemetry(message)) == message


atheris.Setup(sys.argv, test_one_input)
atheris.Fuzz()
```

```bash
python fuzz_decode.py corpus/ -max_total_time=60
```

The key design choice is the **expected-exception policy**. A well-behaved decoder must reject bad input with a documented exception type (here `ValueError`). Any other exception (`IndexError`, `struct.error`, `RecursionError`, `MemoryError`) is a finding because it shows the decoder does not validate its input.

### Fuzzing with AFL++

**AFL++** is a widely used community fork of American Fuzzy Lop that adds many mutation and scheduling improvements, persistent mode, `cmplog`, custom mutators, and QEMU/Unicorn modes for binary-only targets. It typically fuzzes a program through a file or standard input.

```cpp
// afl_main.cpp  (file-based driver; simplest integration)
#include "parser.hpp"
#include <cstdint>
#include <cstdio>
#include <vector>

int main(int argc, char** argv) {
  if (argc < 2) return 1;
  std::FILE* f = std::fopen(argv[1], "rb");
  if (!f) return 1;
  std::vector<uint8_t> buf(4096);
  const size_t n = std::fread(buf.data(), 1, buf.size(), f);
  std::fclose(f);
  Frame frame{};
  parse_frame(buf.data(), n, &frame);
  return 0;
}
```

```bash
# Instrumented build with sanitizers
AFL_USE_ASAN=1 afl-clang-fast++ -g -O2 afl_main.cpp parser.cpp -o parser_afl

# Seeds and output directories
mkdir -p in out
printf '\xAA\x01\x02\x10\x20\x33' > in/seed_valid

# Run the fuzzer (@@ is replaced with the path of each test file)
afl-fuzz -i in -o out -- ./parser_afl @@
```

| AFL++ feature | Purpose |
| --- | --- |
| Persistent mode | Runs many inputs per process to improve exec/s |
| `cmplog` (`-c`) | Learns comparison operands to solve multi-byte checks |
| Power schedules (`-p`) | Prioritize rare paths (for example `explore`, `fast`, `exploit`) |
| `afl-cmin` | Minimize a corpus while preserving total coverage |
| `afl-tmin` | Minimize a single input |
| Custom mutators | Plug in structure-aware mutation logic |
| Parallel mode | Main (`-M`) and secondary (`-S`) instances share findings |

Command-line options, tool names, and defaults change between releases, so consult the documentation of the installed version.

### Protocol and Network Fuzzing

Robots expose services over networks and buses. For stateful protocols, the fuzzer has to follow the protocol's state machine (connect, authenticate, then send commands), otherwise most inputs are rejected at the first message.

```mermaid
flowchart LR
    F["Protocol fuzzer"] -->|"malformed messages"| T["Target service in simulation or isolated test bench"]
    T -->|"responses, liveness"| F
    M["Monitor: process alive? heartbeat? logs? sanitizer output"] --> F
    T --> M
    F --> R["Recorded test cases for replay"]
```

#### Generation-Based Protocol Fuzzing with Boofuzz

**Boofuzz** is a Python network protocol fuzzing framework that mutates fields of a described message and monitors the target.

```python
# fuzz_command_service.py  (sketch; API details vary between boofuzz versions)
from boofuzz import (
    Session, Target, TCPSocketConnection,
    s_initialize, s_static, s_byte, s_size, s_block_start, s_block_end, s_string, s_get,
)

session = Session(
    target=Target(connection=TCPSocketConnection("127.0.0.1", 9000)),  # local test instance only
    sleep_time=0.01,
)

s_initialize("velocity_command")
s_static(b"\xAA", name="magic")               # fixed header byte
s_byte(0x01, name="type")                     # message type (fuzzed)
s_size("payload", length=1, name="length")    # length field computed from payload
if s_block_start("payload"):
    s_string("0.5;0.0", name="velocity")      # payload content (fuzzed)
s_block_end()

session.connect(s_get("velocity_command"))
session.fuzz()
```

Because `s_size` recomputes the length for each mutated payload, generated messages stay structurally consistent. For length-field testing, a second definition with a deliberately wrong length covers the inconsistent-length case. Boofuzz also records each test case and provides a web interface, so a failing case can be replayed.

#### CAN Bus Testing on a Virtual Interface

The Linux SocketCAN subsystem provides virtual CAN interfaces, so fuzz-style traffic can be tested without any hardware on the bus.

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0

# Random frames at a modest rate (flags vary by can-utils version; see cangen --help)
cangen vcan0 -g 5 -I r -L r -D r
```

Run the controller software against `vcan0` in a test environment, and monitor it for crashes, watchdog trips, and unexpected state changes. **Do not connect random-frame generators to a physical CAN bus attached to real actuators.**

### Fuzzing Robotics and Automation Systems

#### Attack and Fault Surface

| Surface | Examples | Suggested approach |
| --- | --- | --- |
| Serialized messages | ROS 2 CDR payloads, Protobuf, custom binary frames | In-process harness around the deserializer |
| Network protocols | DDS/RTPS, MQTT, OPC UA, Modbus TCP, vendor TCP/UDP command ports | Stateful protocol fuzzing against a local instance |
| Field buses and serial links | CAN, UART command interfaces, MAVLink | Virtual interfaces and simulator-attached firmware builds |
| File formats | URDF/SDF robot descriptions, YAML parameter files, launch files, maps, point clouds (PCD/PLY), images, rosbag/MCAP logs | File-based coverage-guided fuzzing of loaders |
| Sensor data | NaN ranges, extreme values, inconsistent timestamps, out-of-order frames | Typed structure-aware harness with invariants |
| Operator inputs | Teleoperation commands, mission files, HMI input | Structure-aware fuzzing of command handlers |
| Planning and perception | Random maps, start/goal poses, point clouds | Property-style invariants plus fuzz-driven inputs |
| Update and configuration | Firmware images, signed update metadata, calibration files | File-format fuzzing of parsers and verification code |

#### Fuzzing ROS 2 Components

A practical pattern is to separate message-handling logic from the ROS middleware so the logic can be fuzzed in-process at high speed:

```mermaid
flowchart TD
    A["Fuzzer (libFuzzer, AFL++)"] --> B["Harness: build typed message from bytes"]
    B --> C["Pure callback logic: no middleware, no hardware"]
    C --> D{"Invariants hold?"}
    D -->|no| E["Crash or abort: finding"]
    D -->|yes| F["Return"]
    G["Thin ROS 2 node wrapper"] -.->|"calls"| C
    H["Integration level: fuzz message streams to a node in simulation"] -.-> G
```

Possible levels of fuzzing a ROS 2 stack, from fastest to slowest:

1. **Library level**: fuzz parsers and algorithms directly (kinematics, URDF loading, message conversion).
2. **Callback level**: construct a message object from fuzzer bytes and call the subscription callback function in a test fixture.
3. **Node level**: publish fuzzed messages to a running node in a test environment and monitor for crashes and unsafe outputs (slower, with timing nondeterminism).
4. **System level**: fuzz scenario parameters in simulation and check mission-level invariants (no collision, speed limits respected).

Research projects on fuzzing robotic and cyber-physical systems exist, including tools aimed at robotic vehicle control parameters, policy-guided fuzzing of flight controllers, and ROS-oriented fuzzers. [Unverified] Their maintenance status, supported ROS 2 distributions, and capabilities change over time, so evaluate them against the current project documentation before adopting one.

#### Safety Rules for Cyber-Physical Fuzzing

- Fuzz **in simulation, in process, or on isolated test benches** first. Run any fuzzing that touches real actuators only with reduced speed and torque limits, physical restraints, and an accessible emergency stop.
- Never point a fuzzer at production fleets, live industrial networks, or any system the team does not own or have written authorization to test.
- Isolate the fuzzing network from operational networks (separate VLAN or air gap) to avoid accidental propagation.
- Treat fuzzing findings in a deployed product as potential security vulnerabilities and follow a coordinated disclosure process.
- Remember that a process-level crash in simulation can correspond to a loss of control in a real machine, so triage should consider the *consequence* of each finding class.

### Corpus Management and Triage

#### Seed Corpus Quality

Good seeds shorten the path to deep code. Collect valid, diverse samples: real captured frames, sample configuration files, small valid URDFs, short rosbag segments, and examples of every message type. Keep seeds **small** (fuzzing speed drops with input size) and **diverse** (different features and branches).

| Task | libFuzzer | AFL++ |
| --- | --- | --- |
| Minimize corpus (keep coverage, reduce files) | `./fuzz_x -merge=1 min_corpus/ corpus/` | `afl-cmin -i in -o in_min -- ./target @@` |
| Minimize a crashing input | `./fuzz_x -minimize_crash=1 crash-file` | `afl-tmin -i crash -o crash.min -- ./target @@` |
| Replay without fuzzing | `./fuzz_x corpus/*` or `-runs=0 corpus/` | Run the target on each file |
| Limit memory or time per input | `-rss_limit_mb=2048 -timeout=5` | `-m` and `-t` options |

#### Triage Workflow

```mermaid
flowchart TD
    A["Crash artifact"] --> B["Reproduce with the fuzz target"]
    B --> C{"Reproducible?"}
    C -->|no| D["Check for nondeterminism, global state, or environment dependence"]
    C -->|yes| E["Minimize the input"]
    E --> F["Symbolize the stack trace"]
    F --> G["Deduplicate by stack trace / root cause"]
    G --> H["Assess impact: memory safety, availability, unsafe output"]
    H --> I["Fix the root cause"]
    I --> J["Add reproducer to regression tests"]
    J --> K["Re-run the fuzzer to confirm"]
```

Practical triage points:

- Deduplicate by the top stack frames in the sanitizer report, not by input bytes. Thousands of distinct inputs can trigger the same bug.
- Classify by impact: memory corruption, denial of service (hang, unbounded memory), logic error (invariant violation), or unsafe output.
- Keep every minimized reproducer in the repository (for example `tests/fuzz_regressions/`) and replay it in the normal test suite, so the defect cannot return unnoticed.

```bash
# Regression replay: run the harness over saved reproducers; exits non-zero on failure
./fuzz_parser tests/fuzz_regressions/*
```

### Continuous Fuzzing in CI

```mermaid
flowchart LR
    A["Pull request"] --> B["Build fuzz targets with sanitizers"]
    B --> C["Replay regression corpus (seconds)"]
    C --> D["Short fuzz run, e.g. 60 to 300 seconds"]
    D --> E{"New crash?"}
    E -->|yes| F["Fail PR + upload reproducer"]
    E -->|no| G["Merge"]
    G --> H["Long-running continuous fuzzing on dedicated infrastructure"]
    H --> I["Persist and share corpus across runs"]
```

```yaml
name: fuzz-smoke

on:
  pull_request:

jobs:
  fuzz:
    runs-on: ubuntu-latest
    timeout-minutes: 15
    steps:
      - uses: actions/checkout@v4
      - name: Install Clang
        run: sudo apt-get update && sudo apt-get install -y clang
      - name: Build fuzz target
        run: |
          clang++ -g -O1 -fsanitize=fuzzer,address,undefined \
            fuzz_parser.cpp parser.cpp -o fuzz_parser
      - name: Replay regression inputs
        run: ./fuzz_parser tests/fuzz_regressions/* corpus/*
      - name: Short fuzzing run
        run: ./fuzz_parser corpus/ -max_total_time=120 -max_len=64
      - uses: actions/upload-artifact@v4
        if: failure()
        with:
          name: fuzz-crashes
          path: crash-*
```

Action versions, package names, and flags change over time, so confirm the syntax against current documentation. For longer campaigns, services and frameworks designed for continuous fuzzing (for example Google's OSS-Fuzz for eligible open-source projects, and ClusterFuzzLite for CI-integrated fuzzing) manage corpus storage, deduplication, and reporting. [Inference] A common split is a short fuzzing run in pull requests for fast feedback and a long-running campaign on dedicated machines for depth, because bugs behind complex preconditions often need hours or days of fuzzing.

### Writing Good Fuzz Harnesses

| Guideline | Reason |
| --- | --- |
| Keep the target **deterministic** | Reproducibility; unstable coverage confuses the fuzzer |
| Avoid global state, or **reset it** every call | State leaking between runs produces non-reproducible crashes |
| No network, disk, or clock dependence inside the harness | Speed and determinism |
| Never call `exit()` or `abort()` for expected failures | The fuzzer treats exits as failures; reserve `abort()` for real invariant violations |
| Bound resource usage (`-max_len`, `-rss_limit_mb`, `-timeout`) | Prevent false positives from unbounded allocation and slow inputs |
| Use small, fast entry points | Exec/s drives how much of the input space is explored |
| Target the **parse/validate layer** directly | Skips process startup and middleware overhead |
| Prefer **multiple narrow harnesses** over one giant one | Better coverage attribution and smaller crashes |
| Make the harness **thread-free** where possible | Concurrency makes runs non-deterministic (use TSan-specific harnesses deliberately) |
| Combine with assertions | Without oracles, only crashes are detectable |

### Measuring Fuzzing Effectiveness

| Metric | Meaning | Caution |
| --- | --- | --- |
| Edge / line coverage of the target | How much code the fuzzer reached | Coverage is necessary, not sufficient, for finding bugs |
| Exec/s | Throughput | Higher speed gives more attempts, but not more *diverse* ones |
| Corpus size and growth | Whether the fuzzer is still finding new paths | A flat curve may mean saturation or a blocked gate (checksum, state) |
| Unique crashes | Deduplicated findings | Depends on deduplication quality |
| Time to first crash | Rough sensitivity | Depends heavily on seeds and harness |
| Mutation score | Fraction of injected faults the fuzz harness detects | Measures oracle strength, as in test-suite evaluation |
| Estimated discovery probability $\hat{p}_{\text{new}}$ | Diminishing-returns indicator | Heuristic; see the estimator above |

Coverage reports (for example, LLVM source-based coverage over the corpus) show which branches the fuzzer *never* reached. Those gaps typically point to a missing seed, a checksum or state gate, or a harness that cannot reach that code.

```bash
# Build with coverage instrumentation, replay the corpus, then generate a report
clang++ -g -O1 -fprofile-instr-generate -fcoverage-mapping \
  -fsanitize=fuzzer-no-link fuzz_parser.cpp parser.cpp -fsanitize=fuzzer -o fuzz_cov
LLVM_PROFILE_FILE="fuzz.profraw" ./fuzz_cov corpus/* -runs=0
llvm-profdata merge -sparse fuzz.profraw -o fuzz.profdata
llvm-cov show ./fuzz_cov -instr-profile=fuzz.profdata parser.cpp
```

Toolchain flags and tool names differ across LLVM versions, so verify them for the installed release.

### Fuzzing Compared with Related Techniques

| Aspect | Fuzzing | Property Based Testing | Example-Based Testing | Static Analysis |
| --- | --- | --- | --- | --- |
| Input source | Mutated or generated bytes, coverage-guided | Typed generators | Hand-written | None (analyzes code) |
| Typical oracle | Crash, sanitizer, assertion | Domain property or invariant | Exact expected value | Rule violations |
| Structure awareness | Low to medium (can be raised) | High | Full | Full |
| Strength | Memory-safety and robustness defects in parsers and native code | Logic errors and invariant violations | Documenting known scenarios | Finds issues without execution |
| Weakness | Weak on semantic correctness without strong oracles | Limited by generator quality and speed | Misses unanticipated inputs | False positives; path-sensitivity limits |
| Typical run length | Minutes to days | Seconds | Milliseconds | Seconds to minutes |

The techniques overlap in practice: several property-based frameworks can use a fuzzer as a backend, and fuzz harnesses benefit from property-style invariants. They also catch different classes of defects, so they complement rather than replace one another.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| No seed corpus | Slow or no progress into deep code | Provide small, diverse valid inputs |
| Fuzzing without sanitizers | Silent memory errors go undetected | Build with ASan and UBSan at minimum |
| Weak oracle | Only hard crashes are detected | Add assertions, invariants, round-trip and differential checks |
| Checksum or authentication gate blocks mutation | Coverage plateaus at the first check | Custom mutators, fuzz-mode switches, structure-aware harnesses |
| Harness too slow | Few executions per second | Test the narrowest function; avoid I/O, sleeps, and heavy initialization |
| Global state across runs | Non-reproducible crashes | Reset state in the harness |
| Treating expected rejections as bugs | Noise drowns findings | Define and catch the documented error types |
| Ignoring hangs and out-of-memory | Denial-of-service defects missed | Set timeouts and memory limits and treat violations as findings |
| One-time fuzzing | Regressions slip back in | Continuous fuzzing and permanent regression corpus |
| Deleting the corpus | Progress is lost | Persist and share the corpus between runs and builds |
| Fuzzing only the happy path | State-dependent bugs missed | Stateful harnesses and sequences of messages |
| Unconstrained fuzzing of live hardware | Physical damage or injury | Simulation, isolation, safety limits, authorization |
| Assuming "no crashes found" means secure | False sense of safety | Combine with code review, static analysis, formal methods, and security testing |
| Not minimizing and deduplicating crashes | Triage backlog | Automate minimization and stack-based deduplication |

### Benefits and Limitations

#### Benefits

- Finds defects that developers do not anticipate, particularly memory-safety errors, unhandled edge cases, and algorithmic-complexity problems.
- Scales with compute time and is highly automatable.
- Produces concrete, reproducible failing inputs.
- Needs little specification: even a minimal harness can be productive.
- Builds a corpus that doubles as a regression suite.
- Well suited to parsers, protocol handlers, and file-format loaders found throughout robotics software.

#### Limitations

- Cannot establish the absence of bugs; it only samples the input space.
- Detects only what the oracle can see (crashes and encoded invariants).
- Struggles with deep semantic checks (checksums, cryptographic validation, complex state) without extra effort.
- Effectiveness depends strongly on harness quality, seeds, and speed.
- Memory-safety findings are most useful in memory-unsafe languages (C and C++); in memory-safe languages, fuzzing mainly reveals logic errors, panics, and resource-exhaustion bugs.
- Timing, hardware behavior, and physical effects are not covered by input fuzzing alone.
- Coverage-guided fuzzing is probabilistic; results vary between runs unless seeds are fixed.

### Best Practices Summary

- Identify the **untrusted input boundaries** of the robotic system and write a harness for each parser, decoder, and command handler.
- Always build fuzz targets with **sanitizers**, and add **assertions** for safety invariants.
- Provide a **small, diverse seed corpus** and a **dictionary** of protocol tokens.
- Handle checksums and magic values with custom mutators, structure-aware harnesses, or comparison-tracing features.
- Keep harnesses fast, deterministic, and stateless; bound memory and time.
- Fuzz in **simulation or on isolated benches**, never on live hardware without safeguards or on systems without authorization.
- Triage systematically: reproduce, minimize, deduplicate, assess impact, fix, and add a regression test.
- Run **short fuzzing in CI** and **long-running campaigns** on dedicated infrastructure, and persist the corpus.
- Track coverage to find unreached code and fix the harness or seeds accordingly.
- Combine fuzzing with unit, property-based, integration, and hardware-level testing as part of a layered strategy.

**Conclusion**

Fuzz testing turns the question "does this code handle expected input?" into "can any input make this code misbehave?" By pairing automatic input mutation with coverage feedback, sanitizers, and well-chosen invariants, it systematically explores the malformed and extreme inputs that robotic and automation software inevitably encounters from networks, buses, files, and sensors. Its value depends on disciplined harness design, strong oracles, high throughput, and careful, safe operation around physical systems. Used alongside example-based, property-based, and scenario testing, and run continuously rather than once, fuzzing becomes a durable defense against both accidental faults and deliberate attacks.

**Related Topics**

- Property based testing and its relationship to fuzzing
- AddressSanitizer, UndefinedBehaviorSanitizer, MemorySanitizer, and ThreadSanitizer internals
- Grammar-based and structure-aware fuzzing with protobuf mutators
- Stateful protocol fuzzing and protocol state machine inference
- Directed greybox fuzzing and symbolic or concolic execution
- Continuous fuzzing infrastructure (OSS-Fuzz, ClusterFuzzLite)
- Fuzzing ROS 2 middleware, DDS implementations, and message serialization
- Cyber-physical system fuzzing and simulation-based scenario fuzzing
- Crash triage, root-cause analysis, and vulnerability disclosure processes
- Memory-safe languages and their effect on fuzzing strategy