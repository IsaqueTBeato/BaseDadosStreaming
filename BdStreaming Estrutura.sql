CREATE DATABASE BdStreaming;

USE BdStreaming;

-- ===================================
-- TABELAS RELACIONADAS AOS FILMES
-- ===================================
CREATE TABLE GeneroFilme(
	IdGeneroFilme INT AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    CONSTRAINT PK_GeneroFilme PRIMARY KEY(IdGeneroFilme)
);

CREATE TABLE Ator(
	IdAtor INT AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    DataNascimento DATE,
    -- Foto LONGBLOB,
    CONSTRAINT PK_Ator PRIMARY KEY(IdAtor)
);

CREATE TABLE Diretor(
	IdDiretor INT AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    DataNascimento DATE,
    -- Foto LONGBLOB,
    CONSTRAINT PK_Diretor PRIMARY KEY(IdDiretor)
);

CREATE TABLE Roteirista(
	IdRoteirista INT AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    DataNascimento DATE,
    -- Foto LONGBLOB,
    CONSTRAINT PK_Roteirista PRIMARY KEY(IdRoteirista)
);

CREATE TABLE Produtora(
	IdProdutora INT AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Produtora PRIMARY KEY(IdProdutora)
);

CREATE TABLE Filme(
	IdFilme INT AUTO_INCREMENT,
    Titulo VARCHAR(200) NOT NULL,
    Enredo TEXT NOT NULL,
    DataLancamento DATE NOT NULL,
    Investimento DECIMAL(14, 2) CHECK(Investimento > 0.00),
    Duracao TIME NOT NULL,
    -- Poster LONGBLOB NOT NULL,
    IdGeneroFilme INT,
    IdDiretor INT,
    IdProdutora INT,
    CONSTRAINT PK_Filme PRIMARY KEY(IdFilme),
    CONSTRAINT FK_GeneroFilme FOREIGN KEY(IdGeneroFilme) REFERENCES GeneroFilme(IdGeneroFilme),
    CONSTRAINT FK_Diretor FOREIGN KEY(IdDiretor) REFERENCES Diretor(IdDiretor),
    CONSTRAINT FK_Produtora FOREIGN KEY(IdProdutora) REFERENCES Produtora(IdProdutora)
);

CREATE TABLE FilmeAtor(
	IdFilme INT,
    IdAtor INT,
    CONSTRAINT PKC_FilmeAtor PRIMARY KEY(IdFilme, IdAtor),
    CONSTRAINT FK_FilmeFA FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme),
    CONSTRAINT FK_AtorFA FOREIGN KEY(IdAtor) REFERENCES Ator(IdAtor)
);

CREATE TABLE FilmeRoteirista(
	IdFilme INT,
    IdRoteirista INT,
    CONSTRAINT PKC_FilmeRoteirista PRIMARY KEY(IdFilme, IdRoteirista),
    CONSTRAINT FK_FilmeFR FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme),
    CONSTRAINT FK_RoteiristaFR FOREIGN KEY(IdRoteirista) REFERENCES Roteirista(IdRoteirista)
);

-- =================================================
-- TABELAS RELACIONADAS AO STREAMING E ASSINATES
-- =================================================
CREATE TABLE MetodoPagamento(
	IdMetodoPagamento INT AUTO_INCREMENT,
    Nome VARCHAR(50) NOT NULL,
    CONSTRAINT PK_MetodoPagamento PRIMARY KEY(IdMetodoPagamento)
);

CREATE TABLE Plano(
	IdPlano INT AUTO_INCREMENT,
    Nome VARCHAR(50),
    Preco DECIMAL(5, 2) NOT NULL CHECK(Preco > 0.00),
    Descricao TEXT NOT NULL,
    CONSTRAINT PK_Plano PRIMARY KEY(IdPlano)
);

CREATE TABLE Assinatura(
	IdAssinatura INT AUTO_INCREMENT,
    DataAssinatura DATE,
    IdPlano INT,
    CONSTRAINT PK_Assinatura PRIMARY KEY(IdAssinatura),
    CONSTRAINT FK_Plano FOREIGN KEY(IdPlano) REFERENCES Plano(IdPlano)
);

CREATE TABLE Perfil(
	IdPerfil INT AUTO_INCREMENT,
    NomePerfil VARCHAR(150),
    -- FotoPerfil LONGBLOB NOT NULL,
    IdAssinatura INT,
    CONSTRAINT PK_Perfil PRIMARY KEY(IdPerfil),
    CONSTRAINT FK_AssinaturaP FOREIGN KEY(IdAssinatura) REFERENCES Assinatura(IdAssinatura)
);

