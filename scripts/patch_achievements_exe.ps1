param(
  [string]$ExePath = '',
  [switch]$Restore
)
$ErrorActionPreference = 'Stop'

function Find-Hm2Exe {
  $candidates = New-Object System.Collections.Generic.List[string]
  foreach ($regPath in @('HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam')) {
    $prop = Get-ItemProperty -Path $regPath -ErrorAction SilentlyContinue
    if ($prop) {
      foreach ($k in @('SteamPath', 'InstallPath')) {
        $sp = $prop.$k
        if ($sp) {
          $sp = $sp -replace '/', '\'
          $candidates.Add((Join-Path $sp 'steamapps\common\Hotline Miami 2\HotlineMiami2.exe'))
          $vdf = Join-Path $sp 'steamapps\libraryfolders.vdf'
          if (Test-Path -LiteralPath $vdf) {
            $txt = Get-Content -LiteralPath $vdf -Raw -Encoding UTF8
            foreach ($m in [regex]::Matches($txt, '"path"\s+"([^"]+)"')) {
              $lib = $m.Groups[1].Value -replace '\\\\', '\'
              $candidates.Add((Join-Path $lib 'steamapps\common\Hotline Miami 2\HotlineMiami2.exe'))
            }
          }
        }
      }
    }
  }
  foreach ($drv in @('C','D','E','F','G')) {
    $candidates.Add("${drv}:\SteamLibrary\steamapps\common\Hotline Miami 2\HotlineMiami2.exe")
    $candidates.Add("${drv}:\steam\steamapps\common\Hotline Miami 2\HotlineMiami2.exe")
    $candidates.Add("${drv}:\Program Files (x86)\Steam\steamapps\common\Hotline Miami 2\HotlineMiami2.exe")
  }
  foreach ($c in ($candidates | Select-Object -Unique)) {
    if (Test-Path -LiteralPath $c) { return $c }
  }
  return ''
}

if ([string]::IsNullOrWhiteSpace($ExePath)) {
  $ExePath = Find-Hm2Exe
}
if ([string]::IsNullOrWhiteSpace($ExePath) -or -not (Test-Path -LiteralPath $ExePath)) {
  throw '未自动找到 HotlineMiami2.exe，请传入 -ExePath 指定游戏主程序路径。'
}

$bakPath = $ExePath + '.orig.bak'

if ($Restore) {
  if (Test-Path -LiteralPath $bakPath) {
    Copy-Item -LiteralPath $bakPath -Destination $ExePath -Force
    Remove-Item -LiteralPath $bakPath -Force
    Write-Host "[已还原] 已恢复原版 $ExePath" -ForegroundColor Green
  } else {
    Write-Host "[提示] 未找到备份文件 $bakPath，无需还原。" -ForegroundColor Yellow
  }
  exit 0
}

