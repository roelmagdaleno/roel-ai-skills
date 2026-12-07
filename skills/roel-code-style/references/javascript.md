# JavaScript, TypeScript and Vue

Vanilla JS in ES modules, one concern per file, built with Vite, linted and formatted with Biome.

## Lint and format

- Biome is the linter and formatter for JS, TS, JSON and CSS: one tool, one `biome.json`, much faster than ESLint plus Prettier. Run `biome check` before finishing; `biome check --write` applies its fixes.
- A project that already uses ESLint / Prettier keeps them until Roel decides to migrate (`biome migrate eslint`, `biome migrate prettier`).
- WordPress plugins: tabs (Biome's default `indentStyle`), semicolons, single quotes. For spaces inside parentheses, set Biome's `delimiterSpacing` when the installed version has it. Turn off `style/noYodaExpression`, since WordPress style writes Yoda conditions.
- Vue files: Biome's Vue support is recent (2.3+); check the installed version's docs and keep `eslint-plugin-vue` when the project already has it.

## Modules and build

- Write ES modules with `import` / `export`. Split behaviour by file and import it where it is used.
- Vite builds the entry. For a WordPress plugin, use library mode with one IIFE output (`build.lib` with `formats: [ 'iife' ]`). A project that already builds with another bundler keeps it. Never edit the build output; commit it with the source when the project ships without Node (WordPress plugins).
- Pin runtime dependencies exactly in `package.json` and bundle them. A library comes from the package manager, never a copied file. A new dependency is a question for Roel.
- Browser support: Baseline *widely available* features without a fallback; anything newer behind feature detection with a fallback. No polyfills.

## Structure (WordPress plugin scripts)

- **One global**: `window.<PluginName>` holding the server-printed config (REST root, nonce). Everything else is a module export.
- A part is an exported object literal (`export const issues = { ... }`) whose methods use `this`. Parts reach each other through `app`, not by importing each other's internals.
- Pure utilities are exported functions in `helpers.js`. Static tables are exported `UPPER_CASE` constants.

## Language

- `const` by default, `let` when reassigned. Strict equality only.
- Guard clauses with early `return` / `continue`; no `else`. A ternary chooses between two values; a lookup object chooses among many.
- Arrow functions for callbacks, method shorthand in objects, `async` / `await` for requests.
- Optional chaining and `??` over hand-written guards; `||` where an empty string should also fall back.
- Current built-ins: `items.at( -1 )`, `list.toSorted()`, `Object.groupBy()`, `structuredClone()`, `node.isConnected`. A `catch` that ignores the error omits it: `catch { ... }`.
- Names: `camelCase` for functions and variables, whole words, verbs for functions, `is` / `has` / `should` for booleans. Keys from the server stay as sent (`must_have`).
- Blank line after a group of declarations and before a `return` that is not first in its block.
- JSDoc on every exported function and object method in WordPress plugins (`@since`, types in braces, `@return {void}` included). Every file starts with a docblock saying what it holds.

## DOM and data

- Render markup from state with lit-html `html` templates: one template per view, re-rendered on every change. Bind form state with `live()`, key lists with `repeat()`.
- Page or server data reaches the DOM as text: never `innerHTML`, `unsafeHTML` or `insertAdjacentHTML` with data.
- Requests go through one `request()` helper (`fetch` with `X-WP-Nonce`). No jQuery, no `wp.apiFetch`, no `admin-ajax.php`.
- Abort a request whose answer would be thrown away (`AbortController`).
- After a save, render from what the server returned.
- Real `<button>`s and form controls; `aria-label` on icon-only controls; announce results through one `aria-live` region.
- `localStorage` only through helpers that work when it is unavailable.

## TypeScript

- `strict` on. `unknown` for untrusted data, narrowed by a type guard or a schema; `any` stays out.
- Types for data shapes, interfaces for seams. Export the types callers need from the package's entry.
- Logic two apps need lives in one shared package; apps never import from each other.
- Code over attacker-controlled input stays linear: no regex with nested quantifiers, no per-item copies of the whole list.

## Vue

Only in projects that already use it (not in WordPress plugins). Composition API with `<script setup lang="ts">`, one component per file, props typed with `defineProps<...>()`, controls from the project's own UI component folder. Logic that is not about rendering goes in a composable or a plain module.
