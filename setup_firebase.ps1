# Script de Configuração Firebase para Lista de Compras App
# Execute este script no PowerShell com privilégios de administrador

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  Firebase Setup Script" -ForegroundColor Cyan
Write-Host "  Lista de Compras App" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Verificar se Node.js está instalado
Write-Host "[1/6] Verificando Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js instalado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js não encontrado!" -ForegroundColor Red
    Write-Host "   Por favor, instale Node.js de: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "   Depois execute este script novamente." -ForegroundColor Yellow
    exit 1
}

# Verificar se Flutter está instalado
Write-Host ""
Write-Host "[2/6] Verificando Flutter..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version | Select-String "Flutter" | Select-Object -First 1
    Write-Host "✓ Flutter instalado: $flutterVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Flutter não encontrado!" -ForegroundColor Red
    Write-Host "   Por favor, instale Flutter de: https://flutter.dev/" -ForegroundColor Yellow
    exit 1
}

# Instalar Firebase CLI
Write-Host ""
Write-Host "[3/6] Instalando Firebase CLI..." -ForegroundColor Yellow
Write-Host "   Isso pode levar alguns minutos..." -ForegroundColor Gray
try {
    npm install -g firebase-tools
    Write-Host "✓ Firebase CLI instalado com sucesso!" -ForegroundColor Green
} catch {
    Write-Host "✗ Erro ao instalar Firebase CLI" -ForegroundColor Red
    Write-Host "   Detalhes: $_" -ForegroundColor Red
}

# Instalar FlutterFire CLI
Write-Host ""
Write-Host "[4/6] Instalando FlutterFire CLI..." -ForegroundColor Yellow
try {
    dart pub global activate flutterfire_cli
    Write-Host "✓ FlutterFire CLI instalado com sucesso!" -ForegroundColor Green
} catch {
    Write-Host "✗ Erro ao instalar FlutterFire CLI" -ForegroundColor Red
    Write-Host "   Detalhes: $_" -ForegroundColor Red
}

# Verificar PATH do Dart
Write-Host ""
Write-Host "[5/6] Verificando PATH do Dart..." -ForegroundColor Yellow
$dartPath = "$env:USERPROFILE\AppData\Local\Pub\Cache\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")

if ($currentPath -notlike "*$dartPath*") {
    Write-Host "   Adicionando Dart ao PATH..." -ForegroundColor Gray
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$currentPath;$dartPath",
        "User"
    )
    Write-Host "✓ Dart adicionado ao PATH" -ForegroundColor Green
    Write-Host "   IMPORTANTE: Feche e reabra o PowerShell para aplicar as mudanças!" -ForegroundColor Yellow
} else {
    Write-Host "✓ Dart já está no PATH" -ForegroundColor Green
}

# Instalar dependências do Flutter
Write-Host ""
Write-Host "[6/6] Instalando dependências do Flutter..." -ForegroundColor Yellow
try {
    flutter pub get
    Write-Host "✓ Dependências instaladas com sucesso!" -ForegroundColor Green
} catch {
    Write-Host "✗ Erro ao instalar dependências" -ForegroundColor Red
    Write-Host "   Execute manualmente: flutter pub get" -ForegroundColor Yellow
}

# Mensagem final
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  Configuração Concluída!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Próximos Passos:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Faça login no Firebase:" -ForegroundColor White
Write-Host "   firebase login" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. Configure o Firebase no projeto:" -ForegroundColor White
Write-Host "   flutterfire configure" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. Substitua o main.dart:" -ForegroundColor White
Write-Host "   Renomeie lib\main.dart para lib\main_original.dart" -ForegroundColor Cyan
Write-Host "   Renomeie lib\main_firebase.dart para lib\main.dart" -ForegroundColor Cyan
Write-Host ""
Write-Host "4. Execute o app:" -ForegroundColor White
Write-Host "   flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "Consulte QUICK_START.md para mais detalhes." -ForegroundColor Gray
Write-Host ""

# Perguntar se quer fazer login agora
Write-Host "Deseja fazer login no Firebase agora? (S/N): " -ForegroundColor Yellow -NoNewline
$response = Read-Host

if ($response -eq "S" -or $response -eq "s") {
    Write-Host ""
    Write-Host "Iniciando login no Firebase..." -ForegroundColor Yellow
    firebase login
} else {
    Write-Host "Login adiado. Execute 'firebase login' quando estiver pronto." -ForegroundColor Gray
}

Write-Host ""
Write-Host "Pressione qualquer tecla para sair..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
