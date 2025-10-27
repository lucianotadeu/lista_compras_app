# ⚡ Quick Start: Firebase Studio (Apenas Online)

## 🌐 Links Essenciais

- **Firebase Console:** https://console.firebase.google.com/
- **Project IDX (IDE Online):** https://idx.google.com/ ou https://idx.dev/
- **Firebase Studio:** https://studio.firebase.google.com/
- **Gitpod (IDE Alternativa):** https://gitpod.io/
- **GitHub Codespaces:** https://github.com/codespaces

---

## 📋 Resumo Executivo (30 minutos)

### ✅ Fase 1: Firebase Console (10 min)

1. Acesse https://console.firebase.google.com/
2. Crie projeto: `lista-compras-app`
3. Ative **Firestore Database** (modo teste, São Paulo)
4. Ative **Authentication** (Email/Password)
5. Configure **Rules** (copie do arquivo `firestore.rules`)
6. Obtenha credenciais em **Project Settings** → Web App

### ✅ Fase 2: Project IDX (15 min)

1. Acesse https://idx.google.com/
2. New Workspace → Template: **Flutter**
3. Nome: `lista-compras-app`
4. Execute: `flutterfire configure` (conecta automaticamente!)
5. Configure `pubspec.yaml` (dependências Firebase)
6. Execute: `flutter pub get`

### ✅ Fase 3: Executar e Testar (5 min)

1. Clique em **Run** ▶️
2. Aguarde compilação (2-3 min)
3. Teste login: `teste@exemplo.com` / `123456`
4. Crie uma lista de compras
5. Adicione itens

---

## 🎯 Passo a Passo Detalhado

### PASSO 1: Configurar Firebase

```
1. https://console.firebase.google.com/
   └─ Create Project
      ├─ Name: lista-compras-app
      ├─ Analytics: OFF
      └─ Location: southamerica-east1
      
2. Firestore Database
   └─ Create Database
      ├─ Mode: Test mode
      └─ Location: São Paulo
      
3. Authentication
   └─ Get started
      └─ Email/Password: ON
      
4. Firestore Rules (aba Rules)
   └─ Cole as regras do firestore.rules
   └─ Publish

5. Project Settings (⚙️)
   └─ Your apps → Add app → Web
      └─ Copie firebaseConfig
```

### PASSO 2: Configurar Project IDX

```
1. https://idx.google.com/
   └─ New Workspace
      └─ Template: Flutter
      
2. Conectar Firebase (automático!):
   └─ flutterfire configure
      ├─ Seleciona seu projeto
      ├─ Seleciona plataformas (Web, Android, iOS)
      └─ Gera firebase_options.dart automaticamente!
      
3. Arquivos necessários:
   ├─ pubspec.yaml (adicionar Firebase deps)
   ├─ lib/firebase_options.dart (já criado!)
   ├─ lib/main.dart (código do app)
   ├─ lib/models/ (shopping_list.dart, shopping_item.dart)
   └─ lib/services/ (auth_service.dart, firestore_service.dart)
   
4. Terminal:
   └─ flutter pub get
```

### PASSO 3: Executar

```
1. Botão Run ▶️
   └─ Aguarde compilação
   
2. Preview abrirá automaticamente
   └─ Tela de login
   
3. Testar funcionalidades
```

---

## 🔑 Credenciais Firebase

### Obter no Console:
```
Project Settings → Your apps → Web (</>) 
└─ firebaseConfig:
   ├─ apiKey
   ├─ authDomain
   ├─ projectId
   ├─ storageBucket
   ├─ messagingSenderId
   └─ appId
```

### Usar em `firebase_options.dart`:
```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'COLE_AQUI',
  appId: 'COLE_AQUI',
  messagingSenderId: 'COLE_AQUI',
  projectId: 'lista-compras-app',
  authDomain: 'lista-compras-app.firebaseapp.com',
  storageBucket: 'lista-compras-app.appspot.com',
);
```

---

## 📦 Dependências (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  cupertino_icons: ^1.0.2
```

---

## 🔐 Regras de Segurança (Firestore Rules)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null 
                         && request.auth.uid == userId;
      
      match /shopping_lists/{listId} {
        allow read, write: if request.auth != null 
                           && request.auth.uid == userId;
        
        match /items/{itemId} {
          allow read, write: if request.auth != null 
                             && request.auth.uid == userId;
        }
      }
    }
  }
}
```

---

## 🧪 Testar no Console

### Criar Usuário de Teste:
```
Authentication → Users → Add user
├─ Email: teste@exemplo.com
└─ Password: 123456
```

### Criar Estrutura de Dados (opcional):
```
Firestore Database → Start collection
└─ users/{userId}/shopping_lists/{listId}/items/{itemId}
```

---

## 🚀 Comandos Project IDX

