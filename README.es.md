# Framework de Desarrollo Asistido por IA

> [English version](README.md)

Un sistema estructurado que transforma los asistentes de programacion con IA de herramientas sin estado en **sistemas de ingenieria con efecto acumulativo** — donde cada unidad de trabajo facilita el trabajo posterior.

Construido sobre una Arquitectura de 7 Capas que funciona con cualquier herramienta de programacion con IA. Incluye una implementacion completa para Claude Code con 33 skills, 21 agentes, 4 reglas y 3 hooks.

## Estructura del Repositorio

```
├── framework/              # Framework generico, agnositco de herramienta
├── claude-code/            # Implementacion Claude Code (fuente de desarrollo)
├── claude-code-plugin/     # Plugin distribuible de Claude Code (salida de build)
└── scripts/                # Herramientas de build
```

## La Arquitectura de 7 Capas

| Capa | Nombre | Proposito |
|------|--------|-----------|
| L1 | Contexto | Gestionar lo que la IA sabe en cada momento |
| L2 | Orquestacion | Coordinar multiples agentes y tareas |
| L3 | Memoria | Persistir estado entre sesiones |
| L4 | Ejecucion | Gobernar flujos de trabajo y puertas de calidad |
| L5 | Integracion | Conectar con herramientas externas (especifico del proyecto) |
| L6 | Acumulacion | Aprender del trabajo, mejorar con el tiempo |
| L7 | Medicion | Rastrear, evaluar y optimizar la efectividad |

Estas son capas de infraestructura, no pasos secuenciales — todas las capas activas operan simultaneamente.

---

## Instalacion

Hay dos formas de usar la implementacion de Claude Code:

### Opcion A: Instalar como Plugin de Claude Code (Recomendado)

Ideal para: **Agregar el framework a un proyecto existente** sin copiar archivos en tu repositorio.

```bash
# Paso 1: Registrar el repositorio como marketplace local
claude plugin marketplace add /ruta/a/ai-assisted-development-framework

# Paso 2: Instalar el plugin por nombre (ver alcances abajo)
claude plugin install ai-dev-framework

# Paso 3: Dentro de tu proyecto, ejecutar setup para configurar
/setup "Descripcion de mi proyecto aqui"
```

**Alcances de instalacion:** Por defecto, el plugin se instala con alcance `user` — disponible en **todos los proyectos y directorios**. Usa `--scope` para limitar donde aplica:

| Alcance | Flag | Efecto |
|---------|------|--------|
| `user` | (por defecto) | Disponible en todos los proyectos de tu maquina |
| `project` | `--scope project` | Solo este proyecto, compartido con el equipo via `.claude/settings.json` |
| `local` | `--scope local` | Solo este proyecto, solo para ti (ignorado por git) |

```bash
# Ejemplo: instalar solo para el proyecto actual
claude plugin install ai-dev-framework --scope project
```

`/setup` crea los componentes no portables en tu proyecto:
- `.claude/rules/` — 4 archivos de reglas (presupuesto de contexto, seleccion de modelo, puertas de calidad, cumplimiento constitucional)
- `CLAUDE.md` — Instrucciones especificas del proyecto generadas desde una plantilla
- `knowledge/` — Estructura de directorios para aprendizajes capturados
- `.claude/memory/` — Directorios de estado de sesion local

Los skills, agentes, hooks, plantillas y documentos de referencia ya estan disponibles a traves del plugin — no necesitan ser copiados.

### Opcion B: Clonar y Usar `claude-code/` Directamente

Ideal para: **Desarrollar el framework en si**, o si quieres los archivos del framework commiteados en tu repositorio.

```bash
# Clonar el repositorio
git clone https://github.com/rodhappi/ai-assisted-development-framework.git

# Abrir el directorio claude-code como tu proyecto en Claude Code
cd ai-assisted-development-framework/claude-code

# Usar /bootstrap para copiar el framework a un nuevo proyecto
/bootstrap /ruta/a/mi-proyecto "Descripcion de mi proyecto aqui"

# O sincronizar actualizaciones a un proyecto existente
/bootstrap --sync /ruta/a/mi-proyecto
```

`/bootstrap` copia el framework completo (skills, reglas, hooks, agentes, plantillas, apendice, base de conocimiento) al directorio destino y genera un CLAUDE.md del proyecto.

---

## Primeros Pasos

Despues de la instalacion, estos comandos te orientaran:

| Comando | Cuando Usar |
|---------|-------------|
| `/start-development` | Primera vez — recorrido guiado del framework |
| `/update-me` | Regresando a un proyecto — muestra donde lo dejaste |
| `/help-ai-assisted-dev` | En cualquier momento — referencia de comandos y guia de decisiones |

## Flujos de Trabajo

### Greenfield (Funcionalidad Nueva)

```
/specify → /clarify → /plan → /approve → /work → /review → /compound
```

