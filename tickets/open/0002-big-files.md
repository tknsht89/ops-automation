# 0002 大きいファイルから順に知りたい

- 依頼者：森さん（経理・財務）
- 分野：A
- 種類：作る依頼
- 段階：0
- 目安：10分
- 覚えること：`Sort-Object`（並べ替える）、`|`（パイプ：前の結果を次の命令に渡す）
- 前に覚えたこと：`Get-ChildItem`

## 依頼内容
共有フォルダーの容量が気になっております。どのファイルが大きいのか、大きい順に並べて見せていただけますか。

## 打ち込むコード
```powershell
Get-ChildItem -Path .\practice\shared-folder -Recurse -File | Sort-Object Length -Descending
```

## 完了の条件
いちばん上に「顧客訪問メモ.txt」が表示されること。
