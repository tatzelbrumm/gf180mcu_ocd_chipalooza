#!/bin/bash
# one line per minute to validate/mem.log: UTC, uptime s, MemAvailable MB, cgroup (claude-code-bash) usage / max usage /
# limit MB, failcnt, oom_kill, top KLayout RSS MB (h-harness; to see whether container restarts follow memory)
L=/var/tmp/run12/validate/mem.log; M=/sys/fs/cgroup/memory$(grep memory: /proc/self/cgroup | cut -d: -f3)
while true; do
  printf '%s up=%s avail=%sMB cg_use=%sMB cg_max=%sMB cg_lim=%sMB failcnt=%s oom_kill=%s klayout_rss=%sMB\n' "$(date -u +%FT%T)" \
    "$(cut -d. -f1 /proc/uptime)" "$(awk '/MemAvailable/{print int($2/1024)}' /proc/meminfo)" \
    "$(( $(cat $M/memory.usage_in_bytes)/1048576 ))" "$(( $(cat $M/memory.max_usage_in_bytes)/1048576 ))" \
    "$(( $(cat $M/memory.limit_in_bytes)/1048576 ))" "$(cat $M/memory.failcnt)" "$(awk '/oom_kill /{print $2}' $M/memory.oom_control)" \
    "$(ps -C klayout -o rss= | sort -n | awk '{s=$1}END{print int(s/1024)}')" >> $L
  sleep 60; done
