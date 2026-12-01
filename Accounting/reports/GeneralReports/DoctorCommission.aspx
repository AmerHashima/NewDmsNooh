<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="DoctorCommission.aspx.cs" Inherits="NEWDMS.Accounting.reports.GeneralReports.DoctorCommission" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script src="/js/include/bootstrap-datepicker.min2.js"></script>
    <script>
        function OpenReport() {
            window.open("../../../ReportViewer.aspx?type=DoctorCommission&FDate=" + $('.dtpicker').val() + "&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        $(function () {
            $(".dtpicker").datepicker({ minViewMode: 'months', viewMode: 'months', format: 'mm/yyyy' }).on('changeDate', function (e) {
                $(this).datepicker('hide');
            });
        });

        $(document).ready(function () {

            DoctorCommission();

            $('#ddlBranch').change(function () {
                DoctorCommission();

            });



        });


        function DoctorCommission() {
            $.ajax({
                type: "POST",
                url: "DoctorCommission.aspx/DoctorDesreved",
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
                                Doctors Commission Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" runat="server" Text="For Month" Style="padding-right: 40px;"></asp:Label>
                                            <input runat="server" id="MonthDate" readonly="readonly" class="span2 dtpicker" type="text" style="width: 220px" />
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Branch" Style="padding-right: 58px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span4" Style="width: 220px"></asp:DropDownList>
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
