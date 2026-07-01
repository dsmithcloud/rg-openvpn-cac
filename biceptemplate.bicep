@secure()
param extensions_enablevmAccess_username string

@secure()
param extensions_enablevmAccess_password string

@secure()
param extensions_enablevmAccess_ssh_key string

@secure()
param extensions_enablevmAccess_reset_ssh string

@secure()
param extensions_enablevmAccess_remove_user string

@secure()
param extensions_enablevmAccess_expiration string
param virtualMachines_vm_openvpn_cac_name string = 'vm-openvpn-cac'
param virtualNetworks_vnet_vpnaas_cac_name string = 'vnet-vpnaas-cac'
param sshPublicKeys_sshkey_vm_openvpn_cac_name string = 'sshkey-vm-openvpn-cac'
param networkSecurityGroups_snet_mgmt_nsg_name string = 'snet-mgmt-nsg'
param networkInterfaces_nic_vm_openvpn_cac_name string = 'nic-vm-openvpn-cac'
param publicIPAddresses_pip_vm_openvpn_cac_name string = 'pip-vm-openvpn-cac'
param networkSecurityGroups_snet_vpngateway_nsg_name string = 'snet-vpngateway-nsg'

resource sshPublicKeys_sshkey_vm_openvpn_cac_name_resource 'Microsoft.Compute/sshPublicKeys@2025-11-01' = {
  name: sshPublicKeys_sshkey_vm_openvpn_cac_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  properties: {
    publicKey: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDu42qMJpOVWUJm1zaec63QqF1PR5RN9aUfMxe+hyeI1jIGrVY0XYpnoPslnulHVrM5Iw0mC1NzxvBj7qpDHmWALLxGrMDj7WBZ3u4y2duSsa4IGZyGrBB8sShe8Qk9nQ1t9XpatGyKPlRxoMNQeXhL6k/sAdjlc+qg1sWR/G10JCQD7QjagirBSmdG6hCv77X4+p6scBn7erXSsPj0Mw2uEyTHaIuXTCKHsl8WyAhYwK1DOFxUAZohVOr4kkZRpN/5co7w3CGmcZz30YbdFsX94vKxek3wWAxBcLB6C3LBMXi44sCUUhwwcnQHhQLKWPTcftY4Edawa37kcairoVfAFa0gyrTBlwPqGbUP4n7Drbyy3ZnnLW+uZbaJvHtQCO3a07H+HPYtCxMQJkKDo5JqkGaVLU7Ao0JzWS9RT6F//iNIb3NJjKJCPe7JY5HO24rFX4Hq8Nn60GPr6NOOEPtjFIEfFNa8YXlNyuUj5iUIbZqLMS8UF67csGDeZv4eD62amR5WsG1xTURcwKHzE3kmPT3eLkWjzpjr13mivFfn3lM0RWCh4dGIyy7g2a6BqqlKBOXKpFY2aNGGzvYrXH5dnf9c3DvNgfi2v53k8DrQHvAYRBphAyVbQEwyVTFUqmWKSy0NaaNY/MvcmqPAo9ttq8RQQ0GnlKavmfNrE9hU+w== openvpn-quick-20250924-180759'
  }
}

resource networkSecurityGroups_snet_mgmt_nsg_name_resource 'Microsoft.Network/networkSecurityGroups@2025-05-01' = {
  name: networkSecurityGroups_snet_mgmt_nsg_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  properties: {
    securityRules: []
  }
}

