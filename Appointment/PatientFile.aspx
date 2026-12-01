<%@ Page Title="Patient File" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PatientFile.aspx.cs" Inherits="NEWDMS.Appointment.PatientFile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

        $(document).ready(function () {

            $(".freepatient").hide();

            $("#dropempmarket").attr("disabled", true);


            $('#txtmob1').change(function () {
                //   $('#dropsource').val("");
                $("#dropempmarket").attr("disabled", true);
            });

            $('#dropsource').change(function () {

                if ($('#dropsource').val() == 9) {
                    CheckMobileExist();


                }

            });


            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) {
                    e.preventDefault();
                    var nextIndex = $('input:text').index(this) + 1;

                    if (nextIndex < n) {
                        $('input:text')[nextIndex].focus();
                    }
                    else {
                        $('input:text')[nextIndex - 1].blur();
                    }
                }
            });

            // document.getElementById("chkFreeOpenFile").disabled = true;

            //  $("#btn_edit").hide();


            $('#txtfileno').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetPatientNameByFileNo();
                    return false;
                }
            });

            //$('#txtcivilid').bind("keydown", function (e) {
            //    if (e.which == 13) {
            //        e.preventDefault();
            //        GetPatientNameByCivilID();
            //        $("#btn_edit").show();
            //        $("#SaveMajorities").hide();
            //        return false;
            //    }
            //});



            $("#datemasked").attr("readonly", true);


            document.getElementById('txtcivilid').addEventListener('change', function () {

                var yy = this.value.substr(1, 2);
                var mm = this.value.substr(3, 2);
                var dd = this.value.substr(5, 2);
                var yys = $("#txtcivilid").val().slice(0, 1);
                if (yys == 2) {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/19" + yy;
                } else {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/20" + yy;
                }

                if ($("#txtcivilid").val() == "0" || $("#txtcivilid").val() == "00" || $("#txtcivilid").val() == "000" || $("#txtcivilid").val() == "0000" || $("#txtcivilid").val() == "00000") {
                    document.getElementById('datemasked').value = "";
                }


            });

            document.getElementById('txtcivilid').addEventListener('keyup', function () {
                var yy = this.value.substr(1, 2);
                var mm = this.value.substr(3, 2);
                var dd = this.value.substr(5, 2);
                var yys = $("#txtcivilid").val().slice(0, 1);
                if (yys == 2) {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/19" + yy;
                } else {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/20" + yy;
                }

                if ($("#txtcivilid").val() == "0" || $("#txtcivilid").val() == "00" || $("#txtcivilid").val() == "000" || $("#txtcivilid").val() == "0000" || $("#txtcivilid").val() == "00000") {
                    document.getElementById('datemasked').value = "";
                }

            });





            $("#chkFreeOpenFile").click(function () {
                if ($("#chkFreeOpenFile").val() == "N") {
                    $("#chkFreeOpenFile").val("Y");
                } else {
                    $("#chkFreeOpenFile").val("N");
                }
            });





        });
        /////End document


        //$(document).on("keypress", "form", function (event) {
        //    return event.keyCode != 13;
        //});


        function QuickSearch() {
            window.open("QuickSearch.aspx", "AR", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
            $("#btn_edit").show();
            $("#SaveMajorities").hide();
        }


        function OpenFreePatient() {
            window.open("FreeOpenFile.aspx", "U", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=300, width=450");
        }


        function CheckOpenFree() {

            $("#Imgfreepatient").hide();
            $(".freepatient").show();
            document.getElementById("chkFreeOpenFile").disabled = false;
        }


        function CancelScreen() {
            window.close();
        }

        function ChangePatient(fileNo) {
            $("#txtfileno").val(fileNo);
        }

        function SearchOpen() {
            $(".txtfileno").focus();
            $(".txtfileno").val("");

            $(".txtfileno").attr("readonly", false);

            $("#btn_edit").show();
            $("#SaveMajorities").hide();

            if ($("#txtcivilid").val() != "") {
                GetPatientNameByCivilID();
            } else {
                GetPatientNameByMobile();
            }



        }



        function CheckMobileExist() {
            $.ajax({
                type: "POST",
                url: "PatientFile.aspx/CheckMobileExist",
                data: '{"mobile":"' + $("#txtmob1").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d != "1") {
                        alert("You Can Not Select Telemarketing because this Patient Mobile Num Not Exists");
                        $("#dropempmarket").attr("disabled", true);
                        $('#dropsource').val("");
                    } else if (data.d == "1") {
                        CheckMobileExist2();
                        $("#dropempmarket").attr("disabled", false);

                    }

                }
            });
        }



        function CheckMobileExist2() {
            $.ajax(
                {
                    type: "POST",
                    url: "PatientFile.aspx/CheckMobileExistgetEmp",
                    data: '{"mobile":"' + $("#txtmob1").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#dropempmarket").append("<option value=" + data.d[0].empId + ">" + data.d[0].EMPNAME + " </option>");
                    }
                });
        }

        function GetBranchEdit(dropbranch) {
            $.ajax(
                {
                    type: "POST",
                    url: "PatientFile.aspx/GetBranchEdit",
                    data: '{"dropbranch":"' + dropbranch + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#dropbranch").append("<option value=" + data.d[0].ID + ">" + data.d[0].BRANCHNAME + " </option>");
                    }
                });
        }


        function GetPatientNameByFileNo() {
            $.ajax({
                type: "POST",
                url: "PatientFile.aspx/GetPatientNameByFileNo",
                data: '{"fileNo":"' + $(".txtfileno").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#HDDID").val(data.d[0].ID);
                    $(".txtfileno").val(data.d[0].fileNo);
                    $("#en_name").val(data.d[0].name_en);
                    $("#ar_name").val(data.d[0].name_ar);
                    $("#txtcivilid").val(data.d[0].civilid);
                    $("#datemasked").val(data.d[0].datemasked);
                    $("#txtmob1").val(data.d[0].txtmob1);
                    $("#txtmob2").val(data.d[0].txtmob2);
                    $("#DropNationality").val(data.d[0].dropnationality);
                    $("#OpenFileWay").val(data.d[0].OpenFileWay);
                    $("#DropBloodType").val(data.d[0].DropBloodType);
                    $("#dropbranch").empty();
                    GetBranchEdit(data.d[0].dropbranch);

                    $("#dropdoctor").val(data.d[0].dropdoctor);
                    $("#dropState").val(data.d[0].dropState);

                    $("#dropArea").val(data.d[0].dropArea);
                    $("#txtnote").val(data.d[0].txtnote);
                    $("#txtfilenodate").val(data.d[0].txtfilenodate);
                    $("#dropsource").val(data.d[0].dropsource);
                    $("#dropgender").val(data.d[0].Gender);
                    $("#dropmaritalstatus").val(data.d[0].dropmaritalstatus);
                    $("#dropempmarket option:selected").append(data.d[0].dropempmarket);
                    $("#dropempmarket option:selected").val(data.d[0].dropempmarketID);
                    $("#txtcreatedby").val(data.d[0].txtcreatedby);
                    $("#txtcreatedate").val(data.d[0].txtcreatedate);

                    $("#txtupdateby").val(data.d[0].txtupdateby);
                    $("#txtupdatedate").val(data.d[0].txtupdatedate);

                    $("#chkFreeOpenFile").val(data.d[0].FreeOP);

                    if (data.d[0].FreeOP == "Y") {
                        $("#Imgfreepatient").hide();
                        $(".freepatient").show();
                        $("#chkFreeOpenFile").prop('checked', true);
                        document.getElementById("chkFreeOpenFile").disabled = true;

                    } else {
                        $("#chkFreeOpenFile").val(data.d[0].FreeOP);
                    }

                    $("#R1s").val(data.d[0].HOSPITALIN);
                    $("#R2s").val(data.d[0].IS_HEARTDISEASE);
                    $("#R3s").val(data.d[0].IS_KIDNEYPROBLEM);
                    $("#R4s").val(data.d[0].IS_LIVERPROBLEM);
                    $("#R5s").val(data.d[0].IS_LUNGPROBLEMS);
                    $("#R6s").val(data.d[0].ISASTHAMA);
                    $("#R7s").val(data.d[0].ALLERGICMEDICNE);
                    $("#R8s").val(data.d[0].ISDIABTIC);
                    $("#R9s").val(data.d[0].IS_PROLONGEDBLEEDING);
                    $("#R10s").val(data.d[0].BLOODDISEASE);
                    $("#R11s").val(data.d[0].IS_HIGH_BLOODPRESSURE);
                    $("#R12s").val(data.d[0].IS_HIGH_BLOODPRESSUREMEDCINE);
                    $("#R13s").val(data.d[0].IS_PREGNANT);
                    $("#DropDownOrtho").val(data.d[0].Ortho);
                }
            });
        }

        function GetPatientNameByMobile() {
            $.ajax({
                type: "POST",
                url: "PatientFile.aspx/GetPatientNameByMobile",
                data: '{"mob1":"' + $("#txtmob1").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#HDDID").val(data.d[0].ID);
                    $(".txtfileno").val(data.d[0].fileNo);
                    $("#en_name").val(data.d[0].name_en);
                    $("#ar_name").val(data.d[0].name_ar);
                    $("#txtcivilid").val(data.d[0].civilid);
                    $("#datemasked").val(data.d[0].datemasked);
                    $("#txtmob1").val(data.d[0].txtmob1);
                    $("#txtmob2").val(data.d[0].txtmob2);
                    $("#DropNationality").val(data.d[0].dropnationality);
                    $("#OpenFileWay").val(data.d[0].OpenFileWay);
                    $("#DropBloodType").val(data.d[0].DropBloodType);
                    $("#dropbranch").empty();
                    GetBranchEdit(data.d[0].dropbranch);

                    $("#dropdoctor").val(data.d[0].dropdoctor);
                    $("#dropState").val(data.d[0].dropState);
                    $("#dropArea").val(data.d[0].dropArea);

                    $("#txtnote").val(data.d[0].txtnote);
                    $("#txtfilenodate").val(data.d[0].txtfilenodate);
                    $("#dropsource").val(data.d[0].dropsource);
                    $("#dropgender").val(data.d[0].Gender);
                    $("#dropmaritalstatus").val(data.d[0].dropmaritalstatus);
                    $("#dropempmarket option:selected").append(data.d[0].dropempmarket);
                    $("#dropempmarket option:selected").val(data.d[0].dropempmarketID);
                    $("#txtcreatedby").val(data.d[0].txtcreatedby);
                    $("#txtcreatedate").val(data.d[0].txtcreatedate);

                    $("#txtupdateby").val(data.d[0].txtupdateby);
                    $("#txtupdatedate").val(data.d[0].txtupdatedate);

                    $("#chkFreeOpenFile").val(data.d[0].FreeOP);

                    if (data.d[0].FreeOP == "Y") {
                        $("#Imgfreepatient").hide();
                        $(".freepatient").show();
                        $("#chkFreeOpenFile").prop('checked', true);
                        document.getElementById("chkFreeOpenFile").disabled = true;
                    } else {
                        $("#chkFreeOpenFile").val(data.d[0].FreeOP);
                    }

                    $("#R1s").val(data.d[0].HOSPITALIN);
                    $("#R2s").val(data.d[0].IS_HEARTDISEASE);
                    $("#R3s").val(data.d[0].IS_KIDNEYPROBLEM);
                    $("#R4s").val(data.d[0].IS_LIVERPROBLEM);
                    $("#R5s").val(data.d[0].IS_LUNGPROBLEMS);
                    $("#R6s").val(data.d[0].ISASTHAMA);
                    $("#R7s").val(data.d[0].ALLERGICMEDICNE);
                    $("#R8s").val(data.d[0].ISDIABTIC);
                    $("#R9s").val(data.d[0].IS_PROLONGEDBLEEDING);
                    $("#R10s").val(data.d[0].BLOODDISEASE);
                    $("#R11s").val(data.d[0].IS_HIGH_BLOODPRESSURE);
                    $("#R12s").val(data.d[0].IS_HIGH_BLOODPRESSUREMEDCINE);
                    $("#R13s").val(data.d[0].IS_PREGNANT);
                    $("#DropDownOrtho").val(data.d[0].Ortho);


                }
            });
        }

        function GetPatientNameByCivilID() {
            $.ajax(
                {
                    type: "POST",
                    url: "PatientFile.aspx/GetPatientNameByCivilID",
                    data: '{"civilID":"' + $("#txtcivilid").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#HDDID").val(data.d[0].ID);
                        $(".txtfileno").val(data.d[0].fileNo);
                        $("#en_name").val(data.d[0].name_en);
                        $("#ar_name").val(data.d[0].name_ar);
                        $("#txtcivilid").val(data.d[0].civilid);
                        $("#datemasked").val(data.d[0].datemasked);
                        $("#txtmob1").val(data.d[0].txtmob1);
                        $("#txtmob2").val(data.d[0].txtmob2);
                        $("#DropNationality").val(data.d[0].dropnationality);
                        $("#OpenFileWay").val(data.d[0].OpenFileWay);
                        $("#DropBloodType").val(data.d[0].DropBloodType);
                        $("#dropbranch").empty();
                        GetBranchEdit(data.d[0].dropbranch);

                        $("#dropdoctor").val(data.d[0].dropdoctor);
                        $("#dropState").val(data.d[0].dropState);

                        $("#dropArea").val(data.d[0].dropArea);
                        $("#txtnote").val(data.d[0].txtnote);
                        $("#txtfilenodate").val(data.d[0].txtfilenodate);
                        $("#dropsource").val(data.d[0].dropsource);
                        $("#dropgender").val(data.d[0].Gender);
                        $("#dropmaritalstatus").val(data.d[0].dropmaritalstatus);
                        $("#dropempmarket option:selected").append(data.d[0].dropempmarket);
                        $("#dropempmarket option:selected").val(data.d[0].dropempmarketID);
                        $("#txtcreatedby").val(data.d[0].txtcreatedby);
                        $("#txtcreatedate").val(data.d[0].txtcreatedate);

                        $("#txtupdateby").val(data.d[0].txtupdateby);
                        $("#txtupdatedate").val(data.d[0].txtupdatedate);

                        $("#chkFreeOpenFile").val(data.d[0].FreeOP);

                        if (data.d[0].FreeOP == "Y") {
                            $("#Imgfreepatient").hide();
                            $(".freepatient").show();
                            $("#chkFreeOpenFile").prop('checked', true);
                            document.getElementById("chkFreeOpenFile").disabled = true;

                        } else {
                            $("#chkFreeOpenFile").val(data.d[0].FreeOP);
                        }

                        $("#R1s").val(data.d[0].HOSPITALIN);
                        $("#R2s").val(data.d[0].IS_HEARTDISEASE);
                        $("#R3s").val(data.d[0].IS_KIDNEYPROBLEM);
                        $("#R4s").val(data.d[0].IS_LIVERPROBLEM);
                        $("#R5s").val(data.d[0].IS_LUNGPROBLEMS);
                        $("#R6s").val(data.d[0].ISASTHAMA);
                        $("#R7s").val(data.d[0].ALLERGICMEDICNE);
                        $("#R8s").val(data.d[0].ISDIABTIC);
                        $("#R9s").val(data.d[0].IS_PROLONGEDBLEEDING);
                        $("#R10s").val(data.d[0].BLOODDISEASE);
                        $("#R11s").val(data.d[0].IS_HIGH_BLOODPRESSURE);
                        $("#R12s").val(data.d[0].IS_HIGH_BLOODPRESSUREMEDCINE);
                        $("#R13s").val(data.d[0].IS_PREGNANT);
                        $("#DropDownOrtho").val(data.d[0].Ortho);
                    }
                });
        }


        function GetPatientNameByName() {
            $.ajax(
                {
                    type: "POST",
                    url: "PatientFile.aspx/GetPatientNameByName",
                    data: '{"ENname":"' + $("#en_name").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#HDDID").val(data.d[0].ID);
                        $(".txtfileno").val(data.d[0].fileNo);
                        $("#en_name").val(data.d[0].name_en);
                        $("#ar_name").val(data.d[0].name_ar);
                        $("#txtcivilid").val(data.d[0].civilid);
                        $("#datemasked").val(data.d[0].datemasked);
                        $("#txtmob1").val(data.d[0].txtmob1);
                        $("#txtmob2").val(data.d[0].txtmob2);
                        $("#DropNationality").val(data.d[0].dropnationality);
                        $("#OpenFileWay").val(data.d[0].OpenFileWay);
                        $("#DropBloodType").val(data.d[0].DropBloodType);
                        $("#dropbranch").empty();
                        GetBranchEdit(data.d[0].dropbranch);

                        $("#dropdoctor").val(data.d[0].dropdoctor);
                        $("#dropState").val(data.d[0].dropState);

                        $("#dropArea").val(data.d[0].dropArea);
                        $("#txtnote").val(data.d[0].txtnote);
                        $("#txtfilenodate").val(data.d[0].txtfilenodate);
                        $("#dropsource").val(data.d[0].dropsource);
                        $("#dropgender").val(data.d[0].Gender);
                        $("#dropmaritalstatus").val(data.d[0].dropmaritalstatus);
                        $("#dropempmarket option:selected").append(data.d[0].dropempmarket);
                        $("#dropempmarket option:selected").val(data.d[0].dropempmarketID);
                        $("#txtcreatedby").val(data.d[0].txtcreatedby);
                        $("#txtcreatedate").val(data.d[0].txtcreatedate);

                        $("#txtupdateby").val(data.d[0].txtupdateby);
                        $("#txtupdatedate").val(data.d[0].txtupdatedate);

                        $("#chkFreeOpenFile").val(data.d[0].FreeOP);

                        if (data.d[0].FreeOP == "Y") {
                            $("#Imgfreepatient").hide();
                            $(".freepatient").show();
                            $("#chkFreeOpenFile").prop('checked', true);
                            document.getElementById("chkFreeOpenFile").disabled = true;

                        } else {
                            $("#chkFreeOpenFile").val(data.d[0].FreeOP);
                        }

                        $("#R1s").val(data.d[0].HOSPITALIN);
                        $("#R2s").val(data.d[0].IS_HEARTDISEASE);
                        $("#R3s").val(data.d[0].IS_KIDNEYPROBLEM);
                        $("#R4s").val(data.d[0].IS_LIVERPROBLEM);
                        $("#R5s").val(data.d[0].IS_LUNGPROBLEMS);
                        $("#R6s").val(data.d[0].ISASTHAMA);
                        $("#R7s").val(data.d[0].ALLERGICMEDICNE);
                        $("#R8s").val(data.d[0].ISDIABTIC);
                        $("#R9s").val(data.d[0].IS_PROLONGEDBLEEDING);
                        $("#R10s").val(data.d[0].BLOODDISEASE);
                        $("#R11s").val(data.d[0].IS_HIGH_BLOODPRESSURE);
                        $("#R12s").val(data.d[0].IS_HIGH_BLOODPRESSUREMEDCINE);
                        $("#R13s").val(data.d[0].IS_PREGNANT);
                        $("#DropDownOrtho").val(data.d[0].Ortho);

                        $("#SaveMajorities").hide();
                        $("#btn_edit").show();
                    }
                });
        }

        function EditPatien() {
            $.ajax({
                type: "POST",
                url: "PatientFile.aspx/EditPatien",
                data: '{"id":"' + $("#HDDID").val() + '","FreeOpenFile":"' + $("#chkFreeOpenFile").val() + '","OpenFileWay":"' + $("#OpenFileWay").val() + '","name_ar":"' + $("#ar_name").val() + '","name_en":"' + $("#en_name").val() + '","txtcivilid":"' + $("#txtcivilid").val() + '","brithDay":"' + $("#datemasked").val() + '","dropnationality":"' + $("#DropNationality").val() + '","dropgender":"' + $("#dropgender").val() + '","mobile1":"' + $("#txtmob1").val() + '","mobile2":"' + $("#txtmob2").val() + '","dropmaritalstatus":"' + $("#dropmaritalstatus").val() + '","dropsource":"' + $("#dropsource").val() + '","dropempmarket":"' + $("#dropempmarket").val() + '","DropBloodType":"' + $("#DropBloodType").val() + '","dropState":"' + $("#dropState").val() + '","dropArea":"' + $("#dropArea").val() + '","note":"' + $("#txtnote").val() + '","R1":"' + $("#R1s").val() + '","R7":"' + $("#R7s").val() + '","R10":"' + $("#R10s").val() + '","R2":"' + $("#R2s").val() + '","R3":"' + $("#R3s").val() + '","R4":"' + $("#R4s").val() + '","R5":"' + $("#R5s").val() + '","R6":"' + $("#R6s").val() + '","R8":"' + $("#R8s").val() + '","R9":"' + $("#R9s").val() + '","R11":"' + $("#R11s").val() + '","R12":"' + $("#R12s").val() + '","R13":"' + $("#R13s").val() + '","Ortho":"' + $("#DropDownOrtho").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert("Saved Sucessfully");
                    GetPatientNameByFileNo();
                }
            });
        }





        function PrintPatientsticker() {
            var w = 200;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));

            window.open("PrintPatientsticker.aspx?PatientID=" + $("#HDDID").val(), "V", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=120, top=' + tops + ', left=' + left);
        }



    </script>

    <style>
        .control-label {
            color: #000000;
            font-weight: bold;
        }
    </style>

    <br />
    <%--<asp:DropDownList ID="HidArea" ClientIDMode="Static" runat="server" CssClass="span8 hidden" Style="color: #ff3535; font-size: 15px;" ></asp:DropDownList>--%>

    <div class="row-fluid">
        <article class="span12">

            <!-- wrap div -->
            <div class="inner-spacer widget-content-padding" style="padding: 0px;">
                <div id="tabs">
                    <ul id="myTab" class="nav nav-tabs default-tabs" style="margin-left: 0px; margin-right: 0px;">
                        <li class="active">

                            <a href="#tabs-1" data-toggle="tab">
                                <asp:Label ID="Label28" runat="server" Text="Personal Information" Style="font-weight: bold; color: #ff4900; font-size: 15px;"></asp:Label>
                            </a>
                        </li>
                        <li>
                            <a href="#tabs-2" data-toggle="tab">
                                <asp:Label ID="Label29" runat="server" Text="Medical Information"></asp:Label>
                            </a>
                        </li>

                        <li>
                            <a href="#tabs-3" data-toggle="tab" style="color: blue; font-weight: bold">
                                <asp:Label ID="Label9" runat="server" Text="PATIENT DOCUMENTS"></asp:Label>
                            </a>
                        </li>

                    </ul>


                    <div id="myTabContent" class="tab-content" style="margin-top: -20px;">

                        <div class="tab-pane fade in active" id="tabs-1">

                            <div class="inner-spacer">
                                <fieldset>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #ffe0e0; padding: 10px; height: 450px;">
                                        <table width="100%">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label14" class="control-label" runat="server" Text="File No"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtfileno" ClientIDMode="Static" autocomplete="off" ReadOnly="true" runat="server" class="span8 txtfileno allownumericwithoutdecimal"></asp:TextBox>
                                                    <br />
                                                    <img src="../img/freeopenfile.png" style="width: 110px;" id="Imgfreepatient" onclick="OpenFreePatient();" />

                                                    <span class="freepatient">
                                                        <asp:CheckBox ID="chkFreeOpenFile" ClientIDMode="static" runat="server" />
                                                        <asp:Label ID="label50" class="control-label" runat="server" Text="Free open file" onclick="OpenFreePatient();"></asp:Label>
                                                    </span>

                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label4" class="control-label" runat="server" Text="Open File Way" Style="color: #ff00c8; font-weight: bold;"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="OpenFileWay" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="SELECT" Value=""></asp:ListItem>
                                                        <asp:ListItem Text="On Center" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="By Phone" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label3" class="control-label" runat="server" Text="Arabic Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="ar_name" autofocus="" runat="server" autocomplete="off" ClientIDMode="Static" Style="direction: rtl; font-size: 15px;" required="required" class="span8"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label2" class="control-label" runat="server" Text="English Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="en_name" runat="server" autocomplete="off" ClientIDMode="Static" Style="font-size: 15px;" required="required" class="span8"></asp:TextBox></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label1" class="control-label" runat="server" Text="Civil ID"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtcivilid" autocomplete="off" MaxLength="12" runat="server" required="required" ClientIDMode="Static" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label30" class="control-label" runat="server" Text="Birth Date"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="datemasked" ClientIDMode="Static" runat="server" class="span8"></asp:TextBox>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label15" class="control-label" runat="server" Text="Nationality"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="DropNationality" required="" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                            </tr>



                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label5" class="control-label" runat="server" Text="Gender"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="dropgender" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="M" Text="Male"></asp:ListItem>
                                                        <asp:ListItem Value="MK" Text="Male Child"></asp:ListItem>
                                                        <asp:ListItem Value="F" Text="Female"></asp:ListItem>
                                                        <asp:ListItem Value="FK" Text="Female child"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>



                                            <tr>

                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label7" class="control-label" runat="server" Text="Mobile 1"></asp:Label>
                                                        <br />
                                                        <span style="font-size: 10px; color: orangered; font-weight: bold;">Search By Mobile Here</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtmob1" Style="height: 35px;" autocomplete="off" ClientIDMode="Static" required="required" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>

                                                </td>

                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label8" class="control-label" runat="server" Text="Mobile 2"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtmob2" autocomplete="off" ClientIDMode="Static" runat="server" class="span8 allownumericwithoutdecimal"></asp:TextBox>
                                                </td>
                                            </tr>




                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label13" class="control-label" runat="server" Text="Status"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="dropmaritalstatus" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="S" Selected="True" Text="Single"></asp:ListItem>
                                                        <asp:ListItem Value="M" Text="Married"></asp:ListItem>
                                                        <asp:ListItem Value="W" Text="Widowed"></asp:ListItem>
                                                        <asp:ListItem Value="D" Text="Divorce"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label6" class="control-label" runat="server" Text="Ortho"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="DropDownOrtho" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #3672f9; font-size: 15px;">
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                        <asp:ListItem Value="Y" Text="YES"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>




                                        </table>

                                    </div>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #ffe0e0; padding: 10px; height: 450px;">
                                        <table width="100%">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label17" ClientIDMode="Static" class="control-label" runat="server" Text="Branch"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropbranch" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label11" class="control-label" runat="server" Text="Source"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="dropsource" required="" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList>
                                                </td>
                                            </tr>


                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <asp:Label ID="Label12" class="control-label" runat="server" Text="Emp market"></asp:Label>
                                                    </div>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="dropempmarket" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Text="" Value=""></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label16" class="control-label" runat="server" Text="Blood Type"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="DropBloodType" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="" Selected="True" Text=""></asp:ListItem>
                                                        <asp:ListItem Value="A+" Text="A+"></asp:ListItem>
                                                        <asp:ListItem Value="A-" Text="A-"></asp:ListItem>
                                                        <asp:ListItem Value="B" Text="B+"></asp:ListItem>
                                                        <asp:ListItem Value="AB+" Text="AB+"></asp:ListItem>
                                                        <asp:ListItem Value="AB-" Text="AB-"></asp:ListItem>
                                                        <asp:ListItem Value="O+" Text="O+"></asp:ListItem>
                                                        <asp:ListItem Value="O-" Text="O-"></asp:ListItem>
                                                    </asp:DropDownList></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label27" class="control-label" runat="server" Text="File date"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtfilenodate" ClientIDMode="Static" ReadOnly="true" runat="server" CssClass="span8"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label18" class="control-label" runat="server" Text="Default Doctor"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropdoctor" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label19" class="control-label" runat="server" Text="State"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropState" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList>

                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label20" class="control-label" runat="server" Text="Area"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropArea" required="" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Text="SELECT" Value=""></asp:ListItem>
                                                    </asp:DropDownList></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label22" class="control-label" runat="server" Text="Note"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtnote" ClientIDMode="Static" TextMode="MultiLine" runat="server" Style="font-weight: bold;"></asp:TextBox>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label23" class="control-label" runat="server" Text="Create By"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtcreatedby" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label24" class="control-label" runat="server" Text="Create Date"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtcreatedate" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label25" class="control-label" runat="server" Text="Update By"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtupdateby" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label26" class="control-label" runat="server" Text="Update Date"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtupdatedate" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox></td>
                                            </tr>
                                        </table>


                                    </div>

                                </fieldset>


                            </div>
                        </div>

                        <div id="tabs-2" class="tab-pane fade in">





                            <article class="span12 sortable-grid ui-sortable" style="margin-top: 0px;">
                                <!-- new widget -->

                                <div class="inner-spacer">
                                    <!-- content goes here -->
                                    <table class="table text-left table-hover" id="just-table">
                                        <thead>
                                            <tr>
                                                <th>Did you ever have</th>
                                                <th>Choose</th>
                                                <th>هل تعانى او سبق ان عانيت من</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>Have you Ever been admitted to hospital</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R1" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R1s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>هل سبق ان دخلت المستشفى</td>
                                            </tr>
                                            <tr>
                                                <td>Heart Disease Problem</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R2" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R2s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>امراض القلب</td>
                                            </tr>
                                            <tr>

                                                <td>Kindey Problems</td>
                                                <td>
                                                    <%-- <asp:RadioButtonList ID="R3" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R3s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>


                                                </td>
                                                <td>مشاكل فى الكلى</td>
                                            </tr>
                                            <tr>
                                                <td>Liver Problems</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R4" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R4s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>مشاكل فى الكبد</td>
                                            </tr>
                                            <tr>
                                                <td>lungs problems</td>
                                                <td>
                                                    <%-- <asp:RadioButtonList ID="R5" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R5s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>امراض فى الرئة</td>
                                            </tr>
                                            <tr>
                                                <td>Asthama</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R6" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R6s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>الربو</td>
                                            </tr>

                                            <tr>
                                                <td>Allergic to Medcine</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R7" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R7s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>حساسية لاحد الادوية</td>
                                            </tr>
                                            <tr>
                                                <td>Diabetic</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R8" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R8s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>مرض السكر</td>
                                            </tr>

                                            <tr>
                                                <td>Prolong bleeding</td>
                                                <td>
                                                    <%--<asp:RadioButtonList ID="R9" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R9s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>النزيف بكثرة عند الجرح</td>
                                            </tr>

                                            <tr>
                                                <td>Blood Disease</td>
                                                <td>
                                                    <%--  <asp:RadioButtonList ID="R10" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R10s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>مرض بالدم يسبب النزيف</td>
                                            </tr>

                                            <tr>
                                                <td>Blood Pressure</td>
                                                <td>
                                                    <%-- <asp:RadioButtonList ID="R11" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R11s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>مرض ضغط الدم</td>
                                            </tr>
                                            <tr>
                                                <td>Take any medcine</td>
                                                <td>
                                                    <%-- <asp:RadioButtonList ID="R12" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:DropDownList ID="R12s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td>هل تاخذ ادوية للضغط</td>
                                            </tr>
                                            <tr>
                                                <td>Pregnant</td>
                                                <td>
                                                    <%-- <asp:RadioButtonList ID="R13" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>--%>

                                                    <asp:DropDownList ID="R13s" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>هل انت حامل</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <!-- end content-->

                                <!-- end wrap div -->

                                <!-- end widget -->
                            </article>





                        </div>


                   <%--     <div id="tabs-3" class="tab-pane fade in">


                            <article class="span12 sortable-grid ui-sortable" style="margin-top: 0px;">
                                <!-- new widget -->

                                <div class="inner-spacer">
                                    <!-- content goes here -->
                                    <table class="table text-left table-hover">
                                        <thead>
                                            <tr>
                                                <th>PATIENT FILE DOCUMENTS</th>
                                                <th>Choose</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td style="text-align: center;">Upload Civil ID Photo</td>
                                                <td>
                                                    <asp:FileUpload ID="UploadCivil_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload Insurande Card Photo</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="UploadInsurande_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload surgery documents Photo</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="Uploadsurgery_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 1</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload1" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 2</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload2" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 3</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload3" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 4</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload4" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 5</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload5" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Action</td>
                                                <td>
                                                    <asp:Button ID="SaveUploads" ClientIDMode="Static" runat="server" Text="Upload DOCUMENTS" class="btn medium btn-primary" OnClick="SaveUploads_Click" />
                                                </td>
                                            </tr>
                                            
                                           
                                        </tbody>
                                    </table>
                                </div>
                                <!-- end content-->

                                <!-- end wrap div -->

                                <!-- end widget -->
                            </article>

                        </div>--%>

                    </div>
                </div>
            </div>
        </article>
    </div>


    <asp:Panel ID="FunPan" runat="server" CssClass="form-actions" Style="background: white;">

        <button type="submit" class="btn medium btn-danger btnsaves" onclick="SearchOpen();return false;">
            <asp:Label runat="server" ID="Label43" Text="Search"></asp:Label>
        </button>
        <asp:Button ToolTip="4" OnClientClick="QuickSearch();return false;" ID="btn_Insert" runat="server" ClientIDMode="Static" Text="Quick Search" CssClass="btn medium btn-danger" />
        <asp:Button ToolTip="4" ID="SaveMajorities" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveMajorities_Click" />
        <asp:Button ToolTip="4" OnClientClick="EditPatien();return false;" Style="display: none;" ID="btn_edit" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" />
        <asp:Button OnClientClick="CancelScreen();return false;" ID="Button1" runat="server" ClientIDMode="Static" Text="Close" CssClass="btn medium btn-inverse" />


        <%--<button onclick="PrintPatientFile();return false;" class="btn medium" style="margin-left: 380px;"><i class="cus-doc-pdf"></i> Print Patient File</button>--%>

        <button onclick="NewPrintPatientFile();return false;" class="btn medium" style="margin-left: 380px;"><i class="cus-doc-pdf"></i>Print Patient File</button>



        <%--<asp:Button OnClientClick="PrintPatientsticker();return false;" ID="Button3" runat="server" ClientIDMode="Static" Text="Print sticker" CssClass="btn medium btn-primary" />--%>

        <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
    </asp:Panel>


    <script>

        function PrintPatientFile() {
            window.open("../../ReportViewer.aspx?type=PrintPatientFile&fno=" + $("#txtfileno").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function NewPrintPatientFile() {

            window.open("NewPrintPatientFile.aspx?fno=" + $("#txtfileno").val(), "C", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1500");

        }
    </script>



</asp:Content>
