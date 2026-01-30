# Especificação do App FisiatriaVet

Documento de referência com *UX, funcionalidades e telas* do aplicativo *FisiatriaVet* (centro de reabilitação animal).

---

## 1. Visão geral

- *Nome:* FisiatriaVet  
- *Subtítulo:* Centro de reabilitação animal  
- *Objetivo:* Apoiar clínicas de fisiatria veterinária no cadastro de pacientes (pets), prontuário, medicações, vacinas e biblioteca de exercícios, com lembretes por notificação.

---

## 2. UX (Experiência do usuário)

### 2.1 Fluxo inicial
- *Splash* (~1,5 s): logo centralizado, gradiente suave, indicador de carregamento; redireciona para onboarding ou home conforme o usuário já ter visto o onboarding.
- *Onboarding* (3 telas em carrossel):
  - Slide 1: Pacientes e prontuário (ícone pets, texto sobre cadastro e histórico de sessões).
  - Slide 2: Exercícios e tratamentos (ícone fitness, biblioteca, medicações e vacinas por pet).
  - Slide 3: Lembretes (ícone notificação, notificações para medicação e vacinas).
  - Botão "Pular" (canto superior direito); bolinhas indicando a página atual; botão "Próximo" / "Começar"; ao concluir, vai para a Home.
- *Home:* grid 2x2 de cards (Pets, Exercícios, Medicações, Vacinas) + rodapé de navegação.

### 2.2 Navegação
- *Rodapé fixo:* 4 itens — Início, Pacientes, Exercícios, Medicações.
  - Em "Pacientes" aparece um badge com a quantidade de pets.
- *Medicações e Vacinas:* ao tocar no card na Home, abre "Selecione o paciente" (lista de pets); ao escolher um pet, vai para a lista de medicações ou de vacinas daquele pet.
- *Pets:* lista → novo/editar pet → detalhe do pet (com abas). No detalhe: editar pet, nova sessão, editar sessão, acessar medicações/vacinas do pet, excluir pet (com confirmação).

### 2.3 Padrões de interface
- *AppBar:* fundo igual ao da tela, sem elevação, título centralizado; botões de editar e menu (excluir).
- *Cards:* cantos arredondados (20px), margens; toque com feedback visual.
- *Formulários:* campos com bordas arredondadas (16px); botões primários arredondados.
- *Exclusão:* diálogo de confirmação com título, mensagem, "Cancelar" e "Excluir" (botão em vermelho).
- *Feedback:* mensagem de sucesso após ações (ex.: "Paciente excluído"); indicador de carregamento; mensagem de erro quando algo falha.

### 2.4 Acessibilidade
- Cards da Home com rótulo adequado para leitura de tela (nome + subtítulo).

### 2.5 Cores e tema visual
- *Cor principal (aqua):* #01A1A1
- *Fundo claro:* #F0FBFB
- *Card (claro):* #D9F0F0
- Suporte a *modo escuro* (mesma cor principal, cards mais suaves).
- Tema segue preferência do sistema (claro/escuro).
- Ícones e botões principais na cor aqua; texto secundário mais suave; botão "Excluir" em vermelho.

---

## 3. Funcionalidades

### 3.1 Pacientes (Pets)
- Listar, cadastrar, editar e excluir pets.
- *Dados do pet:* nome, espécie, raça, sexo (M/F), data de nascimento, peso, foto (câmera ou galeria).
- *Tutor:* nome, telefone (formatado), e-mail; endereço: CEP com busca automática (logradouro, número, complemento, bairro, cidade, UF).
- *Observações* (texto livre).
- *Idade* exibida a partir da data de nascimento (ex.: "2 anos", "6 meses").
- *Detalhe do pet:* 4 abas — Prontuário, Medicações, Vacinas, Exercícios (sessões e exercícios vinculados).

