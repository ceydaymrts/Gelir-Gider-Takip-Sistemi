<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GelirEkle.aspx.cs" Inherits="GelirGiderTakipSstemii.GelirEkle" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="20pt" ForeColor="#17365D" Text="GELİR EKLE"></asp:Label>
        <br />
        <asp:Label ID="Label2" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gelir Adı:"></asp:Label>
        <asp:TextBox ID="txtGelirAdi" runat="server" Height="20px" Width="250px"></asp:TextBox>
    </p>
    <asp:Label ID="Label3" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gelir Tutarı:"></asp:Label>
    <asp:TextBox ID="txtGelirTutari" runat="server" Height="20px" Width="250px"></asp:TextBox>
    <br />
    <asp:Label ID="Label4" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Gelir Tarihi:"></asp:Label>
    <asp:TextBox ID="txtGelirTarihi" runat="server" Height="20px" Width="250px"></asp:TextBox>
    <br />
    <asp:Label ID="Label5" runat="server" Font-Size="12pt" ForeColor="#000066" Text="Açıklama: "></asp:Label>
    <asp:TextBox ID="txtAciklama" runat="server" Height="20px" Width="250px"></asp:TextBox>
    <br />
    <br />
    <asp:Button ID="btnGelirKaydet" runat="server"  OnClick="btnGelirKaydet_Click" BackColor="#000066" Font-Bold="True" Font-Size="14pt" ForeColor="White" Height="40px" Text="KAYDET" Width="150px" />
  <asp:Button ID="btnGelirleriListele"
    runat="server"
    Text="GELİRLERİ LİSTELE"
    OnClick="btnGelirleriListele_Click"
    BackColor="#000099"
    ForeColor="White"
    Font-Bold="True"
    Font-Size="14pt"
    Height="40px"
    style="margin-left:77px" />
    <br />
    <br />
    <br />
    <br />
    <p>
        &nbsp;</p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
</asp:Content>
