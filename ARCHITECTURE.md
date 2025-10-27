# 🏗️ Arquitetura do Projeto

## Visão Geral

Este documento descreve a arquitetura do aplicativo Lista de Compras integrado com Firebase/Firestore.

---

## 📊 Diagrama de Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                         FLUTTER APP                          │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌────────────────────────────────────────────────────┐    │
│  │                   PRESENTATION                      │    │
│  │  (UI Components / Widgets)                          │    │
│  ├────────────────────────────────────────────────────┤    │
│  │  • LoginPage                                        │    │
│  │  • RegisterPage                                     │    │
│  │  • HomePage                                         │    │
│  │  • ShoppingListDetailPage                           │    │
│  └────────────────────────────────────────────────────┘    │
│                          ▲                                   │
│                          │                                   │
│                          ▼                                   │
│  ┌────────────────────────────────────────────────────┐    │
│  │                    SERVICES                         │    │
│  │  (Business Logic)                                   │    │
│  ├────────────────────────────────────────────────────┤    │
│  │  • AuthService        • FirestoreService            │    │
│  │    - login()            - createShoppingList()      │    │
│  │    - register()         - getShoppingListsStream()  │    │
│  │    - logout()           - addItem()                 │    │
│  │    - resetPassword()    - updateItem()              │    │
│  └────────────────────────────────────────────────────┘    │
│                          ▲                                   │
│                          │                                   │
│                          ▼                                   │
│  ┌────────────────────────────────────────────────────┐    │
│  │                     MODELS                          │    │
│  │  (Data Structures)                                  │    │
│  ├────────────────────────────────────────────────────┤    │
│  │  • ShoppingList                                     │    │
│  │  • ShoppingItem                                     │    │
│  └────────────────────────────────────────────────────┘    │
│                                                              │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           │ Firebase SDK
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│                      FIREBASE BACKEND                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────────────┐    ┌──────────────────────────────┐  │
│  │  Authentication  │    │      Firestore Database       │  │
│  │                  │    │                               │  │
│  │  • Email/Pass    │    │  users/                       │  │
│  │  • User State    │    │    {userId}/                  │  │
│  │  • Sessions      │    │      shopping_lists/          │  │
│  │                  │    │        {listId}/              │  │
│  └──────────────────┘    │          items/               │  │
│                          │            {itemId}/          │  │
│                          └──────────────────────────────┘  │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🗂️ Estrutura de Pastas

```
lista_compras_app/
│
├── lib/
│   ├── main.dart                    # Ponto de entrada original
│   ├── main_firebase.dart           # Versão com Firebase (use esta)
│   │
│   ├── models/                      # Modelos de dados
│   │   ├── shopping_list.dart       # Modelo de lista de compras
│   │   └── shopping_item.dart       # Modelo de item
│   │
│   ├── services/                    # Serviços e lógica de negócios
│   │   ├── auth_service.dart        # Autenticação Firebase
│   │   └── firestore_service.dart   # Operações Firestore
│   │
│   └── firebase_options.dart        # Config Firebase (gerado auto)
│
├── android/                         # Configurações Android
├── ios/                             # Configurações iOS
├── web/                             # Configurações Web
├── windows/                         # Configurações Windows
│
├── firestore.rules                  # Regras de segurança Firestore
├── pubspec.yaml                     # Dependências do projeto
├── FIREBASE_MIGRATION_GUIDE.md      # Guia completo de migração
├── QUICK_START.md                   # Guia rápido
├── ARCHITECTURE.md                  # Este arquivo
└── setup_firebase.ps1               # Script de setup automatizado
```

---

## 🔄 Fluxo de Dados

### **1. Autenticação**

```
User Input (Email/Password)
    ↓
LoginPage / RegisterPage
    ↓
AuthService
    ↓
Firebase Authentication
    ↓
User State Change
    ↓
AuthWrapper (StreamBuilder)
    ↓
HomePage (if authenticated)
```

### **2. Leitura de Dados (Real-time)**

```
HomePage Widget
    ↓
FirestoreService.getShoppingListsStream()
    ↓
Firestore Database Query
    ↓
Stream<List<ShoppingList>>
    ↓
StreamBuilder
    ↓
UI Update (Real-time)
```

### **3. Escrita de Dados**

