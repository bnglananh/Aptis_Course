# ==============================================================================
# Aptis Study — Mo duong ham HTTPS cong khai qua Cloudflare Tunnel (Mien phi)
# Khong can cai dat them phan mem (chay truc tiep bang Docker san co)
# ==============================================================================

$ErrorActionPreference = "Stop"

Write-Host "1. Kiem tra va khoi dong cac container Aptis Study..." -ForegroundColor Cyan
docker compose up -d

# Lay ten mang Docker cua container aptis-frontend
$networkName = (docker inspect aptis-frontend --format '{{range $k, $v := .NetworkSettings.Networks}}{{$k}}{{end}}').Trim()
if (-not $networkName) {
    Write-Error "Khong tim thay mang Docker cua container aptis-frontend."
    exit 1
}

Write-Host "2. Dang mo Cloudflare Tunnel (HTTPS) toi http://frontend:80 tren mang [$networkName]..." -ForegroundColor Cyan
Write-Host "   -> Cho khoang 5-10 giay, copy duong link https://....trycloudflare.com gui cho nhom 6 ban!" -ForegroundColor Yellow
Write-Host "   -> Nhan Ctrl+C khi muon dong duong ham." -ForegroundColor Gray
Write-Host ""

docker run --rm --name aptis-tunnel --network $networkName cloudflare/cloudflared:latest tunnel --no-autoupdate --url http://frontend:80
