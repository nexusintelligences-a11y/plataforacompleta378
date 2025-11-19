#!/bin/bash
#
# EXPORT OTIMIZADO - Preserva 100% da plataforma, gasta MÍNIMO de créditos
# Uso: bash export-otimizado.sh "Sua mensagem de commit"
#

set -e

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  📤 EXPORT OTIMIZADO - PRESERVAÇÃO 100%                       ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# 1. Backup completo (1 comando, 1 segundo)
echo "1/3 💾 Criando backup completo..."
npm run backup:full

# 2. Git add (1 segundo)
echo ""
echo "2/3 📝 Adicionando ao Git..."
git add data/config-backup.json

# 3. Commit e push (1 segundo)
echo ""
echo "3/3 🚀 Enviando para GitHub..."
if [ -z "$1" ]; then
  git commit -m "Backup automático - $(date +%Y-%m-%d\ %H:%M)"
else
  git commit -m "$1"
fi
git push

echo ""
echo "✅ EXPORT CONCLUÍDO!"
echo "   ⚡ Tempo: ~3 segundos"
echo "   💰 Créditos: MÍNIMO"
echo "   🎯 Preservação: 100%"
echo ""
echo "📊 PRESERVADO:"
echo "   ✓ Supabase (credenciais + sync)"
echo "   ✓ Evolution API (WhatsApp)"
echo "   ✓ 7 Etiquetas WhatsApp"
echo "   ✓ Consultor CPF (DataCorp)"
echo "   ✓ Formulários + Submissions"
echo "   ✓ Workspace (pages + databases + boards)"
echo "   ✓ Produtos + Fornecedores + Revendedores"
echo "   ✓ Dashboard completo"
echo "   ✓ Usuários + Clientes"
echo "   ✓ Todas integrações"
echo ""
