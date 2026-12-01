<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="NewInsuranceDesreved.aspx.cs" Inherits="NEWDMS.Accounting.reports.NewInsuranceDesreved" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        function OpenReport() {
            window.open("../../ReportViewer.aspx?type=NewInsuranceDesreved&FDate=" + $('#txtStartDate').val() + "&CompID=" + $('#DropInsCompany').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() + "&Insu=" + $("#InsuranceCompanyName").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


        function InsuranceLitter1() {
            window.open("../../ReportViewer.aspx?type=InsuranceLitter1&FDate=" + $('#txtStartDate').val() + "&CompID=" + $('#DropInsCompany').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() + "&Insu=" + $("#InsuranceCompanyName").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function InsuranceLitter2() {
            window.open("../../ReportViewer.aspx?type=InsuranceLitter2&FDate=" + $('#txtStartDate').val() + "&CompID=" + $('#DropInsCompany').val() + "&TDate=" + $('#txtEndDate').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() + "&Insu=" + $("#InsuranceCompanyName").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());

            DoctorDesreved();
            InsuranceCompany();

            $('#ddlBranch').change(function () {
                DoctorDesreved();

            });

            $('#DropInsCompany').change(function () {
                InsuranceCompany();

            });

        });


            function DoctorDesreved() {
                $.ajax({
                    type: "POST",
                    url: "NewInsuranceDesreved.aspx/DoctorDesreved",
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

            function InsuranceCompany() {
                $.ajax({
                    type: "POST",
                    url: "NewInsuranceDesreved.aspx/InsuranceCompany",
                    data: '{"Cat" : "' + $("#DropInsCompany").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#InsuranceCompanyName").empty();
                        $("#InsuranceCompanyName").append('<option value="-1">All Insurance Company Name</option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#InsuranceCompanyName").append("<option value=" + data.d[i].IP_SEQ + ">" + data.d[i].IP_COMPANY_NAME + " </option>");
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
                                New Insurance Desreved Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">

                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Branch" Style="padding-right: 58px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span4" Style="width: 220px"></asp:DropDownList>

                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label5" CssClass="control-label" runat="server" Text="Doctors" Style="padding-right: 55px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="select_Doctor" CssClass="span4" Style="width: 220px"></asp:DropDownList>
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
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Mother Campany"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="DropInsCompany" CssClass="span4" Style="width: 220px"></asp:DropDownList>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Insurance Name" Style="padding-right: 5px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="InsuranceCompanyName" CssClass="span4" Style="width: 220px"></asp:DropDownList>
                                        </div>


                                        <div class="form-actions">
                                            <input onclick="OpenReport()" type="button" value="Search" class="btn medium btn-danger" />
                                        </div>
                                        <br /><br />
                                        <asp:Button OnClientClick="PatientHistory();return false;" ID="Button5" runat="server" Style="color: red; font-weight: bold; font-size: 14px;width: 550px;height: 40px;" ClientIDMode="Static" Text="Old Insurance Desreved Report" CssClass="btn  btn-small" /><br /><br />
                                        <asp:Button OnClientClick="InsuranceLitter1();return false;" ID="Button1" runat="server" Style="color: #317bff; font-weight: bold; font-size: 14px;width: 550px;height: 40px;" ClientIDMode="Static" Text="Print All Brief Report For Selected Month Mother Company" CssClass="btn  btn-small" /><br /><br />
                                        <asp:Button OnClientClick="InsuranceLitter2();return false;" ID="Button2" runat="server" Style="color: #317bff; font-weight: bold; font-size: 14px;width: 550px;height: 40px;" ClientIDMode="Static" Text="Print All Cover Litters For Selected Month Mother Company" CssClass="btn  btn-small" />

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
