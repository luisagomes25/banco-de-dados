SELECT r.id_reserva, h.nome, r.data_checkin, r.data_checkout
FROM Reserva r
JOIN Hospede h ON h.id_hospede = r.id_hospede;

SELECT r.id_reserva, f.nome AS funcionario, r.data_checkin
FROM Reserva r
JOIN Funcionario f ON f.id_funcionario = r.id_funcionario;

SELECT ss.id_solicitacao, s.nome AS servico, ss.data_solicitacao
FROM ServicoSolicitado ss
JOIN Servico s ON s.id_servico = ss.id_servico;

SELECT c.id_consumo, h.nome, c.produto, c.valor
FROM Consumo c
JOIN Hospede h ON h.id_hospede = c.id_hospede;

SELECT c.id_consumo, q.numero AS quarto, c.produto, c.valor
FROM Consumo c
JOIN Quarto q ON q.id_quarto = c.id_quarto;

SELECT r.id_reserva, h.nome, q.numero
FROM Reserva r
JOIN Hospede h ON h.id_hospede = r.id_hospede
JOIN Quarto q ON q.id_quarto = r.id_quarto;

SELECT ss.id_solicitacao, f.nome AS funcionario, s.nome AS servico
FROM ServicoSolicitado ss
JOIN Funcionario f ON f.id_funcionario = ss.id_funcionario
JOIN Servico s ON s.id_servico = ss.id_servico;

SELECT e.nome AS evento, f.nome AS organizador, e.data_evento
FROM Evento e
JOIN Funcionario f ON f.id_funcionario = e.id_funcionario;

SELECT e.nome AS evento, h.nome AS hospede
FROM ParticipacaoEvento pe
JOIN Evento e ON e.id_evento = pe.id_evento
JOIN Hospede h ON h.id_hospede = pe.id_hospede;

SELECT h.nome, s.nome AS servico, ss.data_solicitacao
FROM ServicoSolicitado ss
JOIN Hospede h ON h.id_hospede = ss.id_hospede
JOIN Servico s ON s.id_servico = ss.id_servico;

SELECT c.produto, c.valor, f.nome AS funcionario
FROM Consumo c
JOIN Funcionario f ON f.id_funcionario = c.id_funcionario;

SELECT e.nome AS evento, h.nome AS participante
FROM ParticipacaoEvento pe
JOIN Evento e ON e.id_evento = pe.id_evento
JOIN Hospede h ON h.id_hospede = pe.id_hospede;
