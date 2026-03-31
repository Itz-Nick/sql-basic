use demo;

SELECT COUNT(*) AS TotalEmpréstimos
FROM emprestimo;

SELECT CONCAT('empréstimo. ', id, ' - Data de devolução: ', REPLACE(DATE_FORMAT(DataDevolucao, '%Y-%m-%d'), '-', '/')) AS ListaEmpréstimos
FROM emprestimo;

SELECT
    CONCAT('Menor Data de Devolução: ',
    REPLACE(DATE_FORMAT(MIN(DataDevolucao), '%Y-%m-%d'), '-', '/')) AS MenorData
FROM emprestimo;

select
    CONCAT('Maior Data de Devolução: ', 
    REPLACE(DATE_FORMAT(MAX(DataDevolucao), '%Y-%m-%d'), '-', '/')) AS MaiorData
FROM emprestimo;

Select
    CONCAT('Média das Datas de Devolução: ',
    REPLACE(DATE_FORMAT(AVG(DataDevolucao), '%Y-%m-%d'), '-', '/')) AS MediaData
fROM emprestimo;