$ErrorActionPreference = 'Stop'

$encoding = [Text.Encoding]::UTF8
$headerBytes = $encoding.GetBytes("id,name" + [Environment]::NewLine)
$samples = @(
    @{ Name = '无 BOM'; Bytes = $headerBytes; RawMatches = $true }
    @{ Name = '有 BOM'; Bytes = [byte[]]($encoding.GetPreamble() + $headerBytes); RawMatches = $false }
)

foreach ($sample in $samples) {
    $rawField = $encoding.GetString($sample.Bytes).Split(',')[0]
    $rawMatches = [string]::Equals($rawField, 'id', [StringComparison]::Ordinal)

    $stream = [IO.MemoryStream]::new($sample.Bytes)
    $reader = [IO.StreamReader]::new($stream, $encoding, $true)
    try {
        $detectedField = $reader.ReadLine().Split(',')[0]
    } finally {
        $reader.Dispose()
    }

    $detectedMatches = [string]::Equals($detectedField, 'id', [StringComparison]::Ordinal)
    if ($rawMatches -ne $sample.RawMatches -or -not $detectedMatches) {
        throw "样本 $($sample.Name) 的首字段比较结果不符合预期。"
    }

    [pscustomobject]@{
        样本 = $sample.Name
        直接解码 = $rawMatches
        探测BOM = $detectedMatches
    }
}

