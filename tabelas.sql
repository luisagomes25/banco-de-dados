CREATE TABLE Hospede (
    id_hospede INT PRIMARY KEY,
    nome VARCHAR(150),
    telefone VARCHAR(20),
    email VARCHAR(120)
);

CREATE TABLE Funcionario (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(150),
    cargo VARCHAR(100)
);

CREATE TABLE Quarto (
    id_quarto INT PRIMARY KEY,
    numero INT,
    categoria VARCHAR(50),
    valor_diaria DECIMAL(10,2)
);

CREATE TABLE Reserva (
    id_reserva INT PRIMARY KEY,
    id_hospede INT,
    id_quarto INT,
    id_funcionario INT,
    data_checkin DATE,
    data_checkout DATE,
    FOREIGN KEY (id_hospede) REFERENCES Hospede(id_hospede),
    FOREIGN KEY (id_quarto) REFERENCES Quarto(id_quarto),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Servico (
    id_servico INT PRIMARY KEY,
    nome VARCHAR(100),
    valor DECIMAL(10,2)
);

CREATE TABLE ServicoSolicitado (
    id_solicitacao INT PRIMARY KEY,
    id_hospede INT,
    id_quarto INT,
    id_funcionario INT,
    id_servico INT,
    data_solicitacao DATE,
    FOREIGN KEY (id_hospede) REFERENCES Hospede(id_hospede),
    FOREIGN KEY (id_quarto) REFERENCES Quarto(id_quarto),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario),
    FOREIGN KEY (id_servico) REFERENCES Servico(id_servico)
);

CREATE TABLE Consumo (
    id_consumo INT PRIMARY KEY,
    id_hospede INT,
    id_quarto INT,
    id_funcionario INT,
    produto VARCHAR(100),
    valor DECIMAL(10,2),
    data_consumo DATE,
    FOREIGN KEY (id_hospede) REFERENCES Hospede(id_hospede),
    FOREIGN KEY (id_quarto) REFERENCES Quarto(id_quarto),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Evento (
    id_evento INT PRIMARY KEY,
    nome VARCHAR(150),
    data_evento DATE,
    id_funcionario INT,
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE ParticipacaoEvento (
    id_evento INT,
    id_hospede INT,
    PRIMARY KEY(id_evento, id_hospede),
    FOREIGN KEY (id_evento) REFERENCES Evento(id_evento),
    FOREIGN KEY (id_hospede) REFERENCES Hospede(id_hospede)
);
