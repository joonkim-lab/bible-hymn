#!/bin/sh
: 【맥북】
# 찬송 반주(소리만)를 Firebase Storage 의 locked/audio2/ 로 (소리를 키운 판) 올림. 이미 올라간 파일은 건너뜀(-n).
set -e
SRC="$HOME/Downloads/일반반주/반주_크게"
B=gs://joonkim-bible.firebasestorage.app/locked/audio2
gsutil -m -h "Cache-Control:public,max-age=31536000" -h "Content-Type:audio/mp4" cp -n "$SRC"/[0-9][0-9][0-9].m4a "$B/"
echo "올림 끝. 개수:"; gsutil ls "$B" | wc -l
