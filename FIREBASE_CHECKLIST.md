# ✅ Checklist Firebase - Lista de Compras

## 📋 Checklist Passo a Passo

### Fase 1: Preparação Inicial

- [ ] **1.1** Node.js instalado (https://nodejs.org/)
- [ ] **1.2** Flutter SDK instalado e configurado
- [ ] **1.3** Conta Google criada para Firebase
- [ ] **1.4** Navegador atualizado

### Fase 2: Configuração Firebase Console

- [ ] **2.1** Acessar https://console.firebase.google.com/
- [ ] **2.2** Criar novo projeto: `lista-compras-app`
- [ ] **2.3** Desabilitar Google Analytics (opcional)
- [ ] **2.4** Aguardar criação do projeto

### Fase 3: Habilitar Firestore

- [ ] **3.1** No menu lateral: **Firestore Database**
- [ ] **3.2** Clicar em **"Criar banco de dados"**
- [ ] **3.3** Selecionar: **"Iniciar no modo de teste"**
- [ ] **3.4** Localização: **southamerica-east1 (São Paulo)**
- [ ] **3.5** Clicar em **"Ativar"**
- [ ] **3.6** Aguardar ativação do banco

### Fase 4: Habilitar Authentication

- [ ] **4.1** No menu lateral: **Authentication**
- [ ] **4.2** Clicar em **"Começar"**
- [ ] **4.3** Aba **"Sign-in method"**
- [ ] **4.4** Clicar em **"Email/Password"**
- [ ] **4.5** Ativar primeira opção (Email/Password)
- [ ] **4.6** Clicar em **"Salvar"**

### Fase 5: Configurar Regras de Segurança

- [ ] **5.1** Firestore Database → aba **"Regras"**
- [ ] **5.2** Copiar conteúdo do arquivo `firestore.rules`
- [ ] **5.3** Colar no editor de regras
- [ ] **5.4** Clicar em **"Publicar"**
- [ ] **5.5** Confirmar publicação

### Fase 6: Instalar Ferramentas CLI

- [ ] **6.1** Abrir PowerShell como Administrador
- [ ] **6.2** Executar: `npm install -g firebase-tools`
- [ ] **6.3** Aguardar instalação completar
- [ ] **6.4** Executar: `dart pub global activate flutterfire_cli`
- [ ] **6.5** Aguardar instalação completar

**OU usar script automático:**
- [ ] **6.6** Executar: `.\setup_firebase.ps1`

### Fase 7: Autenticar Firebase CLI

- [ ] **7.1** Executar: `firebase login`
- [ ] **7.2** Navegador abrirá automaticamente
- [ ] **7.3** Selecionar conta Google
- [ ] **7.4** Autorizar acesso Firebase CLI
- [ ] **7.5** Verificar mensagem de sucesso no terminal

### Fase 8: Configurar Projeto Flutter

- [ ] **8.1** Navegar até pasta do projeto
- [ ] **8.2** Executar: `flutterfire configure`
- [ ] **8.3** Selecionar projeto: `lista-compras-app`
- [ ] **8.4** Selecionar plataformas: Android, iOS, Web
- [ ] **8.5** Confirmar configuração
- [ ] **8.6** Verificar criação de `firebase_options.dart`

### Fase 9: Instalar Dependências

- [ ] **9.1** Verificar `pubspec.yaml` atualizado
- [ ] **9.2** Executar: `flutter pub get`
- [ ] **9.3** Aguardar download de dependências
- [ ] **9.4** Verificar ausência de erros

### Fase 10: Atualizar Código Main

- [ ] **10.1** Fazer backup: `lib\main.dart` → `lib\main_original.dart`
- [ ] **10.2** Copiar conteúdo de `lib\main_firebase.dart`
- [ ] **10.3** Colar em `lib\main.dart`
- [ ] **10.4** Salvar arquivo

### Fase 11: Executar Aplicativo

- [ ] **11.1** Conectar dispositivo ou iniciar emulador
- [ ] **11.2** Executar: `flutter run`
- [ ] **11.3** Aguardar compilação
- [ ] **11.4** App abrirá na tela de login

### Fase 12: Testar Funcionalidades

#### Teste de Cadastro:
- [ ] **12.1** Clicar em **"Não tem conta? Cadastre-se"**
- [ ] **12.2** Email: `teste@exemplo.com`
- [ ] **12.3** Senha: `123456`
- [ ] **12.4** Confirmar senha: `123456`
- [ ] **12.5** Clicar em **"Criar Conta"**
- [ ] **12.6** Verificar mensagem de sucesso

#### Verificar no Console:
- [ ] **12.7** Firebase Console → **Authentication**
- [ ] **12.8** Verificar usuário na lista

#### Teste de Login:
- [ ] **12.9** Na tela de login, inserir credenciais
- [ ] **12.10** Clicar em **"Entrar"**
- [ ] **12.11** Verificar redirecionamento para HomePage

#### Teste de Listas:
- [ ] **12.12** Clicar no botão **+**
- [ ] **12.13** Nome: `Supermercado`
- [ ] **12.14** Clicar em **"Criar"**
- [ ] **12.15** Verificar lista criada

#### Verificar no Firestore:
- [ ] **12.16** Firebase Console → **Firestore Database**
- [ ] **12.17** Navegar: `users → {userId} → shopping_lists`
- [ ] **12.18** Verificar documento criado

#### Teste de Itens:
- [ ] **12.19** Clicar na lista criada
- [ ] **12.20** Clicar no botão **+**
- [ ] **12.21** Nome: `Arroz`, Quantidade: `2`
- [ ] **12.22** Clicar em **"Adicionar"**
- [ ] **12.23** Verificar item adicionado

#### Teste de Conclusão:
- [ ] **12.24** Marcar checkbox do item
- [ ] **12.25** Verificar texto riscado
- [ ] **12.26** Desmarcar checkbox
- [ ] **12.27** Verificar texto normal

#### Teste de Deleção:
- [ ] **12.28** Clicar no ícone de lixeira do item
- [ ] **12.29** Verificar item removido
- [ ] **12.30** Voltar para HomePage
- [ ] **12.31** Menu ⋮ da lista → **"Excluir"**
- [ ] **12.32** Verificar lista removida

#### Teste de Logout:
- [ ] **12.33** Clicar no ícone de logout (AppBar)
- [ ] **12.34** Verificar redirecionamento para LoginPage

### Fase 13: Testes de Sincronização

#### Teste Multi-dispositivo (Opcional):
- [ ] **13.1** Fazer login mesmo usuário em outro dispositivo
- [ ] **13.2** Criar lista em um dispositivo
- [ ] **13.3** Verificar aparição instantânea no outro
- [ ] **13.4** Adicionar item em um dispositivo
- [ ] **13.5** Verificar sincronização em tempo real

#### Teste Offline:
- [ ] **13.6** Desabilitar internet no dispositivo
- [ ] **13.7** Navegar pelo app (deve funcionar com cache)
- [ ] **13.8** Criar nova lista offline
- [ ] **13.9** Adicionar itens offline
- [ ] **13.10** Habilitar internet novamente
- [ ] **13.11** Verificar sincronização automática

### Fase 14: Verificação Final

- [ ] **14.1** App funciona sem crashes
- [ ] **14.2** Autenticação funcionando corretamente
- [ ] **14.3** Listas sincronizando em tempo real
- [ ] **14.4** Itens sendo salvos corretamente
- [ ] **14.5** Contadores de itens corretos
- [ ] **14.6** UI responsiva e fluida
- [ ] **14.7** Mensagens de erro aparecendo quando necessário
- [ ] **14.8** Loading indicators funcionando

---

## 🎯 Resumo de Comandos

```powershell
# 1. Instalar ferramentas
npm install -g firebase-tools
dart pub global activate flutterfire_cli

# 2. Autenticar
firebase login

# 3. Navegar para projeto
cd "c:\Users\lutad\OneDrive\FMU\2025.02\COMPUTAÇÃO PARA DISPOSITIVOS MOVEIS\Aulas\códigos\lista_compras_app"

# 4. Configurar Firebase
flutterfire configure

# 5. Instalar dependências
flutter pub get

# 6. Executar app
flutter run
```

---

## 🚨 Problemas Comuns

### ❌ Erro: "firebase_options.dart not found"
**Solução:** Execute `flutterfire configure` novamente

### ❌ Erro: "MissingPluginException"
**Solução:**
```powershell
flutter clean
flutter pub get
# Reiniciar app e emulador
```

### ❌ Erro: "[permission-denied]"
**Solução:** Verifique regras do Firestore e autenticação do usuário

### ❌ Erro ao criar usuário
**Solução:** 
- Senha deve ter mínimo 6 caracteres
- Email/Password deve estar habilitado no Console

### ❌ FlutterFire CLI não encontrado
**Solução:** Adicione ao PATH:
```powershell
$env:Path += ";$env:USERPROFILE\AppData\Local\Pub\Cache\bin"
```

---

## 📊 Status do Projeto

**Data de Conclusão:** ___/___/2025

**Tempo Total:** ___ horas

**Funcionalidades Testadas:** ___/34

**Status Final:**
- [ ] ✅ Funcionando perfeitamente
- [ ] ⚠️ Funcionando com pequenos problemas
- [ ] ❌ Não funcionando

**Observações:**
```
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________
```

---

## 📚 Próximos Passos

Após completar este checklist:

1. [ ] Estudar código dos serviços (`auth_service.dart`, `firestore_service.dart`)
2. [ ] Ler documentação completa em `FIREBASE_MIGRATION_GUIDE.md`
3. [ ] Explorar arquitetura em `ARCHITECTURE.md`
4. [ ] Experimentar adicionar novas features
5. [ ] Estudar regras de segurança do Firestore
6. [ ] Aprender sobre queries e índices
7. [ ] Implementar melhorias sugeridas

---

**Versão:** 1.0  
**Data:** Outubro 2025
