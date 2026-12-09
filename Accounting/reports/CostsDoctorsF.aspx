<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="CostsDoctorsF.aspx.cs" Inherits="NEWDMS.Accounting.reports.CostsDoctorsF" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <script>
        function selectedValues(selector) {
            var values = $(selector).val() || [];
            if ($.inArray("-1", values) !== -1) {
                return ["-1"];
            }
            return values;
        }

        function OpenReport() {
            var branches = selectedValues("#ddlBranch");
            var doctors = selectedValues("#select_Doctor");

            if (branches.length === 0 || doctors.length === 0) {
                alert("Please select at least one branch and one doctor");
                return;
            }

            window.open("../../ReportViewer.aspx?type=DoctorCost&FDate=" + encodeURIComponent($('#txtStartDate').val())
                + "&TDate=" + encodeURIComponent($('#txtEndDate').val())
                + "&Branch=" + encodeURIComponent(branches.join(','))
                + "&Doc=" + encodeURIComponent(doctors.join(',')), "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }



        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());

            $('#ddlBranch, #select_Doctor').select2({ width: '220px' });
            $('#ddlBranch').select2('val', ['-1']);

            DoctorCost();
            

            $('#ddlBranch').change(function () {
                DoctorCost();

            });


        });


         function DoctorCost() {
                var branches = selectedValues("#ddlBranch");

                $.ajax({
                    type: "POST",
                    url: "CostsDoctorsF.aspx/DoctorCost",
                    data: JSON.stringify({
                        ddlBranches: $.map(branches, function (value) {
                            return parseInt(value, 10);
                        })
                    }),
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#select_Doctor").empty();
                        $("#select_Doctor").append('<option value="-1">All Doctors</option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#select_Doctor").append($("<option></option>").val(data.d[i].EMP_ID).text(data.d[i].EMP_NAME_AR));
                        }
                        $("#select_Doctor").val(["-1"]).trigger("change");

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
                                Cost For Doctor Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="From" Style="padding-right: 68px;"></asp:Label>
                                            <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="To" Style="padding-right: 85px;"></asp:Label>
                                            <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Branch" Style="padding-right: 58px;"></asp:Label>
                                            <asp:ListBox runat="server" ClientIDMode="Static" ID="ddlBranch" SelectionMode="Multiple" CssClass="span4" Style="width: 220px"></asp:ListBox>

                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label5" CssClass="control-label" runat="server" Text="Doctors" Style="padding-right: 55px;"></asp:Label>
                                            <asp:ListBox runat="server" ClientIDMode="Static" ID="select_Doctor" SelectionMode="Multiple" CssClass="span4" Style="width: 220px"></asp:ListBox>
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