```
User Action (Create/Update/Delete)
    ↓
UI Event Handler
    ↓
FirestoreService Method
    ↓
Firestore Write Operation
    ↓
Stream Update (Automatic)
    ↓
UI Update (Real-time)
```

---

## 📦 Camadas da Aplicação

### **1. Presentation Layer (UI)**

**Responsabilidades:**
- Renderizar interface do usuário
- Capturar eventos do usuário
- Exibir feedback (loading, erros, sucesso)
- Gerenciar estado local da UI

**Componentes Principais:**
- `LoginPage` - Tela de login
- `RegisterPage` - Tela de cadastro
- `HomePage` - Lista de listas de compras
- `ShoppingListDetailPage` - Detalhes e itens da lista

**Padrões Utilizados:**
- StatefulWidget para gerenciamento de estado local
- StreamBuilder para dados em tempo real
- Form validation

### **2. Service Layer (Business Logic)**

**Responsabilidades:**
- Implementar lógica de negócios
- Intermediar comunicação com Firebase
- Gerenciar estado da aplicação
- Tratamento de erros

**Serviços:**

**AuthService:**
- Gerenciamento de autenticação
- Login/Register/Logout
- Recuperação de senha
- Gerenciamento de sessão

**FirestoreService:**
- CRUD de listas de compras
- CRUD de itens
- Queries e filtros
- Sincronização em tempo real

### **3. Model Layer (Data)**

**Responsabilidades:**
- Definir estruturas de dados
- Serialização/Deserialização (Firestore ↔️ Dart)
- Validação de dados
- Transformações de dados

**Modelos:**

**ShoppingList:**
```dart
- id: String
- name: String
- createdAt: DateTime
- itemCount: int
- completedCount: int
```

**ShoppingItem:**
```dart
- id: String
- name: String
- quantity: int
- isCompleted: bool
- createdAt: DateTime
```

---

## 🔐 Segurança

### **Regras de Segurança Firestore**

```javascript
// Estrutura de segurança em camadas
users/{userId}
  ↓ Verifica: auth.uid == userId
  shopping_lists/{listId}
    ↓ Valida: campos obrigatórios e tipos
    items/{itemId}
      ↓ Valida: limites de valores
```

**Proteções Implementadas:**
1. ✅ Autenticação obrigatória
2. ✅ Isolamento de dados por usuário
3. ✅ Validação de tipos de dados
4. ✅ Limites de caracteres e valores
5. ✅ Prevenção de acessos não autorizados

---

## 🔄 Estado e Sincronização

### **Gerenciamento de Estado**

**Padrão Utilizado:** StreamBuilder + Firebase Streams

**Vantagens:**
- ✅ Sincronização automática em tempo real
- ✅ Atualizações reativas
- ✅ Menos código boilerplate
- ✅ Cache offline automático

**Fluxo:**
```
Firestore Change
    ↓
Stream Update
    ↓
StreamBuilder Rebuild
    ↓
UI Update
```

### **Offline Support**

O Firestore tem suporte offline nativo habilitado:

```dart
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
);
```

**Comportamento Offline:**
1. Dados são cacheados localmente
2. Operações são enfileiradas
3. Sincronização automática quando online
4. UI permanece responsiva

---

## 🎯 Padrões de Design Utilizados

### **1. Repository Pattern**
- Serviços (AuthService, FirestoreService) atuam como repositórios
- Abstraem lógica de acesso a dados
- Facilitam testes e manutenção

### **2. Observer Pattern**
- Streams do Firebase
- StreamBuilder para reagir a mudanças
- Observadores são atualizados automaticamente

### **3. Singleton Pattern**
- Instâncias únicas de serviços
- Firebase SDK usa singleton internamente

### **4. Factory Pattern**
- Métodos `fromFirestore()` nos modelos
- Criam objetos a partir de documentos Firestore

---

## 📈 Escalabilidade

### **Pontos Fortes:**
1. ✅ Firestore escala automaticamente
2. ✅ Queries eficientes com índices
3. ✅ Cache local reduz chamadas
4. ✅ Suporte a operações em lote

### **Considerações Futuras:**

