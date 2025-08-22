#!/bin/bash

while true; do
  ts=$(date +%s)

  # 拉取 HTML 表格页面
  curl -s http://localhost:56741/corpus -o corpus.html

  # 提取所有 cover 数字（即 <a href='...'>XXX</a> 中的数字）
  # 然后取最大值作为路径深度 proxy
  max_depth=$(grep -oE ">[0-9]+<" corpus.html | sed 's/[><]//g' | sort -nr | head -1)

  if [[ -n "$max_depth" ]]; then
    echo "$ts,$max_depth" >> path_depth.csv
  else
    echo "$ts,error" >> path_depth.csv
  fi

  sleep 60
done

