<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GenelDurum.aspx.cs" Inherits="GelirGiderTakipSstemii.GenelDurum" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <asp:Label ID="IblGenelDurum" runat="server" Text="         Genel Durum" Font-Bold="True" Font-Size="20pt" ForeColor="#17365D"></asp:Label>
    <asp:Panel ID="pnlGelir" runat="server" BackColor="#DBEAFE" BorderStyle="Solid" Height="120px" Width="220px">
        <asp:Label runat="server" Text="Toplam Gelir:" ForeColor="#17365D" Font-Size="16pt"></asp:Label>

        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <br /> &nbsp;<asp:Label ID="gelirTutar" runat="server" Font-Size="16pt" ForeColor="Black" Text="0,00TL"></asp:Label>
    </asp:Panel>
    <br />
    <asp:Panel ID="Panel1" runat="server" BackColor="#FEE2E2" BorderStyle="Solid" BorderWidth="1px" Font-Size="16pt" Height="120px" Width="220px">
        <asp:Label ID="Label4" runat="server" Text="Toplam Gider:" ForeColor="#991B1B" Font-Size="16pt"></asp:Label>
        <br />
        &nbsp;<asp:Label ID="giderTutar" runat="server" BackColor="#FEE2E2" Font-Size="16pt" Text="0,00TL"></asp:Label>
    </asp:Panel>
    <br />
    <asp:Panel ID="Panel2" runat="server" BackColor="#FFFF99" BorderStyle="Solid" BorderWidth="1px" Height="120px" Width="220px">
        <asp:Label ID="Label7" runat="server" Text="Toplam Bakiye:" Font-Overline="False" Font-Size="15pt" ForeColor="#CC0099"></asp:Label>
        <br />
&nbsp;
        <asp:Label ID="bakiyeTutar" runat="server" Font-Size="16pt" Text="0,00TL"></asp:Label>
    </asp:Panel>
    <br />
    <br />
</asp:Content>
