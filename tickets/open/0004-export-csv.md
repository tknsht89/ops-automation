# 0004 ファイルの一覧を表にして保存したい

- 依頼者：小川さん（総務）
- 分野：A＋F
- 種類：作る依頼
- 段階：1
- 目安：15分
- 説明と記録：小川さんへの報告を2〜3行で書く（F1）
- 覚えること：`Select-Object`（必要な項目だけを選ぶ）、`Export-Csv`（表のファイルに保存する）
- 前に覚えたこと：`Get-ChildItem`、`|`

## 依頼内容
この前の一覧、とても助かりました！ あれをExcelで開ける形で保存できますか？ 名前と大きさと、最後に更新した日があれば十分です。

## 打ち込むコード（1か所だけ変えてください）
```powershell
Get-ChildItem -Path .\practice\shared-folder -Recurse -File |
    Select-Object Name, Length, LastWriteTime |
    Export-Csv -Path .\practice\output\file-list.csv -NoTypeInformation -Encoding utf8BOM
```
**変えるところ：** 保存するファイルの名前を、`file-list.csv` から `shared-files.csv` に変えてから実行してください。

※ 3行に分かれていますが、1回の入力として続けて打ちます。行の最後の `|` は「次の行に続く」という意味にもなります。
※ `utf8BOM` は、Excelで日本語が文字化けしないようにする指定です（PowerShell 7用）。

## 完了の条件
`practice\output\shared-files.csv` ができていて、Excelで開くと9件の行が並んでいること。
