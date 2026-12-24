## Linux Command Line and Shell Proficiency


The Linux command line is the primary interface for developing, deploying, debugging, and operating robotics and automation systems. A **shell** is a program that reads commands, expands them, launches processes, and connects their input and output; **Bash** is the most common default, with alternatives such as Zsh, Dash, and Fish. Robots typically run headless (no display), are reached over SSH, and expose logs, devices, and processes through the filesystem, so fluency with the shell translates directly into faster diagnosis, safer deployments, and reproducible automation. Behavior described here targets GNU/Linux with Bash 4+ unless stated otherwise; details may vary by distribution, shell version, and coreutils version.

### 1. Shell Fundamentals

#### 1.1 Terminal, Shell, and Console

| Term | Meaning |
| --- | --- |
| Terminal (emulator) | Program that provides a text window and keyboard input (GNOME Terminal, tmux pane, serial console) |
| Shell | Command interpreter running inside the terminal (`bash`, `zsh`, `sh`) |
| TTY / PTY | Kernel device abstraction for a terminal; PTY is a pseudo-terminal used by emulators and SSH |
| Command | A program, shell builtin, function, or alias |
| Login shell | Shell started at login; reads profile files |
| Interactive shell | Shell attached to a terminal and reading user input |

```bash
echo "$SHELL"          # user's default login shell
echo "$0"              # current shell
ps -p $$ -o comm=      # process name of the current shell
bash --version | head -n1
tty                    # terminal device
```

#### 1.2 Command Anatomy and Resolution

A command line has the form `command [options] [arguments]`. The shell resolves the command name in this order: alias, function, builtin, then an executable found through `PATH`.

```bash
type ls cd echo python3    # shows how each name resolves
command -v python3         # portable path lookup
which -a python3           # all matches in PATH
help cd                    # documentation for builtins
```

**Output (illustrative)**

