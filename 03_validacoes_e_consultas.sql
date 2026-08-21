USE azure_company;

-- Volumetria das tabelas
SELECT 'employee' AS tabela, COUNT(*) AS registros FROM employee
UNION ALL SELECT 'departament', COUNT(*) FROM departament
UNION ALL SELECT 'dept_locations', COUNT(*) FROM dept_locations
UNION ALL SELECT 'project', COUNT(*) FROM project
UNION ALL SELECT 'works_on', COUNT(*) FROM works_on
UNION ALL SELECT 'dependent', COUNT(*) FROM dependent;

-- Colaboradores sem gerente
SELECT * FROM employee WHERE Super_ssn IS NULL;

-- Departamentos sem gerente ou com gerente inexistente
SELECT d.*
FROM departament d
LEFT JOIN employee m ON d.Mgr_ssn = m.Ssn
WHERE d.Mgr_ssn IS NULL OR m.Ssn IS NULL;

-- Horas por projeto
SELECT p.Pnumber, p.Pname, COALESCE(SUM(w.Hours),0) AS Total_Horas
FROM project p
LEFT JOIN works_on w ON p.Pnumber = w.Pno
GROUP BY p.Pnumber, p.Pname
ORDER BY p.Pnumber;

-- Colaborador, gerente e departamento (self join + department)
SELECT
    e.Ssn,
    CONCAT_WS(' ',e.Fname,e.Minit,e.Lname) AS Colaborador,
    COALESCE(CONCAT_WS(' ',g.Fname,g.Minit,g.Lname),'Sem gerente') AS Gerente,
    d.Dname AS Departamento,
    e.Salary AS Salario
FROM employee e
LEFT JOIN employee g ON e.Super_ssn = g.Ssn
LEFT JOIN departament d ON e.Dno = d.Dnumber
ORDER BY Colaborador;

-- Quantidade de colaboradores por gerente
SELECT
    COALESCE(CONCAT_WS(' ',g.Fname,g.Minit,g.Lname),'Sem gerente') AS Gerente,
    COUNT(*) AS Quantidade_Colaboradores
FROM employee e
LEFT JOIN employee g ON e.Super_ssn = g.Ssn
GROUP BY g.Ssn, g.Fname, g.Minit, g.Lname
ORDER BY Quantidade_Colaboradores DESC, Gerente;

-- Departamento e localização
SELECT d.Dnumber, d.Dname, l.Dlocation,
       CONCAT(d.Dname,' - ',l.Dlocation) AS Departamento_Localizacao
FROM departament d
LEFT JOIN dept_locations l ON d.Dnumber = l.Dnumber
ORDER BY d.Dnumber, l.Dlocation;
