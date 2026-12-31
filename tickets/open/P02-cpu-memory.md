# P02 CPUとメモリも1行にまとめたい（成果物：PC情報の棚卸し 2/5）

- 依頼者：小川さん（総務）
- 分野：B（成果物）
- 種類：作る依頼
- 段階：0
- 目安：20分
- 覚えること：`[PSCustomObject]`（自分で項目を決めて1行の表を作る）、`[math]::Round`（四捨五入）、`1GB`（ギガバイトの単位）
- 前に覚えたこと：`Get-CimInstance`、変数

## 依頼内容
OSが分かって助かりました！ ついでに、CPUとメモリの量も同じ表で見られると、入れ替えの判断がしやすいです。

## 打ち込むコード
```powershell
$os  = Get-CimInstance -ClassName Win32_OperatingSystem
$cs  = Get-CimInstance -ClassName Win32_ComputerSystem
$cpu = Get-CimInstance -ClassName Win32_Processor | Select-Object -First 1

[PSCustomObject]@{
    OS       = $os.Caption
    Version  = $os.Version
    CPU      = $cpu.Name
    MemoryGB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
}
```
※ 貼り付けずに、1行ずつ自分で打ってください。長い名前は `Tab` キーで続きを入れられます。

## 力をつける仕上げ（5分）
1. 見本を閉じて、同じ動きをするコードをもう一度書く。詰まったら「ヒント」と送ってよい。
2. 次の質問に、自分の言葉で1行だけ答える：**なぜ `1GB` で割っている？**

## 完了の条件
OS・Version・CPU・MemoryGB の4項目が、1行の表として表示されること。
