#!/usr/bin/env bash
# NET2008 PA3 pipeline: Docker build -> Terraform -> Ansible (x2) -> check
set -euo pipefail
cd "$(dirname "$0")"

# Use the Ansible virtual environment if it exists
if [[ -d "$HOME/netops-venv/bin" ]]; then
  export PATH="$HOME/netops-venv/bin:$PATH"
fi

if [[ "${1:-}" == "destroy" ]]; then
  echo "== Destroying the stack"
  terraform -chdir=infra init -input=false
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi

mkdir -p evidence

echo "== 1. Build the image net2008-pa3:1.0"
docker build -t net2008-pa3:1.0 app/

echo "== 2. Terraform init and apply"
terraform -chdir=infra init -input=false
terraform -chdir=infra apply -auto-approve -no-color | tee evidence/terraform_apply.txt

URL=$(terraform -chdir=infra output -raw report_url)
STUDENT_ID_LAST4=$(terraform -chdir=infra output -raw student_id_last4)
export STUDENT_ID_LAST4

echo "== 3. Ansible run 1"
ansible-playbook -i ansible/inventory.ini ansible/site.yml

echo "== 3. Ansible run 2 (must be changed=0)"
ansible-playbook -i ansible/inventory.ini ansible/site.yml | tee evidence/ansible_run2.txt
grep -q "changed=0" evidence/ansible_run2.txt

echo "== 4. Check the report at $URL"
python3 tools/check_report.py "$URL" | tee evidence/check_report.txt
curl -fsS "$URL/summary.json" -o evidence/summary.json

echo "== Done. Open $URL"
