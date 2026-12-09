import json
import sys


event = json.load(sys.stdin)
source = event.get("source", "unknown")
print(
  f"교육용 훅 활성화: 시작 유형={source}. "
  "변경 후 결과를 직접 확인하고 완료 전에 검증 명령을 실행하세요."
)
