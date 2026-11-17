# CSS and Tailwind

## Which one

1. A project that already uses Tailwind keeps Tailwind; one that uses plain CSS keeps plain CSS.
2. A new Laravel project uses Tailwind.
3. A new WordPress plugin or theme uses plain CSS: each client's stack differs, so Tailwind is a decision for Roel.
4. wp-admin screens use WordPress's own classes first, plus plain CSS.

## Lint and format

Biome lints and formats CSS, the same tool as for JavaScript ([`javascript.md`](javascript.md)). With Tailwind, enable `css.parser.tailwindDirectives` in `biome.json` so `@theme`, `@utility` and `@apply` parse. A project that already uses Stylelint or Prettier for CSS keeps them.

## Tailwind

- Tailwind v4 with CSS-first config (`@import "tailwindcss";`, `@theme` for tokens). Read the project's version before writing classes.
- Design tokens (colors, spacing, fonts) live in `@theme`; templates use the token classes, never arbitrary hex values (`bg-[#f5c400]`).
- A pattern repeated in three places becomes a component (a PHP view partial, a Blade or Vue component, a lit-html template function), not an `@apply` class.
- In a WordPress plugin's front end, build a contained stylesheet scoped to the plugin's root class so theme styles and the plugin's styles don't collide.

## Plain CSS

- Four-space indentation in WordPress projects. Scope every rule under the plugin's prefix class (`.acme-seo-page ...`). Classes and ids use the plugin prefix; state classes are `is-*`.
- Custom properties for colors and spacing. In wp-admin use WordPress's admin variables (`--wp-admin-theme-color`) and dashicons.
- Blank line between rule blocks, including inside `@media`.
- Modern CSS that is Baseline widely available: nesting, `:has()`, `clamp()`, logical properties, container queries. Newer features behind `@supports` with a fallback.

## Performance

CSS is part of the page's performance budget:

- Load a stylesheet only on the pages that use it.
- Reserve space for media and late content (`aspect-ratio`, explicit `width` / `height`) so nothing shifts.
- Animate `transform` and `opacity` only, and respect `prefers-reduced-motion`.
- Fonts: `font-display: swap`, preload only the one font above the fold, self-host when the project allows.
