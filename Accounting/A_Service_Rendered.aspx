<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="A_Service_Rendered.aspx.cs" Inherits="NEWDMS.Accounting.A_Service_Rendered" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        $(function () {
            $("#DateRS").datepicker().on('changeDate', function (e) {
                setTimeout(function () {
                    $('#txt_Date').focus();
                }, 50)
            });
            $("#DateRS").datepicker('setDate', new Date());


            if (<%=Session["DESIGID"]%>  == "1") {
                $("#DocID").val('DR.<%=Session["NAME_Emp"]%> <%=Session["NAME_EN4"]%>');
            } else {
                $("#CashierID").val('<%=Session["NAME_Emp"]%> <%=Session["NAME_EN4"]%>');
            }


            $("#btnSendTEdit").hide();


            var t = document.getElementById("SRE");
            t.addEventListener("input", function () {
                var str = this.value;
                if (str.search(/'|"/g) !== -1) {
                    $('#SRE').val(str.replace(/"|'/g, ''));
                }
            }, false);

        });


        function FunServiceRendered() {
            if ($('#SRE').val() == "") {
                alert("Yo Must insert Service Rendered Field");
                return false
            }

            $.ajax({
                type: "POST",
                url: "A_Service_Rendered.aspx/FunServiceRendered",
                data: '{"appID" : "' + GetParameterByName("appID") + '","PatientID":"' + GetParameterByName("PatientID") + '","SRE" : "' + $('#SRE').val() + '", "CodeNo" : "' + $('#CodeNo').val() + '", "DocID" : "' + $('#DocID').val() + '", "CashierID" : "' + $('#CashierID').val() + '","InvNo" : "' + $('#InvNo').val() + '","PaidAmt" : "' + $('#PaidAmt').val() + '","BalanceAmt" : "' + $('#BalanceAmt').val() + '","Diag" : "' + $('#Diag').val() + '","IMP" : "' + $('#IMPLANT').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item saved successfully', 'Success');
                    TSBindTreatments();
                    ClearTreatment();


                }
            });


        }



        function TSBindTreatments() {
            $.ajax({
                type: "POST",
                url: "A_Service_Rendered.aspx/TSLoadTreatments",
                data: '{"PatientID":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tSblTreatments tbody").empty();

                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DATE_SR + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].S_RENDERED + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DIAGNOSIS + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].CODE_NO + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].IMPLANT + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DOCTORS + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].CASHIER + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].INVOICE_NO + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].PAID + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff" class="ColectTotal">' + data.d[i].BALANCE + '</td>' +
                            '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn" type="button" onclick="EditTreatment(\'' + data.d[i].DATE_SR + '\',' + data.d[i].ID + ',\'' + data.d[i].S_RENDERED + '\', \'' + data.d[i].DIAGNOSIS + '\' ,\'' + data.d[i].CODE_NO + '\', \'' + data.d[i].INVOICE_NO + '\' , \'' + data.d[i].PAID + '\' , \'' + data.d[i].BALANCE + '\', \'' + data.d[i].IMPLANT + '\')"><i class="cus-page-white-edit"></i></button></td>' +
                            '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn btn-danger" type="button" onclick="RemoveTreatment(' + data.d[i].ID + ')"><i class="cus-bin-closed"></i></button></td>' +
                            '</tr>'
                    }

                    $("#tSblTreatments tbody").append(template);
                }
            });

        }



        function RemoveTreatment(ID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "A_Service_Rendered.aspx/RemoveTreatment",
                        data: '{"ID" : "' + ID + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            TSBindTreatments();
                        }
                    });

                }
            });

        }




        function EditTreatment(DATESR, ID, SRE, Diag, CodeNo, InvNo, PaidAmt, BalanceAmt, IMPLANT) {
            $("#DateRS").val(DATESR);
            $("#HIDID").val(ID);
            $("#SRE").val(SRE);
            $("#Diag").val(Diag);
            $("#CodeNo").val(CodeNo);
            $("#IMPLANT").val(IMPLANT);
            $("#InvNo").val(InvNo);
            $("#PaidAmt").val(PaidAmt);
            $("#BalanceAmt").val(BalanceAmt);

            $("#btnSendTEdit").show();
            $("#btnSendTSave").hide();


        }


        function FunEditServiceRendered() {
            $.ajax({
                type: "POST",
                url: "A_Service_Rendered.aspx/FunEditServiceRendered",
                data: '{"DateRS":"' + $("#DateRS").val() + '","ID":"' + $("#HIDID").val() + '","SRE" : "' + $('#SRE').val() + '", "CodeNo" : "' + $('#CodeNo').val() + '","InvNo" : "' + $('#InvNo').val() + '","PaidAmt" : "' + $('#PaidAmt').val() + '","BalanceAmt" : "' + $('#BalanceAmt').val() + '","CashierID" : "' + $('#CashierID').val() + '","Diag" : "' + $('#Diag').val() + '","IMP" : "' + $('#IMPLANT').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Update Item saved successfully', 'Success');
                    TSBindTreatments();
                    ClearTreatment();

                    $("#btnSendTSave").show();
                    $("#btnSendTEdit").hide();


                }
            });

        }


        function ClearTreatment() {
            $("#SRE").val('');
            $("#Diag").val('');
            $("#CodeNo").val('');
            $("#InvNo").val('');
            $("#PaidAmt").val('');
            $("#BalanceAmt").val('');
        }


        $(function () {
            var availableTags = [
                "SCALING ",
                "CONSULTATION ",
                "Composite ",
                "crown ",
                "IMPLANT ",
                "Study Cast bite records ",
                "Home bleaching kit",
                "Zircon crown",
                "DPC",
                "IPC",
                "Crown removal",
                "Root extraction",
                "Deep Scaling",
                "Gengivoctomy one jaw by laser",
                "Gengivoctomy two jaw by laser",
                "EXTRACTION WITH SEPARATION OF ROOTS",
                "RCT for anterior",
                "RCT for molar",
                "RCT",
                "implant crown with zircon",
                "home bleachig refil",
                "OFFICE BLEACHING",
                "porcelain with precious metal",
                "LASER GINGEVECTOMY PER ONE TOOTH",
                "simple extraction",
                "tooth whitening pen",
                "local patient denture adjustment",
                "canine exposuer",
                "BONE GRAFT -SIMPLE",
                "sl bracket",
                "partial denture (Acrilyc) one tooth",
                "Home bleaching tray(lab only)",
                "orthdontic",
                "ready made veneer",
                "PANORAMIC XRAY",
                "RCT 45 ; TF ; PA ; OPG",
                "SCALING OF 36,37",
                "PROFESSIONAL CONSULTATION",
                "composite 4 surf 47",
                "postcore ready made 47",
                "suture removal 25",
                "scaling with polishing and flossing",
                "composite #46",
                "scaling and polishing ",
                "panoramic",
                "composite filling teeth no 25.26 & 36 using BULKFLOW and body composite A2, Anesthesia 4% injection given",
                "check up",
                "rct 16 post and composite done",
                "SCAN FOR SINGLE ARCH INVISALIGN AND PHOTOGRAPH",
                "GINGIVECTOMY #14,15,25",
                "implant consultation",
                "pulpectomy 75",
                "extraction 74",
                "needs crown for tooth 14",
                "opg after treatment done",
                "deep scaling and polishing",
                "OPG, DELIVERY 6 --- 6 LOWER",
                "Panorama, 3D, Consultation, patient seen also by Dr. Safwat",
                "home bleaching kit delivered",
                "U/L 16 NITI",
                "scaling and polishing done",
                "rct #16",
                "BRACKETS BONDED 14 NITI U/L",
                "invisalign consultation + pics + cbct + iTero scan",
                "COMPOSITE 37",
                "PERIAPICAL",
                "PANORAMA",
                "extraction # 64, 65",
                "Panorama, Consultation, Composite  tooth 11 and 21 shade A1",
                "OPG ,HOME BLEACHING IMPRESSION TAKEN",
                "COMPOSITE FILLING 4 SURF 14 15 16 17",
                "consultation and refer for extraction #14, #26, #27, ",
                "EXTRACTION WITH SEPARATION OF ROOTS done for toothno.14.",
                "OPG",
                "composite # 21 following traumatic fracture of incisal angle",
                "SD OPG DONE AND CHECK UP DONE",
                "Composite 11",
                "MEASUREMENTS 22 - 19.5 ; 23 - 24.5",
                "SD OPG",
                "3D X-RAY",
                "canine exposuer teeth # 21 ",
                "EMPRESS CROWN #14,15,25",
                "composite 63",
                "COMPOSITE FILLING 4SURF. #14,15,25",
                "stainless steel 75",
                "OPG AFYA INSURANCE; EXT #44"


            ];
            $("#SRE").autocomplete({
                source: availableTags
            });
        });



        $(document).ready(function () {

            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    TSBindTreatments();
                    return false;
                }
            });

        });


        function GetpatientsName(fileNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "A_Service_Rendered.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#txt_PatientName").val(data.d[0].name_en);
                        $(".txt_PatientName").val(data.d[0].name_en);
                        $("#FileNo").empty();
                        $("#FileName").empty();

                        $("#FileNo").append($("#txt_FileNo").val());
                        $("#FileName").append(data.d[0].name_en);


                    }
                });
        }


    </script>

    <style>
        @media print {
            #tblTreatmentsu, .ActionsTop {
                display: none !important;
            }
        }
    </style>

    <input type="hidden" id="HIDID" />

    <body style="background: white;">
        <br />
        <table>
            <thead>
                <tr>
                    <td>
                        <asp:TextBox ID="txt_FileNo" autofocus="" ClientIDMode="Static" AutoCompleteType="Disabled" runat="server" placeholder="File No" CssClass="span5 txt_FileNo allownumericwithoutdecimal ActionsTop" Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox></td>
                    <td>
                        <asp:TextBox ID="txt_PatientName" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" placeholder="Patient Name" CssClass="span6 ActionsTop" Style="margin-left: 0px; font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox></td>
                </tr>
            </thead>
        </table>

        <table class="table table-bordered table-striped" id="tblTreatmentsu">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center;">Date</th>
                    <th style="color: black; text-align: center;">Service Rendered</th>
                    <th style="color: black; text-align: center;">Diagnosis</th>
                    <th style="color: black; text-align: center;">Code No</th>
                    <th style="color: black; text-align: center;">Implant Type</th>
                    <th style="color: black; text-align: center;">Doctors</th>
                    <th style="color: black; text-align: center;">Cashier</th>
                    <th style="color: black; text-align: center;">invoice No</th>
                    <th style="color: black; text-align: center;">Paid</th>
                    <th style="color: black; text-align: center;">Balance</th>
                    <th style="color: black; text-align: center;">Action</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td style="text-align: center">
                        <input type="text" id="DateRS" readonly="readonly" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <input type="text" autocomplete="off" id="SRE" style="width: 350px;" /></td>
                    <td style="text-align: center">
                        <input type="text" autocomplete="off" id="Diag" style="width: 200px;" /></td>

                    <td style="text-align: center">
                        <input type="text" id="CodeNo" autocomplete="off" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <select style="width: 100px" id="IMPLANT">
                            <option value=""></option>
                            <option value="Superline">Superline</option>
                            <option value="NR Line">NR Line</option>
                            <option value="Nobel Parallel">Nobel Parallel</option>
                            <option value="Nobel Active">Nobel Active</option>
                            <option value="Nobel Replace">Nobel Replace</option>
                        </select>

                    </td>
                    <td style="text-align: center">
                        <input type="text" id="DocID" readonly="readonly" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <input type="text" id="CashierID" readonly="readonly" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <input type="text" id="InvNo" autocomplete="off" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <input type="text" id="PaidAmt" autocomplete="off" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <input type="text" id="BalanceAmt" autocomplete="off" style="width: 70px;" /></td>
                    <td style="text-align: center">
                        <button id="btnSendTSave" class="btn btn-small btn-primary" type="button" onclick="FunServiceRendered()">
                            Save
                        </button>

                        <button id="btnSendTEdit" class="btn btn-small btn-primary" type="button" onclick="FunEditServiceRendered()">
                            Save
                        </button>
                    </td>
                </tr>
            </tbody>
        </table>

        <br />
        <h3 style="text-align: center">Service Rendered History </h3>

        <table style="margin: 10px;">
            <tr>
                <td>
                    <h4><span style="color: black">Patient File :</span> <span id="FileNo" style="color: #0101ff;"></span></h4>
                </td>
            </tr>
            <tr>
                <td>
                    <h4><span style="color: black">Patient Name</span> : <span id="FileName" style="color: #0101ff;"></span></h4>
                </td>
            </tr>
        </table>
        <table class="table table-bordered table-striped" id="tSblTreatments" style="border: 1px solid #5893ff">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Date</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Service Rendered</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Diagnosis</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Code No</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Implant Type</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Doctors</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Cashier</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">invoice No</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Paid</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Balance</th>
                    <th class="ActionsTop" style="color: black; text-align: center; border: 1px solid #5893ff">Update</th>
                    <th class="ActionsTop" style="color: black; text-align: center; border: 1px solid #5893ff">Delete</th>
                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>



    </body>


</asp:Content>
