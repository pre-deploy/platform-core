#!/bin/bash

ansible-playbook playbooks/deploy_infra.yml --syntax-check

ansible-playbook playbooks/deploy_infra.yml --list-tags

ansible-playbook playbooks/deploy_infra.yml --ask-vault-pass

ansible-playbook playbooks/deploy_infra.yml --tags casdoor --ask-vault-pass
ansible-playbook playbooks/deploy_infra.yml --tags apisix --ask-vault-pass
ansible-playbook playbooks/deploy_infra.yml --tags postgres --ask-vault-pass --limit=proxmox_vms_postgres
ansible-playbook playbooks/deploy_infra.yml --tags docker --ask-vault-pass
