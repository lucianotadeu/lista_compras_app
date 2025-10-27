# 📱 Lista de Compras - Firebase Online

> Aplicativo de lista de compras com Firebase, desenvolvido em Flutter.  
> **🆕 MODO ONLINE:** Configure e execute 100% no navegador, sem instalação!

---

## ⚡ Início Rápido (30 minutos)

### 🌐 Opção 1: Desenvolvimento Online (RECOMENDADO)

**Sem instalar NADA no computador:**

```
1. Firebase Console (15 min)
   └─ https://console.firebase.google.com/
   
2. Project IDX (15 min)
   └─ https://idx.google.com/
   
3. Executar e testar (navegador)
   └─ 🎉 Pronto!
```

📖 **Guia completo:** [COMECE_AQUI_ONLINE.md](COMECE_AQUI_ONLINE.md)

---

### 💻 Opção 2: Desenvolvimento Local (Tradicional)

**Requer instalações locais:**
- Node.js
- Flutter SDK
- Firebase CLI
- Editor de código

📖 **Guia completo:** [RESUMO_PASSOS_FIREBASE.md](RESUMO_PASSOS_FIREBASE.md)

---

## 🎯 Funcionalidades

✅ **Autenticação**
- Login com email/senha
- Registro de novos usuários
- Logout

✅ **Listas de Compras**
- Criar múltiplas listas
- Renomear listas
- Excluir listas
- Contadores automáticos

✅ **Itens**
- Adicionar itens com quantidade
- Marcar como completo/incompleto
- Editar itens
- Excluir itens

✅ **Sincronização**
- Tempo real entre dispositivos
- Funciona offline
- Sincroniza automaticamente

---

## 🏗️ Tecnologias

- **Flutter** 3.x - Framework UI
- **Firebase Auth** - Autenticação
- **Cloud Firestore** - Banco de dados NoSQL
- **Dart** 2.17+ - Linguagem

---

## 📚 Documentação

### 🆕 Para Começar Online (SEM INSTALAÇÃO)

1. **[COMECE_AQUI_ONLINE.md](COMECE_AQUI_ONLINE.md)** ⭐
   - Guia passo a passo super didático
   - 3 passos principais
   - 30-45 minutos total

2. **[FIREBASE_STUDIO_QUICKSTART.md](FIREBASE_STUDIO_QUICKSTART.md)**
   - Referência rápida
   - Comandos essenciais
   - Troubleshooting

3. **[GUIA_FIREBASE_STUDIO_COMPLETO.md](GUIA_FIREBASE_STUDIO_COMPLETO.md)**
   - Guia completo e detalhado
   - Todas as configurações
   - Debug avançado

### 💻 Para Desenvolvimento Local

1. **[GUIA_FIREBASE_CONSOLE.md](GUIA_FIREBASE_CONSOLE.md)**
   - Configuração no Firebase Console
   
2. **[RESUMO_PASSOS_FIREBASE.md](RESUMO_PASSOS_FIREBASE.md)**
   - Setup local completo
   
3. **[FIREBASE_CHECKLIST.md](FIREBASE_CHECKLIST.md)**
   - Checklist interativo

### 📖 Documentação Avançada

1. **[ARCHITECTURE.md](ARCHITECTURE.md)**
   - Arquitetura do sistema
   - Padrões de design
   - Fluxo de dados

2. **[FIREBASE_MIGRATION_GUIDE.md](FIREBASE_MIGRATION_GUIDE.md)**
   - Guia de migração detalhado
   - Emulators e testes

3. **[INDICE.md](INDICE.md)**
   - Índice completo da documentação
   - Trilhas de aprendizado

---

## 📊 Estrutura do Projeto

```
lista_compras_app/
├── lib/
│   ├── main.dart                    # App principal
│   ├── firebase_options.dart        # Configurações Firebase
│   │
│   ├── models/
│   │   ├── shopping_list.dart       # Modelo de Lista
│   │   └── shopping_item.dart       # Modelo de Item
│   │
│   └── services/
│       ├── auth_service.dart        # Autenticação
│       └── firestore_service.dart   # Firestore
│
├── firestore.rules                  # Regras de segurança
└── pubspec.yaml                     # Dependências
```

---

## 🔐 Segurança

O projeto implementa regras de segurança no Firestore:

- ✅ Apenas usuários autenticados acessam dados
- ✅ Cada usuário acessa apenas seus próprios dados
- ✅ Validação de tipos e tamanhos de campos
- ✅ Proteção contra acesso não autorizado

