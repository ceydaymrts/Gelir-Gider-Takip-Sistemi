<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GiderEkle.aspx.cs" Inherits="GelirGiderTakipSstemii.GiderEkle" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <asp:Label ID="lblBaslik" runat="server" Font-Bold="True" Font-Size="20pt" ForeColor="#17365D" Text="GİDER EKLE"></asp:Label>
    </p>
    <p>
        <br />
        <asp:Label ID="lblGiderAdi" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gider Adı:"></asp:Label>
        <asp:TextBox ID="txtGiderAdi" runat="server" Height="20px" Width="250px"></asp:TextBox>
    </p>
    <p>
        <asp:Label ID="lblGiderTutari" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gider Tutarı:"></asp:Label>
        <asp:TextBox ID="txtGiderTutari" runat="server" Height="20px" Width="250px"></asp:TextBox>
    </p>
    <p>
        <asp:Label ID="ıblGiderTarihi" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gider Tarihi:"></asp:Label>
        <asp:TextBox ID="txtGiderTarihi" runat="server" Height="20px" Width="250px"></asp:TextBox>
    </p>
    <p>
        <asp:Label ID="ıblGiderAciklama" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Açıklama:"></asp:Label>
        <asp:TextBox ID="txtGiderAciklama" runat="server" Height="20px" Width="250px"></asp:TextBox>
    </p>
    <p>
        <asp:Button runat="server" OnClick="btnGiderKaydet_Click"  BackColor="#000066" Font-Bold="True" Font-Size="14pt" ForeColor="White" Height="40px" Text="KAYDET" Width="150px" ID="btnGiderKaydet" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnGiderleriListele" OnClick="btnGiderleriListele_Click" runat="server" BackColor="#000066" Font-Bold="True" Font-Size="14pt" ForeColor="White" Height="40px" Text="GİDERLERİ LİSTELE" Width="250px" />
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
</asp:Content>
