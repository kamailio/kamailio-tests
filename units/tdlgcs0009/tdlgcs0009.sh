#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgcs0009
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sf uas.xml
run_call uac.xml
wait_sipp uas

expect_not "${LOG}" "CHECK send .* failed"
finish
