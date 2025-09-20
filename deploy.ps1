# Script de Despliegue - Azure VM Terraform
# Versión Académica

Write-Host "Iniciando despliegue de Azure VM..." -ForegroundColor Green
Write-Host "Costo estimado: ~$5-10 USD/mes con suscripción gratuita" -ForegroundColor Cyan
Write-Host ""

# Paso 1: Inicializar Terraform
Write-Host "1️ Inicializando Terraform..." -ForegroundColor Yellow
terraform init
if ($LASTEXITCODE -ne 0) {
    Write-Host " Error en terraform init" -ForegroundColor Red
    exit 1
}
Write-Host " Terraform inicializado correctamente" -ForegroundColor Green
Write-Host ""

# Paso 2: Crear plan
Write-Host "2️ Creando plan de despliegue..." -ForegroundColor Yellow
terraform plan -var-file="environments/dev.tfvars" -out=tfplan-academic
if ($LASTEXITCODE -ne 0) {
    Write-Host " Error en terraform plan" -ForegroundColor Red
    exit 1
}
Write-Host " Plan creado correctamente" -ForegroundColor Green
Write-Host ""

# Paso 3: Aplicar cambios
Write-Host "3️ Aplicando cambios..." -ForegroundColor Yellow
terraform apply tfplan-academic
if ($LASTEXITCODE -ne 0) {
    Write-Host " Error en terraform apply" -ForegroundColor Red
    exit 1
}
Write-Host " Despliegue completado exitosamente" -ForegroundColor Green
Write-Host ""

# Mostrar información de conexión
Write-Host "Informacion de conexión:" -ForegroundColor Cyan
terraform output rdp_connection_info
Write-Host ""

# Mostrar IP pública
Write-Host "IP Publica:" -ForegroundColor Cyan
terraform output public_ip
Write-Host ""

Write-Host "¡Despliegue completado! Tu VM está lista para usar." -ForegroundColor Green
Write-Host "Para ahorrar costos, ejecuta '.\destroy.ps1' cuando termines de trabajar." -ForegroundColor Yellow