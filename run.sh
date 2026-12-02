#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ "${1:-}" = "destroy" ]; then
  cd infra
  terraform init -input=false
  terraform destroy -auto-approve
  exit 0
fi

mkdir -p evidence

echo "== 1. Build the image"
docker build -t net2008-pa3:1.0 ./app

echo "== 2. Create the stack with Terraform"
cd infra
terraform init -input=false
terraform apply -auto-approve -no-color -replace=docker_container.app | tee ../evidence/terraform_apply.txt
STUDENT_ID=$(terraform output -raw student_id_last4)
REPORT_URL=$(terraform output -raw report_url)
cd ..

echo "== 3. Configure the report server with Ansible, twice"
cd ansible
ansible-playbook -i inventory.ini site.yml -e "student_id_last4=$STUDENT_ID"
ansible-playbook -i inventory.ini site.yml -e "student_id_last4=$STUDENT_ID" | tee ../evidence/ansible_run2.txt
cd ..

echo "== 4. Check the report"
python3 tools/check_report.py "$REPORT_URL" | tee evidence/check_report.txt
curl -s "$REPORT_URL/summary.json" > evidence/summary.json
