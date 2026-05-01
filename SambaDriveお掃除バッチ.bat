@echo off
:: 管理者権限で実行をしているか確認
net session >nul 2>&1
if %errorLevel% neq 0 (
    :: 管理者権限がなければ、メッセージを表示して終了する
    msg * エラー：ファイルを右クリックして、「管理者として実行」を選択してください。
    exit /b
)

:: SecureSambaDrive.exe が存在するか確認する
if exist "C:\Program Files\SecureSambaDrive\SecureSambaDrive.exe" (
    :: SecureSambaDrive.exe が存在する場合は、メッセージを表示して終了する
    msg * エラー：SecureSambaを先にアンインストールしてください
    pause
    exit /b
) else (
    :: SecureSambaDrive.exe が存在しない場合は、残骸のフォルダがあれば削除して、最後にこのファイルも削除する。
    rd /s /q "C:\Program Files\SecureSambaDrive"
    
    if exist "C:\Temp\cbfs" (
        :: SecureSambaDrive のキャッシュフォルダがあれば削除する
        rd /s /q "C:\Temp\cbfs"
    )

    if exist "C:\ProgramData\SecureSambaDrive" (
        :: SecureSambaDrive のsqliteフォルダがあれば削除する
        rd /s /q "C:\ProgramData\SecureSambaDrive"
    )

    :: 完了メッセージを表示して、自身を削除する
    msg * お掃除が完了しました。バッチファイルも削除しました。
    del "%~f0"
)