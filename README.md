# roel-ai-skills

Mi estilo de código y mi forma de trabajar, empaquetados para Claude Code, para no repetirlos en cada proyecto.

## Qué hay

| Pieza | Tipo | Cuándo actúa |
|---|---|---|
| `skills/roel-code-style` | Skill | Al escribir, refactorizar o revisar código. Principios (una responsabilidad, guard clauses sin `else`, cargar solo donde se necesita, clean code, seguridad, código moderno) y referencias por lenguaje: PHP, WordPress, JS/TS/Vue, CSS (Tailwind o vanilla), Laravel, seguridad, tooling (PHPCS, Pint, PHPStan, Rector, Biome). |
| `skills/roel-think-first` | Skill | Al recibir un requerimiento de Mike, Matt o un cliente: pensamiento crítico antes de programar, pase de atención al detalle antes de entregar, y reglas para cowboy coding en producción. |
| `agents/roel-style-reviewer` | Subagente | Al terminar un cambio: corre los linters y tests de solo lectura, y revisa con contexto limpio solo lo que una herramienta no puede (responsabilidades, nombres, duplicación, seguridad). Devuelve hallazgos; no edita. |
| `CLAUDE.md.global` | Instrucciones globales | Tres líneas que le dicen a Claude Code cuándo usar cada pieza. Se copian a `~/.claude/CLAUDE.md`. |

**Prioridad:** las reglas del propio proyecto (`CLAUDE.md`, sus docs de estilo, linters) y los skills específicos del proyecto ganan sobre el skill. El skill llena los huecos, por ejemplo en proyectos viejos.

## Instalar

```bash
./install.sh
```

Enlaza cada skill a `~/.claude/skills/` y cada agente a `~/.claude/agents/`. Editar los archivos aquí actualiza lo que usa Claude Code. Luego agrega el contenido de `CLAUDE.md.global` a `~/.claude/CLAUDE.md`.

## Uso manual

- `/roel-code-style` o `/roel-think-first` en cualquier sesión.
- "Revisa este cambio con roel-style-reviewer".

## Cambiar el estilo

Edita el archivo de referencia del lenguaje (`skills/roel-code-style/references/*.md`). Un principio que aplica a todos los lenguajes va en `skills/roel-code-style/SKILL.md`. Una regla nueva de UI o de detalle que aplica a todo va en `roel-think-first`.
