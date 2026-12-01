<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="QuickSearchUnpaid.aspx.cs" Inherits="NEWDMS.Billing.QuickSearchUnpaid" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

        $(document).ready(function () {

            if (GetParameterByName("P_or_N") == "N") {
                SEARCHBILLUNPAID();
            } else {
                SEARCHBILLPAID();
            }

            $("#SearchBill").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $("#DrawDepart tbody tr").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
                });
            });
            
        });


        function ClickPatient(fileNo) {
            try {
                opener.ChangePatient(fileNo);
               // opener.GetpatientsName(fileNo);
               // opener.GetPatientNameByFileNo();
            } catch (e) {

            }
            window.close();
        }


        function SEARCHBILLUNPAID() {

            $.ajax(
                {
                    type: "POST",
                    url: "QuickSearchUnpaid.aspx/SEARCHBILLUNPAID",
                    data: '{"D_Date":"' + GetParameterByName("date") + '","Branch":"' + GetParameterByName("Branch") + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#DrawDepart tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +

                                '<tr style="cursor: pointer;"  onclick="ClickPatient(' + data.d[i].PatientFile + ');">' +
                                '<td>' + data.d[i].PatientFile + '</td>' +
                                '<td>' + data.d[i].Name_EN.toUpperCase() + '</td>' +
                                '<td>' + data.d[i].Name_AR + '</td>' +
                                '<td>' + data.d[i].PatientMobile + '</td>' +
                                '</tr>';
                        }
                        $("#DrawDepart").append(template);


                    }
                });
        }


        function SEARCHBILLPAID() {

            $.ajax(
                {
                    type: "POST",
                    url: "QuickSearchUnpaid.aspx/SEARCHBILLPAID",
                    data: '{"D_Date":"' + GetParameterByName("date") + '","Branch":"' + GetParameterByName("Branch") + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#DrawDepart tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +

                                '<tr style="cursor: pointer;"  onclick="ClickPatient(' + data.d[i].PatientFile + ');">' +
                                '<td>' + data.d[i].PatientFile + '</td>' +
                                '<td>' + data.d[i].Name_EN.toUpperCase() + '</td>' +
                                '<td>' + data.d[i].Name_AR + '</td>' +
                                '<td>' + data.d[i].PatientMobile + '</td>' +
                                '</tr>';
                        }
                        $("#DrawDepart").append(template);


                    }
                });
        }

    </script>
    <div id="page-content" style="margin-top: 0px;">
    <asp:TextBox ID="SearchBill" ClientIDMode="Static" AutoCompleteType="Disabled" placeholder="Search" autofocus="" runat="server" CssClass="" Style="height: 20px; border: 2px solid gray; font-size: 20px;"></asp:TextBox>
            <br /><br />
        <!-- page header -->
        <div class="fluid-container">
      
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">

                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <table id="DrawDepart" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                            <tr>
                                                 <th>Patient File</th>
                                                 <th>Patient Name</th>
                                                 <th>Patient Arabic Name</th>
                                                 <th>Patient Mobile</th>
                                            </tr>
                                        </tbody>
                                    </table>

                                </div>

                            </div>


                            <!-- end wrap div -->
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
