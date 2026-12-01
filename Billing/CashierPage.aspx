<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="CashierPage.aspx.cs" Inherits="NEWDMS.Billing.CashierPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style type="text/css">
        #header {
            display: none;
        }

        #dra {
            z-index: 2147483647 !important;
        }

        #openFile {
            padding: 50px;
            display: none;
        }

        #Advance {
            padding: 50px;
            display: none;
        }

        #Change {
            padding: 50px;
            display: none;
        }

        .TreatmentBill {
            padding: 50px;
            display: none;
        }

        #recharg {
            padding: 50px;
            display: none;
        }

        #Transfer {
            padding: 50px;
            display: none;
        }

        #Lab {
            padding: 50px;
            display: none;
        }

        #txt_Date {
            display: none;
        }

        table.GetRecentBill tbody,
        table.GetRecentBill thead {
            width: 100%;
        }

        .GetRecentBill tbody {
            width: 100%;
            height: 140px;
            overflow-y: auto;
            overflow-x: hidden;
        }

        textarea[name='txt_notes'] {
            width: 140px !important;
        }

        .txtCNotes {
            width: 130px !important;
        }


        #table_Bill tbody #divScroll {
            height: 160px;
            overflow-y: auto;
            overflow-x: hidden;
        }

        .table-striped tbody tr.highlight td {
            background-color: #8fa7ff;
        }
    </style>

    <script type="text/javascript">
        $(function () {
            $("#txt_Date").datepicker().on('changeDate', function (e) {
                $(this).datepicker('hide');
            });
        });



        function SubmitCNotes(billId) {
            if ($(".txtCNotes").val() != "") {
                $.ajax({
                    type: "POST",
                    url: "CashierPage.aspx/SubmitCNotes",
                    data: '{"txtarea":"' + $(".txtCNotes").val() + '","billId":"' + billId + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        alert("Saved Successfully");
                    }
                });
            }
            else {
                alert("Enter note first");
            }
        }


        $(document).ready(function () {

            $("#civil").keypress(function (event) { event.preventDefault(); });
            $("#mobile").keypress(function (event) { event.preventDefault(); });
            $("#TextBox2").keypress(function (event) { event.preventDefault(); });
            $("#txt_PatientNameAr").keypress(function (event) { event.preventDefault(); });
            $("#txt_PatientName").keypress(function (event) { event.preventDefault(); });
            $("#AdvanceBalance").keypress(function (event) { event.preventDefault(); });
            $("#CardBalance").keypress(function (event) { event.preventDefault(); });
            $("#PaidToday").keypress(function (event) { event.preventDefault(); });
            $("#TotalPaid").keypress(function (event) { event.preventDefault(); });
            $("#UNPAID").keypress(function (event) { event.preventDefault(); });
            $("#futuretcost").keypress(function (event) { event.preventDefault(); });

            $('#table_Bill').on('click', 'tbody tr', function (event) {
                $(this).addClass('highlight').siblings().removeClass('highlight');
            });

            $("#SearchBill").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $("#table_Bill tbody tr").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
                });
            });

            $(".Print").hide();
            $(".CardHidden").hide();

            $('#UnPaidChoose').click(function () {
                $("#ChoosPaidUnpad").val("N");
                $(".Print").hide();
                $(".disButton").show();

                $(".removeIns").attr("disabled", false);
                $(".removeDis").attr("disabled", false);
                $(".disButton").prop('disabled', false);
                AllUNPAIDBILLPatientFile();
                ClearSubItems();
            });

            $('#PaidChoose').click(function () {
                $("#ChoosPaidUnpad").val('Y');
                $(".Print").show();
                $(".disButton").hide();
                $(".HidInsurance").attr("disabled", true);
                $(".removeIns").attr("disabled", true);
                $(".removeDis").attr("disabled", true);
                AllUNPAIDBILLPatientFile();
                ClearSubItems();
                // $(".txtCNotes").attr("disabled", true);

            });

            var today = new Date();
            var dd = String(today.getDate()).padStart(2, '0');
            var mm = String(today.getMonth() + 1).padStart(2, '0'); //January is 0!
            var yyyy = today.getFullYear();
            today = dd + '/' + mm + '/' + yyyy;

            $("#txt_Date").val(today);

            $("#txt_Date").hide();
            $('.PatientsCashierPopup').show();
            $('.OpenPatientsUnpaid').hide();

            $("#DateFilter").click(function () {
                if ($("input[id=DateFilter]").prop("checked")) {
                    $('#txt_Date').show();
                    $('.PatientsCashierPopup').hide();
                    $('.OpenPatientsUnpaid').show();
                } else {
                    document.location.href = 'CashierPage.aspx';
                }

            });


            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    //$('#table_Bill tr:first-child').find('td:eq(1) a').trigger('click');
                    $(".disButton").prop('disabled', false);

                    return false;
                }
            });


            $(".removeDis").click(function () {
                if (confirm("Are you sure you want Remove Discout")) {
                    Removediscount($("#Bill_ID").val());
                } else {
                    return false;
                }
            });


            $(".removeIns").click(function () {
                if (confirm("Are you sure you want Remove Insurance")) {
                    RemoveInsurance($("#HidAppt").val(), $("#Bill_ID").val());
                } else {
                    return false;
                }
            });



            $(".btnsaves").click(function () {
                if ($("#Hiddeb_BILLTYPE").val() == "TREATMENT" && $(".insurance_discount").html() == "") {
                    OpenPayment($("#TotalAInsDis").val());

                } else if ($("#Hiddeb_BILLTYPE").val() == "TREATMENT" && $(".insurance_discount").html() != "") {
                    OpenPayment($("#afterDis").val());

                } else if ($("#Hiddeb_BILLTYPE").val() == "OPEN FILE") {
                    var str = $(".totalamount_withoutinsurance").html();
                    var ret = str.split(" ");
                    var str1 = ret[0];
                    OpenPayment(str1);

                } else if ($("#Hiddeb_BILLTYPE").val() == "LAB") {
                    OpenPayment($("#total").val());
                } else if ($("#Hiddeb_BILLTYPE").val() == "ADVANCE") {
                    OpenPayment($(".valHidAccount").val());
                } else if ($("#Hiddeb_BILLTYPE").val() == "RECHARGES") {
                    OpenPayment($(".rechargevalue").val());
                }
                else if ($("#Hiddeb_BILLTYPE").val() == "Transfer Fees") {
                    var str = $(".PaidAmounTransfer").html();
                    var ret = str.split(" ");
                    var str1 = ret[0];
                    OpenPayment(str1);

                }


            });


        });





        function AdvanceBalance() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/GetPatientAdvance",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d == "[object Object]" && data.d[0].PAID_DONE == "Y") {
                        $('#AdvanceBalance').val(parseFloat(data.d[0].ACCBALANCE).toFixed(3));
                        $("#AdvanceActiveOr").val(data.d[0].PAID_DONE);
                    } else {
                        $('#AdvanceBalance').val('');
                    }
                }
            });
        }


        function TOTALPAIDMONEYNOTE() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/TOTALPAIDMONEYNOTE",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d == "[object Object]") {
                        $('#TotalPaid').val(parseFloat(data.d[0].Totalpaidmoney).toFixed(3));
                    } else {
                        $('#TotalPaid').val('');
                    }
                }
            });
        }

        function TODAYPAIDMONEYNOTE() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/TODAYPAIDMONEYNOTE",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d == "[object Object]") {
                        $('#PaidToday').val(parseFloat(data.d[0].paidmoneyTODAY).toFixed(3));
                    } else {
                        $('#PaidToday').val('');
                    }
                }
            });
        }

        function UNPAIDMONEYNOTE() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/UNPAIDMONEYNOTE",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d == "[object Object]") {
                        $('#UNPAID').val(parseFloat(data.d[0].UNPAID).toFixed(3));
                    } else {
                        $('#UNPAID').val('');
                    }
                }
            });
        }


        function FUTURE_BILLNOTE() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/FUTURE_BILLNOTE",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d == "[object Object]") {
                        $('#futuretcost').val(parseFloat(data.d[0].futuretcost).toFixed(3));
                    } else {
                        $('#futuretcost').val('');
                    }
                }
            });
        }




        function GetpatientsName(fileNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#txt_PatientName").val(data.d[0].name_en);
                        $(".txt_PatientName").val(data.d[0].name_en);
                        $("#txt_PatientNameAr").val(data.d[0].name_ar);
                        $("#mobile").val(data.d[0].mobile);
                        $("#civil").val(data.d[0].civil);
                        ClearSubItems();
                        AdvanceBalance();
                        TOTALPAIDMONEYNOTE();
                        TODAYPAIDMONEYNOTE();
                        UNPAIDMONEYNOTE();
                        FUTURE_BILLNOTE();
                        $("#CardBalance").val("");
                        $("#DisFromcard").val("");
                        gamayabypatient();

                        var isChecked = $('#DateFilter').is(':checked');
                        if (isChecked == true && $("#ChoosPaidUnpad").val() == "N") {
                            AllBILLPatientFileByDate();
                        } else if (isChecked == true && $("#ChoosPaidUnpad").val() == "Y") {
                            AllBILLPatientFileByDatePaid();
                        } else {
                            AllUNPAIDBILLPatientFile();
                        }



                        $(".insurance_discount").empty();
                        $("#AmountReceivd").empty();

                        var ct = $("#table_Bill:first-child tbody tr");
                        //alert(ct);
                        if (ct.length > 0) {
                            var tr = $("#table_Bill:first-child tbody tr").eq(0);
                            $(tr).trigger("click");

                        }
                        if (ct.length == 0) {
                            $(".disButton").prop('disabled', true);

                        }



                    }
                });
        }


        function GetAmountReceivd(APPTSEQ) {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetAmountReceivd",
                    data: '{"APPT":"' + APPTSEQ + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#AmountReceivd").empty();
                        if (data.d[0].TOTAL_PRICE != "") {
                            $("#AmountReceivd").html('PARTIAL PAYMENT BILL TOTAL RECIEVED : ' + data.d[0].TOTAL_PRICE + '  K.D');
                        }
                    }
                });
        }


        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);

            var ct = $("#table_Bill:first-child tbody tr");
            if (ct.length > 0) {
                var tr = $("#table_Bill:first-child tbody tr").eq(0);
                $(tr).trigger("click");
            }

            $(".disButton").prop('disabled', false);
        }

        function AllBILLPatientFileByDatePaid() {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/AllBILLPatientFileByDatePaid",
                    data: '{"fileNo":"' + $("#txt_FileNo").val() + '","Branch":"' + $("#DropBranch").val() + '","Type":"' + $("#ChoosPaidUnpad").val() + '","Date":"' + $("#txt_Date").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#table_Bill tbody").html("");
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +
                                '<tr style="cursor: pointer;" onclick="DataBill(' + data.d[i].BILL_NO + ',\'' + data.d[i].BILL_TYPE + '\',' + data.d[i].APPT_SEQ + ',\'' + data.d[i].PARTIALPAY + '\',' + data.d[i].TOTALPRICE + ' )">' +
                                '<td style="color: #000080;">' + data.d[i].BILL_NO + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PF_SEQ + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PAY_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_TYPE + '</td>' +
                                '<td style="color: red;">' + data.d[i].EMP_NAME + '</td>' +
                                '<td><textarea name="txt_notes" col="5" rows="1" class="txtCNotes" style="font-size: 12px;">' + data.d[i].C_NOTE + '</textarea><img src="/img/submit_ico.gif" onclick="SubmitCNotes(' + data.d[i].BILL_NO + ',this)" style="cursor:pointer" /></td>' +
                                '<td>' + data.d[i].NOTE_TO_CASHIER + '</td>';
                            if (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == "" && data.d[i].PAID_DONE == "N" || (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == data.d[i].tot && data.d[i].PAID_DONE == "N")) {
                                template = template +
                                    '<td style="text-align:center"><input type="button" onclick="OpenInsurance(' + data.d[i].BILL_NO + ',' + data.d[i].APPT_SEQ + ')" value="Insurance"   class="btn medium btn-danger HidInsurance" /></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"><input type="button" value="Insurance" disabled="disabled"  class="btn medium btn-danger"/></td>';
                            }

                            if ((data.d[i].BILL_TYPE == "RECHARGES" || data.d[i].BILL_TYPE == "ADVANCE") && data.d[i].PAY_DATE == "") {
                                template = template +
                                    '<td style="text-align:center"><i onclick="DeleteBill(' + data.d[i].BILL_NO + ')" class="cus-cancel"></i></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"></td>';
                            }
                            template = template +
                                '</tr>';
                        }
                        $("#table_Bill").append(template);


                    }
                });



        }
        function AllBILLPatientFileByDate() {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/AllBILLPatientFileByDate",
                    data: '{"fileNo":"' + $("#txt_FileNo").val() + '","Branch":"' + $("#DropBranch").val() + '","Type":"' + $("#ChoosPaidUnpad").val() + '","Date":"' + $("#txt_Date").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#table_Bill tbody").html("");
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +
                                '<tr style="cursor: pointer;" onclick="DataBill(' + data.d[i].BILL_NO + ',\'' + data.d[i].BILL_TYPE + '\',' + data.d[i].APPT_SEQ + ',\'' + data.d[i].PARTIALPAY + '\',' + data.d[i].TOTALPRICE + ' )">' +
                                '<td style="color: #000080;">' + data.d[i].BILL_NO + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PF_SEQ + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PAY_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_TYPE + '</td>' +
                                '<td style="color: red;">' + data.d[i].EMP_NAME + '</td>' +
                                '<td><textarea name="txt_notes" col="5" rows="1" class="txtCNotes" style="font-size: 12px;">' + data.d[i].C_NOTE + '</textarea><img src="/img/submit_ico.gif" onclick="SubmitCNotes(' + data.d[i].BILL_NO + ',this)" style="cursor:pointer" /></td>' +
                                '<td>' + data.d[i].NOTE_TO_CASHIER + '</td>';
                            if (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == "" && data.d[i].PAID_DONE == "N" || (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == data.d[i].tot && data.d[i].PAID_DONE == "N")) {
                                template = template +
                                    '<td style="text-align:center"><input type="button" onclick="OpenInsurance(' + data.d[i].BILL_NO + ',' + data.d[i].APPT_SEQ + ')" value="Insurance"   class="btn medium btn-danger HidInsurance" /></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"><input type="button" value="Insurance" disabled="disabled"  class="btn medium btn-danger"/></td>';
                            }

                            if ((data.d[i].BILL_TYPE == "RECHARGES" || data.d[i].BILL_TYPE == "ADVANCE") && data.d[i].PAY_DATE == "") {
                                template = template +
                                    '<td style="text-align:center"><i onclick="DeleteBill(' + data.d[i].BILL_NO + ')" class="cus-cancel"></i></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"></td>';
                            }
                            template = template +
                                '</tr>';
                        }
                        $("#table_Bill").append(template);


                    }
                });



        }


        function AllUNPAIDBILLPatientFile() {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetAllBillPatientFile",
                    data: '{"fileNo":"' + $("#txt_FileNo").val() + '","Branch":"' + $("#DropBranch").val() + '","Type":"' + $("#ChoosPaidUnpad").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#table_Bill tbody").html("");
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +
                                '<tr style="cursor: pointer;" onclick="DataBill(' + data.d[i].BILL_NO + ',\'' + data.d[i].BILL_TYPE + '\',' + data.d[i].APPT_SEQ + ', \'' + data.d[i].PARTIALPAY + '\',' + data.d[i].TOTALPRICE + ')">' +
                                '<td style="color: #000080;">' + data.d[i].BILL_NO + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PF_SEQ + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].PAY_DATE + '</td>' +
                                '<td style="color: #000080;">' + data.d[i].BILL_TYPE + '</td>' +
                                '<td style="color: red;">' + data.d[i].EMP_NAME + '</td>' +
                                '<td><textarea name="txt_notes" col="5" rows="1" class="txtCNotes" style="font-size: 12px;">' + data.d[i].C_NOTE + '</textarea><img src="/img/submit_ico.gif" onclick="SubmitCNotes(' + data.d[i].BILL_NO + ',this)" style="cursor:pointer" /></td>' +
                                '<td>' + data.d[i].NOTE_TO_CASHIER + '</td>';
                            if (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == "" && data.d[i].PAID_DONE == "N" || (data.d[i].BILL_TYPE == "TREATMENT" && data.d[i].TOTALPRICE == data.d[i].tot && data.d[i].PAID_DONE == "N")) {
                                template = template +
                                    '<td style="text-align:center"><input type="button" onclick="OpenInsurance(' + data.d[i].BILL_NO + ',' + data.d[i].APPT_SEQ + ')" value="Insurance"   class="btn medium btn-danger HidInsurance" /></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"><input type="button" value="Insurance" disabled="disabled"  class="btn medium btn-danger"/></td>';
                            }

                            if ((data.d[i].BILL_TYPE == "RECHARGES" || data.d[i].BILL_TYPE == "ADVANCE") && data.d[i].PAY_DATE == "") {
                                template = template +
                                    '<td style="text-align:center"><i onclick="DeleteBill(' + data.d[i].BILL_NO + ')" class="cus-cancel"></i></td>';
                            } else {
                                template = template +
                                    '<td style="text-align:center"></td>';
                            }
                            template = template +
                                '</tr>';
                        }
                        $("#table_Bill").append(template);


                    }
                });



        }






        function DataBill(BILLNO, BILLTYPE, APPT_SEQ, PARTIALPAY, TOTALPRICE) {
            $("#Hiddeb_BILLTYPE").val(BILLTYPE);
            $("#Hiddeb_PARTIALPAY").val(PARTIALPAY);

            if (TOTALPRICE != null && $("#ChoosPaidUnpad").val() == 'N') {
                GetAmountReceivd(APPT_SEQ);
            } else {
                $("#AmountReceivd").html('');
            }

            $("#Bill_ID").val(BILLNO);
            $("#HidAppt").val(APPT_SEQ);
            // All Lab Bills
            if (BILLTYPE == 'LAB') {
                $("#Lab").slideDown("show");
                $("#Advance").hide();
                $("#openFile").hide();
                $(".TreatmentBill").hide();
                $("#recharg").hide();
                $("#Transfer").hide();
                GetlabBillById(BILLNO);
                $("#Bill_ID").val(BILLNO);
                $("#totalCost").val(0);

                // All TREATMENT Bills
            } else if (BILLTYPE == 'TREATMENT') {
                $(".TreatmentBill").slideDown("show");
                $("#Lab").hide();
                $("#Advance").hide();
                $("#openFile").hide();
                $("#recharg").hide();
                $("#Transfer").hide();
                $(".insurance_discount").empty();
                GetTreatmentBillById(BILLNO);

                var sum = 0;
                $(".TotalCostCla").each(function () {
                    var value = $(this).text();
                    if (!isNaN(value) && value.length != 0) {
                        sum += parseFloat(value);
                    }
                    $("#totalCost").val(sum);

                });


                $("#Bill_ID").val(BILLNO);

                var sum = 0;
                $(".SumTotalBill").each(function () {
                    var value = $(this).text();
                    if (!isNaN(value) && value.length != 0) {
                        sum += parseFloat(value);
                    }
                    $("#totalBillTreatment").val(sum);
                });

                var totalBillTreatment = $("#totalBillTreatment").val();
                var Discount = $("#Discount").val();
                var calcoled = totalBillTreatment - (totalBillTreatment / 100 * Discount);
                $("#TotalAInsDis").val(parseFloat(calcoled).toFixed(2));



                var totalBillTreatment = $("#totalBillTreatment").val();
                var Discount = $(".insurance_discount").html();
                var calcoled = totalBillTreatment - (totalBillTreatment / 100 * Discount);
                $("#afterDis").val(parseFloat(calcoled).toFixed(2));




                // All OPEN FILE Bills
            } else if (BILLTYPE == "OPEN FILE") {
                $("#openFile").slideDown("show");
                $("#Advance").hide();
                $(".TreatmentBill").hide();
                $("#recharg").hide();
                $("#Lab").hide();
                $("#Transfer").hide();
                GetOpenFileBillById(BILLNO);
                $("#totalCost").val(0);

                // All ADVANCE Bills
            } else if (BILLTYPE == "ADVANCE") {
                $("#Advance").slideDown("show");
                $("#openFile").hide();
                $(".TreatmentBill").hide();
                $("#recharg").hide();
                $("#Lab").hide();
                $("#Transfer").hide();
                GetAdvanceBillById(BILLNO);
                $("#totalCost").val(0);

                // All RECHARGES Bills
            } else if (BILLTYPE == "RECHARGES") {
                $("#recharg").slideDown("show");
                $("#openFile").hide();
                $(".TreatmentBill").hide();
                $("#Lab").hide();
                $("#Advance").hide();
                $("#Transfer").hide();
                GetRechargBillById(BILLNO);
                $("#totalCost").val(0);

            } else if (BILLTYPE == "Transfer Fees") {
                $("#Transfer").slideDown("show");
                $("#openFile").hide();
                $("#Advance").hide();
                $(".TreatmentBill").hide();
                $("#recharg").hide();
                $("#Lab").hide();
                GetTransferBillById(BILLNO);
                $("#totalCost").val(0);


            }


        }



        function GetTransferBillById(BILLNO) {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetTransferBillById",
                    data: '{"BILLNO":"' + BILLNO + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $(".TransFrom").empty();
                        $(".Transto").empty();
                        $(".TransFrom").append(data.d[0].TransFrom);
                        $(".Transto").append(data.d[0].Transto);

                        // $(".TransferValue").append(data.d[0].BillTOTALPRICE);
                        if ($("#ChoosPaidUnpad").val() == 'Y') {
                            $('#TransferPaymentMethods').empty();
                            $('#TransferPaymentMethods').append('Payment Methods : ' + data.d[0].PAYMODE);

                            $('.PaidAmounTransfer').empty();
                            $(".PaidAmounTransfer").append(data.d[0].BillTOTALPRICE + " " + 'K.D');
                        } else {
                            $(".PaidAmounTransfer").empty();
                            $(".PaidAmounTransfer").append(data.d[0].BillTOTALPRICE + " " + 'K.D');
                            $("#TransferPaymentMethods").empty();
                        }


                    }
                });
        }

        function GetRechargBillById(BILLNO) {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetRechargBillById",
                    data: '{"BILLNO":"' + BILLNO + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $(".accountNoForRecharg").val(data.d[0].AdvanceNo);
                        $(".valHidAccountForRecharg").val(data.d[0].ACCOUNTBASE);
                        $(".last_balance").val(data.d[0].last_balance);
                        $(".rechargevalue").val(data.d[0].rechargevalue);
                        if ($("#ChoosPaidUnpad").val() == 'Y') {
                            $('#rechargPaymentMethods').empty();
                            $('#rechargPaymentMethods').append('Payment Methods : ' + data.d[0].PAYMODE);

                            $('#PaidAmountRecharg').empty();
                            $("#PaidAmountRecharg").append('Payment Bill Total Recieved : ' + data.d[0].BillTOTALPRICE + ' K.D');
                        } else {
                            $('#rechargPaymentMethods').empty();
                            $('#PaidAmountRecharg').empty();
                        }
                    }
                });
        }


        function GetAdvanceBillById(BILLNO) {
            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/GetAdvanceBillById",
                    data: '{"BILLNO":"' + BILLNO + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $(".accountNo").val(data.d[0].AdvanceNo);
                        $(".valHidAccount").val(data.d[0].ACCOUNTBASE);
                        $(".DateAcount").val(data.d[0].ACCOUNTCREATIONDATE);

                        if ($("#ChoosPaidUnpad").val() == 'Y') {
                            $('#AdvancePaymentMethods').empty();
                            $('#AdvancePaymentMethods').append('Payment Methods : ' + data.d[0].PAYMODE);

                            $('#PaidAmountAdvance').empty();
                            $("#PaidAmountAdvance").append('Payment Bill Total Recieved : ' + data.d[0].BillTOTALPRICE + ' K.D');
                        } else {
                            $('#AdvancePaymentMethods').empty();
                            $('#PaidAmountAdvance').empty();
                        }
                    }
                });
        }


        function GetOpenFileBillById(BILLNO) {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/GetOpenFileBillById",
                data: '{"BILLNO":"' + BILLNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if ($("#ChoosPaidUnpad").val() == 'Y') {
                        $('#openFilePaymentMethods').empty();
                        $('#openFilePaymentMethods').append('Payment Methods : ' + data.d[0].PAYMODE);

                        $('.totalamount_withoutinsurance').empty();
                        $(".totalamount_withoutinsurance").append(data.d[0].BillTOTALPRICE + " " + 'K.D');
                    } else {
                        $(".totalamount_withoutinsurance").empty();
                        $(".totalamount_withoutinsurance").append(data.d[0].OPEN_FILE_FEES + " " + 'K.D');
                        $("#openFilePaymentMethods").empty();
                    }
                }
            });
        }


        function GetlabBillById(BILLNO) {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/GetlabBillById",
                data: '{"BILLNO":"' + BILLNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#RequestNo").val(data.d[0].RequestNo);
                    $("#LabCode").val(data.d[0].LabCode);
                    $("#labName_en").val(data.d[0].labName_en);
                    $("#labName_ar").val(data.d[0].labName_ar);
                    $("#LabPrice").val(data.d[0].price);
                    $("#Qty").val(data.d[0].ammount);
                    $("#total").val(data.d[0].price * data.d[0].ammount);
                    if ($("#ChoosPaidUnpad").val() == 'Y') {
                        $('#LabPaymentMethods').empty();
                        $('#LabPaymentMethods').append('Payment Methods : ' + data.d[0].PAYMODE);

                        $('#PaidAmountLab').empty();
                        $("#PaidAmountLab").append('Payment Bill Total Recieved : ' + data.d[0].BillTOTALPRICE + ' K.D');

                    } else if ($("#ChoosPaidUnpad").val() == 'N' && data.d[0].BillTOTALPRICE != "") {
                        $('#PaidAmountLab').empty();
                        $("#PaidAmountLab").append('PARTIAL PAYMENT BILL TOTAL RECIEVED : ' + (data.d[0].price * data.d[0].ammount - data.d[0].BillTOTALPRICE) + ' K.D');
                    } else {
                        $('#LabPaymentMethods').empty();
                        $('#PaidAmountLab').empty();
                    }
                }
            });
        }


        function GetTreatmentBillById(BILLNO) {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/GetTreatmentBillById",
                data: '{"BILLNO":"' + BILLNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    var template = '';
                    $("#table_Treatment tr:gt(0)").empty();
                    var allids = [];
                    for (var i = 0; i < data.d.length; i++) {
                        allids.push(data.d[i].TREATMEANTID);
                        $("#TREATMENTID").val(allids.join(', '));
                        $("#showIsInsurance").val(data.d[i].ISINSURANCE);
                        //$("#totalCost").val(data.d[i].totalCost);
                       
                        template = template +
                            '<tr style="font-size: 16px;">' +
                            '<td style="text-align:center;font-weight: bold;">' + data.d[i].TREATMEANTID + '</td>' +
                            '<td style="text-align:center;font-weight: bold;">' + data.d[i].TREATMENTCODE + '</td>' +
                            '<td  style="text-align:center;font-weight: bold;">' + data.d[i].TREATMENT_DESCENG + '</td>' +
                            '<td style="text-align:center;font-weight: bold;">' + data.d[i].TREATMENTPRICE + '</td>' +
                            '<td style="text-align:center;font-weight: bold;">' + data.d[i].TREATMENTAMOUNT + '</td>' +
                            '<td style="text-align:center;background-color: red; color: #FFFFFF;font-weight: bold;" class="SumTotalBill">' + (data.d[i].TREATMENTAMOUNT * data.d[i].TREATMENTPRICE) + '</td>' +
                            '<td class=" hidden TotalCostCla" >' + data.d[i].totalCost+'</td>'
                            '</tr>';




                        if (data.d[i].ISINSURANCE == "Y") {
                            $(".HidafterDis").show();
                            $(".Insdiscount").show();
                            $(".insurance_discount").empty();
                            $(".nameCompany").empty();
                            $(".insurance_discount").append(parseFloat(data.d[i].REAL_DISCOUNT).toFixed(3));
                            $(".nameCompany").append(data.d[i].companyName);

                            $("#totalBillTreatment").val(data.d[i].sumPriceTrest);

                            var totalBillTreatment = $("#totalBillTreatment").val();
                            var Discount = data.d[i].REAL_DISCOUNT;
                            var calcoled = totalBillTreatment - (totalBillTreatment / 100 * Discount);
                            $("#afterDis").val(parseFloat(calcoled).toFixed(2));



                        } else {
                            $(".HidafterDis").hide();
                            $(".Insdiscount").hide();
                            $("#totalBillTreatment").val(data.d[i].sumPriceTrest);
                        }

                        $("#Discount").val(parseFloat(data.d[i].DISCOUNTBILL).toFixed(3));

                        //alert(data.d[i].sumPriceTrest);

                        if ($("#ChoosPaidUnpad").val() == 'Y') {
                            $('#TreatmentPaymentMethods').empty();
                            $('#TreatmentPaymentMethods').append('Payment Methods : ' + data.d[i].PAYMODE);

                            $('#TreatmentPaidAmount').empty();
                            $("#TreatmentPaidAmount").append('Payment Bill Total Recieved : ' + data.d[i].BillTOTALPRICE + ' K.D');
                        } else {
                            $('#TreatmentPaymentMethods').empty();
                            $('#TreatmentPaidAmount').empty();
                        }


                        //// this Show after insert discount from popup
                        var totalBillTreatment = $("#totalBillTreatment").val();
                        var Discount = $("#Discount").val();
                        var calcoled = totalBillTreatment - (totalBillTreatment / 100 * Discount);
                        $("#TotalAInsDis").val(parseFloat(calcoled).toFixed(2));

                        if ($("#CardBalance").val() != "") {
                            var card = totalBillTreatment / 100 * Discount;
                            $("#DisFromcard").val(card);
                        }


                        if (card > $("#CardBalance").val()) {
                            alert("نسبة الخصم اكبر من الرصيد المتاح فى البطاقة يجب عليك شحن البطاقة مره اخره");
                            $("#DisFromcard").val(0);
                            Removediscount(BILLNO);
                        }

                        // alert(card);
                        /////////////


                    }
                    $("#table_Treatment").append(template);


                }
            });

        }


        function RemoveInsurance(APPT_SEQ, BILLNO) {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/RemoveInsurance",
                data: '{"Appt":"' + APPT_SEQ + '","TREATMENTID":"' + $("#TREATMENTID").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $(".insurance_discount").empty();
                    GetTreatmentBillById(BILLNO);
                }
            });
        }

        function Removediscount(BILLNO) {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/Removediscount",
                data: '{"BILLNO":"' + BILLNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    GetTreatmentBillById(BILLNO);
                }
            });
        }

        function DeleteBill(BILLNO) {
            var conf = confirm('Are you sure you want Delete this bill');
            if (!conf)
                return false;
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/DeleteBill",
                data: '{"BILLNO":"' + BILLNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    GetpatientsName($("#txt_FileNo").val());

                }
            });
        }


        function gamayabypatient() {

            $.ajax(
                {
                    type: "POST",
                    url: "CashierPage.aspx/gamayabypatient",
                    data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        if (data.d == "") {
                            $(".CardHidden").hide();
                        } else {
                            $(".CardHidden").show();
                            $("#CardBalance").val(data.d[0].CardBALANCE);

                        }

                    }
                });
        }




        function Carddiscount() {
            $.ajax({
                type: "POST",
                url: "CashierPage.aspx/Carddiscount",
                data: '{"fileNo":"' + $("#txt_FileNo").val() + '","DisFromcard":"' + $("#DisFromcard").val() + '","CardBalance":"' + $("#CardBalance").val() + '","BranchID":"' + $("#DropBranch").val() + '","BillID":"' + $("#Bill_ID").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });
        }


        function OpenInsurance(BillNo, APPTSEQ) {
            if ($("#Discount").val() > 0) {
                alert("No sorry You Already Have Discount");
            } else {
                window.open("InsuranceBill.aspx?BillNo=" + BillNo + "&ApptID=" + APPTSEQ + "&Amount=" + $("#totalBillTreatment").val(), "T", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=600, width=800");
            }
        }


        function OpenDiscount() {
            if ($("#ChoosPaidUnpad").val() == 'N') {
                if ($("#Discount").val() > 0 || $(".insurance_discount").html() > 0) {
                    alert("No sorry You Already Have Discount");
                } else {
                    window.open("DiscountBill.aspx?ID=" + $("#Bill_ID").val() + "&Amount=" + $("#totalBillTreatment").val(), "UF", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=280, width=600");
                }
            } else {
                alert("You Must To Unpaid Bill To Put Discount");

            }

        }

        function OpenPatientsUnpaid() {
            window.open("QuickSearchUnpaid.aspx?date=" + $("#txt_Date").val() + "&Branch=" + $("#DropBranch").val() + "&P_or_N=" + $("#ChoosPaidUnpad").val(), "A", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }

        function companyInsu() {
            window.open("insuranceCompanyCashier.aspx", "QA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=440, width=1200");
        }

        function Fundercashier() {
            window.open("Funder_cashier.aspx", "QA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=1000, width=1300");
        }


        function Advancecashier() {
            window.open("Advance_cashier.aspx?branchID=" + $("#DropBranch").val(), "RA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=375, width=900");
        }


        function AdvancecashierExist() {
            window.open("Advance_cashier.aspx?FileNo=" + $("#txt_FileNo").val() + "&branchID=" + $("#DropBranch").val(), "RA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=375, width=900");

        }

        function PatientBillHis() {
            window.open("Reports/Patient_bill_historyFilter.aspx", "RA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=255, width=600");

        }
        function PatientsCashierPopup() {
            window.open("../Appointment/QuickSearch.aspx", "AM", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }


        function PatientBillHistory() {

            window.open("../../ReportViewer.aspx?type=PatientBill_Hitory&fno=" + $('#txt_FileNo').val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


        function PatientAppHitory() {
            window.open("../../ReportViewer.aspx?type=PatientHitory&fno=" + $('#txt_FileNo').val() + "&Branch=-1"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


        function PatientTreatBillHistory() {
            window.open("../../ReportViewer.aspx?type=PatientTreatmentBillHitory&fno=" + $('#txt_FileNo').val() + "&Branch=-1"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


        function AdvanceInfo() {
            window.open("../../ReportViewer.aspx?type=AdvanceInfo&fno=" + $('#txt_FileNo').val() + "&Branch=-1"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }





        function OpenPayment(TotalPayment) {
            var w = 510;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("PayBills.aspx?ID=" + $("#Bill_ID").val() + "&Amount=" + TotalPayment + "&PFile=" + $("#txt_FileNo").val() + "&Adv=" + $("#AdvanceActiveOr").val() + "&type=" + $("#Hiddeb_BILLTYPE").val() + "&insur=" + $("#showIsInsurance").val() + "&Cost=" + $("#totalCost").val() + "&PARTIAL=" + $("#Hiddeb_PARTIALPAY").val(), "AI", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);
            return false;
        }




        function refreshing() {
            // location.reload();
            GetpatientsName($("#txt_FileNo").val());
            // $(".disButton").prop('disabled', false);
        }

        function ClearSubItems() {
            $("#openFile").hide(); // 1
            $(".TreatmentBill").hide(); //2 
            $("#Lab").hide(); // 3
            $("#Advance").hide(); // 4
            $("#recharg").hide(); //5
            $("#Transfer").hide(); //5
            $("#Bill_ID").val('');
        }


        function PrintBills() {
            if ($("#Hiddeb_BILLTYPE").val() == "OPEN FILE") {
                PrintOpFile();
            } else if ($("#Hiddeb_BILLTYPE").val() == "LAB") {
                PrintLabBill();
            } else if ($("#Hiddeb_BILLTYPE").val() == "ADVANCE") {
                PrintAdvanceBill();
            } else if ($("#Hiddeb_BILLTYPE").val() == "RECHARGES") {
                PrintRechargeBill();
            } else if ($("#Hiddeb_BILLTYPE").val() == "TREATMENT" && $("#showIsInsurance").val() == "N") {
                PrintTreatmentBill();
            } else if ($("#Hiddeb_BILLTYPE").val() == "TREATMENT" && $("#showIsInsurance").val() == "Y") {
                PrintTreatmentIsuranceBill();
            }

        }

        function PrintOpFile() {
            window.open("../../ReportViewer.aspx?type=PrintOpFile&fno=" + $("#txt_FileNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintLabBill() {
            window.open("../../ReportViewer.aspx?type=Printlabbill&BILLNO=" + $("#Bill_ID").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintAdvanceBill() {
            window.open("../../ReportViewer.aspx?type=PrintAdvanceBill&BILLNO=" + $("#Bill_ID").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintRechargeBill() {
            window.open("../../ReportViewer.aspx?type=PrintRechargeBill&BILLNO=" + $("#Bill_ID").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintTreatmentBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentBill&BILLNO=" + $("#Bill_ID").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintTreatmentIsuranceBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentIsuranceBill&BILLNO=" + $("#Bill_ID").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }



        //function ServiceRendered() {
        //    var w = 1700;
        //    var h = 500;
        //    var left = Number((screen.width / 2) - (w / 2));
        //    var tops = Number((screen.height / 2) - (h / 2));
        //    window.open("../Doctors/TServiceRendered.aspx?PatientID=" + $("#txt_FileNo").val() + "&Name=" + $("#txt_PatientName").val(), "TF", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
        //    return false;
        //}

        function gamayaCard() {
            window.open("gamayaCard.aspx?branchID=" + $("#DropBranch").val(), "RAA", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=375, width=900");
        }




        function TreatmentPlan() {
            var w = 1300;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("../Doctors/TreatmentPlan.aspx?appID=" + 0 + "&FileNo=" + $("#txt_FileNo").val(), "TT", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
            return false;
        }

    </script>

    <style>
        label, input, button, select, textarea {
            font-size: 20px;
            font-weight: normal;
            line-height: 20px;
        }
    </style>

    <asp:HiddenField ID="HidAppt" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="Hiddeb_BILLTYPE" ClientIDMode="Static" runat="server" />
    <input type="hidden" id="Bill_ID" />
    <input type="hidden" id="AdvanceActiveOr" />
    <input type="hidden" id="showIsInsurance" />
    <input type="hidden" id="TREATMENTID" />
    <input type="hidden" id="totalCost" />
    <input type="hidden" id="DisFromcard" />
    <input type="hidden" id="Hiddeb_PARTIALPAY" />
    <asp:HiddenField ID="ChoosPaidUnpad" ClientIDMode="Static" runat="server" Value="N" />
    <asp:HiddenField ID="ScreenID" runat="server" Value="5" />
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="color: red; font-size: 20px; font-weight: bold;">
                                <asp:Label ID="Label8" runat="server" Text="Billing System "></asp:Label>
                                For <span style="color: blue"><%= Session["NAME_Emp"] %></span>
                                <asp:DropDownList ID="DropBranch" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #ff4a2d;">
                                </asp:DropDownList>
                            </header>
                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid" style="background: white">

                                    <div class="control-group">
                                        <hr style="width: 100%; text-align: left; margin-left: 0; border-bottom: 3px solid #000080;" />
                                        <table>
                                            <tr>
                                                <td>
                                                    <div class="controls">
                                                        <label class="radio inline" style="color: #000080; font-size: 17px;">
                                                            <div class="radio" id="uniform-UnpaidBills">
                                                                <span class="checked">
                                                                    <input type="radio" name="optionsRadios2" id="UnPaidChoose" value="N" checked="" />
                                                                </span>
                                                            </div>
                                                            Un-paid Bills
                                                        </label>

                                                        <label class="radio inline" style="color: #000080; margin-right: 50px; font-size: 17px;">
                                                            <div class="radio" id="uniform-optionsRadios5">
                                                                <span class="">
                                                                    <input type="radio" name="optionsRadios2" id="PaidChoose" value="Y" />
                                                                </span>
                                                            </div>
                                                            Paid Bills
                                                        </label>

                                                        <label class="checkbox inline" style="color: #000080; width: 120px; margin-right: 150px; font-size: 17px;">

                                                            <span class="">
                                                                <input type="checkbox" id="DateFilter" style="margin-top: 3px;" />
                                                            </span>

                                                            Date Filter 
                                                                <input id="txt_Date" readonly="readonly" type="text" class="span8" style="width: 170px;" />
                                                        </label>

                                                    </div>

                                                </td>

                                                <td>
                                                    <div class="vl" style="border-left: 3px solid #000080; height: 80px;"></div>
                                                </td>

                                                <td><a href="../Appointment/Registration.aspx">
                                                    <img src="../img/calendar.png" style="width: 90px; height: 80px" /></a>

                                                    <%--<label class="checkbox inline" style="color: #000000; font-size: 18px;">

                                                        <span class="">
                                                            <input type="checkbox" id="sanad" style="margin-top: 3px; margin-left: 20px;" />
                                                        </span>
                                                        عرض فواتير سند الامانة
                                                    </label>
                                                    <br />
                                                    <label class="checkbox inline" style="color: #000000; font-size: 18px;">

                                                        <span class="">
                                                            <input type="checkbox" id="CheckedBills" style="margin-top: 3px; margin-left: 20px;" />
                                                        </span>
                                                        To Be Checked Bills
                                                    </label>--%>
                                                </td>

                                                <td>
                                                    <div class="vl" style="border-left: 3px solid #000080; height: 80px; margin-right: 20px;"></div>
                                                </td>
                                                <td>Search Bill No. 
                                                    <asp:TextBox ID="SearchBill" ClientIDMode="Static" runat="server" CssClass="allownumericwithoutdecimal" Style="height: 40px; border: 2px solid gray; font-size: 20px;"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <img src="../img/FunderPhoto.jpg" onclick="Fundercashier()" />
                                                </td>
                                                <td>
                                                    <img src="../img/companyInsu.jpg" onclick="companyInsu()" style="margin-top: 2px;" />
                                                </td>
                                                <td>
                                                    <img src="../img/advancePhoto.jpg" onclick="Advancecashier()" style="margin-left: -4px;" />
                                                </td>
                                                <td>
                                                    <button class="btn  btn-medium" onclick="gamayaCard();return false;" style="color: red; font-weight: bold; font-size: 14px; height: 50px; background: white; border: 1px solid black;">
                                                        <i class="cus-buildings"></i>
                                                        بطاقة وياكم العائلية
                                                    </button>
                                                </td>
                                                <td>
                                                    <img src="../img/refreshing.jpg" onclick="refreshing()" title="Refreshing" style="margin-top: 1px;" />
                                                </td>

                                            </tr>
                                        </table>



                                        <hr style="width: 100%; text-align: left; margin-left: 0; border-bottom: 3px solid #000080;" />
                                        <br />
                                        <div class="controls " style="border: 1px solid #000080; padding: 5px; background: #80C0E0; border-radius: 10px;">
                                            <table style="width: 100%">
                                                <tr>
                                                    <td>
                                                        <asp:HiddenField ID="HDDID" runat="server" ClientIDMode="Static" />
                                                        <asp:Label ID="Label9" CssClass="control-label" Style="font-weight: bold; color: black" runat="server" Text="File No "></asp:Label>
                                                        <div class="input-append">
                                                            <asp:TextBox ID="txt_FileNo" autofocus="" ClientIDMode="Static" AutoCompleteType="Disabled" runat="server" CssClass="span5 txt_FileNo allownumericwithoutdecimal" Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                            <asp:TextBox ID="txt_PatientName" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span6" Style="margin-left: 0px; font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                            <span class="OpenPatientsUnpaid"><span class="add-on"><i class="cus-magnifier" onclick="OpenPatientsUnpaid();"></i></span></span>
                                                            <span class="PatientsCashierPopup"><span class="add-on"><i class="cus-magnifier" onclick="PatientsCashierPopup();"></i></span></span>
                                                        </div>
                                                        <br />
                                                        <div style="margin-left: 47px;">
                                                            <asp:Button OnClientClick="PatientBillHistory();return false;" ID="Button5" runat="server" Style="color: red; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient Bill History Report" CssClass="btn " />
                                                            <asp:Button OnClientClick="PatientAppHitory();return false;" ID="Button2" runat="server" Style="color: red; font-weight: bold; font-size: 14px;" ClientIDMode="Static" Text="Patient Appointment History Report" CssClass="btn " />
                                                            <br />
                                                            <asp:Button OnClientClick="" Enabled="false" ID="Button3" runat="server" Style="color: red; font-weight: bold; font-size: 14px; width: 199px;" ClientIDMode="Static" Text="Funder Request" CssClass="btn " />
                                                            <asp:Button OnClientClick="PatientTreatBillHistory();return false;" ID="Button4" runat="server" Style="color: red; font-weight: bold; font-size: 14px; width: 264px;" ClientIDMode="Static" Text="Patient Treat Bill History Report" CssClass="btn " />
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label1" CssClass="control-label" Style="font-weight: bold; color: black; margin-left: 7px;" runat="server" Text="Arabic Name"></asp:Label>
                                                        <asp:TextBox ID="txt_PatientNameAr" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span7 " Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                        <br />
                                                        <asp:Label ID="Label2" CssClass="control-label" Style="font-weight: bold; color: black" runat="server" Text="English Name"></asp:Label>
                                                        <asp:TextBox ID="TextBox2" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span7 txt_PatientName" Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                        <br />
                                                        <asp:Label ID="Label3" CssClass="control-label" Style="font-weight: bold; color: black; margin-left: 45px;" runat="server" Text="Mobile"></asp:Label>
                                                        <asp:TextBox ID="mobile" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span7 " Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                        <br />
                                                        <asp:Label ID="Label4" CssClass="control-label" Style="font-weight: bold; color: black; margin-left: 42px;" runat="server" Text="Civil ID"></asp:Label>
                                                        <asp:TextBox ID="civil" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span7 " Style="font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                    </td>
                                                    <td style="border: 1px solid #000080; background: linear-gradient(110deg, #fbc317 60%, #9b8b03 60%); text-align: center;">
                                                        <asp:Label ID="Label5" CssClass="control-label" Style="font-weight: bold; color: black; margin-left: 42px; font-size: 18px;" runat="server" Text="Advance Account"></asp:Label>
                                                        <asp:TextBox ID="AdvanceBalance" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="height: 55px; text-align: center; font-size: 25px; font-weight: bold; color: #000080; width: 220px; text-align: left;"></asp:TextBox>
                                                        <img src="../img/advanceInfo.png" onclick="AdvancecashierExist();return false;" style="margin-left: -110px;" />
                                                        <img src="../img/adv_info.png" onclick="AdvanceInfo();return false;" />

                                                        <%--card gamaya--%>
                                                        <span class="CardHidden">
                                                            <asp:TextBox ID="CardBalance" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="height: 55px; text-align: center; margin-left: 22px; font-size: 25px; font-weight: bold; color: #000080; width: 120px; text-align: left;"></asp:TextBox>
                                                            <asp:Label ID="Label11" CssClass="control-label" Style="font-weight: bold; color: black; font-size: 18px;" runat="server" Text="Card Balance"></asp:Label>
                                                            <br />
                                                            <br />
                                                            <p style="font-size: 20px; margin-right: 240px; line-height: 40px; font-weight: bold;">The cardholder uses 30% on each visit</p>
                                                        </span>
                                                    </td>
                                                    <td style="border: 1px solid #000080; background: linear-gradient(110deg, #fbc317 60%, #9b8b03 60%); text-align: center;">
                                                        <img onclick="PatientBillHis();return false;" src="../img/PDF1.png" title="Patient Bill History" />
                                                        <%-- <img onclick="TreatmentPlan();return false;" src="../img/treatment-plan.png" title="Treatment Plan" />--%>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td></td>
                                                    <td></td>
                                                    <td colspan="4" style="border: 1px solid #000080; background: white; text-align: center; width: 800px">
                                                        <table style="width: 100%">
                                                            <tr>
                                                                <td style="padding: 10px; color: #008000; text-align: center; font-size: 15px; font-weight: bold;">Paid Today</td>
                                                                <td style="color: #000080; text-align: center; font-size: 15px; font-weight: bold;">Total Paid</td>
                                                                <td style="color: #FF0000; text-align: center; font-size: 15px; font-weight: bold;">Un-Paid</td>
                                                                <td style="color: #FF00FF; text-align: center; font-size: 15px; font-weight: bold;">Future Amount</td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center;">
                                                                    <asp:TextBox ID="PaidToday" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="color: white; background: #008000; text-align: center; font-size: 18px;"></asp:TextBox>
                                                                </td>
                                                                <td style="text-align: center;">
                                                                    <asp:TextBox ID="TotalPaid" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="color: white; background: #000080; text-align: center; font-size: 18px;"></asp:TextBox>
                                                                </td>
                                                                <td style="text-align: center;">
                                                                    <asp:TextBox ID="UNPAID" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="color: white; background: #FF0000; text-align: center; font-size: 18px;"></asp:TextBox>
                                                                </td>
                                                                <td style="text-align: center;">
                                                                    <asp:TextBox ID="futuretcost" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5 " Style="color: white; background: #FF00FF; text-align: center; font-size: 18px;"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>

                                                </tr>
                                            </table>


                                        </div>

                                    </div>



                                    <div class="control-group">

                                        <div class="row-fluid">
                                            <article class="span12 sortable-grid ui-sortable">
                                                <div class="jarviswidget jarviswidget-sortable">


                                                    <div class="inner-spacer" style="border-top: 1px solid #CDCDCD;">
                                                        <!-- content goes here -->
                                                        <div style="height: 210px; overflow: auto; background: white;">
                                                            <table class="table table-bordered table-striped responsive table_Bill" id="table_Bill">
                                                                <thead>
                                                                    <tr>
                                                                        <th style="background: #000080; color: white;">Bill No</th>
                                                                        <th style="background: #000080; color: white;">File No</th>
                                                                        <th style="background: #000080; color: white;">Bill Issue Date</th>
                                                                        <th style="background: #000080; color: white;">Payment Date</th>
                                                                        <th style="background: #000080; color: white;">Bill Type</th>
                                                                        <th style="background: #000080; color: white;">Doc.Name </th>
                                                                        <th style="background: #000080; color: white;">Cashier Note</th>
                                                                        <th style="background: #000080; color: white;">Note From Doctor</th>
                                                                        <th style="background: #000080; color: white;">Insurance</th>
                                                                        <th style="background: #000080; color: white;">X</th>
                                                                    </tr>
                                                                </thead>
                                                            </table>
                                                        </div>
                                                    </div>

                                                </div>
                                            </article>
                                        </div>



                                        <!-- openFile -->
                                        <table id="openFile">
                                            <tr>
                                                <td style="font-weight: bold; font-size: 23px">
                                                    <asp:Label ID="Label16" CssClass="control-label" runat="server" Text="Open File Examination Fees "></asp:Label>
                                                    :<br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div class="btn-group">

                                                        <button type="button" style="color: white; width: 150px; background: green; border-radius: 50px;" class="btn btn-large totalamount_withoutinsurance"></button>
                                                    </div>
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="openFilePaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>

                                        </table>

                                        <table id="Change">
                                            <tr>
                                                <td style="font-weight: bold; font-size: 23px">
                                                    <asp:Label ID="Label48" CssClass="control-label" runat="server" Text="valueChange"></asp:Label>
                                                    :<br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div class="btn-group">
                                                        <button type="button" style="color: red" class="btn btn-large totalamount_withoutinsurance"></button>
                                                        <button type="button" style="color: red" class="btn btn-large ">
                                                            <asp:Label ID="Label49" CssClass="control-label" runat="server" Text="KD"></asp:Label></button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </table>

                                        <!-- Advance -->
                                        <table id="Advance">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label18" CssClass="control-label" runat="server" Text="Account Number"></asp:Label></td>
                                                <td>
                                                    <input type="text" disabled="disabled" class="accountNo" style="color: #000080; font-weight: bold" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label19" CssClass="control-label" runat="server" Text=" Account Value"></asp:Label></td>
                                                <td>
                                                    <input type="text" disabled="disabled" class="valHidAccount" style="color: red; font-weight: bold" /></td>
                                                <td style="color: red">K.D</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label20" CssClass="control-label" runat="server" Text="Account Creation Date"></asp:Label>
                                                </td>
                                                <td>
                                                    <input type="text" disabled="disabled" class="DateAcount" style="color: #000080; font-weight: bold" /></td>
                                            </tr>
                                            <tr>

                                                <td>
                                                    <div id="PaidAmountAdvance" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="AdvancePaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                        </table>

                                        <!-- TreatmentBill -->
                                        <table width="70%" class="TreatmentBill" id="table_Treatment">
                                            <thead class="table table-bordered table-striped responsive">
                                                <tr>
                                                    <th>
                                                        <asp:Label ID="Label7" CssClass="control-label" runat="server" Text=" ID"></asp:Label></th>
                                                    <th>
                                                        <asp:Label ID="Label21" CssClass="control-label" runat="server" Text=" Code"></asp:Label></th>
                                                    <th>
                                                        <asp:Label ID="Label22" CssClass="control-label" runat="server" Text="Treatments"></asp:Label></th>
                                                    <th>
                                                        <asp:Label ID="Label23" CssClass="control-label" runat="server" Text="Price"></asp:Label></th>
                                                    <th>
                                                        <asp:Label ID="Label24" CssClass="control-label" runat="server" Text="Amount"></asp:Label></th>
                                                    <th>
                                                        <asp:Label ID="Label25" CssClass="control-label" runat="server" Text="Total Money"></asp:Label></th>
                                                </tr>
                                            </thead>
                                        </table>

                                        <hr style="width: 70%; text-align: left; margin-left: 0; border-bottom: 3px solid #000080;" />
                                        <br />
                                        <table class="TreatmentBill" width="100%">
                                            <tr>
                                                <td valign="top">
                                                    <table class="Insdiscount">
                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="Label43" CssClass="control-label" runat="server" Text="insurance"></asp:Label></td>
                                                            <td>:</td>
                                                            <td>Yes</td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="Label42" CssClass="control-label" runat="server" Text=" Discount"></asp:Label></td>
                                                            <td><font style="color: red">
                                                                <div class="insurance_discount"></div>
                                                            </font></td>
                                                            <td>%</td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <div class="nameCompany"></div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <input runat="server" class="btn medium btn-danger removeIns" value="Remove Insurance" type="button" /></td>
                                                        </tr>
                                                    </table>
                                                </td>


                                                <td>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="Label26" CssClass="control-label" runat="server" Style="color: red; font-weight: bold" Text="Total Money"></asp:Label></td>
                                                            <td>
                                                                <input type="text" disabled="disabled" id="totalBillTreatment" style="font-size: 15px; font-weight: bold; color: red" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="Label27" CssClass="control-label" runat="server" Style="color: #000080; font-weight: bold" Text="Discount"></asp:Label></td>
                                                            <td>
                                                                <input type="text" name="discount" readonly="readOnly" id="Discount" value="0" onclick="OpenDiscount();" style="font-size: 15px; font-weight: bold; color: #000080" /><font style="color: red">%</font>
                                                                <input runat="server" class="btn medium btn-danger removeDis" value="reset" type="button" />
                                                            </td>
                                                        </tr>

                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="Label29" CssClass="control-label" runat="server" Text="After Cashier Discount" Style="font-size: 15px; font-weight: bold; color: red; font-weight: bold"></asp:Label></td>
                                                            <td>
                                                                <input type="text" disabled="disabled" name="Total After Insurance Discount" id="TotalAInsDis" style="font-size: 15px; font-weight: bold; color: red" /></td>
                                                        </tr>

                                                        <tr class="HidafterDis">

                                                            <td>
                                                                <font style="color: red">
                                                                    <asp:Label ID="Label28" CssClass="control-label" runat="server" Text="Total After Insurance Discount" Style="font-size: 15px; font-weight: bold; color: red; font-weight: bold"></asp:Label></font></td>
                                                            <td>
                                                                <input type="text" disabled="disabled" name="After Cashier Discount" id="afterDis" style="font-size: 15px; font-weight: bold; color: red" /></td>
                                                        </tr>

                                                        <tr>
                                                            <td>
                                                                <div id="TreatmentPaidAmount" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>

                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <div id="remain"></div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <div id="TreatmentPaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                                <br />
                                                                <br />
                                                                <div id="AmountReceivd" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                        <br />
                                        <!-- recharg -->
                                        <table id="recharg">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label30" CssClass="control-label" runat="server" Text="Account Number"></asp:Label></td>
                                                <td>
                                                    <input type="text" disabled="disabled" class="accountNoForRecharg" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label31" CssClass="control-label" runat="server" Text=" Account Base"></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" class="valHidAccountForRecharg" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label32" CssClass="control-label" runat="server" Text="Last Balance "></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" class="last_balance" /><font style="color: red"><asp:Label ID="Label33" CssClass="control-label" runat="server" Text=" KD "></asp:Label></font></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label35" CssClass="control-label" runat="server" Text="Recharge Amount"></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" class="rechargevalue" style="font-size: 15px; color: red; font-weight: bold;" /><font style="color: red"><asp:Label ID="Label34" CssClass="control-label" runat="server" Text=" KD"></asp:Label></font></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="PaidAmountRecharg" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="rechargPaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                        </table>
                                        <!-- Lab -->
                                        <table id="Lab" style="margin-left: 50px;">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Request No"></asp:Label></td>
                                                <td>
                                                    <input type="text" readonly="readOnly" id="RequestNo" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label36" CssClass="control-label" runat="server" Text="Lab Operation Code"></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" id="LabCode" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label37" CssClass="control-label" runat="server" Text="English Description"></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" id="labName_en" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label38" CssClass="control-label" runat="server" Text="Arabic Description "></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" id="labName_ar" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label39" CssClass="control-label" runat="server" Text=" Price "></asp:Label></td>
                                                <td>
                                                    <input type="text" name="LabPrice" readonly="readOnly" id="LabPrice" /><span style="color: red; font-weight: bold"> K.D</span></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label40" CssClass="control-label" runat="server" Text=" Qty "></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" id="Qty" /></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label41" CssClass="control-label" runat="server" Style="color: red" Text="Total Price"></asp:Label></td>
                                                <td>
                                                    <input type="text" name="discount" readonly="readOnly" style="background: red; color: white" id="total" /><span style="color: red; font-weight: bold"> K.D</span></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <div id="PaidAmountLab" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="remainLab"></div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="LabPaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>
                                        </table>



                                        <!-- Transfer -->
                                        <table id="Transfer">
                                            <tr>
                                                <td style="font-weight: bold; font-size: 18px">Branch From : ( <span class="TransFrom" style="color: brown;"></span>)<br />
                                                    Branch To :  ( <span class="Transto" style="color: forestgreen;"></span>)<br />
                                                    <br />
                                                    <asp:Label ID="Label10" CssClass="control-label" runat="server" Text="Branch Transfer Fees "></asp:Label>
                                                    :<br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div class="btn-group">

                                                        <button type="button" style="color: white; width: 150px; background: red; border-radius: 50px;" class="btn btn-large PaidAmounTransfer"></button>
                                                    </div>
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div id="TransferPaymentMethods" style="font-size: 15px; color: #006ecd; font-weight: bold;"></div>
                                                </td>
                                            </tr>

                                        </table>
                                        <!-- Enddddddddddd -->


                                    </div>


                                    <asp:Panel ID="FunPan" runat="server" CssClass="form-actions" Style="background: #0080C0; text-align: right;">

                                        <asp:Button runat="server" Style="font-weight: bold; color: black; width: 100px;" CssClass="btn btn-large btnsaves disButton" Text="Pay" OnClientClick="return OpenPayment();" />
                                        <asp:Button ID="Button1" Style="font-weight: bold; color: black; width: 100px;" OnClientClick="PrintBills(); return false;" runat="server" CssClass="btn btn-large Print" Text="Print Bill" />
                                        <a href="../default.aspx" style="font-weight: bold; color: black; width: 100px;" title="" class="btn btn-large">Back</a>

                                    </asp:Panel>



                                </div>
                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
