---
paths:
  - "apps/server/src/**"
---

# Server code style

Applies to every file under `apps/server/src/`. The reviewers check changes against these rules.

- **Controllers hold no logic** — a controller method calls exactly one method on its service and returns the result. That service may call other public or private methods (its own or other modules' services).
- **Public/private separators** — every class, even when a section ends up empty, divides its body with these exact comment blocks (dashed line, label, dashed line, blank line before and after). The constructor sits above the `PUBLIC` block, unlabeled; no other section labels (e.g. `CONSTRUCTOR`, `LIFECYCLE`) are used:

  ```ts
  // ----------------------------
  // PUBLIC
  // ----------------------------

  // ----------------------------
  // PRIVATE
  // ----------------------------
  ```

- **Underscore-prefixed private members** — private fields, constructor-injected dependencies, and private methods are all prefixed with `_` (e.g. `private readonly _databaseService`, `_buildClient()`).
- **Method order** — constructor, then all `PUBLIC` methods, then all `PRIVATE` methods. No further alphabetizing or sub-grouping within a section.
- **Import grouping** — three blank-line-separated groups: external packages (such as `@nestjs/*`), then relative imports from other modules (deepest paths first), then same-directory sibling imports last. Use `import type` for type-only imports.
- **ESM imports** — when the package is `"type": "module"`, relative imports include the `.js` extension (e.g. `./app.service.js`); otherwise they have none, as the scaffold does.
- **Constants** — one dedicated `*.constants.ts` file per module, using flat `as const` objects (UPPER_SNAKE or PascalCase keys). Do not use TS `enum`.
- **Types live in `*.types.ts`** — every interface and type alias goes in the module's dedicated types file (e.g. `database.types.ts`, `auth.types.ts`) as interfaces plus string-literal union types (not enums), even when only one file uses it. A service file contains the class and nothing else. Shapes used by more than one module live under `src/common/` (e.g. `common/errors/error.types.ts`).
- **Error handling** — in services, unrecoverable states throw Nest HTTP exceptions (`NotFoundException`, `UnauthorizedException`, …) or `new Error(...)` rather than being swallowed; distinguishable error codes (e.g. `SESSION_EXPIRED`) are returned where the client must react differently. Controllers do not catch service errors.
- **Guard clauses** — prefer early returns (`if (!x) { ...; return; }`) with a blank line separating the `return` from the statements above it, instead of nesting the remaining logic in an `else`.
- **Dependency injection** — constructor injection only, no property injection. Nest decorators (`@Injectable()`, `@Controller()`, `@UseGuards()`) sit directly above the class declaration.
- **No barrel files** — no `index.ts` re-export files anywhere in `src/`; import concrete file paths directly.