resource networkSecurityGroups_snet_vpngateway_nsg_name_resource 'Microsoft.Network/networkSecurityGroups@2025-05-01' = {
  name: networkSecurityGroups_snet_vpngateway_nsg_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  properties: {
    securityRules: [
      {
        name: 'Allow-OpenVPN'
        id: networkSecurityGroups_snet_vpngateway_nsg_name_Allow_OpenVPN.id
        properties: {
          protocol: 'Udp'
          sourcePortRange: '*'
          destinationPortRange: '1194'
          sourceAddressPrefix: 'Internet'
          destinationAddressPrefix: '10.0.0.0/27'
          access: 'Allow'
          priority: 100
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
      {
        name: 'Allow-HTTPS'
        id: networkSecurityGroups_snet_vpngateway_nsg_name_Allow_HTTPS.id
        properties: {
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '443'
          sourceAddressPrefix: 'Internet'
          destinationAddressPrefix: '10.0.0.0/27'
          access: 'Allow'
          priority: 110
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
      {
        name: 'Allow-SSH'
        id: networkSecurityGroups_snet_vpngateway_nsg_name_Allow_SSH.id
        properties: {
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '22'
          sourceAddressPrefix: '99.164.34.51/32'
          destinationAddressPrefix: '10.0.0.0/27'
          access: 'Allow'
          priority: 120
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
    ]
  }
}

resource publicIPAddresses_pip_vm_openvpn_cac_name_resource 'Microsoft.Network/publicIPAddresses@2025-05-01' = {
  name: publicIPAddresses_pip_vm_openvpn_cac_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  properties: {
    ipAddress: '52.237.30.54'
    publicIPAddressVersion: 'IPv4'
    publicIPAllocationMethod: 'Static'
    idleTimeoutInMinutes: 4
    dnsSettings: {
      domainNameLabel: 'vm-openvpn-cac-gx7syhufxbods'
      fqdn: 'vm-openvpn-cac-gx7syhufxbods.canadacentral.cloudapp.azure.com'
    }
    ipTags: []
    ddosSettings: {
      protectionMode: 'VirtualNetworkInherited'
    }
  }
}

resource virtualMachines_vm_openvpn_cac_name_resource 'Microsoft.Compute/virtualMachines@2025-11-01' = {
  name: virtualMachines_vm_openvpn_cac_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  plan: {
    name: 'openvpnas'
    product: 'openvpnas'
    publisher: 'openvpn'
  }
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_B2s'
    }
    storageProfile: {
      imageReference: {
        publisher: 'openvpn'
        offer: 'openvpnas'
        sku: 'openvpnas'
        version: 'latest'
      }
      osDisk: {
        osType: 'Linux'
        name: 'osdisk-${virtualMachines_vm_openvpn_cac_name}'
        createOption: 'FromImage'
        caching: 'ReadWrite'
        managedDisk: {
          storageAccountType: 'StandardSSD_LRS'
          id: resourceId('Microsoft.Compute/disks', 'osdisk-${virtualMachines_vm_openvpn_cac_name}')
        }
        deleteOption: 'Detach'
        diskSizeGB: 30
      }
      dataDisks: []
    }
    osProfile: {
      computerName: virtualMachines_vm_openvpn_cac_name
      linuxConfiguration: {
        disablePasswordAuthentication: true
        ssh: {
          publicKeys: [
            {
              path: '/home/azroot/.ssh/authorized_keys'
              keyData: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDu42qMJpOVWUJm1zaec63QqF1PR5RN9aUfMxe+hyeI1jIGrVY0XYpnoPslnulHVrM5Iw0mC1NzxvBj7qpDHmWALLxGrMDj7WBZ3u4y2duSsa4IGZyGrBB8sShe8Qk9nQ1t9XpatGyKPlRxoMNQeXhL6k/sAdjlc+qg1sWR/G10JCQD7QjagirBSmdG6hCv77X4+p6scBn7erXSsPj0Mw2uEyTHaIuXTCKHsl8WyAhYwK1DOFxUAZohVOr4kkZRpN/5co7w3CGmcZz30YbdFsX94vKxek3wWAxBcLB6C3LBMXi44sCUUhwwcnQHhQLKWPTcftY4Edawa37kcairoVfAFa0gyrTBlwPqGbUP4n7Drbyy3ZnnLW+uZbaJvHtQCO3a07H+HPYtCxMQJkKDo5JqkGaVLU7Ao0JzWS9RT6F//iNIb3NJjKJCPe7JY5HO24rFX4Hq8Nn60GPr6NOOEPtjFIEfFNa8YXlNyuUj5iUIbZqLMS8UF67csGDeZv4eD62amR5WsG1xTURcwKHzE3kmPT3eLkWjzpjr13mivFfn3lM0RWCh4dGIyy7g2a6BqqlKBOXKpFY2aNGGzvYrXH5dnf9c3DvNgfi2v53k8DrQHvAYRBphAyVbQEwyVTFUqmWKSy0NaaNY/MvcmqPAo9ttq8RQQ0GnlKavmfNrE9hU+w== openvpn-quick-20250924-180759'
            }
          ]
        }
        provisionVMAgent: true
        patchSettings: {
          patchMode: 'ImageDefault'
          assessmentMode: 'ImageDefault'
        }
      }
      secrets: []
      allowExtensionOperations: true
      requireGuestProvisionSignal: true
      adminUsername: 'azroot'
    }
    securityProfile: {
      securityType: 'Standard'
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterfaces_nic_vm_openvpn_cac_name_resource.id
        }
      ]
    }
  }
}

resource virtualMachines_vm_openvpn_cac_name_enablevmAccess 'Microsoft.Compute/virtualMachines/extensions@2025-11-01' = {
  parent: virtualMachines_vm_openvpn_cac_name_resource
  name: 'enablevmAccess'
  location: 'canadacentral'
  properties: {
    autoUpgradeMinorVersion: true
    publisher: 'Microsoft.OSTCExtensions'
    type: 'VMAccessForLinux'
    typeHandlerVersion: '1.5'
    settings: {}
    protectedSettings: {
      username: extensions_enablevmAccess_username
      password: extensions_enablevmAccess_password
      ssh_key: extensions_enablevmAccess_ssh_key
      reset_ssh: extensions_enablevmAccess_reset_ssh
      remove_user: extensions_enablevmAccess_remove_user
      expiration: extensions_enablevmAccess_expiration
    }
  }
}

resource networkSecurityGroups_snet_vpngateway_nsg_name_Allow_HTTPS 'Microsoft.Network/networkSecurityGroups/securityRules@2025-05-01' = {
  name: '${networkSecurityGroups_snet_vpngateway_nsg_name}/Allow-HTTPS'
  properties: {
    protocol: 'Tcp'
    sourcePortRange: '*'
    destinationPortRange: '443'
    sourceAddressPrefix: 'Internet'
    destinationAddressPrefix: '10.0.0.0/27'
    access: 'Allow'
    priority: 110
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_snet_vpngateway_nsg_name_resource
  ]
}

resource networkSecurityGroups_snet_vpngateway_nsg_name_Allow_OpenVPN 'Microsoft.Network/networkSecurityGroups/securityRules@2025-05-01' = {
  name: '${networkSecurityGroups_snet_vpngateway_nsg_name}/Allow-OpenVPN'
  properties: {
    protocol: 'Udp'
    sourcePortRange: '*'
    destinationPortRange: '1194'
    sourceAddressPrefix: 'Internet'
    destinationAddressPrefix: '10.0.0.0/27'
    access: 'Allow'
    priority: 100
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_snet_vpngateway_nsg_name_resource
  ]
}

resource networkSecurityGroups_snet_vpngateway_nsg_name_Allow_SSH 'Microsoft.Network/networkSecurityGroups/securityRules@2025-05-01' = {
  name: '${networkSecurityGroups_snet_vpngateway_nsg_name}/Allow-SSH'
  properties: {
    protocol: 'Tcp'
    sourcePortRange: '*'
    destinationPortRange: '22'
    sourceAddressPrefix: '99.164.34.51/32'
    destinationAddressPrefix: '10.0.0.0/27'
    access: 'Allow'
    priority: 120
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_snet_vpngateway_nsg_name_resource
  ]
}

resource networkInterfaces_nic_vm_openvpn_cac_name_resource 'Microsoft.Network/networkInterfaces@2025-05-01' = {
  name: networkInterfaces_nic_vm_openvpn_cac_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  kind: 'Regular'
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        id: '${networkInterfaces_nic_vm_openvpn_cac_name_resource.id}/ipConfigurations/ipconfig1'
        properties: {
          privateIPAddress: '10.0.0.4'
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: publicIPAddresses_pip_vm_openvpn_cac_name_resource.id
          }
          subnet: {
            id: virtualNetworks_vnet_vpnaas_cac_name_snet_vpngateway.id
          }
          primary: true
          privateIPAddressVersion: 'IPv4'
        }
      }
    ]
    dnsSettings: {
      dnsServers: []
    }
    enableAcceleratedNetworking: false
    enableIPForwarding: true
    disableTcpStateTracking: false
    nicType: 'Standard'
    auxiliaryMode: 'None'
    auxiliarySku: 'None'
  }
}

