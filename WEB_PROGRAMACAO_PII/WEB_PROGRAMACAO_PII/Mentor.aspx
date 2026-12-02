<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Mentor.aspx.cs" Inherits="WEB_PROGRAMACAO_PII.Mentor" %>

<!DOCTYPE html>

<html lang="pt-br" xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Detalhes da mentoria – Fatec Cruzeiro</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
      body {
        margin: 0;
      }

      .pagina-mentoria-detalhes {
        background-color: #f9f9f9;
        min-height: 100vh;
        width: 100%;
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        color: #465d67;
      }

      .pagina-mentoria-detalhes .cabecalho {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 90px;
        background-color: #ffffff;
        border-bottom: 1px solid #dde3e6;
        box-shadow: 0px 4px 4px #00000040;
        z-index: 100;
      }

      .pagina-mentoria-detalhes .cabecalho-inner {
        max-width: 1280px;
        height: 100%;
        margin: 0 auto;
        padding: 0 64px 0 13px;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }

      .pagina-mentoria-detalhes .cabecalho-marca {
        display: flex;
        align-items: center;
      }

      .pagina-mentoria-detalhes .logo-fatec-cruzeiro {
        width: 154px;
        height: 74px;
        object-fit: cover;
      }

      .pagina-mentoria-detalhes .titulo-sistema {
        margin-left: 16px;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        color: #465d67;
        font-size: 36px;
        letter-spacing: 0.1px;
        line-height: 44px;
      }

      .pagina-mentoria-detalhes .cabecalho-acoes {
        display: flex;
        align-items: center;
        gap: 36px;
      }

      .pagina-mentoria-detalhes .nav-mentor {
        display: flex;
        align-items: center;
        gap: 28px;
      }

      .pagina-mentoria-detalhes .nav-link {
        position: relative;
        display: inline-flex;
        align-items: center;
        padding: 8px 0;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 16px;
        line-height: 22px;
        color: #465d67;
        white-space: nowrap;
        text-decoration: none;
        transition: color 0.15s ease;
      }

      .pagina-mentoria-detalhes .nav-link:hover {
        color: #ad0f0a;
      }

      .pagina-mentoria-detalhes .nav-link--ativo::after {
        content: "";
        position: absolute;
        left: 0;
        right: 0;
        bottom: 0;
        height: 3px;
        background-color: #ad0f0a;
      }

      .pagina-mentoria-detalhes .btn-sair {
        background-color: #ad0f0a;
        color: #ffffff;
        border: none;
        border-radius: 6px;
        padding: 9px 18px;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-size: 14px;
        font-weight: 700;
        cursor: pointer;
        transition: filter 0.15s ease;
      }

      .pagina-mentoria-detalhes .btn-sair:hover {
        filter: brightness(0.92);
      }

      .pagina-mentoria-detalhes .conteudo-principal {
        padding: 114px 64px 48px;
      }

      .pagina-mentoria-detalhes .container {
        width: 100%;
        max-width: 1152px;
        margin: 0 auto;
      }

      .pagina-mentoria-detalhes .breadcrumb {
        display: flex;
        align-items: center;
        gap: 8px;
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        font-size: 13px;
        line-height: 18px;
        color: #64747c;
        margin-bottom: 7px;
      }

      .pagina-mentoria-detalhes .breadcrumb-separador {
        color: #9aa6ac;
      }

      .pagina-mentoria-detalhes .topo-pagina {
        margin-bottom: 18px;
      }

      .pagina-mentoria-detalhes .titulo-pagina {
        margin: 0 0 3px 0;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 28px;
        line-height: 38px;
        color: #465d67;
      }

      .pagina-mentoria-detalhes .subtitulo-pagina {
        margin: 0;
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        font-weight: 400;
        font-size: 15px;
        line-height: 20px;
        color: #64747c;
      }

      .pagina-mentoria-detalhes .card-secao-titulo {
        margin: 0;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 20px;
        line-height: 27px;
        color: #465d67;
      }

      .pagina-mentoria-detalhes .card-secao-meta {
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        font-weight: 400;
        font-size: 13px;
        line-height: 18px;
        color: #64747c;
      }

      .pagina-mentoria-detalhes .card-alunos {
        width: 100%;
        background-color: #ffffff;
        border: 1px solid #dde3e6;
        border-radius: 8px;
        overflow: hidden;
      }

      .pagina-mentoria-detalhes .card-alunos-cabecalho {
        display: flex;
        align-items: center;
        justify-content: space-between;
        flex-wrap: wrap;
        gap: 12px;
        padding: 18px 24px 14px;
      }

      .pagina-mentoria-detalhes .cabecalho-controles {
        display: flex;
        align-items: center;
        gap: 16px;
      }

      .pagina-mentoria-detalhes .filtro-select {
        height: 32px;
        padding: 4px 10px;
        border: 1px solid #dde3e6;
        border-radius: 5px;
        background-color: #ffffff;
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        font-size: 13px;
        color: #465d67;
        cursor: pointer;
      }

      .pagina-mentoria-detalhes .tabela-wrapper {
        width: 100%;
        overflow-x: auto;
      }

      .pagina-mentoria-detalhes .tabela-alunos {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
      }

      .pagina-mentoria-detalhes .tabela-alunos thead,
      .pagina-mentoria-detalhes .tabela-alunos tr.cabecalho-grid {
        background-color: #f4f6f7;
      }

      .pagina-mentoria-detalhes .tabela-alunos th {
        padding: 9px 16px;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 12px;
        line-height: 16px;
        color: #64747c;
        vertical-align: middle;
      }

      .pagina-mentoria-detalhes .tabela-alunos th:first-child,
      .pagina-mentoria-detalhes .tabela-alunos td:first-child {
        padding-left: 24px;
      }

      .pagina-mentoria-detalhes .tabela-alunos th:last-child,
      .pagina-mentoria-detalhes .tabela-alunos td:last-child {
        padding-right: 24px;
      }

      .pagina-mentoria-detalhes .tabela-alunos th.coluna-situacao {
        text-align: center;
        width: 266px;
      }

      .pagina-mentoria-detalhes .tabela-alunos td {
        padding: 11px 16px;
        border-bottom: 1px solid #e4e8ea;
        vertical-align: middle;
      }

      .pagina-mentoria-detalhes .tabela-alunos tr:last-child td {
        border-bottom: none;
      }

      .pagina-mentoria-detalhes .celula-aluno {
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 14px;
        line-height: 19px;
        color: #465d67;
        white-space: nowrap;
      }

      .pagina-mentoria-detalhes .celula-curso {
        font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
        font-weight: 400;
        font-size: 13px;
        line-height: 18px;
        color: #64747c;
        white-space: nowrap;
      }

      .pagina-mentoria-detalhes .celula-mentoria {
        display: flex;
        flex-direction: column;
        gap: 2px;
      }

      .pagina-mentoria-detalhes .mentoria-materia {
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 13px;
        color: #465d67;
      }

      .pagina-mentoria-detalhes .mentoria-data {
        font-size: 12px;
        color: #64747c;
        white-space: nowrap;
      }

      .pagina-mentoria-detalhes .grupo-situacao {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 20px;
      }

      .pagina-mentoria-detalhes .btn-situacao {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 96px;
        height: 26px;
        border: 1px solid transparent;
        border-radius: 4px;
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-weight: 700;
        font-size: 12px;
        line-height: 16px;
        text-decoration: none;
        cursor: pointer;
        transition: all 0.15s ease;
      }

      .pagina-mentoria-detalhes .btn-situacao:hover {
        filter: brightness(0.95);
      }

      .pagina-mentoria-detalhes .btn-situacao--presente {
        background-color: #eaf2ed;
        color: #34694c;
      }

      .pagina-mentoria-detalhes .btn-situacao--presente-ativo {
        background-color: #34694c;
        color: #ffffff;
        box-shadow: 0 1px 3px rgba(52, 105, 76, 0.35);
      }

      .pagina-mentoria-detalhes .btn-situacao--ausente {
        background-color: #fbe4e2;
        color: #ad0f0a;
      }

      .pagina-mentoria-detalhes .btn-situacao--ausente-ativo {
        background-color: #ad0f0a;
        color: #ffffff;
        box-shadow: 0 1px 3px rgba(173, 15, 10, 0.35);
      }

      .pagina-mentoria-detalhes .estado-vazio {
        padding: 32px 24px;
        text-align: center;
        font-size: 14px;
        color: #64747c;
      }

      .pagina-mentoria-detalhes .rodape-tabela-alunos {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 10px 24px;
        background-color: #fcfdfd;
        border-top: 1px solid #f0f2f4;
        min-height: 22px;
      }

      .pagina-mentoria-detalhes .mensagem-status {
        font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
        font-size: 13px;
        color: #34694c;
      }

      .pagina-mentoria-detalhes .mensagem-status--erro {
        color: #ad0f0a;
      }

      @media (max-width: 1024px) {
        .pagina-mentoria-detalhes .cabecalho-inner {
          padding: 0 24px;
        }

        .pagina-mentoria-detalhes .conteudo-principal {
          padding: 114px 24px 40px;
        }
      }

      @media (max-width: 640px) {
        .pagina-mentoria-detalhes .cabecalho-acoes {
          gap: 16px;
        }

        .pagina-mentoria-detalhes .grupo-situacao {
          gap: 10px;
        }
      }
    </style>
