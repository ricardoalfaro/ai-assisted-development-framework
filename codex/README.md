# Codex Guide

Esta carpeta contiene la version practica del framework para usar con Codex.

## Primer Uso En Un Proyecto

Dentro de tu proyecto:

```bash
/path/to/ai-assisted-development-framework/codex/init-project.sh .
```

Despues edita `.codex/context.md` con:

- que construye el proyecto
- stack tecnico
- comandos de instalacion, test, lint y build
- convenciones del codigo
- riesgos que Codex debe cuidar

El script crea:

```text
.codex/context.md
specs/
knowledge/decisions/
knowledge/patterns/
knowledge/fixes/
```

Si `.codex/context.md` ya existe, no lo sobreescribe. Usa `--force` solo cuando quieras regenerarlo desde la plantilla.

## Modo De Trabajo

Usa esta secuencia por defecto:

```text
1. specify: aclarar que se va a construir
2. plan: convertirlo en tareas pequenas
3. work: ejecutar una tarea a la vez
4. review: buscar bugs, regresiones y deuda
5. learn: capturar patrones y decisiones
```

Para tareas pequenas puedes saltar `specify` y `plan`, pero no saltes la verificacion final.

## Prompts

- `prompts/specify.md`: crear especificaciones.
- `prompts/propose.md`: proponer cambios sobre sistemas existentes.
- `prompts/plan.md`: crear plan y tareas.
- `prompts/work.md`: implementar con foco y verificacion.
- `prompts/review.md`: revisar cambios.
- `prompts/learn.md`: capturar aprendizajes.

## Plantillas

- `templates/spec-template.md`
- `templates/plan-template.md`
- `templates/tasks-template.md`
- `templates/learning-template.md`

## Regla Practica

Cuanto mayor sea el riesgo, mas completa debe ser la ceremonia. Para una app experimental, mantenlo ligero. Para codigo de produccion, usa el flujo completo.
