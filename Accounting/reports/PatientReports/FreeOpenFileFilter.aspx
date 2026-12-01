<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="FreeOpenFileFilter.aspx.cs" Inherits="NEWDMS.Accounting.reports.PatientReports.FreeOpenFileFilter" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        function OpenReport() {
            window.open("../../../ReportViewer.aspx?type=FreeOpenFileFilter&FDate=" + $('#txtStartDate').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() 
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


      
        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());

        });



    </script>


     <br />
    <br />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" style="margin-top: -40px;">
                            <header role="heading">
                                Free Open File Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">

                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Branch" Style="padding-right: 58px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span4" Style="width: 220px"></asp:DropDownList>

                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="From" Style="padding-right: 68px;"></asp:Label>
                                            <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="To" Style="padding-right: 85px;"></asp:Label>
                                            <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>


                                        <div class="form-actions">
                                            <input onclick="OpenReport()" type="button" value="Search" class="btn medium btn-danger" />
                                        </div>
                                        
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
            </section>
        </div>
    </div>
</asp:Content>
