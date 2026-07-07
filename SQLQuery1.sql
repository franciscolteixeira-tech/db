CREATE DATABASE banco;

USE banco;

CREATE TABLE agencias(
id_agencia INT IDENTITY(1,1) PRIMARY KEY,
nome_agencia VARCHAR (100) NOT NULL,
codigo_agencia VARCHAR (10) UNIQUE,
endereco VARCHAR (200),
telefone VARCHAR (20),
);

CREATE TABLE clientes(
id_cliente INT IDENTITY(1,1) PRIMARY KEY,
nome_cliente VARCHAR (100),
cpf VARCHAR (14) UNIQUE,
email VARCHAR (100) UNIQUE,
telefone VARCHAR(50),
id_agencia INT,
FOREIGN KEY (id_agencia) REFERENCES agencias(id_agencia)
);

CREATE TABLE funcionarios(
id_fucionario INT IDENTITY (1,1) PRIMARY KEY,
nome VARCHAR(100),
cpf VARCHAR(14) UNIQUE,
email VARCHAR(50) UNIQUE,
cargo INT,
id_agencia INT,
FOREIGN KEY (id_agencia) REFERENCES agencias(id_agencia)
);

CREATE TABLE contas(
id_conta INT IDENTITY(1,1) PRIMARY KEY,
numero_conta VARCHAR(20) UNIQUE,
tipo_conta VARCHAR(10) CHECK (tipo_conta IN ('CORRENTE','POUPANCA')),
saldo DECIMAL (12,2) CHECK  (saldo >=0),
id_cliente INT,
id_agencia INT,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_agencia) REFERENCES agencias(id_agencia)
);

CREATE TABLE transacoes(
id_transacoes INT IDENTITY(1,1) PRIMARY KEY,
id_conta INT,
id_funcionario INT,
tipo_transacao VARCHAR(35) CHECK (tipo_transacao IN ('DEPOSITO','SAQUE','TRANSFERENCIA')),
valor DECIMAL(12,2) CHECK (valor > 0),
data_transacao DATE,
FOREIGN KEY (id_conta) REFERENCES contas(id_conta),
FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario) 
);

CREATE TABLE Emprestimo(
id_emprestimo INT IDENTITY(1,1) PRIMARY KEY,
id_cliente INT,
valor_solicitado DECIMAL(12,2) CHECK (valor_solicitado >0),
data_solicitacao DATE,
status_pagamento VARCHAR(10) CHECK (status_emprestimo IN ('PAGO','PEDENTE')),
FOREIGN KEY (id_emprestimo) REFERENCES emprestimos(id_emprestimo)
);

CREATE TABLE ParcelasEnprestimos(
id_parcela INT IDENTITY(1,1) PRIMARY KEY,
id_enprestimo INT,
numero_parcelas INT,
valor_parcela DECIMAL(12,2) CHECK (valor_parcela >10),
data_vencimento DATE,
status_pagamento VARCHAR(10) CHECK (status_pagamento

SELECT * FROM agencias
SELECT * FROM clientes
Select *from funcionarios

