# 🔥 Guia: Configuração do Projeto no Firebase Console

## 📌 Sobre este Documento

Este guia detalha **exclusivamente** os passos para configurar o projeto no Firebase Console/Studio:
- **Firebase Console:** https://console.firebase.google.com/
- **Firebase Studio:** https://studio.firebase.google.com/

> **Nota:** Para configuração local no seu computador, consulte [RESUMO_PASSOS_FIREBASE.md](RESUMO_PASSOS_FIREBASE.md)

---

## 🎯 PASSO 1: Criar Projeto no Firebase

### 1.1 Acessar Firebase Console
1. Abra seu navegador
2. Acesse: **https://console.firebase.google.com/**
3. Faça login com sua conta Google

### 1.2 Criar Novo Projeto
1. Clique no botão **"Adicionar projeto"** (ou **"Create a project"**)
2. **Nome do projeto:** Digite `lista-compras-app`
   - Este nome será usado internamente
   - Você pode escolher outro nome se preferir
3. Clique em **"Continuar"**

### 1.3 Configurar Google Analytics (Opcional)
1. Você verá a opção **"Ativar o Google Analytics para este projeto"**
2. **Recomendação:** Desabilite para simplificar (você pode ativar depois)
3. Clique em **"Criar projeto"**

### 1.4 Aguardar Criação
1. O Firebase criará seu projeto (demora 30-60 segundos)
2. Você verá mensagem: **"Seu novo projeto está pronto"**
3. Clique em **"Continuar"**

**✅ Resultado:** Você estará no painel principal do seu projeto Firebase

---

## 🎯 PASSO 2: Ativar Firestore Database

### 2.1 Navegar para Firestore
1. No menu lateral esquerdo, procure por **"Firestore Database"**
   - Está na seção **"Compilação"** (Build)
2. Clique em **"Firestore Database"**

### 2.2 Criar Banco de Dados
1. Clique no botão **"Criar banco de dados"** (ou **"Create database"**)

### 2.3 Configurar Modo de Segurança
1. Você verá duas opções:
   - **Modo de produção** (Production mode)
   - **Modo de teste** (Test mode)
2. **Selecione:** ☑️ **Iniciar no modo de teste**
   - Isso permite leitura/escrita por 30 dias
   - ⚠️ **IMPORTANTE:** Depois configuraremos regras de segurança adequadas
3. Clique em **"Avançar"**

### 2.4 Escolher Localização
1. **Localização do Cloud Firestore:**
   - Procure e selecione: **`southamerica-east1 (São Paulo)`**
   - ⚠️ Esta escolha é **permanente** e não pode ser alterada depois
2. Clique em **"Ativar"**

### 2.5 Aguardar Ativação
1. O Firebase provisionará o banco de dados (30-60 segundos)
2. Você verá a mensagem: **"Banco de dados provisionado com sucesso"**

**✅ Resultado:** Você verá a interface do Firestore vazia, pronta para receber dados

---

## 🎯 PASSO 3: Ativar Authentication (Autenticação)

### 3.1 Navegar para Authentication
1. No menu lateral esquerdo, procure por **"Authentication"**
   - Também está na seção **"Compilação"** (Build)
2. Clique em **"Authentication"**

### 3.2 Começar Configuração
1. Clique no botão **"Vamos começar"** (ou **"Get started"**)
2. Você verá várias abas: Users, Sign-in method, Templates, Usage, Settings

### 3.3 Configurar Método de Login
1. Clique na aba **"Sign-in method"** (Método de login)
2. Você verá uma lista de provedores (Email/Password, Google, Facebook, etc.)

### 3.4 Ativar Email/Password
1. Na lista, localize **"Email/Password"**
2. Clique nesta linha
3. Você verá um modal com duas opções:
   - **Email/Password** ← ☑️ Ative esta
   - Email link (passwordless sign-in) ← Deixe desativada
4. **Ative** o switch da primeira opção (**Email/Password**)
5. Clique em **"Salvar"**

**✅ Resultado:** O status do Email/Password mudará para **"Ativado"** na lista

---

## 🎯 PASSO 4: Configurar Regras de Segurança do Firestore

### 4.1 Voltar ao Firestore
1. No menu lateral, clique em **"Firestore Database"**

### 4.2 Acessar Regras
1. No topo da página, você verá as abas:
   - **Dados** (Data)
   - **Regras** (Rules)
   - **Índices** (Indexes)
   - **Uso** (Usage)
2. Clique na aba **"Regras"** (Rules)

