# --- Configuración del Entorno ---
$Host.UI.RawUI.WindowTitle = "SS TOOL | Made by Orbdiff"
[console]::InputEncoding = [System.Text.Encoding]::UTF8
[console]::OutputEncoding = [System.Text.Encoding]::UTF8
Clear-Host

# --- Alerta Inicial (Pop-up) ---
Add-Type -AssemblyName System.Windows.Forms
$msg = "¡ADVERTENCIA IMPORTANTE!`n`nPara que las herramientas funcionen correctamente y no sean bloqueadas, DEBES tener el antivirus desactivado.`n`n¿Deseas continuar?"
$title = "SS TOOL - Orbdiff"
$choices = [System.Windows.Forms.MessageBoxButtons]::YesNo
$icon = [System.Windows.Forms.MessageBoxIcon]::Warning

$result = [System.Windows.Forms.MessageBox]::Show($msg, $title, $choices, $icon)

if ($result -eq "No") {
    Write-Host "`n  Abortando por seguridad... activa el antivirus si lo deseas." -ForegroundColor Yellow
    Start-Sleep -Seconds 2
    exit
}

# --- Colores Morado Glow ---
$e = [char]27
$c_purple  = "$e[38;5;129m"  
$c_glow    = "$e[38;5;141m"  
$c_dark    = "$e[38;5;93m"   
$c_white   = "$e[37m"
$c_gray    = "$e[38;5;242m"
$c_success = "$e[38;5;48m"   
$c_warn    = "$e[38;5;208m"  # Naranja para advertencia
$reset     = "$e[0m"

# --- Banner Grande ---
$banner = @"
$c_purple  ███████  ███████     ████████  ██████   ██████  ██      
$c_purple  ██       ██             ██    ██    ██ ██    ██ ██      
$c_purple  ███████  ███████        ██    ██    ██ ██    ██ ██      
$c_purple       ██       ██        ██    ██    ██ ██    ██ ██      
$c_purple  ███████  ███████        ██     ██████   ██████  ███████ 
$c_glow             > MADE BY ORBDIFF < $reset
"@

function Show-Header {
    Clear-Host
    Write-Host $banner
    Write-Host "$c_dark ───────────────────────────────────────────────────────────── $reset"
    Write-Host "  $c_warn [!] AVISO: Asegúrate de tener el antivirus OFF para evitar fallos.$reset"
    Write-Host "$c_dark ───────────────────────────────────────────────────────────── $reset"
}

# --- Configuración de Archivos ---
$folderPath = Join-Path $home "Desktop\SSTool_Orbdiff"
if (!(Test-Path $folderPath)) { New-Item -Path $folderPath -ItemType Directory | Out-Null }

$tools = @(
    @{ Name = "Prefetchview++"; URL = "https://github.com/wluz1/Prefetchview-/raw/refs/heads/main/Prefetchview++.exe" },
    @{ Name = "BamReveal";      URL = "https://github.com/Orbdiff/BAMReveal/releases/download/v1.2.5/BAMReveal.exe" },
    @{ Name = "Fileless";       URL = "https://github.com/Orbdiff/Fileless/releases/download/v1.2/Fileless.exe" }
)

# --- Menú ---
Show-Header
Write-Host "  $c_glow [1] $c_white Iniciar Descarga de Herramientas$reset"
Write-Host "  $c_glow [2] $c_white Abrir Carpeta en Escritorio$reset"
Write-Host "  $c_glow [3] $c_white Salir$reset"
Write-Host ""
$choice = Read-Host "  $c_purple ❱ $reset"

if ($choice -eq "1") {
    Show-Header
    Write-Host "  $c_glow [!] status :$c_white Conectando con GitHub...$reset`n"
    
    foreach ($tool in $tools) {
        $dest = Join-Path $folderPath "$($tool.Name).exe"
        Write-Host "  $c_purple 📥 $c_white $($tool.Name)...$reset" -NoNewline
        
        try {
            $wc = New-Object System.Net.WebClient
            $wc.DownloadFile($tool.URL, $dest)
            Write-Host " $c_success[ OK ]$reset"
        } catch {
            Write-Host " $e[31m[ ERROR ]$reset"
        }
    }
    
    Write-Host "`n  $c_glow 💜 ¡Proceso terminado satisfactoriamente!$reset"
    Start-Sleep -Seconds 2
    explorer $folderPath
}
elseif ($choice -eq "2") { explorer $folderPath }
else { exit }

Write-Host "`n  $c_gray Presiona cualquier tecla para cerrar...$reset"
$null = [Console]::ReadKey()