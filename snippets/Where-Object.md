# Where-Object

- できること：前の命令の結果から、条件に合うものだけを残す
- 例：
  ```powershell
  Get-ChildItem -Path .\practice\shared-folder -Recurse -File | Where-Object { $_.Name -like '*請求書*' }
  ```
  - `{ }`：この中に条件を書く
  - `$_`：渡されてきたもの1つずつ（`$_.Name` はその名前）
  - `-like '*請求書*'`：「請求書」を含むか（`*` は「何の文字でもよい」の印）
- 覚えた依頼：0003 請求書だけを探したい
- 動作確認：済（PowerShell）
- メモ：共有フォルダーの中身を出して請求書と名前に入っているファイルをだした
