# PHP

Object-oriented, typed, namespaced PHP. Formatting comes from the project's linter: WordPress Coding Standards in WordPress code ([`wordpress.md`](wordpress.md)), Laravel Pint in Laravel code ([`laravel.md`](laravel.md)).

## Language

- Type every parameter, return and property. Use `mixed` for untrusted input (request bodies, stored options, remote data) and narrow it explicitly (`is_string()`, `is_array()`, a factory).
- Constructor promotion with `private readonly` for dependencies. Value objects expose promoted `public readonly` properties.
- `final` is the default for classes, except a class a test double extends.
- Backed enums for closed sets. Resolve untrusted values with `tryFrom()` inside a tolerant factory (`Kind::from_value( $value )`), never `from()`.
- Strict comparisons only (`===`, `in_array( $x, $list, true )`).
- `match` over `switch`; `??` and `??=` over `isset()` ternaries. Ternaries stay one level; the Elvis operator `?:` is fine.
- First-class callables (`$this->organize( ... )`, `strlen( ... )`) over string or array callables.
- Closures passed to array functions are `static fn` with typed parameters.
- Typed class constants (`public const string OPTION = '...'`) and `#[\Override]` on overriding methods (8.3+).
- On 8.4+ projects: `array_find()`, `array_any()`, `array_all()`, `new Foo()->bar()` without wrapping parentheses, property hooks and asymmetric visibility (`public private(set)`) where they replace a getter/setter pair.
- Avoid functions shared hosts disable: `exec()`, `shell_exec()`, `proc_open()`, `posix_*()`. For a unique id use `bin2hex( random_bytes( 8 ) )`.
- Tolerate bad stored data silently (a malformed option reads as its default). Throw only for programmer errors and declare them with `@throws`.

## Structure

- One class, interface or enum per file, PSR-4 autoloaded, file named after the class. Run `composer dump-autoload` after adding or renaming one.
- One folder per feature in `src/` ("Group by feature" in `SKILL.md`). Each module exposes a small surface; other modules use that surface, not its internals.
- Interfaces for the seams (`Options`, `Request`, `Site`), with one `Wp*` / `Eloquent*` implementation that calls the framework. Logic classes take the interfaces in their constructor.

## Patterns

Use a pattern when it removes code, not to show it.

- **Factory / named constructor**: building an object from stored or request data (`Settings::from_option( $raw )`).
- **Observer**: WordPress hooks and Laravel events already are one. Fire your own action or event for extension points instead of hard-coding callers.
- **Strategy**: a lookup of small classes behind one interface, chosen by an enum, replaces a long `match` whose arms grow.
- **Singleton**: only when the platform forces a single entry point. Prefer one instance built in the composition root and passed down.
- SOLID: single responsibility and dependency inversion are the ones that matter daily: one job per class, depend on interfaces you inject.

## Docblocks

Every class, constant, property, method and enum case has a docblock in WordPress code (`@since`, `@param` with types and names aligned, `@return` including `void`, `@throws`). Use array shapes (`array{url: string, tags: list<string>}`) when they help. In Laravel code, follow the project: types usually replace docblocks.

## Tests

PHPUnit (or Pest when the project uses it). Test folders mirror `src/`; the file is `<Class>Test.php`. Test method names are sentences: `test_it_keeps_a_must_have_tag_in_place()`. Build state from in-memory doubles of the seams: no framework, database or superglobals in unit tests. Write the failing test first for pure logic.
