#!/bin/bash

set -euo pipefail

DATA=""
DATA_DIR='./data'

while [[ $# -ne 0 ]]; do
  case "$1" in
  --clickbench_single)
    DATA="clickbench_single"
    ;;
  # --clickbench_partitioned)
  #   data="clickbench_partitioned"
  #   ;;
  *)
    echo "Unsupported parameter: $1" >&2
    ;;

  esac
  shift
done

fetch_clickbench_single() {
  echo "start fetch clickbench in single"

  local -r CLICKBENCH_IN_1="${DATA_DIR}/clickbench_single"
  local -r URL="https://datasets.clickhouse.com/hits_compatible/hits.parquet"

  mkdir -p ${CLICKBENCH_IN_1}
  pushd "${CLICKBENCH_IN_1}"

  echo "*** downloading CLICKBENCH_IN_1 ***"
  wget --continue ${URL}

  echo "Done"
  popd >/dev/null
}

echo "*******************"

case "${DATA}" in
clickbench_single)
  fetch_clickbench_single
  ;;
*)
  ;;
esac
