#!/usr/bin/env bash
# H4nY Kernel diagnostics v1.2 — MX Linux / Android / onclite
# Read-only device queries. Raw device output is never written to disk.
# Usage: bash h4ny-kernel-diagnostics.sh [--root] [local-output-directory]
# Optional multi-device selection: ANDROID_SERIAL in the environment.
set -uo pipefail
umask 077
export LC_ALL=C

if [[ ${1:-} == --help || ${1:-} == -h ]]; then
    printf '%s\n' 'Usage: bash h4ny-kernel-diagnostics.sh [--root] [local-output-directory]' \
        'Default: ./diagnostics; optional ANDROID_SERIAL selects an ADB device.' \
        '--root: ask BakaSU for authorized root access; read-only kernel diagnostics.' \
        'Exit: 0 = core data collected; 1 = setup/device error; 2 = incomplete core data or requested root unavailable.'
    exit 0
fi
ROOT_MODE=0
if [[ ${1:-} == --root ]]; then ROOT_MODE=1; shift; fi
if (( $# > 1 )) || [[ ${1:-} == -* ]]; then
    echo 'ERROR: usage: h4ny-kernel-diagnostics.sh [--root] [local-output-directory]' >&2
    exit 1
fi
for tool in adb python3 timeout date mkdir mktemp tee; do
    command -v "$tool" >/dev/null 2>&1 || { echo "ERROR: missing tool: $tool" >&2; exit 1; }
done
BASE=${1:-./diagnostics}
# Do not create a report on a non-target device.
if [[ $(timeout 12s adb get-state 2>/dev/null) != device ]]; then
    echo 'ERROR: ADB device unavailable, unauthorized, offline, in recovery, or multiple devices connected.' >&2
    echo 'Unlock the phone, confirm USB debugging, and select one device if necessary.' >&2
    exit 1
fi
DEVICE=$(timeout 12s adb shell getprop ro.product.device 2>/dev/null) || exit 1
DEVICE=${DEVICE//$'\r'/}
case "$DEVICE" in
    onclite|onc) ;;
    *) echo 'ERROR: device is not recognized as onclite/onc. No report created.' >&2; exit 1 ;;
esac
mkdir -p -- "$BASE" || exit 1
DIR=$(mktemp -d -- "$BASE/h4ny-$(date +%Y%m%d-%H%M%S)-XXXXXX") || exit 1
REPORT="$DIR/report.txt"
: > "$REPORT" || exit 1

# Strict allowlists: no raw log lines, package names, IPs, serials, user names,
# battery history, app-level usage, build host, or command-line properties.
# stderr from ADB is discarded; only generic availability is reported.
FILTER=$(cat <<'PY'
import re, sys
mode = sys.argv[1]
s = sys.stdin.read().replace("\r", "")
t = s.strip()
out = []
def add(k, v):
    out.append(f"{k}: {v}")
def scalar(pattern, label):
    if re.fullmatch(pattern, t):
        add(label, t)
def duration_ms(value):
    # AOSP format: 1d 2h 3m 4s 567ms (compact variants also accepted).
    value = value.strip()
    parts = re.findall(r"(\d+)\s*(ms|d|h|m|s)", value)
    if not parts or re.sub(r"\d+\s*(?:ms|d|h|m|s)|\s+", "", value):
        return None
    scale = {"d":86400000,"h":3600000,"m":60000,"s":1000,"ms":1}
    return sum(int(n)*scale[u] for n,u in parts)
if mode == "kernel":
    # Output only the known project's release form; arbitrary localversion
    # suffixes are intentionally not printed.
    if re.fullmatch(r"4\.9\.337-H4nY-v[0-9.]+-(?:alpha|beta|stable)(?:-g[a-f0-9]{7,40})?(?:-dirty)?", t):
        add("kernel_release", t)
        add("expected_alpha_build", "YES" if t == "4.9.337-H4nY-v0.1-alpha-gebd053b6f57e" else "NO")
        add("git_dirty_suffix", "YES" if t.endswith("-dirty") else "NO")
    elif re.match(r"^\d+\.\d+\.\d+", t):
        add("kernel_release_family", re.match(r"^\d+\.\d+\.\d+", t).group())
        add("expected_alpha_build", "NO (custom suffix withheld)")
elif mode == "android":
    scalar(r"[0-9]{1,3}(?:\.[0-9]{1,3}){0,2}", "android_release")
elif mode == "boot":
    scalar(r"[01]", "boot_completed")
elif mode == "selinux":
    scalar(r"Enforcing|Permissive|Disabled", "selinux")
elif mode == "uptime":
    m = re.fullmatch(r"(\d+(?:\.\d+)?)\s+\d+(?:\.\d+)?", t)
    if m: add("uptime_since_boot_seconds", m.group(1))
elif mode == "battery":
    fields = {"level":"level_percent", "temperature":"temperature_tenths_C",
              "voltage":"voltage_mV", "status":"status_code",
              "health":"health_code", "AC powered":"AC_powered",
              "USB powered":"USB_powered", "Wireless powered":"wireless_powered"}
    for line in s.splitlines():
        k, sep, v = line.strip().partition(":")
        v = v.strip()
        if sep and k in fields and re.fullmatch(r"-?\d{1,9}|true|false", v):
            add(fields[k], v)
elif mode == "sleep":
    # Do NOT use --checkin or --reset. Only matched timing fields are retained.
    for title, key in [("Time on battery", "on_battery"),
                       ("Time on battery screen off", "screen_off_on_battery")]:
        m = re.search(r"^\s*" + re.escape(title) +
                      r":\s*([^,\n]+?)\s+realtime\s*,\s*([^,\n]+?)\s+uptime\b", s, re.M | re.I)
        # Some Android versions append percentages immediately after realtime.
        if not m:
            m = re.search(r"^\s*" + re.escape(title) +
                          r":\s*([^,\n]+?)\s+realtime(?:\s*\([^\n)]*\))?\s*,\s*([^,\n]+?)\s+uptime\b", s, re.M | re.I)
        if m:
            a, b = map(duration_ms, m.groups())
            if a is not None and b is not None and 0 <= b <= a:
                add(key+"_realtime_ms", a)
                add(key+"_awake_ms", b)
                add(key+"_sleep_estimate_percent", f"{100*(a-b)/a:.1f}" if a else "N/A")
elif mode == "memory":
    for key in ("MemTotal","MemAvailable","SwapTotal","SwapFree"):
        m = re.search(r"^"+key+r":\s*(\d+)\s+kB\s*$", s, re.M)
        if m: add(key+"_kB", m.group(1))
elif mode == "storage":
    for line in reversed(s.splitlines()):
        f = line.split()
        if len(f) >= 6 and f[4].endswith("%") and all(re.fullmatch(r"\d+", x) for x in f[1:4]) and re.fullmatch(r"\d{1,3}%", f[4]):
            add("data_total_KiB", f[1]); add("data_used_KiB", f[2])
            add("data_available_KiB", f[3]); add("data_used_percent", f[4]); break
elif mode == "wifi":
    scalar(r"[01]", "wifi_enabled_setting")
elif mode == "wakeup":
    # Aggregate only; never output wakeup source names.
    header = None
    totals = {}
    rows = 0
    allowed = {"active_count", "event_count", "wakeup_count", "expire_count",
               "total_time", "prevent_suspend_time"}
    for line in s.splitlines():
        f = line.split()
        if f and f[0] == "name" and "active_count" in f and "event_count" in f:
            header = f[1:]
            continue
        if not header or len(f) < len(header)+1:
            continue
        values = f[-len(header):]
        if not all(re.fullmatch(r"\d{1,20}", x) for x in values):
            continue
        rows += 1
        for k,v in zip(header,values):
            if k in allowed:
                totals[k] = totals.get(k, 0) + int(v)
    if rows:
        add("parsed_wakeup_sources", rows)
        for k,v in sorted(totals.items()):
            add("all_sources_"+k+("_sum_ms" if k.endswith("time") else "_sum"), v)
elif mode == "suspend":
    keys = {"success","fail","failed_freeze","failed_prepare","failed_suspend",
            "failed_suspend_late","failed_suspend_noirq","failed_resume",
            "failed_resume_early","failed_resume_noirq"}
    for line in s.splitlines():
        m = re.fullmatch(r"\s*([a-z_]+)\s*[:=]\s*(\d{1,20})\s*", line)
        if m and m[1] in keys:
            add("suspend_"+m[1], m[2])
elif mode in ("cpufreq","cpuidle","thermal"):
    for line in s.splitlines():
        if mode == "cpufreq":
            m = re.fullmatch(r"((?:policy|cpu)\d{1,3}) (scaling_cur_freq|scaling_min_freq|scaling_max_freq|cpuinfo_max_freq|total_trans) (\d{1,16})", line)
            if m:
                add(m[1]+"_"+m[2]+("_kHz" if m[2] != "total_trans" else ""), m[3])
                continue
            m = re.fullmatch(r"((?:policy|cpu)\d{1,3}) time_in_state (\d{1,9})\s+(\d{1,20})", line)
            if m:
                add(m[1]+"_residency_"+m[2]+"kHz_raw_ticks", m[3])
        elif mode == "cpuidle":
            m = re.fullmatch(r"(cpu\d{1,3}) (state\d{1,3}) (time|usage) (\d{1,20})", line)
            if m:
                add(m[1]+"_"+m[2]+"_"+m[3]+("_us" if m[3]=="time" else ""), m[4])
        else:
            m = re.fullmatch(r"(thermal_zone\d{1,3}) temp (-?\d{1,10})", line)
            if m:
                add(m[1]+"_temp_raw", m[2])
                continue
            m = re.fullmatch(r"(cooling_device\d{1,3}) (cur_state|max_state) (\d{1,10})", line)
            if m:
                add(m[1]+"_"+m[2], m[3])
elif mode in ("crash","system","dmesg"):
    if not t or re.search(r"permission denied|operation not permitted|failed to read|unable to open", t, re.I) and len(t.splitlines()) <= 3:
        sys.exit(3)
    lines = [l for l in s.splitlines() if l.strip() and not l.startswith("--------- beginning of")]
    if not lines:
        add("visible_log_lines", 0)
    else:
        add("visible_log_lines", len(lines))
    patterns = {
        "java_fatal_exception": r"\bFATAL EXCEPTION\b",
        "native_fatal_signal": r"\bFatal signal\s+\d+\b",
        "anr_marker": r"\bANR in\b|\bam_anr\b",
        "watchdog_marker": r"watchdog.*(?:bite|timeout|lockup|reboot|kill)",
        "kernel_panic_marker": r"kernel panic|not syncing:",
        "kernel_oops_marker": r"\bOops:\s|Unable to handle kernel|\bBUG:\s",
        "kernel_warning_marker": r"WARNING:\s+(?:CPU:|at\s)",
        "lockup_marker": r"(?:soft|hard) lockup|blocked for more than",
        "oom_marker": r"out of memory|oom-kill|oom_reaper",
        "io_error_marker": r"\bI/O error\b|EXT4-fs error|F2FS-fs.*error|\bmmc\d+\b(?!:\s*(?:Out-of-interrupt timeout is \d+\[ms\]|unspecified timeout for CMD6 - use generic)\s*$).*(?:timeout|error)"
    }
    for k, pattern in patterns.items():
        add(k, sum(bool(re.search(pattern, l, re.I)) for l in lines))
else:
    sys.exit(3)
if not out:
    sys.exit(3)
print("\n".join(out))
PY
)
core_fail=0
optional_fail=0
checks_ok=0
say() { printf '%s\n' "$*" | tee -a "$REPORT" || { echo 'ERROR: report write failed.' >&2; exit 1; }; }
collect() {
    local title=$1 mode=$2 required=$3 seconds=$4 output
    shift 4
    say ""
    say "=== $title ==="
    if output=$(timeout "$seconds" adb "$@" 2>/dev/null | python3 -c "$FILTER" "$mode" 2>/dev/null); then
        say "$output"
        ((checks_ok+=1))
    else
        say "UNAVAILABLE (permission, timeout, unsupported format, or ADB error)"
        if [[ $required == yes ]]; then ((core_fail+=1)); else ((optional_fail+=1)); fi
    fi
}
say "H4nY Kernel diagnostics v1.2"
say "Collected: $(date -Iseconds)"
say "Device family: $DEVICE"
if (( ROOT_MODE )); then
    say "Mode: ADB shell with explicitly requested root extension; read only."
else
    say "Mode: Standard ADB shell, no su; read only."
fi
say "Raw logs and identifying names are omitted."
collect 'Kernel release' kernel yes 12s shell uname -r
collect 'Android release' android yes 12s shell getprop ro.build.version.release
collect 'Boot completed' boot yes 12s shell getprop sys.boot_completed
collect 'SELinux' selinux yes 12s shell getenforce
collect 'Uptime (includes suspend)' uptime yes 12s shell cat /proc/uptime
collect 'Battery (snapshot)' battery yes 20s shell dumpsys battery
collect 'Battery timing (since statistics reset/charge)' sleep no 45s shell dumpsys batterystats --charged
collect 'Memory' memory yes 12s shell cat /proc/meminfo
collect 'Data filesystem (capacity only)' storage no 12s shell df -k /data
collect 'Wi-Fi setting (not connectivity)' wifi no 12s shell settings get global wifi_on
collect 'Crash buffer (up to 200 lines, counts only)' crash no 20s logcat -b crash -d -t 200
collect 'System buffer (up to 500 lines, counts only)' system no 25s logcat -b system -d -t 500
collect 'Kernel ring buffer (counts only; may be restricted)' dmesg no 25s shell dmesg


# Root queries use only constant commands; never interpolate user input.
root_collect() {
    local title=$1 mode=$2 seconds=$3 command=$4
    collect "$title" "$mode" no "$seconds" shell "su -c '$command'"
}
if (( ROOT_MODE )); then
    say ""
    say '=== Root authorization ==='
    say 'Confirm the root request on the phone if BakaSU prompts.'
    root_uid=$(timeout 45s adb shell "su -c 'id -u'" 2>/dev/null) || root_uid=""
    if [[ ${root_uid//$'\r'/} == 0 ]]; then
        say 'Root access: authorized (UID 0)'
        root_collect 'Root crash buffer (counts only)' crash 25s 'logcat -b crash -d -t 200'
        root_collect 'Root system buffer (counts only)' system 25s 'logcat -b system -d -t 500'
        root_collect 'Root kernel ring buffer (counts only)' dmesg 25s 'dmesg'
        root_collect 'Previous kernel boot (pstore / last_kmsg, counts only)' dmesg 30s '
            found=0
            for f in /sys/fs/pstore/dmesg-ramoops* /sys/fs/pstore/console-ramoops*; do
                [ -f "$f" ] || continue
                if cat "$f"; then found=1; fi
            done
            if [ "$found" -eq 0 ] && [ -r /proc/last_kmsg ]; then
                if cat /proc/last_kmsg; then found=1; fi
            fi
            [ "$found" -eq 1 ]'
        root_collect 'Wakeup sources (aggregates; no names)' wakeup 20s '
            if [ -r /sys/kernel/debug/wakeup_sources ]; then
                cat /sys/kernel/debug/wakeup_sources
            elif [ -r /d/wakeup_sources ]; then cat /d/wakeup_sources
            else exit 3; fi'
        root_collect 'Suspend statistics (counts only)' suspend 20s '
            if [ -r /sys/kernel/debug/suspend_stats ]; then cat /sys/kernel/debug/suspend_stats
            elif [ -r /d/suspend_stats ]; then cat /d/suspend_stats
            elif [ -d /sys/power/suspend_stats ]; then
                for k in success fail failed_freeze failed_prepare failed_suspend failed_suspend_late failed_suspend_noirq failed_resume failed_resume_early failed_resume_noirq; do
                    f=/sys/power/suspend_stats/$k
                    [ -r "$f" ] || continue
                    v=$(cat "$f") || continue
                    printf "%s: %s\n" "$k" "$v"
                done
            else exit 3; fi'
        root_collect 'CPU frequencies, limits and residency (policy or CPU)' cpufreq 30s '
            set -- /sys/devices/system/cpu/cpufreq/policy*
            if [ ! -d "$1" ]; then set -- /sys/devices/system/cpu/cpu[0-9]*/cpufreq; fi
            for d in "$@"; do
                [ -d "$d" ] || continue
                tag=${d##*/}
                if [ "$tag" = cpufreq ]; then tag=${d%/*}; tag=${tag##*/}; fi
                for k in scaling_cur_freq scaling_min_freq scaling_max_freq cpuinfo_max_freq; do
                    [ -r "$d/$k" ] || continue
                    v=$(cat "$d/$k") || continue
                    printf "%s %s %s\n" "$tag" "$k" "$v"
                done
                if [ -r "$d/stats/total_trans" ]; then
                    v=$(cat "$d/stats/total_trans") && printf "%s total_trans %s\n" "$tag" "$v"
                fi
                if [ -r "$d/stats/time_in_state" ]; then
                    while read -r freq ticks rest; do
                        printf "%s time_in_state %s %s\n" "$tag" "$freq" "$ticks"
                    done < "$d/stats/time_in_state"
                fi
            done'
        root_collect 'CPU idle states (per CPU, cumulative)' cpuidle 30s '
            for d in /sys/devices/system/cpu/cpu[0-9]*/cpuidle/state[0-9]*; do
                [ -d "$d" ] || continue
                state=${d##*/}; cpu=${d%/*}; cpu=${cpu%/*}; cpu=${cpu##*/}
                for k in time usage; do
                    [ -r "$d/$k" ] || continue
                    v=$(cat "$d/$k") || continue
                    printf "%s %s %s %s\n" "$cpu" "$state" "$k" "$v"
                done
            done'
        root_collect 'Thermal zones and cooling state (raw readings)' thermal 30s '
            for d in /sys/class/thermal/thermal_zone[0-9]*; do
                [ -r "$d/temp" ] || continue
                v=$(cat "$d/temp") || continue
                printf "%s temp %s\n" "${d##*/}" "$v"
            done
            for d in /sys/class/thermal/cooling_device[0-9]*; do
                for k in cur_state max_state; do
                    [ -r "$d/$k" ] || continue
                    v=$(cat "$d/$k") || continue
                    printf "%s %s %s\n" "${d##*/}" "$k" "$v"
                done
            done'
        say 'CPU idle counters are per core, not whole-device deep sleep.'
        say 'CPU frequency limits and cooling states are indicators only; they do not prove thermal throttling.'
        say 'Wakeup source totals can overlap; they are not elapsed device awake time.'
        say 'Frequency residency is reported in raw ticks; vendor thermal units may vary.'
    else
        say 'Root access: UNAVAILABLE (denied, timed out or su unsupported). Standard data retained.'
        ((core_fail+=1))
    fi
fi

say ""
say '=== Collection summary ==='
say "Collected sections: $checks_ok"
say "Unavailable core sections: $core_fail"
say "Unavailable optional sections: $optional_fail"
say 'Counts are indicators, not verified incidents; zero does not prove absence of errors.'
say 'Repeated reports may include the same log entries; no logs or battery stats were cleared.'
say 'Sleep estimate is cumulative on battery, not a direct measurement of hardware residency.'
say 'USB may charge/wake the device. Disconnect during overnight standby measurements.'
say 'Manual checks: BakaSU Manager recognition, normal SUSFS operation, calls/data, Wi-Fi, Bluetooth, camera, audio, sensors, storage and unexpected resets.'
say 'Only read commands were issued; no settings, kernel controls or logs were changed.'
say 'Root authorization is handled by the device manager, not by this script.'
printf '\nLocal report: %s\n' "$REPORT"
if (( core_fail > 0 )); then exit 2; fi
exit 0
