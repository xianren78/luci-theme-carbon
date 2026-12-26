#!/bin/sh
set -eu
state_dir=$(mktemp -d)
trap 'rm -rf "$state_dir"' EXIT
sed -n '/^parse_sensor()/,/^content_width()/p' root/usr/libexec/rpcd/luci.carbon_update | sed '$d' > "$state_dir/functions"
. "$state_dir/functions"
sample='ssh -i /root/.ssh/id_rsa root@192.168.0.6 -p 22 cat /sys/class/thermal/thermal_zone2/temp'
uci() { echo "$sample|sort -nr|head -n1|cut -c-2"; }
timeout() { echo "$reading"; }
parse_sensor "$sample"
if parse_sensor "$sample; id" || parse_sensor "$sample
id" || parse_sensor "ssh -i /root/.ssh/id_rsa -oFoo@1.2.3.4 -p 22 cat /sys/class/thermal/thermal_zone2/temp"; then exit 1; fi
reading=100500
[ "$(read_sensor)" = '{"value":100500}' ]
reading=invalid
[ "$(read_sensor)" = '{"value":100500}' ]
rm "$state_dir/sensor"
if read_sensor; then exit 1; fi
echo PASS
