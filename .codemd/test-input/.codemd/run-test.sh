#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then if [ -f "$root/.codemd/test-results/0.started" ]; then echo "CODEMD_TIMEOUT 0"; else echo "CODEMD_NOT_REACHED 0"; fi; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then if [ -f "$root/.codemd/test-results/1.started" ]; then echo "CODEMD_TIMEOUT 1"; else echo "CODEMD_NOT_REACHED 1"; fi; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then if [ -f "$root/.codemd/test-results/2.started" ]; then echo "CODEMD_TIMEOUT 2"; else echo "CODEMD_NOT_REACHED 2"; fi; echo "CODEMD_RESULT 2 124"; else code="$(cat "$root/.codemd/test-results/2.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then if [ -f "$root/.codemd/test-results/3.started" ]; then echo "CODEMD_TIMEOUT 3"; else echo "CODEMD_NOT_REACHED 3"; fi; echo "CODEMD_RESULT 3 124"; else code="$(cat "$root/.codemd/test-results/3.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then if [ -f "$root/.codemd/test-results/4.started" ]; then echo "CODEMD_TIMEOUT 4"; else echo "CODEMD_NOT_REACHED 4"; fi; echo "CODEMD_RESULT 4 124"; else code="$(cat "$root/.codemd/test-results/4.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then if [ -f "$root/.codemd/test-results/5.started" ]; then echo "CODEMD_TIMEOUT 5"; else echo "CODEMD_NOT_REACHED 5"; fi; echo "CODEMD_RESULT 5 124"; else code="$(cat "$root/.codemd/test-results/5.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then if [ -f "$root/.codemd/test-results/6.started" ]; then echo "CODEMD_TIMEOUT 6"; else echo "CODEMD_NOT_REACHED 6"; fi; echo "CODEMD_RESULT 6 124"; else code="$(cat "$root/.codemd/test-results/6.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then if [ -f "$root/.codemd/test-results/7.started" ]; then echo "CODEMD_TIMEOUT 7"; else echo "CODEMD_NOT_REACHED 7"; fi; echo "CODEMD_RESULT 7 124"; else code="$(cat "$root/.codemd/test-results/7.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/8.exit" ]; then if [ -f "$root/.codemd/test-results/8.started" ]; then echo "CODEMD_TIMEOUT 8"; else echo "CODEMD_NOT_REACHED 8"; fi; echo "CODEMD_RESULT 8 124"; else code="$(cat "$root/.codemd/test-results/8.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/9.exit" ]; then if [ -f "$root/.codemd/test-results/9.started" ]; then echo "CODEMD_TIMEOUT 9"; else echo "CODEMD_NOT_REACHED 9"; fi; echo "CODEMD_RESULT 9 124"; else code="$(cat "$root/.codemd/test-results/9.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/10.exit" ]; then if [ -f "$root/.codemd/test-results/10.started" ]; then echo "CODEMD_TIMEOUT 10"; else echo "CODEMD_NOT_REACHED 10"; fi; echo "CODEMD_RESULT 10 124"; else code="$(cat "$root/.codemd/test-results/10.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/11.exit" ]; then if [ -f "$root/.codemd/test-results/11.started" ]; then echo "CODEMD_TIMEOUT 11"; else echo "CODEMD_NOT_REACHED 11"; fi; echo "CODEMD_RESULT 11 124"; else code="$(cat "$root/.codemd/test-results/11.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/12.exit" ]; then if [ -f "$root/.codemd/test-results/12.started" ]; then echo "CODEMD_TIMEOUT 12"; else echo "CODEMD_NOT_REACHED 12"; fi; echo "CODEMD_RESULT 12 124"; else code="$(cat "$root/.codemd/test-results/12.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/13.exit" ]; then if [ -f "$root/.codemd/test-results/13.started" ]; then echo "CODEMD_TIMEOUT 13"; else echo "CODEMD_NOT_REACHED 13"; fi; echo "CODEMD_RESULT 13 124"; else code="$(cat "$root/.codemd/test-results/13.exit")"; fi
  exit "$status"
