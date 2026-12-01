<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Patient_Tablet_Confirm.aspx.cs" Inherits="NEWDMS.Appointment.Patient_Tablet_Confirm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script src="../js/datestocks.js"></script>

    <script type="text/javascript">

        $(function () {

            $("#txt_Date").datepicker().on('changeDate', function (e) {
                let datea = $('#txt_Date').datepicker('getDate');
                let day = datea.toLocaleString('en-us', { weekday: 'long' });
                $(".DateDayNeme").empty();
                $(".DateDayNeme").append(day);
            });
            $("#txt_Date").datepicker('setDate', new Date());

          

            PatientTabletConfirm();
            done();


            $('#txt_Date').change(function () {
                PatientTabletConfirm();
            });

            $('.next-day').on('click', function () {
                var date = $('#txt_Date').datepicker('getDate');
                date.setDate(date.getDate() + 1)
                $('#txt_Date').datepicker('setDate', date);
                /////////////////show Date Day Name
                let datea = $('#txt_Date').datepicker('getDate');
                let day = datea.toLocaleString('en-us', { weekday: 'long' });
                $(".DateDayNeme").empty();
                $(".DateDayNeme").append(day);
            });

            $('.prev-day').on('click', function () {
                var date = $('#txt_Date').datepicker('getDate');
                date.setDate(date.getDate() - 1)
                $('#txt_Date').datepicker('setDate', date);
                /////////////////show Date Day Name
                let datea = $('#txt_Date').datepicker('getDate');
                let day = datea.toLocaleString('en-us', { weekday: 'long' });
                $(".DateDayNeme").empty();
                $(".DateDayNeme").append(day);
            });

        });





        function PatientTabletConfirm() {
            $.ajax(
                {
                    type: "POST",
                    url: "Patient_Tablet_Confirm.aspx/PatientTabletConfirm",
                    data: '{"dt":"' + $("#txt_Date").val() + '","branch_id":"' + GetParameterByName("branchID") + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#PatientTabletConfirm tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {

                            template = template +
                                '<tr>' +
                                '<td>' + data.d[i].NAME + '</td>' +
                                '<td>' + data.d[i].NAME_AR + '</td>' +
                                '<td>' + data.d[i].CIVIL_ID + '</td>' +
                                '<td style="background: #FB8F09;color:white">' + data.d[i].PATIENT_MOBILE + '</td>' +
                                '<td>' + data.d[i].BRANCH_NAME + '</td>';

                            if (data.d[i].CONFIRMTYPE == "N") {
                                template = template +
                                    '<td><a href="#" style="font-size: 15px;font-weight: bold;background:red;color:white" class="btn" onclick="ConfirmData(' + data.d[i].ID + ')">Confirm Patient</a></td>';
                            } else {
                                template = template +
                                    '<td><a href="#" style="font-size: 15px;font-weight: bold;background:#005aff;color:white" class="btn" onclick="PatientFileClick(' + data.d[i].FILE_NO + ')" >Open Patient File</a></td>';
                            }
                                '</tr>'
                        }
                        $("#PatientTabletConfirm").append(template);
                    }
                });
        }


        function ConfirmData(ID) {
            $.ajax(
                {
                    type: "POST",
                    url: "Patient_Tablet_Confirm.aspx/ConfirmData",
                    data: '{"ID":"' + ID + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        PatientTabletConfirm();
                        alert("Data Save To Patient Screen Sucessfully");

                    }

                });

        }


        function done() {
            setTimeout(function () {
                PatientTabletConfirm();
                done();
            }, 24000);
        }


        function PatientFileClick(fileNo) {
            window.open("PatientFileClick.aspx?FileNo=" + fileNo, "Ap", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=550, width=1050");
        }



    </script>


    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="text-align: center; color: crimson;">
                                Patient Tablet Confirm
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <span class="DateDayNeme" style="color: blue; font-weight: bold; font-size: 15px; margin-left: 80px;"></span>
                                        <br />
                                        <button type="button" class="btn prev-day" style="margin-top: -10px;"><i class="cus-arrow-left"></i></button>
                                        <input id="txt_Date" readonly="readonly" type="text" class="span2" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                        <button type="button" class="btn next-day" style="margin-top: -10px;"><i class="cus-arrow-right"></i></button>

                                        <%-- Start--%>
                                        <table id="PatientTabletConfirm" class="table table-bordered table-striped responsive css-serial">
                                            <tbody>
                                                <tr>
                                                    <th style="background: #60a5ff; color: white;">English Name</th>
                                                    <th style="background: #60a5ff; color: white;">Arabic Name</th>
                                                    <th style="background: #60a5ff; color: white;">Clivi ID</th>
                                                    <th style="background: #60a5ff; color: white;">Mobile Number</th>
                                                    <th style="background: #60a5ff; color: white;">Branch Name</th>
                                                    <th style="background: #60a5ff; color: white;">Confirm & Save</th>
                                                </tr>
                                            </tbody>
                                        </table>
                                        <%-- end--%>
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
