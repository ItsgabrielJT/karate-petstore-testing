# Karate PetStore Testing

Suite completa de pruebas automatizadas de API usando **Karate DSL** sobre **Maven**, que cubre el ciclo de vida de mascotas (pets) en la API pública de [PetStore Swagger](https://petstore.swagger.io/v2).

## Descripción del Proyecto

Este proyecto implementa pruebas de API siguiendo el patrón ASDD (Agent-Spec-Driven Development). Los escenarios cubren:

- **CREATE:** Crear una mascota con datos únicos por ejecución
- **READ:** Consultar una mascota por ID
- **UPDATE:** Actualizar el status de una mascota a "sold"
- **SEARCH:** Buscar mascotas filtradas por status

## Requisitos Previos

- **Java 17** o superior
- **Maven 3.6+**
- Acceso a la API pública de PetStore en `https://petstore.swagger.io/v2`

## Estructura del Proyecto

```
karate-petstore-testing/
├── pom.xml                          # Configuración Maven + dependencias
├── README.md                        # Este archivo
├── src/test/java/
│   ├── karate-config.js            # Configuración global (apiUrl, timeouts)
│   ├── logback-test.xml            # Configuración de logging
│   ├── pets/
│   │   ├── pets.feature            # Escenarios de prueba Gherkin
│   │   ├── valid-pet-data.json     # Datos de prueba externalizados
│   │   └── PetsRunner.java         # JUnit 5 Runner
│   └── common/
│       ├── helpers.js              # Funciones utilitarias (generadores, validadores)
│       └── data.js                 # Plantillas de datos reutilizables
└── target/                         # Generado al compilar
    ├── karate-reports/             # Reportes HTML de ejecución
    └── test-classes/               # Clases compiladas
```

## Compilación

Para compilar el proyecto sin ejecutar tests:

```bash
mvn clean test-compile
```

## Ejecución

### Ejecutar todos los escenarios

```bash
mvn test
```

### Ejecutar solo escenarios smoke

```bash
mvn test -Dkarate.options="--tags @smoke"
```

### Ejecutar un escenario específico por nombre

```bash
mvn test -Dkarate.options="--name 'Crear una mascota exitosamente'"
```

### Ejecutar con salida detallada

```bash
mvn test -X
```

## Escenarios

### 1. Crear una mascota exitosamente (`@create @smoke`)

Envía un POST a `/pet` con datos válidos e incluye un timestamp único en el nombre para evitar conflictos.

**Validaciones:**
- Status HTTP: 200
- ID retornado es numérico
- Status de la mascota es "available"

### 2. Obtener mascota por ID (`@read @smoke`)

Consulta un GET a `/pet/{petId}` usando el ID generado en el escenario anterior.

**Validaciones:**
- Status HTTP: 200
- ID coincide con el de la solicitud
- Status es "available"

### 3. Actualizar status de mascota (`@update`)

Envía un PUT a `/pet` para cambiar el status a "sold".

**Validaciones:**
- Status HTTP: 200
- Status en la respuesta es "sold"

### 4. Buscar mascotas por status (`@search @cleanup`)

Consulta un GET a `/pet/findByStatus?status=sold` para listar todas las mascotas con status "sold".

**Validaciones:**
- Status HTTP: 200
- Retorna un array de mascotas
- Todas las mascotas tienen status "sold"

## Reportes

Los reportes HTML se generan automáticamente en `target/karate-reports/` tras ejecutar los tests.

**Ubicación:** `target/karate-reports/karate-summary.html`

El reporte incluye:
- Resumen de ejecución (passed/failed)
- Detalles de cada escenario
- Request/response exactos
- Logs de ejecución
- Información de performance

## Datos de Prueba

Los datos de prueba se encuentran en `src/test/java/pets/valid-pet-data.json` y se cargan en el Background de la feature file.

**Nombres únicos:** El background genera automáticamente un nombre único usando timestamp + string aleatorio para garantizar no haya conflictos en ejecuciones sucesivas.

## Configuración

### `karate-config.js`

Define la configuración global:

```javascript
var config = {
  env: 'test',
  apiUrl: 'https://petstore.swagger.io/v2',
  timeout: 30000
};
```

- `apiUrl`: URL base de la API (centralizada, accesible en todos los feature files)
- `timeout`: Timeout global en milisegundos

### `logback-test.xml`

Configuración de logging de Karate. Logs se escriben en:
- Consola (STDOUT)
- Archivo: `target/karate.log`

Nivel de logging: `INFO` por defecto

## Dependencias Principal

- **karate-junit5 1.5.0**: Framework de testing de API con soporte Gherkin

## Debugging

Si un test falla:

1. **Revisar el reporte HTML:** `target/karate-reports/karate-summary.html`
2. **Revisar los logs:** `target/karate.log`
3. **Habilitar verbose:** Ejecutar con `-X` flag en Maven
4. **Incrementar timeout:** Ajustar `timeout` en `karate-config.js`

## CI/CD Integration

Para integrar en un pipeline CI/CD:

```bash
mvn clean test -B -Dskip-sonar=true
```

Flags recomendados:
- `-B`: Batch mode (sin interactividad)
- `-DskipTests=false`: Fuerza ejecución de tests
- `-Dkarate.options="--parallel 1"` : Ejecución secuencial (respeta orden de escenarios)

## Contributing

Cuando se agreguen nuevos escenarios:

1. Agregar la historia de usuario en la spec
2. Implementar el escenario en `pets.feature`
3. Agregar datos en `valid-pet-data.json` si es necesario
4. Ejecutar `mvn test` y verificar que pasa
5. Revisar el reporte en `target/karate-reports/`

## Notas Importantes

- Los escenarios se ejecutan en **orden secuencial** (debido a `parallel(1)`)
- Cada ejecución genera nombres únicos para las mascotas
- Los cambios persisten en la API pública de PetStore durante la sesión
- El Background se ejecuta antes de cada escenario
- Las variables como `petId` son compartidas entre escenarios

## Próximos Pasos

1. Ejecutar `mvn test` para validar la suite
2. Revisar `target/karate-reports/karate-summary.html` para detalles de ejecución
3. Integrar en el pipeline de CI/CD del proyecto

---

**Generado por:** ASDD Orchestrator v1.0  
**Fecha:** 2026-03-30  
**Spec:** [karate-petstore-testing.spec.md](../../.github/specs/karate-petstore-testing.spec.md)