CREATE TABLE Assinante(
	IdAssinante INT AUTO_INCREMENT,
    NomeUtilizador VARCHAR(150) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE CHECK(Email LIKE "%@%.%"),
    IdAssinatura INT,
    IdMetodoPagamento INT,
	CONSTRAINT PK_Assinante PRIMARY KEY(IdAssinante),
    CONSTRAINT FK_Assinatura FOREIGN KEY(IdAssinatura) REFERENCES Assinatura(IdAssinatura),
    CONSTRAINT FK_MetodoPagamento FOREIGN KEY(IdMetodoPagamento) REFERENCES MetodoPagamento(IdMetodoPagamento)
);

CREATE TABLE Favorito(
	IdFilme INT,
    IdPerfil INT,
    CONSTRAINT PKC_Favorito PRIMARY KEY(IdFilme, IdPerfil),
    CONSTRAINT FK_FilmeF FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme),
    CONSTRAINT FK_PerfilF FOREIGN KEY(IdPerfil) REFERENCES Perfil(IdPerfil)
);

CREATE TABLE CriticaCinema(
	IdCriticaCinema INT AUTO_INCREMENT,
    Avaliacao DECIMAL(3, 2) NOT NULL CHECK(Avaliacao BETWEEN 1.00 AND 5.00),
    Comentario TEXT,
    IdFilme INT,
    IdPerfil INT,
	CONSTRAINT PK_CriticaCinema PRIMARY KEY(IdCriticaCinema),
    CONSTRAINT FK_FilmeR FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme),
    CONSTRAINT FK_PerfilR FOREIGN KEY(IdPerfil) REFERENCES Perfil(IdPerfil)
);

-- =======================
-- INSERÇÕES NAS TABELAS
-- =======================

-- =============================================================
-- 1. GENEROS DE FILME (20 registos)
-- =============================================================
INSERT INTO GeneroFilme (IdGeneroFilme, Nome) VALUES
(1, 'Ação'),
(2, 'Aventura'),
(3, 'Animação'),
(4, 'Biografia'),
(5, 'Comédia'),
(6, 'Comédia romântica'),
(7, 'Crime'),
(8, 'Documentário'),
(9, 'Drama'),
(10, 'Fantasia'),
(11, 'Ficção científica'),
(12, 'Guerra'),
(13, 'Histórico'),
(14, 'Mistério'),
(15, 'Musical'),
(16, 'Romance'),
(17, 'Suspense'),
(18, 'Terror'),
(19, 'Thriller'),
(20, 'Família');

-- =============================================================
-- 2. ATORES (39 registos)
-- =============================================================
INSERT INTO Ator (IdAtor, Nome, DataNascimento) VALUES
(1, 'Tim Robbins', '1958-10-16'),
(2, 'Morgan Freeman', '1937-06-01'),
(3, 'Marlon Brando', '1924-04-03'),
(4, 'Al Pacino', '1940-04-25'),
(5, 'Christian Bale', '1974-01-30'),
(6, 'Heath Ledger', '1979-04-04'),
(7, 'Keanu Reeves', '1964-09-02'),
(8, 'Carrie-Anne Moss', '1967-08-21'),
(9, 'Elijah Wood', '1981-01-28'),
(10, 'Ian McKellen', '1939-05-25'),
(11, 'Leonardo DiCaprio', '1974-11-11'),
(12, 'Kate Winslet', '1975-10-05'),
(13, 'Rumi Hiiragi', '1987-08-01'),
(14, 'Miyu Irino', '1988-02-19'),
(15, 'John Travolta', '1954-02-18'),
(16, 'Uma Thurman', '1970-04-29'),
(17, 'Sam Neill', '1947-09-14'),
(18, 'Laura Dern', '1967-02-10'),
(19, 'Russell Crowe', '1964-04-07'),
(20, 'Joaquin Phoenix', '1974-10-28'),
(21, 'Tom Hanks', '1956-07-09'),
(22, 'Tim Allen', '1953-06-13'),
(23, 'Matt Damon', '1970-10-08'),
(24, 'Jack Nicholson', '1937-04-22'),
(25, 'Song Kang-ho', '1967-01-17'),
(26, 'Lee Sun-kyun', '1975-03-02'),
(27, 'Anthony Gonzalez', '2004-09-23'),
(28, 'Gael García Bernal', '1978-11-30'),
(29, 'Daniel Kaluuya', '1989-02-24'),
(30, 'Allison Williams', '1988-04-13'),
(31, 'Amy Adams', '1974-08-20'),
(32, 'Jeremy Renner', '1971-01-07'),
(33, 'Ryan Gosling', '1980-11-12'),
(34, 'Emma Stone', '1988-11-06'),
(35, 'Chadwick Boseman', '1976-11-29'),
(36, 'Michael B. Jordan', '1987-02-09'),
(37, 'Michelle Yeoh', '1962-08-06'),
(38, 'Ke Huy Quan', '1971-08-20'),
(39, 'Margot Robbie', '1990-07-02');

