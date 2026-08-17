CREATE DATABASE app_habitos;
USE app_habitos;

CREATE TABLE usuario(
user_id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(150) NOT NULL UNIQUE,
senha VARCHAR(255) NOT NULL,
data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE grupo(
grupo_id INT AUTO_INCREMENT PRIMARY KEY,
nome_grupo VARCHAR(100) NOT NULL,
criador_id INT NOT NULL,
data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (criador_id) REFERENCES usuario(user_id)
);

CREATE TABLE participacao(
usuario_id INT NOT NULL,
grupo_id INT NOT NULL,
data_entrada DATE NOT NULL,
papel ENUM('admin', 'membro'),
PRIMARY KEY(usuario_id, grupo_id),
FOREIGN KEY (usuario_id) REFERENCES usuario(user_id),
FOREIGN KEY (grupo_id) REFERENCES grupo(grupo_id)
);

CREATE TABLE habito(
habito_id INT AUTO_INCREMENT PRIMARY KEY,
grupo_id INT NOT NULL,
nome VARCHAR(150) NOT NULL,
tipo ENUM('bom', 'mau') NOT NULL,
valor_pontos INT NOT NULL DEFAULT 1,
limite_semanal INT NULL, 
FOREIGN KEY (grupo_id) REFERENCES grupo(grupo_id)
);

CREATE TABLE checkin(
checkin_id INT AUTO_INCREMENT PRIMARY KEY,
usuario_id INT NOT NULL,
habito_id INT NOT NULL,
data DATE NOT NULL,
FOREIGN KEY (usuario_id) REFERENCES usuario(user_id),
FOREIGN KEY (habito_id) REFERENCES habito(habito_id),
UNIQUE (usuario_id, habito_id, data)
);