#!/usr/bin/env bash
# Comprueba las prácticas y el proyecto de una semana en una copia temporal, dentro de la imagen del curso:
#   1. Cada práctica analiza limpia tal cual y, resuelta, analiza limpia y pasa sus tests.
#   2. El starter del proyecto analiza limpio y sus tests FALLAN (el aprendiz tiene trabajo).
#   3. Con la solución de bc-instructor, si está clonado al lado, los tests PASAN.
# Uso: ./scripts/compilar-starters.sh week-02
#
# Convención de las prácticas, para poder resolverlas aquí de forma mecánica:
#   - "// PASO N: ...", "// =====" y "// Descomenta ..." (una sola línea) son instrucciones: se quedan.
#   - Una línea que termina en "// Quita esta línea ..." se borra.
#   - Cualquier otro comentario "// " es código para descomentar. Las explicaciones van con "///".
set -euo pipefail

week="${1:?Uso: $0 week-NN}"
root="$(cd "$(dirname "$0")/.." && pwd)"
instructor="${BC_INSTRUCTOR:-$root/../bc-instructor}"

if [[ -z "${BC_EN_DOCKER:-}" ]]; then
  docker compose -f "$root/docker-compose.yml" build -q flutter
  mounts=(-v "$root:/repo:ro" -v bc-flutter-verificar:/root/.pub-cache)
  [[ -d "$instructor/bc-flutter" ]] && mounts+=(-v "$(cd "$instructor" && pwd):/bc-instructor:ro")
  exec docker run --rm -e BC_EN_DOCKER=1 -e BC_INSTRUCTOR=/bc-instructor "${mounts[@]}" \
    bc-flutter:3.50.4 /repo/scripts/compilar-starters.sh "$week"
fi

dir=$(find "$root/bootcamp" -maxdepth 1 -type d -name "${week}-*" | head -n1)
[[ -n "$dir" ]] || { echo "No existe bootcamp/${week}-*"; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail=0

# Muestra la salida solo si el comando falla.
quiet() { local out; out=$("$@" 2>&1) || { printf '%s\n' "$out" | grep -v '^$' | tail -n 12; return 1; }; }
is_flutter() { grep -q 'sdk: flutter' pubspec.yaml; }
analyze() { if is_flutter; then quiet flutter analyze --no-pub; else quiet dart analyze --fatal-infos; fi; }
run_tests() { if is_flutter; then quiet flutter test --no-pub; else quiet dart test; fi; }
get() { if is_flutter; then quiet flutter pub get --enforce-lockfile; else quiet dart pub get --enforce-lockfile; fi; }
codegen() { ! grep -q 'build_runner:' pubspec.yaml || quiet dart run build_runner build; }

# Resuelve una práctica según la convención de arriba. La cabecera (hasta la primera línea vacía) no se toca.
solve() {
  local files
  # En la semana 15 la práctica son los propios tests: también se resuelven los que traen pasos.
  files=$(find . -name '*.dart' -not -name '*.g.dart' -not -name 'app_localizations*.dart' -not -path './.dart_tool/*' -not -path './test/*'
    grep -rl '// PASO ' test 2>/dev/null || true)
  xargs sed -i -E -e '/\/\/ Quita esta línea/d' \
    -e '1,/^$/!{/^ *\/\/ (=====|PASO|Descomenta)/!s#^( *)// ?([^/]|$)#\1\2#}' <<<"$files"
  # El golden lo genera el aprendiz, y el recorrido completo pide un dispositivo: aquí corre como un test más.
  if [[ -d integration_test ]]; then cp integration_test/*.dart test/; fi
  if grep -rqs 'matchesGoldenFile' test; then quiet flutter test --no-pub --update-goldens; fi
}

# firebase_options.dart lo genera cada aprendiz con `flutterfire configure`: aquí va uno falso para poder compilar.
fake_firebase() {
  grep -q "^import 'firebase_options.dart'" lib/main.dart 2>/dev/null || return 0
  cat > lib/firebase_options.dart <<'EOF'
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static const currentPlatform =
      FirebaseOptions(apiKey: 'x', appId: 'x', messagingSenderId: 'x', projectId: 'x');
}
EOF
}

# Sin tests propios, al menos se comprueba que la app arranca y pinta sin excepciones.
smoke() {
  [[ -d test ]] && return
  grep -q 'class MyApp' lib/main.dart 2>/dev/null || return 0
  mkdir test
  cat > test/smoke_test.dart <<EOF
import 'package:flutter_test/flutter_test.dart';
import 'package:$(sed -n 's/^name: *//p' pubspec.yaml)/main.dart';

void main() {
  testWidgets('arranca', (tester) async {
    await tester.pumpWidget(const MyApp());
    // Deja terminar las cargas simuladas con Future.delayed.
    await tester.pump(const Duration(seconds: 5));
  });
}
EOF
}

for practice in "$dir"/2-practicas/*/starter; do
  [[ -d "$practice" ]] || continue
  name="$(basename "$(dirname "$practice")")"
  cp -r "$practice" "$tmp/$name"
  cd "$tmp/$name"
  # Las prácticas de Dart puro (semana 01) usan las dependencias del proyecto de la semana.
  [[ -f pubspec.yaml ]] || cp "$dir"/3-proyecto/starter/pubspec.{yaml,lock} .
  if ! get || ! analyze; then echo "❌ $name: no analiza limpia tal cual"; fail=1; continue; fi
  solve
  if is_flutter; then fake_firebase; smoke; fi
  if codegen && analyze && { [[ ! -d test ]] || run_tests; } &&
    { [[ ! -f main.dart ]] || quiet dart run --enable-asserts main.dart; }; then
    echo "✅ $name"
  else
    echo "❌ $name: resuelta no funciona"; fail=1
  fi
done

cp -r "$dir/3-proyecto/starter" "$tmp/proyecto"
cd "$tmp/proyecto"
[[ -f pubspec.yaml ]] || { echo "❌ proyecto: starter sin pubspec.yaml"; exit 1; }
if ! get || ! analyze; then echo "❌ proyecto: el starter no analiza limpio"; fail=1; fi
if [[ ! -d test ]]; then
  echo "❌ proyecto: sin tests"; fail=1
elif run_tests >/dev/null; then
  echo "❌ proyecto: los tests ya pasan sin resolver nada"; fail=1
fi

solution="$instructor/bc-flutter/$(basename "$dir")/3-proyecto"
if [[ ! -d "$solution" ]]; then
  echo "⚠️  proyecto: starter revisado; sin solución del instructor en $solution"
else
  cp -r "$solution"/. .
  fake_firebase
  if get && codegen && analyze && run_tests; then
    echo "✅ proyecto"
  else
    echo "❌ proyecto: la solución del instructor no pasa"; fail=1
  fi
fi

exit "$fail"
