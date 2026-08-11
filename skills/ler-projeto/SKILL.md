---
name: ler-projeto
description: Ler e explicar profundamente um projeto ou repositório local, especialmente dentro de G:\Dev, com mapa arquitetural, fluxos, regras de negócio, algoritmos e evidências verificáveis. Usar quando o usuário invocar $ler-projeto ou pedir para entender, estudar, dissecar, mapear ou fazer onboarding de uma base de código inteira ou de uma área ampla. Não usar para uma edição pontual, busca de um único símbolo ou correção pequena.
---

# Ler projeto

Produzir uma leitura estrutural baseada no código, separando fatos, inferências e lacunas. Usar o fork local do Repomix como índice amplo; confirmar alegações importantes nos arquivos originais.

## Fluxo

1. Resolver o caminho absoluto do projeto. Se o nome for relativo, procurar primeiro em `G:\Dev`.
2. Ler `AGENTS.md` e instruções equivalentes aplicáveis. Se o projeto estiver em `G:\Dev`, consultar também `G:\Dev\PROJECTS.md`.
3. Fazer inventário rápido com `rg --files`, manifestos, arquivos de entrada, configuração, testes, build, persistência, documentação e histórico Git. Registrar explicitamente o que não existir. Não modificar o projeto durante uma leitura.
4. Executar o empacotador seguro:

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File <skill-dir>\scripts\pack-project.ps1 -ProjectPath <caminho> -Depth map
   ```

   Usar `-Depth full` somente quando a implementação detalhada couber no escopo. Usar `-Include` para limitar uma área ou tecnologia.
5. Pesquisar o XML antes de lê-lo em blocos. Localizar estrutura, pontos de entrada, módulos centrais, fronteiras, persistência, validação, side effects, jobs e testes.
6. Abrir os arquivos originais para confirmar cada fluxo ou regra importante e obter linhas citáveis. Nunca tratar nome de função, comentário ou README como prova suficiente da intenção do autor.
7. Para uma leitura arquitetural completa, seguir [o contrato do relatório](references/relatorio.md).

## Regras de evidência

- Rotular como **fato observado** somente o que estiver demonstrado por código, configuração, teste ou documentação explícita.
- Rotular como **inferência** explicações plausíveis que conectem evidências, incluindo a provável intenção de design.
- Rotular como **não determinado** o porquê histórico, trade-off ou regra de domínio que não esteja registrado.
- Citar caminhos e linhas dos arquivos originais; citar o XML apenas para métricas ou inventário.
- Comparar implementação e testes quando houver conflito. Declarar o conflito em vez de escolher silenciosamente um lado.
- Procurar divergências entre nomes, README, comentários e comportamento executado. Tratar código chamado “X” como evidência de nomenclatura, não como prova de que implementa X.
- Classificar a força da evidência, da maior para a menor: reprodução independente, teste automatizado executado, código executado, código inspecionado, documentação e comentário.
- Para matemática, reconstruir variáveis, unidades, domínio, invariantes e casos-limite. Preferir validação independente com valores conhecidos; não importar nem executar módulos do projeto apenas para validar uma leitura sem autorização específica.
- Encerrar com próximos arquivos a ler e perguntas que exigem contexto humano.

## Segurança e limpeza

- Passar sempre a configuração segura empacotada pela skill; não executar `repomix.config.js/ts` do projeto analisado.
- Manter a verificação de segredos habilitada. Não imprimir conteúdo suspeito ou credenciais.
- Interpretar “somente leitura” como não alterar o projeto analisado. A skill pode criar seu XML na pasta temporária informada pelo script.
- Remover o XML temporário ao concluir, salvo se o usuário pedir para mantê-lo.
