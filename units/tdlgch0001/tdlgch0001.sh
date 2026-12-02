#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0001
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp first 5072 -sf child_first.xml
start_sipp second 5073 -sf child_second.xml
sleep 1
run_call uac.xml
wait_sipp first
wait_sipp second

expect "${LOG}" "CHECK new_first=ok"
expect "${LOG}" "CHECK new_second=ok"
expect "${LOG}" "CHECK handle=[0-9]+:[0-9]+"
expect "$(msglog first)" "^INVITE sip:first@127\.0\.0\.1:5072"
expect "$(msglog second)" "^INVITE sip:second@127\.0\.0\.1:5073"
expect_count "$(msglog first)" "^BYE " 1
expect_count "$(msglog second)" "^BYE " 1
finish
