# Installs the OFFLINE Persian voice (Piper) for EZEE PORTAL.
# Needs the internet once (about 80 MB). After that, Persian answers are spoken fully offline on this PC.
# Usage:  cd "C:\EZEE PORTAL" ; powershell -ExecutionPolicy Bypass -File .\install_piper_fa.ps1
# Optional: -Voice amir   (another Persian voice name from the Piper voices list; default: gyro)
param(
  [string]$Voice = "gyro",
  [string]$Quality = "medium"
)
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$h = @{ "X-EZEE-Client" = "portal" }
$api = "http://127.0.0.1:8765/api/v1/voice"

$piperZipUrl = "https://github.com/rhasspy/piper/releases/download/2023.11.14-2/piper_windows_amd64.zip"
$voiceName = "fa_IR-$Voice-$Quality"
$voiceUrl = "https://huggingface.co/rhasspy/piper-voices/resolve/main/fa/fa_IR/$Voice/$Quality/$voiceName"

# 1. Where must the files go? Ask the running portal (it knows its data folder); else compute the same default.
$folder = $null
try { $folder = (Invoke-RestMethod -Headers $h "$api/piper").folder } catch { }
if (-not $folder) {
  if ($env:EZEE_PIPER_DIR) { $folder = $env:EZEE_PIPER_DIR }
  else {
    $data = $env:EZEE_DATA_DIR
    if (-not $data) { if (Test-Path "D:\") { $data = "D:\EZEE PORTAL DATA" } else { $data = Join-Path $env:LOCALAPPDATA "EZEE PORTAL DATA" } }
    $folder = Join-Path $data "piper"
  }
  Write-Host "The portal did not answer (is it running with the fix3 code?). Using the default folder."
}
Write-Host "Piper folder: $folder"
New-Item -ItemType Directory -Force -Path $folder | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $folder "voices") | Out-Null

function Get-File($url, $dest) {
  Write-Host "Downloading $url"
  try { Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $dest }
  catch { throw "Download failed: $url`n$($_.Exception.Message)`nDownload it by hand in a browser and put it in: $dest" }
}

# 2. The Piper program
$exe = Get-ChildItem -Path $folder -Filter "piper.exe" -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object -First 1
if ($exe) { Write-Host "piper.exe already there: $($exe.FullName)" }
else {
  $zip = Join-Path $env:TEMP "piper_windows_amd64.zip"
  Get-File $piperZipUrl $zip
  Expand-Archive -Path $zip -DestinationPath $folder -Force
  Remove-Item $zip -ErrorAction SilentlyContinue
}

# 3. The Persian voice (model + its config)
foreach ($ext in @(".onnx", ".onnx.json")) {
  $dest = Join-Path (Join-Path $folder "voices") ($voiceName + $ext)
  if ((Test-Path $dest) -and ((Get-Item $dest).Length -gt 0)) { Write-Host "Already there: $dest" }
  else { Get-File ($voiceUrl + $ext) $dest }
}

# 4. Check through the portal and play a test sentence
try {
  $info = Invoke-RestMethod -Headers $h "$api/piper"
  Write-Host ("Portal sees: available=" + $info.available + " reason=" + $info.reason + " voice=" + $info.voice)
  $wav = Join-Path $env:TEMP "ezee_piper_test.wav"
  $body = [Text.Encoding]::UTF8.GetBytes('{"text":"سلام، این یک آزمایش صدای فارسی است.","language":"fa"}')
  Invoke-WebRequest -UseBasicParsing -Method Post -Headers $h -Uri "$api/tts/synthesize" -ContentType "application/json" -Body $body -OutFile $wav
  Write-Host ("Test audio size: " + (Get-Item $wav).Length + " bytes. Playing...")
  (New-Object Media.SoundPlayer $wav).PlaySync()
  Remove-Item $wav -ErrorAction SilentlyContinue
  Write-Host "DONE. Persian answers will now be spoken by the offline voice."
} catch {
  Write-Host "Files are installed, but the test through the portal failed:"
  if ($_.ErrorDetails.Message) { Write-Host $_.ErrorDetails.Message } else { Write-Host $_.Exception.Message }
  Write-Host "Restart the portal backend and run this script again."
}
