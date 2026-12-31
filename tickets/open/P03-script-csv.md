# P03 スクリプトにして、表に保存したい（成果物：PC情報の棚卸し 3/5）

- 依頼者：森さん（経理・財務）
- 分野：B（成果物）
- 種類：作る依頼
- 段階：1
- 目安：30分（2日に分けてよい。手順6までで一区切り）
- 覚えること：スクリプトファイル（`.ps1`）に保存して実行する、`Get-Date`（今日の日付）
- 前に覚えたこと：`[PSCustomObject]`、`Export-Csv`（依頼0004で覚える。0004を終えてから取り組む）

## 依頼内容
小川さんから聞きました。PCの入れ替え費用を見積もりたいので、Cドライブの空き容量と、調べた日付も入れて、Excelで開ける形で残していただけますか。

## 進め方
1. VS Codeで `portfolio/pc-inventory/Get-PcInventory.ps1` という新しいファイルを作ります。
2. P02のコードを、できるだけ見本を見ないで書きます。
3. `$cs` の行の下に、次の1行を足します。
```powershell
$disk = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"
```
4. 表の項目に、次の2行を足します（`MemoryGB` の行の下）。
```powershell
    DiskFreeGB  = [math]::Round($disk.FreeSpace / 1GB, 1)
    CheckedDate = Get-Date -Format 'yyyy-MM-dd'
```
5. 表を作っている `[PSCustomObject]@{ … }` の最後の `}` の後ろに、次を足して保存します。
```powershell
 | Export-Csv -Path .\practice\output\pc-inventory.csv -NoTypeInformation -Encoding utf8BOM
```
6. ターミナルで `.\portfolio\pc-inventory\Get-PcInventory.ps1` を実行します。「スクリプトの実行が無効」というエラーが出たら、依頼0005の「進め方」の※にあるコマンドを1回だけ実行します。
7. **自分で1項目足します。** 例：PCのメーカー名、型番。ターミナルで `Get-CimInstance -ClassName Win32_ComputerSystem | Select-Object *` を実行すると、取り出せる項目の名前を一覧にできます。1つ選び、表に足してください。答えのコードは見せません。困ったら「ヒント」と送ってください。
   ※ この一覧にはPC名やユーザー名も出ます。それらは選ばず、一覧をチャットや記録に貼らないでください。

## 力をつける仕上げ（5分）
1. 見本を閉じて、同じ動きをするコードをもう一度書く。詰まったら「ヒント」と送ってよい。
2. 次の質問に、自分の言葉で1行だけ答える：**自分で選んだ項目は、PCの入れ替えを考えるとき、なぜ役に立つ？**

## 完了の条件
`practice\output\` にCSVができていて、Excelで開くと7項目（見本の6項目＋自分で足した1項目）が1行並んでいること。
※ `practice/output/` は公開されない場所なので、自分のPCの情報が外に出ることはありません。
