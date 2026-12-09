import json
import os
import sys
from datetime import datetime, timezone


event = json.load(sys.stdin)

# 도구 인수에는 비밀정보가 들어갈 수 있으므로 이벤트와 도구 이름만 기록한다.
record = {
  "timestamp": datetime.now(timezone.utc).isoformat(),
  "event": event.get("hook_event_name"),
  "tool": event.get("tool_name"),
}
log_path = os.path.join(event["cwd"], ".codex", "hooks", "events.jsonl")
with open(log_path, "a", encoding="utf-8") as file:
  file.write(json.dumps(record, ensure_ascii=False) + "\n")
