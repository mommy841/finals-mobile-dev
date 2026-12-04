$sdk = "$env:LOCALAPPDATA\Android\Sdk"

# Kung walang bukas na emulator, i-launch
$devices = & "$sdk\platform-tools\adb.exe" devices
if ($devices -notmatch "emulator-\d+\s+device") {
    Write-Host "Opening the emulator..."
    Start-Process "$sdk\emulator\emulator.exe" -ArgumentList "-avd Pixel_7 -no-snapshot-load"

    Write-Host "Waiting for android to boot (2-5 minuto)..."
    & "$sdk\platform-tools\adb.exe" wait-for-device
    do {
        Start-Sleep -Seconds 5
        $boot = & "$sdk\platform-tools\adb.exe" shell getprop sys.boot_completed 2>$null
    } while ($boot -notmatch "1")
}

Write-Host "Tumatakbo na ang app..."
flutter run -d emulator-5554