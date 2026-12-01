-- =====================================================================
--  Banco de dados do projeto ProjPesquisaWeb_Completo (Ciber Desafio)
--  Compativel com MySQL 5.7+/8 e MariaDB (XAMPP)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS pesquisabd
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE pesquisabd;

-- "nome" e a chave primaria porque o sistema edita e exclui sempre
-- "where nome = ?" (EditarDAO e ExcluirDAO).
CREATE TABLE IF NOT EXISTS pesquisa (
    nome   VARCHAR(100) NOT NULL,
    email  VARCHAR(100) NOT NULL,
    R1     TINYINT      NOT NULL,
    R2     TINYINT      NOT NULL,
    R3     TINYINT      NOT NULL,
    R4     TINYINT      NOT NULL,
    R5     TINYINT      NOT NULL,
    R6     TINYINT      NOT NULL,
    R7     TINYINT      NOT NULL,
    R8     TINYINT      NOT NULL,
    PRIMARY KEY (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Conferir (opcional):
-- DESCRIBE pesquisa;
-- SELECT * FROM pesquisa;
