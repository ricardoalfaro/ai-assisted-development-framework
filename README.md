# Codex-First AI-Assisted Development Framework

Fork personal de `rodhappi/ai-assisted-development-framework`, ajustado para trabajar con Codex como copiloto principal de desarrollo.

El objetivo no es copiar la implementacion de Claude Code comando por comando. El objetivo es conservar lo valioso del framework original: contexto persistente, especificaciones, planes, tareas pequenas, tests, revision y memoria del proyecto.

## Para Que Sirve

Este framework ayuda a que Codex trabaje como parte de un sistema de ingenieria, no como una conversacion suelta.

En vez de pedir:

```text
Hazme esta feature
```

se trabaja asi:

```text
brief -> spec -> plan -> tasks -> work -> review -> learnings
```

Eso reduce re-trabajo, deuda tecnica y decisiones perdidas entre sesiones.

## Estructura

```text
codex/
  README.md                 Guia practica para usar esta version
  init-project.sh           Inicializador para proyectos Codex-first
  operating-model.md        Como debe colaborar Codex en un proyecto
  context-template.md       Plantilla de contexto inicial del proyecto
  prompts/                  Prompts reutilizables por fase
  templates/                Plantillas de spec, plan, tasks y aprendizajes

framework/                  Documentacion agnostica del proyecto original
claude-code/                Implementacion original para Claude Code
claude-code-plugin/         Build original del plugin Claude Code
scripts/                    Scripts originales del framework
```

## Flujo Recomendado

### Feature Nueva

```text
/codex-spec -> /codex-plan -> /codex-work -> /codex-review -> /codex-learn
```

En Codex Desktop esto se traduce en mensajes naturales:

```text
Usa codex/prompts/specify.md para preparar la spec de ...
Usa codex/prompts/plan.md para convertir la spec en plan y tareas.
Trabaja la siguiente tarea siguiendo codex/prompts/work.md.
Revisa estos cambios con codex/prompts/review.md.
Captura aprendizajes con codex/prompts/learn.md.
```

### Cambio En Proyecto Existente

```text
/codex-propose -> /codex-plan -> /codex-work -> /codex-review -> /codex-learn
```

## Principios

1. Spec antes de codigo cuando el cambio no sea trivial.
2. Plan antes de tocar multiples archivos.
3. Una tarea activa a la vez.
4. Tests o verificacion concreta antes de cerrar.
5. Revision de seguridad, simplicidad y regresiones.
6. Aprendizajes persistidos en `knowledge/`.
7. Menos ceremonia para tareas pequenas; mas rigor para cambios con riesgo.

## Como Adoptarlo En Un Proyecto

1. Ejecuta el inicializador desde este fork:

```bash
/path/to/ai-assisted-development-framework/codex/init-project.sh /path/to/your/project
```

2. El script crea esta estructura:

```text
.codex/
specs/
knowledge/
  decisions/
  patterns/
  fixes/
```

3. Completa `.codex/context.md` con stack, comandos, convenciones y riesgos.
4. Pide a Codex que lea `.codex/context.md` antes de trabajar.
5. Para cada feature mediana, crea una carpeta en `specs/<feature>/`.
6. Guarda decisiones y aprendizajes utiles en `knowledge/`.

## Relacion Con El Upstream

El upstream original sigue siendo:

```text
https://github.com/rodhappi/ai-assisted-development-framework
```

Este fork mantiene la teoria y la implementacion Claude como referencia, pero desarrolla una experiencia Codex-first encima.

## Licencia

MIT, igual que el proyecto original.
