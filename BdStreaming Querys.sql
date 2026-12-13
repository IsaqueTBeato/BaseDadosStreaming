-- =============================
-- QUERYS PARA A BASE DE DADOS
-- =============================
-- 1. Quais são os filmes disponíveis na plataforma que foram lançados a partir de 2010?
-- Apresenta o título, a data de lançamento e a duração de cada filme.
SELECT Titulo AS 'Título', DataLancamento AS 'Data de Lançamento', Duracao AS 'Duração'
FROM Filme
WHERE YEAR(DataLancamento) >= 2010;

-- 2. Quais são os 5 filmes mais longos presentes na plataforma? 
-- Apresenta o título e a respetiva duração, começando pelo mais longo.
SELECT Titulo AS 'Título', Duracao AS 'Duração'
FROM Filme
ORDER BY Duracao DESC LIMIT 5;

-- 3. Quais são os filmes pertencentes ao género de ficção científica? 
-- Apresenta também o nome do respetivo diretor e da produtora responsável.
SELECT f.Titulo AS 'Título', gf.Nome AS 'Género do Filme',
d.Nome AS 'Diretor', p.Nome AS 'Produtora'
FROM Filme f
JOIN GeneroFilme gf ON f.IdGeneroFilme = gf.IdGeneroFilme
JOIN Diretor d ON f.IdDiretor = d.IdDiretor
JOIN Produtora p ON f.IdProdutora = p.IdProdutora
WHERE gf.Nome = "Ficção científica";

-- 4. Quais são os atores que participaram em mais de um filme da plataforma? 
-- Apresenta o nome de cada ator e a quantidade de filmes em que participou.
SELECT a.Nome AS 'Ator', COUNT(*) AS 'Quantidade de Filmes'
FROM Ator a
JOIN FilmeAtor fa ON a.IdAtor = fa.IdAtor
GROUP BY a.IdAtor
HAVING COUNT(*) > 1;

-- 5. Quais são os filmes escritos por cada roteirista? 
-- Apresenta o título do filme e o nome dos respetivos roteiristas.
SELECT f.Titulo AS 'Filme', GROUP_CONCAT(DISTINCT r.Nome SEPARATOR ', ') AS 'Roteiristas'
FROM Filme f
JOIN FilmeRoteirista fr ON f.IdFilme = fr.IdFilme
JOIN Roteirista r ON fr.IdRoteirista = r.IdRoteirista
GROUP BY f.IdFilme, f.Titulo;

-- 6. Qual é a avaliação média atribuída pelos utilizadores a cada filme? 
-- Apresenta o título e a respetiva média de avaliações, começando pelos filmes mais bem classificados.
SELECT f.Titulo AS 'Título', ROUND(AVG(cc.Avaliacao), 2) AS 'Média de Avaliações'
FROM Filme f
JOIN CriticaCinema cc ON f.IdFilme = cc.IdFilme
GROUP BY f.IdFilme
ORDER BY AVG(cc.Avaliacao) DESC;

-- 7. Quais são os filmes que possuem uma avaliação média igual ou superior a 4,5 valores? 
-- Apresenta também a quantidade de críticas recebidas por cada um.
SELECT f.Titulo AS 'Título', ROUND(AVG(cc.Avaliacao), 2) AS 'Média de Avaliações',
COUNT(*) AS 'Total de Críticas'
FROM Filme f
JOIN CriticaCinema cc ON f.IdFilme = cc.IdFilme
GROUP BY f.IdFilme
HAVING AVG(cc.Avaliacao) >= 4.5
ORDER BY AVG(cc.Avaliacao) DESC;

-- 8. Quais são as produtoras responsáveis pelos filmes com maior investimento? 
-- Apresenta o nome da produtora, os filmes produzidos e o investimento total associado às suas produções.
SELECT p.Nome AS 'Produtora', GROUP_CONCAT(DISTINCT f.Titulo SEPARATOR ', ') AS 'Filmes',
SUM(f.Investimento) AS 'Total de Investimentos'
FROM Produtora p
JOIN Filme f ON p.IdProdutora = f.IdProdutora
GROUP BY p.IdProdutora
ORDER BY SUM(Investimento) DESC;