-- =============================================================
-- 3. DIRETORES (20 registos)
-- =============================================================
INSERT INTO Diretor (IdDiretor, Nome, DataNascimento) VALUES
(1, 'Frank Darabont', '1959-01-28'),
(2, 'Francis Ford Coppola', '1939-04-07'),
(3, 'Christopher Nolan', '1970-07-30'),
(4, 'Lana Wachowski', '1965-06-21'),
(5, 'Peter Jackson', '1961-10-31'),
(6, 'James Cameron', '1954-08-16'),
(7, 'Hayao Miyazaki', '1941-01-05'),
(8, 'Quentin Tarantino', '1963-03-27'),
(9, 'Steven Spielberg', '1946-12-18'),
(10, 'Ridley Scott', '1937-11-30'),
(11, 'John Lasseter', '1957-01-12'),
(12, 'Martin Scorsese', '1942-11-17'),
(13, 'Bong Joon-ho', '1969-09-14'),
(14, 'Lee Unkrich', '1967-08-08'),
(15, 'Jordan Peele', '1979-02-21'),
(16, 'Denis Villeneuve', '1967-10-03'),
(17, 'Damien Chazelle', '1985-01-19'),
(18, 'Ryan Coogler', '1986-05-23'),
(19, 'Daniel Kwan', '1988-02-10'),
(20, 'Greta Gerwig', '1983-08-04');

-- =============================================================
-- 4. ROTEIRISTAS / ARGUMENTISTAS (20 registos)
-- =============================================================
INSERT INTO Roteirista (IdRoteirista, Nome, DataNascimento) VALUES
(1, 'Frank Darabont', '1959-01-28'),
(2, 'Mario Puzo', '1920-10-15'),
(3, 'Jonathan Nolan', '1976-06-06'),
(4, 'Lilly Wachowski', '1967-12-29'),
(5, 'Fran Walsh', '1959-01-10'),
(6, 'James Cameron', '1954-08-16'),
(7, 'Hayao Miyazaki', '1941-01-05'),
(8, 'Quentin Tarantino', '1963-03-27'),
(9, 'David Koepp', '1963-06-09'),
(10, 'John Logan', '1961-09-24'),
(11, 'Joss Whedon', '1964-06-23'),
(12, 'William Monahan', '1960-11-03'),
(13, 'Bong Joon-ho', '1969-09-14'),
(14, 'Adrian Molina', '1979-05-14'),
(15, 'Jordan Peele', '1979-02-21'),
(16, 'Eric Heisserer', '1977-12-21'),
(17, 'Damien Chazelle', '1985-01-19'),
(18, 'Ryan Coogler', '1986-05-23'),
(19, 'Daniel Scheinert', '1988-06-23'),
(20, 'Greta Gerwig', '1983-08-04');

-- =============================================================
-- 5. PRODUTORAS (20 registos)
-- =============================================================
INSERT INTO Produtora (IdProdutora, Nome) VALUES
(1, 'Castle Rock Entertainment'),
(2, 'Paramount Pictures'),
(3, 'Warner Bros. Pictures'),
(4, 'Silver Pictures'),
(5, 'New Line Cinema'),
(6, 'Lightstorm Entertainment'),
(7, 'Studio Ghibli'),
(8, 'Miramax'),
(9, 'Amblin Entertainment'),
(10, 'Scott Free Productions'),
(11, 'Pixar Animation Studios'),
(12, 'Initial Entertainment Group'),
(13, 'Barunson E&A'),
(14, 'Walt Disney Pictures'),
(15, 'Blumhouse Productions'),
(16, 'FilmNation Entertainment'),
(17, 'Summit Entertainment'),
(18, 'Marvel Studios'),
(19, 'AGBO'),
(20, 'LuckyChap Entertainment');

-- =============================================================
-- 6. METODOS DE PAGAMENTO (8 registos)
-- =============================================================
INSERT INTO MetodoPagamento (IdMetodoPagamento, Nome) VALUES
(1, 'MB WAY - Pagamentos Autorizados'),
(2, 'PayPal'),
(3, 'Cartão de débito'),
(4, 'Cartão de crédito'),
(5, 'Referência Multibanco'),
(6, 'Cartão virtual MB NET'),
(7, 'Revolut'),
(8, 'Cartão pré-pago / oferta');

