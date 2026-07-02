# Framework de Desarrollo Asistido por IA para Codex

Fork personal de `rodhappi/ai-assisted-development-framework`, ajustado para trabajar con Codex como copiloto principal de desarrollo.

El objetivo es conservar la mejor parte del framework original: contexto persistente, especificaciones, planes, tareas pequenas, tests, revision y memoria del proyecto.

## Flujo Principal

```text
brief -> spec -> plan -> tasks -> work -> review -> learn
```

Para una funcionalidad nueva:

```text
/codex-spec -> /codex-plan -> /codex-work -> /codex-review -> /codex-learn
```

Para cambiar un sistema existente:

```text
/codex-propose -> /codex-plan -> /codex-work -> /codex-review -> /codex-learn
```

En Codex Desktop puedes usarlo con lenguaje natural:

```text
Usa codex/prompts/specify.md para preparar la spec de ...
Usa codex/prompts/plan.md para convertir la spec en plan y tareas.
Trabaja la siguiente tarea siguiendo codex/prompts/work.md.
Revisa estos cambios con codex/prompts/review.md.
Captura aprendizajes con codex/prompts/learn.md.
```

## Estructura

```text
codex/
  README.md
  init-project.sh
  operating-model.md
  context-template.md
  prompts/
  templates/

framework/
claude-code/
claude-code-plugin/
scripts/
```

## Como Adoptarlo

1. Ejecuta el inicializador desde este fork:

```bash
/path/to/ai-assisted-development-framework/codex/init-project.sh /path/to/your/project
```

2. El script crea `.codex/context.md`, `specs/` y `knowledge/`.
3. Completa comandos, stack, convenciones y riesgos en `.codex/context.md`.
4. Para features medianas, trabaja dentro de `specs/<feature>/`.
5. Guarda decisiones y aprendizajes en `knowledge/`.

## Principios

1. Spec antes de codigo cuando el cambio no sea trivial.
2. Plan antes de tocar multiples archivos.
3. Una tarea activa a la vez.
4. Tests o verificacion concreta antes de cerrar.
5. Revision de seguridad, simplicidad y regresiones.
6. Aprendizajes persistidos en `knowledge/`.
7. Menos ceremonia para tareas pequenas; mas rigor para cambios con riesgo.

## Upstream

Proyecto original:

```text
https://github.com/rodhappi/ai-assisted-development-framework
```

Este fork mantiene el contenido original como referencia, pero desarrolla una experiencia Codex-first encima.

## Licencia

MIT.
