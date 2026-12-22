# Installs the c3ls language server into %USERPROFILE%\.c3, which the c3c
# installer puts on PATH.
$ErrorActionPreference = 'Stop'

$Version = '1.4.18'
$Repo = 'https://github.com/c3lang/c3ls'

$arch = switch -Wildcard ($env:PROCESSOR_ARCHITECTURE) {
	'ARM64' { 'aarch64' }
	'AMD64' { 'x86_64' }
	default {
		Write-Error "c3ls: unsupported architecture $env:PROCESSOR_ARCHITECTURE. Build it from source instead: $Repo"
		exit 1
	}
}

$target = if ($env:C3LS_INSTALL_DIR) { $env:C3LS_INSTALL_DIR } else { Join-Path $env:USERPROFILE '.c3' }
New-Item -ItemType Directory -Force -Path $target | Out-Null

$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("c3ls-" + [System.Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null

$url = "$Repo/releases/download/v$Version/c3ls-windows-$arch.zip"
Write-Host "Downloading c3ls $Version for windows-$arch..."
$zip = Join-Path $tmp 'c3ls.zip'

try {
	Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
	Expand-Archive -Path $zip -DestinationPath $tmp -Force
	$binary = Join-Path $tmp 'c3ls.exe'
	if (-not (Test-Path $binary)) { throw 'the archive did not contain c3ls.exe' }
	Copy-Item $binary (Join-Path $target 'c3ls.exe') -Force
}
catch {
	$c3c = Get-Command c3c -ErrorAction SilentlyContinue
	if ($c3c -and (Get-Command git -ErrorAction SilentlyContinue)) {
		Write-Host 'Download failed, building c3ls from source with c3c...'
		git clone --depth 1 $Repo (Join-Path $tmp 'c3ls-src')
		Push-Location (Join-Path $tmp 'c3ls-src')
		try { c3c build -O2 } finally { Pop-Location }
		Copy-Item (Join-Path $tmp 'c3ls-src\build\c3ls.exe') (Join-Path $target 'c3ls.exe') -Force
	}
	else {
		Write-Error "c3ls: download failed. Install it from $Repo, or install c3c and git to build it here."
		exit 1
	}
}
finally {
	Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}

Write-Host "c3ls $Version installed to $target\c3ls.exe"
if ($env:PATH -split ';' -notcontains $target) {
	Write-Host "Add $target to PATH, then restart Winc to use the language server."
}
else {
	Write-Host 'The folder is on PATH. Restart Winc to use the language server.'
}
