## Memory Debugging (Valgrind, AddressSanitizer)


Memory debugging is the practice of finding and fixing defects in how a program allocates, accesses, and releases memory. In C and C++ these defects are undefined behavior: the language does not guarantee a crash, a diagnostic, or consistent behavior. A buffer overflow may corrupt a neighboring object, and a use-after-free may keep working until the allocator reuses the block. Robot software often runs for days, mixes third-party drivers with custom code, and drives physical actuators, so memory defects there can cause intermittent failures that are hard to reproduce.

This reference covers two dynamic analysis tools. **Valgrind** (Memcheck) runs an unmodified binary on a synthetic CPU and checks every memory access. **AddressSanitizer (ASan)** is a compiler-instrumented runtime check built into GCC and Clang. It also covers companion tools (LeakSanitizer, MemorySanitizer, UBSan), usage on ROS 2 systems and embedded targets, fuzzing, long-running leak diagnosis, and safety constraints.

### Why Memory Errors Matter in Robotics

- **Silent corruption.** An out-of-bounds write may alter a neighboring gain, a waypoint, or a state flag, and the resulting bad actuator command appears far from the faulty line.
- **Long uptimes.** A leak of a few bytes per message becomes an out-of-memory kill after days. A one-hour test never sees it.
- **Intermittent behavior.** Use-after-free bugs depend on allocator reuse patterns, thread timing, and message traffic.
- **Untrusted input.** Serial, CAN, network, and file parsers receive data from hardware and other machines. A trusted length field is a classic overflow.
- **Heterogeneous code.** Vendor SDKs, DDS middleware, perception libraries, and in-house control code share one address space.
- **Hardware differences.** Behavior that is benign on a development laptop can fail on an ARM robot computer due to alignment, memory ordering, or different allocator behavior.
- **Physical consequences.** A corrupted control state can move hardware unexpectedly (see the safety section).

### Taxonomy of Memory Errors

| Error | Description | Typical symptom |
| --- | --- | --- |
| Heap buffer overflow/overread | Access past the end (or before the start) of a heap block | Corrupted neighbor, crash in `free` |
| Stack buffer overflow | Access outside a local array or object | Corrupted return address or locals, crash on function return |
| Global buffer overflow | Access outside a global or static array | Corrupted unrelated globals |
| Use-after-free | Access to a block after `free`/`delete` | Stale or garbage values, rare crashes |
| Use-after-return | Pointer or reference to a local outlives its function | Garbage in a struct that "used to work" |
| Use-after-scope | Pointer to a variable whose block scope has ended | Same as above, within one function |
| Double free / invalid free | Freeing a block twice, or freeing a pointer not from the allocator | Abort in the allocator, heap corruption |
| Mismatched allocation/deallocation | `new[]` with `delete`, or `malloc` with `delete` | Heap corruption, leaks |
| Memory leak | Block allocated and never released (no remaining pointer) | Slow growth of resident memory |
| Uninitialized read | Value used before it was written | Nondeterministic behavior that varies run to run |
| Overlapping `memcpy` | Source and destination ranges overlap | Wrong data (undefined behavior) |
| Null/wild pointer dereference | Access via a null or garbage pointer | Segmentation fault |
| Initialization-order bug | A global uses another global from a different translation unit before it is constructed | Startup crash or wrong values |

**Logical leaks** deserve a special note. A container that grows without bound (a map of per-message state, a queue that is never drained) is still reachable from live pointers. Leak detectors do not flag it, but it exhausts memory just the same. Heap profilers find these (see the long-running leaks section).

### How the Tools Work

#### Valgrind Memcheck

Valgrind is a framework for dynamic binary instrumentation. The core disassembles the program's machine code into an intermediate representation, a tool (Memcheck) adds checking code, and the result is recompiled and run on a synthetic CPU. No recompilation of the target is required.

Memcheck maintains **shadow state** for the whole address space:

- **A bits (addressability)**: one per byte, recording whether the byte may be accessed.
- **V bits (validity)**: one per bit of every register and memory byte, recording whether the value has been initialized.

Memcheck also replaces `malloc`, `free`, `new`, and `delete` with its own versions that surround each block with **redzones** (small poisoned padding areas, 16 bytes by default) and keep freed blocks in a queue (default volume 20 MB) so that use-after-free is detectable for a while.

Uninitialized data is tracked precisely but reported lazily. Copying or doing arithmetic on uninitialized values is allowed. Memcheck reports an error only when an uninitialized value affects a conditional jump, a memory address, or the input to a system call.

Properties to remember:

- Valgrind detects heap errors well. It does not detect most overruns of stack arrays and global arrays, because it has no per-variable bounds information for them.
- It serializes threads onto one thread at a time, which changes timing and can expose or hide thread bugs.
- Typical slowdown is on the order of 10 to 30 times, and memory use grows.

#### AddressSanitizer

ASan has two parts. The **compiler pass** inserts a check before each memory access. The **runtime library** replaces the allocator (adding redzones and a quarantine), intercepts functions such as `memcpy` and `strlen`, and manages **shadow memory**.

Shadow memory maps every aligned 8-byte group of application memory to 1 shadow byte:

$$\text{shadow}(a) = (a \gg 3) + \text{offset}$$

The offset is platform-specific (on x86-64 Linux it is typically `0x7fff8000`). The shadow byte $k$ encodes the group's state:

- $k = 0$: all 8 bytes are addressable.
- $1 \le k \le 7$: only the first $k$ bytes are addressable.
- $k < 0$ (as a signed byte): none are addressable. The value says why: for example `0xfa` is a heap left redzone, `0xfb` a heap right redzone, `0xfd` freed heap memory, `0xf1`/`0xf2`/`0xf3` stack redzones, `0xf5` stack-after-return, `0xf8` stack-after-scope, and `0xf9` global redzone.

For an access of $s \le 8$ bytes at address $a$, the inserted check is conceptually:

```c
int8_t k = *(int8_t*)((a >> 3) + OFFSET);
if (k != 0 && (int8_t)((a & 7) + s - 1) >= k) {
    report_error(a, s);        // k < 0 always fails the test
}
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img" aria-labelledby="sh-title sh-desc">
<title id="sh-title">ASan Shadow Memory Layout (svg_diagram)</title>
<desc id="sh-desc">A 20-byte heap allocation shown as eight 8-byte groups: two left redzone groups, three user groups, and three right redzone groups, each mapped to one shadow byte with values fa, fa, 00, 00, 04, fa, fa, fa.</desc>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">ASan Shadow Memory Layout (svg_diagram)</text>
<text x="40" y="48" font-family="sans-serif" font-size="12" fill="currentColor">Application memory: a 20-byte heap allocation, viewed as 8-byte groups</text>
<rect x="40" y="58" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="110" y="58" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="180" y="58" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="250" y="58" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="320" y="58" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="390" y="58" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="460" y="58" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="530" y="58" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<text x="75" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#d33">L redzone</text>
<text x="145" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#d33">L redzone</text>
<text x="215" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">user 0-7</text>
<text x="285" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">user 8-15</text>
<text x="355" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">user 16-19</text>
<text x="425" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#d33">R redzone</text>
<text x="495" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#d33">R redzone</text>
<text x="565" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#d33">R redzone</text>
<line x1="75" y1="96" x2="75" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="145" y1="96" x2="145" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="215" y1="96" x2="215" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="285" y1="96" x2="285" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="355" y1="96" x2="355" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="425" y1="96" x2="425" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="495" y1="96" x2="495" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<line x1="565" y1="96" x2="565" y2="176" stroke="currentColor" stroke-width="1.2" marker-end="url(#sh-arrow)" />
<rect x="40" y="180" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="110" y="180" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="180" y="180" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="250" y="180" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="320" y="180" width="70" height="38" fill="none" stroke="#2b7de9" stroke-width="2" />
<rect x="390" y="180" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="460" y="180" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<rect x="530" y="180" width="70" height="38" fill="none" stroke="#d33" stroke-width="2" />
<text x="75" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#d33">fa</text>
<text x="145" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#d33">fa</text>
<text x="215" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="currentColor">00</text>
<text x="285" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="currentColor">00</text>
<text x="355" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="currentColor">04</text>
<text x="425" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#d33">fa</text>
<text x="495" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#d33">fa</text>
<text x="565" y="205" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#d33">fa</text>
<text x="40" y="238" font-family="sans-serif" font-size="12" fill="currentColor">Shadow memory: one byte per group, located at (addr &gt;&gt; 3) + offset</text>
<text x="40" y="266" font-family="sans-serif" font-size="12" fill="currentColor">00 = all 8 bytes addressable 04 = only the first 4 bytes addressable (partial group)</text>
<text x="40" y="286" font-family="sans-serif" font-size="12" fill="#d33">fa = heap redzone (poisoned): any access that touches it is reported</text>
</svg>

The user region is 20 bytes: two full groups (`00 00`) and a partial group where only 4 bytes are valid (`04`). A 4-byte read at offset 20 reaches the first right-redzone group (`fa`), and the check fails.

**Quarantine.** Freed blocks are not returned to the allocator immediately. ASan holds them in a FIFO quarantine with their shadow poisoned (`0xfd`). A use-after-free is detected only while the block is still quarantined. The detection window in number of frees is approximately:

$$N_{\text{window}} \approx \frac{Q}{\bar{s}}$$

where $Q$ is the quarantine size (on the order of 256 MB by default, adjustable with `quarantine_size_mb`) and $\bar{s}$ is the mean freed-block size including redzones [Inference: the exact default and accounting vary by runtime version]. With $Q = 256\,\text{MiB}$ and $\bar{s} = 4\,\text{KiB}$ the window is about 65,000 frees. A stale pointer used after more frees than that may land in a recycled block and go unnoticed.

#### Comparison

| Aspect | Valgrind Memcheck | AddressSanitizer (with LeakSanitizer) |
| --- | --- | --- |
| Mechanism | Dynamic binary translation; synthetic CPU | Compiler instrumentation plus runtime library |
| Recompilation needed | No (use `-g` for readable traces) | Yes, for the code to be checked (and ideally its libraries) |
| Typical slowdown | Roughly 10x to 30x | Roughly 2x (workload-dependent) |
| Typical memory overhead | Substantial; varies | Substantial (redzones, quarantine, shadow); varies |
| Heap overflow, use-after-free | Yes | Yes |
| Stack overflow | Mostly no | Yes |
| Global overflow | Mostly no | Yes |
| Use-after-return / use-after-scope | No | Yes (use-after-return needs a runtime option on some versions) |
| Uninitialized reads | Yes (`--track-origins=yes` adds origin info) | No (use MemorySanitizer) |
| Leak detection | Yes, at exit, with detailed categories | Yes, via LeakSanitizer, at exit or on demand |
| Threads | Serializes execution | Runs threads normally |
| Works on closed-source binaries | Yes | Only for the instrumented parts |
| Needs `ptrace` | No | LeakSanitizer may need it in some environments |
| Platforms | Linux (x86, ARM64, others), macOS, others, with version-specific limits | GCC and Clang on many targets (including AArch64 Linux); MSVC has its own `/fsanitize=address` |

All numbers vary with workload, compiler, and tool version, so measure your own system.

### Choosing a Tool

```mermaid
flowchart TD
    A["Memory symptom or CI hardening goal"] --> B{"Can you rebuild the code with sanitizer flags?"}
    B -->|"no: binary only or closed-source library"| V["Valgrind Memcheck: --leak-check=full --track-origins=yes"]
    B -->|"yes"| C{"Suspected defect class"}
    C -->|"overflow, use-after-free, double free, stack or global bugs"| ASAN["ASan + UBSan, run tests under it"]
    C -->|"nondeterministic values, uninitialized reads"| D{"Can the whole dependency set be built with Clang MSan?"}
    D -->|"yes"| MSAN["MemorySanitizer, separate build"]
    D -->|"no"| V
    C -->|"memory grows over hours"| E{"Is it a true leak?"}
    E -->|"unreachable blocks"| LSAN["LeakSanitizer or Valgrind leak check"]
    E -->|"still-reachable growth or fragmentation"| HP["Heap profilers: heaptrack, Massif, allocator profiling"]
    C -->|"parsers and protocol decoders"| F["Fuzzing with libFuzzer or AFL++ plus ASan and UBSan"]
```

A practical default for new projects is to run unit and integration tests in CI under ASan with UBSan, run a periodic Valgrind or MSan job for uninitialized reads, and fuzz parsers.

### Preparing Builds

| Goal | Practice |
| --- | --- |
| Readable stack traces | Compile with `-g`; add `-fno-omit-frame-pointer` |
| Accurate reports | Use `-O0` or `-O1` (higher optimization can inline and reorder, which merges frames and confuses reports) |
| Avoid mixed analysis builds | Build a dedicated ASan build tree. Do not combine ASan with ThreadSanitizer or MemorySanitizer in one binary |
| Consistent instrumentation | Pass the sanitizer flag at both compile and link time, for executables and shared libraries alike |
| Symbolized traces | Install `llvm-symbolizer` (or set `ASAN_SYMBOLIZER_PATH`) |
| System libraries | Install libc debug symbols (for example `libc6-dbg` on Debian-like systems) so Valgrind can set up required function redirections |

**Example: CMake option for sanitizer builds** (requires CMake 3.13 or later for `add_link_options`)

```cmake
option(ENABLE_ASAN "Build with AddressSanitizer and UBSan" OFF)

if(ENABLE_ASAN)
  set(SAN_FLAGS -fsanitize=address,undefined -fno-omit-frame-pointer)
  add_compile_options(${SAN_FLAGS} -g -O1)
  add_link_options(${SAN_FLAGS})
endif()
```

```bash
cmake -S . -B build-asan -DENABLE_ASAN=ON -DCMAKE_BUILD_TYPE=Debug
cmake --build build-asan -j
```

**Example: Building a ROS 2 workspace with ASan**

```bash
colcon build --build-base build-asan --install-base install-asan \
  --cmake-args \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo \
    -DCMAKE_C_FLAGS="-fsanitize=address -fno-omit-frame-pointer" \
    -DCMAKE_CXX_FLAGS="-fsanitize=address -fno-omit-frame-pointer" \
    -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address" \
    -DCMAKE_SHARED_LINKER_FLAGS="-fsanitize=address"
```

Pre-built binary packages (for example the middleware and DDS libraries from your distribution) stay uninstrumented. ASan still catches errors that occur in or through instrumented code, and it intercepts the allocator globally, but it cannot see overflows that happen entirely inside uninstrumented libraries. Some workspaces provide a colcon mixin for sanitizer builds [Unverified: check your mixin repository].

### Using Valgrind

#### Core Command

```bash
valgrind --leak-check=full \
         --show-leak-kinds=all \
         --track-origins=yes \
         --num-callers=40 \
         --error-exitcode=1 \
         --log-file=vg.%p.log \
         ./my_program arg1 arg2