**Se o app crescer:**
1. Implementar paginação (limit/startAfter)
2. Usar índices compostos para queries complexas
3. Considerar Cloud Functions para lógica server-side
4. Implementar caching mais agressivo
5. Considerar sharding de dados grandes

---

## 🧪 Testabilidade

### **Estratégia de Testes:**

**1. Testes Unitários:**
- Modelos (serialização/deserialização)
- Métodos dos serviços (com mocks)
- Validações de formulários

**2. Testes de Integração:**
- Fluxos completos (login → criar lista → adicionar item)
- Integração com Firebase (usando emulators)

**3. Testes de Widget:**
- Comportamento de UI
- Interações do usuário
- Renderização de estados

**Setup de Testes:**
```dart
// Mock Firebase para testes
void main() {
  setupFirebaseAuthMocks();
  setupFirestoreMocks();
  
  testWidgets('Login test', (tester) async {
    // Test code
  });
}
```

---

## 🔧 Manutenção e Debugging

### **Logs e Monitoring:**

**1. Logs de Desenvolvimento:**
```dart
// Habilitar logs Firebase
FirebaseFirestore.instance.settings = Settings(
  persistenceEnabled: true,
  cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
);
```

**2. Firebase Console:**
- Monitorar autenticações
- Visualizar dados do Firestore
- Analisar performance
- Verificar regras de segurança

**3. Crashlytics (Futuro):**
```dart
// Rastrear crashes
FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
```

---

## 🚀 Performance

### **Otimizações Implementadas:**

1. **Lazy Loading:** Apenas dados necessários são carregados
2. **Caching:** Firestore cache local ativado
3. **Queries Eficientes:** Ordenação e filtros no servidor
4. **Batch Operations:** Operações em lote quando possível

### **Métricas de Performance:**

**Targets:**
- Tempo de login: < 2s
- Carregamento de listas: < 1s
- Sincronização: Real-time
- Tempo de resposta UI: < 100ms

---

## 📚 Dependências Principais

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Firebase Core (obrigatório)
  firebase_core: ^2.24.2
  
  # Autenticação
  firebase_auth: ^4.15.3
  
  # Banco de dados
  cloud_firestore: ^4.13.6
```

**Versões Compatíveis:**
- Flutter SDK: >= 2.17.6
- Dart SDK: >= 2.17.6

---

## 🔄 Ciclo de Vida

### **Inicialização do App:**

```dart
1. main() async
2. WidgetsFlutterBinding.ensureInitialized()
3. Firebase.initializeApp()
4. runApp(ShoppingApp())
5. AuthWrapper verifica estado de auth
6. Navega para LoginPage ou HomePage
```

### **Ciclo de Autenticação:**

```dart
1. Usuário faz login/register
2. AuthService atualiza FirebaseAuth
3. authStateChanges stream emite novo User
4. AuthWrapper detecta mudança
5. Rebuild para HomePage
```

### **Ciclo de Dados:**

```dart
1. Widget monta com StreamBuilder
2. Stream se conecta ao Firestore
3. Dados iniciais carregados (cache + servidor)
4. Qualquer mudança no Firestore
5. Stream emite novo snapshot
6. StreamBuilder rebuilda widget
```

---

## 🎓 Melhores Práticas Implementadas

1. ✅ Separação de responsabilidades (UI/Logic/Data)
2. ✅ Código reutilizável (Services/Models)
3. ✅ Tratamento de erros robusto
4. ✅ Validação de entrada do usuário
5. ✅ Feedback visual (loading, erros, sucesso)
6. ✅ Segurança em primeiro lugar
7. ✅ Código documentado e comentado
8. ✅ Nomenclatura consistente e clara

---

## 📖 Recursos para Aprendizado

### **Conceitos Importantes:**

1. **Flutter State Management**
   - StatefulWidget vs StatelessWidget
   - StreamBuilder e FutureBuilder
   
2. **Firebase Firestore**
   - Documentos e Coleções
   - Queries e Índices
   - Regras de Segurança
   
3. **Firebase Authentication**
   - Provedores de autenticação
   - Gerenciamento de sessão
   - Tokens e refresh

4. **Dart Async/Await**
   - Futures
   - Streams
   - Error handling

---

**Versão:** 1.0  
**Última Atualização:** Outubro 2025  
**Mantenedor:** Equipe de Desenvolvimento
