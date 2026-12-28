Get-ChildItem C:\Users\usman -Recurse -File -Force -ErrorAction SilentlyContinue |
 Sort-Object Length -Descending |
 Select-Object -First 20 @{n='GB';e={[math]::Round($_.Length/1GB,2)}}, FullName |
 Format-Table -Wrap