```

| Option | Purpose |
| --- | --- |
| `--leak-check=full` | Report each leaked block with its allocation stack |
| `--show-leak-kinds=all` | Also show "still reachable" and "indirectly lost" blocks (default shows only definite and possible) |
| `--errors-for-leak-kinds=definite` | Count only definite leaks toward the exit code |
| `--track-origins=yes` | Show where an uninitialized value was created (slower, more memory) |
| `--error-exitcode=N` | Return `N` if errors were found (for CI) |
| `--num-callers=N` | Stack trace depth |
| `--suppressions=FILE` | Load suppressions for known benign reports |
| `--gen-suppressions=all` | Print a ready-to-paste suppression after each error |
| `--log-file=FILE` | Write output to a file (`%p` is the PID) |
| `--xml=yes --xml-file=FILE` | Machine-readable output |
| `--trace-children=yes` | Also instrument child processes (needed for wrapper scripts) |
| `--fair-sched=yes` | Fairer thread scheduling, helpful for programs that rely on threads making progress |
| `--read-var-info=yes` | Extra variable information for more informative messages (slower startup) |
| `--freelist-vol=N` | Bytes of freed blocks to keep poisoned (larger window for use-after-free) |
| `--redzone-size=N` | Redzone size around heap blocks |
| `--vgdb=yes --vgdb-error=0` | Allow GDB to attach and stop at the first error |

#### Leak Categories

| Category | Meaning | Usually a bug? |
| --- | --- | --- |
| Definitely lost | No pointer to the block exists anywhere | Yes |
| Indirectly lost | The block is only reachable from a definitely lost block | Yes, fix the owner |
| Possibly lost | Only interior pointers (into the middle of the block) exist | Often yes; may be benign for some custom allocators |
| Still reachable | A pointer exists at exit (for example a global singleton) | Usually not a leak, but can hide growth |
| Suppressed | Matched a suppression | Review periodically |

#### Interpreting Valgrind Output

Each error has a headline, the stack at the point of error, and an auxiliary stack describing the block involved. Typical headlines:

- `Invalid read of size N` / `Invalid write of size N`: access outside an allocated block.
- `Address ... is N bytes after a block of size M alloc'd`: heap overflow.
- `Address ... is N bytes inside a block of size M free'd`: use-after-free.
- `Conditional jump or move depends on uninitialised value(s)`: a branch depends on uninitialized data.
- `Mismatched free() / delete / delete []`: wrong deallocation function.
- `Source and destination overlap in memcpy`: undefined behavior.

#### Suppressions

Third-party libraries (DDS implementations, GUI toolkits, language runtimes) often hold singletons until exit, which produces "still reachable" noise. Suppress known benign reports and review the file periodically:

```text
{
   dds_discovery_still_reachable
   Memcheck:Leak
   match-leak-kinds: reachable
   fun:malloc
   ...
   obj:*/libfastrtps.so*
}
```

Generate candidates with `--gen-suppressions=all` and trim them to the narrowest stack that identifies the report.

#### Other Valgrind Tools Useful for Memory Work

| Tool | Use |
| --- | --- |
| Massif (`--tool=massif`) | Heap profiler. `ms_print massif.out.PID` shows heap size over time and the allocation sites that dominate |
| DHAT (`--tool=dhat`) | Allocation-lifetime and access-pattern profile, useful to find short-lived allocations and churn |
| Helgrind / DRD | Data race and lock-order detection (alternatives to ThreadSanitizer when recompiling is impossible) |

#### Valgrind Limitations

- Slow (commonly cited as 20 to 30 times), so time-driven systems miss deadlines, time out, or trip watchdogs. Run logic tests, not timing tests.
- Does not generally detect stack and global array overruns.
- Instructions it does not support (for example some newer vector extensions) cause an "unhandled instruction" abort, depending on version and CPU.
- Optimized builds can produce false "uninitialized value" reports (for example from bit-field or short-circuit transformations). Prefer `-O0` or `-O1` when chasing these.
- Serializing threads changes interleavings. A thread bug can disappear or appear.

### Using AddressSanitizer

#### Core Workflow

```bash
g++ -std=c++17 -g -O1 -fsanitize=address -fno-omit-frame-pointer my_program.cpp -o my_program
export ASAN_OPTIONS=detect_leaks=1:strict_string_checks=1:detect_stack_use_after_return=1:check_initialization_order=1:strict_init_order=1
./my_program
```

By default ASan aborts the process on the first error (exit code 1 for ASan errors, 23 for LeakSanitizer leaks).

#### Common Runtime Options

Options are set with `ASAN_OPTIONS` as a colon-separated list. Availability and defaults vary by compiler and runtime version.

| Option | Effect |
| --- | --- |
| `detect_leaks=0/1` | Enable or disable LeakSanitizer (on by default on x86-64 Linux) |
| `detect_stack_use_after_return=1` | Detect use-after-return. Default behavior varies by compiler and version |
| `abort_on_error=1` | Call `abort()` after a report so a core dump or debugger stop occurs |
| `disable_coredump=0` | ASan disables core dumps by default (the shadow region is huge). Re-enable when needed, with filtering |
| `halt_on_error=0` | Keep running after an error. Requires compiling with `-fsanitize-recover=address`. Later reports may be follow-on effects |
| `strict_string_checks=1` | Stricter checks in string functions |
| `check_initialization_order=1`, `strict_init_order=1` | Detect cross-translation-unit initialization-order bugs |
| `malloc_context_size=N` | Stack depth recorded for allocation and free sites |
| `fast_unwind_on_malloc=0` | Slower but more accurate allocation stacks |
| `quarantine_size_mb=N` | Larger quarantine means a longer use-after-free detection window |
| `redzone=N` | Minimum redzone size (larger catches bigger overruns) |
| `log_path=PREFIX` | Write reports to `PREFIX.PID` |
| `symbolize=1` | Symbolize stack traces (needs `llvm-symbolizer`) |
| `allocator_may_return_null=1` | Make huge allocations return null instead of aborting |

#### Anatomy of an ASan Report

| Part | Meaning |
| --- | --- |
| `ERROR: AddressSanitizer: <bug-type>` | Class of error (see list below) |
| `READ/WRITE of size N at ADDR` and stack | The faulting access and where it happened |
| `ADDR is located K bytes to the right of M-byte region [..)` | Position relative to the block involved |
| `allocated by thread T here:` | Allocation stack |
| `freed by thread T here:` | Free stack (use-after-free and double-free) |
| `Shadow bytes around the buggy address:` | Shadow-memory dump, `=>` marks the row, `[xx]` marks the byte |
| `Shadow byte legend` | Decodes each shadow value |
| `SUMMARY: ... in function` | One-line summary suitable for logs and CI |

Common bug-type names: `heap-buffer-overflow`, `stack-buffer-overflow`, `global-buffer-overflow`, `heap-use-after-free`, `stack-use-after-return`, `stack-use-after-scope`, `double-free`, `attempting free on address which was not malloc()-ed`, `alloc-dealloc-mismatch`, `new-delete-type-mismatch`, `memcpy-param-overlap`, `container-overflow`, `initialization-order-fiasco`, and `SEGV on unknown address`.

