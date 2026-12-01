<%@ Page Title="Edit Appointment" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="EditAppointments.aspx.cs" Inherits="NEWDMS.Appointment.EditAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
    <script type="text/javascript">
        var lang;
        $(function () {
            $("#txt_ArrivedTime").datetimepicker();

        });
        var validator;

        $(document).ready(function () {

            GetAppointmentByID();


            if ($("#select_ApptStatus").val() == "0") {
                $(".CancelRes").show();
            } else {
                $(".CancelRes").hide();
            }

            var dt = new Date();
            var hour = dt.getHours();
            var PM_OR_AM = dt.getHours();
            if (hour >= 12)
                hour = hour - 12

            if (PM_OR_AM < 12) {
                PM_OR_AM = "AM";
            } else {
                PM_OR_AM = "PM";
            }
            var time = hour + ":" + dt.getMinutes() + ":" + dt.getSeconds() + " " + PM_OR_AM;


            $("#select_ApptType").change(function () {
                if ((this.value) == "2") {
                    $("#select_ApptStatus").attr("disabled", true);
                    $('#txt_ApptDate').val(Date.now().toString('dd/MM/yyyy h:mm tt'));
                    $("#select_Duration").attr("disabled", true);
                    $("#select_ApptStatus")[0].selectedIndex = 4;
                    $("#txt_ArrivedTime").val(getcurrdateFprmate() + " " + hour + ":00");
                } else {
                    $("#select_ApptStatus").removeAttr("disabled");
                    $("#select_Duration").removeAttr("disabled");
                    $("#select_ApptStatus")[0].selectedIndex = 1;
                    $("#txt_ArrivedTime").val("");
                    $('#txt_ApptDate').val("");
                }
            });

            $("#select_ApptStatus").change(function () {
                if ((this.value) == "2") {
                    $("#txt_ArrivedTime").val(getcurrdateFprmate() + " " + hour + ":00");
                } else {
                    $("#txt_ArrivedTime").val("");
                }

            });




            $("#select_ApptPurpose").change(function () {
                //Bleaching تبييض
                if ($("#select_ApptPurpose").val() == "3") {
                    $(".Bleaching").slideDown();
                    $(".Implant").slideUp();
                    $(".PinkingGum").slideUp();
                    //Implant زراعة
                } else if ($("#select_ApptPurpose").val() == "4") {
                    $(".Implant").slideDown();
                    $(".Bleaching").slideUp();
                    $(".PinkingGum").slideUp();

                    //Pinking Gum توريد لثة
                } else if ($("#select_ApptPurpose").val() == "5") {
                    $(".PinkingGum").slideDown();
                    $(".Implant").slideUp();
                    $(".Bleaching").slideUp();

                } else if ($("#select_ApptPurpose").val() != "5", "4", "3") {
                    $(".Bleaching").slideUp();
                    $(".PinkingGum").slideUp();
                    $(".Implant").slideUp();
                    $("#select_Providing").empty().append('<option value =""></option>');

                }

            });


            $("#select_ApptStatus").change(function () {
                if ($("#select_ApptStatus").val() == "0") {
                    $(".CancelRes").slideDown();
                } else{
                    $(".CancelRes").slideUp();
                }

            });




            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    return false;
                }
            });


            $('#TextBox1').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    $('#dropdoctor').val($('#TextBox1').val());
                    $("#dropdoctor option:selected").text();
                    return false;
                }
            });


            jQuery.validator.addMethod('selectApptStatus', function (value) {
                if ($("#select_ApptStatus").val() == "2" && $("#txt_ArrivedTime").val() == "") {
                    return false;
                }
                else {
                    return true;
                }
            }, "Select Arrived Time");



        });



        function CancelScreen() {
            window.close();
        }


        //function GetAppPatients() {
        //    $.ajax(
        //               {
        //                   type: "POST",
        //                   url: "Appointments.aspx/GetAppPatients",
        //                   data: '{"fileNo":"' + $("#txt_PatientName").attr('patientID') + '"}',
        //                   contentType: "application/json",
        //                   dataType: "json",
        //                   async: false,
        //                   success: function (data) {
        //                       $("#top").empty();
        //                       if (data.d == "-1")
        //                       { } else if (data.d == "1") { }

        //                   }
        //               });
        //}



        function OpenApptDatePicker() {
            window.open("ApptDatePicker.aspx?docID=" + $("#dropdoctor").val() + "&BrID=" + $("#dropbranch").val(), "C", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=700, width=500");
        }


        function addDatePicker(dt) {
            $("#txt_ApptDate").val(dt);
        }



        function GetAppointmentByID() {
            $.ajax({
                type: "POST",
                url: "EditAppointments.aspx/GetAppointmentByID",
                data: '{"Appt":"' + GetParameterByName("Appt") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#dropbranch").empty();
                    GetBranchEdit(data.d[0].BRANCHNO);
                    $("#txt_FileNo").val(data.d[0].PFSEQ);
                    $("#txt_PatientName").val(data.d[0].enName);
                    $("#dropdoctor").val(data.d[0].EMPID);
                    $("#TextBox1").val(data.d[0].EMPID);

                    $("#select_request").val(data.d[0].DOCREQUESTED);
                    $("#select_ApptType").val(data.d[0].REGISTEREDWAY);
                    $("#select_ApptPurpose").val(data.d[0].APPTNATURE);
                    $("#txt_ApptDate").val(data.d[0].APPTDATE);
                    $("#select_Duration").val(data.d[0].DURATION);
                    $("#select_ApptStatus").val(data.d[0].STATUS);
                    $("#txt_ArrivedTime").val(data.d[0].ARRIVEDTIME);
                    $("#select_Call_status").val(data.d[0].CALLSTATUS);
                    $("#DropCancelRes").val(data.d[0].CANCELREASON);

                    $("#txt_RegNotes").val(data.d[0].REGISTRATIONNOTE);
                    $("#txtcreatedby").val(data.d[0].CREATEDBY);
                    $("#txtcreatedate").val(data.d[0].CREATEDDATE);
                    $("#txt_UpdatedBy").val(data.d[0].UPDATEDBY);
                    $("#txt_UpdateDate").val(data.d[0].UPDATEDDATE);
                    $("#select_Bleaching").val(data.d[0].Bleaching);
                    $("#select_Implant").val(data.d[0].Implant);
                    $("#select_PinkingGum").val(data.d[0].Pinking);

                    CheckNew_OLD_Patient(data.d[0].PFSEQ);
                }
            });
        }



        function GetBranchEdit(dropbranch) {
            $.ajax(
                       {
                           type: "POST",
                           url: "EditAppointments.aspx/GetBranchEdit",
                           data: '{"dropbranch":"' + dropbranch + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {
                               $("#dropbranch").append("<option value=" + data.d[0].ID + ">" + data.d[0].BRANCHNAME + " </option>");
                           }
                       });
        }



        function GetpatientsName(fileNo) {
            $.ajax(
                       {
                           type: "POST",
                           url: "EditAppointments.aspx/GetpatientsName",
                           data: '{"fileNo":"' + fileNo + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {

                               if (data.d.IDs == "1") {
                                   alert("This Patient Belong Branch " + data.d.BranchNameTop + " You Must Transfer To Put Appointment");
                                   $("#txt_FileNo").val('');
                                   $("#txt_PatientName").val('');
                               }
                               $("#txt_PatientName").val(data.d[0].name_en);
                               CheckNew_OLD_Patient(fileNo);
                           }
                       });
        }

        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }



        function CheckNew_OLD_Patient(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "EditAppointments.aspx/CheckNew_OLD_Patient",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        if (data.d[0].num == "0") {
                            $("#P_type").val("New");
                        } else {
                            $("#P_type").val("Old");

                        }

                    }
                });
        }


        function EditAppointment() {
               if ($('#form1').valid()) {
                $.ajax({
                        type: "POST",
                        url: "EditAppointments.aspx/EditAppointment",
                    data: '{"AppID":"' + GetParameterByName("Appt") + '","dt":"' + $("#txt_ApptDate").val() + '","FileNo":"' + $("#txt_FileNo").val() + '","Doctor":"' + $("#dropdoctor").val() + '","ApptStatus":"' + $("#select_ApptStatus").val() + '","ApptType":"' + $("#select_ApptType").val() + '","Duration":"' + $("#select_Duration").val() + '","RegNotes":"' + $("#txt_RegNotes").val() + '","ApptPurpose":"' + $("#select_ApptPurpose").val() + '","DocRequest":"' + $("#select_request").val() + '","CallStatus":"' + $("#select_Call_status").val() + '","Bleaching":"' + $("#select_Bleaching").val() + '","Implant":"' + $("#select_Implant").val() + '","PinkingGum":"' + $("#select_PinkingGum").val() + '","C_Resons":"' + $("#DropCancelRes").val() + '","BranchID":"' + $("#dropbranch").val() + '","P_type":"' + $("#P_type").val() + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            alert("Saved Sucessfully");
                            opener.GetAppointmentList();
                            opener.GetEmergencyList();
                            window.close();
                        }
                        
                     });
             } else {
                validator.focusInvalid();
            }
        }

        function QuickSearch() {
            window.open("QuickSearch.aspx", "AR", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }





    </script>


      <style>
        .Bleaching  {
            display: none;
        }
        .Implant {
            display: none;
        }

          .CancelRes {
               display: none;
          }

        .PinkingGum {
            display: none;
        }
         .control-label {
            color: black;
            font-weight: bold;
        }
    </style>

    <br />
    <input type="hidden" id="P_type" />
    <div class="row-fluid">
        <article class="span12">

            <!-- wrap div -->
            <div class="inner-spacer widget-content-padding" style="padding: 0px;">


                <div id="myTabContent" class="tab-content" style="margin-top: -11px;">

                    <div class="inner-spacer">
                        <fieldset>

                            <div class="well span6 dataTables_wrapper form-inline" style="background: antiquewhite; padding: 10px; height: 460px;">
                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label1" CssClass="control-label" Style="padding: 45px;" runat="server" Text="Branch "></asp:Label>
                                        <asp:DropDownList ID="dropbranch" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label2" CssClass="control-label" Style="padding: 46px;" runat="server" Text="File No "></asp:Label>
                                        <asp:TextBox ID="txt_FileNo" runat="server" autocomplete="off" ClientIDMode="Static" required="required" class="span2 allownumericwithoutdecimal" style="width: 95px;font-weight: bold;"></asp:TextBox>
                                        <asp:TextBox ID="txt_PatientName" runat="server"  ClientIDMode="Static"  class="span5" readonly="true" style="font-size: 15px;"></asp:TextBox>
                                        <img src="../img/amchart/btn.png" id="btn_Patients" onclick="QuickSearch();return false;" />
                                    
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                       <asp:Label ID="Label3" CssClass="control-label" Style="padding: 47px;" runat="server" Text="Doctor "></asp:Label>
                                       <asp:TextBox ID="TextBox1" runat="server" autocomplete="off" ClientIDMode="Static" class="span2 allownumericwithoutdecimal" style="width: 95px;font-weight: bold;"></asp:TextBox>
                                       <asp:DropDownList ID="dropdoctor" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label17" CssClass="control-label" Style="padding: 17px;" runat="server" Text="Doc. Requested "></asp:Label>
                                        <asp:DropDownList ID="select_request" ClientIDMode="Static" runat="server" CssClass="span5" Style="font-size: 15px;font-weight: bold;">
                                            <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                            <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                        </asp:DropDownList>
                                       
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label4" CssClass="control-label" Style="padding: 38px;" runat="server" Text="App Type "></asp:Label>
                                        <asp:DropDownList ID="select_ApptType" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;">
                                            <asp:ListItem Text="Appointment" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Emergency" Value="2"></asp:ListItem>
                                        </asp:DropDownList>

                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label5" CssClass="control-label" Style="padding: 41px;" runat="server" Text="Purpose "></asp:Label>
                                        <asp:DropDownList ID="select_ApptPurpose" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <!-- hidden dropdwon-->
                                <div class="control-group Bleaching">
                                    <div class="controls">
                                        <asp:Label ID="Label21" CssClass="control-label" runat="server" Style="color: red; padding: 42px" Text="Devices "></asp:Label>
                                        <asp:DropDownList ID="select_Bleaching" ClientIDMode="Static" runat="server" CssClass="span5">
                                        </asp:DropDownList>
                                    </div>
                                </div>

                                 <div class="control-group Implant">
                                    <div class="controls">
                                        <asp:Label ID="Label8" CssClass="control-label" runat="server" Style="color: red; padding: 42px" Text="Devices "></asp:Label>
                                         <asp:DropDownList ID="select_Implant" ClientIDMode="Static" runat="server" CssClass="span5">
                                        </asp:DropDownList>
                                    </div>
                                </div>

                                 <div class="control-group PinkingGum">
                                    <div class="controls">
                                        <asp:Label ID="Label19" CssClass="control-label" runat="server" Style="color: red; padding: 42px" Text="Devices "></asp:Label>
                                        <asp:DropDownList ID="select_PinkingGum" ClientIDMode="Static" runat="server" CssClass="span5">
                                        </asp:DropDownList>

                                    </div>
                                </div>
                                <!-- End hidden dropdwon-->



                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label6" CssClass="control-label" Style="padding: 39px;" runat="server" Text="App Date "></asp:Label>
                                        <input id="txt_ApptDate" readonly="readonly" required="required" name="txt_ApptDate" type="text" class="span5" style="font-weight: bold;" /><img src="../img/amchart/btn.png" id="btn_ApptDate" onclick="OpenApptDatePicker();" />
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label7" CssClass="control-label" runat="server" Style="padding: 41px;" Text="Duration "></asp:Label>
                                      
                                         <asp:DropDownList ID="select_Duration" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;">
                                             <asp:ListItem Text="15 Minutes" Value="15"></asp:ListItem>
                                             <asp:ListItem Text="30 Minutes" Value="30"></asp:ListItem>
                                             <asp:ListItem Text="45 Minutes" Value="45"></asp:ListItem>
                                             <asp:ListItem Text="60 Minutes (1:00 Hour)" Value="60"></asp:ListItem>
                                             <asp:ListItem Text="75 Minutes (1:15 Hour)" Value="75"></asp:ListItem>
                                             <asp:ListItem Text="90 Minutes (1:30 Hour)" Value="90"></asp:ListItem>
                                             <asp:ListItem Text="105 Minutes (1:45 Hour)" Value="105"></asp:ListItem>
                                             <asp:ListItem Text="120 Minutes (2:00 Hour)" Value="120"></asp:ListItem>
                                             <asp:ListItem Text="135 Minutes (2:15 Hour)" Value="135"></asp:ListItem>
                                             <asp:ListItem Text="150 Minutes (2:30 Hour)" Value="150"></asp:ListItem>
                                             <asp:ListItem Text="165 Minutes (2:45 Hour)" Value="165"></asp:ListItem>
                                             <asp:ListItem Text="180 Minutes (3:00 Hour)" Value="180"></asp:ListItem>
                                             <asp:ListItem Text="195 Minutes (3:15 Hour)" Value="195"></asp:ListItem>
                                             <asp:ListItem Text="210 Minutes (3:30 Hour)" Value="210"></asp:ListItem>
                                             <asp:ListItem Text="225 Minutes (3:45 Hour)" Value="225"></asp:ListItem>
                                             <asp:ListItem Text="240 Minutes (4:00 Hour)" Value="240"></asp:ListItem>
                                             <asp:ListItem Text="255 Minutes (4:15 Hour)" Value="255"></asp:ListItem>
                                             <asp:ListItem Text="270 Minutes (4:30 Hour)" Value="270"></asp:ListItem>
                                              <asp:ListItem Text="285 Minutes (4:45 Hour)" Value="285"></asp:ListItem>
                                             <asp:ListItem Text="300 Minutes (5:00 Hour)" Value="300"></asp:ListItem>
                                        </asp:DropDownList>

                                    
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label9" CssClass="control-label" runat="server" Style="padding: 48px;" Text="Status"></asp:Label>
                                        <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </div>

                                  <div class="control-group CancelRes">
                                    <div class="controls">
                                        <asp:Label ID="Label11" CssClass="control-label" runat="server" Style="color: red; padding: 20px" Text="Cancel Reasons "></asp:Label>
                                        <asp:DropDownList ID="DropCancelRes" required="required" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: white;background: #ff3b00; font-size: 18px; margin-left: 0px;font-weight: bold;">
                                        </asp:DropDownList>

                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label10" CssClass="control-label" runat="server" Style="padding: 27px;" Text="Arrived Time"></asp:Label>
                                        <input id="txt_ArrivedTime" autocomplete="off" type="text" class="span5" name="txt_ArrivedTime" style="font-weight: bold;" />
                                    </div>
                                </div>








                            </div>


                            <div class="well span6 dataTables_wrapper form-inline" style="background: antiquewhite; padding: 10px; height: 460px;">


                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label60" CssClass="control-label" runat="server" Text="Call Status"></asp:Label>
                                        <br />
                                        <asp:DropDownList ID="select_Call_status" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #0e0e0e;background: aquamarine; font-size: 15px; margin-left: 0px;font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label111" CssClass="control-label" runat="server" Text="Regist Notes"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txt_RegNotes" ClientIDMode="Static" TextMode="MultiLine" rows="4" runat="server" style="font-weight: bold;"></asp:TextBox>
                                        
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label13" CssClass="control-label" runat="server" Text="Create By"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtcreatedby" ClientIDMode="Static" ReadOnly="true" runat="server" CssClass="span5" Style="margin-left: 0px;font-weight: bold;"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label14" CssClass="control-label" runat="server" Text="Create Date"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtcreatedate" ClientIDMode="Static" ReadOnly="true" runat="server" CssClass="span5" Style="margin-left: 0px;font-weight: bold;"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label15" CssClass="control-label" runat="server" Text="Update By"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txt_UpdatedBy" ClientIDMode="Static" ReadOnly="true" runat="server" CssClass="span5" Style="margin-left: 0px;font-weight: bold;"></asp:TextBox>

                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label16" CssClass="control-label" runat="server" Text="Update Date"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txt_UpdateDate" ClientIDMode="Static" ReadOnly="true" runat="server" CssClass="span5" Style="margin-left: 0px;font-weight: bold;"></asp:TextBox>
                                    </div>
                                </div>
                            </div>

                        </fieldset>


                    </div>




                </div>

            </div>
        </article>
    </div>


    <asp:panel id="Panel1" runat="server" cssclass="form-actions" style="background: white;">
        <asp:Button ToolTip="4" OnClientClick="EditAppointment();return false;" ID="btn_Insert" runat="server" ClientIDMode="Static" Text="Save"
            CssClass="btn medium btn-danger" />
        <asp:Button OnClientClick="CancelScreen();return false;" ID="Button1" runat="server" ClientIDMode="Static" Text="Close" CssClass="btn medium btn-inverse" />
    </asp:panel>
</asp:Content>
