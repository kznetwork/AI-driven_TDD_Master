$payload = [Console]::In.ReadToEnd()
$event = $payload | ConvertFrom-Json

# 도구 인수에는 비밀정보가 들어갈 수 있으므로 이벤트와 도구 이름만 기록한다.
$record = [ordered]@{
  timestamp = (Get-Date).ToString('o')
  event = $event.hook_event_name
  tool = $event.tool_name
}

$logPath = Join-Path $event.cwd '.codex\hooks\events.jsonl'
($record | ConvertTo-Json -Compress) | Add-Content -LiteralPath $logPath -Encoding UTF8
