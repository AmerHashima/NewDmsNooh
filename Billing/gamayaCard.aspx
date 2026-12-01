<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="gamayaCard.aspx.cs" Inherits="NEWDMS.Billing.gamayaCard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <script>

        function PatientsAdvancePopup() {
            window.open("../Appointment/QuickSearch.aspx", "AM", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }

        $(document).ready(function () {
            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    return false;
                }
            });

            $("#Save").attr("disabled", true);
            $("#Update").attr("disabled", true);
            $("#RECHARGES").attr("disabled", true);

        });

        function GetpatientsName(fileNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "gamayaCard.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#txt_PatientName").val(data.d[0].name_en);
                        $("#txt_PatientNameAr").val(data.d[0].name_ar);
                        $("#mobile").val(data.d[0].mobile);
                        $("#civil").val(data.d[0].civil);
                        $("#Save").attr("disabled", false);
                        $("#CardValue").attr("ReadOnly", false);
                        gamayabypatient(fileNo);

                    }
                });
        }


        function InsertgamayaCard() {
            if ($("#CardValue").val() != "") {
                $.ajax(
                    {
                        type: "POST",
                        url: "gamayaCard.aspx/InsertgamayaCard",
                        data: '{"FileNo":"' + $("#txt_FileNo").val() + '","CardValue":"' + $("#CardValue").val() + '","CardNumber":"' + $("#CardNumber").val() + '","branchID":"' + GetParameterByName('branchID') + '","FileNoR1":"' + $("#txtFileNoR1").val() + '","FileNoR2":"' + $("#txtFileNoR2").val() + '","FileNoR3":"' + $("#txtFileNoR3").val() + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            alert("Saved Sucessfully");
                            gamayabypatient($("#txt_FileNo").val());
                            $("#CardValue").attr("ReadOnly", true);
                            $("#Save").attr("disabled", true);
                            $("#Update").attr("disabled", false);
                            opener.GetpatientsName(GetParameterByName('FileNo'));
                            window.close();

                        }
                    });
            } else {
                alert("You Must put Account Value ?");
            }


        }

        function UpdatetgamayaCard() {
            
                $.ajax(
                    {
                        type: "POST",
                        url: "gamayaCard.aspx/UpdatetgamayaCard",
                        data: '{"FileNo":"' + $("#txt_FileNo").val() + '","CardNumber":"' + $("#CardNumber").val() + '","FileNoR1":"' + $("#txtFileNoR1").val() + '","FileNoR2":"' + $("#txtFileNoR2").val() + '","FileNoR3":"' + $("#txtFileNoR3").val() + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            alert("Update Sucessfully");
                            gamayabypatient($("#txt_FileNo").val());
                            $("#CardValue").attr("ReadOnly", true);
                            $("#Save").attr("disabled", true);
                            opener.GetpatientsName(GetParameterByName('FileNo'));
                            window.close();

                        }
                    });
           
        }

        function gamayabypatient(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "gamayaCard.aspx/gamayabypatient",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        if (data.d == "") {
                            $("#CardValue").val("");
                            $("#txtcreatedate").val("");
                            $("#CardNumber").val("");
                            $("#RECHARGES").attr("disabled", true);
                            $("#Update").attr("disabled", true);
                        } else {
                            $("#CardValue").val(data.d[0].CARD_VALUE);
                            $("#txtcreatedate").val(data.d[0].CREATE_DATE);
                            $("#CardNumber").val(data.d[0].CARD_NUMBER);
                            $("#txtFileNoR1").val(data.d[0].FILENO_R1);
                            $("#txtFileNoR2").val(data.d[0].FILENO_R2);
                            $("#txtFileNoR3").val(data.d[0].FILENO_R3);
                            $("#Save").attr("disabled", true);
                            $("#CardValue").attr("ReadOnly", true);
                            $("#RECHARGES").attr("disabled", false);
                            $("#Update").attr("disabled", false);

                        }

                    }
                });
        }


        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }


        function CancelScreen() {
            window.close();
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
                <div id="tabs">
                    <ul id="myTab" class="nav nav-tabs default-tabs" style="margin-left: 0px; margin-right: 0px;">
                        <li class="active">

                            <a href="#tabs-1" data-toggle="tab">
                                <asp:Label ID="Label28" runat="server" Text="بطاقة وياكم العائلية" Style="font-weight: bold; color: #ff4900; font-size: 15px;"></asp:Label>
                            </a>

                        </li>

                    </ul>

                    <div id="myTabContent" class="tab-content" style="margin-top: -20px;">

                        <div class="tab-pane fade in active" id="tabs-1">

                            <div class="inner-spacer">
                                <fieldset>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #b1b1ff; padding: 10px; height: 250px;">
                                        <table width="100%">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label14" class="control-label" runat="server" Text="File No"></asp:Label>
                                                </td>
                                                <td>
                                                    <div class="input-append">
                                                        <asp:TextBox ID="txt_FileNo" ClientIDMode="Static" autocomplete="off" runat="server" class="span10 txtfileno"></asp:TextBox>
                                                        <span class="PatientsCashierPopup"><span class="add-on"><i class="cus-magnifier" onclick="PatientsAdvancePopup();"></i></span></span>
                                                    </div>
                                                </td>
                                            </tr>


                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label3" class="control-label" runat="server" Text="Arabic Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txt_PatientNameAr" autofocus="" runat="server" ReadOnly="true" autocomplete="off" ClientIDMode="Static" Style="direction: rtl; font-size: 15px;" required="required" class="span8"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label2" class="control-label" runat="server" Text="English Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txt_PatientName" runat="server" autocomplete="off" ReadOnly="true" ClientIDMode="Static" Style="font-size: 15px;" required="required" class="span8"></asp:TextBox></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label1" class="control-label" runat="server" Text="Civil ID"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="civil" autocomplete="off" ReadOnly="true" MaxLength="12" runat="server" ClientIDMode="Static" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>



                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label24" class="control-label" runat="server" Text="Create Date"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtcreatedate" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label4" class="control-label" runat="server" Text="Card Value"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="CardValue" autocomplete="off" ReadOnly="true" ClientIDMode="Static" runat="server"></asp:TextBox>
                                                    <font style="color: red">K.D</font>
                                                </td>

                                            </tr>



                                        </table>

                                    </div>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #b1b1ff; padding: 10px; height: 250px;">
                                        <table width="100%">
                                            <tr>

                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label7" class="control-label" runat="server" Text="Mobile 1"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="mobile" Style="height: 35px;" ReadOnly="true" autocomplete="off" ClientIDMode="Static" required="required" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>

                                                </td>

                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label8" class="control-label" runat="server" Text="File No Relate one"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtFileNoR1" value="0" autocomplete="off" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>


                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label5" class="control-label" runat="server" Text="File No Relate Two"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtFileNoR2" value="0" autocomplete="off" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label6" class="control-label" runat="server" Text="File No Relate Three"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtFileNoR3" value="0" autocomplete="off" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label9" class="control-label" runat="server" Text="Card Number"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="CardNumber" autocomplete="off" ClientIDMode="Static" runat="server" class="span8"></asp:TextBox>
                                                </td>
                                            </tr>


                                        </table>


                                    </div>

                                </fieldset>


                            </div>
                        </div>



                    </div>
                </div>
            </div>
        </article>
    </div>


    <asp:Panel ID="FunPan" runat="server" CssClass="form-actions" Style="background: white;">



        <asp:Button OnClientClick="InsertgamayaCard();return false;" ID="Save" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" />
        <asp:Button OnClientClick="popRECHARGEScashier();return false;" ID="RECHARGES" ClientIDMode="Static" runat="server" Text="RECHARGES" class="btn medium btn-success" />
        <asp:Button OnClientClick="UpdatetgamayaCard();return false;" ID="Update" ClientIDMode="Static" runat="server" Text="Update" class="btn medium btn-primary" />
        <asp:Button OnClientClick="CancelScreen();return false;" ID="Button1" runat="server" ClientIDMode="Static" Text="Close" CssClass="btn medium btn-inverse" />

        

        <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
    </asp:Panel>
</asp:Content>
