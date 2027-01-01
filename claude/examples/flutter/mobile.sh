# Commands of a Flutter app.

part_matches() {
  case "$1" in lib/*.dart | test/*.dart) return 0 ;; *) return 1 ;; esac
}

part_format() {
  case "$1" in *.g.dart | *.freezed.dart) return 0 ;; esac
  command -v dart >/dev/null || return 0
  dart format "$1"
}

part_ready() {
  if ! command -v flutter >/dev/null; then
    echo "no flutter command"
  elif [ ! -f .dart_tool/package_config.json ]; then
    echo "packages not installed: flutter pub get"
  fi
}

part_check() {
  flutter analyze --no-pub
}
