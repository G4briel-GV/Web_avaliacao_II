CREATE OR ALTER PROCEDURE infoAlunos
    @id_aluno INT
AS
BEGIN
    SELECT
        Aluno.nome   AS nome_aluno,
        Materia.nome AS nome_materia
    FROM Aluno
    INNER JOIN mentor_materia ON mentor_materia.id_aluno = Aluno.id_aluno
    INNER JOIN Materia        ON Materia.id_materia = mentor_materia.id_materia
    WHERE Aluno.id_aluno = @id_aluno AND Aluno.mentor = 'S';
END
GO