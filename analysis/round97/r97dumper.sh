#!/bin/bash
# Round 97 phone-side sampler dumper.
#
# Continuously reads the full shared-memory sampler ring (16 pages of 2
# entries) and writes every distinct ring state to stdout.  The host runs
# this over a dedicated SSH channel and keeps every byte received, so the
# data survives a kernel panic.  Uses shell builtins only (no fork per page
# read) to keep one full dump near 10 ms.
P=/sys/module/pvrsrvkm/parameters/smem_sampler_page
S=/sys/module/pvrsrvkm/parameters/smem_sampler
last=4294967295
n=0
while [ ! -e /tmp/r97dump.stop ]; do
    echo 0 > "$P"
    buf=""
    seq=""
    while IFS= read -r line; do
        buf+="$line"$'\n'
        case "$line" in
            SMPHDR*) s=${line#* seq=}; seq=${s%% *} ;;
        esac
    done < "$S"
    [ -n "$seq" ] || seq=0
    if [ "$seq" != "$last" ]; then
        last=$seq
        n=$((n + 1))
        read -r up _ < /proc/uptime
        printf '### DUMP n=%d seq=%s uptime=%s\n' "$n" "$seq" "$up"
        printf '%s' "$buf"
        p=1
        while [ $p -lt 16 ]; do
            echo $p > "$P"
            printf '### PAGE %d\n' "$p"
            while IFS= read -r line; do printf '%s\n' "$line"; done < "$S"
            p=$((p + 1))
        done
        echo 0 > "$P"
    fi
done
printf '### DUMPER END n=%d\n' "$n"
