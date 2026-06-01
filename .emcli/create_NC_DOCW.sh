#!/bin/bash

#emcli delete_named_credential \
#        -cred_owner="ORADBA" \
#        -cred_name="NC_oracle"


#emcli create_named_credential \
#        -cred_name=NC_oracle \
#        -auth_target_type=host \
#        -cred_type="HostCreds" \
#        -cred_scope="global" \
#        -attributes="HostUserName:oracle;HostPassword:bVgiqBDtzdtC67YE"
#
#emcli test_named_credential \
#        -cred_names=nc_oracle \
#        -target_name=oracle-catalog.merf-o.azure.amsterdam.nl  \
#        -target_type=host


emcli create_named_credential \
        -cred_name=NC_oracle_DMFO01 \
        -auth_target_type=host \
        -cred_type="HostCreds" \
        -cred_scope="global" \
        -attributes="HostUserName:oracle;HostPassword:BeNtaLhrEFvu@PmQU590zxSDKnvOnc"

emcli create_named_credential \
        -cred_name=NC_oracle_DMFO02 \
        -auth_target_type=host \
        -cred_type="HostCreds" \
        -cred_scope="global" \
        -attributes="HostUserName:oracle;HostPassword:DTzr1MfMU8GmKdrgMMc0xS%d4pGE2Z"

emcli create_named_credential \
        -cred_name=NC_oracle_DMFO03 \
        -auth_target_type=host \
        -cred_type="HostCreds" \
        -cred_scope="global" \
        -attributes="HostUserName:oracle;HostPassword:ojWr6rFlWwlZI0b.lwzFFTaOMQqrg5"

emcli create_named_credential \
        -cred_name=NC_oracle_DMFO04 \
        -auth_target_type=host \
        -cred_type="HostCreds" \
        -cred_scope="global" \
        -attributes="HostUserName:oracle;HostPassword:odLeBu2r7eQvB3sZgHATT9ejaEh#NL"


