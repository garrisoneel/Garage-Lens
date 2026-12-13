param()
$ErrorActionPreference='Stop'
Push-Location -LiteralPath $PSScriptRoot
try{
 & .\source\build.cmd
 if($LASTEXITCODE){throw 'Plugin build failed'}
 $root=Join-Path $PSScriptRoot 'packages\garage_lens'
 $asi=Join-Path $root 'plugins\GarageLens.asi'
 if(-not (Test-Path -LiteralPath $asi -PathType Leaf)){throw "Missing $asi"}
 $manifest=Get-Content -LiteralPath (Join-Path $root 'vise.mod.json') -Raw | ConvertFrom-Json
 $version=$manifest.version
 if($version -notmatch '^\d+\.\d+\.\d+$'){throw "Invalid version '$version'"}
 $dist=Join-Path $PSScriptRoot 'dist'
 New-Item -ItemType Directory -Force $dist | Out-Null
 $zip=Join-Path $dist "Garage-Lens-$version.zip"
 if(Test-Path -LiteralPath $zip){Remove-Item -LiteralPath $zip -Force}
 Add-Type -AssemblyName System.IO.Compression
 Add-Type -AssemblyName System.IO.Compression.FileSystem
 $stream=[IO.File]::Open($zip,[IO.FileMode]::CreateNew)
 $archive=[IO.Compression.ZipArchive]::new($stream,[IO.Compression.ZipArchiveMode]::Create)
 try{
  $cache=Join-Path $root 'data\images'
  $files=Get-ChildItem -LiteralPath $root -Recurse -File |
   Where-Object{$_.FullName -notlike ($cache+'\*')} |
   Sort-Object FullName
  $portraits=@($files | Where-Object{$_.FullName -like (Join-Path $root 'data\portraits\*.png')}).Count
  if($portraits -ne 194){throw "Expected 194 portraits, found $portraits"}
  foreach($file in $files){
   $relative=$file.FullName.Substring($root.Length+1).Replace('\','/')
   $entry='garage_lens/'+$relative
   [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$file.FullName,$entry,[IO.Compression.CompressionLevel]::Optimal) | Out-Null
  }
 }finally{$archive.Dispose();$stream.Dispose()}
 $check=[IO.Compression.ZipFile]::OpenRead($zip)
 try{
  if($check.Entries.Count -ne 202){throw "Expected 202 ZIP entries, found $($check.Entries.Count)"}
 }finally{$check.Dispose()}
 Write-Host "Wrote $zip"
}finally{Pop-Location}