```bash
# Conectar Firebase automaticamente
flutterfire configure

# Instalar dependências
flutter pub get

# Limpar cache
flutter clean

# Executar para web
flutter run -d chrome
# ou
flutter run -d web-server --web-port=8080

# Build de produção
flutter build web

# Deploy para Firebase Hosting
firebase deploy --only hosting

# Verificar configuração
flutter doctor
```

---

## 🐛 Problemas Comuns

### ❌ "Cannot find firebase_core"
```bash
flutter pub get
flutter clean
flutter pub get
```

### ❌ "Permission denied" no Firestore
- Verifique se está logado
- Confirme as regras foram publicadas
- UID do usuário deve corresponder ao caminho

### ❌ "Invalid API key"
- Verifique credenciais em `firebase_options.dart`
- Copie novamente do Firebase Console
- Confirme sem espaços extras

### ❌ App não compila
- Verifique `pubspec.yaml` (indentação)
- Execute `flutter doctor`
- Reinicie o Repl

---

## 📊 Estrutura de Dados no Firestore

```
users/
└── {userId}/                    (UID do Firebase Auth)
    ├── email: string
    ├── createdAt: timestamp
    └── shopping_lists/          (subcoleção)
        └── {listId}/            (ID gerado automaticamente)
            ├── name: string
            ├── createdAt: timestamp
            ├── itemCount: number
            ├── completedCount: number
            └── items/           (subcoleção)
                └── {itemId}/    (ID gerado automaticamente)
                    ├── name: string
                    ├── quantity: number
                    ├── isCompleted: boolean
                    └── createdAt: timestamp
```

---

## 🎓 IDEs Online - Comparação

### Project IDX (RECOMENDADO) ⭐⭐⭐⭐⭐
- ✅ **Integração Firebase nativa** (flutterfire configure automático)
- ✅ Flutter e Dart pré-configurados
- ✅ Preview integrado e rápido
- ✅ Colaboração em tempo real
- ✅ **Grátis e ilimitado** (do Google)
- ✅ VSCode integrado
- ✅ Hot Reload ultra rápido
- 🌐 https://idx.google.com/

### Gitpod
- ✅ IDE completa (VSCode)
- ✅ Mais recursos que IDEs básicas
- ✅ GitHub integrado
- ⚠️ 50h/mês no plano grátis
- 🌐 https://gitpod.io/

### GitHub Codespaces
- ✅ VSCode completo
- ✅ GitHub nativo
- ✅ Alta performance
- ⚠️ 60h/mês no plano grátis
- 🌐 https://github.com/codespaces

### Replit (Alternativa mais simples)
- ✅ Muito fácil de usar
- ✅ Flutter pré-instalado
- ✅ Preview integrado
- ⚠️ Performance inferior ao IDX
- 🌐 https://replit.com/

---

## 📱 Deploy (Publicar o App)

### Firebase Hosting (Gratuito)

```bash
# 1. Build
flutter build web

# 2. No Firebase Console:
Hosting → Get started → Deploy

# 3. Selecionar pasta: build/web

# 4. Seu app estará em:
https://lista-compras-app.web.app
```

### Replit Deploy
```
1. Botão "Deploy" no Replit
2. Configure domínio (opcional)
3. App fica em: https://seu-projeto.repl.co
```

---

## ✅ Checklist Rápido

### Configuração Firebase
- [ ] Projeto criado
- [ ] Firestore ativado (teste mode, São Paulo)
- [ ] Authentication ativado (Email/Password)
- [ ] Regras publicadas
- [ ] Credenciais copiadas

### Configuração IDE Online
- [ ] Conta criada (Replit/Gitpod)
- [ ] Projeto Flutter criado
- [ ] `pubspec.yaml` configurado
- [ ] `firebase_options.dart` com credenciais
- [ ] Dependências instaladas

### Funcionalidades
- [ ] App compilando
- [ ] Login funcionando
- [ ] Criar lista funcionando
- [ ] Adicionar item funcionando
- [ ] Marcar completo funcionando
- [ ] Sincronização em tempo real OK

---

## 🔗 Links Úteis

- **Documentação Firebase:** https://firebase.google.com/docs
- **FlutterFire:** https://firebase.flutter.dev/
- **Replit Docs:** https://docs.replit.com/
- **Flutter Web:** https://flutter.dev/web

---

## 💡 Dicas Importantes

1. **Sempre use modo teste** no Firestore inicialmente
2. **Anote suas credenciais** em local seguro
3. **Faça backup** do projeto regularmente
4. **Teste offline** para ver cache funcionando
5. **Use Hot Reload** (`r` no console) para mudanças rápidas

---

**Tempo total:** 30-45 minutos  
**Custo:** R$ 0,00 (tudo gratuito)  
**Requisitos:** Apenas navegador + conta Google

---

**Próximo passo:** Veja [GUIA_FIREBASE_STUDIO_COMPLETO.md](GUIA_FIREBASE_STUDIO_COMPLETO.md) para instruções detalhadas.
