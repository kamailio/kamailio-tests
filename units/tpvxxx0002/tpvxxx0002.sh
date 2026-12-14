#!/bin/bash
# shellcheck disable=SC1091
. ../../etc/config
. ../../libs/utils

LOG=/tmp/kamailio-tpvxxx0002.log

rm -f "${LOG}"
echo "--- start kamailio -f ./kamailio-tpvxxx0002.cfg"
"${KAMBIN}" -P "${KAMPID}" -w "${KAMRUN}" -Y "${KAMRUN}" \
	-f ./kamailio-tpvxxx0002.cfg -a no -ddd -E 2>&1 | tee "${LOG}" &

# the checks run when the first worker starts: wait for their last line
for _ in $(seq 1 20); do
	if grep -q "pv-test: result" "${LOG}" 2>/dev/null; then
		break
	fi
	sleep 0.5
done
kill_pidfile "${KAMPID}"
sleep 1
# a worker that loops in a check does not stop with kamailio
pkill -KILL -f "kamailio-tpvxxx0002.cfg"
echo
echo "--- grep output"
echo
grep "pv-test: FAIL" "${LOG}"
if ! grep "pv-test: result" "${LOG}"; then
	echo "no result line: a check did not return, the last one run was:"
	grep "pv-test: run" "${LOG}" | tail -1
	exit 1
fi
if ! grep -q "pv-test: result ok" "${LOG}"; then
	exit 1
fi
exit 0
