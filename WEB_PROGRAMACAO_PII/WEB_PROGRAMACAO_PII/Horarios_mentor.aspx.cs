using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WEB_PROGRAMACAO_PII
{
    public partial class Horarios_mentor : System.Web.UI.Page
    {
        private void lerGradeParaTabela()
        {
            DataTable tabela = (DataTable)ViewState["tabela"];
            for (int i = 0; i < gvHorarios.Rows.Count; i++)
            {
                DropDownList ddl = (DropDownList)gvHorarios.Rows[i].FindControl("ddlDiaSemana");
                tabela.Rows[i]["dia_semana"] = ddl.SelectedValue;
                TextBox txtInicio = (TextBox)gvHorarios.Rows[i].FindControl("txtHoraInicio");
                if (string.IsNullOrWhiteSpace(txtInicio.Text))
                {
                    tabela.Rows[i]["inicio"] = DBNull.Value;
                }
                else
                {
                    tabela.Rows[i]["inicio"] = TimeSpan.Parse(txtInicio.Text);
                }

                TextBox txtFim = (TextBox)gvHorarios.Rows[i].FindControl("txtHoraFim");
                if (string.IsNullOrWhiteSpace(txtFim.Text))
                {
                    tabela.Rows[i]["fim"] = DBNull.Value;
                }
                else
                {
                    tabela.Rows[i]["fim"] = TimeSpan.Parse(txtFim.Text);
                }
            }
            ViewState["tabela"] = tabela;
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["id_aluno"] == null || Session["tipo_usuario"].ToString() != "mentor")
            {
                Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
            }
            if (!IsPostBack)
            {
                carregarHorarios();
            }
        }
        private void carregarHorarios()
        {
            int id_aluno = Convert.ToInt32(Session["id_aluno"]);
            string cs = ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;
            SqlConnection conexao = new SqlConnection(cs);
            try
            {
                SqlCommand comando = new SqlCommand("EXEC ListarDisponibilidadeMentor @id_aluno", conexao);
                comando.Parameters.AddWithValue("@id_aluno", id_aluno);
                DataTable tabela = new DataTable();
                SqlDataAdapter adaptador = new SqlDataAdapter(comando);
                adaptador.Fill(tabela);
                gvHorarios.DataSource = tabela;
                gvHorarios.DataBind();
                ViewState["tabela"] = tabela;
            }
            finally
            {
                conexao.Close();
            }
        }
        protected void gvHorarios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Remover")
            {
                lerGradeParaTabela();
                if (string.IsNullOrEmpty(e.CommandArgument.ToString()))
                {
                    GridViewRow linhaGrade = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                    int indice = linhaGrade.RowIndex;
                    DataTable tabela = (DataTable)ViewState["tabela"];
                    tabela.Rows.RemoveAt(indice);
                    ViewState["tabela"] = tabela;
                    gvHorarios.DataSource = tabela;
                    gvHorarios.DataBind();
                }
                else
                {
                    int id_disponibilidade = Convert.ToInt32((e.CommandArgument));
                    string cs = ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;
                    SqlConnection conexao = new SqlConnection(cs);
                    try
                    {
                        int id_aluno = Convert.ToInt32(Session["id_aluno"]);
                        conexao.Open();
                        SqlCommand comando = new SqlCommand("EXEC RemoverDisponibilidade @id_disponibilidade, @id_aluno", conexao);
                        comando.Parameters.AddWithValue("@id_disponibilidade", id_disponibilidade);
                        comando.Parameters.AddWithValue("@id_aluno", id_aluno);
                        comando.ExecuteNonQuery();
                    }
                    finally
                    {
                        conexao.Close();
                    }
                    GridViewRow linhaGrade = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                    int indice = linhaGrade.RowIndex;
                    DataTable tabela = (DataTable)ViewState["tabela"];
                    tabela.Rows.RemoveAt(indice);
                    ViewState["tabela"] = tabela;
                    gvHorarios.DataSource = tabela;
                    gvHorarios.DataBind();
                }
            }
        }
        protected void btnAdicionar_Click(object sender, EventArgs e)
        {
            lerGradeParaTabela();
            DataTable tabela = (DataTable)ViewState["tabela"];
            DataRow linha = tabela.NewRow();
            linha["dia_semana"] = "seg";
            tabela.Rows.Add(linha);
            ViewState["tabela"] = tabela;
            gvHorarios.DataSource = tabela;
            gvHorarios.DataBind();
        }

        protected void btnSalvar_Click(object sender, EventArgs e)
        {
            lerGradeParaTabela();

            DataTable tabela = (DataTable)ViewState["tabela"];

            for (int j = 0; j < tabela.Rows.Count; j++)
            {
                if (tabela.Rows[j]["inicio"] == DBNull.Value || tabela.Rows[j]["fim"] == DBNull.Value
                    || (TimeSpan)tabela.Rows[j]["inicio"] >= (TimeSpan)tabela.Rows[j]["fim"])
                {
                    lblMensagem.Text = "Horários inválidos!";
                    return;
                }
                else if ((TimeSpan)tabela.Rows[j]["inicio"] > new TimeSpan(23, 0, 0)
                    || (TimeSpan)tabela.Rows[j]["inicio"] < new TimeSpan(5, 0, 0)
                    || (TimeSpan)tabela.Rows[j]["fim"] > new TimeSpan(23, 0, 0)
                    || (TimeSpan)tabela.Rows[j]["fim"] < new TimeSpan(5, 0, 0))
                {
                    lblMensagem.Text = "Horário(s) fora do intervalo permitido (5h a 23h)!";
                    return;
                }
                else if ((TimeSpan)tabela.Rows[j]["fim"] - (TimeSpan)tabela.Rows[j]["inicio"] != new TimeSpan(0, 50, 0))
                {
                    lblMensagem.Text = "Os horários devem ter uma duração de 50 minutos!";
                    return;
                }
                
            }
            if (validacaoHorarios())
            {
                lblMensagem.Text = "Horários sobrepostos!";
                return;
            }
                string cs = ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;
                SqlConnection conexao = new SqlConnection(cs);
                int id_aluno = Convert.ToInt32(Session["id_aluno"]);
                try
                {
                    conexao.Open();
                    for (int i = 0; i < tabela.Rows.Count; i++)
                    {
                        if (tabela.Rows[i]["id_disponibilidade"] == DBNull.Value)
                        {
                            SqlCommand comando = new SqlCommand("EXEC InserirDisponibilidade @dia_semana=@dia_semana, @inicio=@inicio, @fim=@fim, @id_aluno=@id_aluno", conexao);

                            comando.Parameters.AddWithValue("@dia_semana", tabela.Rows[i]["dia_semana"]);
                            comando.Parameters.AddWithValue("@inicio", tabela.Rows[i]["inicio"]);
                            comando.Parameters.AddWithValue("@fim", tabela.Rows[i]["fim"]);
                            comando.Parameters.AddWithValue("@id_aluno", id_aluno);

                            comando.ExecuteNonQuery();
                        }
                        else
                        {
                            SqlCommand comando = new SqlCommand("EXEC AtualizarDisponibilidade @id_disponibilidade, @dia_semana, @inicio, @fim, @id_aluno", conexao);

                            comando.Parameters.AddWithValue("@id_disponibilidade", tabela.Rows[i]["id_disponibilidade"]);
                            comando.Parameters.AddWithValue("@dia_semana", tabela.Rows[i]["dia_semana"]);
                            comando.Parameters.AddWithValue("@inicio", tabela.Rows[i]["inicio"]);
                            comando.Parameters.AddWithValue("@fim", tabela.Rows[i]["fim"]);
                            comando.Parameters.AddWithValue("@id_aluno", id_aluno);

                            comando.ExecuteNonQuery();
                        }
                    }
                }
                finally
                {
                    conexao.Close();
                }
            carregarHorarios();
            lblMensagem.Text = "Agenda salva com sucesso!";
        }
        private bool validacaoHorarios()
        {
            DataTable tabela = (DataTable)ViewState["tabela"];
            for (int i = 0; i < tabela.Rows.Count; i++)
            {
                for (int j = 0; j < tabela.Rows.Count; j++)
                {
                    if (i != j && tabela.Rows[i]["dia_semana"].ToString() == tabela.Rows[j]["dia_semana"].ToString())
                    {
                        TimeSpan inicio1 = (TimeSpan)tabela.Rows[i]["inicio"];
                        TimeSpan fim1 = (TimeSpan)tabela.Rows[i]["fim"];
                        TimeSpan inicio2 = (TimeSpan)tabela.Rows[j]["inicio"];
                        TimeSpan fim2 = (TimeSpan)tabela.Rows[j]["fim"];
                        if ((inicio1 < fim2) && (inicio2 < fim1))
                        {
                            return true;
                        }
                    }
                }
            }
            return false;
        }
    }
}