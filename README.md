# Terraform en Azure: Creación de una VM Linux con Recursos Asociados

## Objetivo
Aprender a desplegar una máquina virtual Linux en Azure usando Terraform, junto con todos los recursos de red necesarios.

---

## Estructura de Archivos

| Archivo       | Contenido |
|---------------|-----------|
| `main.tf`     | Definición de recursos de Azure (VM, red, IP, NSG, etc.) |
| `variables.tf`| Variables de configuración reutilizables |
| `provider.tf` | Configuración del proveedor de Azure |

---

## Variables (`variables.tf`)

| Variable                  | Descripción                                | Valor por defecto        |
|----------------------------|-------------------------------------------|------------------------|
| `location`                 | Región de despliegue                        | `"Norway East"`         |
| `resource_group_name`      | Nombre del Resource Group                   | `"testjg-rg"`           |
| `vm_size`                  | Tamaño de la VM                             | `"Standard_B2ats_v2"`   |
| `subnet_address_prefix`    | Prefijo de la subred                         | `"10.0.1.0/24"`         |
| `ssh_public_key`           | Clave pública SSH para el usuario admin    | (Obtener de tu `.ssh`)  |

---

## Proveedor (`provider.tf`)

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```


---

## Recursos de Azure (`main.tf`)

| Recurso | Tipo Terraform | Descripción |
|------|---------------|-------------|
| Resource Group | `azurerm_resource_group` | Contenedor lógico donde se despliegan todos los recursos |
| Virtual Network | `azurerm_virtual_network` | Red virtual privada para la máquina virtual |
| Subnet | `azurerm_subnet` | Subred dentro de la Virtual Network |
| Public IP | `azurerm_public_ip` | IP pública para acceder a la VM desde Internet |
| Network Interface (NIC) | `azurerm_network_interface` | Interfaz de red que conecta la VM a la subnet |
| Network Security Group (NSG) | `azurerm_network_security_group` | Controla el tráfico de red entrante y saliente |
| Regla SSH | `security_rule` | Permite acceso SSH por el puerto 22 |
| Asociación NSG–NIC | `azurerm_network_interface_security_group_association` | Asocia el NSG a la interfaz de red |
| Linux Virtual Machine | `azurerm_linux_virtual_machine` | Máquina virtual Ubuntu 22.04 |

---

## Comandos Terraform

| Comando | Descripción |
|-------|-------------|
| `terraform init` | Inicializa el proyecto y descarga los proveedores |
| `terraform init -upgrade` | Actualiza el proveedor Terraform |
| `terraform plan` | Muestra los cambios que se aplicarán |
| `terraform apply` | Crea los recursos en Azure |
| `terraform apply -auto-approve` | Aplica los cambios sin confirmación |
| `terraform destroy` | Elimina todos los recursos creados |
| `terraform destroy -auto-approve` | Elimina los recursos sin confirmación |
| `rm -rf .terraform terraform.tfstate*` | Limpia el estado local de Terraform |