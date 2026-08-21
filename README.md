# Processando e Transformando Dados com Power BI

Projeto desenvolvido para o desafio **Integrando Dados com MySQL na Azure e Transformando com Power BI**, da formação Power BI Analyst da [DIO](https://www.dio.me/).

## Objetivo

Executar um processo de ETL completo: criar e popular o banco `azure_company`, conectar o MySQL ao Power BI, analisar a qualidade dos dados e aplicar transformações no Power Query para produzir uma visão organizacional pronta para análise.

## Tecnologias

- Azure Database for MySQL
- MySQL / MySQL Workbench
- Power BI Desktop
- Power Query (linguagem M)
- SQL

## Estrutura do repositório

```text
.
├── README.md
├── GUIA_ENTREGA.md
├── LICENSE
├── .gitignore
├── database/
│   ├── 01_schema.sql
│   ├── 02_seed.sql
│   └── 03_validacoes_e_consultas.sql
├── power-query/
│   ├── employee_transformado.m
│   ├── departamento_localizacao.m
│   └── colaboradores_por_gerente.m
├── resultados/
│   ├── colaboradores_por_gerente.csv
│   ├── departamentos_localizacoes.csv
│   └── horas_por_projeto.csv
└── imagens/
    └── README.md
```

## Como executar

1. Crie uma instância do Azure Database for MySQL e libere seu IP no firewall.
2. No MySQL Workbench, execute, nesta ordem:
   - `database/01_schema.sql`
   - `database/02_seed.sql`
   - `database/03_validacoes_e_consultas.sql`
3. No Power BI Desktop, selecione **Obter dados > Banco de dados MySQL**.
4. Informe o servidor, o banco `azure_company` e as credenciais.
5. Selecione as tabelas e clique em **Transformar dados**.
6. Use os arquivos da pasta `power-query` como referência no **Editor Avançado**, substituindo `SEU_SERVIDOR_MYSQL` pelo endereço da sua instância.
7. Carregue as consultas e monte os visuais sugeridos em [GUIA_ENTREGA.md](GUIA_ENTREGA.md).

> Nunca publique usuário, senha, IP ou string de conexão no GitHub.

## Transformações realizadas

### 1. Cabeçalhos e tipos

- `Salary` definido como número decimal.
- `Bdate`, `Mgr_start_date` e `Dept_create_date` definidos como data.
- `Ssn` e `Super_ssn` mantidos como texto, pois são identificadores e não valores para cálculo.
- `Hours` definido como número decimal.

### 2. Valores nulos

O único `Super_ssn` nulo pertence a **James E Borg**, colaborador no topo da hierarquia. O nulo foi mantido porque representa corretamente a ausência de gerente. Não há departamento sem gerente na base.

### 3. Horas dos projetos

Foi mantido o registro de **0 hora** no projeto Reorganization. Ele representa um vínculo válido sem horas registradas e não deve ser removido sem evidência de erro.

### 4. Separação de coluna complexa

A coluna `Address`, originalmente no formato `Número-Rua-Cidade-Estado`, foi separada em `Numero`, `Rua`, `Cidade` e `Estado`.

### 5. Employee + Department

Foi usada uma junção **Left Outer**, com `employee` como tabela base e as chaves `employee[Dno] = departament[Dnumber]`. Isso preserva todos os colaboradores, inclusive se algum departamento não for localizado.

### 6. Colaborador + gerente

Foi feito um *self join* da tabela `employee`, usando `Super_ssn = Ssn`, para recuperar o nome do gerente. A consulta SQL equivalente está em `database/03_validacoes_e_consultas.sql`.

```sql
SELECT
    e.Ssn,
    CONCAT_WS(' ', e.Fname, e.Minit, e.Lname) AS Colaborador,
    CONCAT_WS(' ', g.Fname, g.Minit, g.Lname) AS Gerente
FROM employee AS e
LEFT JOIN employee AS g ON e.Super_ssn = g.Ssn;
```

### 7. Nome completo

`Fname`, `Minit` e `Lname` foram combinados em `Colaborador`. Os mesmos campos da cópia usada no *self join* formaram `Gerente`.

### 8. Departamento + localização

As tabelas `departament` e `dept_locations` foram mescladas e foi criada a coluna `Departamento_Localizacao`, por exemplo `Research - Houston`. A combinação identifica de forma única cada ocorrência departamento-localização e prepara a base para uma futura modelagem estrela.

### Por que mesclar e não acrescentar?

**Mesclar (Merge)** combina colunas de tabelas relacionadas por uma chave, como um `JOIN` SQL. **Acrescentar (Append)** empilha linhas de tabelas com estrutura semelhante, como um `UNION ALL`. Como departamento e localização contêm atributos complementares e granularidades relacionadas por `Dnumber`, o correto é mesclar. Acrescentar criaria linhas incompatíveis, vários nulos e não associaria cada departamento à sua localização.

### 9. Colaboradores por gerente

Foi criada uma consulta referenciada, agrupada por gerente, com contagem distinta de colaboradores. O colaborador sem gerente aparece como `Sem gerente` para facilitar a leitura do relatório.

### 10. Limpeza

Depois das junções, foram removidas chaves duplicadas e colunas técnicas que não seriam usadas nos visuais. As chaves necessárias ao relacionamento e à rastreabilidade foram preservadas.

## Resultados esperados

- 8 colaboradores cadastrados.
- 3 departamentos, todos com gerente.
- 1 colaborador sem supervisor direto: James E Borg.
- Franklin T Wong gerencia 3 colaboradores.
- Jennifer S Wallace gerencia 2 colaboradores.
- James E Borg gerencia 2 colaboradores.
- 6 projetos e 16 registros de alocação.
- 1 alocação com 0 hora.

## Visuais sugeridos

- Cartões: total de colaboradores, departamentos e projetos.
- Barras: quantidade de colaboradores por gerente.
- Colunas: total de horas por projeto.
- Tabela: colaborador, gerente, departamento, salário e localização.
- Segmentadores: departamento, gerente, cidade e sexo.

## Autoria

Desenvolvido por **Nicole Lopes** como parte da formação Power BI Analyst da DIO.

## Referências

- [Instruções oficiais do desafio (DOCX)](https://hermes.dio.me/files/assets/a8bf65e2-a503-46c9-9453-bd6bdf329e83.docx)
- [Slides oficiais do desafio (PPTX)](https://hermes.dio.me/files/assets/e7d723b3-fe92-42fa-b12c-cd33b56d81c8.pptx)
- [Microsoft Learn — Power Query](https://learn.microsoft.com/power-query/)
- [Microsoft Learn — Conector MySQL do Power Query](https://learn.microsoft.com/power-query/connectors/mysql-database)

## Licença

Este projeto está sob a licença MIT.
