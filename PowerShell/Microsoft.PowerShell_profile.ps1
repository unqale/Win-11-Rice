# >>> FastFetch Studio :: fastfetch on shell start >>>
if (-not $env:FASTFETCH_STUDIO_DISABLE) {
    & {
        $ffLauncher = Join-Path $env:USERPROFILE '.config\fastfetch\fastfetch-random.ps1'
        if (Test-Path -LiteralPath $ffLauncher) {
            & $ffLauncher
        } elseif (Get-Command fastfetch.exe -ErrorAction SilentlyContinue) {
            fastfetch.exe
        }
    }
}
# <<< FastFetch Studio :: fastfetch on shell start <<<
