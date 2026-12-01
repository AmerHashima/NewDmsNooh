<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="salse_crc.aspx.cs" Inherits="NEWDMS.Accounting.reports.moneyReport.salse_crc" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>
        function OpenReport() {
            window.open("../../../ReportViewer.aspx?type=salse_crcReport&FDate=" + $('#txtStartDate').val() + "&CahsierID=" + $('#CashierEmp').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() 
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


      
        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());

            DoctorSales();
            CashierEmp();
           

            $('#ddlBranch').change(function () {
                DoctorSales();
                CashierEmp();
            });

        });


        function DoctorSales() {
            $.ajax({
                type: "POST",
                url: "SalesReport.aspx/DoctorSales",
                data: '{"ddlBranch" : "' + $("#ddlBranch").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#select_Doctor").empty();
                    $("#select_Doctor").append('<option value="-1">All Doctors</option>');
                    for (var i = 0; i < data.d.length; i++) {
                        $("#select_Doctor").append("<option value=" + data.d[i].EMP_ID + ">" + data.d[i].EMP_NAME_AR + " </option>");
                    }

                }
            });

        }


        function CashierEmp() {
            $.ajax({
                type: "POST",
                url: "SalesReport.aspx/BindCashierEmp",
                data: '{"ddlBranch" : "' + $("#ddlBranch").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#CashierEmp").empty();
                    $("#CashierEmp").append('<option value="-1">All Cashier</option>');
                    for (var i = 0; i < data.d.length; i++) {
                        $("#CashierEmp").append("<option value=" + data.d[i].USER_ID + ">" + data.d[i].EMP_NAME_AR + " </option>");
                    }

                }
            });

        }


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
                                Credit Card Sales Report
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


                                        <div class="control-group">
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Cashier Emp" Style="padding-right: 25px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="CashierEmp" CssClass="span4" Style="width: 220px"></asp:DropDownList>
                                        </div>

                                         <div class="control-group">
                                            <asp:Label ID="Label5" CssClass="control-label" runat="server" Text="Doctors" Style="padding-right: 55px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="select_Doctor" CssClass="span4" Style="width: 220px"></asp:DropDownList>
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
