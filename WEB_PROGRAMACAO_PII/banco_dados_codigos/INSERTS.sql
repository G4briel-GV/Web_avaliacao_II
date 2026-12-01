INSERT INTO Usuario (email, senha)
VALUES ('teste.aluno2@fatec.br', '123456'),
	   ('teste.aluno3@fatec.br', '123456')                            
GO

INSERT INTO Aluno (id_usuario, matricula, mentor, nome)
VALUES ((SELECT id_usuario FROM Usuario WHERE email = 'teste.aluno2@fatec.br'), '1000000003', 'N', 'Warner'),
	   ((SELECT id_usuario FROM Usuario WHERE email = 'teste.aluno3@fatec.br'), '1000000004', 'N', 'Batman')