#### LeakSanitizer

LeakSanitizer (LSan) is the leak detector bundled with ASan. At process exit (or when invoked on demand) it stops all threads, scans memory, registers, and stacks for pointers, and reports heap blocks that are no longer reachable. It can be used standalone with `-fsanitize=leak`.

```bash
# Suppression file
echo 'leak:libfastrtps.so' > lsan.supp
export LSAN_OPTIONS=suppressions=lsan.supp:print_suppressions=0
```

LSan uses a stop-the-world mechanism that may rely on `ptrace`. In some sandboxes and containers, or when another tracer such as `gdb` or `strace` is attached, it can fail with an error such as "LeakSanitizer has encountered a fatal error". Grant the container the needed capability (for example `SYS_PTRACE` in Docker) or disable leak checking with `detect_leaks=0` for that run.

#### Combining Sanitizers

| Combination | Status |
| --- | --- |
| ASan + UBSan (`-fsanitize=address,undefined`) | Supported and recommended |
| ASan + LSan | LSan is part of ASan on supported platforms |
| ASan + ThreadSanitizer | Not supported together; use separate builds |
| ASan + MemorySanitizer | Not supported together; use separate builds |

UBSan (UndefinedBehaviorSanitizer) detects signed integer overflow, misaligned pointer use, invalid shifts, null dereference through references, and more. Misaligned access is relevant when code casts byte buffers from sensors into structs. Set `UBSAN_OPTIONS=print_stacktrace=1:halt_on_error=1` for clearer CI failures.

#### ASan Limitations

- **Intra-object overflows** (one field overflowing into the next field of the same struct) are not detected by default.
- **Only instrumented code is checked.** Overflows inside uninstrumented libraries are invisible, though common C library functions are intercepted.
- **Uninitialized reads are not detected** (use MemorySanitizer or Valgrind).
- **Coverage-limited.** ASan finds only bugs on executed paths. Tests, simulation, and fuzzing decide what is exercised.
- **Memory-mapped or custom regions** (device buffers, `mmap` areas, memory pools) are opaque unless annotated.
- **Virtual address space.** ASan reserves a large virtual range for shadow memory. `ulimit -v` limits and some 32-bit or constrained environments can prevent startup.
- **Not a production hardening tool.** The runtime increases attack surface and overhead, and is intended for testing.
- **Timing changes.** The slowdown and allocator behavior alter real-time behavior. Use ASan for logic and memory correctness.

### Worked Example 1: Five Common Defects

**Example**

```cpp
// mem_bugs.cpp  (line numbers matter for the reports below)
#include <cstdio>
#include <cstdlib>
#include <cstring>

struct Waypoint { double x, y; };

static void heap_overflow() {
  Waypoint* path = new Waypoint[4];
  for (int i = 0; i <= 4; ++i) {          // off-by-one: writes path[4]
    path[i] = Waypoint{double(i), 0.0};
  }
  delete[] path;
}

static void use_after_free() {
  int* buf = new int[16];
  delete[] buf;
  std::printf("%d\n", buf[3]);            // reads freed memory
}

static void leak() {
  char* name = static_cast<char*>(std::malloc(64));
  std::strcpy(name, "lidar_front");
  std::printf("%s\n", name);              // never freed
}

static int uninitialised() {
  int mode;
  if (mode > 0) return 1;                 // branch on an uninitialised value
  return 0;
}

int main(int argc, char** argv) {
  const int which = argc > 1 ? std::atoi(argv[1]) : 0;
  switch (which) {
    case 1: heap_overflow(); break;
    case 2: use_after_free(); break;
    case 3: leak(); break;
    case 4: return uninitialised();
  }
  return 0;
}
```

**Building and running**

```bash
# Valgrind build: debug info, no optimization
g++ -std=c++17 -g -O0 mem_bugs.cpp -o mem_bugs_vg
valgrind --leak-check=full --track-origins=yes ./mem_bugs_vg 1

# ASan build
g++ -std=c++17 -g -O1 -fsanitize=address -fno-omit-frame-pointer mem_bugs.cpp -o mem_bugs_asan
./mem_bugs_asan 1
```

**Output: Valgrind, heap overflow** (`./mem_bugs_vg 1`, illustrative and abbreviated; addresses and library frames vary)

```text
==4242== Invalid write of size 8
==4242==    at 0x109247: heap_overflow() (mem_bugs.cpp:11)
==4242==    by 0x1093A5: main (mem_bugs.cpp:37)
==4242==  Address 0x4dd5cc0 is 0 bytes after a block of size 64 alloc'd
==4242==    at 0x484A2F3: operator new[](unsigned long) (vg_replace_malloc.c:640)
==4242==    by 0x1091F6: heap_overflow() (mem_bugs.cpp:9)
==4242==    by 0x1093A5: main (mem_bugs.cpp:37)
```

Repeated occurrences of an identical error context (here the second 8-byte store to `path[4].y`) are collapsed and counted in the error summary.

**Output: Valgrind, use-after-free** (`./mem_bugs_vg 2`, illustrative)

```text
==4242== Invalid read of size 4
==4242==    at 0x109301: use_after_free() (mem_bugs.cpp:19)
==4242==    by 0x1093AF: main (mem_bugs.cpp:38)
==4242==  Address 0x4dd5c8c is 12 bytes inside a block of size 64 free'd
==4242==    at 0x484B8A7: operator delete[](void*) (vg_replace_malloc.c:1103)
==4242==    by 0x1092F5: use_after_free() (mem_bugs.cpp:18)
==4242==    by 0x1093AF: main (mem_bugs.cpp:38)
==4242==  Block was alloc'd at
==4242==    at 0x484A2F3: operator new[](unsigned long) (vg_replace_malloc.c:640)
==4242==    by 0x1092D6: use_after_free() (mem_bugs.cpp:17)
```

**Output: Valgrind, leak** (`./mem_bugs_vg 3`, illustrative)

```text
==4242== 64 bytes in 1 blocks are definitely lost in loss record 1 of 1
==4242==    at 0x4848899: malloc (vg_replace_malloc.c:381)
==4242==    by 0x109337: leak() (mem_bugs.cpp:23)
==4242==    by 0x1093B9: main (mem_bugs.cpp:39)
==4242==
==4242== LEAK SUMMARY:
==4242==    definitely lost: 64 bytes in 1 blocks
```

**Output: Valgrind, uninitialized value** (`./mem_bugs_vg 4`, illustrative)

```text
==4242== Conditional jump or move depends on uninitialised value(s)
==4242==    at 0x109361: uninitialised() (mem_bugs.cpp:30)
==4242==    by 0x1093C3: main (mem_bugs.cpp:40)
==4242==  Uninitialised value was created by a stack allocation
==4242==    at 0x109349: uninitialised() (mem_bugs.cpp:28)
```

**Output: ASan, heap overflow** (`./mem_bugs_asan 1`, illustrative and abbreviated)

