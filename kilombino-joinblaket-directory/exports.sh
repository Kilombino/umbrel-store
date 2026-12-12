# JoinBlaket Directory: the Docker limits the app's page saved in data/settings/directory.env
# (CPU, memory, Tor bandwidth), for this app's docker-compose.yml. The file is written by the
# app's page, so it is never sourced: each value must be digits only and is clamped to its
# range, anything else gives the default.
joinblaket_directory_setting() { # name default min max
  local v=""
  if [[ -f "${EXPORTS_APP_DIR}/data/settings/directory.env" ]]; then
    v="$(grep -E "^${1}=[0-9]{1,9}$" "${EXPORTS_APP_DIR}/data/settings/directory.env" 2>/dev/null | tail -n 1 | cut -d= -f2)" || v=""
  fi
  [[ "${v}" =~ ^[0-9]{1,9}$ ]] || v="${2}"
  v=$((10#${v}))
  (( v < ${3} )) && v=${3}
  (( v > ${4} )) && v=${4}
  echo "${v}"
}
joinblaket_directory_cpu="$(joinblaket_directory_setting CPU_PERCENT 200 25 800)"
export APP_JOINBLAKET_DIRECTORY_CPUS="$((joinblaket_directory_cpu / 100)).$(printf '%02d' $((joinblaket_directory_cpu % 100)))"
export APP_JOINBLAKET_DIRECTORY_MEMORY="$(joinblaket_directory_setting MEMORY_MB 1024 256 8192)m"
export APP_JOINBLAKET_DIRECTORY_BANDWIDTH_KBPS="$(joinblaket_directory_setting BANDWIDTH_KBPS 2048 100 100000)"
unset -f joinblaket_directory_setting
unset joinblaket_directory_cpu
