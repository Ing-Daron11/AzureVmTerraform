# 🎓 Azure VM Terraform - Versión Académica

Este proyecto implementa una infraestructura modular de Azure VM optimizada para **entorno académico** y **suscripción gratuita de estudiante** ($100 USD anuales).

## 🏗️ Arquitectura

El proyecto está estructurado de forma modular con los siguientes componentes:

```
├── modules/
│   ├── networking/     # Red virtual, subred, NSG, IP pública
│   ├── compute/        # Máquina virtual y discos
│   ├── security/       # Key Vault y gestión de secretos
│   └── monitoring/     # Log Analytics, alertas y métricas
├── environments/       # Configuraciones por ambiente
├── tests/             # Tests automatizados con Terratest
├── scripts/           # Scripts de automatización
└── .github/workflows/ # Pipeline de CI/CD
```

## ✨ Características (Versión Académica)

- **💰 Económico**: Optimizado para suscripción gratuita de estudiante
- **🏗️ Modular**: Arquitectura separada en módulos reutilizables
- **🎓 Simple**: Autenticación por contraseña (sin SSH complejo)
- **📚 Educativo**: Enfoque en aprendizaje de Infrastructure as Code
- **🔧 Práctico**: Fácil de usar y entender
- **💾 Local**: State local (sin backend remoto costoso)

## 🚀 Inicio Rápido

### Prerrequisitos

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
- **Suscripción gratuita de Azure para estudiantes** ($100 USD anuales)
- Cuenta de estudiante verificada

### 1. Configuración Inicial

```bash
# Clonar el repositorio
git clone <repository-url>
cd AzureVmTerraform

# Iniciar sesión en Azure
az login

# Configuración automática
make setup
```

### 2. Despliegue (Solo un ambiente económico)

```bash
# Despliegue completo con un comando
make deploy

# O paso a paso
make init
make plan
make apply
```

### 3. Conexión a la VM

```bash
# Mostrar información de conexión
make connect

# O manualmente
terraform output rdp_connection_info
```

**Costo estimado**: ~$5-10 USD/mes con suscripción gratuita

## 🔧 Configuración

### Variables Principales (Versión Académica)

| Variable | Descripción | Default | Costo |
|----------|-------------|---------|-------|
| `environment` | Ambiente académico | academic | - |
| `project_name` | Nombre del proyecto | azure-vm-academic | - |
| `location` | Región de Azure | East US | Económica |
| `vm_size` | Tamaño de la VM | Standard_B1s | ~$5/mes |
| `admin_username` | Usuario administrador | student | - |
| `admin_password` | Contraseña | StudentPassword123! | - |
| `enable_monitoring` | Habilitar monitoring | false | Ahorra costos |

### Configuración Optimizada

- **Solo un ambiente**: `environments/dev.tfvars` (renombrado para académico)
- **VM más pequeña**: Standard_B1s (1 vCPU, 1 GB RAM)
- **Sin monitoring**: Para ahorrar costos
- **Sin Key Vault**: Autenticación simple por contraseña
- **Acceso abierto**: Para facilitar proyectos académicos

## 🧪 Testing (Opcional para Académico)

### Ejecutar Tests

```bash
# Tests simplificados (opcional)
cd tests
.\run_tests.ps1
```

### Tests Incluidos

- ✅ Validación de recursos creados
- ✅ Tests de networking
- ✅ Tests de compute
- ⚠️ Tests de seguridad (simplificados)

## 🚀 CI/CD (Opcional para Académico)

El proyecto incluye un pipeline de GitHub Actions simplificado:

1. **Validación**: Formato y sintaxis básica
2. **Plan**: Genera plan para el ambiente académico
3. **Apply**: Despliega automáticamente

### Configurar Secrets (Opcional)

Si quieres usar CI/CD, configura estos secrets en GitHub:

- `AZURE_CLIENT_ID`
- `AZURE_CLIENT_SECRET`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

