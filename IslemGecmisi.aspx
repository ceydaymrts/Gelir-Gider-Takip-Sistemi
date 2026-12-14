<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="IslemGecmisi.aspx.cs" Inherits="GelirGiderTakipSstemii.IslemGecmisi" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="20pt" Text="İŞLEM GEÇMİŞİ"></asp:Label>
        <br />
    </p>
    <asp:GridView ID="gvIslemler" runat="server" AutoGenerateColumns="False" BorderColor="#CCCCCC" BorderWidth="1px" CellPadding="10" Font-Size="12pt" ForeColor="Black" Width="120px">
        <Columns>
            <asp:BoundField DataField="IslemID" HeaderText="İşlem ID" />
            <asp:BoundField DataField="IslemTuru" HeaderText="İşlem Türü" />
            <asp:BoundField DataField="IslemAdi" HeaderText="İşlem Adı" />
            <asp:BoundField DataField="tutar" HeaderText="Tutar" />
            <asp:BoundField DataField="Tarih" HeaderText="Tarih" />
            <asp:BoundField DataField="Aciklama" HeaderText="Açıklama" />
        </Columns>
        <HeaderStyle BackColor="Blue" />
        <RowStyle BackColor="White" ForeColor="Black" />
    </asp:GridView>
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
    <p>
    </p>
    <p>
    </p>
</asp:Content>
