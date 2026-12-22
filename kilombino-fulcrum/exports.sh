# Fulcrum for the Bitcoin BLAKE2b chain (privkeyio's build), copied from Horizon's
# btc-fulcrum for Kilombino's store. Only the app id, the variable prefix, the IP
# addresses and the ports change, so it can sit beside the official Fulcrum and
# Electrs apps and Horizon's. .106/.107 and 10.21.22.106: free in getumbrel/umbrel-apps,
# Horizon's store and this store (Electrs Pruned uses .102 to .105).
export APP_KILOMBINO_FULCRUM_IP="10.21.22.106"
export APP_KILOMBINO_FULCRUM_NODE_IP="10.21.21.106"

# Electrum TCP port, on the app network and published on the device (official
# Fulcrum and Horizon's use 50002, Electrs 50001, Electrs Pruned 50601).
export APP_KILOMBINO_FULCRUM_NODE_PORT="50701"
export APP_KILOMBINO_FULCRUM_ADMIN_PORT="8000"

for var in \
	IP \
	NODE_IP \
	NODE_PORT \
; do
	  electrs_var="APP_ELECTRS_${var}"
	  fulcrum_var="APP_KILOMBINO_FULCRUM_${var}"
	if [ -n "${!fulcrum_var-}" ]; then
        export "$electrs_var"="${!electrs_var:=${!fulcrum_var}}"
    else
        echo "Warning: $fulcrum_var is unset or empty"
    fi
done

rpc_hidden_service_file="${EXPORTS_TOR_DATA_DIR}/app-${EXPORTS_APP_ID}-rpc/hostname"
export APP_KILOMBINO_FULCRUM_RPC_HIDDEN_SERVICE="$(cat "${rpc_hidden_service_file}" 2>/dev/null || echo "notyetset.onion")"
