#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tsiprc0002
. ../../libs/sipcall

# commands received by the mock rtpengine
RTPLOG="/tmp/rtpengine-${UNIT}.log"
rm -f "${RTPLOG}"
python3 ../../libs/rtpengine_mock.py "${RTPLOG}" 7722 &
BGPIDS="$!"
wait_udp 7722 "$!"

start_kamailio
start_sipp uas 5080 -sn uas
start_sipp srs 5072 -sf rejecting.xml
start_sipp backup 5073 -sf recorder.xml
run_call uac.xml
wait_sipp srs
wait_sipp backup

expect "${LOG}" "CHECK failed status=503 reason=Service Unavailable timeout=0 attempt=1 uri=sip:srs@127.0.0.1:5072"
expect "${LOG}" "CHECK kept session_id=session-"
expect_count "${LOG}" "CHECK failed " 1
expect "$(msglog srs)" "<first>attempt</first>"
expect_not "$(msglog srs)" "^BYE "
MSG=$(msglog backup)
expect "${MSG}" "^INVITE sip:backup@127\.0\.0\.1:5073"
expect "${MSG}" "session_id=\"session-"
expect "${MSG}" "<second>attempt</second>"
expect_not "${MSG}" "<first>attempt</first>"
expect_count "${MSG}" "^BYE " 1
expect_count "${RTPLOG}" "^subscribe request " 2
expect_count "${RTPLOG}" "^unsubscribe " 1
expect "${RTPLOG}" "^unsubscribe .*to-tag=mocksub1 "
expect "${RTPLOG}" "^subscribe answer .*to-tag=mocksub2 "
finish