### 4.3 Entender as Regras Atuais (Modo de Teste)
Você verá algo assim:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 11, 30);
    }
  }
}
```
⚠️ **Isso permite acesso total até a data especificada - INSEGURO para produção!**

### 4.4 Copiar Regras de Segurança do Projeto
1. No seu projeto local, abra o arquivo: `firestore.rules`
2. **Copie todo o conteúdo** deste arquivo

### 4.5 Colar Novas Regras
1. Volte ao Firebase Console (aba Regras)
2. **Selecione todo o texto** no editor (Ctrl+A)
3. **Cole** as regras copiadas (Ctrl+V)

### 4.6 Revisar as Regras
As novas regras devem incluir:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Regra para usuários
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Regra para listas de compras
      match /shopping_lists/{listId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
        
        // Regra para itens
        match /items/{itemId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;
        }
      }
    }
  }
}
```

### 4.7 Publicar Regras
1. Clique no botão **"Publicar"** (Publish)
2. Confirme a publicação
3. Aguarde a mensagem de sucesso

**✅ Resultado:** Suas regras de segurança estão ativas. Apenas usuários autenticados acessarão seus próprios dados.

---

## 🎯 PASSO 5: Registrar App (Obter Credenciais)

### 5.1 Acessar Visão Geral do Projeto
1. No menu lateral, clique no ícone **⚙️ (engrenagem)** ao lado de **"Visão geral do projeto"**
2. Selecione **"Configurações do projeto"**

### 5.2 Visualizar Apps Registrados
1. Role até a seção **"Seus apps"**
2. Você verá opções para adicionar apps:
   - iOS
   - Android
   - Web
   - Unity
   - Flutter

### 5.3 Registrar App Flutter (Opcional Manual)
**Nota:** O comando `flutterfire configure` faz isso automaticamente.

Se quiser fazer manualmente:

#### Para Android:
1. Clique no ícone **Android**
2. **Nome do pacote Android:** `com.example.lista_compras_app`
3. **Apelido do app:** `Lista Compras (Android)`
4. Siga os próximos passos e baixe `google-services.json`
5. Coloque em: `android/app/google-services.json`

#### Para iOS:
1. Clique no ícone **iOS**
2. **ID do pacote iOS:** `com.example.listaComprasApp`
3. **Apelido do app:** `Lista Compras (iOS)`
4. Baixe `GoogleService-Info.plist`
5. Coloque em: `ios/Runner/GoogleService-Info.plist`

#### Para Web:
1. Clique no ícone **Web**
2. **Apelido do app:** `Lista Compras (Web)`
3. Copie o `firebaseConfig` object
4. Use no seu `firebase_options.dart`

**✅ Nota:** É mais fácil usar `flutterfire configure` que faz tudo automaticamente!

---

## 🎯 PASSO 6: Verificar Configuração

### 6.1 Checklist de Verificação

Volte à página inicial do projeto e verifique:

#### ✅ No Card "Firestore Database"
- [ ] Status: **Ativado**
- [ ] Documentos: 0 (normal, ainda não há dados)
- [ ] Localização: southamerica-east1

#### ✅ No Card "Authentication"
- [ ] Status: **Ativado**
- [ ] Provedores: Email/Password ativo
- [ ] Usuários: 0 (normal, ainda não há cadastros)

#### ✅ No Card "Project Settings"
- [ ] Apps registrados: Aparecerão após executar `flutterfire configure`

---

## 🎯 PASSO 7: Explorar o Console

### 7.1 Firebase Console vs Firebase Studio

**Firebase Console (console.firebase.google.com):**
- Interface completa
- Todas as configurações
- Analytics, Monitoring, etc.

**Firebase Studio (studio.firebase.google.com):**
- Interface moderna e simplificada
- Foco em desenvolvimento
- Mesmas funcionalidades principais

Ambos acessam o mesmo projeto, escolha o que preferir!

### 7.2 Áreas Importantes do Console

#### 📊 Firestore Database
- **Dados:** Visualize e edite documentos manualmente
- **Regras:** Configure segurança
- **Índices:** Crie índices para queries complexas
- **Uso:** Monitore leituras/escritas

#### 🔐 Authentication
- **Users:** Veja todos os usuários cadastrados
- **Sign-in method:** Gerenciar provedores de login
- **Templates:** Personalizar emails de autenticação
- **Usage:** Estatísticas de uso

