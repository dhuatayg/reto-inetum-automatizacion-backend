# reto-inetum-automatizacion-backend
Reto de Automatización QA - BackEnd

## Ejecución del proyecto

Pre-requisitos:
- JDK version 25:Tener instalado y configurado en el PATH del sistema.
- Maven 3.9.11: instalado y configurado en el PATH del sistema.

Ejecución de pruebas:
- El proyecto tiene configurado el runner para que ejecute todos los feature del endpoint de usuarios.
- Ubicarse en la raíz del proyecto y ejecutar el siguiente comando en la terminal:
  ```bash
  mvn clean test
  ```
## Estrategia de automatización y patrones utilizados.
La estrategia esta centrada en lograr la cobertura completa de las funcionalidades CRUD de la API de Usuarios de ServeRest.

Alcance: Cobertura del endpoint /usuarios, con los metodos que estan listados en la web https://serverest.dev (GET, POST, PUT, DELETE) .
Cobertura: Se diseñaron pruebas para cubrir casos positivos (verificando el flujo exitoso y la respuesta 200/201) y casos negativos (verificando respuestas 400).

Patrones utilizados:
Behavior-Driven Development
Separación de Responsabilidades: aplicado en los Helpers (schemas-usuarios y generar-data-usuarios)