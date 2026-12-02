using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WEB_PROGRAMACAO_PII
{
    public partial class Diretor2 : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["tipo_usuario"] == null || Session["tipo_usuario"].ToString() != "coordenacao")
            {
                Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                carregarAlunos();
                if (ddlAluno.Items.Count == 0)
                {
                    lblMensagem.Text = "Nenhum aluno cadastrado.";
                    return;
                }
                carregarDadosAluno();
            }
        }

        private void carregarAlunos()
        {
            SqlConnection conexao = new SqlConnection(cs);
            try
            {
                SqlCommand comando = new SqlCommand("EXEC ListarAlunos", conexao);
                DataTable tabela = new DataTable();
                SqlDataAdapter adaptador = new SqlDataAdapter(comando);
                adaptador.Fill(tabela);
                ddlAluno.DataSource = tabela;
                ddlAluno.DataTextField = "nome";
                ddlAluno.DataValueField = "id_aluno";
                ddlAluno.DataBind();
            }
            finally
            {
                conexao.Close();
            }
        }

        private void lerGradeParaTabela()
        {
            DataTable tabela = (DataTable)ViewState["tabela"];

            for (int i = 0; i < gvMaterias.Rows.Count; i++)
            {
                DropDownList ddl = (DropDownList)gvMaterias.Rows[i].FindControl("ddlMaterias");
                if (ddl.SelectedValue == "")
                    tabela.Rows[i]["id_materia"] = DBNull.Value;
                else
                    tabela.Rows[i]["id_materia"] = Convert.ToInt32(ddl.SelectedValue);
            }

            ViewState["tabela"] = tabela;
        }

        private void carregarDadosAluno()
        {
            int id_aluno = Convert.ToInt32(ddlAluno.SelectedValue);

            SqlDataAdapter daTipo = new SqlDataAdapter("EXEC TipoAluno " + id_aluno, cs);
            DataTable dtTipo = new DataTable();
            daTipo.Fill(dtTipo);
            ddlTipo.SelectedValue = dtTipo.Rows[0][0].ToString().Trim();

            SqlDataAdapter daMat = new SqlDataAdapter("SELECT id_materia FROM mentor_materia WHERE id_aluno = " + id_aluno, cs);
            DataTable tabela = new DataTable();
            daMat.Fill(tabela);

            ViewState["tabela"] = tabela;
            gvMaterias.DataSource = tabela;
            gvMaterias.DataBind();
        }

        protected void ddlAluno_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblMensagem.Text = "";
            carregarDadosAluno();
        }

        protected void gvMaterias_RowDataBound2(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddl = (DropDownList)e.Row.FindControl("ddlMaterias");

                SqlDataAdapter da = new SqlDataAdapter("SELECT id_materia, nome FROM Materia", cs);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddl.DataSource = dt;
                ddl.DataTextField = "nome";
                ddl.DataValueField = "id_materia";
                ddl.DataBind();
                ddl.Items.Insert(0, new ListItem("Selecione uma matéria", ""));

                DataRowView linha = (DataRowView)e.Row.DataItem;
                ddl.SelectedValue = linha["id_materia"].ToString();
            }
        }

        protected void gvMaterias_RowCommand2(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Remover")
            {
                lerGradeParaTabela();
                int indice = Convert.ToInt32(e.CommandArgument);
                DataTable tabela = (DataTable)ViewState["tabela"];
                tabela.Rows.RemoveAt(indice);
                ViewState["tabela"] = tabela;
                gvMaterias.DataSource = tabela;
                gvMaterias.DataBind();
            }
        }

        protected void btnAdicionar_Click(object sender, EventArgs e)
        {
            lblMensagem.Text = "";

            if (ddlAluno.SelectedIndex < 0)
            {
                lblMensagem.Text = "Escolha um aluno antes de adicionar uma matéria.";
                return;
            }

            if (ddlTipo.SelectedValue != "S")
            {
                lblMensagem.Text = "Apenas mentores podem ter matérias.";
                return;
            }

            lerGradeParaTabela();
            DataTable tabela = (DataTable)ViewState["tabela"];
            tabela.Rows.Add(tabela.NewRow());

            ViewState["tabela"] = tabela;
            gvMaterias.DataSource = tabela;
            gvMaterias.DataBind();
        }

        protected void btnSalvar_Click(object sender, EventArgs e)
        {
            lblMensagem.Text = "";

            if (ddlAluno.SelectedIndex < 0)
            {
                lblMensagem.Text = "Escolha um aluno antes de salvar.";
                return;
            }

            lerGradeParaTabela();
            DataTable tabela = (DataTable)ViewState["tabela"];

            for (int i = 0; i < tabela.Rows.Count; i++)
            {
                if (tabela.Rows[i]["id_materia"] == DBNull.Value)
                {
                    lblMensagem.Text = "Selecione uma matéria em todas as linhas ou remova a linha vazia.";
                    return;
                }
                for (int j = i + 1; j < tabela.Rows.Count; j++)
                {
                    if (tabela.Rows[i]["id_materia"].ToString() == tabela.Rows[j]["id_materia"].ToString())
                    {
                        lblMensagem.Text = "Há matérias repetidas.";
                        return;
                    }
                }
            }

            int id_aluno = Convert.ToInt32(ddlAluno.SelectedValue);
            bool ehMentor = ddlTipo.SelectedValue == "S";

            SqlConnection conexao = new SqlConnection(cs);
            SqlTransaction transacao = null;
            try
            {
                conexao.Open();
                transacao = conexao.BeginTransaction();

                SqlCommand comandoTipo = new SqlCommand("EXEC AtualizarTipoAluno @id_aluno, @mentor", conexao, transacao);
                comandoTipo.Parameters.AddWithValue("@id_aluno", id_aluno);
                comandoTipo.Parameters.AddWithValue("@mentor", ddlTipo.SelectedValue);
                comandoTipo.ExecuteNonQuery();

                SqlCommand comandoLimpar = new SqlCommand("EXEC LimparMateriasAluno @id_aluno", conexao, transacao);
                comandoLimpar.Parameters.AddWithValue("@id_aluno", id_aluno);
                comandoLimpar.ExecuteNonQuery();

                if (ehMentor)
                {
                    for (int i = 0; i < tabela.Rows.Count; i++)
                    {
                        SqlCommand comandoInserir = new SqlCommand("EXEC InserirMateriaAluno @id_aluno, @id_materia", conexao, transacao);
                        comandoInserir.Parameters.AddWithValue("@id_aluno", id_aluno);
                        comandoInserir.Parameters.AddWithValue("@id_materia", tabela.Rows[i]["id_materia"]);
                        comandoInserir.ExecuteNonQuery();
                    }
                }

                transacao.Commit();
            }
            catch (Exception ex)
            {
                lblMensagem.Text = "Erro ao salvar: " + ex.Message;
                return;
            }
            finally
            {
                conexao.Close();
            }

            carregarDadosAluno();
            lblMensagem.Text = "Alterações salvas com sucesso!";
        }
    }
}