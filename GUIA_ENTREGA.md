# Guia rápido de entrega

## O que já está pronto

- Scripts para criação e população do banco.
- Consultas de validação e análise.
- Código M das três transformações principais.
- Resultados esperados em CSV.
- README completo com justificativas exigidas pela DIO.

## O que precisa ser feito no Power BI Desktop

O arquivo `.pbix` contém credenciais e metadados gerados pelo Power BI e precisa ser criado no seu computador:

1. Conecte ao banco `azure_company`.
2. Importe `employee`, `departament`, `dept_locations`, `project` e `works_on`.
3. Aplique as etapas dos arquivos `.m` no Editor Avançado.
4. Crie uma página chamada **Visão Organizacional**.
5. Insira:
   - cartão com 8 colaboradores;
   - cartão com 3 departamentos;
   - cartão com 6 projetos;
   - gráfico de barras de colaboradores por gerente;
   - gráfico de colunas de horas por projeto;
   - tabela de colaborador, gerente, departamento e salário.
6. Salve como `relatorio_company.pbix` na raiz do repositório.
7. Coloque de 2 a 4 capturas em `imagens/` e atualize a seção de imagens do README, se desejar.

## Publicação no GitHub

Crie um repositório público com o nome:

`desafio-power-bi-azure-mysql`

Descrição sugerida:

`Projeto de ETL com MySQL Azure, Power Query e Power BI desenvolvido para a formação Power BI Analyst da DIO.`

Depois, envie todo o conteúdo desta pasta. Não envie arquivos com credenciais.

## Texto para entregar na plataforma DIO

> Projeto concluído: integração de uma base Company no MySQL com o Power BI, incluindo análise de qualidade, tratamento de nulos, ajuste de tipos, separação de endereço, junções entre colaboradores, departamentos e gerentes, agrupamento de colaboradores por gerente e preparação dos dados para análise. O repositório contém scripts SQL, códigos Power Query, resultados esperados e documentação completa do processo.
