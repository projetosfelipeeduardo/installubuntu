#!/bin/bash

echo "🔍 Testando criação do usuário DEPLOY..."

# Verificar se o usuário deploy existe
if id "deploy" &>/dev/null; then
    echo "✅ Usuário deploy existe"
    
    # Verificar se o usuário tem acesso sudo
    if sudo -l -U deploy 2>/dev/null | grep -q "NOPASSWD: ALL"; then
        echo "✅ Usuário deploy tem acesso sudo"
    else
        echo "❌ Usuário deploy não tem acesso sudo"
    fi
    
    # Verificar se o diretório home existe
    if [[ -d "/home/deploy" ]]; then
        echo "✅ Diretório home do deploy existe"
    else
        echo "❌ Diretório home do deploy não existe"
    fi
    
    # Verificar se o usuário está no grupo sudo
    if groups deploy | grep -q sudo; then
        echo "✅ Usuário deploy está no grupo sudo"
    else
        echo "❌ Usuário deploy não está no grupo sudo"
    fi
    
    # Testar login do usuário
    if su - deploy -c "echo 'Teste de login bem-sucedido'" 2>/dev/null; then
        echo "✅ Login do usuário deploy funciona"
    else
        echo "❌ Login do usuário deploy falhou"
    fi
    
else
    echo "❌ Usuário deploy não existe"
fi

echo ""
echo "📋 Informações do usuário deploy:"
id deploy 2>/dev/null || echo "Usuário não encontrado"
echo ""
echo "📁 Conteúdo do diretório home:"
ls -la /home/deploy 2>/dev/null || echo "Diretório não encontrado" 