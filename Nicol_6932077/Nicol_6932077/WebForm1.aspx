<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Nicol_6932077.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Farmacia</title>
    <style type="text/css">

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background-color: #f5f5f5;
            color: #111111;
            font-family: 'Times New Roman', Times, serif;
        }

        /* ENCABEZADO */
        .encabezado {
            background-color: #ffffff;
            border-bottom: 4px solid #2e7d32;
            padding: 0;
        }

        .encabezado-top {
            background-color: #2e7d32;
            padding: 8px 30px;
            text-align: right;
        }

        .encabezado-top span {
            color: #ffffff;
            font-size: 12px;
            letter-spacing: 2px;
        }

        .encabezado-centro {
            padding: 18px 30px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .cruz {
            width: 40px;
            height: 40px;
            position: relative;
        }

        .cruz::before,
        .cruz::after {
            content: '';
            position: absolute;
            background-color: #2e7d32;
        }

        .cruz::before {
            width: 12px;
            height: 40px;
            left: 14px;
            top: 0;
        }

        .cruz::after {
            width: 40px;
            height: 12px;
            top: 14px;
            left: 0;
        }

        .encabezado-centro h1 {
            font-size: 26px;
            color: #2e7d32;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .encabezado-centro p {
            font-size: 13px;
            color: #666666;
            letter-spacing: 1px;
        }

        /* CONTENEDOR PRINCIPAL */
        .contenedor {
            max-width: 1000px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* TARJETA FORMULARIO */
        .tarjeta {
            background-color: #ffffff;
            border: 1px solid #c8e6c9;
            border-top: 4px solid #2e7d32;
            padding: 30px;
            margin-bottom: 25px;
        }

        .tarjeta-titulo {
            font-size: 13px;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: #2e7d32;
            border-bottom: 1px solid #c8e6c9;
            padding-bottom: 10px;
            margin-bottom: 22px;
        }

        /* GRILLA DE CAMPOS */
        .campos-grid {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 18px;
        }

        .campo-id {
            grid-column: span 3;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 18px;
            align-items: end;
        }

        .campo {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .campo label {
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: #555555;
        }

        .campo input[type="text"] {
            background-color: #ffffff;
            color: #111111;
            border: 1px solid #aaaaaa;
            border-bottom: 2px solid #2e7d32;
            padding: 8px 10px;
            font-family: 'Times New Roman', Times, serif;
            font-size: 14px;
            width: 100%;
        }

        .campo input[type="text"]:focus {
            outline: none;
            border-color: #2e7d32;
            background-color: #f1f8f1;
        }

        .campo-buscar {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .campo-buscar input[type="text"] {
            flex: 1;
        }

        .btn-buscar {
            background-color: #2e7d32 !important;
            color: #ffffff !important;
            border: none !important;
            font-family: 'Times New Roman', Times, serif !important;
            font-size: 13px !important;
            padding: 8px 16px !important;
            cursor: pointer !important;
            letter-spacing: 1px !important;
            white-space: nowrap;
        }

        .btn-buscar:hover {
            background-color: #1b5e20 !important;
        }

        .label-error {
            color: #cc0000;
            font-size: 12px;
            margin-top: 3px;
            display: block;
        }

        /* BOTONES */
        .barra-botones {
            background-color: #ffffff;
            border: 1px solid #c8e6c9;
            padding: 16px 30px;
            display: flex;
            justify-content: center;
            gap: 12px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .barra-botones input[type="submit"] {
            background-color: #ffffff;
            color: #2e7d32;
            border: 2px solid #2e7d32;
            font-family: 'Times New Roman', Times, serif;
            font-size: 14px;
            letter-spacing: 2px;
            padding: 10px 28px;
            cursor: pointer;
            text-transform: uppercase;
            min-width: 120px;
        }

        .barra-botones input[type="submit"]:hover {
            background-color: #2e7d32;
            color: #ffffff;
        }

        /* GRILLA */
        .tarjeta-grilla {
            background-color: #ffffff;
            border: 1px solid #c8e6c9;
            border-top: 4px solid #2e7d32;
            padding: 20px;
        }

        .grilla-titulo {
            font-size: 13px;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: #2e7d32;
            border-bottom: 1px solid #c8e6c9;
            padding-bottom: 10px;
            margin-bottom: 15px;
        }

        .contenedor-grilla {
            overflow-x: auto;
        }

        /* PIE */
        .pie {
            background-color: #2e7d32;
            color: #ffffff;
            text-align: center;
            padding: 12px;
            font-size: 12px;
            letter-spacing: 2px;
            margin-top: 30px;
        }

    </style>
</head>
<body>

    <form id="form1" runat="server">

        <!-- ENCABEZADO -->
        <div class="encabezado">
            <div class="encabezado-top">
                <span>Sistema De Gestion De Farmacia</span>
            </div>
            <div class="encabezado-centro">
                <div class="cruz"></div>
                <div>
                    <h1>Farmacia Central</h1>
                    <p>Registro De Medicamentos</p>
                </div>
            </div>
        </div>

        <div class="contenedor">

            <!-- FORMULARIO -->
            <div class="tarjeta">
                <div class="tarjeta-titulo">Datos Del Medicamento</div>

                <div class="campos-grid">

                    <div class="campo">
                        <label>Id</label>
                        <div class="campo-buscar">
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                            <asp:Button ID="Button6" runat="server" Text="Buscar" OnClick="Button6_Click" CssClass="btn-buscar" />
                        </div>
                        <asp:Label ID="Label1" runat="server" CssClass="label-error"></asp:Label>
                    </div>

                    <div class="campo">
                        <label>Nombre</label>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </div>

                    <div class="campo">
                        <label>Laboratorio</label>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </div>

                    <div class="campo">
                        <label>Categoria</label>
                        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                    </div>

                    <div class="campo">
                        <label>Precio</label>
                        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                    </div>

                    <div class="campo">
                        <label>Stock</label>
                        <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
                    </div>

                </div>
            </div>

            <!-- BOTONES -->
            <div class="barra-botones">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Nuevo" />
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Guardar" />
                <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="Actualizar" />
                <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" Text="Eliminar" />
                <asp:Button ID="Button5" runat="server" OnClick="Button5_Click" Text="Mostrar" />
            </div>

            <!-- GRILLA -->
            <div class="tarjeta-grilla">
                <div class="grilla-titulo">Lista De Medicamentos</div>
                <div class="contenedor-grilla">
                    <asp:GridView ID="GridView1" runat="server"
                        BackColor="#ffffff"
                        BorderColor="#c8e6c9"
                        BorderStyle="Solid"
                        BorderWidth="1px"
                        CellPadding="8"
                        Width="100%"
                        ForeColor="#111111">
                        <HeaderStyle BackColor="#2e7d32" ForeColor="#ffffff" Font-Bold="True" />
                        <RowStyle BackColor="#ffffff" ForeColor="#111111" />
                        <AlternatingRowStyle BackColor="#f1f8f1" ForeColor="#111111" />
                    </asp:GridView>
                </div>
            </div>

        </div>

        <!-- PIE -->
        <div class="pie">
            Farmacia Central - Sistema De Gestion
        </div>

    </form>
</body>
</html>