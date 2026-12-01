<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="EmpQuickSearch.aspx.cs" Inherits="NEWDMS.Admin.Security.EmpQuickSearch" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <script>

        $(document).ready(function () {

            FunEmpQuickSearch();
        });


        function ClickPatient(fileNo) {
            try {
                opener.ChangeEmp(fileNo);
            } catch (e) {

            }
            window.close();
        }


         function FunEmpQuickSearch() {

            $.ajax(
                {
                    type: "POST",
                    url: "EmpQuickSearch.aspx/Fun_EmpQuickSearch",
                    data: '{"Desgin":"' + GetParameterByName("Desgin") + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#DrawDepart tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +

                                '<tr>' +
                                '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].EMP_ID + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                                '<td>' + data.d[i].EMP_ID + '</td>' +
                                '<td>' + data.d[i].EMP_NAME.toUpperCase() + '</td>' +
                                '</tr>';
                        }
                        $("#DrawDepart").append(template);


                    }
                });
        }

     </script>
    <div id="page-content">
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
                                                 <th>Ch</th>
                                                 <th>Emp No</th>
                                                 <th>Emp Name</th>
                                                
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