#### ⚙️ Configurações do Projeto
- **Geral:** Nome, região, ID do projeto
- **Contas de serviço:** Credenciais para backend
- **Integrações:** Google Cloud, etc.

---

## 📊 Monitoramento Após Deploy Local

Depois que você configurar o app localmente e executá-lo, volte ao console para verificar:

### Ver Usuários Criados
1. **Authentication** → **Users**
2. Você verá lista de todos os usuários que criaram conta
3. Informações: UID, Email, Data de criação, Último login

### Ver Dados no Firestore
1. **Firestore Database** → **Dados**
2. Navegue pela estrutura:
   ```
   users/
   └── {userId}/
       ├── email: "..."
       ├── createdAt: Timestamp
       └── shopping_lists/
           └── {listId}/
               ├── name: "..."
               ├── items/
               │   └── {itemId}/
               │       ├── name: "..."
               │       ├── quantity: 0
               │       └── isCompleted: false
   ```

### Editar Dados Manualmente (Para Testes)
1. Clique em qualquer documento
2. Clique em **"Editar documento"** (ícone de lápis)
3. Modifique os campos
4. Clique em **"Atualizar"**
5. O app refletirá a mudança em tempo real! ✨

### Excluir Dados
1. Clique nos três pontos (⋮) ao lado do documento
2. Clique em **"Excluir documento"**
3. Confirme

---

## 🚨 Pontos de Atenção

### ⚠️ Regras de Segurança
- **NUNCA** deixe modo de teste em produção
- Sempre configure regras adequadas
- Teste as regras no simulador do console

### ⚠️ Localização do Firestore
- A escolha é **permanente**
- Escolha a região mais próxima dos seus usuários
- Para Brasil: `southamerica-east1 (São Paulo)`

### ⚠️ Custos
**Firebase tem plano gratuito generoso:**
- Firestore: 50k leituras + 20k escritas por dia
- Authentication: Usuários ilimitados
- Armazenamento: 1GB

**Monitore o uso em:**
- Firestore Database → Uso
- Authentication → Uso

### ⚠️ Backup
- Firestore não tem backup automático no plano gratuito
- Considere exportar dados importantes periodicamente
- Firestore Database → ⋯ (menu) → Exportar/Importar dados

---

## 🔗 Links Úteis do Console

### Principais URLs
- **Console Principal:** https://console.firebase.google.com/
- **Firebase Studio:** https://studio.firebase.google.com/
- **Documentação:** https://firebase.google.com/docs
- **Status do Firebase:** https://status.firebase.google.com/

### Atalhos Diretos (após criar projeto)
- **Seu Projeto:** `https://console.firebase.google.com/project/{project-id}`
- **Firestore:** `https://console.firebase.google.com/project/{project-id}/firestore`
- **Authentication:** `https://console.firebase.google.com/project/{project-id}/authentication`
- **Configurações:** `https://console.firebase.google.com/project/{project-id}/settings/general`

> **Dica:** Substitua `{project-id}` pelo ID do seu projeto (ex: `lista-compras-app-12345`)

---

## ✅ Checklist Final - Console Firebase

Antes de partir para configuração local, certifique-se:

- [ ] ✅ Projeto Firebase criado
- [ ] ✅ Firestore Database ativado (modo teste)
- [ ] ✅ Localização: southamerica-east1
- [ ] ✅ Authentication ativado
- [ ] ✅ Email/Password habilitado
- [ ] ✅ Regras de segurança configuradas e publicadas
- [ ] ✅ Console acessível e funcionando

---

## 🎯 Próximos Passos

Agora que o Firebase Console está configurado, prossiga com a configuração local:

1. **[RESUMO_PASSOS_FIREBASE.md](RESUMO_PASSOS_FIREBASE.md)**
   - Configuração local completa (Partes 2, 3 e 4)
   
2. **[FIREBASE_CHECKLIST.md](FIREBASE_CHECKLIST.md)**
   - Checklist detalhado de todos os passos
   
3. **[QUICK_START.md](QUICK_START.md)**
   - Comandos rápidos para configurar

---

## 🎓 O Que Você Configurou

✅ **Backend completo** sem escrever código de servidor  
✅ **Banco de dados NoSQL** escalável e em tempo real  
✅ **Autenticação** segura e gerenciada  
✅ **Infraestrutura** profissional do Google  
✅ **Console** para gerenciar tudo visualmente  

**Tempo estimado:** 15-20 minutos

---

**Versão:** 1.0  
**Última atualização:** Outubro 2025  
**Curso:** Computação para Dispositivos Móveis - FMU
