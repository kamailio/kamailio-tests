#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0004
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp late 5072 -sf child.xml
sleep 1
run_call uac.xml
wait_sipp late

expect "${LOG}" "CHECK new_late=ok"
expect_not "$(msglog late)" "^CANCEL "
expect_count "$(msglog late)" "^BYE " 1
finish
