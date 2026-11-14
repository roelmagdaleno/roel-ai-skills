# Security

Answer every question below for each query, route and output you write. An answer you cannot give is a finding to fix before finishing.

## The questions

1. **Is this query safe from SQL injection?** Every value goes in through a binding: `$wpdb->prepare()` with `%s` / `%d` / `%i` (identifiers, WP 6.2+), Eloquent / the query builder, or PDO placeholders. A value never lands in SQL by interpolation, including `ORDER BY` and column names, which come from an allowlist.
2. **Does it bring only the data I need?** Name the columns. Add `LIMIT` / pagination. Filter by status and type in SQL (published pages only, a post type), not in a PHP loop afterwards.
3. **Local or production?** Before running SQL or a script that writes, check the environment (`wp_get_environment_type()`, `APP_ENV`, the database host in the connection config, the site URL). A write, delete or migration on production needs Roel's explicit go-ahead in chat, plus a backup or a transaction.
4. **Is the output safe from XSS?** Escape late, at the point of output, for the context: `esc_html()`, `esc_attr()`, `esc_url()`, `wp_kses()` in WordPress; `{{ }}` in Blade (`{!! !!}` only for markup the code built and escaped); text bindings in lit-html / Vue, never `innerHTML` / `v-html` with data.
5. **Is input sanitized and validated?** Sanitize early (`sanitize_text_field( wp_unslash( $_POST['x'] ?? '' ) )`, `absint()`, `sanitize_key()`), validate against the expected shape, and reject the whole request before writing any of it. Laravel: Form Request rules.
6. **Can only administrators reach this?** Every state-changing action checks a capability (`current_user_can( 'manage_options' )`) and a nonce (`check_admin_referer()`, `wp_rest` in a REST `permission_callback`). Laravel: a Policy / Gate and the auth middleware. `'permission_callback' => '__return_true'` only for routes that are public on purpose.
7. **Should a visitor see this?** Logged-out visitors, subscribers and customers see only what is meant for them: no IDs, emails, internal URLs, debug output or stack traces in public responses or markup.

## Also

- Secrets come from environment config, never committed; never logged.
- Outgoing HTTP: only to known hosts, with a timeout, and never to a URL taken from user input without an allowlist (SSRF).
- File uploads and paths: validate type and size, build paths from an allowlist, never from raw input (path traversal).
- Redirects: `wp_safe_redirect()` / Laravel's `redirect()->intended()` with known hosts only.
- New dependencies: check they are maintained and needed; prefer core.