-- =============================================================
-- 7. PLANOS (3 registos inspirados na Netflix Portugal)
-- Valores de referência consultados em dezembro de 2026.
-- =============================================================
INSERT INTO Plano (IdPlano, Nome, Preco, Descricao) VALUES
(1, 'Base', 8.99, 'Plano mensal de entrada, com resolução até HD 720p e visualização num dispositivo de cada vez.'),
(2, 'Standard', 12.99, 'Plano mensal intermédio, com resolução até Full HD 1080p e visualização em dois dispositivos em simultâneo.'),
(3, 'Premium', 17.99, 'Plano mensal superior, com resolução até 4K Ultra HD e HDR e visualização em quatro dispositivos em simultâneo.');

-- =============================================================
-- 8. FILMES (20 registos)
-- Investimentos ilustrativos em euros para exercícios SQL.
-- =============================================================
INSERT INTO Filme
(IdFilme, Titulo, Enredo, DataLancamento, Investimento, Duracao, IdGeneroFilme, IdDiretor, IdProdutora) VALUES
(1, 'Os Condenados de Shawshank', 'Um banqueiro condenado por um crime que afirma não ter cometido encontra amizade e esperança ao longo de muitos anos numa prisão de alta segurança.', '1994-09-23', 25000000.00, '02:22:00', 9, 1, 1),
(2, 'O Padrinho', 'O patriarca de uma poderosa família mafiosa procura manter o controlo do seu império enquanto o filho mais novo é gradualmente envolvido nos negócios da família.', '1972-03-24', 6000000.00, '02:55:00', 7, 2, 2),
(3, 'O Cavaleiro das Trevas', 'Um herói de Gotham enfrenta um criminoso imprevisível que procura mergulhar a cidade no caos e pôr à prova os limites da justiça.', '2008-07-18', 185000000.00, '02:32:00', 1, 3, 3),
(4, 'Matrix', 'Um programador descobre que a realidade que conhece é uma simulação e junta-se a um grupo que luta para libertar a humanidade.', '1999-03-31', 63000000.00, '02:16:00', 11, 4, 4),
(5, 'O Senhor dos Anéis: A Irmandade do Anel', 'Um jovem herda um anel perigoso e parte numa jornada com um grupo improvável para impedir que um poder sombrio domine a Terra Média.', '2001-12-19', 93000000.00, '02:58:00', 10, 5, 5),
(6, 'Titanic', 'Durante a viagem inaugural de um transatlântico, duas pessoas de mundos sociais diferentes apaixonam-se enquanto uma tragédia se aproxima.', '1997-12-19', 200000000.00, '03:14:00', 16, 6, 6),
(7, 'A Viagem de Chihiro', 'Uma menina entra num mundo habitado por espíritos e criaturas fantásticas e precisa de encontrar coragem para salvar os seus pais e regressar a casa.', '2001-07-20', 19000000.00, '02:05:00', 3, 7, 7),
(8, 'Pulp Fiction', 'Várias histórias de criminosos, um pugilista e dois assassinos cruzam-se numa narrativa não linear marcada por decisões inesperadas.', '1994-10-14', 8000000.00, '02:34:00', 7, 8, 8),
(9, 'Parque Jurássico', 'Uma equipa visita um parque temático onde dinossauros foram recriados geneticamente, mas uma falha de segurança transforma a experiência numa luta pela sobrevivência.', '1993-06-11', 63000000.00, '02:07:00', 2, 9, 9),
(10, 'Gladiador', 'Um general romano é traído e reduzido à escravidão, encontrando na arena uma oportunidade de enfrentar o poder que destruiu a sua vida.', '2000-05-05', 103000000.00, '02:35:00', 13, 10, 10),
(11, 'Toy Story', 'Os brinquedos de uma criança ganham vida quando os humanos não estão por perto e dois rivais precisam de aprender a trabalhar juntos.', '1995-11-22', 30000000.00, '01:21:00', 20, 11, 11),
(12, 'The Departed - Entre Inimigos', 'Um polícia infiltrado numa organização criminosa e um informador dentro da polícia tentam descobrir a identidade um do outro.', '2006-10-06', 90000000.00, '02:31:00', 7, 12, 12),
(13, 'Parasitas', 'Uma família com dificuldades económicas aproxima-se de uma família rica através de uma série de contratações, desencadeando consequências imprevisíveis.', '2019-05-30', 11000000.00, '02:12:00', 19, 13, 13),
(14, 'Coco', 'Um rapaz apaixonado por música viaja acidentalmente até ao mundo dos mortos e procura descobrir a história da sua família.', '2017-11-22', 175000000.00, '01:45:00', 3, 14, 14),
(15, 'Foge', 'Um jovem visita a família da namorada e começa a suspeitar que a simpatia dos anfitriões esconde algo perturbador.', '2017-02-24', 4500000.00, '01:44:00', 18, 15, 15),
(16, 'A Chegada', 'Uma linguista é recrutada para comunicar com seres extraterrestres e tentar compreender o motivo da sua chegada à Terra.', '2016-09-01', 47000000.00, '01:56:00', 11, 16, 16),
(17, 'La La Land: Melodia de Amor', 'Uma aspirante a atriz e um pianista de jazz apaixonam-se em Los Angeles enquanto tentam concretizar os seus sonhos profissionais.', '2016-12-09', 30000000.00, '02:08:00', 15, 17, 17),
(18, 'Pantera Negra', 'Após a morte do pai, um jovem rei regressa ao seu país e enfrenta um adversário que questiona o futuro e o legado da nação.', '2018-02-16', 200000000.00, '02:14:00', 1, 18, 18),
(19, 'Tudo em Todo o Lado ao Mesmo Tempo', 'Uma mulher envolvida numa auditoria fiscal descobre a existência de universos paralelos e precisa de enfrentar uma ameaça que atravessa várias realidades.', '2022-03-25', 25000000.00, '02:19:00', 10, 19, 19),
(20, 'Barbie', 'Uma boneca abandona o seu mundo perfeito e parte para o mundo real, onde começa a questionar a sua identidade e o significado da felicidade.', '2023-07-21', 145000000.00, '01:54:00', 5, 20, 20);

