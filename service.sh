#!/system/bin/sh
MODDIR="${0%/*}"
LOG="/data/local/tmp/mahirusleep-xos16-g200.log"

# Avoid running duplicate instances.
if [ -f "$MODDIR/service.pid" ]; then
    OLD_PID="$(cat "$MODDIR/service.pid" 2>/dev/null)"
    if [ -n "$OLD_PID" ] && kill -0 "$OLD_PID" 2>/dev/null; then
        OLD_CMD="$(tr '\000' ' ' < "/proc/$OLD_PID/cmdline" 2>/dev/null)"
        case "$OLD_CMD" in
            *"$MODDIR/service.sh"*|*"$MODDIR/scripts/sleep.sh"*) exit 0 ;;
        esac
    fi
fi

mkdir -p /data/local/tmp
: > "$LOG"
echo $$ > "$MODDIR/service.pid"

# Give Android time to finish booting.
sleep 20

STOP_SERVICE=0
CHILD_PID=""

stop_service() {
    STOP_SERVICE=1
    [ -n "$CHILD_PID" ] && kill "$CHILD_PID" 2>/dev/null
}
trap stop_service INT TERM

while [ "$STOP_SERVICE" -eq 0 ]; do
    # Keep the controller alive if the custom kernel or service manager stops it.
    sh "$MODDIR/scripts/sleep.sh" >> "$LOG" 2>&1 &
    CHILD_PID=$!
    wait "$CHILD_PID"
    status=$?
    CHILD_PID=""

    [ "$STOP_SERVICE" -eq 1 ] && break
    echo "[$(date '+%F %T' 2>/dev/null)] CPU controller exited status=$status; restarting in 5 seconds." >> "$LOG"
    sleep 5
done

rm -f "$MODDIR/service.pid"
