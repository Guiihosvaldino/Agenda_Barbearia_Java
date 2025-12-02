
INSERT INTO clientes (dataNasc, nome, senha, telefone)
VALUES
('1990-05-10', 'Pedro Oliveira', '1234', '11988887777'),
('1988-03-22', 'Lucas Pereira', 'abcd', '11999996666'),
('1995-10-01', 'José Carlos', 'senha1', '11977776666'),
('2000-12-25', 'Mariana Silva', 'pass1', '11966665555'),
('1985-07-14', 'Roberto Lima', 'xyz789', '11955554444');

INSERT INTO Profissional (especialidade, nome)
VALUES
('Corte Masculino', 'Carlos Silva'),
('Barba', 'Rafael Souza'),
('Corte e Barba', 'Marcos Andrade'),
('Sobrancelha', 'Paulo Mendes'),
('Tintura', 'Ricardo Alves');

INSERT INTO servico (duracao, nomeServico, valor)
VALUES
('30 min', 'Corte Masculino', 30.00),
('20 min', 'Barba', 20.00),
('45 min', 'Corte + Barba', 45.00),
('15 min', 'Sobrancelha', 15.00),
('60 min', 'Tintura Completa', 80.00);

INSERT INTO Agenda (data, hora, status, idClientes, idProfissional, idServico)
VALUES
('20250115', '1400', 'CONFIRMADO', 1, 1, 1),
('20250116', '1500', 'PENDENTE',   2, 1, 2),
('20250117', '1000', 'CANCELADO',  3, 2, 3),
('20250118', '0900', 'CONFIRMADO', 4, 4, 4),
('20250119', '1100', 'PENDENTE',   5, 5, 5);

INSERT INTO usuario (nomeUsuario, senha)
VALUES
('admin', '1234'),
('joao', 'senha123'),
('maria', 'abc123'),
('pedro', 'pass45'),
('barber', 'cut2025');