```text
ls is aliased to `ls --color=auto'
cd is a shell builtin
echo is a shell builtin
python3 is /usr/bin/python3
```

#### 1.3 Getting Help

| Tool | Use |
| --- | --- |
| `man <cmd>` | Manual page; `man -k keyword` searches (same as `apropos`) |
| `<cmd> --help` | Short usage summary |
| `info <cmd>` | GNU info documentation |
| `tldr <cmd>` | Community cheat sheets (separate install) |
| `help <builtin>` | Bash builtin help |

```bash
man 5 fstab          # section 5 = file formats
man -k "serial port" # keyword search
```

### 2. Filesystem Navigation and Layout

#### 2.1 Filesystem Hierarchy Standard (FHS) Essentials

| Path | Purpose | Robotics relevance |
| --- | --- | --- |
| `/` | Root of the tree |  |
| `/home` | User home directories | Workspaces, source code |
| `/etc` | System configuration | udev rules, network, systemd overrides |
| `/var/log` | Logs | Service and kernel logs |
| `/dev` | Device nodes | `/dev/ttyUSB0`, `/dev/video0`, `/dev/input/*` |
| `/proc`, `/sys` | Kernel and hardware interfaces (virtual) | CPU, GPIO, thermal, scheduler info |
| `/opt` | Optional third-party software | Vendor SDKs, ROS distributions (commonly `/opt/ros`) |
| `/usr` | Installed programs and libraries |  |
| `/tmp` | Temporary files | Cleared on reboot on many systems |
| `/run` | Runtime state (PID files, sockets) |  |
| `/mnt`, `/media` | Mount points | External storage, logging drives |

#### 2.2 Navigation Commands

```bash
pwd                     # print working directory
cd /opt                 # absolute path
cd ~                    # home (also just: cd)
cd -                    # previous directory
cd ..                   # parent directory
ls -lah                 # long, all, human-readable sizes
ls -lt | head           # newest files first
tree -L 2 ~/ws          # directory tree (separate package)
stat file.txt           # detailed metadata
file firmware.bin       # identify file type
du -sh * | sort -h      # sizes of entries in current directory
df -hT                  # filesystem usage and types
```

#### 2.3 File Operations

```bash
mkdir -p ~/ws/src/pkg/config        # create nested directories
touch notes.txt                     # create empty file or update timestamp
cp -a src/ backup/                  # archive copy (preserves attributes)
cp -r --update=none src dst         # do not overwrite (newer coreutils; older: cp -n)
mv old.txt new.txt                  # move or rename
rm file.txt                         # remove file
rm -r build/                        # remove directory tree (no undo)
ln -s /opt/ros/humble/setup.bash ~/ros_setup   # symbolic link
readlink -f ~/ros_setup             # resolve link to absolute path
```

**Note:** `rm` is irreversible. Prefer `ls` with the same glob first, and consider `rm -i` for interactive confirmation. Never run `rm -rf` with an unquoted variable that could be empty (for example `rm -rf "$DIR"/*` when `DIR` is unset expands to `/*`). Use `set -u` in scripts and `${DIR:?}` guards.

```bash
rm -rf "${BUILD_DIR:?BUILD_DIR is not set}"/*
```

#### 2.4 Globbing and Brace Expansion

| Pattern | Matches |
| --- | --- |
| `*` | Any string (not leading dot by default) |
| `?` | Any single character |
| `[abc]`, `[a-z]` | Character class |
| `{a,b,c}` | Brace expansion (generates words) |
| `**` | Recursive glob (requires `shopt -s globstar`) |

```bash
ls *.launch.py
cp config/robot_{a,b,c}.yaml /tmp/
mkdir -p run/{logs,data,maps}
shopt -s globstar nullglob
ls **/*.urdf
```

### 3. Working with Text and Data

#### 3.1 Viewing Files

```bash
cat file.txt            # print entire file
less file.txt           # pager: /search, n/N next/prev, G end, g start, q quit
head -n 20 file.txt
tail -n 50 file.txt
tail -f /var/log/syslog # follow appended output (Ctrl+C to stop)
tail -F app.log         # follow, and re-open if the file is rotated
wc -l file.txt          # line count
```

#### 3.2 Searching: `grep`, `find`, and Friends

```bash
grep -n "ERROR" app.log                  # line numbers
grep -rn --include="*.py" "cmd_vel" src/ # recursive with file filter
grep -E "warn|error" app.log             # extended regex
grep -i -C 3 "timeout" app.log           # 3 lines of context, case-insensitive
grep -v "DEBUG" app.log                  # invert match
grep -c "collision" app.log              # count matching lines
rg "cmd_vel" src/                        # ripgrep (separate install; fast)
```

```bash
find . -name "*.launch.py"                       # by name
find . -type f -mtime -1                         # modified in the last day
find . -type f -size +100M                       # larger than 100 MB
find . -name "*.log" -mtime +7 -delete           # delete old logs (verify first without -delete)
find . -name "*.py" -print0 | xargs -0 grep -l "rclpy"
find . -type f -name "*.sh" -exec chmod +x {} +
```

`-print0` with `xargs -0` handles file names with spaces and newlines safely.

#### 3.3 Text Processing

| Tool | Purpose | Example |
| --- | --- | --- |
| `cut` | Extract fields or columns | `cut -d, -f1,3 data.csv` |
| `sort` | Sort lines | `sort -n -k2 file` |
| `uniq` | Collapse adjacent duplicates (sort first) | `sort file | uniq -c` |
| `tr` | Translate or delete characters | `tr -d '\r' < win.txt > unix.txt` |
| `sed` | Stream editor | `sed -i 's/old/new/g' file` |
| `awk` | Field-oriented processing | `awk -F, '{s+=$2} END {print s}' data.csv` |
| `jq` | JSON processing (separate install) | `jq '.pose.x' msg.json` |
| `yq` | YAML processing (separate install; several incompatible variants exist) | `yq '.robot.name' cfg.yaml` |
| `diff` | Compare files | `diff -u a.yaml b.yaml` |
| `column` | Align columns | `column -t -s, data.csv` |
| `paste`, `join` | Merge files by line or key |  |

**Example: summarize error sources from a log**

```bash
grep -E "\[(ERROR|WARN)\]" robot.log \
| awk '{print $3}' \
| sort \
| uniq -c \
| sort -rn \
| head
```

**Output (illustrative)**

```text
     42 [lidar_driver]
     17 [motor_ctrl]
      5 [planner]
```

**Example: compute the mean of a CSV column**

```bash
awk -F, 'NR>1 {sum+=$2; n++} END {if (n) printf "mean=%.3f n=%d\n", sum/n, n}' latency.csv
```

**Note:** `sed -i` edits in place and syntax differs between GNU and BSD/macOS `sed` (`-i ''` on macOS). Make a backup with `sed -i.bak ...` when unsure.

### 4. Streams, Redirection, and Pipes

#### 4.1 Standard Streams

| Stream | File descriptor | Default | Purpose |
| --- | --- | --- | --- |
| stdin | 0 | keyboard | Input |
| stdout | 1 | terminal | Normal output |
| stderr | 2 | terminal | Errors and diagnostics |

```bash
cmd > out.txt            # stdout to file (truncate)
cmd >> out.txt           # append
cmd 2> err.txt           # stderr to file
cmd > all.txt 2>&1       # both to same file (portable form)
cmd &> all.txt           # Bash shorthand for both
cmd 2>/dev/null          # discard errors
cmd < input.txt          # stdin from file
cmd | tee out.txt        # display and save
cmd |& tee out.txt       # pipe both stdout and stderr (Bash)
```

**Note:** Order matters: `cmd > f 2>&1` sends both to `f`, while `cmd 2>&1 > f` sends stderr to the original stdout (terminal) and only stdout to `f`.

#### 4.2 Pipelines

A pipeline connects the stdout of each command to the stdin of the next, and the commands run concurrently.

```mermaid
flowchart LR
    A[cat sensor.log] -->|stdout| B[grep ERROR]
    B -->|stdout| C[sort]
    C -->|stdout| D[uniq -c]
    D -->|stdout| E[terminal / file]
    B -.stderr.-> F[terminal]
    C -.stderr.-> F