</head>
<body data-m3-mode="light">
    <form id="form1" runat="server">
        <div class="pagina-mentoria-detalhes">
            <header class="cabecalho">
              <div class="cabecalho-inner">
                <div class="cabecalho-marca">
                  <img
                    class="logo-fatec-cruzeiro"
                    src="FATEC.png"
                    alt="Fatec Cruzeiro – Prof. Waldomiro May"
                  />

                  <span class="titulo-sistema">Mentoria</span>
                </div>

                <div class="cabecalho-acoes">
                  <nav class="nav-mentor" aria-label="Navegação do mentor">
                    <a href="Mentor.aspx" class="nav-link nav-link--ativo">
                      Minhas mentorias
                    </a>
                    <a href="Horarios_mentor.aspx" class="nav-link">
                      Meus horários
                    </a>
                  </nav>

                  <asp:Button ID="btnSair" runat="server" Text="Sair" CssClass="btn-sair" OnClick="btnSair_Click" CausesValidation="false" />
                </div>
              </div>
            </header>

            <main class="conteudo-principal">
              <div class="container">
                <nav class="breadcrumb" aria-label="Navegação estrutural">
                  <span>Minhas mentorias</span>
                  <span class="breadcrumb-separador">/</span>
                  <span class="breadcrumb-atual">Detalhes</span>
                </nav>

                <section class="topo-pagina">
                  <div class="topo-pagina-textos">
                    <h1 class="titulo-pagina">Detalhes da mentoria</h1>
                    <p class="subtitulo-pagina">
                      Acompanhe os alunos agendados e registre a presença ou ausência em cada encontro.
                    </p>
                  </div>
                </section>

                <section class="card-alunos" aria-labelledby="titulo-lista-alunos">
                  <header class="card-alunos-cabecalho">
                    <h2 id="titulo-lista-alunos" class="card-secao-titulo">
                      Lista de Alunos
                    </h2>
                    <div class="cabecalho-controles">
                      <asp:DropDownList ID="ddlFiltroStatus" runat="server" CssClass="filtro-select" AutoPostBack="true" OnSelectedIndexChanged="ddlFiltroStatus_SelectedIndexChanged">
                          <asp:ListItem Text="Todos os status" Value="TODOS" />
                          <asp:ListItem Text="Pendentes (Agendada)" Value="Agendada" />
                          <asp:ListItem Text="Presentes" Value="Presente" />
                          <asp:ListItem Text="Ausentes" Value="Ausente" />
                      </asp:DropDownList>
                      <asp:Label ID="lblTotalAlunos" runat="server" CssClass="card-secao-meta" Text="0 alunos"></asp:Label>
                    </div>
                  </header>

                  <div class="tabela-wrapper">
                    <asp:GridView ID="gvAlunos" runat="server"
                        AutoGenerateColumns="False"
                        DataKeyNames="IdMentoria"
                        CssClass="tabela-alunos"
                        GridLines="None"
                        OnRowCommand="gvAlunos_RowCommand">
                        <HeaderStyle CssClass="cabecalho-grid" />
                        <EmptyDataTemplate>
                            <div class="estado-vazio">
                                Nenhum aluno encontrado para esta mentoria com o filtro selecionado.
                            </div>
                        </EmptyDataTemplate>
                        <Columns>
                            <asp:TemplateField HeaderText="Aluno">
                                <ItemTemplate>
                                    <span class="celula-aluno"><%# Eval("NomeAluno") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Curso / semestre">
                                <ItemTemplate>
                                    <span class="celula-curso"><%# Eval("CursoSemestre") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Matéria / horário">
                                <ItemTemplate>
                                    <div class="celula-mentoria">
                                        <span class="mentoria-materia"><%# Eval("NomeMateria") %></span>
                                        <span class="mentoria-data"><%# Eval("DataHorario") %></span>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Situação">
                                <HeaderStyle CssClass="coluna-situacao" />
                                <ItemTemplate>
                                    <div class="grupo-situacao">
                                        <asp:LinkButton ID="btnPresente" runat="server"
                                            CommandName="Presente"
                                            CommandArgument='<%# Eval("IdMentoria") %>'
                                            CausesValidation="false"
                                            CssClass='<%# Eval("Status").ToString() == "Presente" ? "btn-situacao btn-situacao--presente-ativo" : "btn-situacao btn-situacao--presente" %>'>
                                            Presente
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="btnAusente" runat="server"
                                            CommandName="Ausente"
                                            CommandArgument='<%# Eval("IdMentoria") %>'
                                            CausesValidation="false"
                                            CssClass='<%# Eval("Status").ToString() == "Ausente" ? "btn-situacao btn-situacao--ausente-ativo" : "btn-situacao btn-situacao--ausente" %>'>
                                            Ausente
                                        </asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                  </div>

                  <div class="rodape-tabela-alunos">
                    <asp:Label ID="lblMensagem" runat="server" CssClass="mensagem-status" Visible="false"></asp:Label>
                  </div>
                </section>
              </div>
            </main>
        </div>
    </form>
</body>
</html>
