#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tdlgch0003
. ../../libs/sipcall

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp rejected 5072 -sf child_rejected.xml
start_sipp accepted 5073 -sf child_accepted.xml
sleep 1
run_call uac.xml
wait_sipp rejected
wait_sipp accepted

for check in rejected_req rejected_bye invalid_bye parent_not_child req_bye \
	req_ack req_cancel; do
	expect "${LOG}" "CHECK ${check}=false"
done
expect_not "$(msglog rejected)" "^BYE "
expect_count "$(msglog accepted)" "^BYE " 1
expect_not "$(msglog accepted)" "^CANCEL "
finish
