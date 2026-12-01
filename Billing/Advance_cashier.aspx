<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Advance_cashier.aspx.cs" Inherits="NEWDMS.Billing.Advance_cashier" %>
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
            $("#RECHARGES").attr("disabled", true);
            $("#Reset").attr("disabled", true);
            $("#Transfer").attr("disabled", true);

            GetpatientsNameURL();

        });


        function GetpatientsNameURL() {
            CheckAdvanceExisit(GetParameterByName('FileNo'));
            $.ajax(
                {
                    type: "POST",
                    url: "Advance_cashier.aspx/GetpatientsName",
                    data: '{"fileNo":"' + GetParameterByName('FileNo') + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        //if (data.d.IDs == "1") {
                        //    alert("This Patient Belong Branch " + data.d.BranchNameTop);
                        //    $("#txt_FileNo").val('');
                        //    $("#txt_PatientName").val("");
                        //    $("#txt_PatientNameAr").val("");
                        //    $("#mobile").val("");
                        //    $("#civil").val("");
                        //    $("#AccountValue").val("");
                        //    $("#AccountConsumed").val("");
                        //    $("#AccountBalance").val("");
                        //    $("#txtcreatedate").val("");
                        //}
                        $("#txt_FileNo").val(GetParameterByName('FileNo'));
                        $("#txt_PatientName").val(data.d[0].name_en);
                        $("#txt_PatientNameAr").val(data.d[0].name_ar);
                        $("#mobile").val(data.d[0].mobile);
                        $("#civil").val(data.d[0].civil);

                    }
                });
        }



        function GetpatientsName(fileNo) {
            CheckAdvanceExisit(fileNo);
            $.ajax(
                {
                    type: "POST",
                    url: "Advance_cashier.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        if (data.d.IDs == "1") {
                            alert("This Patient Belong Branch " + data.d.BranchNameTop);
                            $("#txt_FileNo").val('');
                            $("#txt_PatientName").val("");
                            $("#txt_PatientNameAr").val("");
                            $("#mobile").val("");
                            $("#civil").val("");
                            $("#AccountValue").val("");
                            $("#AccountConsumed").val("");
                            $("#AccountBalance").val("");
                            $("#txtcreatedate").val("");
                        }

                        $("#txt_PatientName").val(data.d[0].name_en);
                        $("#txt_PatientNameAr").val(data.d[0].name_ar);
                        $("#mobile").val(data.d[0].mobile);
                        $("#civil").val(data.d[0].civil);
                        
                    }
                });
        }


        function CheckAdvanceExisit(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "Advance_cashier.aspx/CheckAdvanceExisit",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        if (data.d[0].num == "0") {
                            alert('This Patient not Has Account - Create one For / ' + fileNo);
                            $("#AccountValue").attr("ReadOnly", false);
                            $("#Save").attr("disabled", false);
                            $("#RECHARGES").attr("disabled", true);
                            $("#Reset").attr("disabled", true);
                            $("#Transfer").attr("disabled", true);
                            $("#AccountValue").val("");
                            $("#AccountConsumed").val("");
                            $("#AccountBalance").val("");
                            $("#txtcreatedate").val("");
                        } else {
                            alert('This Patient Has Account');
                            Advancebypatient(fileNo);
                            $("#AccountValue").attr("ReadOnly", true);
                            $("#Save").attr("disabled", true);
                          //  $("#RECHARGES").attr("disabled", false);
                          //  $("#Reset").attr("disabled", false);
                          // $("#Transfer").attr("disabled", false);
                            

                        }

                    }
                });
        }

        function Advancebypatient(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "Advance_cashier.aspx/Advancebypatient",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#AccountValue").val(data.d[0].ACCOUNT_BASE);
                        $("#AccountConsumed").val(data.d[0].ACCOUNT_CONSUMED);
                        $("#AccountBalance").val(data.d[0].ACCOUNT_BALANCE);
                        $("#txtcreatedate").val(data.d[0].ACCOUNT_CREATION_DATE);

                        if (data.d[0].PAID_DONE == "N") {
                            $("#RECHARGES").attr("disabled", true);
                            $("#ActiveNote").html("Account still not activated yet");
                        } else {
                            $("#RECHARGES").attr("disabled", false);
                            $("#ActiveNote").html("Account active");
                        }

                    }
                });
        }



        function InsertAdvancecashier() {
            if ($("#AccountValue").val() != "") {
                $.ajax(
                    {
                        type: "POST",
                        url: "Advance_cashier.aspx/InsertAdvancecashier",
                        data: '{"FileNo":"' + $("#txt_FileNo").val() + '","AccountValue":"' + $("#AccountValue").val() + '","branchID":"' + GetParameterByName('branchID')+'"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            alert("Saved Sucessfully");
                            Advancebypatient($("#txt_FileNo").val());
                            $("#AccountValue").attr("ReadOnly", true);
                            $("#Save").attr("disabled", true);

                            opener.GetpatientsName(GetParameterByName('FileNo'));
                            window.close();
                            
                        }
                    });
            } else {
                alert("You Must put Account Value ?");
            }

           
        }



        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }


        function CancelScreen() {
            window.close();
        }




        function popRECHARGEScashier() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("Recharges_cashire.aspx?Balance=" + $("#AccountBalance").val() + "&FileNo=" + $("#txt_FileNo").val() + "&branchID=" + GetParameterByName('branchID'), "RAA", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=370, top=' + tops + ', left=' + left);
            
        }


        function AdvanceInfo() {
            window.open("../../ReportViewer.aspx?type=AdvanceInfo&fno=" + $('#txt_FileNo').val() + "&Branch=-1"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

    </script>


    <style>
        .control-label {
          color:#005aff;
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
                                <asp:Label ID="Label28" runat="server" Text="Advance Account" Style="font-weight: bold; color: #ff4900; font-size: 15px;"></asp:Label>
                                &nbsp;&nbsp;&nbsp( <span id="ActiveNote" style="color:green;font-weight:bold"></span> )
                            </a>
                            
                        </li>
                        
                    </ul>
                    
                    <div id="myTabContent" class="tab-content" style="margin-top: -20px;">

                        <div class="tab-pane fade in active" id="tabs-1">

                            <div class="inner-spacer">
                                <fieldset>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #e1e1e1; padding: 10px; height: 250px;">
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
                                                    <asp:TextBox ID="civil" autocomplete="off" ReadOnly="true" MaxLength="12" runat="server"  ClientIDMode="Static" class="span8 allownumericwithoutdecimal"></asp:TextBox>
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
                                                    <asp:Label ID="Label4" class="control-label" runat="server" Text="Account Value"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="AccountValue" autocomplete="off" ReadOnly="true" ClientIDMode="Static" runat="server"></asp:TextBox>
                                                    <font style="color: red">K.D</font>
                                                </td>
                                                    
                                            </tr>

                                           

                                        </table>

                                    </div>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #e1e1e1; padding: 10px; height: 250px;">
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
                                                        <asp:Label ID="Label8" class="control-label" runat="server" Text="Mobile 2"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtmob2" autocomplete="off" ReadOnly="true" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>
                                           

                                             <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label5" class="control-label" runat="server" Text="Account Consumed"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="AccountConsumed" autocomplete="off" ReadOnly="true" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>

                                             <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label6" class="control-label" runat="server" Text="Account Balance"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="AccountBalance" autocomplete="off" ReadOnly="true" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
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

      
       
        <asp:Button  OnClientClick="InsertAdvancecashier();return false;"  ID="Save" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" />  
        <asp:Button  OnClientClick="popRECHARGEScashier();return false;"  ID="RECHARGES" ClientIDMode="Static" runat="server" Text="RECHARGES" class="btn medium btn-success" />
        <%--<asp:Button  OnClientClick="EditPatien();return false;"  ID="Reset" ClientIDMode="Static" runat="server" Text="Reset" class="btn medium btn-danger" />
        <asp:Button  OnClientClick="EditPatien();return false;" ID="Transfer" ClientIDMode="Static" runat="server" Text="Transfer" class="btn medium btn-warning" />--%>
        <asp:Button  OnClientClick="CancelScreen();return false;" ID="Button1" runat="server" ClientIDMode="Static" Text="Close" CssClass="btn medium btn-inverse" />
         <img src="../img/adv_info.png" onclick="AdvanceInfo();return false;"  />


        <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
    </asp:Panel>

</asp:Content>
