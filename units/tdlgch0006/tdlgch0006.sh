#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0006
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp auto 5072 -sf child_auto.xml
start_sipp own 5073 -sf child_own.xml
sleep 1
run_call uac.xml
wait_sipp auto
wait_sipp own

expect "${LOG}" "CHECK new_auto=ok"
expect "${LOG}" "CHECK new_own=ok"
expect "$(msglog auto)" "^Contact: <sip:127\.0\.0\.1:5060>"
expect "$(msglog own)" "^Contact: <sip:given@127\.0\.0\.1:5060>"
expect_not "$(msglog own)" "^Contact: <sip:127\.0\.0\.1:5060>"
finish
