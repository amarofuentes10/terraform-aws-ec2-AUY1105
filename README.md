# Módulo de Terraform: Recursos de Cómputo EC2 (AWS)

**Asignatura:** AUY1105 - Infraestructura como código II  
**Estudiante:** Amaro Antonio Fuentes Orellana  
**Carrera:** Ingenieria en infraestructura tecnologica, Duoc UC Sede Antonio Varas  

# Descripción General
Este repositorio contiene un módulo de Terraform diseñado para el despliegue eficiente y estandarizado de instancias de cómputo (Amazon EC2). El módulo está desacoplado de la configuración de red y requiere recibir los identificadores de subred y grupos de seguridad mediante variables para su correcta integración.

# Requisitos y Dependencias
* **Terraform:** `>= 1.2.0`
* **Proveedor AWS:** `~> 5.0`
* **Dependencia Externa:** Requiere un módulo de red previo que provea una `subnet_id` y `security_group_ids` válidos.

# Variables de Entrada (Inputs)
Los parámetros configurables para personalizar la instancia EC2:

| Nombre | Descripción | Tipo | Valor por Defecto | Requerido |
|--------|-------------|------|-------------------|-----------|
| `ami_id` | ID de la Amazon Machine Image a utilizar (ej. Ubuntu, Amazon Linux). | `string` | N/A | Sí |
| `instance_type` | Tipo o tamaño de la instancia de cómputo. | `string` | `t2.micro` | No |
| `instance_name` | Nombre asignado a la instancia EC2 mediante etiquetas (tags). | `string` | N/A | Sí |
| `subnet_id` | Identificador de la subred donde se desplegará el servidor. | `string` | N/A | Sí |
| `security_group_ids` | Lista de IDs de los Grupos de Seguridad para el firewall del servidor. | `list(string)` | N/A | Sí |

# Salidas (Outputs)
Valores expuestos tras el aprovisionamiento del servidor:

| Nombre | Descripción |
|--------|-------------|
| `instance_id` | El identificador único de la instancia EC2 creada. |
| `instance_ip` | La dirección IP pública asignada a la instancia para acceso remoto. |

# Ejemplo de Uso
A continuación se muestra cómo llamar a este módulo pasando los datos generados por un módulo de red:

```hcl
module "computo" {
  source = "[github.com/amarofuentes10/terraform-aws-ec2-AUY1105](https://github.com/amarofuentes10/terraform-aws-ec2-AUY1105)"
  
  ami_id             = "ami-0c55b159cbfafe1f0"
  instance_type      = "t2.micro"
  instance_name      = "servidor-app"
  subnet_id          = module.redes.subnet_ids
  security_group_ids = [module.redes.security_group_id]
}