#!/bin/bash
# UNIT and BGPIDS are used by libs/sipcall
# shellcheck disable=SC1091,SC2034
. ../../etc/config
. ../../libs/utils

UNIT=tsiprc0001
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

expect "${LOG}" "CHECK start=true"
expect "${LOG}" "CHECK child=[0-9]+:[0-9]+ to_tag=mocksub1"
MSG=$(msglog srs)
expect "${MSG}" "^INVITE sip:srs@127\.0\.0\.1:5072"
expect "${MSG}" "^To: <sip:srs@127\.0\.0\.1:5072>"
expect "${MSG}" "^From: <sip:alice@127\.0\.0\.1:5061>"
expect "${MSG}" "^Call-ID: siprec-"
expect "${MSG}" "^Contact: <sip:127\.0\.0\.1:5060>"
expect "${MSG}" "^X-Test: recording"
expect "${MSG}" "^Content-Type: multipart/mixed;boundary="
expect "${MSG}" "^Content-Type: application/sdp"
expect "${MSG}" "^Content-Type: application/rs-metadata"
expect "${MSG}" "^m=audio 20000 "
expect "${MSG}" "^m=audio 20002 "
expect "${MSG}" "session_id=\"session-"
expect "${MSG}" "<sipSessionID>"
expect "${MSG}" "aor=\"sip:account@example\.com\""
expect "${MSG}" "The Caller"
expect "${MSG}" "aor=\"sip:bob@127\.0\.0\.1:5060\""
expect "${MSG}" "<dialedNumber>5551234</dialedNumber>"
expect "${MSG}" "<label>1</label>"
expect "${MSG}" "<label>2</label>"
expect_count "${MSG}" "^BYE " 1
expect "${RTPLOG}" "^subscribe request .*from-tags=2 to-tag=mocksub1 .*siprec"
expect "${RTPLOG}" "^subscribe answer .*to-tag=mocksub1 .*media=m=audio 40000 "
expect_not "${RTPLOG}" "^unsubscribe "
finish
