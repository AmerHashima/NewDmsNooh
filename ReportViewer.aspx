<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReportViewer.aspx.cs" Inherits="NEWDMS.ReportViewer" %>

<%@ Register Assembly="DevExpress.XtraReports.v24.1.Web.WebForms, Version=24.1.4.0, Culture=neutral, PublicKeyToken=B88D1754D700E49A" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>


<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <style>
        .dx-menu-base .dx-menu-item-wrapper {
            height:40px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
     


    <dx:ASPxWebDocumentViewer ID="ASPxWebDocumentViewer1" runat="server"  Width="1197px">
    </dx:ASPxWebDocumentViewer>


    </form>
</body>
</html>