fi
if [ "$target" = "difftest" ]; then
  work="${RUNNER_TEMP:-/tmp}/codemd-difftest"; rm -rf "$work"
  if ! git -C "$root" cat-file -e 40aab206d07adaae2e7297e4f098a41ee63f8483^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin 40aab206d07adaae2e7297e4f098a41ee63f8483 >/dev/null 2>&1; then echo "CODEMD_DIFFTEST_UNAVAILABLE base"; exit 0; fi
  ( cd . && { uv run --with pytest --with coverage python -m pytest --version >/dev/null 2>&1 || uv run --with pytest --with coverage python -m pip install -q pytest >/dev/null 2>&1; } ) || true
  ( cd . && timeout 810 uv run --with pytest --with coverage python "$root/.codemd/difftest/codemd-difftest.py" --repo "$root" --base 40aab206d07adaae2e7297e4f098a41ee63f8483 --target HEAD --work "$work" --watch-file "$root/.codemd/difftest/watch.json" --tests '["tests/profiles/test_resolution_matrix.py", "tests/test_conftest.py", "tests/models/test_model_names.py", "tests/models/test_sarvam.py", "tests/pax/test_model_base_url.py", "tests/providers/test_openai_compatible_http_clients.py", "tests/providers/test_provider_names.py", "tests/providers/test_sarvam.py", "tests/test_agent.py", "tests/test_capability_spec.py", "tests/test_cli.py", "tests/test_examples.py", "tests/test_special_tokens.py"]' --extra-root "$root" --timeout 300 ) || true
  ( cd . && uv run --with pytest --with coverage python "$root/.codemd/difftest/report.py" "$work/result.json" ) 2>/dev/null || python3 "$root/.codemd/difftest/report.py" "$work/result.json" || echo "CODEMD_DIFFTEST_DATA none"
  exit 0
