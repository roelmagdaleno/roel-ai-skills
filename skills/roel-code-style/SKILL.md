---
name: roel-code-style
description: Roel's coding style for PHP, WordPress, JavaScript/TypeScript, CSS and Laravel. Use when writing, refactoring or reviewing code in any of Roel's projects.
---

# Roel's code style

Code that a person (or agent) understands on first read, months later: small classes with one job, guard clauses, code that runs only where it is needed, secure by default, written in the current version of the language.

## Steps

1. **Read the project's own rules first.** Read `CLAUDE.md` / `AGENTS.md` and follow the style docs they point to; when they point to none, list the repository root and `docs/` for a style or conventions doc (names vary per project). Read the linter and formatter config (`phpcs.xml.dist`, `pint.json`, `biome.json`, `eslint.config.*`) and the minimum versions (`composer.json` `require.php`, `package.json` `engines`). Where they speak, they win over this skill. A project-specific skill (such as `llcu-plugin-conventions`) also wins. This skill fills the gaps.
2. **Read the reference for each language you will touch:**

   | Writing | Read |
   |---|---|
   | Any PHP | [`references/php.md`](references/php.md) |
   | A WordPress plugin or theme (PHP, JS or CSS) | [`references/wordpress.md`](references/wordpress.md) |
   | JavaScript, TypeScript, Vue | [`references/javascript.md`](references/javascript.md) |
   | CSS, Tailwind | [`references/css.md`](references/css.md) |
   | Laravel | [`references/laravel.md`](references/laravel.md) |
   | SQL, user input, REST/AJAX routes, auth, output of stored data | [`references/security.md`](references/security.md) |
   | Setting up linters, formatters or static analysis | [`references/tooling.md`](references/tooling.md) |

3. **Search before you write.** Before a helper, check the language's standard library, WordPress core / Laravel, and the project itself for something that already does it. Reuse it.
4. **Write the code** following the principles below and the references.
5. **Done** when the project's lint and test commands pass, every principle below holds on the diff, and, for a change beyond a few lines, the `roel-style-reviewer` agent has reviewed it and its findings are fixed.

## Principles

### One responsibility

- A class or module does one job. A **god class** (hundreds of lines, methods about unrelated nouns: mail, Slack, SMS, settings) gets split into modules, one class per job.
- Wire the classes in one **composition root**: it builds the objects and passes each its dependencies through the constructor. Use static methods only for stateless helpers and named constructors (`from_value()`).
- Depend on interfaces at the edges (**seams**): the framework, the database, HTTP, the clock. Logic behind a seam runs in a unit test without WordPress or Laravel.
- A constructor that takes more than about five dependencies is a class doing two jobs.

### Group by feature

- Organize code in **vertical slices**: a folder is named after what the product does (`Comments`, `Embeds`), and holds everything that feature owns: logic, options, routes, markup, admin fields. Names for a kind of class (`Processors`, `Fields`, `Services`) scatter each feature over several folders.
- A shared folder holds only what two or more features use, and is named after its job (`Markup`, rather than `Helpers` or `Utils`).
- A folder is created with its first class, in a scaffold too.
- The test: deleting a feature means deleting its folder, its tests and its lines in the composition root or a registry.
- A framework's own layout wins (Laravel's `app/Http`, `app/Models`). When a project's docs or plan prescribe folders by kind of class, follow them and ask Roel about the layout before adding to it.

### Guard clauses

- Handle the exceptional case first and `return`, `continue` or `throw`. The main path reads straight down at one indentation level.
- Write `if` without `else` / `elseif`. The code that would go in an `else` goes after the guard, or into its own method that returns early.
- An `if` inside an `if` becomes an extracted method with its own guard clauses.
- Choose between two values with a one-level ternary; choose among many with `match`, a lookup table, or a `switch` that returns from each case.
- Put the cheapest check first, so the expensive work runs only when it is needed.

### Load only where needed

Run code, register hooks, enqueue scripts and styles, and query data only on the request, screen, route or component that uses them. A script for one admin page loads on that page only; a module for one feature boots only when that feature is active. The first lines of a hook callback are the guard clauses that decide whether this request needs it.

### Clean code

- Whole-word names that say what a thing holds or does: `$head_tags`, not `$ht`. Functions start with a verb. Booleans read as a question (`is_enabled`, `hasCanonical`).
- Three parameters at most. More becomes a value object (or an array shape) the caller builds.
- Short methods at one level of abstraction. A method you need a comment to split into parts is several methods.
- One home per rule: logic needed twice moves to one place both call.
- PHP, JavaScript and TypeScript: blank line before and after a statement that spans several lines (a call, array, closure, chain or block), except at the edges of its block. Single-line statements that belong together stay together. A comment above a statement belongs to that statement.

  ```php
  wp_enqueue_script(
      self::HANDLE,
      $url,
  );

  wp_add_inline_script(
      self::HANDLE,
      $data,
  );
  ```

- Delete dead code: unused methods, imports, options, commented-out blocks, "legacy" branches. Git keeps the history.
- Comments say what the code is and does, briefly. Reasons and history go in the commit message or `docs/`.

### Secure by default

Sanitize and validate input, escape output, use prepared statements, check capability and nonce (or the framework's auth) on every state change, and select only the columns you need. Details per stack in [`references/security.md`](references/security.md).

### Modern

Use the newest language and framework features the project's declared minimum version allows: types everywhere, enums, readonly, `match`, first-class callables, ES modules, current built-ins. For a new project, target the latest stable version (PHP 8.4+).
