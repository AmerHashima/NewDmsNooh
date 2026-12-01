<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DoctorsAppointment.aspx.cs" Inherits="NEWDMS.Doctors.DoctorsAppointment" %>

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

    <script>
        $(function () {
            $("#txt_Date").datepicker().on('changeDate', function (e) {
                let datea = $('#txt_Date').datepicker('getDate');
                let day = datea.toLocaleString('en-us', { weekday: 'long' });
                $(".DateDayNeme").empty();
                $(".DateDayNeme").append(day);
            });
            $("#txt_Date").datepicker('setDate', new Date());


        });


        function done() {
            setTimeout(function () {
                GetDoctorAppointment();
                done();
            }, 240000);
        }


        $(document).ready(function () {


            $('#table_Appointment').on('click', 'tbody tr', function (event) {
                $(this).addClass('highlight').siblings().removeClass('highlight');
            });



            $('#Hiddenchk_ShowCanceled').val("-1");
            $('#chk_ShowCanceled').click(function () {
                if ($('#chk_ShowCanceled').is(":checked")) {
                    $('#Hiddenchk_ShowCanceled').val("-1");
                } else {
                    $('#Hiddenchk_ShowCanceled').val("0");
                }


            });



            done();
            GetDoctorAppointment();

            $('#txt_Date').change(function () {
                GetDoctorAppointment();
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


            $('#select_ApptStatus').change(function () {
                GetDoctorAppointment();
            });

            $('#chk_ShowCanceled').change(function () {
                GetDoctorAppointment();
            });

            $('#DropBranch').change(function () {
                GetDoctorAppointment();
            });



        });


        //Reports

        function CommissionForEveryDr() {
            var w = 500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("UserNameForComm.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=250, top=' + tops + ', left=' + left);
        }

        function PatientHistory() {
            var w = 500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("../Appointment/reports/PatientHistory.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=350, top=' + tops + ', left=' + left);
        }

        function BillCollectedMoneyForDoctor() {
            var w = 500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("reports/BillCollectedMoneyForDoctor.aspx", "B", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=450, top=' + tops + ', left=' + left);
        }

        function PatientTreatmentPayment() {
            var w = 500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("reports/PatientTreatment_billHis.aspx", "C", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=350, top=' + tops + ', left=' + left);
        }

        function DoctorLabRequest() {
            var w = 1500;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("DoctorLabRequest.aspx", "CA", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=650, top=' + tops + ', left=' + left);
        }

        function TreatmentList() {
            var w = 1000;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("TreatmentList.aspx", "D", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=450, top=' + tops + ', left=' + left);
        }

        function AddFavtreat() {
            var w = 1000;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("AddFavTreatment.aspx?DocID=" + '<%=Session["Uname"]%>' , "D", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);
        }

        function DECLARATIONS() {
            var w = 800;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("declarations.aspx", "D", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);
        }


        function OpenReport(FileNumber) {
            window.open("../../ReportViewer.aspx?type=PatientTreatmentBillHitory&fno=" + FileNumber + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        //End Reports



        function Appointmentdate(dt) {
            var _day = dt.split("/")[0];
            var _month = dt.split("/")[1];
            var _year = dt.split("/")[2];
            return _day + "/" + _month + "/" + _year;
        }

        function OpenConsultation(id, dt, AppStatusId, FileNumber) {
            if (AppStatusId == 0) {
                alert("This Appointment Has been canceled");
            } else if (Appointmentdate(dt) < getcurrdate()) {
                alert("This Appointment Time Is Expeired");
            } else if (Appointmentdate(dt) > getcurrdate()) {
                alert("This Appointment For Tomorrow Or Future");
            } else {
                window.open("Consultation_Popup.aspx?appID=" + id + "&FileNo=" + FileNumber + "&Branch=" + $("#DropBranch").val(), "E", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=750, width=1400");
            }
        }


        function GetDoctorAppointment() {
            $.ajax(
                {
                    type: "POST",
                    url: "DoctorsAppointment.aspx/GetAppointmentList",
                    data: '{"dt":"' + $("#txt_Date").val() + '","branch_id":"' + $("#DropBranch").val() + '","docId":"' + <%=Session["UserId"]%> + '","statusId":"' + $("#select_ApptStatus").val() + '","showCanceled":"' + $('#Hiddenchk_ShowCanceled').val() + '"}',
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
                                '<td style="cursor: pointer;background:#60a5ff;width: 0px;" onclick="OpenReport(' + data.d[i].FileNumber + ')"><button type="button" class="btn btn-mini"  style="font-size: 15px;font-weight: bold;background:#60a5ff;color:white">H</button></td>' +
                                '<td style="cursor: pointer;width: 50px;" onclick="NextApp(' + data.d[i].FileNumber + ',\'' + $("#txt_Date").val() + '\')"><button type="button" class="btn btn-inverse"><i class="cus-exclamation-octagon-fram"></i></button></td>' +
                                '<td  style="cursor: pointer;color:black;font-size:13px" onclick="OpenConsultation(' + data.d[i].ID + ', \'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].AppDate +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].Duration +
                                '</td>' +
                                '<td  style="cursor: pointer;background:#FB8F09;color:white;font-size:14px"  >' +
                                data.d[i].FileNumber +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].PatientNameEn.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:#008200;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].P_TYPE.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].Purpose.toUpperCase() +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-weight: bold;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].CallStatus +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-weight: bold;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].Insu +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">';
                            if (data.d[i].AppType == 'Appointment') {
                                template = template +
                                    '<span style="color: red" >' + data.d[i].AppType + '</span>';
                            } else {
                                template = template +
                                    '<span style="color: green" >' + data.d[i].AppType + '</span>';
                            }
                            '</td>';
                            if (data.d[i].AppStatusId == '1') {
                                template = template +
                                    '<td  style="background-color: #C64184; color: #FFFFFF;font-size:14px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            } else if (data.d[i].AppStatusId == '3') {
                                template = template +
                                    '<td  style="background-color: #424184; color: #FFFFFF;font-size:14px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            } else if (data.d[i].AppStatusId == '2') {
                                template = template +
                                    '<td  style="background-color: #008200; color: #FFFFFF;font-size:14px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            } else if (data.d[i].AppStatusId == '0') {
                                template = template +
                                    '<td  style="background-color: #C64100; color: #FFFFFF;font-size:14px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            } else if (data.d[i].AppStatusId == '4') {
                                template = template +
                                    '<td  style="background-color: gray; color: #FFFFFF;font-size:14px">' + data.d[i].AppStatus.toUpperCase() + '</td>';
                            }
                            template = template +
                                '<td  style="cursor: pointer;color:green;font-size:14px" onclick="OpenConsultation(' + data.d[i].ID + ',\'' + data.d[i].App_Date + '\',' + data.d[i].AppStatusId + ',' + data.d[i].FileNumber + ')">' +
                                data.d[i].Paid
                            '</td>' +
                            '</tr>'
                        }
                        $("#table_Appointment").append(template);
                    }
                });
        }


        function NextApp(PF_SEQ, P_Date) {
            GetNextApp(PF_SEQ, P_Date);
        }

        function GetNextApp(PF_SEQ, P_Date) {
            $.ajax(
                {
                    type: "POST",
                    url: "DoctorsAppointment.aspx/GetNextApp",
                    data: '{"dt":"' + P_Date + '","PF_SEQ":"' + PF_SEQ +'"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        alert("Next Appointment At " + data.d[0].App_DateNext);
                    }
                });
        }


    </script>

    <asp:HiddenField ID="ScreenID" runat="server" Value="3" />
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
                                                            <asp:Label ID="Label28" Style="font-weight: bold; color: #ff4900; font-size: 15px;" runat="server" Text="Dentist Appointment"></asp:Label>
                                                        </a>
                                                    </li>
                                                    <span style="margin-left: 600px;">
                                                        <input id="chk_ShowCanceled" checked="checked" type="checkbox" style="margin: 15px;" />
                                                        <asp:Label ID="Label7" Style="font-weight: bold" runat="server" Text="Show Canceled "></asp:Label>
                                                    </span>
                                                </ul>


                                                <span class="DateDayNeme" style="color: blue; font-weight: bold; font-size: 15px; margin-left: 80px;"></span>
                                                <br />
                                                <button type="button" class="btn prev-day" style="margin-top: -10px;"><i class="cus-arrow-left"></i></button>
                                                <input id="txt_Date" readonly="readonly" type="text" class="span2" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                                <button type="button" class="btn next-day" style="margin-top: -10px;"><i class="cus-arrow-right"></i></button>


                                                <asp:DropDownList ID="DropBranch" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>


                                                <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>


                                                <span class="first-child" style="color: #0043ff; font-size: 15px;">WELCOME <strong style="text-transform: uppercase;"><a href="../Admin/Security/Profile.aspx"><%=Session["NAME_Emp"]%></a></strong></span>





                                                <div class="row-fluid">
                                                    <article class="span12 sortable-grid ui-sortable">
                                                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                                                            <div class="inner-spacer" style="border-top: 1px solid #CDCDCD; border-radius: 5px">
                                                                <div id="myTabContent" class="tab-content">
                                                                    <div id="tabs-1" class="tab-pane fade in active">

                                                                        <div style="height: 730px; overflow: auto;">
                                                                            <table id="table_Appointment" class="table table-bordered table-striped responsive css-serial">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        
                                                                                        <th style="background: #FB8F09; color: white; padding: 0px 0px 0px;">H</th>
                                                                                        <th style="background: #FB8F09; color: #020202; padding: 0px 0px 0px;">Next</th>
                                                                                        <th style="background: #FB8F09; color: white; font-size: 12px; width: 60px;">APP Time</th>
                                                                                        <th style="background: #FB8F09; color: white; width: 30px;">Dur</th>
                                                                                        <th style="background: #FB8F09; color: white;">File no</th>
                                                                                        <th style="background: #FB8F09; color: white;">Patient Name</th>
                                                                                        <th style="background: #FB8F09; color: white;width: 100px;">Patient Type</th>
                                                                                        <th style="background: #FB8F09; color: white;">Purpose</th>
                                                                                        <th style="background: #FB8F09; color: white;">Call Status</th>
                                                                                        <th style="background: #FB8F09; color: white;width: 40px;">Insu</th>
                                                                                        <th style="background: #FB8F09; color: white;width: 100px;">App Type</th>
                                                                                        <th style="background: #FB8F09; color: white;">Status</th>
                                                                                        <th style="background: #FB8F09; color: white;">Paid</th>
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





                <button class="btn  btn-small" onclick="CommissionForEveryDr();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class="cus-briefcase"></i>
                    <br />
                    Salary And Commission
                </button>

                <button class="btn  btn-small" onclick="DECLARATIONS();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class="cus-page-white-powerpoint"></i>
                    <br />
                    Declaration File
                </button>

                <button class="btn  btn-small" title="Add Favorit Treatment" onclick="AddFavtreat();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class="cus-star-2"></i>
                    <br />
                    Add Favorit Treatment
                </button>

                <button class="btn  btn-small" title="Treatment List" onclick="TreatmentList();return false;" style="margin-top: 6px; color: black; font-weight: bold; width: 105px; font-size: 14px;">
                    <i class=" cus-book-addresses"></i>
                    <br />
                    Treatment List
                </button>

                <%-- <button class="btn  btn-small" onclick="();return false;" id="TransPatient" style="margin-top: 6px; color: black; font-weight: bold; width: 215px; font-size: 14px;">
                    <i class="cus-shape-move-forwards"></i>Transfer Patient to Another Dentist
                </button>--%>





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
                    <asp:Button OnClientClick="PatientHistory();return false;" ID="Button5" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient Appt" CssClass="btn btn-info btn-small" />
                    <asp:Button OnClientClick="BillCollectedMoneyForDoctor();return false;" ID="Button6" runat="server" Style="color: black; font-weight: bold; font-size: 13px;" ClientIDMode="Static" Text="Bill Collected Money Report" CssClass="btn btn-success btn-small" />
                    <asp:Button OnClientClick="PatientTreatmentPayment();return false;" ID="Button8" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient Treatment & Payment " CssClass="btn btn-danger btn-small" />
                    <asp:Button OnClientClick="DoctorLabRequest();return false;" ID="Button7" runat="server" Style="color: black; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Lab Request Status" CssClass="btn btn-warning btn-small" />


                </div>
                <div class="divider"></div>

                <a href="../default.aspx" style="font-weight: bold; color: black; width: 100px; margin-left: 50px;" title="" class="btn  btn-small">Back</a>
                <!-- end aside buttons -->
            </aside>

            <!-- end aside right -->
        </div>

    </div>
</asp:Content>
