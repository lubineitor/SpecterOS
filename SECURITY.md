# Política de seguridad

## Compromiso con la seguridad

SpecterOS es un proyecto personal orientado al aprendizaje,
la investigación OSINT y la ciberseguridad.

El proyecto aplica principios de desarrollo seguro y programación
defensiva para reducir los riesgos asociados a la ejecución de
procesos, la gestión de dependencias y el tratamiento de entradas.

## Versiones mantenidas

Actualmente, el mantenimiento se centra en la versión del código
fuente disponible en la rama `main`.

| Versión | Estado |
|---|---|
| Rama `main` | En mantenimiento |
| Versiones anteriores | Sin mantenimiento garantizado |

Las imágenes de máquinas virtuales distribuidas anteriormente
pueden contener versiones diferentes del launcher y de las
herramientas de terceros.

## Controles de seguridad

El launcher incorpora las siguientes medidas:

- Validación estricta de argumentos CLI.
- Validación de entradas del menú mediante listas permitidas.
- Separación entre datos e instrucciones ejecutables.
- Ejecución mediante arrays de argumentos.
- Ausencia de evaluación dinámica mediante `eval`.
- Normalización del PATH.
- Eliminación de entradas relativas y vacías del PATH.
- Eliminación de BASH_ENV y ENV al iniciar procesos Bash hijos.
- Comprobación de la ruta del intérprete Bash.
- Restricción de ejecución como root.
- Gestión controlada de señales del sistema.
- Diagnóstico de disponibilidad de dependencias.
- Gestión de errores durante la apertura de terminales.

## Comunicación de vulnerabilidades

Si identificas una vulnerabilidad relacionada con SpecterOS,
comunícala de forma privada y responsable.

Utiliza el mecanismo de comunicación privada de vulnerabilidades
de GitHub cuando se encuentre habilitado en el repositorio.

Si no está disponible, contacta de forma privada con el mantenedor
para acordar un canal de comunicación adecuado.

No publiques información sensible sobre vulnerabilidades
pendientes de resolución mediante issues públicos.

## Información recomendada

Para facilitar el análisis de una vulnerabilidad, incluye:

- Descripción del problema.
- Versión o commit afectado.
- Sistema operativo y entorno de ejecución.
- Componente afectado.
- Pasos necesarios para reproducir el problema.
- Impacto potencial.
- Evidencias técnicas debidamente anonimizadas.
- Posible solución, si se conoce.

No incluyas credenciales, tokens, datos personales ni información
confidencial de terceros.

## Proceso de gestión

Las comunicaciones recibidas podrán seguir estas etapas:

1. Recepción de la comunicación.
2. Análisis y clasificación del problema.
3. Evaluación del impacto.
4. Reproducción en un entorno controlado.
5. Desarrollo de una corrección.
6. Validación de la solución.
7. Publicación de la corrección.
8. Divulgación coordinada, cuando proceda.

SpecterOS es un proyecto personal y no dispone de un equipo
de respuesta a incidentes dedicado.

No se garantizan plazos específicos de respuesta o resolución.

## Alcance

Esta política se aplica principalmente a:

- Código fuente original del launcher.
- Tratamiento de argumentos y entradas.
- Gestión de procesos.
- Configuración propia del proyecto.
- Documentación de seguridad.
- Integración de herramientas de terceros.
- Distribución de imágenes de máquinas virtuales del proyecto.

## Herramientas de terceros

Las herramientas y aplicaciones integradas en SpecterOS
son mantenidas por sus respectivos desarrolladores.

Las vulnerabilidades propias de dichos componentes deben
comunicarse preferentemente a sus proyectos originales.

Cuando una vulnerabilidad esté relacionada con la integración
o configuración realizada por SpecterOS, podrá comunicarse
al mantenedor de este proyecto.

## Investigación responsable

Las pruebas de seguridad deben realizarse exclusivamente sobre:

- Sistemas propios.
- Entornos de laboratorio.
- Máquinas virtuales controladas.
- Sistemas para los que exista autorización expresa.

No se autoriza el acceso no autorizado a sistemas de terceros,
la recopilación ilícita de información ni la exposición de
datos personales.

## Limitaciones de seguridad

SpecterOS no constituye un sandbox ni un sistema de aislamiento
de procesos.

La normalización del PATH no garantiza la integridad de los
ejecutables existentes.

El diagnóstico de dependencias no verifica la integridad,
las versiones ni la ausencia de vulnerabilidades en las
herramientas instaladas.

La restricción de privilegios mediante EUID está orientada
a sistemas Linux.

La seguridad de la máquina virtual depende también de su
configuración, actualizaciones, herramientas instaladas
y entorno anfitrión.

## Referencias

- [OWASP Foundation](https://owasp.org/)
- [OWASP Secure Coding Practices](https://owasp.org/www-project-secure-coding-practices-quick-reference-guide/)
- [CWE - Common Weakness Enumeration](https://cwe.mitre.org/)
- [MITRE](https://www.mitre.org/)

## Mantenedor

Rubén Teijeiro

- GitHub: https://github.com/lubineitor
- LinkedIn: https://www.linkedin.com/in/rubenteijeiro/

## Licencia

El código fuente original de SpecterOS se distribuye bajo
la licencia MIT.

Consulta el archivo [LICENSE](LICENSE).