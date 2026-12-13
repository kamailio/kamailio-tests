#!/bin/bash
# shellcheck disable=SC1091
. ../../etc/config
. ../../libs/utils

LOG=/tmp/kamailio-tipops0001.log

rm -f "${LOG}"
echo "--- start kamailio -f ./kamailio-tipops0001.cfg"
"${KAMBIN}" -P "${KAMPID}" -w "${KAMRUN}" -Y "${KAMRUN}" \
	-f ./kamailio-tipops0001.cfg -a no -ddd -E 2>&1 | tee "${LOG}" &

# the checks run when the first worker starts: wait for their last line
for _ in $(seq 1 20); do
	if grep -q "ipops-test: result" "${LOG}" 2>/dev/null; then
		break
	fi
	sleep 0.5
done
kill_pidfile "${KAMPID}"
sleep 1
echo
echo "--- grep output"
echo
grep "ipops-test: FAIL" "${LOG}"
if ! grep "ipops-test: result" "${LOG}"; then
	echo "no result line: kamailio did not run the checks"
	exit 1
fi
if ! grep -q "ipops-test: result ok" "${LOG}"; then
	exit 1
fi
exit 0