$pairs = @(
  @{ en = 'Unlock all achievements'; zh = '解锁全部成就' },
  @{ en = 'Finish the game'; zh = '通关游戏' },
  @{ en = 'Finish the game on hard mode'; zh = '困难模式下通关游戏' },
  @{ en = 'Get A+ on all levels on normal'; zh = '普通模式全关卡获A+' },
  @{ en = "They won't reach the Nuclear Throne"; zh = '他们到不了废土核子王座' },
  @{ en = 'Unlock all the Fans'; zh = '解锁全部粉丝' },
  @{ en = 'Unlock all weapons for the Soldier'; zh = '解锁士兵的全部武器' },
  @{ en = 'Unlock all snake masks'; zh = '解锁所有蛇面具' },
  @{ en = "Unlock all of the Son's techniques"; zh = '解锁儿子的全部流派' },
  @{ en = 'Clear a level with each Fan'; zh = '每位粉丝各通关一次' },
  @{ en = "Clear a level with each of the Son's techniques"; zh = '使用儿子的每种流派各通关一次' },
  @{ en = 'Clear a level with each snake mask'; zh = '每个蛇面具各通关一次' },
  @{ en = "Clear all of the Writer's levels without killing"; zh = '不杀一人通关作家的全部关卡' },
  @{ en = 'Get the big picture ('; zh = '拼出完整真相 (' },
  @{ en = 'Use every weapon in the game at least once ('; zh = '使用过游戏中每种武器至少一次 (' },
  @{ en = 'Destroy 100 electronic devices ('; zh = '破坏100台电子设备 (' },
  @{ en = 'Die 1000 times ('; zh = '死亡1000次 (' },
  @{ en = 'Kill 50,000 enemies ('; zh = '击杀50000敌人 (' },
  @{ en = 'Shoot two enemies during a chainsaw finish'; zh = '电锯处决过程中射杀两名敌人' },
  @{ en = 'Do as the Director says!'; zh = '乖乖听导演的话！' },
  @{ en = 'Clear the 1st floor of NO MERCY with the silencer'; zh = '用消音枪清空NO MERCY首层' },
  @{ en = 'Finish SUBWAY without the Gangleader seeing you'; zh = '不被帮派头目发现通关SUBWAY' },
  @{ en = 'Finish HOMICIDE without using guns'; zh = '不用枪械通关HOMICIDE' },
  @{ en = 'Unlock THE ABYSS'; zh = '解锁THE ABYSS' },
  @{ en = 'Meet up with the Biker'; zh = '与摩托手会面' },
  @{ en = 'Perform a 5x combo'; zh = '达成5连击' },
  @{ en = 'Perform a 10x combo'; zh = '达成10连击' },
  @{ en = 'Perform a 15x combo'; zh = '达成15连击' },
  @{ en = 'Perform a 20x combo'; zh = '达成20连击' }
)

if (-not (Test-Path -LiteralPath $bakPath)) {
  Copy-Item -LiteralPath $ExePath -Destination $bakPath -Force
  Write-Host "[备份] 已自动备份原版程序 -> $bakPath" -ForegroundColor Cyan
}

[byte[]]$data = [System.IO.File]::ReadAllBytes($bakPath)
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Find-ExactCString([byte[]]$hay, [byte[]]$needle, [int]$startIdx, [int]$endIdx) {
  $nLen = $needle.Length
  for ($i = $startIdx; $i -le ($endIdx - $nLen - 1); $i++) {
    if ($i -gt 0 -and $hay[$i - 1] -ne 0) { continue }
    $match = $true
    for ($j = 0; $j -lt $nLen; $j++) {
      if ($hay[$i + $j] -ne $needle[$j]) { $match = $false; break }
    }
    if ($match -and $hay[$i + $nLen] -eq 0) { return $i }
  }
  return -1
}

$anchorBytes = $utf8.GetBytes('Unlock all achievements')
$anchorPos = Find-ExactCString $data $anchorBytes 0 $data.Length
if ($anchorPos -lt 0) {
  throw '未在 HotlineMiami2.exe 中定位到成就字符串块，游戏版本可能不匹配（未作任何修改）。'
}

$blockStart = $anchorPos
$blockEnd = [Math]::Min($data.Length, $anchorPos + 2048)
$patched = 0

foreach ($p in $pairs) {
  $enBytes = $utf8.GetBytes($p.en)
  $zhBytes = $utf8.GetBytes($p.zh)
  if ($zhBytes.Length -gt $enBytes.Length) {
    throw "译文字节超长: $($p.zh) ($($zhBytes.Length) > $($enBytes.Length))"
  }
  $pos = Find-ExactCString $data $enBytes $blockStart $blockEnd
  if ($pos -lt 0) {
    throw "未找到原英文成就条目: $($p.en)（未作任何修改）"
  }
  for ($k = 0; $k -lt $enBytes.Length; $k++) {
    $data[$pos + $k] = if ($k -lt $zhBytes.Length) { $zhBytes[$k] } else { [byte]0 }
  }
  $patched++
}

[System.IO.File]::WriteAllBytes($ExePath, $data)
Write-Host "[成功] 已原地汉化全部 $patched / $($pairs.Count) 条成就达成要求（保留原版英文成就名称，文件大小完全不变）。" -ForegroundColor Green
