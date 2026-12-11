#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0005
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp child 5072 -sf child.xml
sleep 1
run_call uac.xml
wait_sipp child

expect "${LOG}" "CHECK INFO parent_note=of-the-parent child=[0-9]+:[0-9]+"
expect "${LOG}" "CHECK BYE parent_note=of-the-parent child=[0-9]+:[0-9]+"
expect "${LOG}" "CHECK not_a_child=false"
expect_not "$(msglog child)" "^BYE sip:child@"
finish
