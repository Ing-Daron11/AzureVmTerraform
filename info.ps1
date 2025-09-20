# Script de Información - Azure VM Terraform
# Versión Académica

Write-Host "📊 Información de la infraestructura desplegada:" -ForegroundColor Green
Write-Host ""

# Verificar si hay recursos desplegados
Write-Host "🔍 Verificando estado de la infraestructura..." -ForegroundColor Yellow
$state = terraform show -json 2>$null | ConvertFrom-Json

if ($state -eq $null -or $state.resources.Count -eq 0) {
    Write-Host "❌ No hay infraestructura desplegada." -ForegroundColor Red
    Write-Host "💡 Ejecuta '.\deploy.ps1' para desplegar la VM." -ForegroundColor Yellow
    exit 0
}

Write-Host "✅ Infraestructura desplegada encontrada" -ForegroundColor Green
Write-Host ""

# Mostrar outputs
Write-Host "📋 Información de conexión:" -ForegroundColor Cyan
terraform output rdp_connection_info
Write-Host ""

Write-Host "🌐 IP Pública:" -ForegroundColor Cyan
terraform output public_ip
Write-Host ""

Write-Host "🏷️ Nombre de la VM:" -ForegroundColor Cyan
terraform output vm_name
Write-Host ""

Write-Host "🏢 Grupo de recursos:" -ForegroundColor Cyan
terraform output resource_group_name
Write-Host ""

Write-Host "💡 Comandos útiles:" -ForegroundColor Yellow
Write-Host "   .\deploy.ps1  - Desplegar infraestructura" -ForegroundColor White
Write-Host "   .\destroy.ps1 - Destruir infraestructura (ahorrar costos)" -ForegroundColor White
Write-Host "   .\info.ps1    - Ver esta información" -ForegroundColor White
