#!/usr/bin/env bash
# Tạo trang mới từ mẫu trong templates/.
# Cách dùng: scripts/new.sh <note|exercise|project|blog> <đường-dẫn> "<Tiêu đề>" [category]
#   scripts/new.sh note ml/gradient-descent "Gradient Descent" ml
#   scripts/new.sh blog week-01 "Week 1 recap"
set -euo pipefail
cd "$(dirname "$0")/.."

if [ $# -lt 3 ]; then
  sed -n '2,5p' "$0"; exit 1
fi
kind=$1 path=$2 title=$3 category=${4:-${2%%/*}}
date=$(date +%F)
case $kind in
  note) dir=notes ;; exercise) dir=exercises ;; project) dir=projects ;;
  blog) dir=blog path="$date-$path" category=${4:-log} ;;
  *) echo "Loại không hợp lệ: $kind (note|exercise|project|blog)"; exit 1 ;;
esac

target="$dir/$path/index.qmd"
[ -e "$target" ] && { echo "Đã tồn tại: $target"; exit 1; }
mkdir -p "$(dirname "$target")"
sed -e "s|{{TITLE}}|$title|" -e "s|{{DATE}}|$date|" -e "s|{{CATEGORY}}|$category|" \
  "templates/$kind.qmd" > "$target"
echo "Đã tạo $target"