```text
=================================================================
==4242==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x604000000050 at pc 0x5581a3c1b2f4 bp 0x7ffd5f0e6c10 sp 0x7ffd5f0e6c00
WRITE of size 8 at 0x604000000050 thread T0
    #0 0x5581a3c1b2f3 in heap_overflow() mem_bugs.cpp:11
    #1 0x5581a3c1b8a2 in main mem_bugs.cpp:37

0x604000000050 is located 0 bytes to the right of 64-byte region [0x604000000010,0x604000000050)
allocated by thread T0 here:
    #0 0x7f2c4e8bb5a7 in operator new[](unsigned long)
    #1 0x5581a3c1b27e in heap_overflow() mem_bugs.cpp:9

SUMMARY: AddressSanitizer: heap-buffer-overflow mem_bugs.cpp:11 in heap_overflow()
Shadow bytes around the buggy address:
  0x0c087fff7ff0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
=>0x0c087fff8000: fa fa 00 00 00 00 00 00 00 00[fa]fa fa fa fa fa
Shadow byte legend (one shadow byte represents 8 application bytes):
  Addressable:           00
  Partially addressable: 01 02 03 04 05 06 07
  Heap left redzone:       fa
  Freed heap region:       fd
```

The shadow row shows a 16-byte left redzone (`fa fa`), 8 clean groups for the 64-byte block (`00` x 8), and the right redzone beginning at the bracketed byte, which the faulting store reached.

**Output: ASan, use-after-free** (`./mem_bugs_asan 2`, illustrative and abbreviated)

```text
==4243==ERROR: AddressSanitizer: heap-use-after-free on address 0x60400000001c at pc ...
READ of size 4 at 0x60400000001c thread T0
    #0 ... in use_after_free() mem_bugs.cpp:19
    #1 ... in main mem_bugs.cpp:38

0x60400000001c is located 12 bytes inside of 64-byte region [0x604000000010,0x604000000050)
freed by thread T0 here:
    #0 ... in operator delete[](void*)
    #1 ... in use_after_free() mem_bugs.cpp:18

previously allocated by thread T0 here:
    #0 ... in operator new[](unsigned long)
    #1 ... in use_after_free() mem_bugs.cpp:17
```

**Output: LeakSanitizer** (`./mem_bugs_asan 3`, illustrative)

```text
==4244==ERROR: LeakSanitizer: detected memory leaks

Direct leak of 64 byte(s) in 1 object(s) allocated from:
    #0 ... in malloc
    #1 ... in leak() mem_bugs.cpp:23
    #2 ... in main mem_bugs.cpp:39

SUMMARY: AddressSanitizer: 64 byte(s) leaked in 1 allocation(s).
```

**Key Points**

- Both tools show three stacks for lifetime bugs: the faulting access, the allocation, and the free. Read all three.
- ASan does not report the uninitialized read in case 4. Valgrind (or MemorySanitizer) does.
- Fixes: bound the loop to `i < 4` (or use `std::vector` with `.at()` during debugging), remove the use after `delete[]` by restructuring ownership, `free(name)` or use `std::unique_ptr`, and initialize `mode`.

### Worked Example 2: Fuzzing a Serial Frame Parser

Parsers for CAN, serial, and network frames take bytes from the outside world. A fuzzer (a program that generates many mutated inputs, guided by code coverage) combined with ASan finds length-trust bugs quickly. This example uses libFuzzer, which is part of Clang.

**Example**

```cpp
// fuzz_frame_parser.cpp
#include <cstddef>
#include <cstdint>
#include <cstring>

struct Frame {
  std::uint8_t id;
  std::uint8_t payload[16];
  std::uint8_t length;
};

// Wire format: [id][length][payload...]
bool parse_frame(const std::uint8_t* data, std::size_t size, Frame* out) {
  if (size < 2) return false;
  out->id = data[0];
  out->length = data[1];
  std::memcpy(out->payload, data + 2, out->length);   // BUG: length is trusted
  return true;
}

extern "C" int LLVMFuzzerTestOneInput(const std::uint8_t* data, std::size_t size) {
  Frame f;
  parse_frame(data, size, &f);
  return 0;
}
```

```bash
clang++ -std=c++17 -g -O1 -fsanitize=fuzzer,address,undefined \
        fuzz_frame_parser.cpp -o fuzz_frame
mkdir -p corpus
./fuzz_frame corpus/ -max_total_time=60
```

**Output** (illustrative and abbreviated; which of the two overflows is reported first depends on the runtime version)

```text
==9101==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7ffc1c2e0a32 ...
WRITE of size 200 at 0x7ffc1c2e0a32 thread T0
    #0 ... in __asan_memcpy
    #1 ... in parse_frame(unsigned char const*, unsigned long, Frame*) fuzz_frame_parser.cpp:17
    #2 ... in LLVMFuzzerTestOneInput fuzz_frame_parser.cpp:23

Address 0x7ffc1c2e0a32 is located in stack of thread T0 at offset 50 in frame
    #0 ... in LLVMFuzzerTestOneInput fuzz_frame_parser.cpp:21

  This frame has 1 object(s):
    [32, 50) 'f' (line 22) <== Memory access at offset 33 partially overflows this variable
artifact_prefix='./'; Test unit written to ./crash-3f2a...
```

Even if the destination were large enough, libFuzzer passes each input in an exactly sized heap buffer, so the same `memcpy` would be caught as a heap over-read of the source. The crashing input is saved as a file, so it can be replayed and added to a regression suite:

```bash
./fuzz_frame crash-3f2a...          # reproduces the failure
```

**Fix.** Validate the length against both the destination capacity and the bytes actually received:

```cpp
if (size < 2) return false;
const std::size_t len = data[1];
if (len > sizeof(out->payload) || len > size - 2) return false;
out->id = data[0];
out->length = static_cast<std::uint8_t>(len);
std::memcpy(out->payload, data + 2, len);
return true;
```

### Memory Debugging in Robot Software

#### Frequent Sources of Memory Bugs

| Pattern | Example | Best tool |
| --- | --- | --- |
| Dangling callback capture | A lambda captures `this` or a local reference and runs after the owner is destroyed (often at shutdown or reconfiguration) | ASan (use-after-free), `weak_from_this()` capture as the fix |
| Message lifetime | Keeping a raw pointer or reference into a received message after the callback returns, or into a message shared across subscribers by intra-process communication | ASan |
| Image and point-cloud indexing | Confusing row stride (`step`) with `width * channels`, off-by-one in loops over padded rows | ASan, UBSan |
| Trusting lengths in wire formats | Serial/CAN/network decoders (see the fuzzing example) | Fuzzing plus ASan |
| Dangling views | `std::string_view` or `c_str()` of a temporary `std::string`; `Eigen::Map` or `cv::Mat` header over freed storage | ASan |
| Iterator invalidation | `push_back` on a `std::vector` while iterating or holding references | ASan |
| Returning references to locals | Use-after-return or use-after-scope | ASan with `detect_stack_use_after_return=1` |
| Uninitialized members | A config or state struct with unset fields (custom structs are not zero-initialized; value-initialize them) | MemorySanitizer, Valgrind |
| Reference cycles | `shared_ptr` cycles between parent and child objects | LeakSanitizer (cycles are unreachable, hence detected) |
| Unbounded containers | A map keyed by ID that is never pruned | Heap profilers (the data is still reachable) |
| Shutdown order | Threads or callbacks using singletons or statics during destruction | ASan |
| Packed or misaligned casts | `reinterpret_cast` of a byte buffer to a struct | UBSan (alignment checks) |

#### Running a ROS 2 Node Under Valgrind

```bash
ros2 run --prefix 'valgrind --leak-check=full --track-origins=yes --num-callers=40 --log-file=vg.%p.log' \
    my_pkg controller_node
```

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_pkg',
            executable='controller_node',
            name='controller',
            output='screen',
            prefix='valgrind --leak-check=full --num-callers=40 --log-file=vg.%p.log',
        ),
    ])
