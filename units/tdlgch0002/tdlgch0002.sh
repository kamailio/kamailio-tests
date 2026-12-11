#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0002
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp child 5072 -sf child.xml
sleep 1
run_call uac.xml
wait_sipp child

for check in req5=true req4=true req3=true bye=true late_req=false \
	late_bye=false; do
	expect "${LOG}" "CHECK ${check}"
done
MSG=$(msglog child)
expect "${MSG}" "^X-Test: with-headers"
expect "${MSG}" "^Content-Type: application/dtmf-relay"
expect "${MSG}" "^Signal=1"
expect "${MSG}" "^Content-Type: text/plain"
expect "${MSG}" "^four-parameters"
expect "${MSG}" "^X-Test: no-body"
expect "${MSG}" "^X-Reason: done"
expect_count "${MSG}" "^BYE " 1
finish
