# Codex Guide

Esta carpeta contiene la version practica del framework para usar con Codex.

## Primer Uso En Un Proyecto

Dentro de tu proyecto:

```bash
mkdir -p .codex specs knowledge/decisions knowledge/patterns knowledge/fixes
cp /path/to/ai-assisted-development-framework/codex/context-template.md .codex/context.md
```

Despues edita `.codex/context.md` con:

- que construye el proyecto
- stack tecnico
- comandos de instalacion, test, lint y build
- convenciones del codigo
- riesgos que Codex debe cuidar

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
