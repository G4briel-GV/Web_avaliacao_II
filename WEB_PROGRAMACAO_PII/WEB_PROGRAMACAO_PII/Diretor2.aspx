<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Diretor2.aspx.cs" Inherits="WEB_PROGRAMACAO_PII.Diretor2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Alterações no cadastro do aluno</title>
    <style type="text/css">
        body { margin: 0; }

        .pagina-inicial {
          background-color: #f8f8f8;
          min-height: 100vh;
          width: 100%;
          display: flex;
          flex-direction: column;
          font-family: "Arimo-Regular", Helvetica, Arial, sans-serif;
          color: #465d67;
          padding: 0 24px;
          box-sizing: border-box;
        }

        .pagina-inicial .container {
          max-width: 1152px;
          width: 100%;
          margin: 0 auto;
        }

        .pagina-inicial .cabecalho {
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

        .pagina-inicial .cabecalho-inner {
          max-width: 1280px;
          height: 100%;
          margin: 0 auto;
          padding: 0 64px 0 13px;
          display: flex;
          align-items: center;
          justify-content: space-between;
        }

        .pagina-inicial .cabecalho-marca {
          display: flex;
          align-items: center;
        }

        .pagina-inicial .logo-fatec-cruzeiro {
          width: 170px;
          height: 90px;
          object-fit: cover;
        }

        .pagina-inicial .logo-centro-paula {
          width: 170px;
          height: 90px;
          margin-left: -15px;
          aspect-ratio: 1.55;
          object-fit: cover;
        }

        .pagina-inicial .titulo-sistema {
          margin-left: 16px;
          font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
          font-weight: 700;
          color: #465d67;
          font-size: 50px;
          display: flex;
          align-items: center;
          letter-spacing: 0.1px;
          line-height: 44px;
        }

        .TextoInicial { 
            margin: 110px 0 8px 0; 
            text-align: center;
        }
        .text-abaixo   { 
            margin: 0 0 20px 0; 
            color: #7b8f98; 
            text-align: center;
        }
        .Botoes {
            margin-top: 16px;
            text-align: center;
        }

        .grid-horarios {
            width: 800px;
            margin: 0 auto;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 10px;
            overflow: hidden;
            background-color: #ffffff;
        }

        .grid-horarios th {
          background-color: #465d67;
          color: #ffffff;
          padding: 10px;
          text-align: left;
        }

        .grid-horarios td {
          padding: 10px;
          border-bottom: 1px solid #dde3e6;
        }

        .btn-base {
          padding: 8px 16px;
          border: none;
          border-radius: 4px;
          color: #ffffff;
          cursor: pointer;
          margin-right: 8px;
        }

        .btn-adicionar { background-color: #7b8f98; }
        .btn-adicionar:hover { background-color: #6c7d85}
        .btn-salvar    { background-color: #465d67; }
        .btn-salvar:hover    { background-color: #384a52; }
        .btn-remover   { background-color: #c0392b; }
        .btn-remover:hover   { background-color: #942418; }
        .label-erro{
            text-align: center;
            color: black;
            padding: 8px;
        }
        .dropdown-campo {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #dde3e6;
            border-radius: 4px;
            background-color: #ffffff;
            color: #465d67;
            font-family: inherit;
            box-sizing: border-box;
        }
        .campos-aluno {
            width: 800px;
            margin: 0 auto 20px auto;
        }
        .campo-linha {
            margin-bottom: 12px;
        }
        .rotulo-campo{
            font-family: "Arimo-Bold", Helvetica, Arial, sans-serif;
            font-weight: 700;
            color: #465d67;
        }
       
    </style>
</head>
<body>
    <form id="form2" runat="server">
        <div class="pagina-inicial">
            <header class="cabecalho">
              <div class="cabecalho-inner">
                <div class="cabecalho-marca">
                  <img
                    class="logo-fatec-cruzeiro"
                    src="fatec_cruzeiro.jpg"
                    alt="Fatec Cruzeiro – Prof. Waldomiro May"
                  />
                  <img
                    class="logo-centro-paula"
                    src="cps_img.jpg"
                    alt="Centro Paula Souza"
                  />
                  <span class="titulo-sistema">Mentoria</span>
                </div>
              </div>
            </header>
            <h2 class="TextoInicial">Alterar Aluno</h2>
            <p class="text-abaixo">Altere as informações do aluno abaixo:</p>
            <div class="campos-aluno">
                <div class="campo-linha">

                    <asp:Label ID="lblAluno" runat="server" AssociatedControlID="ddlAluno" Text="Aluno" CssClass="rotulo-campo"></asp:Label>
                    <asp:DropDownList ID="ddlAluno" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlAluno_SelectedIndexChanged" CssClass="dropdown-campo">
                    </asp:DropDownList>
                </div>
                <div class="campo-linha">
                    <asp:Label ID="lblTipo" runat="server" AssociatedControlID="ddlTipo" Text="Tipo" CssClass="rotulo-campo"></asp:Label>
                    <asp:DropDownList ID="ddlTipo" runat="server" CssClass="dropdown-campo">
                        <asp:ListItem Value="S">mentor</asp:ListItem>
                        <asp:ListItem Value="N">não mentor</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <asp:GridView ID="gvMaterias" runat="server" AutoGenerateColumns="false" DataKeyNames="id_materia" CssClass="grid-horarios" GridLines="None" OnRowCommand="gvMaterias_RowCommand2" OnRowDataBound="gvMaterias_RowDataBound2">
                <Columns>
                    <asp:TemplateField HeaderText="Matéria">
                        <ItemTemplate>
                            <asp:DropDownList ID="ddlMaterias" runat="server" CssClass="dropdown-campo">
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Ações">
                        <ItemTemplate>
                            <asp:Button ID="btnRemover" runat="server" CommandArgument='<%# Container.DataItemIndex %>' Text="Remover" CommandName="Remover" CssClass="btn-base btn-remover" CausesValidation="false" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <div class="Botoes">
                <asp:Button ID="btnAdicionar" runat="server" Text="Adicionar Nova Matéria" CssClass="btn-base btn-adicionar" CausesValidation="false" OnClick="btnAdicionar_Click"/>
                <asp:Button ID="btnSalvar" runat="server" Text="Salvar Alterações" CssClass="btn-base btn-salvar" OnClick="btnSalvar_Click"/>
            </div>
            <asp:Label ID="lblMensagem" runat="server" CssClass="label-erro"></asp:Label>
        </div>
    </form>
</body>
</html>

