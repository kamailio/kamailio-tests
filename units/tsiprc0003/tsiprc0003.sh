#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tsiprc0003
. ../../libs/sipcall

# commands received by the mock rtpengine
RTPLOG="/tmp/rtpengine-${UNIT}.log"
rm -f "${RTPLOG}"
python3 ../../libs/rtpengine_mock.py "${RTPLOG}" 7722 &
BGPIDS="$!"
wait_udp 7722 "$!"

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp srs 5072 -sf recorder.xml
run_call uac.xml
wait_sipp srs

expect "${LOG}" "CHECK failed status=503 reason=Send Failure attempt=1"
expect "${LOG}" "CHECK start=true"
expect "${LOG}" "CHECK stop=true"
expect "$(msglog srs)" "^INVITE sip:srs@127\.0\.0\.1:5072"
expect_count "$(msglog srs)" "^BYE " 1
expect "${RTPLOG}" "^unsubscribe .*to-tag=mocksub1 "
expect "${RTPLOG}" "^subscribe answer .*to-tag=mocksub2 "
finish
