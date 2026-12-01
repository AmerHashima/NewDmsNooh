<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="QuickAppt.aspx.cs" Inherits="NEWDMS.Appointment.QuickAppt" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <style>
        .Bleaching  {
            display: none;
        }
        .Implant {
            display: none;
        }

        .PinkingGum {
            display: none;
        }
    </style>
    <script type="text/javascript">
        var lang;
        $(function () {
            $("#txt_ArrivedTime").datetimepicker();

        });
        var validator;

        $(document).ready(function () {

            GetpatientsName();

            $("#btn_Insert").click(function () {
                $("#btn_Insert").hide();
            });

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
                    $("#select_ApptStatus")[0].selectedIndex = 3;
                    $("#txt_ArrivedTime").val(getcurrdateFprmate() + " " + hour + ":00");
                } else {
                    $("#select_ApptStatus").removeAttr("disabled");
                    $("#select_Duration").removeAttr("disabled");
                    $("#select_ApptStatus")[0].selectedIndex = 0;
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
                    $('#dropdoctor').val( $('#TextBox1').val());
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
            window.open("ApptDatePicker.aspx?docID=" + $("#dropdoctor").val() + "&BrID=" + $("#select_Branch").val(), "C", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=700, width=500");
        }


        function addDatePicker(dt) {
            $("#txt_ApptDate").val(dt);
        }


        function GetpatientsName(fileNo) {
            $.ajax(
                       {
                           type: "POST",
                           url: "QuickAppt.aspx/GetpatientsName",
                           data: '{"fileNo":"' + GetParameterByName("FileNo") + '"}',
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
                               $("#txt_FileNo").val(data.d[0].fileNo);
                               $("#dropdoctor").val(GetParameterByName("DocID"));
                               $("#TextBox1").val(GetParameterByName("DocID"));
                           }
                       });
        }



        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }






        function Save() {
            if ($('#form1').valid()) {
                $.ajax(
                    {
                        type: "POST",
                        url: "QuickAppt.aspx/InsertAppointment",
                        data: '{"dt":"' + $("#txt_ApptDate").val() + '","FileNo":"' + $("#txt_FileNo").val() + '","Doctor":"' + $("#dropdoctor").val() + '","ApptStatus":"' + $("#select_ApptStatus").val() + '","ApptType":"' + $("#select_ApptType").val() + '","Duration":"' + $("#select_Duration").val() + '","Branch":"' + $("#select_Branch").val() + '","RegNotes":"' + $("#txt_RegNotes").val() + '","createdby":"' + $("#txtcreatedby").val() + '","DCreatedate":"' + $("#txtcreatedate").val() + '","ApptPurpose":"' + $("#select_ApptPurpose").val() + '","DocRequest":"' + $("#select_request").val() + '","CallStatus":"' + $("#select_Call_status").val() + '","Bleaching":"' + $("#select_Bleaching").val() + '","Implant":"' + $("#select_Implant").val() + '","PinkingGum":"' + $("#select_PinkingGum").val() + '"}',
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
        .control-label {
            color: black;
            font-weight: bold;
        }
    </style>

    <br />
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
                                        <asp:DropDownList ID="select_Branch" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;" AutoPostBack="True" OnSelectedIndexChanged="dropChangeDocBranch_SelectedIndexChanged"></asp:DropDownList>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label2" CssClass="control-label" Style="padding: 46px;" runat="server" Text="File No "></asp:Label>
                                       <asp:TextBox ID="txt_FileNo" runat="server" autocomplete="off" autofocus="" ClientIDMode="Static" required="required" class="span2 allownumericwithoutdecimal" style="width: 95px;font-weight: bold;"></asp:TextBox>
                                         <asp:TextBox ID="txt_PatientName" runat="server"  ClientIDMode="Static"  class="span5" readonly="true"></asp:TextBox>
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
                                        <select id="select_Duration" class="span5" style="font-weight: bold;">
                                            <option value="15">15
                                                        <asp:Label ID="Label40" CssClass="control-label" runat="server" Text="Minutes "></asp:Label></option>
                                            <option value="30" selected="selected">30
                                                        <asp:Label ID="Label24" CssClass="control-label" runat="server" Text="Minutes "></asp:Label></option>
                                            <option value="45">45
                                                        <asp:Label ID="Label25" CssClass="control-label" runat="server" Text="Minutes "></asp:Label></option>
                                            <option value="60">60
                                                        <asp:Label ID="Label26" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (1:00
                                                        <asp:Label ID="Label35" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="75">75
                                                        <asp:Label ID="Label27" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (1:15
                                                        <asp:Label ID="Label36" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="90">90
                                                        <asp:Label ID="Label28" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (1:30
                                                        <asp:Label ID="Label37" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="105">105
                                                        <asp:Label ID="Label29" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (1:45
                                                        <asp:Label ID="Label38" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="120">120
                                                        <asp:Label ID="Label30" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (2:00
                                                        <asp:Label ID="Label39" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="135">135
                                                        <asp:Label ID="Label31" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (2:15
                                                        <asp:Label ID="Label41" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="150">150
                                                        <asp:Label ID="Label32" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (2:30
                                                        <asp:Label ID="Label42" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="165">165
                                                        <asp:Label ID="Label33" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (2:45
                                                        <asp:Label ID="Label43" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="180">180
                                                        <asp:Label ID="Label34" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (3:00
                                                        <asp:Label ID="Label44" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="195">195
                                                        <asp:Label ID="Label11" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (3:15
                                                        <asp:Label ID="Label12" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="210">210
                                                        <asp:Label ID="Label18" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (3:30
                                                        <asp:Label ID="Label47" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="225">225
                                                        <asp:Label ID="Label48" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (3:45
                                                        <asp:Label ID="Label49" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="240">240
                                                        <asp:Label ID="Label50" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (4:00
                                                        <asp:Label ID="Label51" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="255">255
                                                        <asp:Label ID="Label52" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (4:15
                                                        <asp:Label ID="Label53" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="270">270
                                                        <asp:Label ID="Label54" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (4:30
                                                        <asp:Label ID="Label55" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="285">285
                                                        <asp:Label ID="Label56" CssClass="control-label" runat="server" Text="Minutes "></asp:Label>
                                                (4:45
                                                        <asp:Label ID="Label57" CssClass="control-label" runat="server" Text="Hour "></asp:Label>)</option>
                                            <option value="300">300
                                                        <asp:Label ID="Label58" CssClass="control-label" runat="server" Text="Minutes"></asp:Label>
                                                (5:00
                                                        <asp:Label ID="Label59" CssClass="control-label" runat="server" Text="Hour"></asp:Label>)</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label9" CssClass="control-label" runat="server" Style="padding: 48px;" Text="Status"></asp:Label>
                                        <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" runat="server" CssClass="span5" Style="color: #ff3535; font-size: 15px;font-weight: bold;"></asp:DropDownList>
                                    </div>
                                </div>

                                <div class="control-group">
                                    <div class="controls">
                                        <asp:Label ID="Label10" CssClass="control-label" runat="server" Style="padding: 27px;" Text="Arrived Time"></asp:Label>
                                        <input id="txt_ArrivedTime" type="text" class="span5" name="txt_ArrivedTime" style="font-weight: bold;" />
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


    <asp:Panel ID="Panel1" runat="server" CssClass="form-actions" Style="background: white;">

        <asp:Button ToolTip="4" OnClientClick="return Save();" ID="btn_Insert" runat="server" ClientIDMode="Static" Text="Save"
            CssClass="btn medium btn-danger" />
       <asp:Button OnClientClick="CancelScreen();return false;" ID="Button1" runat="server" ClientIDMode="Static" Text="Close" CssClass="btn medium btn-inverse" />
    </asp:Panel>
</asp:Content>
