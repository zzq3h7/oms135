AGENT_HOST_CREDENTIAL="NC_ORACLE_FBACC02"
AGENT_PORT="3872"
AGENT_BASE_DIR="/u01/app/oracle/agent"
AGENT_PLATFORM="226"

AGENT_HOST="sldboazu1155.basis.lan"

#emcli submit_add_host \
#  -host_names="${AGENT_HOST}" \
#  -platform="${AGENT_PLATFORM}" \
#  -installation_base_directory="${AGENT_BASE_DIR}" \
#  -credential_name="${AGENT_HOST_CREDENTIAL}" \
#  -port="${AGENT_PORT}" \
#  -wait_for_completion

AGENT_HOST="sldboazu1157.basis.lan"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion

AGENT_HOST="sldboazu2047.basis.lan"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion

AGENT_HOST="sldboazu2048.basis.lan"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion

