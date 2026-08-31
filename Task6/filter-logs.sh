#!/bin/bash

# путь до audit.log
LOG=$1
# путь до audit_extract.json
OUTPUT=$2

jq -s '[
  (.[] | select(.stage=="ResponseComplete" and .objectRef.resource=="secrets" and .verb=="get")),
  (.[] | select(.stage=="ResponseComplete" and .objectRef.subresource=="exec")),
  (.[] | select(.stage=="ResponseComplete" and .objectRef.resource=="pods" and .verb=="create" and .requestObject.spec.containers[0].securityContext.privileged==true and (.user.username | startswith("system:") | not))),
  (.[] | select(.stage=="ResponseComplete" and .objectRef.resource=="rolebindings" and .verb=="create" and ((.requestObject.roleRef.name=="cluster-admin") or (.objectRef.name=="escalate-binding")))),
  (.[] | select(.stage=="ResponseComplete" and .objectRef.name=="audit-policy"))
] | unique_by(.auditID)' "$LOG" > "$OUTPUT" 2>/dev/null
