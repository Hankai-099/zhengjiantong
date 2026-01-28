#!/usr/bin/env bash
set -e
BASE=${BASE:-http://127.0.0.1:3000}

echo "health"
curl -s ${BASE}/health || true

echo "send sms code"
curl -s -X POST ${BASE}/auth/send_code -H 'Content-Type: application/json' -d '{"purpose":"login_admin","channel":"sms","target":"13800000001"}' || true

echo "send email code"
curl -s -X POST ${BASE}/auth/send_code -H 'Content-Type: application/json' -d '{"purpose":"login_admin","channel":"email","target":"admin_cs@xxu.edu.cn"}' || true

echo "verify code 示例（替换challenge_id与code）"
echo "curl -X POST ${BASE}/auth/verify_code -H 'Content-Type: application/json' -d '{"challenge_id":123,"code":"123456"}'"

echo "login 示例（替换ticket）"
echo "curl -X POST ${BASE}/auth/login_admin -H 'Content-Type: application/json' -d '{"account":"admin_cs@xxu.edu.cn","sms_ticket":"ticket1","email_ticket":"ticket2"}'"
