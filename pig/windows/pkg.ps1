foreach ($line in Get-Content (Join-Path $PSScriptRoot '..\pkg.txt')) {
    $pkg = $line.Trim()
    if ($pkg -and $pkg -notlike '#*') { pig install $pkg }
}
