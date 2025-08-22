#!/bin/bash

WORKDIR="/home/hw/workdir/lab2"
OUTPUT_CSV="$WORKDIR/depth_stats.csv"
SYZ_WEB_UI="http://localhost:56741/corpus"

echo "timestamp,time,max_coverage,corpus_size,crash_count" > "$OUTPUT_CSV"

while true; do
  # 获取时间戳
  ts=$(date +%s)
  human_time=$(date "+%Y-%m-%d %H:%M:%S")

  # 下载 corpus 页面
  curl -s "$SYZ_WEB_UI" -o "$WORKDIR/corpus.html"

  # 获取最大 coverage 值
  max_coverage=$(grep -oE ">[0-9]+<" "$WORKDIR/corpus.html" | sed 's/[><]//g' | sort -nr | head -1)
  if [[ -z "$max_coverage" ]]; then
    max_coverage="error"
  fi

  # 获取有效输入数量（corpus 中的条目数）
  corpus_size=$(grep -oE ">[0-9]+<" "$WORKDIR/corpus.html" | wc -l)

  # 获取 crash 数量（目录数）
  crash_count=$(find "$WORKDIR/crashes" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l)

  echo "$ts,$human_time,$max_coverage,$corpus_size,$crash_count" >> "$OUTPUT_CSV"

  # 每 10 分钟执行一次
  sleep 600
done