### 3.2 Prontuário (Sessões)
- *Sessão de atendimento:* data/hora, profissional, queixa, conduta, exercícios (texto e/ou vínculo com exercícios da biblioteca), notas.
- Cadastrar, editar e listar sessões por pet.
- Listagem exibida na aba Prontuário do pet.

### 3.3 Medicações
- Tudo *por pet:* primeiro seleciona o pet, depois vê lista de medicações; cadastrar, editar e ver detalhe de cada medicação.
- *Campos:* nome, dose, frequência, horários (ex.: "08:00, 20:00"), data início, data fim, ativo.
- *Lembretes:* notificação nos horários configurados (mostra pet e nome da medicação).
- *Histórico:* registrar "medicação tomada" em uma data/hora.

### 3.4 Vacinas
- *Por pet:* carteira de vacinação; listar, cadastrar e editar registros.
- *Campos:* nome da vacina, data aplicada, próxima dose, observações.
- *Lembretes:* notificação X dias antes da próxima dose (configurável).

### 3.5 Exercícios
- *Biblioteca geral:* lista de exercícios (não ligada a um pet); cadastrar, editar e ver detalhe.
- *Campos:* nome, categoria, objetivo, instruções, duração/reps, cuidados, vídeo (arquivo ou link).
- *Detalhe:* exibe vídeo quando houver.
- *Uso no prontuário:* a sessão pode referenciar exercícios da biblioteca e ter texto livre sobre exercícios.

### 3.6 Outros comportamentos
- *Busca por CEP:* ao informar o CEP do tutor, preenche automaticamente logradouro, bairro, cidade e UF.
- *Lembretes:* notificações para horário de medicação e para vacina (dias antes da próxima dose); ao tocar na notificação, pode abrir o contexto (ex.: detalhe da medicação).
- *Exclusão do pet:* ao excluir um pet, são removidos também medicações, vacinas e sessões desse pet, e os lembretes relacionados são cancelados.

---

## 4. Telas

| Tela | Descrição |
|------|-----------|
| *Splash* | Logo, carregamento, redireciona para onboarding ou home |
| *Onboarding* | 3 slides de apresentação do app, com "Pular" e "Próximo"/"Começar" |
| *Home* | Grid com 4 cards: Pets, Exercícios, Medicações, Vacinas; rodapé de navegação |
| *Lista de pets* | Lista de pacientes com opção de novo pet |
| *Novo pet / Editar pet* | Formulário do pet e do tutor (inclui busca por CEP) |
| *Detalhe do pet* | 4 abas: Prontuário, Medicações, Vacinas, Exercícios; ações: editar, nova sessão, menu (excluir) |
| *Nova sessão / Editar sessão* | Formulário da sessão (data, profissional, queixa, conduta, exercícios, notas) |
| *Selecionar pet (Medicações)* | Lista de pets para escolher e ir à lista de medicações do pet |
| *Selecionar pet (Vacinas)* | Lista de pets para escolher e ir à lista de vacinas do pet |
| *Lista de medicações do pet* | Medicações daquele pet; novo / editar / detalhe |
| *Nova medicação / Editar medicação* | Formulário da medicação (nome, dose, horários, etc.) |
| *Detalhe da medicação* | Dados da medicação e histórico de "medicação tomada" |
| *Lista de vacinas do pet* | Registros de vacina daquele pet; novo / editar |
| *Nova vacina / Editar vacina* | Formulário do registro (vacina, data aplicada, próxima dose, observações) |
| *Lista de exercícios* | Biblioteca de exercícios; novo / editar / detalhe |
| *Novo exercício / Editar exercício* | Formulário do exercício (nome, categoria, instruções, vídeo, etc.) |
| *Detalhe do exercício* | Dados do exercício e exibição do vídeo (quando houver) |

---

- *Idioma:* português (BR).  
- *Ícones:* estilo arredondado (pets, fitness, medicação, vacinas, casa, editar, menu, etc.).
