<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="AddFavTreatment.aspx.cs" Inherits="NEWDMS.Doctors.AddFavTreatment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        $(document).ready(function () {

            GetFAVORITTREATMENT();

        });

        function GetFAVORITTREATMENT() {

            $.ajax({
                type: "POST",
                url: "AddFavTreatment.aspx/GetFAVORITTREATMENT",
                data: '{"DocName" : "' + GetParameterByName("DocID") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#DocFavorit tr:gt(0)").empty();
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td>' + data.d[i].TREATMENTID + '</td>' +
                            '<td>' + data.d[i].TREATMENTCODE + '</td>' +
                            '<td>' + data.d[i].TREATMENT_DESCENG + '</td>' +
                            '<td>' + data.d[i].TREATMENTPRICE + '</td>' +
                            '<td style="color: black;">' + data.d[i].Lab + '</td>' +
                            '<td><button class="btn btn-danger DeleteTreated" type="button" onclick="DeleteTreatment(' + data.d[i].TREATMENTID + ')"><i class="cus-bin-closed"></i></button></td>' +
                        '</tr>'
                    }

                    $('#DocFavorit').append(template);
                }
            });
        }




        function DeleteTreatment(treatmentID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "AddFavTreatment.aspx/RemoveTreatment",
                        data: '{"treatmentID" : "' + treatmentID + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            GetFAVORITTREATMENT();



                        }
                    });

                }
            });



        }

        function choosetreat() {
            var w = 850;
            var h = 800;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("choosetreat.aspx", "Z", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=500, top=' + tops + ', left=' + left);

         }
    </script>

    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" >
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                 <span class="first-child" style="color: firebrick; font-size: 15px;">&nbsp;&nbsp; Favorit Treatment For DR.<strong style="text-transform: uppercase;"><%=Session["NAME_Emp"]%></strong></span>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div style="height: 530px; overflow: auto;">
                                            <input runat="server" class="btn medium btn-danger removeIns" value="Choose Treatment" onclick="choosetreat();return false;" type="button" /><br /><br />
                                            <table id="DocFavorit" class="table table-bordered table-striped responsive css-serial">
                                                <tbody>
                                                    <tr>
                                                        <th style="background: #09b8fb; color: white; font-size: 12px;">ID</th>
                                                        <th style="background: #09b8fb; color: white;">Code </th>
                                                        <th style="background: #09b8fb; color: white;">English Description</th>
                                                        <th style="background: #09b8fb; color: white;">Price</th>
                                                        <th style="background: #09b8fb; color: white;">Lap Operation</th>
                                                        <th style="background: #09b8fb; color: white;">Detele</th>
                                                    </tr>
                                                </tbody>
                                            </table>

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