## 📊 Monitoring (Deshabilitado para Ahorrar Costos)

### ¿Por qué está deshabilitado?

- **Costo**: Log Analytics cuesta ~$2-5/mes adicionales
- **Académico**: No es crítico para proyectos de aprendizaje
- **Simplicidad**: Menos complejidad para estudiantes

### Si necesitas monitoring:

```bash
# Habilitar en el archivo de configuración
# environments/dev.tfvars
enable_monitoring = true
```

## 🔒 Seguridad (Simplificada para Académico)

### Características de Seguridad

- **Contraseñas**: Autenticación simple por contraseña
- **NSG**: Reglas de firewall básicas configuradas
- **Tags**: Etiquetado para organización
- **Acceso abierto**: Para facilitar proyectos académicos

### ¿Por qué simplificado?

- **Académico**: Enfoque en aprendizaje, no en seguridad empresarial
- **Costo**: Key Vault cuesta ~$1-2/mes adicionales
- **Simplicidad**: Más fácil de entender para estudiantes

## 🛠️ Desarrollo (Enfoque Modular)

### Estructura de Módulos

Cada módulo es independiente y reutilizable:

```
modules/
├── networking/     # Red virtual, subred, NSG
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── compute/        # Máquina virtual
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── security/       # Seguridad básica
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
└── monitoring/     # Monitoring (opcional)
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

### Ventajas de la Modularidad

- **Reutilización**: Cada módulo se puede usar en otros proyectos
- **Mantenimiento**: Fácil de actualizar y modificar
- **Aprendizaje**: Estructura clara y comprensible
- **Escalabilidad**: Fácil agregar nuevos módulos

## 📈 Escalabilidad (Para Aprendizaje)

### Horizontal (Múltiples VMs)

```hcl
# En modules/compute/main.tf
resource "azurerm_linux_virtual_machine" "vm" {
  count = var.vm_count  # Crear múltiples VMs
  name  = "${var.resource_prefix}-vm-${count.index}"
  # ... resto de configuración
}
```

### Vertical (Más recursos)

```hcl
# En environments/dev.tfvars
vm_size = "Standard_B2s"  # Cambiar a VM más grande
```

### Agregar Nuevos Módulos

1. Crear directorio en `modules/`
2. Implementar `main.tf`, `variables.tf`, `outputs.tf`
3. Llamar el módulo en `main.tf`
4. Configurar variables en `environments/dev.tfvars`

## 🤝 Contribución

1. Fork el proyecto
2. Crear una rama feature (`git checkout -b feature/nueva-caracteristica`)
3. Commit cambios (`git commit -am 'Agregar nueva característica'`)
4. Push a la rama (`git push origin feature/nueva-caracteristica`)
5. Crear Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT. Ver `LICENSE` para más detalles.

## 🆘 Soporte

- **Issues**: Reporta bugs o solicita features
- **Documentación**: Consulta la wiki del proyecto
- **Discusiones**: Usa GitHub Discussions para preguntas

## 📚 Recursos Adicionales

- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
- [Azure Architecture Center](https://docs.microsoft.com/en-us/azure/architecture/)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/)
- [Azure Security Best Practices](https://docs.microsoft.com/en-us/azure/security/)

---

**Desarrollado con ❤️ para el aprendizaje académico de Infrastructure as Code**

## 💰 Estimación de Costos

| Recurso | Costo Mensual | Descripción |
|---------|---------------|-------------|
| VM Standard_B1s | ~$5-8 USD | 1 vCPU, 1 GB RAM |
| Storage Standard_LRS | ~$1-2 USD | 30 GB disco |
| IP Pública | ~$1-2 USD | IP estática |
| **Total** | **~$7-12 USD** | **Por mes** |

Con tu suscripción gratuita de $100 USD anuales, puedes mantener esta infraestructura durante **8-14 meses** sin costo adicional.