# log-report

A Terminal-Bench (Harbor) task. The agent is given an Apache/NGINX-style access log at
`/app/access.log` and must write a JSON report to `/app/report.json` containing three
keys: `total_requests` (count of non-empty log lines), `unique_ips` (distinct client
IPs), and `top_path` (most frequently requested path).

## Environment
`environment/Dockerfile` builds the agent container from a pinned base
(`python:3.13-slim-bookworm`) and COPYs the seed log from `environment/data/access.log`
to `/app/access.log`. The agent image contains no solution or test code.

## Solution
`solution/solve.sh` is the reference (oracle) solution: it parses the log with the Python
standard library and writes the report to `/app/report.json`.

## Verification
The verifier runs in a separate container (`tests/Dockerfile`, with pinned
`pytest`/`pytest-json-ctrf` baked in). `tests/test.sh` runs pytest, emits
`/logs/verifier/ctrf.json`, and writes `1`/`0` to `/logs/verifier/reward.txt`.
`tests/test_output.py` asserts the report's exact schema and computed values
(total_requests=6, unique_ips=3, top_path=/index.html), so a missing, empty, or
wrong-valued report scores 0.

## Calibration
- `harbor run -p . --agent oracle` → reward 1.0
- `harbor run -p . --agent nop` → reward 0.0
