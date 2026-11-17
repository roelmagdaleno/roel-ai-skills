# Laravel

The same principles (one responsibility, guard clauses, load only where needed, secure by default) in Laravel's own conventions. Formatting is Laravel Pint: run `vendor/bin/pint --dirty` before finishing. Styles are Tailwind ([`css.md`](css.md)); front-end code follows [`javascript.md`](javascript.md). When the project has Laravel Boost guidelines (`.ai/guidelines`, `boost.json`, or a Boost MCP server), follow them and use its documentation search for the installed versions.

## Structure

- Thin controllers: validate with a Form Request, authorize with a Policy or Gate, call one Action or Service class, return a response or resource. Business logic lives in `app/Actions/` or `app/Services/`, one class per job.
- Inject dependencies through the constructor or the method signature; bind interfaces in a service provider.
- Use the framework before writing: collections, `Str` / `Arr` helpers, validation rules, casts, enums casts, `Number`, `Http` client with retries and timeouts, queued jobs, events and listeners, scheduler.
- Config values read through `config()`; `env()` only inside `config/`.
- Slow or external work (mail, Slack, API calls, exports) runs in a queued job.

## Eloquent and the database

- Select the columns you need, eager-load relations (`with()`), and turn on `Model::preventLazyLoading()` outside production to catch N+1.
- `$fillable` (or `$guarded`) on every model; casts for dates, enums, JSON and booleans.
- Raw SQL only with bindings (`DB::select( '... where id = ?', [ $id ] )`), never interpolated values.
- Migrations are reversible. A migration that drops or rewrites data is a question for Roel before it runs on production.
- Chunk or lazy-iterate large tables (`chunkById()`, `lazyById()`).

## Load only where needed

Middleware on the routes that need it, not globally. Deferred service providers for services used by few requests. Vite entry points per page or layout section instead of one bundle for everything.

## Tests

Follow the project: Pest or PHPUnit, feature tests with `RefreshDatabase` for HTTP flows, unit tests for Actions. Fake outside services (`Http::fake()`, `Queue::fake()`, `Mail::fake()`).
