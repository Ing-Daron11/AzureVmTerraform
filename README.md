# Azure VM Terraform - Academic Version

Este proyecto implementa una infraestructura modular de Azure VM usando Terraform, siguiendo buenas prácticas de DevOps para un entorno académico y suscripción gratuita de estudiante.

## ¿Qué se hizo?

- Se modularizó la infraestructura en componentes independientes: red, seguridad, cómputo y monitoreo.
- Se optimizó la configuración para minimizar costos y facilitar el aprendizaje.
- Se simplificó la autenticación y la seguridad para uso académico.
- Se incluyeron scripts automatizados para despliegue y destrucción.

## Requisitos

- Terraform >= 1.0
- Azure CLI
- Suscripción gratuita de Azure para estudiantes

## Ejecución

1. Clona el repositorio y accede al directorio:

   ```bash
   git clone <repository-url>
   cd AzureVmTerraform
   ```

2. Inicia sesión en Azure:

   ```bash
   az login
   ```

3. Despliega la infraestructura:

   ```bash
   powershell -ExecutionPolicy Bypass -File deploy.ps1
   ```

4. Para destruir la infraestructura y ahorrar costos:

   ```bash
   powershell -ExecutionPolicy Bypass -File destroy.ps1
   ```

## Notas

- La configuración está optimizada para ambientes académicos y bajo costo.
- Los módulos pueden reutilizarse en otros proyectos.
- Para modificar variables, edita los archivos en `environments/`.

---

Proyecto académico para aprendizaje de Infrastructure as Code con Terraform y Azure.