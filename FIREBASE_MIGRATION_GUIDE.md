# Guia de Migração Firebase/Firestore

## 📋 Passo a Passo Completo

### **PASSO 1: Configuração Inicial do Firebase**

#### 1.1 Criar Projeto no Firebase Console
1. Acesse: https://console.firebase.google.com/
2. Clique em **"Adicionar projeto"** ou **"Create a project"**
3. Nome do projeto: `lista-compras-app`
4. Aceite os termos e configure (pode desabilitar Google Analytics)
5. Clique em **"Criar projeto"**

#### 1.2 Habilitar Serviços Necessários

**Firestore Database:**
1. No menu lateral, vá em **"Firestore Database"**
2. Clique em **"Criar banco de dados"**
3. Escolha **"Iniciar no modo de teste"** (por enquanto)
4. Selecione a localização: **southamerica-east1 (São Paulo)**
5. Clique em **"Ativar"**

**Authentication:**
1. No menu lateral, vá em **"Authentication"**
2. Clique em **"Começar"**
3. Na aba **"Sign-in method"**, habilite:
   - **Email/Password** (clique e ative)

---

### **PASSO 2: Configurar Firebase CLI**

#### 2.1 Instalar Node.js (se não tiver)
- Download: https://nodejs.org/
- Instale a versão LTS

#### 2.2 Instalar Firebase CLI
Abra o PowerShell ou CMD e execute:
```powershell
npm install -g firebase-tools
```

#### 2.3 Fazer Login no Firebase
```powershell
firebase login
```
- Isso abrirá o navegador para autenticação
- Faça login com sua conta Google

#### 2.4 Instalar FlutterFire CLI
```powershell
dart pub global activate flutterfire_cli
```

**IMPORTANTE:** Certifique-se que o PATH do Dart está configurado.
Se o comando não funcionar, adicione ao PATH:
- Windows: `%USERPROFILE%\AppData\Local\Pub\Cache\bin`

---

### **PASSO 3: Configurar Firebase no Projeto Flutter**

#### 3.1 Navegar até o Diretório do Projeto
```powershell
cd "c:\Users\lutad\OneDrive\FMU\2025.02\COMPUTAÇÃO PARA DISPOSITIVOS MOVEIS\Aulas\códigos\lista_compras_app"
```

#### 3.2 Executar FlutterFire Configure
```powershell
flutterfire configure
```

Esse comando irá:
- Listar seus projetos Firebase
- Permitir selecionar o projeto `lista-compras-app`
- Perguntar quais plataformas configurar (escolha: **android, ios, web**)
- Gerar automaticamente o arquivo `firebase_options.dart`

#### 3.3 Instalar Dependências
```powershell
flutter pub get
```

---

### **PASSO 4: Estrutura do Firestore**

A estrutura de dados no Firestore será:

```
firestore/
├── users/
│   └── {userId}/
│       ├── email: string
│       ├── createdAt: timestamp
│       └── shopping_lists/ (subcoleção)
│           └── {listId}/
│               ├── name: string
│               ├── createdAt: timestamp
│               └── items/ (subcoleção)
│                   └── {itemId}/
│                       ├── name: string
│                       ├── quantity: number
│                       ├── isCompleted: boolean
│                       └── createdAt: timestamp
```

---

### **PASSO 5: Regras de Segurança do Firestore**

