# Solução para Problema do Usuário DEPLOY

## Problema Identificado

O problema estava na ordem das operações e na definição das variáveis durante a instalação. Especificamente:

1. **Variável `mysql_root_password` não estava sendo salva corretamente** no arquivo `config`
2. **Falta de validação da senha** durante a entrada do usuário
3. **Ausência de verificações de erro** na criação do usuário

## Correções Implementadas

### 1. Melhorias no Script Principal (`installubuntu`)

- ✅ Adicionada verificação e atualização do arquivo `config` após `inquiry_options()`
- ✅ Implementada validação da variável `mysql_root_password`
- ✅ Adicionado fallback para senha padrão se necessário
- ✅ Recarregamento das variáveis do config após atualização

### 2. Melhorias na Função `system_create_user()` (`lib/_system.sh`)

- ✅ Adicionadas verificações de senha antes da criação do usuário
- ✅ Implementada validação de login após criação
- ✅ Adicionadas mensagens de erro mais claras
- ✅ Melhor tratamento de erros

### 3. Melhorias na Função `get_mysql_root_password()` (`lib/_inquiry.sh`)

- ✅ Implementada entrada de senha oculta (não mostra caracteres)
- ✅ Adicionadas validações de senha:
  - Senha não pode estar vazia
  - Senha deve ter pelo menos 6 caracteres
  - Senha não pode conter caracteres especiais problemáticos
- ✅ Loop de validação até senha válida

## Como Usar

### 1. Execute o Script de Instalação

```bash
sudo ./installubuntu
```

### 2. Durante a Instalação

- Quando solicitado, insira uma senha para o usuário DEPLOY
- A senha deve ter pelo menos 6 caracteres
- Evite caracteres especiais como aspas e barras invertidas
- O script agora validará a senha e salvará corretamente

### 3. Verificação (Opcional)

Após a instalação, você pode executar o script de teste:

```bash
sudo ./test_deploy_user.sh
```

## Verificações Automáticas

O script agora inclui verificações automáticas:

- ✅ Verifica se a senha foi definida
- ✅ Valida o formato da senha
- ✅ Testa o login do usuário após criação
- ✅ Verifica permissões sudo
- ✅ Confirma criação do diretório home

## Senha Padrão

Se nenhuma senha for fornecida, o script usará a senha padrão: `whatsbot123`

## Logs de Erro

Se houver problemas, verifique:

1. **Arquivo de configuração**: `/path/to/instalador-digitalzap/config`
2. **Logs do sistema**: `sudo journalctl -u ssh`
3. **Permissões sudo**: `sudo cat /etc/sudoers.d/deploy`

## Comandos Úteis para Debug

```bash
# Verificar se o usuário existe
id deploy

# Verificar permissões sudo
sudo -l -U deploy

# Testar login
su - deploy

# Verificar diretório home
ls -la /home/deploy

# Verificar grupos do usuário
groups deploy
```

## Estrutura do Arquivo Config

O arquivo `config` agora deve conter:

```
deploy_password=whatsbot123
mysql_root_password=sua_senha_aqui
db_pass=3PDTleNftG3hfREtysleqHx61bgyKO89z2wIQ2Guw7M=
```

## Notas Importantes

- O script deve ser executado como **root** (sudo)
- A senha do usuário DEPLOY será a mesma para o banco de dados
- Evite caracteres especiais na senha para evitar problemas
- O usuário DEPLOY terá acesso sudo sem senha 