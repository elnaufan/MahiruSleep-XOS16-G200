#!/system/bin/sh
SCRIPT_DIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd)"
MODDIR="$(CDPATH= cd -- "$SCRIPT_DIR/.." 2>/dev/null && pwd)"
STATE="$MODDIR/state"
LOG="/data/local/tmp/mahirusleep-xos16-g200.log"
BACKLIGHT="/sys/class/leds/lcd-backlight/brightness"
POLL_INTERVAL=2

mkdir -p "$STATE"

log() {
    echo "[$(date '+%F %T' 2>/dev/null)] $*" >> "$LOG"
}

read_value() {
    [ -r "$1" ] && cat "$1" 2>/dev/null
}

write_value() {
    node="$1"
    value="$2"

    [ -e "$node" ] || {
        log "SKIP missing node: $node"
        return 1
    }

    if echo "$value" > "$node" 2>/dev/null; then
        actual="$(read_value "$node")"
        log "WRITE $node requested=$value actual=$actual"
        [ "$actual" = "$value" ]
    else
        log "FAIL write $node value=$value"
        return 1
    fi
}

write_value_retry() {
    retry_node="$1"
    retry_value="$2"
    retry_count=1

    while [ "$retry_count" -le 3 ]; do
        if write_value "$retry_node" "$retry_value"; then
            return 0
        fi

        if [ "$retry_count" -lt 3 ]; then
            log "Retrying write to $retry_node (attempt $((retry_count + 1))/3)."
            sleep 1
        fi
        retry_count=$((retry_count + 1))
    done

    log "Giving up on $retry_node after 3 attempts."
    return 1
}

save_once() {
    [ -f "$STATE/saved" ] && return 0
    : > "$STATE/values"

    for policy in /sys/devices/system/cpu/cpufreq/policy*; do
        [ -d "$policy" ] || continue
        name="${policy##*/}"
        governor="$(read_value "$policy/scaling_governor")"
        max_freq="$(read_value "$policy/scaling_max_freq")"
        [ -n "$governor" ] && echo "$name governor $governor" >> "$STATE/values"
        [ -n "$max_freq" ] && echo "$name max_freq $max_freq" >> "$STATE/values"
    done

    : > "$STATE/cpu_online"
    for cpu in 3 4 5 7; do
        node="/sys/devices/system/cpu/cpu$cpu/online"
        value="$(read_value "$node")"
        [ -n "$value" ] && echo "$cpu $value" >> "$STATE/cpu_online"
    done

    touch "$STATE/saved"
    log "Saved original CPU policy and online states in $STATE."
}

restore_values() {
    [ -f "$STATE/saved" ] || return 0
    log "Restoring saved CPU settings."

    while read -r cpu online; do
        [ "$online" = "1" ] && write_value_retry "/sys/devices/system/cpu/cpu$cpu/online" 1
    done < "$STATE/cpu_online"

    while read -r policy key value; do
        [ "$key" = "governor" ] || continue
        node="/sys/devices/system/cpu/cpufreq/$policy/scaling_governor"
        write_value_retry "$node" "$value"
    done < "$STATE/values"

    # Match the original MahiruSleep screen-on frequency profile.
    # These are fixed caps, not the hardware maximum.
    write_value_retry "/sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq" 2000000
    write_value_retry "/sys/devices/system/cpu/cpufreq/policy6/scaling_max_freq" 2200000

    while read -r cpu online; do
        [ "$online" = "0" ] && write_value_retry "/sys/devices/system/cpu/cpu$cpu/online" 0
    done < "$STATE/cpu_online"

    rm -f "$STATE/saved" "$STATE/values" "$STATE/cpu_online"
    log "Original CPU settings restored; state files removed."
}

apply_sleep_profile() {
    save_once
    log "Applying screen-off CPU profile."

    for cpu in 3 4 5 7; do
        node="/sys/devices/system/cpu/cpu$cpu/online"
        write_value_retry "$node" 0
    done

    for policy in /sys/devices/system/cpu/cpufreq/policy*; do
        [ -d "$policy" ] || continue
        write_value_retry "$policy/scaling_governor" powersave
    done

    write_value_retry "/sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq" 500000
    write_value_retry "/sys/devices/system/cpu/cpufreq/policy6/scaling_max_freq" 725000

    log "Screen-off profile result: online=$(read_value /sys/devices/system/cpu/online)"
}

display_state() {
    power_dump="$(dumpsys power 2>/dev/null)"

    # Prefer the display's actual state when Android reports it. Wakefulness
    # can remain Awake while the display is off (for example, with a wakelock).
    case "$power_dump" in
        *"Display Power: state=ON"*) echo on; return ;;
        *"Display Power: state=OFF"*|*"Display Power: state=DOZE"*) echo off; return ;;
        *"Display Power: state="*) echo unknown; return ;;
    esac

    # Some XOS builds omit the Display Power line from dumpsys power.
    case "$power_dump" in
        *"mWakefulness=Awake"*) echo on ;;
        *"mWakefulness=Asleep"*|*"mWakefulness=Dozing"*) echo off ;;
        *) echo unknown ;;
    esac
}

cleanup() {
    restore_values
    rm -f "$MODDIR/service.pid"
}
trap cleanup INT TERM EXIT

log "Starting as uid=$(id -u 2>/dev/null); module=$MODDIR; state=$STATE"
[ -r "$BACKLIGHT" ] || log "Warning: backlight node not readable: $BACKLIGHT"
log "Started display polling loop."

last_state="unknown"
while :; do
    current_state="$(display_state)"

    case "$current_state" in
        off)
            if [ "$current_state" != "$last_state" ]; then
                apply_sleep_profile
                log "Display state: off"
            fi
            ;;
        on)
            if [ "$current_state" != "$last_state" ]; then
                restore_values
                log "Display state: on"
            fi
            ;;
        *)
            # An unreadable or unfamiliar display state must not be treated as
            # screen-off. Restore any active profile until the state is known.
            if [ -f "$STATE/saved" ]; then
                restore_values
            fi
            if [ "$last_state" != "unknown" ]; then
                state_summary="$(dumpsys power 2>/dev/null | grep -E 'mWakefulness=|Display Power: state=')"
                log "Display state is unknown; restored CPU settings and waiting. power reports: ${state_summary:-no recognized state line}"
            fi
            ;;
    esac

    if [ "$current_state" != "$last_state" ]; then
        last_state="$current_state"
    fi

    sleep "$POLL_INTERVAL"
done