#### 5.1 Configurar Regras no Console
1. No Firebase Console, vá em **"Firestore Database"**
2. Clique na aba **"Regras"**
3. Substitua o conteúdo por:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Regra para usuários
    match /users/{userId} {
      // Permite ler e escrever apenas dados do próprio usuário
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Regras para listas de compras do usuário
      match /shopping_lists/{listId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
        
        // Regras para itens das listas
        match /items/{itemId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;
        }
      }
    }
  }
}
```

4. Clique em **"Publicar"**

---

### **PASSO 6: Atualizar o Código do App**

#### 6.1 Arquivos Criados/Modificados
Os seguintes arquivos foram criados para você:

1. **`lib/services/auth_service.dart`**
   - Implementa autenticação com Firebase Auth
   - Substitui a autenticação em memória

2. **`lib/services/firestore_service.dart`**
   - Gerencia operações CRUD no Firestore
   - Listas de compras e itens

3. **`lib/models/shopping_item.dart`**
   - Modelo de dados para itens
   - Métodos para converter de/para Firestore

4. **`lib/models/shopping_list.dart`**
   - Modelo de dados para listas
   - Métodos para converter de/para Firestore

5. **`lib/main.dart`** (será atualizado)
   - Inicialização do Firebase
   - Integração com os novos serviços

---

### **PASSO 7: Executar o App**

#### 7.1 Verificar Configuração
```powershell
flutter doctor
```

#### 7.2 Executar no Emulador/Dispositivo
```powershell
flutter run
```

**Para Web:**
```powershell
flutter run -d chrome
```

**Para Android:**
```powershell
flutter run -d android
```

---

### **PASSO 8: Testar Funcionalidades**

#### 8.1 Criar Conta
1. Abra o app
2. Clique em **"Não tem conta? Cadastre-se"**
3. Preencha email e senha (mínimo 6 caracteres)
4. Clique em **"Criar Conta"**

#### 8.2 Verificar no Firebase Console
1. Vá em **"Authentication"** → aba **"Users"**
2. Você verá o usuário criado

#### 8.3 Testar Listas de Compras
1. Faça login
2. Crie uma lista de compras
3. Adicione itens à lista
4. Vá no **Firestore Database** no console
5. Verifique que os dados foram salvos

---

### **PASSO 9: Modo Offline (Opcional)**

O Firestore suporta modo offline automaticamente. Para habilitar persistência:

```dart
// Já está configurado no firestore_service.dart
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
);
```

---

## 🚨 Problemas Comuns e Soluções

### **Erro: "firebase_options.dart não encontrado"**
**Solução:** Execute `flutterfire configure` novamente

### **Erro: "Firebase não inicializado"**
**Solução:** Certifique-se que `Firebase.initializeApp()` está no `main()`

### **Erro: "Permission denied"**
**Solução:** Verifique as regras de segurança do Firestore

### **Erro ao criar usuário**
**Solução:** 
- Verifique se Authentication está habilitado
- Senha deve ter mínimo 6 caracteres

### **Dados não aparecem no app**
**Solução:**
- Verifique a conexão com internet
- Verifique se o usuário está autenticado
- Olhe os logs no console

---

## 📱 Testando na IDE Online do Firebase

### Firebase Emulator Suite (Para testes locais)

#### 1. Instalar Emulator
```powershell
firebase init emulators
```

Selecione:
- Authentication Emulator
- Firestore Emulator

#### 2. Iniciar Emulators
```powershell
firebase emulators:start
```

#### 3. Configurar App para Usar Emulators
No arquivo `main.dart`, adicione (apenas para desenvolvimento):

```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  // APENAS PARA DESENVOLVIMENTO - Usar emulators locais
  if (kDebugMode) {
    FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
    FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
  }
  
  runApp(ShoppingApp());
}
```

#### 4. Acessar UI dos Emulators
Abra: http://localhost:4000

---

## 🎯 Próximos Passos

### Melhorias Sugeridas:

1. **Loading States**
   - Adicionar indicadores de carregamento
   - Tratamento de erros mais detalhado

2. **Validação de Dados**
   - Validar campos antes de enviar
   - Mensagens de erro amigáveis

3. **Compartilhamento de Listas**
   - Permitir múltiplos usuários em uma lista
   - Sincronização em tempo real

4. **Notificações**
   - Firebase Cloud Messaging
   - Lembretes de compras

5. **Analytics**
   - Rastrear uso do app
   - Métricas de engajamento

6. **Temas**
   - Modo escuro
   - Personalização de cores

---

## 📚 Recursos Adicionais

- [Documentação Firebase Flutter](https://firebase.google.com/docs/flutter/setup)
- [Firestore Docs](https://firebase.google.com/docs/firestore)
- [Firebase Auth Docs](https://firebase.google.com/docs/auth)
- [FlutterFire GitHub](https://github.com/firebase/flutterfire)

---

## ✅ Checklist de Migração

- [ ] Projeto criado no Firebase Console
- [ ] Firestore Database habilitado
- [ ] Authentication habilitado (Email/Password)
- [ ] Firebase CLI instalado
- [ ] FlutterFire CLI instalado
- [ ] `flutterfire configure` executado
- [ ] `firebase_options.dart` gerado
- [ ] Dependências instaladas (`flutter pub get`)
- [ ] Regras de segurança configuradas
- [ ] Código atualizado para usar Firebase
- [ ] App testado e funcionando
- [ ] Dados sincronizando com Firestore

---

**Última Atualização:** Outubro 2025
**Versão:** 1.0
