<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Raporlar.aspx.cs" Inherits="GelirGiderTakipSstemii.Raporlar" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <h2>GELİR RAPORU</h2>

<rsweb:ReportViewer ID="ReportViewer1" runat="server"
    Width="100%" Height="400px">
</rsweb:ReportViewer>a

<hr />

<h2>GİDER RAPORU</h2>

<rsweb:ReportViewer ID="ReportViewer2" runat="server"
    Width="100%" Height="400px">
</rsweb:ReportViewer>
    
</asp:Content>
