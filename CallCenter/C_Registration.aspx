<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="C_Registration.aspx.cs" Inherits="NEWDMS.CallCenter.C_Registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        #header {
            display: none;
        }

        .jarviswidget > div {
            background: none;
            border-style: none;
            border-top: none;
            border-right-color: none;
            border-bottom-color: none;
            border-left-color: none;
        }

        .jarviswidget {
            margin: 0 0 0px 0;
            -webkit-box-shadow: 0 0px 0px #E6E6E6;
        }



        .table-striped tbody tr.highlight td {
            background-color: #8fa7ff;
        }
    </style>




    <script src="../js/datestocks.js"></script>

    <script type="text/javascript">




        $(function () {
            $("#txt_Date").datepicker().on('changeDate', function (e) {
                //setTimeout(function () {
                //    $('#txt_Date').focus();
                //}, 50)
            });
            $("#txt_Date").datepicker('setDate', new Date());

            let datea = $('#txt_Date').datepicker('getDate');
            let day = datea.toLocaleString('en-us', { weekday: 'long' });
            $(".DateDayNeme").empty();
            $(".DateDayNeme").append(day);

        });





        function refreshPage() {
            // window.location.reload();
            done();
        }

        function done() {
            setTimeout(function () {
                GetAppointmentList();
                GetEmergencyList();
                done();
            }, 240000);
        }

        function Nothification() {
            setTimeout(function () {
                GetNothification();
                Nothification();
            }, 18000);
        }





        $(document).ready(function () {


            $('#table_Appointment').on('click', 'tbody tr', function (event) {
                $(this).addClass('highlight').siblings().removeClass('highlight');
            });

            $('#table_Emergency').on('click', 'tbody tr', function (event) {
                $(this).addClass('highlight').siblings().removeClass('highlight');
            });


            if ('<%= Session["DESIGID"] %>' == "2") {
                $("#TransPatient").prop('disabled', true);
            } else {
                $("#TransPatient").prop('disabled', false);
            }





            $('#Hiddenchk_ShowCanceled').val("0");
            $('#chk_ShowCanceled').click(function () {
                if ($('#chk_ShowCanceled').is(":checked")) {
                    $('#Hiddenchk_ShowCanceled').val("-1");
                } else {
                    $('#Hiddenchk_ShowCanceled').val("0");
                }


            });


            done();
            Nothification();
            GetAppointmentList();
            GetEmergencyList();
            GetNothification();
             


            $('#txt_Date').change(function () {
                GetAppointmentList();
                GetEmergencyList()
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




            $('#select_Doctor').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });

            $('#select_ApptStatus').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });

            $('#chk_ShowCanceled').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });

            $('#DropSources').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });

            $('#DropBranch').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });

            $('#DropTypePatient').change(function () {
                GetAppointmentList();
                GetEmergencyList();

            });


        });


        function OpenReport(FileNumber) {
            window.open("../../ReportViewer.aspx?type=PatientHitory&fno=" + FileNumber + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        //function SMS_message() {
        //    $.ajax(
        //       {
        //           type: "POST",
        //           url: "C_Registration.aspx/SMS_message",
        //           data: '{"branch_id":"' + $("#DropBranch").val() + '"}',
        //           contentType: "application/json",
        //           dataType: "json",
        //           async: false,
        //           success: function (data) {

        //           }
        //       });
        //}


        function OpenSMS(Mobile, FileNumber) {
            window.open("../Appointment/SMS.aspx?mobile=" + Mobile + "&FileNumber=" + FileNumber, "ApW", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=400, width=900");

        }

        function smsCoustom() {
            window.open("../Appointment/SMSCustom.aspx", "ApWC", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=400, width=900");

        }

        function QuickAppt(FileNumber, DoctorID) {
            var w = 1170;
            var h = 700;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("C_QuickAppt.aspx?FileNo=" + FileNumber + "&DocID=" + DoctorID + "&BranchID=" + $("#DropBranch").val(), "Apv", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=626, top=' + tops + ', left=' + left);

        }

        function PatientFileClick(fileNo) {
            window.open("../Appointment/PatientFileClick.aspx?FileNo=" + fileNo, "Ap", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=550, width=1050");
        }


        function GetAppointmentList() {
            $.ajax(
                {
                    type: "POST",
                    url: "C_Registration.aspx/GetAppointmentList",
                    data: '{"dt":"' + $("#txt_Date").val() + '","branch_id":"' + $("#DropBranch").val() + '","docId":"' + $("#select_Doctor").val() + '","statusId":"' + $("#select_ApptStatus").val() + '","Sources":"' + $("#DropSources").val() + '","pType":"' + $("#DropTypePatient").val() + '","showCanceled":"' + $('#Hiddenchk_ShowCanceled').val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#table_Appointment tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {


                            $(".totArrived").html(data.d[i].totalarrived);
                            $(".totActive").html(data.d[i].totalActive);
                            $(".totTreated").html(data.d[i].totalTreated);
                            $(".totcancel").html(data.d[i].totalcancel);
                            $(".totdontcome").html(data.d[i].totaldontcome);
                            $(".TotalStatus").html(data.d[i].TotalStatus);

                            template = template +
                                '<tr>' +
                                '<td style="cursor: pointer;background:#60a5ff" onclick="OpenReport(' + data.d[i].FileNumber + ')"><button type="button" class="btn btn-mini"  style="font-size: 15px;font-weight: bold;background:#60a5ff;color:white">H</button></td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].AppDate +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Duration +
                                '</td>' +
                                '<td  style="cursor: pointer;background:#FB8F09;color:white;font-size:13px" onclick="PatientFileClick(' + data.d[i].FileNumber + ')">' +
                                data.d[i].FileNumber +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:14px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].PatientNameEn.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Mobile +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-weight: bold;font-size:11px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].CallStatus +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].DoctorName.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:#008200;font-size:11px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].P_TYPE.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:11px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Sources.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:9px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Purpose.toUpperCase() +
                                '</td>'

                                ;
                            if (data.d[i].AppStatusId == '1') {
                                template = template +
                                    '<td  style="background-color: #C64184; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '3') {
                                template = template +
                                    '<td  style="background-color: #424184; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '2') {
                                template = template +
                                    '<td  style="background-color: #008200; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '0') {
                                template = template +
                                    '<td  style="background-color: #C64100; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '4') {
                                template = template +
                                    '<td  style="background-color: gray; color: #FFFFFF;font-size:8px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }

                            template = template +
                                '<td><a href="" title="Send Sms to Phone No ' + data.d[i].Mobile + '" style="font-size: 15px;font-weight: bold;background:#60a5ff;color:white" class="btn btn-mini" onclick="OpenSMS(' + data.d[i].Mobile + ',' + data.d[i].FileNumber + '); return false;">SMS</a></td>' +
                                '<td><a href="" title="Quick Appointment" style="font-size: 15px;font-weight: bold;background:#0045a0;color:white" class="btn btn-mini" onclick="QuickAppt(' + data.d[i].FileNumber + ',' + data.d[i].DoctorID + '); return false;">Appt</a></td>' +

                                '</tr>'
                        }
                        $("#table_Appointment").append(template);
                    }
                });
        }




        function GetEmergencyList() {
            $.ajax(
                {
                    type: "POST",
                    url: "C_Registration.aspx/GetEmergencyList",
                    data: '{"dt":"' + $("#txt_Date").val() + '","branch_id":"' + $("#DropBranch").val() + '","docId":"' + $("#select_Doctor").val() + '","statusId":"' + $("#select_ApptStatus").val() + '","Sources":"' + $("#DropSources").val() + '","pType":"' + $("#DropTypePatient").val() + '","showCanceled":"' + $('#Hiddenchk_ShowCanceled').val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#table_Emergency tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {

                            //$(".totArrived").html(data.d[i].totalarrived);
                            //$(".totActive").html(data.d[i].totalActive);
                            //$(".totTreated").html(data.d[i].totalTreated);
                            //$(".totcancel").html(data.d[i].totalcancel);
                            //$(".totdontcome").html(data.d[i].totaldontcome);
                            //$(".TotalStatus").html(data.d[i].TotalStatus);

                            template = template +
                                '<tr>' +
                                '<td style="cursor: pointer;" onclick="OpenReport(' + data.d[i].FileNumber + ')"><button type="button" class="btn btn-mini" style="font-size: 15px;font-weight: bold;">H</button></td>' +
                                '<td  style="cursor: pointer;font-size:14px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].AppDate +
                                '</td>' +
                                '<td  style="cursor: pointer;background:#FB8F09;color:white;font-size:13px" onclick="PatientFileClick(' + data.d[i].FileNumber + ')">' +
                                data.d[i].FileNumber +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:14px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].PatientNameEn.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Mobile +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].DoctorName.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:#008200;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].P_TYPE.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Sources.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;;font-size:13px" onclick="EditAppointments(' + data.d[i].ID + ')">' +
                                data.d[i].Purpose.toUpperCase() +
                                '</td>'
                                ;
                            if (data.d[i].AppStatusId == '1') {
                                template = template +
                                    '<td  style="background-color: #C64184; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '3') {
                                template = template +
                                    '<td  style="background-color: #424184; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '2') {
                                template = template +
                                    '<td  style="background-color: #008200; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '0') {
                                template = template +
                                    '<td  style="background-color: #C64100; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            else if (data.d[i].AppStatusId == '4') {
                                template = template +
                                    '<td  style="background-color: gray; color: #FFFFFF;font-size:13px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }

                            template = template +
                                '<td><a href="" title="Quick Appointment" style="font-size: 15px;font-weight: bold;background:#0045a0;color:white" class="btn btn-mini" onclick="QuickAppt(' + data.d[i].FileNumber + ',' + data.d[i].DoctorID + '); return false;">Appt</a></td>' +

                                '</tr>'
                        }
                        $("#table_Emergency").append(template);
                    }
                });
        }



        function GetNothification() {
            $.ajax(
               {
                   type: "POST",
                    url: "C_Registration.aspx/GetNothification",
                   data: '{}',
                   contentType: "application/json",
                   dataType: "json",
                   async: false,
                    success: function (data) {

                       
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            $("#table_Nothification").empty();
                            $(".QtyNot").empty();
                            $(".QtyNot").append(data.d[i].qty);
                            template = template +
                                '<li>'+
                                '<a href="javascript:void(0)" class="unread">' +
                                '<img src = "../img/email-unread.png" /> From :' + data.d[i].CREATEBY + '<i class="icon-paper-clip"></i >' +
                                '<span style="font-size:14px;text-align: right;line-height: 18px;">لقد نم التغير علي جدول الدكتور ' + data.d[i].DoctorName + ' بتاريخ ' + data.d[i].DATEOFSCHDULE + '</span>' +
                                '</a ></li>';
                            $("#table_Nothification").append(template);
                        }
                    }
               });
        }


        function OpenPatientFile() {
            window.open("C_PatientFile.aspx?BranchID=" + $("#DropBranch").val(), "Ap", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=650, width=1050");
        }


        function AddAppointment() {
            var w = 1170;
            var h = 700;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("C_AddAppointment.aspx?BranchID=" + $("#DropBranch").val(), "Ac", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=626, top=' + tops + ', left=' + left);
        }

        function EditAppointments(ID) {
            var w = 1170;
            var h = 700;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("C_EditAppointments.aspx?Appt=" + ID + "&BranchID=" + $("#DropBranch").val(), "AcS", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=626, top=' + tops + ', left=' + left);
        }



        //Reports
        function PatientHistory() {
            var w = 500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("../Appointment/reports/PatientHistory.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=350, top=' + tops + ', left=' + left);

        }

        function NewOpenFileWithAppt() {
            window.open("../Appointment/reports/NewOpenFileWithAppt.aspx", "B", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=500, width=500");
        }

        function NewPatient() {
            window.open("../Appointment/reports/NewPatient.aspx", "eB", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=550, width=600");
        }


        function NewOpenFile() {
            window.open("../Appointment/reports/NewOpenFile.aspx", "C", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=450, width=500");
        }

        function PatientStatistics() {
            window.open("../Appointment/reports/PatientStatistics.aspx", "D", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=400, width=500");
        }

        function DoctorAppointments() {
            window.open("../Appointment/reports/DoctorAppointments.aspx", "E", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=650, width=600");
        }

        function DoctorSchedule() {
            window.open("../Appointment/reports/DoctorScheduleFiltter.aspx", "V", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=650, width=600");
        }
        //End Reports



    </script>



    <asp:HiddenField ID="ScreenID" runat="server" Value="2" />
    <div id="main" role="main" class="container-fluid">
        <div class="contained">


            <!-- main content -->
            <div id="page-content">
                <div class="row-fluid">
                    <div class="fluid-container">
                        <input type="hidden" id="Hiddenchk_ShowCanceled" />

                        <section id="widget-grid" class="">
                            <!--Select all-->
                            <div class="row-fluid">
                                <article class="span10">
                                    <div class="jarviswidget jarviswidget-sortable" style="margin-top: -9px">
                                        <div class="inner-spacer widget-content-padding">
                                            <div id="tabs">
                                                <ul id="myTab" class="nav nav-tabs default-tabs">
                                                    <li class="active">
                                                        <a href="#tabs-1" data-toggle="tab">
                                                            <asp:Label ID="Label28" Style="font-weight: bold; color: #ff4900; font-size: 15px;" runat="server" Text="Appointment List"></asp:Label>
                                                        </a>
                                                    </li>
                                                    <li>
                                                        <a href="#tabs-2" data-toggle="tab" id="Emerg">
                                                            <asp:Label ID="Label29" runat="server" Style="font-weight: bold; color: #ff4900; font-size: 15px;" Text="Emergency List"></asp:Label>
                                                        </a>
                                                    </li>
                                                    <span style="margin-left: 600px;">
                                                        <input id="chk_ShowCanceled" type="checkbox" style="margin: 15px;" />
                                                        <asp:Label ID="Label7" Style="font-weight: bold" runat="server" Text="Show Canceled "></asp:Label>

                                                        <span class="first-child" style="margin: 15px;">WELCOME <strong style="text-transform: uppercase;"><a href="../Admin/Security/Profile.aspx"><%=Session["NAME_Emp"]%></a></strong></span>
                                                        <%-- <input id="chk_ShowSmartView" type="checkbox" style="margin: 15px;" />
                                                        <asp:Label ID="Label5" Style="font-weight: bold" runat="server" Text="Smart View "></asp:Label>--%>


                                                        <div class="btn-group">
                                                            <!-- new mail ticker -->
                                                            <a href="javascript:void(0)" class="btn btn-small btn-inverse dropdown-toggle" data-toggle="dropdown" style="margin-left: 310px;">
                                                                <span class="mail-sticker" style="font-weight:bold"><span class="QtyNot"></span></span>
                                                                <i class="cus-email"></i>
                                                            </a>
                                                            <!-- end new mail ticker -->

                                                            <!-- email lists -->
                                                            <div class="dropdown-menu toolbar pull-right">
                                                                <h3>Inbox</h3>
                                                                <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 240px; height: 677px;">

                                                                    <ul id="table_Nothification" class="mailbox" style="overflow: hidden; width: 240px; height: 677px;">
                                                                    </ul>

                                                                    <div class="slimScrollBar ui-draggable" style="background: rgb(0, 0, 0); width: 7px; position: absolute; top: 0px; opacity: 0.4; border-radius: 7px; z-index: 99; right: 3px; height: 172.038px; display: none;"></div>
                                                                    <div class="slimScrollRail" style="width: 7px; height: 100%; position: absolute; top: 0px; display: none; border-radius: 7px; background: rgb(51, 51, 51); opacity: 0.2; z-index: 90; right: 3px;"></div>
                                                                </div>
                                                                <a href="javascript:void(0);" id="go-to-inbox">Go to Inbox <i class="icon-double-angle-right"></i></a>
                                                            </div>
                                                            <!-- end email lists -->
                                                        </div>



                                                    </span>
                                                </ul>

                                                <span class="DateDayNeme" style="color: blue; font-weight: bold; font-size: 15px; margin-left: 80px;"></span>

                                                <br />
                                                <button type="button" class="btn prev-day" style="margin-top: -10px;"><i class="cus-arrow-left"></i></button>
                                                <input id="txt_Date" readonly="readonly" type="text" class="span2" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                                <button type="button" class="btn next-day" style="margin-top: -10px;"><i class="cus-arrow-right"></i></button>


                                                <asp:DropDownList ID="DropBranch" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;" AutoPostBack="True" OnSelectedIndexChanged="DropBranch_SelectedIndexChanged">
                                                </asp:DropDownList>

                                                <asp:DropDownList ID="select_Doctor" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 20px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>

                                                <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>

                                                <asp:DropDownList ID="DropSources" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>

                                                <asp:DropDownList ID="DropTypePatient" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                    <asp:ListItem Text="All New & Old" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="OLD" Value="OLD"></asp:ListItem>
                                                    <asp:ListItem Text="NEW" Value="NEW"></asp:ListItem>
                                                </asp:DropDownList>


                                                <div class="row-fluid">
                                                    <article class="span12 sortable-grid ui-sortable">
                                                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                                                            <div class="inner-spacer" style="border-top: 1px solid #CDCDCD; border-radius: 5px">
                                                                <div id="myTabContent" class="tab-content">
                                                                    <div id="tabs-1" class="tab-pane fade in active">

                                                                        <div style="height: 700px; overflow: auto;">
                                                                            <table id="table_Appointment" class="table table-bordered table-striped responsive css-serial">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <th style="background: #60a5ff; color: white; padding: 0px 0px 0px;">H</th>
                                                                                        <th style="background: #60a5ff; color: white; font-size: 12px;">APP Time</th>
                                                                                        <th style="background: #60a5ff; color: white;">Dur</th>
                                                                                        <th style="background: #60a5ff; color: white;">File no</th>
                                                                                        <th style="background: #60a5ff; color: white;">P.Name</th>
                                                                                        <th style="background: #60a5ff; color: white;">Mobile</th>
                                                                                        <th style="background: #60a5ff; color: white; font-size: 12px;">Call status</th>
                                                                                        <th style="background: #60a5ff; color: white; font-size: 12px;">Doc.Name</th>
                                                                                        <th style="background: #60a5ff; color: white;">Pat.type</th>
                                                                                        <th style="background: #60a5ff; color: white;">Source</th>
                                                                                        <th style="background: #60a5ff; color: white;">Purpose</th>
                                                                                        <%--<th style="background: #D7E5F6; color: black;">Treat.Paid</th>--%>
                                                                                        <th style="background: #60a5ff; color: white;">Status</th>
                                                                                        <th style="background: #60a5ff; color: white;">SMS</th>
                                                                                        <th style="background: #0045a0; color: white;">Appt</th>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </table>

                                                                        </div>
                                                                    </div>

                                                                    <div id="tabs-2" class="tab-pane fade in">
                                                                        <div style="height: 700px; overflow: auto;">
                                                                            <table id="table_Emergency" class="table table-bordered table-striped responsive css-serial">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <th style="padding: 0px 0px 0px;">H</th>
                                                                                        <th style="font-size: 12px;">APP Time</th>
                                                                                        <th>File No</th>
                                                                                        <th>File Name</th>
                                                                                        <th>Mobile</th>
                                                                                        <th>Doctor Name</th>
                                                                                        <th>Type</th>
                                                                                        <th>Source</th>
                                                                                        <th>Purrpose</th>
                                                                                        <th>Status</th>
                                                                                        <th style="background: #60a5ff; color: white;">Appt</th>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </table>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </article>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                            </div>
                        </section>
                    </div>
                </div>
            </div>


            <!-- aside right on high res -->
            <aside class="right">





                <button class="btn  btn-small" onclick="AddAppointment();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class="cus-calendar-1"></i>
                    <br />
                    Appointment
                </button>

                <button class="btn  btn-small" onclick="OpenPatientFile();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class="cus-smiley-cry"></i>
                    <br />
                    Patient File
                </button>

                <button class="btn  btn-small" onclick="();return false;" id="TransPatient" style="margin-top: 6px; color: black; font-weight: bold; width: 215px; font-size: 14px;">
                    <i class="cus-shape-move-forwards"></i>Transfer Patient
                </button>
                 <button class="btn  btn-small" onclick="smsCoustom();return false;" id="CustSMS" style="margin-top: 6px; color: black; font-weight: bold; width: 215px; font-size: 14px;">
                    <i class="cus-application-edit"></i> Custom SMS
                </button>





                <div class="divider"></div>
                <!-- sparkline stats -->
                <ul class="mystats indented">
                    <li class="first">
                        <h1 style="color: #e24913; text-align: center;"><span>Actives</span><div class="totActive"></div>
                        </h1>
                        <h1 style="color: #e24913; text-align: center;"><span>Arrived</span><div class="totArrived"></div>
                        </h1>
                    </li>
                    <li>
                        <h1 style="color: #4b99cb; text-align: center;"><span>Treated</span><div class="totTreated"></div>
                        </h1>
                        <h1 style="color: #4b99cb; text-align: center;"><span>Canceled</span><div class="totcancel"></div>
                        </h1>
                    </li>
                    <li>
                        <h1 style="color: #ff9f01; text-align: center;"><span>Didnt Come</span><div class="totdontcome"></div>
                        </h1>
                        <h1 style="color: #ff9f01; text-align: center;"><span>Total</span><div class="TotalStatus"></div>
                        </h1>
                    </li>
                    <%-- <li class="last">
		                    <h1><span>Support Ticket:</span>945+</h1>
		                    <div class="mychart" id="support" style="width:35px"><canvas width="82" height="30" style="display: inline-block; width: 82px; height: 30px; vertical-align: top;"></canvas></div>
		                </li>--%>
                </ul>
                <br />
                <!-- end sparkline stats -->

                <!-- aside buttons -->
                <div class="aside-buttons">
                    <asp:Button OnClientClick="PatientHistory();return false;" ID="Button5" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient History Report" CssClass="btn btn-info btn-small" />
                    <asp:Button OnClientClick="NewOpenFileWithAppt();return false;" ID="Button6" runat="server" Style="color: black; font-weight: bold; font-size: 13px;" ClientIDMode="Static" Text="New Open File With Appt Report" CssClass="btn btn-success btn-small" />
                    <asp:Button OnClientClick="NewPatient();return false;" ID="Button7" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="New Patient Report" CssClass="btn btn-warning btn-small" />
                    <asp:Button OnClientClick="PatientStatistics();return false;" ID="Button8" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient Statistics Report" CssClass="btn btn-danger btn-small" />
                    <asp:Button OnClientClick="NewOpenFile();return false;" ID="Button10" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="New Open File Report" CssClass="btn btn-warning btn-small" />
                    <asp:Button OnClientClick="DoctorAppointments();return false;" ID="Button9" runat="server" Style="font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Doctor Appointments Report" CssClass="btn btn-inverse btn-small" />
                    <asp:Button OnClientClick="DoctorSchedule();return false;" ID="Button1" runat="server" Style="font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Doctor Schedule Report" CssClass="btn btn-info btn-small" />

                </div>
                <div class="divider"></div>

                <a href="../default.aspx" style="font-weight: bold; color: black; width: 100px; margin-left: 50px;" title="" class="btn  btn-small">Back</a>
                <!-- end aside buttons -->
            </aside>

            <!-- end aside right -->
        </div>

    </div>

</asp:Content>
