let
    Fonte = employee_transformado,
    Selecionado = Table.SelectColumns(Fonte, {"Ssn","Gerente"}),
    Agrupado = Table.Group(Selecionado, {"Gerente"}, {{"Quantidade_Colaboradores", each List.Count(List.Distinct([Ssn])), Int64.Type}}),
    Ordenado = Table.Sort(Agrupado, {{"Quantidade_Colaboradores", Order.Descending}, {"Gerente", Order.Ascending}})
in
    Ordenado
