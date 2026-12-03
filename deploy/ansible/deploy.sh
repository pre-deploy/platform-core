#!/bin/bash

ansible-playbook playbooks/deploy_infra.yml --syntax-check

ansible-playbook playbooks/deploy_infra.yml --list-tags

ansible-playbook playbooks/deploy_infra.yml --tags casdoor
ansible-playbook playbooks/deploy_infra.yml --tags apisix
ansible-playbook playbooks/deploy_infra.yml --tags postgres