```

Practical points for Valgrind runs on ROS 2 nodes:

- Expect large "still reachable" and "possibly lost" counts from middleware libraries. Start with a suppression file and look at "definitely lost" first.
- The slowdown can cause service timeouts and missed deadlines. Use simulation, raise timeouts, or reduce rates.
- Use `--trace-children=yes` if the node is started through a wrapper script.
- Stop the node with `Ctrl-C` so that shutdown code runs and the leak check at exit is meaningful.

#### Running Under ASan

For an executable built with ASan (as shown in the build section), run it normally. Set options in the environment:

```bash
export ASAN_OPTIONS=abort_on_error=0:detect_leaks=1:detect_stack_use_after_return=1:log_path=/tmp/asan
export LSAN_OPTIONS=suppressions=$HOME/lsan.supp
ros2 launch my_pkg system.launch.py
```

With the `log_path` option, each process writes its report to `/tmp/asan.PID`, which keeps multi-process launches readable.

**Python nodes with C++ extensions.** If the main executable (`python3`) is not ASan-instrumented but loads instrumented shared libraries, preload the runtime:

```bash
export LD_PRELOAD="$(gcc -print-file-name=libasan.so)"
export ASAN_OPTIONS=detect_leaks=0     # the interpreter itself allocates a lot and is not leak-clean
export PYTHONMALLOC=malloc             # route Python allocations through malloc so the tools see them
python3 my_node.py
```

Without preloading, you may see "ASan runtime does not come first in initial library list". For Valgrind with Python, also set `PYTHONMALLOC=malloc` and use a Python-specific suppression file to cut noise.

#### Annotating Custom Allocators and Pools

Real-time code often avoids the general heap and uses fixed-size block pools. To ASan, a pool is one large valid block, so overruns between blocks and use-after-release inside the pool are invisible. The ASan interface lets you poison and unpoison regions manually.

**Example**

```cpp
// block_pool.hpp
#pragma once
#include <cstddef>
#include <vector>

#if defined(__SANITIZE_ADDRESS__)
#  define BP_HAS_ASAN 1
#elif defined(__has_feature)
#  if __has_feature(address_sanitizer)
#    define BP_HAS_ASAN 1
#  endif
#endif

#ifdef BP_HAS_ASAN
#  include <sanitizer/asan_interface.h>
#  define BP_POISON(p, n)   ASAN_POISON_MEMORY_REGION((p), (n))
#  define BP_UNPOISON(p, n) ASAN_UNPOISON_MEMORY_REGION((p), (n))
#else
#  define BP_POISON(p, n)   ((void)(p), (void)(n))
#  define BP_UNPOISON(p, n) ((void)(p), (void)(n))
#endif

// Fixed-size block pool. Block sizes are rounded up to 8 bytes so that
// ASan's 8-byte shadow granularity can poison each block exactly.
class BlockPool {
 public:
  BlockPool(std::size_t block_size, std::size_t count)
      : block_size_((block_size + 7u) & ~std::size_t{7}),
        count_(count),
        storage_(new std::byte[block_size_ * count_]) {
    free_.reserve(count_);
    for (std::size_t i = 0; i < count_; ++i) {
      free_.push_back(storage_ + i * block_size_);
    }
    BP_POISON(storage_, block_size_ * count_);      // everything starts "freed"
  }

  ~BlockPool() {
    BP_UNPOISON(storage_, block_size_ * count_);    // leave clean memory for the allocator
    delete[] storage_;
  }

  BlockPool(const BlockPool&) = delete;
  BlockPool& operator=(const BlockPool&) = delete;

  void* acquire() noexcept {
    if (free_.empty()) return nullptr;
    std::byte* p = free_.back();
    free_.pop_back();
    BP_UNPOISON(p, block_size_);
    return p;
  }

  void release(void* p) noexcept {
    std::byte* b = static_cast<std::byte*>(p);
    BP_POISON(b, block_size_);                      // later access is reported
    free_.push_back(b);                             // capacity reserved: no allocation here
  }

 private:
  std::size_t block_size_;
  std::size_t count_;
  std::byte* storage_;
  std::vector<std::byte*> free_;
};
```

With the annotations, a stale pointer to a released block or a write past the end of one block into the next triggers a normal ASan report in sanitizer builds, and the macros compile to nothing in other builds. Leave a gap (padding) between blocks if you want overruns to land in poisoned bytes rather than in the neighbor's valid data. The standard library has similar optional annotations for `std::vector` capacity (for libstdc++, the `_GLIBCXX_SANITIZE_VECTOR` macro enables container-overflow detection, and it requires a compatible library build [Unverified for your toolchain]).

#### On-Demand Leak Checks in Long-Running Nodes

LeakSanitizer normally checks at exit, which does not help a node designed to run for days. In test builds, it can be triggered while the process keeps running:

```cpp
#if defined(__SANITIZE_ADDRESS__)
#  include <sanitizer/lsan_interface.h>
#endif

// Inside a test-only node: check for leaks every 10 minutes.
timer_ = create_wall_timer(std::chrono::minutes(10), [this]() {
#if defined(__SANITIZE_ADDRESS__)
  // Reports leaks without ending the process. This pauses all threads while memory is
  // scanned, so use only in test builds. Check the header for the return convention.
  __lsan_do_recoverable_leak_check();
#endif
});
```

Clang defines `__has_feature(address_sanitizer)` rather than `__SANITIZE_ADDRESS__`, so use the combined detection shown in the allocator example if you build with both compilers. Valgrind offers an equivalent through its GDB server: connect with `vgdb` and run `leak_check` to see leaks without exiting.

#### CI Integration

```bash
#!/usr/bin/env bash
# run_asan_tests.sh: build and run the test suite under ASan and UBSan
set -euo pipefail

cmake -S . -B build-asan -DENABLE_ASAN=ON -DCMAKE_BUILD_TYPE=Debug
cmake --build build-asan -j"$(nproc)"

export ASAN_OPTIONS="halt_on_error=1:detect_leaks=1:strict_string_checks=1:detect_stack_use_after_return=1:check_initialization_order=1:strict_init_order=1"
export LSAN_OPTIONS="suppressions=$PWD/ci/lsan.supp:print_suppressions=0"
export UBSAN_OPTIONS="print_stacktrace=1:halt_on_error=1"

ctest --test-dir build-asan --output-on-failure --timeout 300
```

```mermaid
flowchart LR
    PR["Pull request"] --> B1["Release build: unit tests, speed checks"]
    PR --> B2["ASan + UBSan build: unit and integration tests"]
    PR --> B3["Fuzz targets: short corpus replay"]
    NIGHT["Nightly job"] --> V["Valgrind or MSan run for uninitialized reads"]
    NIGHT --> F["Longer fuzzing with saved corpus"]
    NIGHT --> L["Soak test with leak check and RSS trend"]
    B2 --> T{"Report?"}
    T -->|"yes"| R["Fail the build, attach report and seed"]
    T -->|"no"| OK["Pass"]
    R --> FIX["Fix root cause, add regression test or crash input"]
