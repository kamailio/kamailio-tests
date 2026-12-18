#!/bin/bash

. ../../etc/config
. ../../libs/utils

PIDFILE="${KAMRUN}/kamailio-ttcpcl0001.pid"
LOGFILE="/tmp/kamailio-ttcpcl0001.log"

cleanup() {
	if [ -f "${PIDFILE}" ]; then
		kill_pidfile "${PIDFILE}" 2>/dev/null || true
	fi
}
trap cleanup EXIT

${KAMBIN} -P "${PIDFILE}" -w "${KAMRUN}" -Y "${KAMRUN}" \
	-a no -f ./kamailio-ttcpcl0001.cfg > "${LOGFILE}" 2>&1 || exit 1

python3 ./ttcpcl0001_client.py
