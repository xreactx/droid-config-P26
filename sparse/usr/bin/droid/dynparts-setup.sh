#!/bin/sh
# Map the active slot's logical partitions inside `super` as
# /dev/mapper/dynpart-<name> (slot suffix dropped), so the .mount units
# don't depend on which slot we booted from.
# Based on the multi-segment-safe approach from droid-config-panther.
set -e
SUPER=/dev/sdc59   # super, see device/p26-by-name.txt

SLOT=$(sed -n 's/.*androidboot.slot_suffix *= *"\{0,1\}\(_[ab]\).*/\1/p' /proc/cmdline /proc/bootconfig 2>/dev/null | head -1)
[ -n "$SLOT" ] || SLOT=_a

CONCISE="$(/usr/bin/parse-android-dynparts $SUPER)"
[ -n "$CONCISE" ] || { echo "parse-android-dynparts: no output for $SUPER" >&2; exit 1; }

echo "$CONCISE" | tr ';' '\n' | while IFS= read -r entry; do
    [ -z "$entry" ] && continue
    name="${entry%%,*}";  entry="${entry#*,}"
    uuid="${entry%%,*}";  entry="${entry#*,}"
    minor="${entry%%,*}"; entry="${entry#*,}"
    flags="${entry%%,*}"; table="${entry#*,}"
    case "$name" in
        *"$SLOT") name="${name%$SLOT}" ;;
        *_a|*_b) continue ;;          # other slot
    esac
    [ -e "/dev/mapper/$name" ] && continue
    set -- "$name"
    case ",$flags," in *,ro,*) set -- --readonly "$@" ;; esac
    echo "$table" | tr ',' '\n' | dmsetup create "$@"
done
