# WinRM-Hosts-Sync

PowerShellのWinRM（PS Remoting）機能を使用して、複数のサーバーに `hosts` ファイルを配布・同期する非常にシンプルなスクリプトです。

## 前提条件
* 実行元マシンから対象サーバーへWinRM（PSRmoting）で接続できること（`Enable-PSRemoting` 等）
* 実行ユーザーが対象サーバーの管理者権限を持っていること

## 使い方

`Sync-Hosts.ps1` を開き、以下の2箇所を環境に合わせて書き換えて実行してください。

1. **`$ipList`**: 配布先サーバーのIPアドレスを配列で指定します。
2. **`$hostsContent`**: 各サーバーに書き込みたい `hosts` ファイルの内容をそのまま記述します。

書き換え後、PowerShell（管理者権限推奨）でスクリプトを実行すると、指定したすべてのサーバーの `C:\Windows\System32\drivers\etc\hosts` が上書きされます。
