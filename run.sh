#!/usr/bin/env bash
set -euo pipefail

# Нужны HMMER, Python 3, Ruby, GNU Parallel, pfam_scan.py и exec_annotation.
# Использованные панели: 57 Pfam-профилей и 34 KOfam-профиля.
# Их списки приведены в profiles_pfam.json и profiles_kofam.json.
# Пути к подготовленным панелям задаются переменными окружения.
: "${PFAM_DB:?Укажите папку с панелью Pfam и метаданными .dat}"
: "${KOFAM_PROFILES:?Укажите путь к панели KOfam (.hal или папка)}"
: "${KOFAM_KO_LIST:?Укажите файл ko_list}"

mkdir -p results
hmmpress "$PFAM_DB/Pfam-A.hmm"
pfam_scan.py input/SLB01_protein.faa "$PFAM_DB" -cpu 4 -outfmt json -out results/SLB01_pfam.json
exec_annotation -p "$KOFAM_PROFILES" -k "$KOFAM_KO_LIST" --cpu 4 -f detail-tsv --keep-tabular --create-alignment --tmp-dir tmp/kofam -o results/SLB01_kofam.tsv input/SLB01_protein.faa
