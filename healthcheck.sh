#!/bin/bash
# healthcheck.sh - report OK/FAIL for apache2 and cron

fails=0
for svc in apache2 cron; do
if systemctl is-active --quiet "$svc"; then
echo "$(date '+%F %T') OK $svc"
else
echo "$(date '+%F %T') FAIL $svc"
fails=$((fails + 1))
fi
done
if [ "$fails" -eq 0 ]; then
exit 0
else
exit 1
fi
