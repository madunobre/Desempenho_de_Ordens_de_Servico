/* PROJETO - DESEMPENHO DE ORDENS DE SERVIÇO
   Modelo dimensional: views de dimensões e fato (JOIN, REPLACE, CONCAT, CASE)*/

-- Criando a view da dimensão de equipes: dim_equipe
CREATE VIEW vw_dim_equipes AS
SELECT id_equipe,
       REPLACE(nome_equipe, N'Equipe ', N'')  AS equipe,
       regiao,
       CONCAT(REPLACE(nome_equipe, N'Equipe ', N''),
              N' (', regiao, N')')            AS equipe_regiao
FROM equipes;
GO

-- Criando a view da dimensão de bairros: dim_bairro
CREATE VIEW vw_dim_bairros AS
SELECT DISTINCT os.bairro, equipe.regiao
FROM ordens_servico os
INNER JOIN equipes equipe ON os.id_equipe = equipe.id_equipe;
GO

-- Criando a view da dimensão de tipo de serviço: dim_tipo_servico
CREATE VIEW vw_dim_tipo_servico AS
SELECT id_tipo_servico,
       descricao AS tipo_servico,
       prazo_dias,
       prioridade,
       CASE WHEN exige_escavacao = 1 THEN N'Sim' ELSE N'Não' END AS exige_escavacao
FROM tipos_servico;
GO

-- Criando a view da dimensão dos motivos de atraso: dim_motivo_atraso
CREATE VIEW vw_dim_motivo_atraso AS
SELECT id_motivo_atraso,
       descricao AS motivo_atraso
FROM motivos_atraso;
GO

-- Criando a view da tabela fato: fato_os
CREATE VIEW vw_fato_os AS
SELECT id_os,
       data_abertura,
       data_prazo,
       data_conclusao,
       status,
       id_equipe,
       id_tipo_servico,
       bairro,
       id_motivo_atraso,
       retrabalho,
       origem,
       hora_abertura,
       inicio_execucao,
       fim_execucao,
       duracao_min,
       deslocamento_min,
       pavimento
FROM ordens_servico;
GO

/*DECISÕES DE MODELAGEM

1. Esquema estrela: uma tabela fato (vw_fato_os) e quatro dimensões (equipes, bairros, tipos de serviço e motivos de atraso). As views entregam os dados prontos para o Power BI, sem precisar de tratamento no Power Query.
2. Dimensões lidas direto das tabelas de cadastro (equipes, tipos_servico, motivos_atraso): assim aparecem todos os valores possíveis, inclusive os que ainda não foram usados em nenhuma O.S.
3. dim_bairros montada a partir da fato: não existe cadastro de bairros. A região foi trazida pela equipe que atende o bairro.
4. Valores tratados para leitura no dashboard: "Equipe Jacaré" virou "Jacaré" (REPLACE), criado o rótulo "Jacaré (Zona Norte)" (CONCAT) além disso: "exige escavação" passou de 1/0 para Sim/Não (CASE). Tudo para facilitar a leitura de dados no dashboard

Próximos passos: exportar as views para CSV (pasta dados/) e importar no Power BI.*/
