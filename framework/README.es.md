# Framework de Desarrollo Asistido por IA

> [English version](README.md)

Un framework integral para construir entornos de ingeniería potenciados por IA utilizando la Arquitectura de 7 Capas.

## Descripción General

Este framework proporciona un enfoque estructurado para construir entornos de desarrollo asistido por IA. Ya sea que utilices Claude Code, Codex CLI, Gemini CLI, Qwen CLI, o modelos locales con Ollama, los principios subyacentes son los mismos.

**Idea Central:** Los asistentes de código con IA son poderosos pero no tienen estado. Sin una arquitectura deliberada, cada sesión parte de cero, los errores se repiten y el contexto se desperdicia. Este framework transforma las herramientas de IA de asistentes sin estado en **sistemas de ingeniería con aprendizaje acumulativo**.

## Estructura de Directorios

```
framework/                                   # Este directorio
├── AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md    # Documento principal del framework
├── README.md                                # Versión en inglés
├── README.es.md                             # Este archivo
├── CLAUDE.md                                # Contexto para usuarios de Claude Code
├── appendix/                                # Materiales de referencia
│   ├── constitutional-articles.md          # Artículos constitucionales de ejemplo
│   ├── metrics-catalog.md                  # Definiciones de métricas
│   └── knowledge-templates.md              # Plantillas para captura de aprendizajes
├── docs/                                    # Profundización por capa
│   ├── layer1-context-management.md
│   ├── layer2-orchestration.md
│   ├── layer3-memory-persistence.md
│   ├── layer4-execution.md
│   ├── layer6-compounding.md
│   └── layer7-measurement.md
├── templates/                               # Plantillas de estructura
│   ├── spec-template.md
│   ├── plan-template.md
│   ├── tasks-template.md
│   ├── proposal-template.md
│   ├── constitution-template.md
│   └── knowledge-template.md
├── examples/                                # Ejemplos de implementación
│   ├── codex-cli/                          # OpenAI Codex CLI
│   ├── gemini-cli/                         # Google Gemini CLI
│   ├── qwen-cli/                           # Alibaba Qwen CLI
│   └── ollama/                             # Modelos locales
└── diagrams/                                # Archivos fuente de diagramas
```

> **Implementación para Claude Code:** Consulta `../claude-code/` para la implementación funcional con 24 skills, 21 agentes, 4 reglas y 3 hooks.

## Arquitectura de 7 Capas

| Capa | Propósito |
|------|-----------|
| **L1: Context** | Gestionar lo que la IA sabe en cada momento |
| **L2: Orchestration** | Coordinar múltiples agentes y tareas |
| **L3: Memory** | Persistir estado entre sesiones |
| **L4: Execution** | Gobernar flujos de trabajo y calidad |
| **L5: Integration** | Conectar con herramientas externas |
| **L6: Compounding** | Aprender y mejorar con el tiempo |
| **L7: Measurement** | Medir y optimizar la efectividad |

**Principio Clave:** Estas son capas de infraestructura, no pasos de un flujo. Todas las capas operan simultáneamente.

## Inicio Rápido

1. **Lee el Documento del Framework**
   - Comienza con `AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md`
   - El Capítulo 1 explica el framework conceptual
   - El Capítulo 2 cubre la implementación en Claude Code
   - El Capítulo 3 cubre otras herramientas

2. **Revisa el Apéndice**
   - `constitutional-articles.md` — Reglas de gobernanza de ejemplo
   - `metrics-catalog.md` — Qué medir
   - `knowledge-templates.md` — Cómo capturar aprendizajes

3. **Consulta los Ejemplos**
   - Revisa `examples/{tu-herramienta}/` para implementaciones concretas

## Framework vs. Receta

Este framework es intencionalmente **agnóstico a herramientas** y **adaptable**:

- Explicamos **POR QUÉ** cada capa importa
- Sugerimos **QUÉ** componentes construir
- Proporcionamos **EJEMPLOS** que puedes adaptar
- No prescribimos implementaciones exactas

Tu implementación debería reflejar:
- Tu stack tecnológico
- Las prácticas de tu equipo
- Las necesidades de tu proyecto
- Tu experiencia en el dominio

## Contribuciones

Para extender este framework:

1. **Agrega experiencia de dominio** en `examples/{herramienta}/skills/`
2. **Documenta aprendizajes** usando las plantillas en `appendix/knowledge-templates.md`
3. **Comparte implementaciones** en el directorio `examples/` correspondiente

## Recursos Relacionados

- [Documentación de Claude Code](https://docs.anthropic.com/claude-code)
- [OpenAI Codex](https://openai.com/codex)
- [Google Gemini](https://ai.google.dev/)
- [Alibaba Qwen](https://qwenlm.github.io/)
- [Ollama](https://ollama.ai/)

## Licencia

[Tu licencia aquí]