-- 9. Quais são os métodos de pagamento mais utilizados pelos assinantes da plataforma? 
-- Apresenta cada método e a quantidade de assinantes que o utiliza.
SELECT mp.Nome AS 'Método de Pagamento', COUNT(*) AS 'Total de Utilizações'
FROM MetodoPagamento mp
JOIN Assinante a ON mp.IdMetodoPagamento = a.IdMetodoPagamento
GROUP BY mp.IdMetodoPagamento
ORDER BY COUNT(*) DESC;

-- 10. Quais são os assinantes que possuem uma subscrição do plano Premium? 
-- Apresenta o nome de utilizador, o email e a data em que efetuaram a assinatura.
SELECT ate.NomeUtilizador AS 'Assinante', ate.Email, ara.DataAssinatura AS 'Data Assinatura',
p.Nome AS 'Plano'
FROM Assinante ate
JOIN Assinatura ara ON ate.IdAssinatura = ara.IdAssinatura
JOIN Plano p ON ara.IdPlano = p.IdPlano
WHERE p.Nome = "Premium";

-- 11. Quantos assinantes estão associados a cada plano disponível na plataforma? 
-- Apresenta o nome do plano, o preço mensal e o número de assinantes correspondentes.
SELECT p.Nome AS 'Plano', p.Preco AS 'Preço(€)', COUNT(*) AS 'Total Assinantes'
FROM Plano p
JOIN Assinatura a ON p.IdPlano = a.IdPlano
GROUP BY p.IdPlano;

-- 12. Qual seria a faturação mensal estimada da plataforma, considerando o preço 
-- de cada plano e a quantidade de assinantes associados a ele? Apresenta também o valor total estimado.
SELECT COUNT(*) AS 'Total Assinantes', SUM(p.Preco) AS 'Faturamento Total Estimado'
FROM Plano p
JOIN Assinatura a ON p.IdPlano = a.IdPlano;

-- 13. Quais são os filmes cuja avaliação média é superior à avaliação média geral 
-- de todos os filmes da plataforma? Apresenta o título e a respetiva avaliação média.
SELECT f.Titulo AS 'Título', ROUND(AVG(cc.Avaliacao), 2) AS 'Média de Avaliações'
FROM Filme f
JOIN CriticaCinema cc ON f.IdFilme = cc.IdFilme
GROUP BY f.IdFilme
HAVING AVG(cc.Avaliacao) > (SELECT AVG(Avaliacao) FROM CriticaCinema)
ORDER BY AVG(cc.Avaliacao) DESC;

-- 14. Quais são os filmes cujo investimento de produção foi superior ao investimento médio 
-- de todos os filmes registados na base de dados? Apresenta o título, a data de lançamento e
-- o investimento de cada filme.
SELECT Titulo AS 'Título', DataLancamento AS 'Data de Lançamento', Investimento
FROM Filme
WHERE Investimento > (SELECT AVG(Investimento) FROM Filme);

-- =================================
-- INTEGRIDADE, TRANSAÇÕES E USERS
-- =================================
-- 1.
-- Mostra todas as restrições existentes
SELECT
 tc.TABLE_SCHEMA,
 tc.TABLE_NAME,
 tc.CONSTRAINT_NAME,
 tc.CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS tc
WHERE tc.TABLE_SCHEMA = 'bdstreaming';

-- Mostra as relações entre tabelas através das chaves estrangeiras
SELECT *
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'BdStreaming'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Exemplo para verificar se existem registos sem correspondência nas tabelas relacionadas
SELECT *
FROM Filme f
LEFT JOIN Produtora p
ON f.IdProdutora = p.IdProdutora
WHERE f.IdProdutora IS NOT NULL
AND p.IdProdutora IS NULL;

-- 2.
-- Transação que permite criar uma assinatura nova e adiciona um assinante.
-- O ROLLBACK permite cancelar apenas a inserção do assinante, mantendo a assinatura. O COMMIT guarda a alteração.
START TRANSACTION;
INSERT INTO Assinatura (DataAssinatura, IdPlano)
VALUES (CURRENT_DATE(), 3);
SAVEPOINT sp;
INSERT INTO Assinante
(NomeUtilizador, Email, IdAssinatura, IdMetodoPagamento)
VALUES ('Joao', 'joao@email.com', LAST_INSERT_ID(), 1);
ROLLBACK TO sp;
COMMIT;

