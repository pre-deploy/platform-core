## To comment all lines in file by vi :%s/^/#/
## Just defined lines :5,15s/^/#/
## Uncomment :%s/^#//
#
#resource "local_file" "ansible_config" {
#  filename = "${path.module}/ansible/ansible.cfg"
#
#  content  = <<EOT
#[defaults]
#host_key_checking = False
#interpreter_python = auto_silent
#EOT
#}
#
#resource "local_file" "ansible_inventory" {
#  filename = "${path.module}/ansible/hosts.ini"
#  
#  content  = <<EOT
#%{ for vm in proxmox_virtual_environment_vm.ubuntu_vm ~}
#${vm.name} ansible_host=${vm.ipv4_addresses[1][0]} ansible_user=kod
#%{ endfor ~}
#[kube_control_plane]
## node1 ansible_host=95.54.0.12  # ip=10.3.0.1 etcd_member_name=etcd1
#[etcd:children]
#kube_control_plane
#
#[kube_node]
## node4 ansible_host=95.54.0.15  # ip=10.3.0.4
## node5 ansible_host=95.54.0.16  # ip=10.3.0.5
#EOT
#}
