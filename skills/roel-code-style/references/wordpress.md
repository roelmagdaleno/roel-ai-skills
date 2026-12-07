# WordPress plugins and themes

[WordPress Coding Standards](https://developer.wordpress.org/coding-standards/wordpress-coding-standards/) for PHP, JS and CSS, indented with tabs. LLCU projects lint PHP with the `LLCU` standard ([`tooling.md`](tooling.md)).

## Identifiers

Pick one prefix family per plugin and use it everywhere, recorded in the project's style doc:

| What | Example (`acme-seo`) |
|---|---|
| Namespace | `Acme\Seo\` → `src/` |
| Constants | `ACME_SEO_VERSION`, `ACME_SEO_PLUGIN_PATH`, `ACME_SEO_PLUGIN_URL` in `constants.php` |
| Hooks, globals, query args | `acme_seo_` |
| CSS classes and ids | `acme-seo-` |
| Options, meta | `acme_seo_` |
| REST namespace | `acme-seo/v1` |

Keep the version in sync in the plugin header, the version constant and `composer.json`.

## PHP formatting (WPCS)

- Spaces inside parentheses and around variable keys: `foo( $a, $b )`, `$tags[ $index ]`, `if ( ! $ok )`. A literal key has none: `$args['url']`.
- Short array syntax: `[ 'a', 'b' ]`, and `[]` when empty.
- Yoda conditions: `null === $head`, `'script' === $tag->name`.
- Align `=>` in multi-line arrays and `=` in consecutive assignments. Trailing commas in multi-line arrays and argument lists.
- `snake_case` for methods, functions, properties and variables; `PascalCase` for classes and enum cases. No parameter named after a reserved word (`$default_value`, `$classes`).
- File layout: `<?php`, blank line, `namespace`, alphabetical `use`, the `ABSPATH` guard, the class.
- `composer lint` (PHPCS, set up as in [`tooling.md`](tooling.md)) passes before a commit. For one line the standard misreads: `// phpcs:ignore <Exact.Sniff> -- <Reason>.` on the line above. Never a bare `phpcs:ignore` or a file-wide `phpcs:disable`.

## What the `LLCU` standard checks

In a project that runs the `LLCU` standard, `composer lint` owns these rules, so a review leaves them to it:

- **PHP formatting** above, except trailing commas in argument lists and the `ABSPATH` guard.
- From [`php.md`](php.md): native types, a docblock on every class, function and property (not its tags), `final`, constructor promotion, `static fn` closures, `??` and `??=`, one-level ternaries, and the functions shared hosts disable.
- From `SKILL.md`: guard clauses without `else`, three parameters at most (five in a constructor), nesting depth, unused and unsorted imports, and blank lines around control structures. Blank lines around multi-line calls and arrays stay a review rule.
- The explicit autoload flag on `add_option()` and `update_option()`.

## Architecture

- `src/<Plugin>.php` is the **composition root**: it builds every module and calls each module's `hooks()`. It registers no hook itself.
- **Only a module's `Hooks` class calls `add_action()` / `add_filter()`**, one call per hook, with first-class callables (`$this->start_buffer( ... )`). Pass priority or argument count only when the default does not fit. Name callbacks for what they do (`organize_head`), not for the hook.
- Classes with logic take WordPress through interfaces; only `Wp*` implementations, `Hooks` classes and the root call WordPress functions directly.
- **Markup lives in views**: `admin/views/<name>.php`, printed through a `View` class with an `$args` array. A view reads only `$args`, escapes its output, uses the alternative syntax (`foreach ( ... ) :` / `endforeach;`) and holds no logic beyond branching on prepared values.
- An option name is a `public const string OPTION` on the class that owns it, listed in the uninstaller, and written with an explicit autoload flag.
- Settings pages use the Settings API (`register_setting()` with `sanitize_callback`) or the plugin's own REST route. Fields render with `roelmagdaleno/wp-settings-page-fields`, described once in a `Settings` class so a new setting is one entry. Use WordPress's admin markup (`nav-tab-wrapper`, `form-table`, `notice`, `button-primary`) and leave its styling alone.
- Admin requests go through REST (`wp_rest` nonce + capability in `permission_callback`), not `admin-ajax.php`.
- The front end never fails visibly: on any doubt, send the page exactly as WordPress built it.

## Load only where needed

- Enqueue admin assets inside `admin_enqueue_scripts` behind a guard on `$hook_suffix` (the page your `add_*_page()` returned).
- Enqueue front-end assets behind a guard: `is_singular()`, `has_block()`, `has_shortcode()`, a template, a setting.
- Boot admin-only modules behind `is_admin()`, REST-only ones on `rest_api_init`, CLI on `WP_CLI`.
- Load a readable build under `SCRIPT_DEBUG` and the `.min` build otherwise.

## Use core before writing

WordPress usually has it. Check before writing a helper: `wp_parse_args()`, `wp_list_pluck()`, `wp_list_filter()`, `wp_array_slice_assoc()`, `absint()`, `wp_json_encode()`, `wp_safe_redirect()`, `wp_kses()` / `wp_kses_post()`, `size_format()`, `human_time_diff()`, `wp_date()`, `get_option()` with a default, `wp_cache_*()`, transients, `WP_HTML_Tag_Processor` for editing tags in markup, `wp_get_environment_type()`.

## JavaScript and CSS in plugins

- ES modules built with Vite into one IIFE, readable and `.min` builds, build output committed with the source change. Vite also builds the plugin's CSS. See [`javascript.md`](javascript.md).
- No framework in plugins. lit-html for templates that redraw; block editor work uses `@wordpress/scripts` and JSX.
- CSS: plain CSS by default, Tailwind only where the project already uses it. WordPress admin classes first; plugin CSS scoped under the plugin's prefix class. See [`css.md`](css.md).

## Verifying

There is no integration harness: verify hooks, REST, views and JS in a running WordPress with `SCRIPT_DEBUG` on. When the plugin is symlinked into `wp-content/plugins/`, never delete it from WordPress: the delete follows the link and removes the working tree. Deactivate and call `uninstall_plugin()` to test uninstall.
