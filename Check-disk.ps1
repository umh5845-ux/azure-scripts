param(
    [int]$limit =20 
)
$disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

foreach ($disk in $disks) {
    $free = [math]::Round(($disk.FreeSpace / $disk.Size ) * 100)
    $freeGB = [math]::Round($disk.FreeSpace / 1GB, 2)

   

    if($free -lt $limit) {
        Write-Host "$($disk.DeviceID) LOW - $free% free ($freeGB GB)"
    }
    else {
        Write-Host "$($disk.DeviceID) OK - $free% free ($freeGB GB)"
    }
}