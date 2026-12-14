/*PROJETO - DESEMPENHO DE ORDENS DE SERVIÇO
  Agregações: GROUP BY, HAVING, COUNT, AVG, MIN, MAX*/

-- 1. Quantas O.S. cada equipe recebeu?
SELECT id_equipe, COUNT(*) AS Qtd_OS
from ordens_servico
group by id_equipe
order by Qtd_OS DESC;

-- 2. Visão geral da base: total de O.S., concluídas, com motivo de atraso e bairros atendidos
SELECT COUNT(*) AS total_os,
COUNT(data_conclusao) AS com_conclusao,
COUNT(id_motivo_atraso) AS com_motivo_atraso,
COUNT(DISTINCT bairro) AS qtd_bairros
FROM ordens_servico;

-- 3. Por tipo de serviço: quantas O.S. foram concluídas e qual a duração média, mínima e máxima?
SELECT id_tipo_servico,
  COUNT(*) AS qtd_concluidas,
  AVG(duracao_min * 1.0) AS duracao_media,
  MIN(duracao_min) AS duracao_minima,
  MAX(duracao_min) AS duracao_maxima
FROM ordens_servico
WHERE status = N'Concluída'
GROUP BY id_tipo_servico;

-- 4. Quantas O.S. foram concluídas em atraso em cada tipo de serviço?
select id_tipo_servico, Count (*) as concluidas_atrasadas from ordens_servico
where status = N'Concluída' and data_conclusao > data_prazo 
group by id_tipo_servico
order by concluidas_atrasadas DESC;

-- 5. Quantas O.S. em atraso foram concluídas por cada equipe?
select id_equipe, Count (*) as concluidas_atrasadas_equipe from ordens_servico
where status = N'Concluída' and data_conclusao > data_prazo 
group by id_equipe
order by concluidas_atrasadas_equipe DESC;

-- 6. Quantas O.S. com retrabalho cada equipe teve?
select id_equipe, COUNT(*) as retrabalho from ordens_servico
where retrabalho = 'true' 
group by id_equipe;

-- 7. Quantas vezes cada motivo de atraso aparece? (sem contar O.S. sem motivo registrado)
select id_motivo_atraso, count(*) as quantidade from ordens_servico
where id_motivo_atraso is not null
group by id_motivo_atraso
order by quantidade DESC;

-- 8. Quais bairros tiveram 20 ou mais O.S. concluídas em atraso?
select bairro, COUNT(*) as concluidas_em_atraso from ordens_servico
where status = N'Concluída' and data_conclusao > data_prazo
group by bairro
having count (*) >= 20
order by concluidas_em_atraso DESC;

-- 9. Quantas O.S. foram abertas em cada mês?
select month(data_abertura) as meses, COUNT (*) as abertura_meses from ordens_servico
group by month(data_abertura)
order by meses;

-- 10. Quantas O.S. concluídas em atraso houve por mês de abertura?
select month(data_abertura) as meses, COUNT (*) as concluidas_com_atraso from ordens_servico
  where status = N'concluída' and data_conclusao > data_prazo
group by month(data_abertura)
order by meses;


/* CONCLUSÕES - AGREGAÇÕES
   Atrasada = O.S. concluída após a data_prazo

1) A equipe 4 é a que mais atrasa? (consulta 5)
Não dá para afirmar com os dados consultados. A equipe 4 é a que mais concluiu O.S. que já estavam fora do prazo: 70, contra 20 da equipe 5 (consulta 5). Mas o atraso pode ter acontecido antes da execução, na fila de programação, e não por responsabilidade da equipe. 
A confirmar: comparar tempo de espera (abertura -> início da execução) com tempo de execução por equipe.

2) Por que existem 198 O.S. com motivo de atraso e 198 O.S. atrasadas? São exatamente as mesmas O.S.: o motivo só é registrado quando a O.S. é concluída em atraso. 
Consequência: O.S. ainda abertas e já vencidas ficam sem justificativa e não aparecem nos indicadores de atraso.

3) 3) Os atrasos se concentram em algum período?
   Sim, no primeiro semestre: de jan a abr foram 16 a 28 O.S. concluídas em atraso por mês. O pico foi em março, com 28.
   O próprio registro de motivos ajuda a explicar: o motivo "Chuva / condição climática" teve o maior número de ocorrências em março (11) e se concentrou de jan a abr (35 ocorrências), contra 12 de mai a nov. Ou seja, os meses com mais atrasos são também os meses em que as equipes mais registraram condições climáticas como causa. Ressalva: março também teve mais O.S. abertas (107), então parte do pico vem do volume. Novembro ainda não fechou.
   A confirmar: % de atraso por mês, para separar o efeito do volume.
*/
