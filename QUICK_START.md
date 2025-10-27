# 🚀 Quick Start - Firebase Integration

## Comandos Rápidos

### 1. Instalar Firebase CLI
```powershell
npm install -g firebase-tools
```

### 2. Login no Firebase
```powershell
firebase login
```

### 3. Instalar FlutterFire CLI
```powershell
dart pub global activate flutterfire_cli
```

### 4. Configurar Firebase no Projeto
```powershell
cd "c:\Users\lutad\OneDrive\FMU\2025.02\COMPUTAÇÃO PARA DISPOSITIVOS MOVEIS\Aulas\códigos\lista_compras_app"
flutterfire configure
```

### 5. Instalar Dependências
```powershell
flutter pub get
```

### 6. Substituir main.dart
Renomeie os arquivos:
```powershell
# Backup do original
mv lib\main.dart lib\main_original.dart

# Usar versão Firebase
mv lib\main_firebase.dart lib\main.dart
```

Ou simplesmente substitua o conteúdo de `lib/main.dart` pelo conteúdo de `lib/main_firebase.dart`.

### 7. Executar App
```powershell
flutter run
```

---

## 📋 Checklist de Configuração

Antes de executar o app, certifique-se de:

### No Firebase Console (https://console.firebase.google.com/)

- [x] Projeto criado
- [x] **Firestore Database** habilitado
  - Modo: Teste (ou com regras customizadas)
  - Localização: southamerica-east1 (São Paulo)
- [x] **Authentication** habilitado
  - Provedor: Email/Password ativado
- [x] **Regras de Segurança** configuradas
  - Use o arquivo `firestore.rules` fornecido

### No Projeto Local

- [x] Firebase CLI instalado
- [x] FlutterFire CLI instalado
- [x] `flutterfire configure` executado
- [x] Arquivo `firebase_options.dart` gerado
- [x] Dependências instaladas (`flutter pub get`)
- [x] `main.dart` atualizado com código Firebase

---

## 🔥 Configurar Regras do Firestore

### Opção 1: Via Console (Recomendado para Iniciantes)
1. Acesse: https://console.firebase.google.com/
2. Selecione seu projeto
3. Vá em **Firestore Database** → **Regras**
4. Copie o conteúdo do arquivo `firestore.rules`
5. Cole e clique em **Publicar**

### Opção 2: Via Firebase CLI
```powershell
firebase deploy --only firestore:rules
```

---

## 🧪 Testar o App

### 1. Criar Conta
```
Email: teste@exemplo.com
Senha: 123456
```

### 2. Verificar no Console
- Vá em **Authentication** → Veja o usuário criado
- Vá em **Firestore Database** → Veja os dados salvos

### 3. Testar Funcionalidades
- ✅ Criar lista de compras
- ✅ Adicionar itens
- ✅ Marcar como concluído
- ✅ Deletar itens/listas
- ✅ Logout/Login

---

## 📱 Executar em Diferentes Plataformas

### Android
```powershell
flutter run -d android
```

### iOS (Mac apenas)
```powershell
flutter run -d ios
```

### Web
```powershell
flutter run -d chrome
```

### Windows
```powershell
flutter run -d windows
```

---

## 🐛 Solução de Problemas Comuns

### Erro: "firebase_options.dart not found"
```powershell
flutterfire configure
```

### Erro: "MissingPluginException"
```powershell
flutter clean
flutter pub get
# Reinicie o app/emulador
```

### Erro: "FirebaseException: [permission-denied]"
- Verifique as regras do Firestore
- Certifique-se que o usuário está autenticado

### Erro ao criar usuário
- Senha deve ter pelo menos 6 caracteres
- Verifique se Email/Password está habilitado no Authentication

### App não sincroniza com Firestore
- Verifique conexão com internet
- Verifique se Firebase foi inicializado corretamente
- Veja logs: `flutter run --verbose`

---

## 📊 Estrutura de Dados no Firestore

```
users/
  {userId}/
    email: string
    createdAt: timestamp
    
    shopping_lists/ (subcoleção)
      {listId}/
        name: string
        createdAt: timestamp
        itemCount: number
        completedCount: number
        
        items/ (subcoleção)
          {itemId}/
            name: string
            quantity: number
            isCompleted: boolean
            createdAt: timestamp
```

---

## 🔐 Segurança

### Regras Importantes:
1. ✅ Apenas usuários autenticados podem acessar dados
2. ✅ Usuários só podem acessar seus próprios dados
3. ✅ Validação de tipos e tamanhos de dados
4. ✅ Limite de caracteres para nomes (100 para listas, 200 para itens)
5. ✅ Quantidade deve ser entre 1 e 9999

### **NUNCA:**
- ❌ Use `allow read, write: if true;` em produção
- ❌ Deixe dados sensíveis no código
- ❌ Compartilhe chaves de API publicamente

---

## 📚 Recursos Adicionais

- [Documentação Oficial Firebase Flutter](https://firebase.google.com/docs/flutter/setup)
- [FlutterFire GitHub](https://github.com/firebase/flutterfire)
- [Firestore Security Rules](https://firebase.google.com/docs/firestore/security/get-started)
- [Firebase Console](https://console.firebase.google.com/)

---

## 💡 Próximas Melhorias

### Features Sugeridas:
- [ ] Modo offline aprimorado
- [ ] Compartilhamento de listas entre usuários
- [ ] Notificações push
- [ ] Categorias de itens
- [ ] Histórico de compras
- [ ] Exportar/Importar listas
- [ ] Tema escuro
- [ ] Suporte a múltiplos idiomas
- [ ] Analytics de uso

### Melhorias Técnicas:
- [ ] Testes unitários
- [ ] Testes de integração
- [ ] CI/CD
- [ ] Error tracking (Sentry/Crashlytics)
- [ ] Performance monitoring
- [ ] A/B testing

---

## 📞 Suporte

Para mais informações, consulte:
- `FIREBASE_MIGRATION_GUIDE.md` - Guia completo de migração
- `README.md` - Documentação geral do projeto

---

**Versão:** 1.0  
**Última atualização:** Outubro 2025
