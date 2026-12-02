using System;                     
using System.Configuration;       
using System.Data.SqlClient;     
using System.Web.UI.WebControls;   

namespace WEB_PROGRAMACAO_PII
    {
        // A palavra "partial" indica que esta classe se junta ao arquivo visual Diretoria.aspx
        public partial class Diretoria : System.Web.UI.Page
        {
            // Guarda o endereço do banco de dados ("MinhaConexao") configurado lá no Web.config
            string conexao = ConfigurationManager.ConnectionStrings["MinhaConexao"].ConnectionString;


            // 1. VERIFICAÇÃO DE ACESSO AO ABRIR A PÁGINA

            protected void Page_Load(object sender, EventArgs e)
            {
                // Verifica se existe uma sessão ativa e se o perfil logado é realmente "coordenacao"
                if (Session["tipo_usuario"] == null || Session["tipo_usuario"].ToString() != "coordenacao")
                {
                    Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                    return;
                }
            }


            // 2. FILTRAR A GRIDVIEW PASSANDO A STRING SQL

            protected void btnBuscar_Click(object sender, EventArgs e)
            {
                // Limpa os parâmetros anteriores antes de montar a nova busca
                SqlDataSource1.SelectParameters.Clear();

                // Monta o comando SQL básico como string
                string sql = @"SELECT 
                            Mentoria.data,
                            Aluno.nome AS nome_aluno,
                            Mentor.nome AS nome_mentor,
                            Materia.nome AS nome_materia,
                            Mentoria.status
                           FROM Mentoria
                           INNER JOIN Aluno ON Mentoria.id_aluno = Aluno.id_aluno
                           INNER JOIN Aluno AS Mentor ON Mentoria.id_mentor = Mentor.id_aluno
                           INNER JOIN Materia ON Mentoria.id_materia = Materia.id_materia
                           WHERE 1 = 1";

                // Se digitou o nome do aluno, adiciona o filtro pelo nome
                if (!string.IsNullOrWhiteSpace(txtFiltroAluno.Text))
                {
                    sql += " AND Aluno.nome LIKE '%' + @aluno + '%'";
                    SqlDataSource1.SelectParameters.Add("aluno", txtFiltroAluno.Text.Trim());
                }

                // Se escolheu um mentor diferente de "Todos" ("0"), adiciona o filtro pelo ID do mentor
                if (ddlFiltroMentor.SelectedValue != "0")
                {
                    sql += " AND Mentoria.id_mentor = @id_mentor";
                    SqlDataSource1.SelectParameters.Add("id_mentor", ddlFiltroMentor.SelectedValue);
                }

                // Passa a string SQL pronta para o SqlDataSource1 e atualiza a tabela na tela
                SqlDataSource1.SelectCommand = sql;
                gvMentorias.DataBind();
            }

            // Limpa os campos de filtro e recarrega todas as mentorias
            protected void btnLimpar_Click(object sender, EventArgs e)
            {
                txtFiltroAluno.Text = "";
                ddlFiltroMentor.SelectedIndex = 0;
                btnBuscar_Click(sender, e);
            }
            protected void btnAlterarAluno_Click(object sender, EventArgs e)
            {
                Session.Abandon();
                Response.Redirect("Diretor2.aspx");
            }
        }
    }
