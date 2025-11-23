SELECT * FROM Hospede;

SELECT * FROM Hospede
WHERE nome LIKE '%Maria%';

SELECT * FROM Funcionario;

SELECT * FROM Quarto
WHERE categoria = 'Luxo';

SELECT * FROM Servico
WHERE valor > 50;

SELECT * FROM Consumo
WHERE valor > 10;

SELECT * FROM Reserva
WHERE data_checkin > '2025-01-01';

SELECT * FROM Evento
WHERE MONTH(data_evento) = 12 AND YEAR(data_evento) = 2025;

SELECT * FROM ServicoSolicitado
WHERE YEAR(data_solicitacao) = 2025;

SELECT * FROM Consumo
WHERE id_funcionario = 10;

SELECT * FROM Reserva
WHERE id_hospede = 7;

SELECT * FROM Evento
WHERE id_funcionario = 3;
