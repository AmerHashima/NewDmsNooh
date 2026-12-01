<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="NewSales.aspx.cs" Inherits="NEWDMS.Manager.reports.NewSales" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <script>
        function OpenReport() {

            window.open("../../ReportViewer.aspx?type=NewSales&FDate=" + $('#txtStartDate').val() + "&BranchID=" + $('#ddlBranch').val() + "&TDate=" + $('#txtEndDate').val() + "&BillType=" + $("#BillType").val()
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
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                Salse Money - New Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="From"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                         <div class="control-group">
                                            <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="To"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                            </div>
                                        </div>


                                        <div class="control-group">
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Branch"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span12" Style="width: 220px"></asp:DropDownList>
                                            </div>
                                        </div>

                                         <div class="control-group">
                                            <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Bill Type" Style="padding-right: 50px;"></asp:Label>
                                             <div class="controls">
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="BillType" CssClass="span4" Style="width: 220px">
                                                  <asp:ListItem Value="-1" Text="All Bill Type"></asp:ListItem>
                                                  <asp:ListItem Value="APP" Text="Treatment Bill"></asp:ListItem>
                                                  <asp:ListItem Value="LAB" Text="Lab Bill"></asp:ListItem>
                                                  <asp:ListItem Value="PAT" Text="Open File Bill"></asp:ListItem>
                                            </asp:DropDownList>
                                                 </div>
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
