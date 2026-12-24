# Sort-Object

- できること：前の命令の結果を並べ替える
- 例：
  ```powershell
  Get-ChildItem -Path .\practice\shared-folder -Recurse -File | Sort-Object Length -Descending
  ```
  - `|`（パイプ）：左の結果を、右の命令に渡す
  - `Length`：ファイルの大きさで並べる
  - `-Descending`：大きい順にする（付けないと小さい順）
- 覚えた依頼：0002 大きいファイルから順に知りたい
- 動作確認：済（PowerShell）
- メモ：共有フォルダーのファイルを出してファイルを大きい順にだした