-- =============================================================
-- 9. RELACAO FILME-ATOR (41 associações)
-- =============================================================
INSERT INTO FilmeAtor (IdFilme, IdAtor) VALUES
(1, 1), (1, 2),
(2, 3), (2, 4),
(3, 5), (3, 6),
(4, 7), (4, 8),
(5, 9), (5, 10),
(6, 11), (6, 12),
(7, 13), (7, 14),
(8, 15), (8, 16),
(9, 17), (9, 18),
(10, 19), (10, 20),
(11, 21), (11, 22),
(12, 11), (12, 23), (12, 24),
(13, 25), (13, 26),
(14, 27), (14, 28),
(15, 29), (15, 30),
(16, 31), (16, 32),
(17, 33), (17, 34),
(18, 35), (18, 36),
(19, 37), (19, 38),
(20, 39), (20, 33);

-- =============================================================
-- 10. RELACAO FILME-ROTEIRISTA (20 associações)
-- =============================================================
INSERT INTO FilmeRoteirista (IdFilme, IdRoteirista) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20);

-- =============================================================
-- 11. ASSINATURAS (30 registos)
-- =============================================================
INSERT INTO Assinatura (IdAssinatura, DataAssinatura, IdPlano) VALUES
(1, '2025-01-10', 1),
(2, '2025-02-12', 2),
(3, '2025-03-20', 3),
(4, '2025-04-05', 1),
(5, '2025-05-17', 2),
(6, '2025-06-22', 3),
(7, '2025-07-03', 1),
(8, '2025-08-14', 2),
(9, '2025-09-09', 3),
(10, '2025-10-28', 1),
(11, '2025-11-11', 2),
(12, '2025-12-02', 3),
(13, '2026-01-06', 1),
(14, '2026-01-25', 2),
(15, '2026-02-13', 3),
(16, '2026-03-04', 1),
(17, '2026-03-19', 2),
(18, '2026-04-08', 3),
(19, '2026-04-27', 1),
(20, '2026-05-15', 2),
(21, '2026-06-01', 3),
(22, '2026-06-18', 1),
(23, '2026-07-07', 2),
(24, '2026-07-23', 3),
(25, '2026-08-12', 1),
(26, '2026-09-02', 2),
(27, '2026-09-21', 3),
(28, '2026-10-10', 1),
(29, '2026-10-26', 2),
(30, '2026-11-16', 3);

