# AGENTS.md

## Objetivo do Repositório
Manter um currículo em LaTeX limpo, modular, estritamente de 1 página e compatível com sistemas ATS.

## Regras Obrigatórias
1. **Fonte única de verdade:** Nunca invente tecnologias, datas, métricas ou experiências. Use exclusivamente os dados presentes em `context/perfil-completo.md`.
2. **Limite de página:** O PDF final deve ter **exatamente 1 página**. Se ultrapassar, ajuste espaçamentos ou sintetize os textos antes de finalizar.
3. **Edição modular:** Ao alterar conteúdo, edite apenas o arquivo correspondente em `src/sections/`. Evite mexer em `src/style/` sem solicitação explícita.
4. **Padrão de escrita:**
   - Use verbos de ação no início dos tópicos de projetos (ex: *Desenvolvi*, *Implementei*, *Integrei*).
   - Mantenha o português revisado, sem erros de digitação ou palavras quebradas.
   - Evite elementos visuais que quebrem ATS (barras de progresso, tabelas complexas para texto corrido ou texto em imagem).
5. **Adaptação para vagas:** Quando `context/vaga-alvo.md` estiver preenchido, priorize as palavras-chave e projetos mais aderentes à vaga sem remover fatos verdadeiros nem exagerar competências.

## Validação após Edições
Sempre que modificar qualquer arquivo em `src/`, execute o build e verifique se não houve erros de compilação:
- Windows (PowerShell): `.\build.ps1`
- Alternativa direta: `latexmk -pdf -outdir=build src/main.tex`
