---
paths:
  - "apps/mobile/lib/**"
---

# Flutter code rules

Applies to every file under `apps/mobile/lib/`. The reviewers check changes against these rules. They assume Riverpod for state and wiring, `dio` for the network and `freezed` for the models; with other packages, the layers stay and the names change.

## Folders and layering

```
lib/
├── core/            what everything stands on, one folder per concern: config, storage, http, theme, l10n, …
├── models/          the data the app works with
├── api/             one class per group of server endpoints, and the response wrappers
├── repositories/    combine api and storage; hold the data shared by several screens
├── widgets/         building blocks used by more than one feature
├── features/        one folder per feature
└── router/          the routes and who may open them
```

**Dependencies point down only:**

- `models` → nothing;
- `core` → nothing above it. A `core` folder uses another one only when it must (`core/http` needs the config and the stored tokens);
- `api` → `core/http`, `models`;
- `repositories` → `api`, `core`, `models`; the only layer above `core` that touches storage;
- `widgets` → `core` (theme, icons, texts), `models`; never features, repositories, providers or the network;
- `features` → `widgets`, and `repositories` / `api` through Riverpod providers; never `dio` or storage directly;
- `router` → `features` and the sign-in state.

**Feature folders:** the top level of `features/<name>/` holds **only the screens** (`*_screen.dart`). Everything else goes into one of three subfolders, each created only when it has something in it:

- `widgets/`: the feature's building blocks, grouped into subfolders by domain where a group makes sense;
- `providers/`: every piece with logic (controllers, notifiers, plain providers), with their generated files;
- `types/`: view shapes, enums, value objects.

**Every other folder:** the top level holds only the classes with logic (services, notifiers, their providers); supporting enums, interfaces, constants and value objects go into a `types/` subfolder. A file holding both an enum and its notifier is split.

- **Services** are plain classes with constructor injection; one Riverpod provider per service does the wiring.
- **Files** are `snake_case`, one class per file, with its provider in a sibling `*_provider.dart`.
- **Response wrappers contain `models/`**, with no second set of classes mapped one to one. Widgets are typed with `models/` only and never import `api/`; a feature's provider unwraps the response, and maps to a smaller view shape only when a screen needs one.
- **A model whose name Flutter already exports** gets a prefix (`ProductCategory`, not `Category`, which clashes with `package:flutter/foundation.dart`).
- **Errors:** a feature may switch on the server's error code to pick its own text; it never shows the server's `message`.
- **Texts** go into the localization files, never inline in a screen.
- **Riverpod's automatic retry is off app-wide** (`ProviderContainer(retry: ...)` in `main.dart`): a failed provider shows its error at once, and every error state offers its own "Try again".

## Code style

The formatter handles the horizontal; these rules are about shape and readability.

- **Blank lines between kinds of statements.** Group consecutive statements of the same kind (several `final` locals, several field declarations) and separate groups of a different kind — a block of locals, an `await` call, a guard, a return — with one blank line. An `if` / `for` / `try` block always has a blank line before and after it.
- **Name compound conditions.** No chained `&&` / `||` or nested ternaries inside an `if` or a `?:`. Extract each condition into a `final` with a name that states the meaning (`final tokenWasRotatedMeanwhile = ...;`) and test the names, so the `if` line reads as a sentence.
- **Always braces, always a body.** No single-line `if (x) return y;` — write the block. No `=>` function bodies for methods, getters, constructors or callbacks; use `{ ... }`. Two exceptions: short lambdas passed to collection methods (`map`, `where`, `firstWhere`, `sort`) may use `=>`, and a freezed model's `factory X.fromJson(json) => _$XFromJson(json);` must keep `=>` (freezed only recognises that form and stops generating `toJson` otherwise).
- **Conditionals in widget lists**. A collection `if` inside `children` / `slivers` cannot take braces (`{ ... }` there builds a `Set`, not a block), so it stays the simple case: one named condition guarding one part, no `else`. When the list shows **one of several** parts (an `if` / `else`, an `else if` chain), the choice moves into a `_build…` helper that decides with ordinary braced `if` statements and early returns, and the list calls it under its banner.
- **Public / private separators inside classes**. Constructor and fields first, unlabeled; then a `PUBLIC` banner above the public members, then a `PRIVATE` banner above the underscore-prefixed ones — dashed line, label, dashed line, blank line before and after. Widget classes keep Flutter's order: `build` (and other overrides) directly under the constructor and fields, then the `PRIVATE` banner with the helpers.

  ```dart
  // ----------------------------
  // PUBLIC
  // ----------------------------

  // ----------------------------
  // PRIVATE
  // ----------------------------
  ```
- **Widget trees: comment banners between semantic parts.** Inside `build`, separate every distinct UI part (a wrapper, a section, a button, a list) with a blank line and a three-line banner, exactly this shape:

  ```dart
  children: [
    // ------------------------
    // HEADER
    // ------------------------
    Container(...),

    // ------------------------
    // CONTENT
    // ------------------------
    Expanded(...),
  ],
  ```

  The banner names the part in upper case; nested parts get their own banners at their own depth.