-- =============================================================
-- 12. PERFIS (40 registos)
-- =============================================================
INSERT INTO Perfil (IdPerfil, NomePerfil, IdAssinatura) VALUES
(1, 'Jonas', 1),
(2, 'Augusto', 1),
(3, 'Leandro', 2),
(4, 'André', 2),
(5, 'Pedro', 3),
(6, 'César', 3),
(7, 'João Pedro', 4),
(8, 'Flávio', 4),
(9, 'Otávio', 5),
(10, 'Júlio', 5),
(11, 'Abigail', 6),
(12, 'Maria', 6),
(13, 'Aurora', 7),
(14, 'Estéfane', 8),
(15, 'Alberto', 9),
(16, 'Catarina', 10),
(17, 'Verónica', 11),
(18, 'Marcos', 12),
(19, 'Cloe', 13),
(20, 'Felipe', 14),
(21, 'Phillip', 15),
(22, 'Patrícia', 16),
(23, 'Nora', 17),
(24, 'Tereza', 18),
(25, 'Donda', 19),
(26, 'Torres', 20),
(27, 'Santos', 21),
(28, 'Vasco', 22),
(29, 'Nelson', 23),
(30, 'Francisco', 24),
(31, 'Beatriz', 25),
(32, 'Kauã', 26),
(33, 'Martim', 27),
(34, 'Juilson', 28),
(35, 'Morgana', 29),
(36, 'Mariana', 30),
(37, 'Tomas', 7),
(38, 'Héctor', 8),
(39, 'Yasmin', 9),
(40, 'Helena', 10);

-- =============================================================
-- 13. ASSINANTES (30 registos)
-- =============================================================
INSERT INTO Assinante (IdAssinante, NomeUtilizador, Email, IdAssinatura, IdMetodoPagamento) VALUES
(1, 'Joana Silva', 'joana.silva@example.com', 1, 1),
(2, 'Miguel Costa', 'miguel.costa@example.com', 2, 2),
(3, 'Rita Ferreira', 'rita.ferreira@example.com', 3, 3),
(4, 'Diogo Martins', 'diogo.martins@example.com', 4, 4),
(5, 'Marta Oliveira', 'marta.oliveira@example.com', 5, 5),
(6, 'Tiago Santos', 'tiago.santos@example.com', 6, 6),
(7, 'Inês Rodrigues', 'ines.rodrigues@example.com', 7, 7),
(8, 'Pedro Almeida', 'pedro.almeida@example.com', 8, 8),
(9, 'Carolina Sousa', 'carolina.sousa@example.com', 9, 1),
(10, 'Gonçalo Pereira', 'goncalo.pereira@example.com', 10, 2),
(11, 'Beatriz Ribeiro', 'beatriz.ribeiro@example.com', 11, 3),
(12, 'Tomás Carvalho', 'tomas.carvalho@example.com', 12, 4),
(13, 'Leonor Gomes', 'leonor.gomes@example.com', 13, 5),
(14, 'Francisco Lopes', 'francisco.lopes@example.com', 14, 6),
(15, 'Matilde Santos', 'matilde.santos@example.com', 15, 7),
(16, 'Afonso Mendes', 'afonso.mendes@example.com', 16, 8),
(17, 'Sofia Rocha', 'sofia.rocha@example.com', 17, 1),
(18, 'Duarte Pinto', 'duarte.pinto@example.com', 18, 2),
(19, 'Eva Fernandes', 'eva.fernandes@example.com', 19, 3),
(20, 'Gabriel Moreira', 'gabriel.moreira@example.com', 20, 4),
(21, 'Mariana Cardoso', 'mariana.cardoso@example.com', 21, 5),
(22, 'Nuno Teixeira', 'nuno.teixeira@example.com', 22, 6),
(23, 'Lara Monteiro', 'lara.monteiro@example.com', 23, 7),
(24, 'Vasco Neves', 'vasco.neves@example.com', 24, 8),
(25, 'Clara Matos', 'clara.matos@example.com', 25, 1),
(26, 'André Correia', 'andre.correia@example.com', 26, 2),
(27, 'Catarina Faria', 'catarina.faria@example.com', 27, 3),
(28, 'Rodrigo Antunes', 'rodrigo.antunes@example.com', 28, 4),
(29, 'Madalena Reis', 'madalena.reis@example.com', 29, 5),
(30, 'Salvador Azevedo', 'salvador.azevedo@example.com', 30, 6);

