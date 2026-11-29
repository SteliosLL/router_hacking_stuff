param(
    [string]$PortName = "COM20",
    [int]$BaudRate = 115200,
    [string]$LogFile = "j:\tg788v2\com20_log_1.txt"
)

$port = New-Object System.IO.Ports.SerialPort $PortName, $BaudRate, ([System.IO.Ports.Parity]::None), 8, ([System.IO.Ports.StopBits]::One)
$port.Handshake = [System.IO.Ports.Handshake]::None
$port.ReadTimeout = 200

try {
    $port.Open()
    Write-Output "READY: Listening on $PortName at $BaudRate baud -> $LogFile"
    $encoding = [System.Text.Encoding]::ASCII
    $buffer = New-Object byte[] 4096

    while ($true) {
        if ($port.BytesToRead -gt 0) {
            $count = $port.Read($buffer, 0, [Math]::Min($port.BytesToRead, $buffer.Length))
            if ($count -gt 0) {
                $text = $encoding.GetString($buffer, 0, $count)
                [System.IO.File]::AppendAllText($LogFile, $text)
                [Console]::Write($text)
            }
        } else {
            Start-Sleep -Milliseconds 50
        }
    }
} finally {
    if ($port.IsOpen) {
        $port.Close()
    }
    $port.Dispose()
}
