# --------------------------
# Resource Group
# --------------------------
resource "azurerm_resource_group" "resource_group_testjg" {
  name     = var.resource_group_name
  location = var.location
}
# --------------------------
# Virtual Network
# --------------------------
resource "azurerm_virtual_network" "virtual_network_testjg" {
  name                = "vnetjg"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.resource_group_testjg.name
}




# --------------------------
# Subnet
# --------------------------
resource "azurerm_subnet" "subnet_testjg" {
  name                 = "subnetjg"
  resource_group_name  = azurerm_resource_group.resource_group_testjg.name
  virtual_network_name = azurerm_virtual_network.virtual_network_testjg.name
  address_prefixes     = ["10.0.1.0/24"]
}
# --------------------------
# IP public
# --------------------------
resource "azurerm_public_ip" "my_public_ip" {
  name                = "publicipjg"
  location            = var.location
  resource_group_name = azurerm_resource_group.resource_group_testjg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

# --------------------------
# Network Interface
# --------------------------
resource "azurerm_network_interface" "net_interfacejg" {
  name                = "nicjg"
  location            = var.location
  resource_group_name = azurerm_resource_group.resource_group_testjg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_testjg.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.my_public_ip.id

  }
}
# --------------------------
# Network Security Group (NSG)
# --------------------------
resource "azurerm_network_security_group" "nsg_testjg" {
  name                = "nsg-jg"
  location            = var.location
  resource_group_name = azurerm_resource_group.resource_group_testjg.name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# --------------------------
# Asociar NSG a la interfaz de red
# --------------------------
resource "azurerm_network_interface_security_group_association" "nic_nsg_assoc_jg" {
  network_interface_id      = azurerm_network_interface.net_interfacejg.id
  network_security_group_id = azurerm_network_security_group.nsg_testjg.id
}
# --------------------------
# Virtual Machine 
# --------------------------
resource "azurerm_linux_virtual_machine" "w11jg" {
  name                = "ubuntu-jg-vm"
  resource_group_name = azurerm_resource_group.resource_group_testjg.name
  location            = var.location
  size                = var.vm_size

  admin_username = var.admin_username
  admin_password = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.net_interfacejg.id
  ]

  os_disk {
    name                 = "osdisk-ubuntu"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  disable_password_authentication = false
}

