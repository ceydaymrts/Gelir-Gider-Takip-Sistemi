<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GelirListesi.aspx.cs" Inherits="GelirGiderTakipSstemii.GelirListesi" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <asp:GridView ID="gvGelirler" runat="server"
    AutoGenerateColumns="True"
    Width="100%"
    CellPadding="8"
    DataKeyNames="GelirID"
    OnRowDeleting="gvGelirler_RowDeleting">

    <Columns>
        <asp:CommandField ShowDeleteButton="True" DeleteText="Sil" />
    </Columns>

</asp:GridView>

</asp:Content>
