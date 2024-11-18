module "infra_production" {
    source = "../../infra"

    env                                 = "production"

    public_subnet_cidr_blocks           = ["10.0.0.0/24"]
    private_subnet_cidr_blocks          = ["10.20.30.0/24"]

    bastion_host_hostname               = "bastion-host"
    bastion_host_private_ip             = "10.20.30.5"
    bastion_host_preemptible            = true
    bastion_host_platform_id            = "standard-v3"
    bastion_host_cores                  = 2
    bastion_host_memory                 = 2
    bastion_host_core_fraction          = 20
    bastion_host_ssh_keys               = "../ssh-keys-bastion-host.txt"
    bastion_host_cloud_init             = "../cloud-init-bastion-host.yml"

    monitor_host_hostname               = "monitor-host"
    monitor_host_private_ip             = "10.20.30.10"
    monitor_host_preemptible            = true
    monitor_host_platform_id            = "standard-v3"
    monitor_host_cores                  = 2
    monitor_host_memory                 = 2
    monitor_host_core_fraction          = 20
    monitor_host_ssh_keys               = "../ssh-keys-monitor-host.txt"
    monitor_host_cloud_init             = "../cloud-init-monitor-host.yml"

    storage_host_hostname               = "storage-host"
    storage_host_private_ip             = "10.20.30.11"
    storage_host_preemptible            = true
    storage_host_platform_id            = "standard-v3"
    storage_host_cores                  = 2
    storage_host_memory                 = 2
    storage_host_core_fraction          = 20
    storage_host_ssh_keys               = "../ssh-keys-storage-host.txt"
    storage_host_cloud_init             = "../cloud-init-storage-host.yml"

    kuber_master_1_node_hostname        = "kuber-master-1"
    kuber_master_1_node_private_ip      = "10.20.30.40"
    kuber_master_1_node_preemptible     = true
    kuber_master_1_node_platform_id     = "standard-v3"
    kuber_master_1_node_cores           = 2
    kuber_master_1_node_memory          = 2
    kuber_master_1_node_core_fraction   = 20
    kuber_master_1_node_ssh_keys        = "../ssh-keys-kuber-node.txt"
    kuber_master_1_node_cloud_init      = "../cloud-init-kuber-node.yml"

    kuber_worker_1_node_hostname        = "kuber-worker-1"
    kuber_worker_1_node_private_ip      = "10.20.30.101"
    kuber_worker_1_node_preemptible     = true
    kuber_worker_1_node_platform_id     = "standard-v3"
    kuber_worker_1_node_cores           = 2
    kuber_worker_1_node_memory          = 2
    kuber_worker_1_node_core_fraction   = 20
    kuber_worker_1_node_ssh_keys        = "../ssh-keys-kuber-node.txt"
    kuber_worker_1_node_cloud_init      = "../cloud-init-kuber-node.yml"

    kuber_worker_2_node_hostname        = "kuber-worker-2"
    kuber_worker_2_node_private_ip      = "10.20.30.102"
    kuber_worker_2_node_preemptible     = true
    kuber_worker_2_node_platform_id     = "standard-v3"
    kuber_worker_2_node_cores           = 2
    kuber_worker_2_node_memory          = 2
    kuber_worker_2_node_core_fraction   = 20
    kuber_worker_2_node_ssh_keys        = "../ssh-keys-kuber-node.txt"
    kuber_worker_2_node_cloud_init      = "../cloud-init-kuber-node.yml"
}
