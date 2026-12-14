<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GiderListesi.aspx.cs" Inherits="GelirGiderTakipSstemii.GiderListesi" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <asp:GridView ID="gvGiderler" runat="server"
    AutoGenerateColumns="True"
    Width="100%"
    CellPadding="8"
    DataKeyNames="GiderID"
    OnRowDeleting="gvGiderler_RowDeleting">

    <Columns>
        <asp:CommandField ShowDeleteButton="True" DeleteText="Sil" />
    </Columns>

</asp:GridView>
</asp:Content>
