# 🚀 Guia Completo: Firebase Studio (IDE Online)

## 📌 Sobre Este Guia

Este documento detalha como configurar e executar o projeto **Lista de Compras** usando **APENAS** o Firebase Studio - a IDE online do Firebase.

🌐 **URL:** https://studio.firebase.google.com/

⚠️ **IMPORTANTE:** Nenhuma instalação local é necessária. Tudo será feito no navegador!

---

## 🎯 PARTE 1: Criar Projeto no Firebase Studio

### Passo 1: Acessar Firebase Studio
1. Abra seu navegador (Chrome, Edge, Firefox ou Safari)
2. Acesse: **https://studio.firebase.google.com/**
3. Faça login com sua conta Google
4. Aguarde o carregamento da interface

### Passo 2: Criar Novo Projeto
1. Clique em **"Create Project"** ou **"+"**
2. **Project Name:** `lista-compras-app`
3. **Project ID:** Será gerado automaticamente (anote este ID!)
4. **Location:** `southamerica-east1 (São Paulo)`
5. **Google Analytics:** Desmarque
6. Clique em **"Create Project"**
7. Aguarde 30-60 segundos

---

## 🎯 PARTE 2: Configurar Firestore Database

### Passo 1: Ativar Firestore
1. Painel esquerdo: **"Build"** → **"Firestore Database"**
2. Clique em **"Create Database"**
3. Modo: ☑️ **"Start in test mode"**
4. Clique em **"Next"**
5. Location: **"southamerica-east1 (São Paulo)"**
6. Clique em **"Enable"**
7. Aguarde 30-60 segundos

### Passo 2: Criar Estrutura de Dados
1. Clique em **"Start collection"**
2. Collection ID: `users`
3. Document ID: Auto-ID
4. Adicione campos:
   - `email` (string): `demo@exemplo.com`
   - `createdAt` (timestamp): data atual
5. Salve

6. No documento criado, crie subcoleção:
   - Collection ID: `shopping_lists`
   - Document ID: Auto-ID
   - Campos:
     - `name` (string): `Supermercado`
     - `createdAt` (timestamp): data atual
     - `itemCount` (number): `0`
     - `completedCount` (number): `0`

7. Na lista, crie subcoleção de itens:
   - Collection ID: `items`
   - Document ID: Auto-ID
   - Campos:
     - `name` (string): `Arroz`
     - `quantity` (number): `2`
     - `isCompleted` (boolean): `false`
     - `createdAt` (timestamp): data atual

---

## 🎯 PARTE 3: Configurar Authentication

### Passo 1: Ativar Authentication
1. Painel esquerdo: **"Build"** → **"Authentication"**
2. Clique em **"Get started"**
3. Aba **"Sign-in method"**
4. Clique em **"Email/Password"**
5. ☑️ Ative a primeira opção
6. Clique em **"Save"**

### Passo 2: Criar Usuário de Teste
1. Aba **"Users"**
2. Clique em **"Add user"**
3. Email: `teste@exemplo.com`
4. Password: `123456`
5. Clique em **"Add user"**
6. **Anote o UID mostrado!**

---

## 🎯 PARTE 4: Configurar Regras de Segurança

### Passo 1: Acessar Rules
1. **"Firestore Database"** → Aba **"Rules"**

### Passo 2: Cole as Regras de Segurança

Selecione todo o texto e substitua por:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      match /shopping_lists/{listId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
        
        match /items/{itemId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;
        }
      }
    }
  }
}
```

### Passo 3: Publicar
1. Clique em **"Publish"**
2. Confirme

---

## 🎯 PARTE 5: Obter Credenciais do Projeto

### Passo 1: Registrar App Web
1. **"Project Settings"** (⚙️) → **"Your apps"**
2. Clique no ícone **Web** (`</>`)
3. App nickname: `Lista Compras Web`
4. ☑️ Firebase Hosting (opcional)
5. Clique em **"Register app"**

### Passo 2: Copiar Configuração
Copie os valores mostrados:
```javascript
const firebaseConfig = {
  apiKey: "...",
  authDomain: "...",
  projectId: "...",
  storageBucket: "...",
  messagingSenderId: "...",
  appId: "..."
};
```

**⚠️ Guarde esses valores! Usaremos no código.**

---

## 🎯 PARTE 6: Configurar IDE no Firebase Studio

### Opção A: Usar IDE Integrada do Firebase Studio

⚠️ **Nota:** A IDE integrada pode ter recursos limitados. Considere usar alternativas como Replit ou Gitpod.

### Opção B: Usar Replit (Recomendado para desenvolvimento online)

1. Acesse: **https://replit.com/**
2. Faça login
3. Clique em **"Create Repl"**
4. Template: **"Flutter"**
5. Title: `lista-compras-app`
6. Clique em **"Create Repl"**

### Opção C: Usar Gitpod (IDE completa na nuvem)

1. Acesse: **https://gitpod.io/**
2. Faça login com GitHub
3. Clique em **"New Workspace"**
4. Escolha template Flutter ou vazio

---

## 🎯 PARTE 7: Preparar Projeto no Replit (Recomendado)

### Passo 1: Criar Estrutura de Pastas
No Replit Files, crie:
```
lib/
├── models/
├── services/
└── screens/
```

### Passo 2: Configurar pubspec.yaml

Cole no arquivo `pubspec.yaml`:

```yaml
name: lista_compras_app
description: App de lista de compras com Firebase