Veja: [firestore.rules](firestore.rules)

---

## 🧪 Testar o App

### No Modo Online (Replit)

1. Clique em **Run** ▶️
2. Aguarde compilação (2-3 min)
3. Use no preview do navegador

### No Modo Local

```bash
# Web
flutter run -d chrome

# Android
flutter run -d android

# Windows
flutter run -d windows
```

### Credenciais de Teste

Usuário criado na configuração:
- **Email:** `teste@exemplo.com`
- **Password:** `123456`

---

## 🚀 Deploy

### Firebase Hosting (Web)

```bash
# Build
flutter build web

# Deploy via Firebase Console
Hosting → Deploy → Selecionar pasta build/web
```

### Replit Deploy

1. Botão **"Deploy"** no Replit
2. Configure domínio (opcional)
3. App disponível em: `https://seu-projeto.repl.co`

---

## 🐛 Problemas Comuns

### ❌ "Cannot find firebase_core"
```bash
flutter pub get
```

### ❌ "Permission denied"
- Verifique regras de segurança publicadas
- Confirme que está autenticado

### ❌ "Invalid API key"
- Verifique `firebase_options.dart`
- Copie credenciais novamente do Firebase Console

📖 **Mais soluções:** [FIREBASE_STUDIO_QUICKSTART.md#problemas-comuns](FIREBASE_STUDIO_QUICKSTART.md)

---

## 🌟 IDEs Online Suportadas

| IDE | Plano Gratuito | Recomendação |
|-----|----------------|--------------|
| **Project IDX** | ✅ Ilimitado | ⭐⭐⭐⭐⭐ **MELHOR ESCOLHA!** |
| **Gitpod** | 50h/mês | ⭐⭐⭐⭐ IDE completa |
| **GitHub Codespaces** | 60h/mês | ⭐⭐⭐⭐ Integração GitHub |
| **Replit** | ✅ Ilimitado | ⭐⭐⭐ Mais simples |

### Por que Project IDX?
- ✅ **Integração Firebase automática** com `flutterfire configure`
- ✅ Flutter e Dart já configurados
- ✅ Hot Reload super rápido
- ✅ Colaboração em tempo real
- ✅ Do Google, para desenvolvedores

---

## 💰 Custos

### Firebase (Spark Plan - Gratuito)
- ✅ 50k leituras/dia
- ✅ 20k escritas/dia
- ✅ 1GB armazenamento
- ✅ Usuários ilimitados

### Project IDX (Gratuito)
- ✅ Workspaces ilimitados
- ✅ Recursos generosos
- ✅ Flutter/Dart pré-configurados
- ✅ Firebase integrado
- ✅ Sem limites de tempo

**Total: R$ 0,00** 🎉

---

## 📖 Tutoriais em Vídeo

*Em breve: links para vídeos explicativos*

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Para contribuir:

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/MinhaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona MinhaFeature'`)
4. Push para a branch (`git push origin feature/MinhaFeature`)
5. Abra um Pull Request

---

## 📝 Licença

Este projeto é desenvolvido para fins educacionais.

---

## 👨‍🏫 Curso

**Disciplina:** Computação para Dispositivos Móveis  
**Instituição:** FMU  
**Período:** 2025.1

---

## 📞 Suporte

- 📚 Documentação completa em: [INDICE.md](INDICE.md)
- 🐛 Issues: Veja troubleshooting nos guias
- 💬 Discussões: Use os Issues do GitHub

---

## ✨ Próximas Funcionalidades

- [ ] Compartilhar listas com outros usuários
- [ ] Notificações push
- [ ] Categorias de produtos
- [ ] Fotos de produtos
- [ ] Modo escuro
- [ ] Múltiplos idiomas
- [ ] Analytics de uso

---

## 🎓 Aprendizado

Ao completar este projeto, você aprenderá:

✅ Firebase Authentication  
✅ Cloud Firestore (NoSQL)  
✅ Flutter para múltiplas plataformas  
✅ Estado e gerenciamento de dados  
✅ Sincronização em tempo real  
✅ Regras de segurança  
✅ Desenvolvimento online (IDEs na nuvem)  
✅ Deploy de aplicações web  

---

## 🏆 Créditos

Desenvolvido como material didático para a disciplina de Computação para Dispositivos Móveis.

---

**Bons estudos e boa codificação!** 🚀

**Comece agora:** [COMECE_AQUI_ONLINE.md](COMECE_AQUI_ONLINE.md) ⭐
