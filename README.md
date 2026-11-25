# roel-ai-skills

Mi estilo de código y mi forma de trabajar, empaquetados para Claude Code, para no repetirlos en cada proyecto.

## Qué hay

| Pieza | Tipo | Cuándo actúa |
|---|---|---|
| `skills/roel-code-style` | Skill | Al escribir, refactorizar o revisar código. Principios (una responsabilidad, agrupar por feature, guard clauses sin `else`, cargar solo donde se necesita, clean code, seguridad, código moderno) y referencias por lenguaje: PHP, WordPress, JS/TS/Vue, CSS (Tailwind o vanilla), Laravel, seguridad, tooling (PHPCS, Pint, PHPStan, Rector, Biome). |
| `skills/roel-think-first` | Skill | Al recibir un requerimiento de Mike, Matt o un cliente: pensamiento crítico antes de programar, pase de atención al detalle antes de entregar, y reglas para cowboy coding en producción. |
| `agents/roel-style-reviewer` | Subagente | Al terminar un cambio: corre los linters y tests de solo lectura, y revisa con contexto limpio solo lo que una herramienta no puede (responsabilidades, ubicación de archivos, nombres, duplicación, seguridad). Devuelve hallazgos; no edita. |
| `agents/roel-mike-reviewer` | Subagente | Último filtro antes de enseñarle UI, UX o copy a Mike: mira solo la pantalla (URL o screenshots, y la versión anterior), aplica sus reglas y su historial de feedback, y devuelve máximo cinco puntos como los diría Mike. No edita. |
| `CLAUDE.md.global` | Instrucciones globales | Tres líneas que le dicen a Claude Code cuándo usar cada pieza. Se copian a `~/.claude/CLAUDE.md`. |

**Prioridad:** las reglas del propio proyecto (`CLAUDE.md`, sus docs de estilo, linters) y los skills específicos del proyecto ganan sobre el skill. El skill llena los huecos, por ejemplo en proyectos viejos.

## Instalar

1. Clona el repositorio donde quieras tenerlo:

   ```bash
   git clone git@github.com:roelmagdaleno/roel-ai-skills.git ~/Code/Roel/roel-ai-skills
   ```

2. Corre el instalador desde la carpeta del repositorio:

   ```bash
   ./install.sh
   ```

   Hace dos cosas:

   - Crea un enlace simbólico por cada skill en `~/.claude/skills/` y por cada agente en `~/.claude/agents/`. Si ya existe un archivo o carpeta real con ese nombre, lo salta y lo avisa (`skip: ...`); bórralo o renómbralo y vuelve a correrlo.
   - Escribe `CLAUDE.md.global` en `~/.claude/CLAUDE.md`, entre las marcas `<!-- roel-ai-skills:start -->` y `<!-- roel-ai-skills:end -->`. El resto del archivo no se toca. Si el archivo ya tenía otras instrucciones sin las marcas, agrega el bloque al final y avisa (`appended: ...`): borra a mano cualquier copia vieja de esas líneas que haya quedado arriba.

3. Abre una sesión nueva de Claude Code. Las skills, los agentes y `CLAUDE.md` se cargan al iniciar la sesión.

4. Verifica: escribe `/roel-code-style` en la sesión; si aparece, quedó instalado. También puedes revisar los enlaces:

   ```bash
   ls -la ~/.claude/skills ~/.claude/agents
   ```

## Actualizar

Los enlaces apuntan a este repositorio, así que lo que hay en la carpeta es lo que usa Claude Code.

1. Corre el actualizador desde la carpeta del repositorio:

   ```bash
   ./update.sh
   ```

   Hace `git pull --ff-only` y luego corre `./install.sh`, que enlaza cualquier skill o agente nuevo y sincroniza el bloque de `~/.claude/CLAUDE.md`. Si tienes commits locales que no están en el remoto, el pull se detiene; resuélvelo con git y vuelve a correrlo.

   Si editaste `CLAUDE.md.global` aquí mismo, sin pull, corre solo `./install.sh`.

2. Abre una sesión nueva para que tome los cambios. Una sesión abierta no ve skills o agentes nuevos, ni cambios en las descripciones, en los agentes o en `CLAUDE.md`.

Para cambiar el estilo desde esta máquina: edita aquí, haz commit y push, y en las demás máquinas sigue los pasos de arriba.

## Uso manual

- `/roel-code-style` o `/roel-think-first` en cualquier sesión.
- "Revisa este cambio con roel-style-reviewer".
- "Revisa esta pantalla con roel-mike-reviewer: <URL o screenshots>".

## Feedback de Mike

Después de cada ronda de feedback de Mike, agrégala a `skills/roel-think-first/references/mike-feedback.md` (fecha, proyecto y sus palabras), o pásasela a Claude para que la agregue. Cuando un punto se repite, conviértelo en regla en `agents/roel-mike-reviewer.md`.

## Cambiar el estilo

Edita el archivo de referencia del lenguaje (`skills/roel-code-style/references/*.md`). Un principio que aplica a todos los lenguajes va en `skills/roel-code-style/SKILL.md`. Una regla nueva de UI o de detalle que aplica a todo va en `roel-think-first`.
