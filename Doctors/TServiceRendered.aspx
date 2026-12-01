<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="TServiceRendered.aspx.cs" Inherits="NEWDMS.Doctors.TServiceRendered" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>
        $(function () {
            $("#DateRS").datepicker().on('changeDate', function (e) {
                //setTimeout(function () {
                //    $('#txt_Date').focus();
                //}, 50)
            });
            $("#DateRS").datepicker('setDate', new Date());


            if (<%=Session["DESIGID"]%>  == "1") {
                $("#DocID").val('DR.<%=Session["NAME_Emp"]%> <%=Session["NAME_EN4"]%>');
                $("#InvNo").prop('readonly', true);
                $("#PaidAmt").prop('readonly', true);
                $("#BalanceAmt").prop('readonly', true);
            } else {
                $("#CashierID").val('<%=Session["NAME_Emp"]%> <%=Session["NAME_EN4"]%>');
                $("#SRE").prop('readonly', true);
                $("#CodeNo").prop('readonly', true);

            }

            TSBindTreatments();

            $("#btnSendTEdit").hide();

            $("#FileNo").append(GetParameterByName("PatientID"));
            $("#FileName").append(GetParameterByName("Name"));

            $("#PatientFile").val(GetParameterByName("PatientID"));
            $("#APPID").val(GetParameterByName("appID"));

        });


        //function FunServiceRendered() {
        //    if ($('#SRE').val() == "") {
        //        alert("Yo Must insert Service Rendered Field");
        //        return false
        //    }



        //    toastr.success('Item saved successfully', 'Success');
        //    TSBindTreatments();
        //    ClearTreatment();


        //}







        function TSBindTreatments() {
            $.ajax({
                type: "POST",
                url: "TServiceRendered.aspx/TSLoadTreatments",
                data: '{"PatientID":"' + GetParameterByName("PatientID") + '"}',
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
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].IMPLANT + '</td>'+
                        '<td style="text-align: center;color:black;border: 1px solid #5893ff"><img src="../DOCUMENTS/barcode/' + data.d[i].BARCODEIMG + '" style="width: 300px;height: 100px;" ></td > '+
                        //if (data.d[i].BARCODEIMG != "") {
                        //    template = template +
                        //    '<td style="text-align: center;color:black;border: 1px solid #5893ff"><img src="../DOCUMENTS/barcode/' + data.d[i].BARCODEIMG + '" style="width: 300px;height: 100px;" ></td > ';
                        //} else {
                        //    template = template +
                        //        '<td style="text-align: center;color:black;border: 1px solid #5893ff"></td > ';
                           
                        //}
                        //template = template +
                           
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DOCTORS + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].CASHIER + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].INVOICE_NO + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].PAID + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff" class="ColectTotal">' + data.d[i].BALANCE + '</td>';
                        if (data.d[i].DATE_SR < getcurrdate()) {
                            template = template +
                                '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn" type="button" disabled><i class="cus-page-white-edit"></i></button></td>';
                        } else {
                            template = template +
                                '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn" type="button" onclick="EditTreatment(' + data.d[i].ID + ',\'' + data.d[i].S_RENDERED + '\',\'' + data.d[i].CODE_NO + '\', \'' + data.d[i].INVOICE_NO + '\' , \'' + data.d[i].PAID + '\' , \'' + data.d[i].BALANCE + '\',\'' + data.d[i].IMPLANT + '\')"><i class="cus-page-white-edit"></i></button></td>';
                        }

                        if (<%=Session["DESIGID"]%>  == "1") {
                            if (data.d[i].DATE_SR < getcurrdate()) {
                                template = template +
                                    '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn btn-danger" type="button" disabled><i class="cus-bin-closed"></i></button></td>';
                            } else {
                                template = template +
                                    '<td class="ActionsTop" style="text-align: center;color:black;border: 1px solid #5893ff"><button class="btn btn-danger" type="button" onclick="RemoveTreatment(' + data.d[i].ID + ')"><i class="cus-bin-closed"></i></button></td>';
                            }
                        }
                        template = template +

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
                        url: "TServiceRendered.aspx/RemoveTreatment",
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




        function EditTreatment(ID, SRE, CodeNo, InvNo, PaidAmt, BalanceAmt, IMPLANT) {
            $("#HIDID").val(ID);
            $("#SRE").val(SRE);
            $("#CodeNo").val(CodeNo);
            $("#IMPLANT").val(IMPLANT);
            $("#InvNo").val(InvNo);
            $("#PaidAmt").val(PaidAmt);
            $("#BalanceAmt").val(BalanceAmt);

            $("#btnSendTEdit").show();
            $("#btnSendTSave").hide();


        }


        function FunEditServiceRendered() {
            if (<%=Session["DESIGID"]%>  == "1") {
                if ($('#SRE').val() == "") {
                    alert("Yo Must insert Service Rendered Field");
                    return false
                }
            }

            $.ajax({
                type: "POST",
                url: "TServiceRendered.aspx/FunEditServiceRendered",
                data: '{"ID":"' + $("#HIDID").val() + '","SRE" : "' + $('#SRE').val() + '", "CodeNo" : "' + $('#CodeNo').val() + '","InvNo" : "' + $('#InvNo').val() + '","PaidAmt" : "' + $('#PaidAmt').val() + '","BalanceAmt" : "' + $('#BalanceAmt').val() + '","CashierID" : "' + $('#CashierID').val() + '","IMP" : "' + $('#IMPLANT').val() + '"}',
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
                "OPG AFYA INSURANCE; EXT #44",
                "opg taken, consultation done, home bleaching impression done"









            ];
            $("#SRE").autocomplete({
                source: availableTags
            });

            var t = document.getElementById("SRE");
            t.addEventListener("input", function () {
                var str = this.value;
                if (str.search(/'|"/g) !== -1) {
                    $('#SRE').val(str.replace(/"|'/g, ''));
                }
            }, false);

        });

    </script>

    <style>
        @media print {
            #tblTreatmentsu, .ActionsTop {
                display: none !important;
            }
        }
    </style>

    <input type="hidden" id="HIDID" />

    <asp:HiddenField ID="PatientFile" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="APPID" ClientIDMode="Static" runat="server" />

    <body style="background: white;">

        <table class="table table-bordered table-striped" id="tblTreatmentsu">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center;">Date</th>
                    <th style="color: black; text-align: center;">Service Rendered</th>
                    <th style="color: black; text-align: center;">Code No</th>
                    <th style="color: black; text-align: center;">Implant Type</th>
                    <th style="color: black; text-align: center;">BarCode Photo</th>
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
                        <asp:TextBox ID="DateRS" ClientIDMode="Static" runat="server" ReadOnly="true" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="SRE" ClientIDMode="Static" runat="server" required="required" autocomplete="off" Style="width: 350px; height: 50px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="CodeNo" ClientIDMode="Static" runat="server" autocomplete="off" Style="width: 70px;"></asp:TextBox>
                    </td>

                    <td style="text-align: center">
                        <asp:DropDownList ID="IMPLANT" ClientIDMode="Static" runat="server" Style="width: 100px">
                            <asp:ListItem Text="" Value=""></asp:ListItem>
                            <asp:ListItem Text="Superline" Value="Superline"></asp:ListItem>
                            <asp:ListItem Text="NR Line" Value="NR Line"></asp:ListItem>
                            <asp:ListItem Text="Nobel Parallel" Value="Nobel Parallel"></asp:ListItem>
                            <asp:ListItem Text="Nobel Active" Value="Nobel Active"></asp:ListItem>
                            <asp:ListItem Text="Nobel Replace" Value="Nobel Replace"></asp:ListItem>
                        </asp:DropDownList>

                    </td>
                    <td>
                        <asp:FileUpload ID="Barcode_img" ClientIDMode="Static" runat="server" /></td>
                    <td style="text-align: center">
                        <asp:TextBox ID="DocID" ClientIDMode="Static" ReadOnly="true" runat="server" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="CashierID" ClientIDMode="Static" ReadOnly="true" runat="server" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="InvNo" autocomplete="off" ClientIDMode="Static" runat="server" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="PaidAmt" autocomplete="off" ClientIDMode="Static" runat="server" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <asp:TextBox ID="BalanceAmt" autocomplete="off" ClientIDMode="Static" runat="server" Style="width: 70px;"></asp:TextBox>
                    </td>
                    <td style="text-align: center">
                        <%-- <button id="btnSendTSave" class="btn btn-small btn-primary" type="button" onclick="FunServiceRendered()">
                            Save
                        </button>--%>

                        <asp:Button ID="btnSendTSave" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="btnSendTSave_Click" />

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
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Barcode Img</th>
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