```

Keep a reviewed suppression file in version control, require a justification comment for each entry, and review it periodically so that suppressions do not hide real defects.

### Other Tools and Cheap Always-On Defenses

| Tool or setting | Purpose and notes |
| --- | --- |
| **MemorySanitizer (MSan)** | Clang-only detector for uninitialized reads. Requires that all code, including the C++ standard library and dependencies, be built with MSan, or it produces false positives |
| **HWASan** | Hardware-assisted ASan on AArch64 (tags in the pointer's top byte). Lower memory overhead than ASan. Detection is probabilistic: with 8-bit tags a given bug escapes with probability about $2^{-8} \approx 0.4\%$ per access [Inference: depends on tag allocation details] |
| **Arm Memory Tagging Extension (MTE)** | Hardware memory tagging on supporting ARMv8.5+ CPUs, with low overhead, usable in testing and in some production deployments |
| **GWP-ASan** | Sampling allocator that places a small fraction of allocations on guard pages. Low enough overhead for field use, finds bugs rarely but cheaply |
| **Valgrind Massif / DHAT** | Heap growth and allocation-behavior profiling |
| **heaptrack** | Heap profiler that records allocation call stacks with lower overhead than Valgrind (third-party tool) |
| **glibc malloc tuning** | `MALLOC_PERTURB_=165` fills freed and newly allocated memory with a pattern, helping expose uninitialized and use-after-free bugs. `MALLOC_CHECK_` or the `glibc.malloc.check` tunable enable extra heap consistency checks (on newer glibc, may require preloading a malloc-debug library) [behavior varies by glibc version] |
| **`-D_GLIBCXX_ASSERTIONS`** | Enables bounds checks in `std::vector::operator[]`, `std::array`, and others for libstdc++, with modest overhead. libc++ has equivalent hardening modes |
| **`-D_FORTIFY_SOURCE=2` or `3`** (with optimization) | Adds checks to some libc functions |
| **`-fstack-protector-strong`** | Detects some stack smashing at function return |
| **Static analysis** | `-Wall -Wextra`, `clang-tidy`, `cppcheck`, GCC `-fanalyzer`: catch some defects at compile time without running anything |

None of these replaces dynamic analysis, and static analyzers have false positives and false negatives.

### Long-Running Leaks and Memory Growth

A slow leak is a rate problem. If each event leaks $b$ bytes and events occur at rate $f$, then with $M_{\text{free}}$ bytes available:

$$t_{\text{OOM}} = \frac{M_{\text{free}}}{b \cdot f}$$

**Example:** a callback that leaks 64 bytes on every 30 Hz message leaks $64 \times 30 = 1920\,\text{B/s}$, which is about 6.6 MiB per hour. With 2 GiB available, $t_{\text{OOM}} = \frac{2\,147\,483\,648}{1920} \approx 1.12\times 10^{6}\,\text{s}$, about 311 hours or 13 days. A test that runs for an hour sees only a tiny rise in resident memory, but a fleet of robots will eventually hit the limit.

Resident set size (RSS) can also grow without a leak: allocators keep freed memory, fragmentation increases, and caches fill. Use RSS monitoring to detect a trend, then a heap profiler to attribute it.

**Example: Estimate growth rate and time to exhaustion from RSS samples**

```python
#!/usr/bin/env python3
"""Sample a process's resident memory and estimate linear growth and time to exhaustion.

Usage: rss_trend.py PID [interval_s] [samples]
"""
import sys
import time


def rss_kib(pid: int) -> int:
    with open(f"/proc/{pid}/status") as f:
        for line in f:
            if line.startswith("VmRSS:"):
                return int(line.split()[1])
    raise RuntimeError("VmRSS not found")


def mem_available_kib() -> int:
    with open("/proc/meminfo") as f:
        for line in f:
            if line.startswith("MemAvailable:"):
                return int(line.split()[1])
    raise RuntimeError("MemAvailable not found")


def slope(xs, ys) -> float:
    """Least-squares slope of ys against xs."""
    n = len(xs)
    mx, my = sum(xs) / n, sum(ys) / n
    den = sum((x - mx) ** 2 for x in xs)
    if den == 0:
        return 0.0
    return sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / den


def main() -> int:
    pid = int(sys.argv[1])
    interval = float(sys.argv[2]) if len(sys.argv) > 2 else 10.0
    samples = int(sys.argv[3]) if len(sys.argv) > 3 else 30

    t0 = time.monotonic()
    ts, rss = [], []
    for _ in range(samples):
        ts.append(time.monotonic() - t0)
        rss.append(rss_kib(pid))
        time.sleep(interval)

    rate = slope(ts, rss)                       # KiB per second
    avail = mem_available_kib()
    print(f"samples={samples} span={ts[-1]:.0f}s rss_start={rss[0]} KiB rss_end={rss[-1]} KiB")
    print(f"growth {rate:.2f} KiB/s ({rate * 3600 / 1024:.1f} MiB/h), "
          f"MemAvailable {avail / 1048576:.2f} GiB")
    if rate > 0:
        print(f"linear estimate to exhaustion: {avail / rate / 3600:.1f} h")
    else:
        print("no growth detected over the sampling window")
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

**Output** (illustrative)

```text
samples=30 span=290s rss_start=412300 KiB rss_end=414186 KiB
growth 6.50 KiB/s (22.9 MiB/h), MemAvailable 1.90 GiB
linear estimate to exhaustion: 85.1 h
```

The estimate assumes linear growth, which is only a rough guide. If a trend is confirmed:

1. Run the workload under LeakSanitizer or Valgrind with periodic checks to find unreachable blocks.
2. If nothing is reported but RSS still grows, the growth is still-reachable (a container or cache). Use a heap profiler (Massif, heaptrack, allocator profiling) to see which allocation sites hold the most live bytes over time.
3. Compare two heap snapshots taken some time apart and look at which call stacks grew.

### Safety Considerations