-- =============================================================
-- 14. FAVORITOS (80 associações; dois filmes por perfil)
-- =============================================================
INSERT INTO Favorito (IdFilme, IdPerfil) VALUES
(1, 1), (7, 1),
(4, 2), (10, 2),
(7, 3), (13, 3),
(10, 4), (16, 4),
(13, 5), (19, 5),
(16, 6), (2, 6),
(19, 7), (5, 7),
(2, 8), (8, 8),
(5, 9), (11, 9),
(8, 10), (14, 10),
(11, 11), (17, 11),
(14, 12), (20, 12),
(17, 13), (3, 13),
(20, 14), (6, 14),
(3, 15), (9, 15),
(6, 16), (12, 16),
(9, 17), (15, 17),
(12, 18), (18, 18),
(15, 19), (1, 19),
(18, 20), (4, 20),
(1, 21), (7, 21),
(4, 22), (10, 22),
(7, 23), (13, 23),
(10, 24), (16, 24),
(13, 25), (19, 25),
(16, 26), (2, 26),
(19, 27), (5, 27),
(2, 28), (8, 28),
(5, 29), (11, 29),
(8, 30), (14, 30),
(11, 31), (17, 31),
(14, 32), (20, 32),
(17, 33), (3, 33),
(20, 34), (6, 34),
(3, 35), (9, 35),
(6, 36), (12, 36),
(9, 37), (15, 37),
(12, 38), (18, 38),
(15, 39), (1, 39),
(18, 40), (4, 40);

-- =============================================================
-- 15. CRITICAS DE CINEMA (40 registos)
-- =============================================================
INSERT INTO CriticaCinema
(IdCriticaCinema, Avaliacao, Comentario, IdFilme, IdPerfil) VALUES
(1, 4.80, 'Uma história emocionante, com personagens muito bem construídas.', 1, 1),
(2, 4.60, 'Um clássico intenso e muito bem realizado.', 2, 3),
(3, 4.90, 'Excelente equilíbrio entre ação, ambiente e desenvolvimento das personagens.', 3, 5),
(4, 4.70, 'Uma ideia original que convida a rever o filme.', 4, 7),
(5, 4.90, 'Um universo fantástico com uma aventura memorável.', 5, 9),
(6, 4.50, 'Uma história romântica com uma componente histórica marcante.', 6, 11),
(7, 5.00, 'Animação visualmente extraordinária e cheia de imaginação.', 7, 13),
(8, 4.40, 'Narrativa invulgar, diálogos fortes e ótimas interpretações.', 8, 15),
(9, 4.30, 'Uma aventura divertida com momentos de grande tensão.', 9, 17),
(10, 4.20, 'Um épico histórico com cenas de ação impressionantes.', 10, 19),
(11, 4.80, 'Uma animação divertida que continua a funcionar muito bem.', 11, 21),
(12, 4.70, 'Um policial complexo, com ritmo e interpretações excelentes.', 12, 23),
(13, 4.60, 'Uma crítica social inteligente e cheia de surpresas.', 13, 25),
(14, 4.90, 'Uma história familiar comovente e uma banda sonora fantástica.', 14, 27),
(15, 4.10, 'Constrói o suspense de forma eficaz e tem momentos inesperados.', 15, 29),
(16, 4.50, 'Ficção científica reflexiva, com uma atmosfera muito própria.', 16, 31),
(17, 4.70, 'Música, fotografia e romance combinam-se muito bem.', 17, 33),
(18, 4.40, 'Um filme de super-heróis com identidade visual forte.', 18, 35),
(19, 4.80, 'Criativo, imprevisível e emocionalmente surpreendente.', 19, 37),
(20, 4.30, 'Uma comédia colorida que também aborda temas importantes.', 20, 39),
(21, 3.90, 'Gostei da história, embora o ritmo seja um pouco lento.', 1, 2),
(22, 4.20, 'As personagens são interessantes e a história envelheceu bem.', 2, 4),
(23, 4.60, 'Um dos filmes de ação mais interessantes do seu género.', 3, 6),
(24, 4.10, 'A premissa é excelente, apesar de algumas partes exigirem atenção.', 4, 8),
(25, 4.70, 'Muito envolvente, especialmente para quem gosta de fantasia.', 5, 10),
(26, 3.80, 'Boa produção, mas a duração pode tornar-se cansativa.', 6, 12),
(27, 4.80, 'Uma experiência de animação diferente e muito bem conseguida.', 7, 14),
(28, 4.00, 'Tem cenas memoráveis, embora a narrativa não seja para todos.', 8, 16),
(29, 4.10, 'Uma aventura clássica que continua a divertir.', 9, 18),
(30, 4.00, 'Bom elenco e excelente ambiente histórico.', 10, 20),
(31, 4.90, 'Ótimo para ver em família e voltar a recordar a infância.', 11, 22),
(32, 4.50, 'A tensão mantém-se até ao final.', 12, 24),
(33, 4.70, 'O argumento tem várias camadas e merece uma segunda visualização.', 13, 26),
(34, 4.60, 'Muito bonito e com uma mensagem familiar forte.', 14, 28),
(35, 3.70, 'Interessante, mas algumas decisões das personagens parecem forçadas.', 15, 30),
(36, 4.30, 'Uma abordagem inteligente a um tema de ficção científica.', 16, 32),
(37, 4.80, 'Um musical moderno com excelentes interpretações.', 17, 34),
(38, 4.10, 'Boa ação e personagens interessantes.', 18, 36),
(39, 4.60, 'Muito original, embora seja um filme bastante invulgar.', 19, 38),
(40, 4.20, 'Divertido e visualmente apelativo.', 20, 40);

