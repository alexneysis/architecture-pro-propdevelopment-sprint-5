#!/bin/bash

path_to_log=${1:-audit.json}

echo "Analyse logs from ${path_to_log}"

cat ${path_to_log} | jq 'select(
    (.objectRef.resource=="secrets"  and (.verb=="get" or .verb=="list"))
    or (.verb=="create" or .verb=="get" and .objectRef.subresource=="exec")
    or (.objectRef.resource=="pods" and .requestObject.spec.containers[]?.securityContext?.privileged // false == true)
    )' > audit-extract.json && echo "Analysed logs saved to audit-extract.json"
