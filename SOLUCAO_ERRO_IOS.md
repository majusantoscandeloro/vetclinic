# Solução de Erro: Connection closed before full header

## Problema

Erro ao executar no dispositivo iOS:
```
Error connecting to the service protocol: failed to connect to http://127.0.0.1:XXXXX/
HttpException: Connection closed before full header was received
```

## Causas Comuns

1. **Permissões do Xcode**: Flutter precisa de permissão para controlar o Xcode
2. **Dispositivo travado**: O iPhone está com a tela bloqueada
3. **Confiança do desenvolvedor**: O certificado não está confiável no iPhone
4. **Cache corrompido**: Build cache do Xcode está corrompido

## Soluções (Tente nesta ordem)

### 1. Permissões do Sistema (IMPORTANTE)

No seu Mac:
1. Abra **Configurações do Sistema**
2. Vá em **Privacidade e Segurança** > **Automação**
3. Procure por **Terminal** ou **Cursor**
4. Marque a opção **Xcode.app**

### 2. Desbloqueie o iPhone

- Certifique-se que o iPhone está **desbloqueado** durante a instalação
- Deixe o app abrir completamente antes de bloquear

### 3. Confiar no Desenvolvedor (no iPhone)

Após tentar instalar o app:
1. No iPhone, vá em **Ajustes** > **Geral** > **VPN e Gerenciamento de Dispositivos**
2. Procure por **Apple Development: thauansilveira@icloud.com**
3. Toque e selecione **Confiar**

### 4. Limpar Cache e Reconstruir

```bash
cd /Users/majusantos/vetfisia

# Limpar tudo
flutter clean
rm -rf ios/Pods
rm -rf ios/.symlinks
rm -rf ios/Podfile.lock
rm -rf ~/Library/Developer/Xcode/DerivedData/Runner-*

# Reinstalar
flutter pub get
cd ios
pod install --repo-update
cd ..

# Executar novamente
flutter run
```

### 5. Executar pelo Xcode (Alternativa)

Se o flutter run continuar falhando:

```bash
# Abrir projeto no Xcode
open ios/Runner.xcworkspace
```

No Xcode:
1. Selecione o dispositivo **iPhone de Thauan**
2. Clique no botão **Play** (▶️)
3. Aguarde a instalação

### 6. Desconectar e Reconectar o iPhone

1. Desconecte o cabo USB
2. Aguarde 5 segundos
3. Reconecte o iPhone
4. Desbloqueie o iPhone
5. Toque em **Confiar** se aparecer o alerta
6. Execute `flutter run` novamente

### 7. Verificar se o App Está Instalado

Mesmo com o erro de conexão, o app pode ter sido instalado:
1. Procure por **Vetfisia** ou **vetfisia** no iPhone
2. Se encontrar, tente abrir
3. Se pedir para confiar no desenvolvedor, siga o passo 3

## Comando Recomendado

Depois de fazer os ajustes acima:

```bash
# Limpar e executar em um comando
flutter clean && flutter pub get && flutter run --release
```

**Nota**: `--release` evita problemas de debug e o app roda mais rápido.

## Testar em Simulador (Alternativa Rápida)

Se quiser testar rapidamente sem lidar com certificados:

```bash
# Abrir simulador
open -a Simulator

# Aguardar abrir, então:
flutter run
```

## Para Web (Teste Rápido)

```bash
flutter run -d chrome
```

## Verificar Dispositivos Disponíveis

```bash
flutter devices
```

Deve mostrar:
- iPhone de Thauan (dispositivo físico)
- Simuladores iOS disponíveis
- macOS
- Chrome

## Ainda com Problema?

Se o erro persistir, o app provavelmente **FOI INSTALADO** mas o debug falhou ao conectar.

**Verifique:**
1. Abra o app manualmente no iPhone
2. Se aparecer "Desenvolvedor Não Confiável", vá em Ajustes e confie
3. O app deve funcionar normalmente

## Executar sem Debug

```bash
flutter run --release
```

Isso compila em modo release e não precisa de conexão de debug.
