-- Projeto Social LegalJah
-- Projeto Integrador Extensionista II - Atividade 2
-- Banco de dados relacional: MySQL 8.0+
-- Observacao: estrutura proposta para o projeto social. Ajustar caso o MER
-- desenvolvido no PIE I contenha entidades ou relacionamentos diferentes.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS legaljah;

CREATE DATABASE legaljah
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE legaljah;

-- Pessoas atendidas pelo projeto social
CREATE TABLE pessoa_atendida (
    id_pessoa_atendida INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(120) UNIQUE,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
    CONSTRAINT chk_pessoa_status
        CHECK (status IN ('ATIVO', 'INATIVO'))
) ENGINE=InnoDB;

-- Voluntarios que colaboram com o projeto
CREATE TABLE voluntario (
    id_voluntario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
    CONSTRAINT chk_voluntario_status
        CHECK (status IN ('ATIVO', 'INATIVO'))
) ENGINE=InnoDB;

-- Areas em que o projeto oferece orientacao ou apoio
CREATE TABLE area_atuacao (
    id_area INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao VARCHAR(500),
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVA',
    CONSTRAINT chk_area_status
        CHECK (status IN ('ATIVA', 'INATIVA'))
) ENGINE=InnoDB;

-- Registro dos atendimentos realizados
CREATE TABLE atendimento (
    id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa_atendida INT NOT NULL,
    id_voluntario INT NOT NULL,
    id_area INT NOT NULL,
    data_atendimento DATETIME NOT NULL,
    descricao TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'AGENDADO',
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_atendimento_status
        CHECK (status IN ('AGENDADO', 'REALIZADO', 'CANCELADO')),
    CONSTRAINT fk_atendimento_pessoa
        FOREIGN KEY (id_pessoa_atendida)
        REFERENCES pessoa_atendida (id_pessoa_atendida)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_atendimento_voluntario
        FOREIGN KEY (id_voluntario)
        REFERENCES voluntario (id_voluntario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_atendimento_area
        FOREIGN KEY (id_area)
        REFERENCES area_atuacao (id_area)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Atividades, oficinas ou acoes promovidas pela ONG
CREATE TABLE atividade (
    id_atividade INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT,
    data_atividade DATETIME NOT NULL,
    local VARCHAR(150),
    vagas INT NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'PLANEJADA',
    CONSTRAINT chk_atividade_vagas CHECK (vagas >= 0),
    CONSTRAINT chk_atividade_status
        CHECK (status IN ('PLANEJADA', 'REALIZADA', 'CANCELADA'))
) ENGINE=InnoDB;

-- Relacionamento N:N entre voluntarios e atividades
CREATE TABLE atividade_voluntario (
    id_atividade INT NOT NULL,
    id_voluntario INT NOT NULL,
    funcao VARCHAR(100),
    data_inscricao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_atividade, id_voluntario),
    CONSTRAINT fk_atividade_voluntario_atividade
        FOREIGN KEY (id_atividade)
        REFERENCES atividade (id_atividade)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_atividade_voluntario_voluntario
        FOREIGN KEY (id_voluntario)
        REFERENCES voluntario (id_voluntario)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- Relacionamento N:N entre pessoas atendidas e atividades
CREATE TABLE atividade_pessoa (
    id_atividade INT NOT NULL,
    id_pessoa_atendida INT NOT NULL,
    data_inscricao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    presenca VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
    PRIMARY KEY (id_atividade, id_pessoa_atendida),
    CONSTRAINT chk_atividade_pessoa_presenca
        CHECK (presenca IN ('PENDENTE', 'PRESENTE', 'AUSENTE')),
    CONSTRAINT fk_atividade_pessoa_atividade
        FOREIGN KEY (id_atividade)
        REFERENCES atividade (id_atividade)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_atividade_pessoa_pessoa
        FOREIGN KEY (id_pessoa_atendida)
        REFERENCES pessoa_atendida (id_pessoa_atendida)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;
