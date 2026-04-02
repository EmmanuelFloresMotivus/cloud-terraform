# Cloud Terraform Infrastructure

Proyecto de infraestructura en AWS using Terraform con módulos para:
- **Network**: VPC, subnets públicas y privadas
- **Security**: Security groups para bastion y backend
- **Compute**: Instancias EC2 (bastion + backend)

## 🚀 Configuración Inicial

### 1. Clonar y configurar variables sensibles

```bash
git clone <tu-repo-url>
cd cloud-terraform
```

### 2. Crear `terraform.tfvars` (LOCAL, NO se sube a GitHub)

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edita `terraform.tfvars` con tus valores reales:
```hcl
allowed_ssh_cidr = "TU_IP_AQUI/32"
key_name         = "nombre-de-tu-key-pair"
```

### 3. Inicializar Terraform

```bash
terraform init
```

### 4. Ver cambios a realizar

```bash
terraform plan
```

### 5. Aplicar configuración

```bash
terraform apply
```

## 📁 Estructura del Proyecto

```
.
├── main.tf              # Configuración principal
├── variables.tf         # Variables globales
├── outputs.tf           # Outputs (IPs públicas, etc)
├── terraform.tfvars     # ⚠️ LOCAL - NO versionado (valores reales)
├── terraform.tfvars.example  # ✅ Versionado - plantilla
├── .gitignore           # ✅ Protege datos sensibles
└── modules/
    ├── network/         # VPC y subnets
    ├── security/        # Security groups
    └── compute/         # Instancias EC2
```

## 🔐 Datos Sensibles

- **`terraform.tfvars`** contiene:
  - Tu IP en `allowed_ssh_cidr`
  - Nombre del key pair en `key_name`
- **NUNCA** se sube a GitHub (incluido en `.gitignore`)
- Se usa solo en tu máquina local

## 📋 Requisitos

- Terraform >= 1.0
- AWS CLI configurado con credenciales
- Key pair creada en AWS EC2

## 🧹 Limpiar recursos

```bash
terraform destroy
```

---

**Creado**: 2026-04-02
