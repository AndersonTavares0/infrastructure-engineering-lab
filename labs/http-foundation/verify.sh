#!/usr/bin/env bash
set -euo pipefail
export ANSIBLE_NOCOLOR=1

base_url='http://127.0.0.1:8080'
nginx_config='/etc/nginx/lab-http.conf'
fixture='/srv/lab-http/index.html'
http=(curl --noproxy '*' --silent --show-error --max-time 3)
play=(ansible-playbook -i 'localhost,' deploy.yml)

check_healthy() {
    "${http[@]}" --fail "$base_url/" | cmp files/index.html -
    local status
    status="$("${http[@]}" --output /dev/null --write-out '%{http_code}' "$base_url/healthz")"
    [[ "$status" == '200' ]]
}

dpkg-query -W ansible-core curl nginx
"${play[@]}"
nginx -c "$nginx_config"
trap 'nginx -c "$nginx_config" -s quit' EXIT
check_healthy
echo 'Baseline: expected page and readiness HTTP 200.'

# Match the local target's recap from a real second apply.
if ! second_apply="$("${play[@]}")"; then
    printf '%s\n' "$second_apply"
    exit 1
fi
printf '%s\n' "$second_apply"
grep -Eq '^localhost[[:space:]]+: .*changed=0[[:space:]]' <<< "$second_apply"
echo 'Idempotence: second apply reported changed=0.'

# Simulate missing content only inside the disposable test container.
mv -- "$fixture" "$fixture.off"
status="$("${http[@]}" --output /dev/null --write-out '%{http_code}' "$base_url/healthz")"
if [[ "$status" != '503' ]]; then
    echo "Expected readiness HTTP 503 after removing the page, got $status." >&2
    exit 1
fi
echo 'Simulated failure: missing page returned readiness HTTP 503.'

"${play[@]}"
check_healthy
echo 'Recovery: Ansible restored the expected page and readiness HTTP 200.'
