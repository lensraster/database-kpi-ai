#!/usr/bin/env bash
# Експорт пояснювальної записки з Markdown у Word (.docx)
#
# Джерело:  course_work.md
# Результат: course_work.docx (у корені проєкту)
#
# Зображення з ./addendums/ вбудовуються в документ (потрібна папка addendums/).
# ER-діаграма: python3 scripts/generate_erd.py  (створює addendums/erd.png)
#
# Вимоги: pandoc (https://pandoc.org)
#   macOS: brew install pandoc
#
# Запуск з кореня проєкту:
#   ./scripts/export_course_work.sh
#
# або з будь-якого каталогу:
#   bash /шлях/до/Databases/scripts/export_course_work.sh

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

INPUT="course_work.md"
OUTPUT="course_work.docx"
RESOURCE_PATH=".:addendums"

if [[ ! -f "${INPUT}" ]]; then
  echo "Помилка: не знайдено ${ROOT}/${INPUT}" >&2
  exit 1
fi

if [[ ! -d "addendums" ]]; then
  echo "Попередження: каталог addendums/ відсутній — зображення в docx не з’являться." >&2
fi

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Помилка: pandoc не встановлено. Встановіть: brew install pandoc" >&2
  exit 1
fi

echo "Експорт: ${INPUT} → ${OUTPUT}"
echo "Pandoc: $(pandoc --version | head -1)"
echo "Resource path: ${RESOURCE_PATH}"
echo ""

pandoc "${INPUT}" \
  -o "${OUTPUT}" \
  --from=markdown \
  --to=docx \
  --resource-path="${RESOURCE_PATH}"

if [[ -f "${OUTPUT}" ]]; then
  size="$(du -h "${OUTPUT}" | cut -f1)"
  echo ""
  echo "Готово: ${ROOT}/${OUTPUT} (${size})"
  echo "Відкрийте файл у Word або LibreOffice для перевірки макета та зображень."
else
  echo "Помилка: файл ${OUTPUT} не створено." >&2
  exit 1
fi