- **Corrupted memory is a physical hazard.** A buffer overflow can alter gains, limits, or state flags, and a wrong value may reach an actuator. Treat unexplained memory errors on a robot as safety-relevant.
- **Run analysis with actuators disabled, in simulation, or on a bench.** Both Valgrind and ASan change timing substantially, and a slowed control loop on a live robot can behave unpredictably. Keep the emergency stop reachable.
- **Do not deploy sanitizer builds on safety-rated controllers or in production safety functions.** The runtime increases memory use and attack surface, and it changes timing. Use sanitizers for development and testing, and use hardware tagging or sampling tools only where your safety process permits.
- **Plan for the abort.** ASan aborts on the first error by default. In test setups that include hardware, make sure that an abort of a node results in a safe state (independent watchdog, safe-stop on loss of heartbeat), and do not rely on the crashed process to stop actuators.
- **Never use suppressions to silence a real defect** to get a green build. Each suppression needs a documented reason (for example, a known third-party leak at exit), an owner, and a review date.
- **Follow your coding standards for dynamic memory.** Many safety-related coding standards restrict or forbid heap allocation after initialization in real-time and safety-critical code. Pre-allocated pools with sanitizer annotations help test such designs.
- **Treat crash artifacts as sensitive data.** Core dumps, sanitizer reports, and fuzz crash inputs can contain credentials, map data, or customer information.
- **Do not weaken safety functions to make a memory bug disappear.** Changes to safety-related software follow your organization's functional-safety process and the standards applicable to your product.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `ASan runtime does not come first in initial library list` | Instrumented library loaded by an uninstrumented executable | Link the executable with `-fsanitize=address`, or `LD_PRELOAD` the ASan runtime |
| `LeakSanitizer has encountered a fatal error` / does not work under ptrace | A tracer (`gdb`, `strace`) is attached, or the container lacks `ptrace` permission | Detach the tracer, add the container capability, or set `detect_leaks=0` for that run |
| `Shadow memory range interleaves with an existing memory mapping` | Kernel with high ASLR entropy and an older runtime | Update the toolchain, or reduce `vm.mmap_rnd_bits` on development machines [behavior depends on kernel and compiler versions] |
| ASan fails to start or aborts with allocation errors | `ulimit -v` or small virtual address space | Remove the virtual-memory limit; avoid 32-bit constrained setups |
| Stack traces show `<unknown module>` or no line numbers | Missing symbolizer or debug info | Install `llvm-symbolizer`, set `ASAN_SYMBOLIZER_PATH`, build with `-g` |
| Valgrind: `a function redirection which is mandatory ... cannot be set up` | Missing libc debug symbols | Install the libc debug package (for example `libc6-dbg`) |
| Valgrind: `unhandled instruction bytes` | CPU instruction not supported by this Valgrind | Update Valgrind, or build for a lower instruction-set baseline |
| Valgrind run is extremely slow or nodes time out | Expected overhead | Run in simulation at lower rates, raise timeouts, reduce workload |
| Valgrind reports uninitialized values only in optimized builds | Compiler transformations | Reproduce at `-O0` or `-O1` |
| Hundreds of reports from middleware | Uninstrumented or leak-at-exit singletons | Build a suppression file, focus on definite leaks and errors, not "still reachable" |
| ASan finds nothing, but the crash persists | Bug in uninstrumented code, uninitialized read, or path not exercised | Try Valgrind or MSan, rebuild dependencies with ASan, increase test coverage or fuzz |
| Use-after-free not detected | Block left the quarantine and was reused, or memory is in a custom pool | Increase `quarantine_size_mb`, annotate pools, check `Valgrind --freelist-vol` |
| Stale-object crashes only at shutdown | Destruction-order or callbacks outliving objects | Capture `weak_from_this()`, stop threads and timers before destroying members, run ASan with shutdown paths exercised |
| Core file missing after an ASan abort | ASan disables core dumps by default | Set `disable_coredump=0` and `abort_on_error=1`, and check `ulimit -c` |
| Different results under the tool than natively | Timing, allocator, and uninitialized-memory patterns differ | Compare with `MALLOC_PERTURB_`, record inputs, replay deterministically |

### Anti-Patterns

| Anti-pattern | Why it fails | Better practice |
| --- | --- | --- |
| Running sanitizers only occasionally by hand | Regressions slip in | Run ASan and UBSan in CI on every change |
| Ignoring "possibly lost" and "definitely lost" because "the OS reclaims memory at exit" | Long-running nodes never exit | Treat leaks in long-lived code paths as bugs |
| Treating "still reachable" as always harmless | Unbounded containers look reachable | Monitor RSS trends and profile live heap |
| Mixing ASan with ThreadSanitizer in one build | Unsupported | Separate builds and CI jobs per sanitizer |
| Building only the executable with ASan, not shared libraries | Misses errors in those libraries and can cause load problems | Instrument all code you control, consistently |
| Suppressing reports without investigation | Hides real defects | Document and review every suppression |
| Using Valgrind for timing studies | 10 to 30 times slowdown invalidates timing | Use tracing and profiling on release builds for timing |
| Relying on one sanitizer for everything | Each covers different classes | Combine ASan, UBSan, Valgrind or MSan, and fuzzing |
| Shipping sanitizer builds to production | Overhead and attack surface | Use sanitizers for testing only |
| Fixing the symptom with a null check or bigger buffer | Leaves the cause in place | Fix ownership, lifetime, or length validation |
| Testing only the happy path | Sanitizers see only what executes | Add error-path, shutdown, and malformed-input tests; fuzz parsers |

### Debugging Checklist

- Is there a build with `-g`, low optimization, and the sanitizer flag set at both compile and link time?
- Do tests run under ASan and UBSan in CI, with `detect_leaks` and `detect_stack_use_after_return` enabled?
- Is Valgrind (or MSan) run on a schedule to catch uninitialized reads?
- Are parsers and protocol decoders fuzzed with ASan, and are crash inputs kept as regression tests?
- Are custom allocators and memory pools annotated for ASan?
- Are shutdown, reconfiguration, and error paths exercised, not only steady-state operation?
- Is there a reviewed, documented suppression file for third-party noise?
- Are RSS and heap growth monitored in soak tests, with heap profiles when growth appears?
- Were all three stacks in each lifetime report (access, allocation, free) read before fixing?
- Were safety functions left intact, and are analysis runs done on a bench, in simulation, or with actuators disabled?

**Key Points**

- Memory errors are undefined behavior. They often corrupt silently, appear intermittently, and surface far from their cause.
- Valgrind Memcheck runs unmodified binaries on a synthetic CPU, tracks addressability and validity per byte and bit, and finds heap errors, leaks, and uninitialized-value use, at a 10x to 30x slowdown. It does not reliably find stack and global overruns.
- AddressSanitizer instruments code at compile time and uses shadow memory ($\text{shadow}(a) = (a \gg 3) + \text{offset}$) with redzones and a quarantine. It finds heap, stack, and global overflows, use-after-free, use-after-scope, and double-free at roughly 2x slowdown, but it does not find uninitialized reads.
- LeakSanitizer finds unreachable blocks at exit or on demand. Still-reachable growth and fragmentation need heap profilers and RSS monitoring.
- Use MemorySanitizer or Valgrind for uninitialized reads, UBSan for undefined behavior and alignment issues, and fuzzing with ASan for parsers.
- Annotate custom pools with the ASan interface, or sanitizers will treat the pool as one valid block.
- Robot-specific hot spots include callback lifetimes at shutdown, message ownership, image and point-cloud indexing, wire-format parsers, and unbounded containers.
- Estimate leak impact with $t_{\text{OOM}} = M_{\text{free}} / (b \cdot f)$, and attribute growth with heap profiles rather than RSS alone.
- Sanitizers slow and perturb the system. Use them for correctness testing in simulation, on a bench, and in CI, never as a substitute for timing analysis, and never in production safety functions.
- Tool behavior, flags, defaults, and supported platforms vary by compiler, runtime, kernel, and Valgrind version, so check the documentation for your installed versions.

**Conclusion**

Valgrind and AddressSanitizer are complementary. Valgrind needs no rebuild and covers uninitialized data and closed-source binaries, while ASan is faster and more precise for stack and global errors and fits into everyday CI. A strong memory-correctness practice for robot software combines continuous ASan and UBSan testing, scheduled Valgrind or MSan runs, fuzzing of every external-input parser, annotated custom allocators, soak tests with heap profiling for long-running leaks, and careful handling of the physical-safety implications of both the defects and the debugging process.

**Related Topics**

- MemorySanitizer and UndefinedBehaviorSanitizer in depth
- Fuzzing with libFuzzer and AFL++ for robot communication protocols
- Heap profiling with Massif, heaptrack, and allocator-level profiling
- Hardware memory tagging (Arm MTE and HWASan) for embedded and field use
- Real-time memory management: pools, arenas, and allocation-free control loops
- Smart pointers, ownership design, and RAII for robot software
- Core dump collection and post-mortem analysis
- Debugging multithreaded code with ThreadSanitizer and Helgrind
- Rust and memory-safe languages for robotics components
- Static analysis and compiler hardening flags for C++ robot code