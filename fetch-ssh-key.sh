#!/bin/bash
# Goldman Sachs pattern: retrieve SSH key from Secrets Manager at runtime
# Key material never touches disk - loaded directly into ssh-agent memory


SECRET_NAME="sre-lab/ansible-ssh-key"
REGION="us-east-1"

echo "[*] Retrieving SSH key from AWS Secrets Manager..."
KEY_MATERIAL=$(aws secretsmanager get-secret-value \
  --secret-id "$SECRET_NAME" \
  --region "$REGION" \
  --query "SecretString" \
  --output text)

echo "[*] Starting ssh-agent..."
eval $(ssh-agent -s)

echo "[*] Loading key into agent memory..."
echo "$KEY_MATERIAL" | ssh-add -

echo "[*] Key loaded. Agent PID: $SSH_AGENT_PID"
echo "[*] Key fingerprint:"
ssh-add -l

echo "[*] Ready. Run: ansible all -m ping"
