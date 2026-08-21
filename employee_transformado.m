let
    Fonte = MySQL.Database("SEU_SERVIDOR_MYSQL", "azure_company", [ReturnSingleDatabase=true]),
    Employee = Fonte{[Schema="azure_company", Item="employee"]}[Data],
    Tipos = Table.TransformColumnTypes(Employee, {
        {"Fname", type text}, {"Minit", type text}, {"Lname", type text},
        {"Ssn", type text}, {"Bdate", type date}, {"Address", type text},
        {"Sex", type text}, {"Salary", type number}, {"Super_ssn", type text}, {"Dno", Int64.Type}
    }),
    NomeCompleto = Table.AddColumn(Tipos, "Colaborador", each Text.Combine(List.RemoveNulls({[Fname],[Minit],[Lname]}), " "), type text),
    EnderecoSeparado = Table.SplitColumn(NomeCompleto, "Address", Splitter.SplitTextByDelimiter("-", QuoteStyle.Csv), {"Numero","Rua","Cidade","Estado"}),
    CopiaGerentes = Table.SelectColumns(NomeCompleto, {"Ssn","Fname","Minit","Lname"}),
    GerenteRenomeado = Table.RenameColumns(CopiaGerentes, {{"Ssn","Gerente_Ssn"},{"Fname","Gerente_Fname"},{"Minit","Gerente_Minit"},{"Lname","Gerente_Lname"}}),
    JuncaoGerente = Table.NestedJoin(EnderecoSeparado, {"Super_ssn"}, GerenteRenomeado, {"Gerente_Ssn"}, "DadosGerente", JoinKind.LeftOuter),
    ExpandeGerente = Table.ExpandTableColumn(JuncaoGerente, "DadosGerente", {"Gerente_Fname","Gerente_Minit","Gerente_Lname"}),
    NomeGerente = Table.AddColumn(ExpandeGerente, "Gerente", each if [Super_ssn] = null then "Sem gerente" else Text.Combine(List.RemoveNulls({[Gerente_Fname],[Gerente_Minit],[Gerente_Lname]}), " "), type text),
    Department = Fonte{[Schema="azure_company", Item="departament"]}[Data],
    DepartmentSelecionado = Table.SelectColumns(Department, {"Dnumber","Dname"}),
    JuncaoDepartamento = Table.NestedJoin(NomeGerente, {"Dno"}, DepartmentSelecionado, {"Dnumber"}, "DadosDepartamento", JoinKind.LeftOuter),
    ExpandeDepartamento = Table.ExpandTableColumn(JuncaoDepartamento, "DadosDepartamento", {"Dname"}, {"Departamento"}),
    Resultado = Table.RemoveColumns(ExpandeDepartamento, {"Fname","Minit","Lname","Gerente_Fname","Gerente_Minit","Gerente_Lname"})
in
    Resultado
