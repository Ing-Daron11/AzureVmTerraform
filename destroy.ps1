# Script de Destrucción - Azure VM Terraform
# Versión Académica

Write-Host "Iniciando destruccion de Azure VM..." -ForegroundColor Red
Write-Host "Esto eliminara todos los recursos para ahorrar costos." -ForegroundColor Yellow
Write-Host ""

# Confirmación de seguridad
$confirmation = Read-Host "¿Estas seguro de que quieres destruir la infraestructura? (y/N)"
if ($confirmation -ne "y" -and $confirmation -ne "Y") {
    Write-Host "Operación cancelada." -ForegroundColor Yellow
    exit 0
}

Write-Host ""

# Destruir infraestructura
Write-Host "Destruyendo infraestructura..." -ForegroundColor Yellow
terraform destroy -var-file="environments/dev.tfvars" -auto-approve
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en terraform destroy" -ForegroundColor Red
    exit 1
}

Write-Host "Infraestructura destruida exitosamente" -ForegroundColor Green
Write-Host ""

# Limpiar archivos temporales
Write-Host "Limpiando archivos temporales..." -ForegroundColor Yellow
Remove-Item -Force tfplan-* -ErrorAction SilentlyContinue
Write-Host "Limpieza completada" -ForegroundColor Green
Write-Host ""

Write-Host "¡Ahorras costos! La infraestructura ha sido destruida." -ForegroundColor Green
Write-Host "Para volver a desplegar, ejecuta '.\deploy.ps1'" -ForegroundColor Cyan
