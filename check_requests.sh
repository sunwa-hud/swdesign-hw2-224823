#!/bin/bash

SUCCESS=0
FAIL=0

for i in {1..100}
do
    if curl -fsS http://localhost:8080/health > /dev/null; then
        SUCCESS=$((SUCCESS+1))
    else
        FAIL=$((FAIL+1))
    fi
    sleep 0.05
done

echo "SUCCESS=$SUCCESS"
echo "FAIL=$FAIL"
