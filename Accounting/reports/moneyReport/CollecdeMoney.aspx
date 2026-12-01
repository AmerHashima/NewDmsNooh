<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="CollecdeMoney.aspx.cs" Inherits="NEWDMS.Accounting.reports.moneyReport.CollecdeMoney" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        function OpenReport() {
            window.open("../../../ReportViewer.aspx?type=CollecdeMoneyReport&FDate=" + $('#txtStartDate').val() + "&CahsierID=" + $('#CashierEmp').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() + "&PayMode=" + $("#PayMode").val() + "&BillType=" + $("#BillType").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


      
        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());

            DoctorSales();
            CashierEmp();
            GetAllPaymentTypes();

            $('#ddlBranch').change(function () {
                DoctorSales();
                CashierEmp();
            });

        });


        function DoctorSales() {
            $.ajax({
                type: "POST",
                url: "CollecdeMoney.aspx/DoctorSales",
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
                url: "CollecdeMoney.aspx/BindCashierEmp",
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


        function GetAllPaymentTypes() {
            $.ajax(
                {
                    type: "POST",
                    url: "CollecdeMoney.aspx/GetAllPaymentTypes",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#PayMode").empty();
                        $("#PayMode").append('<option value="-1" style="color:red">All Payment</option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#PayMode").append("<option value=" + data.d[i].ID + ">" + data.d[i].textvalue + " </option>");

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
                                Collecde Money Reports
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

                                        <div class="control-group">
                                            <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Bill Type" Style="padding-right: 50px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="BillType" CssClass="span4" Style="width: 220px">
                                                  <asp:ListItem Value="-1" Text="All Bill Type"></asp:ListItem>
                                                  <asp:ListItem Value="APP" Text="Treatment Bill"></asp:ListItem>
                                                  <asp:ListItem Value="LAB" Text="Lab Bill"></asp:ListItem>
                                                  <asp:ListItem Value="PAT" Text="Open File Bill"></asp:ListItem>
                                                  <asp:ListItem Value="ADV" Text="Advance Account Bill"></asp:ListItem>
                                                  <asp:ListItem Value="RCH" Text="Recharge Account Bill"></asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                         <div class="control-group">
                                            <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Pay Mode" Style="padding-right: 40px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="PayMode" CssClass="span4" Style="width: 220px"></asp:DropDownList>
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
