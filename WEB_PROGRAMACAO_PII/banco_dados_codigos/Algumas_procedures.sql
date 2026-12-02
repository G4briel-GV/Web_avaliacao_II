CREATE PROCEDURE ListarAlunos
AS
BEGIN
    SELECT id_aluno, nome
    FROM Aluno
    ORDER BY nome;
END
GO

CREATE PROCEDURE TipoAluno
    @id_aluno INT
AS
BEGIN
    SELECT mentor
    FROM Aluno
    WHERE id_aluno = @id_aluno;
END
GO

CREATE PROCEDURE AtualizarTipoAluno
    @id_aluno INT,
    @mentor NCHAR(1)
AS
BEGIN
    UPDATE Aluno
    SET mentor = @mentor
    WHERE id_aluno = @id_aluno;
END
GO

CREATE PROCEDURE LimparMateriasAluno
    @id_aluno INT
AS
BEGIN
    DELETE FROM mentor_materia
    WHERE id_aluno = @id_aluno;
END
GO

CREATE PROCEDURE InserirMateriaAluno
    @id_aluno INT,
    @id_materia INT
AS
BEGIN
    INSERT INTO mentor_materia (id_aluno, id_materia)
    VALUES (@id_aluno, @id_materia);
END
GO