# Design system

Two layers, so every project wears the client's brand but still reads as a bd build:

- **Client layer, `src/styles/tokens.css`:** colors. One `--brand-hue` drives primary, ring, accent and a faint tint
  in the neutrals. Change this per project.
- **Signature layer, `src/styles/signature.css`:** the bd look. Mono display headings, soft radii, 1.5px borders,
  flat depth, spring motion, and the detail utilities (`eyebrow`, `section-num`, `link`, `press`, `ticks`). Same on
  every project.

## Rules

1. **Use role colors only:** `bg-primary`, `text-muted-foreground`, `border-border`, and so on. Never raw hex/oklch
   in components and never Tailwind palette colors (`bg-blue-600`, `text-gray-500`).
2. **Don't write `dark:` classes.** Each token already holds its light and dark value, so `bg-surface` is right in
   both themes. If something truly differs by theme, add a token instead. The `dark:` variant exists for rare
   escape hatches.
3. **Pair every fill with its `-foreground`:** text on `bg-primary` is `text-primary-foreground`, on `bg-danger` it's
   `text-danger-foreground`.
4. **To re-skin a project, edit `tokens.css` only.** If you're tempted to override a color in a component, the
   token set is missing something. Leave `signature.css` alone; it's what makes the work recognisably yours.

## Color roles

| Token | Use for |
| --- | --- |
| `background` / `foreground` | Page background and body text |
| `surface` / `surface-foreground` | Cards, panels, popovers (sit on top of `background`) |
| `muted` / `muted-foreground` | Subtle fills; secondary text, captions, placeholders |
| `border` | Dividers, card outlines (decorative; applied to all elements by default) |
| `input` | Form-control borders (meets 3:1 non-text contrast) |
| `ring` | Focus outlines (applied to `:focus-visible` globally) |
| `primary` / `primary-foreground` | Main call to action, links, active states |
| `secondary` / `secondary-foreground` | Secondary buttons, quiet controls |
| `accent` / `accent-foreground` | Hover/selected backgrounds, highlights, badges |
| `success` / `warning` / `danger` (+ `-foreground`) | Status messages, validation, destructive actions |

The default palette is a blue primary (`--brand-hue: 255`) with neutrals tinted toward it. Checked contrast (WCAG 2.x):

<!-- contrast:start -->
| Pair | Light | Dark |
| --- | --- | --- |
| foreground on background | 17.53 | 17.24 |
| foreground on surface | 18.03 | 16.16 |
| muted-foreground on background | 6.09 | 8.06 |
| muted-foreground on muted | 5.57 | 7.03 |
| muted-foreground on surface | 6.26 | 7.55 |
| primary-foreground on primary | 5.10 | 7.57 |
| primary (as link text) on background | 5.18 | 7.80 |
| secondary-foreground on secondary | 13.83 | 11.87 |
| accent-foreground on accent | 8.08 | 9.55 |
| success-foreground on success | 5.01 | 8.02 |
| warning-foreground on warning | 7.06 | 9.14 |
| danger-foreground on danger | 5.15 | 6.58 |
| danger (as error text) on background | 5.23 | 6.73 |
| input border on background | 3.54 | 3.80 |
| focus ring on background | 4.78 | 7.80 |
<!-- contrast:end -->

Text needs ≥ 4.5, borders and focus rings ≥ 3. Don't edit this table by hand: `npm run contrast -- --write`
(from the bd-style repo, or `node <bd-style>/scripts/contrast.mjs . --write` in a project) checks every pair and
regenerates it. The pairs it checks are listed in `scripts/lib/contrast-pairs.json`.

### Re-skinning quickly

1. Set `--brand-hue` in `tokens.css` to the client's brand hue (the `h` of their color in oklch; any color picker
   that shows oklch gives it).
2. Run the contrast check. Most hues pass as is. Cyan and teal (about 180 to 210) need the light `--primary`,
   `--ring` and `--accent-foreground` a little darker: lower their first number until it passes.
3. If the brand needs a set primary color rather than just its hue, replace `--primary` with the exact value and keep
   `--brand-hue` for the rest.

## Typography

- **Display (signature):** JetBrains Mono, for headings `h1` to `h4` (applied by default) and anything with
  `font-display`. Keep it on every project; it's the strongest part of the bd look.
- **Sans:** Inter (variable), for body and UI text. This is the one you can swap for a client's font
  (`--bd-font-sans`). **Mono:** JetBrains Mono, for code, eyebrows and section numbers.
- Precise in the UI, bold in the hero: UI stays compact (`text-sm`), while the display line goes big and heavy.

| Role | Classes |
| --- | --- |
| Display / hero | `text-5xl font-bold tracking-tighter text-balance sm:text-6xl lg:text-7xl` |
| Page title (h1) | `text-3xl font-semibold` |
| Section (h2) | `text-xl font-semibold` |
| Card title (h3) | `font-semibold leading-none` |
| Eyebrow | `eyebrow` (mono, uppercase, brand color) above a heading |
| UI text | `text-sm` |
| Prose | `text-base leading-7` |
| Description | `text-sm text-muted-foreground` |
| Label | `text-sm font-medium leading-none` |
| Fine print | `text-xs text-muted-foreground` |

