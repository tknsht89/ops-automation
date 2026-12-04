# Get-ChildItem

- できること：フォルダーの中身（ファイルやフォルダー）を一覧にする
- 例：
  ```powershell
  Get-ChildItem -Path .\practice\shared-folder -Recurse -File
  ```
  - `-Path`：見るフォルダーを指定する（`.\` は「今いる場所から見て」）
  - `-Recurse`：中のフォルダーの、さらに中まで全部見る
  - `-File`：ファイルだけを出す（フォルダー名は出さない）
- 覚えた依頼：0001 共有フォルダーに何があるか知りたい
- 動作確認：済（PowerShell）
- メモ：フォルダの中身をすべて一覧で出力した
- つまずいた所：`-Path` と `.\practice` の間の空白を忘れるとエラーになる