environment:
  sdk: ">=2.17.6 <3.0.0"

dependencies:
  flutter:
    sdk: flutter
  
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  
  cupertino_icons: ^1.0.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0

flutter:
  uses-material-design: true
```

### Passo 3: Criar firebase_options.dart

Crie `lib/firebase_options.dart` e cole (substitua pelos seus valores copiados):

```dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('DefaultFirebaseOptions not supported');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'COLE_SEU_API_KEY_AQUI',
    appId: 'COLE_SEU_APP_ID_AQUI',
    messagingSenderId: 'COLE_SEU_SENDER_ID_AQUI',
    projectId: 'lista-compras-app',
    authDomain: 'lista-compras-app.firebaseapp.com',
    storageBucket: 'lista-compras-app.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'SUA_API_KEY_ANDROID',
    appId: 'SEU_APP_ID_ANDROID',
    messagingSenderId: 'SEU_SENDER_ID',
    projectId: 'lista-compras-app',
    storageBucket: 'lista-compras-app.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'SUA_API_KEY_IOS',
    appId: 'SEU_APP_ID_IOS',
    messagingSenderId: 'SEU_SENDER_ID',
    projectId: 'lista-compras-app',
    storageBucket: 'lista-compras-app.appspot.com',
    iosBundleId: 'com.example.listaComprasApp',
  );
}
```

---

## 🎯 PARTE 8: Executar no Replit

### Passo 1: Instalar Dependências
No Shell/Console do Replit:
```bash
flutter pub get
```

### Passo 2: Executar App
Clique no botão **"Run"** ▶️ no topo

Ou no Shell:
```bash
flutter run -d web-server --web-port=8080
```

### Passo 3: Visualizar Preview
- O Replit abrirá um preview automaticamente
- Ou clique em **"Open in new tab"**

---

## 🎯 PARTE 9: Testar Funcionalidades

### Teste 1: Login
1. Use: `teste@exemplo.com` / `123456`
2. Clique em **"Entrar"**

### Teste 2: Criar Lista
1. Clique no botão **+**
2. Nome: `Feira`
3. Criar

### Teste 3: Adicionar Item
1. Clique na lista
2. Botão **+**
3. Nome: `Banana`, Qtd: `6`
4. Adicionar

### Teste 4: Marcar Completo
1. Marque o checkbox
2. Texto deve ficar riscado

### Teste 5: Verificar no Firebase Console
1. Abra: https://console.firebase.google.com/
2. Seu projeto → Firestore Database
3. Veja os dados em tempo real!

---

## ✅ Checklist Completo

- [ ] Projeto Firebase criado
- [ ] Firestore ativado e configurado
- [ ] Authentication ativado
- [ ] Regras de segurança publicadas
- [ ] Credenciais copiadas
- [ ] Conta Replit/Gitpod criada
- [ ] Projeto Flutter criado
- [ ] `pubspec.yaml` configurado
- [ ] `firebase_options.dart` criado
- [ ] Dependências instaladas
- [ ] App executando
- [ ] Login funcionando
- [ ] Criar lista funcionando
- [ ] Adicionar item funcionando
- [ ] Sincronização em tempo real funcionando

---

## 📚 Próximos Passos

1. **Importar código existente:** Copie os arquivos do projeto local
2. **Personalizar UI:** Modifique cores, textos, layout
3. **Deploy:** Publique no Firebase Hosting
4. **Compartilhar:** Convide colaboradores

---

**Tempo estimado:** 1-2 horas  
**Custo:** Gratuito (Replit + Firebase Spark Plan)  
**Requisitos:** Apenas navegador + conta Google