```

#### 4.3 Here-Documents, Here-Strings, and Process Substitution

```bash
# here-document: multi-line input
cat > config.yaml <<'EOF'
robot:
  name: arm01
  max_speed: 0.5
EOF

# here-string
grep "arm" <<< "arm01 arm02 base"

# process substitution: treat command output as a file
diff <(sort a.txt) <(sort b.txt)
```

Quoting the delimiter (`<<'EOF'`) prevents variable expansion inside the block.

### 5. Variables, Quoting, and Expansion

#### 5.1 Variables and Environment

```bash
name="arm01"              # no spaces around =
echo "$name"
export ROBOT_ID=7         # visible to child processes
env | sort                # list environment
printenv PATH
unset name
readonly VERSION="1.2.0"
```

| Variable | Meaning |
| --- | --- |
| `PATH` | Directories searched for executables |
| `HOME` | Home directory |
| `PWD`, `OLDPWD` | Current and previous directory |
| `USER` | Current user |
| `?` | Exit status of last command |
| `$$` | PID of current shell |
| `$!` | PID of last background job |
| `LD_LIBRARY_PATH` | Extra shared library search paths |
| `ROS_DOMAIN_ID` | ROS 2 discovery domain (when using ROS 2) |

#### 5.2 Quoting Rules

| Form | Behavior |
| --- | --- |
| `'single'` | Literal text; nothing expands |
| `"double"` | Variables, command substitution, and arithmetic expand; word splitting and globbing do not |
| Unquoted | Word splitting and globbing apply after expansion |
| `\` | Escapes the next character |

```bash
file="my log.txt"
ls $file        # WRONG: splits into "my" and "log.txt"
ls "$file"      # correct
```

**Key Points**

- Quote every variable expansion (`"$var"`) unless deliberate splitting is intended.
- Use arrays for lists of arguments instead of space-separated strings.

```bash
args=(--rate 10 --topic "/scan front")
my_tool "${args[@]}"
```

#### 5.3 Parameter Expansion

| Syntax | Result |
| --- | --- |
| `${var:-default}` | Use `default` if unset or empty |
| `${var:=default}` | Assign `default` if unset or empty |
| `${var:?message}` | Exit with error if unset or empty |
| `${#var}` | Length |
| `${var%pattern}` | Remove shortest matching suffix |
| `${var%%pattern}` | Remove longest matching suffix |
| `${var#pattern}` | Remove shortest matching prefix |
| `${var##pattern}` | Remove longest matching prefix |
| `${var/old/new}` | Replace first match |
| `${var//old/new}` | Replace all matches |

```bash
path="/home/user/ws/config/arm.yaml"
echo "${path##*/}"      # arm.yaml  (basename)
echo "${path%/*}"       # /home/user/ws/config  (dirname)
echo "${path%.yaml}"    # /home/user/ws/config/arm
```

#### 5.4 Command Substitution and Arithmetic

```bash
today=$(date +%Y%m%d)
count=$(grep -c ERROR app.log)
echo $(( count * 2 + 1 ))
mkdir -p "logs/$today"
```

Prefer `$(...)` over backticks because it nests and reads more clearly.

### 6. Processes and Job Control

#### 6.1 Inspecting Processes

```bash
ps aux                              # all processes (BSD style)
ps -eo pid,ppid,stat,pcpu,pmem,comm --sort=-pcpu | head
pgrep -a ros                        # find by name pattern
pstree -p                           # process tree
top                                 # interactive monitor
htop                                # improved monitor (separate install)
uptime                              # load averages
free -h                             # memory
vmstat 1 5                          # system stats every second, 5 samples
lsof -p <pid>                       # open files
lsof -i :11311                      # who uses a network port
ss -tulpn                           # listening sockets with owning processes
```

Process states in `STAT`: `R` running, `S` sleeping, `D` uninterruptible sleep (often I/O), `T` stopped, `Z` zombie.

#### 6.2 Signals and Termination

| Signal | Number | Default action | Typical use |
| --- | --- | --- | --- |
| `SIGINT` | 2 | Terminate | Ctrl+C |
| `SIGTERM` | 15 | Terminate | Polite shutdown request |
| `SIGKILL` | 9 | Terminate (cannot be caught) | Last resort |
| `SIGHUP` | 1 | Terminate | Terminal closed; often "reload config" for daemons |
| `SIGSTOP` / `SIGTSTP` | 19 / 20 | Stop | Ctrl+Z (TSTP) |
| `SIGCONT` | 18 | Continue | Resume stopped process |
| `SIGUSR1/2` | 10 / 12 | Terminate unless handled | Application-defined |

```bash
kill <pid>              # SIGTERM
kill -INT <pid>         # like Ctrl+C
kill -9 <pid>           # SIGKILL, no cleanup possible
pkill -f "my_node"      # match full command line
killall my_node
```

**Key Points**

- Send `SIGINT` or `SIGTERM` first so the program can stop motors, close devices, and flush logs. `SIGKILL` skips cleanup and can leave hardware in its last commanded state. [Inference: whether actuators hold or coast after abrupt termination depends on the driver and hardware.]
- Robot control software should include an independent safety layer (hardware e-stop, watchdogs) rather than relying on graceful shell termination.

#### 6.3 Job Control

```bash
long_task &            # run in background
jobs                   # list shell jobs
fg %1                  # bring job 1 to foreground
bg %1                  # resume job 1 in background
# Ctrl+Z suspends foreground job; Ctrl+C interrupts it
nohup ./collector.sh > collector.log 2>&1 &   # survive terminal hangup
disown %1              # remove job from shell's job table
```

For anything that must outlive an SSH session, prefer `tmux`, `screen`, or a `systemd` service over `nohup`.

#### 6.4 Priorities and CPU Affinity

```bash
nice -n 10 ./batch_job              # lower priority (higher nice value)
renice -n 5 -p <pid>
taskset -c 2,3 ./planner            # pin to CPU cores 2 and 3
chrt -f 50 ./control_loop           # real-time FIFO priority 50 (needs privileges)
```

Real-time scheduling requires appropriate privileges and a suitable kernel configuration; misuse can starve the system.

### 7. Users, Permissions, and Privilege

#### 7.1 Permission Model

`ls -l` shows the mode string, for example `-rwxr-x--- 1 alice robotics 4096 Sep 29 09:00 run.sh`.

| Position | Meaning |
| --- | --- |
| 1st char | Type: `-` file, `d` directory, `l` symlink, `c`/`b` device |
| Next 9 chars | Owner, group, and others permissions as `rwx` triples |

| Bit | File | Directory |
| --- | --- | --- |
| `r` (4) | Read contents | List entries |
| `w` (2) | Modify contents | Create, delete, rename entries |
| `x` (1) | Execute | Enter (`cd`) and access entries |

$$\text{mode} = 4r + 2w + 1x \quad\text{per class; e.g. } 750 = \text{rwx}\;\text{r-x}\;\text{---}$$

```bash
chmod 750 run.sh
chmod u+x,g-w script.sh
chmod -R g+rX shared_dir/      # capital X: execute only on directories/already-executable files
chown alice:robotics data/
chown -R alice: ~/ws
umask                          # default permission mask
id                             # uid, gid, groups
groups
```

Special bits: setuid (`4000`), setgid (`2000`, on directories new files inherit the group), sticky (`1000`, as on `/tmp`, only owners can delete their files).

#### 7.2 Device Access and Groups

Hardware nodes are guarded by group ownership. Common groups (names vary by distribution): `dialout` (serial ports), `video` (cameras), `plugdev` (removable devices), `i2c`, `gpio`, `input`.

```bash
ls -l /dev/ttyUSB0
sudo usermod -aG dialout "$USER"     # add user to a group (re-login required)
groups                               # verify after re-login
udevadm info -a -n /dev/ttyUSB0      # attributes for writing udev rules
```

Persistent, stable device names use udev rules:

```text
# /etc/udev/rules.d/99-lidar.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", SYMLINK+="lidar", MODE="0660", GROUP="dialout"
```

```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
```

#### 7.3 `sudo` Safety

- Use `sudo` for individual commands rather than a long-lived root shell.
- Avoid `chmod 777`; grant the specific group or user access instead.
- Never pipe untrusted downloads directly into `sudo bash`; download, inspect, then run.
- Edit sudoers with `visudo`, which validates syntax.
- Do not run development tools (`pip install`, `colcon build`) as root unless required, as root-owned files in home directories cause later permission errors.

### 8. Package Management and Software Installation

| Family | Tool | Example |
| --- | --- | --- |
| Debian, Ubuntu | `apt` | `sudo apt update && sudo apt install build-essential` |
| Fedora, RHEL | `dnf` | `sudo dnf install gcc-c++` |
| Arch | `pacman` | `sudo pacman -S base-devel` |
| Alpine | `apk` | `apk add build-base` |

```bash
apt search "serial"
apt show python3-serial
apt list --installed | grep ros
dpkg -L package_name         # files installed by a package
dpkg -S /usr/bin/python3     # which package owns a file
apt-mark hold package_name   # prevent upgrades of a validated dependency
```

**Key Points**

- Pin or hold versions on deployed robots so an unattended upgrade cannot change validated behavior.
- Use Python virtual environments (`python3 -m venv .venv`) for Python dependencies rather than installing system-wide with `pip`.
- Record installed package sets (`dpkg --get-selections`, `pip freeze`) for reproducibility.

### 9. Networking and Remote Access from the Shell

#### 9.1 Diagnostics

```bash
ip -br addr                 # interfaces and addresses (brief)
ip route                    # routing table
ping -c 4 192.168.1.10
traceroute 192.168.1.10     # path (separate install on some systems)
ss -tulpn                   # listening ports
nc -zv 192.168.1.10 22      # test TCP port reachability
curl -sS -i http://robot.local:8080/status
dig example.com             # DNS lookup
sudo tcpdump -i eth0 -n port 5683    # packet capture (privileged)
nmcli device status         # NetworkManager status
```

#### 9.2 SSH

```bash
ssh user@192.168.1.50
ssh -i ~/.ssh/id_ed25519 user@robot
ssh-keygen -t ed25519 -C "alice@workstation"
ssh-copy-id user@robot
scp results.csv user@robot:/home/user/
rsync -avz --progress ./ws/ user@robot:~/ws/
rsync -avz --delete --dry-run ./ws/ user@robot:~/ws/   # preview deletions first
ssh -L 8888:localhost:8888 user@robot       # local port forward
ssh -J jump@gateway user@robot              # jump host
```

```text
# ~/.ssh/config
Host robot-arm
    HostName 192.168.1.50
    User operator
    IdentityFile ~/.ssh/id_ed25519
    ServerAliveInterval 30
    ServerAliveCountMax 3
```

After adding the entry, `ssh robot-arm` and `rsync ... robot-arm:` use these settings.

**Key Points**

- Prefer key-based authentication and disable password login on production robots (`PasswordAuthentication no` in `sshd_config`).
- Use `rsync --dry-run` before any `--delete` synchronization.
- Use `tmux` on the remote host so long-running work survives disconnects.

#### 9.3 Terminal Multiplexing with tmux

```bash
tmux new -s robot           # new session
tmux ls
tmux attach -t robot
# Inside tmux (default prefix Ctrl+b):
#   %  split vertically     "  split horizontally
#   o  next pane            d  detach
#   c  new window           n/p next/previous window
```

### 10. Services, Logs, and System Inspection

#### 10.1 `systemd`

```bash
systemctl status robot-driver.service
sudo systemctl start|stop|restart robot-driver.service
sudo systemctl enable --now robot-driver.service   # start now and at boot
systemctl list-units --type=service --state=failed
systemctl list-timers
```

An example unit for a robotics service:

```ini
# /etc/systemd/system/robot-driver.service
[Unit]
Description=Robot base driver
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=robot
Group=robot
WorkingDirectory=/opt/robot
ExecStart=/opt/robot/bin/base_driver --config /etc/robot/base.yaml
Restart=on-failure
RestartSec=2
KillSignal=SIGINT
TimeoutStopSec=10
Environment=ROS_DOMAIN_ID=7

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now robot-driver.service
```

#### 10.2 Logs

```bash
journalctl -u robot-driver.service -f              # follow a service
journalctl -u robot-driver.service --since "1 hour ago"
journalctl -p err -b                               # errors since boot
journalctl -k                                      # kernel messages
dmesg -w                                           # follow kernel ring buffer (may need privileges)
```

`dmesg` is valuable for hardware events: USB enumeration, brown-outs, disk errors, and driver messages.

#### 10.3 Hardware and Kernel Inspection

```bash
lscpu
lsblk
lsusb
lspci
lsmod                               # loaded kernel modules
uname -a                            # kernel version
cat /proc/cpuinfo | grep -m1 "model name"
cat /proc/meminfo | head
cat /sys/class/thermal/thermal_zone0/temp   # millidegrees Celsius (path and availability vary by platform)
v4l2-ctl --list-devices             # cameras (v4l-utils package)
```

### 11. Shell Scripting

#### 11.1 Script Skeleton with Safe Defaults

```bash
#!/usr/bin/env bash
# deploy.sh — sync workspace to a robot and restart the service
set -Eeuo pipefail
IFS=$'\n\t'

usage() {
  cat <<EOF
Usage: ${0##*/} <host> [--dry-run]
EOF
}

cleanup() {
  local rc=$?
  [[ -n "${TMPDIR_LOCAL:-}" ]] && rm -rf "${TMPDIR_LOCAL}"
  exit "$rc"
}
trap cleanup EXIT
trap 'echo "Error on line $LINENO" >&2' ERR

[[ $# -ge 1 ]] || { usage; exit 2; }
host="$1"; shift
dry_run=0
[[ "${1:-}" == "--dry-run" ]] && dry_run=1

TMPDIR_LOCAL="$(mktemp -d)"

rsync_opts=(-az --delete --exclude ".git" --exclude "build/")
(( dry_run )) && rsync_opts+=(--dry-run --itemize-changes)

rsync "${rsync_opts[@]}" ./ "${host}:/opt/robot/"

if (( ! dry_run )); then
  ssh "$host" "sudo systemctl restart robot-driver.service"
  echo "Deployed to ${host}"
fi
```

| Option | Effect |
| --- | --- |
| `set -e` | Exit when a command fails (with known caveats in conditionals and pipelines) |
| `set -u` | Treat unset variables as errors |
| `set -o pipefail` | A pipeline fails if any stage fails |
| `set -E` | ERR trap is inherited by functions |
| `set -x` | Trace each command (debugging) |
| `trap ... EXIT` | Run cleanup on exit |

**Note:** `set -e` has surprising edge cases (commands in `if` conditions, `&&`/`||` lists, subshells), so it is a safety net rather than a substitute for explicit error handling.

#### 11.2 Conditionals and Loops

```bash
if [[ -f "$file" && -r "$file" ]]; then
  echo "readable file"
elif [[ -d "$file" ]]; then
  echo "directory"
else
  echo "missing"
fi

# common tests: -e exists, -f file, -d dir, -s non-empty, -x executable,
# -z empty string, -n non-empty string, == pattern match in [[ ]], =~ regex

for f in config/*.yaml; do
  [[ -e "$f" ]] || continue
  echo "Validating $f"
done

while IFS= read -r line; do
  echo "line: $line"
done < input.txt

for i in {1..5}; do echo "attempt $i"; done

case "$1" in
  start) echo "starting" ;;
  stop)  echo "stopping" ;;
  *)     echo "usage: $0 {start|stop}" >&2; exit 2 ;;
esac
```

Use `[[ ... ]]` in Bash for safer tests; use `[ ... ]` only for POSIX `sh` portability.

#### 11.3 Functions and Exit Codes

```bash
wait_for_port() {
  local host="$1" port="$2" timeout="${3:-30}"
  local i
  for ((i = 0; i < timeout; i++)); do
    if nc -z "$host" "$port" 2>/dev/null; then
      return 0
    fi
    sleep 1
  done
  echo "Timeout waiting for ${host}:${port}" >&2
  return 1
}

wait_for_port 192.168.1.50 22 60 || exit 1
```

Exit code `0` means success; non-zero means failure. Conventional codes: `1` general error, `2` misuse, `126` not executable, `127` command not found, `128+N` killed by signal N (for example `130` for `SIGINT`).

#### 11.4 Argument Parsing

```bash
while getopts ":r:t:h" opt; do
  case "$opt" in
    r) rate="$OPTARG" ;;
    t) topic="$OPTARG" ;;
    h) usage; exit 0 ;;
    \?) echo "Invalid option: -$OPTARG" >&2; exit 2 ;;
    :)  echo "Option -$OPTARG needs a value" >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
```

#### 11.5 Linting and Testing Scripts

```bash
shellcheck deploy.sh          # static analysis (separate install)
shfmt -d deploy.sh            # formatting diff (separate install)
bash -n deploy.sh             # syntax check only
bats tests/                   # Bash Automated Testing System (separate install)
```

When logic grows beyond a few dozen lines, data parsing becomes complex, or portability matters, move to Python or another language and keep shell for orchestration.

### 12. Environment, Startup Files, and Customization

| File | Read by |
| --- | --- |
| `/etc/profile`, `~/.profile`, `~/.bash_profile` | Login shells |
| `~/.bashrc` | Interactive non-login Bash shells (often sourced from the login profile) |
| `~/.bash_logout` | Login shell on exit |
| `/etc/environment` | Set system-wide variables (plain `KEY=value`, not a shell script) |

```bash
# ~/.bashrc excerpts
export EDITOR=vim
export HISTSIZE=50000
export HISTCONTROL=ignoreboth:erasedups
shopt -s histappend checkwinsize

alias ll='ls -alFh'
alias gs='git status -sb'

# Source a ROS 2 environment only if installed
if [[ -f /opt/ros/humble/setup.bash ]]; then
  source /opt/ros/humble/setup.bash
fi

# Prompt showing exit status and git branch would be added here
```

**Key Points**

- `source file` (or `. file`) runs a script in the **current** shell, which is required for scripts that export environment variables, such as framework setup scripts. Running it as `./setup.bash` executes in a child process and the variables vanish.
- Sourcing several conflicting workspaces in one shell causes hard-to-diagnose issues; start a clean shell before switching environments.
- Keep aliases for interactive use only. Do not rely on them in scripts, where they are not expanded by default.

### 13. Interactive Efficiency

#### 13.1 Line Editing Shortcuts (Readline defaults)

| Keys | Action |
| --- | --- |
| `Ctrl+A` / `Ctrl+E` | Start / end of line |
| `Alt+B` / `Alt+F` | Back / forward one word |
| `Ctrl+W` | Delete previous word |
| `Ctrl+U` / `Ctrl+K` | Delete to start / end of line |
| `Ctrl+R` | Reverse search history |
| `Ctrl+L` | Clear screen |
| `Ctrl+C` | Interrupt |
| `Ctrl+D` | End of input (exit shell on empty line) |
| `Tab` | Complete; double-tap to list options |
| `Alt+.` | Insert last argument of previous command |

#### 13.2 History Expansion

```bash
history | tail
!!               # repeat last command
sudo !!          # repeat last command with sudo
!$               # last argument of previous command
!grep            # most recent command starting with grep
^old^new         # repeat last command replacing old with new
```

History expansion is convenient interactively, but avoid it in scripts.

### 14. Archiving, Compression, and Checksums

```bash
tar -czf logs.tar.gz logs/          # create gzip archive
tar -xzf logs.tar.gz -C /tmp/       # extract to directory
tar -tf logs.tar.gz                 # list contents
zip -r data.zip data/
unzip -l data.zip
gzip -k big.log                     # keep original
xz -9 big.log                       # stronger compression, slower
sha256sum firmware.bin > firmware.bin.sha256
sha256sum -c firmware.bin.sha256    # verify integrity
```

### 15. Scheduling and Automation

#### 15.1 cron and systemd Timers

```bash
crontab -e            # edit user crontab
crontab -l
```

```text
# m h dom mon dow  command
*/5 * * * *  /opt/robot/bin/health_check.sh >> /var/log/robot/health.log 2>&1
0 2 * * *    /opt/robot/bin/rotate_logs.sh
```

Cron runs with a minimal environment (`PATH` is short and shell profiles are not sourced), so use absolute paths and set required variables inside the script. `systemd` timers offer better logging, dependency handling, and missed-run catch-up (`Persistent=true`).

```ini
# /etc/systemd/system/health-check.timer
[Unit]
Description=Run health check every 5 minutes

[Timer]
OnBootSec=1min
OnUnitActiveSec=5min
Persistent=true

[Install]
WantedBy=timers.target
```

#### 15.2 `watch`, `timeout`, and `flock`

```bash
watch -n 1 'cat /sys/class/thermal/thermal_zone0/temp'
timeout 30s ./self_test.sh           # kill after 30 seconds
flock -n /tmp/deploy.lock ./deploy.sh   # prevent concurrent runs
```

### 16. Debugging and Performance Diagnosis

#### 16.1 Diagnosing a Misbehaving Process

```mermaid
flowchart TD
    A[Symptom: node slow or unresponsive] --> B[Check load and memory: uptime, free -h, top]
    B --> C{CPU bound?}
    C -- Yes --> D[perf top / pidstat -u / check affinity and priority]
    C -- No --> E{Memory pressure or swap?}
    E -- Yes --> F[ps sort by mem, smem, check OOM in dmesg or journalctl -k]
    E -- No --> G{I/O wait high?}
    G -- Yes --> H[iostat -x 1, iotop, check disk and logging volume]
    G -- No --> I{Network issue?}
    I -- Yes --> J[ss, ip -s link, ping, tcpdump]
    I -- No --> K[strace -p PID, logs, gdb / core dump]
```

```bash
top -H -p <pid>               # per-thread CPU
pidstat -u -r -d 1            # CPU, memory, I/O per process (sysstat package)
iostat -x 1                   # disk statistics (sysstat package)
strace -f -tt -p <pid>        # trace system calls (privileges required)
strace -c ./tool              # syscall summary
ltrace ./tool                 # library calls
lsof +D /var/log/robot        # who has files open in a directory
journalctl -k | grep -i "out of memory"
```

#### 16.2 Core Dumps and Crashes

```bash
ulimit -c unlimited                  # allow core files in this shell
coredumpctl list                     # systemd-managed core dumps
coredumpctl gdb <pid-or-name>
gdb ./binary core
```

### 17. Security Hygiene at the Command Line

**Key Points**

- Do not embed passwords or tokens in command lines: arguments are visible in `ps` and shell history. Use environment files with restricted permissions, credential stores, or secret managers.
- Set restrictive permissions on secrets: `chmod 600 ~/.ssh/id_ed25519 secrets.env`.
- Verify downloads with checksums or signatures before executing them.
- Keep the system patched, but stage updates on a test unit before applying them to production robots.
- Limit exposed services (`ss -tulpn` regularly) and use a host firewall (`ufw`, `nftables`).
- Use `umask 027` or stricter for directories holding logs and datasets that may contain sensitive information.
- Prefer non-root service accounts, and use `systemd` hardening options (`NoNewPrivileges=`, `ProtectSystem=`, `PrivateTmp=`) where compatible.
- Avoid leaking secrets when sharing terminal output; redact tokens and IP addresses as policy requires.

```bash
sudo ufw default deny incoming
sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp
sudo ufw enable
```

Firewall rules on a remote robot can lock you out; confirm the SSH rule exists before enabling.

### 18. Common Pitfalls and Solutions

| Pitfall | Cause | Resolution |
| --- | --- | --- |
| `command not found` | Not in `PATH`, not installed, or typo | `type cmd`, `echo $PATH`, install package |
| `Permission denied` on script | Missing execute bit | `chmod +x script.sh` |
| `Permission denied` on `/dev/ttyUSB0` | User not in device group | `sudo usermod -aG dialout $USER`, re-login |
| `bad interpreter: ^M` | Windows CRLF line endings | `sed -i 's/\r$//' script.sh` or `dos2unix` |
| Variables lost after running setup script | Executed instead of sourced | Use `source setup.bash` |
| Word splitting on spaces in names | Unquoted expansion | Quote variables; use arrays; `find -print0` |
| Cron job works manually but not in cron | Minimal environment | Absolute paths; set env in script; log output |
| Script continues after failure | No `set -e` or unchecked pipeline | `set -Eeuo pipefail`; check exit codes |
| Disk full stops the robot | Unbounded logs or bags | `logrotate`, quotas, `df -h` monitoring, separate data partition |
| `Text file busy` on deploy | Replacing a running binary | Stop the service first, or install to a new path and switch a symlink atomically |
| `rm` removed the wrong files | Unquoted glob or unset variable | `${VAR:?}` guards, dry run with `ls` or `echo` first |
| Hung SSH session | Network drop | `ServerAliveInterval`, `tmux`, `~.` to kill the session |
| `sudo` environment differs | `sudo` resets environment | `sudo -E` (with care) or pass variables explicitly: `sudo VAR=value cmd` |

**Escape sequence for a frozen SSH session:** press Enter, then `~` followed by `.`.

### 19. Worked Example: Field Diagnosis and Log Report on a Robot

**Scenario:** A mobile robot intermittently stops mid-mission. The engineer connects over SSH, gathers evidence, summarizes errors, and archives the results, using safe and repeatable commands.

**Step 1 – Connect and start a persistent session.**

```bash
ssh robot-arm
tmux new -s diag
```

**Step 2 – Check system health.**

```bash
uptime
free -h
df -h /
sensors 2>/dev/null || cat /sys/class/thermal/thermal_zone*/temp
systemctl --failed
```

**Output (illustrative)**

```text
 09:41:12 up 3 days,  2:11,  2 users,  load average: 0.85, 0.72, 0.60
               total        used        free      shared  buff/cache   available
Mem:           7.6Gi       3.1Gi       1.2Gi       120Mi       3.3Gi       4.2Gi
Filesystem      Size  Used Avail Use% Mounted on
/dev/mmcblk0p2   58G   57G  300M  99% /
0 loaded units listed.
```

The root filesystem is nearly full, which is a plausible cause of write failures and stops.

**Step 3 – Find what is consuming space.**

```bash
sudo du -xh --max-depth=2 /var /home /opt 2>/dev/null | sort -h | tail -n 10
```

**Step 4 – Confirm the failure pattern in the service journal.**

```bash
journalctl -u robot-driver.service --since "6 hours ago" -p warning \
| awk '{ $1=$2=$3=""; print }' \
| sed -E 's/[0-9]+(\.[0-9]+)?/N/g' \
| sort | uniq -c | sort -rn | head
```

The `sed` step replaces numbers with `N` so messages differing only in values group together.

**Step 5 – Look for kernel-level hardware events around the stops.**

```bash
journalctl -k --since "6 hours ago" | grep -Ei "usb|i/o error|under-voltage|oom|ext4"
```

**Step 6 – Preview, then remove old rotated logs (safe cleanup).**

```bash
find /var/log/robot -name "*.log.*" -mtime +14 -print          # preview
find /var/log/robot -name "*.log.*" -mtime +14 -print -delete  # act after review
```

**Step 7 – Bundle evidence for the team with a checksum.**

```bash
ts=$(date +%Y%m%d-%H%M)
out="diag-${HOSTNAME}-${ts}"
mkdir -p "/tmp/${out}"
{ uptime; free -h; df -h; systemctl --failed; } > "/tmp/${out}/health.txt" 2>&1
journalctl -u robot-driver.service --since "6 hours ago" > "/tmp/${out}/driver.log"
journalctl -k --since "6 hours ago" > "/tmp/${out}/kernel.log"
tar -czf "/tmp/${out}.tar.gz" -C /tmp "${out}"
sha256sum "/tmp/${out}.tar.gz" | tee "/tmp/${out}.tar.gz.sha256"
```

**Step 8 – Retrieve the bundle to a workstation.**

```bash
scp robot-arm:/tmp/diag-*.tar.gz* ./diagnostics/
sha256sum -c ./diagnostics/diag-*.tar.gz.sha256
```

The checksum file stores a path from the robot, so run verification with a working directory or edited path that matches the local file location if `sha256sum -c` reports the file as missing.

**Conclusion**

Proficiency with the Linux command line comes from mastering a small set of composable ideas: everything is a file or a process, programs communicate through streams and exit codes, and small tools combine through pipes. On robotics and automation systems, those ideas become concrete skills: navigating device and log paths, controlling processes and signals safely, managing permissions for hardware, operating services with `systemd`, reaching machines through SSH and tmux, and writing defensive scripts that fail loudly and clean up after themselves. Adopting habits such as quoting variables, previewing destructive commands, pinning software versions, and keeping secrets out of command lines makes work faster and safer. Commands, package names, and file paths vary by distribution and version, so confirm details against the target system's documentation.

**Related Topics**

- File permissions, ACLs, and Linux capabilities in depth
- Process scheduling, real-time kernels (PREEMPT_RT), and CPU isolation
- `systemd` unit design, dependencies, sandboxing, and journald configuration
- udev rules, device naming, and hardware interfaces (serial, CAN, I2C, SPI, USB)
- Linux networking: interfaces, VLANs, time synchronization (chrony, PTP), and firewalls
- Containers and Docker for robotics development and deployment
- Bash scripting best practices, ShellCheck, and testing with Bats
- Python scripting for automation and tooling
- Storage management: partitions, filesystems, LVM, read-only root, and log rotation
- Performance profiling and tracing (perf, eBPF, ftrace)