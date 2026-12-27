# TQMS local server: serves the platform folder on http://localhost:8765 so the browser can save the sign-in password.
# Uses only built-in .NET (no install, no admin rights). Listens on 127.0.0.1 only (not reachable from other computers).
param([int]$Port = 8765)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$url = "http://localhost:$Port/index.html"
$Host.UI.RawUI.WindowTitle = "TQMS - $url  (close this window to stop)"
# already running? just open the browser
try { $c = New-Object System.Net.Sockets.TcpClient; $c.Connect('127.0.0.1', $Port); $c.Close(); Start-Process $url; exit } catch { }
$types = @{ '.html'='text/html; charset=utf-8'; '.htm'='text/html; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.json'='application/json'; '.png'='image/png'; '.jpg'='image/jpeg'; '.jpeg'='image/jpeg'; '.webp'='image/webp'; '.svg'='image/svg+xml'; '.ico'='image/x-icon'; '.mp3'='audio/mpeg'; '.wav'='audio/wav'; '.mp4'='video/mp4'; '.pdf'='application/pdf'; '.txt'='text/plain; charset=utf-8'; '.md'='text/plain; charset=utf-8'; '.woff2'='font/woff2' }
$listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $Port)
$listener.Start()
Write-Host "TQMS is running at $url"
Write-Host "Keep this window open while you use the platform. Close it to stop."
Start-Process $url
while ($true) {
  $client = $listener.AcceptTcpClient()
  try {
    $client.ReceiveTimeout = 5000
    $stream = $client.GetStream()
    $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::ASCII, $false, 8192, $true)
    $line = $reader.ReadLine()
    while ($true) { $h = $reader.ReadLine(); if ($h -eq $null -or $h -eq '') { break } }
    if (-not $line) { $client.Close(); continue }
    $parts = $line.Split(' ')
    $method = $parts[0]; $path = $parts[1].Split('?')[0]
    $rel = [System.Uri]::UnescapeDataString($path).TrimStart('/')
    if ($rel -eq '') { $rel = 'index.html' }
    $full = [System.IO.Path]::GetFullPath((Join-Path $root $rel))
    $status = '200 OK'; $body = $null; $type = 'application/octet-stream'
    if (-not $full.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $full -PathType Leaf)) {
      $status = '404 Not Found'; $body = [System.Text.Encoding]::UTF8.GetBytes('Not found'); $type = 'text/plain'
    } else {
      $body = [System.IO.File]::ReadAllBytes($full)
      $ext = [System.IO.Path]::GetExtension($full).ToLower(); if ($types.ContainsKey($ext)) { $type = $types[$ext] }
    }
    $head = "HTTP/1.1 $status`r`nContent-Type: $type`r`nContent-Length: $($body.Length)`r`nCache-Control: no-cache`r`nConnection: close`r`n`r`n"
    $hb = [System.Text.Encoding]::ASCII.GetBytes($head)
    $client.SendTimeout = 60000
    $stream.Write($hb, 0, $hb.Length)
    if ($method -ne 'HEAD') {
      # send in 64 KB chunks (a large app.html used to arrive cut off)
      $off = 0; $chunk = 65536
      while ($off -lt $body.Length) { $n = [Math]::Min($chunk, $body.Length - $off); $stream.Write($body, $off, $n); $off += $n }
    }
    $stream.Flush()
    # close gracefully: stop sending, then wait until the browser has read everything and closed its side
    try {
      $client.Client.Shutdown([System.Net.Sockets.SocketShutdown]::Send)
      $client.Client.ReceiveTimeout = 3000
      $buf = New-Object byte[] 4096
      while ($client.Client.Receive($buf) -gt 0) { }
    } catch { }
  } catch { } finally { $client.Close() }
}
