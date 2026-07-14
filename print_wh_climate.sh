#!/bin/bash

set -euo pipefail

DEGREE=$'\u00b0'
TEMP=$( curl -s http://10.0.0.93 | jq '.["temp"]' )
HUM=$( curl -s http://10.0.0.93 | jq '.["hum"]' )

echo "Warehouse temp is: ${TEMP}${DEGREE}C and humdity is ${HUM}%."