1. **`/specify`** — Crear una especificacion de funcionalidad con verificaciones de calidad automatizadas
2. **`/clarify`** — Resolver ambiguedades y marcadores `[NEEDS CLARIFICATION]`
3. **`/plan`** — Generar un plan de implementacion con desglose de tareas
4. **`/approve`** — Aprobacion humana en el ciclo antes de la implementacion
5. **`/work`** — Ejecutar implementacion (tests primero, una tarea a la vez)
6. **`/review`** — Revision de codigo multi-agente (seguridad, rendimiento, accesibilidad, cumplimiento)
7. **`/compound`** — Capturar aprendizajes en la base de conocimiento

### Brownfield (Modificar Existente)

```
/propose → /clarify → /plan → /approve → /work → /review → /archive → /compound
```

Comienza con `/propose` (propuesta de cambio con analisis de impacto) y termina con `/archive` (fusiona cambios a las especificaciones fuente).

## Todos los Comandos

| Comando | Proposito |
|---------|-----------|
| **Flujo de Trabajo** | |
| `/specify` | Crear especificacion de funcionalidad |
| `/propose` | Crear propuesta de cambio para sistema existente |
| `/clarify` | Resolver ambiguedades de especificacion |
| `/plan` | Crear plan de implementacion |
| `/approve` | Aprobacion humana en el ciclo |
| `/work` | Ejecutar implementacion |
| `/review` | Revision de codigo multi-agente |
| `/archive` | Fusionar cambios a especificaciones fuente |
| `/compound` | Capturar aprendizajes de la sesion |
| **Gestion de Estado** | |
| `/checkpoint` | Crear punto de guardado con nombre |
| `/rewind` | Restaurar estado anterior |
| `/abort` | Terminacion controlada del flujo de trabajo |
| **Diagnosticos** | |
| `/context-status` | Utilizacion de la ventana de contexto |
| `/metrics` | Panel completo de metricas |
| `/debug` | Inventario de componentes del sistema |
| `/trace` | Historial de decisiones (sesion actual) |
| `/logs` | Historial de ejecucion (entre sesiones) |
| `/diagnose` | Analisis de fallos y recuperacion |
| **Ayuda** | |
| `/help-ai-assisted-dev` | Referencia de comandos |
| `/start-development` | Recorrido guiado para primera vez |
| `/update-me` | Orientacion de sesion para usuarios recurrentes |

## Agentes

21 agentes especializados organizados por categoria:

| Categoria | Agentes | Modelo |
|-----------|---------|--------|
| Investigacion (5) | repo-analyst, best-practices-researcher, framework-docs-researcher, git-history-analyzer, knowledge-searcher | haiku |
| Orquestacion (3) | fan-out-coordinator, pipeline-orchestrator, iterative-retriever | haiku |
| Especificacion (4) | clarity-checker, completeness-auditor, consistency-validator, testability-reviewer | haiku |
| Revision (9) | security-sentinel, constitutional-checker, data-integrity-guardian (sonnet); performance-oracle, accessibility-guardian, spec-compliance-reviewer, code-simplicity-reviewer, architecture-strategist, pattern-recognition-specialist (haiku) |

## Gobernanza Constitucional

Diez articulos gobiernan todo el trabajo. Los cuatro principios fundamentales:

1. **Especificacion Primero (Articulo I)** — No hay implementacion sin una especificacion aprobada
2. **Tests Primero (Articulo II)** — Tests escritos y fallando antes del codigo de implementacion
3. **Simplicidad (Articulo III)** — Elegir la solucion mas simple que funcione
4. **Seguridad (Articulo V)** — Cumplimiento OWASP Top 10 requerido

Las puertas de calidad imponen estos principios en las transiciones de fase. Los hallazgos P1 (criticos) bloquean el progreso.

---

## Para Desarrolladores del Framework

El directorio `claude-code-plugin/` es un **artefacto de build** — no lo edites directamente.

```bash
# Editar fuentes en claude-code/ o framework/, luego reconstruir
./scripts/build-plugin.sh
```

El script de build ensambla el plugin desde tres fuentes:
- `claude-code/` — skills, agentes, hooks, apendice, plantillas
- `framework/` — apendice, plantillas, docs (profundizacion por capa)
- `scripts/plugin-sources/` — archivos especificos del plugin (plugin.json, hooks.json, skill `/setup`, CLAUDE.md)

Resuelve todas las referencias `../framework/` a rutas locales para que el plugin sea completamente autocontenido.

## Documentacion del Framework

Para la teoria agnostica de herramientas y guias de implementacion para otras herramientas:

- [Vision General del Framework](framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md) — Documento completo del framework (3 capitulos)
- [Profundizacion por Capa](framework/docs/) — Documentacion detallada de cada capa
- [Articulos Constitucionales](framework/appendix/constitutional-articles.md) — Reglas de gobernanza completas
- [Ejemplos](framework/examples/) — Implementaciones iniciales para Codex CLI, Gemini CLI, Qwen CLI y Ollama

## Licencia

MIT
