# Tooling

Linters enforce every rule a machine can check, so reviews spend tokens only on judgment. Use the project's existing tools when it has them; set these up in a new project, or when Roel asks to add tooling to an old one.

## PHP

| Rule | Tool and setting |
|---|---|
| Formatting | WordPress, LLCU projects: `llcu/wordpress-coding-standards` (`<rule ref="LLCU"/>`), which bundles WPCS, PHPCompatibilityWP, Slevomat and the rules in "What the `LLCU` standard checks" in [`wordpress.md`](wordpress.md); install it as its README says. Other WordPress projects: PHPCS with `WordPress` + `PHPCompatibilityWP`. Tabs in both. Laravel: Pint. |
| No `else`, guard clauses | WordPress: part of `LLCU`; elsewhere `SlevomatCodingStandard.ControlStructures.EarlyExit` (PHPCS). Laravel: `no_useless_else` and `no_superfluous_elseif` in `pint.json`. |
| Types, dead code, strict comparisons | PHPStan (`szepeviktor/phpstan-wordpress` in WordPress, Larastan in Laravel), as high a level as the code passes. |
| Modern PHP | Rector with `withPhpSets()` and `withPreparedSets( deadCode: true, codeQuality: true, earlyReturn: true )`. Review its diff before committing. |
| Escaping, nonces, SQL | The `WordPress.Security` and `WordPress.DB` sniffs (part of `WordPress`). |

Expose them as Composer scripts: `composer lint`, `composer analyse`, `composer test`.

## JavaScript, TypeScript, CSS

Biome, configured as in [`javascript.md`](javascript.md) and [`css.md`](css.md), with `style/noUselessElse` and `complexity/noExcessiveCognitiveComplexity` on. Expose `pnpm lint` (`biome check`) and `pnpm test`.

## When they run

Run the read-only checks before finishing a change, and in CI or a pre-commit hook when the project has one. A failing check is fixed before review.
