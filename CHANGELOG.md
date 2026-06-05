# Changelog

Todos los cambios y evoluciones de este módulo de cómputo serán documentados en este archivo siguiendo el estándar de versionado semántico (Semantic Versioning).

## [v1.0.0] - 2026-06-05
### Added
* Despliegue de servidor base (`aws_instance`) en `main.tf`.
* Implementación de variables dinámicas para inyección de dependencias de red (`subnet_id`, `security_group_ids`) en `variables.tf`.
* Configuración de salidas obligatorias de instancia (`instance_id`, `instance_ip`) en `outputs.tf`.
* Documentación extensa con tabla de variables y ejemplos de integración en `README.md`.