fi
codemd_base_paths=(docs/api/providers.md docs/capabilities/thinking.md docs/models/compatible-apis.md docs/models/overview.md pydantic_ai_slim/pydantic_ai/.agents/skills/building-pydantic-ai-agents/references/ARCHITECTURE.md pydantic_ai_slim/pydantic_ai/agent/_spec_providers.py pydantic_ai_slim/pydantic_ai/models/__init__.py pydantic_ai_slim/pydantic_ai/models/_known_model_names.py pydantic_ai_slim/pydantic_ai/providers/__init__.py pydantic_ai_slim/pydantic_ai/providers/sarvam.py scripts/generate_spec_providers.py)
codemd_base_put() (
  cd "$root" || exit 1
  export GIT_LITERAL_PATHSPECS=1
  list="$(mktemp)" || exit 1
  trap 'rm -f -- "$list"' EXIT
  git ls-tree -z --name-only "$1" -- "${codemd_base_paths[@]}" >"$list" 2>/dev/null || exit 1
  present=()
  while IFS= read -r -d "" p; do present+=("$p"); done <"$list"
  git rm -r -f --cached --quiet --ignore-unmatch -- "${codemd_base_paths[@]}" >/dev/null 2>&1
  rm -f -- "${codemd_base_paths[@]}" 2>/dev/null
  [ "${#present[@]}" -eq 0 ] || git checkout --quiet "$1" -- "${present[@]}" 2>/dev/null
)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode
  if ! git -C "$root" cat-file -e 40aab206d07adaae2e7297e4f098a41ee63f8483^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin 40aab206d07adaae2e7297e4f098a41ee63f8483 >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  if ! codemd_base_put 40aab206d07adaae2e7297e4f098a41ee63f8483; then codemd_base_put HEAD; echo "CODEMD_BASE $index unavailable"; return 0; fi
  echo "CODEMD_BASE_OUTPUT $index"
  out="$( cd "$root" && cd "$folder" && PYTHONPYCACHEPREFIX="$(mktemp -d 2>/dev/null)" timeout 300 bash -c "$command" 2>&1 )"; bcode=$?
  printf "%s\n" "$out" | tail -n 80
  codemd_base_put HEAD
  echo "CODEMD_BASE $index $bcode"
}
codemd_services() {
  local test_file="$1" dir name port image options ready pattern n
  [ -n "$test_file" ] && [ -f "$root/$test_file" ] && command -v docker >/dev/null 2>&1 || return 0
  dir="$(dirname "$root/$test_file")"
  local files=("$root/$test_file")
  case "$test_file" in *.go) files+=("$dir"/*_test.go);; esac
  [ -f "$dir/conftest.py" ] && files+=("$dir/conftest.py")
  while IFS=$'\t' read -r name port image options ready pattern; do
    grep -qEi -- "$pattern" "${files[@]}" 2>/dev/null || continue
    (exec 3<>"/dev/tcp/127.0.0.1/$port") 2>/dev/null && continue
    [ "$options" = "-" ] && options=""
    echo "CodeMD: starting $name ($image) on port $port: this test names it and the run had none"
    docker run -d --name "codemd-$name" -p "$port:$port" $options "$image" >/dev/null 2>&1 || continue
    grep -qE "[[:space:]]$name([[:space:]]|$)" /etc/hosts || echo "127.0.0.1 $name" | sudo tee -a /etc/hosts >/dev/null 2>&1
    for n in $(seq 1 90); do docker exec "codemd-$name" $ready >/dev/null 2>&1 && break; sleep 1; done
    echo "CODEMD_SERVICE $name"
  done <<'CODEMD_SERVICES'
redis	6379	redis:7	-	redis-cli ping	\bredis\b
postgres	5432	postgres:16	-e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres -e POSTGRES_DB=test -e POSTGRES_HOST_AUTH_METHOD=trust	pg_isready -U postgres -h 127.0.0.1	postgres(ql)?://|:5432\b|psycopg|jackc/pgx|lib/pq\b|asyncpg|POSTGRES_(HOST|URL|DSN)
mysql	3306	mysql:8	-e MYSQL_ALLOW_EMPTY_PASSWORD=yes -e MYSQL_DATABASE=test	mysqladmin ping -h 127.0.0.1 --silent	mysql://|:3306\b|go-sql-driver/mysql|pymysql|MySQLdb|mysql2|MYSQL_(HOST|URL|DSN)
mongo	27017	mongo:7	-	mongosh --quiet --eval 1	mongodb://|:27017\b|mongo-driver|pymongo|mongoose|motor_asyncio
CODEMD_SERVICES
}
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
codemd_services tests/profiles/test_resolution_matrix.py
: > "$root/.codemd/test-results/0.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/profiles/test_resolution_matrix.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"0-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json pydantic_ai_slim/pydantic_ai/providers/sarvam.py 1 233 0 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json pydantic_ai_slim/pydantic_ai/providers/sarvam.py 158 159 0.f0 158,159 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json pydantic_ai_slim/pydantic_ai/providers/sarvam.py 166 185 0.f1 166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json pydantic_ai_slim/pydantic_ai/providers/sarvam.py 154 155 0.f2 154,155 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/profiles/test_resolution_matrix.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/profiles/test_resolution_matrix.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
codemd_services tests/test_conftest.py
: > "$root/.codemd/test-results/1.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_conftest.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"1-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json tests/conftest.py 2232 2236 1 2232,2233,2234,2235,2236 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json tests/conftest.py 2233 2234 1.f0 2233,2234 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_conftest.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_conftest.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
codemd_services tests/models/test_model_names.py
: > "$root/.codemd/test-results/2.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_model_names.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_model_names.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 2 . 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_model_names.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
codemd_services tests/models/test_sarvam.py
: > "$root/.codemd/test-results/3.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_sarvam.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_sarvam.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 3 . 'uv run --with pytest --with coverage python -m pytest -q tests/models/test_sarvam.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
codemd_services tests/pax/test_model_base_url.py
: > "$root/.codemd/test-results/4.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/pax/test_model_base_url.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/pax/test_model_base_url.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 4 . 'uv run --with pytest --with coverage python -m pytest -q tests/pax/test_model_base_url.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
codemd_services tests/profiles/test_resolution_matrix.py
: > "$root/.codemd/test-results/5.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/profiles/test_resolution_matrix.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/profiles/test_resolution_matrix.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 5 . 'uv run --with pytest --with coverage python -m pytest -q tests/profiles/test_resolution_matrix.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
codemd_services tests/providers/test_openai_compatible_http_clients.py
: > "$root/.codemd/test-results/6.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_openai_compatible_http_clients.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_openai_compatible_http_clients.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 6 . 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_openai_compatible_http_clients.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
codemd_services tests/providers/test_provider_names.py
: > "$root/.codemd/test-results/7.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_provider_names.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_provider_names.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 7 . 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_provider_names.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
codemd_services tests/providers/test_sarvam.py
: > "$root/.codemd/test-results/8.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_sarvam.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_sarvam.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 8 . 'uv run --with pytest --with coverage python -m pytest -q tests/providers/test_sarvam.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
codemd_services tests/test_agent.py
: > "$root/.codemd/test-results/9.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_agent.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_agent.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 9 . 'uv run --with pytest --with coverage python -m pytest -q tests/test_agent.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
codemd_services tests/test_capability_spec.py
: > "$root/.codemd/test-results/10.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_capability_spec.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_capability_spec.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 10 . 'uv run --with pytest --with coverage python -m pytest -q tests/test_capability_spec.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
codemd_services tests/test_cli.py
: > "$root/.codemd/test-results/11.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_cli.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_cli.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 11 . 'uv run --with pytest --with coverage python -m pytest -q tests/test_cli.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
codemd_services tests/test_examples.py
: > "$root/.codemd/test-results/12.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_examples.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_examples.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 12 . 'uv run --with pytest --with coverage python -m pytest -q tests/test_examples.py'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
codemd_services tests/test_special_tokens.py
: > "$root/.codemd/test-results/13.started"
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_special_tokens.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_special_tokens.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 13 . 'uv run --with pytest --with coverage python -m pytest -q tests/test_special_tokens.py'; fi
fi
exit "$status"
