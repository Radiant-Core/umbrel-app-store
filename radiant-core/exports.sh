# What other apps on the Umbrel use to reach this node
export APP_RADIANT_NODE_HOST="radiant-core_node_1"
export APP_RADIANT_DATA_DIR="${EXPORTS_APP_DATA_DIR}/radiant"
export APP_RADIANT_NETWORK="mainnet"

export APP_RADIANT_P2P_PORT="7333"
export APP_RADIANT_RPC_PORT="7332"
# Block and transaction notifications (hashblock, rawtx) for indexers. No password: reachable
# on the Umbrel network only.
export APP_RADIANT_ZMQ_PORT="29000"

export APP_RADIANT_RPC_USER="umbrel"
# A fixed name, not ${app_entropy_identifier}: an app that depends on this one sources the
# file as itself, and would otherwise derive a different password
export APP_RADIANT_RPC_PASS="$(derive_entropy "radiant-core-rpc-password")"
