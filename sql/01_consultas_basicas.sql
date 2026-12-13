/*Projeto 01 - Analise de Ordens de Serviço | Consultas básicas: SELECT, WHERE, ORDER BY, TOP*/

-- Exercicio 1: Mostrar todas as linhas da tabela equipes 
select * from equipes;

-- Exercicio 2: mostrar as 10 O.S mais recente 
select TOP 10 id_os,data_abertura,status,bairro 
from ordens_servico 
order by data_abertura DESC, id_os DESC;

-- Exercicio 3: Quantas O.S. foram canceladas?
select count (*) as qtd_cancelada from ordens_servico 
where status = N'Cancelada';

-- Exercicio 4: Liste as O.S. com status Aberta. Quais tipos de serviço aparecem?
select id_os,id_tipo_servico from ordens_servico
where status = 'aberta';

-- Exercicio 5: Quantas O.S. urgentes são do bairro Centro?
select count (*) as os_urgentes from ordens_servico
where prioridade = 'urgente' and bairro = 'centro';

-- Exercicio 6: listagem das O.S. com > 250min de duração
select * from ordens_servico
where duracao_min > 250 order by duracao_min DESC;

-- Exercicio 7: Quantas O.S. têm motivo de atraso preenchido?	
select COUNT (*) as atrasados_preenchidos from ordens_servico
where id_motivo_atraso IS NOT NULL;

-- Exercicio 8: Quantas O.S. foram abertas em março?
select COUNT (*) as os_abertas_marco from ordens_servico
where data_abertura between '2026.03.01' and '2026.03.31';

-- Exercicio 9: Quantas O.S. do Centro ou Bela Vista tiveram retrabalho?
select count (*) as qtd_retrabalho from ordens_servico
WHERE retrabalho = 1 AND bairro IN (N'Centro', N'Bela Vista');


