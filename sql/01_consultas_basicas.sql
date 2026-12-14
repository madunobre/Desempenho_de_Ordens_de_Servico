/*PROJETO - DESEMPENHO DE ORDENS DE SERVIÇO | Consultas básicas: SELECT, WHERE, ORDER BY, TOP*/

-- Mostrar todas as linhas da tabela equipes 
select * from equipes;

-- mostrar as 10 O.S mais recente 
select TOP 10 id_os,data_abertura,status,bairro 
from ordens_servico 
order by data_abertura DESC, id_os DESC;

-- Quantas O.S. foram canceladas?
select count (*) as qtd_cancelada from ordens_servico 
where status = N'Cancelada';

-- Liste as O.S. com status Aberta. Quais tipos de serviço aparecem?
select id_os,id_tipo_servico from ordens_servico
where status = 'aberta';

-- Quantas O.S. urgentes são do bairro Centro?
select count (*) as os_urgentes from ordens_servico
where prioridade = 'urgente' and bairro = 'centro';

-- listagem das O.S. com > 250min de duração
select * from ordens_servico
where duracao_min > 250 order by duracao_min DESC;

-- Quantas O.S. têm motivo de atraso preenchido?	
select COUNT (*) as atrasados_preenchidos from ordens_servico
where id_motivo_atraso IS NOT NULL;

-- Quantas O.S. foram abertas em março?
select COUNT (*) as os_abertas_marco from ordens_servico
where data_abertura between '2026.03.01' and '2026.03.31';

-- Quantas O.S. do Centro ou Bela Vista tiveram retrabalho?
select count (*) as qtd_retrabalho from ordens_servico
WHERE retrabalho = 1 AND bairro IN (N'Centro', N'Bela Vista');


