using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WEB_PROGRAMACAO_PII
{
    public partial class Mentor : System.Web.UI.Page
    {
        private readonly string connStr =
            ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (VerificarLoginInvalido())
            {
                Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                CarregarAlunos();
            }
        }

        private bool VerificarLoginInvalido()
        {
            return Session["id_usuario"] == null
                || Session["id_aluno"] == null
                || Session["tipo_usuario"] == null
                || Session["tipo_usuario"].ToString() != "mentor";
        }

        private void CarregarAlunos()
        {
            int idMentor = Convert.ToInt32(Session["id_aluno"]);
            string filtroStatus = ddlFiltroStatus.SelectedValue;

            string sql = @"
                SELECT
                    m.id_mentoria AS IdMentoria,
                    a.nome AS NomeAluno,
                    CASE
                        WHEN cur.sigla IS NULL AND cur.nome IS NULL THEN 'Não informado'
                        ELSE ISNULL(NULLIF(LTRIM(RTRIM(cur.sigla)), ''), cur.nome) + ' - ' + CAST(cur.periodo AS VARCHAR(10)) + 'º sem'
                    END AS CursoSemestre,
                    mat.nome AS NomeMateria,
                    CONVERT(VARCHAR(10), m.data, 103) + ' • ' +
                        CONVERT(VARCHAR(5), m.hora_inicio, 108) + ' às ' +
                        CONVERT(VARCHAR(5), m.hora_final, 108) AS DataHorario,
                    LTRIM(RTRIM(m.status)) AS Status
                FROM Mentoria m
                INNER JOIN Aluno a ON a.id_aluno = m.id_aluno
                INNER JOIN Materia mat ON mat.id_materia = m.id_materia
                OUTER APPLY (
                    SELECT TOP 1 c.sigla, c.nome, c.periodo
                    FROM Aluno_Curso ac
                    INNER JOIN Curso c ON c.id_curso = ac.id_curso
                    WHERE ac.id_aluno = a.id_aluno
                    ORDER BY ac.id_aluno_curso DESC
                ) cur
                WHERE m.id_mentor = @id_mentor
                  AND m.status <> 'Cancelada'";

            if (!string.IsNullOrEmpty(filtroStatus) && filtroStatus != "TODOS")
            {
                sql += " AND LTRIM(RTRIM(m.status)) = @status";
            }

            sql += " ORDER BY m.data DESC, m.hora_inicio ASC";

            DataTable tabela = new DataTable();

            try
            {
                using (SqlConnection conexao = new SqlConnection(connStr))
                using (SqlCommand comando = new SqlCommand(sql, conexao))
                {
                    comando.Parameters.AddWithValue("@id_mentor", idMentor);

                    if (!string.IsNullOrEmpty(filtroStatus) && filtroStatus != "TODOS")
                    {
                        comando.Parameters.AddWithValue("@status", filtroStatus);
                    }

                    using (SqlDataAdapter adaptador = new SqlDataAdapter(comando))
                    {
                        adaptador.Fill(tabela);
                    }
                }

                gvAlunos.DataSource = tabela;
                gvAlunos.DataBind();

                lblTotalAlunos.Text = tabela.Rows.Count + (tabela.Rows.Count == 1 ? " aluno" : " alunos");
            }
            catch (Exception ex)
            {
                ExibirMensagem("Erro ao carregar alunos: " + ex.Message, true);
            }
        }

        protected void gvAlunos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Presente" || e.CommandName == "Ausente")
            {
                int idMentoria = Convert.ToInt32(e.CommandArgument);
                int idMentor = Convert.ToInt32(Session["id_aluno"]);
                string novoStatus = e.CommandName;

                string sqlUpdate = @"
                    UPDATE Mentoria
                    SET status = @status
                    WHERE id_mentoria = @id_mentoria
                      AND id_mentor = @id_mentor";

                try
                {
                    using (SqlConnection conexao = new SqlConnection(connStr))
                    using (SqlCommand comando = new SqlCommand(sqlUpdate, conexao))
                    {
                        comando.Parameters.AddWithValue("@status", novoStatus);
                        comando.Parameters.AddWithValue("@id_mentoria", idMentoria);
                        comando.Parameters.AddWithValue("@id_mentor", idMentor);

                        conexao.Open();
                        int linhasAfetadas = comando.ExecuteNonQuery();

                        if (linhasAfetadas > 0)
                        {
                            ExibirMensagem("Situação atualizada para \"" + novoStatus + "\" com sucesso.", false);
                        }
                        else
                        {
                            ExibirMensagem("Não foi possível atualizar este agendamento.", true);
                        }
                    }

                    CarregarAlunos();
                }
                catch (Exception ex)
                {
                    ExibirMensagem("Erro ao salvar situação: " + ex.Message, true);
                }
            }
        }

        protected void ddlFiltroStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblMensagem.Visible = false;
            CarregarAlunos();
        }

        protected void btnSair_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        private void ExibirMensagem(string texto, bool erro)
        {
            lblMensagem.Text = texto;
            lblMensagem.CssClass = erro ? "mensagem-status mensagem-status--erro" : "mensagem-status";
            lblMensagem.Visible = true;
        }
    }
}