resource virtualNetworks_vnet_vpnaas_cac_name_resource 'Microsoft.Network/virtualNetworks@2025-05-01' = {
  name: virtualNetworks_vnet_vpnaas_cac_name
  location: 'canadacentral'
  tags: {
    Environment: 'Production'
    Project: 'OpenVPNaaS'
  }
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/24'
      ]
    }
    privateEndpointVNetPolicies: 'Disabled'
    subnets: [
      {
        name: 'snet-vpngateway'
        id: virtualNetworks_vnet_vpnaas_cac_name_snet_vpngateway.id
        properties: {
          addressPrefix: '10.0.0.0/27'
          networkSecurityGroup: {
            id: networkSecurityGroups_snet_vpngateway_nsg_name_resource.id
          }
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
        }
      }
      {
        name: 'snet-mgmt'
        id: virtualNetworks_vnet_vpnaas_cac_name_snet_mgmt.id
        properties: {
          addressPrefix: '10.0.0.32/27'
          networkSecurityGroup: {
            id: networkSecurityGroups_snet_mgmt_nsg_name_resource.id
          }
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
        }
      }
    ]
    virtualNetworkPeerings: []
    enableDdosProtection: false
  }
}

resource virtualNetworks_vnet_vpnaas_cac_name_snet_mgmt 'Microsoft.Network/virtualNetworks/subnets@2025-05-01' = {
  name: '${virtualNetworks_vnet_vpnaas_cac_name}/snet-mgmt'
  properties: {
    addressPrefix: '10.0.0.32/27'
    networkSecurityGroup: {
      id: networkSecurityGroups_snet_mgmt_nsg_name_resource.id
    }
    delegations: []
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
  }
  dependsOn: [
    virtualNetworks_vnet_vpnaas_cac_name_resource
  ]
}

resource virtualNetworks_vnet_vpnaas_cac_name_snet_vpngateway 'Microsoft.Network/virtualNetworks/subnets@2025-05-01' = {
  name: '${virtualNetworks_vnet_vpnaas_cac_name}/snet-vpngateway'
  properties: {
    addressPrefix: '10.0.0.0/27'
    networkSecurityGroup: {
      id: networkSecurityGroups_snet_vpngateway_nsg_name_resource.id
    }
    delegations: []
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
  }
  dependsOn: [
    virtualNetworks_vnet_vpnaas_cac_name_resource
  ]
}
