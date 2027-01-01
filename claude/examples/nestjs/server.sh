# Commands of a NestJS server (Prettier, TypeScript, ESLint). Expects the
# scripts "type-check" and "lint" in its package.json.

part_matches() {
  case "$1" in src/*.ts) return 0 ;; *) return 1 ;; esac
}

part_format() {
  [ -x node_modules/.bin/prettier ] || return 0
  node_modules/.bin/prettier --write --log-level warn "$1"
}

part_ready() {
  [ -d node_modules ] || echo "packages not installed: npm install"
}

part_check() {
  npm run --silent type-check && npm run --silent lint
}
