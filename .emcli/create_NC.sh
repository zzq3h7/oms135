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


emcli delete_named_credential \
        -cred_owner="ORADBA" \
        -cred_name="NC_dbsnmp"


emcli create_named_credential \
        -cred_name=NC_dbsnmp \
        -auth_target_type=oracle_database \
        -cred_type="DBCreds" \
        -cred_scope="global" \
        -attributes="DBUserName:dbsnmp;DBPassword:M8sqyjK63x"

emcli test_named_credential \
        -cred_names=nc_dbsnmp \
        -target_name=CDB5418P.amsterdam.nl \
        -target_type=oracle_database

emcli delete_named_credential \
        -cred_owner="ORADBA" \
        -cred_name="NC_C##ORADBA"


emcli create_named_credential \
        -cred_name=NC_C##ORADBA \
        -auth_target_type=oracle_database \
        -cred_type="DBCreds" \
        -cred_scope="global" \
        -attributes="DBUserName:c##oradba;DBPassword:SsCSv3iR5U0gkLDfjzUUEzQ9L9"

emcli test_named_credential \
        -cred_names=nc_C##ORADBA \
        -target_name=CDB5418P.amsterdam.nl \
        -target_type=oracle_database

emcli create_named_credential \
        -cred_name=NC_oracle_cerffo01adam \
        -auth_target_type=host \
        -cred_type="HostCreds" \
        -cred_scope="global" \
        -attributes="HostUserName:oracle;HostPassword:rqlryWQFmesk5wWA6fBOr2Dx@gVmYJ"

emcli test_named_credential \
        -cred_names=NC_oracle_cerffo01adam \
        -target_name=sldboazu2006.basis.lan  \
        -target_type=host


