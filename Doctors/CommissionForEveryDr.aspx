<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="CommissionForEveryDr.aspx.cs" Inherits="NEWDMS.Doctors.CommissionForEveryDr" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script src="/js/include/bootstrap-datepicker.min2.js"></script>
    <script>
        $(function () {
            $(".dtpicker").datepicker({ minViewMode: 'months', viewMode: 'months', format: 'mm/yyyy' }).on('changeDate', function (e) {
                $(this).datepicker('hide');
                GetDoctorCommission();
            });
        });


        function done() {
            setTimeout(function () {
                GetDoctorCommission();
                done();
            }, 500);
        }

        $(document).ready(function () {
            //  var dateObj = new Date();
            //  var month = dateObj.getUTCMonth() + 1; //months from 1-12
            // var year = dateObj.getUTCFullYear();
            //  newdate = "0" + month + "/" + year;
            // $(".dtpicker").val(newdate);

            var today = new Date();
            var mm = today.getMonth() + 1; //January is 0!
            var yyyy = today.getFullYear();
            if (mm < 10) {
                mm = "0" + mm;
            }
            newdate = mm + '/' + yyyy;
            $(".dtpicker").val(newdate);


            GetDoctorCommission();
            done();

            $('#select_Branch').change(function () {
                GetDoctorCommission();
            });

        });





        function GetDoctorCommission() {
            $.ajax(
                {
                    type: "POST",
                    url: "CommissionForEveryDr.aspx/GetDoctorCommission",
                    data: '{"Month":"' + $('.dtpicker').val() + '","emp_id":"' +  <%= Session["UserId"] %> +'","BRANCH":"' + $("#select_Branch").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        // $("#GetDoctorCommission tr:gt(0)").empty();
                        var template = '';
                        $(".GetDoctorCommission tbody").empty();
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +
                                "<tr>" +
                                "<td style='width: 15px;'>" + data.d[i].DOC_COMM + "</td>" +
                                "<td style='width: 15px;'>" + data.d[i].TARGET + "</td>" +
                                "<td style='width: 15px;'>" + parseFloat(data.d[i].NET_IN).toFixed(3) + "</td>" +
                                "<td style='width: 15px;'>" + parseFloat(data.d[i].INSU_IN).toFixed(3) + "</td>" +
                                "<td style='width: 15px;'>" + parseFloat(data.d[i].TOTAL_IN).toFixed(3) + "</td>" +
                                "<td style='width: 15px;'>" + parseFloat(data.d[i].AFTER_TARGET).toFixed(3) + "</td>" +
                                "<td style='width: 15px;'>" + parseFloat(data.d[i].GAINED).toFixed(3) + "</td>" +
                                "</tr>";
                        }

                        $(".GetDoctorCommission").append(template);

                    }
                });
        }
    </script>



    <!-- main content -->
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">

                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Commission Sheet"></asp:Label>
                                For Doctor : <%= Session["NAME_Emp"] %>
                            </header>
                            <div class="inner-spacer">
                                <fieldset>
                                    <div class="control-group">
                                        <asp:Label ID="Label2" runat="server" Text="For Month"></asp:Label>
                                        <input runat="server" id="txtDate" readonly="readonly" class="span2 dtpicker" type="text" />


                                        <asp:Label ID="Label1" CssClass="control-label" Style="padding: 45px;" runat="server" Text="Branch "></asp:Label>
                                        <asp:DropDownList ID="select_Branch" ClientIDMode="Static" runat="server" CssClass="span3" Style="color: #ff3535; font-size: 15px; font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </fieldset>


                                <table class="table table-bordered table-striped responsive css-serial GetDoctorCommission">
                                    <thead>
                                        <tr>
                                            <th style="background: #09b8fb; color: white;">Commission</th>
                                            <th style="background: #09b8fb; color: white;">Target</th>
                                            <th style="background: #09b8fb; color: white;">Income in</th>
                                            <th style="background: #09b8fb; color: white;">Insurance in</th>
                                            <th style="background: #09b8fb; color: white;">Total in</th>
                                            <th style="background: #09b8fb; color: white;">After Target</th>
                                            <th style="background: #09b8fb; color: white;">Gained</th>
                                        </tr>
                                    </thead>
                                </table>


                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
