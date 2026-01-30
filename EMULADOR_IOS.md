# Rodar no Emulador iOS (Simulador)

## O que foi feito para corrigir o erro "Module file not found"

1. **flutter clean** – limpa o projeto Flutter  
2. **Remoção do DerivedData** do Xcode (cache que estava corrompido)  
3. **Remoção de Pods** – `ios/Pods`, `Podfile.lock`, `.symlinks`  
4. **flutter pub get** – reinstala dependências Dart  
5. **pod install --repo-update** – reinstala os pods do iOS  

Isso deve ter resolvido o erro de **AST Deserialization / UIKit.pcm not found** no simulador.

---

## Como rodar no simulador agora

### Opção 1: Terminal (recomendado)

```bash
cd /Users/majusantos/vetfisia
flutter run
```

Se aparecer **"Xcode build done"** e depois um erro de **PathNotFoundException** em uma pasta `/var/folders/.../flutter_tools...`, ignore: é um bug do Flutter ao apagar arquivos temporários. O app pode ter aberto no simulador mesmo assim.

- Confira se o simulador está na frente e se o app FisiatriaVet abriu.  
- Se não abriu, feche o simulador, abra de novo e rode `flutter run` outra vez.

### Opção 2: Pelo Xcode (mais estável)

1. Abra o projeto no Xcode:
   ```bash
   open /Users/majusantos/vetfisia/ios/Runner.xcworkspace
   ```
2. No Xcode, no canto superior, escolha o simulador **iPhone 16 Pro** (ou outro).  
3. Pressione **Cmd + R** ou clique no botão ▶️ (Run).  

Assim o build e a instalação são feitos pelo Xcode e você evita o bug do Flutter no terminal.

### Opção 3: Escolher o simulador

```bash
# Ver dispositivos disponíveis
flutter devices

# Rodar em um simulador específico (ex.: iPhone 16 Pro)
flutter run -d "iPhone 16 Pro"
```

---

## Se o erro "Module file not found" voltar

Rode de novo esta sequência:

```bash
cd /Users/majusantos/vetfisia
flutter clean
rm -rf ios/Pods ios/Podfile.lock ios/.symlinks
rm -rf ~/Library/Developer/Xcode/DerivedData/Runner-*
flutter pub get
cd ios && pod install --repo-update && cd ..
flutter run
```

---

## Por que no iPhone físico (iOS 26) funciona e no simulador quebrava?

- **iPhone físico**: usa outro tipo de build (device) e outro cache.  
- **Simulador**: usa SDK do simulador e o **DerivedData** do Xcode.  
- O erro **UIKit-....pcm not found** costuma vir de **DerivedData** ou cache de Pods desatualizado/corrompido para o simulador.  
- Limpar DerivedData e reinstalar os Pods força o Xcode a regerar esses módulos para o simulador, o que corrige o problema na maioria dos casos.
