# ✅ GUIA DEFINITIVO: Como Importar do GitHub SEM PERDER DADOS

## 🎯 PROBLEMA RESOLVIDO

**Antes:** Usuários criados eram perdidos ao exportar/importar
**Agora:** Sistema restaura automaticamente tudo ao iniciar

---

## 🔄 FLUXO CORRETO (AUTOMATIZADO)

### 📤 ANTES DE EXPORTAR (no projeto antigo)

```bash
# 1. Fazer backup de TUDO (usuários, configs, labels)
npm run backup:config

# 2. Commitar e enviar para GitHub
git add data/config-backup.json
git commit -m "Backup antes de exportar"
git push
```

### 📥 DEPOIS DE IMPORTAR (no projeto novo)

```bash
# NADA! O sistema restaura automaticamente! 🎉
```

**O `start.sh` agora detecta automaticamente:**
- ✅ Se existe `data/config-backup.json`
- ✅ Se o banco está vazio
- ✅ Restaura tudo automaticamente ao iniciar

---

## 📊 O QUE É SALVO E RESTAURADO

### ✅ Dados de Usuários (PRINCIPAL)
- **users**: Todos os usuários com emails, senhas hash, roles
- **clients**: Todos os clientes/tenants

### ✅ Configurações de Integrações (17 tabelas)
- **Evolution API** (WhatsApp Business)
- **Supabase** (formulários)
- **Redis** (cache)
- **Google Calendar**
- **Pluggy** (bancos)
- **N8N** (automações)
- **Sentry** (monitoramento)
- **Resend** (emails)
- **Cloudflare** (CDN)
- **Better Stack** (logs)

### ✅ Dados do Sistema
- **whatsapp_labels**: 7 etiquetas padrão + suas customizadas
- **app_settings**: Configurações gerais

---

## 🔧 COMANDOS MANUAIS (se necessário)

### Backup Manual
```bash
npm run backup:config
```

Cria/atualiza: `data/config-backup.json`

### Restore Manual
```bash
npm run restore:config
```

Restaura de: `data/config-backup.json`

### Validar Configurações
```bash
npm run validate:config
```

Verifica se backup está válido

---

## 📝 LOGS IMPORTANTES

Ao iniciar o servidor, você verá:

### ✅ Restore Automático Executado
```
🔍 Backup detectado, verificando se precisa restaurar...
📦 Banco vazio detectado - restaurando backup automaticamente...
   ✅ Contato inicial (hsl(0, 0%, 70%)) - Ordem: 1
   ...
   👥 Usuários: 2 registro(s) restaurados
   🏢 Clientes: 2 registro(s) restaurados
✅ Restore automático concluído!
```

### ℹ️ Banco Já Tem Dados
```
🔍 Backup detectado, verificando se precisa restaurar...
✅ Banco já tem dados (2 usuários) - pulando restore
```

---

## 🎓 POR QUE FUNCIONAVA ANTES E PAROU?

### ❌ Problema Antigo (Manual)
1. Importava do GitHub
2. Arquivo `data/config-backup.json` vinha junto
3. **MAS** você tinha que rodar `npm run restore:config` manualmente
4. Se esquecesse → banco vazio → servidor criava backup vazio → sobrescrevia o bom

### ✅ Solução Nova (Automática)
1. Importa do GitHub
2. Arquivo `data/config-backup.json` vem junto
3. **`start.sh` detecta banco vazio e restaura automaticamente!** 🎉
4. Impossível esquecer → sempre restaura → nunca perde dados

---

## 🚨 IMPORTANTE: O QUE NÃO É SALVO

❌ **Dados de produção/runtime:**
- Formulários submetidos pelos usuários
- Chats do WhatsApp
- Eventos do Google Calendar sincronizados
- Dados financeiros do Pluggy

✅ **Apenas configurações e credenciais:**
- Quem tem acesso (usuários)
- Como acessar (credenciais das APIs)
- Como está configurado (settings)

**Dados de produção ficam no Supabase/Redis/etc e não são afetados!**

---

## 💡 DICAS PROFISSIONAIS

### 1️⃣ Sempre Fazer Backup Antes de Exportar
```bash
npm run backup:config
git add data/config-backup.json
git commit -m "Backup $(date +%Y-%m-%d)"
git push
```

### 2️⃣ Validar Após Importar
```bash
# Esperar servidor iniciar e então verificar
echo "SELECT email, name FROM users;" | psql $DATABASE_URL
```

### 3️⃣ Criar Usuários Novos
```bash
npm run usuario:criar
```
Depois de criar → **sempre fazer backup!**

---

## 🎯 RESUMO EXECUTIVO

| Ação | Comando | Automático? |
|------|---------|-------------|
| Fazer backup | `npm run backup:config` | ❌ Manual |
| Exportar para GitHub | `git push` | ❌ Manual |
| Importar do GitHub | Clone | ✅ Automático |
| Restaurar backup | `npm run restore:config` | ✅ **AUTOMÁTICO no start.sh!** |

**Resultado:** Zero chance de perder dados! 🎉

---

## 📞 SUPORTE

Se após importar não vir os usuários:
1. Verificar se `data/config-backup.json` existe
2. Checar logs do servidor no início
3. Rodar manualmente: `npm run restore:config`

---

**Última atualização:** Novembro 2025 - Sistema de restore automático implementado
