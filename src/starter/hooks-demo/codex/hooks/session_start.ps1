$OutputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$payload = [Console]::In.ReadToEnd()
$event = $payload | ConvertFrom-Json

# 민감한 입력 전체를 기록하지 않고, 학습에 필요한 시작 정보만 컨텍스트로 보낸다.
$source = if ($event.source) { $event.source } else { 'unknown' }
$messageFormat = [Text.Encoding]::UTF8.GetString(
  [Convert]::FromBase64String(
    '6rWQ7Jyh7JqpIO2bhSDtmZzshLHtmZQ6IOyLnOyekSDsnKDtmJU9ezB9LiDrs4Dqsr0g7ZuEIOqysOqzvOulvCDsp4HsoJEg7ZmV7J247ZWY6rOgIOyZhOujjCDsoITsl5Ag6rKA7KadIOuqheugueydhCDsi6TtlontlZjshLjsmpQu'
  )
)
$message = $messageFormat -f $source
Write-Output $message
