# Makefile para Azure VM Terraform - Versión Académica
# Simplifica los comandos comunes de Terraform para entorno académico

.PHONY: help init plan apply destroy validate format test clean

# Variables (simplificado para académico)
TF_VAR_FILE = environments/dev.tfvars

# Ayuda
help: ## Mostrar esta ayuda
	@echo "Comandos disponibles:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# Inicialización (simplificado para académico)
init: ## Inicializar Terraform
	terraform init

# Planificación (simplificado para académico)
plan: ## Crear plan de Terraform
	terraform plan -var-file=$(TF_VAR_FILE) -out=tfplan-academic

# Aplicación (simplificado para académico)
apply: ## Aplicar cambios de Terraform
	terraform apply tfplan-academic

# Destrucción (simplificado para académico)
destroy: ## Destruir infraestructura
	terraform destroy -var-file=$(TF_VAR_FILE) -auto-approve

# Validación
validate: ## Validar configuración de Terraform
	terraform validate
	terraform fmt -check -recursive

format: ## Formatear archivos de Terraform
	terraform fmt -recursive

# Testing
test: ## Ejecutar tests
	cd tests && go test -v -timeout 30m

test-short: ## Ejecutar tests rápidos
	cd tests && go test -v -timeout 10m -short

# Limpieza
clean: ## Limpiar archivos temporales
	rm -f tfplan-*
	rm -f .terraform.lock.hcl
	rm -rf .terraform/

# Información
output: ## Mostrar outputs de Terraform
	terraform output

output-json: ## Mostrar outputs en formato JSON
	terraform output -json

# Conexión (simplificado para académico)
connect: ## Mostrar información de conexión
	@echo "Información de conexión:"
	@terraform output rdp_connection_info

# Estado
state: ## Mostrar estado de Terraform
	terraform show

state-list: ## Listar recursos en el estado
	terraform state list

# Workspace
workspace-list: ## Listar workspaces
	terraform workspace list

workspace-show: ## Mostrar workspace actual
	terraform workspace show

# Logs
logs: ## Mostrar logs de la VM
	az vm boot-diagnostics get-boot-log --resource-group $(shell terraform output -raw resource_group_name) --name $(shell terraform output -raw vm_name)

# Setup inicial (simplificado para académico)
setup: ## Configuración inicial del proyecto
	@echo "Configurando proyecto Azure VM Terraform - Versión Académica..."
	@echo "1. Verificando Azure CLI..."
	@az account show > /dev/null 2>&1 || (echo "Error: No estás logueado en Azure. Ejecuta 'az login'" && exit 1)
	@echo "2. Verificando Terraform..."
	@terraform version > /dev/null 2>&1 || (echo "Error: Terraform no está instalado" && exit 1)
	@echo "3. Inicializando Terraform..."
	@$(MAKE) init
	@echo "¡Configuración completada!"

# Despliegue completo (simplificado para académico)
deploy: init plan apply ## Despliegue completo para entorno académico
	@echo "Despliegue académico completado!"
	@echo "Costo estimado: ~$5-10 USD/mes con suscripción gratuita"
