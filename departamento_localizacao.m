let
    Fonte = MySQL.Database("SEU_SERVIDOR_MYSQL", "azure_company", [ReturnSingleDatabase=true]),
    Department = Fonte{[Schema="azure_company", Item="departament"]}[Data],
    Locations = Fonte{[Schema="azure_company", Item="dept_locations"]}[Data],
    Juncao = Table.NestedJoin(Department, {"Dnumber"}, Locations, {"Dnumber"}, "Localizacoes", JoinKind.LeftOuter),
    Expandido = Table.ExpandTableColumn(Juncao, "Localizacoes", {"Dlocation"}, {"Localizacao"}),
    DepartamentoLocalizacao = Table.AddColumn(Expandido, "Departamento_Localizacao", each [Dname] & " - " & [Localizacao], type text),
    Resultado = Table.SelectColumns(DepartamentoLocalizacao, {"Dnumber","Dname","Localizacao","Departamento_Localizacao"})
in
    Resultado
