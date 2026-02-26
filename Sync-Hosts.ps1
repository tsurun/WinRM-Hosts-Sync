# 1. 宛先のIPアドレスリストを配列変数に定義
$ipList = @(
    "192.168.1.10"
    "192.168.1.11"
    "192.168.1.12"
)

# 2. 配布したいhostsファイルの中身を変数に定義（@" と "@ の間に記述します）
$hostsContent = @"
127.0.0.1 localhost
192.168.1.100 server-a
192.168.1.101 server-b
"@

# 3. リモートサーバーに接続し、hostsファイルを上書き
foreach ($ip in $ipList) {
    Write-Host "$ip へhostsファイルを配布中..."
    Invoke-Command -ComputerName $ip -ScriptBlock {
        param($content)
        $hostsPath = "C:\Windows\System32\drivers\etc\hosts"
        Set-Content -Path $hostsPath -Value $content -Force
    } -ArgumentList $hostsContent
    Write-Host "完了しました。" -ForegroundColor Green
}
