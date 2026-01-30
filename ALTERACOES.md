# Alterações Realizadas

## Logo da Clínica

✅ **Implementado**: A logo `logovet.png` agora aparece no lugar do nome da clínica.

### Telas Atualizadas

1. **Splash Screen** (`splash_screen.dart`)
   - Logo da clínica (200x200px) com fundo branco arredondado
   - Texto "Centro de reabilitação animal" abaixo
   - Removido o nome "FisiatriaVet"

2. **Home Screen** (`home_screen.dart`)
   - Logo na AppBar (40px de altura)
   - Texto "Centro de reabilitação animal" ao lado
   - Layout horizontal com a logo à esquerda

### Para Ver as Mudanças

**Se o app está rodando no Chrome:**
1. Pare o app atual (pressione `q` no terminal)
2. Execute novamente:
```bash
flutter run -d chrome
```

**Ou simplesmente:**
- Pressione `r` no terminal onde o Flutter está rodando para fazer hot reload
- Ou pressione `R` para hot restart

**Para o iPhone:**
```bash
flutter install
```

### Ajustes Disponíveis

Se quiser ajustar o tamanho ou posição da logo:

**Na Splash Screen:**
- Tamanho atual: 200x200px
- Para mudar: altere `width` e `height` em `splash_screen.dart` linha ~45

**Na Home/AppBar:**
- Tamanho atual: 40px de altura
- Para mudar: altere `height` em `home_screen.dart` linha ~129

### Testando

O app deve mostrar agora:
1. **Splash**: Logo grande + "Centro de reabilitação animal" + loading
2. **Home**: Logo pequena na AppBar + "Centro de reabilitação animal"
