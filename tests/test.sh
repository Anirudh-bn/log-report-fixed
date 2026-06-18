#!/bin/bash
# pytest + pytest-json-ctrf are pre-installed in the verifier image (tests/Dockerfile).

mkdir -p /logs/verifier

pytest --ctrf /logs/verifier/ctrf.json /tests/test_output.py -rA
rc=$?

if [ $rc -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

exit 0
