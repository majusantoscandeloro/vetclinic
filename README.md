# FisiatriaVet

Centro de reabilitação animal - Aplicativo completo para gerenciamento de clínicas de fisiatria veterinária.

## Funcionalidades

### ✅ Implementadas

- **Pacientes (Pets)**
  - Cadastro completo com foto
  - Dados do tutor com busca automática de CEP
  - Cálculo automático de idade
  - CRUD completo (criar, visualizar, editar, excluir)

- **Prontuário**
  - Registro de sessões de atendimento
  - Queixa, conduta e exercícios realizados
  - Histórico completo por paciente

- **Medicações**
  - Controle de medicações por paciente
  - Horários e frequências
  - Sistema de lembretes (preparado)
  - Histórico de administração

- **Vacinas**
  - Carteira de vacinação
  - Controle de próximas doses
  - Lembretes automáticos (preparado)

- **Exercícios**
  - Biblioteca de exercícios
  - Categorias e instruções
  - Suporte a vídeos

- **Interface**
  - Splash screen
  - Onboarding (3 telas)
  - Modo claro e escuro
  - Navegação por abas
  - Design moderno com Material Design 3

## Tecnologias Utilizadas

- **Flutter 3.38.9**
- **Dart 3.10.8**
- **SQLite** (sqflite) - Banco de dados local
- **Provider** - Gerenciamento de estado
- **Notificações Locais** - Lembretes
- **ViaCEP API** - Busca automática de endereço
- **Image Picker** - Câmera e galeria
- **Video Player** - Reprodução de vídeos

## Estrutura do Projeto

```
lib/
├── core/
│   ├── constants/          # Cores e strings
│   ├── theme/              # Temas claro e escuro
│   └── utils/              # Utilitários (CEP, formatação, etc)
├── data/
│   ├── database/           # SQLite setup
│   ├── models/             # Modelos de dados
│   └── repositories/       # Acesso ao banco
└── presentation/
    ├── providers/          # Gerenciamento de estado
    ├── screens/            # Telas do app
    └── widgets/            # Componentes reutilizáveis
```

## Como Executar

1. Certifique-se de ter o Flutter instalado:
```bash
flutter --version
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o app:
```bash
flutter run
```

Para um dispositivo específico:
```bash
flutter run -d chrome      # Web
flutter run -d macos       # macOS
flutter run -d ios         # iOS (requer Xcode)
flutter run -d android     # Android (requer Android Studio)
```

## Configurações Necessárias

### iOS
- Xcode instalado
- Adicionar permissões no `Info.plist`:
  - Câmera
  - Galeria de fotos
  - Notificações

### Android
- Android SDK instalado
- Permissões já configuradas no `AndroidManifest.xml`

## Cores do Tema

- **Principal (Aqua):** `#01A1A1`
- **Fundo Claro:** `#F0FBFB`
- **Card Claro:** `#D9F0F0`
- **Fundo Escuro:** `#121212`
- **Card Escuro:** `#1E1E1E`

## Próximos Passos (Melhorias Futuras)

1. ✅ Implementar telas completas de medicações
2. ✅ Implementar telas completas de vacinas
3. ✅ Adicionar player de vídeo nos detalhes do exercício
4. ✅ Implementar sistema completo de notificações
5. ✅ Adicionar busca e filtros nas listas
6. ✅ Exportar relatórios em PDF
7. ✅ Sincronização em nuvem (Firebase/Supabase)
8. ✅ Autenticação de usuários
9. ✅ Backup e restauração de dados

## Documentação de Referência

O projeto foi desenvolvido seguindo a especificação completa no documento `ESPECIFICACAO.md`, que contém todos os detalhes de UX, funcionalidades e telas.

## Licença

Projeto privado - Todos os direitos reservados.

## Contato

Para dúvidas ou sugestões, entre em contato com a equipe de desenvolvimento.