-- 3.
-- Foram criados dois roles com permissões diferentes.
-- consulta: permite apenas visualizar dados.
-- gestao_assinaturas: permite consultar, inserir e atualizar dados relacionados com assinaturas.
CREATE ROLE IF NOT EXISTS 'consulta';
CREATE ROLE IF NOT EXISTS 'gestao_assinaturas';

GRANT SELECT ON BdStreaming.Filme TO 'consulta';
GRANT SELECT ON BdStreaming.GeneroFilme TO 'consulta';
GRANT SELECT ON BdStreaming.Ator TO 'consulta';

GRANT SELECT, INSERT, UPDATE ON BdStreaming.Assinante TO 'gestao_assinaturas';
GRANT SELECT, INSERT, UPDATE ON BdStreaming.Assinatura TO 'gestao_assinaturas';
GRANT SELECT ON BdStreaming.Plano TO 'gestao_assinaturas';
GRANT SELECT ON BdStreaming.MetodoPagamento TO 'gestao_assinaturas';

-- Foram criados dois utilizadores e associados aos respetivos roles, recebendo as permissões definidas para cada função.
CREATE USER IF NOT EXISTS 'utilizador_consulta'@'localhost'
IDENTIFIED BY 'Password123';
CREATE USER IF NOT EXISTS 'gestor_assinaturas'@'localhost'
IDENTIFIED BY 'Password456';

GRANT 'consulta' TO 'utilizador_consulta'@'localhost';
GRANT 'gestao_assinaturas' TO 'gestor_assinaturas'@'localhost';

SET DEFAULT ROLE ALL TO 'utilizador_consulta'@'localhost';
SET DEFAULT ROLE ALL TO 'gestor_assinaturas'@'localhost';

-- PROPRIEDADES ACID
-- Atomicidade: a transação é executada como uma unidade, permitindo confirmar ou cancelar alterações.
-- Consistência: as alterações respeitam as regras e restrições da base de dados.
-- Isolamento: as transações são executadas de forma isolada relativamente a outras transações.
-- Durabilidade: após o COMMIT, as alterações ficam guardadas.

-- =====================
-- OTIMIZAÇÃO E BACKUP
-- =====================
-- 1.
SELECT p.Nome AS 'Produtora', GROUP_CONCAT(DISTINCT f.Titulo SEPARATOR ', ') AS 'Filmes',
SUM(f.Investimento) AS 'Total de Investimentos'
FROM Produtora p
JOIN Filme f ON p.IdProdutora = f.IdFilme
GROUP BY p.IdProdutora
ORDER BY SUM(Investimento) DESC;

-- 2.
EXPLAIN SELECT p.Nome AS 'Produtora', GROUP_CONCAT(DISTINCT f.Titulo SEPARATOR ', ') AS 'Filmes',
SUM(f.Investimento) AS 'Total de Investimentos'
FROM Produtora p
JOIN Filme f ON p.IdProdutora = f.IdFilme
GROUP BY p.IdProdutora
ORDER BY SUM(Investimento) DESC;

-- 3.
EXPLAIN ANALYZE SELECT p.Nome AS 'Produtora', GROUP_CONCAT(DISTINCT f.Titulo SEPARATOR ', ') AS 'Filmes',
SUM(f.Investimento) AS 'Total de Investimentos'
FROM Produtora p
JOIN Filme f ON p.IdProdutora = f.IdFilme
GROUP BY p.IdProdutora
ORDER BY SUM(Investimento) DESC;

-- 4.
CREATE INDEX idx_Filme_Investimento ON Filme(Investimento);

-- 5.
EXPLAIN ANALYZE SELECT p.Nome AS 'Produtora', GROUP_CONCAT(DISTINCT f.Titulo SEPARATOR ', ') AS 'Filmes',
SUM(f.Investimento) AS 'Total de Investimentos'
FROM Produtora p
JOIN Filme f ON p.IdProdutora = f.IdFilme
GROUP BY p.IdProdutora
ORDER BY SUM(Investimento) DESC;
-- Após o índice, a velocidade de execução das partes relacionadas a coluna Investimento diminui.
-- Basicamente, agora a consulta faz mais rapido a instrução de soma, tanto para ordenar os resultados quanto o que vai aparecer
-- no resultado da query.

-- 6.
OPTIMIZE TABLE Filme;

-- 7.
-- mysqldump -u root -p BdStreaming > BackupBdStreaming.sql
