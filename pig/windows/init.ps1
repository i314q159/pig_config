# Install PiG into %USERPROFILE%\bin\pig (i.e. ~/bin/pig) and add it to the user PATH.
$env:PIG_INSTALL_DIR = Join-Path $HOME 'bin\pig'

# Route all downloads (the installer script itself and the release archive) through a local proxy.
$env:HTTP_PROXY = 'http://127.0.0.1:12334'
$env:HTTPS_PROXY = 'http://127.0.0.1:12334'
$webProxy = New-Object System.Net.WebProxy('http://127.0.0.1:12334')
$webProxy.BypassProxyOnLocal = $true
[System.Net.WebRequest]::DefaultWebProxy = $webProxy

irm https://pi-in-go.dev/install.ps1 | iex
