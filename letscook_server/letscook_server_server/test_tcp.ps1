$tcpClient = New-Object System.Net.Sockets.TcpClient
try {
    $tcpClient.Connect("localhost", 8090)
    Write-Host "✅ TCP connection successful!"
    $tcpClient.Close()
} catch {
    Write-Host "❌ TCP connection failed: $_"
}