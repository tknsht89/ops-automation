# 0006 このパソコンの性能を知りたい

- 依頼者：小川さん（総務）
- 分野：B
- 種類：作る依頼
- 段階：0
- 目安：10分
- 覚えること：`Get-ComputerInfo`（パソコンの基本情報を調べる）
- 前に覚えたこと：`|`、`Select-Object`

## 依頼内容
備品の一覧に、パソコンの性能も書いておきたいんです。でも、どこを見ればいいのか分からなくて……。Windowsの種類と、メモリの大きさあたりを調べてもらえますか？

## 打ち込むコード
```powershell
Get-ComputerInfo | Select-Object OsName, CsNumberOfLogicalProcessors, CsTotalPhysicalMemory
```

※ 結果が出るまで、数秒かかることがあります。
※ `CsNumberOfLogicalProcessors` は、CPU（計算をする部品）が同時に進められる作業の数です。
※ `CsTotalPhysicalMemory` は、メモリ（作業机の広さ）の大きさです。単位はバイトなので、とても大きな数字になります。
※ 情報を読むだけの命令です。PCの設定は変わりません。PC名は表示されません。

## 完了の条件
Windowsの名前と、数字が2つ表示されること。