-- ==============================================
-- ALTERS, DROPS, ON DELETE CASCADE E UPDATE
-- ==============================================
-- Drops e On Delete Cascede

DROP TABLE Perfil;
CREATE TABLE Perfil(
	IdPerfil INT AUTO_INCREMENT,
    NomePerfil VARCHAR(150),
    -- FotoPerfil LONGBLOB NOT NULL,
    IdAssinatura INT,
    CONSTRAINT PK_Perfil PRIMARY KEY(IdPerfil),
    CONSTRAINT FK_AssinaturaP FOREIGN KEY(IdAssinatura) REFERENCES Assinatura(IdAssinatura) ON DELETE CASCADE
);

DROP TABLE Favorito;
CREATE TABLE Favorito(
	IdFilme INT,
    IdPerfil INT,
    CONSTRAINT PKC_Favorito PRIMARY KEY(IdFilme, IdPerfil),
    CONSTRAINT FK_FilmeF FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme) ON DELETE CASCADE,
    CONSTRAINT FK_PerfilF FOREIGN KEY(IdPerfil) REFERENCES Perfil(IdPerfil) ON DELETE CASCADE
);

DROP TABLE CriticaCinema;
CREATE TABLE CriticaCinema(
	IdCriticaCinema INT AUTO_INCREMENT,
    Avaliacao DECIMAL(3, 2) NOT NULL CHECK(Avaliacao BETWEEN 1.00 AND 5.00),
    Comentario TEXT,
    IdFilme INT,
    IdPerfil INT,
	CONSTRAINT PK_CriticaCinema PRIMARY KEY(IdCriticaCinema),
    CONSTRAINT FK_FilmeR FOREIGN KEY(IdFilme) REFERENCES Filme(IdFilme) ON DELETE CASCADE,
    CONSTRAINT FK_PerfilR FOREIGN KEY(IdPerfil) REFERENCES Perfil(IdPerfil) ON DELETE CASCADE
);

DROP TABLE Assinante;
CREATE TABLE Assinante(
	IdAssinante INT AUTO_INCREMENT,
    NomeUtilizador VARCHAR(150) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE CHECK(Email LIKE "%@%.%"),
    IdAssinatura INT,
    IdMetodoPagamento INT,
	CONSTRAINT PK_Assinante PRIMARY KEY(IdAssinante),
    CONSTRAINT FK_Assinatura FOREIGN KEY(IdAssinatura) REFERENCES Assinatura(IdAssinatura) ON DELETE CASCADE,
    CONSTRAINT FK_MetodoPagamento FOREIGN KEY(IdMetodoPagamento) REFERENCES MetodoPagamento(IdMetodoPagamento)
);

DROP TABLE Assinatura;
CREATE TABLE Assinatura(
	IdAssinatura INT AUTO_INCREMENT,
    DataAssinatura DATE,
    IdPlano INT,
    CONSTRAINT PK_Assinatura PRIMARY KEY(IdAssinatura),
    CONSTRAINT FK_Plano FOREIGN KEY(IdPlano) REFERENCES Plano(IdPlano) ON DELETE CASCADE
);


-- Alters
ALTER TABLE Ator
MODIFY COLUMN DataNascimento Date NOT NULL;
ALTER TABLE Diretor
MODIFY COLUMN DataNascimento Date NOT NULL;
ALTER TABLE Roteirista
MODIFY COLUMN DataNascimento Date NOT NULL;
ALTER TABLE Assinatura
MODIFY COLUMN DataAssinatura Date DEFAULT(CURRENT_DATE());
ALTER TABLE Assinante
ADD CONSTRAINT UNQ_NomeUtilizador UNIQUE(NomeUtilizador);

-- Update
UPDATE GeneroFilme
SET Nome = "Infantil"
WHERE IdGeneroFilme = 20;