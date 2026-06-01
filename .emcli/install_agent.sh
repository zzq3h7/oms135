AGENT_HOST="sldboazu1031.cerf-o.azure.amsterdam.nl"
AGENT_HOST_CREDENTIAL="NC_ORACLE_CERF"
AGENT_PORT="3872"
AGENT_BASE_DIR="/u01/app/oracle/agent"
AGENT_PLATFORM="226"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion


AGENT_HOST="sldboazu1030.cerf-o.azure.amsterdam.nl"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion



AGENT_HOST="sldboazu1029.cerf-o.azure.amsterdam.nl"

emcli submit_add_host \
  -host_names="${AGENT_HOST}" \
  -platform="${AGENT_PLATFORM}" \
  -installation_base_directory="${AGENT_BASE_DIR}" \
  -credential_name="${AGENT_HOST_CREDENTIAL}" \
  -port="${AGENT_PORT}" \
  -wait_for_completion

