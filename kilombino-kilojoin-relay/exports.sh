# Kilojoin Relay: the Docker limits the app's page saved in data/settings/relay.env (CPU,
# memory, Tor bandwidth), for this app's docker-compose.yml. The file is written by the app's
# page, so it is never sourced: each value must be digits only and is clamped to its range,
# anything else gives the default.
kilojoin_relay_setting() { # name default min max
  local v=""
  if [[ -f "${EXPORTS_APP_DIR}/data/settings/relay.env" ]]; then
    v="$(grep -E "^${1}=[0-9]{1,9}$" "${EXPORTS_APP_DIR}/data/settings/relay.env" 2>/dev/null | tail -n 1 | cut -d= -f2)" || v=""
  fi
  [[ "${v}" =~ ^[0-9]{1,9}$ ]] || v="${2}"
  v=$((10#${v}))
  (( v < ${3} )) && v=${3}
  (( v > ${4} )) && v=${4}
  echo "${v}"
}
kilojoin_relay_cpu="$(kilojoin_relay_setting CPU_PERCENT 100 25 800)"
export APP_KILOJOIN_RELAY_CPUS="$((kilojoin_relay_cpu / 100)).$(printf '%02d' $((kilojoin_relay_cpu % 100)))"
export APP_KILOJOIN_RELAY_MEMORY="$(kilojoin_relay_setting MEMORY_MB 512 256 8192)m"
export APP_KILOJOIN_RELAY_BANDWIDTH_KBPS="$(kilojoin_relay_setting BANDWIDTH_KBPS 1024 100 100000)"
unset -f kilojoin_relay_setting
unset kilojoin_relay_cpu
