#!/bin/bash
LOG_DIR="/home/hw/workdir/lab1"
OUT_FILE=timeline.csv
INTERVAL=60  # 秒

echo "timestamp,corpus_size,crash_count" > $OUT_FILE

while true; do
  timestamp=$(date +%s)
  corpus_size=$(find $LOG_DIR/corpus -type f | wc -l)
  crash_count=$(find $LOG_DIR/crashes -type f -name 'description' | wc -l)
  echo "$timestamp,$corpus_size,$crash_count" >> $OUT_FILE
  sleep $INTERVAL
done