Headings get the display font and `tracking-tight` from `signature.css`, so the classes above don't repeat them.

- Keep body text to `max-w-prose` (~65 characters per line).

## Sizing

Controls share one height per size so they line up in a row.

| Control | Small | Default | Large |
| --- | --- | --- | --- |
| Button | `h-8 gap-1.5 px-3` | `h-9 gap-2 px-4` | `h-10 px-6` |
| Icon button | `size-8` | `size-9` | `size-10` |
| Input / select | | `h-9 px-3 py-1` | |
| Icons inside controls | `size-4` | `size-4` | `size-4` |

Inputs use `text-base md:text-sm`: 16px on phones stops iOS from zooming in on focus.

## Spacing & layout

- Stick to Tailwind's 4px scale, preferring this subset: `1 1.5 2 3 4 6 8 12 16` (4–64px).
- Page container: `mx-auto w-full max-w-5xl px-4 sm:px-6`.
- Between page sections: `py-12 sm:py-16`. Inside a card: `p-6` with `gap-6` between header, content and
  footer. Between form fields: `gap-6`; label to input: `gap-2`. Between items in a group: `gap-2` or `gap-4`.
- Mobile-first: write base styles for phones, then add `sm:`/`md:`/`lg:`.

## Shape & depth

- **Soft corners.** `--radius` is 1rem: `rounded-sm` 8px, `rounded-md` 12px, `rounded-lg` 16px, `rounded-xl` 20px.
- `rounded-md` for buttons, inputs and badges; `rounded-lg` for alerts and popovers; `rounded-xl` for cards and
  dialogs; `rounded-full` for avatars and pills.
- **Borders that read.** `border` is 1.5px (`--default-border-width`) and the border color is a step darker than
  the usual hairline. Use `border-2` for emphasis, such as a selected card.
- **Flat.** Borders, never shadows. Floating elements (menus, dialogs) get a `border` and sit on `bg-surface`.

## Signature details

Use these the same way on every project. They're small on purpose; together they're the bd fingerprint.

| Utility | Use for |
| --- | --- |
| `eyebrow` | Mono uppercase label above a page or section heading |
| `section-num` | Index before a section title: `<span class="section-num">01</span> Services` |
| `link` | Text links: thick brand underline that tightens on hover |
| `press` | Every button and clickable control: spring on hover, slight shrink on press |
| `ticks` | Brand corner ticks on the one key card of a page (pricing pick, featured case study) |
| Footer mark | `BdMark` component: a corner-tick glyph and "built by bd" in the footer |

## Components (patterns, not a library)

```html
<!-- Button (default size). Swap the last group for a variant below. -->
<button class="press inline-flex h-9 items-center justify-center gap-2 rounded-md px-4 font-medium text-sm
  whitespace-nowrap disabled:pointer-events-none disabled:opacity-50
  bg-primary text-primary-foreground hover:bg-primary/90">
<!--   secondary: bg-secondary text-secondary-foreground hover:bg-accent
       outline:   border border-input bg-background hover:bg-accent hover:text-accent-foreground
       ghost:     hover:bg-accent hover:text-accent-foreground
       danger:    bg-danger text-danger-foreground hover:bg-danger/90 -->

<!-- Card -->
<div class="flex flex-col gap-6 rounded-xl border bg-surface p-6 text-surface-foreground">
  <div class="grid gap-1.5">
    <h3 class="font-semibold leading-none">Title</h3>
    <p class="text-muted-foreground text-sm">Description</p>
  </div>
</div>

<!-- Field -->
<div class="grid gap-2">
  <label class="font-medium text-sm leading-none">Email</label>
  <input class="h-9 w-full min-w-0 rounded-md border border-input bg-background px-3 py-1 text-base
    placeholder:text-muted-foreground md:text-sm aria-invalid:border-danger">
</div>

<!-- Textarea -->
<textarea class="min-h-16 w-full rounded-md border border-input bg-background px-3 py-2 text-base md:text-sm">

<!-- Badge -->
<span class="inline-flex items-center rounded-md border border-transparent bg-primary px-2 py-0.5 font-medium
  text-primary-foreground text-xs">

<!-- Alert (status fills: bg-success / bg-warning / bg-danger with their -foreground) -->
<div role="alert" class="rounded-lg px-4 py-3 text-sm bg-danger text-danger-foreground">
```

Once a pattern shows up a third time, turn it into a component.

## Motion

- **Snappy.** Interactions use `ease-spring` (a slight overshoot) at 150 to 250ms; `press` already does this for
  controls. Entrances use `ease-out-expo` at up to 400ms.
- Wrap non-essential animation in `motion-safe:`. `press` turns its scale off under reduced motion by itself.
